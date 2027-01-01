//! `getchar()`, `getcharstr()`, `getcharmod()`, `getcmdline()`, `getcmdpos()`, `getcmdscreenpos()`, `getcmdprompt()`, `getcmdtype()`,
//! `setcmdline()`, `setcmdpos()`, `wildmenumode()`, `reg_recording()` and `reg_recorded()`: what a script asks of
//! the keys and of the command line being typed (`eval/funcs.c`, `getchar.c`, `ex_getln.c`).

use std::time::Duration;

use super::{Value, funcs::int};
use crate::editor::getchar::mkey_of;
use crate::editor::{Editor, Mode};

fn string(s: impl AsRef<str>) -> Value {
    Value::Str(s.as_ref().into())
}

/// How `getchar()` waits: `expr` absent or -1: for ever; 0: it takes what there is; any other: it looks at what there is and leaves it. The second
/// argument is a Dictionary of options (`cursor`, `number`, `simplify`), which `getchar` checks before it reads a key.
fn wait_of(e: &mut Editor, a: &[Value], number: bool) -> Option<(Option<Duration>, bool)> {
    let wait = match a.first() {
        None => (None, false),
        Some(v) => match e.nr_chk(v)? {
            -1 => (None, false),
            0 => (Some(Duration::ZERO), false),
            // 0.13 `tv_get_bool_chk`: any other Number peeks.
            _ => (Some(Duration::ZERO), true),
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
    let plain = u32::try_from(k.code)
        .ok()
        .and_then(char::from_u32)
        .filter(|_| k.mods == 0);
    match (plain, as_string) {
        (Some(c), false) => int(i64::from(u32::from(c))),
        (Some(c), true) => string(c.to_string()),
        (None, _) => string(
            crate::editor::getchar::mkey_char(k)
                .map(String::from)
                .unwrap_or_default(),
        ),
    }
}

/// The loop of `getchar_common`: `<MouseMove>` is read and dropped; then the `v:mouse_` variables are set.
fn get_key(e: &mut Editor, wait: Option<Duration>, peek: bool) -> Option<crate::keys::KeyEvent> {
    let ev = loop {
        match e.get_key(wait, peek) {
            Some(ev) if !peek && crate::editor::mouse::is_mouse_move(ev) => {}
            ev => break ev,
        }
    };
    // A peek gives the first byte, no key.
    e.set_mouse_vars(ev.filter(|_| !peek));
    ev
}

pub(super) fn f_getchar(e: &mut Editor, a: &[Value]) -> Value {
    let Some((wait, peek)) = wait_of(e, a, true) else {
        return int(0);
    };
    match get_key(e, wait, peek) {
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
    let Some((wait, peek)) = wait_of(e, a, false) else {
        return string("");
    };
    match get_key(e, wait, peek) {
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
        Mode::Command(_) | Mode::Search(_) | Mode::Expr(_) => {
            int(i64::try_from(e.line_pos).unwrap_or(0) + 1)
        }
        _ => int(0),
    }
}

/// `getcmdscreenpos()`: the column the cursor of the command line is in, from 1 (its first char `:` is one cell); 0 when none is edited.
pub(super) fn f_getcmdscreenpos(e: &mut Editor, _: &[Value]) -> Value {
    let Some(t) = e.cmdline_type() else {
        return int(0);
    };
    let (Mode::Command(s) | Mode::Search(s) | Mode::Expr(s)) = &e.mode else {
        return int(0);
    };
    // The lines of a here document or of `:append` have no first char; the line of `input()` has its prompt.
    if let Some(i) = &e.input_line {
        let text = if i.secret {
            "*".repeat(s[..e.line_pos.min(s.len())].chars().count())
        } else {
            s[..e.line_pos.min(s.len())].to_string()
        };
        return int(i64::try_from(
            crate::editor::render::str_width(&i.prompt)
                + crate::editor::render::str_width(&text)
                + 1,
        )
        .unwrap_or(0));
    }
    let first = usize::from(t != '-');
    int(
        i64::try_from(first + crate::editor::render::str_width(&s[..e.line_pos.min(s.len())]) + 1)
            .unwrap_or(0),
    )
}

/// `getcmdprompt()`: the prompt of `input()`; empty on any other line.
pub(super) fn f_getcmdprompt(e: &mut Editor, _: &[Value]) -> Value {
    string(
        e.input_line
            .as_ref()
            .map(|i| i.prompt.as_str())
            .unwrap_or(""),
    )
}

/// `setcmdline({str} [, {pos}])`: the text of the command line and its cursor (`pos` from 1, none: at the end); 1 when none is edited.
pub(super) fn f_setcmdline(e: &mut Editor, a: &[Value]) -> Value {
    let pos = match a.get(1) {
        None => None,
        Some(v) => {
            if !e.check_arg(matches!(v, Value::Int(_)), "E1210: Number", 1) {
                return int(0);
            }
            let Some(n) = e.nr_chk(v) else { return int(0) };
            if n < 1 {
                e.error("E487: Argument must be positive");
                return int(0);
            }
            Some(usize::try_from(n - 1).unwrap_or(usize::MAX))
        }
    };
    let text = e.tv_str(&a[0]);
    if e.cmdline_type().is_none() {
        return int(1);
    }
    *e.line_buf() = text;
    e.line_pos = e.line_clamp(pos.unwrap_or(usize::MAX));
    e.new_cmdpos = Some(e.line_pos);
    e.cmdline_changed_after_set();
    int(0)
}

/// `setcmdpos({pos})`: the cursor `Ctrl+R =` takes (not an `<expr>` mapping); 1 when none is edited. A `pos` under 1 does nothing.
pub(super) fn f_setcmdpos(e: &mut Editor, a: &[Value]) -> Value {
    let n = e.nr(&a[0]);
    if n < 1 {
        return int(0);
    }
    if e.cmdline_type().is_none() {
        return int(1);
    }
    e.new_cmdpos = Some(usize::try_from(n - 1).unwrap_or(usize::MAX));
    int(0)
}

/// `wildmenumode()`: 1 while the wildmenu is up.
pub(super) fn f_wildmenumode(e: &mut Editor, _: &[Value]) -> Value {
    int(i64::from(e.wild.as_ref().is_some_and(|w| w.menu)))
}

/// `getcmdtype()`: `:`, `/`, `?`, `=` or `-`, empty when no command line is edited.
pub(super) fn f_getcmdtype(e: &mut Editor, _: &[Value]) -> Value {
    string(e.cmdline_type().map(String::from).unwrap_or_default())
}

/// `getcmdwintype()`: the type of the command-line window, empty when none is open.
pub(super) fn f_getcmdwintype(e: &mut Editor, _: &[Value]) -> Value {
    string(
        e.cmdwin
            .as_ref()
            .map(|c| c.kind.to_string())
            .unwrap_or_default(),
    )
}

/// `reg_recording()`: the register being recorded, empty when no recording is going on.
pub(super) fn f_reg_recording(e: &mut Editor, _: &[Value]) -> Value {
    Value::Str(
        e.recording
            .map(String::from)
            .unwrap_or_default()
            .as_str()
            .into(),
    )
}

/// `reg_recorded()`: the register that was recorded last, empty when none was.
pub(super) fn f_reg_recorded(e: &mut Editor, _: &[Value]) -> Value {
    string(e.last_recorded.map(String::from).unwrap_or_default())
}

/// `getcompletiontype({pat})`: the kind of completion a command line asks for, empty for none.
pub(super) fn f_getcompletiontype(e: &mut Editor, a: &[Value]) -> Value {
    if !e.check_arg(matches!(a[0], Value::Str(_)), "E1174: String", 0) {
        return string("");
    }
    let line = e.tv_str(&a[0]);
    // (`EXPAND_FINDFUNC` has no name.)
    let kind = e.set_cmd_context(&line).kind;
    string(if kind == "findfunc" { "" } else { kind })
}

/// `getcmdcompltype()`: the kind of completion the command line being typed asks for at the cursor, empty for none.
pub(super) fn f_getcmdcompltype(e: &mut Editor, _: &[Value]) -> Value {
    string(e.cmdline_completion().map_or("", |c| c.0))
}

/// `getcmdcomplpat()`: the pattern that completion works on.
pub(super) fn f_getcmdcomplpat(e: &mut Editor, _: &[Value]) -> Value {
    string(e.cmdline_completion().map(|c| c.1).unwrap_or_default())
}

/// `wildtrigger()`: starts the completion of the command line without choosing a match; 0.
pub(super) fn f_wildtrigger(e: &mut Editor, _: &[Value]) -> Value {
    e.wild_trigger();
    int(0)
}
