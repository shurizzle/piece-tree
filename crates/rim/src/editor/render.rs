//! Screen layout (`Frame`) and drawing with crossterm.

use std::{
    io::{self, Write},
    mem,
    ops::Range,
    rc::Rc,
    time::{Duration, Instant},
};

use crossterm::{
    cursor::{self, SetCursorStyle},
    queue,
    style::{Attribute, Color, Print, SetAttribute, SetBackgroundColor, SetForegroundColor},
    terminal::{self, ClearType},
};
use unicode_width::UnicodeWidthChar;

use super::{
    Editor, Mode, VKind, graphemes,
    highlight::{self as hl, Attrs},
    layout::{LONG_LINE, Rows},
    messages::Level,
    registers::osc52,
    search, sorted,
    windows::Rect,
};

/// The `fold:` item of `'fillchars'`.
const FILL_FOLD: char = '\u{b7}';
/// The `foldopen:`, `foldclose:` and `foldsep:` items.
const FILL_FOLDOPEN: char = '-';
const FILL_FOLDCLOSED: char = '+';
const FILL_FOLDSEP: char = '\u{2502}';

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Style {
    Plain,
    /// Line number of the cursor line (`CursorLineNr`).
    CurrentNumber,
    /// Other line numbers (`LineNr`).
    Number,
    /// A closed fold (`Folded`) and the fold column (`FoldColumn`).
    Folded,
    FoldColumn,
    /// The fold column of the cursor line with 'cursorline' (`CursorLineFold`, `use_cursor_line_highlight`).
    CursorFoldColumn,
    /// Visual selection (`Visual`).
    Reverse,
    /// Search match, hlsearch and incsearch (`Search`).
    Match,
    /// Syntax highlight: what the capture's group draws.
    Syntax(hl::Style),
    /// The `StatusLine` of the wildmenu row, and the `│` between windows (`VertSplit`).
    Status,
    Split,
    /// Message row: errors (`ErrorMsg`), warnings (`WarningMsg`), the mode (`ModeMsg`) and the hit-enter prompt (`MoreMsg`).
    ErrorMsg,
    WarningMsg,
    ModeMsg,
    MoreMsg,
    /// The completion menu: its items, the selected one, the scroll bar and its thumb (`Pmenu`, `PmenuSel`, `PmenuSbar`, `PmenuThumb`), and the one-row menu's selection (`WildMenu`).
    Pmenu,
    PmenuSel,
    PmenuSbar,
    PmenuThumb,
    WildMenu,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct Span {
    pub style: Style,
    pub text: String,
}

/// One screen: text rows then the status row, cursor cell and shape.
pub struct Frame {
    pub rows: Vec<Vec<Span>>,
    pub cursor: (usize, usize),
    pub bar: bool,
    /// Rows drawn on the cursor line background (`cursorline`); padded to the full width so the
    /// background spans them.
    pub cursor_line: Option<Range<usize>>,
    /// Columns of the current window, where `cursor_line` applies.
    pub cursor_cols: Range<usize>,
    /// The interface groups of `:highlight`, resolved.
    pub ui: hl::Ui,
    /// Text to copy to the system clipboard (OSC 52).
    pub clipboard: Option<String>,
}

/// Rows of one window, its cursor cell and the rows of its cursor line.
pub(super) struct Pane {
    rows: Vec<Vec<Span>>,
    pub cursor: (usize, usize),
    cursor_rows: Range<usize>,
}

impl Editor {
    /// Cells of a line inside a Visual block (`oap->start_vcol..=end_vcol`, to the end of the line after `$`), when the
    /// window shows one. A Tab is drawn cell by cell, any other char whole when one of its cells is inside.
    fn block_cells(&self) -> Option<(Range<usize>, Range<usize>)> {
        let Mode::Visual(VKind::Block) = self.mode else { return None };
        let op = self.block_oparg(super::block::BOp::Yank);
        let end = if op.is_max { usize::MAX } else { op.end_vcol.max(0) as usize + 1 };
        Some((op.start.0..op.end.0 + 1, op.start_vcol.max(0) as usize..end))
    }

    /// Cluster range of `line` inside the Visual selection; `len` stands for the line break.
    fn selection(&self, line: usize) -> Range<usize> {
        if let (Mode::Confirm, Some(c)) = (&self.mode, &self.confirm) {
            let (a, b) = (self.pos_of(c.cur.start), self.pos_of(c.cur.end));
            if line < a.0 || line > b.0 {
                return 0..0;
            }
            let start = if line == a.0 { a.1 } else { 0 };
            return start..if line == b.0 { b.1 } else { self.line_chars(line) + 1 };
        }
        let Mode::Visual(kind) = self.mode else { return 0..0 };
        let (a, b) = sorted(self.anchor, (self.win.line, self.win.col));
        if line < a.0 || line > b.0 {
            return 0..0;
        }
        let len = self.line_chars(line);
        match kind {
            VKind::Line => 0..len + 1,
            // Drawn by cells (`block_cells`).
            VKind::Block => 0..0,
            VKind::Char => {
                let start = if line == a.0 { a.1 } else { 0 };
                let end = if line == b.0 { b.1 + 1 } else { len + 1 };
                start..end
            }
        }
    }

    /// Pattern to highlight: the one being typed (incsearch), else the last search (hlsearch).
    fn highlight(&self) -> Option<Rc<piece_tree::Regex>> {
        match &self.mode {
            Mode::Search(_) => self.inc_search.as_ref().map(|s| s.re.clone()),
            _ if self.hl && self.buf.opts.hlsearch => self.last_search.as_ref().map(|s| s.re.clone()),
            _ => None,
        }
    }

    /// Highlighted ranges per line of `lines` (`search::visible_matches`), kept while the text, the
    /// pattern and the lines stay the same: scrolling aside, most frames only move the cursor.
    fn matches_in(&self, re: &Rc<piece_tree::Regex>, lines: Range<usize>) -> Rc<Vec<Vec<Range<usize>>>> {
        let text = self.buf.doc.text();
        let mut cache = self.win.match_cache.borrow_mut();
        if let Some((t, r, l, m)) = &*cache
            && t.ptr_eq(text)
            && Rc::ptr_eq(r, re)
            && *l == lines
        {
            return m.clone();
        }
        let m = Rc::new(search::visible_matches(text, re, lines.clone()));
        *cache = Some((text.clone(), re.clone(), lines, m.clone()));
        m
    }

    /// Wrap width of the last frame, `usize::MAX` without `wrap` (a line is then one row).
    /// `win_fdccol_count`: the width of the fold column, 'foldcolumn' (`auto:N`: as deep as the folds go, at most N).
    pub(super) fn fdc_count(&self) -> usize {
        let fdc = &self.win.opts.fold.column;
        if let Some(rest) = fdc.strip_prefix("auto") {
            let max = rest.strip_prefix(':').and_then(|n| n.bytes().next()).map_or(1, |d| usize::from(d.saturating_sub(b'0')));
            return max.min(self.win.fold.deepest_nesting().max(0) as usize);
        }
        fdc.bytes().next().map_or(0, |d| usize::from(d.saturating_sub(b'0')))
    }

    /// The char `'fillchars'` gives for `item` in this window: its own value, else the global one when it has none.
    pub(super) fn fillchar_pub(&self, item: &str, default: char) -> char {
        self.fillchar(item, default)
    }

    fn fillchar(&self, item: &str, default: char) -> char {
        let w = &self.win.opts.fillchars;
        super::options::fillchar(if w.is_empty() { &self.global_opts.fillchars } else { w }, item, default)
    }

    /// The columns before the text: the fold column and the number column.
    pub(super) fn gutter_cols(&self, lines: usize, rows: usize) -> usize {
        self.lead_cols() + self.num_cols(lines, rows)
    }

    /// The number column of `win_col_off` (`number_width`, and the blank after it): with a 'statuscolumn' the width of its format.
    pub(super) fn num_cols(&self, lines: usize, rows: usize) -> usize {
        if self.win.opts.fold.statuscolumn.is_empty() { gutter_width(&self.win.opts, lines, rows, self.sign_num_min()) } else { self.stc_number_width(lines, rows) }
    }

    /// The columns before the number column: the fold column and the sign column.
    pub(super) fn lead_cols(&self) -> usize {
        self.fdc_count() + self.sign_cells()
    }

    /// The group of the fold column of a line: `CursorLineFold` on the cursor line of the current window with 'cursorline'.
    fn fold_column_style(&self, on_cursor: bool) -> Style {
        if self.win.opts.cursorline && on_cursor { Style::CursorFoldColumn } else { Style::FoldColumn }
    }

    /// `fill_foldcolumn`: the `fdc` cells of the fold column of line `lnum` (from 1): `-` where a fold starts, `+` on a closed one,
    /// `|` inside, digits when the column is too narrow for the nesting.
    pub(super) fn fold_column_text(&self, lnum: i64, fdc: usize) -> String {
        self.fold_column_text_for(lnum, lnum, fdc)
    }

    /// `fill_foldcolumn` of the fold info of line `info_lnum`, for the line `lnum` (the fold starts in it when they are the same).
    pub(super) fn fold_column_text_for(&self, info_lnum: i64, lnum: i64, fdc: usize) -> String {
        let info = self.fold_info(info_lnum);
        let (fdc, level) = (fdc as i64, info.level);
        let closed = level != 0 && info.lines > 0;
        // A column that is too narrow starts at the lowest level that fits.
        let first_level = (level - fdc - i64::from(closed) + 1).max(1);
        let closedcol = fdc.min(level);
        let (open_c, closed_c, sep_c) = (self.fillchar("foldopen", FILL_FOLDOPEN), self.fillchar("foldclose", FILL_FOLDCLOSED), self.fillchar("foldsep", FILL_FOLDSEP));
        let inner_c = Some(self.fillchar("foldinner", '\0')).filter(|&c| c != '\0');
        (0..fdc)
            .map(|i| {
                if i >= level {
                    ' '
                } else if i == closedcol - 1 && closed {
                    closed_c
                } else if info.lnum == lnum && first_level + i >= info.low_level {
                    open_c
                } else if first_level == 1 {
                    sep_c
                } else if let Some(inner) = inner_c {
                    inner
                } else if first_level + i <= 9 {
                    char::from(b'0' + (first_level + i) as u8)
                } else {
                    '>'
                }
            })
            .collect()
    }

    /// `get_cursor_rel_lnum`: lines from the cursor line, a closed fold counting as one (negative above the cursor).
    pub(super) fn rel_lnum_pub(&self, line: usize) -> i64 {
        self.rel_lnum(line)
    }

    fn rel_lnum(&self, line: usize) -> i64 {
        let (cursor, mut lnum) = (self.win.line as i64 + 1, line as i64 + 1);
        if !self.has_any_folding() {
            return lnum - cursor;
        }
        let mut rel = 0;
        if lnum > cursor {
            while lnum > cursor {
                if let Some((first, _)) = self.has_folding(lnum) {
                    lnum = first;
                }
                if lnum > cursor {
                    rel += 1;
                }
                lnum -= 1;
            }
        } else {
            while lnum < cursor {
                if let Some((_, last)) = self.has_folding(lnum) {
                    lnum = last;
                }
                if lnum < cursor {
                    rel -= 1;
                }
                lnum += 1;
            }
        }
        rel
    }

    /// The number of the number column for `line`: `line_number` with the folds counted.
    fn shown_number(&self, line: usize, nu: bool, rnu: bool) -> usize {
        let rel = self.rel_lnum(line);
        if !rnu || (nu && rel == 0) { line + 1 } else { rel.unsigned_abs() as usize }
    }

    pub(super) fn wrap_w(&self) -> super::graphemes::Wrap {
        if !self.win.opts.wrap {
            return super::graphemes::Wrap::NONE;
        }
        self.wrap_w_any()
    }

    /// `wrap_w` as if `'wrap'` were set (`plines_win_nofold` does not look at the option).
    pub(super) fn wrap_w_any(&self) -> super::graphemes::Wrap {
        // `win_col_off2`: with 'cpoptions' `n` and a number column the wrapped rows start under it.
        let o = &self.win.opts;
        let off2 = if (o.number || o.relativenumber) && self.buf.opts.cpoptions.contains('n') { self.gutter() } else { 0 };
        super::graphemes::Wrap::new(self.win.text_w, self.win.text_w.saturating_add(off2))
    }

    /// Runs `f` on line `n` and its rows. The rows of the cursor line and of huge lines are kept between
    /// calls, so only what an edit changed is laid out again; `f` must not ask for rows again.
    pub(super) fn with_rows<R>(&self, n: usize, f: impl FnOnce(&str, &mut Rows) -> R) -> R {
        let (w, tabs) = (self.wrap_w(), self.buf.opts.tabs());
        let text = self.buf.doc.text();
        if !w.is_none() {
            let mut layouts = self.win.layout.borrow_mut();
            if let Some((line, rows)) = layouts.cached(text, n, w, tabs) {
                return f(line, rows);
            }
            let line = text.line(n);
            if n == self.win.line || line.len() >= LONG_LINE {
                let (line, rows) = layouts.sync(&line, text, n, w, tabs);
                return f(line, rows);
            }
            drop(layouts);
            return f(&line, &mut Rows::new(w, tabs));
        }
        f(&text.line(n), &mut Rows::new(w, tabs))
    }

    /// Screen rows of line `n` at the last frame's width, counted up to `cap` (at least 1).
    pub(super) fn height_to(&self, n: usize, cap: usize) -> usize {
        if self.wrap_w().is_none() { 1 } else { self.with_rows(n, |l, r| r.height_to(l, cap)) }
    }

    /// `getvcol` of the cursor: the first virtual column of its cluster, the one after the last, and the one the
    /// cursor is drawn on. That is the first, but for a Tab in Normal mode (or Visual after the anchor) without
    /// `list`: its last.
    pub(super) fn cursor_vcols(&self) -> (usize, usize, usize) {
        self.vcols_at((self.win.line, self.win.col))
    }

    /// `cursor_vcols` for the cursor at `(line, col)`.
    pub(super) fn vcols_at(&self, (l, col): (usize, usize)) -> (usize, usize, usize) {
        let line = self.buf.doc.text().line(l);
        let (a, e) = graphemes::cell_range(&line, col, self.buf.opts.tabs(), self.wrap_w());
        let on_tab = line[graphemes::byte_of(&line, col)..].starts_with('\t');
        let late = match self.mode {
            Mode::Normal => true,
            Mode::Visual(_) => (l, col) > self.anchor,
            _ => false,
        };
        (a, e, if on_tab && late && !self.win.opts.list { e - 1 } else { a })
    }

    /// Screen row of the cursor inside its line and its cell column inside that row.
    pub(super) fn cursor_row(&self) -> (usize, usize) {
        let (.., cur) = self.cursor_vcols();
        let w = self.wrap_w();
        self.with_rows(self.win.line, |line, rows| {
            let k = rows.row_of(line, cur);
            (k, if w.is_none() { cur } else { cur - w.row_start(k) })
        })
    }

    /// Moves `n` screen rows down or up from row `k` of `line`, stopping at the text edges. Going up
    /// into a line needs its last row, so the whole line is laid out (once; the cursor line is kept).
    pub(super) fn step_rows(&self, mut line: usize, mut k: usize, down: bool, mut n: usize) -> (usize, usize) {
        while n > 0 {
            if down {
                let below = self.height_to(line, k + n + 1) - 1 - k;
                if n <= below {
                    return (line, k + n);
                }
                if line + 1 >= self.line_count() {
                    return (line, k + below);
                }
                (n, line, k) = (n - below - 1, line + 1, 0);
            } else {
                if n <= k {
                    return (line, k - n);
                }
                if line == 0 {
                    return (0, 0);
                }
                (n, line) = (n - k - 1, line - 1);
                k = self.height_to(line, usize::MAX) - 1;
            }
        }
        (line, k)
    }

    /// Lays out the current window's `w`×`h` text rows and scrolls to keep the cursor visible;
    /// `active` draws the selection and the cursor line.
    pub(super) fn window_rows(&mut self, w: usize, h: usize, active: bool) -> Pane {
        // A 'statuscolumn' that grew while the rows were made: the window is drawn again with its new width.
        for _ in 0..12 {
            self.stc_redraw = false;
            let pane = self.window_rows_once(w, h, active);
            if !self.stc_redraw {
                return pane;
            }
        }
        self.stc_redraw = false;
        self.window_rows_once(w, h, active)
    }

    fn window_rows_once(&mut self, w: usize, h: usize, active: bool) -> Pane {
        let w = w.max(1);
        let before = (self.win.rows, self.win.text_w);
        self.win.rows = h.max(1);
        if before.0 != self.win.rows {
            self.comp_scroll();
        }
        let vts = self.buf.opts.vts_array.clone();
        let tabs = graphemes::Tabs { ts: self.buf.opts.tabstop, vts: &vts };

        let text = self.buf.doc.text().clone();
        let wrap = self.win.opts.wrap;
        let (nu, rnu) = (self.win.opts.number, self.win.opts.relativenumber);
        let fdc = self.fdc_count().min(w.saturating_sub(1));
        // `win_redraw_signcols`: the width of the sign column is worked out as the window is drawn.
        self.win_redraw_signcols();
        let sc = self.sign_cells().min(w.saturating_sub(1 + fdc));
        let gutter = fdc + sc + self.num_cols(self.line_count(), self.win.rows);
        let num_w = gutter - fdc - sc;
        let stc = !self.win.opts.fold.statuscolumn.is_empty();
        self.win.fdc_seen = fdc + sc;
        let text_w = w.saturating_sub(gutter).max(1);
        self.win.text_w = text_w;
        // A window that has another size than it had (the terminal changed) works everything out again.
        if before != (self.win.rows, self.win.text_w) && before.1 != usize::MAX {
            self.changed_window_setting();
        }

        if active {
            // `normal_redraw`: the top line, `w_skipcol` and `w_leftcol` of the window that has the cursor, and then
            // `update_screen` works `w_botline` out.
            self.update_topline();
            self.validate_cursor();
            self.comp_botline();
        } else {
            // `win_update`: a window that is not the current one shows from the top line it has (`mark_adjust` moves it).
            self.win.top = self.win.top.min(text.line_count().saturating_sub(1));
        }

        let (kc, cx) = self.cursor_row();
        let ww = self.wrap_w();
        // With 'cpoptions' `n` the rows after the first start under the number column.
        let under = |k: usize| wrap && k > 0 && ww.rest > ww.first;
        let block = if active { self.block_cells() } else { None };
        let hl = self.highlight();
        // Closed folds take one row for many lines: the lines shown reach `w_botline`, past `top + rows`.
        let bot = (self.win.view.botline.max(1) as usize - 1).max(self.win.top + self.win.rows);
        let visible = self.win.top..bot.min(text.line_count());
        let syntax = self.syntax_lines(visible.clone());
        let matches = hl.map_or_else(Default::default, |re| self.matches_in(&re, visible));
        let mut rows: Vec<Vec<Span>> = Vec::new();
        let mut cursor = (0, 0);
        let mut cursor_rows = 0..0;
        let mut n = self.win.top;
        while rows.len() < self.win.rows {
            if n >= text.line_count() {
                rows.push(Vec::new());
                continue;
            }
            // A closed fold is one row: its number, its text and the fill (`fold_line`).
            if let Some((first, last)) = self.has_folding(n as i64 + 1) {
                let info = self.fold_info(first);
                let text = self.get_foldtext(first, last, info.level);
                let mut spans = Vec::new();
                let cursor_in = (first - 1..last).contains(&(self.win.line as i64));
                if fdc > 0 && !stc {
                    spans.push(Span { style: self.fold_column_style(cursor_in), text: self.fold_column_text(first, fdc) });
                }
                if stc {
                    match self.stc_spans(first, 0, gutter, fdc) {
                        Some((cols, _)) => spans.extend(cols),
                        None => return Pane { rows: Vec::new(), cursor: (0, 0), cursor_rows: 0..0 },
                    }
                } else {
                let rs = self.row_signs(first as usize - 1);
                if sc > 0 {
                    spans.extend(self.sign_col_spans(rs.as_ref(), true, cursor_in));
                }
                if num_w > 0 {
                    if let Some(sp) = self.sign_in_number(rs.as_ref(), num_w, cursor_in) {
                        spans.push(sp);
                    } else {
                        let style = self.number_style(cursor_in, rs.as_ref());
                        let shown = first as usize - 1;
                        spans.push(Span { style, text: format!("{:>width$} ", self.shown_number(shown, nu, rnu), width = num_w - 1) });
                    }
                }
                }
                // The chunks of a 'foldtext' List are drawn over `Folded` (`kHlModeCombine`); a Tab is padded from the start of the text.
                let env = self.buf.opts.env();
                let folded = self.hl_groups.style("Folded", env).unwrap_or_default();
                let tabs = self.buf.opts.tabs();
                let mut parts = if text.chunks.is_empty() { vec![(text.text, Style::Folded)] } else { text.chunks.into_iter().map(|(t, s)| (t, Style::Syntax(folded.combine(s)))).collect() };
                let mut used = 0;
                'fit: for (chunk, _) in &mut parts {
                    let mut shown = String::new();
                    for g in graphemes::iter(chunk) {
                        let c = g.chars().next();
                        let cw = if c == Some('\t') { tabs.pad(used).min(text_w - used) } else { c.map_or(0, |c| cell_width(c, 1)) };
                        if used + cw > text_w {
                            chunk.clear();
                            chunk.push_str(&shown);
                            continue 'fit;
                        }
                        used += cw;
                        if c == Some('\t') {
                            shown.push_str(&" ".repeat(cw));
                        } else {
                            shown.push_str(g);
                        }
                    }
                    *chunk = shown;
                }
                for (shown, style) in parts {
                    spans.push(Span { style, text: shown });
                }
                spans.push(Span { style: Style::Folded, text: self.fillchar("fold", FILL_FOLD).to_string().repeat(text_w - used) });
                if active && cursor_in {
                    cursor = (gutter, rows.len());
                    cursor_rows = rows.len()..rows.len() + 1;
                }
                rows.push(spans);
                n = last as usize;
                continue;
            }
            let skip = if n == self.win.top { self.skip_rows() } else { 0 };
            let want = self.win.rows - rows.len();
            let sel = if active { self.selection(n) } else { 0..0 };
            let matches = matches.get(n - self.win.top).map_or(&[][..], Vec::as_slice);
            let syntax = syntax.get(n - self.win.top).map_or(&[][..], Vec::as_slice);
            let cells = block.as_ref().filter(|(lines, _)| lines.contains(&n)).map(|(_, c)| c.clone());
            let style_at = |i: usize, x0: usize, x1: usize| {
                if sel.contains(&i) || cells.as_ref().is_some_and(|c| x0 < c.end && x1 > c.start) {
                    Style::Reverse
                } else if matches.get(matches.partition_point(|r| r.end <= i)).is_some_and(|r| r.start <= i) {
                    Style::Match
                } else {
                    syntax.get(i).copied().flatten().map_or(Style::Plain, Style::Syntax)
                }
            };
            let first_row = rows.len();
            // The status column of each screen row of the line (`draw_statuscol` needs the editor, the rows are laid out with it only read).
            let mut stc_cols: Vec<Option<Vec<Span>>> = Vec::new();
            if stc {
                let nrows = self.with_rows(n, |s, r| {
                    r.ensure(s, skip + want - 1);
                    r.len()
                });
                for k in skip..(skip + want).min(nrows) {
                    if under(k) {
                        stc_cols.push(None);
                        continue;
                    }
                    match self.stc_spans(n as i64 + 1, (k - skip) as i64, gutter, fdc) {
                        Some((cols, _)) => stc_cols.push(Some(cols)),
                        None => return Pane { rows: Vec::new(), cursor: (0, 0), cursor_rows: 0..0 },
                    }
                }
            }
            let rs = self.row_signs(n);
            let line_style = rs.as_ref().filter(|r| r.line_hl != 0).and_then(|r| self.group_hl_pub(r.line_hl));
            self.with_rows(n, |s, r| {
                r.ensure(s, skip + want - 1);
                if n == self.win.line {
                    let x = if wrap { cx.min(ww.row_width(kc) - 1) } else { cx.saturating_sub(self.win.left) };
                    cursor = (if under(kc) { 0 } else { gutter } + x, (rows.len() + kc.saturating_sub(skip)).min(self.win.rows - 1));
                }
                for k in skip..(skip + want).min(r.len()) {
                    let (start, seg) = r.row(s, k);
                    let mut spans = Vec::new();
                    if stc {
                        if let Some(Some(cols)) = stc_cols.get(k - skip) {
                            spans.extend(cols.iter().map(|c| Span { style: c.style, text: c.text.clone() }));
                        }
                    } else if fdc > 0 && !under(k) {
                        spans.push(Span { style: self.fold_column_style(n == self.win.line), text: self.fold_column_text(n as i64 + 1, fdc) });
                    }
                    if !stc && sc > 0 && !under(k) {
                        spans.extend(self.sign_col_spans(rs.as_ref(), k == 0, n == self.win.line));
                    }
                    if !stc && num_w > 0 && !under(k) {
                        if k == 0 {
                            if let Some(sp) = self.sign_in_number(rs.as_ref(), num_w, n == self.win.line) {
                                spans.push(sp);
                            } else {
                                let style = self.number_style(n == self.win.line, rs.as_ref());
                                let number = format!("{:>width$} ", self.shown_number(n, nu, rnu), width = num_w - 1);
                                spans.push(Span { style, text: number });
                            }
                        } else {
                            spans.push(Span { style: Style::Plain, text: " ".repeat(num_w) });
                        }
                    }
                    let last = r.done() && k + 1 == r.len();
                    let (lo, wr) = if wrap { (ww.row_start(k), ww) } else { (self.win.left, graphemes::Wrap::NONE) };
                    let gut = spans.len();
                    spans.extend(row_spans(seg, r.row_vcol(k), |i, x0, x1| style_at(start + i, x0, x1), lo, if wrap { ww.row_width(k) } else { text_w }, tabs, wr, last, self.win.opts.list));
                    // `linehl` of a sign: the whole line gets the group, to the end of the window.
                    if let Some(ls) = line_style {
                        for sp in &mut spans[gut..] {
                            match sp.style {
                                Style::Plain => sp.style = Style::Syntax(ls),
                                Style::Syntax(st) => sp.style = Style::Syntax(ls.combine(st)),
                                _ => {}
                            }
                        }
                        let used: usize = spans.iter().map(|s| str_width(&s.text)).sum();
                        if used < w {
                            spans.push(Span { style: Style::Syntax(ls), text: " ".repeat(w - used) });
                        }
                    }
                    if active && n == self.win.line && self.win.opts.cursorline {
                        // Explicit padding: erasing with a background color is not portable (no BCE everywhere).
                        let used: usize = spans.iter().map(|s| str_width(&s.text)).sum();
                        if used < w {
                            spans.push(Span { style: Style::Plain, text: " ".repeat(w - used) });
                        }
                    }
                    rows.push(spans);
                }
            });
            if n == self.win.line {
                cursor_rows = first_row..rows.len();
            }
            n += 1;
        }

        Pane { rows, cursor, cursor_rows }
    }

    /// `Rows`: 'window' is the lines of the screen less one unless it was set (`set_shellsize`).
    fn set_term_rows(&mut self, h: usize) {
        self.term_rows = h;
        for o in [&mut self.buf.opts, &mut self.global_opts] {
            o.term_rows = h;
            if o.window >= h || !o.window_set {
                o.window = h.saturating_sub(1);
            }
        }
    }

    /// The size of the terminal, known before the first frame: the init file and the commands of the command line then run in
    /// windows of their real size (`scroll_cursor_halfway` and the like need it), as they do in Neovim.
    pub fn set_size(&mut self, w: usize, h: usize) {
        self.set_term_rows(h);
        let area = Rect { x: 0, y: 0, w: w.max(1), h: h.saturating_sub(self.buf.opts.cmdheight).max(1) };
        self.screen_changed(area);
        (self.cols, self.screen_drawn) = (area.w, true);
        let rects = self.win_rects();
        let status = 1usize;
        if let Some(&(_, r)) = rects.iter().find(|(id, _)| *id == self.win.id) {
            self.win.rows = r.h.saturating_sub(status).max(1);
            self.win.text_w = r.w.saturating_sub(self.gutter()).max(1);
        }
    }

    /// Lays out a `w`×`h` screen: the windows, then the status or command row.
    pub fn frame(&mut self, w: usize, h: usize) -> Frame {
        // `update_screen` shows `keep_msg` and forgets it.
        self.keep_msg = None;
        let w = w.max(1);
        self.set_term_rows(h);
        let area = Rect { x: 0, y: 0, w, h: h.saturating_sub(self.buf.opts.cmdheight).max(1) };
        self.screen_changed(area);
        self.cols = w;
        self.screen_drawn = true;
        let rects = self.win_rects();
        let single = rects.len() == 1;
        // `laststatus`: a status row per window, never, only with several windows, or always.
        let has_status = true;
        // The message row shows the ruler when the current window has no status row to show it: with 'laststatus' 0 the windows at
        // the bottom have their (hidden) status row below the screen area.
        let cur_status = self.buf.opts.laststatus == 3 || self.below_of(self.win.id) == 1 && rects.iter().find(|(id, _)| *id == self.win.id).is_none_or(|(_, r)| r.y + r.h <= area.h);
        // Each screen row: segments by column, each exactly as wide as its window.
        let mut grid: Vec<Vec<(usize, Vec<Span>)>> = (0..area.h).map(|_| Vec::new()).collect();
        let mut put = |x: usize, y: usize, spans: Vec<Span>| {
            if let Some(row) = grid.get_mut(y) {
                row.push((x, spans));
            }
        };
        // 'laststatus' 3: one status line at the bottom for the current window; the windows that are not at the bottom have a
        // horizontal separator instead of their status row (`global_stl_height`, `draw_hsep_win`).
        let global = self.buf.opts.laststatus == 3;
        let (mut global_spans, mut hseps, mut vseps) = (Vec::new(), Vec::new(), Vec::new());
        let (mut cursor, mut cursor_rows, mut cursor_cols) = ((0, 0), 0..0, 0..w);
        for (id, r) in rects {
            let text_h = if has_status { r.h.saturating_sub(1).max(1) } else { r.h };
            let active = id == self.win.id;
            // 'laststatus' 3 has one status line, for the current window and as wide as the screen.
            let (want, sw) = if global { (active, w) } else { (self.below_of(id) == 1, r.w) };
            let (pane, status) = if active {
                let pane = self.window_rows(r.w, text_h, true);
                (pane, want.then(|| self.status_line_spans(sw, true)))
            } else {
                self.with_window(id, |e| {
                    let pane = e.window_rows(r.w, text_h, false);
                    (pane, want.then(|| e.status_line_spans(sw, false)))
                })
            };
            if active {
                cursor = (r.x + pane.cursor.0, r.y + pane.cursor.1);
                cursor_rows = r.y + pane.cursor_rows.start..r.y + pane.cursor_rows.end;
                cursor_cols = r.x..r.x + r.w;
            }
            for (i, mut spans) in pane.rows.into_iter().enumerate() {
                // One window needs no padding: rows are cleared to their end.
                if !single {
                    let used: usize = spans.iter().map(|s| str_width(&s.text)).sum();
                    if used < r.w {
                        spans.push(Span { style: Style::Plain, text: " ".repeat(r.w - used) });
                    }
                }
                put(r.x, r.y + i, spans);
            }
            if global {
                if let Some(spans) = status {
                    global_spans = spans;
                }
                if r.y + r.h < area.h {
                    hseps.push((r.x, r.x + r.w, r.y + text_h));
                }
            } else if let Some(spans) = status {
                put(r.x, r.y + text_h, spans);
            }
            if r.x + r.w < w {
                let end = if global { r.y + text_h } else { r.y + r.h };
                if global {
                    vseps.push((r.x + r.w, r.y, end));
                } else {
                    for y in r.y..end {
                        put(r.x + r.w, y, vec![Span { style: Style::Split, text: "│".into() }]);
                    }
                }
            }
        }
        if global {
            let is_h = |x: usize, y: usize| hseps.iter().any(|&(x0, x1, hy)| hy == y && (x0..x1).contains(&x));
            let is_v = |x: usize, y: usize| vseps.iter().any(|&(vx, y0, y1)| vx == x && (y0..y1).contains(&y));
            // The cells where a horizontal separator ends at a vertical one (or at the corner of its window) get the character that
            // joins them (`draw_sep_connectors_win`).
            let mut joins = Vec::new();
            for &(x0, x1, y) in &hseps {
                put(x0, y, vec![Span { style: Style::Split, text: "─".repeat(x1 - x0) }]);
                if x0 > 0 {
                    joins.push((x0 - 1, y));
                }
                if x1 < w {
                    joins.push((x1, y));
                }
            }
            joins.sort_unstable();
            joins.dedup();
            for &(x, y0, y1) in &vseps {
                for y in y0..y1 {
                    if !joins.contains(&(x, y)) {
                        put(x, y, vec![Span { style: Style::Split, text: "│".into() }]);
                    }
                }
            }
            for (x, y) in joins {
                let (l, r, u, d) = (x > 0 && is_h(x - 1, y), is_h(x + 1, y), y > 0 && is_v(x, y - 1), is_v(x, y + 1));
                let glyph = match (l, r, u, d) {
                    (true, true, true, true) => "┼",
                    (true, true, false, true) => "┬",
                    (true, true, true, false) => "┴",
                    (true, false, true, true) => "┤",
                    (false, true, true, true) => "├",
                    (true, _, false, false) | (_, true, false, false) => "─",
                    _ => "│",
                };
                put(x, y, vec![Span { style: Style::Split, text: glyph.into() }]);
            }
            if area.h > 0 {
                put(0, area.h - 1, global_spans);
            }
        }
        self.cursor_cell = cursor;
        let mut rows: Vec<Vec<Span>> = grid
            .into_iter()
            .map(|mut segs| {
                segs.sort_by_key(|(x, _)| *x);
                segs.into_iter().flat_map(|(_, s)| s).collect()
            })
            .collect();
        let input = match &self.mode {
            // The lines of a here document have no `:` (`getexline` with no first character).
            Mode::Command(s) if self.scripts.pending_here.is_some() || self.scripts.pending_func.is_some() || self.scripts.pending_append.is_some() => Some((s.clone(), self.line_pos)),
            Mode::Command(s) => Some((format!(":{s}"), 1 + self.line_pos)),
            Mode::Search(s) => Some((format!("{}{s}", if self.search_back { '?' } else { '/' }), 1 + self.line_pos)),
            Mode::Expr(s) => Some((format!("={s}"), 1 + self.line_pos)),
            _ => None,
        };
        let (cmd_rows, cursor, bar) = if let Some((input, upto)) = input {
            // The line wraps onto the rows above the last one, which the windows give up.
            let (row, x) = wrap_cursor(&input[..upto], w);
            let mut lines = wrap(&input, w);
            lines.resize(lines.len().max(row + 1), String::new());
            let n = lines.len();
            let cmd_rows: Vec<Vec<Span>> = lines.into_iter().map(|text| vec![Span { style: Style::Plain, text }]).collect();
            (cmd_rows, (x, (area.h + 1 - n + row).saturating_sub(usize::from(self.buf.opts.cmdheight == 0))), true)
        } else if self.buf.opts.cmdheight == 0 && self.msgs.text().is_empty() {
            // 'cmdheight' 0: no mode, ruler or pending keys, the row is the windows' until a message needs it.
            (Vec::new(), cursor, self.mode == Mode::Insert)
        } else {
            (vec![self.message_row(w, cur_status)], cursor, self.mode == Mode::Insert)
        };
        // With 'cmdheight' 0 the command line and the messages are drawn over the last rows of the windows.
        rows.truncate(rows.len().saturating_sub(cmd_rows.len().saturating_sub(usize::from(self.buf.opts.cmdheight > 0))));
        let cmd_start = rows.len();
        rows.extend(cmd_rows);
        for (y, x, spans) in self.wild_draw(w, cmd_start) {
            overlay(&mut rows[y], x, spans);
        }
        let (mut cursor, mut bar) = (cursor, bar);
        // A message of several rows (or one wider than the screen) covers the bottom of the screen
        // and waits for a key, like vim's hit-enter prompt.
        let lines: Vec<(String, Style)> = if self.msgs.text().is_empty() {
            Vec::new()
        } else {
            self.msgs.text().split('\n').enumerate().flat_map(|(i, part)| {
                let style = msg_style(self.msgs.line_level(i));
                wrap(&msg_cells(part), w).into_iter().map(move |l| (l, style))
            }).collect()
        };
        if lines.len() > 1 && !self.msgs.hint && !matches!(self.mode, Mode::Command(_) | Mode::Search(_) | Mode::Expr(_) | Mode::Confirm) {
            (self.msgs.hit_enter, self.msgs.prompt) = (true, self.buf.opts.msg_hit_enter);
            let total = rows.len();
            if self.buf.opts.more && lines.len() + 1 > total {
                // Taller than the screen: a pager shows a page at a time (keys in `Editor::pager_key`).
                let page = total - 1;
                let top = self.msgs.pager.unwrap_or(0).min(lines.len() - page);
                (self.msgs.pager, self.msgs.page, self.msgs.total, self.msgs.prompt) = (Some(top), page, lines.len(), true);
                rows.clear();
                rows.extend(lines[top..top + page].iter().map(|(l, style)| self.msg_line_spans(l, *style)));
                let prompt = if top + page >= lines.len() { "Press ENTER or type command to continue" } else { "-- More --" };
                rows.push(vec![Span { style: Style::MoreMsg, text: fit(prompt, w) }]);
                (cursor, bar) = ((str_width(prompt).min(w - 1), rows.len() - 1), false);
            } else {
                self.msgs.pager = None;
                // shortcut: with `nomore` output taller than the screen shows its last rows, when someone needs them cut differently
                rows.pop();
                let prompt = usize::from(self.msgs.prompt);
                let keep = (rows.len() + 1 - prompt).min(lines.len());
                rows.truncate((rows.len() + 1).saturating_sub(keep + prompt));
                rows.extend(lines[lines.len() - keep..].iter().map(|(l, style)| self.msg_line_spans(l, *style)));
                if !self.msgs.prompt {
                    let wait = self.buf.opts.msg_wait.unwrap_or(0);
                    self.msgs.deadline.get_or_insert_with(|| Instant::now() + Duration::from_millis(wait as u64));
                } else {
                    let prompt = "Press ENTER or type command to continue";
                    rows.push(vec![Span { style: Style::MoreMsg, text: fit(prompt, w) }]);
                    (cursor, bar) = ((str_width(prompt).min(w - 1), rows.len() - 1), false);
                }
            }
        }
        // The rest of a command line taller than a row: 'cmdheight'.
        for _ in 1..self.buf.opts.cmdheight {
            rows.push(Vec::new());
        }
        Frame {
            rows,
            cursor,
            bar,
            cursor_line: self.win.opts.cursorline.then_some(cursor_rows),
            cursor_cols,
            ui: hl::Ui::new(&self.hl_groups, self.buf.opts.env()),
            clipboard: self.regs.clipboard.take(),
        }
    }

    /// The message row when no command line is being typed: the message, or the mode and the
    /// recording register, with the pending keys and the cursor position on the right.
    fn message_row(&mut self, w: usize, has_status: bool) -> Vec<Span> {
        let o = &self.buf.opts;
        let (style, left) = if self.msgs.text().is_empty() {
            let mode = match self.mode {
                Mode::Insert if self.replacing.is_some() => "-- REPLACE --",
                Mode::Insert => "-- INSERT --",
                Mode::Visual(VKind::Char) => "-- VISUAL --",
                Mode::Visual(VKind::Line) => "-- VISUAL LINE --",
                Mode::Visual(VKind::Block) => "-- VISUAL BLOCK --",
                _ => "",
            };
            let rec = self.recording.map_or_else(String::new, |r| format!("recording @{r}"));
            (Style::ModeMsg, if o.showmode { format!("{mode}{rec}") } else { String::new() })
        } else {
            (msg_style(self.msgs.level()), msg_cells(self.msgs.text()))
        };
        // The pending keys and the ruler go where `comp_col` puts them, when the message leaves room.
        let (sc_col, _) = self.comp_col(w, has_status);
        let keys = if o.showcmd && o.showcmdloc == "last" { self.pending.clone() } else { String::new() };
        let mut right: Vec<(usize, Vec<Span>)> = Vec::new();
        if !keys.is_empty() {
            right.push((sc_col, vec![Span { style: Style::Plain, text: keys }]));
        }
        if !has_status && let Some(r) = self.ruler_cells(w) {
            right.push(r);
        }
        let mut spans = Vec::new();
        let lw = str_width(&left);
        let mut at = lw;
        let mut tail = Vec::new();
        for (col, sp) in right {
            if col < at + usize::from(at > 0) {
                tail.clear();
                break;
            }
            tail.push(Span { style: Style::Plain, text: " ".repeat(col - at) });
            at = col + sp.iter().map(|s| str_width(&s.text)).sum::<usize>();
            tail.extend(sp);
        }
        if tail.is_empty() {
            spans.extend(self.msg_line_spans(&fit(&left, w), style));
        } else {
            spans.extend(self.msg_line_spans(&left, style));
            spans.extend(tail);
        }
        spans
    }

    /// A line of a message as spans: in the listing of `:highlight` the `xxx` after the name of a group is drawn with the group.
    fn msg_line_spans(&self, line: &str, style: Style) -> Vec<Span> {
        if self.msgs.hi_seq == self.msgs.seq
            && let Some(name) = line.split_whitespace().next()
            && let Some(p) = line.find("xxx").filter(|&p| p > name.len() && line[name.len()..p].bytes().all(|b| b == b' '))
            && let Some(g) = self.hl_groups.style(name, self.buf.opts.env())
        {
            return vec![
                Span { style, text: line[..p].into() },
                Span { style: Style::Syntax(g), text: "xxx".into() },
                Span { style, text: line[p + 3..].into() },
            ];
        }
        vec![Span { style, text: line.into() }]
    }

    /// The completion menu or the list of matches, as `(row, column, spans)` to lay over the rows
    /// of the frame; `cmd_start` is the first row of the command line.
    fn wild_draw(&mut self, w: usize, cmd_start: usize) -> Vec<(usize, usize, Vec<Span>)> {
        let o = &self.buf.opts;
        let (pum, pumheight, pumwidth) = (o.wildoptions.split(',').any(|x| x == "pum"), usize::try_from(o.pumheight).unwrap_or(0), usize::try_from(o.pumwidth).unwrap_or(0));
        self.menu_hit.clear();
        let Mode::Command(line) = &self.mode else { return Vec::new() };
        let Some(wi) = self.wild.as_mut().filter(|wi| (wi.menu || wi.list) && cmd_start > 0) else { return Vec::new() };
        let x_word = 1 + str_width(&line[..wi.start().min(line.len())]);
        let pad = |s: &str, n: usize| {
            let t = fit(s, n);
            format!("{t}{}", " ".repeat(n.saturating_sub(str_width(&t))))
        };
        let n = wi.items.len();
        if wi.list {
            let rows = super::wild::list_rows(&wi.items, w, cmd_start);
            let k = rows.len();
            return rows.into_iter().enumerate().map(|(i, r)| (cmd_start - k + i, 0, vec![Span { style: Style::Plain, text: pad(&r, w) }])).collect();
        }
        if !pum {
            // One row above the command line: the items side by side, the selected one marked.
            let (y, room) = (cmd_start - 1, w.saturating_sub(4));
            let width = |i: usize| str_width(&wi.items[i]) + 2;
            if let Some(s) = wi.sel {
                wi.top = wi.top.min(s);
                while wi.top < s && (wi.top..=s).map(width).sum::<usize>() > room {
                    wi.top += 1;
                }
            }
            let mut hits = Vec::new();
            let mut spans = vec![Span { style: Style::Status, text: if wi.top > 0 { "< ".into() } else { "  ".into() } }];
            let (mut used, mut last) = (0, wi.top);
            for i in wi.top..n {
                if used + width(i) > room && i > wi.top {
                    break;
                }
                let style = if wi.sel == Some(i) { Style::WildMenu } else { Style::Status };
                let item = &wi.items[i];
                let text = if str_width(item) > room { fit(item, room) } else { item.clone() };
                let x0: usize = spans.iter().map(|s| str_width(&s.text)).sum();
                hits.push((y, x0, x0 + str_width(&text), i));
                spans.push(Span { style, text });
                spans.push(Span { style: Style::Status, text: "  ".into() });
                used += width(i);
                last = i + 1;
            }
            let have: usize = spans.iter().map(|s| str_width(&s.text)).sum();
            spans.push(Span { style: Style::Status, text: pad(if last < n { ">" } else { "" }, w.saturating_sub(have)) });
            self.menu_hit = hits;
            return vec![(y, 0, spans)];
        }
        // The popup: above the command line, from the column of the word, scrolled to the selection.
        let h = n.min(if pumheight > 0 { pumheight } else { cmd_start }).min(cmd_start).max(1);
        if let Some(s) = wi.sel {
            if s < wi.top {
                wi.top = s;
            } else if s >= wi.top + h {
                wi.top = s + 1 - h;
            }
        }
        wi.top = wi.top.min(n - h);
        let widest = wi.items.iter().map(|i| str_width(i)).max().unwrap_or(0);
        let bar = n > h;
        let body = (widest + 2).max(pumwidth).min(w.saturating_sub(usize::from(bar)).max(1));
        let width = body + usize::from(bar);
        let x = if x_word + width > w { w.saturating_sub(width) } else { x_word };
        let thumb_len = (h * h / n).max(1);
        let thumb = if n > h { wi.top * (h - thumb_len) / (n - h) } else { 0 };
        let hits: Vec<_> = (0..h).map(|i| (cmd_start - h + i, x, x + body, wi.top + i)).collect();
        self.menu_hit = hits;
        (0..h)
            .map(|i| {
                let idx = wi.top + i;
                let style = if wi.sel == Some(idx) { Style::PmenuSel } else { Style::Pmenu };
                let mut spans = vec![Span { style, text: pad(&format!(" {} ", wi.items[idx]), body) }];
                if bar {
                    let on = (thumb..thumb + thumb_len).contains(&i);
                    spans.push(Span { style: if on { Style::PmenuThumb } else { Style::PmenuSbar }, text: " ".into() });
                }
                (cmd_start - h + i, x, spans)
            })
            .collect()
    }

    pub fn render(&mut self, out: &mut impl Write) -> io::Result<()> {
        let (w, h) = terminal::size()?;
        // The terminal reflows or clears on a resize: nothing of what it showed is known any more.
        if self.shown.size != (w, h) {
            self.shown = Shown { size: (w, h), ..Shown::default() };
        }
        let f = self.frame(w.into(), h.into());
        draw(&f, &mut self.shown, out)
    }

    /// The terminal shows something else than what was drawn (`:redraw`): the next frame is written whole.
    pub(super) fn invalidate_screen(&mut self) {
        self.shown = Shown::default();
    }
}

const ATTRIBUTES: [(Attrs, Attribute); 6] = [
    (Attrs::BOLD, Attribute::Bold),
    (Attrs::ITALIC, Attribute::Italic),
    (Attrs::UNDERLINE, Attribute::Underlined),
    (Attrs::UNDERCURL, Attribute::Undercurled),
    (Attrs::STRIKETHROUGH, Attribute::CrossedOut),
    (Attrs::REVERSE, Attribute::Reverse),
];

fn color(c: hl::Color) -> Color {
    match c {
        hl::Color::Ansi(n) => Color::AnsiValue(n),
        hl::Color::Rgb(r, g, b) => Color::Rgb { r, g, b },
    }
}

/// What the terminal shows after the last `draw`: each row as it was written, and what else decided how (the columns of the cursor
/// line background, when the row is on it), so a frame writes only the rows that differ. `None`: not known.
/// A row as written, with the columns of the cursor line background it was written with (when it is on that line).
type ShownRow = (Vec<Span>, Option<Range<usize>>);

#[derive(Default)]
pub struct Shown {
    pub(super) size: (u16, u16),
    rows: Vec<Option<ShownRow>>,
    ui: Option<hl::Ui>,
    /// The cursor is a bar (Insert), once known.
    bar: Option<bool>,
}

pub(super) fn draw(f: &Frame, shown: &mut Shown, out: &mut impl Write) -> io::Result<()> {
    let ui = f.ui;
    // A change of colors, or a screen of another height, is drawn whole.
    if shown.ui != Some(ui) || shown.rows.len() != f.rows.len() {
        shown.rows.clear();
        shown.rows.resize(f.rows.len(), None);
        shown.ui = Some(ui);
    }
    let key = |y: usize| f.cursor_line.as_ref().is_some_and(|r| r.contains(&y)).then(|| f.cursor_cols.clone());
    let same = |shown: &Shown, y: usize| shown.rows[y].as_ref().is_some_and(|(spans, k)| *spans == f.rows[y] && *k == key(y));
    let changed = (0..f.rows.len()).any(|y| !same(shown, y));
    // The rows are shown together or not at all, where the terminal supports it.
    queue!(out, terminal::BeginSynchronizedUpdate)?;
    if let Some(text) = &f.clipboard {
        queue!(out, Print(osc52(text)))?;
    }
    if changed {
        queue!(out, cursor::Hide)?;
    }
    for (y, spans) in f.rows.iter().enumerate() {
        if same(shown, y) {
            continue;
        }
        // The spans both rows start and end with are not written again; the end only when what lies between keeps its width.
        let (head, tail) = match shown.rows[y].take() {
            Some((old, k)) if k == key(y) => common_spans(&old, spans),
            _ => (0, 0),
        };
        shown.rows[y] = Some((spans.clone(), key(y)));
        let mut x: usize = spans[..head].iter().map(|s| str_width(&s.text)).sum();
        queue!(out, cursor::MoveTo(x as u16, y as u16))?;
        if tail == 0 {
            // The cells the row is cleared to take `Normal`'s background.
            if let Some(c) = ui.normal.bg {
                queue!(out, SetBackgroundColor(color(c)))?;
            }
            queue!(out, terminal::Clear(ClearType::UntilNewLine))?;
        }
        for s in &spans[head..spans.len() - tail] {
            let line_bg = f.cursor_line.as_ref().is_some_and(|r| r.contains(&y)) && f.cursor_cols.contains(&x);
            x += str_width(&s.text);
            let st = match s.style {
                Style::Plain => hl::Style::default(),
                Style::CurrentNumber => ui.cursor_line_nr,
                Style::Number => ui.line_nr,
                Style::Folded => ui.folded,
                Style::FoldColumn => ui.fold_column,
                Style::CursorFoldColumn => ui.cursor_line_fold,
                Style::Reverse => ui.visual,
                Style::Match => ui.search,
                Style::Syntax(st) => st,
                Style::Status => ui.status,
                Style::Split => ui.split,
                Style::ErrorMsg => ui.error_msg,
                Style::WarningMsg => ui.warning_msg,
                Style::ModeMsg => ui.mode_msg,
                Style::MoreMsg => ui.more_msg,
                Style::Pmenu => ui.pmenu,
                Style::PmenuSel => ui.pmenu_sel,
                Style::PmenuSbar => ui.pmenu_sbar,
                Style::PmenuThumb => ui.pmenu_thumb,
                Style::WildMenu => ui.wild_menu,
            };
            // A span's own background (matches) wins over the cursor line's, which wins over `Normal`'s.
            let fg = st.fg.or(ui.normal.fg);
            let bg = st.bg.or(if line_bg { ui.cursor_line.bg } else { None }).or(ui.normal.bg);
            // `Attribute::Reset` also clears colors, so they are set after it.
            queue!(out, SetAttribute(Attribute::Reset))?;
            for (a, attr) in ATTRIBUTES {
                if st.attrs.has(a) {
                    queue!(out, SetAttribute(attr))?;
                }
            }
            if let Some(c) = fg {
                queue!(out, SetForegroundColor(color(c)))?;
            }
            if let Some(c) = bg {
                queue!(out, SetBackgroundColor(color(c)))?;
            }
            queue!(out, Print(&s.text), SetAttribute(Attribute::Reset))?;
        }
    }
    queue!(out, cursor::MoveTo(f.cursor.0 as u16, f.cursor.1 as u16))?;
    if shown.bar != Some(f.bar) {
        queue!(out, if f.bar { SetCursorStyle::SteadyBar } else { SetCursorStyle::SteadyBlock })?;
        shown.bar = Some(f.bar);
    }
    if changed {
        queue!(out, cursor::Show)?;
    }
    queue!(out, terminal::EndSynchronizedUpdate)?;
    out.flush()
}

/// How many spans `old` and `new` share at the start and at the end. The end counts only when the spans between have the same width
/// in both (it then stays where it is on the screen).
pub(super) fn common_spans(old: &[Span], new: &[Span]) -> (usize, usize) {
    let head = old.iter().zip(new).take_while(|(a, b)| a == b).count();
    let tail = old[head..].iter().rev().zip(new[head..].iter().rev()).take_while(|(a, b)| a == b).count();
    let width = |spans: &[Span]| spans.iter().map(|s| str_width(&s.text)).sum::<usize>();
    if width(&old[head..old.len() - tail]) == width(&new[head..new.len() - tail]) { (head, tail) } else { (head, 0) }
}

/// `win_col_off` for the number column: `number_width` (the digits of the last line, or of the window height for `'relativenumber'`
/// alone, at least `'numberwidth'` minus one) and the space after it; 0 without `'number'` and `'relativenumber'`.
pub(super) fn gutter_width(o: &super::options::WinOpts, lines: usize, rows: usize, sign_num: bool) -> usize {
    if !o.number && !o.relativenumber {
        return 0;
    }
    let lnum = if o.relativenumber && !o.number { rows } else { lines };
    let n = (lnum.max(1).ilog10() as usize + 1).max(o.numberwidth.saturating_sub(1));
    // With 'signcolumn' `number` and a sign to show the number column is at least two cells wide.
    (if n < 2 && sign_num { 2 } else { n }) + 1
}

/// vim `number`/`relativenumber`: both → absolute on the cursor line and distances elsewhere
/// (counts for `j`/`k`/`dj` read off the gutter); `number` → absolute; `relativenumber` → distances,
/// `0` on the cursor line. Distances never exceed `line_count`, so the column still fits (`'relativenumber'` alone: the distances are at most the window height).
#[cfg(test)]
pub(super) fn line_number(line: usize, cursor: usize, nu: bool, rnu: bool) -> usize {
    if !rnu || (nu && line == cursor) { line + 1 } else { line.abs_diff(cursor) }
}

/// Screen cells of a char alone: tabs `ts`, control chars 1 (drawn as `?`), others by unicode-width
/// (0 for a combining mark; `graphemes::width` gives a cluster at least 1).
pub(super) fn cell_width(c: char, ts: usize) -> usize {
    match c {
        '\t' => ts,
        // ASCII is one cell, control chars included (drawn as `?`).
        c if c.is_ascii() => if c.is_ascii_control() { 2 } else { 1 },
        // The common wide chars (ideographs, kana, Hangul syllables) without the table lookup: it is
        // what a long CJK line pays per char (`wide_fast_path_agrees_with_unicode_width` checks the ranges).
        '\u{4E00}'..='\u{9FFF}' | '\u{3041}'..='\u{3096}' | '\u{30A1}'..='\u{30FA}' | '\u{AC00}'..='\u{D7A3}' => 2,
        // U+0080-U+009F are drawn as `<80>`, a char `utf_printable` refuses as `<200b>`.
        c if c.is_control() => 4,
        c if graphemes::transchar(c).is_some() => 6,
        c => c.width().unwrap_or(1),
    }
}

/// Cells of `line` between screen columns `left` and `left + width`, styled per cluster.
/// Tabs expand to spaces (`>` then spaces with `list`), control chars show as `?`, a cluster of no
/// width (a lone combining mark) is drawn on a space, and a wide cluster cut by the edge shows as
/// spaces.
#[allow(clippy::too_many_arguments)]
fn row_spans(line: &str, vcol0: usize, style_at: impl Fn(usize, usize, usize) -> Style, left: usize, width: usize, tabs: graphemes::Tabs, wrap: graphemes::Wrap, last: bool, list: bool) -> Vec<Span> {
    let mut spans: Vec<Span> = Vec::new();
    let (mut x, mut i) = (vcol0, 0);
    let right = left + width;
    // One cell or cluster at `x` of `cw` cells; false once past the right edge.
    let mut put = |i: usize, x0: usize, cw: usize, glyph: Glyph| {
        let x1 = x0 + cw;
        if x0 >= right {
            return false;
        }
        let (start, end) = (x0.max(left), x1.min(right));
        if start >= end {
            return true;
        }
        if let Glyph::Trans(t) = &glyph {
            // `^A`, `<80>`: a cell of the text each, so a cut shows what is left of it.
            for x in start..end {
                let style = style_at(i, x, x + 1);
                if spans.last().is_none_or(|s| s.style != style) {
                    spans.push(Span { style, text: String::new() });
                }
                spans.last_mut().expect("just pushed").text.push(t.chars().nth(x - x0).unwrap_or(' '));
            }
            return true;
        }
        if let Glyph::Tab = glyph {
            // A Tab is drawn cell by cell: a Visual block may cover only some of its cells. With `list` its first cell is
            // `>`, even when the left edge cuts the tab.
            for x in start..end {
                let style = style_at(i, x, x + 1);
                if spans.last().is_none_or(|s| s.style != style) {
                    spans.push(Span { style, text: String::new() });
                }
                spans.last_mut().expect("just pushed").text.push(if list && x == x0 { '>' } else { ' ' });
            }
            return true;
        }
        let style = style_at(i, x0, x1);
        if spans.last().is_none_or(|s| s.style != style) {
            spans.push(Span { style, text: String::new() });
        }
        let out = &mut spans.last_mut().expect("just pushed").text;
        let whole = start == x0 && end == x1;
        match glyph {
            Glyph::Filler => out.push('>'),
            Glyph::Char(c) if whole => out.push(c),
            Glyph::Str(g) if whole => match g.chars().next() {
                Some(c) if g.len() == c.len_utf8() && cell_width(c, tabs.ts) == 0 => {
                    out.push(' ');
                    out.push_str(g);
                }
                _ => out.push_str(g),
            },
            _ => out.extend(std::iter::repeat_n(' ', end - start)),
        }
        true
    };
    for c in graphemes::cells(line, 0, vcol0, tabs, wrap, usize::MAX) {
        let g = &line[c.a..c.e];
        let mut chars = g.chars();
        let glyph = match (chars.next(), chars.next()) {
            (Some('\t'), None) => Glyph::Tab,
            _ if g.chars().next().and_then(graphemes::transchar).is_some() => Glyph::Trans(g.chars().next().and_then(graphemes::transchar).expect("checked")),
            (Some(ch), None) if cell_width(ch, tabs.ts) > 0 => Glyph::Char(ch),
            _ => Glyph::Str(g),
        };
        // A wide char that would start in the last cell of a row leaves a `>` there and is drawn on the next row.
        if c.head > 0 && !put(i, c.vcol, c.head, Glyph::Filler) {
            break;
        }
        if !put(i, c.start(), c.cells - c.head, glyph) {
            break;
        }
        (x, i) = (c.end(), i + 1);
    }
    // The line break shows as one cell after the last row of the line when selected, or as `$` with `list`.
    if last && x < right {
        if list {
            put(i, x, 1, Glyph::Str("$"));
        } else if style_at(i, usize::MAX, usize::MAX) == Style::Reverse {
            put(i, x, 1, Glyph::Char(' '));
        }
    }
    spans
}

/// What `row_spans` draws for a cluster.
enum Glyph<'a> {
    Tab,
    /// The `>` that stands where a wide char did not fit at the end of a row.
    Filler,
    Char(char),
    Str(&'a str),
    /// A char drawn as text of its own (`transchar`).
    Trans(String),
}

/// Width of `s` as `fit` draws it (a tab as one cell, like a control char).
fn str_width(s: &str) -> usize {
    // ASCII, control chars and tabs included, is one cell per byte here.
    if s.bytes().all(|b| (0x20..0x7f).contains(&b)) { s.len() } else { graphemes::iter(s).map(|g| graphemes::width(g, 1)).sum() }
}

/// The spans of `row` between columns `from` and `to` (a wide cluster cut by an edge becomes spaces).
fn take_cols(row: &[Span], from: usize, to: usize) -> Vec<Span> {
    let (mut out, mut x) = (Vec::new(), 0);
    for s in row {
        let mut text = String::new();
        for g in graphemes::iter(&s.text) {
            let cw = graphemes::width(g, 1);
            let (a, b) = (x.max(from), (x + cw).min(to));
            if a < b {
                if b - a == cw { text.push_str(g) } else { text.push_str(&" ".repeat(b - a)) }
            }
            x += cw;
        }
        if !text.is_empty() {
            out.push(Span { style: s.style, text });
        }
    }
    out
}

/// Puts `spans` over the cells of `row` from column `x`.
fn overlay(row: &mut Vec<Span>, x: usize, spans: Vec<Span>) {
    let w: usize = spans.iter().map(|s| str_width(&s.text)).sum();
    let mut left = take_cols(row, 0, x);
    let have: usize = left.iter().map(|s| str_width(&s.text)).sum();
    if have < x {
        left.push(Span { style: Style::Plain, text: " ".repeat(x - have) });
    }
    let right = take_cols(row, x + w, usize::MAX);
    *row = left.into_iter().chain(spans).chain(right).collect();
}

/// `s` cut or padded to exactly `w` cells; control chars are drawn as `^A` (`transchar`).
pub(super) fn fit(s: &str, w: usize) -> String {
    let (mut out, mut x) = (String::new(), 0);
    for g in graphemes::iter(s) {
        // A Tab on the command line is `^I`.
        let cw = if g == "\t" { 2 } else { graphemes::width(g, 1) };
        if x + cw > w {
            break;
        }
        x += cw;
        match g.chars().next() {
            Some('\t') => out.push_str("^I"),
            Some(c) if graphemes::transchar(c).is_some() => out.push_str(&graphemes::transchar(c).expect("checked")),
            _ => out.push_str(g),
        }
    }
    out.extend(std::iter::repeat_n(' ', w - x));
    out
}

/// Row and column where the cursor lands after `s` laid out by `wrap` (past a full row it is at the start of the next).
fn wrap_cursor(s: &str, w: usize) -> (usize, usize) {
    let (mut row, mut x) = (0, 0);
    for g in graphemes::iter(s) {
        let cw = graphemes::width(g, 1);
        if x + cw > w && x > 0 {
            (row, x) = (row + 1, 0);
        }
        x += cw;
    }
    if x >= w { (row + 1, 0) } else { (row, x) }
}

/// A line of a message as the screen shows it (`msg_puts_display`): a tab goes to the next multiple of 8
/// columns, a carriage return back to column 0, where the next text overwrites.
fn msg_cells(line: &str) -> String {
    if !line.contains(['\t', '\r']) {
        return line.to_string();
    }
    let mut cells: Vec<char> = Vec::new();
    let mut col = 0;
    for c in line.chars() {
        match c {
            '\t' => {
                let to = (col / 8 + 1) * 8;
                while col < to {
                    if col >= cells.len() {
                        cells.push(' ');
                    }
                    col += 1;
                }
            }
            '\r' => col = 0,
            c => {
                if col < cells.len() {
                    cells[col] = c;
                } else {
                    cells.push(c);
                }
                col += 1;
            }
        }
    }
    cells.into_iter().collect()
}

fn msg_style(level: Level) -> Style {
    match level {
        Level::Info => Style::Plain,
        Level::Warning => Style::WarningMsg,
        Level::Error => Style::ErrorMsg,
    }
}

/// `s` cut into rows of at most `w` columns: at every newline and when a row is full.
fn wrap(s: &str, w: usize) -> Vec<String> {
    let mut out = Vec::new();
    for line in s.split('\n') {
        let (mut row, mut x) = (String::new(), 0);
        for g in graphemes::iter(line) {
            let cw = if g == "\t" { 2 } else { graphemes::width(g, 1) };
            if x + cw > w && !row.is_empty() {
                out.push(mem::take(&mut row));
                x = 0;
            }
            x += cw;
            match g.chars().next() {
                Some('\t') => row.push_str("^I"),
                Some(c) if graphemes::transchar(c).is_some() => row.push_str(&graphemes::transchar(c).expect("checked")),
                _ => row.push_str(g),
            }
        }
        out.push(row);
    }
    out
}
