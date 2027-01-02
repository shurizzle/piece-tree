//! Minimal vim-like terminal editor on top of `piece-tree`.

mod editor;
mod evloop;
mod input;
mod keys;
mod rc;
mod string_builder;
mod term;
mod tty;

use std::io::Write;
use std::time::Instant;
use std::{
    env,
    io::{self, BufWriter},
    path::PathBuf,
    process::ExitCode,
    time::Duration,
};

use editor::Editor;
use input::{Reply, TuiEvent};

// The editor allocates on every key (frame layout, and the tree path when a version is kept):
// mimalloc makes each key 6-16% faster end to end on Linux/glibc (W8d) and edits 20-29% on macOS (D18).
// Miri cannot run mimalloc's C code.
#[cfg(not(miri))]
#[global_allocator]
static ALLOCATOR: mimalloc::MiMalloc = mimalloc::MiMalloc;

/// Quiet time after the last event before `Editor::idle` runs (once per quiet period).
const IDLE: Duration = Duration::from_secs(1);

/// How long `"+p` waits for the terminal's answer to the OSC 52 clipboard query.
const CLIPBOARD_WAIT: Duration = Duration::from_millis(500);
/// How long the terminal has to answer the query for its background at start (`vim.wait(100, ..)` of `detect_background`).
const BG_WAIT: Duration = Duration::from_millis(100);
/// How long the terminal has to answer the queries for its modes at start.
const MODES_WAIT: Duration = Duration::from_millis(300);
/// Pause between reads of the tty while the clipboard answer is awaited (`rim -`).
const CLIPBOARD_TICK: Duration = Duration::from_millis(5);

/// Longest a run of frames drawn without parsing the syntax tree (input waiting) may last before one parses.
const MAX_DEFER: Duration = Duration::from_millis(100);
/// Longest a run of events handled without drawing (input waiting: `Editor::settle`, not a frame) may last before one is drawn.
const MAX_SKIP: Duration = Duration::from_millis(30);

fn main() -> ExitCode {
    let r = run();
    // `vim_deltempdir`: what `tempname()` made goes, also after an error.
    editor::delete_tempdir();
    match r {
        Ok(code) => ExitCode::from(code),
        Err(e) => {
            eprintln!("rim: {e}");
            ExitCode::FAILURE
        }
    }
}

/// `-p[N]`: `Some(N)` (`0` alone) for the option, `None` for anything else (`get_number_arg`).
fn parse_dash_p(text: &str) -> Option<i64> {
    let rest = text.strip_prefix("-p")?;
    if !rest.bytes().all(|b| b.is_ascii_digit()) {
        return None;
    }
    Some(if rest.is_empty() {
        0
    } else {
        rest.parse().unwrap_or(i64::MAX)
    })
}

fn run() -> io::Result<u8> {
    // `command_line_scan`: `-d` is diff mode, `-i` the ShaDa file, `-n` disables swap files,
    // `-r`/`-L` recovery mode, `-p[N]` tab pages, `-c`/`+cmd`/`--cmd` commands, `--` ends the options.
    let (mut diff, mut no_swap, mut recovery, mut files, mut options, mut shadafile) = (
        false,
        false,
        false,
        Vec::<PathBuf>::new(),
        true,
        None::<String>,
    );
    let mut tabs: Option<i64> = None;
    // `-e`/`-E`: Ex mode (`params.exmode`); rim reads stdin only for `-`, so `-E` (`input_istext`) is `-e`.
    let mut exmode = false;
    let (mut commands, mut pre_commands) = (Vec::<String>::new(), Vec::<String>::new());
    let mut argv = env::args_os().skip(1);
    while let Some(a) = argv.next() {
        let text = a.to_string_lossy().into_owned();
        if options && a == "-d" {
            diff = true;
        } else if options && (a == "-e" || a == "-E") {
            exmode = true;
        } else if options && (a == "-es" || a == "-Es" || (exmode && a == "-")) {
            // shortcut: `-es` and `-e -` (`silent_mode`, `vim._core.exmode.run()` over stdin) are not ported, when batch Ex scripts are needed
            return Err(io::Error::new(
                io::ErrorKind::Unsupported,
                format!("{text}: silent Ex mode is not supported"),
            ));
        } else if options && let Some(n) = parse_dash_p(&text) {
            tabs = Some(n);
        } else if options && a == "-n" {
            no_swap = true;
        } else if options && (a == "-r" || a == "-L") {
            recovery = true;
        } else if options && a == "--" {
            options = false;
        } else if options && a == "-i" {
            let Some(v) = argv.next() else {
                return Err(io::Error::new(
                    io::ErrorKind::InvalidInput,
                    "Argument missing after: \"-i\"",
                ));
            };
            shadafile = Some(v.to_string_lossy().into_owned());
        } else if options && a == "-c" {
            let Some(v) = argv.next() else {
                return Err(io::Error::new(
                    io::ErrorKind::InvalidInput,
                    "Argument missing after: \"-c\"",
                ));
            };
            commands.push(v.to_string_lossy().into_owned());
        } else if options && a == "--cmd" {
            let Some(v) = argv.next() else {
                return Err(io::Error::new(
                    io::ErrorKind::InvalidInput,
                    "Argument missing after: \"--cmd\"",
                ));
            };
            pre_commands.push(v.to_string_lossy().into_owned());
        } else if options && text.starts_with("-c") && text.len() > 2 {
            commands.push(text[2..].to_string());
        } else if options && text.starts_with('+') {
            commands.push(if text == "+" {
                "$".into()
            } else {
                text[1..].to_string()
            });
        } else {
            let mut p = PathBuf::from(a);
            // A directory after a file in diff mode is the file of the same name in it.
            if diff && p.is_dir() && files.first().is_some_and(|f| !f.is_dir()) {
                p.push(files[0].file_name().unwrap_or_default());
            }
            files.push(p);
        }
    }
    let no_files = files.is_empty();
    // `-p` alone: one tab page per file (`GARGCOUNT`); `-p0` is the same (`window_count == 0`).
    let tab_count = tabs.map(|n| {
        if n == 0 {
            files.iter().filter(|p| p.as_os_str() != "-").count() as i64
        } else {
            n
        }
    });
    let mut args = files.into_iter();
    let mut stdin = || io::read_to_string(io::stdin());
    let mut editor = Editor::start(&mut args, &mut stdin)?;
    // `_core/defaults.lua` runs before the arguments: with a terminal it makes no `nvim.tty.attach`.
    let stdout_tty = rustix::termios::isatty(io::stdout());
    if stdout_tty {
        editor.tty_startup();
    }
    // `set_init_2`: over a slow connection the terminal is not asked for its colors.
    if env::var_os("NVIM_NOTTYFAST").is_some() {
        editor.set_nottyfast();
    }
    if let Some(n) = tab_count {
        editor.set_start_tabs(n);
    }
    if no_swap {
        editor.set_updatecount(0);
    }
    if recovery {
        editor.set_recoverymode();
    }
    if let Some(first) = commands.first() {
        editor.set_swapcommand(first);
    }
    editor.enable_swap();
    for c in &pre_commands {
        editor.run_cmdline(c);
    }
    if let Some(f) = shadafile {
        editor.set_shadafile(f);
    }
    editor.enable_shada();
    if diff {
        editor.diff_mode_init();
    }
    if let Ok((w, h)) = term::size() {
        editor.set_size(w.into(), h.into());
    }
    // The keys typed before the loop reads the tty: the queries keep them for it.
    let mut typed = Vec::new();
    // Before the alternate screen, in raw mode while it is asked (the answer has no line end).
    // The terminal as the TUI sees it (`ui.rgb` is its `term_has_truecolor`).
    let caps = editor::Caps::load(&editor::TermEnv::from_process());
    // `_core/defaults.lua` with a terminal: the background, then 'termguicolors' (set at `VimEnter`, unless the init file set it).
    if stdout_tty {
        if editor.ttyfast() {
            probe_background(&mut editor, &mut typed);
        }
        let colorterm = env::var("COLORTERM").ok();
        let mut queries = editor.detect_termguicolors(caps.rgb, colorterm.as_deref());
        // The SGR of the query sets a background color; Neovim's TUI has cleared its screen before, rim's clears it after: the
        // terminal answers the DECRQSS first, then goes back to its colors.
        if !queries.is_empty() {
            queries.extend_from_slice(b"\x1b[0m");
        }
        let mut out = io::stdout();
        let _ = out.write_all(&queries).and_then(|()| out.flush());
        editor.tty_progress();
    }
    // After the background, so `set bg=` wins; before the other files, which copy the options.
    if let Some(dir) = env::var_os("XDG_CONFIG_HOME")
        .map(PathBuf::from)
        .or_else(|| env::var_os("HOME").map(|h| PathBuf::from(h).join(".config")))
    {
        editor.set_runtime(dir.join("rim"));
        editor.load_init(&dir.join("rim").join("init.vim"));
    }
    editor.shada_read_startup();
    if recovery && no_files {
        let text = editor.recover_list_string();
        eprint!("{text}");
        return Ok(0);
    }
    editor.open_rest(args, &mut stdin)?;
    if diff {
        editor.diff_mode_windows();
    }
    if recovery {
        // `create_windows` with `no_wait_return` set: the messages wait once, at the end.
        editor.hold_wait_return(true);
        let ok = editor.swap_recover(true);
        editor.hold_wait_return(false);
        if !ok {
            return Ok(1);
        }
    } else if !editor.swap_after_start() {
        return Ok(1);
    }
    // Ex starts at the last line of the file.
    if exmode {
        editor.exmode_start_cursor();
    }
    editor.finish_start_commands();
    // `exe_commands` before `VimEnter`.
    for c in &commands {
        editor.run_cmdline(c);
    }
    if !editor.quitting() {
        editor.enter();
    }
    // Interactive Ex mode (`-e`/`-E`): the `[Ex mode]` window before the main loop.
    if exmode && !editor.quitting() {
        editor.run_cmdline("exmode");
    }
    if editor.quitting() {
        return Ok(editor.exit_status());
    }
    let guard = TerminalGuard::enter(&caps, nsterm())?;
    editor.set_terminal(caps);
    // `do_autocmd_uienter_all`, after `VimEnter`.
    editor.ui_enter(true);
    let (margins, sync) = probe_modes(&mut typed);
    editor.set_terminal_modes(margins, sync);
    let out = BufWriter::new(io::stdout());
    let mut mouse_on = false;
    set_mouse(&mut mouse_on, editor.mouse_enabled())?;
    evloop::run(editor, out, mouse_on, &|| guard.suspend(), &typed)
}

/// Mouse reporting by button events with SGR coordinates, as `tui_mouse_on` and `tui_mouse_off` of Neovim set them.
fn mouse_out(on: bool) -> io::Result<()> {
    let mut out = io::stdout();
    out.write_all(if on {
        b"\x1b[?1002h\x1b[?1006h"
    } else {
        b"\x1b[?1006l\x1b[?1002l"
    })?;
    out.flush()
}

/// Turns the terminal's mouse reporting on or off when `want` differs from `on`.
fn set_mouse(on: &mut bool, want: bool) -> io::Result<()> {
    if want != *on {
        if want {
            mouse_out(true)?
        } else {
            mouse_out(false)?
        }
        *on = want;
        MOUSE_ON.store(want, std::sync::atomic::Ordering::Relaxed);
    }
    Ok(())
}

/// Mouse reporting of the pointer without a button too (`?1003`) while a menu is open: it follows the pointer (`mousemoveevent`). Turning it off
/// leaves the reporting by button events that `set_mouse` asked for.
fn set_motion(on: &mut bool, want: bool, mouse: bool) -> io::Result<()> {
    if want != *on {
        let mut out = io::stdout();
        out.write_all(match (want, mouse) {
            (true, _) => &b"\x1b[?1003h"[..],
            (false, true) => b"\x1b[?1003l\x1b[?1002h",
            (false, false) => b"\x1b[?1003l",
        })?;
        out.flush()?;
        *on = want;
    }
    Ok(())
}

/// Asks the terminal for the clipboard (OSC 52 query) and reads its answer from stdin. It runs
/// while a key is handled, when the loop is not reading, so the reply does not reach the key
/// parser; keys typed meanwhile go to `typed`. None without an answer in `CLIPBOARD_WAIT` (a
/// terminal without OSC 52 reads, or with them disabled).
fn read_clipboard(typed: &mut Vec<u8>) -> Option<String> {
    // Mouse reports arriving meanwhile would end up in the reply and be lost.
    let mouse = MOUSE_ON.load(std::sync::atomic::Ordering::Relaxed);
    if mouse {
        mouse_out(false).ok()?;
    }
    let _restore = Restore(mouse);
    // The thread that reads the tty does not take the answer.
    let _hold = evloop::hold();
    let mut text = None;
    query_terminal(
        b"\x1b]52;c;?\x07",
        CLIPBOARD_WAIT,
        |r| match editor::parse_osc52_reply(r) {
            Some(t) => {
                text = Some(t);
                (false, true)
            }
            None => (true, false),
        },
        typed,
    );
    text
}

/// `nsterm` of `terminfo_start`: Terminal.app, which does not take `DECRQM`.
fn nsterm() -> bool {
    env::var("TERM_PROGRAM").is_ok_and(|p| p.contains("Apple_Terminal"))
        || env::var("TERM").is_ok_and(|t| {
            t.strip_prefix("nsterm")
                .is_some_and(|r| r.is_empty() || r.starts_with('-'))
        })
}

/// `tui_query_bg_color`: the background color of the terminal, and a status report after it (the answers are `TermResponse`s).
pub fn query_bg_color() {
    let mut out = io::stdout();
    let _ = out
        .write_all(b"\x1b]11;?\x07\x1b[5n")
        .and_then(|()| out.flush());
}

/// The terminal sends theme updates (mode 2031, turned on when it said it has them): they are turned off when it is given back.
pub static THEME_UPDATES: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);

/// What the terminal can do that its terminfo entry does not say: left and right margins (`DECSLRM`, mode 69) and synchronized output
/// (mode 2026), asked with `DECRQM` followed by a device attributes request, which every terminal answers, so that no answer to the
/// first means no (as Neovim's `terminfo_start`, which does not ask Terminal.app). `RIM_MARGINS=0|1` decides the margins instead.
fn probe_modes(typed: &mut Vec<u8>) -> (bool, bool) {
    // `tui_handle_term_mode`: set, reset and permanently set are yes; not recognized and permanently reset are no.
    let mut modes = (false, false);
    if !nsterm() {
        query_terminal(
            b"\x1b[?69$p\x1b[?2026$p\x1b[c",
            MODES_WAIT,
            |r| match input::reply_event(r) {
                Reply::Tui(TuiEvent::Mode(69, state)) => {
                    modes.0 = matches!(state, 1..=3);
                    (false, false)
                }
                Reply::Tui(TuiEvent::Mode(2026, state)) => {
                    modes.1 = matches!(state, 1..=3);
                    (false, false)
                }
                // The device attributes, which every terminal answers, end it; they are a `TermResponse` too.
                Reply::Term(t) if t.starts_with("\x1b[?") && t.ends_with('c') => (true, true),
                Reply::Drop => (true, true),
                _ => (true, false),
            },
            typed,
        );
    }
    let (margins, sync) = modes;
    match env::var("RIM_MARGINS").as_deref() {
        Ok("0") => (false, sync),
        Ok("1") => (true, sync),
        _ => (margins, sync),
    }
}

/// `detect_background(true, ..)` of Neovim's `_core/defaults.lua` at startup, with a terminal: the persistent `TermResponse` handler
/// that sets 'background' from the color of the terminal, then `OSC 11` and a status report, whose answer ends the wait of `BG_WAIT`
/// (the answers all go to `TermResponse`, as `vim.wait` runs the events). No answer to the status report is `E1568`, unless `NVIM_TEST`
/// is set.
fn probe_background(editor: &mut Editor, typed: &mut Vec<u8>) {
    let Ok(_raw) = term::RawMode::enter() else {
        return;
    };
    editor.detect_background(true);
    query_terminal(
        b"\x1b]11;?\x07\x1b[5n",
        BG_WAIT,
        |r| match input::reply_event(r) {
            Reply::Term(t) => {
                editor.term_response(&t);
                (false, editor.dsr_answered())
            }
            _ => (true, false),
        },
        typed,
    );
    if !editor.dsr_answered() && env::var_os("NVIM_TEST").is_none() {
        editor.warn_no_dsr();
    }
}

/// Writes `request` to the terminal and reads from stdin (or the tty when stdin is not one) until `on_reply` says it is done, or `wait`
/// is over (false then). Each reply of the terminal goes to `on_reply`, which says whether it is not its own (forward: it goes to `typed`
/// as it came, for the loop) and whether it was the last one awaited; the keys typed meanwhile go to `typed`, in order with them.
fn query_terminal(
    request: &[u8],
    wait: Duration,
    mut on_reply: impl FnMut(&[u8]) -> (bool, bool),
    typed: &mut Vec<u8>,
) -> bool {
    let mut pending = Vec::new();
    let done = read_replies(request, wait, &mut on_reply, typed, &mut pending);
    // The start of a sequence that did not become a reply is typed too.
    typed.append(&mut pending);
    done
}

/// Takes the replies out of `pending` (`query_terminal`): what is left in it is the start of one that is not whole; all of it goes to
/// `typed` once the last reply awaited came.
fn take_replies(
    pending: &mut Vec<u8>,
    on_reply: &mut impl FnMut(&[u8]) -> (bool, bool),
    typed: &mut Vec<u8>,
) -> bool {
    let (mut used, mut done) = (0, false);
    for piece in input::pieces(pending) {
        match piece {
            input::Piece::Keys(k) => {
                typed.extend_from_slice(k);
                used += k.len();
            }
            input::Piece::Reply(r) => {
                let (forward, last) = on_reply(r);
                if forward {
                    typed.extend_from_slice(r);
                }
                used += r.len();
                if last {
                    done = true;
                    break;
                }
            }
            input::Piece::Partial(_) => {}
        }
    }
    if done {
        typed.extend_from_slice(&pending[used..]);
        used = pending.len();
    }
    pending.drain(..used);
    done
}

fn read_replies(
    request: &[u8],
    wait: Duration,
    on_reply: &mut impl FnMut(&[u8]) -> (bool, bool),
    typed: &mut Vec<u8>,
    pending: &mut Vec<u8>,
) -> bool {
    use rustix::event::{PollFd, PollFlags, Timespec, poll};
    use std::os::fd::AsFd;
    let mut out = io::stdout();
    if out.write_all(request).and_then(|()| out.flush()).is_err() {
        return false;
    }
    // Standard input is the text itself after `rim -`: the terminal answers on the tty then.
    // `poll` does not work on a tty opened by name on macOS (it reports it ready at once), so
    // that one is read without blocking and retried until the deadline.
    let stdin = io::stdin();
    let tty = if rustix::termios::isatty(&stdin) {
        None
    } else {
        match std::fs::File::open("/dev/tty") {
            Ok(t) => Some(t),
            Err(_) => return false,
        }
    };
    if let Some(t) = &tty
        && rustix::io::ioctl_fionbio(t, true).is_err()
    {
        return false;
    }
    let fd = tty.as_ref().map_or_else(|| stdin.as_fd(), |t| t.as_fd());
    let deadline = Instant::now() + wait;
    let mut buf = [0; 4096];
    loop {
        let Some(left) = deadline.checked_duration_since(Instant::now()) else {
            return false;
        };
        let n = if tty.is_some() {
            match rustix::io::read(fd, &mut buf) {
                Err(rustix::io::Errno::AGAIN) => {
                    std::thread::sleep(CLIPBOARD_TICK.min(left));
                    continue;
                }
                Ok(n) => n,
                Err(_) => return false,
            }
        } else {
            let timeout = Timespec {
                tv_sec: left.as_secs() as _,
                tv_nsec: left.subsec_nanos().into(),
            };
            match poll(&mut [PollFd::new(&fd, PollFlags::IN)], Some(&timeout)) {
                Ok(0) | Err(_) => return false,
                Ok(_) => {}
            }
            match rustix::io::read(fd, &mut buf) {
                Ok(n) => n,
                Err(_) => return false,
            }
        };
        if n == 0 {
            return false;
        }
        pending.extend_from_slice(&buf[..n]);
        if take_replies(pending, on_reply, typed) {
            return true;
        }
    }
}

/// Whether the terminal reports the mouse (read by `read_clipboard`).
static MOUSE_ON: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);

/// Turns mouse reporting back on when the clipboard read is over.
struct Restore(bool);

impl Drop for Restore {
    fn drop(&mut self) {
        if self.0 {
            let _ = mouse_out(true);
        }
    }
}

/// Restores the terminal on drop, including on panic.
struct TerminalGuard {
    /// What the terminal is set up with (`terminfo_start`), and what it is given back with (`terminfo_stop`).
    enter: Vec<u8>,
    leave: Vec<u8>,
    /// Given back when a cursor color was set (`CURSOR_COLORED`).
    reset_color: Vec<u8>,
    /// Given back last, when the guard is dropped (fields drop after `Drop::drop`).
    _raw: term::RawMode,
}

impl TerminalGuard {
    fn enter(caps: &editor::Caps, nsterm: bool) -> io::Result<Self> {
        let raw = term::RawMode::enter()?;
        let (mut enter, leave) = caps.enter_leave();
        // `terminfo_start`: whether the terminal has theme updates (mode 2031; Terminal.app takes no `DECRQM`), and its background
        // color, asked again at each start and resume (a theme change while stopped sent nothing).
        if !nsterm {
            enter.extend_from_slice(b"\x1b[?2031$p");
        }
        enter.extend_from_slice(b"\x1b]11;?\x07\x1b[5n");
        let guard = Self {
            enter: enter.clone(),
            leave,
            reset_color: caps.reset_cursor_color(),
            _raw: raw,
        };
        let mut out = io::stdout();
        out.write_all(&enter)?;
        out.flush()?;
        Ok(guard)
    }
}

impl TerminalGuard {
    /// `terminfo_stop`: the way out, with the color of the cursor given back if it was changed.
    fn give_back(&self, out: &mut impl Write) -> io::Result<()> {
        // `terminfo_disable`: the theme updates first, so that none comes after.
        if THEME_UPDATES.swap(false, std::sync::atomic::Ordering::Relaxed) {
            out.write_all(b"\x1b[?2031l")?;
        }
        out.write_all(&self.leave)?;
        if editor::CURSOR_COLORED.swap(false, std::sync::atomic::Ordering::Relaxed) {
            out.write_all(&self.reset_color)?;
        }
        out.flush()
    }

    /// `:stop`, `Ctrl-Z` (`tui_suspend`): the terminal is given back, the process stops as a shell job (`SIGTSTP` to its group, as `kill(0, ..)`
    /// in Neovim) and, when it continues, the terminal is set up again (the mouse as it was).
    fn suspend(&self) -> io::Result<()> {
        let mouse = MOUSE_ON.load(std::sync::atomic::Ordering::Relaxed);
        if mouse {
            mouse_out(false)?;
        }
        let mut out = io::stdout();
        self.give_back(&mut out)?;
        self._raw.suspend()?;
        let stopped = rustix::process::kill_current_process_group(rustix::process::Signal::TSTP);
        self._raw.resume()?;
        out.write_all(&self.enter)?;
        out.flush()?;
        if mouse {
            mouse_out(true)?;
        }
        stopped.map_err(io::Error::from)
    }
}

impl Drop for TerminalGuard {
    fn drop(&mut self) {
        let _ = mouse_out(false);
        let mut out = io::stdout();
        let _ = self.give_back(&mut out);
    }
}

#[cfg(test)]
mod cli_tests {
    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn a_query_takes_its_own_replies_and_gives_the_rest_back() {
        let mut seen = Vec::new();
        let mut on_reply = |r: &[u8]| {
            seen.push(r.to_vec());
            match r {
                b"\x1b[?69;2$y" => (false, false),
                b"\x1b[0n" => (false, true),
                _ => (true, false),
            }
        };
        let (mut pending, mut typed) = (
            b"a\x1b[?69;2$yb\x1b]11;rgb:0/0/0\x07c\x1b]11".to_vec(),
            Vec::new(),
        );
        assert!(!super::take_replies(
            &mut pending,
            &mut on_reply,
            &mut typed
        ));
        // Keys and the replies it does not take go on in order; the start of a reply waits.
        assert_eq!(typed, b"ab\x1b]11;rgb:0/0/0\x07c");
        assert_eq!(pending, b"\x1b]11");
        pending.extend_from_slice(b";?\x07d\x1b[0ne\x1b[?1$y");
        typed.clear();
        assert!(super::take_replies(&mut pending, &mut on_reply, &mut typed));
        // After the last reply awaited, all of it is typed as it came.
        assert_eq!(typed, b"\x1b]11;?\x07de\x1b[?1$y");
        assert!(pending.is_empty());
        assert_eq!(seen.len(), 4);
    }

    #[test]
    fn dash_p_takes_an_optional_number() {
        assert_eq!(super::parse_dash_p("-p"), Some(0));
        assert_eq!(super::parse_dash_p("-p0"), Some(0));
        assert_eq!(super::parse_dash_p("-p3"), Some(3));
        assert_eq!(super::parse_dash_p("-p12"), Some(12));
        assert_eq!(super::parse_dash_p("-p2x"), None);
        assert_eq!(super::parse_dash_p("-p-1"), None);
        assert_eq!(super::parse_dash_p("-o"), None);
    }
}
