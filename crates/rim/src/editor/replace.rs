//! Replace mode and Virtual Replace mode (`edit.c`, `change.c`): the replace stack, which remembers what each typed char took the
//! place of so that Backspace puts it back, and the Backspace of those modes (`ins_bs`, `replace_do_bs`).
//!
//! The stack holds bytes, as Neovim's does: an entry is a NUL followed by the bytes a char replaced (none when it was added). A
//! line break has two entries: the chars it replaced and the blanks after the cursor it deleted.

use super::{Editor, graphemes, render::str_width, wordclass::class};

/// What `R` (`Normal`) or `gR` (`Virtual`) types over: a char each, or as many cells as it takes.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(in crate::editor) enum Replace {
    Normal,
    Virtual,
}

/// What `ins_bs` deletes: one char, a word (`Ctrl+W`), back to the start of the line or the insert (`Ctrl+U`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum Bs {
    Char,
    Word,
    WordNotSpace,
    Line,
}

impl Editor {
    /// `replace_push`: the bytes a char replaced go on the stack, `replace_offset` entries below its top.
    pub(super) fn replace_push(&mut self, bytes: &[u8]) {
        if self.rstack.len() < self.replace_offset {
            // nothing to do
            return;
        }
        let at = self.rstack.len() - self.replace_offset;
        self.rstack.splice(at..at, bytes.iter().copied());
    }

    /// `replace_push_nul`: a NUL separates the entries of the stack.
    pub(super) fn replace_push_nul(&mut self) {
        self.replace_push(&[0]);
    }

    /// `replace_pop_if_nul`: the byte on top of the stack (-1 when it is empty), popped when it is a NUL.
    fn replace_pop_if_nul(&mut self) -> i32 {
        match self.rstack.last() {
            None => -1,
            Some(0) => {
                self.rstack.pop();
                0
            }
            Some(&b) => i32::from(b),
        }
    }

    /// `replace_join`: the `off`'th NUL from the top goes: its entry joins the one below it.
    pub(super) fn replace_join(&mut self, mut off: usize) {
        for i in (0..self.rstack.len()).rev() {
            if self.rstack[i] == 0 {
                if off == 0 {
                    self.rstack.remove(i);
                    return;
                }
                off -= 1;
            }
        }
    }

    /// `replace_pop_ins`: the bytes of the top entry go back before the cursor, which ends on the first of them.
    pub(super) fn replace_pop_ins(&mut self) {
        while self.replace_pop_if_nul() > 0 {
            self.mb_replace_pop_ins();
            self.dec_cursor();
        }
    }

    /// `mb_replace_pop_ins`: the char on top of the stack (with its composing chars) is inserted at the cursor, which goes after it.
    /// The top is not a NUL.
    fn mb_replace_pop_ins(&mut self) {
        let start = self
            .rstack
            .iter()
            .rposition(|&b| b == 0)
            .map_or(0, |i| i + 1);
        let tail = String::from_utf8_lossy(&self.rstack[start..]).into_owned();
        let last = graphemes::iter(&tail).next_back().unwrap_or("").to_string();
        let len = last.len().max(1).min(self.rstack.len() - start);
        self.rstack.truncate(self.rstack.len() - len);
        let off = self.offset();
        self.edit_insert(off, &last);
        (self.win.line, self.win.col) = self.pos_of(off + last.len());
    }

    /// `dec_cursor` in a line: the cursor goes back one char.
    fn dec_cursor(&mut self) {
        self.move_left();
    }

    /// `del_char_after_col`: the char under the cursor goes.
    fn del_char(&mut self) {
        let off = self.offset();
        let len = self.cluster_len((self.win.line, self.win.col));
        if len > 0 {
            self.edit_delete(off..off + len);
        }
        let n = self.line_chars(self.win.line);
        self.win.col = self.win.col.min(n);
    }

    /// `replace_do_bs`: one char Backspace goes back over (the cursor is on it): what it replaced is put back, or it goes when it
    /// was added, or it stays when it was there before the insert. In Virtual Replace mode the spaces the char that comes back
    /// does not need are deleted, the text after it keeps its place.
    pub(super) fn replace_do_bs(&mut self) {
        let virt = self.replacing == Some(Replace::Virtual);
        let cc = self.replace_pop_if_nul();
        if cc > 0 {
            let (mut start_vcol, mut orig_vcols, mut orig_len) = (0, 0, 0);
            if virt {
                // Get the number of screen cells used by the character we are going to delete.
                (start_vcol, orig_vcols) = self.vreplace_cells();
            }
            self.del_char();
            if virt {
                orig_len = self.buf.doc.text().line(self.win.line).len()
                    - self.line_byte(self.win.line, self.win.col);
            }
            self.replace_pop_ins();
            if virt {
                // Get the number of screen cells used by the inserted characters
                let after = self.buf.doc.text().line(self.win.line).len()
                    - self.line_byte(self.win.line, self.win.col);
                let ins_len = after - orig_len;
                let line = self.buf.doc.text().line(self.win.line).into_owned();
                let at = graphemes::byte_of(&line, self.win.col);
                let vcol = self.str_cells(&line[at..at + ins_len], start_vcol);
                // Delete spaces that were inserted after the cursor to keep the text aligned.
                let save = self.win.col;
                self.win.col = graphemes::col_of(&line, at + ins_len);
                let mut cols = orig_vcols;
                while vcol > cols && self.gchar_cursor() == Some(' ') {
                    self.del_char();
                    cols += 1;
                }
                self.win.col = save;
            }
        } else if cc == 0 {
            self.del_char();
        }
    }

    /// The first cell of the char under the cursor and how many it takes ('list' off, as `win_chartabsize`).
    fn vreplace_cells(&self) -> (usize, usize) {
        let line = self.buf.doc.text().line(self.win.line).into_owned();
        let at = graphemes::byte_of(&line, self.win.col);
        let start = self.str_cells(&line[..at], 0);
        let end = line[at..].chars().next().map_or(start, |c| {
            self.str_cells(&line[at..at + c.len_utf8()], start) + start
        });
        (start, end - start)
    }

    /// The cells `s` takes from the cell `vcol` on, Tabs as 'tabstop' says ('list' off).
    pub(super) fn str_cells(&self, s: &str, vcol: usize) -> usize {
        let tabs = self.buf.opts.tabs_plain();
        let mut v = vcol;
        for g in graphemes::iter(s) {
            v += if g == "\t" { tabs.pad(v) } else { str_width(g) };
        }
        v - vcol
    }

    /// `ins_char_bytes` in Replace mode: `c` takes the place of the char under the cursor (with its composing chars), in Virtual
    /// Replace mode of the chars in the cells it takes (none for a Tab that ends where it does, spaces fill a gap); what it replaced
    /// goes on the stack.
    pub(super) fn replace_char(&mut self, c: char) {
        let mut buf = [0; 4];
        self.replace_cluster(c.encode_utf8(&mut buf));
    }

    /// `ins_char_bytes` in Replace mode for a whole char with its composing chars (`ins_bytes_len` takes them together).
    pub(super) fn replace_cluster(&mut self, s: &str) {
        let c = s.chars().next().unwrap_or('\0');
        // `ins_char_bytes`: break a Tab or add spaces when the cursor is past the text in virtual space.
        self.ins_prepare_virtual();
        let line = self.buf.doc.text().line(self.win.line).into_owned();
        let col = graphemes::byte_of(&line, self.win.col);
        let (mut oldlen, mut fill) = (0, 0);
        if self.replacing == Some(Replace::Virtual) {
            // In virtual replace mode each character may replace one or more characters (zero if it's a TAB).  Count the number of
            // bytes to be deleted to make room for the new character, counting screen cells.  May result in adding spaces to fill a
            // gap.  ('list' is off for it.)
            let mut vcol = self.str_cells(&line[..col], 0);
            let new_vcol = vcol + self.str_cells(s, vcol);
            let rest = &line[col..];
            for g in graphemes::iter(rest) {
                if vcol >= new_vcol {
                    break;
                }
                vcol += self.str_cells(g, vcol);
                // Don't need to remove a TAB that takes us to the right position.
                if vcol > new_vcol && g == "\t" {
                    break;
                }
                oldlen += g.len();
                // Deleted a bit too much, insert spaces.
                if vcol > new_vcol {
                    fill += vcol - new_vcol;
                }
            }
        } else {
            oldlen = graphemes::iter(&line[col..]).next().map_or(0, str::len);
        }
        // Push the replaced bytes onto the replace stack, so that they can be put back when BS is used.
        self.replace_push_nul();
        self.replace_push(&line.as_bytes()[col..col + oldlen]);
        let off = self.offset();
        let new = format!("{s}{}", " ".repeat(fill));
        self.edit_replace(off..off + oldlen, &new);
        (self.win.line, self.win.col) = self.pos_of(off + s.len());
        self.win.coladd = 0;
        self.win.want_set = true;
        self.showmatch(c, off);
    }

    /// `open_line` in Virtual Replace mode: a line break replaces the rest of the line (it goes on the stack) and goes on replacing the
    /// next line, whose start the indent is typed over; below the lines there were when it started a line is added.
    pub(super) fn vreplace_newline(&mut self) {
        // (The indent of the line up to the cursor, made again as 'expandtab' says, with 'autoindent'; before an indent nothing was
        // typed after goes.)
        let line = self.buf.doc.text().line(self.win.line).into_owned();
        let at = graphemes::byte_of(&line, self.win.col);
        let ai = self.buf.opts.autoindent;
        let do_comments = self.has_format_option('r');
        let second = self.old_indent.take().unwrap_or(0);
        let did_ai = self.auto_indent.is_some();
        let (newindent, do_si, no_si) = self.open_line_indent(
            self.win.line,
            &line[..at],
            true,
            do_comments,
            None,
            did_ai,
            second,
            false,
        );
        self.clear_auto_indent();
        let l = self.win.line;
        let line = self.buf.doc.text().line(l).into_owned();
        let at = graphemes::byte_of(&line, self.win.col);
        let cino = self.cino();
        let line_white = self.linewhite(l as i64);
        let do_cindent = self.cindent_on() && self.in_cinkeys(0x101, b' ', line_white, &cino);
        let after_code = self.buf.opts.cindent && do_cindent;
        let (prefix, leader_len, indent_len) = self.comment_prefix(
            l,
            &line[..at],
            at,
            newindent,
            do_comments,
            false,
            true,
            after_code,
        );
        let saved_pi = self.copyindent_pi(indent_len);
        // a NL replaces the rest of the line, and starts replacing the next line, so push all of the characters left on the line onto
        // the replace stack.  Call twice because BS over NL expects it.
        self.replace_push_nul();
        self.replace_push_nul();
        self.replace_push(&line.as_bytes()[at..]);
        let start = self.buf.doc.text().line_to_offset(l);
        self.edit_delete(start + at..start + line.len());
        if l + 1 >= self.orig_line_count {
            self.marks_split = true;
            self.edit_insert(start + at, "\n");
            self.marks_split = false;
        } else if self
            .ins_start
            .is_none_or(|(il, _)| l + 1 >= il + self.vr_lines_changed)
        {
            // In case we NL to a new line, BS to the previous one, and NL again, we don't want to save the new line for undo twice.
            self.u_save_lines(l + 1, l + 1);
            self.vr_lines_changed += 1;
        }
        (self.win.line, self.win.col) = (l + 1, 0);
        self.win.want_set = true;
        // `open_line` starts the next line with just the prefix while cindent picks its indent, then restores the line that was
        // there and types the prefix over it, pushing the old stuff onto the replace stack.
        let start = self.buf.doc.text().line_to_offset(l + 1);
        let old_next = self.buf.doc.text().line(l + 1).into_owned();
        self.edit_replace(start..start + old_next.len(), &prefix);
        self.win.col = graphemes::count(&prefix);
        // `open_line`: `did_ai` with 'autoindent', whatever the indent, and with a comment leader; `fixthisline` sets it too.
        self.auto_indent = (ai || do_si || leader_len > 0).then_some(self.win.line);
        if no_si {
            self.si.did = false;
        }
        if do_cindent {
            let saved = self.replacing.take();
            self.do_c_expr_indent();
            self.replacing = saved;
        }
        self.buf.opts.preserveindent = saved_pi;
        let prefix = self.buf.doc.text().line(l + 1).into_owned();
        self.edit_replace(start..start + prefix.len(), &old_next);
        self.win.col = 0;
        for c in prefix.chars() {
            self.replace_char(c);
        }
        self.u_clearline();
    }

    /// `gchar_cursor`: the char under the cursor, none at the end of the line.
    pub(super) fn gchar_cursor(&self) -> Option<char> {
        let line = self.buf.doc.text().line(self.win.line);
        line[graphemes::byte_of(&line, self.win.col)..]
            .chars()
            .next()
    }

    /// `ins_bs` in Replace and Virtual Replace mode: what Backspace (`Char`), `Ctrl+W` (`Word`) and `Ctrl+U` (`Line`) go back over
    /// gets back what it replaced. The tests of `ins_bs_denied` were made.
    pub(super) fn replace_bs(&mut self, mut mode: Bs) {
        let virt = self.replacing == Some(Replace::Virtual);
        let in_indent = self.inindent();
        if self.win.col == 0 {
            // Delete newline!
            let lnum = self.ins_start.map_or(self.win.line, |p| p.0);
            if self.win.line == lnum && self.win.line > 0 {
                self.u_save_lines(self.win.line - 1, self.win.line);
                let above = self.win.line - 1;
                self.set_ins_start(Some((above, self.line_chars(above))));
            }
            // cc < 0: NL was inserted, delete it; cc >= 0: NL was replaced, put original characters back
            let mut cc = self.replace_pop_if_nul();
            // In replace mode, in the line we started replacing, we only move the cursor.
            if self.win.line <= lnum {
                self.move_left();
            } else {
                if !virt || self.win.line >= self.orig_line_count {
                    // join with the line above
                    let at_end = self.gchar_cursor().is_none();
                    let end = self.offset();
                    self.move_left();
                    let start = self.offset();
                    self.edit_delete(start..end);
                    if at_end && self.gchar_cursor().is_some() {
                        self.win.col += 1;
                    }
                } else {
                    self.move_left();
                }
                // put back the text that was replaced by the NL: first the blanks deleted after the cursor, then what it replaced
                while cc > 0 {
                    let save = self.win.col;
                    self.mb_replace_pop_ins();
                    self.win.col = save;
                    cc = self.replace_pop_if_nul();
                }
                self.replace_pop_ins();
            }
            self.auto_indent = None;
        } else {
            let mut mincol = 0;
            // keep indent
            if mode == Bs::Line && (self.buf.opts.autoindent || self.cindent_on()) {
                let first = self.first_non_blank(self.win.line);
                if first < self.win.col {
                    mincol = first;
                }
            }
            let o = &self.buf.opts;
            let line = self.buf.doc.text().line(self.win.line).into_owned();
            let cursor = graphemes::byte_of(&line, self.win.col);
            let prev = line.as_bytes()[cursor - 1];
            let sts = o.sts_value() != 0 || !o.vsts_array.is_empty();
            if mode == Bs::Char
                && ((o.smarttab && in_indent)
                    || (sts
                        && (prev == b'\t'
                            || (prev == b' ' && (!self.inserted_space || self.arrow_used)))))
            {
                self.ins_bs_stops();
            } else {
                // Delete up to starting point, start of line or previous word.
                let kw = self.buf.opts.kw;
                let mut cclass = self.gchar_cursor().map_or(0, |c| class(c, &kw));
                let iswordc = |c: char| class(c, &kw) >= 2;
                let mut temp = false;
                let orig = self.insstart_orig();
                loop {
                    self.dec_cursor();
                    let cc = self.gchar_cursor().unwrap_or('\0');
                    let prev_cclass = cclass;
                    cclass = class(cc, &kw);
                    let space = matches!(cc, ' ' | '\t' | '\n' | '\x0b' | '\x0c' | '\r');
                    if mode == Bs::Word && !space {
                        // start of word?
                        mode = Bs::WordNotSpace;
                        temp = iswordc(cc);
                    } else if mode == Bs::WordNotSpace
                        && (space || iswordc(cc) != temp || prev_cclass != cclass)
                    {
                        // end of word?
                        self.win.col += 1;
                        break;
                    }
                    self.replace_do_bs();
                    // Just a single backspace?:
                    if mode == Bs::Char {
                        break;
                    }
                    let at_orig = orig.is_some_and(|p| {
                        p == (self.win.line, self.line_byte(self.win.line, self.win.col))
                    });
                    if !(self.win.col > mincol && (self.buf.opts.can_bs("nostop") || !at_orig)) {
                        break;
                    }
                }
            }
        }
        if self.win.col <= 1 {
            self.auto_indent = None;
        }
        // If deleted before the insertion point, adjust it
        self.ins_bs_lower_orig();
        self.win.want_set = true;
    }
}
