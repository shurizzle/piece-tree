//! The command line (`:`, `/`, `?`): editing at a cursor, history, completion, `Ctrl+R`.

use std::{mem, time::Instant};

use crate::keys::{KeyCode, KeyEvent, KeyModifiers};

use super::{
    Editor, LIST_MAX, Mode, class, digraphs, graphemes, literal,
    script::{
        Value,
        auevents::{EVENT_CMDLINECHANGED, EVENT_CMDLINEENTER, EVENT_CMDLINELEAVE, EVENT_CMDLINELEAVEPRE, EVENT_CURSORMOVEDC},
    },
    search,
};

/// Where the result of the expression typed on the `=` line goes.
pub(super) enum ExprFrom {
    /// The command line or search it was started from, and the cursor in it.
    Line { mode: Mode, pos: usize },
    /// An insert session (`Ctrl+R =`); the number of keys it had recorded before.
    Insert { keys: usize },
    /// The register of the next Normal command (`"=`).
    Normal,
}

/// Start of the word before `pos` (`Ctrl+W`): the blanks, then a run of one class.
fn word_before(s: &str, pos: usize) -> usize {
    let class_at = |p: usize| s[p..].chars().next().map_or(0, class);
    let mut p = pos;
    while p > 0 && class_at(graphemes::prev(s, p)) == 0 {
        p = graphemes::prev(s, p);
    }
    if p > 0 {
        let cls = class_at(graphemes::prev(s, p));
        while p > 0 && class_at(graphemes::prev(s, p)) == cls {
            p = graphemes::prev(s, p);
        }
    }
    p
}

/// Start of the blank-separated word before `pos` (`S-Left`).
fn big_before(s: &str, pos: usize) -> usize {
    let blank = |p: usize| s[p..].chars().next().is_none_or(char::is_whitespace);
    let mut p = pos;
    while p > 0 && blank(graphemes::prev(s, p)) {
        p = graphemes::prev(s, p);
    }
    while p > 0 && !blank(graphemes::prev(s, p)) {
        p = graphemes::prev(s, p);
    }
    p
}

/// Start of the blank-separated word after `pos` (`S-Right`).
fn big_after(s: &str, pos: usize) -> usize {
    let blank = |p: usize| s[p..].chars().next().is_none_or(char::is_whitespace);
    let mut p = pos;
    while p < s.len() && !blank(p) {
        p = graphemes::next(s, p);
    }
    while p < s.len() && blank(p) {
        p = graphemes::next(s, p);
    }
    p
}

/// `incsearch_state_T`: where the search of Enter starts (`search_start`), the match shown, and whether a preview was
/// shown (`did_incsearch`).
#[derive(Clone, Copy, Default)]
pub(super) struct IncState {
    pub search_start: super::Pos,
    pub match_start: super::Pos,
    /// Cleared (`clearpos`) until a match is found.
    pub match_end: Option<super::Pos>,
    pub did: bool,
}

impl Editor {
    /// Starts typing a command or search line: the cursor is at the end of `mode`'s text. `CmdlineEnter` follows.
    pub(super) fn enter_line(&mut self, mode: Mode) {
        // `init_incsearch_state`.
        let cur = (self.win.line, self.win.col);
        self.inc_is = IncState { search_start: cur, match_start: cur, match_end: None, did: false };
        self.resume_line(mode);
        self.line_id += 1;
        self.cmdline_au(EVENT_CMDLINEENTER, true);
        self.may_trigger_modechanged();
    }

    /// The line `mode` is typed on again (back from the command-line window): the same command line, no event.
    pub(super) fn resume_line(&mut self, mode: Mode) {
        // The command line starts with `msg_start`, which forgets `keep_msg`.
        self.keep_msg = None;
        self.line_pos = match &mode {
            Mode::Command(s) | Mode::Search(s) | Mode::Expr(s) => s.len(),
            _ => 0,
        };
        self.mode = mode;
        self.cmd_lang = false;
        (self.line_over, self.line_pending, self.hist_at, self.wild) = (false, None, None, None);
    }

    /// The text of the command or search line being typed.
    pub(super) fn line_buf(&mut self) -> &mut String {
        let (Mode::Command(buf) | Mode::Search(buf) | Mode::Expr(buf)) = &mut self.mode else {
            unreachable!("line_buf outside command or search mode")
        };
        buf
    }

    /// The history the line being typed uses: `:` 0, `/` and `?` 1, `=` 2.
    fn history_of_line(&self) -> usize {
        match self.mode {
            Mode::Search(_) => 1,
            Mode::Expr(_) => 2,
            _ => 0,
        }
    }

    /// `get_cmdline_type`: the first character of the line being typed, `-` for the lines of `:append` and of a here document
    /// (`getcmdline(NUL)`); none outside a command line.
    pub(super) fn cmdline_type(&self) -> Option<char> {
        match &self.mode {
            Mode::Command(_) if self.scripts.pending_here.is_some() || self.scripts.pending_append.is_some() => Some('-'),
            Mode::Command(_) => Some(':'),
            Mode::Search(_) => Some(if self.search_back { '?' } else { '/' }),
            Mode::Expr(_) => Some('='),
            _ => None,
        }
    }

    /// `ccline.level`: a command line typed in the command-line window, or the `=` line of `Ctrl+R` on a command line, is nested
    /// in the one that is still open.
    fn cmdline_level(&self) -> i64 {
        1 + i64::from(self.cmdwin.is_some()) + i64::from(matches!(self.mode, Mode::Expr(_)) && matches!(self.expr_from, Some(ExprFrom::Line { .. })))
    }

    /// `trigger_cmd_autocmd`: `event` with the type of the line as pattern, and with `with_event` the `v:event` of
    /// `CmdlineEnter` and `CmdlineChanged` (`cmdtype`, `cmdlevel`).
    fn cmdline_au(&mut self, event: usize, with_event: bool) {
        let Some(t) = self.cmdline_type().filter(|_| self.au.has_event(event)) else { return };
        let t = t.to_string();
        let run = |e: &mut Self| {
            let id = e.buf.id;
            e.apply_autocmds(event, Some(&t), Some(&t), false, Some(id));
        };
        if with_event {
            let items = vec![("cmdlevel", Value::Int(self.cmdline_level())), ("cmdtype", Value::Str(t.as_str().into()))];
            self.with_v_event(items, run);
        } else {
            run(self);
        }
    }

    /// The end of `getcmdline`: `CmdlineLeavePre`, then `CmdlineLeave` with `v:event.abort` (`abort`: Esc, `Ctrl+C`), which an
    /// autocommand may set; `v:char` is the key `c` that ended the line. True when the line is not run.
    fn cmdline_leave_au(&mut self, c: &str, abort: bool) -> bool {
        if self.cmdline_type().is_none() || !(self.au.has_event(EVENT_CMDLINELEAVEPRE) || self.au.has_event(EVENT_CMDLINELEAVE)) {
            return abort;
        }
        self.vim_vars.borrow_mut().insert("char".into(), Value::Str(c.into()));
        self.cmdline_au(EVENT_CMDLINELEAVEPRE, false);
        let Some(t) = self.cmdline_type().filter(|_| self.au.has_event(EVENT_CMDLINELEAVE)) else { return abort };
        let t = t.to_string();
        let items = vec![("cmdlevel", Value::Int(self.cmdline_level())), ("cmdtype", Value::Str(t.as_str().into()))];
        self.with_v_event(items, |e| {
            use super::script::value::{DictItem, Lock};
            let Some(Value::Dict(d)) = e.vim_vars.borrow().get("event").cloned() else { return abort };
            // Not read-only: the autocommand may set it.
            d.borrow_mut().map.insert("abort".into(), DictItem { tv: Value::Bool(abort), lock: Lock::Unlocked, flags: 0 });
            let id = e.buf.id;
            e.apply_autocmds(EVENT_CMDLINELEAVE, Some(&t), Some(&t), false, Some(id));
            let v = d.borrow().map.get("abort").map(|i| i.tv.clone());
            let set = v.is_some_and(|v| e.to_int(&v).unwrap_or(0) != 0);
            abort || set
        })
    }

    /// `command_line_changed`: `CmdlineChanged` when the text or the cursor of the line differ from `before` (text, cursor) and
    /// the text did, then `CursorMovedC` when the cursor moved.
    fn cmdline_changed_au(&mut self, before: (&str, usize)) {
        let pos = self.line_pos;
        if self.line_buf() != before.0 {
            self.cmdline_au(EVENT_CMDLINECHANGED, true);
        }
        if pos != before.1 {
            self.cmdline_au(EVENT_CURSORMOVEDC, false);
        }
    }

    /// Leaves the line without running it; `abort` is `v:event.abort` (`gotesc`: not for Backspace on an empty line).
    pub(super) fn line_leave(&mut self, c: &str, abort: bool) {
        self.cmdline_leave_au(c, abort);
        self.line_leave_now();
    }

    fn line_leave_now(&mut self) {
        if self.scripts.pending_here.is_some() && matches!(self.mode, Mode::Command(_)) {
            // Esc in the lines of a here document: the end marker is missing.
            self.mode = Mode::Normal;
            self.heredoc_abort();
            return;
        }
        if self.scripts.pending_append.is_some() && matches!(self.mode, Mode::Command(_)) {
            // Esc in the lines of `:append`: the text ends there.
            self.mode = Mode::Normal;
            self.scripts.typed = true;
            self.append_typed_line("", true);
            self.scripts.typed = false;
            return;
        }
        if self.scripts.pending_func.is_some() && matches!(self.mode, Mode::Command(_)) {
            // Esc in the lines of a function: `:endfunction` is missing.
            self.mode = Mode::Normal;
            self.func_abort();
            return;
        }
        if matches!(self.mode, Mode::Search(_)) {
            self.search_op = None;
        }
        if matches!(self.mode, Mode::Expr(_)) {
            self.expr_restore(None);
        } else {
            self.mode = Mode::Normal;
        }
    }

    /// Starts the `=` line, to put its value where `from` says.
    pub(super) fn start_expr(&mut self, from: ExprFrom) {
        self.expr_from = Some(match from {
            ExprFrom::Line { .. } => {
                let pos = self.line_pos;
                ExprFrom::Line { mode: mem::replace(&mut self.mode, Mode::Normal), pos }
            }
            ExprFrom::Insert { .. } => ExprFrom::Insert { keys: self.insert_keys.len().saturating_sub(2) },
            ExprFrom::Normal => ExprFrom::Normal,
        });
        self.enter_line(Mode::Expr(String::new()));
    }

    /// Back from the `=` line: `result` goes in (none: Esc).
    fn expr_restore(&mut self, result: Option<String>) {
        match self.expr_from.take() {
            Some(ExprFrom::Line { mode, pos }) => {
                self.mode = mode;
                self.line_pos = pos;
                let before = self.line_buf().clone();
                if let Some(t) = result {
                    self.line_insert(&t.replace('\n', "\r"));
                }
                // The `Ctrl+R` of the line it came back to ends: its line changed. The key that ended the `=` line does not
                // compare it again.
                self.cmdline_changed_au((&before, pos));
                self.line_id += 1;
                self.line_changed(matches!(self.mode, Mode::Search(_)));
            }
            Some(ExprFrom::Insert { keys }) => {
                self.mode = Mode::Insert;
                if let Some(t) = result {
                    // A repeated insert (`3i`) types the value, not the expression.
                    self.insert_keys.truncate(keys);
                    self.insert_keys.extend(t.chars().map(|c| if c == '\n' { KeyCode::Enter.into() } else { KeyEvent::from(KeyCode::Char(c)) }));
                    self.insert(&t);
                }
            }
            Some(ExprFrom::Normal) => {
                self.mode = Mode::Normal;
                match result {
                    Some(t) => {
                        self.regs.set_expr(t);
                        self.pending.push('=');
                    }
                    None => self.pending.clear(),
                }
            }
            None => self.mode = Mode::Normal,
        }
    }

    /// Enter on the `=` line: evaluates, keeps the line in the history, and uses the value.
    fn run_expr(&mut self, src: &str) {
        self.push_history(2, src);
        match self.eval_text(src) {
            Ok(t) => self.expr_restore(Some(t)),
            Err(e) => {
                self.expr_restore(None);
                self.error(e);
            }
        }
    }

    /// Replaces the text of the line; the cursor goes to its end.
    pub(super) fn line_set(&mut self, text: String) {
        self.line_pos = text.len();
        *self.line_buf() = text;
    }

    /// Types `s` at the cursor, over the clusters it covers in overstrike mode.
    pub(super) fn line_insert(&mut self, s: &str) {
        let (at, over) = (self.line_pos, self.line_over);
        let buf = self.line_buf();
        if over {
            for _ in graphemes::iter(s) {
                if at < buf.len() {
                    let end = graphemes::next(buf, at);
                    buf.replace_range(at..end, "");
                }
            }
        }
        buf.insert_str(at, s);
        self.line_pos = at + s.len();
    }

    /// Removes `range` of the line text; the cursor goes to its start.
    fn line_cut(&mut self, range: std::ops::Range<usize>) {
        self.line_pos = range.start;
        self.line_buf().replace_range(range, "");
    }

    /// Adds a command line or search to its history (no repeat of the last one).
    fn push_history(&mut self, which: usize, line: &str) {
        let h = &mut self.history[which];
        if !line.is_empty() && h.last().is_none_or(|l| l != line) {
            h.push(line.to_string());
            if h.len() > LIST_MAX {
                h.remove(0);
            }
        }
    }

    /// Up/Down (entries starting with what was typed), S-Up/S-Down/PageUp/PageDown and `Ctrl+P`/`Ctrl+N` (any entry).
    fn line_history(&mut self, key: KeyEvent) {
        let up = matches!(key.code, KeyCode::Up | KeyCode::PageUp | KeyCode::Char('p'));
        let prefixed = matches!(key.code, KeyCode::Up | KeyCode::Down) && !key.modifiers.contains(KeyModifiers::SHIFT);
        let shown = self.line_buf().clone();
        let h = &self.history[self.history_of_line()];
        let (at, typed) = self.hist_at.take().unwrap_or((h.len(), shown));
        let filter = if prefixed { typed.as_str() } else { "" };
        let found = if up {
            h[..at].iter().rposition(|l| l.starts_with(filter))
        } else {
            h.iter().skip(at + 1).position(|l| l.starts_with(filter)).map(|i| i + at + 1)
        };
        let (at, line) = match found {
            Some(i) => (i, h[i].clone()),
            // Past the newest entry: what was typed.
            None if !up => (h.len(), typed.clone()),
            None => (at, if at < h.len() { h[at].clone() } else { typed.clone() }),
        };
        self.line_set(line);
        self.hist_at = Some((at, typed));
    }

    /// The key after `Ctrl+R` (a register, or `Ctrl+W`/`Ctrl+A`/`Ctrl+L`: the word, WORD or line
    /// under the cursor of the text) or after `Ctrl+V` (the key itself).
    fn line_pending_key(&mut self, pending: char, key: KeyEvent) {
        let ctrl = key.modifiers.contains(KeyModifiers::CONTROL);
        let text = match (pending, key.code) {
            ('r', KeyCode::Char('w')) if ctrl => self.word_under_cursor().map(|w| w.0),
            ('r', KeyCode::Char('a')) if ctrl => {
                let line = self.buf.doc.text().line(self.win.line).into_owned();
                let b = self.line_byte(self.win.line, self.win.col);
                line[b..].find(|c: char| !c.is_whitespace()).map(|i| {
                    let mut start = b + i;
                    while start > 0 && !line[..start].ends_with(char::is_whitespace) {
                        start = graphemes::prev(&line, start);
                    }
                    let end = line[b + i..].find(char::is_whitespace).map_or(line.len(), |j| b + i + j);
                    line[start..end].to_string()
                })
            }
            ('r', KeyCode::Char('=')) if !ctrl => {
                self.start_expr(ExprFrom::Line { mode: Mode::Normal, pos: 0 });
                return;
            }
            ('r', KeyCode::Char('l')) if ctrl => Some(self.buf.doc.text().line(self.win.line).into_owned()),
            // `Ctrl+R Ctrl+R` and `Ctrl+R Ctrl+O` insert the register as is, which is what a plain one does.
            ('r', KeyCode::Char('r' | 'o')) if ctrl => {
                self.line_pending = Some('r');
                return;
            }
            ('r', KeyCode::Char(c)) if !ctrl => self.reg(c).map(|r| r.text.strip_suffix('\n').unwrap_or(&r.text).replace('\n', "\r")),
            ('v', KeyCode::Char(c @ 'a'..='z')) if ctrl => Some(char::from(c as u8 - b'a' + 1).to_string()),
            ('v', KeyCode::Char(c)) if !ctrl && literal::Lit::begin(c).is_some() => {
                (self.lit, self.line_pending) = (literal::Lit::begin(c), Some('l'));
                return;
            }
            ('v', KeyCode::Char(c)) => Some(c.to_string()),
            ('k', KeyCode::Char(c)) if !ctrl => {
                (self.dig_first, self.line_pending) = (Some(c), Some('K'));
                return;
            }
            ('K', KeyCode::Char(c)) if !ctrl => self.dig_first.take().map(|a| digraphs::typed(&self.user_digraphs, a, c).to_string()),
            ('v', KeyCode::Tab) => Some("\t".into()),
            ('v', KeyCode::Escape) => Some("\x1b".into()),
            ('v', KeyCode::Enter) => Some("\r".into()),
            _ => None,
        };
        if let Some(t) = text {
            self.line_insert(&t);
        }
    }

    /// A key while the digits of a `Ctrl+V` code are typed; false when it ends the code without
    /// being a part of it.
    fn line_lit_key(&mut self, key: KeyEvent) -> bool {
        let Some(mut lit) = self.lit.take() else { return false };
        let plain = match key.code {
            KeyCode::Char(c) if !key.modifiers.intersects(KeyModifiers::CONTROL | KeyModifiers::ALT) => Some(c),
            _ => None,
        };
        let step = plain.map_or(literal::Push::End, |c| lit.push(c));
        if step == literal::Push::More {
            (self.lit, self.line_pending) = (Some(lit), Some('l'));
            return true;
        }
        if let Some(c) = lit.finish() {
            self.line_insert(c.encode_utf8(&mut [0; 4]));
        }
        step == literal::Push::Full
    }

    /// Command line (`:`) and search (`/`) input.
    pub(super) fn line_key(&mut self, key: KeyEvent) {
        let watch = self.au.has_event(EVENT_CMDLINECHANGED) || self.au.has_event(EVENT_CURSORMOVEDC);
        let before = watch.then(|| (self.line_id, self.line_buf().clone(), self.line_pos));
        self.line_key_inner(key);
        // Only the same line: one that ended, or the `=` line that started or ended, is not compared.
        if let Some((id, text, pos)) = before
            && id == self.line_id
            && self.cmdline_type().is_some()
        {
            self.cmdline_changed_au((&text, pos));
        }
    }

    fn line_key_inner(&mut self, key: KeyEvent) {
        let searching = matches!(self.mode, Mode::Search(_));
        let (ctrl, shift) = (key.modifiers.contains(KeyModifiers::CONTROL), key.modifiers.contains(KeyModifiers::SHIFT));
        let nav = ctrl && matches!(key.code, KeyCode::Char('n' | 'p'));
        // A completion (`Tab`, the menu) takes its keys first; a key typed after `Ctrl+V` is not one.
        if self.line_pending.is_none() && self.wild_key(key) {
            return;
        }
        let history = matches!(key.code, KeyCode::Up | KeyCode::Down | KeyCode::PageUp | KeyCode::PageDown) || nav;
        if !history {
            self.hist_at = None;
        }
        if let Some(p) = self.line_pending.take() {
            self.wild = None;
            // The key that ends a code typed after `Ctrl+V` goes on as an ordinary key.
            if p != 'l' || self.line_lit_key(key) {
                if p != 'l' {
                    self.line_pending_key(p, key);
                }
                return self.line_changed(searching);
            }
        }
        let (pos, len) = (self.line_pos, self.line_buf().len());
        let back = key.code == KeyCode::Backspace || (ctrl && key.code == KeyCode::Char('h'));
        match key.code {
            _ if history => self.line_history(key),
            // `wildchar` is another key when `Tab` is not: it types itself.
            KeyCode::Tab => self.line_insert("\t"),
            KeyCode::Char('d') if ctrl && matches!(self.mode, Mode::Command(_)) => self.wild_list(),
            KeyCode::Char('a') if ctrl && matches!(self.mode, Mode::Command(_)) => self.wild_all(),
            KeyCode::Char('l') if ctrl && matches!(self.mode, Mode::Command(_)) => self.wild_longest(),
            KeyCode::Char('r') if ctrl => self.line_pending = Some('r'),
            KeyCode::Char('v' | 'q') if ctrl => self.line_pending = Some('v'),
            KeyCode::Char('k') if ctrl => self.line_pending = Some('k'),
            KeyCode::Left if ctrl || shift => self.line_pos = big_before(self.line_buf(), pos),
            KeyCode::Right if ctrl || shift => self.line_pos = big_after(self.line_buf(), pos),
            KeyCode::Left if pos > 0 => self.line_pos = graphemes::prev(self.line_buf(), pos),
            KeyCode::Right if pos < len => self.line_pos = graphemes::next(self.line_buf(), pos),
            KeyCode::Home => self.line_pos = 0,
            KeyCode::Char('b') if ctrl => self.line_pos = 0,
            KeyCode::End => self.line_pos = len,
            KeyCode::Char('e') if ctrl => self.line_pos = len,
            KeyCode::Insert => self.line_over = !self.line_over,
            // On an empty line Backspace, `Ctrl+H` and Delete leave the command line.
            // `v:char` of `K_BS` and `K_DEL`: the low byte of their negative number, as `utf_char2bytes` writes it.
            // shortcut: the byte 0x95 is not UTF-8, `v:char` holds U+0095; when strings hold bytes, give it the byte.
            _ if len == 0 && (back || key.code == KeyCode::Delete) => self.line_leave(if key.code == KeyCode::Char('h') { "\x08" } else { "\u{95}" }, false),
            _ if back && pos > 0 => {
                let from = graphemes::prev(self.line_buf(), pos);
                self.line_cut(from..pos);
            }
            KeyCode::Delete if pos < len => {
                let to = graphemes::next(self.line_buf(), pos);
                self.line_cut(pos..to);
            }
            // At the end of the line Delete takes the cluster before the cursor, like Backspace.
            KeyCode::Delete if pos > 0 => {
                let from = graphemes::prev(self.line_buf(), pos);
                self.line_cut(from..pos);
            }
            KeyCode::Char('w') if ctrl => {
                let from = word_before(self.line_buf(), pos);
                self.line_cut(from..pos);
            }
            KeyCode::Char('u') if ctrl => self.line_cut(0..pos),
            // `c_<Esc>`: typed, it leaves the line; in a macro, a mapping or `:normal` (or with 'x' in 'cpoptions') it runs it.
            KeyCode::Escape if !self.key_typed || self.buf.opts.cpoptions.contains('x') => self.line_enter("\x1b"),
            KeyCode::Escape => self.line_leave("\x1b", true),
            KeyCode::Char('c') if ctrl => self.line_leave("\x03", true),
            KeyCode::Char('6' | '^') if ctrl => self.toggle_lmap(searching),
            // `ex_normal_busy`: under `:normal` and `feedkeys()` with `x` it is typed as any other key.
            _ if !matches!(self.mode, Mode::Expr(_)) && self.exec_normal == 0 && !self.buf.opts.cedit.is_empty() && super::wild::key_is_num(super::options::string_to_key(&self.buf.opts.cedit), key) => {
                let (text, pos) = (self.line_buf().clone(), self.line_pos);
                self.open_cmdwin(if searching { if self.search_back { '?' } else { '/' } } else { ':' }, &text, pos);
            }
            KeyCode::Enter => self.line_enter("\r"),
            KeyCode::Char('m') if ctrl => self.line_enter("\r"),
            KeyCode::Char('j') if ctrl => self.line_enter("\n"),
            KeyCode::Char(c) if !ctrl && !key.modifiers.contains(KeyModifiers::ALT) => self.line_insert(c.encode_utf8(&mut [0; 4])),
            // `Ctrl+G` and `Ctrl+T` move the match of 'incsearch'; without it they are typed.
            // shortcut: on a `:` line (`:s/pat`, `:g/pat`) they are typed, as rim shows no 'incsearch' for commands; when it does, move
            // there too.
            KeyCode::Char(c @ ('g' | 't')) if ctrl && searching && self.buf.opts.incsearch && !key.modifiers.contains(KeyModifiers::ALT) => {
                return self.next_incsearch(c == 'g');
            }
            // Any other control character is put in the line as it is.
            KeyCode::Char(c) if ctrl && c.is_ascii_lowercase() && !key.modifiers.contains(KeyModifiers::ALT) => {
                self.line_insert(char::from(c as u8 & 0x1f).encode_utf8(&mut [0; 4]))
            }
            _ => {}
        }
        // The command-line window took over (`Ctrl+F`): its cursor is not the search preview's.
        let in_cmdwin = self.cmdwin.as_ref().is_some_and(|c| c.win == self.win.id);
        if !in_cmdwin && (self.mode != Mode::Normal || !matches!(key.code, KeyCode::Enter | KeyCode::Char('m' | 'j'))) {
            self.line_changed(searching);
        }
    }

    /// Enter (the key `c`): runs the command or the search, unless a `CmdlineLeave` autocommand set `v:event.abort`.
    pub(super) fn line_enter(&mut self, c: &str) {
        if self.cmdline_leave_au(c, false) {
            return self.line_leave_now();
        }
        match mem::replace(&mut self.mode, Mode::Normal) {
            Mode::Command(cmd) => self.run_command(&cmd),
            Mode::Search(typed) => self.run_search(&typed),
            Mode::Expr(src) => self.run_expr(&src),
            _ => unreachable!("line_enter outside command or search mode"),
        }
    }

    /// While a here document waits for lines the command line is open again, without a `:` in front.
    fn heredoc_prompt(&mut self) {
        if (self.scripts.pending_here.is_some() || self.scripts.pending_func.is_some() || self.scripts.pending_append.is_some()) && self.mode == Mode::Normal {
            // The lines of `:append` start with the autoindent.
            let indent = self.append_prompt();
            self.enter_line(Mode::Command(indent));
        }
    }

    /// Runs the command line `cmd` and remembers it.
    pub(super) fn run_command(&mut self, cmd: &str) {
        // A typed command line waited for its key, or redrew: nothing is left to scroll.
        self.msgs.scrolled = false;
        self.keep_msg = None;
        // The lines of a here document typed at the prompt (`getexline`): not commands, not kept in the history.
        if self.scripts.pending_here.is_some() {
            self.scripts.typed = true;
            self.heredoc_typed_line(cmd, false);
            self.scripts.typed = false;
            self.heredoc_prompt();
            return;
        }
        if self.scripts.pending_append.is_some() {
            self.scripts.typed = true;
            self.append_typed_line(cmd, false);
            self.scripts.typed = false;
            self.heredoc_prompt();
            return;
        }
        if self.scripts.pending_func.is_some() {
            self.scripts.typed = true;
            self.func_typed_line(cmd, false);
            // What follows `:endfunction | ...` runs now.
            if let Some(next) = self.scripts.nextcmd.take() {
                self.command(&next);
            }
            self.scripts.typed = false;
            self.heredoc_prompt();
            return;
        }
        self.push_history(0, cmd);
        self.msgs.start_col = 1 + super::graphemes::iter(cmd).map(|g| super::graphemes::width(g, 1)).sum::<usize>();
        self.scripts.typed = true;
        if !self.command(cmd) {
            self.quit = true;
        }
        self.scripts.typed = false;
        self.heredoc_prompt();
        // `.` does not repeat `:` commands (vim); a confirm session ends the group itself.
        if self.mode != Mode::Confirm {
            self.rec_cmd = None;
            self.end_command();
        }
    }

    /// Runs the search `typed` (pattern and offset) from `search_origin`, in the direction of `search_back`.
    pub(super) fn run_search(&mut self, typed: &str) {
        let search_op = self.search_op.take();
        self.push_history(1, typed);
        // `finish_incsearch_highlighting`: after a preview the search starts at `search_start` (`Ctrl+G` and `Ctrl+T` move it), and
        // the jump list has where `/` started; without one, where the cursor is (`Ctrl+G` moves it).
        if std::mem::take(&mut self.inc_is.did) {
            if self.inc_is.search_start != self.search_origin {
                (self.win.line, self.win.col) = self.search_origin;
                self.set_jump();
            }
            (self.win.line, self.win.col) = self.inc_is.search_start;
        }
        // `nv_search`: the search sets the `''` mark only when the cursor did not move.
        let mark = (self.win.line, self.win.col) == self.search_origin;
        self.inc_search = None;
        let (pat, off) = search::split_typed(typed, if self.search_back { '?' } else { '/' });
        let offset = search::Offset::parse(off);
        if !pat.is_empty() {
            match self.new_search(pat) {
                Ok(s) => self.set_last_search(Some(s)),
                Err(e) => {
                    self.error(e);
                    return self.clamp_normal();
                }
            }
        }
        // A new `/` or `?` sets the direction and offset of the last search, also
        // when it reuses the pattern (`//e`).
        if let Some(s) = &mut self.last_search {
            (s.back, s.offset) = (self.search_back, offset);
        }
        self.search_landing = None;
        if let Some((op, reg, from, n)) = search_op {
            // `d/pat`: from where the operator started to the match.
            (self.win.line, self.win.col) = from;
            if let Some((to, kind)) = self.search_motion(!self.search_back, n, None) {
                let (from, to) = self.include_folds(from, to, kind);
                let (from, to, kind) = self.exclusive_rule(from, to, kind);
                let kind = self.delete_rule(op, from, to, kind);
                self.cur_reg = reg;
                self.operate_pending(op, from, to, kind);
                self.end_command();
            } else if self.last_search.is_none() {
                self.error("E35: No previous regular expression");
            }
        } else if let Some((to, _)) = self.search_motion(!self.search_back, 1, None) {
            // `setpcmark` does nothing under `:global`: the mark stays.
            let busy = self.scripts.global_busy;
            self.scripts.global_busy |= !mark;
            self.move_to('n', to);
            self.scripts.global_busy = busy;
        } else if self.last_search.is_none() {
            self.error("E35: No previous regular expression");
        }
        self.clamp_normal();
    }

    /// After a key on the search line: the incsearch preview, or the cursor back where `/` started
    /// once the search was left with Esc.
    pub(super) fn line_changed(&mut self, searching: bool) {
        if !searching {
            return;
        }
        // `may_do_incsearch_highlighting`: a key waits, so the search and the preview wait for the last one. Not when the search line is
        // left (Esc, Enter): the cursor goes back at once.
        if self.buf.opts.incsearch && matches!(self.mode, Mode::Search(_)) && self.char_avail() {
            self.incsearch_postponed = true;
            return;
        }
        self.incsearch_postponed = false;
        // incsearch: the cursor previews the first match from `search_start`; Esc goes back where `/` started.
        // A pattern that does not compile yet (`(`) shows nothing.
        if !matches!(self.mode, Mode::Search(_)) {
            // `finish_incsearch_highlighting` of Esc: back where `/` started, unless no preview was shown (the cursor stays where
            // `Ctrl+G` put it).
            if std::mem::take(&mut self.inc_is.did) {
                (self.win.line, self.win.col) = self.search_origin;
            }
            self.inc_search = None;
            return;
        }
        if matches!(&self.mode, Mode::Search(t) if t.is_empty()) {
            self.inc_is.search_start = self.search_origin;
        }
        (self.win.line, self.win.col) = self.inc_is.search_start;
        let delim = if self.search_back { '?' } else { '/' };
        self.inc_is.did |= self.buf.opts.incsearch;
        self.inc_search = match &self.mode {
            Mode::Search(typed) if self.buf.opts.incsearch => {
                Some(search::split_typed(typed, delim).0).filter(|p| !p.is_empty()).and_then(|p| self.new_search(p).ok())
            }
            _ => None,
        };
        // `may_do_incsearch_highlighting` searches for at most 500 ms (`sa_tm`): past it, nothing found.
        let deadline = Instant::now() + self.incsearch_limit;
        if let Some(s) = self.inc_search.clone()
            && let Ok(Some((m, _))) = self.find_match_until(&s.re, !self.search_back, self.offset(), Some(deadline))
        {
            (self.win.line, self.win.col) = self.pos_of(m.start);
            (self.inc_is.match_start, self.inc_is.match_end) = (self.pos_of(m.start), Some(self.pos_of(m.end)));
        }
    }

    /// `may_do_command_line_next_incsearch`: `Ctrl+G` (`next`) or `Ctrl+T` moves the 'incsearch' match to the next or previous
    /// one, and the search of Enter starts next to it. The line does not change.
    // shortcut: the count of `3/` is not used, as the preview does not use it either; when it does, search that many times.
    fn next_incsearch(&mut self, next: bool) {
        let Mode::Search(typed) = &self.mode else { return };
        let delim = if self.search_back { '?' } else { '/' };
        // The whole line is the pattern (an offset too); a delimiter at its end is not searched for, `//` is the last pattern.
        let re = if typed.starts_with(delim) {
            let Some(s) = &self.last_search else { return };
            s.re.clone()
        } else {
            if typed.is_empty() {
                return;
            }
            let mut pat = typed.clone();
            if pat.len() > 2 && pat.ends_with(delim) {
                pat.pop();
                if pat.ends_with('\\') {
                    pat.pop();
                    pat.push(delim);
                }
            }
            match self.new_search(&pat) {
                Ok(s) => s.re,
                Err(_) => return self.vim_beep("error"),
            }
        };
        let IncState { match_start, match_end, .. } = self.inc_is;
        let deadline = Instant::now() + self.incsearch_limit;
        let found = match (next, match_end) {
            // No match yet: `match_end` is cleared, line 0, so a match at the very start is found too.
            (true, None) => search::find_forward_until(self.buf.doc.text(), &re, 0, 0, Some(deadline)),
            (true, Some(mut t)) => {
                if match_start < t {
                    self.decl(&mut t);
                }
                self.find_match_until(&re, true, self.offset_of(t), Some(deadline))
            }
            (false, _) => self.find_match_until(&re, false, self.offset_of(match_start), Some(deadline)),
        };
        let Ok(Some((m, _))) = found else {
            return self.vim_beep("error");
        };
        let t = self.pos_of(m.start);
        let mut start = match_start;
        if !next && delim != '?' {
            start = t;
            self.decl(&mut start);
        } else if next && delim == '?' {
            start = t;
            self.incl(&mut start);
        }
        if t < start && next {
            // Wrapped around.
            start = t;
            if delim == '?' {
                self.incl(&mut start);
            } else {
                self.decl(&mut start);
            }
        }
        let end = self.pos_of(m.end);
        (self.inc_is.search_start, self.inc_is.match_start, self.inc_is.match_end) = (start, t, Some(end));
        (self.win.line, self.win.col) = end;
    }
}
