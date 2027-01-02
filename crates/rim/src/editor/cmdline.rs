//! The command line (`:`, `/`, `?`): editing at a cursor, history, completion, `Ctrl+R`.

use std::mem;

use crate::keys::{KeyCode, KeyEvent, KeyModifiers};

use super::{
    Editor, Mode, class, cmdhist, digraphs, graphemes, literal,
    script::{
        Value,
        auevents::{
            EVENT_CMDLINECHANGED, EVENT_CMDLINEENTER, EVENT_CMDLINELEAVE, EVENT_CMDLINELEAVEPRE,
            EVENT_CURSORMOVEDC,
        },
    },
    search,
};

/// The command line of `input()`, `inputsecret()` and `inputdialog()` (`getcmdline_prompt`): a `Mode::Command` line with a prompt in
/// front of it, which ends with `result` (none: still being typed; `Some(None)`: cancelled).
pub(super) struct InputLine {
    /// The part of the prompt after its last line break.
    pub prompt: String,
    /// `inputsecret()`: the line is drawn as `*` and has no history.
    pub secret: bool,
    /// The `{completion}` of `input()`: the kind and the function of `custom` and `customlist`.
    pub complete: Option<(&'static str, Option<String>)>,
    /// `prompt_for_input` (the number of `:tselect`): the keys are not mapped (`no_mapping`).
    pub no_mapping: bool,
    /// The group the prompt is drawn in (`ccline.hl_id`, `redrawcmdprompt`), 0 for none.
    pub hl: usize,
    pub result: Option<Option<String>>,
}

/// Where the result of the expression typed on the `=` line goes.
pub(super) enum ExprFrom {
    /// The command line or search it was started from, and the cursor in it.
    Line { mode: Mode, pos: usize },
    /// An insert session (`Ctrl+R =`); the number of keys it had recorded before, and of the keys `.` repeats (none when replaying).
    Insert {
        keys: usize,
        rec: Option<usize>,
        literal: bool,
    },
    /// The register of the next Normal or Visual mode command (`"=`, `@=`); the Visual mode it came from.
    Normal(Option<super::VKind>),
}

/// Start of the word before `pos` (`Ctrl+W`): the blanks, then a run of one class.
fn word_before(s: &str, pos: usize, kw: &super::wordclass::Chartab) -> usize {
    let class_at = |p: usize| s[p..].chars().next().map_or(0, |c| class(c, kw));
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
#[derive(Clone, Default)]
pub(super) struct IncState {
    /// `save_cursor`: where the cursor was when the line started.
    pub save_cursor: super::Pos,
    pub search_start: super::Pos,
    pub match_start: super::Pos,
    /// Cleared (`clearpos`) until a match is found.
    pub match_end: Option<super::Pos>,
    pub did: bool,
    /// `search_first_line`, `search_last_line` (1-based; 0 and `usize::MAX`: every line): the range of a `:s`, `:g`... line.
    pub first: usize,
    pub last: usize,
    /// The count of `3/`, 1 for `:` (`s->count`).
    pub count: usize,
    /// The bytes of the match shown (`IncSearch`), none while nothing is found.
    pub cur: Option<std::ops::Range<usize>>,
}

/// The pattern 'incsearch' shows: the line, the delimiter (`search_delim`), where the pattern starts (`skiplen`) and its length
/// (`patlen`; on a search line the whole line), and the kind of line (`firstc`: `/`, `?` or `:`).
pub(super) struct IncPat {
    text: String,
    delim: char,
    skip: usize,
    len: usize,
    firstc: char,
}

/// `empty_pattern_magic`: a pattern that matches everywhere (empty, or ending in `\|`; `|` after `\v`).
fn empty_pattern(p: &str) -> bool {
    let b = p.as_bytes();
    let mut len = b.len();
    while len >= 2 && b[len - 2] == b'\\' && b"mMvVcCZ".contains(&b[len - 1]) {
        len -= 2;
    }
    // The magic in effect at the end: the last `\v`, `\m`, `\M` or `\V`.
    let mut very = false;
    let mut i = 0;
    while i + 1 < len {
        if b[i] == b'\\' {
            match b[i + 1] {
                b'v' => very = true,
                b'm' | b'M' | b'V' => very = false,
                _ => {}
            }
            i += 2;
        } else {
            i += 1;
        }
    }
    len == 0
        || (len > 1
            && ((b[len - 2] == b'\\' && b[len - 1] == b'|' && !very)
                || (b[len - 2] != b'\\' && b[len - 1] == b'|' && very)))
}

impl Editor {
    /// Starts typing a command or search line: the cursor is at the end of `mode`'s text. `CmdlineEnter` follows.
    pub(super) fn enter_line(&mut self, mode: Mode) {
        // The new command line is drawn over the one left there.
        self.cmdline_left = None;
        // `command_line_enter`: `msg_grid_validate()`.
        self.msgs.grid = true;
        // `init_incsearch_state`.
        let cur = (self.win.line, self.win.col);
        self.inc_is = IncState {
            save_cursor: cur,
            search_start: cur,
            match_start: cur,
            match_end: None,
            did: false,
            first: 0,
            last: usize::MAX,
            count: 1,
            cur: None,
        };
        self.resume_line(mode);
        // `getcmdline`: `init_history` at the start of each command line.
        self.history.init(self.buf.opts.history);
        if self.cmdline_level() == 1 {
            self.history.firstc = self.cmdline_type();
        }
        self.line_typed = false;
        self.line_ignore_drag = true;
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

    /// The history the line being typed uses.
    fn history_of_line(&self) -> usize {
        match self.mode {
            Mode::Search(_) => cmdhist::HIST_SEARCH,
            Mode::Expr(_) => cmdhist::HIST_EXPR,
            _ if self.input_line.is_some() => cmdhist::HIST_INPUT,
            _ => cmdhist::HIST_CMD,
        }
    }

    /// `get_cmdline_type`: the first character of the line being typed, `-` for the lines of `:append` and of a here document
    /// (`getcmdline(NUL)`); none outside a command line.
    pub(super) fn cmdline_type(&self) -> Option<char> {
        match &self.mode {
            Mode::Command(_) if self.input_line.is_some() => Some('@'),
            Mode::Command(_)
                if self.scripts.pending_here.is_some() || self.scripts.pending_append.is_some() =>
            {
                Some('-')
            }
            Mode::Command(_) => Some(':'),
            Mode::Search(_) => Some(if self.search_back { '?' } else { '/' }),
            Mode::Expr(_) => Some('='),
            _ => None,
        }
    }

    /// `ccline.level`: the `=` line of `Ctrl+R` on a command line is nested in the one that is still open.
    fn cmdline_level(&self) -> i64 {
        1 + i64::from(
            matches!(self.mode, Mode::Expr(_))
                && matches!(self.expr_from, Some(ExprFrom::Line { .. })),
        )
    }

    /// `trigger_cmd_autocmd`: `event` with the type of the line as pattern, and with `with_event` the `v:event` of
    /// `CmdlineEnter` and `CmdlineChanged` (`cmdtype`, `cmdlevel`).
    fn cmdline_au(&mut self, event: usize, with_event: bool) {
        let Some(t) = self.cmdline_type().filter(|_| self.au.has_event(event)) else {
            return;
        };
        let t = t.to_string();
        let run = |e: &mut Self| {
            let id = e.buf.id;
            e.apply_autocmds(event, Some(&t), Some(&t), false, Some(id));
        };
        // The line of `input()` has no `v:event`.
        if with_event && self.input_line.is_none() {
            let items = vec![
                ("cmdlevel", Value::Int(self.cmdline_level())),
                ("cmdtype", Value::Str(t.as_str().into())),
            ];
            self.with_v_event(items, run);
        } else {
            run(self);
        }
    }

    /// The end of `getcmdline`: `CmdlineLeavePre`, then `CmdlineLeave` with `v:event.abort` (`abort`: Esc, `Ctrl+C`), which an
    /// autocommand may set; `v:char` is the key `c` that ended the line. True when the line is not run.
    fn cmdline_leave_au(&mut self, c: &str, abort: bool) -> bool {
        if self.cmdline_type().is_none()
            || !(self.au.has_event(EVENT_CMDLINELEAVEPRE) || self.au.has_event(EVENT_CMDLINELEAVE))
        {
            return abort;
        }
        self.vim_vars
            .borrow_mut()
            .insert("char".into(), Value::Str(c.into()));
        self.cmdline_au(EVENT_CMDLINELEAVEPRE, false);
        let Some(t) = self
            .cmdline_type()
            .filter(|_| self.au.has_event(EVENT_CMDLINELEAVE))
        else {
            return abort;
        };
        let t = t.to_string();
        if self.input_line.is_some() {
            let id = self.buf.id;
            self.apply_autocmds(EVENT_CMDLINELEAVE, Some(&t), Some(&t), false, Some(id));
            return abort;
        }
        let items = vec![
            ("cmdlevel", Value::Int(self.cmdline_level())),
            ("cmdtype", Value::Str(t.as_str().into())),
        ];
        self.with_v_event(items, |e| {
            use super::script::value::{DictItem, Lock};
            let Some(Value::Dict(d)) = e.vim_vars.borrow().get("event").cloned() else {
                return abort;
            };
            // Not read-only: the autocommand may set it.
            d.borrow_mut().map.insert(
                "abort".into(),
                DictItem {
                    tv: Value::Bool(abort),
                    lock: Lock::Unlocked,
                    flags: 0,
                },
            );
            let id = e.buf.id;
            e.apply_autocmds(EVENT_CMDLINELEAVE, Some(&t), Some(&t), false, Some(id));
            let v = d.borrow().map.get("abort").map(|i| i.tv.clone());
            let set = v.is_some_and(|v| e.to_int(&v).unwrap_or(0) != 0);
            abort || set
        })
    }

    /// `setcmdline()` changed the line: `CmdlineChanged` (the cursor moved too: no `CursorMovedC`).
    pub(super) fn cmdline_changed_after_set(&mut self) {
        self.cmdline_au(EVENT_CMDLINECHANGED, true);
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
        // A line that is given up goes into its history all the same (`getcmdline_int` puts it there before it looks at `gotesc`).
        if abort
            && self.input_line.is_none()
            && self.scripts.pending_here.is_none()
            && self.scripts.pending_append.is_none()
            && self.scripts.pending_func.is_none()
        {
            let kept = match &self.mode {
                Mode::Command(t) => Some((cmdhist::HIST_CMD, t.clone())),
                Mode::Search(t) => Some((cmdhist::HIST_SEARCH, t.clone())),
                Mode::Expr(t) => Some((cmdhist::HIST_EXPR, t.clone())),
                _ => None,
            };
            if let Some((which, text)) = kept {
                self.push_history(which, &text);
            }
        }
        self.line_leave_now();
    }

    fn line_leave_now(&mut self) {
        // Esc or `Ctrl+C` on the line of `input()`: nothing is typed.
        if let Some(i) = self
            .input_line
            .as_mut()
            .filter(|_| matches!(self.mode, Mode::Command(_)))
        {
            i.result = Some(None);
            self.mode = Mode::Normal;
            return;
        }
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
            let from_line = matches!(self.expr_from, Some(ExprFrom::Line { .. }));
            self.expr_restore(None);
            if !from_line {
                self.may_trigger_modechanged();
            }
        } else {
            self.mode = Mode::Normal;
        }
    }

    /// Starts the `=` line, to put its value where `from` says.
    pub(super) fn start_expr(&mut self, from: ExprFrom) {
        self.expr_from = Some(match from {
            ExprFrom::Line { .. } => {
                let pos = self.line_pos;
                ExprFrom::Line {
                    mode: mem::replace(&mut self.mode, Mode::Normal),
                    pos,
                }
            }
            ExprFrom::Insert { literal, .. } => ExprFrom::Insert {
                literal,
                keys: self.insert_keys.len().saturating_sub(2),
                rec: (!self.replaying).then(|| self.rec.len().saturating_sub(2)),
            },
            ExprFrom::Normal(_) => ExprFrom::Normal(match self.mode {
                Mode::Visual(k) => Some(k),
                _ => None,
            }),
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
                // `redrawcmd` after the `=` line ends draws the line it came back to, which a redirection collects.
                if let Some(c) = self.cmdline_type() {
                    self.verbose_open();
                    self.msgs.capture(&format!("{c}{before}"), false);
                }
                // `setcmdpos()` moved the cursor before the value goes in.
                if let Some(p) = self.new_cmdpos.take() {
                    self.line_pos = self.line_clamp(p);
                }
                if let Some(t) = result {
                    self.line_insert(&t);
                }
                // The `Ctrl+R` of the line it came back to ends: its line changed. The key that ended the `=` line does not
                // compare it again.
                self.cmdline_changed_au((&before, pos));
                self.line_id += 1;
                self.line_changed(matches!(self.mode, Mode::Search(_)));
            }
            Some(ExprFrom::Insert { keys, rec, literal }) => {
                self.mode = Mode::Insert;
                // `stuffescaped`: with `literally` a control char goes in after a `Ctrl+V` (a line break is then a NUL).
                let lit = |c: char| literal && ((c < ' ' && c != '\t') || c == '\x7f');
                let result = result.map(|t| {
                    t.chars()
                        .map(|c| if lit(c) && c == '\n' { '\0' } else { c })
                        .collect::<String>()
                });
                let as_keys = |t: &str| -> Vec<KeyEvent> {
                    t.chars()
                        .flat_map(|c| {
                            let mut v = Vec::new();
                            if lit(if c == '\0' { '\n' } else { c }) {
                                v.push(KeyEvent::new(KeyCode::Char('v'), KeyModifiers::CONTROL));
                            }
                            v.push(match c {
                                '\n' => KeyCode::Enter.into(),
                                '\0' => KeyEvent::new(KeyCode::Char('j'), KeyModifiers::CONTROL),
                                c => KeyEvent::from(KeyCode::Char(c)),
                            });
                            v
                        })
                        .collect()
                };
                // `insert_reg`: `.` repeats the value that went in (stuffed as typed), not `Ctrl+R =` and the expression.
                if let Some(at) = rec {
                    self.rec.truncate(at);
                    if let Some(t) = &result {
                        self.rec.extend(as_keys(t));
                    }
                }
                if let Some(t) = result {
                    // A repeated insert (`3i`) types the value, not the expression.
                    self.insert_keys.truncate(keys);
                    self.insert_keys.extend(as_keys(&t));
                    self.insert(&t);
                }
            }
            Some(ExprFrom::Normal(vis)) => {
                self.mode = vis.map_or(Mode::Normal, Mode::Visual);
                match result {
                    // `nv_at`: `@=` runs once the expression is there (`do_execreg`).
                    Some(_) if self.at_expr == 1 => {
                        self.at_expr = 2;
                        match vis {
                            Some(k) => self.visual_key(KeyCode::Char('=').into(), k),
                            None => self.normal_key(KeyCode::Char('=').into()),
                        }
                    }
                    Some(_) => self.pending.push('='),
                    None => {
                        self.at_expr = 0;
                        self.pending.clear();
                    }
                }
            }
            None => self.mode = Mode::Normal,
        }
    }

    /// Enter on the `=` line: evaluates, keeps the line in the history, and uses the value.
    fn run_expr(&mut self, src: &str) {
        self.push_history(2, src);
        // The line the `=` was typed on is the command line the expression sees (`getcmdline()`, `setcmdline()`).
        let parent = match self.expr_from.take() {
            Some(ExprFrom::Line { mode, pos }) => {
                self.mode = mode;
                Some(mem::replace(&mut self.line_pos, pos))
            }
            other => {
                self.expr_from = other;
                None
            }
        };
        self.new_cmdpos = None;
        // The expression runs back in the mode the `=` line was opened from (`State = save_State`, `may_trigger_modechanged`).
        match self.expr_from {
            Some(ExprFrom::Insert { .. }) => self.mode = Mode::Insert,
            Some(ExprFrom::Normal(vis)) => self.mode = vis.map_or(Mode::Normal, Mode::Visual),
            _ => {}
        }
        if parent.is_none() {
            self.may_trigger_modechanged();
        }
        let insert_from = matches!(self.expr_from, Some(ExprFrom::Insert { .. }));
        // `get_expr_register`: Normal mode keeps the expression (`set_expr_line`, an empty line keeps the last one); the put
        // evaluates it (`get_spec_reg`).
        let value = if matches!(self.expr_from, Some(ExprFrom::Normal(_))) {
            if !src.is_empty() {
                self.regs.expr_line = Some(src.to_string());
            }
            Ok(String::new())
        } else {
            self.eval_to_string(src)
        };
        if let Some(pos) = parent {
            let mode = mem::replace(&mut self.mode, Mode::Normal);
            self.expr_from = Some(ExprFrom::Line {
                mode,
                pos: mem::replace(&mut self.line_pos, pos),
            });
        }
        match value {
            Ok(t) => self.expr_restore(Some(t)),
            Err(e) => {
                self.expr_restore(None);
                // The `=` line the Insert mode typed stays above the error message, as `msg_scroll` leaves it (`=foo`).
                if insert_from {
                    self.msgs.head = Some(format!("={src}"));
                }
                self.error(e);
            }
        }
    }

    /// `p` as a cursor of the line: not past its end, and on the start of a char.
    pub(super) fn line_clamp(&mut self, p: usize) -> usize {
        let buf = self.line_buf();
        let mut p = p.min(buf.len());
        while !buf.is_char_boundary(p) {
            p -= 1;
        }
        p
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

    /// The line ends: it goes into its history when it is not empty and some key of it was typed (a search always).
    fn push_history(&mut self, which: usize, line: &str) {
        if !line.is_empty() && (self.line_typed || which == cmdhist::HIST_SEARCH) {
            let sep = if which == cmdhist::HIST_SEARCH {
                if self.search_back { '?' } else { '/' }
            } else {
                '\0'
            };
            self.history.add(which, line, sep, Some(self.maptick));
            if which == cmdhist::HIST_CMD {
                self.new_last_cmdline = Some(line.to_string());
            }
        }
    }

    /// Up/Down (entries starting with what was typed), S-Up/S-Down/PageUp/PageDown and `Ctrl+P`/`Ctrl+N` (any entry).
    fn line_history(&mut self, key: KeyEvent) {
        let up = matches!(key.code, KeyCode::Up | KeyCode::PageUp | KeyCode::Char('p'));
        let prefixed = matches!(key.code, KeyCode::Up | KeyCode::Down)
            && !key.modifiers.contains(KeyModifiers::SHIFT);
        let shown = self.line_buf().clone();
        let h = self.history.list(self.history_of_line());
        let (at, typed) = self.hist_at.take().unwrap_or((h.len(), shown));
        let filter = if prefixed { typed.as_str() } else { "" };
        let found = if up {
            h[..at].iter().rposition(|l| l.text.starts_with(filter))
        } else {
            h.iter()
                .skip(at + 1)
                .position(|l| l.text.starts_with(filter))
                .map(|i| i + at + 1)
        };
        let (at, line) = match found {
            Some(i) => (i, h[i].text.clone()),
            // Past the newest entry: what was typed.
            None if !up => (h.len(), typed.clone()),
            None => (
                at,
                if at < h.len() {
                    h[at].text.clone()
                } else {
                    typed.clone()
                },
            ),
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
                    let end = line[b + i..]
                        .find(char::is_whitespace)
                        .map_or(line.len(), |j| b + i + j);
                    line[start..end].to_string()
                })
            }
            ('r', KeyCode::Char('=')) if !ctrl => {
                self.start_expr(ExprFrom::Line {
                    mode: Mode::Normal,
                    pos: 0,
                });
                return;
            }
            ('r', KeyCode::Char('l')) if ctrl => {
                Some(self.buf.doc.text().line(self.win.line).into_owned())
            }
            // `Ctrl+R Ctrl+R` and `Ctrl+R Ctrl+O` insert the register as is, which is what a plain one does.
            ('r', KeyCode::Char('r' | 'o')) if ctrl => {
                self.line_pending = Some('r');
                return;
            }
            ('r', KeyCode::Char(c)) if !ctrl => self.reg(c).map(|r| {
                r.text
                    .strip_suffix('\n')
                    .unwrap_or(&r.text)
                    .replace('\n', "\r")
            }),
            ('v', KeyCode::Char(c @ 'a'..='z')) if ctrl => {
                Some(char::from(c as u8 - b'a' + 1).to_string())
            }
            ('v', KeyCode::Char(c)) if !ctrl && literal::Lit::begin(c).is_some() => {
                (self.lit, self.line_pending) = (literal::Lit::begin(c), Some('l'));
                return;
            }
            ('v', KeyCode::Char(c)) => Some(c.to_string()),
            ('k', KeyCode::Char(c)) if !ctrl => {
                (self.dig_first, self.line_pending) = (Some(c), Some('K'));
                return;
            }
            ('K', KeyCode::Char(c)) if !ctrl => self
                .dig_first
                .take()
                .map(|a| digraphs::typed(&self.user_digraphs, a, c).to_string()),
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
        let Some(mut lit) = self.lit.take() else {
            return false;
        };
        let plain = match key.code {
            KeyCode::Char(c)
                if !key
                    .modifiers
                    .intersects(KeyModifiers::CONTROL | KeyModifiers::ALT) =>
            {
                Some(c)
            }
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

    /// `cmd_startcol`: the cells before the text (the prompt of `input()` as `cmdindent`, the first char).
    fn cmd_startcol(&self) -> usize {
        match &self.input_line {
            Some(i) => super::render::str_width(&i.prompt),
            None => usize::from(self.cmdline_type() != Some('-')),
        }
    }

    /// The cells of the text before byte `to` (`cmd_screencol`, a secret line shows a `*` for each char).
    fn cmd_cells(&self, to: usize) -> usize {
        let (Mode::Command(s) | Mode::Search(s) | Mode::Expr(s)) = &self.mode else {
            return 0;
        };
        self.cmd_cells_of(s, to)
    }

    fn cmd_cells_of(&self, s: &str, to: usize) -> usize {
        let s = &s[..to.min(s.len())];
        if self.input_line.as_ref().is_some_and(|i| i.secret) {
            s.chars().count()
        } else {
            super::render::str_width(s)
        }
    }

    /// A mouse key on the command line (the mouse cases of `command_line_handle_key`). `key` is the button (0 left, 1 middle, 2 right;
    /// `None` any other key: wheel, X1/X2, `<MouseMove>`, all ignored) and `press` 0 press, 1 drag, 2 release.
    pub(super) fn cmdline_mouse(&mut self, button: Option<u8>, press: u8) {
        match (button, press) {
            (Some(1), 0) => {
                // `cmdline_paste(clipboard ? '*' : 0, true, true)`: the lines go in with no line break between them (`remcr`).
                let name = if self.clipboard_reader.is_some() {
                    '*'
                } else {
                    '"'
                };
                if let Some(r) = self.reg(name) {
                    let t = r.text.replace('\n', "");
                    self.line_insert(&t);
                }
            }
            (Some(0 | 2), 1 | 2) if self.line_ignore_drag => {}
            (Some(0 | 2), _) => {
                // `command_line_left_right_mouse`: the cursor goes to the char under `mouse_row`, `mouse_col`.
                self.line_ignore_drag = press == 2;
                let (x, y) = self.mouse_place();
                let cols = self.screen.w.max(1);
                let text = self.line_buf().clone();
                let total = self.cmd_startcol() + self.cmd_cells(text.len());
                let cmdline_row = self
                    .term_rows
                    .saturating_sub(self.buf.opts.cmdheight.max(total / cols + 1));
                let mut spos = self.cmd_startcol();
                let mut at = 0;
                for g in graphemes::iter(&text) {
                    let cells = self.cmd_cells(at + g.len()) - self.cmd_cells(at);
                    if y <= cmdline_row + spos / cols && x < spos % cols + cells {
                        break;
                    }
                    // `correct_screencol`: a double-wide char that does not fit starts the next row.
                    if cells > 1 && spos % cols + cells > cols {
                        spos += 1;
                    }
                    spos += cells;
                    at += g.len();
                }
                self.line_pos = at;
            }
            _ => {}
        }
    }

    /// Command line (`:`) and search (`/`) input.
    pub(super) fn line_key(&mut self, key: KeyEvent) {
        let watch =
            self.au.has_event(EVENT_CMDLINECHANGED) || self.au.has_event(EVENT_CURSORMOVEDC);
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
        if self.key_typed {
            self.line_typed = true;
        }
        let searching = matches!(self.mode, Mode::Search(_));
        let (ctrl, shift) = (
            key.modifiers.contains(KeyModifiers::CONTROL),
            key.modifiers.contains(KeyModifiers::SHIFT),
        );
        let nav = ctrl && matches!(key.code, KeyCode::Char('n' | 'p'));
        // A completion (`Tab`, the menu) takes its keys first; a key typed after `Ctrl+V` is not one.
        if self.line_pending.is_none() && self.wild_key(key) {
            return;
        }
        let history = matches!(
            key.code,
            KeyCode::Up | KeyCode::Down | KeyCode::PageUp | KeyCode::PageDown
        ) || nav;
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
            KeyCode::Char('l') if ctrl && matches!(self.mode, Mode::Command(_)) => {
                self.wild_longest()
            }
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
            _ if len == 0 && (back || key.code == KeyCode::Delete) => self.line_leave(
                if key.code == KeyCode::Char('h') {
                    "\x08"
                } else {
                    "\u{95}"
                },
                false,
            ),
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
                let kw = self.buf.opts.kw;
                let from = word_before(self.line_buf(), pos, &kw);
                self.line_cut(from..pos);
            }
            KeyCode::Char('u') if ctrl => self.line_cut(0..pos),
            // `c_<Esc>`: typed, it leaves the line; in a macro, a mapping or `:normal` (or with 'x' in 'cpoptions') it runs it.
            KeyCode::Escape if !self.key_typed || self.buf.opts.cpoptions.contains('x') => {
                self.line_enter("\x1b")
            }
            KeyCode::Escape => self.line_leave("\x1b", true),
            KeyCode::Char('c') if ctrl => self.line_leave("\x03", true),
            KeyCode::Char('6' | '^') if ctrl => self.toggle_lmap(searching),
            // `ex_normal_busy`: under `:normal` and `feedkeys()` with `x` it is typed as any other key.
            _ if !self.ex_normal_busy()
                && !self.buf.opts.cedit.is_empty()
                && super::wild::key_is_num(
                    super::options::string_to_key(&self.buf.opts.cedit),
                    key,
                ) =>
            {
                self.cmdline_open_cmdwin();
                return;
            }
            KeyCode::Enter => self.line_enter("\r"),
            KeyCode::Char('m') if ctrl => self.line_enter("\r"),
            KeyCode::Char('j') if ctrl => self.line_enter("\n"),
            KeyCode::Char(c) if !ctrl && !key.modifiers.contains(KeyModifiers::ALT) => {
                self.line_insert(c.encode_utf8(&mut [0; 4]))
            }
            // `Ctrl+G` and `Ctrl+T` move the match of 'incsearch' (a search line, or the pattern of `:s`, `:g`...); without one they are
            // typed.
            KeyCode::Char(c @ ('g' | 't'))
                if ctrl && !key.modifiers.contains(KeyModifiers::ALT) && {
                    let p = self.inc_pattern();
                    p.is_some()
                } =>
            {
                return self.next_incsearch(c == 'g');
            }
            // Any other control character is put in the line as it is.
            KeyCode::Char(c)
                if ctrl && c.is_ascii_lowercase() && !key.modifiers.contains(KeyModifiers::ALT) =>
            {
                self.line_insert(char::from(c as u8 & 0x1f).encode_utf8(&mut [0; 4]))
            }
            _ => {}
        }
        if self.mode != Mode::Normal
            || !matches!(key.code, KeyCode::Enter | KeyCode::Char('m' | 'j'))
        {
            self.line_changed(searching);
        }
    }

    /// Enter (the key `c`): runs the command or the search, unless a `CmdlineLeave` autocommand set `v:event.abort`.
    pub(super) fn line_enter(&mut self, c: &str) {
        if self.cmdline_leave_au(c, false) {
            return self.line_leave_now();
        }
        if matches!(self.mode, Mode::Search(_) | Mode::Command(_)) {
            self.finish_incsearch(false);
        }
        match mem::replace(&mut self.mode, Mode::Normal) {
            // Headless, the next message starts where the cursor was (`cursorcmd` leaves `msg_col` there).
            Mode::Command(text) if self.input_line.is_some() => {
                if self.headless {
                    let spos = self.cmd_startcol() + self.cmd_cells_of(&text, self.line_pos);
                    let col = spos % self.screen.w.max(1);
                    (self.msgs.silent_col, self.msgs.start_col) = (col, col);
                }
                if !self.input_line.as_ref().is_some_and(|i| i.secret) {
                    self.push_history(cmdhist::HIST_INPUT, &text);
                }
                if let Some(i) = self.input_line.as_mut() {
                    i.result = Some(Some(text));
                }
            }
            Mode::Command(cmd) => {
                self.getcmdline_drawn();
                self.run_command(&cmd)
            }
            Mode::Search(typed) => {
                self.getcmdline_drawn();
                self.run_search(&typed)
            }
            Mode::Expr(src) => self.run_expr(&src),
            _ => unreachable!("line_enter outside command or search mode"),
        }
    }

    /// `getcmdline` drew the line it read with `msg_puts` (`redrawcmd`): something is on the row (`msg_didout`), until the `msg_start`
    /// of `do_cmdline` or of the echo of `do_search` (`gotocmdline`). A `<silent>` mapping draws nothing (`cmd_silent`).
    fn getcmdline_drawn(&mut self) {
        if !self.cmd_silent {
            self.msgs.didout = true;
        }
    }

    /// While a here document waits for lines the command line is open again, without a `:` in front.
    fn heredoc_prompt(&mut self) {
        if (self.scripts.pending_here.is_some()
            || self.scripts.pending_func.is_some()
            || self.scripts.pending_append.is_some())
            && self.mode == Mode::Normal
        {
            // The lines of `:append` start with the autoindent.
            let indent = self.append_prompt();
            self.enter_line(Mode::Command(indent));
        }
    }

    /// Runs the command line `cmd` and remembers it.
    pub(super) fn run_command(&mut self, cmd: &str) {
        // A typed command line waited for its key, or redrew: nothing is left to scroll.
        self.msgs.scrolled = false;
        // (`need_wait_return` of a command line that runs `:normal` is still to be answered.)
        if self.ex_normal == 0 {
            self.msgs.need_wait = false;
        }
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
        // What was typed stays on the row (nothing clears it) unless a `<silent>` mapping typed it (`cmd_silent`: never drawn).
        // A line that scrolled the screen is cleared by the redraw; a message after it waits for a key (`need_wait_return`).
        let text = format!(":{cmd}");
        let scrolled = self.typed_scrolled(&text);
        // 'cmdheight' 0: the line stays above a message; one of more rows is cleared from its first row (`msg_clr_eos`).
        if self.buf.opts.cmdheight == 0 && !self.cmd_silent {
            self.msgs.head = Some(if scrolled {
                String::new()
            } else {
                text.clone()
            });
        }
        self.cmdline_left =
            (!self.cmd_silent && !scrolled).then_some((self.msgs.seq, self.msgs.cleared, text));
        // (Drawn after the `:` that opened it: no shown command is over it.)
        self.msgs.sc_over = None;
        // `msg_start` of `do_cmdline`: on a screen (`full_screen`) a redirection gets the line break each typed command line starts with
        // (what it holds is not redirected: `redir_off`) and the column is back at 0; without one (headless, as the corpora are recorded)
        // the column is left after the text of the line.
        if self.headless {
            self.msgs.start_col = 1 + super::graphemes::iter(cmd)
                .map(|g| super::graphemes::width(g, 1))
                .sum::<usize>();
            // (Typed by `feedkeys()` under `:silent` from a script: `exec_normal` without `:normal`; without `:silent` the line is drawn and the
            // column is back at 0 for the message.)
            self.msgs.hdr_col = if self.scripts.msg_silent == 0
                || self.scripts.stack.is_empty()
                || self.exec_normal == 0
                || self.ex_normal > 0
            {
                0
            } else {
                self.msgs.start_col
            };
        } else {
            self.capture_msg("", false);
            self.msgs.start_col = 0;
        }
        self.scripts.typed = true;
        let seq = self.msgs.seq;
        self.msgs.sep = Some(self.msgsep());
        if !self.command(cmd) {
            self.quit = true;
        }
        self.msgs.hdr_col = 0;
        if scrolled && self.msgs.seq != seq && !self.msgs.text().is_empty() {
            self.msgs.wait = Some(self.msgs.seq);
        }
        // Remembered for the `:` register after it ran, so that `:@:` works.
        if let Some(line) = self.new_last_cmdline.take() {
            self.last_cmdline = Some(line);
        }
        self.scripts.typed = false;
        self.heredoc_prompt();
        // `.` does not repeat `:` commands (vim); a confirm session ends the group itself.
        if self.mode != Mode::Confirm {
            self.rec_cmd = None;
            self.end_command();
        }
    }

    /// The typed line `t` needs more rows than 'cmdheight' (the cursor after it counts): it scrolled the screen up (`msg_scrolled`).
    fn typed_scrolled(&self, t: &str) -> bool {
        !self.cmd_silent && super::messages::cells(t) >= self.cols * self.buf.opts.cmdheight.max(1)
    }

    /// Runs the search `typed` (pattern and offset) from `search_origin`, in the direction of `search_back`.
    pub(super) fn run_search(&mut self, typed: &str) {
        // Below the messages of a hit-enter prompt an error goes under them (`msg_scroll`).
        let scroll = self.msgs.scroll;
        self.msgs.scroll |= self.msgs.under;
        self.run_search_line(typed);
        self.msgs.scroll = scroll;
        self.msgs.typed_rows = 0;
    }

    fn run_search_line(&mut self, typed: &str) {
        let line = super::render::msg_cells(&format!(
            "{}{typed}",
            if self.search_back { '?' } else { '/' }
        ));
        let scrolled = self.typed_scrolled(&line);
        self.msgs.typed_rows = if scrolled {
            super::messages::cells(&line) / self.cols + 1
        } else {
            0
        };
        let under = self.msgs.under.then(|| self.msgs.snapshot());
        let ch0 = self.buf.opts.cmdheight == 0;
        if ch0 && !self.cmd_silent {
            // 'cmdheight' 0: a message goes below the line (of more rows: the row `msg_scroll_up` cleared and the rest of the line), as
            // `msg_start` scrolls them.
            let rows = super::messages::cells(&line) / self.cols;
            let rest = &line[super::messages::cut_cells(&line, self.cols).len()..];
            self.msgs.head = Some(if rows == 0 {
                line.clone()
            } else {
                format!("\n{rest}")
            });
        }
        let search_op = self.search_op.take();
        self.push_history(1, typed);
        // `nv_search`: the search sets the `''` mark only when the cursor did not move.
        let mark = (self.win.line, self.win.col) == self.search_origin;
        self.inc_search = None;
        let (segs, bad_chain) = search::segments(typed, if self.search_back { '?' } else { '/' });
        // `set_vv_searchforward`: the direction of the first search.
        self.set_vim_var_nr("searchforward", i64::from(!self.search_back));
        let n = if search_op.is_some() {
            search_op.map_or(1, |o| o.3)
        } else {
            self.inc_is.count.max(1)
        };
        // `do_search`: each search starts where the one before put the cursor; the cursor moves only when all of them found a match.
        let mut from: Option<usize> = None;
        let mut target = None;
        for (i, &(pat, back, offset)) in segs.iter().enumerate() {
            if !pat.is_empty() {
                match self.new_search(pat) {
                    Ok(s) => self.set_last_search(Some(s)),
                    Err(e) => {
                        // `do_search` compiles the pattern after its echo, whose `gotocmdline` turned `msg_didout` off.
                        if let Ok(mut echo) = search::Search::new("") {
                            echo.pat = pat.into();
                            echo.offset = offset.unwrap_or_default();
                            self.search_echo(if back { '?' } else { '/' }, &echo);
                        }
                        if self.msgs.head.is_none() {
                            self.msgs.didout = false;
                        }
                        self.error(e);
                        return self.clamp_normal();
                    }
                }
            }
            // A new `/` or `?` sets the offset of the last search, also when it reuses the pattern (`//e`), not when nothing was typed
            // (`/<CR>`); the direction remembered is the one of the first search.
            if let Some(s) = &mut self.last_search {
                s.back = back;
                if let Some(offset) = offset {
                    s.offset = offset;
                }
            }
            // (It gives the error: `E35`, `E486`.)
            let Some((to, kind)) = self.search_motion(!back, n, from) else {
                target = None;
                break;
            };
            target = Some((to, kind));
            // (After a line offset the next search starts at the start of the line.)
            let lines = self
                .last_search
                .as_ref()
                .is_some_and(|s| matches!(s.offset, search::Offset::Lines(_)));
            from = Some(self.offset_of(if lines { (to.0, 0) } else { to }));
            if i + 1 == segs.len() && bad_chain {
                self.error("E386: Expected '?' or '/'  after ';'");
                target = None;
            }
        }
        if let Some(s) = &mut self.last_search {
            s.back = self.search_back;
        }
        // `normal_search`: `check_cursor`, an offset past the end of the line is on its last char, the motion stays exclusive.
        let target = target.map(|(to, kind)| {
            (
                (to.0, to.1.min(self.line_chars(to.0).saturating_sub(1))),
                kind,
            )
        });
        if let Some((op, reg, from, _)) = search_op {
            // `d/pat`: from where the operator started to the match, searched from where the line left the cursor (`Ctrl+G` moves
            // it).
            if let Some((to, kind)) = target {
                let (from, to) = self.include_folds(from, to, kind);
                let (from, to, kind) = self.exclusive_rule(from, to, kind);
                let kind = self.delete_rule(op, from, to, kind);
                self.cur_reg = reg;
                self.operate_pending(op, from, to, kind);
                self.end_command();
            }
        } else if let Some((to, _)) = target {
            // `setpcmark` does nothing under `:global`: the mark stays.
            let busy = self.scripts.global_busy;
            self.scripts.global_busy |= !mark;
            // `nv_search`: the cursor's `coladd` is cleared after the search found something.
            self.pending_coladd = Some(0);
            self.move_to('n', to);
            self.scripts.global_busy = busy;
        }
        // The line scrolled the screen: what the search writes goes under the hit-enter prompt, which shows the rows of the line but the
        // last one (recorded from Neovim: `a_typed_line_wider_than_the_command_line_scrolls_as_neovim`).
        // So do the messages above a line typed at a hit-enter prompt.
        // (With 'cmdheight' 0 the search writes nothing: `messaging()` is false.)
        if (scrolled || under.is_some()) && target.is_some() && !ch0 {
            let rows = if scrolled {
                super::messages::cells(&line) / self.cols
            } else {
                0
            };
            // ('rightleftcmd': the echo of `do_search` is the line reversed.)
            let line = if self.win.opts.rightleft && self.win.opts.rightleftcmd.starts_with('s') {
                super::graphemes::iter(&line).rev().collect()
            } else {
                line
            };
            let shown = super::messages::cut_cells(&line, rows * self.cols).to_string();
            self.keep_msg = None;
            self.msgs.restore(under.unwrap_or_default(), &shown);
            self.msgs.wait = Some(self.msgs.seq);
        }
        // (`c/pat` left Insert mode on the column the change starts at, the end of the line too.)
        if self.mode != Mode::Insert {
            self.clamp_normal();
        }
    }

    /// After a key on the command or search line (`command_line_changed`): the 'incsearch' preview; once the line was left with Esc,
    /// the cursor back where it started.
    pub(super) fn line_changed(&mut self, _searching: bool) {
        match self.mode {
            Mode::Search(_) | Mode::Command(_) => {}
            // The `=` line of `Ctrl+R =` is a command line of its own: the search line it came from keeps its state.
            Mode::Expr(_) => return,
            _ => return self.finish_incsearch(true),
        }
        // `command_line_changed`: the preview of 'inccommand', else the one of 'incsearch'.
        if self.cmdpreview_key() {
            self.incsearch_postponed = false;
            return;
        }
        let Some(pat) = self.inc_pattern() else {
            self.finish_incsearch(false);
            return;
        };
        // A key waits: the search and the preview wait for the last one.
        if self.char_avail() {
            self.incsearch_postponed = true;
            return;
        }
        self.incsearch_postponed = false;
        self.may_do_incsearch(&pat);
    }

    /// `do_incsearch_highlighting` and `parse_pattern_and_range`: the pattern of the line when 'incsearch' shows one; sets the range of
    /// lines it is searched in.
    fn inc_pattern(&mut self) -> Option<IncPat> {
        (self.inc_is.first, self.inc_is.last) = (0, usize::MAX);
        if !self.buf.opts.incsearch {
            return None;
        }
        let text = match &self.mode {
            Mode::Search(t) => {
                let delim = if self.search_back { '?' } else { '/' };
                return Some(IncPat {
                    text: t.clone(),
                    delim,
                    skip: 0,
                    len: t.len(),
                    firstc: delim,
                });
            }
            Mode::Command(t) => t.clone(),
            _ => return None,
        };
        let b = text.as_bytes();
        let skipwhite = |mut i: usize| {
            while matches!(b.get(i), Some(b' ' | b'\t')) {
                i += 1;
            }
            i
        };
        let rest = match super::script::cmdline::parse_modifiers(&text, &self.buf.opts) {
            Ok((r, _)) => r,
            Err(_) => &text,
        };
        let at_range = text.len() - rest.len();
        let cmd = text.len() - super::script::cmdline::skip_range(rest).len();
        if !b.get(cmd).is_some_and(|c| b"sgvlu".contains(c)) {
            return None;
        }
        let mut p = cmd
            + b[cmd..]
                .iter()
                .take_while(|c| c.is_ascii_alphabetic())
                .count();
        if skipwhite(p) >= b.len() {
            return None;
        }
        let name = &text[cmd..p];
        // `strncmp(cmd, full, MAX(len, min)) == 0`.
        let is = |full: &str, min: usize| name.len() >= min.max(1) && full.starts_with(name);
        let mut delim_optional = false;
        let magic = if is("smagic", 2) {
            true
        } else if is("snomagic", 3) {
            false
        } else {
            self.buf.opts.magic
        };
        if is("substitute", 1) || is("smagic", 1) || is("snomagic", 3) || is("vglobal", 1) {
        } else if is("sort", 3) || is("uniq", 3) {
            if b.get(p) == Some(&b'!') {
                p = skipwhite(p + 1);
            }
            loop {
                p = skipwhite(p);
                if !b.get(p).is_some_and(u8::is_ascii_alphabetic) {
                    break;
                }
                p += 1;
            }
            if p >= b.len() {
                return None;
            }
        } else if is("vimgrep", 3)
            || is("vimgrepadd", 8)
            || is("lvimgrep", 2)
            || is("lvimgrepadd", 9)
            || is("global", 1)
        {
            if b.get(p) == Some(&b'!') {
                p += 1;
                if skipwhite(p) >= b.len() {
                    return None;
                }
            }
            delim_optional = b[cmd] != b'g';
        } else {
            return None;
        }
        p = skipwhite(p);
        let c = *b.get(p)?;
        let delim = if delim_optional && (c.is_ascii_alphanumeric() || c == b'_' || c >= 0x80) {
            b' '
        } else {
            p += 1;
            c
        };
        let end = super::script::cmdline::skip_regexp_magic(&text, p, delim, magic);
        let use_last = end == p && b.get(end) == Some(&delim);
        if end == p && !use_last {
            return None;
        }
        if !use_last && empty_pattern(&text[p..end]) {
            return None;
        }
        // The range, read with the cursor where the search starts.
        let saved = (self.win.line, self.win.col);
        (self.win.line, self.win.col) = self.inc_is.search_start;
        let range = self
            .parse_cmd_address(
                &text[at_range..],
                super::script::range::AddrType::Lines,
                false,
                false,
                false,
            )
            .ok();
        (self.win.line, self.win.col) = saved;
        let start_line = self.inc_is.search_start.0 + 1;
        match range {
            Some(r) if r.addr_count > 0 => {
                let (a, z) = (r.line1.max(0) as usize, r.line2.max(0) as usize);
                (self.inc_is.first, self.inc_is.last) = (a.min(z), a.max(z));
            }
            // `:s` is on the current line.
            _ if b[cmd] == b's' && b.get(cmd + 1) != Some(&b'o') => {
                (self.inc_is.first, self.inc_is.last) = (start_line, start_line)
            }
            _ => {}
        }
        Some(IncPat {
            text: text.clone(),
            delim: char::from(delim),
            skip: p,
            len: end - p,
            firstc: ':',
        })
    }

    /// `may_do_incsearch_highlighting` once nothing waits: the match of the pattern from `search_start` (or the first line of the
    /// range), within the range, `count` times.
    fn may_do_incsearch(&mut self, p: &IncPat) {
        let next_char = p.text.as_bytes().get(p.skip + p.len).copied();
        let use_last = p.len == 0 && p.skip > 0 && Some(p.text.as_bytes()[p.skip - 1]) == next_char;
        // `ui_busy_start` and `ui_flush`: the command line as typed is on the screen before the search, which may read the whole text
        // (a pattern with no match took 5 ms to show its last char where Neovim showed it at once, `feel_check`).
        if (p.len != 0 || use_last)
            && let Some(mut flush) = self.flusher.take()
        {
            flush(self);
            self.flusher = Some(flush);
        }
        let (first, last) = (self.inc_is.first, self.inc_is.last);
        let start = if first == 0 {
            self.inc_is.search_start
        } else if first > self.line_count() {
            let l = self.line_count() - 1;
            (l, self.line_chars(l))
        } else {
            (first - 1, 0)
        };
        (self.win.line, self.win.col) = start;
        let (pat, off) = if p.firstc == ':' {
            (&p.text[p.skip..p.skip + p.len], "")
        } else {
            search::split_typed(&p.text, p.delim)
        };
        let offset = search::Offset::parse(off);
        // `SEARCH_END`: with an `e` offset the end of a match has to be after the cursor.
        let end_fwd = p.firstc == '/' && matches!(offset, search::Offset::End(_));
        self.inc_search = if use_last {
            self.last_search.clone().map(|mut s| {
                s.re = s.regex(&self.buf.opts);
                s
            })
        } else if pat.is_empty() {
            None
        } else {
            self.new_search(pat).ok()
        };
        let forward = p.firstc != '?';
        let mut found = None;
        if let Some(s) = self.inc_search.clone() {
            // `may_do_incsearch_highlighting` searches for at most 500 ms (`sa_tm`): past it, nothing found.
            let deadline = super::undo::limit_after(self.incsearch_limit);
            let mut cur = self.offset();
            let mut first_match = true;
            for k in 0..self.inc_is.count.max(1) {
                // `SEARCH_START`: from the first line of the range, a match at its start counts.
                let r = if k == 0 && first != 0 && forward {
                    search::find_forward_until(self.buf.doc.text(), &s.re, cur, cur, Some(deadline))
                } else {
                    super::script::searchfuncs::search_from(
                        self,
                        &s.re,
                        Some(cur),
                        forward,
                        end_fwd,
                        &mut first_match,
                        Some(deadline),
                    )
                };
                match r {
                    // (Without 'wrapscan' a match found past the other end is none.)
                    Ok(Some((m, wrapped))) if !wrapped || self.buf.opts.wrapscan => {
                        // (`searchit` goes on from the last char of a match with `SEARCH_END`.)
                        cur = if end_fwd && !m.is_empty() {
                            self.buf.doc.text().floor_char_boundary(m.end - 1)
                        } else {
                            m.start
                        };
                        found = Some(m);
                    }
                    _ => {
                        found = None;
                        break;
                    }
                }
            }
        }
        // A match outside the range is none.
        let found = found.filter(|m| (first..=last).contains(&(self.pos_of(m.start).0 + 1)));
        if found.is_none() && self.inc_search.is_some() {
            (self.win.line, self.win.col) = if first != 0 {
                self.inc_is.search_start
            } else {
                start
            };
        }
        self.inc_is.did = true;
        self.inc_is.cur = found.clone();
        // `match_start` is where the offset puts the cursor, `match_end` the end of the match (`set_search_match`).
        if let Some(m) = &found {
            (self.inc_is.match_start, self.inc_is.match_end) =
                (self.offset_target(m, offset).0, Some(self.pos_of(m.end)));
        }
        // The cursor is left at the end of the match (for `Ctrl+R Ctrl+W`), but not when the pattern is followed by more (`:s/pat/`).
        if next_char.is_some() {
            (self.win.line, self.win.col) = self.inc_is.search_start;
        } else if let Some(m) = &found {
            (self.win.line, self.win.col) = self.pos_of(m.end);
        }
    }

    /// `finish_incsearch_highlighting`: Esc goes back where the line started; else the command starts at `search_start` and the
    /// jump list has where the line started.
    pub(super) fn finish_incsearch(&mut self, esc: bool) {
        self.inc_search = None;
        self.cmdpreview = None;
        self.inc_is.cur = None;
        if !std::mem::take(&mut self.inc_is.did) {
            return;
        }
        if esc {
            (self.win.line, self.win.col) = self.inc_is.save_cursor;
        } else {
            if self.inc_is.save_cursor != self.inc_is.search_start {
                (self.win.line, self.win.col) = self.inc_is.save_cursor;
                self.set_jump();
            }
            (self.win.line, self.win.col) = self.inc_is.search_start;
        }
        (self.inc_is.first, self.inc_is.last) = (0, usize::MAX);
    }

    /// `may_do_command_line_next_incsearch`: `Ctrl+G` (`next`) or `Ctrl+T` moves the 'incsearch' match to the next or previous
    /// one, and the search of Enter (the command of a `:` line) starts next to it. The line does not change.
    fn next_incsearch(&mut self, next: bool) {
        let Some(p) = self.inc_pattern() else { return };
        let b = p.text.as_bytes();
        if p.len == 0 && p.skip >= b.len() {
            return;
        }
        // `//` (and `:s//`) is the last pattern; a delimiter at the end of a search line is not searched for.
        // `parse_search_pattern_offset` with `SEARCH_OPT`: the pattern ends at the delimiter, an offset may follow.
        let (pat, off) = search::split_typed(&p.text[p.skip..], p.delim);
        let offset = search::Offset::parse(off);
        let re = if pat.is_empty() {
            let Some(s) = &self.last_search else { return };
            s.regex(&self.buf.opts)
        } else {
            match self.new_search(pat) {
                Ok(s) => s.re,
                Err(_) => return self.vim_beep("error"),
            }
        };
        let IncState {
            match_start,
            match_end,
            ..
        } = self.inc_is.clone();
        let deadline = super::undo::limit_after(self.incsearch_limit);
        let mut found = None;
        for k in 0..self.inc_is.count.max(1) {
            let r = match (k, next, match_end, &found) {
                (_, _, _, Some(m)) => {
                    let m: &std::ops::Range<usize> = m;
                    self.find_match_until(&re, next, m.start, Some(deadline))
                }
                // No match yet: `match_end` is cleared, line 0, so a match at the very start is found too.
                (_, true, None, None) => {
                    search::find_forward_until(self.buf.doc.text(), &re, 0, 0, Some(deadline))
                }
                (_, true, Some(mut t), None) => {
                    if match_start < t {
                        self.decl(&mut t);
                    }
                    self.find_match_until(&re, true, self.offset_of(t), Some(deadline))
                }
                (_, false, _, None) => {
                    self.find_match_until(&re, false, self.offset_of(match_start), Some(deadline))
                }
            };
            match r {
                // (Without 'wrapscan' a match found past the other end is none.)
                Ok(Some((m, wrapped))) if !wrapped || self.buf.opts.wrapscan => found = Some(m),
                _ => {
                    found = None;
                    break;
                }
            }
        }
        let Some(m) = found else {
            return self.vim_beep("error");
        };
        let t = self.pos_of(m.start);
        let mut start = match_start;
        // The offset moves where the search of Enter starts from the match that was shown.
        let (end, mut off) = match offset {
            search::Offset::Start(n) => (false, n),
            search::Offset::End(n) => (true, n),
            search::Offset::None | search::Offset::Lines(_) => (false, 0),
        };
        if end {
            start = match_end.unwrap_or(match_start);
            self.decl(&mut start);
        }
        while off > 0 && self.incl(&mut start) != -1 {
            off -= 1;
        }
        while off < 0 && self.decl(&mut start) != -1 {
            off += 1;
        }
        if !next && p.firstc != '?' {
            start = t;
            self.decl(&mut start);
        } else if next && p.firstc == '?' {
            start = t;
            self.incl(&mut start);
        }
        if t < start && next {
            // Wrapped around.
            start = t;
            if p.firstc == '?' {
                self.incl(&mut start);
            } else {
                self.decl(&mut start);
            }
        }
        let end = self.pos_of(m.end);
        (
            self.inc_is.search_start,
            self.inc_is.match_start,
            self.inc_is.match_end,
        ) = (start, t, Some(end));
        self.inc_is.cur = Some(m);
        (self.win.line, self.win.col) = end;
    }
}
