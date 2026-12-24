//! Bracketed paste (`nvim_paste` and `vim.paste` of Neovim's runtime): the text goes in as it is, with no mappings, abbreviations,
//! 'autoindent' or 'textwidth', as a single change. A big paste comes in pieces (`input.rs`, phases 1, 2 and 3; a small one is phase -1)
//! and each piece is put when it arrives, so the text grows on the screen while the terminal still sends it.

use super::buffers::Mark;
use super::{Editor, LastChange, Mode, Reg, RegKind, VKind, parse};
use crate::keys::{KeyCode, KeyEvent};
use std::mem;
use std::time::{Duration, Instant};

/// The text of a paste that came and was not given to the editor yet. A pty gives a paste in reads of about 1 KiB, so the pieces are
/// gathered up to `PASTE_HOLD` and given in one `paste_text` (the phases are as Neovim's: first, middle, last, or the whole paste); what
/// the editor does with them is the same, and a frame is drawn at most every `MAX_SKIP` while the paste goes on.
#[derive(Default)]
pub struct PasteHold {
    text: String,
    /// The editor has the first piece.
    started: bool,
}

impl PasteHold {
    /// The most held before it is given: the pieces come 1 KiB at a time, and each `paste_text` costs ~10 µs.
    const MAX: usize = 64 * 1024;

    /// A piece of a paste (`last`: the end of the paste is in it).
    pub fn push(&mut self, editor: &mut Editor, text: &str, last: bool) {
        self.text.push_str(text);
        if last || self.text.len() >= Self::MAX {
            self.give(editor, last);
        }
    }

    /// Whether text of a paste waits to be given.
    pub fn holds(&self) -> bool {
        !self.text.is_empty()
    }

    /// What is held goes to the editor (`last`: the end of the paste is in it).
    pub fn give(&mut self, editor: &mut Editor, last: bool) {
        if self.text.is_empty() && !last {
            return;
        }
        let phase = match (self.started, last) {
            (false, true) => -1,
            (false, false) => 1,
            (true, false) => 2,
            (true, true) => 3,
        };
        editor.paste_text(&mem::take(&mut self.text), phase);
        self.started = !last;
    }
}

/// What `vim.paste` and `nvim_paste` keep between the pieces of a paste.
#[derive(Default)]
pub(super) struct PasteState {
    /// `cancelled` of `nvim_paste`: a piece could not be put, the rest of the paste is skipped.
    cancelled: bool,
    /// `tdots`, `tick`: the dots shown while a long paste goes on, one more each 100 ms.
    tdots: Option<Instant>,
    tick: usize,
    /// The command line takes the first line only: whether a piece had a line break already.
    got_line1: bool,
    /// A piece was put: the next one joins its undo step.
    undo_started: bool,
    /// The last piece ended with a line break: the cursor is at the start of the next line, so the next piece goes before it.
    trailing_nl: bool,
    /// `'[` after the first piece: the start of the whole paste.
    startpos: Option<Mark>,
    /// `paste_store`: how the text is kept for `.` and `q` (None: not at all), and the text so far.
    store: Option<Store>,
    stored: String,
    /// The text of the big pastes that a redo, a recording or a macro being made refers to (`parse::paste_ref_keys`), by id.
    pub(super) refs: Vec<Option<String>>,
    /// The size from which a paste is kept as a reference (`REF_MIN`; the tests set it to compare with the keys).
    pub(super) ref_min: usize,
}

/// The size from which the text of a paste is kept as a reference for a redo or a recording (`paste_ref`), not one key per char.
const REF_MIN: usize = 1024;

#[derive(Clone, Copy, PartialEq)]
enum Store {
    /// The paste is part of the insert, which `.` repeats whole.
    Insert,
    /// The paste is the whole change.
    Change,
}

impl Editor {
    /// What the terminal pasted, one piece of it (`phase` is -1 for all of it, 1 for the first piece, 2 for one between, 3 for the last).
    /// Command line: its first line, control characters as typed after `Ctrl+V`. Insert and Replace mode: the text at the cursor, which
    /// ends after it. Normal mode: put after the cursor, as `p` of characters, ending on its last character. Visual mode: the selection is
    /// deleted first and the text takes its place. Any other mode ignores it.
    pub fn paste_text(&mut self, text: &str, phase: i8) {
        if matches!(phase, -1 | 1) {
            self.paste_state.cancelled = false;
            self.paste_state.stored.clear();
            self.paste_state.store = None;
            let kind = match self.mode {
                Mode::Insert => Some(Store::Insert),
                Mode::Normal | Mode::Visual(_) => Some(Store::Change),
                _ => None,
            };
            self.paste_state.store = kind;
        } else if self.paste_state.cancelled {
            return;
        }
        // `readfile()`-style lines: `\r\n` and `\r` end one too; the text of a final newline makes a last empty line.
        let text = if text.contains('\r') {
            std::borrow::Cow::Owned(text.replace("\r\n", "\n").replace('\r', "\n"))
        } else {
            std::borrow::Cow::Borrowed(text)
        };
        let started = phase < 2 && self.paste_state.store.is_some();
        if !self.vim_paste(&text, phase) {
            self.paste_state.cancelled = true;
        }
        let cancelled = self.paste_state.cancelled;
        if started && cancelled {
            self.paste_state.store = None;
        }
        if !cancelled || self.paste_state.store.is_some() {
            self.paste_state.stored.push_str(&text);
        }
        // `nvim_paste`: the end of the paste is the last piece, or, after a cancel, the piece that was refused.
        if phase == 3 || phase == if cancelled { 2 } else { -1 } {
            self.paste_store_end();
        }
    }

    /// `paste_store` at the end of a paste: the redo (Insert mode: the insert's own, which goes on; the others: only the paste) and the
    /// recording keep the text between two marker keys, and `paste_repeat` puts it again.
    fn paste_store_end(&mut self) {
        let Some(kind) = self.paste_state.store.take() else {
            return;
        };
        // The text is kept with its capacity for the next paste (a megabyte is not grown by doubling every time).
        let ref_min = if self.paste_state.ref_min == 0 {
            REF_MIN
        } else {
            self.paste_state.ref_min
        };
        let keys = if self.paste_state.stored.len() >= ref_min {
            self.paste_ref()
        } else {
            parse::paste_keys(&self.paste_state.stored)
        };
        self.paste_state.stored.clear();
        if self.recording.is_some() {
            self.macro_keys.extend(keys.iter().copied());
        }
        match kind {
            Store::Insert => self.rec.extend(keys),
            Store::Change => {
                self.last_change = Some(LastChange {
                    vis: None,
                    count: None,
                    cmd: String::new(),
                    tail: keys,
                })
            }
        }
    }

    /// A big paste is kept as a reference to its text: the table gets the text, and the entries nothing refers to any more are dropped.
    fn paste_ref(&mut self) -> Vec<KeyEvent> {
        let used: std::collections::HashSet<usize> = self
            .rec
            .iter()
            .chain(self.macro_keys.iter())
            .chain(self.last_change.iter().flat_map(|lc| lc.tail.iter()))
            .filter_map(|k| {
                if let KeyCode::Char(c) = k.code {
                    parse::paste_ref_id(c)
                } else {
                    None
                }
            })
            .collect();
        let refs = &mut self.paste_state.refs;
        for (id, slot) in refs.iter_mut().enumerate() {
            if !used.contains(&id) {
                *slot = None;
            }
        }
        let text = self.paste_state.stored.clone();
        let id = match refs.iter().position(Option::is_none) {
            Some(id) => id,
            None if refs.len() < parse::PASTE_REF_MAX => {
                refs.push(None);
                refs.len() - 1
            }
            // Every id is taken by a recording that holds thousands of big pastes: the text is kept as keys.
            None => return parse::paste_keys(&text),
        };
        refs[id] = Some(text);
        parse::paste_ref_keys(id)
    }

    /// The keys with the references to big pastes (`paste_ref`) replaced by the keys of their text: for a redo and a recording that is
    /// kept as text (`macro_text`). A reference whose text is gone is dropped.
    pub(super) fn expand_pastes(&self, keys: Vec<KeyEvent>) -> Vec<KeyEvent> {
        let reference = KeyCode::Function(parse::PASTE_REF_KEY);
        if !keys.iter().any(|k| k.code == reference) {
            return keys;
        }
        let mut out = Vec::with_capacity(keys.len());
        let mut at = 0;
        while at < keys.len() {
            if keys[at].code == reference {
                if let Some(KeyCode::Char(c)) = keys.get(at + 1).map(|k| k.code)
                    && let Some(Some(text)) =
                        parse::paste_ref_id(c).and_then(|id| self.paste_state.refs.get(id))
                {
                    out.extend(text.chars().map(|c| KeyEvent::from(KeyCode::Char(c))));
                }
                at += 2;
                continue;
            }
            out.push(keys[at]);
            at += 1;
        }
        out
    }

    /// `vim.paste`: puts one piece in the mode the editor is in; false when the paste cannot go on.
    fn vim_paste(&mut self, text: &str, phase: i8) -> bool {
        let is_last = matches!(phase, -1 | 3);
        if phase < 2 {
            let st = &mut self.paste_state;
            (
                st.tdots,
                st.tick,
                st.got_line1,
                st.undo_started,
                st.trailing_nl,
            ) = (Some(Instant::now()), 0, false, false, false);
        }
        // An empty piece in the middle of a stream has edge cases of its own: nothing is done until the last.
        if text.is_empty() && !is_last {
            return true;
        }
        if matches!(
            self.mode,
            Mode::Command(_) | Mode::Search(_) | Mode::Expr(_)
        ) {
            if !self.paste_state.got_line1 {
                self.paste_state.got_line1 = text.contains('\n');
                let first = text.split('\n').next().unwrap_or("");
                if !first.is_empty() {
                    self.line_insert(first);
                }
            }
            return true;
        }
        if self.msgs.hint {
            self.msgs.clear();
        }
        if self.paste_state.undo_started {
            self.ex_undojoin();
        }
        if !self.paste_apply(text, phase) {
            return false;
        }
        self.paste_state.undo_started = true;
        self.paste_state.trailing_nl = text.ends_with('\n') || text.is_empty();
        // The dots of a long paste. `vim.paste` ends with `:redraw` because Neovim does not draw until the callback returns; here a frame
        // follows each piece, and rim's `:redraw` would write the whole screen again, so only the message of the dots is cleared.
        if !is_last
            && self
                .paste_state
                .tdots
                .is_none_or(|t| t.elapsed() >= Duration::from_millis(100))
        {
            let st = &mut self.paste_state;
            let dots = ".".repeat(st.tick % 4);
            (st.tdots, st.tick) = (Some(Instant::now()), st.tick + 1);
            self.do_cmdline(Some(format!("echo \"{dots}\"")), false, false, false);
        }
        // `'[` is where the whole paste starts, not the piece.
        match self.paste_state.startpos {
            None => self.paste_state.startpos = self.mark_get('['),
            Some(m) => {
                self.buf.marks.insert('[', m);
            }
        }
        if is_last {
            self.paste_state.startpos = None;
            if self.paste_state.tick > 1 {
                self.do_cmdline(Some("echo \"\"".into()), false, false, false);
            }
        }
        true
    }

    /// A key of a paste that a redo or a macro puts again (`paste_repeat`): the text between the markers, put `count` times (a count
    /// typed before the marker). True when the key was taken.
    pub(super) fn paste_key(&mut self, key: KeyEvent) -> bool {
        use parse::{PASTE_END_KEY, PASTE_START_KEY};
        if let Some((buf, count)) = &mut self.paste_buf {
            if key == KeyCode::Function(PASTE_END_KEY).into() {
                let (text, count) = (mem::take(buf), *count);
                self.paste_buf = None;
                for _ in 0..count {
                    self.paste_state.cancelled = false;
                    self.vim_paste(&text, -1);
                }
            } else if let Some(c) = parse::key_char(key) {
                buf.push(if c == '\r' { '\n' } else { c });
            }
            return true;
        }
        if key != KeyCode::Function(PASTE_START_KEY).into() {
            return false;
        }
        let count = mem::take(&mut self.pending).parse().unwrap_or(1);
        self.paste_buf = Some((String::new(), count));
        true
    }

    /// Puts the text in the mode the editor is in: false for a mode that takes none.
    fn paste_apply(&mut self, text: &str, phase: i8) -> bool {
        match self.mode {
            Mode::Insert if self.replacing.is_some() && phase >= 2 => return false,
            // Replace mode: `nvim_buf_set_lines()`, no put events.
            Mode::Insert if self.replacing.is_some() => self.paste_insert(text),
            Mode::Insert => self.nvim_put(
                Reg {
                    text: text.into(),
                    kind: RegKind::Char,
                },
                false,
                |e, _| e.paste_insert(text),
            ),
            // After a piece that ended with a line break the cursor is on the first character of the next line: before it.
            Mode::Normal => self.paste_put(text, !self.paste_state.trailing_nl),
            Mode::Visual(kind) => {
                let (a, b) = (self.anchor, (self.win.line, self.win.col));
                let start = a.min(b);
                self.key(KeyEvent::from(KeyCode::Char('d')));
                if !matches!(self.mode, Mode::Normal) {
                    return true;
                }
                if kind == VKind::Line && self.win.line < start.0 {
                    // The lines were the last ones: a new empty line to take the text.
                    self.nvim_put(
                        Reg {
                            text: "\n".into(),
                            kind: RegKind::Line,
                        },
                        true,
                        |e, r| {
                            e.paste_reg(r, true, 1);
                        },
                    );
                }
                let after = kind != VKind::Line && self.win.col < start.1;
                self.paste_put(text, after);
            }
            _ => return false,
        }
        true
    }

    fn paste_insert(&mut self, text: &str) {
        if self.replacing.is_some() {
            // `vim.paste` in Replace mode: the line from the cursor on takes the text, which overwrites as many bytes as it has (newlines
            // not counted) and splits the line where it has line breaks; the cursor stays.
            if mem::take(&mut self.ins_need_undo) {
                self.u_save_cursor();
            }
            let (off, end) = (self.offset(), self.line_end_offset(self.win.line));
            let mut stop = (off + text.replace('\n', "").len()).min(end);
            while !self.buf.doc.text().is_char_boundary(stop) {
                stop += 1;
            }
            self.edit_replace(off..stop, text);
        } else {
            self.insert(text);
        }
    }

    /// `do_put('_', reg, ..)` of `nvim_put()`: a register is given, so `TextPutPre`/`TextPutPost` fire with the name `_` around
    /// `put`.
    fn nvim_put(&mut self, reg: Reg, after: bool, put: impl FnOnce(&mut Self, Reg)) {
        let marks = self.put_marks_start();
        let c = Self::put_contents(Some('_'), Some(&reg));
        self.textput(false, Some('_'), c.clone(), after, false);
        put(self, reg);
        self.put_marks_end(marks);
        self.textput(true, Some('_'), c, after, false);
    }

    /// `nvim_put(lines, 'c', after, false)` and then the cursor on the last character put.
    fn paste_put(&mut self, text: &str, after: bool) {
        if text.is_empty() {
            return;
        }
        let reg = Reg {
            text: text.into(),
            kind: RegKind::Char,
        };
        self.nvim_put(reg, after, |e, r| {
            e.paste_reg(r, after, 1);
        });
        if let Some(m) = self.mark_get(']') {
            let off = self.mark_offset(m);
            (self.win.line, self.win.col) = self.pos_of(off);
            self.win.want_set = true;
            self.clamp_normal();
        }
    }
}
