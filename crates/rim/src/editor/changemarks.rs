//! The marks Neovim sets for what a command changed: `'[` and `']` (`b_op_start`, `b_op_end`) and `'.`
//! (`b_last_change`). Each command that changes text says where, as its C code does.

use std::ops::Range;

use piece_tree::{Edit, Text};

use super::buffers::Mark;
use super::{Editor, Kind};

/// Which of Neovim's `ONE_ADJUST` macros a position gets.
#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum Adj {
    /// `ONE_ADJUST`: a position in a line that goes is deleted.
    Del,
    /// `ONE_ADJUST_NODEL`: it goes to the first line that went.
    NoDel,
    /// `ONE_ADJUST_CURSOR`: it goes to the start of the line before.
    Cursor,
}

/// The line of an end of the last Visual area that `:delmarks` cleared (`lnum` 0 in Neovim, which no change moves).
pub(super) const GONE: usize = usize::MAX;

/// One position through `mark_adjust(first, end, amount, after)`; false when it is deleted.
pub(super) fn adjust_pos(
    p: &mut Mark,
    first: usize,
    end: usize,
    amount: Option<isize>,
    after: isize,
    kind: Adj,
) -> bool {
    if p.line == GONE {
        return true;
    }
    if p.line >= first && p.line < end {
        match (amount, kind) {
            (Some(a), _) => p.line = p.line.saturating_add_signed(a),
            (None, Adj::Del) => return false,
            (None, Adj::NoDel) => p.line = first,
            (None, Adj::Cursor) => (p.line, p.col) = (first.saturating_sub(1), 0),
        }
    } else if after != 0 && p.line >= end {
        p.line = p.line.saturating_add_signed(after);
    }
    true
}

/// One position through `mark_col_adjust`.
fn col_adjust_pos(
    mk: &mut Mark,
    lnum: usize,
    mincol: usize,
    lnum_amount: isize,
    col_amount: isize,
    spaces_removed: usize,
) {
    if mk.line == lnum && mk.col >= mincol {
        mk.line = mk.line.saturating_add_signed(lnum_amount);
        mk.col = if col_amount < 0 && mk.col <= col_amount.unsigned_abs() {
            0
        } else if mk.col < spaces_removed {
            (col_amount + spaces_removed as isize).max(0) as usize
        } else {
            mk.col.saturating_add_signed(col_amount)
        };
    }
}

impl Editor {
    /// Offset of line `line`, char column `col`, kept inside the text (a mark may sit on the NUL after a line).
    pub(super) fn mark_off(&self, line: usize, col: usize) -> usize {
        let line = line.min(self.line_count() - 1);
        let col = col.min(self.line_chars(line));
        self.offset_of((line, col))
    }

    /// The mark an offset of the text now is.
    pub(super) fn mark_at(&self, off: usize) -> Mark {
        let text = self.buf.doc.text();
        let off = off.min(text.len());
        let line = text.offset_to_line(off);
        Mark {
            line,
            col: off - text.line_to_offset(line),
            coladd: 0,
        }
    }

    /// Timestamp of a global mark (`namedfm[idx].fmark.timestamp`), resolved or waiting for its buffer.
    pub(in crate::editor) fn file_mark_timestamp(&self, c: char) -> i64 {
        self.file_mark_meta.get(&c).map_or_else(
            || self.pending_marks.get(&c).map_or(0, |p| p.timestamp),
            |m| m.0,
        )
    }

    /// `fmarks_check_names`: file marks and jump entries whose file name is this buffer's get its number.
    pub(in crate::editor) fn fmarks_check_names(&mut self, id: usize) {
        let Some(name) = self.buffer(id).and_then(|b| b.ffname()) else {
            return;
        };
        let fname_eq = |a: &str, b: &str| {
            if super::script::expand::FIC {
                a.chars()
                    .flat_map(char::to_lowercase)
                    .eq(b.chars().flat_map(char::to_lowercase))
            } else {
                a == b
            }
        };
        let matches: Vec<char> = self
            .pending_marks
            .iter()
            .filter(|(_, p)| fname_eq(&name, &p.fname))
            .map(|(&c, _)| c)
            .collect();
        for c in matches {
            let Some(p) = self.pending_marks.remove(&c) else {
                continue;
            };
            if let Some(prev) = self.file_mark_owner.insert(c, id)
                && prev != id
                && let Some(b) = self.buffer_mut(prev)
            {
                b.marks.remove(&c);
            }
            if let Some(b) = self.buffer_mut(id) {
                b.marks.insert(c, p.mark);
            }
            self.file_mark_meta.insert(c, (p.timestamp, p.additional));
        }
        let win = &mut self.win;
        for w in self.windows.iter_mut().chain(std::iter::once(win)) {
            for j in w.jumps.iter_mut() {
                if j.0 == 0 && j.3.as_deref().is_some_and(|f| fname_eq(&name, f)) {
                    j.0 = id;
                    j.3 = None;
                }
            }
        }
    }

    /// `fname2fnum`: a global mark waiting for its buffer loads it (`buflist_new`) and becomes the mark of that buffer.
    pub(in crate::editor) fn resolve_global_mark(&mut self, c: char) -> bool {
        if self.file_mark_owner.contains_key(&c) {
            return true;
        }
        let Some(p) = self.pending_marks.remove(&c) else {
            return false;
        };
        // `fname2fnum`: only a leading `~/` is expanded.
        let expanded = if let Some(rest) = p.fname.strip_prefix("~/") {
            match std::env::var("HOME").ok().filter(|h| !h.is_empty()) {
                Some(h) => format!("{h}/{rest}"),
                None => p.fname.clone(),
            }
        } else {
            p.fname.clone()
        };
        let full = super::script::full_name(&expanded, false);
        let path = std::path::PathBuf::from(&full);
        let (id, created) = if let Some(id) = self
            .all_buffers()
            .iter()
            .find(|b| {
                b.path
                    .as_deref()
                    .is_some_and(|bp| super::buffers::same_file(bp, &path))
            })
            .map(|b| b.id)
        {
            (id, false)
        } else {
            let id = self.buflist_add_path(path);
            let short = super::buffers::shorten_fname(std::path::Path::new(&full));
            self.set_sfname(id, &short);
            (id, true)
        };
        self.file_mark_owner.insert(c, id);
        if let Some(b) = self.buffer_mut(id) {
            b.marks.insert(c, p.mark);
        }
        self.file_mark_meta.insert(c, (p.timestamp, p.additional));
        self.fmarks_check_names(id);
        if created {
            self.au_buf_new(id, false);
        }
        true
    }

    /// A mark as `getmark_buf` gives it: `'<` is the first of the two ends of the Visual area, `'>` the last, whatever the edits
    /// did to each (a deleted line moves one to the top).
    pub(super) fn mark_get(&self, m: char) -> Option<Mark> {
        if m == '\'' {
            // `w_pcmark` of the current window; lnum 0 is not set.
            return Some(self.win.pcmark).filter(|mk| mk.line != GONE);
        }
        if !matches!(m, '<' | '>') {
            return self.buf.marks.get(&m).copied();
        }
        let (lo, hi) = (
            self.buf.marks.get(&'<').copied(),
            self.buf.marks.get(&'>').copied(),
        );
        match (lo, hi) {
            (Some(a), Some(b)) => {
                let (first, last) = if (a.line, a.col, a.coladd) <= (b.line, b.col, b.coladd) {
                    (a, b)
                } else {
                    (b, a)
                };
                Some(if m == '<' { first } else { last })
            }
            // Only one end is set: it is both (`getmark_buf`).
            _ => lo.or(hi),
        }
    }

    /// The offset a mark stands for, kept inside the text and on a char start (a mark may lie past the end of its line).
    pub(super) fn mark_offset(&self, m: Mark) -> usize {
        let text = self.buf.doc.text();
        let line = m.line.min(text.line_count() - 1);
        let l = text.line(line);
        text.line_to_offset(line) + l.floor_char_boundary(m.col.min(l.len()))
    }

    /// Records the ShaDa timestamp (now) and clears the additional data of mark `c`.
    fn note_mark(&mut self, c: char) {
        let c = if c == '`' { '\'' } else { c };
        let now = super::undo::now();
        if matches!(c, 'A'..='Z' | '0'..='9') {
            self.pending_marks.remove(&c);
            self.file_mark_meta.insert(c, (now, Default::default()));
        } else {
            self.buf.mark_meta.insert(c, (now, Default::default()));
        }
    }

    /// Sets mark `m` at an offset of the text now.
    pub(super) fn put_off(&mut self, m: char, off: usize) {
        let mk = self.mark_at(off);
        self.put_op_mark(m, mk);
        if matches!(m, '"' | '^' | '.' | 'a'..='z' | 'A'..='Z' | '0'..='9') {
            self.note_mark(m);
        }
    }

    /// A mark at a line and char column. Neovim keeps it where it was set, also past the end of its line or of the text
    /// (`dd` on the last line).
    pub(super) fn put_mark(&mut self, m: char, line: usize, col: usize) {
        let col = if line < self.line_count() {
            let n = self.line_chars(line);
            if col <= n {
                self.offset_of((line, col)) - self.buf.doc.text().line_to_offset(line)
            } else {
                self.buf.doc.text().line(line).len() + (col - n)
            }
        } else {
            col
        };
        self.put_op_mark(
            m,
            Mark {
                line,
                col,
                coladd: 0,
            },
        );
        if matches!(m, '"' | '^' | '.' | 'a'..='z' | 'A'..='Z' | '0'..='9') {
            self.note_mark(m);
        }
    }

    /// `setmark_pos`: sets mark `c` at offset `off`; false for a name that is none. `'` and `` ` `` are the previous
    /// context mark, `A`-`Z` and `0`-`9` belong to the session (to one buffer at a time).
    pub(super) fn set_mark(&mut self, c: char, off: usize) -> bool {
        let mk = self.mark_at(off);
        let ok = self.set_mark_inner(c, mk);
        // The previous context mark has no `MarkSet`.
        if ok && !matches!(c, '`' | '\'') {
            let id = self.buf.id;
            self.markset_au(c, mk.line + 1, mk.col, id);
        }
        ok
    }

    fn set_mark_inner(&mut self, c: char, mk: Mark) -> bool {
        match c {
            'a'..='z' | '[' | ']' | '<' | '>' | '"' => {
                self.buf.marks.insert(c, mk);
                self.note_mark(c);
                // `u_update_named_mark`: moving a mark is not part of the pending change, undo must not put it back.
                if c.is_ascii_lowercase()
                    && let Some(id) = self.buf.undo.curhead.or(self.buf.undo.newhead)
                {
                    self.buf.undo.headers[id].namedm.retain(|m| m.0 != c);
                }
            }
            '`' | '\'' => {
                // `setmark_pos` at the cursor: `setpcmark`, and the mark is kept even when the cursor does not move.
                if mk == self.mark_at(self.offset()) {
                    self.set_jump();
                    self.win.prev_pcmark = self.win.pcmark;
                } else {
                    self.win.pcmark = mk;
                }
                self.note_mark('\'');
            }
            'A'..='Z' | '0'..='9' => {
                if let Some(prev) = self.file_mark_owner.insert(c, self.buf.id)
                    && prev != self.buf.id
                    && let Some(b) = self.buffer_mut(prev)
                {
                    b.marks.remove(&c);
                }
                self.buf.marks.insert(c, mk);
                self.note_mark(c);
            }
            _ => return false,
        }
        true
    }

    /// `setmark_pos` for a position that is not in the text now (`setpos()`): false for a name that is none. A line 0 unsets it.
    pub(super) fn set_mark_pos(&mut self, c: char, mk: Mark, unset: bool, id: usize) -> bool {
        // `'` and `` ` `` are the previous context mark of the current window, whatever the buffer.
        if id != self.buf.id && !matches!(c, '`' | '\'') {
            return self.set_mark_pos_other(c, mk, unset, id);
        }
        match c {
            '`' | '\'' | 'a'..='z' | '[' | ']' | '"' | 'A'..='Z' | '0'..='9' => {}
            '<' | '>' => {
                // `mark_set`: `vi_start`/`vi_end` are set apart; the other end is not set (lnum 0), and `vi_mode` defaults to `v`.
                let gone = Mark {
                    line: GONE,
                    col: 0,
                    coladd: 0,
                };
                self.buf.last_visual = Some(match self.buf.last_visual {
                    Some((k, a, b)) => (
                        k,
                        if c == '<' { mk } else { a },
                        if c == '>' { mk } else { b },
                    ),
                    None if c == '<' => (crate::editor::VKind::Char, mk, gone),
                    None => (crate::editor::VKind::Char, gone, mk),
                });
            }
            _ => return false,
        }
        if matches!(c, 'A'..='Z' | '0'..='9')
            && let Some(prev) = self.file_mark_owner.insert(c, self.buf.id)
            && prev != self.buf.id
            && let Some(b) = self.buffer_mut(prev)
        {
            b.marks.remove(&c);
        }
        let key = if c == '`' { '\'' } else { c };
        if key == '\'' {
            // `w_pcmark = *pos`.
            self.win.pcmark = if unset {
                Mark {
                    line: GONE,
                    col: 0,
                    coladd: 0,
                }
            } else {
                mk
            };
            self.note_mark(key);
            return true;
        }
        if unset {
            self.buf.marks.remove(&key);
            self.buf.mark_meta.remove(&key);
            if matches!(key, 'A'..='Z' | '0'..='9') {
                self.file_mark_meta.remove(&key);
            }
        } else {
            self.buf.marks.insert(key, mk);
            self.note_mark(key);
        }
        if key != '\'' {
            let id = self.buf.id;
            self.markset_au(c, if unset { 0 } else { mk.line + 1 }, mk.col, id);
        }
        true
    }

    /// `setmark_pos` in buffer `id` that is not the current one: false when it does not exist or the name is none.
    fn set_mark_pos_other(&mut self, c: char, mk: Mark, unset: bool, id: usize) -> bool {
        let Some(b) = self.buffer_mut(id) else {
            return false;
        };
        match c {
            'a'..='z' | '[' | ']' | '"' | 'A'..='Z' | '0'..='9' => {}
            '<' | '>' => {
                if let Some((k, a, e)) = b.last_visual {
                    b.last_visual = Some(if c == '<' { (k, mk, e) } else { (k, a, mk) });
                }
            }
            _ => return false,
        }
        if unset {
            b.marks.remove(&c);
            b.mark_meta.remove(&c);
        } else {
            b.marks.insert(c, mk);
            b.mark_meta
                .insert(c, (super::undo::now(), Default::default()));
        }
        if matches!(c, 'A'..='Z' | '0'..='9') {
            self.pending_marks.remove(&c);
            self.file_mark_meta
                .insert(c, (super::undo::now(), Default::default()));
        }
        if matches!(c, 'A'..='Z' | '0'..='9')
            && let Some(prev) = self.file_mark_owner.insert(c, id)
            && prev != id
        {
            if prev == self.buf.id {
                self.buf.marks.remove(&c);
            } else if let Some(p) = self.buffer_mut(prev) {
                p.marks.remove(&c);
            }
        }
        self.markset_au(c, if unset { 0 } else { mk.line + 1 }, mk.col, id);
        true
    }

    /// `ex_delmarks`: `:delmarks {marks}` and `:delmarks!`. A mark that was set gets `MarkSet` at line 0; marks deleted
    /// before an invalid name stay deleted.
    pub(super) fn delmarks(&mut self, bang: bool, arg: &str) -> Result<(), String> {
        let id = self.buf.id;
        if arg.is_empty() && bang {
            // `clrallmarks`; `'<` and `'>` and the file marks stay.
            for c in ('a'..='z').chain(['"', '^', '.', '[', ']']) {
                self.buf.mark_meta.remove(&c);
                if self.buf.marks.remove(&c).is_some() {
                    self.markset_au(c, 0, 0, id);
                }
            }
            // `b_last_cursor.mark.lnum = 1`.
            self.buf.marks.insert(
                '"',
                Mark {
                    line: 0,
                    col: 0,
                    coladd: 0,
                },
            );
            // The index of the window stays (`w_changelistidx`).
            self.buf.changes.clear();
            self.buf.changes_meta.clear();
            return Ok(());
        }
        if bang {
            return Err("E474: Invalid argument".into());
        }
        if arg.is_empty() {
            return Err("E471: Argument required".into());
        }
        let class = |c: char| {
            if c.is_ascii_lowercase() {
                1
            } else if c.is_ascii_digit() {
                2
            } else if c.is_ascii_uppercase() {
                3
            } else {
                0
            }
        };
        let invalid = |rest: &str| format!("E475: Invalid argument: {rest}");
        let mut it = arg.char_indices().peekable();
        while let Some((i, c)) = it.next() {
            let k = class(c);
            if k != 0 {
                let rest = &arg[i..];
                let to = if rest[1..].starts_with('-') {
                    match rest[2..].chars().next() {
                        Some(t) if class(t) == k && t >= c => {
                            it.next();
                            it.next();
                            t
                        }
                        _ => return Err(invalid(rest)),
                    }
                } else {
                    c
                };
                for m in c..=to {
                    if k == 1 {
                        self.buf.mark_meta.remove(&m);
                        if self.buf.marks.remove(&m).is_some() {
                            self.markset_au(m, 0, 0, id);
                        }
                    } else if let Some(owner) = self.file_mark_owner.remove(&m) {
                        self.file_mark_meta
                            .insert(m, (super::undo::now(), Default::default()));
                        let had = if owner == id {
                            self.buf.marks.remove(&m)
                        } else {
                            self.buffer_mut(owner).and_then(|b| b.marks.remove(&m))
                        };
                        // A mark of a buffer that is gone was still set: Neovim keeps its file name.
                        let alive = self.buffer(owner).is_some();
                        if had.is_some() || !alive {
                            self.markset_au(m, 0, 0, if alive { owner } else { id });
                        }
                    } else if self.pending_marks.remove(&m).is_some() {
                        self.file_mark_meta
                            .insert(m, (super::undo::now(), Default::default()));
                        self.markset_au(m, 0, 0, id);
                    }
                }
                continue;
            }
            match c {
                '"' | '^' | '.' | '[' | ']' => {
                    self.buf.mark_meta.remove(&c);
                    if self.buf.marks.remove(&c).is_some() {
                        self.markset_au(c, 0, 0, id);
                    }
                }
                '<' | '>' => self.del_visual_mark(c == '<'),
                ':' | ' ' => {}
                _ => return Err(invalid(&arg[i..])),
            }
        }
        Ok(())
    }

    /// `:delmarks <` clears `b_visual.vi_start` (where the last Visual area began), `>` its `vi_end` (where the cursor was).
    /// rim keeps them as the last Visual area (`gv` beeps with a start at `GONE` line) and as the sorted marks `'<` and
    /// `'>` (one of them alone stands for both, as in `getmark_buf`).
    fn del_visual_mark(&mut self, start: bool) {
        let (mut vs, mut ve) = match self.buf.last_visual {
            Some((_, a, c)) => ((a.line != GONE).then_some(a), (c.line != GONE).then_some(c)),
            None => (
                self.buf.marks.get(&'<').copied(),
                self.buf.marks.get(&'>').copied(),
            ),
        };
        let gone = if start { &mut vs } else { &mut ve };
        if gone.take().is_some() {
            let id = self.buf.id;
            self.markset_au(if start { '<' } else { '>' }, 0, 0, id);
        }
        if let Some((_, a, c)) = &mut self.buf.last_visual {
            (if start { a } else { c }).line = GONE;
        }
        self.buf.marks.remove(&'<');
        self.buf.marks.remove(&'>');
        match (vs, ve) {
            (Some(a), Some(c)) => {
                let (lo, hi) = if (a.line, a.col, a.coladd) <= (c.line, c.col, c.coladd) {
                    (a, c)
                } else {
                    (c, a)
                };
                self.buf.marks.insert('<', lo);
                self.buf.marks.insert('>', hi);
            }
            (Some(a), None) => _ = self.buf.marks.insert('<', a),
            (None, Some(c)) => _ = self.buf.marks.insert('>', c),
            (None, None) => {}
        }
    }

    /// `mark_line`: the text of the line at 1-based `lnum` from its first non-blank, cut to `Columns` less `lead_len` cells
    /// (`ptr2cells`: an ASCII char is one cell, a Tab too); `-invalid-` when there is no such line.
    pub(super) fn mark_line(&self, lnum: i64, lead_len: usize) -> String {
        if lnum <= 0 || lnum > self.line_count() as i64 {
            return "-invalid-".into();
        }
        let text = self.buf.doc.text().line((lnum - 1) as usize).to_string();
        let s = text.trim_start_matches([' ', '\t']);
        let mut len = 0usize;
        let mut end = s.len();
        for (i, c) in s.char_indices() {
            len += if c.is_ascii() {
                1
            } else {
                super::graphemes::width(&c.to_string(), 1)
            };
            if len >= self.cols.saturating_sub(lead_len) {
                end = i;
                break;
            }
        }
        s[..end].to_string()
    }

    /// `fm_getname`: the line text of a mark in the current buffer (cut to `Columns - lead_len`), the home-replaced file
    /// name of one in another buffer; none when that buffer is gone.
    pub(super) fn mark_name(&self, fnum: usize, lnum: i64, lead_len: usize) -> Option<String> {
        if fnum == self.buf.id {
            return Some(self.mark_line(lnum, lead_len));
        }
        let b = self.buffer(fnum)?;
        let home = std::env::var("HOME").unwrap_or_default();
        Some(super::short_name(&b.path_name().unwrap_or_default(), &home))
    }

    /// `ex_marks`: `:marks [marks]` (`mark.c` `ex_marks` and `show_one_mark`): the marks set of the current buffer, the file
    /// marks of the session, `'` and the special marks, each as a row of the listing with the line text in `Directory`.
    pub(super) fn ex_marks(&mut self, arg: &str) -> Result<(), String> {
        let arg = Some(arg).filter(|a| !a.is_empty());
        // `:marks {ns}`: the extmarks of a namespace; a name that is none is a set of mark names.
        if let Some(a) = arg
            && a.len() > 1
            && self.show_ns_extmarks(a)
        {
            return Ok(());
        }
        let asked = |c: char| arg.is_none_or(|a| a.contains(c));
        let mut rows: Vec<super::messages::MsgBuf> = Vec::new();
        let mut did_title = false;
        let lnum_of = |mk: Mark| {
            if mk.line == GONE {
                0
            } else {
                mk.line as i64 + 1
            }
        };
        if asked('\'') {
            let mk = self.win.pcmark;
            self.show_local_mark(&mut rows, &mut did_title, '\'', mk);
        }
        for c in 'a'..='z' {
            if asked(c)
                && let Some(mk) = self.buf.marks.get(&c).copied()
            {
                self.show_local_mark(&mut rows, &mut did_title, c, mk);
            }
        }
        for c in ('A'..='Z').chain('0'..='9') {
            if !asked(c) {
                continue;
            }
            if let Some(&id) = self.file_mark_owner.get(&c) {
                let Some(mk) = self.buffer(id).and_then(|b| b.marks.get(&c).copied()) else {
                    continue;
                };
                let current = id == self.buf.id;
                let Some(name) = (if current {
                    Some(self.marks_line(lnum_of(mk)))
                } else {
                    self.mark_name(id, lnum_of(mk), 15)
                }) else {
                    continue;
                };
                show_one_mark(self, &mut rows, &mut did_title, c, mk, &name, current);
            } else if let Some(p) = self.pending_marks.get(&c).cloned() {
                show_one_mark(self, &mut rows, &mut did_title, c, p.mark, &p.fname, false);
            }
        }
        for c in ['"', '[', ']', '^', '.'] {
            if asked(c)
                && let Some(mk) = self.buf.marks.get(&c).copied()
            {
                self.show_local_mark(&mut rows, &mut did_title, c, mk);
            }
        }
        // `b_visual.vi_start` and `vi_end`: rim keeps the pair sorted, and a lone `'>` is the only end set.
        if asked('<') || asked('>') {
            let (lo, hi) = (
                self.buf.marks.get(&'<').copied(),
                self.buf.marks.get(&'>').copied(),
            );
            let (start, end) = match (lo, hi) {
                (Some(a), Some(b)) => {
                    if (a.line, a.col) <= (b.line, b.col) {
                        (Some(a), Some(b))
                    } else {
                        (Some(b), Some(a))
                    }
                }
                (Some(a), None) => (Some(a), None),
                (None, Some(b)) => (Some(b), None),
                (None, None) => (None, None),
            };
            if asked('<')
                && let Some(mk) = start
            {
                self.show_local_mark(&mut rows, &mut did_title, '<', mk);
            }
            if asked('>')
                && let Some(mk) = end
            {
                self.show_local_mark(&mut rows, &mut did_title, '>', mk);
            }
        }
        if rows.is_empty() {
            match arg {
                None => self.echo_unfiltered("No marks set".into()),
                Some(a) => {
                    // `util.echo_err`: `nvim_echo({{msg}}, true, {err = true})`, with its id.
                    self.msg_id_next += 1;
                    let hl = self.hl_groups.syn_check_group_pub("ErrorMsg").unwrap_or(0);
                    let msg = format!("E283: No marks matching \"{a}\"");
                    self.echo_err_multihl(vec![(msg, hl)], true);
                    return Ok(());
                }
            }
        } else {
            self.msg_id_next += 1;
            self.info_rows_each_marked_after_nl(rows);
        }
        if arg.is_none() {
            let names = self.buf_namespaces();
            if !names.is_empty() {
                self.echo_unfiltered(format!(
                    "Extmark namespaces (use \":marks {{ns}}\"): {}",
                    names.join(", ")
                ));
            }
        }
        Ok(())
    }

    /// An `nvim_echo()` of `vim._core.marks`: no `:filter` drops it.
    fn echo_unfiltered(&mut self, text: String) {
        self.msg_id_next += 1;
        let filter = self.scripts.cmod_filter.take();
        self.info(text);
        self.scripts.cmod_filter = filter;
    }

    /// `buf_namespaces` of `vim._core.marks`: the names of the namespaces with extmarks in the current buffer, sorted.
    fn buf_namespaces(&self) -> Vec<String> {
        let mut names: Vec<String> = self
            .ext_ns
            .iter()
            .filter(|(_, id)| self.buf.extmarks.iter().any(|m| m.ns == *id))
            .map(|(n, _)| n.clone())
            .collect();
        names.sort();
        names
    }

    /// `M.show` of `vim._core.marks`: `:marks {ns}` lists the extmarks of namespace `ns` in the current buffer, in the order of
    /// `nvim_buf_get_extmarks()`; false when `ns` names no namespace.
    fn show_ns_extmarks(&mut self, ns: &str) -> bool {
        let Some(&(_, id)) = self.ext_ns.iter().find(|(n, _)| n == ns) else {
            return false;
        };
        let keys = self.buf.ext_keys();
        let marks: Vec<(u32, usize, usize)> = keys
            .iter()
            .filter(|k| !k.end && self.buf.extmarks[k.mark].ns == id)
            .map(|k| {
                let m = &self.buf.extmarks[k.mark];
                (m.id, m.row, m.col)
            })
            .collect();
        if marks.is_empty() {
            self.echo_unfiltered(format!("No extmarks in this buffer for namespace \"{ns}\""));
            return true;
        }
        let mut rows = Vec::with_capacity(marks.len() + 1);
        let mut head = super::messages::MsgBuf::default();
        head.puts_hl(
            &format!("{:>6} {:>5}  {:>4} {}", "id", "line", "col", "text"),
            "Title",
        );
        rows.push(head);
        for (mid, row, col) in marks {
            let text = self.buf.doc.text().line(row).to_string();
            let mut r = super::messages::MsgBuf::default();
            r.puts(&format!(
                "{mid:6} {:5}  {col:4} {}",
                row + 1,
                text.trim_matches(LUA_SPACE)
            ));
            rows.push(r);
        }
        self.msg_id_next += 1;
        let filter = self.scripts.cmod_filter.take();
        self.info_rows_each_marked_after_nl(rows);
        self.scripts.cmod_filter = filter;
        true
    }

    /// `mark_line` of `vim._core.marks`: the line at 1-based `lnum` from its first non-blank, as it is (no char is translated), cut
    /// before the char that brings its cells (`strdisplaywidth()`) to `Columns - 15`; `-invalid-` when there is no such line.
    fn marks_line(&self, lnum: i64) -> String {
        if lnum <= 0 || lnum > self.line_count() as i64 {
            return "-invalid-".into();
        }
        let line = self.buf.doc.text().line((lnum - 1) as usize).to_string();
        let text = line.trim_start_matches(LUA_SPACE);
        let limit = self.cols as i64 - 15;
        let tabs = self.buf.opts.tabs();
        let width = |s: &str| {
            super::graphemes::cells(s, 0, 0, tabs, super::graphemes::Wrap::NONE, usize::MAX)
                .last()
                .map_or(0, |c| c.end()) as i64
        };
        if width(text) < limit {
            return text.to_string();
        }
        let mut w = 0;
        let mut end = 0;
        for c in super::graphemes::cells(text, 0, 0, tabs, super::graphemes::Wrap::NONE, usize::MAX)
        {
            w += width(&text[c.a..c.e]);
            if w >= limit {
                break;
            }
            end = c.e;
        }
        text[..end].to_string()
    }

    /// `ex_jumps`: the jump list of the window (`cleanup_jumplist` first), the current entry marked `>`, its distance, line
    /// and column, the line text of an entry of this buffer in `Directory` and the file name of another plain; the final `>` when
    /// the index is at the end.
    pub(super) fn ex_jumps(&mut self) {
        self.cleanup_jumplist(true);
        let jumps = self.win.jumps.clone();
        let idx = self.win.jump_idx;
        let mut title = super::messages::MsgBuf::default();
        title.puts_hl(" jump line  col file/text", "Title");
        let mut rows = vec![title];
        for (i, (buf, mk, _, _fname)) in jumps.iter().enumerate() {
            if mk.line == GONE {
                continue;
            }
            let lnum = mk.line as i64 + 1;
            let mut name = self.mark_name(*buf, lnum, 16);
            if name.is_none() && i == idx {
                name = Some("-invalid-".into());
            }
            let Some(name) = name.filter(|n| !self.message_filtered(n)) else {
                continue;
            };
            let mut row = super::messages::MsgBuf::default();
            let (marker, dist) = (if i == idx { '>' } else { ' ' }, i.abs_diff(idx));
            row.puts(&format!("{marker} {dist:2} {lnum:5} {:4} ", mk.col));
            if *buf == self.buf.id {
                row.outtrans_group(&name, "Directory");
            } else {
                row.outtrans(&name);
            }
            rows.push(row);
        }
        let tail = if idx == jumps.len() { "\n>" } else { "" };
        self.info_rows_each_marked_after_nl_tail(rows, tail);
    }

    /// `ex_changes`: the change list of the buffer, the current entry marked `>`, its distance, line and column, the line text
    /// in `Directory`; the final `>` when the index is at the end. `:filter` is not applied (Neovim's `ex_changes` does not
    /// ask it).
    pub(super) fn ex_changes(&mut self) {
        let changes = self.buf.changes.clone();
        let idx = self.buf.change_idx;
        let mut title = super::messages::MsgBuf::default();
        title.puts_hl("change line  col text", "Title");
        let mut rows = vec![title];
        for (i, mk) in changes.iter().enumerate() {
            if mk.line == GONE {
                continue;
            }
            let lnum = mk.line as i64 + 1;
            let name = self.mark_line(lnum, 17);
            let mut row = super::messages::MsgBuf::default();
            let (marker, dist) = (if i == idx { '>' } else { ' ' }, i.abs_diff(idx));
            row.puts(&format!("{marker} {dist:3} {lnum:5} {:4} ", mk.col));
            row.outtrans_group(&name, "Directory");
            rows.push(row);
        }
        let tail = if idx == changes.len() { "\n>" } else { "" };
        self.info_rows_each_marked_after_nl_tail(rows, tail);
    }

    /// `ex_oldfiles`: `v:oldfiles` as `N: path` rows (`msg_outnum`, `": "`, `msg_outtrans`), `:filter` tested on the path
    /// (the number is the place in the list), `q` at `-- More --` stops and clears `got_int`; `:browse oldfiles` is the
    /// `vim.ui.select()` of `ex_oldfiles` in `vim._core.ex_cmd`, without the listing, and edits the file picked.
    pub(super) fn ex_oldfiles(&mut self) {
        let items: Vec<super::script::Value> = match self.vim_vars.borrow().get("oldfiles") {
            Some(super::script::Value::List(l)) => {
                l.borrow().items.iter().map(|i| i.tv.clone()).collect()
            }
            _ => Vec::new(),
        };
        if items.is_empty() {
            // `nvim_echo(…, false)`: not kept in the history.
            self.scripts.cmod_browse = false;
            self.msg_id_next += 1;
            self.capture_msg("No old files", false);
            self.show_echo("No old files".into());
            return;
        }
        if self.scripts.cmod_browse {
            self.scripts.cmod_browse = false;
            let names: Vec<String> = items.iter().map(|v| self.tv_str(v)).collect();
            let Some(i) = super::script::ui_select(self, "Select an oldfile:", &names) else {
                return;
            };
            let fname = super::script::evalvars::expand_env_save(&names[i]);
            if !self.check_can_set_curbuf(false) {
                return;
            }
            if let Err(e) = self.edit_file(&fname, false, true) {
                self.error(e);
            }
            return;
        }
        let mut rows: Vec<super::messages::MsgBuf> = Vec::new();
        for (i, v) in items.iter().enumerate() {
            let fname = match self.to_string(v) {
                Ok(s) => s,
                Err(m) => {
                    self.error(m);
                    return;
                }
            };
            if self.message_filtered(&fname) {
                continue;
            }
            let mut row = super::messages::MsgBuf::default();
            row.puts(&format!("{}: ", i + 1));
            row.outtrans(&fname);
            rows.push(row);
        }
        // Nothing left after `:filter`: no message at all.
        if rows.is_empty() {
            return;
        }
        self.msgs.scroll = true;
        self.msg_id_next += 1;
        self.info_rows_each_oldfiles(rows);
        self.got_int = false;
    }

    fn show_local_mark(
        &self,
        rows: &mut Vec<super::messages::MsgBuf>,
        did_title: &mut bool,
        c: char,
        mk: Mark,
    ) {
        let lnum = if mk.line == GONE {
            0
        } else {
            mk.line as i64 + 1
        };
        show_one_mark(self, rows, did_title, c, mk, &self.marks_line(lnum), true);
    }

    /// The buffer a file mark is in, when it is not this one.
    pub(super) fn file_mark_elsewhere(&self, c: char) -> Option<usize> {
        self.file_mark_owner
            .get(&c)
            .copied()
            .filter(|&id| id != self.buf.id && self.buffer(id).is_some())
    }

    /// The (0-based) line of a file mark that is in another buffer.
    pub(super) fn file_mark_line_elsewhere(&self, c: char) -> Option<usize> {
        let id = self.file_mark_elsewhere(c)?;
        let b = self.buffer(id)?;
        Some(b.marks.get(&c)?.line.min(b.doc.text().line_count() - 1))
    }

    /// Sets `m`; `'[` and `']` stay as they are under `:lockmarks` (the `CMOD_LOCKMARKS` checks of the operators).
    pub(super) fn put_op_mark(&mut self, m: char, mk: Mark) {
        // `changed_common` and `ins_esc` leave `'.` and `'^` alone under `:keepjumps`.
        if !(self.scripts.cmod_lockmarks && matches!(m, '[' | ']'))
            && !(self.scripts.cmod_keepjumps && matches!(m, '.' | '^'))
        {
            self.buf.marks.insert(m, mk);
        }
    }

    /// Runs `f` without `:lockmarks`: the places of Neovim that set `'[`/`']` without checking it (undo, the end of Insert mode,
    /// `r`, `~`, `'operatorfunc'`) or that turn it off (`do_filter`).
    pub(super) fn unlocked<R>(&mut self, f: impl FnOnce(&mut Self) -> R) -> R {
        let lock = std::mem::take(&mut self.scripts.cmod_lockmarks);
        let r = f(self);
        self.scripts.cmod_lockmarks = lock;
        r
    }

    /// `'[` and `']`.
    pub(super) fn set_op_marks(&mut self, start: usize, end: usize) {
        if self.scripts.cmod_lockmarks {
            return;
        }
        self.put_off('[', start);
        self.put_off(']', end);
    }

    /// `set_op_marks` for byte columns, `(line, byte)`: Neovim keeps a column inside a multibyte char or past the end of the line.
    pub(super) fn set_op_marks_bytes(&mut self, start: (usize, usize), end: (usize, usize)) {
        if self.scripts.cmod_lockmarks {
            return;
        }
        self.buf.marks.insert(
            '[',
            Mark {
                line: start.0,
                col: start.1,
                coladd: 0,
            },
        );
        self.buf.marks.insert(
            ']',
            Mark {
                line: end.0,
                col: end.1,
                coladd: 0,
            },
        );
    }

    /// `'.`; a command that sets it itself keeps what `end_command` would put there.
    pub(super) fn set_dot(&mut self, off: usize) {
        self.put_off('.', off);
        self.dot_set = true;
        // `changed_common` runs at every `changed_lines`, so each call has its own turn at the change list.
        self.add_change();
    }

    /// `mark_adjust`: the marks in the `count` lines from `first` (0-based) move `amount` lines, or go when `amount` is none
    /// (`MAXLNUM`); the marks below those lines move `after` lines. `a`-`z`, `'.`, `'^`, `'"` and `''` are deleted with their
    /// line, the others (`ONE_ADJUST_NODEL`: file marks, `'<`, `'>`, the jump and change lists) go to `first`; the cursor of
    /// another window shows on the line before (`ONE_ADJUST_CURSOR`). `'[` and `']` are not adjusted.
    pub(super) fn mark_adjust(
        &mut self,
        first: usize,
        count: usize,
        amount: Option<isize>,
        after: isize,
    ) {
        self.mark_adjust_tops(first, count, amount, after, true);
    }

    /// `mark_adjust`; `tops` is whether the top line of the other windows follows too (a join moves the marks of the line it removes
    /// by `mark_col_adjust`, and the windows by the `del_lines` of it).
    pub(super) fn mark_adjust_tops(
        &mut self,
        first: usize,
        count: usize,
        amount: Option<isize>,
        after: isize,
        tops: bool,
    ) {
        self.mark_adjust_ex(first, count, amount, after, tops, true);
    }

    /// `mark_adjust_tops`; `folds` is whether the folds follow too (`mark_adjust_nofold` when not: a join deletes the line it joins, which
    /// the marks do not see as one).
    pub(super) fn mark_adjust_ex(
        &mut self,
        first: usize,
        count: usize,
        amount: Option<isize>,
        after: isize,
        tops: bool,
        folds: bool,
    ) {
        if count == 0 && after == 0 {
            return;
        }
        let end = first.saturating_add(count);
        // `:lockmarks` leaves the marks, the lists and the Visual area where they are; the context mark, the cursors and the views
        // still follow.
        let lock = self.scripts.cmod_lockmarks;
        // `qf_mark_adjust` of the lists with entries in the buffer (an undo moves them by its own `mark_adjust`, `undoredo_marks`).
        if self.buf.has_qf_entry != 0 && !self.undoing && !lock {
            let line2 = i64::try_from(end).unwrap_or(i64::MAX);
            self.qf_mark_adjust_all(
                first as i64 + 1,
                line2,
                amount.map(|a| a as i64),
                after as i64,
            );
        }
        if let Some(mut mk) = self.saved_cursor {
            adjust_pos(&mut mk, first, end, amount, after, Adj::NoDel);
            self.saved_cursor = Some(mk);
        }
        // `one_adjust` of `w_pcmark` and `w_prev_pcmark` of the current window: a deleted line leaves them at lnum 0.
        for mk in [&mut self.win.pcmark, &mut self.win.prev_pcmark] {
            if mk.line != GONE && !adjust_pos(mk, first, end, amount, after, Adj::Del) {
                mk.line = GONE;
            }
        }
        self.buf.marks.retain(|&m, mk| match m {
            // `'"` stays where `clrallmarks` put it (`initpos`) until it is set.
            '"' if (mk.line, mk.col) == (0, 0) => true,
            _ if lock => true,
            'a'..='z' | '.' | '^' | '"' => adjust_pos(mk, first, end, amount, after, Adj::Del),
            'A'..='Z' | '0'..='9' | '<' | '>' => {
                adjust_pos(mk, first, end, amount, after, Adj::NoDel)
            }
            _ => true,
        });
        let id = self.buf.id;
        for w in self
            .windows
            .iter_mut()
            .chain([&mut self.win])
            .filter(|_| !lock)
        {
            for j in w.jumps.iter_mut().filter(|j| j.0 == id) {
                adjust_pos(&mut j.1, first, end, amount, after, Adj::NoDel);
            }
            // The marks of the tag stack, of the windows that show the buffer (only their line).
            if w.buf == id {
                for t in w
                    .tagstack
                    .iter_mut()
                    .filter(|t| t.fmark.fnum == id && t.fmark.lnum > 0)
                {
                    let mut mk = Mark {
                        line: (t.fmark.lnum - 1) as usize,
                        col: 0,
                        coladd: 0,
                    };
                    adjust_pos(&mut mk, first, end, amount, after, Adj::NoDel);
                    t.fmark.lnum = mk.line as i64 + 1;
                }
            }
        }
        for c in self.buf.changes.iter_mut().filter(|_| !lock) {
            adjust_pos(c, first, end, amount, after, Adj::NoDel);
        }
        if let Some((_, a, b)) = self.buf.last_visual.as_mut().filter(|_| !lock) {
            adjust_pos(a, first, end, amount, after, Adj::NoDel);
            adjust_pos(b, first, end, amount, after, Adj::NoDel);
        }
        for w in self.windows.iter_mut().filter(|w| w.buf == id) {
            adjust_pos(&mut w.off, first, end, amount, after, Adj::Cursor);
        }
        // The line each window last had in the buffer (`wi_mark`, 1-based).
        for wi in self.buf.wininfo.iter_mut().filter(|wi| wi.lnum > 0) {
            let mut mk = Mark {
                line: wi.lnum - 1,
                col: wi.col,
                coladd: 0,
            };
            adjust_pos(&mut mk, first, end, amount, after, Adj::Cursor);
            (wi.lnum, wi.col) = (mk.line + 1, mk.col);
        }
        if tops {
            self.adjust_other_tops(first, count, amount, after);
        }
        // `foldMarkAdjust` for the windows that show the buffer.
        if folds {
            self.fold_mark_adjust(
                first as i64 + 1,
                end.min(super::fold::MAXLNUM as usize) as i64,
                amount.map(|a| a as i64),
                after as i64,
            );
        }
        // adjust diffs (a join, with neither the tops nor the folds, deletes its line for the diffs as `del_lines` does, below)
        let line2 = end.min(super::diff::MAXLNUM as usize) as i64;
        if tops || folds {
            self.diff_mark_adjust(
                first as i64 + 1,
                line2,
                amount.map_or(super::diff::MAXLNUM, |a| a as i64),
                after as i64,
            );
        }
    }

    /// The top line of the windows other than the current one (`mark_adjust_internal`): they scroll only so.
    pub(super) fn adjust_other_tops(
        &mut self,
        first: usize,
        count: usize,
        amount: Option<isize>,
        after: isize,
    ) {
        let (end, id) = (first.saturating_add(count), self.buf.id);
        for w in self.windows.iter_mut().filter(|w| w.buf == id) {
            let (line1, line2, top) = (first + 1, end, w.top + 1);
            if top >= line1 && top <= line2 {
                match amount {
                    None => w.top = line1.saturating_sub(1).max(1) - 1,
                    Some(a) if top > line1 => w.top = (top as isize + a).max(1) as usize - 1,
                    Some(_) => {}
                }
                w.topfill = 0;
            } else if after != 0 && top > line2 {
                w.top = (top as isize + after).max(1) as usize - 1;
                w.topfill = 0;
            }
            w.view.valid = 0;
        }
    }

    /// `mark_col_adjust`: the marks in line `lnum` from column `mincol` on move `lnum_amount` lines and `col_amount` columns.
    pub(super) fn mark_col_adjust(
        &mut self,
        lnum: usize,
        mincol: usize,
        lnum_amount: isize,
        col_amount: isize,
        spaces_removed: usize,
    ) {
        if (col_amount == 0 && lnum_amount == 0) || self.scripts.cmod_lockmarks {
            return;
        }
        let one = |mk: &mut Mark| {
            col_adjust_pos(mk, lnum, mincol, lnum_amount, col_amount, spaces_removed)
        };
        if let Some(mut mk) = self.saved_cursor {
            col_adjust_pos(
                &mut mk,
                lnum,
                mincol,
                lnum_amount,
                col_amount,
                spaces_removed,
            );
            self.saved_cursor = Some(mk);
        }
        for (&m, mk) in self.buf.marks.iter_mut() {
            if matches!(m, 'a'..='z' | 'A'..='Z' | '0'..='9' | '.' | '^' | '<' | '>') {
                one(mk);
            }
        }
        one(&mut self.win.pcmark);
        one(&mut self.win.prev_pcmark);
        let id = self.buf.id;
        for w in self.windows.iter_mut().chain([&mut self.win]) {
            for j in w.jumps.iter_mut().filter(|j| j.0 == id) {
                one(&mut j.1);
            }
            if w.buf == id {
                for t in w
                    .tagstack
                    .iter_mut()
                    .filter(|t| t.fmark.fnum == id && t.fmark.lnum > 0)
                {
                    let mut mk = Mark {
                        line: (t.fmark.lnum - 1) as usize,
                        col: t.fmark.col.max(0) as usize,
                        coladd: 0,
                    };
                    one(&mut mk);
                    (t.fmark.lnum, t.fmark.col) = (mk.line as i64 + 1, mk.col as i64);
                }
            }
        }
        for c in &mut self.buf.changes {
            one(c);
        }
        if let Some((_, a, b)) = &mut self.buf.last_visual {
            one(a);
            one(b);
        }
        for w in self.windows.iter_mut().filter(|w| w.buf == id) {
            one(&mut w.off);
        }
    }

    /// What Neovim's calls of `mark_adjust`/`mark_col_adjust` do for the edits a command made to `before`: whole lines that go
    /// (`deleted_lines_mark`), whole lines that come (`appended_lines_mark`), two lines joined (`do_join`), a multi-line
    /// charwise delete (`op_delete`), a line split. A change inside a line moves nothing: a mark keeps its column.
    pub(super) fn adjust_marks(&mut self, before: &Text) {
        let dellines = std::mem::take(&mut self.marks_dellines);
        // `u_undoredo` moves the marks itself (`undoredo_marks`).
        if self.marks_manual || self.undoing {
            return;
        }
        let after = self.buf.doc.text().clone();
        let edits: Vec<Edit> = self.buf.doc.last_edits().to_vec();
        let (mut cum, mut prev_end) = (0isize, 0usize);
        for ed in &edits {
            let bs = ed.start as isize - cum;
            cum += ed.new_len as isize - ed.old_len as isize;
            if ed.start < prev_end
                || bs < 0
                || bs as usize + ed.old_len > before.len()
                || ed.start + ed.new_len > after.len()
            {
                // Not in order (undo and redo have their own marks code).
                prev_end = prev_end.max(ed.start + ed.new_len);
                continue;
            }
            prev_end = ed.start + ed.new_len;
            let bs = bs as usize;
            let (r, i) = (
                super::newlines_in(before, bs..bs + ed.old_len),
                super::newlines_in(&after, ed.start..ed.start + ed.new_len),
            );
            if r == 0 && i == 0 {
                continue;
            }
            let removed = before.slice(bs..bs + ed.old_len);
            let inserted = after.slice(ed.start..ed.start + ed.new_len);
            let sl = after.offset_to_line(ed.start);
            let sc = ed.start - after.line_to_offset(sl);
            let ri = r as isize;
            let ii = i as isize;
            if self.marks_split && ed.old_len == 0 {
                // `open_line` moves only the lines below: what is on the line being split stays on it.
                self.mark_adjust(sl + 1, usize::MAX, Some(ii), 0);
                continue;
            }
            let join = !dellines
                && r == 1
                && i == 0
                && removed.starts_with('\n')
                && (self.marks_join || removed[1..].chars().all(|c| c == ' ' || c == '\t'))
                && matches!(inserted.as_ref(), "" | " ");
            if join {
                // `do_join` of two lines: the marks of the second line move onto the first, by where its text now is.
                let (ws, sp) = (removed.len() - 1, inserted.len());
                let spaces_removed = ws - sp.min(ws);
                let col_amount = sc as isize - ws as isize + sp as isize;
                self.mark_col_adjust(sl + 1, 0, -1, col_amount, spaces_removed);
                self.mark_adjust_ex(sl + 2, usize::MAX, Some(-1), 0, false, false);
                self.diff_mark_adjust(sl as i64 + 2, sl as i64 + 2, super::diff::MAXLNUM, -1);
                // `del_lines` of the line that was joined.
                self.fold_mark_adjust(sl as i64 + 2, sl as i64 + 2, None, -1);
                self.adjust_other_tops(sl + 1, 1, None, -1);
            } else if ed.new_len == 0 {
                let to_end = bs + ed.old_len == before.len();
                if removed.starts_with('\n') && to_end && !self.marks_chardel {
                    // The last lines: the line break before them went with them.
                    self.mark_adjust(sl + 1, r, None, -ri);
                } else if !self.marks_chardel
                    && sc == 0
                    && (removed.ends_with('\n') || (to_end && sl == 0))
                {
                    // `deleted_lines_mark`: whole lines (all of them, with no line break at the end). Text from column 0 of a later
                    // line to the end of the buffer is a charwise delete (`vjd` on the last lines), as `dd` there takes the break before.
                    let n = r + usize::from(!removed.ends_with('\n'));
                    self.mark_adjust(sl, n, None, -(n as isize));
                } else {
                    // `op_delete` of text over several lines: `del_lines` takes the lines between, then `do_join` puts the end of
                    // the last line on the first: its marks move there, `sc` columns right.
                    if r > 1 {
                        self.mark_adjust(sl + 1, r - 1, None, 1 - ri);
                    }
                    self.mark_col_adjust(sl + 1, 0, -1, sc as isize, 0);
                    self.mark_adjust_ex(sl + 2, usize::MAX, Some(-1), 0, false, false);
                    self.diff_mark_adjust(sl as i64 + 2, sl as i64 + 2, super::diff::MAXLNUM, -1);
                    self.fold_mark_adjust(sl as i64 + 2, sl as i64 + 2, None, -1);
                    self.adjust_other_tops(sl + 1, 1, None, -1);
                }
            } else if ed.old_len == 0
                && inserted.ends_with('\n')
                && sc == 0
                && !(self.marks_below && inserted.starts_with('\n'))
            {
                // `appended_lines_mark(sl - 1, i)`.
                self.mark_adjust(sl, usize::MAX, Some(ii), 0);
            } else if ed.old_len == 0
                && inserted.starts_with('\n')
                && (bs == before.len()
                    // (A char of more than one byte is no line break: `bs + 1` is no boundary then.)
                    || (before.floor_char_boundary(bs + 1) == bs + 1
                        && before.slice(bs..bs + 1) == "\n"))
            {
                // `appended_lines_mark(sl, i)`: lines opened below the one the cursor is on.
                self.mark_adjust(sl + 1, usize::MAX, Some(ii), 0);
            } else if r != i {
                self.mark_adjust(sl + r + 1, usize::MAX, Some(ii - ri), 0);
            }
        }
    }

    /// Offset of the last char of line `line` (its start on an empty line).
    pub(super) fn last_char_off(&self, line: usize) -> usize {
        let line = line.min(self.line_count() - 1);
        let text = self.buf.doc.text();
        let start = text.line_to_offset(line);
        let l = text.line(line);
        start + l.floor_char_boundary(l.len().saturating_sub(1))
    }

    /// The last char `range` covers, as `decl` finds it from the end of an exclusive range.
    pub(super) fn range_last_char(
        &self,
        range: &Range<usize>,
        kind: Kind,
        end_pos_off: usize,
    ) -> usize {
        match kind {
            Kind::Inclusive => end_pos_off,
            _ => {
                let text = self.buf.doc.text();
                let mut p = text.floor_char_boundary(range.end.saturating_sub(1));
                // `decl` goes back over a line break to the last char of the line before it (an empty line has none: it stays).
                if p > range.start
                    && text.floor_char_boundary(p + 1) == p + 1
                    && text.slice(p..p + 1) == "\n"
                    && text.slice(text.floor_char_boundary(p - 1)..p) != "\n"
                {
                    p = text.floor_char_boundary(p - 1);
                }
                p.max(range.start)
            }
        }
    }
}

/// The chars of Lua's `%s`.
const LUA_SPACE: [char; 6] = [' ', '\t', '\n', '\x0b', '\x0c', '\r'];

/// `show_one_mark`: the title once, then the row ` %c %6ld %4d <name>`; the name of the current buffer (its line text) in
/// `Directory`. A mark deleted (`GONE`, lnum 0) or filtered out by `:filter` gives no row.
fn show_one_mark(
    e: &Editor,
    rows: &mut Vec<super::messages::MsgBuf>,
    did_title: &mut bool,
    c: char,
    mk: Mark,
    name: &str,
    current: bool,
) {
    if mk.line == GONE || e.message_filtered(name) {
        return;
    }
    if !*did_title {
        // 0.13 lists the marks from Lua (`vim._core.marks`): `nvim_echo` of a first chunk `"\nmark line.."`, an empty row before the title.
        rows.push(super::messages::MsgBuf::default());
        let mut t = super::messages::MsgBuf::default();
        t.puts_hl("mark line  col file/text", "Title");
        rows.push(t);
        *did_title = true;
    }
    let mut row = super::messages::MsgBuf::default();
    row.puts(&format!(" {c} {:6} {:4} ", mk.line + 1, mk.col));
    // `nvim_echo()` chunks: the text as it is.
    if current {
        row.puts_hl(name, "Directory");
    } else {
        row.puts(name);
    }
    rows.push(row);
}
