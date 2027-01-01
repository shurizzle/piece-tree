//! Timers (`timer_start()`, `timer_stop()`, `timer_stopall()`, `timer_pause()`, `timer_info()`) and the queue of the event
//! loop that runs their callbacks (`timer_due_cb` and `callback_call` of Neovim's `eval.c`).
//!
//! Neovim arms a libuv timer for each `timer_start()`: when it expires its event goes on `main_loop.events`, which is
//! processed while the editor waits for a key, in `:sleep` and in `getchar()`. Here the loop keeps the next deadline in
//! `Editor::timer_wait()` (its poll timeout), and `Editor::run_timers()` runs what is due, from `Editor::run_scheduled`
//! (main loop and `:sleep`) and the key reader (`getchar()`, the prompts). A script with no loop (`:sleep` in the tests)
//! moves a virtual clock forward so its callbacks run in order.

use std::time::{Duration, Instant};

use super::{Value, value::DictMap};
use crate::editor::Editor;

/// A timer (`timer_T` of `eval.h`).
struct Timer {
    id: i64,
    /// The timeout given to `timer_start()`, as given (also negative: it never fires).
    timeout: i64,
    /// Remaining fires, -1 (any negative shows -1) for ever.
    repeat_count: i64,
    /// Errors in the callbacks; the timer stops after three (`timer_due_cb`).
    emsg_count: i32,
    paused: bool,
    stopped: bool,
    /// Its callback is running (`refcount > 1`): a stopped timer is still listed then.
    active: bool,
    /// When it fires next; none while stopped, paused or in its callback.
    due: Option<Instant>,
    /// `kCallbackNone` when none: a callback that is not called.
    callback: Option<Value>,
}

/// The timers of the editor (`timers` of `eval.c`), the last id given and the clock margin the tests advance.
pub(in crate::editor) struct Timers {
    list: Vec<Timer>,
    next_id: u64,
    /// Time added to `Instant::now()` by `:sleep` when no loop waits (`advance_timers`).
    shift: Duration,
}

impl Default for Timers {
    fn default() -> Self {
        // `last_timer_id` starts at 1.
        Self {
            list: Vec::new(),
            next_id: 1,
            shift: Duration::ZERO,
        }
    }
}

impl Timers {
    fn now(&self) -> Instant {
        Instant::now()
            .checked_add(self.shift)
            .unwrap_or_else(Instant::now)
    }

    /// Time left before the next timer of a pending timer, none when none will fire.
    pub(in crate::editor) fn wait(&self) -> Option<Duration> {
        let now = self.now();
        self.list
            .iter()
            .filter(|t| !t.stopped && !t.paused)
            .filter_map(|t| t.due)
            .map(|d| d.saturating_duration_since(now))
            .min()
    }

    fn start_due(timeout: i64, now: Instant) -> Option<Instant> {
        if timeout < 0 {
            return None;
        }
        now.checked_add(Duration::from_millis(timeout as u64))
    }

    fn find_mut(&mut self, id: i64) -> Option<&mut Timer> {
        self.list.iter_mut().find(|t| t.id == id)
    }

    fn stop(&mut self, id: i64) {
        if let Some(t) = self.find_mut(id) {
            if t.stopped {
                return;
            }
            t.stopped = true;
            t.due = None;
        }
        self.list.retain(|t| !t.stopped || t.active);
    }
}

impl Editor {
    /// Time left before the next timer (`timer_wait`); the loop waits no longer than this.
    pub fn timer_wait(&self) -> Option<Duration> {
        // The timeouts of the terminal queries are libuv timers too (`vim.tty.request`).
        match (self.timers.wait(), self.tty_deadline()) {
            (Some(a), Some(b)) => Some(a.min(b)),
            (a, b) => a.or(b),
        }
    }

    /// The timer callbacks due now, in the order of the event queue they were put in (by deadline, then by id). True when
    /// some callback ran (the screen is drawn again).
    pub fn run_timers(&mut self) -> bool {
        let timeouts = self.tty_timeouts();
        let now = self.timers.now();
        let mut due: Vec<(Instant, i64)> = self
            .timers
            .list
            .iter()
            .filter(|t| !t.stopped && !t.paused)
            .filter_map(|t| t.due.filter(|&d| d <= now).map(|d| (d, t.id)))
            .collect();
        if due.is_empty() {
            return timeouts;
        }
        due.sort_unstable();
        let mut ran = false;
        for (_, id) in due {
            ran |= self.fire_timer(id);
        }
        self.timers.list.retain(|t| !t.stopped || t.active);
        ran
    }

    /// One `timer_due_cb` of the timer `id`; false when it was stopped or paused before its event ran.
    fn fire_timer(&mut self, id: i64) -> bool {
        let Some(t) = self.timers.find_mut(id) else {
            return false;
        };
        if t.stopped || t.paused {
            return false;
        }
        t.active = true;
        t.due = None;
        // A repeating timer that has no repeat left stops before its callback (`timer_due_cb`).
        if t.repeat_count >= 0 {
            t.repeat_count -= 1;
            if t.repeat_count == 0 {
                t.stopped = true;
            }
        }
        let callback = t.callback.clone();
        let save_did_emsg = self.scripts.did_emsg;
        let (called_before, emsg_before) = (self.scripts.called_emsg, self.scripts.emsg_count);
        if let Some(cb) = callback {
            // `callback_call`: the call is a callback for `state()` (`c`), up to 'maxfuncdepth' deep.
            if self.scripts.callback_depth as i64 > self.buf.opts.maxfuncdepth {
                self.error("E169: Command too recursive");
            } else {
                let saved_range = self.scripts.call_range;
                let lnum = self.win.line + 1;
                self.scripts.call_range = (lnum, lnum);
                self.scripts.callback_depth += 1;
                let r = self.call_value(&cb, vec![Value::Int(id)], None);
                self.scripts.callback_depth -= 1;
                self.scripts.call_range = saved_range;
                if let Err(m) = r
                    && !m.is_empty()
                {
                    self.error(m);
                }
            }
        }
        // `called_emsg > called_emsg_before && did_emsg`: the error of a `:try` that threw is given to the throw point too, so
        // count the `emsg_count` of that path.
        if self.scripts.did_emsg
            && (self.scripts.called_emsg > called_before || self.scripts.emsg_count > emsg_before)
        {
            if let Some(t) = self.timers.find_mut(id) {
                t.emsg_count += 1;
            }
            if self.scripts.did_throw {
                self.discard_current_exception();
            }
        }
        self.scripts.did_emsg = save_did_emsg;
        let now = self.timers.now();
        if let Some(t) = self.timers.find_mut(id) {
            if t.emsg_count >= 3 {
                t.stopped = true;
            }
            t.active = false;
            if !t.stopped {
                if t.timeout == 0 {
                    // `timeout = 0`: called again on the next tick of the loop.
                    t.due = Some(now);
                } else if !t.paused {
                    t.due = Timers::start_due(t.timeout, now);
                }
            }
            if t.stopped {
                self.timers.list.retain(|t| !t.stopped || t.active);
            }
        }
        true
    }

    /// The loop of `:sleep` when there is none (`:sleep` in a script the tests run): time moves on to each deadline, and
    /// the callbacks due run at their time, as they would in the loop.
    // shortcut: the tests' clock, no wall time waits; `:sleep` in a loop waits for real
    pub(in crate::editor) fn advance_timers(&mut self, dur: Duration) {
        let target = self.timers.now().checked_add(dur);
        while let Some(target) = target {
            let next = self
                .timers
                .list
                .iter()
                .filter(|t| !t.stopped && !t.paused)
                .filter_map(|t| t.due)
                .min();
            let Some(due) = next.filter(|&d| d <= target) else {
                break;
            };
            let now = self.timers.now();
            if due > now {
                self.timers.shift += due - now;
            }
            if !self.run_timers() {
                break;
            }
        }
        if let Some(target) = target {
            let now = self.timers.now();
            if target > now {
                self.timers.shift += target - now;
            }
        }
    }
}

/// `callback_from_typval`: `None` for `E921` (it gives the message); `Some(None)` for `kCallbackNone`, a callback that is
/// not called (`0`, `v:null`, the empty string); `Some(Some(value))` for a Funcref or a partial.
pub(in crate::editor) fn callback_from_typval(e: &mut Editor, v: &Value) -> Option<Option<Value>> {
    let invalid = |e: &mut Editor| {
        e.error("E921: Invalid callback argument");
        None
    };
    match v {
        Value::Partial(p) => Some(Some(Value::Partial(p.clone()))),
        Value::Str(s) => {
            if s.as_bytes().first().is_some_and(u8::is_ascii_digit) {
                return invalid(e);
            }
            if s.is_empty() {
                return Some(None);
            }
            // `get_scriptlocal_funcname`: the function of the script that runs (`s:F` and `<SID>F`).
            if s.starts_with("s:") || s.starts_with("<SID>") {
                if e.scripts.cur == 0 {
                    e.error("E81: Using <SID> not in a script context");
                    // It falls back to the name as written.
                    return Some(Some(Value::Func(s.clone())));
                }
                let rest = &s[if s.starts_with('s') { 2 } else { 5 }..];
                let name = crate::rc::format(format_args!("<SNR>{}_{rest}", e.scripts.cur));
                return Some(Some(Value::Func(name)));
            }
            Some(Some(Value::Func(s.clone())))
        }
        Value::Func(name) => {
            if name.is_empty() {
                Some(None)
            } else {
                Some(Some(Value::Func(name.clone())))
            }
        }
        Value::None => Some(None),
        Value::Int(0) => Some(None),
        _ => invalid(e),
    }
}

pub(super) fn f_timer_start(e: &mut Editor, a: &[Value]) -> Value {
    if e.check_secure() {
        return Value::Int(-1);
    }
    // `repeat`: 1 unless the opts say; 0 becomes 1.
    let mut repeat = 1i64;
    if let Some(opts) = a.get(2) {
        match opts {
            Value::Dict(d) => {
                if let Some(v) = d.borrow().get("repeat").cloned() {
                    let n = e.nr(&v);
                    repeat = i64::from(n as i32);
                    if repeat == 0 {
                        repeat = 1;
                    }
                }
            }
            // `tv_check_for_nonnull_dict_arg`: a Dictionary is never null here.
            _ => {
                e.error("E1206: Dictionary required for argument 3");
                return Value::Int(-1);
            }
        }
    }
    let Some(callback) = callback_from_typval(e, &a[1]) else {
        return Value::Int(-1);
    };
    // `tv_get_number` of the timeout: after its message, a value that is not a number counts as 0.
    let timeout = e.nr(&a[0]);
    let now = e.timers.now();
    let id = e.timers.next_id as i64;
    e.timers.next_id = e.timers.next_id.wrapping_add(1);
    e.timers.list.push(Timer {
        id,
        timeout,
        repeat_count: repeat,
        emsg_count: 0,
        paused: false,
        stopped: false,
        active: false,
        due: Timers::start_due(timeout, now),
        callback,
    });
    Value::Int(id)
}

pub(super) fn f_timer_stop(e: &mut Editor, a: &[Value]) -> Value {
    let Some(id) = expect_number(e, &a[0]) else {
        return Value::Int(0);
    };
    e.timers.stop(id);
    Value::Int(0)
}

pub(super) fn f_timer_stopall(e: &mut Editor, _: &[Value]) -> Value {
    let ids: Vec<i64> = e.timers.list.iter().map(|t| t.id).collect();
    for id in ids {
        e.timers.stop(id);
    }
    Value::Int(0)
}

pub(super) fn f_timer_pause(e: &mut Editor, a: &[Value]) -> Value {
    // `f_timer_pause`: `emsg(e_number_exp)` for a first argument that is not a Number (E39, not E1210).
    let Value::Int(id) = a[0] else {
        e.error("E39: Number expected");
        return Value::Int(0);
    };
    let paused = e.nr(&a[1]) != 0;
    let now = e.timers.now();
    if let Some(t) = e.timers.find_mut(id) {
        if !t.paused && paused {
            t.due = None;
        } else if t.paused && !paused {
            t.due = Timers::start_due(t.timeout, now);
        }
        t.paused = paused;
    }
    Value::Int(0)
}

pub(super) fn f_timer_info(e: &mut Editor, a: &[Value]) -> Value {
    if let Some(v) = a.first()
        && !matches!(v, Value::Int(_))
    {
        e.error("E1210: Number required for argument 1");
        return Value::list(Vec::new());
    }
    let only = match a.first() {
        Some(Value::Int(n)) => Some(*n),
        _ => None,
    };
    let mut out = Vec::new();
    for t in e.timers.list.iter() {
        if only.is_some_and(|id| id != t.id) {
            continue;
        }
        if !(!t.stopped || t.active) {
            continue;
        }
        let mut d = DictMap::new();
        d.insert("id".into(), Value::Int(t.id));
        d.insert("time".into(), Value::Int(t.timeout));
        d.insert("paused".into(), Value::Int(i64::from(t.paused)));
        d.insert(
            "repeat".into(),
            Value::Int(if t.repeat_count < 0 {
                -1
            } else {
                t.repeat_count
            }),
        );
        d.insert("callback".into(), t.callback.clone().unwrap_or(Value::None));
        out.push(Value::dict(d));
    }
    Value::list(out)
}

/// `tv_check_for_number_arg`: E1210 (the argument number from 1) when it is not a Number.
fn expect_number(e: &mut Editor, v: &Value) -> Option<i64> {
    if let Value::Int(n) = v {
        Some(*n)
    } else {
        e.error("E1210: Number required for argument 1");
        None
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::editor::tests::{ed, script};

    #[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
    #[test]
    fn timer_callbacks_of_the_loop_run_when_due() {
        let mut e = ed("");
        e.command("let g:seen = []");
        e.command("let g:id = timer_start(0, {id -> add(g:seen, id)})");
        // The main loop (`run_scheduled`) runs a timer that is due, and draws again.
        assert!(e.run_scheduled());
        assert_eq!(
            script(&mut e, &["echo string(g:seen) string(timer_info())"]),
            "[1] []"
        );
        assert!(!e.run_scheduled());
        // The poll waits no longer than the next deadline; none stopped, none to wait for.
        e.command("let g:id = timer_start(5000, {-> 0})");
        let wait = e.timer_wait().expect("a waiting timer");
        assert!(
            wait <= Duration::from_millis(5000) && wait > Duration::from_millis(4000),
            "{wait:?}"
        );
        assert!(e.poll_timeout(None).is_some_and(|p| p <= wait));
        e.command("call timer_stopall()");
        assert_eq!(e.timer_wait(), None);
        assert_eq!(e.poll_timeout(None), None);
    }

    #[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
    #[test]
    fn a_sleeper_that_waits_for_real_time_runs_the_timer_through_the_loop() {
        let mut e = ed("");
        e.command("let g:seen = []");
        e.command("let g:id = timer_start(10, {id -> add(g:seen, id)})");
        e.set_sleeper(Box::new(|e, d| {
            std::thread::sleep(d);
            e.run_scheduled();
        }));
        e.command("sleep 30m");
        assert_eq!(script(&mut e, &["echo string(g:seen)"]), "[1]");
    }

    #[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
    #[test]
    fn callbacks_that_are_not_functions_are_refused_like_neovim() {
        let mut e = ed("");
        assert!(callback_from_typval(&mut e, &Value::Func("".into())).is_some_and(|c| c.is_none()));
        assert!(callback_from_typval(&mut e, &Value::None).is_some_and(|c| c.is_none()));
        assert!(callback_from_typval(&mut e, &Value::Int(0)).is_some_and(|c| c.is_none()));
        for v in [
            Value::Int(1),
            Value::Bool(true),
            Value::Float(1.0),
            Value::list(vec![]),
        ] {
            // Each call is a command of its own: `normal_check` turns off the `msg_scroll` the error before set, `normal_cmd`
            // `msg_didout`.
            (e.msgs.scroll, e.msgs.didout, e.msgs.below) = (false, false, false);
            assert!(callback_from_typval(&mut e, &v).is_none(), "{v:?}");
            assert_eq!(e.msg(), "E921: Invalid callback argument");
        }
        // `s:F` outside a script: E81, and the name as written.
        e.scripts.cur = 0;
        (e.msgs.scroll, e.msgs.didout, e.msgs.below) = (false, false, false);
        assert!(
            matches!(callback_from_typval(&mut e, &Value::Str("s:F".into())), Some(Some(Value::Func(n))) if &*n == "s:F")
        );
        assert_eq!(e.msg(), "E81: Using <SID> not in a script context");
    }

    #[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
    #[test]
    fn a_callback_too_deep_is_the_error_of_callback_call() {
        let mut e = ed("");
        e.scripts.callback_depth = 2;
        e.command("set maxfuncdepth=1");
        e.command("let g:id = timer_start(0, {-> 0})");
        assert!(e.run_scheduled());
        assert_eq!(e.msg(), "E169: Command too recursive");
    }
}
