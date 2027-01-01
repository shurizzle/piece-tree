//! `move.c` of Neovim: where the top line of a window is, and where the cursor is in it (`w_wrow`, `w_wcol`).
//!
//! Line numbers here are Neovim's (from 1), as the C code is followed line by line; `Window.top` and `Window.line` are
//! from 0. `Window.top_sub` is `w_skipcol` counted in rows (`w_skipcol` is a multiple of the text width without
//! `'smoothscroll'`, which rim does not have).

use piece_tree::Text;

use super::windows::Rect;
use super::{Editor, graphemes};

/// The height of a line above the first one or below the last one (`MAXCOL` in Neovim, which is no number of rows: it is only compared).
const MAXCOL: isize = isize::MAX;

/// `lineoff_T` (no filler lines: there is no diff mode).
#[derive(Clone, Copy)]
struct LineOff {
    lnum: isize,
    /// The filler lines (virtual lines) of `lnum` that were stepped over, counted from the one next to the line.
    fill: isize,
    height: isize,
}

/// `w_valid` flags: what of the cursor row and column, the top line and the bottom line the window knows is right.
pub(super) const VALID_WROW: u8 = 1;
pub(super) const VALID_WCOL: u8 = 2;
pub(super) const VALID_VIRTCOL: u8 = 4;
pub(super) const VALID_CHEIGHT: u8 = 8;
pub(super) const VALID_CROW: u8 = 16;
pub(super) const VALID_TOPLINE: u8 = 32;
pub(super) const VALID_BOTLINE: u8 = 64;
pub(super) const VALID_BOTLINE_AP: u8 = 128;

/// What a window keeps between calls of `move.c`: the `w_valid` flags, the cursor and view they were last checked against
/// (`w_valid_cursor`, `w_valid_skipcol`, `w_valid_leftcol`), and the values the flags say are right (`w_botline`, `w_empty_rows`,
/// `w_cline_row`). A value whose flag is set is used as it is, even when the window shows something else now: Neovim does the same
/// until a redraw works it out again.
///
/// shortcut: any change of the text clears every flag, Neovim clears only some of them for an edit in or above the cursor line
/// (`changed_cline_bef_curs`, `changed_line_abv_curs_win`); upgrade with an edit corpus.
#[derive(Clone)]
pub(super) struct View {
    pub valid: u8,
    cursor: (usize, usize, usize),
    /// `w_topline_cursor_lnum`: the cursor line `VALID_TOPLINE` was set for; the flag is only right while the cursor stays in it.
    topline_cursor: usize,
    skip: isize,
    left: usize,
    text: Option<Text>,
    pub botline: isize,
    pub empty_rows: isize,
    /// `w_filler_rows`: the rows left empty under the last line that the filler lines of the line below the window take.
    pub filler_rows: isize,
    pub cline_row: isize,
    /// `w_cline_height`: the rows of the cursor line when it was last worked out (a top line is cut by `w_skipcol`).
    pub cline_height: isize,
    /// `w_virtcol`: the virtual column of the cursor, right while `VALID_VIRTCOL` is set (what `coladvance` and `curs_columns` left).
    pub virtcol: usize,
    /// `w_lines` of the last frame: for each line drawn the first and last buffer line it stands for and its rows (`wl_lnum`,
    /// `wl_lastlnum`, `wl_size`); the text it was made for is `wl_text` (`w_lines_valid` is 0 when there is none).
    pub wl: Vec<(isize, isize, isize)>,
    wl_text: Option<Text>,
    /// The place of the change log of the buffer `w_lines` was made at.
    wl_log: usize,
}

/// `win_alloc` and `win_init_empty`: a window not drawn yet has its bottom line at 2.
impl Default for View {
    fn default() -> Self {
        Self {
            valid: 0,
            cursor: (0, 0, 0),
            topline_cursor: 0,
            skip: 0,
            left: 0,
            text: None,
            botline: 2,
            empty_rows: 0,
            filler_rows: 0,
            cline_row: 0,
            cline_height: 0,
            virtcol: 0,
            wl: Vec::new(),
            wl_text: None,
            wl_log: 0,
        }
    }
}

/// What `insert_check` keeps between the keys of an insert: `s->old_topline` and `s->old_topfill` (none before the first key, as
/// `insert_enter` makes `old_topfill` -1), `s->did_backspace` (the last key was one of `ins_bs`) and `b_mod_set` (the buffer changed
/// since the last redraw).
#[derive(Default)]
pub(super) struct InsView {
    pub old_top: Option<(usize, i64)>,
    pub did_bs: bool,
    pub mod_set: bool,
}

impl Editor {
    /// `get_sidescrolloff_value`.
    pub(super) fn siso_value(&self) -> isize {
        if self.showing_match {
            0
        } else {
            self.win
                .opts
                .sidescrolloff
                .unwrap_or(self.global_opts.sidescrolloff) as isize
        }
    }

    /// `scrolljump_value`: `'scrolljump'`, or a percentage of the window height when it is negative.
    fn scrolljump_value(&self) -> isize {
        let sj = self.global_opts.scrolljump;
        if sj >= 0 {
            sj
        } else {
            self.view_height() * -sj / 100
        }
    }

    /// `get_scrolloff_value`: the local `'scrolloff'`, else the global one; not cut to half the window as `scrolloff()` does.
    pub(super) fn so_value(&self) -> isize {
        if self.showing_match {
            0
        } else {
            self.win
                .opts
                .scrolloff
                .unwrap_or(self.global_opts.scrolloff) as isize
        }
    }

    /// `use_scrolloffpad`: 'scrolloffpad' (a flag: above 0 is on) adds to 'scrolloff' in the automatic scrolling for the cursor.
    fn use_scrolloffpad(&self) -> bool {
        self.so_value() > 0
            && self
                .win
                .opts
                .scrolloffpad
                .unwrap_or(self.global_opts.scrolloffpad)
                > 0
    }

    /// `scrolloffpad_eof_pressure`: there are fewer lines of the buffer below `lnum` than the `so` lines of context asked for.
    fn scrolloffpad_eof_pressure(&self, lnum: isize, so: isize) -> bool {
        self.use_scrolloffpad() && so > 0 && lnum > self.nlines() - so
    }

    pub(super) fn nlines(&self) -> isize {
        self.line_count() as isize
    }

    pub(super) fn view_height(&self) -> isize {
        self.win.rows as isize
    }

    /// The screen rows `w_skipcol` skips (`adjust_plines_for_skipcol`).
    pub(super) fn skip_rows(&self) -> usize {
        let (skip, w) = (self.win.top_sub, self.win.text_w);
        if skip == 0 || !self.win.opts.wrap || w == 0 || w == usize::MAX {
            0
        } else if skip >= w as isize {
            ((skip - w as isize) / self.widths().1) as usize + 1
        } else {
            // A skipped part shorter than the first row (the number column grew) hides no row.
            0
        }
    }

    /// `skipcol_from_plines`: the columns that skip `rows` screen rows.
    pub(super) fn skipcol_from_plines(&self, rows: usize) -> isize {
        if rows == 0 {
            0
        } else {
            self.win.text_w as isize + self.widths().1 * (rows as isize - 1)
        }
    }

    /// `w_skipcol` of the window: `top_sub`, the columns of the top line that are skipped.
    pub(super) fn skipcol(&self) -> isize {
        if self.win.opts.wrap {
            self.win.top_sub
        } else {
            0
        }
    }

    /// `plines_win_nofill(wp, lnum, true)` and `plines_win_full(.., limit_winheight = true)`: the rows of line `lnum`,
    /// at most the height of the window.
    pub(super) fn plines(&self, lnum: isize) -> isize {
        // Folded lines are handled just like an empty line.
        if self.line_folded(lnum as i64) {
            return 1;
        }
        self.height_to(lnum as usize - 1, self.win.rows) as isize
    }

    /// `plines_win_full(.., limit_winheight = true)` with the filler lines: what `w_cline_height` holds.
    fn plines_cur(&self, lnum: isize) -> isize {
        self.plines(lnum) + self.fill_rows(lnum)
    }

    /// `win_get_fill`: the virtual lines and the filler lines of diff mode above line `lnum` (from 1).
    pub(super) fn win_fill(&self, lnum: isize) -> isize {
        let virt = if lnum >= 1 {
            self.virt_fill_count(lnum as usize - 1) as isize
        } else {
            0
        };
        virt + self.diff_check_fill(lnum as i64) as isize
    }

    /// The virtual lines drawn above line `lnum` (from 1) that count in its height: all of them, but the ones of the top line that were
    /// scrolled off (`w_topfill`).
    pub(super) fn fill_rows(&self, lnum: isize) -> isize {
        // `plines_win_full`: the top line counts `w_topfill`, without asking the diffs.
        if lnum == self.win.top as isize + 1 {
            self.win.topfill as isize
        } else {
            self.win_fill(lnum)
        }
    }

    /// `plines_correct_topline(wp, lnum, .., limit_winheight = true)`: the rows `lnum` takes, less those scrolled off
    /// the top when it is the top line.
    /// `plines_correct_topline` with the last line of the fold and whether `lnum` is folded (`nextp`, `foldedp`).
    fn plines_correct_topline_fold(&self, lnum: isize) -> (isize, isize, bool) {
        let top = lnum == self.win.top as isize + 1;
        let sub = if top { self.skip_rows() } else { 0 };
        if let Some((_, last)) = self.has_folding(lnum as i64) {
            return (
                (1 - sub as isize).min(self.view_height()),
                last as isize,
                true,
            );
        }
        let n = self.height_to(lnum as usize - 1, self.win.rows + sub) as isize - sub as isize
            + self.fill_rows(lnum);
        (n.min(self.view_height()), lnum, false)
    }

    /// `topline_back`: one line above `lp`.
    fn topline_back(&self, lp: &mut LineOff) {
        if lp.fill < self.win_fill(lp.lnum) {
            // Add a filler line.
            lp.fill += 1;
            lp.height = 1;
            return;
        }
        lp.lnum -= 1;
        lp.fill = 0;
        if lp.lnum < 1 {
            lp.height = MAXCOL;
        } else if let Some((first, _)) = self.has_folding(lp.lnum as i64) {
            // Add a closed fold unless concealed.
            (lp.lnum, lp.height) = (
                first as isize,
                isize::from(!self.decor_conceal_line(first as usize - 1, false)),
            );
        } else {
            lp.height = self.plines(lp.lnum);
        }
    }

    /// `topline_back_winheight(wp, lp, false)`: the height of the line is not cut to the height of the window.
    fn topline_back_full(&self, lp: &mut LineOff) {
        if lp.fill < self.win_fill(lp.lnum) {
            lp.fill += 1;
            lp.height = 1;
            return;
        }
        lp.lnum -= 1;
        lp.fill = 0;
        if lp.lnum < 1 {
            lp.height = MAXCOL;
        } else if let Some((first, _)) = self.has_folding(lp.lnum as i64) {
            (lp.lnum, lp.height) = (
                first as isize,
                isize::from(!self.decor_conceal_line(first as usize - 1, false)),
            );
        } else {
            lp.height = self.height_to(lp.lnum as usize - 1, usize::MAX) as isize;
        }
    }

    /// `botline_forw`: one line below `lp`.
    fn botline_forw(&self, lp: &mut LineOff) {
        if lp.fill < self.win_fill(lp.lnum + 1) {
            // Add a filler line.
            lp.fill += 1;
            lp.height = 1;
            return;
        }
        lp.lnum += 1;
        lp.fill = 0;
        if lp.lnum > self.nlines() {
            lp.height = MAXCOL;
        } else if let Some((_, last)) = self.has_folding(lp.lnum as i64) {
            // Add a closed fold unless concealed.
            (lp.lnum, lp.height) = (
                last as isize,
                isize::from(!self.decor_conceal_line(last as usize - 1, false)),
            );
        } else {
            lp.height = self.plines(lp.lnum);
        }
    }

    /// `set_topline_valid`: the view is right for the cursor line as it is now; a cursor check that comes later keeps it.
    pub(super) fn set_topline_valid(&mut self) {
        self.win.view.topline_cursor = self.win.line;
        self.win.view.valid |= VALID_TOPLINE;
    }

    /// `check_cursor_moved`: the flags that the cursor line, column or the skipped part of the top line has outdated are cleared.
    pub(super) fn check_cursor_moved(&mut self) {
        let cur = (self.win.line, self.win.col, self.win.coladd);
        let (skip, left) = (self.win.top_sub, self.win.left);
        // A line a mark conceals is shown while the cursor is in it: the rows change when the cursor goes in or out.
        let toggled = cur.0 != self.win.view.cursor.0
            && self.win.opts.conceallevel >= 2
            && !self.conceal_cursor_line()
            && (self.decor_conceal_line(cur.0, true)
                || self.decor_conceal_line(self.win.view.cursor.0, true));
        // `conceal_reveal_changed` of the line left and the line entered: extmark-conceal changes their heights.
        let revealed = !toggled
            && cur.0 != self.win.view.cursor.0
            && self
                .win
                .view
                .text
                .as_ref()
                .is_some_and(|t| t.ptr_eq(self.buf.doc.text()))
            && !self.conceal_cursor_line()
            && self.has_extconceal();
        if revealed {
            let old = self.win.view.cursor.0;
            for l in [old, cur.0] {
                self.conceal_reveal_changed(l, cur.0);
            }
        }
        let text = self.buf.doc.text();
        let v = &mut self.win.view;
        if !v.text.as_ref().is_some_and(|t| t.ptr_eq(text)) {
            (v.valid, v.text, v.cursor, v.skip, v.left) = (0, Some(text.clone()), cur, skip, left);
            return;
        }
        if cur.0 != v.cursor.0 {
            v.valid &= !(VALID_WROW | VALID_WCOL | VALID_VIRTCOL | VALID_CHEIGHT | VALID_CROW);
            if toggled {
                v.valid &= !(VALID_BOTLINE | VALID_BOTLINE_AP);
                // `redraw_later(wp, UPD_NOT_VALID)`: `w_lines_valid` is 0.
                v.wl.clear();
            }
            (v.cursor, v.left, v.skip) = (cur, left, skip);
        } else if skip != v.skip {
            v.valid &= !(VALID_WROW
                | VALID_WCOL
                | VALID_VIRTCOL
                | VALID_CHEIGHT
                | VALID_CROW
                | VALID_BOTLINE
                | VALID_BOTLINE_AP);
            (v.cursor, v.left, v.skip) = (cur, left, skip);
        } else if cur.1 != v.cursor.1 || cur.2 != v.cursor.2 || left != v.left {
            v.valid &= !(VALID_WROW | VALID_WCOL | VALID_VIRTCOL);
            (v.cursor.1, v.cursor.2, v.left) = (cur.1, cur.2, left);
        }
    }

    /// `conceal_reveal_changed(wp, l, l)` under `has_extconceal`: `changed_lines_invalidate_win(wp, l, 0, l + 1, 0)` (the cursor is
    /// on line `cur`) and `changed_topline_skipcol`.
    fn conceal_reveal_changed(&mut self, l: usize, cur: usize) {
        let v = &mut self.win.view;
        let lnum = l as isize + 1;
        let i = v.wl.iter().position(|e| e.0 <= lnum && lnum <= e.1);
        if cur + 1 > lnum as usize || i.is_some_and(|i| cur as isize + 1 > v.wl[i].0) {
            // `changed_line_abv_curs_win`.
            v.valid &= !(VALID_WROW
                | VALID_WCOL
                | VALID_VIRTCOL
                | VALID_CROW
                | VALID_CHEIGHT
                | VALID_TOPLINE);
        } else if cur == l {
            self.changed_cline_bef_curs();
        }
        let v = &mut self.win.view;
        if v.botline >= lnum {
            v.valid &= !VALID_BOTLINE;
        }
        // The entries of the line are not valid any more (`wl_valid`); the one at index zero is compared with the top line.
        v.wl.retain(|e| !(e.0 <= lnum && lnum <= e.1));
        let top = self.win.top as isize + 1;
        if self.skipcol() > 0
            && top == lnum
            && self.linetabsize_disp(l) as isize
                + isize::from(self.win.opts.list && self.buf.opts.tabs().eol)
                <= self.skipcol()
                    + self.sms_marker_overlap(self.gutter() as isize - self.col_off2())
        {
            self.win.top_sub = 0;
        }
    }

    /// `validate_virtcol`: the virtual column of the cursor; one that is flagged valid is used as it is.
    pub(super) fn validate_virtcol(&mut self) -> usize {
        self.check_cursor_moved();
        if self.win.view.valid & VALID_VIRTCOL == 0 {
            let v = self.cursor_vcols().2;
            self.win.view.virtcol = v;
            self.win.view.valid |= VALID_VIRTCOL;
        }
        self.win.view.virtcol
    }

    /// `coladvance`: `w_virtcol` is the column asked for, and valid, unless the cursor is on a Tab (left as it was) or the line is too
    /// short to have it (not valid). A command that ends with the cursor where `check_cursor_moved` last saw it keeps that column.
    pub(super) fn coladvance_cached(&mut self, line: usize, col: usize, wcol: usize) {
        self.check_cursor_moved();
        if self.virtual_active() {
            // `coladvance` with `getvpos` that succeeded at the column it asked for (wrapping can clip the request).
            if wcol == usize::MAX || self.char_at((line, col)) == '\t' {
                self.win.view.valid &= !VALID_VIRTCOL;
            } else {
                self.win.view.virtcol = wcol;
                self.win.view.valid |= VALID_VIRTCOL;
            }
            return;
        }
        // `coladvance` fails (`col < wcol`) when the line ends before the column or the char it landed on starts before it (a wide char,
        // a char with inline virtual text before it).
        if wcol >= self.linetabsize(line) || self.vcols_at((line, col)).0 < wcol {
            self.win.view.valid &= !VALID_VIRTCOL;
        } else if self.char_at((line, col)) != '\t' {
            self.win.view.virtcol = wcol;
            self.win.view.valid |= VALID_VIRTCOL;
        }
    }

    pub(super) fn clear_valid(&mut self, bits: u8) {
        self.win.view.valid &= !bits;
    }

    /// `comp_botline`: the line just below the window and the rows left empty under the last line shown (`w_botline`,
    /// `w_empty_rows`).
    pub(super) fn comp_botline(&mut self) {
        // If `w_cline_row` is valid the count starts there, else at the top line.
        self.check_cursor_moved();
        let (nl, h, cur) = (
            self.nlines(),
            self.view_height(),
            self.win.line as isize + 1,
        );
        // (The rows above a concealed cursor line leave out the line before it, so the count starts at the top then: Neovim sets `w_botline`
        // when it draws the window.)
        let from_cursor = self.win.view.valid & VALID_CROW != 0
            && !self.decor_conceal_line(cur as usize - 1, false);
        let (mut lnum, mut done) = if from_cursor {
            (cur, self.win.view.cline_row)
        } else {
            (self.win.top as isize + 1, 0)
        };
        while lnum <= nl {
            let (n, last, _) = self.plines_correct_topline_fold(lnum);
            if lnum <= cur && last >= cur {
                self.win.view.cline_row = done;
                self.win.view.cline_height = n;
                self.win.view.valid |= VALID_CROW | VALID_CHEIGHT;
            }
            if done + n > h {
                break;
            }
            done += n;
            lnum = last + 1;
        }
        // `w_botline` is the line just below the window.
        let v = &mut self.win.view;
        v.botline = lnum;
        v.valid |= VALID_BOTLINE | VALID_BOTLINE_AP;
        // `set_empty_rows`
        (v.empty_rows, v.filler_rows) = (0, 0);
        self.set_empty_rows(done);
    }

    /// `set_empty_rows`: the rows under the last line the window shows, and the ones of them the filler lines of the line below it take.
    pub(super) fn set_empty_rows(&mut self, used: isize) {
        let h = self.view_height();
        let (mut empty, mut filler) = (0, 0);
        if used != 0 {
            empty = h - used;
            if self.win.view.botline <= self.nlines() {
                filler = self.win_fill(self.win.view.botline);
                if empty > filler {
                    empty -= filler;
                } else {
                    filler = empty;
                    empty = 0;
                }
            }
        }
        (self.win.view.empty_rows, self.win.view.filler_rows) = (empty, filler);
    }

    /// `check_topfill`: not more filler lines than the window has room for (`down`: scroll down when they do not fit).
    pub(super) fn check_topfill(&mut self, down: bool) {
        if self.win.topfill > 0 {
            let n = self.plines(self.win.top as isize + 1) as i64;
            if self.win.topfill + n > self.view_height() as i64 {
                if down && self.win.top > 0 {
                    self.win.top -= 1;
                    self.win.topfill = 0;
                } else {
                    self.win.topfill = (self.view_height() as i64 - n).max(0);
                }
            }
        }
    }

    /// `validate_botline_win`.
    pub(super) fn validate_botline(&mut self) {
        if self.win.view.valid & VALID_BOTLINE == 0 {
            self.comp_botline();
        }
    }

    /// `win_may_fill`: there may be filler lines (virtual lines) in the window.
    pub(super) fn win_may_fill(&self) -> bool {
        (self.win.opts.diff && self.diffopt_filler())
            || self.buf.extmarks.iter().any(|m| m.vl.is_some())
    }

    /// `win_lines_concealed`: there may be folded or concealed lines in the window.
    pub(super) fn win_lines_concealed(&self) -> bool {
        self.has_any_folding() || self.win.opts.conceallevel >= 2
    }

    /// `check_top_offset`: whether there are fewer than `'scrolloff'` rows above the cursor.
    fn check_top_offset(&self, so: isize) -> bool {
        let (top, cur) = (self.win.top as isize + 1, self.win.line as isize + 1);
        if cur < top + so || self.win_lines_concealed() {
            let mut loff = LineOff {
                lnum: cur,
                fill: 0,
                height: 0,
            };
            // The filler lines of the top line are always context.
            let mut n = self.win.topfill as isize;
            while n < so {
                self.topline_back(&mut loff);
                if loff.lnum < top || (loff.lnum == top && loff.fill > 0) {
                    break;
                }
                n += loff.height;
            }
            return n < so;
        }
        false
    }

    /// `update_topline`: moves the top line so that the cursor is in the window with `'scrolloff'` lines around it.
    pub(super) fn update_topline(&mut self) {
        // The cursor is moved instead while 'splitkeep' keeps the text of the windows (`win_fix_scroll`).
        if self.skip_update_topline {
            return;
        }
        self.sync_syntax_for_conceal();
        self.check_cursor_moved();
        // The cursor checks keep `w_valid_cursor`: the view is pending while the cursor is not in the line it was made for.
        if self.win.line != self.win.view.topline_cursor {
            self.win.view.valid &= !VALID_TOPLINE;
        }
        if self.win.view.valid & VALID_TOPLINE != 0 {
            return;
        }
        let empty = self.nlines() == 1 && self.buf.doc.text().line(0).is_empty();
        // (The filler lines below ask for the diffs; an empty buffer asks for none, so a change that made them invalid waits.)
        if self.win.opts.diff && !empty {
            self.diff_sync();
        }
        // (The `hasFolding` of the lines below, and of `curs_columns` after it, works out the folds `foldUpdateAll` left: `checkupdate`,
        // before it looks at 'foldenable'.)
        self.fold_checkupdate();
        let (nl, h, so) = (self.nlines(), self.view_height(), self.so_value());
        let (old_top, cur) = (self.win.top as isize + 1, self.win.line as isize + 1);
        let mut check_botline = false;
        let eof_pressure = self.scrolloffpad_eof_pressure(cur, so);
        if empty {
            // `buf_is_empty`
            (self.win.top, self.win.top_sub) = (0, 0);
            let v = &mut self.win.view;
            (v.botline, v.valid) = (2, v.valid | VALID_BOTLINE | VALID_BOTLINE_AP);
            self.win.scbind_pos = 1;
        } else {
            let mut check_topline = false;
            if old_top > 1 || self.win.top_sub > 0 {
                if cur < old_top || self.check_top_offset(so) {
                    check_topline = true;
                } else if self.win.top_sub > 0 && cur == old_top {
                    // The cursor must be in the part of its line that is shown, past the marker of 'smoothscroll'.
                    let vcol = self.cursor_vcols().0 as isize;
                    if self.skipcol()
                        + self.sms_marker_overlap(self.gutter() as isize - self.col_off2())
                        > vcol
                    {
                        check_topline = true;
                    }
                }
            }
            // More filler lines than allowed.
            if !check_topline && self.win.topfill > self.win_fill(old_top) as i64 {
                check_topline = true;
            }
            if check_topline {
                let halfheight = (h / 2 - 1).max(2);
                let n = if self.win_lines_concealed() {
                    // Count the number of logical lines between the cursor and the top line + 'scrolloff' (an approximation of how
                    // much will be scrolled).
                    let (mut n, mut lnum) = (0, cur);
                    while lnum < old_top + so {
                        // Stop at the end of the file or when we know we are far off.
                        if lnum >= nl {
                            break;
                        }
                        n += isize::from(!self.decor_conceal_line(lnum as usize, false));
                        if n >= halfheight {
                            break;
                        }
                        if let Some((_, last)) = self.has_folding(lnum as i64) {
                            lnum = last as isize;
                        }
                        lnum += 1;
                    }
                    n
                } else {
                    old_top + so - cur
                };
                let min_scroll = self.scrolljump_value();
                if eof_pressure {
                    self.scroll_cursor_halfway(true, true);
                } else if n >= halfheight && min_scroll < halfheight {
                    self.scroll_cursor_halfway(false, false);
                } else {
                    self.scroll_cursor_top(min_scroll, false);
                    check_botline = true;
                }
            } else {
                // Make sure the top line is the first line of a fold.
                if let Some((first, _)) = self.has_folding(old_top as i64) {
                    self.win.top = first as usize - 1;
                }
                check_botline = true;
            }
        }

        // The cursor is below the window: scroll to bring it in. `w_botline` is worked out when it is not valid, but an
        // approximate one (`VALID_BOTLINE_AP`) is used as it is.
        if check_botline {
            if self.win.view.valid & VALID_BOTLINE_AP == 0 {
                self.validate_botline();
            }
            let (botline, empty) = (self.win.view.botline, self.win.view.empty_rows);
            if botline <= nl || self.use_scrolloffpad() {
                if cur < botline {
                    if cur >= botline - so || self.win_lines_concealed() {
                        // Cursor a few lines above botline: are there 'scrolloff' rows below it?
                        let mut n =
                            if eof_pressure { 0 } else { empty } + self.win.view.filler_rows;
                        let mut loff = LineOff {
                            lnum: cur,
                            fill: 0,
                            height: 0,
                        };
                        // In a fold go to its last line.
                        if let Some((_, last)) = self.has_folding(cur as i64) {
                            loff.lnum = last as isize;
                        }
                        while loff.lnum < botline && (loff.lnum + 1 < botline || loff.fill == 0) {
                            n += loff.height;
                            if n >= so {
                                break;
                            }
                            self.botline_forw(&mut loff);
                        }
                        if n >= so && !eof_pressure {
                            check_botline = false;
                        }
                    } else {
                        check_botline = false;
                    }
                }
                if check_botline {
                    let n = if self.win_lines_concealed() {
                        // Count the number of logical lines between the cursor and botline - 'scrolloff'.
                        let (mut n, mut lnum) = (0, cur);
                        while lnum >= botline - so {
                            if lnum <= 0 {
                                break;
                            }
                            n += isize::from(!self.decor_conceal_line(lnum as usize - 1, false));
                            if n > h + 1 {
                                break;
                            }
                            if let Some((first, _)) = self.has_folding(lnum as i64) {
                                lnum = first as isize;
                            }
                            lnum -= 1;
                        }
                        n
                    } else {
                        cur - botline + 1 + so
                    };
                    if n <= h + 1 {
                        if eof_pressure {
                            self.scroll_cursor_halfway(true, true);
                        } else {
                            self.scroll_cursor_bot(self.scrolljump_value(), false);
                        }
                    } else {
                        self.scroll_cursor_halfway(eof_pressure, eof_pressure);
                    }
                }
            }
        }
        self.set_topline_valid();
        // `do_ecmd` takes `w_scbind_pos` once the top line of the buffer entered is known.
        if self.win.scbind_pos == super::bind::SCBIND_AT_TOP {
            self.win.scbind_pos = self.plines_m_win_fill(1, self.win.top as i64 + 1);
        }

        // The top line changed: no part of it is skipped now, and the row of the cursor is known when the cursor is on it.
        if self.win.top as isize + 1 != old_top {
            if !self.sms_p() {
                self.win.top_sub = 0;
            }
            if self.win.line as isize + 1 == self.win.top as isize + 1 {
                self.validate_cursor();
            }
        }
    }

    /// `scroll_cursor_top` (`'scrolljump'` `min_scroll`): topline so that the cursor line is near the top.
    fn scroll_cursor_top(&mut self, min_scroll: isize, always: bool) {
        let (h, so) = (self.view_height(), self.so_value());
        let (old_top, old_sub, old_fill, cur, nl) = (
            self.win.top as isize + 1,
            self.win.top_sub,
            self.win.topfill,
            self.win.line as isize + 1,
            self.nlines(),
        );
        self.validate_cheight();
        // `w_cline_height` includes the filler lines above the cursor line.
        let mut used = self.plines_cur(cur);
        let mut scrolled = if cur < old_top { used } else { 0 };
        let (mut top, mut bot) = match self.has_folding(cur as i64) {
            Some((first, last)) => (first as isize - 1, last as isize + 1),
            None => (cur - 1, cur + 1),
        };
        let mut new_topline = top + 1;
        let mut extra = self.win_fill(cur);
        // Lines above and below the cursor line as long as they fit and there is no 'scrolloff' context yet.
        while top > 0 {
            let i = self.plines(top);
            if let Some((first, _)) = self.has_folding(top as i64) {
                top = first as isize;
            }
            if top < old_top {
                scrolled += i;
            }
            if (new_topline >= old_top || scrolled > min_scroll) && extra >= so {
                break;
            }
            used += i;
            if extra + i <= so && bot < nl {
                let (n, last, _) = self.plines_full(bot as i64, true);
                (used, bot) = (used + n as isize, last as isize);
            }
            if used > h {
                break;
            }
            extra += i;
            new_topline = top;
            top -= 1;
            bot += 1;
        }
        if used > h {
            // Not enough room: the cursor goes in the middle, as `k` and `j` in a small window do.
            self.scroll_cursor_halfway(false, false);
        } else {
            let mut t = old_top;
            if new_topline < t || always {
                t = new_topline;
            }
            t = t.min(cur);
            self.win.top = t as usize - 1;
            self.win.topfill = self.win_fill(t) as i64;
            if self.win.topfill > 0 && extra > so {
                self.win.topfill = (self.win.topfill - (extra - so) as i64).max(0);
            }
            self.check_topfill(false);
            if t != old_top {
                self.win.top_sub = 0;
            } else if t == cur {
                let cursor_col = self.cursor_vcols().2 as isize;
                if self.skipcol() >= cursor_col {
                    // Skip up to the screen line the cursor is in, so that the position in the line is kept.
                    let (width1, width2) = self.widths();
                    let plines_off = if width2 > 0 && cursor_col >= width1 {
                        (cursor_col - width1) / width2 + 1
                    } else {
                        0
                    };
                    self.win.top_sub = self.skipcol_from_plines(plines_off as usize);
                }
            }
            if t != old_top || self.win.top_sub != old_sub || self.win.topfill != old_fill {
                self.clear_valid(VALID_WROW | VALID_CROW | VALID_BOTLINE | VALID_BOTLINE_AP);
            }
            self.set_topline_valid();
        }
    }

    /// `scroll_cursor_bot`: scrolls the window just enough that the cursor line is in it with `'scrolloff'` context below it.
    /// With `set_topbot` (`zb`) the top line is first set as if the cursor line were the last one.
    fn scroll_cursor_bot(&mut self, min_scroll: isize, set_topbot: bool) {
        let (h, so, nl) = (self.view_height(), self.so_value(), self.nlines());
        let cln = self.win.line as isize + 1;
        let (old_top, old_sub, old_fill) = (self.win.top, self.win.top_sub, self.win.topfill);
        let (old_botline, old_empty, old_valid) = (
            self.win.view.botline,
            self.win.view.empty_rows,
            self.win.view.valid,
        );
        if set_topbot {
            // `w_botline` is the line below the cursor line and the rows above it are counted, as many as fit.
            let cln_last = self
                .has_folding(cln as i64)
                .map_or(cln, |(_, last)| last as isize);
            self.win.view.botline = cln_last + 1;
            let mut used = 0;
            let mut loff = LineOff {
                lnum: cln_last + 1,
                fill: 0,
                height: 0,
            };
            loop {
                // `topline_back_winheight(.., false)`: a line is not cut to the window height.
                self.topline_back_full(&mut loff);
                if loff.height == MAXCOL {
                    break;
                }
                let (lnum, height) = (loff.lnum, loff.height);
                if used + height > h {
                    // 'smoothscroll': the line is too long to show whole, a part of it is shown.
                    if self.sms_on() && used < h {
                        let offset = used + height - h;
                        used = h;
                        self.win.top = lnum as usize - 1;
                        self.win.topfill = loff.fill as i64;
                        self.win.top_sub = self.skipcol_from_plines(offset as usize);
                    }
                    break;
                }
                self.win.top = lnum as usize - 1;
                self.win.topfill = loff.fill as i64;
                used += height;
            }
            // `set_empty_rows`
            self.set_empty_rows(used);
            self.win.view.valid |= VALID_BOTLINE | VALID_BOTLINE_AP;
            if self.win.top != old_top
                || self.win.topfill != old_fill
                || self.win.top_sub != old_sub
                || self.win.top_sub != 0
            {
                self.clear_valid(VALID_WROW | VALID_CROW);
                // `reset_skipcol` unless the part skipped was set above.
                if self.win.top_sub == old_sub {
                    self.win.top_sub = 0;
                }
            }
        } else {
            self.validate_botline();
        }
        let (botline, empty) = (self.win.view.botline, self.win.view.empty_rows);
        let top = self.win.top as isize + 1;
        // The lines of the cursor line itself are always used.
        let mut used = self.plines(cln);
        let mut scrolled = 0;
        // On or below botline we scroll at least by the cursor line; empty rows are part of botline.
        if cln >= botline {
            scrolled = used;
            if cln == botline {
                scrolled -= empty;
            }
            if self.sms_on() {
                // The top line may take more than the window: the rows skipped have to be scrolled past first.
                let top_plines =
                    self.height_to(self.win.top, usize::MAX) as isize - self.skip_rows() as isize;
                if top_plines > h {
                    scrolled += top_plines - h;
                }
            }
        }
        let mut loff = LineOff {
            lnum: cln,
            fill: 0,
            height: 0,
        };
        let mut boff = LineOff {
            lnum: cln,
            fill: 0,
            height: 0,
        };
        if let Some((first, last)) = self.has_folding(cln as i64) {
            (loff.lnum, boff.lnum) = (first as isize, last as isize);
        }
        // The filler lines of the line below the window that are not shown.
        let fill_below_window = self.win_fill(botline) - self.win.view.filler_rows;
        let mut extra = 0;
        // Count rows until: the start of the file, nothing to scroll or `min_scroll` rows, 'scrolloff' rows below the cursor,
        // and the lines between botline and the cursor are counted.
        while loff.lnum > 1 {
            if (((scrolled <= 0 || scrolled >= min_scroll) && extra >= so) || boff.lnum + 1 > nl)
                && loff.lnum <= botline
                && (loff.lnum < botline || loff.fill >= fill_below_window)
            {
                break;
            }
            let before = loff.lnum;
            self.topline_back(&mut loff);
            used = if loff.height == MAXCOL {
                MAXCOL
            } else {
                used + loff.height
            };
            if used > h {
                break;
            }
            if loff.lnum >= botline && (loff.lnum > botline || loff.fill <= fill_below_window) {
                // Rows below the window.
                scrolled += loff.height;
                if loff.lnum == botline && before > botline {
                    scrolled -= empty;
                }
            }
            if boff.lnum < nl {
                let before = boff.lnum;
                self.botline_forw(&mut boff);
                used += boff.height;
                if used > h {
                    break;
                }
                if extra < so || scrolled < min_scroll {
                    extra += boff.height;
                    if boff.lnum >= botline
                        || (boff.lnum + 1 == botline && boff.fill > self.win.view.filler_rows)
                    {
                        scrolled += boff.height;
                        if boff.lnum >= botline && before < botline {
                            scrolled -= empty;
                        }
                    }
                }
            }
        }
        let line_count = if scrolled <= 0 {
            // `w_empty_rows` is larger: no need to scroll.
            0
        } else if used > h {
            // More than a screenful: no scroll but a redraw.
            used
        } else {
            // The least number of lines that scrolls `scrolled` rows.
            let (mut b, mut i, mut n) = (
                LineOff {
                    lnum: top - 1,
                    fill: self.win.topfill as isize,
                    height: 0,
                },
                0,
                0,
            );
            while i < scrolled && b.lnum < botline {
                self.botline_forw(&mut b);
                i += b.height;
                n += 1;
            }
            if i < scrolled { 9999 } else { n }
        };
        if line_count >= h && line_count > min_scroll {
            let eof_pressure = self.scrolloffpad_eof_pressure(cln, so);
            self.scroll_cursor_halfway(eof_pressure, true);
        } else if line_count > 0 {
            self.scrollup(if self.sms_on() { scrolled } else { line_count }, true);
        }
        // If the top line did not change `w_botline` and `w_empty_rows` are put back (they were changed).
        if self.win.top == old_top && self.win.top_sub == old_sub && set_topbot {
            let v = &mut self.win.view;
            (v.botline, v.empty_rows, v.valid) = (old_botline, old_empty, old_valid);
        }
        self.set_topline_valid();
        // The cursor is still in view after the skipped part changed for `zb`.
        if set_topbot {
            self.cursor_correct_sms();
        }
    }

    /// `scrolldown_clamp`: the window scrolls one line down (Ctrl+X Ctrl+Y), unless the cursor would go off the screen or past
    /// 'scrolloff' lines from its end.
    pub(super) fn scrolldown_clamp(&mut self) {
        let top = self.win.top as isize + 1;
        let can_fill = (self.win.topfill as isize) < self.win_fill(top);
        if top <= 1 && !can_fill {
            return;
        }
        // w_wrow needs to be valid
        self.validate_cursor();
        // Compute the row number of the last row of the cursor line and make sure it doesn't go off the screen.
        let mut end_row = self.win.wrow + if can_fill { 1 } else { self.plines(top - 1) };
        if self.win.opts.wrap && self.win.text_w != 0 {
            self.validate_cheight();
            let vc = self.validate_virtcol() as isize;
            end_row += self.win.view.cline_height - 1 - vc / self.win.text_w as isize;
        }
        if end_row < self.view_height() - self.so_value() {
            if can_fill {
                self.win.topfill += 1;
                self.check_topfill(true);
            } else {
                self.win.top -= 1;
                self.win.topfill = 0;
            }
            if let Some((first, _)) = self.has_folding(self.win.top as i64 + 1) {
                self.win.top = first as usize - 1;
            }
            // approximate w_botline
            self.win.view.botline -= 1;
            self.clear_valid(VALID_WROW | VALID_CROW | VALID_BOTLINE);
        }
    }

    /// `scrollup_clamp`: the window scrolls one line up (Ctrl+X Ctrl+E), unless the cursor would go off the screen or before
    /// 'scrolloff' lines from its start.
    pub(super) fn scrollup_clamp(&mut self) {
        if self.win.top as isize + 1 == self.nlines() && self.win.topfill == 0 {
            return;
        }
        // w_wrow needs to be valid
        self.validate_cursor();
        // Compute the row number of the first row of the cursor line and make sure it doesn't go off the screen.
        let mut start_row =
            self.win.wrow - self.plines(self.win.top as isize + 1) - self.win.topfill as isize;
        if self.win.opts.wrap && self.win.text_w != 0 {
            start_row -= self.validate_virtcol() as isize / self.win.text_w as isize;
        }
        if start_row >= self.so_value() {
            if self.win.topfill > 0 {
                self.win.topfill -= 1;
            } else {
                if let Some((_, last)) = self.has_folding(self.win.top as i64 + 1) {
                    self.win.top = last as usize - 1;
                }
                self.win.top += 1;
            }
            // approximate w_botline
            self.win.view.botline += 1;
            self.clear_valid(VALID_WROW | VALID_CROW | VALID_BOTLINE);
        }
    }

    /// `scrollup(curwin, line_count, byfold)`: the top line goes down `line_count` lines (`line_count` screen lines with 'smoothscroll';
    /// with `byfold` a closed fold is one line); the cursor follows when it is left above it.
    pub(super) fn scrollup(&mut self, line_count: isize, byfold: bool) {
        let nl = self.nlines();
        let do_sms = self.sms_on();
        if do_sms || (byfold && self.win_lines_concealed()) || self.win_may_fill() {
            // 'smoothscroll': the skipped part grows by a screen line until it goes over the end of the line, then the next
            // line is the top one. Folding: each sequence of folded lines counts as one logical line.
            let (width1, width2) = if do_sms { self.widths() } else { (0, 0) };
            let mut top = self.win.top as isize + 1;
            let mut skipcol = self.skipcol();
            let mut size = if do_sms {
                self.linetabsize(top as usize - 1) as isize
            } else {
                0
            };
            let mut todo = line_count;
            while todo > 0 {
                // A concealed top line does not count.
                todo += isize::from(self.decor_conceal_line(top as usize - 1, false));
                if self.win.topfill > 0 {
                    // The filler lines of the top line go first, one by one.
                    self.win.topfill -= 1;
                    todo -= 1;
                    continue;
                }
                // For a closed fold: go to the last line in the fold.
                let mut lnum = if byfold {
                    self.has_folding(top as i64)
                        .map_or(top, |(_, last)| last as isize)
                } else {
                    top
                };
                if lnum == top && do_sms {
                    let w = if skipcol > 0 { width2 } else { width1 };
                    skipcol += w;
                    if skipcol >= size {
                        if lnum == nl {
                            // At the last screen line: it cannot scroll further.
                            skipcol -= w;
                            break;
                        }
                        lnum += 1;
                    }
                } else {
                    if lnum >= nl {
                        break;
                    }
                    lnum += 1;
                }
                if lnum > top {
                    // `w_botline` is approximated.
                    self.win.view.botline += lnum - top;
                    top = lnum;
                    self.win.topfill = self.win_fill(top) as i64;
                    skipcol = 0;
                    if todo > 1 && do_sms {
                        size = self.linetabsize(top as usize - 1) as isize;
                    }
                }
                todo -= 1;
            }
            (self.win.top, self.win.top_sub) = (top as usize - 1, skipcol);
        } else {
            self.win.top = ((self.win.top as isize + 1 + line_count).min(nl)) as usize - 1;
            self.win.view.botline += line_count;
        }
        self.win.view.botline = self.win.view.botline.min(nl + 1);
        self.check_topfill(false);
        // Make sure the top line is the first of a sequence of folded lines.
        if let Some((first, _)) = self.has_folding(self.win.top as i64 + 1) {
            self.win.top = first as usize - 1;
        }
        self.clear_valid(VALID_WROW | VALID_CROW | VALID_BOTLINE);
        if (self.win.line as isize) < self.win.top as isize {
            self.win.line = self.win.top;
            self.clear_valid(VALID_WROW | VALID_WCOL | VALID_CHEIGHT | VALID_CROW | VALID_VIRTCOL);
            self.win.col = self.col_wanted(self.win.line);
        }
    }

    /// `scrolldown(curwin, line_count, byfold)`: the top line goes up `line_count` lines (`Ctrl+Y`; screen lines with 'smoothscroll';
    /// without `byfold` the lines of a closed fold count one by one); the cursor moves up to stay in the window.
    pub(super) fn scrolldown(&mut self, line_count: usize, byfold: bool) {
        let h = self.view_height();
        // Make sure the top line is at the first of a sequence of folded lines.
        if let Some((first, _)) = self.has_folding(self.win.top as i64 + 1) {
            self.win.top = first as usize - 1;
        }
        // `w_wrow` needs to be valid.
        self.validate_cursor();
        let mut done = 0;
        let sms = self.sms_on();
        let mut todo = line_count as isize;
        while todo > 0 {
            todo -= 1;
            // A filler line of the top line that is not shown yet comes back first.
            let can_fill = self.win.topfill < h as i64 - 1
                && self.win.topfill < self.win_fill(self.win.top as isize + 1) as i64;
            // Break at the very top.
            if self.win.top == 0
                && !can_fill
                && (!sms || self.win.top_sub < self.win.text_w as isize)
            {
                break;
            }
            if sms && self.win.top_sub >= self.win.text_w as isize {
                // 'smoothscroll': a screen line down.
                let (w1, w2) = self.widths();
                self.win.top_sub -= if self.win.top_sub >= w1 + w2 { w2 } else { w1 };
                done += 1;
            } else if can_fill {
                self.win.topfill += 1;
                done += 1;
            } else {
                // A text line down.
                self.win.top -= 1;
                self.win.top_sub = 0;
                self.win.topfill = 0;
                // A sequence of folded lines only counts for one logical line.
                if let Some((first, _)) = self.has_folding(self.win.top as i64 + 1) {
                    done += isize::from(!self.decor_conceal_line(first as usize - 1, false));
                    if !byfold {
                        todo -= self.win.top as isize + 1 - first as isize - 1;
                    }
                    self.win.view.botline -= self.win.top as isize + 1 - first as isize;
                    self.win.top = first as usize - 1;
                } else if self.decor_conceal_line(self.win.top, false) {
                    todo += 1;
                } else if sms {
                    // Its last rows are shown first.
                    let (w1, w2) = self.widths();
                    let mut size = self.linetabsize(self.win.top) as isize;
                    if size > w1 {
                        self.win.top_sub = w1;
                        size -= w1;
                    }
                    while size > w2 {
                        self.win.top_sub += w2;
                        size -= w2;
                    }
                    done += 1;
                } else {
                    done += self.plines(self.win.top as isize + 1);
                }
            }
            // `w_botline` is approximated and no longer valid.
            self.win.view.botline -= 1;
            self.clear_valid(VALID_BOTLINE | VALID_BOTLINE_AP);
        }
        // Adjust for concealed lines above the top line.
        while self.win.top > 0 && self.decor_conceal_line(self.win.top - 1, false) {
            self.win.top -= 1;
            if let Some((first, _)) = self.has_folding(self.win.top as i64 + 1) {
                self.win.top = first as usize - 1;
            }
        }
        // `w_wrow` and `w_cline_row` are kept up to date.
        self.win.wrow += done;
        self.win.view.cline_row += done;
        if self.win.line == self.win.top {
            self.win.view.cline_row = 0;
        }
        self.check_topfill(true);
        // The row of the last row of the cursor line, and the cursor onto the displayed part of the window.
        let mut wrow = self.win.wrow;
        if self.win.opts.wrap && self.win.text_w > 0 {
            let gutter = self.gutter() as isize;
            self.validate_cheight();
            wrow += self.win.view.cline_height
                - 1
                - self.cursor_vcols().2 as isize / (self.win.text_w as isize + gutter);
        }
        let mut moved = false;
        while wrow >= h && self.win.line > 0 {
            if let Some((first, _)) = self.has_folding(self.win.line as i64 + 1) {
                wrow -= isize::from(!self.decor_conceal_line(self.win.line, false));
                self.win.line = (first as usize - 1).saturating_sub(1);
            } else {
                wrow -= self.plines_cur(self.win.line as isize + 1);
                self.win.line -= 1;
            }
            self.clear_valid(VALID_WROW | VALID_WCOL | VALID_CHEIGHT | VALID_CROW | VALID_VIRTCOL);
            moved = true;
        }
        if moved {
            // Move the cursor to the first line of a closed fold.
            self.fold_adjust_cursor();
            self.win.col = self.col_wanted(self.win.line);
        }
        self.win.line = self.win.line.max(self.win.top);
    }

    /// `cursor_down(1, false)` and `cursor_up(1, false)`: false at the last or the first line.
    fn cursor_step(&mut self, down: bool) -> bool {
        if (down && self.win.line + 1 >= self.line_count()) || (!down && self.win.line == 0) {
            return false;
        }
        self.win.line = if down {
            self.win.line + 1
        } else {
            self.win.line - 1
        };
        self.win.col = self.col_wanted(self.win.line);
        true
    }

    /// `scroll_redraw(up, count)`: `Ctrl+E` (`up`) and `Ctrl+Y`, the wheel: the window scrolls `count` lines and the cursor stays in it.
    pub(super) fn scroll_redraw(&mut self, up: bool, count: usize) {
        let (prev_top, prev_sub, prev_fill, prev_line) = (
            self.win.top,
            self.win.top_sub,
            self.win.topfill,
            self.win.line,
        );
        if up {
            self.scrollup(count as isize, true);
        } else {
            self.scrolldown(count, true);
        }
        if self.so_value() > 0 {
            // `'scrolloff'` context for the cursor. `VALID_TOPLINE` is set, otherwise the screen jumps back at the end of the file.
            self.cursor_correct();
            self.check_cursor_moved();
            self.set_topline_valid();
            // Moved back to where we were: at least move the cursor, or it is stuck at one position.
            while self.win.top == prev_top
                && self.win.top_sub == prev_sub
                && self.win.topfill == prev_fill
            {
                if up {
                    if self.win.line > prev_line || !self.cursor_step(true) {
                        break;
                    }
                } else if self.win.line < prev_line || prev_top == 0 || !self.cursor_step(false) {
                    break;
                }
                self.check_cursor_moved();
                self.set_topline_valid();
            }
        }
        self.cursor_correct_sms();
        if self.win.line != prev_line {
            self.win.col = self.col_wanted(self.win.line);
        }
    }

    /// `scroll_cursor_halfway` (no `'smoothscroll'`): the top line that puts the cursor line in the middle of the window.
    /// With `atend` the cursor is also put halfway to the end of the file; `prefer_above` adds a line above first.
    fn scroll_cursor_halfway(&mut self, atend: bool, prefer_above: bool) {
        let (h, nl, cur) = (
            self.view_height(),
            self.nlines(),
            self.win.line as isize + 1,
        );
        let mut loff = LineOff {
            lnum: cur,
            fill: 0,
            height: 0,
        };
        let mut boff = LineOff {
            lnum: cur,
            fill: 0,
            height: 0,
        };
        if let Some((first, last)) = self.has_folding(cur as i64) {
            (loff.lnum, boff.lnum) = (first as isize, last as isize);
        }
        let mut used = self.plines(loff.lnum);
        let mut topline = loff.lnum;
        let mut topfill = 0isize;
        let mut skip_rows = 0usize;
        // 'smoothscroll': the cursor line can be put exactly halfway, a part of a line above it being skipped.
        let do_sms = self.sms_on();
        let mut want_height = h;
        if do_sms && atend {
            want_height = (h - used) / 2;
            used = 0;
        }
        let (mut above, mut below) = (0, 0);
        while topline > 1 {
            if do_sms {
                self.topline_back_full(&mut loff);
                if loff.height == MAXCOL {
                    break;
                }
                used += loff.height;
                if !atend && boff.lnum < nl {
                    self.botline_forw(&mut boff);
                    used += boff.height;
                }
                if used > want_height {
                    if used - loff.height < want_height {
                        topline = loff.lnum;
                        topfill = loff.fill;
                        skip_rows = (used - want_height) as usize;
                    }
                    break;
                }
                topline = loff.lnum;
                topfill = loff.fill;
                continue;
            }
            // Depending on `prefer_above` a line is added above or below first; this loops twice to avoid repeating the code.
            let mut done = false;
            for round in 1..=2 {
                let add_below = if prefer_above {
                    round == 2 && below < above
                } else {
                    round == 1 && below <= above
                };
                if add_below {
                    if boff.lnum < nl {
                        self.botline_forw(&mut boff);
                        used += boff.height;
                        if used > h {
                            done = true;
                            break;
                        }
                        below += boff.height;
                    } else {
                        // A `~` line.
                        below += 1;
                        if atend {
                            used += 1;
                        }
                    }
                }
                let add_above = if prefer_above {
                    round == 1 && below >= above
                } else {
                    round == 1 && below > above
                };
                if add_above {
                    self.topline_back(&mut loff);
                    used = if loff.height == MAXCOL {
                        MAXCOL
                    } else {
                        used + loff.height
                    };
                    if used > h {
                        done = true;
                        break;
                    }
                    above += loff.height;
                    topline = loff.lnum;
                    topfill = loff.fill;
                }
            }
            if done {
                break;
            }
        }
        if let Some((first, _)) = self.has_folding(topline as i64) {
            self.win.top = first as usize - 1;
        } else if self.win.top != topline as usize - 1 || skip_rows != 0 || self.win.top_sub != 0 {
            self.win.top = topline as usize - 1;
            if skip_rows != 0 {
                self.win.top_sub = self.skipcol_from_plines(skip_rows);
            } else if do_sms {
                self.win.top_sub = 0;
            }
        }
        self.win.topfill = topfill as i64;
        self.check_topfill(false);
        self.clear_valid(VALID_WROW | VALID_CROW | VALID_BOTLINE | VALID_BOTLINE_AP);
        self.set_topline_valid();
    }

    /// `validate_cursor`: `w_wrow` and `w_wcol` are worked out when they are not valid. The top line must be valid.
    pub(super) fn validate_cursor(&mut self) {
        self.check_cursor_moved();
        if self.win.view.valid & (VALID_WROW | VALID_WCOL) != VALID_WROW | VALID_WCOL {
            self.curs_columns();
        }
    }

    /// `validate_cursor_col`: `w_wcol` from the virtual column of the cursor, without `update_topline` or the row.
    fn validate_cursor_col(&mut self) {
        self.check_cursor_moved();
        if self.win.view.valid & VALID_WCOL != 0 {
            return;
        }
        let off = self.gutter() as isize;
        let mut col = self.cursor_disp_vcol(self.cursor_vcols()) as isize + off;
        let (view_width, width) = (self.win.text_w as isize + off, self.widths().1);
        if self.win.opts.wrap && col >= view_width && width > 0 {
            col -= ((col - view_width) / width + 1) * width;
        }
        let left = self.win.left as isize;
        self.win.wcol = if col > left { (col - left) as usize } else { 0 };
        self.win.view.valid |= VALID_WCOL;
    }

    /// `tabstop_at(col, ts, vts, false)`: the size of the tab stop the column is in.
    fn tabstop_at(&self, col: usize) -> isize {
        let (ts, vts) = (self.buf.opts.tabstop, &self.buf.opts.vts_array);
        let mut tabcol = 0;
        for &t in vts.iter() {
            tabcol += t;
            if tabcol > col {
                return t as isize;
            }
        }
        // Past the last stop the last one repeats; no stops is 'tabstop'.
        vts.last().map_or(ts, |&t| t) as isize
    }

    /// `insert_check` for the view, with keys waiting: a char inserted at the end of the last row the window has for the cursor (the
    /// column went back, the line wrapped) scrolls it one line up, then `update_topline` and `validate_cursor`.
    pub(super) fn insert_check_view(&mut self) {
        let iv = &self.ins_view;
        if iv.mod_set
            && self.win.opts.wrap
            && !self.sms_on()
            && !iv.did_bs
            && iv.old_top == Some((self.win.top, self.win.topfill))
            && self.insert_repeat.0 <= 1
        {
            let mincol = self.win.wcol as isize;
            self.validate_cursor_col();
            // (The column went back at all before the size of a Tab is asked: at most keys it went on.)
            if (self.win.wcol as isize) < mincol
                && (self.win.wcol as isize) < mincol - self.tabstop_at(self.cursor_vcols().0)
                && self.win.wrow == self.view_height() - 1 - self.so_value()
                && (self.win.line != self.win.top || self.win.topfill > 0)
            {
                if self.win.topfill > 0 {
                    self.win.topfill -= 1;
                } else if let Some((_, last)) = self.has_folding(self.win.top as i64 + 1) {
                    self.set_topline(last as isize + 1);
                } else {
                    self.set_topline(self.win.top as isize + 2);
                }
            }
        }
        if self.insert_repeat.0 <= 1 {
            self.update_topline();
        }
        self.ins_view.did_bs = false;
        if self.insert_repeat.0 <= 1 {
            self.validate_cursor();
        }
        self.ins_view.old_top = Some((self.win.top, self.win.topfill));
    }

    /// `validate_cheight`: `w_cline_height` is worked out when it is not valid.
    pub(super) fn validate_cheight(&mut self) {
        self.check_cursor_moved();
        if self.win.view.valid & VALID_CHEIGHT == 0 {
            // `plines_win_full(.., limit_winheight)`: the rows scrolled off the top line count.
            self.win.view.cline_height = self
                .plines_cur(self.win.line as isize + 1)
                .min(self.view_height());
            self.win.view.valid |= VALID_CHEIGHT;
        }
    }

    /// `redrawing()`: `RedrawingDisabled` is 0. `do_cmdline` raises it while it runs the commands of a command line or a script, a function
    /// does too, and `:redraw` lowers it for its own checks.
    fn redrawing(&self) -> bool {
        self.redraw_forced || (self.scripts.depth == 0 && self.scripts.calls.is_empty())
    }

    /// `win_update` keeps `w_lines`: what each line drawn took, and the last line it stands for (the concealed lines below it belong to it).
    pub(super) fn save_wlines(&mut self, drawn: &std::collections::HashMap<usize, usize>) {
        let (nl, h) = (self.nlines(), self.view_height());
        let (mut lnum, mut row, mut wl) = (self.win.top as isize + 1, 0, Vec::new());
        while lnum <= nl && row < h {
            // A concealed line without filler lines has no entry.
            if self.decor_conceal_line(lnum as usize - 1, false) && self.win_fill(lnum) == 0 {
                lnum += self
                    .has_folding(lnum as i64)
                    .map_or(1, |(f, l)| l as isize - f as isize + 1);
                continue;
            }
            let (n, mut last, _) = self.plines_correct_topline_fold(lnum);
            // A line with virtual lines below it does not take the concealed lines that follow.
            if self.virt_fill_count(last as usize) == 0 {
                while last < nl && self.decor_conceal_line(last as usize, false) {
                    last += 1;
                    if let Some((_, l)) = self.has_folding(last as i64) {
                        last = l as isize;
                    }
                }
            }
            // A line drawn whole is as many rows as the draw made of it (its own count when the window ends in it, or the top line is cut).
            let n = match drawn.get(&(lnum as usize - 1)) {
                Some(&d)
                    if !(lnum == self.win.top as isize + 1 && self.skip_rows() > 0)
                        && row + (d as isize) < h
                        && last == lnum =>
                {
                    d as isize
                }
                _ => n,
            };
            wl.push((lnum, last, n));
            row += n;
            lnum = last + 1;
        }
        self.win.view.wl = wl;
        self.win.view.wl_text = Some(self.buf.doc.text().clone());
        self.win.view.wl_log = self.buf.redraw_log.pos();
    }

    /// `curs_rows`: `w_cline_row`, the rows above the cursor line in the window.
    fn curs_rows(&mut self) {
        self.sync_syntax_for_conceal();
        let (top, cur) = (self.win.top as isize + 1, self.win.line as isize + 1);
        let text = self.buf.doc.text();
        let v = &self.win.view;
        let mut all_invalid = !self.redrawing() || v.wl.is_empty() || v.wl[0].0 > top;
        // `b_mod_set`: after an edit only the lines above the change keep their rows (`mod_top`).
        let mut mod_top = None;
        if !all_invalid && !v.wl_text.as_ref().is_some_and(|t| t.ptr_eq(text)) {
            match self.buf.redraw_log.since(v.wl_log) {
                Some([super::redraw::Change::Lines { line, old, new }]) if old == new => {
                    mod_top = Some(*line as isize + 1)
                }
                _ => all_invalid = true,
            }
        }
        let (mut row, mut lnum, mut i) = (0, top, 0isize);
        while lnum < cur {
            let mut valid = false;
            let wl = &self.win.view.wl;
            if !all_invalid && (i as usize) < wl.len() {
                let (wl_lnum, _, _) = wl[i as usize];
                if wl_lnum < lnum {
                    // A changed or deleted line.
                    i += 1;
                    continue;
                }
                if wl_lnum == lnum {
                    valid =
                        mod_top.is_none_or(|m| wl[i as usize].1 < cur || m > wl[i as usize].1 + 1);
                } else {
                    // Hold at inserted lines.
                    i -= 1;
                }
            }
            if valid && (lnum != top || (self.skipcol() == 0 && !self.win_may_fill())) {
                let (_, last, size) = self.win.view.wl[i as usize];
                lnum = last + 1;
                if lnum > cur {
                    break;
                }
                row += size;
            } else {
                let (n, last, _) = self.plines_correct_topline_fold(lnum);
                lnum = last + 1;
                // The cursor is inside a closed fold or a concealed line: its rows are not counted.
                if lnum + isize::from(self.decor_conceal_line(lnum as usize - 1, false)) > cur {
                    break;
                }
                row += n;
            }
            i += 1;
        }
        self.win.view.cline_row = row;
        self.check_cursor_moved();
        if self.win.view.valid & VALID_CHEIGHT == 0 {
            let wl = &self.win.view.wl;
            let n = wl.len() as isize;
            self.win.view.cline_height =
                if all_invalid || i == n || (i < n && wl[i as usize].0 != cur) {
                    // `plines_win_full(.., limit_winheight)`: the rows scrolled off the top line count.
                    self.plines_cur(cur).min(self.view_height())
                } else if i > n {
                    0
                } else {
                    wl[i as usize].2
                };
        }
        self.win.view.valid |= VALID_CROW | VALID_CHEIGHT;
    }

    /// `curs_columns(curwin, true)`: the top line is made valid, then `w_wrow` and `w_wcol` (the cell of the cursor in
    /// the window) are worked out. A window that does not wrap scrolls sideways to show the cursor.
    pub(super) fn curs_columns(&mut self) {
        self.curs_columns_may(true);
    }

    /// `curs_columns(curwin, may_scroll)`: without `may_scroll` a window that does not wrap keeps its first column.
    pub(super) fn curs_columns_may(&mut self, may_scroll: bool) {
        self.update_topline();
        if self.win.view.valid & VALID_CROW == 0 {
            self.curs_rows();
        }
        self.curs_columns_body(may_scroll);
    }

    /// `curs_columns` after `update_topline` and `curs_rows`.
    ///
    fn curs_columns_body(&mut self, may_scroll: bool) {
        let (h, so) = (self.view_height(), self.so_value());
        let (top, cur) = (self.win.top as isize + 1, self.win.line as isize + 1);
        let cline_row = self.win.view.cline_row;
        let (start, end, cursor) = self.cursor_vcols();
        // In a folded line the cursor is always in the first column.
        let cline_folded = self.line_folded(cur as i64);
        let (startcol, virtcol, endcol) = if cline_folded {
            let left = self.win.left as isize;
            (left, left, left)
        } else {
            // `cursor_disp_vcol`: the cells extmark-conceal hides before the cursor are not on the screen.
            (
                start as isize,
                self.cursor_disp_vcol((start, end, cursor)) as isize,
                end as isize - 1,
            )
        };
        let gutter = self.gutter() as isize;
        let width1 = self.win.text_w as isize;
        let view_width = width1 + gutter;
        let mut wcol = virtcol + gutter;
        // The virtual lines above the cursor line are rows before its text (`w_cline_row` counts the lines before it only).
        let mut wrow = cline_row + self.fill_rows(cur);
        let mut skipcol = self.skipcol();
        let (mut did_sub_skipcol, mut width2) = (false, 0);
        if self.no_text_room() {
            // No room for text: the cursor is in the last cell of the window, on its last row (without 'wrap' the last that is not
            // empty).
            wcol = self.win.width as isize - 1;
            wrow = h
                - 1
                - if self.win.opts.wrap {
                    0
                } else {
                    self.win.view.empty_rows
                };
        } else if self.win.opts.wrap {
            width2 = self.widths().1;
            // Skip the columns that are not visible.
            if cur == top && skipcol > 0 && wcol >= skipcol {
                wcol -= if skipcol <= width1 {
                    width2
                } else {
                    width2 * ((skipcol - width1) / width2 + 1)
                };
                did_sub_skipcol = true;
            }
            // A long line wraps: the row grows.
            if wcol >= view_width {
                let n = (wcol - view_width) / width2 + 1;
                wcol -= n * width2;
                wrow += n;
            }
        } else if may_scroll && !cline_folded {
            // No wrapping: `w_leftcol` is worked out. A cursor left of the window scrolls it right, one right of it left, and one
            // closer than 'sidescrolloff' to the edge scrolls a little more.
            let siso = self.siso_value();
            let left = self.win.left as isize;
            let off_left = startcol - left - siso;
            let off_right = endcol + gutter - left - (view_width - siso) + 1;
            if off_left < 0 || off_right > 0 {
                let mut diff = if off_left < 0 { -off_left } else { off_right };
                let ss = self.global_opts.sidescroll as isize;
                // Far off, or not enough room on either side: the cursor goes in the middle of the window.
                let new_left = if ss == 0 || diff >= width1 / 2 || off_right >= off_left {
                    wcol - gutter - width1 / 2
                } else {
                    if diff < ss {
                        diff = ss;
                    }
                    if off_left < 0 {
                        left - diff
                    } else {
                        left + diff
                    }
                };
                self.win.left = new_left.max(0) as usize;
            }
            wcol -= self.win.left as isize;
        } else if wcol > self.win.left as isize {
            wcol -= self.win.left as isize;
        } else {
            wcol = 0;
        }

        // The cursor is below the window: a single line that does not fit shows the part around the cursor (`w_skipcol`).
        let prev_skipcol = skipcol;
        let mut plines = 0;
        let too_tall = wrow >= h
            || ((prev_skipcol > 0 || wrow + so >= h) && {
                plines = self.height_to(cur as usize - 1, usize::MAX) as isize;
                plines > h
            });
        if too_tall && h != 0 && cur == top && width2 > 0 {
            // 1: less than 'scrolloff' rows above; 2: less than 'scrolloff' rows below; 3: both.
            let mut extra = 0;
            if skipcol + so * width2 > virtcol {
                extra = 1;
            }
            if plines == 0 {
                plines = self.height_to(cur as usize - 1, usize::MAX) as isize;
            }
            plines -= 1;
            let mut n = if plines > wrow + so {
                wrow + so
            } else {
                plines
            };
            if n >= h + skipcol / width2 - so {
                extra += 2;
            }
            if extra == 3 || h <= so * 2 {
                // Not enough room for 'scrolloff': the cursor goes in the middle.
                n = virtcol / width2;
                n = if n > h / 2 { n - h / 2 } else { 0 };
                // Do not skip more than necessary.
                if n > plines - h + 1 {
                    n = plines - h + 1;
                }
                skipcol = if n > 0 { width1 + (n - 1) * width2 } else { 0 };
            } else if extra == 1 {
                // Less than 'scrolloff' rows above: decrease the skipped part.
                let mut e = (skipcol + so * width2 - virtcol + width2 - 1) / width2;
                if e > 0 {
                    if e * width2 > skipcol {
                        e = skipcol / width2;
                    }
                    skipcol -= e * width2;
                }
            } else if extra == 2 {
                // Less than 'scrolloff' rows below: increase it.
                let mut end = (n - h + 1) * width2;
                while end > virtcol {
                    end -= width2;
                }
                skipcol = skipcol.max(end);
            }
            // `w_wrow` for the changed `w_skipcol`.
            if did_sub_skipcol {
                wrow -= (skipcol - prev_skipcol) / width2;
            } else {
                wrow -= skipcol / width2;
            }
            if wrow >= h {
                // A small window: the cursor must be in it.
                let e = wrow - h + 1;
                skipcol += e * width2;
                wrow -= e;
            }
        } else if !self.sms_p() {
            skipcol = 0;
        }
        if self.win.opts.wrap && width1 > 0 {
            self.win.top_sub = skipcol;
        }
        (self.win.wcol, self.win.wrow) = (wcol.max(0) as usize, wrow);
        // `w_leftcol` and `w_skipcol` are valid now, so `check_cursor_moved` does not take them for a change.
        let (left, sub) = (self.win.left, self.win.top_sub);
        let v = &mut self.win.view;
        (v.left, v.skip) = (left, sub);
        v.valid |= VALID_WCOL | VALID_WROW | VALID_VIRTCOL;
        // In a folded line the cursor is always in the first column: that is `w_virtcol` too.
        v.virtcol = if cline_folded { left } else { cursor };
    }

    /// `cursor_correct`: the cursor line is brought to a part of the window that is `'scrolloff'` lines from its top and
    /// bottom, or as `scroll_cursor_halfway` would put it when that is not possible. The top line must be valid.
    pub(super) fn cursor_correct(&mut self) {
        let (h, nl, top) = (self.view_height(), self.nlines(), self.win.top as isize + 1);
        let (mut above_wanted, mut below_wanted) = (self.so_value(), self.so_value());
        if top == 1 {
            above_wanted = 0;
            below_wanted = below_wanted.min(h / 2);
        }
        self.validate_botline();
        let botline = self.win.view.botline;
        if botline == nl + 1 {
            below_wanted = 0;
            above_wanted = above_wanted.min((h - 1) / 2);
        }
        // Sufficient lines above and below the cursor: nothing to correct.
        let cln = self.win.line as isize + 1;
        if cln >= top + above_wanted && cln < botline - below_wanted && !self.win_lines_concealed()
        {
            return;
        }
        // Narrow down the area where the cursor can be, taking lines from the top and the bottom until the context is found
        // or the lines from the top are past the lines from the bottom.
        let (mut topline, mut bot) = (top, botline - 1);
        let (mut above, mut below) = (self.win.topfill as isize, self.win.view.filler_rows);
        while (above < above_wanted || below < below_wanted) && topline < bot {
            if below < below_wanted && (below <= above || above >= above_wanted) {
                below += self.plines_full(bot as i64, true).0 as isize;
                if let Some((first, _)) = self.has_folding(bot as i64) {
                    bot = first as isize;
                }
                bot -= 1;
            }
            if above < above_wanted && (above < below || below >= below_wanted) {
                above += self.plines(topline);
                if let Some((_, last)) = self.has_folding(topline as i64) {
                    topline = last as isize;
                }
                if topline < bot {
                    above += self.win_fill(topline + 1);
                }
                topline += 1;
            }
        }
        if topline == bot || bot == 0 {
            self.win.line = topline as usize - 1;
        } else if topline > bot {
            self.win.line = bot as usize - 1;
        } else {
            if cln < topline && top > 1 {
                self.win.line = topline as usize - 1;
                self.clear_valid(VALID_WROW | VALID_WCOL | VALID_CHEIGHT | VALID_CROW);
            }
            if cln > bot && botline <= nl {
                self.win.line = bot as usize - 1;
                self.clear_valid(VALID_WROW | VALID_WCOL | VALID_CHEIGHT | VALID_CROW);
            }
        }
        self.check_cursor_moved();
        self.set_topline_valid();
    }

    /// The line `nv_scroll` (`H`, `M`, `L` with `count`, from 1) moves to, from 0; `correct` is false with an operator pending.
    pub(super) fn nv_scroll_line(&mut self, key: char, count: usize, correct: bool) -> usize {
        let (h, nl, top) = (self.view_height(), self.nlines(), self.win.top as isize + 1);
        let count1 = count.max(1) as isize;
        self.validate_botline();
        let (botline, empty) = (self.win.view.botline, self.win.view.empty_rows);
        let lnum = match key {
            'L' => {
                if count1 > botline - 1 {
                    1
                } else if self.win_lines_concealed() {
                    // Count a fold for one screen line.
                    let mut lnum = botline - 1;
                    let mut n = count1 - 1;
                    while n > 0 && lnum > top {
                        if let Some((first, _)) = self.has_folding(lnum as i64) {
                            lnum = first as isize;
                        }
                        // (`decor_conceal_line(curwin, lnum, true)` takes a row: the line below this one, as in Neovim.)
                        n += isize::from(self.decor_conceal_line(lnum as usize, true));
                        if lnum > top {
                            lnum -= 1;
                        }
                        n -= 1;
                    }
                    lnum
                } else {
                    botline - 1 - (count1 - 1)
                }
            }
            'M' => {
                let half = (h - empty + 1) / 2;
                // Don't count filler lines above the window.
                let (mut used, mut n) = (-(self.win_fill(top) - self.win.topfill as isize), 0);
                while top + n < nl {
                    // Count half the number of filler lines to be "below this line" and half to be "above the next line".
                    if n > 0 && used + self.win_fill(top + n) / 2 >= half {
                        n -= 1;
                        break;
                    }
                    // `plines_win`: all the filler lines of the line, the top one too.
                    used += self.plines(top + n) + self.win_fill(top + n);
                    if used >= half {
                        break;
                    }
                    if let Some((_, last)) = self.has_folding((top + n) as i64) {
                        n = last as isize - top;
                    }
                    n += 1;
                }
                if n > 0 && used > h {
                    n -= 1;
                }
                (top + n).min(nl)
            }
            _ if self.win_lines_concealed() => {
                // Count a fold for one screen line.
                let (mut lnum, mut n) = (top, count1 - 1);
                loop {
                    // (`decor_conceal_line(..) || n-- > 0`: `n` goes down only when the line is not concealed.)
                    let more = if self.decor_conceal_line(lnum as usize - 1, true) {
                        true
                    } else {
                        n -= 1;
                        n >= 0
                    };
                    if !(more && lnum < botline - 1) {
                        break;
                    }
                    if let Some((_, last)) = self.has_folding(lnum as i64) {
                        lnum = last as isize;
                    }
                    lnum += 1;
                }
                (top + (lnum - top)).min(nl)
            }
            _ => (top + count1 - 1).min(nl),
        };
        if correct {
            // The cursor is on the line, then `cursor_correct` moves it.
            self.win.line = lnum as usize - 1;
            self.cursor_correct();
            return self.win.line;
        }
        lnum as usize - 1
    }

    /// `nv_zet` for `zt`, `zz`, `zb` and their variants (`z<CR>`, `z.`, `z-`, `z+`, `z^`); `count0` is the count, 0 without one.
    pub(super) fn nv_zet(&mut self, nchar: char, count0: usize) {
        let nl = self.nlines();
        // With a line number the cursor goes there first.
        if "+\r\nt.z^-b".contains(nchar)
            && count0 != 0
            && count0 as isize != self.win.line as isize + 1
        {
            self.push_jump();
            self.win.line = count0.min(nl as usize) - 1;
            self.win.col = self
                .win
                .col
                .min(self.line_chars(self.win.line).saturating_sub(1));
        }
        let beginline = |e: &mut Self| {
            e.win.col = e.first_non_blank(e.win.line);
            e.win.want_set = true;
        };
        match nchar {
            '+' | '\r' | '\n' | 't' => {
                if nchar == '+' && count0 == 0 {
                    // No count: the cursor goes to the line below the window.
                    self.validate_botline();
                    self.win.line = self.win.view.botline.min(nl) as usize - 1;
                }
                if nchar != 't' {
                    beginline(self);
                }
                self.scroll_cursor_top(0, true);
            }
            '.' | 'z' => {
                if nchar == '.' {
                    beginline(self);
                }
                self.scroll_cursor_halfway(true, false);
            }
            '^' | '-' | 'b' => {
                if nchar == '^' {
                    // Strange Vi behaviour: with a count the line at the top is found when the count is at the bottom.
                    if count0 != 0 {
                        self.scroll_cursor_bot(0, true);
                        self.win.line = self.win.top;
                    } else {
                        self.win.line = self.win.top.saturating_sub(1);
                    }
                }
                if nchar != 'b' {
                    beginline(self);
                }
                self.scroll_cursor_bot(0, true);
            }
            // `zh`, `zH`, `zl`, `zL`: the window that does not wrap scrolls sideways, the cursor stays in what is shown.
            'h' | 'H' | 'l' | 'L' => {
                if !self.win.opts.wrap {
                    let step = if matches!(nchar, 'H' | 'L') {
                        count0.max(1) * ((self.win.text_w + self.gutter()) / 2)
                    } else {
                        count0.max(1)
                    };
                    let left = if matches!(nchar, 'h' | 'H') {
                        self.win.left.saturating_sub(step)
                    } else {
                        self.win.left + step
                    };
                    self.set_leftcol(left);
                }
                return;
            }
            // `zs`: the cursor at the start of the window; `ze`: at its end.
            's' | 'e' => {
                if !self.win.opts.wrap {
                    let (start, end, _) = self.cursor_vcols();
                    let siso = self.siso_value();
                    let col = if nchar == 's' {
                        let c = start as isize;
                        if c > siso { c - siso } else { 0 }
                    } else {
                        let (c, n) = (end as isize - 1, self.win.text_w as isize);
                        if c + siso < n { 0 } else { c + siso - n + 1 }
                    };
                    self.win.left = col.max(0) as usize;
                }
                return;
            }
            _ => return,
        }
        self.set_fraction(self.win.rows);
    }

    /// 'smoothscroll' is on (a page scroll is running) and the window wraps with a width known.
    /// `w_p_sms`: the option, or what `pagescroll` turns on for the time of a page.
    pub(super) fn sms_p(&self) -> bool {
        self.win.opts.smoothscroll || self.sms
    }

    fn sms_on(&self) -> bool {
        self.sms_p() && self.win.opts.wrap && self.win.text_w > 0 && self.win.text_w != usize::MAX
    }

    /// `win_col_off2`: the cells the rows after the first one gain with 'cpoptions' `n` and a number column.
    pub(super) fn col_off2(&self) -> isize {
        let w = self.wrap_w();
        if w.is_none() {
            0
        } else {
            (w.rest - w.first) as isize
        }
    }

    /// `width1` and `width2`: the text width of the first row of a line and of the others.
    pub(super) fn widths(&self) -> (isize, isize) {
        let w1 = self.win.text_w.min(isize::MAX as usize / 4) as isize;
        (w1, w1 + self.col_off2())
    }

    /// The width of the number column (`win_col_off`).
    /// `wp->w_view_width - win_col_off(wp) <= 0`: the columns before the text take the whole window, no cell is left for the text.
    /// A line then takes every row (`plines_win_nofold` gives 32000) and the cursor is in the last cell of the window.
    pub(super) fn no_text_room(&self) -> bool {
        self.win.width != usize::MAX && self.win.width <= self.gutter()
    }

    pub(super) fn gutter(&self) -> usize {
        self.gutter_cols(self.line_count(), self.win.rows)
    }

    /// `win_text_height(wp, ..)` with `vcol_is_disp` false: the rows of the text from `start_vcol` (-1: the whole line) of `start_lnum` to
    /// `end_vcol` (-1: the whole line) of `end_lnum`, at most `max`; `end_lnum`, `end_vcol` and `fill` get where it stopped and the filler rows.
    pub(super) fn win_text_height(
        &self,
        start_lnum: i64,
        start_vcol: i64,
        end_lnum: &mut i64,
        end_vcol: &mut i64,
        fill: &mut i64,
        max: i64,
    ) -> i64 {
        let (width1, width2) = self.widths();
        let (width1, width2) = (width1.max(0) as i64, width2.max(0) as i64);
        // `plines_win_nofill(wp, lnum, false)`
        let nofill = |l: i64| -> i64 {
            if self.line_folded(l) && !self.decor_conceal_line(l as usize - 1, false) {
                1
            } else {
                self.height_to(l as usize - 1, usize::MAX) as i64
            }
        };
        // `extconceal_vcol_map`, raw to displayed, `cell` false.
        let disp = |l: i64, v: i64, to_disp: bool| {
            self.extconceal_vcol_map(l as usize - 1, v as usize, to_disp, false) as i64
        };
        let (mut height_sum_fill, mut height_cur_nofill, mut height_sum_nofill) =
            (0i64, 0i64, 0i64);
        let mut lnum = start_lnum;
        let mut cur_lnum = lnum;
        let mut cur_folded = false;
        if start_vcol >= 0 {
            let fold = self.has_folding(lnum);
            cur_folded = fold.is_some();
            let (first, next) = fold.unwrap_or((lnum, lnum));
            lnum = first;
            height_cur_nofill = nofill(lnum);
            height_sum_nofill += height_cur_nofill;
            // Rows are counted in displayed vcols.
            let start_disp = if cur_folded {
                start_vcol
            } else {
                disp(lnum, start_vcol, true)
            };
            let row_off = if start_disp < width1 || width2 <= 0 {
                0
            } else {
                1 + (start_disp - width1) / width2
            };
            height_sum_nofill -= row_off.min(height_cur_nofill);
            lnum = next + 1;
        }
        while lnum <= *end_lnum && height_sum_nofill + height_sum_fill < max {
            let fold = self.has_folding(lnum);
            cur_folded = fold.is_some();
            let (first, next) = fold.unwrap_or((lnum, lnum));
            lnum = first;
            height_sum_fill += self.win_fill(lnum as isize) as i64;
            height_cur_nofill = nofill(lnum);
            height_sum_nofill += height_cur_nofill;
            cur_lnum = lnum;
            lnum = next + 1;
        }
        let mut vcol_end = *end_vcol;
        let use_vcol = vcol_end >= 0 && lnum > *end_lnum;
        if use_vcol {
            height_sum_nofill -= height_cur_nofill;
            let end_disp = if cur_folded {
                vcol_end
            } else {
                disp(cur_lnum, vcol_end, true)
            };
            let row_off = if end_disp == 0 {
                0
            } else if end_disp <= width1 || width2 <= 0 {
                1
            } else {
                1 + (end_disp - width1 + width2 - 1) / width2
            };
            height_sum_nofill += row_off.min(height_cur_nofill);
        }
        if cur_folded {
            vcol_end = 0;
        } else {
            // `linetabsize_eol`
            let eol = self.win.opts.list
                && super::options::parse_listchars(&self.buf.opts.listchars)
                    .is_ok_and(|l| l.eol.is_some());
            let linesize = (self.linetabsize(cur_lnum as usize - 1) + usize::from(eol)) as i64;
            vcol_end = if use_vcol { vcol_end } else { i64::MAX }.min(linesize);
        }
        // Cut the end back to the row that reaches `max`, in displayed vcols, and report it in raw ones.
        let overflow = height_sum_nofill + height_sum_fill - max;
        if overflow > 0 && width2 > 0 {
            let mut end_disp = disp(cur_lnum, vcol_end, true);
            if end_disp > width2 {
                end_disp -= (end_disp - width1) % width2 + (overflow - 1) * width2;
                vcol_end = disp(cur_lnum, end_disp, false);
            }
        }
        *end_lnum = cur_lnum;
        *end_vcol = vcol_end;
        *fill = height_sum_fill;
        height_sum_fill + height_sum_nofill
    }

    /// `sms_marker_overlap(wp, extra2)`: the columns of the `<<<` marker that overlap the text, `extra2` the padding of the lines
    /// after the first (the width of the number column without `'cpoptions'` `n`).
    pub(super) fn sms_marker_overlap(&self, extra2: isize) -> isize {
        // No marker overlap with 'showbreak' (`wlv_put_linebuf`).
        if !self.sbr_text().is_empty() {
            return 0;
        }
        if self.win.opts.list
            && super::options::parse_listchars(&self.buf.opts.listchars)
                .is_ok_and(|l| l.prec.is_some())
        {
            return 1;
        }
        if extra2 > 3 { 0 } else { 3 - extra2 }
    }

    /// `cursor_correct_sms`: after a scroll with 'smoothscroll' the cursor is in the part of the top line that is shown.
    fn cursor_correct_sms(&mut self) {
        if !self.sms_on() || self.win.line != self.win.top {
            return;
        }
        let (so, h) = (self.so_value(), self.view_height());
        let (width1, width2) = self.widths();
        let mut so_cols = if so == 0 {
            0
        } else {
            width1 + (so - 1) * width2
        };
        let space_cols = (h - 1) * width2;
        let size = if so == 0 {
            0
        } else {
            // (`linetabsize_disp_eol`.)
            let eol = self.win.opts.list
                && super::options::parse_listchars(&self.buf.opts.listchars)
                    .is_ok_and(|l| l.eol.is_some());
            (self.linetabsize_disp(self.win.top) + usize::from(eol)) as isize
        };
        let skipcol = self.skipcol();
        if self.win.top == 0 && skipcol == 0 {
            // `'scrolloff'` is ignored at the top of the buffer.
            so_cols = 0;
        } else if so_cols > space_cols / 2 {
            // Not enough room: the cursor goes in the middle.
            so_cols = space_cols / 2;
        }
        // Not enough screen lines in the top line: `'scrolloff'` is ignored.
        while so_cols > size && so_cols - width2 >= width1 && width1 > 0 {
            so_cols -= width2;
        }
        if so_cols >= width1 && so_cols > size {
            so_cols -= width1;
        }
        let overlap = if skipcol == 0 {
            0
        } else {
            self.sms_marker_overlap(self.gutter() as isize - self.col_off2())
        };
        // With a non-zero `'scrolloff'` the marker overlap is ignored.
        let top = skipcol + if so_cols != 0 { so_cols } else { overlap };
        let bot = skipcol + width1 + (h - 1) * width2 - so_cols;
        // `validate_virtcol`: it also notices that the cursor line moved, which makes the top line valid no more.
        self.check_cursor_moved();
        // (Displayed vcols: the cells extmark-conceal hides are left out.)
        let mut col = self.cursor_disp_vcol(self.cursor_vcols()) as isize;
        let virtcol = col;
        if col < top {
            if col < width1 {
                col += width1;
            }
            while width2 > 0 && col < top {
                col += width2;
            }
        } else {
            while width2 > 0 && col >= bot {
                col -= width2;
            }
        }
        if col != virtcol {
            self.win.want_col = self.disp_vcol2vcol(self.win.line, col as usize);
            self.win.want_set = false;
            let at = self.coladvance(self.win.line, self.win.want_col);
            self.win.col = at;
            // `validate_virtcol` marked various things valid, but after moving the cursor they are worked out again.
            self.clear_valid(VALID_WROW | VALID_WCOL | VALID_CHEIGHT | VALID_CROW | VALID_VIRTCOL);
            // `coladvance` fails when the line does not reach the column.
            let (_, end, _) = self.cursor_vcols();
            let failed = self.win.want_col >= end;
            if failed
                && skipcol > 0
                && self.win.line + 1 < self.line_count()
                && (self.cursor_disp_vcol(self.cursor_vcols()) as isize) < skipcol + overlap
            {
                // The cursor is still not visible: it goes to the next line.
                self.win.line += 1;
                self.win.col = 0;
                self.win.want_col = 0;
            }
        }
    }

    /// `get_scroll_overlap`: the lines a page scroll moves, so that two lines of the screen stay.
    fn get_scroll_overlap(&mut self, forward: bool) -> isize {
        let (h, nl) = (self.view_height(), self.nlines());
        let min_height = h - 2;
        self.validate_botline();
        let botline = self.win.view.botline;
        let top = self.win.top as isize + 1;
        if (!forward && top == 1) || (forward && botline > nl) {
            return min_height + 2;
        }
        let mut loff = LineOff {
            lnum: if forward { botline } else { top - 1 },
            fill: 0,
            height: 0,
        };
        loff.fill = self.win_fill(loff.lnum + isize::from(!forward))
            - if forward {
                self.win.view.filler_rows
            } else {
                self.win.topfill as isize
            };
        loff.height = if loff.fill > 0 {
            1
        } else {
            self.plines(loff.lnum)
        };
        let step = |e: &Self, l: &mut LineOff| {
            if forward {
                e.topline_back(l)
            } else {
                e.botline_forw(l)
            }
        };
        let h1 = loff.height;
        if h1 > min_height {
            return min_height + 2;
        }
        step(self, &mut loff);
        let h2 = loff.height;
        if h2 == MAXCOL || h2 + h1 > min_height {
            return min_height + 2;
        }
        step(self, &mut loff);
        let h3 = loff.height;
        if h3 == MAXCOL || h3 + h2 > min_height {
            return min_height + 2;
        }
        step(self, &mut loff);
        let h4 = loff.height;
        if h4 == MAXCOL || h4 + h3 + h2 > min_height || h3 + h2 + h1 > min_height {
            min_height + 1
        } else {
            min_height
        }
    }

    /// `scroll_with_sms`: scrolls `count` lines with 'smoothscroll', and goes on until no part of the top line is skipped.
    /// `curscount` is changed when that scrolled a different amount.
    fn scroll_with_sms(&mut self, forward: bool, count: isize, curscount: &mut isize) -> bool {
        let (prev_sms, prev_skip, prev_top, prev_fill) = (
            self.sms_p(),
            self.win.top_sub,
            self.win.top,
            self.win.topfill,
        );
        let transient = self.sms;
        self.sms = true;
        self.scroll_redraw(forward, count as usize);
        // Not smoothscrolling but a line is partly shown: scrolling goes on until it is whole.
        if !prev_sms && self.win.top_sub > 0 && self.sms_on() {
            let (w1, w2) = self.widths();
            let mut fixdir = forward;
            // The direction is reversed when the top line changed already; one more line backwards, to use up the skipped part.
            if (self.win.top as isize - prev_top as isize).abs() > isize::from(!forward) {
                fixdir = !forward;
            }
            let skipcol = self.skipcol();
            let mut n = 1 + (skipcol - w1 - 1) / w2;
            if fixdir {
                n = 1 + (self.linetabsize(self.win.top) as isize - skipcol - w1 + w2 - 1) / w2;
            }
            self.scroll_redraw(fixdir, n.max(0) as usize);
            *curscount += n * if fixdir == forward { 1 } else { -1 };
        }
        self.sms = transient;
        self.win.top != prev_top || self.win.top_sub != prev_skip || self.win.topfill != prev_fill
    }

    /// `textpos2screenpos(wp, pos, .., false)` for window `id`: the screen row and the start, cursor and end columns (from 1) of the
    /// char at byte `col` of line `lnum` (from 1); zeros when it is not shown. `w_botline` is the one the window keeps.
    pub(super) fn textpos2screenpos(
        &mut self,
        id: usize,
        lnum: i64,
        col: usize,
    ) -> (i64, i64, i64, i64) {
        let above = self.above_of(id).max(0) as usize;
        let float_h = self
            .window_by_id(id)
            .and_then(|w| w.float)
            .map(|g| g.height.saturating_sub(above));
        let r = if let Some(g) = self.window_by_id(id).and_then(|w| w.float) {
            // `w_winrow + w_winrow_off`, `w_wincol + w_wincol_off`: the first cell of the text of the float.
            Rect {
                x: (g.col + g.adj[3] as i64).max(0) as usize,
                y: (g.row + g.adj[0] as i64 + above as i64).max(0) as usize,
                w: g.width,
                h: g.height,
            }
        } else {
            let Some(r) = self
                .win_rects()
                .into_iter()
                .find(|(w, _)| *w == id)
                .map(|(_, r)| r)
            else {
                return (0, 0, 0, 0);
            };
            r
        };
        self.with_window(id, |e| {
            let (top, botline) = (e.win.top as i64 + 1, e.win.view.botline as i64);
            let (mut row, mut visible, mut folded) = (0, false, false);
            if lnum >= top && lnum <= botline {
                let mut first = lnum;
                if let Some((f, _)) = e.has_folding(lnum) {
                    (folded, first) = (true, f);
                }
                row = e.plines_m_win(top as isize, first as isize - 1, isize::MAX) as i64
                    - e.skip_rows() as i64;
                // The filler rows of the line itself (the top line shows `w_topfill` of them).
                row += e.fill_rows(first as isize) as i64;
                visible = true;
            }
            let (mut scol, mut ccol, mut ecol, mut coloff) = (0, 0, 0, 0);
            if visible && lnum > 0 && lnum <= e.line_count() as i64 {
                let off = e.gutter() as i64;
                if folded {
                    row += r.y as i64 + 1;
                    coloff = r.x as i64 + 1 + off;
                } else {
                    // `getvcol`: the cells of the char, the cursor on the last one of a Tab; past the end the NUL, one cell.
                    let text = e.buf.doc.text().line(lnum as usize - 1);
                    let inl = e.inline_of(lnum as usize - 1);
                    // `GETVCOL_DISP`: the cells extmark-conceal hides are not displayed vcols.
                    let conc = e.extconceal_spans(lnum as usize - 1);
                    let (tabs, w) = (
                        graphemes::Tabs {
                            inl: &inl,
                            conc: &conc,
                            ..e.buf.opts.tabs()
                        },
                        e.wrap_w(),
                    );
                    let mut end = 0;
                    let mut found = None;
                    for c in graphemes::cells(&text, 0, 0, tabs, w, usize::MAX) {
                        if c.a <= col && col < c.e {
                            found = Some(c);
                            break;
                        }
                        end = c.end();
                    }
                    (scol, ccol, ecol) = match found {
                        Some(c) => {
                            // (The cursor sits at the end of a Tab, unless extmark-conceal hides or replaces it.)
                            let tab = text[c.a..].starts_with('\t')
                                && !e.win.opts.list
                                && super::conceal::ext_span_at(&conc, c.a).is_none();
                            // (`virt_text_cursor_off`: in Normal mode the cursor is after the inline text of a char.)
                            (
                                c.cursor_start() as i64,
                                if tab {
                                    c.end() as i64 - 1
                                } else {
                                    (c.cursor_start() + c.vleft + c.vright) as i64
                                },
                                c.end() as i64 - 1,
                            )
                        }
                        None => {
                            let (vl, vr) = tabs.virt_at(text.len());
                            (end as i64, end as i64, (end + vl + vr) as i64)
                        }
                    };
                    // A char fully hidden by extmark-conceal ends where it starts.
                    ecol = ecol.max(scol);
                    // The cursor's row: inline virtual text or a Tab may start the char on a row above, or left of the window. Then `x` is the
                    // row's first cell.
                    let vw = r.w as i64;
                    let mut x = ccol + off;
                    let width = vw - off + e.col_off2() as i64;
                    let mut row_vcol = e.win.left as i64;
                    if e.win.opts.wrap && x >= vw && width > 0 {
                        let rowoff = (x - vw) / width + 1;
                        x -= rowoff * width;
                        row += rowoff;
                        row_vcol += rowoff * width - e.col_off2() as i64;
                    }
                    x -= e.win.left as i64;
                    scol = scol.max(row_vcol);
                    if x >= 0 && x < vw && row >= 0 && row < float_h.unwrap_or(e.win.rows) as i64 {
                        coloff = x - ccol + r.x as i64 + 1;
                        row += r.y as i64 + 1;
                    } else {
                        (scol, ccol, ecol, row) = (0, 0, 0, 0);
                    }
                }
            }
            (row, scol + coloff, ccol + coloff, ecol + coloff)
        })
    }

    /// The rows of lines `first` to `last` (from 1), at most `max` (`plines_m_win`).
    fn plines_m_win(&self, first: isize, last: isize, max: isize) -> isize {
        let (mut count, mut first) = (0, first);
        while first <= last && count < max {
            // A closed fold is one row (`plines_win_full` with its last line).
            let (n, next, _) = self.plines_full(first as i64, false);
            count += n as isize;
            first = next as isize + 1;
        }
        // The filler lines below the last line.
        if first == self.nlines() + 1 {
            count += self.win_fill(first);
        }
        count.min(max)
    }

    /// `pagescroll(dir, count, half)`: `Ctrl+F`, `Ctrl+B` and, with `half`, `Ctrl+D`, `Ctrl+U` (`count` is 0 without one). False when
    /// neither the window nor the cursor moved.
    pub(super) fn pagescroll(&mut self, forward: bool, count: usize, half: bool) -> bool {
        let (nl, h) = (self.nlines(), self.view_height());
        let (prev_col, prev_want, prev_line) = (
            self.win.col,
            (self.win.want_col, self.win.want_set),
            self.win.line,
        );
        let mut did_move = false;
        if half {
            // Scroll `count`, 'scroll' or the window height lines.
            if count != 0 {
                self.win.opts.scroll = h.min(count as isize) as usize;
            }
            let mut count = h.min(self.win.opts.scroll as isize);
            let mut curscount = count;
            let top = self.win.top as isize + 1;
            // The end of the buffer is not shown more than it was.
            if forward && (top + h + count > nl || self.win_lines_concealed()) {
                // (`plines_correct_topline`: `plines_full` counts the filler lines of the top line that are shown only.)
                let mut n =
                    self.plines_full(top as i64, false).0 as isize - self.skip_rows() as isize;
                if n - count < h && top < nl {
                    n += self.plines_m_win(top + 1, nl, h + count);
                }
                if n < h + count {
                    count = n - h;
                }
            }
            // Scroll the window unless it is at the end of the buffer.
            if count > 0 {
                did_move = self.scroll_with_sms(forward, count, &mut curscount);
                (
                    self.win.line,
                    self.win.col,
                    (self.win.want_col, self.win.want_set),
                ) = (prev_line, prev_col, prev_want);
            }
            // The cursor moves the same amount of screen rows.
            if self.win.opts.wrap {
                let (pos, _) = self.screengo(forward, curscount.max(0) as usize, true);
                (self.win.line, self.win.col) = pos;
                self.adjust_skipcol();
            } else if forward {
                self.win.line =
                    self.cursor_down_inner(self.win.line, curscount.max(0) as usize, true);
            } else {
                self.win.line =
                    self.cursor_up_inner(self.win.line, curscount.max(0) as usize, true);
            }
        } else {
            // Scroll `count` times a window height less two.
            // 'window' (when it is not the whole screen and there is one window) says how many lines a page is.
            let window = self.global_opts.window as isize;
            let rows = self.term_rows as isize;
            let page = if self.window_ids().len() == 1 && window > 0 && window < rows - 1 {
                (window - 2).max(1)
            } else {
                self.get_scroll_overlap(forward)
            };
            let mut cnt = count.max(1) as isize * page;
            did_move = self.scroll_with_sms(forward, cnt, &mut cnt);
            if did_move {
                // The cursor goes to the top or the bottom of the window.
                self.validate_botline();
                let lnum = if forward {
                    self.win.top as isize + 1
                } else {
                    self.win.view.botline - 1
                };
                self.win.line = lnum.max(1) as usize - 1;
            }
        }
        if self.so_value() > 0 {
            self.cursor_correct();
        }
        // Move the cursor to the first line of a closed fold.
        self.fold_adjust_cursor();
        did_move = did_move || prev_col != self.win.col || prev_line != self.win.line;
        if !did_move {
            self.beep_flush();
        } else if !self.sms_p() {
            self.line_wanted_col(self.win.line);
        }
        did_move
    }

    /// `update_topline_cursor`: what `:normal` does before each command and at its end.
    pub(super) fn update_topline_cursor(&mut self) {
        self.update_topline();
        if !self.win.opts.wrap {
            self.validate_cursor();
        }
        self.update_curswant();
    }

    /// `set_topline`: the top line is put on `lnum` (from 1); the top line is checked again for `'scrolloff'`.
    pub(super) fn set_topline(&mut self, lnum: isize) {
        let (prev, nl) = (self.win.top as isize + 1, self.nlines());
        // `w_botline` is approximated.
        self.win.view.botline = (self.win.view.botline + lnum - prev).min(nl + 1);
        self.win.top = lnum as usize - 1;
        // The filler lines are kept when the top line did not change.
        if lnum != prev {
            self.win.topfill = 0;
        }
        self.clear_valid(VALID_WROW | VALID_CROW | VALID_BOTLINE | VALID_TOPLINE);
    }

    /// `changed_cline_bef_curs`: the change is before the cursor in its line.
    pub(super) fn changed_cline_bef_curs(&mut self) {
        self.clear_valid(
            VALID_WROW | VALID_WCOL | VALID_VIRTCOL | VALID_CROW | VALID_CHEIGHT | VALID_TOPLINE,
        );
    }

    /// `invalidate_botline_win`.
    pub(super) fn clear_botline(&mut self) {
        self.clear_valid(VALID_BOTLINE | VALID_BOTLINE_AP);
    }

    /// `changed_window_setting`: the cursor position, the bottom line and the top line are worked out again.
    pub(super) fn changed_window_setting(&mut self) {
        self.clear_valid(
            VALID_WROW
                | VALID_WCOL
                | VALID_VIRTCOL
                | VALID_CROW
                | VALID_CHEIGHT
                | VALID_BOTLINE
                | VALID_BOTLINE_AP
                | VALID_TOPLINE,
        );
    }

    /// `coladvance(curwin, wcol)` for the wanted virtual column: whether it was reached (`FAIL` when the line ends before it).
    fn coladvance_to(&mut self, wcol: isize) -> bool {
        let line = self.win.line;
        let wanted = wcol.max(0) as usize;
        self.win.col = self.coladvance(line, wanted);
        // `OK` only when the character it landed on starts at the column wanted.
        wcol >= 0 && self.vcols_at((line, self.win.col)).0 as isize >= wcol
    }

    /// `set_leftcol`: the first column shown of a window that does not wrap; the cursor moves to stay in what is shown. True when the
    /// cursor moved.
    pub(super) fn set_leftcol(&mut self, leftcol: usize) -> bool {
        // Quickly out when nothing changes.
        if self.win.left == leftcol {
            return false;
        }
        self.win.left = leftcol;
        self.clear_valid(
            VALID_WROW | VALID_WCOL | VALID_VIRTCOL | VALID_CROW | VALID_CHEIGHT | VALID_TOPLINE,
        );
        let (left, siso) = (leftcol as isize, self.siso_value());
        let lastcol = left + self.win.text_w as isize - 1;
        let mut retval = false;
        // The cursor right or left of the screen goes to the last or the first visible character.
        // `validate_virtcol`: it also notices that the cursor line or the skipped part moved, which makes `w_botline` stale.
        self.check_cursor_moved();
        let virtcol = self.cursor_vcols().2 as isize;
        if virtcol > lastcol - siso {
            retval = true;
            self.coladvance_to(lastcol - siso);
        } else if virtcol < left + siso {
            retval = true;
            self.coladvance_to(left + siso);
        }
        // The start of the character under the cursor is not on the screen: the cursor goes one character on, and when there is none
        // the first column is moved instead.
        let (s, e, _) = self.cursor_vcols();
        let (s, e) = (s as isize, e as isize - 1);
        if e > lastcol {
            retval = true;
            self.coladvance_to(s - 1);
        } else if s < left {
            retval = true;
            if !self.coladvance_to(e + 1) {
                self.win.left = s as usize;
                self.clear_valid(
                    VALID_WROW
                        | VALID_WCOL
                        | VALID_VIRTCOL
                        | VALID_CROW
                        | VALID_CHEIGHT
                        | VALID_TOPLINE,
                );
            }
        }
        if retval {
            self.win.want_set = true;
        }
        retval
    }

    /// `scroll_line_len`: the virtual column of the last character of line `lnum` (from 1): how far the line can be scrolled.
    fn scroll_line_len(&self, lnum: isize) -> isize {
        let line = lnum as usize - 1;
        let n = self.line_chars(line);
        if n == 0 {
            0
        } else {
            self.vcols_at((line, n - 1)).0 as isize
        }
    }

    /// `find_longest_lnum`: the line with the longest scroll length among those shown, the nearest to the cursor when equal.
    fn find_longest_lnum(&self) -> isize {
        let (top, bot, cur) = (
            self.win.top as isize + 1,
            self.win.view.botline,
            self.win.line as isize + 1,
        );
        if top <= cur && bot > cur && bot <= self.nlines() + 1 {
            let (mut ret, mut max) = (0, 0);
            for lnum in top..bot {
                let len = self.scroll_line_len(lnum);
                if len > max {
                    (max, ret) = (len, lnum);
                } else if len == max && (lnum - cur).abs() < (ret - cur).abs() {
                    ret = lnum;
                }
            }
            ret
        } else {
            cur
        }
    }

    /// `do_mousescroll_horiz`: the window that does not wrap is scrolled to `leftcol`.
    fn do_mousescroll_horiz(&mut self, leftcol: usize) -> bool {
        if self.win.opts.wrap || self.win.left == leftcol {
            return false;
        }
        // The cursor line is too short for the new first column: the cursor goes to the longest line shown.
        if leftcol as isize > self.scroll_line_len(self.win.line as isize + 1) {
            self.win.line = (self.find_longest_lnum().max(1) - 1) as usize;
            self.win.col = 0;
        }
        self.set_leftcol(leftcol)
    }

    /// `do_mousescroll`: a turn of the wheel. `down` is the wheel towards the user (`MSCR_UP`: the window scrolls up), `vertical` its
    /// direction, `fast` Shift or Ctrl; `hor` and `ver` are `'mousescroll'`.
    pub(super) fn do_mousescroll(
        &mut self,
        kind: crate::keys::MouseEventKind,
        fast: bool,
        ver: usize,
        hor: usize,
    ) {
        use crate::keys::MouseEventKind as K;
        match kind {
            K::ScrollDown | K::ScrollUp => {
                let down = kind == K::ScrollDown;
                if fast && matches!(self.mode, super::Mode::Normal | super::Mode::Visual(_)) {
                    // A whole page.
                    self.pagescroll(down, 1, false);
                } else {
                    self.validate_botline();
                    let count = if fast {
                        (self.win.view.botline - (self.win.top as isize + 1)).max(0) as usize
                    } else {
                        ver
                    };
                    if count > 0 {
                        self.scroll_redraw(down, count);
                    }
                }
            }
            _ => {
                let step = if fast {
                    self.win.text_w + self.gutter()
                } else {
                    hor
                };
                let left = if kind == K::ScrollRight {
                    self.win.left + step
                } else {
                    self.win.left.saturating_sub(step)
                };
                self.do_mousescroll_horiz(left);
            }
        }
    }

    /// `win_comp_scroll`: 'scroll' is half the height of the window when the height changes.
    pub(super) fn comp_scroll(&mut self) {
        self.win.opts.scroll = (self.win.rows / 2).max(1);
    }

    /// `changed_common` for the windows that show the buffer: what an edit at line `lnum` (from 0), column `col`, that adds `xtra`
    /// lines (negative: removes) makes of what they know of the cursor and the bottom line. `text` is the text after the edit.
    pub(super) fn changed_common(
        &mut self,
        lnum: usize,
        lnume: usize,
        col: usize,
        xtra: isize,
        joined: bool,
        text: &Text,
    ) {
        let id = self.buf.id;
        // `do_join` and `op_delete` move the cursor to the first line they delete while `del_lines` reports it: `changed_cline_bef_curs`.
        if joined && xtra < 0 && self.win.view.text.is_some() {
            self.win.view.valid &= !(VALID_WROW
                | VALID_WCOL
                | VALID_VIRTCOL
                | VALID_CROW
                | VALID_CHEIGHT
                | VALID_TOPLINE);
        }
        // `w_skipcol` goes when the top line became too short to show anything past it (`change.c`).
        let last = lnume as isize + xtra - 1;
        // The width of a line does not depend on the window but on the buffer's tabs, so the current window's measure serves all.
        let len_of = |e: &Self, top: usize| {
            if top < e.line_count() {
                e.linetabsize(top) as isize
            } else {
                0
            }
        };
        // The length is read only where `reset` needs it (a top line that is cut by `w_skipcol` and was edited): measuring a line takes the
        // whole of it, and typing in a line of megabytes must not do that at every key.
        let needs_len =
            |top: usize, sub: isize| sub > 0 && top >= lnum && top < lnume && last >= top as isize;
        let tops: Vec<(usize, isize)> = self
            .windows
            .iter()
            .filter(|w| w.buf == id)
            .map(|w| (w.top, w.top_sub))
            .collect();
        let lens: Vec<isize> = tops
            .iter()
            .map(|&(t, sub)| {
                if needs_len(t, sub) {
                    len_of(self, t)
                } else {
                    0
                }
            })
            .collect();
        let cur_len = if needs_len(self.win.top, self.win.top_sub) {
            len_of(self, self.win.top)
        } else {
            0
        };
        let reset = |top: usize, len: isize, sub: isize, skip: isize| {
            sub > 0 && (last < top as isize || (top >= lnum && top < lnume && len <= skip))
        };
        let wrap = self.win.opts.wrap;
        let skip = |sub: isize| if wrap { sub } else { 0 };
        if reset(
            self.win.top,
            cur_len,
            self.win.top_sub,
            skip(self.win.top_sub),
        ) {
            self.win.top_sub = 0;
        }
        for (k, win) in self.windows.iter_mut().filter(|w| w.buf == id).enumerate() {
            if reset(win.top, lens[k], win.top_sub, skip(win.top_sub)) {
                win.top_sub = 0;
            }
        }
        let apply = |line: usize, ccol: usize, v: &mut View| {
            // Whatever the edit does not touch keeps what it has; the text it was worked out for is the new one.
            if v.text.is_none() {
                return;
            }
            if line > lnum {
                // `changed_line_abv_curs_win`
                v.valid &= !(VALID_WROW
                    | VALID_WCOL
                    | VALID_VIRTCOL
                    | VALID_CROW
                    | VALID_CHEIGHT
                    | VALID_TOPLINE);
            } else if line == lnum && ccol >= col {
                // `changed_cline_bef_curs`
                v.valid &= !(VALID_WROW
                    | VALID_WCOL
                    | VALID_VIRTCOL
                    | VALID_CROW
                    | VALID_CHEIGHT
                    | VALID_TOPLINE);
            }
            if v.botline > lnum as isize {
                v.valid &= if xtra < 0 {
                    !(VALID_BOTLINE | VALID_BOTLINE_AP)
                } else {
                    !VALID_BOTLINE
                };
            }
            v.text = Some(text.clone());
        };
        let (line, c) = (self.win.line, self.win.col);
        apply(line, c, &mut self.win.view);
        for w in self.windows.iter_mut().filter(|w| w.buf == id) {
            let (line, c) = (w.line, w.col);
            apply(line, c, &mut w.view);
        }
    }

    /// A turn of the wheel over window `id`: `do_mousescroll` with the window made the current one for it (`nv_mousescroll`,
    /// `ins_mousescroll`); in Insert mode a cursor that moved ends the insert as a cursor key does (`start_arrow`).
    pub(super) fn wheel_at(&mut self, id: usize, kind: crate::keys::MouseEventKind, fast: bool) {
        let (ver, hor) = super::mouse::parse_scroll(&self.buf.opts.mousescroll).unwrap_or((3, 6));
        let orig = (self.win.line, self.win.col);
        self.with_window(id, |e| e.do_mousescroll(kind, fast, ver, hor));
        if matches!(self.mode, super::Mode::Insert) && (self.win.line, self.win.col) != orig {
            self.start_arrow(orig, true);
        }
    }

    /// The wheel key number `n` (`parse::WHEEL_KEY`) in Normal, Visual or Insert mode: the window at the last place of the mouse
    /// scrolls (`nv_mousescroll`, `ins_mousescroll`: `mouse_find_win_inner`; none there, nothing does).
    pub(super) fn wheel_key(&mut self, n: u8) {
        use crate::keys::MouseEventKind as K;
        if !matches!(
            self.mode,
            super::Mode::Normal | super::Mode::Visual(_) | super::Mode::Insert
        ) {
            return;
        }
        let kind = [K::ScrollUp, K::ScrollDown, K::ScrollLeft, K::ScrollRight][usize::from(n % 4)];
        let (x, y) = self.mouse_place();
        let Some((id, _, _)) = self.locate(x, y) else {
            return;
        };
        // `insert_check`: before a key Insert mode flags the column wanted for a new update and, with no repeat pending, takes it.
        if matches!(self.mode, super::Mode::Insert) {
            self.win.want_set |= !self.arrow_used;
            if self.insert_repeat.0 <= 1 {
                self.update_curswant();
            }
        }
        self.wheel_at(id, kind, n >= 4);
    }

    /// `adjust_skipcol`: after the cursor column changed on the top line, the part skipped of it ('smoothscroll') keeps the cursor in
    /// view (not under the `<<<` marker, `'scrolloff'` rows from the edges).
    pub(super) fn adjust_skipcol(&mut self) {
        if !self.sms_on() || self.win.line != self.win.top {
            return;
        }
        let h = self.view_height();
        let (width1, width2) = self.widths();
        let so = self.so_value();
        let scrolloff_cols = if so == 0 {
            0
        } else {
            width1 + (so - 1) * width2
        };
        self.validate_cheight();
        if self.win.view.cline_height == h
            && (self.height_to(self.win.top, usize::MAX) as isize) <= h
        {
            // The line just fits in the window.
            self.win.top_sub = 0;
            return;
        }
        let virtcol = self.cursor_vcols().2 as isize;
        let overlap =
            self.sms_marker_overlap(self.win.text_w as isize + self.gutter() as isize - width2);
        let mut skipcol = self.skipcol();
        let mut scrolled = false;
        while skipcol > 0 && virtcol < skipcol + overlap + scrolloff_cols {
            skipcol -= if skipcol >= width1 + width2 {
                width2
            } else {
                width1
            };
            scrolled = true;
        }
        if scrolled {
            self.win.top_sub = skipcol;
            self.check_cursor_moved();
            return;
        }
        let mut col = virtcol + scrolloff_cols;
        // Not 'scrolloff' beyond the height of the text line.
        if scrolloff_cols > 0 {
            let size = self.linetabsize(self.win.top) as isize;
            let size = width1 + width2 * ((size - width1 + width2 - 1) / width2);
            while col > size {
                col -= width2;
            }
        }
        col -= skipcol;
        let mut row = 0;
        if col >= width1 {
            col -= width1;
            row += 1;
        }
        if col > width2 {
            row += col / width2;
        }
        if row >= h {
            if skipcol == 0 {
                skipcol += width1;
                row -= 1;
            }
            if row >= h {
                skipcol += (row - h) * width2;
            }
            self.win.top_sub = skipcol;
        }
    }
}
