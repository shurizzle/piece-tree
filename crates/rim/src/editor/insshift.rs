//! `Ctrl+T` and `Ctrl+D` in Insert and Replace mode (`ins_shift`, `change_indent`, `shift_line`): one 'shiftwidth' more or less
//! indent, rounded to it; `0 Ctrl+D` takes all the indent away, `^ Ctrl+D` too and the next line gets it back.

use super::{Editor, graphemes, replace::Replace};

/// What `change_indent` does to the indent.
#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum Indent {
    Inc,
    Dec,
    Set(usize),
}

impl Editor {
    /// `ins_shift`: `Ctrl+T` (`dec` false) or `Ctrl+D`; `lastc` is the char typed before it.
    pub(super) fn ins_shift(&mut self, dec: bool, lastc: Option<char>) {
        // 0^D and ^^D: remove all indent.
        if dec && matches!(lastc, Some('0' | '^')) && self.win.col > 0 {
            self.win.col -= 1;
            let off = self.offset();
            let len = self.cluster_len((self.win.line, self.win.col));
            // delete the '^' or '0'
            self.edit_delete(off..off + len);
            // In Replace mode, restore the characters that '^' or '0' replaced.
            if self.replacing.is_some() {
                self.replace_pop_ins();
            }
            if lastc == Some('^') {
                // remember curr. indent
                self.old_indent = Some(self.indent_width_of(self.win.line));
            }
            self.change_indent(Indent::Set(0), true);
        } else {
            self.change_indent(if dec { Indent::Dec } else { Indent::Inc }, true);
        }
        if self.auto_indent.is_some()
            && !self
                .buf
                .doc
                .text()
                .line(self.win.line)
                .trim_start_matches([' ', '\t'])
                .is_empty()
        {
            self.auto_indent = None;
        }
        self.can_cindent = false;
        self.win.want_set = true;
    }

    /// The cells of the indent of `line`.
    fn indent_width_of(&self, line: usize) -> usize {
        let ind = self.indent_of(line);
        self.buf.opts.indent_width(&ind)
    }

    /// `set_indent`: the indent of the cursor line becomes `width` cells (Tabs as 'expandtab' says); the cursor stays on its char.
    fn set_indent(&mut self, width: usize) {
        let l = self.win.line;
        let old = self.indent_of(l);
        let new = self.buf.opts.indent(width);
        if old == new {
            return;
        }
        let line = self.buf.doc.text().line(l).into_owned();
        let cur = graphemes::byte_of(&line, self.win.col);
        let start = self.buf.doc.text().line_to_offset(l);
        self.edit_replace(start..start + old.len(), &new);
        self.adjust_saved_cursor_indent(l, old.len(), new.len());
        let line = self.buf.doc.text().line(l).into_owned();
        let cur = if cur >= old.len() {
            cur - old.len() + new.len()
        } else {
            cur.min(new.len())
        };
        self.win.col = graphemes::col_of(&line, cur);
    }

    /// `shift_line` of `change_indent`: one 'shiftwidth' more or less, rounded to it.
    fn shift_line(&mut self, left: bool) {
        let count = self.indent_width_of(self.win.line);
        let sw = self.buf.opts.sw_value().max(1);
        let (mut i, j) = (count / sw, count % sw);
        // nothing to round off
        let amount = if j != 0 && left { 0 } else { 1 };
        if left {
            i = i.saturating_sub(amount);
        } else {
            i += amount;
        }
        self.set_indent(i * sw);
    }

    /// `change_indent`: the indent changes, the cursor stays on the same char (or the same cell left of the text when it was in the
    /// indent, spaces added to reach it); `Insstart` follows, and the replace stack of Replace mode (Virtual Replace mode types the
    /// new line over the old one).
    pub(super) fn change_indent(&mut self, kind: Indent, _round: bool) {
        let virt = self.replacing == Some(Replace::Virtual);
        let l = self.win.line;
        let orig_line = self.buf.doc.text().line(l).into_owned();
        let orig_col = self.win.col;
        let cur = graphemes::byte_of(&orig_line, self.win.col);
        // for the following tricks we don't want list mode
        let vc = self.str_cells(&orig_line[..cur], 0);
        let first = orig_line.len() - orig_line.trim_start_matches([' ', '\t']).len();
        // For Replace mode we need to fix the replace stack later, which is only possible when the cursor is in the indent.
        let mut start_col = cur as isize;
        // determine offset from first non-blank
        let mut new_cursor_col = cur as isize - first as isize;
        let mut insstart_less = first as isize;
        // If the cursor is in the indent, compute how many screen columns the cursor is to the left of the first non-blank.
        let mut vcol = vc as isize;
        if new_cursor_col < 0 {
            vcol = self.str_cells(&orig_line[..first], 0) as isize - vc as isize;
        }
        // can't fix replace stack
        if new_cursor_col > 0 {
            start_col = -1;
        }
        // Set the new indent.  The cursor will be put on the first non-blank.  (Virtual Replace mode does it as Insert mode.)
        let save = self.replacing.take_if(|r| *r == Replace::Virtual);
        match kind {
            Indent::Set(w) => self.set_indent(w),
            Indent::Inc | Indent::Dec => self.shift_line(kind == Indent::Dec),
        }
        self.replacing = self.replacing.or(save);
        let line = self.buf.doc.text().line(l).into_owned();
        let nf = line.len() - line.trim_start_matches([' ', '\t']).len();
        insstart_less -= nf as isize;
        // Try to put cursor on same character.
        if new_cursor_col >= 0 {
            // When changing the indent while the cursor is touching it, reset Insstart_col to 0.
            if new_cursor_col == 0 {
                insstart_less = isize::MAX;
            }
            new_cursor_col += nf as isize;
        } else {
            // Compute the screen column where the cursor should be.
            vcol = self.str_cells(&line[..nf], 0) as isize - vcol;
            let end_vcol = vcol.max(0) as usize;
            // Advance the cursor until we reach the right screen column.
            let (mut at, mut v) = (0, 0);
            for g in graphemes::iter(&line) {
                let next = v + self.str_cells(g, v);
                if next > end_vcol {
                    break;
                }
                v = next;
                at += g.len();
            }
            new_cursor_col = at as isize;
            // May need to insert spaces to be able to position the cursor on the right screen column.
            if v != end_vcol {
                let start = self.buf.doc.text().line_to_offset(l);
                self.edit_insert(start + at, &" ".repeat(end_vcol - v));
                new_cursor_col += (end_vcol - v) as isize;
            }
            // When changing the indent while the cursor is in it, reset Insstart_col to 0.
            insstart_less = isize::MAX;
        }
        let line = self.buf.doc.text().line(l).into_owned();
        let new_col = new_cursor_col.max(0) as usize;
        self.win.col = graphemes::col_of(&line, new_col);
        // May have to adjust the start of the insert.
        if let Some((il, ic)) = self.ins_start
            && il == l
            && ic != 0
        {
            let ib = graphemes::byte_of(&orig_line, ic) as isize;
            let nb = if ib <= insstart_less {
                0
            } else {
                (ib - insstart_less) as usize
            };
            self.set_ins_start(Some((il, graphemes::col_of(&line, nb))));
        }
        // For MODE_REPLACE state, may have to fix the replace stack, if it's possible.
        if self.replacing == Some(Replace::Normal) && start_col >= 0 {
            while start_col > new_col as isize {
                // remove a NUL from the replace stack
                self.replace_join(0);
                start_col -= 1;
            }
            while start_col < new_col as isize {
                self.replace_push_nul();
                start_col += 1;
            }
        }
        // For MODE_VREPLACE state, we also have to fix the replace stack.  In this case it is always possible because we backspace
        // over the whole line and then put it back again the way we wanted it.
        if virt {
            let new_line = line[..new_col].to_string();
            let start = self.buf.doc.text().line_to_offset(l);
            // Put back original line (`ml_replace` changes nothing when the indent was already right: the tick stays).
            if line != orig_line {
                self.edit_replace(start..start + line.len(), &orig_line);
            }
            self.win.col = orig_col;
            // Backspace from cursor to start of line
            while self.win.col > 0 {
                self.win.col -= 1;
                self.replace_do_bs();
            }
            // Insert new stuff into line again
            for c in new_line.chars() {
                self.replace_char(c);
            }
        }
    }
}
