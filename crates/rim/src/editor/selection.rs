//! `'selection'` (`p_sel`): how far a Visual area reaches. `inclusive` takes the char under the cursor, `exclusive` leaves it out
//! (`adjust_for_sel`, `unadjust_for_sel` of `normal.c`), `old` is vi's: the cursor may not be on the NUL past the end of the line.

use super::{Editor, Mode, Pos, VKind, options::Selection};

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
        let lt = (self.anchor.0, self.anchor.1, self.anchor_add) < (cur.0, cur.1, self.win.coladd);
        if matches!(self.mode, Mode::Visual(_))
            && inclusive
            && self.sel_exclusive()
            && cur.1 < self.line_chars(cur.0)
            && lt
        {
            self.win.col += 1;
            self.sel_adj = true;
        }
    }

    /// `unadjust_for_sel`: the end of the area goes back one char in exclusive mode (`VIsual` or the cursor, the later one); true when
    /// that backed up to the end of the previous line, whose line break is then in the area.
    pub(super) fn unadjust_for_sel(&mut self) -> bool {
        let cur = (self.win.line, self.win.col);
        if self.sel_exclusive() && (self.anchor, self.anchor_add) != (cur, self.win.coladd) {
            return if (self.anchor.0, self.anchor.1, self.anchor_add)
                < (cur.0, cur.1, self.win.coladd)
            {
                let (mut p, mut a) = (cur, self.win.coladd);
                let r = self.unadjust_for_sel_inner(&mut p, &mut a);
                (self.win.line, self.win.col, self.win.coladd) = (p.0, p.1, a);
                r
            } else {
                let (mut p, mut a) = (self.anchor, self.anchor_add);
                let r = self.unadjust_for_sel_inner(&mut p, &mut a);
                (self.anchor, self.anchor_add) = (p, a);
                r
            };
        }
        false
    }

    /// `unadjust_for_sel_inner`.
    fn unadjust_for_sel_inner(&mut self, p: &mut Pos, add: &mut usize) -> bool {
        self.sel_adj = false;
        if *add > 0 {
            *add -= 1;
        } else if p.1 > 0 {
            p.1 -= 1;
            // `mark_mb_adjustpos` and `getvcol`: the last cell of the char the column lands on.
            if self.virtual_active() {
                let (_, w) = self.cell_of((p.0, p.1));
                *add = w.saturating_sub(1);
            }
        } else if p.0 > 0 {
            p.0 -= 1;
            p.1 = self.line_chars(p.0);
            return true;
        }
        false
    }

    /// `getvcols`: the left and right virtual columns of the area between `p1` and `p2` (the cells of the two chars, `'selection'` exclusive
    /// leaves the cell of the later one out when it starts at or after the end of the earlier one).
    pub(super) fn getvcols(&self, p1: (Pos, usize), p2: (Pos, usize)) -> (usize, usize) {
        let order = |a: (Pos, usize), b: (Pos, usize)| (a.0.0, a.0.1, a.1) < (b.0.0, b.0.1, b.1);
        let (a, b) = if order(p1, p2) { (p1, p2) } else { (p2, p1) };
        let cells = |(p, add): (Pos, usize)| {
            let (s, e, _) = self.vvcol(p.0, p.1, add);
            (s, e.saturating_sub(1))
        };
        let ((from1, to1), (from2, to2)) = (cells(a), cells(b));
        let right = if to2 > to1 {
            if self.sel_exclusive() && from2 > to1 {
                from2 - 1
            } else {
                to2
            }
        } else {
            to1
        };
        (from1.min(from2), right)
    }

    /// The size of the Visual area that 'showcmd' shows when no command is pending (`clear_showcmd`): `{lines}x{columns}` for a block, the
    /// lines for a linewise area or one over several lines, else the chars of the area (`chars-bytes` when they differ), at most 10 cells.
    pub(super) fn visual_size(&self) -> String {
        let Mode::Visual(kind) = self.mode else {
            return String::new();
        };
        let cur = (self.win.line, self.win.col);
        let (mut top, mut bot) = if self.anchor < cur {
            (self.anchor.0, cur.0)
        } else {
            (cur.0, self.anchor.0)
        };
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
                let (left, right) =
                    self.getvcols((cur, self.win.coladd), (self.anchor, self.anchor_add));
                format!("{lines}x{}", right - left + 1)
            }
            VKind::Line => lines.to_string(),
            VKind::Char if self.anchor.0 != cur.0 => lines.to_string(),
            VKind::Char => {
                let (a, b) = if self.anchor < cur {
                    (self.anchor, cur)
                } else {
                    (cur, self.anchor)
                };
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
                if bytes == chars {
                    chars.to_string()
                } else {
                    format!("{chars}-{bytes}")
                }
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
