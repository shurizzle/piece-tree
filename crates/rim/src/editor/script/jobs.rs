//! Jobs and channels: `jobstart()`, `jobwait()`, `jobstop()`, `jobpid()`, `jobresize()`, `chansend()`,
//! `chanclose()`, `wait()` and `nvim_get_chan_info()` (`eval/funcs.c`, `channel.c`, `event/proc.c`).
//!
//! A job is a `std::process::Command` with pipe or pty handles; the readers, the writing side and the
//! `wait()` of the child are threads that push events on a queue the editor drains (`Editor::run_jobs`,
//! from `run_scheduled`, the key reader of `getchar()`/prompts, `:sleep` and `jobwait()`). A thread
//! wakes the calloop loop through the editor's waker (`Editor::set_waker`).

use std::collections::{HashMap, VecDeque};
use std::fs::File;
use std::io::{Read, Write};
use std::os::fd::{AsFd, OwnedFd};
use std::process::{Child, Command, Stdio};
use std::sync::Arc;
use std::time::{Duration, Instant};

use parking_lot::Mutex;
use rustix::event::{PollFd, PollFlags};
use rustix::fs::{Mode, OFlags};
use rustix::io::{FdFlags, fcntl_setfd};
use rustix::process::{Pid, Signal, kill_process_group, setsid};
use rustix::pty::{OpenptFlags, grantpt, openpt, ptsname, unlockpt};
use rustix::termios::Winsize;

use super::value::Dict;
use super::{Value, timers, value::DictMap};
use crate::editor::Editor;

type Waker = Arc<dyn Fn() + Send + Sync>;

enum Event {
    Data {
        id: u64,
        stream: u8,
        bytes: Vec<u8>,
    },
    Eof {
        id: u64,
        stream: u8,
    },
    Exit {
        id: u64,
        status: i64,
    },
    /// `proc_close_handles` was queued: the callbacks of what came before it run first.
    Flush,
    Free {
        id: u64,
    },
}

#[derive(Default)]
struct Shared {
    events: VecDeque<Event>,
    exit_status: HashMap<u64, i64>,
    wake: Option<Waker>,
}

fn push(shared: &Arc<Mutex<Shared>>, ev: Event) {
    push_all(shared, vec![ev]);
}

/// Queues events at once: the editor never takes a part of them.
fn push_all(shared: &Arc<Mutex<Shared>>, evs: Vec<Event>) {
    if evs.is_empty() {
        return;
    }
    let wake = {
        let mut s = shared.lock();
        s.events.extend(evs);
        s.wake.clone()
    };
    if let Some(w) = wake {
        w();
    }
}

/// A stream owned by the process or the pty master (`stream` 0 stdout, 1 stderr).
type Writer = Arc<Mutex<Option<Box<dyn Write + Send>>>>;

struct Reader {
    cb: Option<Value>,
    buffered: bool,
    /// The Dictionary of the options when a buffered stream has no callback (`reader.self`).
    self_dict: Option<Dict>,
    /// `callback_reader_set`: a callback or the options dict gets the data.
    active: bool,
    buffer: Vec<u8>,
    eof: bool,
    closed: bool,
    kind: &'static str,
}

impl Reader {
    fn new(kind: &'static str) -> Self {
        Self {
            cb: None,
            buffered: false,
            self_dict: None,
            active: false,
            buffer: Vec::new(),
            eof: false,
            closed: false,
            kind,
        }
    }
}

struct Job {
    id: u64,
    argv: Vec<String>,
    pty: bool,
    tty_name: Option<String>,
    pid: i32,
    detach: bool,
    stopping: bool,
    status: Option<i64>,
    stdin: Writer,
    stdin_closed: bool,
    out: Reader,
    err: Reader,
    on_exit: Option<Value>,
    exit_reported: bool,
    master: Option<OwnedFd>,
}

pub(in crate::editor) struct Jobs {
    shared: Arc<Mutex<Shared>>,
    jobs: Vec<Job>,
    next_id: u64,
}

impl Default for Jobs {
    fn default() -> Self {
        // Channel 1 (stdio) and 2 (stderr) exist before the first job.
        Self {
            shared: Arc::new(Mutex::new(Shared::default())),
            jobs: Vec::new(),
            next_id: 3,
        }
    }
}

impl Drop for Jobs {
    fn drop(&mut self) {
        for j in &self.jobs {
            if j.detach || j.stopping || j.status.is_some() {
                continue;
            }
            if let Some(pid) = Pid::from_raw(j.pid) {
                let _ = kill_process_group(pid, Signal::TERM);
            }
        }
    }
}

impl Jobs {
    pub(in crate::editor) fn set_waker(&self, wake: Waker) {
        self.shared.lock().wake = Some(wake);
    }

    fn find(&self, id: u64) -> Option<&Job> {
        self.jobs.iter().find(|j| j.id == id)
    }
}

/// `buffer_to_tv_list`: a List of the lines of `buf` (`['']` when empty); a NUL in one becomes a NL.
pub(in crate::editor) fn buffer_to_tv_list(buf: &[u8]) -> Value {
    fn line(b: &[u8]) -> Value {
        let bytes: Vec<u8> = b.iter().map(|&c| if c == 0 { b'\n' } else { c }).collect();
        super::bytestr::str_value(&bytes)
    }
    let mut items = vec![line(&[])];
    if !buf.is_empty() {
        let mut start = 0;
        while start < buf.len() {
            match buf[start..].iter().position(|&c| c == b'\n') {
                Some(i) => {
                    let end = start + i;
                    // Append to the last item when the line is not empty (`encode_list_write`).
                    let piece = line(&buf[start..end]);
                    let last = items.pop().expect("the first item");
                    let joined = match (last, piece) {
                        (Value::Str(a), Value::Str(b)) => {
                            let mut v = a.to_string();
                            v.push_str(&b);
                            Value::Str(v.into())
                        }
                        (a, b) => Value::Str(format!("{}{}", a.text(), b.text()).into()),
                    };
                    items.push(joined);
                    items.push(line(&[]));
                    start = end + 1;
                }
                None => {
                    let piece = line(&buf[start..]);
                    let last = items.pop().expect("the first item");
                    let joined = match (last, piece) {
                        (Value::Str(a), Value::Str(b)) => {
                            let mut v = a.to_string();
                            v.push_str(&b);
                            Value::Str(v.into())
                        }
                        (a, b) => Value::Str(format!("{}{}", a.text(), b.text()).into()),
                    };
                    items.push(joined);
                    start = buf.len();
                }
            }
        }
    }
    Value::list(items)
}

impl Editor {
    /// Runs the job events queued by the reader and waiter threads: data, EOF, exit and the freeing of
    /// an exited job (the next batch). True when something ran (the screen is drawn again).
    pub fn run_jobs(&mut self) -> bool {
        self.run_jobs_inner(true)
    }

    /// `jobwait()` leaves the free events for the next turn of the main loop (`main_loop.events`).
    fn run_jobs_inner(&mut self, allow_free: bool) -> bool {
        let (batch, deferred): (Vec<Event>, Vec<Event>) = {
            let mut s = self.jobs.shared.lock();
            let all: Vec<Event> = std::mem::take(&mut s.events).into_iter().collect();
            if allow_free {
                (all, Vec::new())
            } else {
                all.into_iter()
                    .partition(|e| !matches!(e, Event::Free { .. }))
            }
        };
        if !deferred.is_empty() {
            let mut s = self.jobs.shared.lock();
            for e in deferred.into_iter().rev() {
                s.events.push_front(e);
            }
        }
        if batch.is_empty() {
            return false;
        }
        let mut touched: Vec<u64> = Vec::new();
        for ev in batch {
            match ev {
                Event::Data {
                    id,
                    stream: s,
                    bytes,
                } => {
                    let Some(j) = self.jobs.jobs.iter_mut().find(|j| j.id == id) else {
                        continue;
                    };
                    let r = if s == 0 { &mut j.out } else { &mut j.err };
                    if r.closed {
                        continue;
                    }
                    if r.active {
                        r.buffer.extend_from_slice(&bytes);
                        if !touched.contains(&id) {
                            touched.push(id);
                        }
                    }
                }
                Event::Eof { id, stream: s } => {
                    let Some(j) = self.jobs.jobs.iter_mut().find(|j| j.id == id) else {
                        continue;
                    };
                    let r = if s == 0 { &mut j.out } else { &mut j.err };
                    if !r.closed {
                        r.eof = true;
                        if !touched.contains(&id) {
                            touched.push(id);
                        }
                    }
                }
                Event::Exit { id, status } => {
                    if let Some(j) = self.jobs.jobs.iter_mut().find(|j| j.id == id) {
                        j.status = Some(status);
                        j.stdin_closed = true;
                        let _ = j.stdin.lock().take();
                        if !touched.contains(&id) {
                            touched.push(id);
                        }
                    }
                }
                Event::Free { id } => {
                    self.jobs.jobs.retain(|j| j.id != id);
                }
                Event::Flush => {
                    for id in std::mem::take(&mut touched) {
                        self.job_callbacks(id);
                    }
                }
            }
        }
        for id in touched {
            self.job_callbacks(id);
        }
        true
    }

    fn job_callbacks(&mut self, id: u64) {
        let Some(pos) = self.jobs.jobs.iter().position(|j| j.id == id) else {
            return;
        };
        // stdout then stderr (`channel_reader_callbacks` twice).
        for which in 0..2u8 {
            let (cb, buffered, self_dict, active, eof, closed, kind) = {
                let j = &self.jobs.jobs[pos];
                let r = if which == 0 { &j.out } else { &j.err };
                (
                    r.cb.clone(),
                    r.buffered,
                    r.self_dict.clone(),
                    r.active,
                    r.eof,
                    r.closed,
                    r.kind,
                )
            };
            if !active || closed {
                if active && closed {
                    let j = &mut self.jobs.jobs[pos];
                    let r = if which == 0 { &mut j.out } else { &mut j.err };
                    r.buffer.clear();
                    r.eof = false;
                }
                continue;
            }
            if buffered {
                if !eof {
                    continue;
                }
                let data = {
                    let j = &mut self.jobs.jobs[pos];
                    let r = if which == 0 { &mut j.out } else { &mut j.err };
                    r.eof = false;
                    std::mem::take(&mut r.buffer)
                };
                let list = buffer_to_tv_list(&data);
                if let Some(cb) = cb {
                    self.call_job_cb(
                        cb,
                        vec![Value::Int(id as i64), list, Value::Str(kind.into())],
                    );
                } else if let Some(d) = self_dict {
                    let exists = d.borrow().contains_key(kind);
                    if exists {
                        self.error(format!("E5210: dict key '{kind}' already set for buffered stream in channel {id}"));
                    } else {
                        d.borrow_mut().insert(kind.into(), list);
                    }
                }
            } else {
                let (data, eof) = {
                    let j = &mut self.jobs.jobs[pos];
                    let r = if which == 0 { &mut j.out } else { &mut j.err };
                    let eof = r.eof;
                    r.eof = false;
                    (std::mem::take(&mut r.buffer), eof)
                };
                if !data.is_empty() {
                    let list = buffer_to_tv_list(&data);
                    if let Some(cb) = cb.clone() {
                        self.call_job_cb(
                            cb,
                            vec![Value::Int(id as i64), list, Value::Str(kind.into())],
                        );
                    }
                }
                if eof && let Some(cb) = cb {
                    let list = buffer_to_tv_list(&[]);
                    self.call_job_cb(
                        cb,
                        vec![Value::Int(id as i64), list, Value::Str(kind.into())],
                    );
                }
            }
        }
        // The exit callback and then the free event.
        let (status, on_exit, reported) = {
            let Some(pos) = self.jobs.jobs.iter().position(|j| j.id == id) else {
                return;
            };
            let j = &self.jobs.jobs[pos];
            (j.status, j.on_exit.clone(), j.exit_reported)
        };
        if let Some(st) = status
            && !reported
        {
            if let Some(pos) = self.jobs.jobs.iter().position(|j| j.id == id) {
                self.jobs.jobs[pos].exit_reported = true;
            }
            if let Some(cb) = on_exit {
                self.call_job_cb(
                    cb,
                    vec![
                        Value::Int(id as i64),
                        Value::Int(st),
                        Value::Str("exit".into()),
                    ],
                );
            }
            // `free_channel_event` of the next tick of the main loop.
            push(&self.jobs.shared, Event::Free { id });
        }
    }

    fn call_job_cb(&mut self, cb: Value, args: Vec<Value>) {
        if self.scripts.callback_depth as i64 > self.buf.opts.maxfuncdepth {
            self.error("E169: Command too recursive");
            return;
        }
        let save_did_emsg = self.scripts.did_emsg;
        let saved_range = self.scripts.call_range;
        let lnum = self.win.line + 1;
        self.scripts.call_range = (lnum, lnum);
        self.scripts.callback_depth += 1;
        let r = self.call_value(&cb, args, None);
        self.scripts.callback_depth -= 1;
        self.scripts.call_range = saved_range;
        if let Err(m) = r
            && !m.is_empty()
        {
            self.error(m);
        }
        self.scripts.did_emsg = save_did_emsg;
    }

    /// Whether any job channel or event is left (the loop has something to wait for).
    pub fn has_jobs(&self) -> bool {
        !self.jobs.jobs.is_empty() || !self.jobs.shared.lock().events.is_empty()
    }

    fn job_by_id(&self, id: i64) -> Option<&Job> {
        u64::try_from(id).ok().and_then(|id| self.jobs.find(id))
    }
}

/// `callback_from_typval` of a Dictionary option (`tv_dict_get_callback`): a Func, Partial or String;
/// `self` of a dict function is the options (or the caller's self), and the value may be respecified
/// as the result of `set_selfdict`.
fn opt_callback(e: &mut Editor, opts: &Dict, key: &str) -> Result<Option<Value>, ()> {
    let Some(v) = opts.borrow().get(key).cloned() else {
        return Ok(None);
    };
    if !matches!(v, Value::Func(_) | Value::Partial(_) | Value::Str(_)) {
        e.error("E6000: Argument is not a function or function name");
        return Err(());
    }
    let v = e.set_selfdict(v, opts.clone());
    match timers::callback_from_typval(e, &v) {
        Some(Some(cb)) => Ok(Some(cb)),
        Some(None) => Ok(None),
        None => Err(()),
    }
}

/// `tv_dict_get_number`: a missing key is 0, a type error gives a message and 0.
fn opt_number(e: &mut Editor, opts: &Dict, key: &str) -> i64 {
    match opts.borrow().get(key).cloned() {
        Some(v) => e.nr(&v),
        None => 0,
    }
}

/// `tv_dict_get_string`: missing is None; a type error gives its message and an empty string.
fn opt_string(e: &mut Editor, opts: &Dict, key: &str) -> Option<String> {
    opts.borrow().get(key).cloned().map(|v| e.tv_str(&v))
}

/// `tv_to_argv`
fn cmd_argv(e: &mut Editor, v: &Value) -> Result<Option<Vec<String>>, ()> {
    match v {
        Value::List(l) => {
            let items = l.borrow().to_vec();
            if items.is_empty() {
                e.error("E474: Invalid argument");
                return Err(());
            }
            let Some(prog) = e.str_chk(&items[0]) else {
                return Err(());
            };
            let Some(exe) = super::morefuncs::find_exe(&prog) else {
                e.error(format!(
                    "E475: Invalid value for argument cmd: '{prog}' is not executable"
                ));
                return Ok(None);
            };
            let mut argv = vec![exe.to_string_lossy().into_owned()];
            for x in &items[1..] {
                let Some(s) = e.str_chk(x) else {
                    return Err(());
                };
                argv.push(s);
            }
            Ok(Some(argv))
        }
        Value::Str(_) => {
            let cmd = e.tv_str(v);
            Ok(Some(e.shell_argv(&cmd)))
        }
        _ => {
            e.error("E475: Invalid argument: expected String or List");
            Err(())
        }
    }
}

/// `save_tv_as_string`: None for nothing to send; Err after an error message (a buffer that is not there).
fn save_tv_as_string(e: &mut Editor, v: &Value) -> Result<Option<Vec<u8>>, ()> {
    match v {
        Value::Int(n) => {
            let Some(b) = usize::try_from(*n).ok().and_then(|id| e.buffer(id)) else {
                e.error(format!("E86: Buffer {n} does not exist"));
                return Err(());
            };
            let text = b.doc.text();
            let mut out = Vec::new();
            for i in 0..text.line_count() {
                out.extend(
                    text.line(i)
                        .to_string()
                        .bytes()
                        .map(|c| if c == b'\n' { 0 } else { c }),
                );
                out.push(b'\n');
            }
            Ok((!out.is_empty()).then_some(out))
        }
        Value::List(l) => {
            let items = l.borrow().to_vec();
            let mut out = Vec::new();
            for (i, x) in items.iter().enumerate() {
                let s = e.tv_str(x);
                out.extend(
                    super::bytestr::decode(&s)
                        .iter()
                        .map(|&c| if c == b'\n' { 0 } else { c }),
                );
                if i + 1 < items.len() {
                    out.push(b'\n');
                }
            }
            Ok((!out.is_empty()).then_some(out))
        }
        Value::Blob(b) => {
            let bytes = b.borrow().bytes.clone();
            Ok((!bytes.is_empty()).then_some(bytes))
        }
        Value::None => Ok(None),
        v => match e.str_chk(v) {
            Some(s) => Ok((!s.is_empty()).then(|| super::bytestr::decode(&s).into_owned())),
            None => Err(()),
        },
    }
}

/// `create_environment`
fn create_environment(
    e: &mut Editor,
    job_env: Option<&Dict>,
    clear_env: bool,
    pty: bool,
    term_name: Option<&str>,
) -> Result<Vec<(String, String)>, ()> {
    let mut env: HashMap<String, String> = HashMap::new();
    if !clear_env {
        for (k, v) in std::env::vars() {
            env.insert(k, v);
        }
        if pty {
            for k in [
                "COLUMNS",
                "LINES",
                "TERMCAP",
                "COLORFGBG",
                "COLORTERM",
                "VIM",
                "VIMRUNTIME",
            ] {
                env.remove(k);
            }
            if e.buf.opts.termguicolors {
                env.insert("COLORTERM".into(), "truecolor".into());
            }
        }
    }
    if pty {
        env.remove("TERM");
        env.insert("TERM".into(), term_name.unwrap_or("ansi").to_string());
    }
    // `set_nvim_addr`: v:servername, when it has one.
    if let Some(Value::Str(s)) = e.vim_vars.borrow().get("servername").cloned()
        && !s.is_empty()
    {
        env.remove("NVIM");
        env.insert("NVIM".into(), s.to_string());
    }
    if let Some(je) = job_env {
        let items: Vec<(String, Value)> = je
            .borrow()
            .iter()
            .map(|(k, v)| (k.to_string(), v.clone()))
            .collect();
        for (k, v) in items {
            let s = e.tv_str(&v);
            env.remove(&k);
            env.insert(k, s);
        }
    }
    if pty {
        // required_env_vars is empty on unix.
    }
    Ok(env.into_iter().collect())
}

/// Spawns the pty's master/slave pair with the given size.
fn open_pty(width: u16, height: u16) -> std::io::Result<(OwnedFd, OwnedFd, String)> {
    let master = openpt(OpenptFlags::RDWR | OpenptFlags::NOCTTY).map_err(std::io::Error::from)?;
    grantpt(&master).map_err(std::io::Error::from)?;
    unlockpt(&master).map_err(std::io::Error::from)?;
    let name = ptsname(&master, Vec::new()).map_err(std::io::Error::from)?;
    let slave = rustix::fs::open(
        name.as_c_str(),
        OFlags::RDWR | OFlags::NOCTTY,
        Mode::empty(),
    )
    .map_err(std::io::Error::from)?;
    let _ = fcntl_setfd(&master, FdFlags::CLOEXEC);
    let _ = fcntl_setfd(&slave, FdFlags::CLOEXEC);
    let ws = Winsize {
        ws_row: height,
        ws_col: width,
        ws_xpixel: 0,
        ws_ypixel: 0,
    };
    let _ = rustix::termios::tcsetwinsize(&slave, ws);
    Ok((master, slave, name.to_string_lossy().into_owned()))
}

/// One reader thread for all the streams of a job, polled together in stream order (stdout, then
/// stderr): the order of the callbacks and of the EOFs is that of the descriptors. Once `exited` is
/// readable (the process was reaped), it does what `proc_close_handles` does: `flush_stream` reads
/// what is left without waiting, sends the EOF a child that keeps the stream open (a grandchild) would
/// hold back, and the streams close.
fn spawn_readers(
    shared: Arc<Mutex<Shared>>,
    id: u64,
    mut files: Vec<(u8, File)>,
    exited: OwnedFd,
    pty: bool,
) -> std::thread::JoinHandle<()> {
    std::thread::spawn(move || {
        let mut buf = [0u8; 8192];
        // Reads the ready streams; true when a read got bytes.
        // Reads the ready streams; true when a read got bytes. Like `uv__read`, a stream is read until it has nothing
        // more for now (32 reads at most), so its data and the EOF behind them come in the same pass; the events of a
        // pass go out together, the data before the EOFs (what the scheduled channel event of a libuv iteration sees).
        let mut read_ready =
            |files: &mut Vec<(u8, File)>, ready: Vec<usize>, flushed: &mut [usize]| -> bool {
                let mut got = false;
                let mut done = vec![false; files.len()];
                let mut data = Vec::new();
                let mut eofs = Vec::new();
                for i in ready {
                    let (stream, f) = &mut files[i];
                    let s = *stream;
                    for _ in 0..32 {
                        match f.read(&mut buf) {
                            Err(e) if e.kind() == std::io::ErrorKind::Interrupted => {
                                got = true;
                                continue;
                            }
                            Ok(0) | Err(_) => {
                                done[i] = true;
                                eofs.push(Event::Eof { id, stream: s });
                                break;
                            }
                            Ok(n) => {
                                got = true;
                                flushed[usize::from(s)] += n;
                                data.push(Event::Data {
                                    id,
                                    stream: s,
                                    bytes: buf[..n].to_vec(),
                                });
                            }
                        }
                        let mut one = [PollFd::new(&*f, PollFlags::IN)];
                        let more = rustix::event::poll(
                            &mut one,
                            Some(&rustix::event::Timespec::default()),
                        )
                        .is_ok_and(|_| {
                            one[0].revents().intersects(
                                PollFlags::IN | PollFlags::HUP | PollFlags::ERR | PollFlags::NVAL,
                            )
                        });
                        if !more {
                            break;
                        }
                    }
                }
                data.append(&mut eofs);
                push_all(&shared, data);
                for i in (0..files.len()).rev() {
                    if done[i] {
                        files.remove(i);
                    }
                }
                got
            };
        let poll = |files: &Vec<(u8, File)>, stop: Option<&OwnedFd>, timeout| {
            let mut fds: Vec<PollFd<'_>> = files
                .iter()
                .map(|(_, f)| PollFd::new(f, PollFlags::IN))
                .collect();
            if let Some(x) = stop {
                fds.push(PollFd::new(x, PollFlags::IN));
            }
            rustix::event::poll(&mut fds, timeout).map(|_| {
                fds.iter()
                    .map(|p| {
                        p.revents().intersects(
                            PollFlags::IN | PollFlags::HUP | PollFlags::ERR | PollFlags::NVAL,
                        )
                    })
                    .collect::<Vec<bool>>()
            })
        };
        let zero = rustix::event::Timespec::default();
        let mut flushed = [0usize; 2];
        while !files.is_empty() {
            let ready = match poll(&files, Some(&exited), None) {
                Ok(r) => r,
                Err(rustix::io::Errno::INTR) => continue,
                Err(_) => return,
            };
            let stop = ready[files.len()];
            let ready = (0..files.len()).filter(|&i| ready[i]).collect();
            read_ready(&mut files, ready, &mut flushed);
            if stop {
                break;
            }
        }
        flushed = [0; 2];
        // `flush_stream`: no more than the system buffer size of the socket after the exit (`uv_recv_buffer_size`,
        // `ARENA_BLOCK_SIZE` when it fails); a pty master has no limit.
        let mut max = [0usize; 2];
        for (s, f) in &files {
            max[usize::from(*s)] = rustix::net::sockopt::socket_recv_buffer_size(f).unwrap_or(4096);
        }
        push(&shared, Event::Flush);
        // `flush_stream`: stdout, then stderr, until a poll brings nothing new.
        for s in 0..2u8 {
            loop {
                if !files.iter().any(|(x, _)| *x == s) {
                    break;
                }
                if !pty && flushed[usize::from(s)] >= max[usize::from(s)] {
                    break;
                }
                let ready = match poll(&files, None, Some(&zero)) {
                    Ok(r) => r,
                    Err(rustix::io::Errno::INTR) => continue,
                    Err(_) => return,
                };
                let before = flushed[usize::from(s)];
                let ready = (0..files.len()).filter(|&k| ready[k]).collect();
                read_ready(&mut files, ready, &mut flushed);
                if let Some(i) = files.iter().position(|(x, _)| *x == s)
                    && flushed[usize::from(s)] == before
                {
                    files.remove(i);
                    push(&shared, Event::Eof { id, stream: s });
                    break;
                }
            }
        }
    })
}

pub(super) fn f_jobstart(e: &mut Editor, a: &[Value]) -> Value {
    // shortcut: no `ChanOpen`/`ChanInfo` (Neovim 0.13 `channel.c`), port them with the channel info of `nvim_get_chan_info()`.
    if e.check_secure() {
        return Value::Int(0);
    }
    let argv = match cmd_argv(e, &a[0]) {
        Ok(Some(argv)) => argv,
        Ok(None) => return Value::Int(-1),
        Err(()) => return Value::Int(0),
    };
    if let Some(v) = a.get(1)
        && !matches!(v, Value::Dict(_))
    {
        e.error("E475: Invalid argument: expected dictionary");
        return Value::Int(0);
    }
    let opts = match a.get(1) {
        Some(Value::Dict(d)) => Some(d.clone()),
        _ => None,
    };
    let mut detach = false;
    let mut pty = false;
    let mut term = false;
    let mut clear_env = false;
    let mut stdin_null = false;
    let mut on_stdout = None;
    let mut on_stderr = None;
    let mut on_exit = None;
    let mut out_buffered = false;
    let mut err_buffered = false;
    let mut cwd: Option<String> = None;
    let mut env_dict: Option<Dict> = None;
    let mut width = 0i64;
    let mut height = 0i64;
    let mut term_name: Option<String> = None;
    if let Some(d) = &opts {
        let (de, rp, te, pt, ce) = (
            opt_number(e, d, "detach") != 0,
            opt_number(e, d, "rpc") != 0,
            opt_number(e, d, "term") != 0,
            opt_number(e, d, "pty") != 0,
            opt_number(e, d, "clear_env") != 0,
        );
        let rpc = rp;
        detach = de;
        term = te;
        pty = term || pt;
        clear_env = ce;
        let _overlapped = opt_number(e, d, "overlapped");
        if let Some(s) = opt_string(e, d, "stdin") {
            if s == "null" {
                stdin_null = true;
            } else if s != "pipe" {
                e.error(format!("E475: Invalid value for argument stdin: {s}"));
            }
        }
        let term_val = d.borrow().get("term").cloned();
        if let Some(tv) = term_val
            && !matches!(tv, Value::Bool(_))
        {
            e.error("E475: Invalid argument: 'term' must be Boolean");
            return Value::Int(0);
        }
        if pty && rpc {
            e.error("E475: Invalid argument: job cannot have both 'pty' and 'rpc' options set");
            return Value::Int(0);
        }
        if let Some(s) = opt_string(e, d, "cwd")
            && !s.is_empty()
        {
            if !std::path::Path::new(&s).is_dir() {
                e.error("E475: Invalid argument: expected valid directory");
                return Value::Int(0);
            }
            cwd = Some(s);
        }
        if let Some(v) = d.borrow().get("env").cloned() {
            match v {
                Value::Dict(ed) => env_dict = Some(ed),
                _ => {
                    e.error("E475: Invalid argument: env");
                    return Value::Int(0);
                }
            }
        }
        match opt_callback(e, d, "on_stdout") {
            Ok(v) => on_stdout = v,
            Err(()) => return Value::Int(0),
        }
        match opt_callback(e, d, "on_stderr") {
            Ok(v) => on_stderr = v,
            Err(()) => return Value::Int(0),
        }
        match opt_callback(e, d, "on_exit") {
            Ok(v) => on_exit = v,
            Err(()) => return Value::Int(0),
        }
        out_buffered = opt_number(e, d, "stdout_buffered") != 0;
        err_buffered = opt_number(e, d, "stderr_buffered") != 0;
        width = opt_number(e, d, "width");
        height = opt_number(e, d, "height");
        if pty {
            term_name = opt_string(e, d, "TERM").or_else(|| Some("ansi".into()));
        }
    }
    if term {
        e.error("E475: Invalid argument: 'term' is not supported");
        return Value::Int(0);
    }
    if pty && detach {
        e.error("E475: Invalid argument: terminal/pty job cannot be detached");
        return Value::Int(0);
    }
    let env_map =
        match create_environment(e, env_dict.as_ref(), clear_env, pty, term_name.as_deref()) {
            Ok(env) => env,
            Err(()) => return Value::Int(0),
        };

    // The streams that are read: a callback, or the options dictionary for a buffered stream.
    let make_reader =
        |kind: &'static str, cb: &Option<Value>, buffered: bool, opts: &Option<Dict>| -> Reader {
            let mut r = Reader::new(kind);
            r.buffered = buffered;
            r.cb = cb.clone();
            if buffered && cb.is_none() {
                r.self_dict = opts.clone();
            }
            r.active = buffered || cb.is_some();
            r
        };
    let out = make_reader("stdout", &on_stdout, out_buffered, &opts);
    let mut err = make_reader("stderr", &on_stderr, err_buffered, &opts);
    if pty {
        // A pty has one stream: stderr goes to the master too.
        err.active = false;
        err.cb = None;
        err.self_dict = None;
    }
    // pty: always reads the master (its output drains even without a callback).
    let pty_read = pty;
    let width = if width > 0 { width as u16 } else { 80 };
    let height = if height > 0 { height as u16 } else { 24 };

    // The parent's ends of the socket pairs of stdin, stdout and stderr, in that order.
    let mut parent: Vec<OwnedFd> = Vec::new();
    let (master, slave, tty_name) = if pty {
        match open_pty(width, height) {
            Ok(x) => (Some(x.0), Some(x.1), Some(x.2)),
            Err(err) => {
                e.error(format!(
                    "E903: Process failed to start: {err}: \"{}\"",
                    argv[0]
                ));
                return Value::Int(-1);
            }
        }
    } else {
        (None, None, None)
    };
    let mut cmd = Command::new(&argv[0]);
    cmd.args(&argv[1..]);
    if let Some(d) = &cwd {
        cmd.current_dir(d);
    }
    cmd.env_clear();
    cmd.envs(env_map);
    if let Some(slave) = &slave {
        let s0 = slave
            .as_fd()
            .try_clone_to_owned()
            .expect("a dup of the pty");
        let s1 = slave
            .as_fd()
            .try_clone_to_owned()
            .expect("a dup of the pty");
        let s2 = slave
            .as_fd()
            .try_clone_to_owned()
            .expect("a dup of the pty");
        cmd.stdin(Stdio::from(s0));
        cmd.stdout(Stdio::from(s1));
        cmd.stderr(Stdio::from(s2));
        use std::os::unix::process::CommandExt;
        // SAFETY: `pre_exec` runs after fork in the child; `setsid` and `ioctl_tiocsctty` are
        // async-signal-safe system calls and touch no Rust state.
        unsafe {
            cmd.pre_exec(|| {
                setsid().map_err(std::io::Error::from)?;
                rustix::process::ioctl_tiocsctty(std::io::stdin()).map_err(std::io::Error::from)?;
                Ok(())
            });
        }
    } else {
        use std::os::unix::process::CommandExt;
        cmd.process_group(0);
        // libuv's `UV_CREATE_PIPE` is a socket pair (`uv__process_init_stdio`), not a pipe.
        let mut pair = |want: bool| -> Stdio {
            if !want {
                return Stdio::null();
            }
            let (ours, theirs) = rustix::net::socketpair(
                rustix::net::AddressFamily::UNIX,
                rustix::net::SocketType::STREAM,
                rustix::net::SocketFlags::empty(),
                None,
            )
            .expect("a socket pair");
            let _ = fcntl_setfd(&ours, FdFlags::CLOEXEC);
            let _ = fcntl_setfd(&theirs, FdFlags::CLOEXEC);
            parent.push(ours);
            Stdio::from(theirs)
        };
        cmd.stdin(pair(!stdin_null));
        cmd.stdout(pair(out.active));
        cmd.stderr(pair(err.active));
    }
    let mut child: Child = match cmd.spawn() {
        Ok(c) => c,
        Err(err) => {
            let mut msg = err.to_string();
            if let Some((m, _)) = msg.split_once(" (os error ") {
                msg = m.to_string();
            }
            if err.raw_os_error() == Some(libc::ENOENT) {
                msg = "no such file or directory".into();
            }
            e.error(format!(
                "E903: Process failed to start: {msg}: \"{}\"",
                argv[0]
            ));
            return Value::Int(-1);
        }
    };
    let pid = child.id() as i32;
    drop(slave);
    let id = e.jobs.next_id;
    e.jobs.next_id = e.jobs.next_id.wrapping_add(1);

    let shared = Arc::clone(&e.jobs.shared);
    let stdin: Writer = Arc::new(Mutex::new(None));
    let mut stdin_closed = false;
    let mut files: Vec<(u8, File)> = Vec::new();
    if pty {
        let m = master.as_ref().expect("the pty master");
        if !stdin_null {
            let f = File::from(m.as_fd().try_clone_to_owned().expect("a dup of the master"));
            *stdin.lock() = Some(Box::new(f));
        } else {
            stdin_closed = true;
        }
        let r = File::from(m.as_fd().try_clone_to_owned().expect("a dup of the master"));
        files.push((0, r));
    } else {
        let mut parent = parent.into_iter();
        if !stdin_null {
            let w = File::from(parent.next().expect("the stdin pair"));
            *stdin.lock() = Some(Box::new(w));
        } else {
            stdin_closed = true;
        }
        if out.active {
            files.push((0, File::from(parent.next().expect("the stdout pair"))));
        }
        if err.active {
            files.push((1, File::from(parent.next().expect("the stderr pair"))));
        }
    }
    let (exited_r, exited_w) = rustix::pipe::pipe().expect("a pipe");
    let _ = fcntl_setfd(&exited_r, FdFlags::CLOEXEC);
    let _ = fcntl_setfd(&exited_w, FdFlags::CLOEXEC);
    let reader = spawn_readers(Arc::clone(&shared), id, files, exited_r, pty);
    let shared2 = Arc::clone(&e.jobs.shared);
    std::thread::spawn(move || {
        let status = match child.wait() {
            Ok(s) => s.code().map_or_else(
                || {
                    use std::os::unix::process::ExitStatusExt;
                    128 + i64::from(s.signal().unwrap_or(0))
                },
                i64::from,
            ),
            Err(_) => -1,
        };
        // `on_proc_exit` -> `proc_close_handles`: the reader flushes and closes the streams, then the
        // exit event comes (`decref` -> `proc_close_event`).
        let _ = rustix::io::write(&exited_w, b"x");
        let _ = reader.join();
        shared2.lock().exit_status.insert(id, status);
        push(&shared2, Event::Exit { id, status });
    });
    let job = Job {
        id,
        argv,
        pty,
        tty_name,
        pid,
        detach,
        stopping: false,
        status: None,
        stdin,
        stdin_closed,
        out,
        err,
        on_exit,
        exit_reported: false,
        master,
    };
    let _ = pty_read;
    e.jobs.jobs.push(job);
    Value::Int(id as i64)
}

pub(super) fn f_jobstop(e: &mut Editor, a: &[Value]) -> Value {
    if e.check_secure() {
        return Value::Int(0);
    }
    let Value::Int(id) = a[0] else {
        e.error("E474: Invalid argument");
        return Value::Int(0);
    };
    let Some(j) = e.job_by_id(id) else {
        return Value::Int(0);
    };
    if j.stopping || j.status.is_some() {
        return Value::Int(0);
    }
    let pty = j.pty;
    let pid = j.pid;
    let Some(pos) = e.jobs.jobs.iter().position(|j| j.id == id as u64) else {
        return Value::Int(0);
    };
    e.jobs.jobs[pos].stopping = true;
    if let Some(pid) = Pid::from_raw(pid) {
        if pty {
            let _ = kill_process_group(pid, Signal::HUP);
        } else {
            let _ = kill_process_group(pid, Signal::TERM);
        }
    }
    Value::Int(1)
}

pub(super) fn f_jobpid(e: &mut Editor, a: &[Value]) -> Value {
    if e.check_secure() {
        return Value::Int(0);
    }
    let Value::Int(id) = a[0] else {
        e.error("E474: Invalid argument");
        return Value::Int(0);
    };
    match e.job_by_id(id) {
        Some(j) if !j.stopping && j.status.is_none() => Value::Int(j.pid as i64),
        Some(_) | None => {
            if id == 2 {
                e.error("E900: Invalid channel id: not a job");
            } else {
                e.error("E900: Invalid channel id");
            }
            Value::Int(0)
        }
    }
}

pub(super) fn f_jobresize(e: &mut Editor, a: &[Value]) -> Value {
    if e.check_secure() {
        return Value::Int(0);
    }
    let (Value::Int(id), Value::Int(w), Value::Int(h)) = (a[0].clone(), a[1].clone(), a[2].clone())
    else {
        e.error("E474: Invalid argument");
        return Value::Int(0);
    };
    let Some(j) = e.job_by_id(id) else {
        if id == 2 {
            e.error("E900: Invalid channel id: not a job");
        } else {
            e.error("E900: Invalid channel id");
        }
        return Value::Int(0);
    };
    if j.stopping || j.status.is_some() {
        e.error("E900: Invalid channel id");
        return Value::Int(0);
    }
    if !j.pty {
        e.error("E904: channel is not a pty");
        return Value::Int(0);
    }
    if let Some(m) = &j.master {
        let ws = Winsize {
            ws_row: h as u16,
            ws_col: w as u16,
            ws_xpixel: 0,
            ws_ypixel: 0,
        };
        let _ = rustix::termios::tcsetwinsize(m, ws);
    }
    Value::Int(1)
}

pub(super) fn f_jobwait(e: &mut Editor, a: &[Value]) -> Value {
    if e.check_secure() {
        return Value::Int(0);
    }
    let Value::List(ids) = &a[0] else {
        e.error("E474: Invalid argument");
        return Value::Int(0);
    };
    if let Some(v) = a.get(1)
        && !matches!(v, Value::Int(_))
    {
        e.error("E474: Invalid argument");
        return Value::Int(0);
    }
    let ids = ids.borrow().to_vec();
    let timeout = match a.get(1) {
        Some(Value::Int(n)) if *n >= 0 => Some(Duration::from_millis(*n as u64)),
        _ => None,
    };
    let deadline = timeout.map(|d| Instant::now() + d);
    // Validate every job first (`f_jobwait` sets jobs[i] before waiting for any of them).
    let mut plan = Vec::new();
    for item in &ids {
        let Some(u) = (match item {
            Value::Int(id) => u64::try_from(*id).ok(),
            _ => None,
        }) else {
            plan.push(None);
            continue;
        };
        let info = e
            .jobs
            .jobs
            .iter()
            .find(|j| j.id == u)
            .map(|j| (j.stopping, j.status));
        match info {
            Some((true, _)) => {
                // `proc_wait(.., -1, NULL)`: wait for the process without running its callbacks.
                loop {
                    if e.jobs.shared.lock().exit_status.contains_key(&u) {
                        break;
                    }
                    std::thread::sleep(Duration::from_millis(1));
                }
                plan.push(None);
            }
            Some((false, Some(_))) | None => plan.push(None),
            Some((false, None)) => plan.push(Some(u)),
        }
    }
    let mut rv = Vec::new();
    for item in plan {
        let Some(u) = item else {
            rv.push(Value::Int(-3));
            continue;
        };
        if deadline.is_some_and(|d| Instant::now() >= d) {
            rv.push(Value::Int(-1));
            continue;
        }
        loop {
            e.run_jobs_inner(false);
            if let Some(j) = e.jobs.jobs.iter().find(|j| j.id == u)
                && let Some(st) = j.status
            {
                rv.push(Value::Int(st));
                break;
            }
            if deadline.is_some_and(|d| Instant::now() >= d) {
                rv.push(Value::Int(-1));
                break;
            }
            std::thread::sleep(Duration::from_millis(1));
        }
    }
    Value::list(rv)
}

pub(super) fn f_chansend(e: &mut Editor, a: &[Value]) -> Value {
    if e.check_secure() {
        return Value::Int(0);
    }
    let Value::Int(id) = a[0] else {
        e.error("E474: Invalid argument");
        return Value::Int(0);
    };
    if a.len() < 2 {
        e.error("E474: Invalid argument");
        return Value::Int(0);
    }
    let data = match save_tv_as_string(e, &a[1]) {
        Ok(Some(d)) => d,
        Ok(None) => return Value::Int(0),
        Err(()) => return Value::Int(0),
    };
    let idu = u64::try_from(id).unwrap_or(u64::MAX);
    if idu == 2 {
        let mut err = std::io::stderr();
        return match err.write_all(&data) {
            Ok(()) => Value::Int(data.len() as i64),
            Err(_) => Value::Int(0),
        };
    }
    let Some(pos) = e.jobs.jobs.iter().position(|j| j.id == idu) else {
        e.error("E900: Invalid channel id");
        return Value::Int(0);
    };
    let closed = e.jobs.jobs[pos].stdin_closed;
    if closed {
        e.error("Can't send data to closed stream");
        return Value::Int(0);
    }
    let w = e.jobs.jobs[pos].stdin.clone();
    let mut guard = w.lock();
    let Some(writer) = guard.as_mut() else {
        e.error("Can't send data to closed stream");
        return Value::Int(0);
    };
    match writer.write_all(&data) {
        Ok(()) => Value::Int(data.len() as i64),
        Err(_) => Value::Int(0),
    }
}

pub(super) fn f_chanclose(e: &mut Editor, a: &[Value]) -> Value {
    // shortcut: no `ChanClose` (Neovim 0.13 `channel.c`), port it with `ChanOpen` where a channel is freed.
    if e.check_secure() {
        return Value::Int(0);
    }
    if !matches!(a[0], Value::Int(_)) || a.get(1).is_some_and(|v| !matches!(v, Value::Str(_))) {
        e.error("E474: Invalid argument");
        return Value::Int(0);
    }
    let Value::Int(id) = a[0] else { unreachable!() };
    let mut part = "all";
    if let Some(Value::Str(s)) = a.get(1) {
        match s.as_ref() {
            "stdin" | "stdout" | "stderr" | "rpc" => part = s.as_ref(),
            other => {
                e.error(format!("Invalid channel stream \"{other}\""));
                return Value::Int(0);
            }
        }
    }
    if id == 2 {
        if part == "rpc" {
            e.error("E906: invalid stream for channel");
            return Value::Int(0);
        }
        return Value::Int(1);
    }
    let idu = u64::try_from(id).ok();
    if let Some(pos) = idu.and_then(|u| e.jobs.jobs.iter().position(|j| j.id == u)) {
        if part == "rpc" {
            e.error("E906: invalid stream for channel");
            return Value::Int(0);
        }
        let j = &mut e.jobs.jobs[pos];
        if part == "stdin" || part == "all" {
            j.stdin_closed = true;
            let _ = j.stdin.lock().take();
        }
        if part == "stdout" || part == "all" {
            j.out.closed = true;
        }
        if part == "stderr" || part == "all" {
            j.err.closed = true;
        }
        if part == "all"
            && j.pty
            && let Some(pid) = Pid::from_raw(j.pid)
        {
            let _ = kill_process_group(pid, Signal::HUP);
        }
        return Value::Int(1);
    }
    if id >= 0 && idu.is_some_and(|u| u < e.jobs.next_id) {
        return Value::Int(1);
    }
    e.error("E900: Invalid channel id");
    Value::Int(0)
}

pub(in crate::editor) fn chan_info_dict(e: &Editor, id: i64) -> Option<DictMap> {
    if id < 0 {
        return None;
    }
    if id == 2 {
        let mut d = DictMap::new();
        d.insert("id".into(), Value::Int(2));
        d.insert("mode".into(), Value::Str("bytes".into()));
        d.insert("stream".into(), Value::Str("stderr".into()));
        return Some(d);
    }
    let j = e.job_by_id(id)?;
    let mut d = DictMap::new();
    d.insert("id".into(), Value::Int(id));
    d.insert(
        "argv".into(),
        Value::list(
            j.argv
                .iter()
                .map(|s| Value::Str(s.as_str().into()))
                .collect(),
        ),
    );
    d.insert("mode".into(), Value::Str("bytes".into()));
    d.insert("stream".into(), Value::Str("job".into()));
    if let Some(t) = &j.tty_name {
        d.insert("pty".into(), Value::Str(t.as_str().into()));
    }
    Some(d)
}

pub(super) fn f_nvim_get_chan_info(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Int(id) = a[0] else {
        return super::usercmd::api_err(
            e,
            "Wrong type for argument 1 when calling nvim_get_chan_info, expecting Integer",
        );
    };
    match chan_info_dict(e, id) {
        Some(d) => Value::dict(d),
        None => Value::dict(DictMap::new()),
    }
}

/// `wait({timeout}, {condition} [, {interval}])`
pub(super) fn f_wait(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Int(timeout) = a[0] else {
        e.error("E475: Invalid value for argument 1");
        return Value::Int(-1);
    };
    if let Some(v) = a.get(2) {
        match v {
            Value::Int(n) if *n > 0 => {}
            _ => {
                e.error("E475: Invalid value for argument 3");
                return Value::Int(-1);
            }
        }
    }
    let interval = match a.get(2) {
        Some(Value::Int(n)) => i64::from(*n as i32).max(1),
        _ => 200,
    };
    let called_before = e.scripts.called_emsg;
    let start = Instant::now();
    let timeout = i64::from(timeout as i32);
    let mut last_eval = Instant::now();
    let mut evaluate = true;
    loop {
        if evaluate {
            last_eval = Instant::now();
            let r = eval_condition(e, &a[1]);
            if e.scripts.called_emsg > called_before {
                return Value::Int(-3);
            }
            match r {
                Ok(true) => return Value::Int(0),
                Ok(false) => {}
                Err(()) => return Value::Int(-3),
            }
        }
        if timeout == 0 {
            // `LOOP_PROCESS_EVENTS_UNTIL` with 0 processes the events once and gives up.
            e.run_scheduled();
            return Value::Int(-1);
        }
        if timeout > 0 && start.elapsed() >= Duration::from_millis(timeout as u64) {
            return Value::Int(-1);
        }
        let left = if timeout > 0 {
            Duration::from_millis(timeout as u64).saturating_sub(start.elapsed())
        } else {
            Duration::from_millis(interval as u64)
        };
        let since_eval = Duration::from_millis(interval as u64).saturating_sub(last_eval.elapsed());
        let step = left
            .min(since_eval)
            .min(Duration::from_millis(1))
            .max(Duration::from_millis(1));
        std::thread::sleep(step);
        let ran = e.run_scheduled();
        evaluate = ran || last_eval.elapsed() >= Duration::from_millis(interval as u64);
    }
}

fn eval_condition(e: &mut Editor, v: &Value) -> Result<bool, ()> {
    let called = e.scripts.called_emsg;
    let value = match v {
        Value::Partial(_) | Value::Func(_) => match e.call_value(v, Vec::new(), None) {
            Ok(v) => v,
            Err(m) => {
                if !m.is_empty() {
                    e.error(m);
                }
                return Err(());
            }
        },
        _ => {
            let Some(s) = e.str_chk(v) else {
                return Err(());
            };
            let s = s.trim_start();
            if s.is_empty() {
                return Err(());
            }
            match e.eval(s) {
                Ok(v) => v,
                Err(m) => {
                    if !m.is_empty() {
                        e.error(m);
                    }
                    return Err(());
                }
            }
        }
    };
    if e.scripts.called_emsg > called {
        return Err(());
    }
    match e.nr_chk(&value) {
        Some(n) => Ok(n != 0),
        None => Err(()),
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::editor::tests::{ed, script};

    #[cfg_attr(
        miri,
        ignore = "forks and execs a child process (pty pre_exec setsid/TIOCSCTTY), C code Miri cannot run"
    )]
    #[test]
    fn a_pty_job_runs_and_answers_its_size() {
        let mut e = ed("");
        e.command("let g:o = []");
        e.command("let g:j = jobstart(['/bin/sh', '-c', 'stty size'], {'pty': 1, 'width': 30, 'height': 8, 'stdout_buffered': 1, 'on_stdout': {id, d, ev -> add(g:o, d)}})");
        assert_eq!(script(&mut e, &["echo string(jobwait([g:j]))"]), "[0]");
        assert_eq!(
            script(&mut e, &["sleep 20m", "echo string(g:o)"]),
            "[['8 30\r', '']]"
        );
    }

    #[cfg_attr(miri, ignore = "spawns a child process, no unsafe in rim")]
    #[test]
    fn job_callbacks_run_from_the_loop_while_it_waits() {
        let mut e = ed("");
        e.command("let g:o = []");
        e.command("let g:j = jobstart(['/bin/sh', '-c', 'printf hi'], {'stdout_buffered': 1, 'on_stdout': {id, d, ev -> add(g:o, [id, d, ev])}})");
        // A sleeper that behaves like the real loop: the job events are drained while `:sleep` runs.
        e.set_sleeper(Box::new(|e, d| {
            let end = Instant::now() + d;
            while Instant::now() < end {
                e.run_scheduled();
                if !e.has_jobs() {
                    break;
                }
                std::thread::sleep(Duration::from_millis(1));
            }
        }));
        e.command("sleep 1000m");
        assert_eq!(
            script(&mut e, &["echo string(g:o)"]),
            "[[3, ['hi'], 'stdout']]"
        );
    }

    #[cfg_attr(miri, ignore = "spawns a child process, no unsafe in rim")]
    #[test]
    fn a_job_that_cannot_be_spawned_is_e903() {
        let mut e = ed("");
        assert_eq!(
            script(
                &mut e,
                &[
                    "set shell=/nonexistent_shell_xyz",
                    "let g:r = jobstart('echo hi')"
                ]
            ),
            "E903: Process failed to start: no such file or directory: \"/nonexistent_shell_xyz\""
        );
        assert_eq!(script(&mut e, &["echo g:r"]), "-1");
    }
}
