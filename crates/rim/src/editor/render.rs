//! Screen layout (`Frame`) and drawing.

use std::{
    io::{self, Write},
    mem,
    ops::Range,
    rc::Rc,
    time::{Duration, Instant},
};

use unicode_width::UnicodeWidthChar;

use super::{
    Editor, Mode, VKind, graphemes,
    highlight as hl,
    layout::{LONG_LINE, Rows},
    messages::Level,
    redraw::{Drawn, FOLD, RowHashes, RowKey, Same, TextRow, TextSig, gutter_shift, row_hash, same_rows},
    syntax::LineStyles,
    screen::{PaneRect, SkipRun},
    search, sorted,
    windows::Rect,
};

pub(super) use super::screen::draw;
pub(super) use super::screen::Shown;

/// The `fold:` item of `'fillchars'`.
const FILL_FOLD: char = '\u{b7}';
/// The `foldopen:`, `foldclose:` and `foldsep:` items.
const FILL_FOLDOPEN: char = '-';
const FILL_FOLDCLOSED: char = '+';
const FILL_FOLDSEP: char = '\u{2502}';
/// The `eob:` item: the rows past the last line of a window (`win_draw_end`).
const FILL_EOB: char = '~';

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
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
    /// The match 'incsearch' moves to (`IncSearch`).
    IncSearch,
    /// What the 'inccommand' preview of `:s` changes (`Substitute`).
    Substitute,
    /// The 'hlsearch' match the cursor is in (`CurSearch`).
    CurSearch,
    /// Syntax highlight: what the capture's group draws.
    Syntax(hl::Style),
    /// A group of the menu with an item's own group over it, in the colors that are drawn and in the other color plane.
    Dual(hl::Style, hl::Style),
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
    /// The kind and the extra text of an item of the completion menu, and the leader inside a word (`PmenuKind`, `PmenuExtra`, `PmenuMatch`, and
    /// their `Sel` forms), each already over `Pmenu` as `pum_redraw` combines them.
    /// `PmenuSel` as the group itself, for the `>` that marks a cut item (`win_hl_attr(HLF_PSI)`).
    PmenuSelRaw,
    /// `Pmenu` as the group itself (the `>` of a cut item) and `PmenuBorder` (the chars of the border).
    PmenuRaw,
    PmenuBorder,
    /// `PmenuShadow` and `PmenuShadowThrough`: the right and the bottom of the `shadow` border, which show what is under them.
    PmenuShadow,
    PmenuShadowThrough,
    PmenuKind,
    PmenuKindSel,
    PmenuExtra,
    PmenuExtraSel,
    PmenuMatch,
    PmenuMatchSel,
    /// The match count after the name of a completion mode (`Question`, `HLF_R`).
    Question,
    WildMenu,
    /// The rows past the last line of a window (`EndOfBuffer`).
    EndOfBuffer,
    /// The text of 'showbreak' (`NonText`).
    NonText,
}

impl Style {
    /// A number for each group that is not `Syntax` (the colors it carries are in the style): for the hash of a row.
    pub(super) fn group(self) -> u64 {
        match self {
            Style::Plain => 0,
            Style::CurrentNumber => 1,
            Style::Number => 2,
            Style::Folded => 3,
            Style::FoldColumn => 4,
            Style::CursorFoldColumn => 5,
            Style::Reverse => 6,
            Style::Match => 7,
            Style::IncSearch => 20,
            Style::Substitute => 21,
            Style::CurSearch => 22,
            Style::Status => 9,
            Style::Split => 10,
            Style::ErrorMsg => 11,
            Style::WarningMsg => 12,
            Style::ModeMsg => 13,
            Style::MoreMsg => 14,
            Style::Pmenu => 15,
            Style::PmenuSel => 16,
            Style::PmenuSbar => 17,
            Style::PmenuThumb => 18,
            Style::PmenuSelRaw => 31,
            Style::PmenuRaw => 32,
            Style::PmenuBorder => 33,
            Style::PmenuShadow => 34,
            Style::PmenuShadowThrough => 35,
            Style::PmenuKind => 24,
            Style::PmenuKindSel => 25,
            Style::PmenuExtra => 26,
            Style::PmenuExtraSel => 27,
            Style::PmenuMatch => 28,
            Style::PmenuMatchSel => 29,
            Style::Question => 30,
            Style::WildMenu => 19,
            Style::EndOfBuffer => 23,
            Style::NonText => 36,
            Style::Syntax(_) | Style::Dual(..) => u64::MAX,
        }
    }
}

#[derive(Clone, Debug, PartialEq, Eq, Hash)]
pub struct Span {
    pub style: Style,
    pub text: String,
}

/// One screen: text rows then the status row, cursor cell and shape.
pub struct Frame {
    pub rows: Vec<Vec<Span>>,
    pub cursor: (usize, usize),
    /// The cursor's shape and color in the mode (`'guicursor'`), none when the option is empty.
    pub cursor_style: Option<super::cursor::Style>,
    /// A beep to give the terminal (`vim_beep`): `Some(true)` is the visual bell.
    pub bell: Option<bool>,
    /// Rows drawn on the cursor line background (`cursorline`); padded to the full width so the
    /// background spans them.
    pub cursor_line: Option<Range<usize>>,
    /// Columns of the current window, where `cursor_line` applies.
    pub cursor_cols: Range<usize>,
    /// The interface groups of `:highlight`, resolved.
    pub ui: hl::Ui,
    /// The groups in the other color plane (`HlAttrs::hidden`).
    pub ui_alt: hl::Ui,
    /// Text to copy to the system clipboard (OSC 52).
    pub clipboard: Option<String>,
    /// Columns of the screen.
    pub width: usize,
    /// Where each window's text rows are, for the scrolls `draw` asks the terminal for.
    pub panes: Vec<PaneRect>,
    /// Rows that are the very cells the terminal shows once `panes` have scrolled: `draw` builds and compares nothing of them. Only for
    /// the frame drawn right after the one with number `base_seq`.
    pub same: Vec<bool>,
    /// Spans of rows whose cells the terminal has (the text of a row of which only the number column changed, a whole row): `draw` copies
    /// those cells and builds the rest.
    pub skips: Vec<Vec<SkipRun>>,
    pub seq: u64,
    pub base_seq: u64,
}

/// What `window_layout` worked out for a window: the text it shows, how wide its columns before the text and the text are.
struct WinLayout {
    w: usize,
    vts: Vec<usize>,
    text: piece_tree::Text,
    wrap: bool,
    nu: bool,
    rnu: bool,
    fdc: usize,
    sc: usize,
    gutter: usize,
    num_w: usize,
    stc: bool,
    text_w: usize,
}

/// Rows of one window, its cursor cell and the rows of its cursor line.
pub(super) struct Pane {
    rows: Vec<Vec<Span>>,
    pub cursor: (usize, usize),
    cursor_rows: Range<usize>,
    /// Columns before the text (fold, sign and number columns).
    gutter: usize,
    /// The rows that moved since the last frame: first and last row of the region, how many rows, up or down (`redraw.rs`).
    scroll: Option<(usize, usize, usize, bool)>,
    /// How many spans of each row are its gutter (none for a row that is not a line of text: all of it counts as the text).
    gutter_spans: Vec<usize>,
}

/// What of a window's segment of a row the terminal has (`Frame::skips`): how much, where the gutter ends in spans and in columns, and the
/// column the segment ends at.
#[derive(Clone, Copy, Debug)]
struct SegSkip {
    same: Same,
    gut_spans: usize,
    gutter_w: usize,
    end: usize,
}

/// The length of a line from which its rows are counted on its head (`Editor::height_to`).
const HEAD_LINE: usize = 256 * 1024;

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
                let mut end = if line == b.0 { b.1 + 1 } else { len + 1 };
                // `drawline.c`: a start on the NUL highlights that cell; with 'selection' exclusive the last cell is not part of the
                // area, and nothing is highlighted in a last line where the area ends in column 0.
                if line == a.0 && a.1 >= len {
                    end = if line == b.0 && self.sel_exclusive() { start } else { start + 1 };
                }
                if line == b.0 && self.sel_exclusive() && !(line == a.0 && a.1 >= len) {
                    end = b.1;
                }
                start..end
            }
        }
    }

    /// `cursor_is_block_during_visual`: the cursor of Visual mode is a steady block, so the char under it is not highlighted: the cursor
    /// shows it (`noinvcur` of `drawline.c`). The cluster of the cursor line that has no highlight.
    fn selection_hole(&self, line: usize) -> Option<usize> {
        let Mode::Visual(kind) = self.mode else { return None };
        if kind == VKind::Block || line != self.win.line {
            return None;
        }
        let idx = if self.sel_exclusive() { super::cursor::VE } else { super::cursor::V };
        let block = self.buf.opts.cursor_shapes.as_ref().is_none_or(|t| t[idx].shape == 1 && t[idx].blinkon == 0);
        block.then_some(self.win.col)
    }

    /// Pattern whose every match is highlighted: the one being typed (incsearch, with 'hlsearch'), else the last search (hlsearch).
    fn highlight(&self) -> Option<Rc<piece_tree::Regex>> {
        match &self.mode {
            Mode::Search(_) | Mode::Command(_) if self.inc_search.is_some() => self.inc_search.as_ref().filter(|_| self.buf.opts.hlsearch).map(|s| s.re.clone()),
            Mode::Search(_) => None,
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
        super::graphemes::Wrap::new(self.win.text_w, self.win.text_w.saturating_add(off2)).with_sbr(self.sbr_text().chars().count())
    }

    /// `get_showbreak_value`: the 'showbreak' the window shows: its own, else the global one; `NONE` in the window's own is none.
    pub(super) fn sbr_text(&self) -> String {
        match self.win.opts.showbreak.as_str() {
            "" => self.global_opts.showbreak.clone(),
            "NONE" => String::new(),
            own => own.to_string(),
        }
    }

    /// Runs `f` on line `n` and its rows. The rows of the cursor line and of huge lines are kept between
    /// calls, so only what an edit changed is laid out again; `f` must not ask for rows again.
    pub(super) fn with_rows<R>(&self, n: usize, f: impl FnOnce(&str, &mut Rows) -> R) -> R {
        let (w, tabs) = (self.wrap_w(), self.buf.opts.tabs());
        let text = self.buf.doc.text();
        if !w.is_none()
            && let Some((line, rows)) = self.win.layout.borrow_mut().cached(text, n, w, tabs)
        {
            return f(line, rows);
        }
        self.rows_of(n, text.line(n), f)
    }

    /// `with_rows` for a line that is read already and has no cached rows.
    fn rows_of<R>(&self, n: usize, line: std::borrow::Cow<'_, str>, f: impl FnOnce(&str, &mut Rows) -> R) -> R {
        let (w, tabs) = (self.wrap_w(), self.buf.opts.tabs());
        if !w.is_none() && (n == self.win.line || line.len() >= LONG_LINE) {
            let mut layouts = self.win.layout.borrow_mut();
            let (line, rows) = layouts.sync(&line, self.buf.doc.text(), n, w, tabs);
            return f(line, rows);
        }
        f(&line, &mut Rows::new(w, tabs))
    }

    /// Screen rows of line `n` at the last frame's width, counted up to `cap` (at least 1).
    // shortcut: from 256 KB a line is counted on its head; below it the copy of the line costs less (5 µs at 50 KB) than the head laid out
    // again by each of the calls of a frame, which the cached layout answers once, tune it when a profile of such lines asks
    pub(super) fn height_to(&self, n: usize, cap: usize) -> usize {
        let (w, tabs) = (self.wrap_w(), self.buf.opts.tabs());
        if w.is_none() {
            return 1;
        }
        let text = self.buf.doc.text();
        // The rows of this version of the line are kept already (the cursor line when it did not change): nothing is read.
        if let Some((line, rows)) = self.win.layout.borrow_mut().cached(text, n, w, tabs) {
            return rows.height_to(line, cap);
        }
        // A line of 256 KB or more: the rows are counted on its head, as many bytes as `cap` rows hold (4 a cell) and one row more, so the
        // cluster the head may cut cannot make the last row. Making the cached layout of the whole line again after every edit costs a copy
        // and two scans of it, 180 µs at 2 MB (`feel_check`, "wrap 2MB line: type 300 at start"). The cursor line and the top line are
        // measured without reading them (an edited line spans pieces, and reading it copies it); the others are read, which is free
        // when they are in one piece, and measuring every line of a frame by two descents of the text cost `:%norm Ax` 15%.
        // shortcut: a head with too few rows is doubled until it has them, a line of combining marks makes it the whole line
        let mut want = cap.saturating_add(1).saturating_mul(w.first.max(w.rest)).saturating_mul(4).saturating_add(256);
        let head_rows = |head: &str| Rows::new(w, tabs).height_to(head, cap.saturating_add(1)) > cap;
        if n == self.win.line || n == self.win.top {
            let (start, end) = (text.line_to_offset(n), text.line_end(n));
            if end - start >= HEAD_LINE {
                while end - start > want {
                    if head_rows(&text.slice(start..text.floor_char_boundary(start + want))) {
                        return cap;
                    }
                    want = want.saturating_mul(2);
                }
            }
            return self.rows_of(n, text.line(n), |l, r| r.height_to(l, cap));
        }
        let line = text.line(n);
        if line.len() >= HEAD_LINE {
            while line.len() > want {
                if head_rows(&line[..line.floor_char_boundary(want)]) {
                    return cap;
                }
                want = want.saturating_mul(2);
            }
        }
        self.rows_of(n, line, |l, r| r.height_to(l, cap))
    }

    /// `getvcol` of the cursor: the first virtual column of its cluster, the one after the last, and the one the
    /// cursor is drawn on. That is the first, but for a Tab in Normal mode (or Visual after the anchor) without
    /// `list`: its last.
    pub(super) fn cursor_vcols(&self) -> (usize, usize, usize) {
        self.vcols_at((self.win.line, self.win.col))
    }

    /// The start of line `l` that holds cluster `col` and a few clusters more (the whole line when it is short): what `cell_range` and `byte_of`
    /// need, without copying and scanning a line of megabytes at each key of an insert near its start.
    // shortcut: the first guess is 4 bytes a cluster, a prefix with too few clusters is doubled until it has them
    pub(super) fn line_head(&self, l: usize, col: usize) -> std::borrow::Cow<'_, str> {
        let text = self.buf.doc.text();
        let (start, end) = (text.line_to_offset(l), text.line_end(l));
        let mut want = (col + 8) * 4 + 256;
        loop {
            if end - start <= want {
                return text.line(l);
            }
            let head = text.slice(start..text.floor_char_boundary(start + want));
            // The last cluster of the prefix may be cut: the ones before it are as in the whole line.
            if graphemes::count(&head) >= col + 4 {
                return head;
            }
            want *= 2;
        }
    }

    /// `cursor_vcols` for the cursor at `(line, col)`.
    pub(super) fn vcols_at(&self, (l, col): (usize, usize)) -> (usize, usize, usize) {
        let line = self.line_head(l, col);
        let (a, e) = graphemes::cell_range(&line, col, self.buf.opts.tabs(), self.wrap_w());
        let on_tab = line[graphemes::byte_of(&line, col)..].starts_with('\t');
        let late = match self.mode {
            Mode::Normal => true,
            Mode::Visual(_) => (l, col) > self.anchor && !self.sel_exclusive(),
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

    /// Moves `n` screen rows down or up from row `k` of `line`, stopping at the text edges; a closed fold is one row, at its first
    /// line. Going up into a line needs its last row, so the whole line is laid out (once; the cursor line is kept).
    pub(super) fn step_rows(&self, mut line: usize, mut k: usize, down: bool, mut n: usize) -> (usize, usize) {
        while n > 0 {
            if down {
                // `plines_win_full`: the line after a closed fold is the one after its last line.
                let (_, last, folded) = self.plines_full(line as i64 + 1, false);
                let below = if folded { 0 } else { self.height_to(line, k + n + 1) - 1 - k };
                if n <= below {
                    return (line, k + n);
                }
                if last as usize >= self.line_count() {
                    return (line, k + below);
                }
                (n, line, k) = (n - below - 1, last as usize, 0);
            } else {
                if n <= k {
                    return (line, k - n);
                }
                if line == 0 {
                    return (0, 0);
                }
                (n, line) = (n - k - 1, line - 1);
                k = match self.has_folding(line as i64 + 1) {
                    Some((first, _)) => {
                        line = first as usize - 1;
                        0
                    }
                    None => self.height_to(line, usize::MAX) - 1,
                };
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

    /// What a window needs before its rows are made, and what a command needs whether they are made or not (`normal_redraw`): the size of
    /// its text, the width of its columns before the text, and for the current window the top line, the cursor cell and `w_botline`.
    /// `settle` runs only this; the rows are made by `window_rows_once` after it.
    fn window_layout(&mut self, w: usize, h: usize, active: bool) -> WinLayout {
        let w = w.max(1);
        let before = (self.win.rows, self.win.text_w);
        self.win.rows = h.max(1);
        if before.0 != self.win.rows {
            self.comp_scroll();
        }
        let vts = self.buf.opts.vts_array.clone();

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
        WinLayout { w, vts, text, wrap, nu, rnu, fdc, sc, gutter, num_w, stc, text_w }
    }

    fn window_rows_once(&mut self, w: usize, h: usize, active: bool) -> Pane {
        let WinLayout { w, vts, text, wrap, nu, rnu, fdc, sc, gutter, num_w, stc, text_w } = self.window_layout(w, h, active);
        let tabs = graphemes::Tabs { ts: self.buf.opts.tabstop, vts: &vts };
        let (kc, cx) = self.cursor_row();
        let ww = self.wrap_w();
        let sbr_shown = self.sbr_text();
        // With 'cpoptions' `n` the rows after the first start under the number column.
        let under = |k: usize| wrap && k > 0 && ww.rest > ww.first;
        let block = if active { self.block_cells() } else { None };
        let hl = self.highlight();
        // Closed folds take one row for many lines: the lines shown reach `w_botline`, past `top + rows`.
        let bot = (self.win.view.botline.max(1) as usize - 1).max(self.win.top + self.win.rows);
        let visible = self.win.top..bot.min(text.line_count());
        let syntax = self.syntax_lines(visible.clone());
        let first = visible.start;
        let all = hl.as_ref().map_or_else(Default::default, |re| self.matches_in(re, visible.clone()));
        // The preview of a `:g`, `:sort`... line highlights only in its range (`search_first_line`, `search_last_line`).
        let (lo, hi) = (self.inc_is.first, self.inc_is.last);
        let in_range = |i: usize| !matches!(self.mode, Mode::Command(_)) || lo == 0 || (lo..=hi).contains(&(first + i + 1));
        // The match 'incsearch' is on is `IncSearch`, over the others; the changes of the 'inccommand' preview are `Substitute`.
        let inc = matches!(self.mode, Mode::Search(_) | Mode::Command(_)) && self.inc_search.is_some();
        let cur = search::visible_ranges(&text, if inc { self.inc_is.cur.clone() } else { None }, visible.clone());
        // Else the 'hlsearch' match the cursor is in is `CurSearch` (`next_search_hl`: `cur_match`).
        let cursearch = match (&hl, self.win.line.checked_sub(first)) {
            (Some(re), Some(i)) if !inc => {
                let at = self.offset();
                // The piece on the cursor line is clipped to it: the match it belongs to is searched again from where the pieces
                // that run on from the lines above start, and drawn whole.
                let piece = all.get(i).and_then(|m| m.iter().find(|r| r.start <= at && at < r.end)).cloned();
                let start = piece.map(|p| {
                    let (mut start, mut k) = (p.start, i);
                    while k > 0 && start == text.line_to_offset(first + k) {
                        match all.get(k - 1).and_then(|m| m.last()) {
                            Some(q) if q.end >= text.line_end(first + k - 1) => (start, k) = (q.start, k - 1),
                            _ => break,
                        }
                    }
                    start
                });
                let m = start.and_then(|st| text.find_from(re, st)).filter(|m| m.start <= at && at < m.end);
                search::visible_ranges(&text, m, visible.clone())
            }
            _ => Vec::new(),
        };
        let subst = search::visible_ranges(&text, self.cmdpreview_hl.iter().filter(|(b, _)| *b == self.buf.id).map(|(_, r)| r.clone()), visible.clone());
        // The matches of the window (`matchadd()`, `:match`) by priority: those above 0 over the search ones (`update_search_hl`).
        // shortcut: a match takes the place of the syntax colors instead of combining with them, as `Search` does here
        let env = self.buf.opts.env();
        // Per window match: the ranges of each visible line, its style, drawn over the search.
        type WinMatch = (Vec<Vec<Range<usize>>>, Style, bool);
        let win_matches: Vec<WinMatch> = self
            .win
            .matches
            .iter()
            .map(|m| {
                let ranges = match &m.re {
                    Some(re) => search::visible_matches(&text, re, visible.clone()),
                    None => {
                        let lines = text.line_count();
                        let pos = m.pos.iter().take_while(|p| p.0 != 0).filter(|p| p.0 as usize <= lines).map(|&(l, c, len)| {
                            let (start, end) = (text.line_to_offset(l as usize - 1), text.line_end(l as usize - 1));
                            if c == 0 { start..end } else { (start + c as usize - 1).min(end)..(start + (c - 1 + len) as usize).min(end) }
                        });
                        let mut pos: Vec<_> = pos.filter(|r| !r.is_empty()).collect();
                        pos.sort_by_key(|r| r.start);
                        search::visible_ranges(&text, pos, visible.clone())
                    }
                };
                (ranges, Style::Syntax(self.hl_groups.style_of_id(m.hlg_id, env)), m.priority > 0)
            })
            .collect();
        let overlay = |v: &mut Vec<(Range<usize>, Style)>, r: &Range<usize>, style: Style| {
            *v = mem::take(v).into_iter().flat_map(|(m, s)| [(m.start..m.end.min(r.start), s), (m.start.max(r.end)..m.end, s)]).filter(|(m, _)| !m.is_empty()).collect();
            v.push((r.clone(), style));
        };
        let matches: Vec<Vec<(Range<usize>, Style)>> = (0..visible.len())
            .map(|i| {
                let mut v: Vec<(Range<usize>, Style)> = Vec::new();
                for (ranges, style, _) in win_matches.iter().filter(|m| !m.2) {
                    ranges.get(i).into_iter().flatten().for_each(|r| overlay(&mut v, r, *style));
                }
                if in_range(i) {
                    all.get(i).into_iter().flatten().for_each(|r| overlay(&mut v, r, Style::Match));
                }
                for (over, style) in [(&cursearch, Style::CurSearch), (&cur, Style::IncSearch)] {
                    over.get(i).into_iter().flatten().for_each(|r| overlay(&mut v, r, style));
                }
                for (ranges, style, _) in win_matches.iter().filter(|m| m.2) {
                    ranges.get(i).into_iter().flatten().for_each(|r| overlay(&mut v, r, *style));
                }
                subst.get(i).into_iter().flatten().for_each(|r| overlay(&mut v, r, Style::Substitute));
                v.sort_by_key(|(r, _)| r.start);
                v
            })
            .collect();
        let mut rows: Vec<Vec<Span>> = Vec::new();
        // What each row shows, for the scroll the terminal is told and the rows drawn again as they were (`redraw.rs`).
        let mut keys: Vec<Option<RowKey>> = Vec::new();
        let mut text_rows: Vec<Option<TextRow>> = Vec::new();
        let mut gutter_spans: Vec<usize> = Vec::new();
        let geometry = (text_w, self.win.rows, gutter, wrap, self.win.left);
        let text_sig = TextSig { ts: self.buf.opts.tabstop, vts: vts.to_vec(), cpo_n: self.buf.opts.cpoptions.contains('n'), sbr: self.sbr_text() };
        // The text of a row is drawn again only with `'list'` off (its end depends on the row being the last one).
        let old_drawn = self.win.drawn.take();
        let index_for_scroll = old_drawn.as_ref().and_then(|d| d.index(geometry, self.buf.id, &text, &self.buf.redraw_log));
        let old = old_drawn.as_ref().zip(index_for_scroll.as_ref()).filter(|(d, _)| d.text_sig == text_sig && !self.win.opts.list);
        let mut cursor = (0, 0);
        let mut cursor_rows = 0..0;
        let mut n = self.win.top;
        while rows.len() < self.win.rows {
            if n >= text.line_count() {
                // `win_draw_end` without the margin: the char at column 0, before the fold, sign and number columns.
                // The whole row has the highlight of the `~`, as the cells after it are cleared with it.
                let eob = self.fillchar("eob", FILL_EOB).to_string();
                let pad = w.saturating_sub(str_width(&eob));
                rows.push(vec![Span { style: Style::EndOfBuffer, text: format!("{eob}{}", " ".repeat(pad)) }]);
                keys.push(None);
                text_rows.push(None);
                gutter_spans.push(0);
                continue;
            }
            // A closed fold is one row: its number, its text and the fill (`fold_line`).
            let (closed, info_here) = self.fold_and_info(n as i64 + 1);
            if let Some((first, last)) = closed {
                // The info is of the first line of the fold, which is this one unless the fold starts above.
                let info = if first == n as i64 + 1 { info_here } else { self.fold_info(first) };
                let text = self.get_foldtext(first, last, info.level);
                let mut spans = Vec::new();
                let cursor_in = (first - 1..last).contains(&(self.win.line as i64));
                if fdc > 0 && !stc {
                    spans.push(Span { style: self.fold_column_style(cursor_in), text: self.fold_column_text(first, fdc) });
                }
                if stc {
                    match self.stc_spans(first, 0, gutter, fdc) {
                        Some((cols, _)) => spans.extend(cols),
                        None => return Pane { rows: Vec::new(), cursor: (0, 0), cursor_rows: 0..0, gutter: 0, scroll: None, gutter_spans: Vec::new() },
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
                keys.push(Some((first as usize - 1, FOLD)));
                text_rows.push(None);
                gutter_spans.push(0);
                n = last as usize;
                continue;
            }
            let skip = if n == self.win.top { self.skip_rows() } else { 0 };
            let want = self.win.rows - rows.len();
            let sel = if active { self.selection(n) } else { 0..0 };
            let hole = if active { self.selection_hole(n) } else { None };
            let matches = matches.get(n - self.win.top).map_or(&[][..], Vec::as_slice);
            let styles_rc = syntax.get(n - self.win.top);
            let syntax = styles_rc.map_or(&[][..], |s| &s[..]);
            let cells = block.as_ref().filter(|(lines, _)| lines.contains(&n)).map(|(_, c)| c.clone());
            let style_at = |i: usize, x0: usize, x1: usize| {
                if (sel.contains(&i) && hole != Some(i)) || cells.as_ref().is_some_and(|c| x0 < c.end && x1 > c.start) {
                    Style::Reverse
                } else if let Some((_, s)) = matches.get(matches.partition_point(|(r, _)| r.end <= i)).filter(|(r, _)| r.start <= i) {
                    *s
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
                        None => return Pane { rows: Vec::new(), cursor: (0, 0), cursor_rows: 0..0, gutter: 0, scroll: None, gutter_spans: Vec::new() },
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
                        // `use_cursor_line_nr`: the number of the cursor line is `CursorLineNr` with 'cursorline' only.
                        let cul_nr = n == self.win.line && self.win.opts.cursorline;
                        if k == 0 {
                            if let Some(sp) = self.sign_in_number(rs.as_ref(), num_w, cul_nr) {
                                spans.push(sp);
                            } else {
                                let style = self.number_style(cul_nr, rs.as_ref());
                                let number = format!("{:>width$} ", self.shown_number(n, nu, rnu), width = num_w - 1);
                                let number = if self.win.opts.rightleft { rl_digits(&number) } else { number };
                                spans.push(Span { style, text: number });
                            }
                        } else {
                            // The blank under the number of a wrapped line has the highlight of the number (`win_line`).
                            let style = self.number_style(cul_nr, rs.as_ref());
                            spans.push(Span { style, text: " ".repeat(num_w) });
                        }
                    }
                    let last = r.done() && k + 1 == r.len();
                    let (lo, wr) = if wrap { (ww.row_start(k), ww) } else { (self.win.left, graphemes::Wrap::NONE) };
                    let gut = spans.len();
                    let by_runs = |i: usize| {
                        let (style, end) = style_run(start + i, &sel, hole, matches, syntax);
                        (style, end.saturating_sub(start))
                    };
                    // A row of the text that is only the text, the colors and the matches of its line is drawn again as it was.
                    let plain = sel.start >= sel.end && cells.is_none() && !self.win.opts.list;
                    let reused = old.as_ref().filter(|_| plain).and_then(|(d, index)| {
                        let t = d.text_rows.get(*index.get(&(n, k as u16))?)?.as_ref()?;
                        (same_styles(t.styles.as_ref(), styles_rc) && t.matches == matches).then_some(t)
                    });
                    let fresh;
                    let text_spans: &[Span] = match reused {
                        Some(t) => {
                            #[cfg(test)]
                            REUSED.with(|c| c.set(c.get() + 1));
                            &t.spans
                        }
                        None => {
                            let body = row_spans(seg, r.row_vcol(k), |i, x0, x1| style_at(start + i, x0, x1), cells.is_none().then_some(&by_runs as &dyn Fn(usize) -> (Style, usize)), lo, if wrap { ww.row_width(k) } else { text_w }, tabs, wr, last, self.win.opts.list);
                            // A row after the first starts with 'showbreak', in `NonText`.
                            fresh = if wrap && k > 0 && ww.sbr > 0 {
                                let shown: String = sbr_shown.chars().take(ww.row_width(k)).collect();
                                std::iter::once(Span { style: Style::NonText, text: shown }).chain(body).collect()
                            } else {
                                body
                            };
                            &fresh
                        }
                    };
                    text_rows.push(plain.then(|| TextRow { spans: text_spans.to_vec(), styles: styles_rc.cloned(), matches: matches.to_vec() }));
                    spans.extend_from_slice(text_spans);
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
                    keys.push(Some((n, k as u16)));
                    gutter_spans.push(gut);
                }
            });
            if n == self.win.line {
                cursor_rows = first_row..rows.len();
            }
            n += 1;
        }

        // What scrolled since the window was drawn: the rows that show what they showed, moved.
        debug_assert_eq!((keys.len(), text_rows.len(), gutter_spans.len()), (rows.len(), rows.len(), rows.len()));
        let scroll = index_for_scroll.as_ref().and_then(|ix| Drawn::scroll_from(ix, &keys));
        self.win.drawn = Some(Drawn { buf: self.buf.id, text: text.clone(), log_pos: self.buf.redraw_log.pos(), geometry, text_sig, keys, text_rows });
        let edge = if self.win.opts.rightleft { "<" } else { ">" };
        for r in &mut rows {
            for sp in r.iter_mut().filter(|sp| sp.text.contains('\u{2}')) {
                sp.text = sp.text.replace('\u{2}', edge);
            }
        }
        if self.win.opts.rightleft {
            // `grid_line_mirror`: every row is drawn from the right edge; what scrolls and the gutter are not looked at as they were.
            let mut cursor = cursor;
            let rows = rows.into_iter().map(|r| mirror_row(r, w)).collect::<Vec<_>>();
            // `curs_columns`: the cursor of a double-wide char is on its left cell.
            let wide = {
                let c = self.char_at((self.win.line, self.win.col));
                graphemes::width(&c.to_string(), 1) == 2 && !c.is_control()
            };
            cursor.0 = (w - 1).saturating_sub(cursor.0 + usize::from(wide));
            let n = rows.len();
            return Pane { rows, cursor, cursor_rows, gutter: 0, scroll: None, gutter_spans: vec![0; n] };
        }
        Pane { rows, cursor, cursor_rows, gutter, scroll, gutter_spans }
    }

    /// `Rows`: 'window' is the lines of the screen less one unless it was set (`set_shellsize`).
    fn set_term_rows(&mut self, h: usize) {
        self.term_rows = h;
        for o in [&mut self.buf.opts, &mut self.global_opts] {
            (o.term_rows, o.lines) = (h, h);
            if o.window >= h || !o.window_set {
                o.window = h.saturating_sub(1);
            }
        }
    }

    /// The size of the terminal, known before the first frame: the init file and the commands of the command line then run in
    /// windows of their real size (`scroll_cursor_halfway` and the like need it), as they do in Neovim.
    pub fn set_size(&mut self, w: usize, h: usize) {
        // The size `VimResized` compares with.
        self.au.term_size.get_or_insert((w, h));
        self.set_term_rows(h);
        let area = Rect { x: 0, y: 0, w: w.max(1), h: h.saturating_sub(self.buf.opts.cmdheight).max(1) };
        self.screen_changed(area);
        (self.cols, self.screen_drawn) = (area.w, true);
        (self.buf.opts.columns, self.global_opts.columns) = (area.w, area.w);
        let rects = self.win_rects();
        let status = 1usize;
        if let Some(&(_, r)) = rects.iter().find(|(id, _)| *id == self.win.id) {
            let rows = r.h.saturating_sub(status).max(1);
            if rows != self.win.rows {
                self.win.rows = rows;
                self.comp_scroll();
            }
            self.win.text_w = r.w.saturating_sub(self.gutter()).max(1);
        }
    }

    /// `same_rows` for this window, and the hashes of its rows kept for the next frame.
    #[allow(clippy::too_many_arguments)]
    fn row_flags(&mut self, rect: (usize, usize, usize, usize), gutter_w: usize, base_seq: u64, seq: u64, gutter: Vec<u64>, text: Vec<u64>, scroll: Option<(usize, usize, usize, bool)>, cursor_rows: Range<usize>, cursor_y: usize, gcols: bool) -> (Vec<Same>, isize) {
        // The gutter scrolls alone (with relative numbers, when the terminal can scroll columns) only where the text did not scroll.
        let gshift = if gcols && scroll.is_none() { gutter_shift(self.win.row_hashes.as_ref(), rect, gutter_w, base_seq, &gutter, cursor_y) } else { 0 };
        let flags = same_rows(self.win.row_hashes.as_ref(), rect, gutter_w, base_seq, &gutter, &text, scroll, gshift, &cursor_rows);
        self.win.row_hashes = Some(RowHashes { rect, seq, gutter_w, gutter, text, cursor_y, cursor_rows });
        (flags, gshift)
    }

    /// Lays out a `w`×`h` screen: the windows, then the status or command row.
    /// The size of the screen and of the windows on it for a frame of `w` by `h`.
    pub(super) fn lay_out_screen(&mut self, w: usize, h: usize) -> (usize, Rect, Vec<(usize, Rect)>) {
        let w = w.max(1);
        self.set_term_rows(h);
        let area = Rect { x: 0, y: 0, w, h: h.saturating_sub(self.buf.opts.cmdheight).max(1) };
        self.screen_changed(area);
        self.cols = w;
        self.screen_drawn = true;
        let rects = self.win_rects();
        (w, area, rects)
    }

    /// What a frame leaves for the next command, without making the rows: the size of the current window and its top line, cursor cell
    /// and `w_botline` (`normal_redraw` does this after every command, drawn or not). A loop that has input waiting calls this instead
    /// of `frame` and `draw`; the rows are made by the next frame, which the windows do not need to have had in between.
    pub fn settle(&mut self, w: usize, h: usize) {
        let (_, _, rects) = self.lay_out_screen(w, h);
        if let Some(&(_, r)) = rects.iter().find(|(id, _)| *id == self.win.id) {
            self.window_layout(r.w, r.h.saturating_sub(1).max(1), true);
        }
    }

    /// Whether `settle` is enough after a command: what a frame decides on its own (a message of several rows and its prompt, the bell,
    /// the clipboard, a pop-up, the wildmenu or list of matches of the command line, the width a `'statuscolumn'` takes) is not there to decide.
    pub fn can_settle(&self, w: usize) -> bool {
        // `wild_draw` keeps where the menu items are (`menu_hit`) for the mouse: a frame left out would leave a click on the old places.
        !self.wild.as_ref().is_some_and(|wi| wi.menu || wi.list)
            && self.popup.is_none()
            && self.keep_msg.is_none()
            && self.bell.is_none()
            && self.regs.clipboard.is_none()
            && self.host_request.is_none()
            && !self.showing_match
            && self.msgs.pager.is_none()
            && !self.msgs.hit_enter
            && !self.msgs.text().contains('\n')
            && self.msgs.text().len() < w
            && self.win.opts.fold.statuscolumn.is_empty()
            && self.screen_drawn
    }

    pub fn frame(&mut self, w: usize, h: usize) -> Frame {
        // A frame is drawn when the keys stop (or after `MAX_SKIP`): the preview that was left for the last key is made if none waits.
        if self.incsearch_postponed && matches!(self.mode, Mode::Search(_) | Mode::Command(_)) && !self.char_avail() {
            self.line_changed(true);
        }
        // The 'inccommand' preview is drawn with the command's change in place (`update_screen` in `cmdpreview_may_show`).
        if let Some(f) = self.cmdpreview_frame(w, h) {
            return f;
        }
        self.frame_now(w, h)
    }

    /// `frame` once the previews are made.
    pub(super) fn frame_now(&mut self, w: usize, h: usize) -> Frame {
        // `update_screen`: once the intro may not be shown it never comes back.
        if self.still_may_intro && !self.may_show_intro() {
            self.still_may_intro = false;
        }
        let base_seq = self.frame_seq;
        self.frame_seq += 1;
        let seq = self.frame_seq;
        // `update_screen` shows `keep_msg` and forgets it.
        self.keep_msg = None;
        // Set again by `syntax_lines` if a window still waits for a parse: a frame that does not ask for it needs no more.
        self.parse_pending = false;
        let (w, area, rects) = self.lay_out_screen(w, h);
        let single = rects.len() == 1;
        // `laststatus`: a status row per window, never, only with several windows, or always.
        let has_status = true;
        // The message row shows the ruler when the current window has no status row to show it: with 'laststatus' 0 the windows at
        // the bottom have their (hidden) status row below the screen area.
        let cur_status = self.buf.opts.laststatus == 3 || self.below_of(self.win.id) == 1 && rects.iter().find(|(id, _)| *id == self.win.id).is_none_or(|(_, r)| r.y + r.h <= area.h);
        // Each screen row: segments by column, each exactly as wide as its window.
        let mut grid: Vec<Vec<(usize, Vec<Span>)>> = (0..area.h).map(|_| Vec::with_capacity(if single { 2 } else { 4 })).collect();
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
        let mut panes = Vec::new();
        // Whether the gutter of a window can scroll alone: the terminal scrolls a range of columns (`DECSLRM`).
        let gcols = self.shown.tui.scrolls_columns();
        // For each row, whether every window on it has it as the terminal has it (`same_rows`); not with one status line for all windows.
        let mut same_acc: Vec<Option<bool>> = vec![None; area.h];
        let skippable = !global;
        // For each row, what of each window's segment of it `draw` need not build: where the segment is, and how.
        let mut skip_info: Vec<Vec<(usize, SegSkip)>> = (0..area.h).map(|_| Vec::new()).collect();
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
            let cursor_rows_in_pane = pane.cursor_rows.clone();
            panes.push(PaneRect { x: r.x, y: r.y, w: r.w, h: pane.rows.len().min(text_h), gutter: pane.gutter, scroll: pane.scroll, gutter_shift: 0 });
            let (mut gutter_hashes, mut text_hashes) = (Vec::with_capacity(pane.rows.len()), Vec::with_capacity(pane.rows.len()));
            for (i, mut spans) in pane.rows.into_iter().enumerate() {
                // One window needs no padding: rows are cleared to their end.
                if !single {
                    let used: usize = spans.iter().map(|s| str_width(&s.text)).sum();
                    if used < r.w {
                        spans.push(Span { style: Style::Plain, text: " ".repeat(r.w - used) });
                    }
                }
                if skippable {
                    let g = pane.gutter_spans.get(i).copied().unwrap_or(0).min(spans.len());
                    gutter_hashes.push(row_hash(&spans[..g]));
                    text_hashes.push(row_hash(&spans[g..]));
                }
                put(r.x, r.y + i, spans);
            }
            let mut row_same: Vec<Same> = Vec::new();
            if skippable {
                let rect = (r.x, r.y, r.w, text_h);
                // The cursor line has the background of `CursorLine` on the spans `draw` makes of it, whatever the spans say.
                let cursor_rows = if active && self.win.opts.cursorline { cursor_rows_in_pane.clone() } else { 0..0 };
                let cursor_y = cursor_rows_in_pane.start;
                let (same, gshift) = if active { self.row_flags(rect, pane.gutter, base_seq, seq, gutter_hashes, text_hashes, pane.scroll, cursor_rows, cursor_y, gcols) } else { self.with_window(id, |e| e.row_flags(rect, pane.gutter, base_seq, seq, gutter_hashes, text_hashes, pane.scroll, cursor_rows, cursor_y, gcols)) };
                row_same = same;
                if let Some(p) = panes.last_mut() {
                    p.gutter_shift = gshift;
                }
                let end = if single { w } else { r.x + r.w };
                for (i, same) in row_same.iter().enumerate() {
                    if let Some(a) = same_acc.get_mut(r.y + i) {
                        *a = Some(a.unwrap_or(true) && *same == Same::All);
                    }
                    if let Some(info) = skip_info.get_mut(r.y + i) {
                        info.push((r.x, SegSkip { same: *same, gut_spans: pane.gutter_spans.get(i).copied().unwrap_or(0), gutter_w: pane.gutter, end }));
                    }
                }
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
                if let Some(a) = same_acc.get_mut(r.y + text_h) {
                    *a = Some(false);
                }
            }
            if r.x + r.w < w {
                let end = if global { r.y + text_h } else { r.y + r.h };
                if global {
                    vseps.push((r.x + r.w, r.y, end));
                } else {
                    for y in r.y..end {
                        put(r.x + r.w, y, vec![Span { style: Style::Split, text: "│".into() }]);
                        // The separator is where the window's right edge is: as the rows of the window are, it is.
                        if let Some(Same::All) = row_same.get(y - r.y).copied()
                            && let Some(info) = skip_info.get_mut(y)
                        {
                            info.push((r.x + r.w, SegSkip { same: Same::All, gut_spans: 0, gutter_w: 0, end: r.x + r.w + 1 }));
                        } else if let Some(a) = same_acc.get_mut(y) {
                            *a = Some(false);
                        }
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
        let mut skips: Vec<Vec<SkipRun>> = Vec::with_capacity(area.h);
        let mut rows: Vec<Vec<Span>> = grid
            .into_iter()
            .zip(skip_info)
            .map(|(mut segs, info)| {
                segs.sort_by_key(|(x, _)| *x);
                // The spans of each segment and the columns of what `draw` need not build of it (`Frame::skips`).
                let mut runs: Vec<SkipRun> = Vec::new();
                let mut row: Vec<Span> = if segs.len() == 1 { Vec::new() } else { Vec::with_capacity(segs.iter().map(|(_, s)| s.len()).sum()) };
                let mut one = None;
                let len = segs.len();
                for (x, spans) in segs {
                    let at = row.len();
                    if let Some((_, sk)) = info.iter().find(|(ix, _)| *ix == x) {
                        match sk.same {
                            Same::All => runs.push(SkipRun { spans: at..at + spans.len(), cols: x..sk.end }),
                            Same::Text if sk.gut_spans < spans.len() => runs.push(SkipRun { spans: at + sk.gut_spans..at + spans.len(), cols: x + sk.gutter_w..sk.end }),
                            _ => {}
                        }
                    }
                    if len == 1 {
                        one = Some(spans);
                    } else {
                        row.extend(spans);
                    }
                }
                skips.push(runs);
                // One segment (a window with nothing beside it) is the row as it is: no copy.
                one.unwrap_or(row)
            })
            .collect();
        let input = match &self.mode {
            // The lines of a here document have no `:` (`getexline` with no first character).
            Mode::Command(s) if self.scripts.pending_here.is_some() || self.scripts.pending_func.is_some() || self.scripts.pending_append.is_some() => Some((s.clone(), self.line_pos)),
            // `input()`: the prompt, then the line (`*` for each char of a secret one).
            Mode::Command(s) if self.input_line.is_some() => {
                let i = self.input_line.as_ref().unwrap();
                if i.secret {
                    let before = s[..self.line_pos.min(s.len())].chars().count();
                    Some((format!("{}{}", i.prompt, "*".repeat(s.chars().count())), i.prompt.len() + before))
                } else {
                    Some((format!("{}{s}", i.prompt), i.prompt.len() + self.line_pos))
                }
            }
            Mode::Command(s) => Some((format!(":{s}"), 1 + self.line_pos)),
            Mode::Search(s) => Some((format!("{}{s}", if self.search_back { '?' } else { '/' }), 1 + self.line_pos)),
            Mode::Expr(s) => Some((format!("={s}"), 1 + self.line_pos)),
            _ => None,
        };
        // Rows are the windows' own but for the command line row: no command line typed, no message over them, no menu.
        let mut quiet = input.is_none() && self.buf.opts.cmdheight > 0 && skippable;
        let grid_rows = rows.len();
        // `cursor_get_mode_idx`: Replace, Insert, the command line (at its end, overstriking, inserting), an operator waiting, Visual, Normal.
        let in_mode = match &self.mode {
            _ if self.showing_match => super::cursor::SM,
            Mode::Insert if self.replacing.is_some() => super::cursor::R,
            Mode::Insert => super::cursor::I,
            Mode::Visual(_) if self.sel_exclusive() => super::cursor::VE,
            Mode::Visual(_) => super::cursor::V,
            _ if super::parse::op_pending(&self.pending) => super::cursor::O,
            _ => super::cursor::N,
        };
        let line_idx = match &self.mode {
            Mode::Command(s) | Mode::Search(s) | Mode::Expr(s) if self.line_pos < s.len() => if self.line_over { super::cursor::CR } else { super::cursor::CI },
            _ => super::cursor::C,
        };
        let (cmd_rows, cursor, bar) = if let Some((input, upto)) = input {
            // The line wraps onto the rows above the last one, which the windows give up.
            let (row, x) = wrap_cursor(&input[..upto], w);
            // 'rightleftcmd': a line that fits one row is drawn reversed from the right edge, the cursor with it (a longer one: as it is).
            let rl = self.rl_search_line() && str_width(&input) < w;
            let (x, input) = if rl {
                let cells = str_width(&input[..upto]);
                let text: String = graphemes::iter(&input).rev().collect();
                (w - 1 - cells, format!("{}{text}", " ".repeat(w - str_width(&input))))
            } else {
                (x, input)
            };
            let mut lines = wrap(&input, w);
            lines.resize(lines.len().max(row + 1), String::new());
            let n = lines.len();
            let cmd_rows: Vec<Vec<Span>> = lines.into_iter().map(|text| vec![Span { style: Style::Plain, text }]).collect();
            (cmd_rows, (x, (area.h + 1 - n + row).saturating_sub(usize::from(self.buf.opts.cmdheight == 0))), line_idx)
        } else if self.buf.opts.cmdheight == 0 && self.msgs.text().is_empty() {
            // 'cmdheight' 0: no mode, ruler or pending keys, the row is the windows' until a message needs it.
            (Vec::new(), cursor, in_mode)
        } else {
            (vec![self.message_row(w, cur_status)], cursor, in_mode)
        };
        // With 'cmdheight' 0 the command line and the messages are drawn over the last rows of the windows.
        rows.truncate(rows.len().saturating_sub(cmd_rows.len().saturating_sub(usize::from(self.buf.opts.cmdheight > 0))));
        let cmd_start = rows.len();
        rows.extend(cmd_rows);
        let wild = self.wild_draw(w, cmd_start);
        quiet &= wild.is_empty();
        for (y, x, spans) in wild {
            overlay(&mut rows[y], x, spans);
        }
        let compl = self.compl_pum_draw();
        let compl = self.blend_pum(&rows, compl);
        quiet &= compl.is_empty();
        for (y, x, spans) in compl {
            if let Some(row) = rows.get_mut(y) {
                overlay(row, x, spans);
            }
        }
        // The pop-up menu is over everything but the cursor.
        let popup = self.popup_draw(rows.len());
        quiet &= popup.is_empty();
        for (y, x, spans) in popup {
            overlay(&mut rows[y], x, spans);
        }
        // The intro goes over the screen (`intro_message`); `:intro` clears it first (`screenclear`).
        if self.intro_colon {
            rows.iter_mut().for_each(Vec::clear);
        }
        if self.still_may_intro || self.intro_colon {
            let intro = self.intro_rows(w, h, area.h, self.intro_colon);
            quiet &= intro.is_empty() && !self.intro_colon;
            for (y, x, spans) in intro {
                if let Some(row) = rows.get_mut(y) {
                    overlay(row, x, spans);
                }
            }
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
            (self.msgs.hit_enter, self.msgs.prompt) = (true, self.buf.opts.msg_hit_enter && !self.dialog);
            quiet = false;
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
                (cursor, bar) = ((str_width(prompt).min(w - 1), rows.len() - 1), super::cursor::N);
            } else {
                self.msgs.pager = None;
                // shortcut: with `nomore` output taller than the screen shows its last rows, when someone needs them cut differently
                rows.pop();
                let prompt = usize::from(self.msgs.prompt);
                let keep = (rows.len() + 1 - prompt).min(lines.len());
                rows.truncate((rows.len() + 1).saturating_sub(keep + prompt));
                rows.extend(lines[lines.len() - keep..].iter().map(|(l, style)| self.msg_line_spans(l, *style)));
                if self.dialog {
                    // The rows stay until the answer.
                } else if !self.msgs.prompt {
                    let wait = self.buf.opts.msg_wait.unwrap_or(0);
                    self.msgs.deadline.get_or_insert_with(|| Instant::now() + Duration::from_millis(wait as u64));
                } else {
                    let prompt = "Press ENTER or type command to continue";
                    rows.push(vec![Span { style: Style::MoreMsg, text: fit(prompt, w) }]);
                    (cursor, bar) = ((str_width(prompt).min(w - 1), rows.len() - 1), super::cursor::N);
                }
            }
        }
        // A command line, a message or a menu over the windows: the terminal shows them, not the rows the windows hashed, so the next frame
        // cannot take its rows for the ones that are there.
        if !quiet {
            self.win.row_hashes = None;
            self.windows.iter_mut().for_each(|w| w.row_hashes = None);
        }
        // The rest of a command line taller than a row: 'cmdheight'.
        for _ in 1..self.buf.opts.cmdheight {
            rows.push(Vec::new());
        }
        Frame {
            same: (0..rows.len()).map(|y| quiet && y < grid_rows && same_acc.get(y).copied().flatten() == Some(true)).collect(),
            skips: if quiet { skips.resize(rows.len(), Vec::new()); skips } else { vec![Vec::new(); rows.len()] },
            seq,
            base_seq,
            rows,
            cursor,
            cursor_style: self.cursor_style(bar),
            bell: self.bell.take(),
            cursor_line: self.win.opts.cursorline.then_some(cursor_rows),
            cursor_cols,
            ui: hl::Ui::new(&self.hl_groups, self.buf.opts.env()),
            ui_alt: hl::Ui::new(&self.hl_groups, { let e = self.buf.opts.env(); hl::Env { gui: !e.gui, ..e } }),
            clipboard: self.regs.clipboard.take(),
            width: w,
            panes,
        }
    }

    /// The message row when no command line is being typed: the message, or the mode and the
    /// recording register, with the pending keys and the cursor position on the right.
    fn message_row(&mut self, w: usize, has_status: bool) -> Vec<Span> {
        let o = &self.buf.opts;
        let (style, left, sub) = if self.msgs.text().is_empty() {
            let mode = match self.mode {
                Mode::Insert if self.replacing.is_some() => "-- REPLACE --",
                Mode::Insert => "-- INSERT --",
                Mode::Visual(VKind::Char) => "-- VISUAL --",
                Mode::Visual(VKind::Line) => "-- VISUAL LINE --",
                Mode::Visual(VKind::Block) => "-- VISUAL BLOCK --",
                _ => "",
            };
            let rec = self.recording.map_or_else(String::new, |r| format!("recording @{r}"));
            // `showmode()` with `edit_submode`: "--", the name of the completion mode and what `ins_compl_show_statusmsg` says after it,
            // without the closing " --" (`'shortmess'` `c` leaves the name out).
            if o.showmode && self.compl.started && !self.compl.eval && !o.shortmess.contains('c') && matches!(self.mode, Mode::Insert) {
                let mut left = "-- Keyword completion (^N^P)".to_string();
                let mut tail = None;
                if let Some((text, group)) = &self.compl.extra {
                    left.push(' ');
                    let st = match *group {
                        "ErrorMsg" => Style::ErrorMsg,
                        "WarningMsg" => Style::WarningMsg,
                        "Question" => Style::Question,
                        _ => Style::ModeMsg,
                    };
                    tail = Some((text.clone(), st));
                }
                (Style::ModeMsg, left, tail)
            } else {
                (Style::ModeMsg, format!("{}{rec}", if o.showmode { mode } else { "" }), None)
            }
        } else {
            (msg_style(self.msgs.level()), msg_cells(self.msgs.text()), None)
        };
        // The pending keys and the ruler go where `comp_col` puts them, when the message leaves room.
        let (sc_col, _) = self.comp_col(w, has_status);
        let keys = if o.showcmd && o.showcmdloc == "last" { self.showcmd_text() } else { String::new() };
        let mut right: Vec<(usize, Vec<Span>)> = Vec::new();
        if !keys.is_empty() {
            right.push((sc_col, vec![Span { style: Style::Plain, text: keys }]));
        }
        if !has_status && let Some(r) = self.ruler_cells(w) {
            right.push(r);
        }
        let mut spans = Vec::new();
        let lw = str_width(&left) + sub.as_ref().map_or(0, |(t, _)| str_width(t));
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
        if let Some((text, st)) = sub {
            // The name of the completion mode and what follows it, in their own groups.
            let mut row = self.msg_line_spans(&left, style);
            row.push(Span { style: st, text });
            if tail.is_empty() {
                let have = str_width(&left) + row.last().map_or(0, |s| str_width(&s.text));
                row = take_cols(&row, 0, w);
                row.push(Span { style, text: " ".repeat(w.saturating_sub(have)) });
            }
            spans.extend(row);
            spans.extend(tail);
        } else if tail.is_empty() {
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

    /// The pop-up menu (`pum_redraw`), as `(row, column, spans)` to lay over the rows: a space before the text, the text cut with a `>` when it does
    /// not fit and filled with spaces, the row of the selected item in `PmenuSel`.
    fn popup_draw(&self, nrows: usize) -> Vec<(usize, usize, Vec<Span>)> {
        let Some(p) = &self.popup else { return Vec::new() };
        (0..p.height)
            .filter(|i| p.row + i < nrows)
            .map(|i| {
                let text = &p.items[i];
                let mut t = if str_width(text) > p.width { format!("{}>", fit(text, p.width.saturating_sub(1))) } else { fit(text, p.width) };
                if p.col > 0 {
                    t.insert(0, ' ');
                }
                let style = if p.sel == Some(i) { Style::PmenuSel } else { Style::Pmenu };
                (p.row + i, p.left, vec![Span { style, text: t }])
            })
            .collect()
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
        let (w, h) = crate::term::size()?;
        // The terminal reflows or clears on a resize: nothing of what it showed is known any more.
        if self.shown.size != (w, h) {
            self.shown.reset((w, h));
        }
        let f = self.frame(w.into(), h.into());
        // `normal_check`: `WinScrolled` and `WinResized` start from the first screen.
        if matches!(self.mode, super::Mode::Normal | super::Mode::Visual(_)) {
            self.may_make_initial_scroll_size_snapshot();
        }
        if let Some((w, h)) = self.resize_request.take() {
            write!(out, "\x1b[8;{h};{w}t")?;
        }
        draw(&f, &mut self.shown, out)
    }

    /// `screen_resize` for `'lines'` and `'columns'`: `check_screensize` keeps the size between what the windows need and 1000 rows,
    /// 12 and 10000 columns; a terminal is asked for the size (it tells the real one by a resize), a script without one gets it.
    pub(super) fn screen_resize(&mut self, w: usize, h: usize) {
        let (w, h) = (w.clamp(12, 10000), h.clamp(self.buf.opts.min_rows, 1000));
        if !self.headless {
            self.resize_request = Some((w, h));
        }
        self.shown.reset((w as u16, h as u16));
        let (cols, rows) = (self.cols, self.term_rows);
        self.au.term_size.get_or_insert((cols, rows));
        self.check_resized(w, h);
        // The options show what the screen has now.
        for o in [&mut self.buf.opts, &mut self.global_opts] {
            (o.lines, o.columns) = (h, w);
        }
    }

    /// The process was stopped and continued: the terminal was used by something else, so the next frame is written whole.
    pub fn resumed(&mut self) {
        self.invalidate_screen();
    }

    /// The terminal shows something else than what was drawn (`:redraw`): the next frame is written whole.
    pub(super) fn invalidate_screen(&mut self) {
        self.shown.reset((0, 0));
    }

    /// What the terminal is (`main`: `$TERM`, the terminfo database), asked once at start. What was found out about it (margins, synchronized
    /// output) is kept.
    pub fn set_terminal(&mut self, caps: super::tui::caps::Caps) {
        let (margins, sync) = (self.shown.tui.has_left_and_right_margin_mode, self.shown.tui.has_sync_mode);
        self.shown = Shown::new(caps);
        self.shown.set_margins(margins);
        self.shown.set_sync(sync);
    }

    /// The capabilities of the terminal (`&t_Co`, `&term`).
    pub(super) fn tty_caps(&self) -> &super::tui::caps::Caps {
        &self.shown.tui.caps
    }

    /// What the terminal answered to the queries for left and right margins (`DECSLRM`) and synchronized output, found out by `main`.
    pub fn set_terminal_modes(&mut self, margins: bool, sync: bool) {
        self.shown.set_margins(margins);
        self.shown.set_sync(sync);
    }
}

/// The column (cluster index) of byte offset `start` in line `lnum` of `text`, as `col_of` of the whole line gives it, reading only the start
/// of the line: a line of megabytes is not copied and scanned for each key typed in it. A few chars past `start` are read, because a cluster
/// that ends at `start` goes on when the next char combines with it.
pub(super) fn edit_col(text: &piece_tree::Text, lnum: usize, start: usize) -> usize {
    let (ls, le) = (text.line_to_offset(lnum), text.line_end(lnum));
    graphemes::col_of(&text.slice(ls..text.floor_char_boundary((start + 16).min(le))), start - ls)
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
        // `setcellwidths()` comes before the widths of Unicode (`utf_char2cells`).
        c if let Some(w) = graphemes::cell_override(c) => w,
        // The common wide chars (ideographs, kana, Hangul syllables) without the table lookup: it is
        // what a long CJK line pays per char (`wide_fast_path_agrees_with_unicode_width` checks the ranges).
        '\u{4E00}'..='\u{9FFF}' | '\u{3041}'..='\u{3096}' | '\u{30A1}'..='\u{30FA}' | '\u{AC00}'..='\u{D7A3}' => 2,
        // U+0080-U+009F are drawn as `<80>`, a char `utf_printable` refuses as `<200b>`.
        c if c.is_control() => 4,
        c if graphemes::transchar(c).is_some() => 6,
        c => c.width().unwrap_or(1),
    }
}

/// The style of cluster `i` of a line (the selection over search matches over the syntax) and where its run ends, past which it may
/// change: the same as `style_at` of `window_rows_once` without a Visual block, a run at a time.
pub(super) fn style_run(i: usize, sel: &Range<usize>, hole: Option<usize>, matches: &[(Range<usize>, Style)], syntax: &[Option<hl::Style>]) -> (Style, usize) {
    // The cluster of the cursor (`hole`) is not in the selection.
    if sel.contains(&i) && hole != Some(i) {
        return (Style::Reverse, hole.filter(|h| *h > i && sel.contains(h)).unwrap_or(sel.end));
    }
    // The selection starts ahead.
    let mut end = if i < sel.start && sel.start < sel.end { sel.start } else { usize::MAX };
    if hole == Some(i) {
        end = i + 1;
    }
    let at = matches.partition_point(|(r, _)| r.end <= i);
    match matches.get(at) {
        Some((r, s)) if r.start <= i => (*s, end.min(r.end)),
        next => {
            if let Some((r, _)) = next {
                end = end.min(r.start);
            }
            let color = syntax.get(i).copied().flatten();
            // The run of the same syntax style; past the styles everything is plain.
            let same = syntax.get(i..).map_or(0, |rest| rest.iter().take_while(|c| **c == color).count());
            if i + same < syntax.len() || color.is_some() {
                end = end.min(i + same.max(1));
            }
            (color.map_or(Style::Plain, Style::Syntax), end)
        }
    }
}

// Rows drawn again from the last frame, counted by the tests.
#[cfg(test)]
thread_local! {
    pub(super) static REUSED: std::cell::Cell<usize> = const { std::cell::Cell::new(0) };
}

/// Whether two lines have the very colors that were asked for once (the same `Rc`), or both none.
fn same_styles(a: Option<&LineStyles>, b: Option<&LineStyles>) -> bool {
    match (a, b) {
        (Some(a), Some(b)) => Rc::ptr_eq(a, b),
        (None, None) => true,
        _ => false,
    }
}

/// `row_spans` of a row of printable ASCII (a cell for each byte, no tab, `list` off): by runs of one style instead of by cluster.
fn ascii_row_spans(line: &str, vcol0: usize, runs: &dyn Fn(usize) -> (Style, usize), style_at: &dyn Fn(usize, usize, usize) -> Style, left: usize, right: usize, last: bool) -> Vec<Span> {
    let mut spans: Vec<Span> = Vec::new();
    // The bytes whose cell is inside the window: `left <= vcol0 + i < right`.
    let hi = right.saturating_sub(vcol0).min(line.len());
    let mut i = left.saturating_sub(vcol0);
    while i < hi {
        let (style, end) = runs(i);
        let end = end.clamp(i + 1, hi);
        match spans.last_mut() {
            Some(s) if s.style == style => s.text.push_str(&line[i..end]),
            _ => spans.push(Span { style, text: line[i..end].to_string() }),
        }
        i = end;
    }
    // The line break shows as one cell after the last row of the line when selected.
    if last && (left..right).contains(&(vcol0 + line.len())) && style_at(line.len(), usize::MAX, usize::MAX) == Style::Reverse {
        match spans.last_mut() {
            Some(s) if s.style == Style::Reverse => s.text.push(' '),
            _ => spans.push(Span { style: Style::Reverse, text: " ".into() }),
        }
    }
    spans
}

/// Cells of `line` between screen columns `left` and `left + width`, styled per cluster.
/// Tabs expand to spaces (`>` then spaces with `list`), control chars show as `?`, a cluster of no
/// width (a lone combining mark) is drawn on a space, and a wide cluster cut by the edge shows as
/// spaces.
#[allow(clippy::too_many_arguments)]
pub(super) fn row_spans(line: &str, vcol0: usize, style_at: impl Fn(usize, usize, usize) -> Style, runs: Option<&dyn Fn(usize) -> (Style, usize)>, left: usize, width: usize, tabs: graphemes::Tabs, wrap: graphemes::Wrap, last: bool, list: bool) -> Vec<Span> {
    if let Some(runs) = runs
        && !list
        && wrap.sbr == 0
        && line.bytes().all(|b| (0x20..0x7f).contains(&b))
    {
        return ascii_row_spans(line, vcol0, runs, &style_at, left, left + width, last);
    }
    let mut spans: Vec<Span> = Vec::new();
    let (mut x, mut i) = (vcol0, 0);
    let right = left + width;
    // The row after the first starts with the text of 'showbreak' (drawn by the caller); the cells of the text begin after it.
    let left = if wrap.sbr > 0 && left > 0 && !wrap.is_none() { left + wrap.sbr.min(width) } else { left };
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
        // A wide char the right edge cuts is a `>` (`NonText`) in the last cell.
        if cw == 2 && x0 >= left && x1 > right && matches!(glyph, Glyph::Char(_) | Glyph::Str(_)) {
            if spans.last().is_none_or(|s| s.style != Style::NonText) {
                spans.push(Span { style: Style::NonText, text: String::new() });
            }
            // (`\u{2}` is the `>` of the right edge, or the `<` of the left one that is the right edge of a 'rightleft' window.)
            spans.last_mut().expect("just pushed").text.push('\u{2}');
            return false;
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
        // The `>` a wide char leaves at the end of a row is `NonText`.
        let style = if matches!(glyph, Glyph::Filler) { Style::NonText } else { style_at(i, x0, x1) };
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
        if c.filler > 0 && !put(i, c.vcol, c.filler, Glyph::Filler) {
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
pub(super) fn str_width(s: &str) -> usize {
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

/// `grid_line_mirror` of a row of `w` cells: the clusters in the other order, from the right edge; the row is cleared on the left.
fn mirror_row(row: Vec<Span>, w: usize) -> Vec<Span> {
    let mut cells: Vec<(String, Style, usize)> = Vec::new();
    let mut used = 0;
    for s in row {
        for g in graphemes::iter(&s.text) {
            let cw = graphemes::width(g, 1);
            if used + cw > w {
                break;
            }
            used += cw;
            cells.push((g.to_string(), s.style, cw));
        }
    }
    let mut out: Vec<Span> = Vec::new();
    let mut push = |text: &str, style: Style| match out.last_mut() {
        Some(l) if l.style == style => l.text.push_str(text),
        _ => out.push(Span { style, text: text.to_string() }),
    };
    if used < w {
        push(&" ".repeat(w - used), Style::Plain);
    }
    for (g, style, _) in cells.iter().rev() {
        push(g, *style);
    }
    out
}

/// `rl_mirror_ascii` of the number of a line: its digits the other way round, as the row they are in is mirrored.
fn rl_digits(s: &str) -> String {
    let (lead, rest) = s.split_at(s.len() - s.trim_start().len());
    let digits = rest.trim_end();
    format!("{lead}{}{}", digits.chars().rev().collect::<String>(), &rest[digits.len()..])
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
