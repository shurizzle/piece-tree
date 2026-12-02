//! Minimal vim-like terminal editor on top of `piece-tree`.

mod editor;
mod rc;
mod string_builder;

use std::{
    env,
    io::{self, BufWriter},
    path::PathBuf,
    process::ExitCode,
    time::Duration,
};
use std::time::Instant;
use std::io::Write;

use crossterm::{
    event::{self, Event, KeyEventKind},
    terminal,
};
use editor::{Background, Editor};
use terminal_colorsaurus::{QueryOptions, ThemeMode};

// The editor allocates on every key (frame layout, and the tree path when a version is kept):
// mimalloc makes each key 6-16% faster end to end on Linux/glibc (W8d) and edits 20-29% on macOS (D18).
// Miri cannot run mimalloc's C code.
#[cfg(not(miri))]
#[global_allocator]
static ALLOCATOR: mimalloc::MiMalloc = mimalloc::MiMalloc;

/// Quiet time after the last event before `Editor::idle` runs (once per quiet period).
const IDLE: Duration = Duration::from_secs(1);

/// How long `"+p` waits for the terminal's answer to the OSC 52 clipboard query.
#[cfg(unix)]
const CLIPBOARD_WAIT: Duration = Duration::from_millis(500);
/// How long the terminal has to answer the queries for its modes at start.
#[cfg(unix)]
const MODES_WAIT: Duration = Duration::from_millis(300);
/// Pause between reads of the tty while the clipboard answer is awaited (`rim -`).
#[cfg(unix)]
const CLIPBOARD_TICK: Duration = Duration::from_millis(5);

/// Longest a run of frames drawn without parsing the syntax tree (input waiting) may last before one parses.
const MAX_DEFER: Duration = Duration::from_millis(100);

/// How often a running background `:w` is checked for completion.
const SAVE_POLL: Duration = Duration::from_millis(50);


fn main() -> ExitCode {
    match run() {
        Ok(()) => ExitCode::SUCCESS,
        Err(e) => {
            eprintln!("rim: {e}");
            ExitCode::FAILURE
        }
    }
}

fn run() -> io::Result<()> {
    let mut args = env::args_os().skip(1).map(PathBuf::from);
    let mut stdin = || io::read_to_string(io::stdin());
    let mut editor = Editor::start(&mut args, &mut stdin)?;
    if let Ok((w, h)) = crossterm::terminal::size() {
        editor.set_size(w.into(), h.into());
    }
    // Asked before raw mode and the alternate screen: the query drives the terminal itself.
    if let Ok(ThemeMode::Light) = terminal_colorsaurus::theme_mode(QueryOptions::default()) {
        editor.set_background(Background::Light);
    }
    // A terminal that says it has RGB colors gets 'termguicolors' on, before the init file (which can turn it off).
    let rgb = |v: &str| v.contains("truecolor") || v.contains("24bit") || v.contains("-direct");
    if env::var("COLORTERM").is_ok_and(|v| rgb(&v)) || env::var("TERM").is_ok_and(|v| rgb(&v)) {
        editor.set_termguicolors(true);
    }
    // After the background, so `set bg=` wins; before the other files, which copy the options.
    if let Some(dir) = env::var_os("XDG_CONFIG_HOME").map(PathBuf::from).or_else(|| env::var_os("HOME").map(|h| PathBuf::from(h).join(".config"))) {
        editor.set_runtime(dir.join("rim"));
        editor.load_init(&dir.join("rim").join("init.vim"));
    }
    editor.open_rest(args, &mut stdin)?;
    editor.finish_start();
    #[cfg(unix)]
    editor.set_clipboard_reader(read_clipboard);
    let caps = editor::Caps::load(&editor::TermEnv::from_process());
    let _guard = TerminalGuard::enter(&caps)?;
    editor.set_terminal(caps);
    let (margins, sync) = probe_modes();
    editor.set_terminal_modes(margins, sync);
    let mut out = BufWriter::new(io::stdout());
    let mut idle = true;
    let mut mouse_on = false;
    set_mouse(&mut mouse_on, editor.mouse_enabled())?;
    // Frames drawn while input waits skip the syntax parse, but never for longer than `MAX_DEFER`: a flood of keys must not freeze the screen.
    let mut last_parsed = Instant::now();
    loop {
        let defer = last_parsed.elapsed() < MAX_DEFER && input_waiting()?;
        editor.set_defer_parse(defer);
        editor.render(&mut out)?;
        if !defer {
            last_parsed = Instant::now();
        }
        // The callbacks Neovim schedules run while it waits for a key; their changes are drawn at once.
        if editor.run_scheduled() {
            continue;
        }
        let saving = editor.saving();
        let base = if saving {
            Some(SAVE_POLL)
        } else if !idle {
            Some(IDLE)
        } else {
            None
        };
        if let Some(t) = editor.poll_timeout(base)
            && !event::poll(t)?
        {
            idle |= editor.timed_out(saving);
            continue;
        }
        idle = false;
        match event::read()? {
            Event::Key(key) if key.kind == KeyEventKind::Press && !editor.key(key) => return Ok(()),
            Event::Mouse(m) => editor.mouse(m, Instant::now()),
            Event::Paste(text) => editor.paste_text(&text),
            _ => {}
        }
        // `:set mouse=` turns the terminal's mouse reporting on or off.
        set_mouse(&mut mouse_on, editor.mouse_enabled())?;
    }
}

/// Mouse reporting by button events with SGR coordinates, as `tui_mouse_on` and `tui_mouse_off` of Neovim set them.
fn mouse_out(on: bool) -> io::Result<()> {
    let mut out = io::stdout();
    out.write_all(if on { b"\x1b[?1002h\x1b[?1006h" } else { b"\x1b[?1006l\x1b[?1002l" })?;
    out.flush()
}

/// Turns the terminal's mouse reporting on or off when `want` differs from `on`.
fn set_mouse(on: &mut bool, want: bool) -> io::Result<()> {
    if want != *on {
        if want { mouse_out(true)? } else { mouse_out(false)? }
        *on = want;
        #[cfg(unix)]
        MOUSE_ON.store(want, std::sync::atomic::Ordering::Relaxed);
    }
    Ok(())
}

/// Asks the terminal for the clipboard (OSC 52 query) and reads its answer from stdin. It runs
/// while a key is handled, when crossterm is not reading, so the reply does not reach the key
/// parser; keys typed meanwhile are dropped. None without an answer in `CLIPBOARD_WAIT` (a
/// terminal without OSC 52 reads, or with them disabled).
#[cfg(unix)]
fn read_clipboard() -> Option<String> {
    // Mouse reports arriving meanwhile would end up in the reply and be lost.
    let mouse = MOUSE_ON.load(std::sync::atomic::Ordering::Relaxed);
    if mouse {
        mouse_out(false).ok()?;
    }
    let _restore = Restore(mouse);
    query_terminal(b"\x1b]52;c;?\x07", CLIPBOARD_WAIT, editor::parse_osc52_reply)
}

/// What the terminal can do that its terminfo entry does not say: left and right margins (`DECSLRM`, mode 69) and synchronized output
/// (mode 2026), asked with `DECRQM` followed by a device attributes request, which every terminal answers, so that no answer to the
/// first means no (as Neovim's `terminfo_start`, which does not ask Terminal.app). `RIM_MARGINS=0|1` decides the margins instead.
fn probe_modes() -> (bool, bool) {
    #[cfg(unix)]
    let asked = if env::var("TERM_PROGRAM").as_deref() == Ok("Apple_Terminal") {
        None
    } else {
        query_terminal(b"\x1b[?69$p\x1b[?2026$p\x1b[c", MODES_WAIT, editor::parse_mode_reply)
    };
    #[cfg(not(unix))]
    let asked: Option<(bool, bool)> = None;
    let (margins, sync) = asked.unwrap_or((false, false));
    match env::var("RIM_MARGINS").as_deref() {
        Ok("0") => (false, sync),
        Ok("1") => (true, sync),
        _ => (margins, sync),
    }
}

/// Whether a key (or any input) waits to be read. `event::poll` with no wait does not see the bytes still in the kernel's buffer
/// (measured on macOS: never true while a 40 ms frame is drawn and a key arrives every 5 ms), so the terminal is asked too when stdin is
/// it (not for a tty opened by name, which `poll` reports ready at once on macOS: no answer then).
fn input_waiting() -> io::Result<bool> {
    if event::poll(Duration::ZERO)? {
        return Ok(true);
    }
    #[cfg(unix)]
    {
        use rustix::event::{PollFd, PollFlags, Timespec, poll};
        let stdin = io::stdin();
        if rustix::termios::isatty(&stdin) {
            let none = Timespec { tv_sec: 0, tv_nsec: 0 };
            return Ok(poll(&mut [PollFd::new(&stdin, PollFlags::IN)], Some(&none)).is_ok_and(|n| n > 0));
        }
    }
    Ok(false)
}

/// Writes `request` to the terminal and reads from stdin (or the tty when stdin is not one) until `parse` has an answer to what has
/// come so far; None when it has none in `wait`.
#[cfg(unix)]
fn query_terminal<T>(request: &[u8], wait: Duration, parse: impl Fn(&[u8]) -> Option<T>) -> Option<T> {
    use rustix::event::{PollFd, PollFlags, Timespec, poll};
    use std::os::fd::AsFd;
    let mut out = io::stdout();
    out.write_all(request).ok()?;
    out.flush().ok()?;
    // Standard input is the text itself after `rim -`: the terminal answers on the tty then.
    // `poll` does not work on a tty opened by name on macOS (it reports it ready at once), so
    // that one is read without blocking and retried until the deadline.
    let stdin = io::stdin();
    let tty = if rustix::termios::isatty(&stdin) { None } else { Some(std::fs::File::open("/dev/tty").ok()?) };
    if let Some(t) = &tty {
        rustix::io::ioctl_fionbio(t, true).ok()?;
    }
    let fd = tty.as_ref().map_or_else(|| stdin.as_fd(), |t| t.as_fd());
    let deadline = Instant::now() + wait;
    let mut reply = Vec::new();
    let mut buf = [0; 4096];
    loop {
        let left = deadline.checked_duration_since(Instant::now())?;
        let n = if tty.is_some() {
            match rustix::io::read(fd, &mut buf) {
                Err(rustix::io::Errno::AGAIN) => {
                    std::thread::sleep(CLIPBOARD_TICK.min(left));
                    continue;
                }
                n => n.ok()?,
            }
        } else {
            let timeout = Timespec { tv_sec: left.as_secs() as _, tv_nsec: left.subsec_nanos().into() };
            if poll(&mut [PollFd::new(&fd, PollFlags::IN)], Some(&timeout)).ok()? == 0 {
                return None;
            }
            rustix::io::read(fd, &mut buf).ok()?
        };
        if n == 0 {
            return None;
        }
        reply.extend_from_slice(&buf[..n]);
        if let Some(answer) = parse(&reply) {
            return Some(answer);
        }
    }
}

/// Whether the terminal reports the mouse (read by `read_clipboard`).
#[cfg(unix)]
static MOUSE_ON: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);

/// Turns mouse reporting back on when the clipboard read is over.
#[cfg(unix)]
struct Restore(bool);

#[cfg(unix)]
impl Drop for Restore {
    fn drop(&mut self) {
        if self.0 {
            let _ = mouse_out(true);
        }
    }
}

/// Restores the terminal on drop, including on panic.
struct TerminalGuard {
    /// What the terminal is given back with (`terminfo_stop`).
    leave: Vec<u8>,
}

impl TerminalGuard {
    fn enter(caps: &editor::Caps) -> io::Result<Self> {
        terminal::enable_raw_mode()?;
        let (enter, leave) = caps.enter_leave();
        let guard = Self { leave };
        let mut out = io::stdout();
        out.write_all(&enter)?;
        out.flush()?;
        Ok(guard)
    }
}

impl Drop for TerminalGuard {
    fn drop(&mut self) {
        let _ = mouse_out(false);
        let mut out = io::stdout();
        let _ = out.write_all(&self.leave).and_then(|()| out.flush());
        let _ = terminal::disable_raw_mode();
    }
}
