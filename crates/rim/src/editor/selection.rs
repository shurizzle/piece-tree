//! `'selection'` (`p_sel`): how far a Visual area reaches. `inclusive` takes the char under the cursor, `exclusive` leaves it out
//! (`adjust_for_sel`, `unadjust_for_sel` of `normal.c`), `old` is vi's: the cursor may not be on the NUL past the end of the line.

// shortcut: the tag objects (`it`, `at`) and `getregion()` have no exclusive branch, the mouse only selects a word on a double click, see limitations.md; add them with a corpus
use super::{Editor, Mode, Pos, VKind, graphemes, options::Selection};

impl Editor {
    /// `VIsual_active && *p_sel != 'o'`: the cursor may be on the NUL past the end of the line.
    pub(super) fn visual_past(&self) -> bool {
        matches!(self.mode, Mode::Visual(_)) && self.buf.opts.selection != Selection::Old
    }

    pub(super) fn sel_exclusive(&self) -> bool {
        self.buf.opts.selection == Selection::Exclusive
    }

    /// `adjust_for_sel`: in exclusive Visual mode an inclusive motion that ended after the anchor goes one char on, so the area has the
    /// char it ended on; `VIsual_select_exclu_adj` remembers it.
    pub(super) fn adjust_for_sel(&mut self, inclusive: bool) {
        let cur = (self.win.line, self.win.col);
        if matches!(self.mode, Mode::Visual(_)) && inclusive && self.sel_exclusive() && cur.1 < self.line_chars(cur.0) && self.anchor < cur {
            self.win.col += 1;
            self.sel_adj = true;
        }
    }

    /// `unadjust_for_sel`: the end of the area goes back one char in exclusive mode (`VIsual` or the cursor, the later one); true when
    /// that backed up to the end of the previous line, whose line break is then in the area.
    pub(super) fn unadjust_for_sel(&mut self) -> bool {
        let cur = (self.win.line, self.win.col);
        if self.sel_exclusive() && self.anchor != cur {
            return if self.anchor < cur {
                let mut p = cur;
                let r = self.unadjust_for_sel_inner(&mut p);
                (self.win.line, self.win.col) = p;
                r
            } else {
                let mut p = self.anchor;
                let r = self.unadjust_for_sel_inner(&mut p);
                self.anchor = p;
                r
            };
        }
        false
    }

    /// `unadjust_for_sel_inner`.
    fn unadjust_for_sel_inner(&mut self, p: &mut Pos) -> bool {
        self.sel_adj = false;
        if p.1 > 0 {
            p.1 -= 1;
        } else if p.0 > 0 {
            p.0 -= 1;
            p.1 = self.line_chars(p.0);
            return true;
        }
        false
    }

    /// `getvcols`: the left and right virtual columns of the area between `p1` and `p2` (the cells of the two chars, `'selection'` exclusive
    /// leaves the cell of the later one out when it starts at or after the end of the earlier one).
    pub(super) fn getvcols(&self, p1: Pos, p2: Pos) -> (usize, usize) {
        let (tabs, w) = (self.buf.opts.tabs(), self.wrap_w());
        let cells = |p: Pos| {
            let (x, e) = graphemes::cell_range(&self.buf.doc.text().line(p.0), p.1, tabs, w);
            (x, e.saturating_sub(1))
        };
        let ((from1, to1), (from2, to2)) = if p1 < p2 { (cells(p1), cells(p2)) } else { (cells(p2), cells(p1)) };
        let right = if to2 > to1 {
            if self.sel_exclusive() && from2 > to1 { from2 - 1 } else { to2 }
        } else {
            to1
        };
        (from1.min(from2), right)
    }

    /// The size of the Visual area that 'showcmd' shows when no command is pending (`clear_showcmd`): `{lines}x{columns}` for a block, the
    /// lines for a linewise area or one over several lines, else the chars of the area (`chars-bytes` when they differ), at most 10 cells.
    pub(super) fn visual_size(&self) -> String {
        let Mode::Visual(kind) = self.mode else { return String::new() };
        let cur = (self.win.line, self.win.col);
        let (mut top, mut bot) = if self.anchor < cur { (self.anchor.0, cur.0) } else { (cur.0, self.anchor.0) };
        // Closed folds are in the area as a whole.
        if let Some((first, _)) = self.has_folding(top as i64 + 1) {
            top = first as usize - 1;
        }
        if let Some((_, last)) = self.has_folding(bot as i64 + 1) {
            bot = last as usize - 1;
        }
        let lines = bot - top + 1;
        let mut s = match kind {
            VKind::Block => {
                let (left, right) = self.getvcols(cur, self.anchor);
                format!("{lines}x{}", right - left + 1)
            }
            VKind::Line => lines.to_string(),
            VKind::Char if self.anchor.0 != cur.0 => lines.to_string(),
            VKind::Char => {
                let (a, b) = if self.anchor < cur { (self.anchor, cur) } else { (cur, self.anchor) };
                let (mut chars, mut bytes) = (0, 0);
                let mut p = a;
                while if self.sel_exclusive() { p < b } else { p <= b } {
                    if p.1 >= self.line_chars(p.0) {
                        // The end of the line.
                        (chars, bytes) = (chars + 1, bytes + 1);
                        break;
                    }
                    bytes += self.cluster_len(p);
                    chars += 1;
                    p.1 += 1;
                }
                if bytes == chars { chars.to_string() } else { format!("{chars}-{bytes}") }
            }
        };
        s.truncate(10);
        s
    }

    /// The kind of Visual mode is charwise (`VIsual_mode == 'v'`).
    pub(super) fn visual_is_char(&self) -> bool {
        self.mode == Mode::Visual(VKind::Char)
    }
}
