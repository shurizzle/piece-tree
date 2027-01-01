//! What the terminal shows, and how a frame gets there: the glue between the editor's `Frame` and the TUI (`tui.rs`, a port of Neovim's).
//!
//! `draw` turns a `Frame` (rows of styled spans) into cells, compares them with the cells of what the terminal shows (Neovim's
//! `grid_put_linebuf` does this in the editor, against its grid) and tells the TUI the lines that changed (`raw_line`) and the rectangles
//! that the windows say moved (`grid_scroll`, from `redraw.rs`: the editor says where it scrolled, as Neovim's does).

use std::{
    io::{self, Write},
    mem,
    ops::Range,
};

use super::{
    graphemes,
    highlight::{self as hl},
    registers::osc52,
    render::{Frame, Style, Top, Under},
    tui::{
        HlAttrs, Tui,
        caps::{Caps, Env},
    },
};

#[cfg(test)]
thread_local! {
    /// Rows `draw` did not build, counted by the tests.
    pub(super) static SKIPPED: std::cell::Cell<usize> = const { std::cell::Cell::new(0) };
    /// Spans of rows copied after a gutter that was made again, counted by the tests.
    pub(super) static PARTIAL: std::cell::Cell<usize> = const { std::cell::Cell::new(0) };
    /// Columns `runs` did not compare because `fill` copied them from the screen, counted by the tests.
    pub(super) static UNCOMPARED: std::cell::Cell<usize> = const { std::cell::Cell::new(0) };
    /// Gutters `draw` scrolled alone, counted by the tests.
    pub(super) static GUTTERS: std::cell::Cell<usize> = const { std::cell::Cell::new(0) };
}

/// Equal cells between two changed ones that are written too: a move of the cursor costs about as much.
const GAP: usize = 4;

/// Spans of a row whose cells the terminal already has, and the columns they are: `draw` copies those cells and builds the others.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct SkipRun {
    pub spans: Range<usize>,
    pub cols: Range<usize>,
}

/// A window's place on the screen: its text rows (not its status row) and the width of what comes before the text (fold, sign and
/// number columns), which scrolls apart from the text with `'relativenumber'`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct PaneRect {
    pub x: usize,
    pub y: usize,
    pub w: usize,
    pub h: usize,
    pub gutter: usize,
    /// The rows that moved since the last frame (first and last row of the region, how many rows, up or down), as the editor says.
    pub scroll: Option<(usize, usize, usize, bool)>,
    /// How many rows the gutter columns moved alone (down when positive, 0 none): the terminal scrolls them, and the rows the frame calls
    /// the same are those that have the gutter they had that many rows above.
    pub gutter_shift: isize,
}

/// A cell: what the TUI has as `UCell` (a char, 0 for the right half of a wide char, or a cluster; the id of its attributes).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
struct Cell {
    data: u32,
    attr: u32,
}

/// The terminal shows something that is not known (scrolled in).
const UNKNOWN_CELL: Cell = Cell {
    data: u32::MAX,
    attr: u32::MAX,
};
const BLANK: Cell = Cell {
    data: ' ' as u32,
    attr: 0,
};

#[derive(Default)]
struct Grid {
    w: usize,
    h: usize,
    cells: Vec<Cell>,
}

impl Grid {
    fn resize(&mut self, w: usize, h: usize, fill: Cell) {
        (self.w, self.h) = (w, h);
        self.cells.clear();
        self.cells.resize(w * h, fill);
    }

    fn row(&self, y: usize) -> &[Cell] {
        &self.cells[y * self.w..(y + 1) * self.w]
    }
}

/// What the terminal shows after the last `draw`, and the TUI that writes to it.
pub struct Shown {
    pub(super) size: (u16, u16),
    /// The cells the terminal shows (Neovim's default grid).
    shown: Grid,
    /// The grid of the frame being drawn, kept to be reused.
    next: Grid,
    pub(super) tui: Tui,
    ui: Option<hl::Ui>,
    /// The number of the frame drawn last (`Frame::seq`): the rows a frame says are the same are those of the frame before it.
    drawn_seq: u64,
    /// Test hook: build and compare every row, whatever the frame says.
    pub(super) no_skip: bool,
    chunk: Vec<u32>,
    attrs: Vec<u32>,
}

impl Default for Shown {
    /// A terminal like xterm, until `Editor::set_terminal` tells which one it is.
    fn default() -> Shown {
        Shown::new(Caps::builtin_for(&Env {
            term: "xterm-256color".into(),
            ..Env::default()
        }))
    }
}

impl Shown {
    /// The cells of both screens are the same (the tests).
    #[cfg(test)]
    pub(super) fn same_screen(&self, other: &Shown) -> bool {
        self.shown.cells == other.shown.cells
    }

    pub fn new(caps: Caps) -> Shown {
        Shown {
            size: (0, 0),
            shown: Grid::default(),
            next: Grid::default(),
            tui: Tui::new(caps),
            ui: None,
            drawn_seq: u64::MAX,
            no_skip: false,
            chunk: Vec::new(),
            attrs: Vec::new(),
        }
    }

    /// Nothing of the screen is known (a resize, `:redraw`): it is cleared and drawn again.
    pub(super) fn reset(&mut self, size: (u16, u16)) {
        self.size = size;
        self.shown = Grid::default();
        self.ui = None;
        self.tui.forget();
    }

    /// The text and attribute id of a cell the terminal shows, 0-based (`screenchar()`, `screenattr()`): `None` outside the grid or where
    /// it is not known. The right half of a wide char is an empty string, as in Neovim.
    pub(super) fn cell(&self, row: i64, col: i64) -> Option<(String, u32)> {
        let g = &self.shown;
        let (row, col) = (usize::try_from(row).ok()?, usize::try_from(col).ok()?);
        if row >= g.h || col >= g.w {
            return None;
        }
        let c = g.cells[row * g.w + col];
        (c != UNKNOWN_CELL).then(|| (self.tui.schar_str(c.data), c.attr))
    }

    /// The terminal has left and right margins (`DECSLRM`), so a range of columns can scroll alone.
    pub(super) fn set_margins(&mut self, on: bool) {
        self.tui.has_left_and_right_margin_mode = on;
    }

    /// The terminal has synchronized output (mode 2026).
    pub(super) fn set_sync(&mut self, on: bool) {
        self.tui.has_sync_mode = on;
    }
}

fn under_style(u: Under) -> Style {
    match u {
        Under::Reverse => Style::Reverse,
        Under::Match => Style::Match,
        Under::IncSearch => Style::IncSearch,
        Under::Substitute => Style::Substitute,
        Under::CurSearch => Style::CurSearch,
    }
}

pub(super) fn plane(style: Style, ui: &hl::Ui, hidden: bool) -> hl::Style {
    let st = match style {
        Style::Plain => hl::Style::default(),
        Style::CurrentNumber => ui.cursor_line_nr,
        Style::Number => ui.line_nr,
        Style::Folded => ui.folded,
        Style::FoldColumn => ui.fold_column,
        Style::CursorFoldColumn => ui.cursor_line_fold,
        Style::Reverse => ui.visual,
        Style::Match => ui.search,
        Style::IncSearch => ui.inc_search,
        Style::Substitute => ui.substitute,
        Style::CurSearch => ui.cur_search,
        Style::Syntax(st) => st,
        Style::Code(shown, other) | Style::MsgGroup(shown, other) => {
            if hidden {
                other
            } else {
                shown
            }
        }
        Style::Dual(shown, other) | Style::Virt(shown, other) | Style::Tag(shown, other, _) => {
            if hidden {
                other
            } else {
                shown
            }
        }
        Style::VisualOver(shown, other) => {
            (if hidden { other } else { shown }).combine_gui(ui.visual)
        }
        // The group of a mark under a search match (and the Visual area): `hl_combine_attr(decor_attr, search_attr)`, the area on top.
        Style::DecorUnder(shown, other, u) => {
            (if hidden { other } else { shown }).combine_gui(plane(under_style(u), ui, hidden))
        }
        Style::DecorVisual(shown, other, u) => (if hidden { other } else { shown })
            .combine_gui(plane(under_style(u), ui, hidden))
            .combine_gui(ui.visual),
        Style::DecorOver(shown, other, top) => {
            (if hidden { other } else { shown }).combine(match top {
                Top::SpecialKey => ui.special_key,
                Top::NonText => ui.non_text,
                Top::Whitespace => ui.whitespace,
            })
        }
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
        Style::PmenuSelRaw => ui.pmenu_sel_raw,
        Style::PmenuRaw => ui.pmenu,
        Style::PmenuBorder => ui.pmenu_border,
        Style::PmenuShadow => ui.pmenu_shadow,
        Style::PmenuShadowThrough => ui.pmenu_shadow_through,
        Style::PmenuKind => ui.pmenu_kind,
        Style::PmenuKindSel => ui.pmenu_kind_sel,
        Style::PmenuExtra => ui.pmenu_extra,
        Style::PmenuExtraSel => ui.pmenu_extra_sel,
        Style::PmenuMatch => ui.pmenu_match,
        Style::PmenuMatchSel => ui.pmenu_match_sel,
        Style::Question => ui.question,
        Style::WildMenu => ui.wild_menu,
        Style::EndOfBuffer => ui.end_of_buffer,
        Style::NonText | Style::NonTextEdge => ui.non_text,
        Style::SpecialKey => ui.special_key,
        Style::Whitespace => ui.whitespace,
        Style::Over(under, top) => {
            let u = plane(
                match under {
                    Under::Reverse => Style::Reverse,
                    Under::Match => Style::Match,
                    Under::IncSearch => Style::IncSearch,
                    Under::Substitute => Style::Substitute,
                    Under::CurSearch => Style::CurSearch,
                },
                ui,
                hidden,
            );
            let t = match top {
                Top::SpecialKey => ui.special_key,
                Top::NonText => ui.non_text,
                Top::Whitespace => ui.whitespace,
            };
            u.combine(t)
        }
    };
    // A span's own background (matches) wins over the cursor line's.
    st
}

/// What a span draws as attributes of the TUI: the group, with the cursor line's background (`line_bg`) where it has none. The colors
/// the group does not have are the default ones (`Normal`), which the TUI fills in. `alt` is the other color plane (see `HlAttrs`).
/// The tag of an attribute `hl_get_ui_attr` made of a group with nothing in it: a table entry, not attribute 0.
pub(super) const EXPLICIT: u32 = 2;
/// An attribute of the message grid: `MsgArea` under it in both color planes (`hl_combine_attr(HL_ATTR(HLF_MSG), attr)`). `HLF_MSG`
/// is an attribute of its own even when the group is empty, and attributes are told apart by what they hold (`get_attr_entry`
/// without `ext_hlstate`): over an empty `MsgArea` a message's own attribute stays itself, plain text becomes the empty attribute
/// (`EXPLICIT`), not attribute 0 of the windows.
fn over_msg_area(a: HlAttrs, ui: &hl::Ui, alt: &hl::Ui) -> HlAttrs {
    let (m, o) = (ui.msg_area, alt.msg_area);
    let st = m.combine(hl::Style {
        fg: a.fg,
        bg: a.bg,
        attrs: a.attrs,
        ..hl::Style::default()
    });
    let other = o.combine(hl::Style {
        fg: a.hidden.0,
        bg: a.hidden.1,
        attrs: a.hidden.2,
        ..hl::Style::default()
    });
    let empty =
        st == hl::Style::default() && other == hl::Style::default() && a.tag & !EXPLICIT == 0;
    HlAttrs {
        fg: st.fg,
        bg: st.bg,
        attrs: st.attrs,
        hidden: (other.fg, other.bg, other.attrs),
        tag: if empty {
            a.tag | EXPLICIT
        } else {
            a.tag & !EXPLICIT
        },
        ..a
    }
}

fn resolve(style: Style, line_bg: bool, ui: &hl::Ui, alt: &hl::Ui) -> HlAttrs {
    let (mut st, mut other) = (plane(style, ui, false), plane(style, alt, true));
    // `apply_cursorline_highlight`: a `CursorLine` with a foreground (in either plane) is the line attribute, over the char's
    // (`hl_combine_attr(char_attr, line_attr)`); one without is the low-priority one below.
    let high = line_bg && (ui.cursor_line.fg.is_some() || alt.cursor_line.fg.is_some());
    if high {
        (st, other) = if super::render::over_line(style) {
            (ui.cursor_line.combine(st), alt.cursor_line.combine(other))
        } else {
            (st.combine(ui.cursor_line), other.combine(alt.cursor_line))
        };
    }
    let line_bg = line_bg && !high;
    // A span's own background (matches) wins over the cursor line's, unless it is the default one in the plane drawn: then the cursor
    // line's wins in both planes (`win_line`: `hl_combine_attr(char_attr, line_attr_lowprio)`).
    let over = line_bg && st.bg.is_none();
    let other_bg = if over {
        alt.cursor_line.bg.or(other.bg)
    } else {
        other.bg.or(if line_bg { alt.cursor_line.bg } else { None })
    };
    HlAttrs {
        fg: st.fg,
        bg: st.bg.or(if line_bg { ui.cursor_line.bg } else { None }),
        attrs: st.attrs,
        hidden: (other.fg, other_bg, other.attrs),
        blend: st.blend.max(0).into(),
        tag: match style {
            // (An empty attribute of its own only differs from none while it has nothing in it.)
            Style::Tag(_, _, t)
                if t & EXPLICIT != 0
                    && (st != hl::Style::default() || other != hl::Style::default() || line_bg) =>
            {
                t & !EXPLICIT
            }
            Style::Tag(_, _, t) => t,
            _ => 0,
        },
    }
}

/// The cells of `f`, rows shorter than the screen ending in blanks.
fn fill(
    next: &mut Grid,
    f: &Frame,
    ui: &hl::Ui,
    tui: &mut Tui,
    runs: &[Vec<SkipRun>],
    ok: &[bool],
    shown: &Grid,
) {
    let (w, h) = (next.w, next.h);
    for y in 0..h {
        let row = &mut next.cells[y * w..(y + 1) * w];
        let mut x = 0;
        // The spans whose cells the terminal has are copied from there (after the scrolls), and not made again.
        let skips: &[SkipRun] = if ok.get(y).copied().unwrap_or(false) {
            runs.get(y).map_or(&[], Vec::as_slice)
        } else {
            &[]
        };
        let mut at = skips.iter().peekable();
        for (idx, s) in f
            .rows
            .get(y)
            .map_or(&[][..], Vec::as_slice)
            .iter()
            .enumerate()
        {
            if let Some(run) = at.peek().copied() {
                if idx == run.spans.start {
                    #[cfg(test)]
                    if run.cols.start > 0 {
                        PARTIAL.with(|c| c.set(c.get() + 1));
                    }
                    row[run.cols.clone()].copy_from_slice(&shown.row(y)[run.cols.clone()]);
                    x = run.cols.end;
                }
                if run.spans.contains(&idx) {
                    if idx + 1 == run.spans.end {
                        at.next();
                    }
                    continue;
                }
            }
            let line_bg = f.cursor_line.as_ref().is_some_and(|r| {
                r.contains(&y)
                    && if y == r.start {
                        f.cursor_cols.contains(&x)
                    } else {
                        f.cursor_cols_rest.contains(&x)
                    }
            }) || f
                .other_lines
                .iter()
                .any(|(row, cols)| *row == y && cols.contains(&x));
            let line_bg = line_bg
                && !f
                    .no_line
                    .iter()
                    .any(|(row, cols)| *row == y && cols.contains(&x));
            // A group of a message keeps its other color plane (`Frame::msg_planes`).
            let style = match s.style {
                Style::Syntax(st) => f
                    .msg_planes
                    .iter()
                    .find(|p| p.0 == y && p.1 == idx)
                    .map_or(s.style, |p| Style::Code(st, p.2)),
                other => other,
            };
            let a = resolve(
                style,
                line_bg && s.style != Style::NonTextEdge && !matches!(s.style, Style::Virt(..)),
                ui,
                &f.ui_alt,
            );
            let attr = tui.attr_id(if y >= f.msg_top {
                over_msg_area(a, ui, &f.ui_alt)
            } else {
                a
            });
            if s.text.bytes().all(|b| (0x20..0x7f).contains(&b)) {
                for b in s.text.bytes().take(w - x) {
                    row[x] = Cell {
                        data: u32::from(b),
                        attr,
                    };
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
                row[x] = Cell {
                    data: tui.schar(g),
                    attr,
                };
                row[x + 1..x + cw].fill(Cell { data: 0, attr });
                x += cw;
            }
        }
        if y >= f.msg_top {
            let a = resolve(Style::Plain, false, ui, &f.ui_alt);
            let attr = tui.attr_id(over_msg_area(a, ui, &f.ui_alt));
            row[x..].fill(Cell {
                data: ' ' as u32,
                attr,
            });
        } else {
            row[x..].fill(BLANK);
        }
    }
}

/// What the terminal answered to the queries `CSI ? 69 $ p` and `CSI ? 2026 $ p` followed by `CSI c` (`probe_modes`), once the answer to
/// the last is in (a terminal says nothing to a mode it does not know): whether it has left and right margins and synchronized output.
/// `CSI ? Ps ; Pm $ y` with `Pm` 1, 2 or 3 (set, reset, always set) is yes; 0 (not known) and 4 (always reset) are no.
pub fn parse_mode_reply(reply: &[u8]) -> Option<(bool, bool)> {
    let (mut modes, mut at) = ((false, false), 0);
    while let Some(p) = reply[at..].windows(2).position(|w| w == b"\x1b[") {
        let start = at + p + 2;
        let len = reply[start..]
            .iter()
            .position(|b| (0x40..=0x7e).contains(b))?;
        let (params, fin) = (&reply[start..start + len], reply[start + len]);
        let yes = |prefix: &[u8]| {
            params.starts_with(prefix)
                && params.ends_with(b"$")
                && matches!(params[prefix.len()..params.len() - 1], [b'1' | b'2' | b'3'])
        };
        match fin {
            b'y' if params.starts_with(b"?69;") => modes.0 = yes(b"?69;"),
            b'y' if params.starts_with(b"?2026;") => modes.1 = yes(b"?2026;"),
            // The device attributes: the last answer.
            b'c' if params.starts_with(b"?") => return Some(modes),
            _ => {}
        }
        at = start + len + 1;
    }
    None
}

/// What the terminal answered to `OSC 11 ; ? BEL` followed by `CSI 5 n` (`detect_background` of Neovim's `_core/defaults.lua`), once the
/// answer to the last is in (`CSI 0 n`): the 'background' its color gives (`parseosc11`: `rgb:` or `rgba:` with 1 to 4 hex digits a
/// component, the luminance of `0.299 r + 0.587 g + 0.114 b` under 0.5 is dark), None inside when it did not say or said it otherwise.
pub fn parse_bg_reply(reply: &[u8]) -> Option<Option<super::Background>> {
    memchr::memmem::find(reply, b"\x1b[0n")?;
    let bg = || {
        let start = memchr::memmem::find(reply, b"\x1b]11;")? + 5;
        let end = start
            + reply[start..]
                .iter()
                .position(|&b| b == 0x07 || b == 0x1b)?;
        let body = std::str::from_utf8(&reply[start..end]).ok()?;
        let comps: Vec<&str> = match body.strip_prefix("rgb:") {
            Some(c) => c.split('/').collect(),
            None => body.strip_prefix("rgba:")?.split('/').collect(),
        };
        let want = if body.starts_with("rgb:") { 3 } else { 4 };
        let mut v = [0.0; 4];
        if comps.len() != want {
            return None;
        }
        for (i, c) in comps.iter().enumerate() {
            if c.is_empty() || c.len() > 4 || !c.bytes().all(|b| b.is_ascii_hexdigit()) {
                return None;
            }
            v[i] = f64::from(u32::from_str_radix(c, 16).ok()?)
                / f64::from((1u32 << (4 * c.len())) - 1);
        }
        let luminance = 0.299 * v[0] + 0.587 * v[1] + 0.114 * v[2];
        Some(if luminance < 0.5 {
            super::Background::Dark
        } else {
            super::Background::Light
        })
    };
    Some(bg())
}

/// The runs of cells of `n` that differ from `s`, in order: each is `(start, end)`, equal cells between two changed ones that are less than
/// `GAP` apart are in the run, and a wide char is whole. `f` returns whether to stop (the rest of the row is blank and cleared).
/// The columns of `skip` (in order) are not compared: `fill` copied those cells from `s`, so they are the same.
fn runs<E>(
    n: &[Cell],
    s: &[Cell],
    skip: &[SkipRun],
    mut f: impl FnMut(usize, usize) -> Result<bool, E>,
) -> Result<(), E> {
    let w = n.len();
    let (mut x, mut k) = (0, 0);
    while x < w {
        while k < skip.len() && skip[k].cols.end <= x {
            k += 1;
        }
        if let Some(r) = skip.get(k).filter(|r| r.cols.start <= x) {
            #[cfg(test)]
            UNCOMPARED.with(|c| c.set(c.get() + r.cols.end - x));
            x = r.cols.end;
            continue;
        }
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
        while start > 0 && n[start].data == 0 {
            start -= 1;
        }
        while end < w && n[end].data == 0 {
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

/// The cells of `grid` as they are after the rows `top..=bottom` of the columns `cols` moved `n` rows up (or down): the ones that came in
/// are not known.
fn rotate(grid: &mut Grid, cols: Range<usize>, top: usize, bottom: usize, n: usize, up: bool) {
    let (w, Range { start: a, end: b }) = (grid.w, cols);
    if up {
        for y in top..=bottom - n {
            grid.cells
                .copy_within((y + n) * w + a..(y + n) * w + b, y * w + a);
        }
        for y in bottom + 1 - n..=bottom {
            grid.cells[y * w + a..y * w + b].fill(UNKNOWN_CELL);
        }
    } else {
        for y in (top + n..=bottom).rev() {
            grid.cells
                .copy_within((y - n) * w + a..(y - n) * w + b, y * w + a);
        }
        for y in top..top + n {
            grid.cells[y * w + a..y * w + b].fill(UNKNOWN_CELL);
        }
    }
}

/// Writes `f` to the terminal, only what differs from what `shown` says it shows.
pub(super) fn draw(f: &Frame, shown: &mut Shown, out: &mut impl Write) -> io::Result<()> {
    let (w, h) = (f.width, f.rows.len());
    let ui = f.ui;
    // What the frame says of its rows holds only when the screen is what the frame before it left.
    let known = !shown.no_skip
        && f.same.len() == h
        && f.base_seq == shown.drawn_seq
        && shown.shown.w == w
        && shown.shown.h == h
        && shown.ui == Some(ui);
    if shown.shown.w != w || shown.shown.h != h {
        // `tui_grid_resize` and `tui_grid_clear`: what was on the screen is gone.
        shown.tui.grid_resize(w as i32, h as i32);
        shown.ui = None;
        shown.tui.default_colors_set(HlAttrs {
            fg: ui.normal.fg,
            bg: ui.normal.bg,
            attrs: ui.normal.attrs,
            hidden: Default::default(),
            blend: 0,
            tag: 0,
        });
        shown.tui.grid_clear();
        shown.shown.resize(w, h, BLANK);
    } else if shown.ui != Some(ui) {
        shown.tui.default_colors_set(HlAttrs {
            fg: ui.normal.fg,
            bg: ui.normal.bg,
            attrs: ui.normal.attrs,
            hidden: Default::default(),
            blend: 0,
            tag: 0,
        });
    }
    shown.ui = Some(ui);
    // The table of clusters starts again when it is large: with the screen cleared nothing refers to it.
    if shown.tui.clusters() > 4096 {
        shown.reset(shown.size);
        return draw(f, shown, out);
    }
    if let Some(text) = &f.clipboard {
        shown.tui.raw(osc52(text).as_bytes());
    }
    // What scrolled, as the windows say: the terminal moves it instead of the rows being written again (`tui_grid_scroll`).
    let (mut ok, mut full) = (
        vec![known; h],
        if known {
            f.same.clone()
        } else {
            vec![false; h]
        },
    );
    for p in &f.panes {
        let Some((top, bottom, n, up)) = p.scroll else {
            continue;
        };
        let (top, bottom, cols) = (
            p.y + top,
            (p.y + bottom).min(h - 1),
            p.x..(p.x + p.w).min(w),
        );
        if bottom < top + n || bottom != p.y + p.scroll.map_or(0, |s| s.1) {
            // Not done as the window worked its rows out: none of them is known.
            // A pane past the screen is a layout bug that must not take the editor down: nothing of it is known.
            ok[p.y.min(h)..(p.y + p.h).min(h)].fill(false);
            full[p.y.min(h)..(p.y + p.h).min(h)].fill(false);
            if bottom < top + n {
                continue;
            }
        }
        shown.tui.grid_scroll(
            top as i32,
            bottom as i32 + 1,
            cols.start as i32,
            cols.end as i32,
            if up { n as i32 } else { -(n as i32) },
        );
        rotate(&mut shown.shown, cols, top, bottom, n, up);
    }
    // The gutter columns of a window that moved with the cursor (relative numbers), alone: the rows the frame calls the same hold the
    // gutter they had that many rows above, so where it cannot be done they are not known.
    for p in f.panes.iter().filter(|p| p.gutter_shift != 0) {
        let rows = p.y.min(h)..(p.y + p.h).min(h);
        let n = p.gutter_shift.unsigned_abs();
        if !known
            || !shown.tui.scrolls_columns()
            || p.gutter == 0
            || p.x + p.gutter > w
            || rows.len() <= n
        {
            ok[rows.clone()].fill(false);
            full[rows].fill(false);
            continue;
        }
        let (top, bottom, up) = (rows.start, rows.end - 1, p.gutter_shift < 0);
        #[cfg(test)]
        GUTTERS.with(|c| c.set(c.get() + 1));
        shown.tui.grid_scroll(
            top as i32,
            bottom as i32 + 1,
            p.x as i32,
            (p.x + p.gutter) as i32,
            if up { n as i32 } else { -(n as i32) },
        );
        rotate(&mut shown.shown, p.x..p.x + p.gutter, top, bottom, n, up);
    }
    let mut next = mem::take(&mut shown.next);
    next.resize(w, h, BLANK);
    fill(
        &mut next,
        f,
        &ui,
        &mut shown.tui,
        &f.skips,
        &ok,
        &shown.shown,
    );
    let (mut chunk, mut attrs) = (mem::take(&mut shown.chunk), mem::take(&mut shown.attrs));
    for (y, &whole) in full.iter().enumerate() {
        if whole {
            #[cfg(test)]
            SKIPPED.with(|c| c.set(c.get() + 1));
            continue;
        }
        let (n, s) = (next.row(y), shown.shown.row(y));
        if n == s {
            continue;
        }
        // Cells after the last one that is not blank are cleared, not printed.
        let tail = tail_of(n, BLANK);
        // The same spans `fill` copied (`ok`), whose columns are the terminal's own.
        let copied: &[SkipRun] = if ok[y] {
            f.skips.get(y).map_or(&[], Vec::as_slice)
        } else {
            &[]
        };
        runs(n, s, copied, |start, end| {
            let (e, clear) = if start >= tail {
                (start, w)
            } else {
                (end.min(tail), if end > tail { w } else { end.min(tail) })
            };
            chunk.clear();
            attrs.clear();
            chunk.extend(n[start..e].iter().map(|c| c.data));
            attrs.extend(n[start..e].iter().map(|c| c.attr));
            shown.tui.raw_line(
                y as i32,
                start as i32..e as i32,
                (clear as i32, 0),
                &chunk,
                &attrs,
            );
            Ok::<_, io::Error>(start >= tail || end > tail)
        })?;
    }
    (shown.chunk, shown.attrs) = (chunk, attrs);
    shown.tui.row = f.cursor.1 as i32;
    shown.tui.col = f.cursor.0 as i32;
    shown.tui.set_cursor_style(f.cursor_style);
    if let Some(visual) = f.bell {
        shown.tui.bell(visual);
    }
    // What is on the terminal now is what was drawn.
    mem::swap(&mut shown.shown, &mut next);
    shown.next = next;
    shown.drawn_seq = f.seq;
    shown.tui.flush(out)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn cells(s: &str) -> Vec<Cell> {
        s.chars()
            .map(|c| Cell {
                data: c as u32,
                attr: 0,
            })
            .collect()
    }

    fn found(n: &str, s: &str, skip: &[SkipRun]) -> Vec<(usize, usize)> {
        let mut got = Vec::new();
        runs(&cells(n), &cells(s), skip, |a, b| {
            got.push((a, b));
            Ok::<_, ()>(false)
        })
        .unwrap();
        got
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn runs_do_not_compare_the_columns_that_were_copied_but_the_ones_next_to_them() {
        let copied = [SkipRun {
            spans: 1..2,
            cols: 4..12,
        }];
        // The cells next to the copied columns are compared, the ones inside are not (they are equal by construction).
        assert_eq!(
            found("abcdXXXXXXXXefgh", "abcdXXXXXXXXefgh", &copied),
            vec![]
        );
        assert_eq!(
            found("abcZXXXXXXXXefgh", "abcdXXXXXXXXefgh", &copied),
            vec![(3, 4)]
        );
        assert_eq!(
            found("abcdXXXXXXXXZfgh", "abcdXXXXXXXXefgh", &copied),
            vec![(12, 13)]
        );
        assert_eq!(found("abcdXXXXXXXXefgh", "abcdXXXXXXXXefgh", &[]), vec![]);
        // Without the copied range a difference inside it is found; with it, it is not looked for.
        assert_eq!(
            found("abcdXXXZXXXXefgh", "abcdXXXXXXXXefgh", &[]),
            vec![(7, 8)]
        );
        assert_eq!(
            found("abcdXXXZXXXXefgh", "abcdXXXXXXXXefgh", &copied),
            vec![]
        );
        // Several runs, and the end of the row.
        let two = [
            SkipRun {
                spans: 0..1,
                cols: 0..3,
            },
            SkipRun {
                spans: 1..2,
                cols: 5..8,
            },
        ];
        assert_eq!(found("XXXdYXXX", "XXXdZXXX", &two), vec![(4, 5)]);
        assert_eq!(found("XXXdeXXX", "XXXdeXXX", &two), vec![]);
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn the_group_of_a_mark_under_a_search_match_and_the_selection_combines_in_order() {
        // `hl_combine_attr(decor_attr, search_attr)`, then the Visual area on top.
        let ui = hl::Ui::new(&hl::Highlights::default(), hl::Env::DARK);
        let decor = hl::Style {
            fg: Some(hl::Color::Rgb(1, 2, 3)),
            bg: None,
            attrs: hl::Attrs::default(),
            blend: -1,
        };
        let search = plane(Style::Match, &ui, false);
        assert_eq!(
            plane(Style::DecorUnder(decor, decor, Under::Match), &ui, false),
            decor.combine_gui(search)
        );
        assert_eq!(
            plane(Style::DecorVisual(decor, decor, Under::Match), &ui, false),
            decor.combine_gui(search).combine_gui(ui.visual)
        );
    }
}
