//! `input()`, `inputdialog()`, `inputsecret()`, `inputsave()` and `inputrestore()`: a command line typed on in the middle of a script
//! (`get_user_input` and `getcmdline_prompt`, `eval/funcs.c`, `ex_getln.c`).

use super::{Value, funcs::int};
use crate::editor::cmdline::InputLine;
use crate::editor::{Editor, Mode};

fn string(s: impl AsRef<str>) -> Value {
    Value::Str(s.as_ref().into())
}

/// What `get_user_input` reads from its arguments.
struct Ask {
    prompt: String,
    default: String,
    cancel: Option<String>,
    complete: Option<(&'static str, Option<String>)>,
    /// `prompt_for_input`: `no_mapping` while the line is typed.
    no_mapping: bool,
    /// The group of the prompt (`get_echo_hl_id()` for `input()`), 0 for none.
    hl: usize,
}

/// The arguments of `input()` and its relatives; none after an error.
fn ask_of(e: &mut Editor, a: &[Value], dialog: bool, secret: bool) -> Option<Ask> {
    let mut ask = Ask { prompt: String::new(), default: String::new(), cancel: None, complete: None, no_mapping: false, hl: e.scripts.echo_hl };
    if let Value::Dict(d) = &a[0] {
        if a.len() > 1 {
            e.error("E5050: {opts} must be the only argument");
            return None;
        }
        let get = |k: &str| d.borrow().get(k).cloned();
        if let Some(v) = get("prompt") {
            ask.prompt = e.str_chk(&v)?;
        }
        if let Some(v) = get("default") {
            ask.default = e.str_chk(&v)?;
        }
        if let Some(v) = get("cancelreturn") {
            ask.cancel = Some(e.str_chk(&v)?);
        }
        if let Some(v) = get("completion") {
            let c = e.str_chk(&v)?;
            ask.complete = Some(check_completion(e, &c)?);
        }
        return Some(ask);
    }
    ask.prompt = e.str_chk(&a[0])?;
    if let Some(v) = a.get(1) {
        ask.default = e.str_chk(v)?;
        if let Some(v) = a.get(2) {
            let third = e.str_chk(v)?;
            if dialog {
                ask.cancel = Some(third);
            } else if !secret {
                ask.complete = Some(check_completion(e, &third)?);
            }
        }
    }
    Some(ask)
}

/// `parse_compl_arg` on the `{completion}` of `input()`: `E180` and its relatives.
fn check_completion(e: &mut Editor, c: &str) -> Option<(&'static str, Option<String>)> {
    let mut argt = 0;
    match super::usercmd::parse_compl_arg(c, c, &mut argt) {
        Ok(k) => Some(k),
        Err(m) => {
            e.error(m);
            None
        }
    }
}

/// `getcmdline_prompt`: types the line until Enter (the text) or Esc (none).
fn typed_line(e: &mut Editor, ask: &Ask, secret: bool) -> Option<String> {
    // Only the part after the last line break is the prompt of the line; the lines before it are a message.
    let prompt = match ask.prompt.rfind('\n') {
        Some(i) => {
            let head = &ask.prompt[..=i];
            e.capture_msg(head, false);
            // `msg_puts_len(prompt, .., get_echo_hl_id())`.
            let mut m = crate::editor::messages::MsgBuf::default();
            m.puts_hl(head, crate::editor::messages::MsgHl::Id(ask.hl));
            e.msgs.pending = if ask.hl == 0 || e.scripts.msg_silent > 0 { Vec::new() } else { m.marks };
            e.show_echo(head.to_string());
            ask.prompt[i + 1..].to_string()
        }
        None => ask.prompt.clone(),
    };
    // The line it was started from, and the `:normal` that reads keys from the terminal (`ex_normal_busy` is 0 here).
    let saved = (mem_take_mode(e), e.line_pos, e.new_cmdpos.take(), std::mem::take(&mut e.exec_normal), e.key_typed);
    e.input_line = Some(InputLine { prompt, secret, complete: ask.complete.clone(), no_mapping: ask.no_mapping, hl: ask.hl, result: None });
    e.enter_line(Mode::Command(String::new()));
    // The default goes in as typed keys do (`stuffReadbuffSpec`): a `CmdlineChanged` for each.
    for c in ask.default.chars() {
        e.key_typed = false;
        e.line_key(crate::keys::KeyEvent::from(crate::keys::KeyCode::Char(c)));
    }
    let (got_typed, mut some_key_typed) = (std::mem::take(&mut e.got_typed), false);
    while e.input_line.as_ref().is_some_and(|i| i.result.is_none()) {
        // The keys go through the mappings of the command line, as in `getcmdline`.
        if !e.input_step() {
            // The terminal is gone: the line is cancelled.
            e.line_leave("\x1b", true);
            break;
        }
        some_key_typed |= e.got_typed;
    }
    e.got_typed |= got_typed && !some_key_typed;
    // "When the command line was typed, no need for a wait-return prompt": the redraw takes the messages above it away.
    if some_key_typed {
        e.msgs.clear();
        e.msgs.scrolled = false;
    }
    let result = e.input_line.take().and_then(|i| i.result).flatten();
    (e.mode, e.line_pos, e.new_cmdpos, e.exec_normal, e.key_typed) = (saved.0, saved.1, saved.2, saved.3, saved.4);
    result
}

/// `getcmdline_prompt` with `prompt` and no default or completion (`prompt_for_input`): the line typed, none when cancelled.
pub(in crate::editor) fn prompt_line(e: &mut Editor, prompt: &str) -> Option<String> {
    let ask = Ask { prompt: prompt.to_string(), default: String::new(), cancel: None, complete: None, no_mapping: true, hl: 0 };
    typed_line(e, &ask, false)
}

fn mem_take_mode(e: &mut Editor) -> Mode {
    std::mem::replace(&mut e.mode, Mode::Normal)
}

fn get_user_input(e: &mut Editor, a: &[Value], dialog: bool, secret: bool) -> Value {
    let Some(ask) = ask_of(e, a, dialog, secret) else { return string("") };
    match typed_line(e, &ask, secret) {
        Some(t) => string(t),
        None => string(ask.cancel.unwrap_or_default()),
    }
}

pub(super) fn f_input(e: &mut Editor, a: &[Value]) -> Value {
    get_user_input(e, a, false, false)
}

pub(super) fn f_inputdialog(e: &mut Editor, a: &[Value]) -> Value {
    get_user_input(e, a, true, false)
}

pub(super) fn f_inputsecret(e: &mut Editor, a: &[Value]) -> Value {
    get_user_input(e, a, false, true)
}

/// `inputsave()`: the typeahead is put aside, for a question asked in the middle of a mapping.
pub(super) fn f_inputsave(e: &mut Editor, _: &[Value]) -> Value {
    let saved = e.tb_save(e.input_remap);
    let feed = std::mem::take(&mut e.scripts.feedq);
    e.input_saved.push((saved, feed));
    int(0)
}

/// `inputrestore()`: the typeahead `inputsave()` kept comes back; with nothing saved it does nothing (it says so under 'verbose').
pub(super) fn f_inputrestore(e: &mut Editor, _: &[Value]) -> Value {
    if let Some((saved, mut feed)) = e.input_saved.pop() {
        e.tb_restore(saved, false);
        feed.append(&mut e.scripts.feedq);
        e.scripts.feedq = feed;
    } else if e.buf.opts.verbose > 1 {
        e.verbose_msg("called inputrestore() more often than inputsave()");
    }
    int(0)
}

/// A dialog: a message of several rows waits for the answer, not for Enter (`no_wait_return`).
fn in_confirm_mode(e: &mut Editor, f: impl FnOnce(&mut Editor) -> Value) -> Value {
    let saved = std::mem::replace(&mut e.dialog, true);
    let r = f(e);
    e.dialog = saved;
    r
}

/// The next key a dialog asks for, as `plain_vgetc` gives it: `:normal` reads the terminal here (`ex_normal_busy` is 0); none when the
/// terminal is gone.
fn dialog_key(e: &mut Editor) -> Option<crate::keys::KeyEvent> {
    let normal = std::mem::take(&mut e.exec_normal);
    let ev = e.get_key(None, false);
    e.exec_normal = normal;
    ev
}

/// `confirm({msg} [, {choices} [, {default} [, {type}]]])` (`do_dialog`, `msg_show_console_dialog`): the number of the button picked,
/// the default for Enter, 0 for Esc and `Ctrl+C`.
pub(super) fn f_confirm(e: &mut Editor, a: &[Value]) -> Value {
    in_confirm_mode(e, |e| confirm(e, a))
}

fn confirm(e: &mut Editor, a: &[Value]) -> Value {
    let Some(msg) = e.str_chk(&a[0]) else { return int(0) };
    let (mut buttons, mut default) = (String::new(), 1);
    if let Some(v) = a.get(1) {
        let Some(b) = e.str_chk(v) else { return int(0) };
        buttons = b;
        if let Some(v) = a.get(2) {
            let Some(d) = e.nr_chk(v) else { return int(0) };
            default = d;
            if let Some(v) = a.get(3)
                && e.str_chk(v).is_none()
            {
                return int(0);
            }
        }
    }
    if buttons.is_empty() {
        buttons = "&Ok".into();
    }
    int(do_dialog_in(e, &msg, &buttons, default))
}

/// `do_dialog`: the number of the button picked (`buttons` split by `\n`, `&` before the hotkey), `default` for Enter, 0 for Esc
/// and `Ctrl+C`.
pub(in crate::editor) fn do_dialog(e: &mut Editor, msg: &str, buttons: &str, default: i64) -> i64 {
    let saved = std::mem::replace(&mut e.dialog, true);
    let r = do_dialog_in(e, msg, buttons, default);
    e.dialog = saved;
    r
}

/// `ask_yesno(str)`: `{str} (y/n)?` until `y` or `n` is typed; Esc and `Ctrl+C` are `n` (no key to read: `n`).
pub(in crate::editor) fn ask_yesno(e: &mut Editor, q: &str) -> char {
    let saved = std::mem::replace(&mut e.dialog, true);
    let prompt = format!("{q} (y/n)?");
    // `prompt_for_input(prompt, HLF_R, ..)`: the prompt of a command line (`redir_off`: `:redir` does not get it), its key read as
    // `vgetc` reads it (not mapped, those of `:normal` first, Esc when there are none).
    let r = loop {
        // Each time on a row of its own below the one before (`gotocmdline` after `msg_didout`).
        e.next_msg_in(&prompt, "Question");
        e.show_echo(prompt.clone());
        e.msgs.no_wait = Some(e.msgs.seq);
        let ev = e.get_key(None, false).unwrap_or_else(|| crate::keys::KeyCode::Escape.into());
        use crate::keys::KeyCode;
        let ctrl = ev.modifiers.contains(crate::keys::KeyModifiers::CONTROL);
        let typed = match ev.code {
            KeyCode::Escape => break '\x1b',
            KeyCode::Char('c') if ctrl => break '\x1b',
            KeyCode::Char(c) if !ctrl => c,
            _ => continue,
        };
        // The key stays on the row after the prompt (the line of the one-key command line).
        if e.scripts.msg_silent == 0 {
            e.msgs.put_after(&typed.to_string());
        }
        if matches!(typed, 'y' | 'n') {
            break typed;
        }
    };
    // Esc and `Ctrl+C` are `n`, written after the prompt (`msg_putchar(r)`), which a redirection gets too.
    let r = if r == '\x1b' {
        // (`redir_write` pads to `msg_col`, the end of the prompt.)
        e.msgs.start_col = crate::editor::messages::cells(&prompt);
        e.capture_msg("n", true);
        if e.scripts.msg_silent == 0 {
            e.msgs.put_after("n");
        }
        'n'
    } else {
        r
    };
    e.dialog = saved;
    r
}

fn do_dialog_in(e: &mut Editor, msg: &str, buttons: &str, default: i64) -> i64 {
    // Each button has a hotkey: the char after `&`, else its first one; the default one is shown in `[]`, the others in `()`.
    let (mut hotkeys, mut shown) = (Vec::new(), String::new());
    for (i, b) in buttons.split('\n').enumerate() {
        let (mut key, mut label) = (None, String::new());
        let mut chars = b.chars().peekable();
        while let Some(c) = chars.next() {
            if c == '&' && key.is_none() && chars.peek().is_some() {
                key = chars.peek().copied();
            } else {
                label.push(c);
            }
        }
        let key = key.or_else(|| b.chars().next()).unwrap_or(' ');
        hotkeys.push(key.to_lowercase().next().unwrap_or(key));
        let at = label.find(key).unwrap_or(0);
        let (open, close) = if i64::try_from(i + 1).is_ok_and(|n| n == default.max(1)) { ('[', ']') } else { ('(', ')') };
        if !shown.is_empty() {
            shown.push_str(", ");
        }
        shown.push_str(&format!("{}{open}{key}{close}{}", &label[..at], &label[at + key.len_utf8().min(label.len() - at)..]));
    }
    // Neovim without a screen answers the default and leaves the buttons out: `:redir` collects the message only.
    e.capture_msg(&format!("{msg}\n"), false);
    // `display_confirm_msg` and the buttons of `prompt_for_input(confirm_buttons, HLF_M, ..)`: all in `MoreMsg`.
    let all = format!("{msg}\n{shown}: ");
    e.next_msg_in(&all, "MoreMsg");
    e.show_echo(all);
    let mut hit = None;
    while hit.is_none() {
        let Some(ev) = dialog_key(e) else { return default };
        use crate::keys::KeyCode;
        let ctrl = ev.modifiers.contains(crate::keys::KeyModifiers::CONTROL);
        hit = match ev.code {
            KeyCode::Enter => Some(default),
            KeyCode::Char('j' | 'm') if ctrl => Some(default),
            KeyCode::Escape => Some(0),
            KeyCode::Char('c') if ctrl => Some(0),
            KeyCode::Char(c) if !ctrl => {
                let c = c.to_lowercase().next().unwrap_or(c);
                hotkeys.iter().position(|&h| h == c).map(|i| i64::try_from(i + 1).unwrap_or(0))
            }
            _ => None,
        };
    }
    // The answer is all there is to read: no hit-enter prompt after the dialog (`no_wait_return`).
    e.msgs.clear();
    hit.unwrap_or(0)
}

/// `inputlist({textlist})`: the items are shown, then a number is asked for (`prompt_for_number`, `get_number`): Esc, `q`, `Ctrl+C`
/// and an empty answer give 0.
pub(super) fn f_inputlist(e: &mut Editor, a: &[Value]) -> Value {
    in_confirm_mode(e, |e| inputlist(e, a))
}

fn inputlist(e: &mut Editor, a: &[Value]) -> Value {
    let Value::List(l) = &a[0] else {
        e.error("E686: Argument of inputlist() must be a List");
        return int(0);
    };
    let items: Vec<Value> = l.borrow().items.iter().map(|i| i.tv.clone()).collect();
    let mut text = String::new();
    for v in &items {
        text.push_str(&e.tv_str(v));
        text.push('\n');
    }
    // The question is on the command line; `:redir` collects the items only.
    e.capture_msg(&text, false);
    text.push_str("Type number and <Enter> or click with the mouse (q or empty cancels): ");
    e.show_echo(text);
    let (mut n, mut neg, mut typed) = (0i64, false, 0);
    loop {
        let Some(ev) = dialog_key(e) else { return int(0) };
        use crate::keys::{KeyCode, KeyModifiers};
        let ctrl = ev.modifiers.contains(KeyModifiers::CONTROL);
        match ev.code {
            KeyCode::Char(c @ '0'..='9') if !ctrl => {
                n = n.wrapping_mul(10).wrapping_add(i64::from(c as u8 - b'0'));
                typed += 1;
            }
            KeyCode::Char('-') if !ctrl && typed == 0 && !neg => neg = true,
            KeyCode::Backspace | KeyCode::Delete => {
                typed = i32::max(typed - 1, 0);
                n /= 10;
            }
            KeyCode::Char('h') if ctrl => {
                typed = i32::max(typed - 1, 0);
                n /= 10;
            }
            // A click on an item: its number (the first line of the list is 0), as `prompt_for_number` gives it; one on the question is 0.
            KeyCode::Function(crate::editor::DIALOG_MOUSE_KEY) => {
                let row = e.dialog_click.take().unwrap_or(0);
                let first = i64::try_from(e.term_rows).unwrap_or(0) - 1 - i64::try_from(items.len()).unwrap_or(0);
                let n = i64::try_from(row).unwrap_or(0) - first;
                e.msgs.clear();
                return int(if n >= i64::try_from(items.len()).unwrap_or(0) { 0 } else { n });
            }
            KeyCode::Escape | KeyCode::Char('q') => {
                e.msgs.clear();
                return int(0);
            }
            KeyCode::Char('c') if ctrl => {
                e.msgs.clear();
                return int(0);
            }
            KeyCode::Enter => break,
            KeyCode::Char('j' | 'm') if ctrl => break,
            _ => {}
        }
    }
    e.msgs.clear();
    int(if neg { -n } else { n })
}
