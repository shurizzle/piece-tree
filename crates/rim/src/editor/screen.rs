//! What the terminal shows, as a grid of cells: what a frame changes, and the scrolls that save writing it.
//!
//! `draw` turns a `Frame` (rows of styled spans) into cells, compares them with the cells the last frame left on the terminal and
//! writes only the runs that differ. Before that it looks for rectangles that moved (a scroll) and has the terminal move them:
//! whole rows with the scroll region (`DECSTBM`), or a range of columns when the terminal has left and right margins (`DECSLRM`),
//! so a window beside another one scrolls alone and the number column of a window scrolls apart from its text.

use std::{
    io::{self, Write},
    mem,
    ops::Range,
};

use crossterm::{
    cursor::{self, MoveTo, SetCursorStyle},
    queue,
    style::{Attribute, Color, Print, SetAttribute, SetBackgroundColor, SetForegroundColor},
    terminal,
};

use super::{
    graphemes,
    highlight::{self as hl, Attrs},
    registers::osc52,
    render::{Frame, Style},
};

/// The second half of a wide char.
const CONT: u32 = 0x7fff_fffe;
/// The terminal shows something that is not known (never written, or scrolled in).
const UNKNOWN: u32 = 0x7fff_ffff;
/// A glyph with this bit set is the index of a cluster of several chars.
const CLUSTER: u32 = 0x8000_0000;
/// Clusters of several chars kept; past it the table starts again (and the whole screen is written).
const MAX_CLUSTERS: usize = 4096;
/// Styles kept (they are ids of 16 bits); past it the table starts again.
const MAX_STYLES: usize = 60_000;
/// Equal cells between two changed ones that are written too: a move of the cursor costs about as much.
const GAP: usize = 4;
/// Changed rows a scroll must have to be looked for, and the rows of a rectangle worth looking in.
const MIN_ROWS: usize = 3;
/// Bytes a scroll must save: the escapes cost about 12 (rows) or 36 (columns), a changed row of text more.
const MIN_GAIN: isize = 48;

/// A window's place on the screen: its text rows (not its status row) and the width of what comes before the text (fold, sign and
/// number columns), which scrolls apart from the text with `'relativenumber'`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct PaneRect {
    pub x: usize,
    pub y: usize,
    pub w: usize,
    pub h: usize,
    pub gutter: usize,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Cell {
    glyph: u32,
    style: u16,
}

const UNKNOWN_CELL: Cell = Cell { glyph: UNKNOWN, style: 0 };

#[derive(Default)]
struct Grid {
    w: usize,
    h: usize,
    cells: Vec<Cell>,
}

impl Grid {
    fn resize(&mut self, w: usize, h: usize) {
        (self.w, self.h) = (w, h);
        self.cells.clear();
        self.cells.resize(w * h, UNKNOWN_CELL);
    }

    fn row(&self, y: usize) -> &[Cell] {
        &self.cells[y * self.w..(y + 1) * self.w]
    }

    fn slice(&self, y: usize, cols: &Range<usize>) -> &[Cell] {
        &self.cells[y * self.w + cols.start..y * self.w + cols.end]
    }
}

/// What the terminal shows after the last `draw`, and what `draw` needs to know about the terminal.
#[derive(Default)]
pub struct Shown {
    pub(super) size: (u16, u16),
    shown: Grid,
    /// The grid of the frame being drawn, kept to be reused.
    next: Grid,
    palette: Vec<hl::Style>,
    clusters: Vec<Box<str>>,
    bar: Option<bool>,
    cursor: Option<(usize, usize)>,
    /// The terminal has left and right margins (`DECSLRM`), so a range of columns can scroll alone.
    pub(super) margins: bool,
}

impl Shown {
    /// Nothing of the screen is known (a resize, `:redraw`).
    pub(super) fn reset(&mut self, size: (u16, u16)) {
        self.size = size;
        self.shown = Grid::default();
        self.palette.clear();
        self.clusters.clear();
        self.cursor = None;
    }
}

/// `hl::Style` of what a span draws: the group, with `Normal` under it and the cursor line's background (`line_bg`) between.
fn resolve(style: Style, line_bg: bool, ui: &hl::Ui) -> hl::Style {
    let st = match style {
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
    hl::Style { fg: st.fg.or(ui.normal.fg), bg: st.bg.or(if line_bg { ui.cursor_line.bg } else { None }).or(ui.normal.bg), attrs: st.attrs }
}

/// The tables the cells of a frame refer to.
struct Tables<'a> {
    palette: &'a mut Vec<hl::Style>,
    clusters: &'a mut Vec<Box<str>>,
    /// A table filled up: the next frame writes everything again.
    full: bool,
}

impl Tables<'_> {
    fn style(&mut self, st: hl::Style) -> u16 {
        if let Some(i) = self.palette.iter().rposition(|p| *p == st) {
            return i as u16;
        }
        if self.palette.len() >= MAX_STYLES {
            self.full = true;
            return 0;
        }
        self.palette.push(st);
        (self.palette.len() - 1) as u16
    }

    fn cluster(&mut self, g: &str) -> u32 {
        let i = match self.clusters.iter().position(|c| &**c == g) {
            Some(i) => i,
            None if self.clusters.len() < MAX_CLUSTERS => {
                self.clusters.push(g.into());
                self.clusters.len() - 1
            }
            None => {
                self.full = true;
                return '?' as u32;
            }
        };
        CLUSTER | i as u32
    }
}

/// The cells of `f`, rows shorter than the screen ending in blanks.
fn fill(next: &mut Grid, f: &Frame, ui: &hl::Ui, t: &mut Tables) -> u16 {
    let (w, h) = (next.w, next.h);
    let blank = Cell { glyph: ' ' as u32, style: t.style(resolve(Style::Plain, false, ui)) };
    for y in 0..h {
        let row = &mut next.cells[y * w..(y + 1) * w];
        let mut x = 0;
        for s in f.rows.get(y).map_or(&[][..], Vec::as_slice) {
            let line_bg = f.cursor_line.as_ref().is_some_and(|r| r.contains(&y)) && f.cursor_cols.contains(&x);
            let style = t.style(resolve(s.style, line_bg, ui));
            if s.text.bytes().all(|b| (0x20..0x7f).contains(&b)) {
                for b in s.text.bytes().take(w - x) {
                    row[x] = Cell { glyph: u32::from(b), style };
                    x += 1;
                }
                continue;
            }
            for g in graphemes::iter(&s.text) {
                let cw = graphemes::width(g, 1).max(1);
                if x + cw > w {
                    x = w;
                    break;
                }
                let mut chars = g.chars();
                let glyph = match (chars.next(), chars.next()) {
                    (Some(c), None) => c as u32,
                    _ => t.cluster(g),
                };
                row[x] = Cell { glyph, style };
                row[x + 1..x + cw].fill(Cell { glyph: CONT, style });
                x += cw;
            }
        }
        row[x..].fill(blank);
    }
    blank.style
}

/// A rectangle that scrolls: the columns, and the rows `top..=bottom`, moving `n` rows up (or down).
#[derive(Clone, Debug, PartialEq, Eq)]
struct Scroll {
    cols: Range<usize>,
    top: usize,
    bottom: usize,
    n: usize,
    up: bool,
}

impl Scroll {
    fn overlaps(&self, o: &Scroll) -> bool {
        self.cols.start < o.cols.end && o.cols.start < self.cols.end && self.top <= o.bottom && o.top <= self.bottom
    }
}

/// The runs of cells of `n` that differ from `s`, in order: each is `(start, end)`, equal cells between two changed ones that are less than
/// `GAP` apart are in the run, and a wide char is whole. `f` returns whether to stop (the rest of the row is blank and cleared).
fn runs<E>(n: &[Cell], s: &[Cell], mut f: impl FnMut(usize, usize) -> Result<bool, E>) -> Result<(), E> {
    let w = n.len();
    let mut x = 0;
    while x < w {
        if n[x] == s[x] {
            x += 1;
            continue;
        }
        let (mut start, mut last, mut i) = (x, x, x + 1);
        while i < w && i - last <= GAP {
            if n[i] != s[i] {
                last = i;
            }
            i += 1;
        }
        let mut end = last + 1;
        x = end;
        while start > 0 && n[start].glyph == CONT {
            start -= 1;
        }
        while end < w && n[end].glyph == CONT {
            end += 1;
        }
        if f(start, end)? {
            break;
        }
    }
    Ok(())
}

/// Cells after the last one of `row` that is not blank.
fn tail_of(row: &[Cell], blank: Cell) -> usize {
    row.iter().rposition(|c| *c != blank).map_or(0, |i| i + 1)
}

/// Bytes it takes to turn `old` into `new`: a move of the cursor and the colors for each run, the cells, and the clear of a blank tail.
fn cost(old: &[Cell], new: &[Cell], blank: Cell) -> isize {
    let tail = tail_of(new, blank);
    let mut bytes = 0;
    let _ = runs::<()>(new, old, |start, end| {
        if start >= tail {
            bytes += 8;
            return Ok(true);
        }
        bytes += 12 + (end.min(tail) - start) as isize;
        if end > tail {
            bytes += 4;
        }
        Ok(end > tail)
    });
    bytes
}

/// `cost` of a row the terminal shows nothing known of (it has just been scrolled in).
fn cost_unknown(new: &[Cell], blank: Cell) -> isize {
    let tail = tail_of(new, blank);
    if tail == 0 { 8 } else { 12 + tail as isize + if tail < new.len() { 4 } else { 0 } }
}

/// The shifts (rows, up) that carry some row of `new` that changed in `cols` from somewhere else in `rows` of `old`.
fn shifts(old: &Grid, new: &Grid, cols: &Range<usize>, rows: &Range<usize>, blank: Cell) -> Vec<(usize, bool)> {
    let changed: Vec<usize> = rows.clone().filter(|&y| new.slice(y, cols) != old.slice(y, cols) && new.slice(y, cols).iter().any(|c| *c != blank)).collect();
    if changed.len() < MIN_ROWS {
        return Vec::new();
    }
    // The first, the middle and the last: the rows a scroll uncovers are at one end.
    let mut found: Vec<(usize, bool)> = Vec::new();
    for y in [changed[0], changed[changed.len() / 2], changed[changed.len() - 1]] {
        for o in rows.clone().filter(|&o| o != y && new.slice(y, cols) == old.slice(o, cols)) {
            let shift = if o > y { (o - y, true) } else { (y - o, false) };
            if !found.contains(&shift) {
                found.push(shift);
            }
        }
    }
    found.truncate(6);
    found
}

/// What each row of `rows` costs to write where it is (`cost`), for `evaluate`.
fn in_place(old: &Grid, new: &Grid, cols: &Range<usize>, rows: &Range<usize>, blank: Cell) -> Vec<isize> {
    rows.clone().map(|y| cost(old.slice(y, cols), new.slice(y, cols), blank)).collect()
}

/// The scroll of `cols` by `shift` inside `rows` and the bytes it saves, if it saves enough. `base`: `in_place` of the same rectangle.
fn evaluate(old: &Grid, new: &Grid, (cols, rows): (&Range<usize>, &Range<usize>), base: &[isize], (n, up): (usize, bool), blank: Cell, escapes: isize) -> Option<(isize, Scroll)> {
    let src = |y: usize| if up { y + n } else { y.wrapping_sub(n) };
    let from = |y: usize| rows.contains(&src(y)).then(|| src(y));
    // What the row costs to write where it is, less what it costs after the scroll (a row scrolled in is written whole).
    let gain = |y: usize| base[y - rows.start] - from(y).map_or_else(|| cost_unknown(new.slice(y, cols), blank), |o| cost(old.slice(o, cols), new.slice(y, cols), blank));
    let (first, last) = (rows.clone().find(|&y| gain(y) > 0)?, rows.clone().rev().find(|&y| gain(y) > 0)?);
    let (top, bottom) = if up { (first, (last + n).min(rows.end - 1)) } else { (first.saturating_sub(n).max(rows.start), last) };
    let total: isize = (top..=bottom).map(gain).sum::<isize>() - escapes;
    (total >= MIN_GAIN).then(|| (total, Scroll { cols: cols.clone(), top, bottom, n, up }))
}

/// The scrolls that turn most of `old` into `new`, best first, none over another. `margins`: the terminal scrolls a range of columns.
fn plan(old: &Grid, new: &Grid, panes: &[PaneRect], margins: bool, blank: Cell) -> Vec<Scroll> {
    let (w, h) = (new.w, new.h);
    let mut found: Vec<(isize, Scroll)> = Vec::new();
    let mut full: Vec<(usize, bool)> = Vec::new();
    for p in panes {
        let rows = p.y..(p.y + p.h).min(h);
        let (gutter, text) = (p.x..(p.x + p.gutter).min(w), (p.x + p.gutter).min(w)..(p.x + p.w).min(w));
        if rows.len() < MIN_ROWS || text.is_empty() {
            continue;
        }
        let shifts_text = shifts(old, new, &text, &rows, blank);
        if margins && !shifts_text.is_empty() {
            let base = in_place(old, new, &text, &rows, blank);
            for &s in &shifts_text {
                found.extend(evaluate(old, new, (&text, &rows), &base, s, blank, 36));
            }
        }
        for s in shifts_text {
            if !full.contains(&s) {
                full.push(s);
            }
        }
        if margins && !gutter.is_empty() {
            let shifts_gutter = shifts(old, new, &gutter, &rows, blank);
            if !shifts_gutter.is_empty() {
                let base = in_place(old, new, &gutter, &rows, blank);
                for s in shifts_gutter {
                    found.extend(evaluate(old, new, (&gutter, &rows), &base, s, blank, 36));
                }
            }
        }
    }
    // Whole rows: the shift of some window's text, for all the columns (what stays in place in the others is written again).
    if !full.is_empty() {
        let base = in_place(old, new, &(0..w), &(0..h), blank);
        for s in full {
            found.extend(evaluate(old, new, (&(0..w), &(0..h)), &base, s, blank, 12));
        }
    }
    found.sort_by_key(|(gain, _)| std::cmp::Reverse(*gain));
    let mut chosen: Vec<Scroll> = Vec::new();
    for (_, s) in found {
        if chosen.iter().all(|c| !c.overlaps(&s)) {
            chosen.push(s);
        }
    }
    chosen
}

/// The cells of `grid` as they are after `s`: the rows move, the ones that came in are not known.
fn rotate(grid: &mut Grid, s: &Scroll) {
    let (w, Range { start: a, end: b }) = (grid.w, s.cols.clone());
    if s.up {
        for y in s.top..=s.bottom - s.n {
            grid.cells.copy_within((y + s.n) * w + a..(y + s.n) * w + b, y * w + a);
        }
        for y in s.bottom + 1 - s.n..=s.bottom {
            grid.cells[y * w + a..y * w + b].fill(UNKNOWN_CELL);
        }
    } else {
        for y in (s.top + s.n..=s.bottom).rev() {
            grid.cells.copy_within((y - s.n) * w + a..(y - s.n) * w + b, y * w + a);
        }
        for y in s.top..s.top + s.n {
            grid.cells[y * w + a..y * w + b].fill(UNKNOWN_CELL);
        }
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

/// The terminal's end of a frame: what has been sent, so that nothing is sent twice.
struct Writer<'a, W: Write> {
    out: &'a mut W,
    /// The colors and attributes the terminal is set to, once known.
    sgr: Option<hl::Style>,
    begun: bool,
    hidden: bool,
}

impl<W: Write> Writer<'_, W> {
    /// The first write of a frame: the terminal shows what follows together, with no cursor over it.
    fn touch(&mut self) -> io::Result<()> {
        if !self.begun {
            queue!(self.out, terminal::BeginSynchronizedUpdate)?;
            self.begun = true;
        }
        if !self.hidden {
            queue!(self.out, cursor::Hide)?;
            self.hidden = true;
        }
        Ok(())
    }

    fn style(&mut self, st: hl::Style) -> io::Result<()> {
        if self.sgr == Some(st) {
            return Ok(());
        }
        // `Attribute::Reset` also clears colors, so they are set after it.
        queue!(self.out, SetAttribute(Attribute::Reset))?;
        for (a, attr) in ATTRIBUTES {
            if st.attrs.has(a) {
                queue!(self.out, SetAttribute(attr))?;
            }
        }
        if let Some(c) = st.fg {
            queue!(self.out, SetForegroundColor(color(c)))?;
        }
        if let Some(c) = st.bg {
            queue!(self.out, SetBackgroundColor(color(c)))?;
        }
        self.sgr = Some(st);
        Ok(())
    }

    /// The terminal moves the rectangle itself.
    fn scroll(&mut self, s: &Scroll, width: usize) -> io::Result<()> {
        self.touch()?;
        queue!(self.out, Print(format!("\x1b[{};{}r", s.top + 1, s.bottom + 1)))?;
        if s.cols == (0..width) {
            if s.up { queue!(self.out, terminal::ScrollUp(s.n as u16))? } else { queue!(self.out, terminal::ScrollDown(s.n as u16))? }
        } else {
            // Insert and delete lines work inside the margins, from the line of the cursor, which has to be inside them.
            queue!(self.out, Print("\x1b[?69h"), Print(format!("\x1b[{};{}s", s.cols.start + 1, s.cols.end)), MoveTo(s.cols.start as u16, s.top as u16))?;
            queue!(self.out, Print(format!("\x1b[{}{}", s.n, if s.up { 'M' } else { 'L' })), Print("\x1b[?69l"))?;
        }
        // The region is reset, which homes the cursor: everything written after moves it first.
        queue!(self.out, Print("\x1b[r"))
    }
}

/// What `draw` knows to put the cells of a row on the terminal.
struct Ctx<'a> {
    palette: &'a [hl::Style],
    clusters: &'a [Box<str>],
    blank: Cell,
}

impl<W: Write> Writer<'_, W> {
    /// Cells `a..b` of `row` at row `y`.
    fn put(&mut self, c: &Ctx, y: usize, a: usize, row: &[Cell], b: usize) -> io::Result<()> {
        self.touch()?;
        queue!(self.out, MoveTo(a as u16, y as u16))?;
        let (mut text, mut style) = (String::new(), None);
        for cell in &row[a..b] {
            if cell.glyph == CONT {
                continue;
            }
            if style != Some(cell.style) {
                if !text.is_empty() {
                    queue!(self.out, Print(&text))?;
                    text.clear();
                }
                self.style(c.palette[usize::from(cell.style)])?;
                style = Some(cell.style);
            }
            if cell.glyph & CLUSTER != 0 {
                text.push_str(&c.clusters[(cell.glyph & !CLUSTER) as usize]);
            } else {
                text.push(char::from_u32(cell.glyph).unwrap_or('?'));
            }
        }
        queue!(self.out, Print(&text))
    }

    /// The rest of the row is blank: cleared with `Normal`'s background, not written.
    fn clear_rest(&mut self, c: &Ctx) -> io::Result<()> {
        self.style(c.palette[usize::from(c.blank.style)])?;
        queue!(self.out, terminal::Clear(terminal::ClearType::UntilNewLine))
    }
}

/// Writes `f` to the terminal, only what differs from what `shown` says it shows.
pub(super) fn draw(f: &Frame, shown: &mut Shown, out: &mut impl Write) -> io::Result<()> {
    let (w, h) = (f.width, f.rows.len());
    if shown.shown.w != w || shown.shown.h != h {
        shown.shown.resize(w, h);
    }
    let mut next = mem::take(&mut shown.next);
    next.resize(w, h);
    let mut tables = Tables { palette: &mut shown.palette, clusters: &mut shown.clusters, full: false };
    let blank_style = fill(&mut next, f, &f.ui, &mut tables);
    let full = tables.full;
    let blank = Cell { glyph: ' ' as u32, style: blank_style };
    let mut wr = Writer { out, sgr: None, begun: false, hidden: false };
    if let Some(text) = &f.clipboard {
        wr.touch()?;
        queue!(wr.out, Print(osc52(text)))?;
    }
    // Rows that moved are moved by the terminal instead of written again.
    let changed = (0..h).filter(|&y| next.row(y) != shown.shown.row(y)).count();
    if changed >= MIN_ROWS {
        for s in plan(&shown.shown, &next, &f.panes, shown.margins, blank) {
            wr.scroll(&s, w)?;
            rotate(&mut shown.shown, &s);
        }
    }
    let ctx = Ctx { palette: &shown.palette, clusters: &shown.clusters, blank };
    for y in 0..h {
        let (n, s) = (next.row(y), shown.shown.row(y));
        if n == s {
            continue;
        }
        // Cells after the last one that is not blank are cleared, not written.
        let tail = tail_of(n, blank);
        runs(n, s, |start, end| {
            if start >= tail {
                wr.touch()?;
                queue!(wr.out, MoveTo(start as u16, y as u16))?;
                wr.clear_rest(&ctx)?;
                return Ok(true);
            }
            wr.put(&ctx, y, start, n, end.min(tail))?;
            if end > tail {
                wr.clear_rest(&ctx)?;
            }
            Ok::<_, io::Error>(end > tail)
        })?;
    }
    if wr.sgr.is_some() {
        queue!(wr.out, SetAttribute(Attribute::Reset))?;
    }
    let at = (f.cursor.0, f.cursor.1);
    if wr.begun || shown.cursor != Some(at) {
        queue!(wr.out, MoveTo(at.0 as u16, at.1 as u16))?;
        shown.cursor = Some(at);
    }
    if shown.bar != Some(f.bar) {
        queue!(wr.out, if f.bar { SetCursorStyle::SteadyBar } else { SetCursorStyle::SteadyBlock })?;
        shown.bar = Some(f.bar);
    }
    if wr.hidden {
        queue!(wr.out, cursor::Show)?;
    }
    if wr.begun {
        queue!(wr.out, terminal::EndSynchronizedUpdate)?;
    }
    // What is on the terminal now is what was drawn.
    mem::swap(&mut shown.shown, &mut next);
    shown.next = next;
    if full {
        let (size, margins) = (shown.size, shown.margins);
        shown.reset(size);
        shown.margins = margins;
    }
    wr.out.flush()
}
