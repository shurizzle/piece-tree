//! `getchar()`, `getcharstr()`, `getcharmod()`, `getcmdline()`, `getcmdpos()`, `getcmdtype()`, `reg_recording()` and `reg_recorded()`: what a script asks of
//! the keys and of the command line being typed (`eval/funcs.c`, `getchar.c`, `ex_getln.c`).

use std::time::Duration;

use super::{Value, funcs::int};
use crate::editor::getchar::mkey_of;
use crate::editor::{Editor, Mode};

fn string(s: impl AsRef<str>) -> Value {
    Value::Str(s.as_ref().into())
}

/// How `getchar()` waits: `expr` absent: for ever; 0: it takes what there is; 1: it looks at what there is and leaves it. The second
/// argument is a Dictionary of options (`cursor`, `number`, `simplify`), which `getchar` checks before it reads a key.
fn wait_of(e: &mut Editor, a: &[Value], number: bool) -> Option<(Option<Duration>, bool)> {
    let wait = match a.first() {
        None => (None, false),
        Some(v) => match e.nr_chk(v)? {
            0 => (Some(Duration::ZERO), false),
            1 => (Some(Duration::ZERO), true),
            _ => (None, false),
        },
    };
    match a.get(1) {
        None => {}
        Some(Value::Dict(d)) => {
            // `getcharstr()` has no `number` option.
            if !number && d.borrow().contains_key("number") {
                e.error("E475: Invalid argument: number");
                return None;
            }
            if let Some(v) = d.borrow().get("cursor")
                && !matches!(v, Value::Str(s) if matches!(&**s, "hide" | "keep" | "msg"))
            {
                e.error("E475: Invalid argument: cursor");
                return None;
            }
        }
        Some(_) => {
            e.error("E1206: Dictionary required for argument 2");
            return None;
        }
    }
    Some(wait)
}

/// The key as `getchar()` gives it: a Number for a char with no modifier left, else the String of the key (`K_SPECIAL` in Neovim).
fn key_value(e: &mut Editor, ev: crate::keys::KeyEvent, as_string: bool) -> Value {
    let k = mkey_of(ev);
    e.last_mod = k.mods;
    let plain = u32::try_from(k.code).ok().and_then(char::from_u32).filter(|_| k.mods == 0);
    match (plain, as_string) {
        (Some(c), false) => int(i64::from(u32::from(c))),
        (Some(c), true) => string(c.to_string()),
        (None, _) => string(crate::editor::getchar::mkey_char(k).map(String::from).unwrap_or_default()),
    }
}

pub(super) fn f_getchar(e: &mut Editor, a: &[Value]) -> Value {
    let Some((wait, peek)) = wait_of(e, a, true) else { return int(0) };
    match e.get_key(wait, peek) {
        // `getchar(1)` is what `vpeekc()` finds: the first byte of the key, 128 (`K_SPECIAL`) for a key that is no char.
        Some(ev) if peek => {
            let k = mkey_of(ev);
            let b = match (k.mods, u32::try_from(k.code).ok().and_then(char::from_u32)) {
                (0, Some(c)) => c.to_string().as_bytes()[0],
                _ => 0x80,
            };
            int(i64::from(b))
        }
        Some(ev) => key_value(e, ev, false),
        // Nothing came: 0 when it was not waited for.
        None => int(0),
    }
}

pub(super) fn f_getcharstr(e: &mut Editor, a: &[Value]) -> Value {
    let Some((wait, peek)) = wait_of(e, a, false) else { return string("") };
    match e.get_key(wait, peek) {
        Some(ev) => key_value(e, ev, true),
        None => string(""),
    }
}

/// `getcharmod()`: the modifiers of the key `getchar()` last gave, as bits (Shift 2, Ctrl 4, Alt 8).
pub(super) fn f_getcharmod(e: &mut Editor, _: &[Value]) -> Value {
    int(i64::from(e.last_mod))
}

/// `getcmdline()`: the command line being edited (`c_CTRL-R_=`, an `<expr>` mapping), empty when none is.
pub(super) fn f_getcmdline(e: &mut Editor, _: &[Value]) -> Value {
    match &e.mode {
        Mode::Command(s) | Mode::Search(s) | Mode::Expr(s) => string(s),
        _ => string(""),
    }
}

/// `getcmdpos()`: the byte of the cursor on it, from 1; 0 when none is edited.
pub(super) fn f_getcmdpos(e: &mut Editor, _: &[Value]) -> Value {
    match &e.mode {
        Mode::Command(_) | Mode::Search(_) | Mode::Expr(_) => int(i64::try_from(e.line_pos).unwrap_or(0) + 1),
        _ => int(0),
    }
}

/// `getcmdtype()`: `:`, `/`, `?`, `=` or `-`, empty when no command line is edited.
pub(super) fn f_getcmdtype(e: &mut Editor, _: &[Value]) -> Value {
    string(e.cmdline_type().map(String::from).unwrap_or_default())
}

/// `getcmdwintype()`: the type of the command-line window, empty when none is open.
pub(super) fn f_getcmdwintype(e: &mut Editor, _: &[Value]) -> Value {
    string(e.cmdwin.as_ref().map(|c| c.kind.to_string()).unwrap_or_default())
}

/// `reg_recording()`: the register being recorded, empty when no recording is going on.
pub(super) fn f_reg_recording(e: &mut Editor, _: &[Value]) -> Value {
    Value::Str(e.recording.map(String::from).unwrap_or_default().as_str().into())
}

/// `reg_recorded()`: the register that was recorded last, empty when none was.
pub(super) fn f_reg_recorded(e: &mut Editor, _: &[Value]) -> Value {
    string(e.last_recorded.map(String::from).unwrap_or_default())
}
