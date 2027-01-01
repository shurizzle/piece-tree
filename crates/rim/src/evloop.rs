//! The event loop (unix): `calloop` over the tty and SIGWINCH, with the deadlines the editor has (`Editor::poll_timeout`) and the one
//! of `'ttimeoutlen'`, the time a lone `ESC` waits to see if it is the start of a key.
//!
//! One event goes to the editor for each frame drawn, as when the keys were read one at a time: what a frame skips while input
//! waits (`Editor::set_defer_parse`) depends on it.

use std::cell::RefCell;
use std::fs::OpenOptions;
use std::io::{self, BufWriter, Read, Stdout, Write};
use std::mem;
use std::os::fd::{AsFd, OwnedFd};
use std::os::unix::net::UnixStream;
use std::rc::Rc;
use std::sync::Arc;
use std::sync::atomic::{AtomicUsize, Ordering};
use std::time::{Duration, Instant};

use calloop::generic::Generic;
use calloop::{EventLoop, Interest, LoopHandle, Mode, PostAction, channel};

use crate::editor::{Editor, HostRequest, KeyReader, PasteHold, Sleeper};
use crate::input::{InEvent, Input, TuiEvent};
use crate::{IDLE, MAX_DEFER, MAX_SKIP, set_motion, set_mouse, tty};

/// What the callbacks of the loop fill and the loop (and `getchar()`) reads: the editor is not in it, so a key can be waited for while the
/// editor is at work.
struct Shared {
    input: Input,
    /// Bytes came in since the loop last waited.
    fed: bool,
    /// The window changed size: draw again.
    woke: bool,
    /// `SIGUSR1` came: the `Signal` autocommands run.
    usr1: bool,
    /// SIGWINCH came (or the process continued after a stop) since the size was last read: reading it at every turn of the loop, an
    /// `ioctl` for each key of a flood, was a tenth of the time of typing (`feel_check`).
    resized: bool,
    quit: bool,
    err: Option<io::Error>,
    /// For the timer of the background query.
    handle: LoopHandle<'static, Shared>,
    /// `bg_query_timer` runs: the theme changed, the background is asked for 100 ms later.
    theme_pending: bool,
}

/// `bg_query_timer`: how long after a theme update the background is asked for, so that the notifications of one change make one query.
const THEME_WAIT: Duration = Duration::from_millis(100);

impl Shared {
    fn feed(&mut self, bytes: &[u8]) {
        self.input.feed(bytes, Instant::now);
        self.fed = true;
        while let Some(ev) = self.input.pop_tui() {
            match ev {
                // `tui_handle_term_mode`: a terminal that has the theme updates (mode 2031) and has them off gets them on.
                TuiEvent::Mode(2031, 2) => {
                    let mut out = io::stdout();
                    if out
                        .write_all(b"\x1b[?2031h")
                        .and_then(|()| out.flush())
                        .is_ok()
                    {
                        crate::THEME_UPDATES.store(true, Ordering::Relaxed);
                    }
                }
                TuiEvent::Mode(..) => {}
                // `handle_unknown_csi`: one query for the notifications that come together.
                TuiEvent::Theme if !self.theme_pending => {
                    self.theme_pending = true;
                    let timer = calloop::timer::Timer::from_duration(THEME_WAIT);
                    let _ = self.handle.insert_source(timer, |_, _, st: &mut Shared| {
                        st.theme_pending = false;
                        st.woke = true;
                        crate::query_bg_color();
                        calloop::timer::TimeoutAction::Drop
                    });
                }
                TuiEvent::Theme => {}
            }
        }
    }

    /// The time left before a sequence that waits is given up, `wait` being how long it may.
    fn esc_left(&self, wait: Option<Duration>) -> Option<Duration> {
        let (since, wait) = (self.input.wait_since()?, wait?);
        Some((since + wait).saturating_duration_since(Instant::now()))
    }
}

type Loop = Rc<RefCell<EventLoop<'static, Shared>>>;

/// How the tty is read.
enum Tty {
    /// Stdin is the tty: `poll` with no wait tells whether input waits.
    Stdin,
    /// A tty opened by name that the poller takes (Linux): no way to ask.
    Named,
    /// The thread, when the poller does not take the tty or `RIM_INPUT_THREAD=1`.
    Thread(Rc<tty::Thread>),
}

thread_local! {
    /// The thread that reads the tty, for `hold`.
    static THREAD: RefCell<Option<Rc<tty::Thread>>> = const { RefCell::new(None) };
}

/// Puts the reading of the tty on hold while the guard lives (a read of the terminal's answer, a command that owns the terminal).
pub fn hold() -> Option<tty::Hold> {
    THREAD.with(|t| t.borrow().as_ref().map(|t| t.hold()))
}

/// Takes the tty into the loop: a descriptor of it, or the thread when that is not possible.
fn add_tty(handle: &LoopHandle<'static, Shared>) -> io::Result<Tty> {
    let stdin = io::stdin();
    let is_stdin = rustix::termios::isatty(&stdin);
    let fd: OwnedFd = if is_stdin {
        stdin.as_fd().try_clone_to_owned()?
    } else {
        OpenOptions::new()
            .read(true)
            .write(true)
            .open("/dev/tty")?
            .into()
    };
    // The fall back needs a descriptor of its own, and a poller that takes the tty has to be known before the loop gets it: a source the
    // poller refuses can leave the descriptor registered in it (the next one with that number then fails with `AlreadyExists`).
    let spare = fd.try_clone()?;
    if std::env::var_os("RIM_INPUT_THREAD").is_none_or(|v| v != "1") && poller_takes(&fd) {
        let source = Generic::new(fd, Interest::READ, Mode::Level);
        handle
            .insert_source(source, |_, fd, st: &mut Shared| {
                let mut buf = [0u8; 4096];
                match rustix::io::read(&*fd, &mut buf) {
                    Ok(0) => st.quit = true,
                    Ok(n) => {
                        st.feed(&buf[..n]);
                    }
                    Err(rustix::io::Errno::INTR | rustix::io::Errno::AGAIN) => {}
                    Err(e) => st.err = Some(e.into()),
                }
                Ok(PostAction::Continue)
            })
            .map_err(|e| io::Error::other(e.to_string()))?;
        return Ok(if is_stdin { Tty::Stdin } else { Tty::Named });
    }
    let (tx, rx) = channel::channel::<Vec<u8>>();
    let thread = Rc::new(tty::Thread::spawn(spare, tx)?);
    let queued = thread.counter();
    handle
        .insert_source(rx, move |ev, _, st: &mut Shared| {
            if let channel::Event::Msg(bytes) = ev {
                queued.fetch_sub(1, Ordering::AcqRel);
                st.feed(&bytes);
            }
        })
        .map_err(|e| io::Error::other(e.to_string()))?;
    Ok(Tty::Thread(thread))
}

/// Whether the poller of this platform takes `fd` (kqueue does not take a tty opened by name): tried on a loop of its own, thrown away.
fn poller_takes(fd: &OwnedFd) -> bool {
    let Ok(dup) = fd.try_clone() else {
        return false;
    };
    let Ok(probe) = EventLoop::<()>::try_new() else {
        return false;
    };
    probe
        .handle()
        .insert_source(
            Generic::new(dup, Interest::READ, Mode::Level),
            |_, _, ()| Ok(PostAction::Continue),
        )
        .is_ok()
}

/// SIGWINCH wakes the loop through a pipe, so the next frame has the new size; SIGUSR1 too, for its `Signal` autocommands (it
/// would end the process otherwise).
fn add_signal(
    handle: &LoopHandle<'static, Shared>,
    signal: i32,
    on: fn(&mut Shared),
) -> io::Result<()> {
    let (rd, wr) = UnixStream::pair()?;
    rd.set_nonblocking(true)?;
    wr.set_nonblocking(true)?;
    signal_hook::low_level::pipe::register(signal, wr)?;
    handle
        .insert_source(
            Generic::new(rd, Interest::READ, Mode::Level),
            move |_, s, st: &mut Shared| {
                let mut sink = [0u8; 64];
                let mut r: &UnixStream = s;
                while r.read(&mut sink).is_ok_and(|n| n > 0) {}
                st.woke = true;
                on(st);
                Ok(PostAction::Continue)
            },
        )
        .map_err(|e| io::Error::other(e.to_string()))?;
    Ok(())
}

/// Whether more input waits, besides what is parsed already (`Editor::set_defer_parse`).
fn input_waiting(sh: &Shared, tty: &Tty, queued: &Arc<AtomicUsize>) -> bool {
    sh.input.has_events()
        || match tty {
            // `poll` with no wait does not see what is still in the kernel's buffer on macOS for a tty opened by name, so it is not asked there.
            Tty::Stdin => tty::readable_now(io::stdin()),
            Tty::Named => false,
            Tty::Thread(_) => queued.load(Ordering::Acquire) > 0,
        }
}

/// The keys of the terminal for `getchar()`: the screen is drawn when it has to wait, and the loop is run (nested) until a key comes, the
/// time is over, or a lone `ESC` has waited long enough to be one.
fn key_reader(
    el: Loop,
    shared: Rc<RefCell<Shared>>,
    out: Rc<RefCell<BufWriter<Stdout>>>,
) -> KeyReader {
    Box::new(
        move |editor: &mut Editor, wait: Option<Duration>, peek: bool| {
            let end = wait.map(|w| Instant::now() + w);
            let mut drawn = false;
            loop {
                // The replies of the terminal are handled while a key is waited for (events of the loop).
                if run_responses(&shared, editor) {
                    drawn = false;
                }
                {
                    let mut sh = shared.borrow_mut();
                    // What is parsed: the first key or mouse key (the paste and focus events of a wait for a key are dropped).
                    while let Some(ev) = sh.input.peek() {
                        if let InEvent::Key(k) = ev {
                            let k = *k;
                            if !peek {
                                sh.input.pop();
                                editor.user_active();
                            }
                            return Some(k);
                        }
                        // A click answers the dialog that waits (`inputlist()`).
                        if let InEvent::Mouse(m) = ev
                            && editor.dialog
                            && matches!(
                                m.kind,
                                crate::keys::MouseEventKind::Down(crate::keys::MouseButton::Left)
                            )
                        {
                            editor.dialog_click = Some(usize::from(m.row));
                            sh.input.pop();
                            return Some(
                                crate::keys::KeyCode::Function(crate::editor::DIALOG_MOUSE_KEY)
                                    .into(),
                            );
                        }
                        // A mouse event is a key (`getchar()` gets `<LeftMouse>` and sets `v:mouse_win`...).
                        if let InEvent::Mouse(m) = *ev {
                            if !peek {
                                sh.input.pop();
                            }
                            if let Some(k) = editor.mouse_input_key(m, peek) {
                                return Some(k);
                            }
                            continue;
                        }
                        sh.input.pop();
                    }
                    if sh.quit || sh.err.is_some() {
                        return None;
                    }
                }
                // A blocking wait (`getchar()`; not `getchar(0)` or a peek) runs the main loop's events: the timers due, whose
                // changes are drawn before it waits on.
                let waiting = !peek && wait != Some(Duration::ZERO);
                if waiting && (editor.run_timers() | editor.run_jobs()) {
                    drawn = false;
                }
                let left = end.map(|e| e.saturating_duration_since(Instant::now()));
                // A wait that is not over shows what there is first (what the script has echoed).
                if !drawn && left != Some(Duration::ZERO) {
                    drawn = true;
                    if let Err(e) = editor.render(&mut *out.borrow_mut()) {
                        shared.borrow_mut().err = Some(e);
                        return None;
                    }
                }
                let esc = shared.borrow().esc_left(editor.keycode_wait());
                let timeout = match (left, esc) {
                    (Some(a), Some(b)) => Some(a.min(b)),
                    (a, b) => a.or(b),
                };
                let timer = if waiting { editor.timer_wait() } else { None };
                let timeout = match (timeout, timer) {
                    (Some(a), Some(b)) => Some(a.min(b)),
                    (a, b) => a.or(b),
                };
                let mut sh = shared.borrow_mut();
                sh.fed = false;
                if let Err(e) = el.borrow_mut().dispatch(timeout, &mut sh) {
                    sh.err = Some(io::Error::other(e.to_string()));
                    return None;
                }
                if sh.fed {
                    continue;
                }
                if sh.esc_left(editor.keycode_wait()) == Some(Duration::ZERO) {
                    sh.input.flush();
                    continue;
                }
                if end.is_some_and(|e| Instant::now() >= e) && !sh.input.has_events() {
                    return None;
                }
            }
        },
    )
}

/// `:sleep`: the loop runs for `dur`: the screen is drawn first (what a script echoed is seen), what is scheduled runs, `CTRL-C` ends it
/// (and is taken), and every other event waits in the queue for the loop to take it after.
fn sleeper(el: Loop, shared: Rc<RefCell<Shared>>, out: Rc<RefCell<BufWriter<Stdout>>>) -> Sleeper {
    Box::new(move |editor: &mut Editor, dur: Duration| {
        let end = Instant::now() + dur;
        let mut draw = true;
        loop {
            {
                let mut sh = shared.borrow_mut();
                if sh.input.take_ctrl_c() || sh.quit || sh.err.is_some() {
                    return;
                }
            }
            if editor.run_scheduled() | run_responses(&shared, editor) {
                draw = true;
            }
            if mem::take(&mut draw)
                && let Err(e) = editor.render(&mut *out.borrow_mut())
            {
                shared.borrow_mut().err = Some(e);
                return;
            }
            let left = end.saturating_duration_since(Instant::now());
            if left.is_zero() {
                return;
            }
            let timeout = match (Some(left), editor.timer_wait()) {
                (Some(a), Some(b)) => Some(a.min(b)),
                (a, b) => a.or(b),
            };
            let mut sh = shared.borrow_mut();
            sh.fed = false;
            if let Err(e) = el.borrow_mut().dispatch(timeout, &mut sh) {
                sh.err = Some(io::Error::other(e.to_string()));
                return;
            }
        }
    })
}

/// What the terminal sent while a command runs (the search of Insert completion looks for a typed key): the loop takes what is there
/// without waiting, a lone `ESC` that waited long enough is one; the first event is a key, or something else (`Some(None)`). `take`
/// removes it.
fn poller(el: Loop, shared: Rc<RefCell<Shared>>) -> crate::editor::Poller {
    Box::new(move |editor: &mut Editor, take: bool| {
        let mut sh = shared.borrow_mut();
        sh.fed = false;
        if let Err(e) = el.borrow_mut().dispatch(Some(Duration::ZERO), &mut sh) {
            sh.err = Some(io::Error::other(e.to_string()));
            return None;
        }
        if sh.esc_left(editor.keycode_wait()) == Some(Duration::ZERO) {
            sh.input.flush();
        }
        // A reply of the terminal is no input: it waits for the loop.
        let ev = sh.input.peek_input().map(|ev| {
            if let InEvent::Key(k) = ev {
                Some(*k)
            } else {
                None
            }
        });
        if take && ev.is_some() {
            sh.input.pop_input();
        }
        ev
    })
}

/// The wait of 'autocompletedelay': the screen is drawn, the loop runs until `dur` passed or an event came (true then; it is left in
/// the queue).
fn waiter(
    el: Loop,
    shared: Rc<RefCell<Shared>>,
    out: Rc<RefCell<BufWriter<Stdout>>>,
) -> crate::editor::Waiter {
    Box::new(move |editor: &mut Editor, dur: Duration| {
        let end = Instant::now() + dur;
        if let Err(e) = editor.render(&mut *out.borrow_mut()) {
            shared.borrow_mut().err = Some(e);
            return false;
        }
        loop {
            if run_responses(&shared, editor)
                && let Err(e) = editor.render(&mut *out.borrow_mut())
            {
                shared.borrow_mut().err = Some(e);
                return false;
            }
            {
                let sh = shared.borrow();
                if sh.input.has_events() {
                    return true;
                }
                if sh.quit || sh.err.is_some() {
                    return false;
                }
            }
            if (editor.run_timers() | editor.run_jobs())
                && let Err(e) = editor.render(&mut *out.borrow_mut())
            {
                shared.borrow_mut().err = Some(e);
                return false;
            }
            let left = end.saturating_duration_since(Instant::now());
            if left.is_zero() {
                return false;
            }
            let timeout = match (Some(left), editor.timer_wait()) {
                (Some(a), Some(b)) => Some(a.min(b)),
                (a, b) => a.or(b),
            };
            let mut sh = shared.borrow_mut();
            sh.fed = false;
            if let Err(e) = el.borrow_mut().dispatch(timeout, &mut sh) {
                sh.err = Some(io::Error::other(e.to_string()));
                return false;
            }
        }
    })
}

/// `Editor::term_response` for each reply of the terminal that waits; true when there was one.
fn run_responses(shared: &RefCell<Shared>, editor: &mut Editor) -> bool {
    let taken = shared.borrow_mut().input.take_responses();
    for r in &taken {
        editor.term_response(r);
    }
    !taken.is_empty()
}

/// Gives an event to the editor; false when it asks to quit.
fn handle_event(editor: &mut Editor, ev: InEvent) -> bool {
    // `nvim_input`, `nvim_paste`, `nvim_ui_set_focus`: the first input after the process went on gives `VimResume`.
    editor.vim_suspend_resume(false);
    match ev {
        InEvent::Key(k) => {
            editor.user_active();
            editor.key(k)
        }
        InEvent::Mouse(m) => editor.mouse(m, Instant::now()),
        InEvent::Paste(text, phase) => {
            editor.paste_text(&text, phase);
            true
        }
        InEvent::Focus(gained) => {
            editor.focus(gained);
            true
        }
        // Not input (the main loop takes it before).
        InEvent::TermResponse(resp) => {
            editor.term_response(&resp);
            true
        }
    }
}

/// `suspend` gives the terminal back, stops the process and sets the terminal up again when it continues.
pub fn run(
    mut editor: Editor,
    out: BufWriter<Stdout>,
    mut mouse_on: bool,
    suspend: &dyn Fn() -> io::Result<()>,
    typed: &[u8],
) -> io::Result<u8> {
    let mut motion_on = false;
    let el: Loop = Rc::new(RefCell::new(
        EventLoop::try_new().map_err(|e| io::Error::other(e.to_string()))?,
    ));
    let handle = el.borrow().handle();
    let tty = add_tty(&handle)?;
    add_signal(&handle, signal_hook::consts::SIGWINCH, |st| {
        st.resized = true
    })?;
    add_signal(&handle, signal_hook::consts::SIGUSR1, |st| st.usr1 = true)?;
    // A job with output wakes the loop (`Editor::set_waker`): nothing polls for it.
    let (ping, ping_source) = calloop::ping::make_ping().map_err(io::Error::other)?;
    handle
        .insert_source(ping_source, |(), _, st: &mut Shared| st.woke = true)
        .map_err(|e| io::Error::other(e.to_string()))?;
    editor.set_waker(Arc::new(move || ping.ping()));
    let queued = if let Tty::Thread(t) = &tty {
        t.counter()
    } else {
        Arc::new(AtomicUsize::new(0))
    };
    if let Tty::Thread(t) = &tty {
        THREAD.with(|slot| *slot.borrow_mut() = Some(Rc::clone(t)));
    }
    let shared = Rc::new(RefCell::new(Shared {
        input: Input::default(),
        fed: false,
        woke: false,
        usr1: false,
        resized: true,
        quit: false,
        err: None,
        handle: handle.clone(),
        theme_pending: false,
    }));
    // The keys typed before the loop, in the middle of the terminal's replies at start.
    if !typed.is_empty() {
        shared.borrow_mut().feed(typed);
    }
    // Keys typed while the clipboard answer is read are taken as if the loop had read them.
    let clip_shared = Rc::clone(&shared);
    editor.set_clipboard_reader(move || {
        let mut typed = Vec::new();
        let text = crate::read_clipboard(&mut typed);
        if !typed.is_empty() {
            clip_shared.borrow_mut().feed(&typed);
        }
        text
    });
    let out = Rc::new(RefCell::new(out));
    editor.set_key_reader(key_reader(
        Rc::clone(&el),
        Rc::clone(&shared),
        Rc::clone(&out),
    ));
    editor.set_sleeper(sleeper(Rc::clone(&el), Rc::clone(&shared), Rc::clone(&out)));
    editor.set_waiter(waiter(Rc::clone(&el), Rc::clone(&shared), Rc::clone(&out)));
    editor.set_poller(poller(Rc::clone(&el), Rc::clone(&shared)));
    let (flush_out, flush_shared) = (Rc::clone(&out), Rc::clone(&shared));
    editor.set_flusher(Box::new(move |editor: &mut Editor| {
        // (Inside `render` the output is taken already: that frame comes right after the search.)
        if let Ok(mut out) = flush_out.try_borrow_mut()
            && let Err(e) = editor.render_flush(&mut *out)
        {
            flush_shared.borrow_mut().err = Some(e);
        }
    }));
    let mut idle = true;
    let mut quiet = false;
    // Frames drawn while input waits skip the syntax parse, but never for longer than `MAX_DEFER`: a flood of keys must not freeze the screen.
    let mut last_parsed = Instant::now();
    // Input that waits is handled without a frame (`Editor::settle`), for no more than `MAX_SKIP`: Neovim writes to the terminal when it
    // is about to wait for input, not after each key of a flood.
    let mut last_frame = Instant::now();
    let mut hold = PasteHold::default();
    // A frame was left out and none was drawn since: the loop must not wait for input longer than `MAX_SKIP` (a paste may stop half way).
    let mut skipped = false;
    // The size of the terminal as the last frame had it: a resize shows at the next frame, at most `MAX_SKIP` later.
    let mut size = crate::term::size()?;
    // When the last key came: `CursorHold` fires `'updatetime'` after it.
    let mut last_key = Instant::now();
    loop {
        {
            let mut sh = shared.borrow_mut();
            if let Some(e) = sh.err.take() {
                return Err(e);
            }
            if sh.quit {
                // The autocommands of leaving may read keys: the loop's state is let go first.
                drop(sh);
                editor.getout();
                return Ok(editor.exit_status());
            }
        }
        // Bytes that made no event (the middle of a paste, the start of a sequence) change nothing on the screen: no frame for them.
        if !mem::take(&mut quiet) {
            // The rest of a paste is on its way, though the tty has nothing now: the reads are 1 KiB each and come slower than the loop.
            let pasting = shared.borrow().input.pasting();
            let waiting = pasting || input_waiting(&shared.borrow(), &tty, &queued);
            // `screen_resize` (`VimResized`), then `normal_check`, `ins_redraw`: `CursorMoved`, `TextChanged`, `SafeState`... before the
            // screen is drawn.
            if mem::take(&mut shared.borrow_mut().resized)
                && let Ok((w, h)) = crate::term::size()
            {
                editor.check_resized(w.into(), h.into());
            }
            editor.main_loop_check(waiting);
            let defer = last_parsed.elapsed() < MAX_DEFER && waiting;
            editor.set_defer_parse(defer);
            if waiting && last_frame.elapsed() < MAX_SKIP && hold.holds() {
                // Text of a paste waits to be given: the editor is as the last frame left it, and the next frame will show it.
                skipped = true;
            } else if waiting && last_frame.elapsed() < MAX_SKIP && editor.can_settle(size.0.into())
            {
                editor.settle(size.0.into(), size.1.into());
                skipped = true;
            } else {
                skipped = false;
                hold.give(&mut editor, false);
                // A frame forced by `MAX_SKIP` does not search for a pattern while keys wait either.
                editor.set_input_waiting(waiting);
                editor.render(&mut *out.borrow_mut())?;
                size = crate::term::size()?;
                last_frame = Instant::now();
                if !defer {
                    last_parsed = last_frame;
                }
            }
            // The callbacks Neovim schedules run while it waits for a key; their changes are drawn at once.
            if editor.run_scheduled() {
                continue;
            }
        }
        // The keys of `nvim_input()` and the events of `nvim_input_mouse()` were queued before what the terminal sends now.
        let event = editor
            .pop_pending_input()
            .or_else(|| shared.borrow_mut().input.pop());
        // `nvim_ui_term_event`: an event of the loop, not input (no `VimResume`, no user activity, `CursorHold` still waits).
        if let Some(InEvent::TermResponse(resp)) = &event {
            editor.term_response(resp);
            continue;
        }
        if let Some(ev) = event {
            idle = false;
            last_key = Instant::now();
            if let InEvent::Paste(text, phase) = ev {
                let last = phase == 3 || phase == -1;
                hold.push(&mut editor, &text, last);
                // Nothing else changes with a piece of text: not the mouse, not the screen.
                continue;
            }
            hold.give(&mut editor, false);
            editor.set_input_waiting(input_waiting(&shared.borrow(), &tty, &queued));
            let go = handle_event(&mut editor, ev);
            editor.set_input_waiting(false);
            if !go {
                editor.getout();
                return Ok(editor.exit_status());
            }
            if let Some(HostRequest::Suspend) = editor.take_host_request() {
                editor.vim_suspend_resume(true);
                // What was drawn is on the screen; the editor's own state is not touched while the process is stopped.
                suspend()?;
                // The terminal may have another size now: no SIGWINCH came to a stopped process.
                shared.borrow_mut().resized = true;
                editor.resumed();
            }
            // `:set mouse=` turns the terminal's mouse reporting on or off.
            set_mouse(&mut mouse_on, editor.mouse_enabled())?;
            set_motion(&mut motion_on, editor.mouse_motion_wanted(), mouse_on)?;
            continue;
        }
        let base = if idle { None } else { Some(IDLE) };
        let esc = shared.borrow().esc_left(editor.keycode_wait());
        let timeout = match (editor.poll_timeout(base), esc) {
            (Some(a), Some(b)) => Some(a.min(b)),
            (a, b) => a.or(b),
        };
        let hold_left = editor.cursorhold_wait(last_key.elapsed());
        let timeout = match (timeout, hold_left) {
            (Some(a), Some(b)) => Some(a.min(b)),
            (a, b) => a.or(b),
        };
        let timeout = if skipped {
            Some(
                timeout
                    .map_or(MAX_SKIP, |t| t.min(MAX_SKIP))
                    .min(MAX_SKIP.saturating_sub(last_frame.elapsed()))
                    .max(Duration::from_millis(1)),
            )
        } else {
            timeout
        };
        {
            let mut sh = shared.borrow_mut();
            (sh.fed, sh.woke) = (false, false);
            el.borrow_mut()
                .dispatch(timeout, &mut sh)
                .map_err(|e| io::Error::other(e.to_string()))?;
            if sh.quit {
                // The autocommands of leaving may read keys: the loop's state is let go first.
                drop(sh);
                editor.getout();
                return Ok(editor.exit_status());
            }
            if std::mem::take(&mut sh.usr1) {
                drop(sh);
                editor.signal_au("SIGUSR1");
                continue;
            }
            if sh.fed {
                idle = false;
                quiet = !sh.input.has_events();
                continue;
            }
            if sh.woke {
                continue;
            }
            // Nothing came: a deadline passed.
            if sh.esc_left(editor.keycode_wait()) == Some(Duration::ZERO) {
                sh.input.flush();
                continue;
            }
        }
        // `'updatetime'` without a key (`K_CURSORHOLD`).
        if editor.cursorhold_wait(last_key.elapsed()) == Some(Duration::ZERO) {
            editor.cursorhold();
            continue;
        }
        idle |= editor.timed_out();
        if editor.quitting() {
            editor.getout();
            return Ok(editor.exit_status());
        }
    }
}
