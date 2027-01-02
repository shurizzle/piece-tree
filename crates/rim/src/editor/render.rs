//! Screen layout (`Frame`) and drawing.

use std::{
    io::{self, Write},
    mem,
    ops::Range,
    rc::Rc,
    time::{Duration, Instant},
};

use super::{
    Editor, Mode, VKind,
    conceal::{self, ConcealRow},
    drawflow, graphemes, highlight as hl,
    layout::{LONG_LINE, Rows},
    messages::Level,
    redraw::{
        Drawn, FOLD, RowHashes, RowKey, Same, TextRow, TextSig, gutter_shift, row_hash, same_rows,
    },
    screen::{PaneRect, SkipRun},
    search, sorted,
    syntax::{LineStyles, SynColor},
    windows::Rect,
};

pub(super) use super::screen::Shown;
pub(super) use super::screen::draw;

/// The groups of a window as 'winhighlight' and a float's `NormalFloat` make them (`Editor::win_hl`).
pub(super) struct WinHl {
    /// The window's `Normal` and whether it has `HL_GLOBAL`, None for the `Normal` of the screen.
    normal: Option<((hl::Style, hl::Style), u32)>,
    /// `{hl-from}`, what it draws with, and whether it has `HL_GLOBAL`.
    map: Vec<(String, (hl::Style, hl::Style), u32)>,
}

impl WinHl {
    /// What group `name` draws in the window when 'winhighlight' changes it, itself or a group it links to.
    pub(super) fn group(&self, name: &str) -> Option<(hl::Style, hl::Style)> {
        self.map
            .iter()
            .find(|(f, ..)| f == name)
            .map(|&(_, st, _)| st)
    }

    /// The background of the window's own `Normal`, in the plane shown.
    fn normal_bg(&self) -> Option<Option<hl::Color>> {
        self.normal.map(|((a, _), _)| a.bg)
    }

    /// Nothing to change.
    pub(super) fn is_empty(&self) -> bool {
        self.normal.is_none() && self.map.is_empty()
    }

    /// The group a style of the window draws with: `hl_combine_attr(w_hl_attr_normal, win_hl_attr(hlf))`.
    pub(super) fn apply(&self, st: Style, ui: &hl::Ui, alt: &hl::Ui) -> Style {
        let remap = ui_group(st).and_then(|n| self.map.iter().find(|(f, ..)| f == n));
        let (base, base_tag) = self
            .normal
            .unwrap_or(((hl::Style::default(), hl::Style::default()), 0));
        match remap {
            Some((_, to, tag)) if (tag | base_tag) != 0 => {
                Style::Tag(base.0.combine(to.0), base.1.combine(to.1), tag | base_tag)
            }
            Some((_, to, _)) => Style::Dual(base.0.combine(to.0), base.1.combine(to.1)),
            // (The Visual area and a search match over other colors name their groups through the window's namespace too.)
            None if self.normal.is_some()
                || (!self.map.is_empty()
                    && matches!(
                        st,
                        Style::VisualOver(..) | Style::DecorVisual(..) | Style::DecorUnder(..)
                    )) =>
            {
                let (a, b) = (
                    base.0.combine(super::screen::plane(st, ui, false)),
                    base.1.combine(super::screen::plane(st, alt, true)),
                );
                if base_tag == 0 {
                    Style::Dual(a, b)
                } else {
                    Style::Tag(a, b, base_tag)
                }
            }
            None => st,
        }
    }

    /// The same on the cursor line: `CursorLine` between the window's `Normal` and the group (`win_line` combines `win_attr`,
    /// `line_attr` and the char's attribute in that order); a cell drawn after the end of the line or by inline text keeps its own.
    pub(super) fn apply_cul(
        &self,
        st: Style,
        cul: (hl::Style, hl::Style),
        ui: &hl::Ui,
        alt: &hl::Ui,
    ) -> Style {
        if matches!(st, Style::NonTextEdge | Style::Virt(..)) {
            return self.apply(st, ui, alt);
        }
        let remap = ui_group(st).and_then(|n| self.map.iter().find(|(f, ..)| f == n));
        let (normal, base_tag) = self
            .normal
            .unwrap_or(((hl::Style::default(), hl::Style::default()), 0));
        let base = (normal.0.combine(cul.0), normal.1.combine(cul.1));
        let (own, tag) = match remap {
            // (Plain text has no attribute of its own: the window's `Normal` is under the cursor line already.)
            _ if st == Style::Plain => (None, base_tag),
            Some((_, to, tag)) => (Some(*to), tag | base_tag),
            None => (
                Some((
                    super::screen::plane(st, ui, false),
                    super::screen::plane(st, alt, true),
                )),
                base_tag,
            ),
        };
        let (a, b) = match own {
            None => base,
            // A low-priority `CursorLine` (no foreground) with a background goes over a char whose background is the window's `Normal`
            // one (in the plane the screen draws).
            // A `CursorLine` with a foreground is the line attribute, over the colors of the text.
            Some(o) if (cul.0.fg.is_some() || cul.1.fg.is_some()) && !over_line(st) => (
                normal.0.combine(o.0).combine(cul.0),
                normal.1.combine(o.1).combine(cul.1),
            ),
            Some(o) if cul_over(cul, normal.0.combine(o.0).bg, normal.0.bg) => (
                normal.0.combine(o.0).combine(cul.0),
                normal.1.combine(o.1).combine(cul.1),
            ),
            Some(o) => (base.0.combine(o.0), base.1.combine(o.1)),
        };
        if tag == 0 {
            Style::Dual(a, b)
        } else {
            Style::Tag(a, b, tag)
        }
    }
}

/// `win_line`: the colors a span has go over the line attribute (`char_attr_pri = hl_combine_attr(line_attr, search_attr)`, the same for the
/// Visual area): a search match, the Visual area, a window match (`Dual`). The colors of the text (syntax, extmarks: `Code`) are under it.
pub(super) fn over_line(st: Style) -> bool {
    matches!(
        st,
        Style::Match
            | Style::IncSearch
            | Style::CurSearch
            | Style::Substitute
            | Style::Reverse
            | Style::VisualOver(..)
            | Style::DecorUnder(..)
            | Style::DecorVisual(..)
            | Style::Dual(..)
            | Style::Tag(..)
    )
}

/// `win_line`: the low-priority line attribute (`CursorLine` with no foreground) goes over the char's when the line has a background and
/// the char's (`bg`) is the window's `Normal` one (`normal`): `hl_combine_attr(char_attr, line_attr_lowprio)`.
pub(super) fn cul_over(
    cul: (hl::Style, hl::Style),
    bg: Option<hl::Color>,
    normal: Option<hl::Color>,
) -> bool {
    cul.0.fg.is_none()
        && cul.1.fg.is_none()
        && (cul.0.bg.is_some() || cul.1.bg.is_some())
        && bg == normal
}

/// `apply` on the spans of a row, `apply_cul` past the `gutter` (on the right with 'rightleft', `rl`) when `cul` is the cursor line's
/// group; the row is padded to `width` with the window's `Normal` (or the cursor line).
#[allow(clippy::too_many_arguments)]
fn winhl_row(
    hl: &WinHl,
    row: &[Span],
    cul: Option<(hl::Style, hl::Style)>,
    gutter: usize,
    width: usize,
    rl: bool,
    ui: &hl::Ui,
    alt: &hl::Ui,
) -> Vec<Span> {
    let mut col = 0;
    let text = |col: usize| {
        if rl {
            col < width.saturating_sub(gutter)
        } else {
            col >= gutter
        }
    };
    let mut out: Vec<Span> = row
        .iter()
        .map(|sp| {
            let style = match cul {
                Some(c) if text(col) => hl.apply_cul(sp.style, c, ui, alt),
                _ => hl.apply(sp.style, ui, alt),
            };
            col += str_width(&sp.text);
            Span {
                style,
                text: sp.text.clone(),
            }
        })
        .collect();
    if col < width {
        let style = match cul {
            Some(c) => hl.apply_cul(Style::Plain, c, ui, alt),
            None => hl.apply(Style::Plain, ui, alt),
        };
        out.push(Span {
            style,
            text: " ".repeat(width - col),
        });
    }
    out
}

/// The groups a window draws with (`hlf_names` that rim has), which 'winhighlight' can change through a link.
const WINHL_GROUPS: [&str; 22] = [
    "Normal",
    "NormalFloat",
    "CursorLine",
    "CursorLineNr",
    "LineNr",
    "Folded",
    "FoldColumn",
    "CursorLineFold",
    "Visual",
    "Search",
    "IncSearch",
    "Substitute",
    "CurSearch",
    "StatusLine",
    "WinSeparator",
    "EndOfBuffer",
    "NonText",
    "SpecialKey",
    "Whitespace",
    "FloatBorder",
    "FloatTitle",
    "FloatFooter",
];

/// The highlight group a style of a window's rows is (`hlf_names`), as 'winhighlight' names it.
fn ui_group(st: Style) -> Option<&'static str> {
    Some(match st {
        Style::Plain => "Normal",
        Style::CurrentNumber => "CursorLineNr",
        Style::Number => "LineNr",
        Style::Folded => "Folded",
        Style::FoldColumn => "FoldColumn",
        Style::CursorFoldColumn => "CursorLineFold",
        Style::Reverse => "Visual",
        Style::Match => "Search",
        Style::IncSearch => "IncSearch",
        Style::Substitute => "Substitute",
        Style::CurSearch => "CurSearch",
        Style::Status => "StatusLine",
        Style::Split => "WinSeparator",
        Style::EndOfBuffer => "EndOfBuffer",
        Style::NonText | Style::NonTextEdge => "NonText",
        Style::SpecialKey => "SpecialKey",
        Style::Whitespace => "Whitespace",
        _ => return None,
    })
}

/// The `lastline:` item of `'fillchars'`.
const FILL_LASTLINE: char = '@';

/// The `fold:` item of `'fillchars'`.
const FILL_FOLD: char = '\u{b7}';
/// The `foldopen:`, `foldclose:` and `foldsep:` items.
const FILL_FOLDOPEN: char = '-';
const FILL_FOLDCLOSED: char = '+';
const FILL_FOLDSEP: char = '\u{2502}';
/// The `eob:` item: the rows past the last line of a window (`win_draw_end`).
const FILL_EOB: char = '~';
/// The `msgsep:` item: the row above a message that scrolled up (`ui_comp_msg_set_pos`).
const FILL_MSGSEP: char = ' ';
/// The cells of the shown command (`SHOWCMD_COLS`).
const SHOWCMD_COLS: usize = 10;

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
    /// What a group draws, the same in both color planes.
    Syntax(hl::Style),
    /// A group of a message, in the plane drawn and in the other one: the frame keeps it as `Syntax` of the plane drawn and the other
    /// plane apart (`Frame::msg_planes`), where `screen::fill` takes it back.
    MsgGroup(hl::Style, hl::Style),
    /// The colors of a tree-sitter capture: its group in the plane drawn and in the other one.
    Code(hl::Style, hl::Style),
    /// A group of the menu with an item's own group over it, in the colors that are drawn and in the other color plane.
    Dual(hl::Style, hl::Style),
    /// The same with the `HL_GLOBAL` flag of a group 'winhighlight' cleared (`{hl-from}:`), which `screenattr()` tells apart from the same
    /// colors without it.
    Tag(hl::Style, hl::Style, u32),
    /// Virtual text drawn in `replace` mode: the colors of its group (or none) and not the background of 'cursorline'.
    Virt(hl::Style, hl::Style),
    /// A window match (its group in the plane shown and in the other) under a Visual area: `hl_combine_attr(match, Visual)` in both planes.
    VisualOver(hl::Style, hl::Style),
    /// The color of an extmark's `hl_group` (in the plane shown and in the other) under a search match, a substitution preview or an incsearch
    /// match: `hl_combine_attr(decor_attr, search_attr)`.
    DecorUnder(hl::Style, hl::Style, Under),
    /// The same under a Visual area too.
    DecorVisual(hl::Style, hl::Style, Under),
    /// The group of a mark's `hl_group` under the group of a char drawn as cells of its own (`'listchars'`, `^A`): `hl_combine_attr(decor_attr, extra_attr)`.
    DecorOver(hl::Style, hl::Style, Top),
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
    /// The `>` or `<` a wide char cut by the edge of a row leaves (`MB_FILLER_CHAR`): `NonText`, without the background of the cursor line.
    NonTextEdge,
    /// `SpecialKey`: a control char shown as `^A` or `<80>`, a Tab with 'list' and no `tab:`.
    SpecialKey,
    /// `Whitespace`: the chars of 'listchars' that stand for a blank.
    Whitespace,
    /// The group of a char of 'listchars' or of a control char over a selection or a match (`hl_combine_attr(char_attr, extra_attr)` of
    /// `win_line`): what the second sets wins, the rest is the first's.
    Over(Under, Top),
}

/// What a char of 'listchars' is drawn over: the selection or a search match.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Under {
    Reverse,
    Match,
    IncSearch,
    Substitute,
    CurSearch,
}

/// The group of such a char.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Top {
    SpecialKey,
    NonText,
    Whitespace,
}

impl Under {
    pub(super) fn of(style: Style) -> Option<Under> {
        Some(match style {
            Style::Reverse => Under::Reverse,
            Style::Match => Under::Match,
            Style::IncSearch => Under::IncSearch,
            Style::Substitute => Under::Substitute,
            Style::CurSearch => Under::CurSearch,
            _ => return None,
        })
    }
}

impl Top {
    pub(super) fn of(style: Style) -> Option<Top> {
        Some(match style {
            Style::SpecialKey => Top::SpecialKey,
            Style::NonText => Top::NonText,
            Style::Whitespace => Top::Whitespace,
            _ => return None,
        })
    }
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
            Style::NonTextEdge => 37,
            Style::SpecialKey => 38,
            Style::Whitespace => 39,
            Style::Over(u, t) => 40 + (u as u64) * 4 + t as u64,
            Style::Syntax(_)
            | Style::Code(..)
            | Style::MsgGroup(..)
            | Style::Dual(..)
            | Style::Tag(..)
            | Style::VisualOver(..)
            | Style::DecorUnder(..)
            | Style::DecorVisual(..)
            | Style::DecorOver(..)
            | Style::Virt(..) => u64::MAX,
        }
    }
}

#[derive(Clone, Debug, PartialEq, Eq, Hash)]
pub struct Span {
    pub style: Style,
    pub text: String,
}

/// The rows of the windows of a frame and its 'cursorline' cells (`Frame::cursor_line`, `other_lines`, `no_line`): what stays under a
/// message that scrolled up.
pub(super) type FrozenRows = (
    Vec<Vec<Span>>,
    Range<usize>,
    Range<usize>,
    Range<usize>,
    Vec<(usize, Range<usize>)>,
    Vec<(usize, Range<usize>)>,
);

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
    /// Columns of the current window, where `cursor_line` applies on its first row (past the gutter) and on the rows after it.
    pub cursor_cols: Range<usize>,
    pub cursor_cols_rest: Range<usize>,
    /// The cursor lines of the other windows with 'cursorline': a row and the columns of its text.
    pub other_lines: Vec<(usize, Range<usize>)>,
    /// Cells that have the cursor line in their styles already, or none of it: the rows of a window with 'winhighlight'
    /// (`WinHl::apply_cul`), the floats over the cursor line of another window.
    pub no_line: Vec<(usize, Range<usize>)>,
    /// The interface groups of `:highlight`, resolved.
    pub ui: hl::Ui,
    /// The groups in the other color plane (`HlAttrs::hidden`).
    pub ui_alt: hl::Ui,
    /// Text to copy to the system clipboard (OSC 52).
    pub clipboard: Option<String>,
    /// Bytes for the terminal itself (`nvim_ui_send()`).
    pub ui_send: Vec<u8>,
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
    /// The first row of the message grid on the screen (`msg_grid_pos`): its cells are over `MsgArea` (`HLF_MSG`); `usize::MAX` for none.
    pub msg_top: usize,
    /// The other color plane of the message spans drawn as `Style::Syntax` (row, index of the span in it, plane): an attribute of
    /// Neovim keeps both planes, so a group of a message is the same attribute as that group in a window (`LineNr` and `NonText`).
    pub msg_planes: Vec<(usize, usize, hl::Style)>,
}

/// What `window_layout` worked out for a window: the text it shows, how wide its columns before the text and the text are.
/// The widths of the columns left of the text, for the filler rows.
pub(super) struct FillerGutter {
    fdc: usize,
    sc: usize,
    num_w: usize,
    stc: bool,
    gutter: usize,
}

/// The colors diff mode draws a window with: `DiffAdd`, `DiffChange`, `DiffDelete`, `DiffText`, `DiffTextAdd` (by `hlf_T` from `HLF_ADD`)
/// in the plane shown and in the other, `CursorLine` when the window shows it, and the groups of the screen for the other styles.
pub(super) struct DiffColors {
    groups: [(hl::Style, hl::Style); 5],
    cul: Option<(hl::Style, hl::Style)>,
    /// The background of the window's `Normal` in the plane shown.
    normal_bg: Option<hl::Color>,
    ui: hl::Ui,
    alt: hl::Ui,
}

impl DiffColors {
    /// `line_attr` of `set_line_attr_for_diff` for group `hlf`: the diff group, with `CursorLine` over it on the cursor line (or under it,
    /// and an underline, when `CursorLine` has no foreground: low priority).
    fn line(&self, hlf: u8, cul: bool) -> (hl::Style, hl::Style) {
        let d = self.groups[usize::from(hlf.saturating_sub(30)).min(4)];
        match self.cul.filter(|_| cul) {
            Some(c) if c.0.fg.is_none() && c.1.fg.is_none() => {
                let ul = hl::Style {
                    attrs: hl::Attrs::UNDERLINE,
                    ..hl::Style::default()
                };
                (
                    c.0.combine_gui(d.0).combine_gui(ul),
                    c.1.combine_gui(d.1).combine_gui(ul),
                )
            }
            Some(c) => (d.0.combine_gui(c.0), d.1.combine_gui(c.1)),
            None => d,
        }
    }

    /// A cell of a diff line: the line attribute over the colors of the text (`hl_combine_attr(decor_attr, line_attr)`), under a search
    /// match or the Visual area. On the cursor line the colors have `CursorLine` in them already and the screen adds nothing.
    fn over(&self, st: Style, hlf: u8, cul: bool) -> Style {
        let l = self.line(hlf, cul);
        let (mut a, mut b) = match st {
            Style::Plain => l,
            Style::Code(a, b) => (a.combine_gui(l.0), b.combine_gui(l.1)),
            st => (
                l.0.combine_gui(super::screen::plane(st, &self.ui, false)),
                l.1.combine_gui(super::screen::plane(st, &self.alt, true)),
            ),
        };
        match self.cul.filter(|_| cul) {
            None => return Style::Dual(a, b),
            // The low-priority `CursorLine` last, under the char, or over it when the line has a background and the char's is the
            // window's `Normal` one (in the plane shown).
            Some(c) if c.0.fg.is_none() && c.1.fg.is_none() => {
                if (c.0.bg.is_some() || c.1.bg.is_some()) && a.bg == self.normal_bg {
                    (a, b) = (a.combine_gui(c.0), b.combine_gui(c.1));
                } else {
                    (a, b) = (c.0.combine_gui(a), c.1.combine_gui(b));
                }
            }
            Some(_) => {}
        }
        Style::Virt(a, b)
    }

    /// The cells after the end of a diff line: `hl_combine_attr(hl_combine_attr(line_attr_lowprio, diff_attr), line_attr)`.
    /// With `col`, the group of 'cursorcolumn' or 'colorcolumn' of the cell over the diff one, under `line_attr`.
    fn fill(&self, hlf: u8, cul: bool, col: Option<(hl::Style, hl::Style)>) -> Style {
        let d = self.groups[usize::from(hlf.saturating_sub(30)).min(4)];
        let l = self.line(hlf, cul);
        let base = match self.cul.filter(|_| cul) {
            Some(c) if c.0.fg.is_none() && c.1.fg.is_none() => {
                (c.0.combine_gui(d.0), c.1.combine_gui(d.1))
            }
            _ => d,
        };
        let base = col.map_or(base, |m| (base.0.combine_gui(m.0), base.1.combine_gui(m.1)));
        let (a, b) = (base.0.combine_gui(l.0), base.1.combine_gui(l.1));
        if cul && self.cul.is_some() {
            Style::Virt(a, b)
        } else {
            Style::Dual(a, b)
        }
    }
}

/// 'colorcolumn' and 'cursorcolumn' of a window (`w_p_cc_cols`, `w_p_cuc`): the columns (from 0, sorted), the cursor column, and their
/// groups `ColorColumn` and `CursorColumn` (`win_hl_attr`) in both planes.
pub(super) struct ColCols {
    cols: Vec<usize>,
    cuc: Option<usize>,
    mc: (hl::Style, hl::Style),
    cuc_hl: (hl::Style, hl::Style),
    ui: hl::Ui,
    alt: hl::Ui,
}

impl ColCols {
    /// The group of cell `x` (a column of the text, `vcol_hlc`), `CursorColumn` before `ColorColumn`; none on the cursor line for the
    /// cursor column.
    fn group(&self, x: usize, cursor_line: bool) -> Option<(hl::Style, hl::Style)> {
        if self.cuc == Some(x) && !cursor_line {
            Some(self.cuc_hl)
        } else {
            self.cols.binary_search(&x).is_ok().then_some(self.mc)
        }
    }

    /// A cell of the text: the group under its colors (`hl_combine_attr(win_hl_attr(wp, HLF_MC), char_attr)`).
    fn under(&self, st: Style, x: usize, cursor_line: bool) -> Style {
        self.under_group(st, self.group(x, cursor_line))
    }

    /// A cell of a closed fold (`draw_col_buf`): 'colorcolumn' only.
    fn under_mc(&self, st: Style, x: usize) -> Style {
        self.under_group(st, self.cols.binary_search(&x).is_ok().then_some(self.mc))
    }

    fn under_group(&self, st: Style, g: Option<(hl::Style, hl::Style)>) -> Style {
        let Some((m0, m1)) = g else { return st };
        match st {
            Style::NonTextEdge => st,
            Style::Plain => Style::Dual(m0, m1),
            Style::Code(a, b) | Style::Dual(a, b) => {
                Style::Dual(m0.combine_gui(a), m1.combine_gui(b))
            }
            Style::Virt(a, b) => Style::Virt(m0.combine_gui(a), m1.combine_gui(b)),
            st => Style::Dual(
                m0.combine_gui(super::screen::plane(st, &self.ui, false)),
                m1.combine_gui(super::screen::plane(st, &self.alt, true)),
            ),
        }
    }

    /// `get_rightmost_vcol`: the last column the end of a line is drawn to.
    fn rightmost(&self) -> Option<usize> {
        self.cuc.into_iter().chain(self.cols.last().copied()).max()
    }
}

impl Editor {
    /// `check_colorcolumn` of the window with the 'textwidth' of its buffer, and 'cursorcolumn'; none when neither shows anything.
    fn col_cols(&mut self) -> Option<ColCols> {
        let cols =
            super::options::check_colorcolumn(&self.win.opts.colorcolumn, self.buf.opts.textwidth)
                .unwrap_or_default();
        // (A column 0 is -1: the end marker of `w_p_cc_cols`, which ends the list for `win_line`.)
        let cols: Vec<usize> = if cols.first().is_some_and(|&c| c < 0) {
            Vec::new()
        } else {
            cols.into_iter().map(|c| c as usize).collect()
        };
        let cuc = self.win.opts.cursorcolumn.then(|| self.validate_virtcol());
        if cols.is_empty() && cuc.is_none() {
            return None;
        }
        let env = self.buf.opts.env();
        let alt_env = hl::Env {
            gui: !env.gui,
            ..env
        };
        let whl = self.win_hl(self.win.id, false);
        let group = |n: &str| {
            whl.group(n).unwrap_or_else(|| {
                (
                    self.hl_groups.style(n, env).unwrap_or_default(),
                    self.hl_groups.style(n, alt_env).unwrap_or_default(),
                )
            })
        };
        Some(ColCols {
            cols,
            cuc,
            mc: group("ColorColumn"),
            cuc_hl: group("CursorColumn"),
            ui: hl::Ui::new(&self.hl_groups, env),
            alt: hl::Ui::new(&self.hl_groups, alt_env),
        })
    }

    fn diff_colors(&mut self, active: bool) -> DiffColors {
        let env = self.buf.opts.env();
        let alt_env = hl::Env {
            gui: !env.gui,
            ..env
        };
        let whl = self.win_hl(self.win.id, false);
        let group = |n: &str| {
            whl.group(n).unwrap_or_else(|| {
                (
                    self.hl_groups.style(n, env).unwrap_or_default(),
                    self.hl_groups.style(n, alt_env).unwrap_or_default(),
                )
            })
        };
        let groups = [
            "DiffAdd",
            "DiffChange",
            "DiffDelete",
            "DiffText",
            "DiffTextAdd",
        ]
        .map(group);
        let cul = (self.win.opts.cul_text() && !(active && matches!(self.mode, Mode::Visual(_))))
            .then(|| group("CursorLine"));
        let normal_bg = whl
            .normal_bg()
            .unwrap_or_else(|| self.hl_groups.style("Normal", env).unwrap_or_default().bg);
        DiffColors {
            groups,
            cul,
            normal_bg,
            ui: hl::Ui::new(&self.hl_groups, env),
            alt: hl::Ui::new(&self.hl_groups, alt_env),
        }
    }
}

struct WinLayout {
    /// `w_botline` as the window had it when this draw began: `win_update` compares what it finds with it.
    old_botline: isize,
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
        let Mode::Visual(VKind::Block) = self.mode else {
            return None;
        };
        // `win_update` for another window of the buffer: `getvcols` in that window from `Visual.start` to the cursor of the current
        // window, `toc` past the end; `$` reaches `MAXCOL`, or the end of the longest line with 'virtualedit' `block`.
        if let Some(cur) = self.visual_other {
            let (add, max, ve_block) = self.visual_other_blk;
            let (fromc, toc) = self.getvcols((self.anchor, self.anchor_add), (cur, add));
            let (top, bot) = (self.anchor.0.min(cur.0), self.anchor.0.max(cur.0));
            let toc = match (max, ve_block) {
                (false, _) => toc + 1,
                (true, true) => (top..=bot)
                    .map(|l| self.vvcol(l, usize::MAX, 0).1)
                    .max()
                    .unwrap_or(0),
                (true, false) => usize::MAX,
            };
            return Some((top..bot + 1, fromc..toc));
        }
        let op = self.block_oparg(super::block::BOp::Yank);
        // `$`: `get_op_vcol` has already measured the end of the longest line (with the NUL cell after it).
        let end = op.end_vcol.max(0) as usize + 1;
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
            return start..if line == b.0 {
                b.1
            } else {
                self.line_chars(line) + 1
            };
        }
        let Mode::Visual(kind) = self.mode else {
            return 0..0;
        };
        let (a, b) = sorted(
            self.anchor,
            self.visual_other.unwrap_or((self.win.line, self.win.col)),
        );
        if line < a.0 || line > b.0 {
            return 0..0;
        }
        let len = self.line_chars(line);
        // `win_line`: the cell past the end of the text is highlighted where the area starts (`vcol == fromcol`: the first cell of an empty
        // line), and the `eol` of 'listchars' is drawn there, in the group of the area.
        let past = if self.win.opts.list
            && super::options::parse_listchars(&self.buf.opts.listchars)
                .is_ok_and(|l| l.eol.is_some())
        {
            len + 1
        } else {
            len.max(1)
        };
        match kind {
            VKind::Line => 0..past,
            // Drawn by cells (`block_cells`).
            VKind::Block => 0..0,
            VKind::Char => {
                let start = if line == a.0 { a.1 } else { 0 };
                let mut end = if line == b.0 { b.1 + 1 } else { past };
                // `drawline.c`: a start on the NUL highlights that cell; with 'selection' exclusive the last cell is not part of the
                // area, and nothing is highlighted in a last line where the area ends in column 0.
                if line == a.0 && a.1 >= len {
                    end = if line == b.0 && self.sel_exclusive() {
                        start
                    } else {
                        start + 1
                    };
                }
                if line == b.0 && self.sel_exclusive() && !(line == a.0 && a.1 >= len) {
                    end = b.1;
                }
                start..end
            }
        }
    }

    /// Pattern whose every match is highlighted: the one being typed (incsearch, with 'hlsearch'), else the last search (hlsearch).
    pub(super) fn highlight(&self) -> Option<Rc<piece_tree::Regex>> {
        match &self.mode {
            Mode::Search(_) | Mode::Command(_) if self.inc_search.is_some() => self
                .inc_search
                .as_ref()
                .filter(|_| self.buf.opts.hlsearch)
                .map(|s| s.re.clone()),
            Mode::Search(_) => None,
            _ if self.hl && self.buf.opts.hlsearch => {
                self.last_search.as_ref().map(|s| s.regex(&self.buf.opts))
            }
            _ => None,
        }
    }

    /// Highlighted ranges per line of `lines` (`search::visible_matches`), kept while the text, the
    /// pattern and the lines stay the same: scrolling aside, most frames only move the cursor.
    pub(super) fn matches_in(
        &self,
        re: &Rc<piece_tree::Regex>,
        lines: Range<usize>,
    ) -> Rc<Vec<Vec<Range<usize>>>> {
        let text = self.buf.doc.text();
        let mut cache = self.win.match_cache.borrow_mut();
        if let Some((t, r, l, m)) = &*cache
            && t.ptr_eq(text)
            && Rc::ptr_eq(r, re)
            && *l == lines
        {
            return m.clone();
        }
        let (m, how) = search::visible_matches(text, re, lines.clone(), self.hl_deadline.get());
        let m = Rc::new(m);
        // Only all the matches are kept: the next frame has its own time for the rest.
        match how {
            search::HlEnd::All => *cache = Some((text.clone(), re.clone(), lines, m.clone())),
            search::HlEnd::Late => {}
            search::HlEnd::TimedOut => self.hl_timed_out.set(true),
        }
        m
    }

    /// Wrap width of the last frame, `usize::MAX` without `wrap` (a line is then one row).
    /// `win_fdccol_count`: the width of the fold column, 'foldcolumn' (`auto:N`: as deep as the folds go, at most N).
    pub(super) fn fdc_count(&self) -> usize {
        let fdc = &self.win.opts.fold.column;
        if let Some(rest) = fdc.strip_prefix("auto") {
            let max = rest
                .strip_prefix(':')
                .and_then(|n| n.bytes().next())
                .map_or(1, |d| usize::from(d.saturating_sub(b'0')));
            return max.min(self.win.fold.deepest_nesting().max(0) as usize);
        }
        fdc.bytes()
            .next()
            .map_or(0, |d| usize::from(d.saturating_sub(b'0')))
    }

    /// The char `'fillchars'` gives for `item` in this window: its own value, else the global one when it has none.
    pub(super) fn fillchar_pub(&self, item: &str, default: char) -> char {
        self.fillchar(item, default)
    }

    /// A filler line of diff mode after its columns `spans` (`filler_gutter`): the `diff` item of 'fillchars' in `DiffDelete`
    /// (`handle_showbreak_and_filler`).
    fn diff_filler_row(&self, w: usize, mut spans: Vec<Span>, ded: Style) -> Vec<Span> {
        let used: usize = spans
            .iter()
            .map(|s| str_width(&s.text))
            .sum::<usize>()
            .min(w);
        let c = self.fillchar("diff", '-');
        let k = w.saturating_sub(used) / str_width(&c.to_string()).max(1);
        spans.push(Span {
            style: ded,
            text: c.to_string().repeat(k),
        });
        spans
    }

    /// Filler row `r` of the `shown` above line `n` (from 0; the line count for the ones below the last line): a virtual line of `fill`
    /// or a filler line of diff mode. None when 'statuscolumn' asks for the window to be drawn again.
    #[allow(clippy::too_many_arguments)]
    fn filler_row(
        &mut self,
        w: usize,
        n: usize,
        lay: &FillerGutter,
        r: usize,
        fill: &[super::virttext::VtLine],
        shown: usize,
        ded: Style,
        tabs: graphemes::Tabs,
    ) -> Option<Vec<Span>> {
        // `win_line`: of the `filler_lines` rows (`w_topfill` on the top line), the first `n_virt_lines` are the last virtual lines
        // (`kv_size(virt_lines) - index`), the rest filler lines of diff mode.
        let nvl = fill.len().min(shown);
        let vl = (r < nvl).then(|| &fill[fill.len() - nvl + r]);
        // (`win_line` skips the columns of a virtual line with `virt_lines_leftcol`.)
        let gut = if vl.is_some_and(|l| l.leftcol) {
            None
        } else {
            Some(self.filler_gutter(n, lay, r, fill, shown)?)
        };
        Some(match vl {
            Some(l) => self.virt_line_row(l, w, lay.gutter, gut, tabs),
            None => self.diff_filler_row(w, gut.unwrap_or_default(), ded),
        })
    }

    /// The columns before the text of filler row `r` of the `shown` above line `n` (`filler_row`). None when 'statuscolumn' asks for
    /// the window to be drawn again.
    pub(super) fn filler_gutter(
        &mut self,
        n: usize,
        lay: &FillerGutter,
        r: usize,
        fill: &[super::virttext::VtLine],
        shown: usize,
    ) -> Option<Vec<Span>> {
        // `win_line`: `virtnum` counts from the first filler row; the rows that `(n_virt_lines - filler_todo) < n_virt_below` says
        // belong to the line above (Neovim counts its diff filler lines in that too) take its `numhl` (`get_line_number_attr`).
        let nvb = fill.iter().filter(|l| l.below).count() as isize;
        let (nvl, ri) = (fill.len().min(shown) as isize, r as isize);
        let prev = nvl - shown as isize + ri < nvb;
        if lay.stc {
            let (virtnum, reset) = self.filler_virtnum(n, r);
            return self.stc_filler_spans(n as i64 + 1, virtnum, prev, reset, lay.gutter, lay.fdc);
        }
        Some(self.filler_gutter_cols(n, lay, prev))
    }

    /// The filler rows of line `n` as `win_line` sees them: the rows shown, `virt_below_skip`, `filler_lines_skip`, and for each row
    /// whether it belongs to the line above (`(n_virt_lines - filler_todo) < n_virt_below`).
    fn filler_groups(&self, n: usize) -> (i64, i64, Vec<bool>) {
        let fill = self.virt_fill(n);
        let dfill = self.diff_check_fill(n as i64 + 1);
        let (nvl, total) = (fill.len() as i64, fill.len() as i64 + dfill);
        let mut nvb = fill.iter().filter(|l| l.below).count() as i64;
        let (mut vbs, mut fls, mut filler_lines, mut n_virt) = (0, 0, total, nvl);
        if n == self.win.top {
            let topfill = self.win.topfill.max(0).min(total);
            vbs = nvb.min(nvl - topfill);
            nvb -= vbs;
            fls = total - vbs - topfill;
            filler_lines = topfill;
            n_virt = nvl.min(filler_lines);
        }
        (
            vbs,
            fls,
            (0..filler_lines)
                .map(|k| n_virt - (filler_lines - k) < nvb)
                .collect(),
        )
    }

    /// 0.13 `draw_statuscol`: v:virtnum of filler row `r` of line `n`, and whether the row resets it (v:lnum and v:relnum are set). The
    /// rows of one line count down from -1 across its rows, the rows above a line first, its virtual lines below after them.
    fn filler_virtnum(&self, n: usize, r: usize) -> (i64, bool) {
        let (vbs, fls, rows) = self.filler_groups(n);
        let lnum_of = |k: usize| n as i64 + 1 - i64::from(rows[k]);
        // The counter after the text row of the line above: it goes on from the rows above that line that belong to it.
        let mut counter = 0;
        if n > 0 && n != self.win.top {
            let (_, pfls, prows) = self.filler_groups(n - 1);
            let run = prows.iter().rev().take_while(|&&p| !p).count() as i64;
            counter = -(pfls + run);
        }
        let mut reset = false;
        for k in 0..=r {
            let lnum = lnum_of(k);
            reset = if k == 0 {
                n == self.win.top || lnum != n as i64
            } else {
                lnum != lnum_of(k - 1)
            };
            if reset {
                let mut reset_virt = if lnum == n as i64 + 1 { fls } else { vbs };
                // The rows above a line before the top line are not drawn, but they are counted.
                if lnum < self.win.top as i64 + 1 {
                    let pf = self.virt_fill(n - 1);
                    reset_virt += pf.len() as i64 + self.diff_check_fill(n as i64)
                        - pf.iter().filter(|l| l.below).count() as i64;
                }
                counter = -reset_virt;
            }
            counter -= 1;
        }
        (counter, reset)
    }

    /// The fold, sign and number columns of a filler row of line `n`; `prev` when the row belongs to the line above.
    fn filler_gutter_cols(&self, n: usize, lay: &FillerGutter, prev: bool) -> Vec<Span> {
        let mut spans = Vec::new();
        let on_cursor = n == self.win.line;
        let rs = (n < self.buf.doc.text().line_count())
            .then(|| self.row_signs(n))
            .flatten();
        if lay.fdc > 0 {
            spans.push(Span {
                style: self.fold_column_style(on_cursor),
                text: self.fold_column_cells(n as i64 + 1, n as i64 + 1, lay.fdc, true),
            });
        }
        if lay.sc > 0 {
            spans.extend(self.sign_col_spans(rs.as_ref(), false, on_cursor));
        }
        if lay.num_w > 0 {
            let nrs = if prev {
                n.checked_sub(1).and_then(|p| self.row_signs(p))
            } else {
                rs
            };
            spans.push(Span {
                style: self.number_style(false, nrs.as_ref()),
                text: " ".repeat(lay.num_w),
            });
        }
        spans
    }

    /// The `msgsep` item of 'fillchars' and `MsgSeparator`, as `ui_comp_msg_set_pos` composes them now.
    pub(super) fn msgsep(&self) -> (char, Style) {
        // (Both color planes, as a status line's cells: the same group draws the same attribute.)
        let env = self.buf.opts.env();
        let alt = super::highlight::Env {
            gui: !env.gui,
            ..env
        };
        let style = match self.hl_groups.style("MsgSeparator", env) {
            Some(a) => Style::Dual(
                a,
                self.hl_groups
                    .style("MsgSeparator", alt)
                    .unwrap_or_default(),
            ),
            None => Style::Plain,
        };
        (self.fillchar("msgsep", FILL_MSGSEP), style)
    }

    fn fillchar(&self, item: &str, default: char) -> char {
        let w = &self.win.opts.fillchars;
        super::options::fillchar(
            if w.is_empty() {
                &self.global_opts.fillchars
            } else {
                w
            },
            item,
            default,
        )
    }

    /// The columns before the text: the fold column and the number column.
    pub(super) fn gutter_cols(&self, lines: usize, rows: usize) -> usize {
        self.lead_cols() + self.num_cols(lines, rows)
    }

    /// The number column of `win_col_off` (`number_width`, and the blank after it): with a 'statuscolumn' the width of its format.
    pub(super) fn num_cols(&self, lines: usize, rows: usize) -> usize {
        if self.win.opts.fold.statuscolumn.is_empty() {
            gutter_width(&self.win.opts, lines, rows, self.sign_num_min())
        } else {
            self.stc_number_width(lines, rows)
        }
    }

    /// The columns before the number column: the fold column and the sign column.
    pub(super) fn lead_cols(&self) -> usize {
        self.fdc_count() + self.sign_cells()
    }

    /// `margin_columns_win`: the virtual columns (`left..right`) of the screen row of the cursor, the cursor line of 'cursorline' with
    /// `screenline` in 'cursorlineopt' on a line that wraps (`cul_screenline`); every column otherwise.
    fn cul_vcols(&self, wrap: bool) -> (usize, usize) {
        if !(wrap && self.win.opts.culopt() & super::options::CULOPT_SCREENLINE != 0) {
            return (0, usize::MAX);
        }
        let v = if self.win.view.valid & super::topline::VALID_VIRTCOL != 0 {
            self.win.view.virtcol
        } else {
            self.cursor_vcols().2
        } as isize;
        let (w1, w2) = self.widths();
        if v >= w1 && w2 > 0 {
            (
                ((v - w1) / w2 * w2 + w1) as usize,
                (w1 + ((v - w1) / w2 + 1) * w2) as usize,
            )
        } else {
            (0, w1.max(0) as usize)
        }
    }

    /// The group of the fold column of a line: `CursorLineFold` on the cursor line with 'cursorline' (`use_cursor_line_highlight`).
    fn fold_column_style(&self, on_cursor: bool) -> Style {
        if self.win.opts.cul_number() && on_cursor {
            Style::CursorFoldColumn
        } else {
            Style::FoldColumn
        }
    }

    /// `fill_foldcolumn`: the `fdc` cells of the fold column of line `lnum` (from 1): `-` where a fold starts, `+` on a closed one,
    /// `|` inside, digits when the column is too narrow for the nesting.
    pub(super) fn fold_column_text(&self, lnum: i64, fdc: usize) -> String {
        self.fold_column_text_for(lnum, lnum, fdc)
    }

    /// `fill_foldcolumn` of the fold info of line `info_lnum`, for the line `lnum` (the fold starts in it when they are the same).
    pub(super) fn fold_column_text_for(&self, info_lnum: i64, lnum: i64, fdc: usize) -> String {
        self.fold_column_cells(info_lnum, lnum, fdc, false)
    }

    /// `fill_foldcolumn` with `is_virt`: a filler row above the line shows no `foldopen` or `foldclose` of the fold that starts in it, the
    /// column of the level outside of it instead.
    pub(super) fn fold_column_cells(
        &self,
        info_lnum: i64,
        lnum: i64,
        fdc: usize,
        is_virt: bool,
    ) -> String {
        let info = self.fold_info(info_lnum);
        let (fdc, level) = (fdc as i64, info.level);
        let closed = level != 0 && info.lines > 0;
        // A column that is too narrow starts at the lowest level that fits.
        let first_level = (level - fdc - i64::from(closed) + 1).max(1);
        let closedcol = fdc.min(level);
        let (open_c, closed_c, sep_c) = (
            self.fillchar("foldopen", FILL_FOLDOPEN),
            self.fillchar("foldclose", FILL_FOLDCLOSED),
            self.fillchar("foldsep", FILL_FOLDSEP),
        );
        let inner_c = Some(self.fillchar("foldinner", '\0')).filter(|&c| c != '\0');
        let sep_char = |first_level: i64, i: i64| {
            if first_level == 1 {
                sep_c
            } else if let Some(inner) = inner_c {
                inner
            } else if first_level + i <= 9 {
                char::from(b'0' + (first_level + i) as u8)
            } else {
                '>'
            }
        };
        (0..fdc)
            .map(|i| {
                // We don't want to show `foldopen` or `foldclose` twice, so the fold level of `lnum - 1` is used.
                if is_virt && info.level != 0 && info.lnum == lnum {
                    let outer_level = (info.low_level - 1).max(0);
                    let outer_first_level = (outer_level - fdc + 1).max(1);
                    return if i >= outer_level {
                        ' '
                    } else {
                        sep_char(outer_first_level, i)
                    };
                }
                if i >= level {
                    ' '
                } else if i == closedcol - 1 && closed {
                    closed_c
                } else if info.lnum == lnum && first_level + i >= info.low_level {
                    open_c
                } else {
                    sep_char(first_level, i)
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
        if !rnu || (nu && rel == 0) {
            line + 1
        } else {
            rel.unsigned_abs() as usize
        }
    }

    /// `get_line_number_str`: the number right-aligned in `width` cells and a blank; the absolute number of the cursor line with both
    /// 'number' and 'relativenumber' is left-aligned.
    fn number_text(&self, line: usize, nu: bool, rnu: bool, width: usize) -> String {
        let num = self.shown_number(line, nu, rnu);
        if nu && rnu && self.rel_lnum(line) == 0 {
            format!("{num:<width$} ")
        } else {
            format!("{num:>width$} ")
        }
    }

    pub(super) fn wrap_w(&self) -> super::graphemes::Wrap {
        if !self.win.opts.wrap {
            return super::graphemes::Wrap::NONE;
        }
        self.wrap_w_any()
    }

    /// `wrap_w` as if `'wrap'` were set (`plines_win_nofold` does not look at the option).
    pub(super) fn wrap_w_any(&self) -> super::graphemes::Wrap {
        // `win_col_off2`: with 'cpoptions' `n` and a number column the wrapped rows start under it (the number column only, not the fold and
        // sign columns before it).
        let o = &self.win.opts;
        let off2 = if (o.number || o.relativenumber) && self.buf.opts.cpoptions.contains('n') {
            self.num_cols(self.line_count(), self.win.rows)
        } else {
            0
        };
        let w = super::graphemes::Wrap::new(self.win.text_w, self.win.text_w.saturating_add(off2))
            .with_sbr(self.sbr_text().chars().count());
        // 'linebreak' (the chars of 'breakat', ASCII) and 'breakindent' with the options of 'breakindentopt'.
        let lbr = if o.linebreak {
            self.buf
                .opts
                .breakat
                .bytes()
                .filter(u8::is_ascii)
                .fold(0u128, |m, b| m | (1u128 << b))
        } else {
            0
        };
        let bri = o.breakindent.then(|| {
            let b = super::options::briopt_check(&o.breakindentopt).unwrap_or_default();
            // (Only a pattern that is looked at is compiled.)
            let flp = if b.list != 0 {
                super::flp::id(&self.buf.opts.formatlistpat)
            } else {
                0
            };
            super::graphemes::Bri {
                shift: b.shift,
                min: b.min,
                sbr: b.sbr,
                list: b.list,
                column: b.column,
                flp,
            }
        });
        w.with_lbr(lbr).with_bri(bri)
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
        let (inl, conc) = (self.inline_of(n), self.extconceal_spans(n));
        let (w, tabs) = (
            self.wrap_w(),
            graphemes::Tabs {
                inl: &inl,
                conc: &conc,
                ..self.buf.opts.tabs()
            },
        );
        let text = self.buf.doc.text();
        if !w.is_none()
            && let Some((line, rows)) = self.win.layout.borrow_mut().cached(text, n, w, tabs)
        {
            return f(line, rows);
        }
        self.rows_of(n, text.line(n), f)
    }

    /// `with_rows` for a line that is read already and has no cached rows.
    fn rows_of<R>(
        &self,
        n: usize,
        line: std::borrow::Cow<'_, str>,
        f: impl FnOnce(&str, &mut Rows) -> R,
    ) -> R {
        let (inl, conc) = (self.inline_of(n), self.extconceal_spans(n));
        let (w, tabs) = (
            self.wrap_w(),
            graphemes::Tabs {
                inl: &inl,
                conc: &conc,
                ..self.buf.opts.tabs()
            },
        );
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
        // `plines_win_nofill`: a line a mark conceals takes no rows.
        if self.decor_conceal_line(n, false) {
            return 0;
        }
        if !self.win.opts.wrap {
            return 1;
        }
        if self.no_text_room() {
            return cap.min(32000);
        }
        let inl = self.inline_of(n);
        let text = self.buf.doc.text();
        // A line that is not the cursor or the top line and has no rows kept is read before anything else: a short line of printable ASCII
        // with no inline text is one row (the first row is `text_w` wide). `comp_botline` counts every line of the window from the top at
        // each key, and laying each out, then the options of the layout and the look in the cache for each, cost a held `j` twice its time
        // (`feel_check`). Shorter than the first row, not as long: the `eol` of 'list' takes a cell.
        // shortcut: extmark-conceal is not looked at here (it only takes cells away), a replacement wider than its source could add a row, upgrade
        // when a case has one
        let read = (n != self.win.line && n != self.win.top && !self.win.layout.borrow().holds(n))
            .then(|| text.line(n));
        if let Some(line) = &read
            && inl.is_empty()
            && line.len() < self.win.text_w
            && graphemes::printable_ascii(line.as_bytes())
        {
            return cap.min(1);
        }
        let conc = self.extconceal_spans(n);
        let (w, tabs) = (
            self.wrap_w(),
            graphemes::Tabs {
                inl: &inl,
                conc: &conc,
                ..self.buf.opts.tabs()
            },
        );
        // The rows of this version of the line are kept already (the cursor line when it did not change): nothing is read.
        if read.is_none()
            && let Some((line, rows)) = self.win.layout.borrow_mut().cached(text, n, w, tabs)
        {
            return rows.height_to(line, cap);
        }
        // A line of 256 KB or more: the rows are counted on its head, as many bytes as `cap` rows hold (4 a cell) and one row more, so the
        // cluster the head may cut cannot make the last row. Making the cached layout of the whole line again after every edit costs a copy
        // and two scans of it, 180 µs at 2 MB (`feel_check`, "wrap 2MB line: type 300 at start"). The cursor line and the top line are
        // measured without reading them (an edited line spans pieces, and reading it copies it); the others are read, which is free
        // when they are in one piece, and measuring every line of a frame by two descents of the text cost `:%norm Ax` 15%.
        // shortcut: a head with too few rows is doubled until it has them, a line of combining marks makes it the whole line
        let mut want = cap
            .saturating_add(1)
            .saturating_mul(w.first.max(w.rest))
            .saturating_mul(4)
            .saturating_add(256);
        let head_rows =
            |head: &str| Rows::new(w, tabs).height_to(head, cap.saturating_add(1)) > cap;
        if n == self.win.line || n == self.win.top {
            let (start, end) = (text.line_to_offset(n), text.line_end(n));
            // A cursor line of printable ASCII (`ascii_head`, kept across the keys typed) has a cell a byte, and the `eol` of 'list' one more:
            // its rows follow from its length, without reading it.
            if n == self.win.line
                && inl.is_empty()
                && conc.is_empty()
                && w.plain()
                && end - start <= self.ascii_head().1
            {
                let cells = end - start + usize::from(tabs.eol);
                return (if cells == 0 {
                    1
                } else {
                    w.row_of(cells - 1) + 1
                })
                .min(cap);
            }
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
        let line = read.unwrap_or_else(|| text.line(n));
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
        self.vvcol(self.win.line, self.win.col, self.win.coladd)
    }

    /// `getvvcol` for a position: the first cell, one past the last, and the cell of the cursor. With virtual editing the
    /// cursor is at the start of its cluster plus `coladd`; a wide char cannot hold it inside.
    pub(super) fn vvcol(&self, l: usize, c: usize, coladd: usize) -> (usize, usize, usize) {
        let len = self.line_chars(l);
        let (a, e, cur) = self.vcols_at((l, c.min(len)));
        if !self.virtual_active() {
            return (a, e, cur);
        }
        let mut add = coladd;
        let mut endadd = 0usize;
        if c < len {
            let ch = self.char_at((l, c));
            if ch != '\t' && !ch.is_control() {
                let (_, width) = self.cell_of((l, c));
                endadd = width.saturating_sub(1);
                if add > endadd {
                    endadd = 0;
                } else {
                    add = 0;
                }
            }
        }
        let x = a + add;
        (x, x + endadd + 1, x)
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
        let inl = self.inline_of(l);
        // The cursor line printable ASCII up to the char after `col` (`ascii_head`, kept across the keys typed): a cell per byte, as
        // `cell_range_inl` says, without reading the line.
        if l == self.win.line && inl.is_empty() && self.wrap_w().plain() {
            let text = self.buf.doc.text();
            let len = text.line_end(l) - text.line_to_offset(l);
            if len.min(col.saturating_add(2)) <= self.ascii_head().1 {
                let a = col.min(len);
                return (a, a + 1, a);
            }
        }
        let line = self.line_head(l, col);
        let normal = matches!(self.mode, Mode::Normal | Mode::Visual(_));
        let (a, e, vl, vr, on_nul) = graphemes::cell_range_inl(
            &line,
            col,
            graphemes::Tabs {
                inl: &inl,
                ..self.buf.opts.tabs()
            },
            self.wrap_w(),
            normal,
        );
        let on_tab = line[graphemes::byte_of(&line, col)..].starts_with('\t');
        let late = match self.mode {
            Mode::Normal => true,
            Mode::Visual(_) => (l, col) > self.anchor && !self.sel_exclusive(),
            _ => false,
        };
        // `virt_text_cursor_off`: the cursor is after the inline text of the left gravity, and in Normal mode on a char after the other too.
        let off = if !on_nul || !normal { vl } else { 0 } + if !on_nul && normal { vr } else { 0 };
        (
            a,
            e,
            if on_tab && late && !self.win.opts.list {
                e - 1
            } else {
                a + off
            },
        )
    }

    /// Screen row of the cursor inside its line and its cell column inside that row.
    pub(super) fn cursor_row(&self) -> (usize, usize) {
        // (The rows are laid out by displayed vcols: `cursor_disp_vcol`.)
        let cur = self.cursor_disp_vcol(self.cursor_vcols());
        let w = self.wrap_w();
        self.with_rows(self.win.line, |line, rows| {
            let k = rows.row_of(line, cur);
            (
                k,
                if w.is_none() {
                    cur
                } else {
                    cur - w.row_start(k)
                },
            )
        })
    }

    /// Moves `n` screen rows down or up from row `k` of `line`, stopping at the text edges; a closed fold is one row, at its first
    /// line. Going up into a line needs its last row, so the whole line is laid out (once; the cursor line is kept).
    pub(super) fn step_rows(
        &self,
        mut line: usize,
        mut k: usize,
        down: bool,
        mut n: usize,
    ) -> (usize, usize) {
        while n > 0 {
            if down {
                // `plines_win_full`: the line after a closed fold is the one after its last line.
                let (_, last, folded) = self.plines_full(line as i64 + 1, false);
                let below = if folded {
                    0
                } else {
                    self.height_to(line, k + n + 1) - 1 - k
                };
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
        self.stuck_scrolled = false;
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
        let mut old_botline = 0;

        let text = self.buf.doc.text().clone();
        let wrap = self.win.opts.wrap;
        let (nu, rnu) = (self.win.opts.number, self.win.opts.relativenumber);
        let fdc = self.fdc_count().min(w.saturating_sub(1));
        // `win_redraw_signcols`: the width of the sign column is worked out as the window is drawn.
        self.win_redraw_signcols();
        let sc = self.sign_cells().min(w.saturating_sub(1 + fdc));
        let gutter = fdc + sc + self.num_cols(self.line_count(), self.win.rows);
        let num_w = gutter - fdc - sc;
        self.cursor_gutters = (
            gutter,
            if wrap && self.wrap_w().rest > self.wrap_w().first {
                gutter - num_w
            } else {
                gutter
            },
        );
        let stc = !self.win.opts.fold.statuscolumn.is_empty();
        self.win.fdc_seen = fdc + sc;
        let text_w = w.saturating_sub(gutter).max(1);
        self.win.text_w = text_w;
        self.win.width = w;
        // A window that has another size than it had (the terminal changed) works everything out again.
        if before != (self.win.rows, self.win.text_w) && before.1 != usize::MAX {
            self.changed_window_setting();
        }

        // (`win_update` reads the diffs of a diff window: out of date, they are made again.)
        if self.win.opts.diff {
            self.diff_valid_mut();
        }
        // (`win_update` asks `hasFoldingWin` for the lines it draws: `checkupdate`.)
        if self.has_any_folding() {
            self.fold_checkupdate();
        }
        if active {
            // `normal_redraw`: the top line, `w_skipcol` and `w_leftcol` of the window that has the cursor, and then
            // `update_screen` works `w_botline` out.
            self.update_topline();
            self.validate_cursor();
            // (`update_screen` does not work `w_botline` out: the field as it is, a scroll may have approximated it, is what `win_update` compares with.)
            old_botline = self.win.view.botline;
            // `win_update` counts the rows from the top line, not from the cursor row a scroll may have left stale (`w_cline_row`).
            // (The row of the cursor line stays as it was: `win_update` does not touch `w_cline_row` for a line it does not draw.)
            let saved = (
                self.win.view.valid,
                self.win.view.cline_row,
                self.win.view.cline_height,
            );
            self.win.view.valid &= !super::topline::VALID_CROW;
            self.comp_botline();
            let cur = self.win.line;
            if self.decor_conceal_line(cur, false) && self.win_fill(cur as isize + 1) == 0 {
                let keep = super::topline::VALID_CROW | super::topline::VALID_CHEIGHT;
                let v = &mut self.win.view;
                (v.valid, v.cline_row, v.cline_height) =
                    ((v.valid & !keep) | (saved.0 & keep), saved.1, saved.2);
            }
            // (`win_update` calls `set_empty_rows` for a last line that does not fit before it sets `w_botline`, so Neovim counts the filler lines of the line
            // below with the old one: an ordering bug that rim does not copy.)
            let (botline, nl) = (self.win.view.botline, text.line_count() as isize);
            if botline > nl {
                // The end of the buffer: `win_update` hands `set_empty_rows` the rows drawn, the filler lines under the last line too (and
                // `win_line` of those returns one row too many when they reach the end of the window).
                let h = self.win.rows as isize;
                let done = h - self.win.view.empty_rows - self.win.view.filler_rows;
                let fill = self.win_fill(botline);
                let row = if done < h && fill > 0 && done + fill >= h {
                    h + 1
                } else {
                    (done + fill).min(h)
                };
                (self.win.view.empty_rows, self.win.view.filler_rows) = (0, 0);
                self.set_empty_rows(row);
            }
            let (empty, filler) = (self.win.view.empty_rows, self.win.view.filler_rows);
            let used = self.win.rows as isize - empty - filler;
            if botline <= nl
                && used != 0
                && used < self.win.rows as isize
                && botline as usize - 1 != self.win.top
                && self.win_fill(botline) < self.win.rows as isize - used
            {
                self.set_empty_rows(used);
            }
        } else {
            // `win_update`: a window that is not the current one shows from the top line it has (`mark_adjust` moves it).
            self.win.top = self.win.top.min(text.line_count().saturating_sub(1));
            // It sets `w_botline` from what it draws, which the ruler of the window shows (`get_rel_pos`). (The row of the cursor line is
            // the window's own business: `w_cline_row` stays.)
            let v = &self.win.view;
            let saved = (v.valid, v.cline_row, v.cline_height);
            self.win.view.valid &= !super::topline::VALID_CROW;
            self.comp_botline();
            let keep = super::topline::VALID_CROW | super::topline::VALID_CHEIGHT;
            let v = &mut self.win.view;
            (v.valid, v.cline_row, v.cline_height) =
                ((v.valid & !keep) | (saved.0 & keep), saved.1, saved.2);
        }
        // `win_update`: the width of the number column changed (the first frame of a window is one: `w_nrwidth` starts at 0), so the cursor
        // and the top line are worked out again (`changed_line_abv_curs_win`).
        if self.win.nr_seen != num_w {
            self.win.nr_seen = num_w;
            self.win.view.valid &= !(super::topline::VALID_WROW
                | super::topline::VALID_WCOL
                | super::topline::VALID_VIRTCOL
                | super::topline::VALID_CROW
                | super::topline::VALID_CHEIGHT
                | super::topline::VALID_TOPLINE);
            // The `validate_virtcol` of `win_line` (`decor_providers_setup`) makes it again without looking at folds: the ruler of a closed fold
            // shows the column of the cursor in its line until the cursor is worked out again.
            self.validate_virtcol();
        }
        WinLayout {
            old_botline,
            w,
            vts,
            text,
            wrap,
            nu,
            rnu,
            fdc,
            sc,
            gutter,
            num_w,
            stc,
            text_w,
        }
    }

    fn window_rows_once(&mut self, w: usize, h: usize, active: bool) -> Pane {
        // `win_update`: "Validate w_virtcol here as it can change the redraw type" (the ruler of the window shows it). (The current window
        // has it from the cursor; doing it here would set the flag a `settle` with keys waiting leaves clear.)
        if !active {
            self.validate_virtcol();
        }
        let WinLayout {
            old_botline,
            w,
            vts,
            text,
            wrap,
            nu,
            rnu,
            fdc,
            sc,
            gutter,
            num_w,
            stc,
            text_w,
        } = self.window_layout(w, h, active);
        let filler = FillerGutter {
            fdc,
            sc,
            num_w,
            stc,
            gutter,
        };
        // Diff mode: the groups `win_line` draws its lines with (`win_hl_attr`, so 'winhighlight' too).
        let diff_colors = self.win.opts.diff.then(|| self.diff_colors(active));
        let ded = diff_colors
            .as_ref()
            .map_or(Style::Plain, |c| Style::Dual(c.groups[2].0, c.groups[2].1));
        let colcols = self.col_cols();
        // `lnum_in_visual_area`: the lines of the Visual area have no 'colorcolumn' and 'cursorcolumn' in their text.
        let visual_lines = match self.mode {
            Mode::Visual(_) if active || self.visual_other.is_some() => {
                let (a, b) = sorted(
                    self.anchor,
                    self.visual_other.unwrap_or((self.win.line, self.win.col)),
                );
                a.0..b.0 + 1
            }
            _ => 0..0,
        };
        let tabs = graphemes::Tabs {
            ts: self.buf.opts.tabstop,
            vts: &vts,
            ctrl: self.buf.opts.tabs().ctrl,
            eol: self.buf.opts.tabs().eol,
            inl: &[],
            conc: &[],
        };
        let (kc, cx) = self.cursor_row();
        let ww = self.wrap_w();
        let sbr_shown = self.sbr_text();
        // With 'cpoptions' `n` the rows after the first start under the number column.
        let under = |k: usize| wrap && k > 0 && ww.rest > ww.first;
        let block = if active || self.visual_other.is_some() {
            self.block_cells()
        } else {
            None
        };
        let hl = self.highlight();
        // Closed folds take one row for many lines: the lines shown reach `w_botline`, past `top + rows`.
        let bot = (self.win.view.botline.max(1) as usize - 1).max(self.win.top + self.win.rows);
        let visible = self.win.top..bot.min(text.line_count());
        let (syntax, bands): (Rc<Vec<LineStyles>>, Vec<super::syntax::LineBands>) = {
            let (c, b): (Vec<_>, Vec<_>) = self.syntax_lines(visible.clone()).into_iter().unzip();
            (Rc::new(c), b)
        };
        let first = visible.start;
        let conc = self.conceal_segments(&text, visible.clone());
        let conceal_style = self.both_planes(|e| {
            self.hl_groups
                .style_of_id(self.hl_groups.name2id_pub("Conceal"), e)
        });
        let conceal_level = self.win.opts.conceallevel;
        let conceal_lcs = super::options::parse_listchars(&self.buf.opts.listchars)
            .ok()
            .and_then(|l| l.conceal);
        let all = hl
            .as_ref()
            .map_or_else(Default::default, |re| self.matches_in(re, visible.clone()));
        // The preview of a `:g`, `:sort`... line highlights only in its range (`search_first_line`, `search_last_line`).
        let (lo, hi) = (self.inc_is.first, self.inc_is.last);
        let in_range = |i: usize| {
            !matches!(self.mode, Mode::Command(_))
                || lo == 0
                || (lo..=hi).contains(&(first + i + 1))
        };
        // The match 'incsearch' is on is `IncSearch`, over the others; the changes of the 'inccommand' preview are `Substitute`.
        let inc =
            matches!(self.mode, Mode::Search(_) | Mode::Command(_)) && self.inc_search.is_some();
        let cur = search::visible_ranges(
            &text,
            if inc { self.inc_is.cur.clone() } else { None },
            visible.clone(),
        );
        // Else the 'hlsearch' match the cursor is in is `CurSearch` (`next_search_hl`: `cur_match`).
        let cursearch = match (&hl, self.win.line.checked_sub(first)) {
            (Some(re), Some(i)) if !inc => {
                let at = self.offset();
                let col = self.win.col;
                // The piece on the cursor line is clipped to it: the match it belongs to is searched again from where the pieces
                // that run on from the lines above start, and drawn whole. (`all` holds cluster columns per line.)
                let piece = all
                    .get(i)
                    .and_then(|m| m.iter().find(|r| r.start <= col && col < r.end))
                    .cloned();
                let start = piece.map(|p| {
                    let (mut line, mut col) = (first + i, p.start);
                    while col == 0 && line > first {
                        match all.get(line - first - 1).and_then(|m| m.last()) {
                            Some(q) if q.end >= self.line_chars(line - 1) => {
                                (line, col) = (line - 1, q.start)
                            }
                            _ => break,
                        }
                    }
                    text.line_to_offset(line) + graphemes::byte_of(&text.line(line), col)
                });
                // Matches that follow each other are walked until the one that holds the cursor (`next_search_hl` goes on from the end of each).
                let m = start.and_then(|mut st| {
                    loop {
                        let m = text.find_from(re, st)?;
                        if m.start > at {
                            return None;
                        }
                        if at < m.end {
                            return Some(m);
                        }
                        // (An empty match moves one byte on.)
                        st = if m.end > m.start { m.end } else { m.end + 1 };
                        if st > at {
                            return None;
                        }
                    }
                });
                search::visible_ranges(&text, m, visible.clone())
            }
            _ => Vec::new(),
        };
        let subst = search::visible_ranges(
            &text,
            self.cmdpreview_hl
                .iter()
                .filter(|(b, _)| *b == self.buf.id)
                .map(|(_, r)| r.clone()),
            visible.clone(),
        );
        // The matches of the window (`matchadd()`, `:match`) by priority: those above 0 over the search ones (`update_search_hl`).
        // Per window match: the ranges of each visible line, its style, drawn over the search.
        type WinMatch = (Vec<Vec<Range<usize>>>, Style, bool);
        // (`init_search_hl`: each match of the window has `'redrawtime'` from the start of its redraw.)
        let deadline = super::undo::limit_after(std::time::Duration::from_millis(
            self.buf.opts.redrawtime as u64,
        ));
        // `Search` and `CurSearch` in the plane shown and in the other, for the Visual area over a line attribute.
        let searches = {
            let (env, alt) = (
                self.buf.opts.env(),
                hl::Env {
                    gui: !self.buf.opts.env().gui,
                    ..self.buf.opts.env()
                },
            );
            let pair = |n: &str| {
                (
                    self.hl_groups.style(n, env).unwrap_or_default(),
                    self.hl_groups.style(n, alt).unwrap_or_default(),
                )
            };
            (pair("Search"), pair("CurSearch"))
        };
        let win_matches: Vec<WinMatch> = self
            .win
            .matches
            .iter()
            .map(|m| {
                let ranges = win_match_ranges(m, &self.buf.opts, &text, visible.clone(), deadline);
                (ranges, self.id_style(m.hlg_id), m.priority > 0)
            })
            .collect();
        // The colors of the extmarks with a `hl_group`, by priority (a mark without an end colors nothing). `decor_redraw_col` combines
        // them with the ranges of the highlighter by `priority_internal`: `priority << 16` and a `_subpriority`, 0 for a mark, 1 and up for
        // the trees of tree-sitter (a capture over a mark of its priority), then by the order they came in (`decor_range_insert`).
        // Per mark: the ranges of each visible line, its style, its key.
        type ExtHl = (Vec<Vec<Range<usize>>>, Style, i64);
        let ext_hl: Vec<ExtHl> = {
            let mut marks: Vec<&super::script::extmarkapi::Extmark> = self
                .buf
                .extmarks
                .iter()
                .filter(|m| m.hl != 0 && m.end.is_some() && !m.invalid)
                .collect();
            marks.sort_by_key(|m| (m.priority, m.ord[0]));
            marks
                .into_iter()
                .filter_map(|m| {
                    let end = m.end?;
                    let at = |(row, col): (usize, usize)| {
                        if row >= text.line_count() {
                            text.len()
                        } else {
                            (text.line_to_offset(row) + col).min(text.line_end(row))
                        }
                    };
                    let (a, b) = (at((m.row, m.col)), at(end));
                    (a < b).then(|| {
                        (
                            search::visible_ranges(&text, std::iter::once(a..b), visible.clone()),
                            self.id_style(m.hl),
                            super::syntax::band_key(m.priority, 0),
                        )
                    })
                })
                .collect()
        };
        let overlay = |v: &mut Vec<(Range<usize>, Style)>, r: &Range<usize>, style: Style| {
            *v = mem::take(v)
                .into_iter()
                .flat_map(|(m, s)| {
                    [
                        (m.start..m.end.min(r.start), s),
                        (m.start.max(r.end)..m.end, s),
                    ]
                })
                .filter(|(m, _)| !m.is_empty())
                .collect();
            v.push((r.clone(), style));
        };
        // The colors of the marks with a `hl_group` over each line: where they are under the matches and the search, the one of the higher priority over.
        // `decor_attr` of each cell of each line: the colors of the captures and of the marks combined by their keys, and whether the
        // top one is a mark's.
        // The marks on each visible line, in their order.
        let mut line_marks: Vec<Vec<usize>> = vec![
            Vec::new();
            if ext_hl.is_empty() {
                0
            } else {
                visible.len().max(syntax.len())
            }
        ];
        for (j, e) in ext_hl.iter().enumerate() {
            for (i, _) in e.0.iter().enumerate().filter(|(_, r)| !r.is_empty()) {
                if let Some(l) = line_marks.get_mut(i) {
                    l.push(j);
                }
            }
        }
        let decor: Vec<(Vec<Option<SynColor>>, Vec<bool>)> = if ext_hl.is_empty() {
            Vec::new()
        } else {
            (0..visible.len().max(syntax.len()))
                .map(|i| {
                    let main;
                    let line_bands: &[(i64, LineStyles)] = match bands.get(i) {
                        Some(Some(b)) => b,
                        _ => {
                            main = syntax
                                .get(i)
                                .map(|l| [(super::syntax::MAIN_KEY, l.clone())]);
                            main.as_ref().map_or(&[][..], |m| &m[..])
                        }
                    };
                    let len = line_marks[i]
                        .iter()
                        .filter_map(|&j| ext_hl[j].0[i].iter().map(|r| r.end).max())
                        .max()
                        .unwrap_or(0)
                        .max(syntax.get(i).map_or(0, |l| l.len()));
                    // (Keys of marks and captures never meet: 0 is no tree's.)
                    let mut keys: Vec<(i64, Option<usize>, usize)> = line_bands
                        .iter()
                        .enumerate()
                        .map(|(j, (k, _))| (*k, None, j))
                        .collect();
                    keys.extend(line_marks[i].iter().map(|&j| (ext_hl[j].2, Some(j), 0)));
                    keys.sort_by_key(|(k, _, _)| *k);
                    let mut colors: Vec<Option<SynColor>> = vec![None; len];
                    let mut top = vec![false; len];
                    for (_, mark, band) in keys {
                        let mut put = |k: usize, (a, b): SynColor, is_mark: bool| {
                            colors[k] = Some(
                                colors[k]
                                    .map_or((a, b), |(c0, c1)| (c0.combine_gui(a), c1.combine(b))),
                            );
                            top[k] = is_mark;
                        };
                        match mark {
                            Some(j) => {
                                let (ranges, Style::Dual(a, b), _) = &ext_hl[j] else {
                                    continue;
                                };
                                for k in ranges[i].iter().flat_map(Clone::clone) {
                                    put(k, (*a, *b), true);
                                }
                            }
                            None => {
                                for (k, c) in line_bands[band].1.iter().enumerate() {
                                    if let Some(c) = c {
                                        put(k, *c, false);
                                    }
                                }
                            }
                        }
                    }
                    (colors, top)
                })
                .collect()
        };
        let ext_of = |i: usize| -> Vec<(Range<usize>, Style)> {
            let mut v: Vec<(Range<usize>, Style)> = Vec::new();
            for (ranges, style, _) in line_marks.get(i).into_iter().flatten().map(|&j| &ext_hl[j]) {
                // (The cells where a capture is over the mark are in the colors of the text.)
                let ranges: Vec<Range<usize>> = ranges
                    .get(i)
                    .into_iter()
                    .flatten()
                    .flat_map(|r| {
                        let mut out: Vec<Range<usize>> = Vec::new();
                        for k in r.clone().filter(|&k| decor[i].1[k]) {
                            match out.last_mut() {
                                Some(last) if last.end == k => last.end = k + 1,
                                _ => out.push(k..k + 1),
                            }
                        }
                        out
                    })
                    .collect();
                // Marks over each other combine their groups (`hl_combine_attr` in `decor_redraw_col`): the one of higher priority wins where both set.
                for r in &ranges {
                    let under: Vec<(Range<usize>, Style)> = v
                        .iter()
                        .filter(|(m, _)| m.start < r.end && r.start < m.end)
                        .cloned()
                        .collect();
                    overlay(&mut v, r, *style);
                    for (m, s0) in under {
                        if let (Style::Dual(a0, b0), Style::Dual(a1, b1)) = (s0, *style) {
                            overlay(
                                &mut v,
                                &(m.start.max(r.start)..m.end.min(r.end)),
                                Style::Dual(a0.combine_gui(a1), b0.combine_gui(b1)),
                            );
                        }
                    }
                }
            }
            v
        };
        let ext_lines: Vec<Vec<(Range<usize>, Style)>> = (0..visible.len()).map(ext_of).collect();
        // `decor_attr`: the colors of the marks are those of the text, with the syntax (`hl_combine_attr(syntax_attr, extmark_attr)`), under
        // the line attribute, the matches and the Visual area.
        // The colors of the captures alone: the gaps of a row ('showbreak', 'breakindent') take no mark's color but one with `hl_eol`.
        let syntax_only = syntax.clone();
        let syntax: Rc<Vec<LineStyles>> = if decor.is_empty() {
            syntax
        } else {
            Rc::new(decor.into_iter().map(|(c, _)| c.into()).collect())
        };
        let compl_ins = self
            .ins_compl_col_range()
            .filter(|(line, _, _)| active && *line < text.line_count())
            .map(|(line, r, g)| {
                let base = text.line_to_offset(line);
                (
                    search::visible_ranges(
                        &text,
                        std::iter::once(base + r.start..base + r.end),
                        visible.clone(),
                    ),
                    self.both_planes(|e| self.hl_groups.style(g, e).unwrap_or_default()),
                )
            });
        let matches: Vec<Vec<(Range<usize>, Style)>> = (0..visible.len())
            .map(|i| {
                let mut v: Vec<(Range<usize>, Style)> = Vec::new();
                // (A match over the range of a mark combines with it in `over_syntax`: `hl_combine_attr(decor_attr, search_attr)`.)
                let over_ext = |v: &mut Vec<(Range<usize>, Style)>,
                                r: &Range<usize>,
                                style: Style| overlay(v, r, style);
                for (ranges, style, _) in win_matches.iter().filter(|m| !m.2) {
                    ranges
                        .get(i)
                        .into_iter()
                        .flatten()
                        .for_each(|r| over_ext(&mut v, r, *style));
                }
                if in_range(i) {
                    all.get(i)
                        .into_iter()
                        .flatten()
                        .for_each(|r| over_ext(&mut v, r, Style::Match));
                }
                for (over, style) in [(&cursearch, Style::CurSearch), (&cur, Style::IncSearch)] {
                    over.get(i)
                        .into_iter()
                        .flatten()
                        .for_each(|r| over_ext(&mut v, r, style));
                }
                for (ranges, style, _) in win_matches.iter().filter(|m| m.2) {
                    ranges
                        .get(i)
                        .into_iter()
                        .flatten()
                        .for_each(|r| over_ext(&mut v, r, *style));
                }
                subst
                    .get(i)
                    .into_iter()
                    .flatten()
                    .for_each(|r| over_ext(&mut v, r, Style::Substitute));
                // The text the completion inserted (`ins_compl_col_range_attr`).
                if let Some((ranges, style)) = &compl_ins {
                    ranges
                        .get(i)
                        .into_iter()
                        .flatten()
                        .for_each(|r| over_ext(&mut v, r, *style));
                }
                v.sort_by_key(|(r, _)| r.start);
                v
            })
            .collect();
        // The lines whose rows come from the flow of hidden text.
        let conc_drawn: std::cell::RefCell<Vec<usize>> = std::cell::RefCell::new(Vec::new());
        let mut rows: Vec<Vec<Span>> = Vec::new();
        // What each row shows, for the scroll the terminal is told and the rows drawn again as they were (`redraw.rs`).
        let mut keys: Vec<Option<RowKey>> = Vec::new();
        let mut text_rows: Vec<Option<TextRow>> = Vec::new();
        let mut gutter_spans: Vec<usize> = Vec::new();
        let geometry = (text_w, self.win.rows, gutter, wrap, self.win.left);
        let text_sig = TextSig {
            ts: self.buf.opts.tabstop,
            vts: vts.to_vec(),
            cpo_n: self.buf.opts.cpoptions.contains('n'),
            sbr: self.sbr_text(),
            lbr: self
                .win
                .opts
                .linebreak
                .then(|| self.buf.opts.breakat.clone()),
            bri: self
                .win
                .opts
                .breakindent
                .then(|| self.win.opts.breakindentopt.clone()),
        };
        // The text of a row is drawn again only with `'list'` off (its end depends on the row being the last one).
        let old_drawn = self.win.drawn.take();
        let index_for_scroll = old_drawn
            .as_ref()
            .and_then(|d| d.index(geometry, self.buf.id, &text, &self.buf.redraw_log));
        let old = old_drawn
            .as_ref()
            .zip(index_for_scroll.as_ref())
            .filter(|(d, _)| d.text_sig == text_sig && !self.win.opts.list);
        let mut cursor = (0, 0);
        let mut cursor_rows = 0..0;
        let mut n = self.win.top;
        let mut last_fill_done = false;
        // The first row of the last line when it does not fit (not the top line, which is shown as far as it goes): 'display' says what is
        // drawn for it.
        let mut cut: Option<usize> = None;
        let mut conc_cursor: Option<(usize, usize)> = None;
        let (mut stuck_at, mut stuck_top, mut stuck_line, mut stuck_wide): (
            Option<usize>,
            bool,
            usize,
            bool,
        ) = (None, false, 0, false);
        while rows.len() < self.win.rows {
            if n >= text.line_count() {
                // The virtual lines under the last line (`win_get_fill` of the line after it).
                if n == text.line_count() && !last_fill_done {
                    last_fill_done = true;
                    let fill = self.virt_fill(n);
                    let dfill = self.diff_check_fill(n as i64 + 1) as usize;
                    // (A window scrolled to the filler lines of the last line shows `w_topfill` of them.)
                    let total = fill.len() + dfill;
                    let shown = if n == self.win.top {
                        (self.win.topfill.max(0) as usize).min(total)
                    } else {
                        total
                    };
                    for r in 0..shown {
                        if rows.len() >= self.win.rows {
                            break;
                        }
                        let Some(row) = self.filler_row(w, n, &filler, r, &fill, shown, ded, tabs)
                        else {
                            return Pane {
                                rows: Vec::new(),
                                cursor: (0, 0),
                                cursor_rows: 0..0,
                                gutter: 0,
                                scroll: None,
                                gutter_spans: Vec::new(),
                            };
                        };
                        rows.push(row);
                        keys.push(None);
                        text_rows.push(None);
                        gutter_spans.push(0);
                    }
                    continue;
                }
                // `win_draw_end` without the margin: the char at column 0, before the fold, sign and number columns.
                // The whole row has the highlight of the `~`, as the cells after it are cleared with it.
                let eob = self.fillchar("eob", FILL_EOB).to_string();
                let pad = w.saturating_sub(str_width(&eob));
                rows.push(vec![Span {
                    style: Style::EndOfBuffer,
                    text: format!("{eob}{}", " ".repeat(pad)),
                }]);
                keys.push(None);
                text_rows.push(None);
                gutter_spans.push(0);
                continue;
            }
            // A line a mark conceals is not drawn (`win_update`).
            if self.decor_conceal_line(n, false) {
                n += 1;
                continue;
            }
            // The virtual lines above the line, over the rows of its text. The top line shows `w_topfill` of them (`filler_row`).
            {
                let fill = self.virt_fill(n);
                // The filler lines of diff mode come below the virtual lines (`filler_lines` of `win_line`).
                let dfill = self.diff_check_fill(n as i64 + 1) as usize;
                let total = fill.len() + dfill;
                let shown = if n == self.win.top {
                    (self.win.topfill.max(0) as usize).min(total)
                } else {
                    total
                };
                for r in 0..shown {
                    if rows.len() >= self.win.rows {
                        break;
                    }
                    let Some(row) = self.filler_row(w, n, &filler, r, &fill, shown, ded, tabs)
                    else {
                        return Pane {
                            rows: Vec::new(),
                            cursor: (0, 0),
                            cursor_rows: 0..0,
                            gutter: 0,
                            scroll: None,
                            gutter_spans: Vec::new(),
                        };
                    };
                    rows.push(row);
                    keys.push(None);
                    text_rows.push(None);
                    gutter_spans.push(0);
                }
                if rows.len() >= self.win.rows {
                    break;
                }
            }
            // A closed fold is one row: its number, its text and the fill (`fold_line`).
            let (closed, info_here) = self.fold_and_info(n as i64 + 1);
            if let Some((first, last)) = closed {
                // The info is of the first line of the fold, which is this one unless the fold starts above.
                let info = if first == n as i64 + 1 {
                    info_here
                } else {
                    self.fold_info(first)
                };
                let text = self.get_foldtext(first, last, info.level);
                let mut spans = Vec::new();
                let cursor_in = (first - 1..last).contains(&(self.win.line as i64));
                if fdc > 0 && !stc {
                    spans.push(Span {
                        style: self.fold_column_style(cursor_in),
                        text: self.fold_column_text(first, fdc),
                    });
                }
                if stc {
                    match self.stc_spans(first, 0, gutter, fdc) {
                        Some((cols, _)) => spans.extend(cols),
                        None => {
                            return Pane {
                                rows: Vec::new(),
                                cursor: (0, 0),
                                cursor_rows: 0..0,
                                gutter: 0,
                                scroll: None,
                                gutter_spans: Vec::new(),
                            };
                        }
                    }
                } else {
                    let rs = self.row_signs(first as usize - 1);
                    if sc > 0 {
                        spans.extend(self.sign_col_spans(rs.as_ref(), true, cursor_in));
                    }
                    if num_w > 0 {
                        if let Some(sp) = self.sign_in_number(
                            rs.as_ref(),
                            num_w,
                            cursor_in && self.win.opts.cul_number(),
                        ) {
                            spans.push(sp);
                        } else {
                            let style = self
                                .number_style(cursor_in && self.win.opts.cul_number(), rs.as_ref());
                            let shown = first as usize - 1;
                            spans.push(Span {
                                style,
                                text: self.number_text(shown, nu, rnu, num_w - 1),
                            });
                        }
                    }
                }
                // The chunks of a 'foldtext' List are drawn over `Folded` (`kHlModeCombine`); a Tab is padded from the start of the text.
                let env = self.buf.opts.env();
                let folded = self.hl_groups.style("Folded", env).unwrap_or_default();
                let tabs = self.buf.opts.tabs();
                let mut parts = if text.chunks.is_empty() {
                    vec![(text.text, Style::Folded)]
                } else {
                    text.chunks
                        .into_iter()
                        .map(|(t, s)| (t, Style::Syntax(folded.combine(s))))
                        .collect()
                };
                let mut used = 0;
                // A wide char that does not fit the last cell is a `>` (`MB_FILLER_CHAR`) there.
                let mut edge = false;
                'fit: for (chunk, _) in &mut parts {
                    let mut shown = String::new();
                    for g in graphemes::iter(chunk) {
                        let c = g.chars().next();
                        let cw = if c == Some('\t') {
                            tabs.pad(used).min(text_w - used)
                        } else {
                            c.map_or(0, |c| cell_width(c, 1))
                        };
                        if used + cw > text_w {
                            edge |= cw == 2 && used + 1 == text_w;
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
                let parts_n = parts.len();
                for (shown, style) in parts {
                    spans.push(Span { style, text: shown });
                }
                if edge {
                    spans.push(Span {
                        style: Style::NonTextEdge,
                        text: ">".into(),
                    });
                    used += 1;
                }
                spans.push(Span {
                    style: Style::Folded,
                    text: self
                        .fillchar("fold", FILL_FOLD)
                        .to_string()
                        .repeat(text_w - used),
                });
                if let Some(c) = &colcols {
                    let g = spans.len() - parts_n - usize::from(edge) - 1;
                    let text = restyle_cells(
                        &spans[g..],
                        if wrap { 0 } else { self.win.left },
                        |x, st| c.under_mc(st, x),
                    );
                    spans.truncate(g);
                    spans.extend(text);
                }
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
            let skip = if n == self.win.top {
                self.skip_rows()
            } else {
                0
            };
            let want = self.win.rows - rows.len();
            let sel = if active || self.visual_other.is_some() {
                self.selection(n)
            } else {
                0..0
            };
            // The match `:s///c` asks about is the area (`highlight_match`).
            let confirm = matches!(self.mode, Mode::Confirm);
            // (0.13, 9.2.1114: the cell of the cursor is in the area too, there is no `noinvcur`.)
            let visual = matches!(self.mode, Mode::Visual(_));
            // In 'virtualedit' the end of a charwise area on its last line can be past the end of the line (`tocol != MAXCOL`): the
            // cell of the line break is in it too.
            let eol_ve = (active || self.visual_other.is_some())
                && matches!(self.mode, Mode::Visual(VKind::Char))
                && self.virtual_active()
                && n == self
                    .anchor
                    .0
                    .max(self.visual_other.map_or(self.win.line, |v| v.0));
            let cursor_cell =
                (active && visual && n == self.win.line).then(|| self.cursor_vcols().2);
            let matches = matches.get(n - self.win.top).map_or(&[][..], Vec::as_slice);
            let ext_here = ext_lines
                .get(n - self.win.top)
                .map_or(&[][..], Vec::as_slice);
            let styles_rc = syntax.get(n - self.win.top);
            let syntax = styles_rc.map_or(&[][..], |s| &s[..]);
            let syntax_only = syntax_only
                .get(n - self.win.top)
                .map_or(&[][..], |s| &s[..]);
            let cells = block
                .as_ref()
                .filter(|(lines, _)| lines.contains(&n))
                .map(|(_, c)| c.clone());
            // Diff mode: the `diff_hlf` of each byte of the line, and whether it is the cursor line of a window that shows it.
            // (By cluster column, as `style_at`, the end of the line last.)
            let dhl = diff_colors.as_ref().and_then(|_| {
                let line = self.buf.doc.text().line(n);
                let bytes = self.diff_line_hl(n as i64 + 1, &line)?;
                let mut at = 0;
                let mut v: Vec<u8> = graphemes::iter(&line)
                    .map(|g| (bytes[at], at += g.len()).0)
                    .collect();
                v.push(bytes[line.len()]);
                Some(v)
            });
            // The virtual columns the cursor line has 'cursorline' in (`cul_screenline`: the cells of `margin_columns_win`).
            let cul_vc = self.cul_vcols(wrap);
            let on_cul = n == self.win.line;
            let dcul_x = move |x: usize| {
                on_cul && (cul_vc.1 == usize::MAX || (x >= cul_vc.0 && x < cul_vc.1))
            };
            let rs = self.row_signs(n);
            let mut line_style = rs
                .as_ref()
                .filter(|r| r.line_hl != 0)
                .and_then(|r| self.group_hl_both(r.line_hl));
            // Highlight the current line in the quickfix window.
            let qfl = self.buf.opts.bt_quickfix() && self.qf_current_entry(self.win.id) == n + 1;
            if qfl {
                line_style = self.group_hl_both(self.hl_groups.name2id_pub("QuickFixLine"));
            }
            // `apply_cursorline_highlight` comes before them: a `CursorLine` with a foreground is the line attribute, which the `linehl` of
            // a sign and `QuickFixLine` replace. With `screenline` it is applied again for each cell of the screen row of the cursor:
            // `QuickFixLine` over it (outside Insert mode), or it alone instead of a `linehl`.
            let mut cul_line_style = None;
            let mut drop_cul = false;
            if on_cul
                && line_style.is_some()
                && self.win.opts.cul_text()
                && !(active && matches!(self.mode, Mode::Visual(_)))
            {
                let cul = self
                    .group_hl_both(self.hl_groups.name2id_pub("CursorLine"))
                    .unwrap_or_default();
                if cul.0.fg.is_some() || cul.1.fg.is_some() {
                    drop_cul = true;
                    if cul_vc.1 != usize::MAX {
                        cul_line_style = Some(match line_style {
                            Some((ls, lh)) if qfl && !matches!(self.mode, Mode::Insert) => {
                                (cul.0.combine(ls), cul.1.combine(lh))
                            }
                            _ => cul,
                        });
                    }
                }
            }
            // A `CursorLine` with a foreground and no `linehl` or `QuickFixLine` is the line attribute too. Under a match it goes into the
            // colors of the cell here; `resolve` puts it over the rest of the line (over these colors it changes nothing).
            let high_cul = (on_cul
                && line_style.is_none()
                && self.win.opts.cul_text()
                && !(active && matches!(self.mode, Mode::Visual(_))))
            .then(|| {
                self.group_hl_both(self.hl_groups.name2id_pub("CursorLine"))
                    .unwrap_or_default()
            })
            .filter(|c| c.0.fg.is_some() || c.1.fg.is_some());
            // The line attribute of the cell in the virtual column `x`.
            let line_at = move |x: usize| {
                cul_line_style
                    .filter(|_| dcul_x(x))
                    .or(line_style)
                    .or(high_cul.filter(|_| dcul_x(x)))
                    .map(|line| LineAttr {
                        line,
                        search: searches.0,
                        cur_search: searches.1,
                    })
            };
            let char_ve_line = (matches!(self.mode, Mode::Visual(VKind::Char))
                && self.win.coladd > 0)
                .then_some(self.win.line);
            // The cell past the end of the line is in the area too where the vcols of the area start and of the line end meet once the cells
            // extmark-conceal hides are left out (0.13: `fromcol` is `GETVCOL_DISP`, `wlv.vcol` does not count them); a block only on the
            // lines of its corners (`Visual.start.lnum`, the cursor line).
            let eol_disp = visual
                && match &cells {
                    Some(c) => {
                        (n == self.anchor.0
                            || n == self.visual_other.map_or(self.win.line, |v| v.0))
                            && c.start < c.end
                            && self.vcol2disp_vcol(n, c.start) == self.linetabsize_disp(n)
                    }
                    None => {
                        let len = self.line_chars(n);
                        !sel.is_empty()
                            && sel.start < len
                            && (sel.end > len || n < self.anchor.0.max(self.win.line))
                            && self.area_starts_at_disp_eol(n, sel.start)
                    }
                };
            let style_at0 = |i: usize, x0: usize, x1: usize| {
                // `MATCH_END`: asks whether a window match ends at the cluster `i` (answer `NonTextEdge`, which no text has), for the blanks
                // 'linebreak' adds after it (`on_last_col`).
                if (x0, x1) == DECOR_ONLY {
                    let at = |v: &[(Range<usize>, Style)]| {
                        v.get(v.partition_point(|(r, _)| r.end <= i))
                            .filter(|(r, _)| r.start <= i)
                            .cloned()
                    };
                    return if at(matches).is_none() && at(ext_here).is_some() {
                        Style::NonTextEdge
                    } else {
                        Style::Plain
                    };
                }
                if (x0, x1) == MATCH_END {
                    return if matches
                        .get(matches.partition_point(|(r, _)| r.end <= i))
                        .is_some_and(|(r, _)| r.start <= i && r.end == i + 1)
                    {
                        Style::NonTextEdge
                    } else {
                        Style::Plain
                    };
                }
                // A charwise area whose cursor is in virtual space inside a Tab stops at the cell the cursor is on.
                let char_end = char_ve_line != Some(n)
                    || x0 == usize::MAX
                    || x0 <= cursor_cell.unwrap_or(usize::MAX);
                // The cell past the end of the line (a query with no cell, `usize::MAX`) is in the area only where the area starts
                // ("Invert at least one char" of `win_line`: `wlv.vcol == wlv.fromcol`).
                let eol_ok = x0 != usize::MAX || !visual || sel.start == i || eol_ve;
                let eol_disp = x0 == usize::MAX && eol_disp;
                if eol_disp
                    || (char_end
                        && eol_ok
                        && (sel.contains(&i)
                            || cells.as_ref().is_some_and(|c| x0 < c.end && x1 > c.start)))
                {
                    // The colors of a window match under the area are in its cells too (`hl_combine_attr(search_attr, area_attr)`).
                    area_over(
                        confirm,
                        syntax.get(i).copied().flatten(),
                        matches
                            .get(matches.partition_point(|(r, _)| r.end <= i))
                            .filter(|(r, _)| r.start <= i)
                            .map(|(_, s)| *s),
                        line_at(x0),
                    )
                } else if let Some((_, s)) = matches
                    .get(matches.partition_point(|(r, _)| r.end <= i))
                    .filter(|(r, _)| r.start <= i)
                {
                    // `hl_combine_attr(char_attr_base, hl_combine_attr(line_attr, search_attr))`: the line attribute over the colors of the
                    // text, the match over it.
                    over_syntax(
                        under_line(
                            syntax.get(i).copied().flatten(),
                            line_at(x0).map(|l| l.line),
                        ),
                        *s,
                    )
                } else {
                    syntax
                        .get(i)
                        .copied()
                        .flatten()
                        .map_or(Style::Plain, |(a, b)| Style::Code(a, b))
                }
            };
            let style_at1 = |i: usize, x0: usize, x1: usize| {
                let st = style_at0(i, x0, x1);
                match (&dhl, &diff_colors) {
                    _ if (x0, x1) == DIFF_LINE => {
                        let in_match = matches
                            .get(matches.partition_point(|(r, _)| r.end <= i))
                            .is_some_and(|(r, _)| r.start <= i);
                        if dhl.is_some() && !in_match {
                            Style::NonTextEdge
                        } else {
                            Style::Plain
                        }
                    }
                    (Some(d), Some(c)) if (x0, x1) != DECOR_ONLY && (x0, x1) != MATCH_END => {
                        c.over(st, d[i.min(d.len() - 1)], dcul_x(x0))
                    }
                    _ => st,
                }
            };
            let style_at = style_at1;
            // 'colorcolumn' and 'cursorcolumn' under the colors of a cell of cluster `i` (`usize::MAX` for none) out of a match and of the
            // Visual area (`search_attr == 0`, `area_attr == 0`, `!lnum_in_visual_area`); `x` is the column of the cell (`vcol_hlc`).
            let cc_at = |i: usize, x: usize, st: Style| match &colcols {
                Some(c) if !visual_lines.contains(&n) => {
                    let in_match = matches
                        .get(matches.partition_point(|(r, _)| r.end <= i))
                        .is_some_and(|(r, _)| r.start <= i);
                    if in_match {
                        st
                    } else {
                        c.under(st, x, dcul_x(x))
                    }
                }
                _ => st,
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
                        None => {
                            return Pane {
                                rows: Vec::new(),
                                cursor: (0, 0),
                                cursor_rows: 0..0,
                                gutter: 0,
                                scroll: None,
                                gutter_spans: Vec::new(),
                            };
                        }
                    }
                }
            }
            let lcs_parsed = self.win.opts.list.then(|| {
                super::options::parse_listchars(&self.buf.opts.listchars).unwrap_or_default()
            });
            let mut cut_here = false;
            // The virtual text of the marks of this line (`draw_virt_text`), and where the text of the last row ended (`eol_col`).
            let mut vt_items = self.virt_text_items(n);
            let blend_ui = vt_items
                .iter()
                .any(super::virttext::VtItem::blends)
                .then(|| {
                    let env = self.buf.opts.env();
                    (
                        hl::Ui::new(&self.hl_groups, env),
                        hl::Ui::new(
                            &self.hl_groups,
                            hl::Env {
                                gui: !env.gui,
                                ..env
                            },
                        ),
                        env.gui,
                    )
                });
            let mut vt_eol: Option<usize> = None;
            // The inline virtual text of the line takes cells of the text: `cells` knows how many, and they are painted over blanks.
            let inl_line = self.inline_of(n);
            let inl_items = if inl_line.is_empty() {
                Vec::new()
            } else {
                self.inline_items(n)
            };
            let inl_starts = if inl_items.is_empty() {
                Vec::new()
            } else {
                // (Under 'wrap' the columns are displayed ones: extmark-conceal hides cells before the text.)
                let conc = if wrap {
                    self.extconceal_spans(n)
                } else {
                    Vec::new()
                };
                super::virttext::inline_starts(
                    &self.buf.doc.text().line(n),
                    &inl_items,
                    graphemes::Tabs {
                        inl: &inl_line,
                        conc: &conc,
                        ..tabs
                    },
                    ww,
                )
            };
            // The cells of 'showbreak' and 'breakindent' a row after the first starts with.
            let mut line_head = 0;
            self.with_rows(n, |s, r| {
                let tabs = graphemes::Tabs {
                    inl: &inl_line,
                    ..tabs
                };
                // 'breakindent' depends on the line.
                let ww = ww.resolve(s, tabs);
                line_head = ww.head();
                r.ensure(s, skip + want - 1);
                // A 'showbreak' as wide as the text of a row leaves no cell for it: `win_line` draws the first row, one row of 'showbreak' and then
                // `@` in every row left of the window (the line "is too long for the window", `win_draw_end`).
                // No cell for the text: a line that is not empty goes on after its first row with nothing drawn, and `win_line` draws `@`
                // rows to the end of the window ("the window is too narrow", `wlv.col <= leftcols_width`).
                if wrap && self.no_text_room() && !s.is_empty() && stuck_at.is_none() {
                    stuck_at = Some(rows.len() + 1);
                    stuck_top = n == self.win.top;
                    stuck_line = n;
                }
                if wrap
                    && ww.head() > 0
                    && ww.head() >= ww.rest
                    && r.len() > skip.max(1) + usize::from(skip == 0)
                    && stuck_at.is_none()
                {
                    stuck_at = Some(rows.len() + if skip == 0 { 2 } else { 1 });
                    stuck_top = n == self.win.top;
                    stuck_line = n;
                }
                // A wide char that does not fit the cell a row has (after 'showbreak', or in a window one cell wide) is never placed: every row
                // from where it would go is the 'showbreak' and the `>` it leaves (`win_line` goes to the next row with the same char). A first
                // row of one cell holds none either.
                if wrap
                    && stuck_at.is_none()
                    && ww.rest > ww.head()
                    && ww.rest - ww.head() < 2
                    && ww.bri_cells == 0
                    && let Some(c) = graphemes::cells(s, 0, 0, tabs, ww, usize::MAX).find(|c| {
                        !s[c.a..].starts_with(|ch: char| ch.is_ascii())
                            && graphemes::width(&s[c.a..c.e], tabs.ts) >= 2
                            && (c.vcol >= ww.first || c.filler > 0 || ww.first < 2)
                    })
                {
                    // (The `>` of a wide char at the end of a row is in that row: the rows after it are the ones that repeat.)
                    stuck_at = Some(
                        rows.len()
                            + (ww.row_of(c.vcol) + usize::from(c.filler > 0)).saturating_sub(skip),
                    );
                    (stuck_top, stuck_line, stuck_wide) = (n == self.win.top, n, true);
                }
                if n == self.win.line {
                    let x = if wrap {
                        cx.min(ww.row_width(kc) - 1)
                    } else {
                        cx.saturating_sub(self.win.left)
                    };
                    cursor = (
                        if under(kc) {
                            if stc { 0 } else { gutter - num_w }
                        } else {
                            gutter
                        } + x,
                        (rows.len() + kc.saturating_sub(skip)).min(self.win.rows - 1),
                    );
                }
                let conc_line = conc
                    .get(n.wrapping_sub(visible.start))
                    .filter(|_| self.conceal_line_on(n, active))
                    .map(Vec::as_slice);
                // 'linebreak' Tabs in a narrow window with 'showbreak': the rows are the ones `win_line` draws (see `drawflow.rs`).
                let emu = (wrap
                    && skip == 0
                    && ww.first == ww.rest
                    && ww.bri_cells == 0
                    && !self.win.opts.list
                    && sel.start >= sel.end
                    && cells.is_none()
                    && drawflow::wanted(s, ww.rest, ww.sbr, ww.lbr))
                .then(|| drawflow::flow_rows(s, ww.rest, &sbr_shown, tabs, ww.lbr, want + 1));
                // 'linebreak' sizes a Tab by `charsize_regular`, which `win_line` does not draw when that goes past the end of the row (`c0 == c` is
                // false for a Tab): where the emitter has other rows than the sizes, it is the emitter. (shortcut: a line like that loses the
                // colors of syntax, matches and the area, as in `drawflow::wanted`; upgrade when a corpus needs them.)
                let emu = emu.or_else(|| {
                    if !(wrap
                        && skip == 0
                        && ww.first == ww.rest
                        && ww.bri_cells == 0
                        && ww.lbr != 0
                        && tabs.inl.is_empty()
                        && !self.win.opts.list
                        && sel.start >= sel.end
                        && cells.is_none()
                        && s.contains('\t'))
                        || s.bytes().any(|b| b < 32 && b != b'\t' || b == 127)
                    {
                        return None;
                    }
                    let flow = drawflow::flow_rows(s, ww.rest, &sbr_shown, tabs, ww.lbr, want + 1);
                    r.ensure(s, want);
                    (flow.len().min(want + 1) != r.len().min(want + 1)).then_some(flow)
                });
                // Hidden text ('conceallevel'): the rows are the ones `win_line` draws with its `boguscols` (see `conceal.rs`).
                // (A line extmark-conceal reflows is drawn by displayed vcols.)
                let want_vcol = if n == self.win.line {
                    self.cursor_disp_vcol(self.cursor_vcols())
                } else {
                    usize::MAX
                };
                let ext = self.extconceal_spans(n);
                // The clusters where a mark's own replacement is drawn reflowed, with the mark's highlight (`extconceal_attr`): it wins over a match
                // that conceals there too.
                let ext_hl: Vec<(usize, usize)> = {
                    let (mut v, mut i, mut b) = (Vec::new(), 0, 0);
                    for sp in ext.iter().filter(|e| e.hl != 0) {
                        while b < sp.start && b < s.len() {
                            (i, b) = (i + 1, graphemes::next(s, b));
                        }
                        if b == sp.start {
                            v.push((i, sp.hl));
                        }
                    }
                    v
                };
                let cflow = conc_line
                    .filter(|c| {
                        !c.is_empty() && skip == 0 && if wrap { ww.first == ww.rest } else { true }
                    })
                    .map(|segs| {
                        let params = conceal::FlowParams {
                            list_tab: self.win.opts.list,
                            nowrap_lbr: !wrap && self.win.opts.linebreak,
                            w: if wrap { ww.rest } else { text_w },
                            wrap,
                            sbr: if wrap { &sbr_shown } else { "" },
                            bri: if wrap {
                                (ww.bri_cells, ww.bri.is_some_and(|b| b.sbr))
                            } else {
                                (0, false)
                            },
                            tabs,
                            lbr: if wrap { ww.lbr } else { 0 },
                            leftcol: if wrap { 0 } else { self.win.left },
                            eol: lcs_parsed.as_ref().is_some_and(|l| l.eol.is_some()),
                            want_vcol,
                            max_rows: want + 1,
                            ext: &ext,
                            ww,
                        };
                        conceal::conceal_flow(
                            s,
                            &params,
                            &ConcealRow {
                                segs,
                                first: 0,
                                level: conceal_level,
                                lcs: conceal_lcs,
                            },
                        )
                    });
                if cflow.is_some() || conc_line.is_some_and(|c| !c.is_empty()) {
                    conc_drawn.borrow_mut().push(n);
                }
                let nrows = cflow
                    .as_ref()
                    .map(|f| f.rows.len())
                    .or_else(|| emu.as_ref().map(Vec::len))
                    .unwrap_or(r.len());
                if let (Some(f), true) = (&cflow, n == self.win.line)
                    && let Some((wr, wc)) = f.cursor
                {
                    cursor = (
                        gutter + wc.min(w.saturating_sub(gutter + 1)),
                        (rows.len() + wr).min(self.win.rows - 1),
                    );
                    // `win_line` sets `w_wcol` and `w_wrow` of a concealed cursor line as it draws it.
                    conc_cursor = Some(cursor);
                }
                for k in skip..(skip + want).min(nrows) {
                    let (start, seg) = r.row(s, k.min(r.len().saturating_sub(1)));
                    let lctx_flow = lcs_parsed.as_ref().map(|l| ListCtx::new(l, s, 0, !wrap));
                    // The decoration and the syntax color active at a break reach into the cells of 'breakindent' and 'showbreak' (`gap_decor_attr`): the
                    // colors of those cells; `forced` is the cluster before the break when the flow of hidden text knows it.
                    let gap_at = |k: usize, forced: Option<usize>| -> (Style, Style) {
                        let gap = {
                            let kb = k.min(r.len().saturating_sub(1));
                            let first = r.row(s, kb).0;
                            // (A row that starts inside the inline text before a char has the char before it as its last one: the mark is not
                            // looked at until the char itself is.)
                            let in_left_text = r.row_vcol(kb) < ww.row_start(kb)
                                && cluster_at(s, first).is_some_and(|c| {
                                    (ww.row_start(kb) - r.row_vcol(kb))
                                        .checked_sub(
                                            ww.head()
                                                * kb.saturating_sub(ww.row_of(r.row_vcol(kb)))
                                                    .saturating_sub(1),
                                        )
                                        .is_some_and(|gap| {
                                            gap <= {
                                                let (l, r) = tabs.virt_at(c.start);
                                                l + r
                                            }
                                        })
                                });
                            let prev = forced.unwrap_or(
                                if r.row_vcol(kb) < ww.row_start(kb) && !in_left_text {
                                    first
                                } else {
                                    first.saturating_sub(1)
                                },
                            );
                            let li = n.wrapping_sub(visible.start);
                            // A gap shows no buffer text: only a mark with `hl_eol` colors it (`gap_attr_save`).
                            // shortcut: the combined color of the marks over the char is used when one of them has `hl_eol`, upgrade when a case mixes them.
                            let eol_mark = self.buf.extmarks.iter().any(|m| {
                                m.hl_eol
                                    && m.hl != 0
                                    && !m.invalid
                                    && m.end.is_some_and(|e| {
                                        (m.row, m.col) <= (n, prev) && (n, prev) < e
                                    })
                            });
                            let ext = ext_lines
                                .get(li)
                                .and_then(|v| v.iter().find(|(rg, _)| rg.contains(&prev)))
                                .map(|(_, st)| *st)
                                .filter(|_| eol_mark);
                            let syn = if eol_mark {
                                syntax.get(prev)
                            } else {
                                syntax_only.get(prev)
                            }
                            .copied()
                            .flatten();
                            // A hidden char before the break leaves its conceal color (the capture's group, or `Conceal`) in `decor_attr`.
                            let conc_prev = conc_line
                                .and_then(|segs| {
                                    segs.iter()
                                        .position(|sg| {
                                            sg.range.contains(&prev)
                                                && sg.hl & conceal::TS_GROUP != 0
                                        })
                                        .map(|mut j| {
                                            while segs[j].ch.is_none()
                                                && j > 0
                                                && segs[j - 1].range.end >= segs[j].range.start
                                            {
                                                j -= 1;
                                            }
                                            &segs[j]
                                        })
                                })
                                .map(|sg| {
                                    if sg.hl == 0 {
                                        conceal_style
                                    } else if sg.hl & conceal::TS_GROUP != 0 {
                                        self.code_planes(|e| {
                                            self.hl_groups
                                                .style_of_id(sg.hl & !conceal::TS_GROUP, e)
                                        })
                                    } else {
                                        self.id_style(sg.hl)
                                    }
                                });
                            let (ext, syn) = if conc_prev.is_some() {
                                (conc_prev, None)
                            } else {
                                (ext, syn)
                            };
                            let g = match (ext, syn) {
                                (None, None) => Style::Plain,
                                (Some(e), None) => e,
                                (None, Some((a, b))) => Style::Code(a, b),
                                (Some(Style::Dual(a, b)), Some((sa, sb))) => {
                                    Style::Dual(sa.combine_gui(a), sb.combine_gui(b))
                                }
                                (Some(e), Some(_)) => e,
                            };
                            let line_deco = |st: super::highlight::Style| {
                                st.attrs.has(super::highlight::Attrs::UNDERLINE)
                                    || st.attrs.has(super::highlight::Attrs::UNDERCURL)
                                    || st.attrs.has(super::highlight::Attrs::STRIKETHROUGH)
                            };
                            match g {
                                Style::Dual(a, b) if line_deco(a) || line_deco(b) => Style::Plain,
                                Style::Code(a, b) if line_deco(a) || line_deco(b) => Style::Plain,
                                g => g,
                            }
                        };
                        let sbr_style = match (
                            gap,
                            self.both_planes(|e| {
                                self.hl_groups.style("NonText", e).unwrap_or_default()
                            }),
                        ) {
                            (Style::Plain, _) => Style::NonText,
                            (Style::Dual(a, b), Style::Dual(na, nb)) => {
                                Style::Dual(a.combine_gui(na), b.combine_gui(nb))
                            }
                            (Style::Code(a, b), Style::Dual(na, nb)) => {
                                Style::Dual(a.combine_gui(na), b.combine_gui(nb))
                            }
                            _ => Style::NonText,
                        };
                        (gap, sbr_style)
                    };
                    let eol_hidden = || self.decor_conceals_eol(n);
                    let flow_row = cflow.as_ref().map(|f| {
                        conc_row_spans(
                            &f.rows[k],
                            (wrap && k > 0 && ww.head() > 0)
                                .then(|| {
                                    f.breaks
                                        .get(k - 1)
                                        .map(|&b| gap_at(k, Some(b.saturating_sub(1))))
                                })
                                .flatten(),
                            s,
                            &style_at,
                            &cc_at,
                            if wrap { k * ww.rest } else { self.win.left },
                            lctx_flow.as_ref(),
                            tabs,
                            self.win.opts.rightleft,
                            (k + 1 == f.rows.len()).then(|| {
                                (
                                    graphemes::count(s),
                                    if wrap { ww.rest } else { text_w },
                                    &eol_hidden as &dyn Fn() -> bool,
                                )
                            }),
                            &|i| {
                                ext_hl
                                    .iter()
                                    .find(|e| e.0 == i)
                                    .map(|e| e.1)
                                    .or_else(|| {
                                        conc_line.and_then(|segs| {
                                            segs.iter().find(|s| s.range.contains(&i)).map(|s| s.hl)
                                        })
                                    })
                                    .filter(|h| *h != 0)
                                    .map_or(conceal_style, |h| {
                                        if h & conceal::TS_GROUP != 0 {
                                            self.code_planes(|e| {
                                                self.hl_groups
                                                    .style_of_id(h & !conceal::TS_GROUP, e)
                                            })
                                        } else {
                                            self.id_style(h)
                                        }
                                    })
                            },
                        )
                    });
                    let emu_row = flow_row.or_else(|| {
                        emu.as_ref().map(|e| {
                            let t = &e[k];
                            let (head, body) = if k > 0
                                && !sbr_shown.is_empty()
                                && t.starts_with(sbr_shown.as_str())
                            {
                                t.split_at(sbr_shown.len())
                            } else {
                                ("", t.as_str())
                            };
                            let mut spans = Vec::new();
                            if !head.is_empty() {
                                spans.push(Span {
                                    style: Style::NonText,
                                    text: head.to_string(),
                                });
                            }
                            for (n, part) in body.split(drawflow::FILLER).enumerate() {
                                if n > 0 {
                                    spans.push(Span {
                                        style: Style::NonText,
                                        text: ">".into(),
                                    });
                                }
                                if !part.is_empty() {
                                    spans.push(Span {
                                        style: Style::Plain,
                                        text: part.to_string(),
                                    });
                                }
                            }
                            // (The rows are as wide as the window: row `k` starts at its column `k` times that.)
                            if colcols.is_some() {
                                restyle_cells(&spans, k * ww.rest, |x, st| cc_at(usize::MAX, x, st))
                            } else {
                                spans
                            }
                        })
                    });
                    let mut spans = Vec::new();
                    if stc {
                        if let Some(Some(cols)) = stc_cols.get(k - skip) {
                            spans.extend(cols.iter().map(|c| Span {
                                style: c.style,
                                text: c.text.clone(),
                            }));
                        }
                    } else if fdc > 0 {
                        spans.push(Span {
                            style: self.fold_column_style(n == self.win.line),
                            text: self.fold_column_text(n as i64 + 1, fdc),
                        });
                    }
                    if !stc && sc > 0 {
                        spans.extend(self.sign_col_spans(rs.as_ref(), k == 0, n == self.win.line));
                    }
                    if !stc && num_w > 0 && !under(k) {
                        // `use_cursor_line_nr`: the number of the cursor line is `CursorLineNr` with `number` in 'cursorlineopt', on the
                        // rows after the first one drawn only with `line` too.
                        let cul_nr = n == self.win.line
                            && self.win.opts.cul_number()
                            && (k == skip
                                || self.win.opts.culopt() & super::options::CULOPT_LINE != 0);
                        // `draw_lnum_col`: the number is on the first row drawn of the line, and on a scrolled top line only with both 'number' and
                        // 'relativenumber' (its leading blanks are `-` then).
                        if k == skip && (skip == 0 || (nu && rnu)) {
                            if let Some(sp) = self.sign_in_number(rs.as_ref(), num_w, cul_nr) {
                                spans.push(sp);
                            } else {
                                let style = self.number_style(cul_nr, rs.as_ref());
                                let number = self.number_text(n, nu, rnu, num_w - 1);
                                let number = if skip > 0 {
                                    format!(
                                        "{}{}",
                                        "-".repeat(
                                            number.len() - number.trim_start_matches(' ').len()
                                        ),
                                        number.trim_start_matches(' ')
                                    )
                                } else {
                                    number
                                };
                                let number = if self.win.opts.rightleft {
                                    rl_digits(&number)
                                } else {
                                    number
                                };
                                spans.push(Span {
                                    style,
                                    text: number,
                                });
                            }
                        } else {
                            // The blank under the number of a wrapped line has the highlight of the number (`win_line`).
                            let style = self.number_style(cul_nr, rs.as_ref());
                            spans.push(Span {
                                style,
                                text: " ".repeat(num_w),
                            });
                        }
                    }
                    let last = r.done() && k + 1 == r.len();
                    let (lo, wr) = if wrap {
                        (ww.row_start(k), ww)
                    } else {
                        (self.win.left, graphemes::Wrap::NONE)
                    };
                    let gut = spans.len();
                    let lctx = lcs_parsed.as_ref().map(|l| {
                        ListCtx::new(l, s, r.row_byte(k.min(r.len().saturating_sub(1))), !wrap)
                    });
                    let conceal_row = conc_line.filter(|c| !c.is_empty()).map(|segs| ConcealRow {
                        segs,
                        first: start,
                        level: conceal_level,
                        lcs: conceal_lcs,
                    });
                    let by_runs = |i: usize| {
                        let (style, end) =
                            style_run(start + i, &sel, matches, syntax, line_at(lo), confirm);
                        // (A run of a diff line ends where its group changes.)
                        let (style, end) = match (&dhl, &diff_colors) {
                            (Some(d), Some(c)) => {
                                let at = (start + i).min(d.len() - 1);
                                let same =
                                    d[at..].iter().take_while(|&&g| g == d[at]).count().max(1);
                                (
                                    c.over(
                                        style,
                                        d[at],
                                        dcul_x(if wrap {
                                            ww.row_start(k.min(r.len().saturating_sub(1)))
                                        } else {
                                            self.win.left
                                        }),
                                    ),
                                    end.min(at + same),
                                )
                            }
                            _ => (style, end),
                        };
                        (style, end.saturating_sub(start))
                    };
                    // A row of the text that is only the text, the colors and the matches of its line is drawn again as it was.
                    let plain = inl_line.is_empty()
                        && sel.start >= sel.end
                        && cells.is_none()
                        && !self.win.opts.list
                        && emu.is_none()
                        && conceal_row.is_none()
                        && cflow.is_none()
                        && dhl.is_none()
                        && colcols.is_none();
                    let reused = old.as_ref().filter(|_| plain).and_then(|(d, index)| {
                        let t = d.text_rows.get(*index.get(&(n, k as u16))?)?.as_ref()?;
                        (same_styles(t.styles.as_ref(), styles_rc) && t.matches == matches)
                            .then_some(t)
                    });
                    let fresh;
                    let text_spans: &[Span] = match reused {
                        Some(t) => {
                            #[cfg(test)]
                            REUSED.with(|c| c.set(c.get() + 1));
                            &t.spans
                        }
                        None if emu_row.is_some() => emu_row.as_deref().unwrap_or_default(),
                        None => {
                            let body = row_spans(
                                seg,
                                s,
                                r.row_byte(k.min(r.len().saturating_sub(1))),
                                r.row_vcol(k.min(r.len().saturating_sub(1))),
                                |i, x0, x1| style_at(start + i, x0, x1),
                                &|i, x, st| cc_at(start + i, x, st),
                                (cells.is_none() && colcols.is_none())
                                    .then_some(&by_runs as &dyn Fn(usize) -> (Style, usize)),
                                lo,
                                if wrap { ww.row_width(k) } else { text_w },
                                tabs,
                                wr,
                                last,
                                lctx.as_ref(),
                                self.win.opts.rightleft,
                                conceal_row.as_ref(),
                            );
                            // A row after the first starts with the indent of 'breakindent' and the text of 'showbreak' (`NonText`), the
                            // other way round with `sbr` in 'breakindentopt'.
                            fresh = if wrap && k > 0 && ww.head() > 0 {
                                // The decoration and the syntax color still active at the break reach into the cells of 'breakindent' and
                                // 'showbreak' (`gap_decor_attr`: the `decor_attr` of the last char before it, unless it draws a line).
                                let (gap, sbr_style) = gap_at(k, None);
                                let indent = Span {
                                    style: gap,
                                    text: " ".repeat(ww.bri_cells),
                                };
                                let shown = Span {
                                    style: sbr_style,
                                    text: sbr_shown.clone(),
                                };
                                let sbr_first = ww.bri.is_some_and(|b| b.sbr);
                                let mut head: Vec<Span> = if sbr_first {
                                    vec![shown, indent]
                                } else {
                                    vec![indent, shown]
                                };
                                head.retain(|s| !s.text.is_empty());
                                let head = take_cols(&head, 0, ww.row_width(k));
                                // (The cells of the head are columns of the line: 'colorcolumn' and 'cursorcolumn' go there too.)
                                let head = if colcols.is_some() {
                                    restyle_cells(&head, ww.row_start(k), |x, st| {
                                        cc_at(usize::MAX, x, st)
                                    })
                                } else {
                                    head
                                };
                                head.into_iter().chain(body).collect()
                            } else {
                                body
                            };
                            &fresh
                        }
                    };
                    text_rows.push(plain.then(|| TextRow {
                        spans: text_spans.to_vec(),
                        styles: styles_rc.cloned(),
                        matches: matches.to_vec(),
                    }));
                    spans.extend_from_slice(text_spans);
                    if !inl_items.is_empty() {
                        r.ensure(s, k + 1);
                        let kk = k.min(r.len().saturating_sub(1));
                        let gut_cells: usize =
                            spans[..gut].iter().map(|sp| str_width(&sp.text)).sum();
                        let (lo, hi) = if wrap {
                            (
                                ww.row_start(kk),
                                ww.row_start(kk).saturating_add(ww.row_width(kk)),
                            )
                        } else {
                            (self.win.left, self.win.left + w.saturating_sub(gut_cells))
                        };
                        for (it, st) in inl_items.iter().zip(&inl_starts) {
                            // What the char before the text has (`search_attr`, `decor_attr` are not worked out again before the char).
                            let cl = self.line_col(n, it.byte);
                            let prev = cl.checked_sub(1);
                            let base = prev
                                .map_or(Style::Plain, |p| style_at(p, usize::MAX - 1, usize::MAX));
                            let from_match = prev.is_some_and(|p| {
                                win_matches.iter().any(|(rs, _, _)| {
                                    rs.get(n.wrapping_sub(visible.start))
                                        .into_iter()
                                        .flatten()
                                        .any(|r| r.contains(&p))
                                })
                            });
                            // 'nowrap': the inline text at the end of a line that ends left of the window (`eol_v` is where the text ends).
                            let eol_v = if wrap || it.byte < s.len() {
                                None
                            } else {
                                Some(
                                    graphemes::cells(
                                        s,
                                        0,
                                        0,
                                        tabs,
                                        graphemes::Wrap::NONE,
                                        usize::MAX,
                                    )
                                    .last()
                                    .map_or(0, |c| c.end()),
                                )
                            };
                            // The start of `win_line` walks the text up to `w_leftcol`, and the end of the line counts the inline text there (`charsize` of the NUL): when that
                            // is left of the window, the cells still to skip are the ones after the text, so in Normal mode the text is drawn from `e + width` (nothing of it
                            // shows unless it is the rest of the skip); with the Visual area (or 'cursorcolumn', 'colorcolumn', 'virtualedit') `vcol` is set to `w_leftcol`
                            // and the whole text is drawn from the first cell. When the text reaches the window it is cut as usual.
                            let st = match eol_v {
                                Some(e) if lo > 0 && e < lo => {
                                    let t: usize = inl_items
                                        .iter()
                                        .filter(|x| x.byte >= s.len())
                                        .map(|x| x.width())
                                        .sum();
                                    if e + t > lo {
                                        *st
                                    } else if matches!(self.mode, Mode::Visual(_)) {
                                        lo + (*st - e.min(*st))
                                    } else {
                                        *st + t
                                    }
                                }
                                _ => *st,
                            };
                            super::virttext::paint_inline(
                                &mut spans,
                                it,
                                &super::virttext::InlinePaint {
                                    start: st,
                                    lo,
                                    hi,
                                    base: gut_cells,
                                    wrap: if wrap { ww } else { graphemes::Wrap::NONE },
                                    base_style: base,
                                    from_match,
                                },
                            );
                        }
                    }
                    // The end of the line (`win_line` after the text, before the virtual text at its end): 'cursorcolumn' and
                    // 'colorcolumn' up to the rightmost of them, the group of a diff line (and the cursor line) to the end of the window.
                    if last && (colcols.is_some() || dhl.is_some()) {
                        let used: usize = spans.iter().map(|sp| str_width(&sp.text)).sum();
                        let gut_cells: usize =
                            spans[..gut].iter().map(|sp| str_width(&sp.text)).sum();
                        let x0 = if wrap {
                            ww.row_start(k.min(r.len().saturating_sub(1)))
                        } else {
                            self.win.left
                        } + (used - gut_cells);
                        vt_eol = vt_eol.or(Some(used + 1));
                        let cul_row = active
                            && self.win.opts.cul_text()
                            && dcul_x(x0)
                            && !matches!(self.mode, Mode::Visual(_));
                        let diff_g = dhl.as_ref().map(|d| match d[d.len() - 1] as i64 {
                            super::diff::HLF_TXD | super::diff::HLF_TXA => {
                                super::diff::HLF_CHD as u8
                            }
                            g => g as u8,
                        });
                        let to_end = diff_g.is_some() || cul_row;
                        let rightmost = colcols.as_ref().and_then(ColCols::rightmost);
                        for c in 0..w.saturating_sub(used) {
                            let x = x0 + c;
                            if !to_end && rightmost.is_none_or(|m| x > m) {
                                break;
                            }
                            let dcul = dcul_x(x);
                            let grp = colcols.as_ref().and_then(|cc| cc.group(x, dcul));
                            let style = match (&diff_colors, diff_g) {
                                (Some(dc), Some(g)) => dc.fill(g, dcul, grp),
                                _ => grp.map_or(Style::Plain, |(a, b)| Style::Dual(a, b)),
                            };
                            let past_gutter = spans.len() > gut;
                            match spans.last_mut() {
                                Some(l) if l.style == style && past_gutter => l.text.push(' '),
                                _ => spans.push(Span {
                                    style,
                                    text: " ".into(),
                                }),
                            }
                        }
                    }
                    if !vt_items.is_empty() {
                        r.ensure(s, k + 1);
                        let kk = k.min(r.len().saturating_sub(1));
                        let gut_cells: usize =
                            spans[..gut].iter().map(|sp| str_width(&sp.text)).sum();
                        // (The columns of the line itself: the cells of 'showbreak' and 'breakindent' are not in them.)
                        let vcol_of_byte = |b: usize| self.vcols_at((n, self.line_col(n, b))).0;
                        let (row_v, next_v) = (
                            vcol_of_byte(r.row_byte(kk)),
                            (kk + 1 < r.len()).then(|| vcol_of_byte(r.row_byte(kk + 1))),
                        );
                        let head = if wrap && kk > 0 { ww.head() } else { 0 };
                        let left = self.win.left;
                        let cell_of = |b: usize| {
                            let col = self.line_col(n, b);
                            let v = self.vcols_at((n, col)).0;
                            if wrap {
                                // (From the first cell of the row: a Tab cut by the row edge starts on the row before.)
                                (v >= row_v && next_v.is_none_or(|nv| v < nv)).then(|| {
                                    gut_cells
                                        + head
                                        + v.saturating_sub(row_v.max(ww.row_start(kk) + head))
                                })
                            } else {
                                // (An overlay whose char is left of the window starts at the first cell: `decor_init_draw_col` takes the cell the drawing is at.)
                                Some(gut_cells + v.saturating_sub(left))
                            }
                        };
                        // The byte the drawing of the line starts at (`ptr` after the cells of `w_leftcol` or `w_skipcol` are skipped): a mark
                        // before it is on text the window does not show.
                        let start_byte = match k == skip {
                            false => 0,
                            true if wrap => r.row_byte(kk),
                            true if left > 0 => {
                                graphemes::cells(s, 0, 0, tabs, graphemes::Wrap::NONE, usize::MAX)
                                    .find(|c| c.end() > left)
                                    .map_or(s.len(), |c| c.a)
                            }
                            true => 0,
                        };
                        let vrow = super::virttext::VtRow {
                            end_byte: if last { usize::MAX } else { r.row_byte(kk + 1) },
                            start_byte,
                            last,
                            w,
                            gutter: gut_cells,
                            cell_of: &cell_of,
                            tabs,
                            ui: blend_ui.as_ref().map(|(a, b, g)| (a, b, *g)),
                            cul: self.win.opts.cul_text()
                                && dcul_x(if wrap {
                                    ww.row_start(kk)
                                } else {
                                    self.win.left
                                })
                                && !matches!(self.mode, Mode::Visual(_)),
                        };
                        super::virttext::draw_virt_row(
                            &mut spans,
                            &mut vt_items,
                            &mut vt_eol,
                            &vrow,
                        );
                    }
                    // A Visual block past the end of the line: its blank cells are drawn as spaces in the group of the area.
                    if let Some(c) = &cells {
                        let row_v = if wrap {
                            ww.row_start(k.min(r.len().saturating_sub(1)))
                        } else {
                            self.win.left
                        };
                        let row_w = if wrap { ww.row_width(k) } else { text_w };
                        let used: usize = spans[gut..].iter().map(|sp| str_width(&sp.text)).sum();
                        // Neovim only draws the blanks past the end when the block reaches the end of the line's text.
                        let line_end_v = self.linetabsize(n);
                        // Without 'virtualedit' (in block Visual `virtual_active` is on for ve=block/all) Neovim keeps the blanks past the
                        // line end out of the area.
                        if last && self.virtual_active() && c.start <= line_end_v {
                            let lo = c.start.max(row_v + used);
                            let hi = c.end.min(row_v + row_w);
                            if lo < hi {
                                let text = " ".repeat(hi - lo);
                                if !text.is_empty() {
                                    // The style of each run may differ with 'cursorline': one span per cell would be simpler but heavy;
                                    // the run here is one screen row of blanks of one line.
                                    let first = c.start.max(row_v + used);
                                    let st = area_over(false, None, None, line_at(first));
                                    spans.push(Span { style: st, text });
                                }
                            }
                        }
                    }
                    // A charwise Visual area whose cursor is past the end of its line draws the blank virtual cells up to the cursor
                    // (`drawline.c` the NUL branch with `wlv.vcol < wlv.tocol`); the cursor cell too unless 'selection' is exclusive.
                    let past = usize::from(!self.sel_exclusive());
                    if active
                        && matches!(self.mode, Mode::Visual(VKind::Char))
                        && !self.select
                        && last
                        && n == self.win.line
                        && self.anchor <= (self.win.line, self.win.col)
                        && self.win.col >= self.line_chars(n)
                        && self.win.coladd + past > 1
                    {
                        let len = self.line_chars(n);
                        let (row_v, row_w) = if wrap {
                            (
                                ww.row_start(k.min(r.len().saturating_sub(1))),
                                ww.row_width(k),
                            )
                        } else {
                            (self.win.left, text_w)
                        };
                        let used: usize = spans[gut..].iter().map(|sp| str_width(&sp.text)).sum();
                        let lo = (len + 1).max(row_v + used);
                        let hi = (len + self.win.coladd + past).min(row_v + row_w);
                        if lo < hi {
                            let st = area_over(false, None, None, line_at(lo));
                            let n_sp = hi - lo;
                            match spans.last_mut() {
                                Some(l) if l.style == st => l.text.push_str(&" ".repeat(n_sp)),
                                _ => spans.push(Span {
                                    style: st,
                                    text: " ".repeat(n_sp),
                                }),
                            }
                        }
                    }
                    // `linehl` of a sign, `QuickFixLine` or a `CursorLine` that replaces them: the whole line gets the group, to the end of the window.
                    let row_line_style = cul_line_style
                        .filter(|_| {
                            dcul_x(if wrap {
                                ww.row_start(k.min(r.len().saturating_sub(1)))
                            } else {
                                self.win.left
                            })
                        })
                        .or(line_style);
                    if let Some((ls, lh)) = row_line_style {
                        for sp in &mut spans[gut..] {
                            match sp.style {
                                Style::Plain => sp.style = Style::Dual(ls, lh),
                                // `hl_combine_attr(char_attr_base, char_attr_pri)`: the line attribute over the colors of the text.
                                Style::Code(a, b) => {
                                    sp.style = Style::Dual(a.combine(ls), b.combine(lh))
                                }
                                // (A match has it under its colors from `style_at`.)
                                _ => {}
                            }
                        }
                        let used: usize = spans.iter().map(|s| str_width(&s.text)).sum();
                        if used < w {
                            spans.push(Span {
                                style: Style::Dual(ls, lh),
                                text: " ".repeat(w - used),
                            });
                        }
                    }
                    if active && n == self.win.line && self.win.opts.cul_text() {
                        // Explicit padding: erasing with a background color is not portable (no BCE everywhere).
                        let used: usize = spans.iter().map(|s| str_width(&s.text)).sum();
                        if used < w {
                            spans.push(Span {
                                style: Style::Plain,
                                text: " ".repeat(w - used),
                            });
                        }
                    }
                    rows.push(spans);
                    keys.push(Some((n, k as u16)));
                    gutter_spans.push(gut);
                }
                // More rows than the window has left.
                if n != self.win.top && rows.len() >= self.win.rows {
                    r.ensure(s, skip + want);
                    cut_here = r.len() > skip + want;
                }
            });
            if cut_here {
                cut = Some(first_row);
            }
            if n == self.win.line {
                cursor_rows = first_row..rows.len();
                // (The line attribute has the cursor line already, or not at all.)
                if drop_cul {
                    cursor_rows = first_row..first_row;
                }
                // With `screenline` in 'cursorlineopt' the cursor line is the virtual columns of the screen row of the cursor, which are
                // that row of a wrapped line ('showbreak', 'breakindent' and the blanks of 'linebreak' are columns too).
                if cul_vc.1 != usize::MAX && !drop_cul {
                    let (w1, w2) = self.widths();
                    let row = if cul_vc.0 == 0 {
                        0
                    } else {
                        (cul_vc.0 - w1 as usize) / w2 as usize + 1
                    };
                    let at = (first_row + row).saturating_sub(skip).max(first_row);
                    cursor_rows = if row >= skip {
                        at.min(rows.len())..(at + 1).min(rows.len())
                    } else {
                        first_row..first_row
                    };
                    // `apply_cursorline_highlight` runs for the cells of the text only: a row after the first has it past its 'showbreak'
                    // and 'breakindent'.
                    if row > 0 {
                        self.cursor_gutters.0 = self.cursor_gutters.1 + line_head;
                    }
                }
            }
            n += 1;
        }

        if let (Some(c), true) = (conc_cursor, active) {
            (self.win.wcol, self.win.wrow) = (c.0, c.1 as isize);
            self.win.view.valid |= super::topline::VALID_WCOL | super::topline::VALID_WROW;
        }
        // What scrolled since the window was drawn: the rows that show what they showed, moved.
        debug_assert_eq!(
            (keys.len(), text_rows.len(), gutter_spans.len()),
            (rows.len(), rows.len(), rows.len())
        );
        if let Some(at) = stuck_at.filter(|&at| at < self.win.rows) {
            rows.truncate(at);
            keys.truncate(at);
            text_rows.truncate(at);
            gutter_spans.truncate(at);
            cursor_rows = cursor_rows.start.min(at)..cursor_rows.end.min(at);
            while rows.len() < self.win.rows {
                // (`win_draw_end` with the margin: the columns of the numbers stay blank, the `@` is in the first column of the text.)
                // (With 'cpoptions' `n` the rows after the first start under the number column: nothing is left of the `@`.)
                let g = if ww.rest > ww.first { 0 } else { gutter.min(w) };
                // (The `@` goes only in a cell the margin leaves: `if (n < view_width)`.)
                let mut row = vec![Span {
                    style: Style::Number,
                    text: " ".repeat(g),
                }];
                if g < w {
                    row.push(Span {
                        style: Style::NonText,
                        text: "@".into(),
                    });
                    row.push(Span {
                        style: Style::NonText,
                        text: " ".repeat(w - g - 1),
                    });
                }
                if stuck_wide {
                    // The cells of 'showbreak' and the `>` in the cell that is left.
                    row = vec![
                        Span {
                            style: Style::Number,
                            text: " ".repeat(g),
                        },
                        Span {
                            style: Style::NonText,
                            text: format!("{sbr_shown}>"),
                        },
                    ];
                }
                rows.push(row);
                keys.push(None);
                text_rows.push(None);
                gutter_spans.push(0);
            }
            // 'display' `lastline`: the last row ends in `@@@`, when the line is not the top one of the window (that one "does not fit" and is left).
            if self.buf.opts.dy("lastline")
                && !stuck_top
                && stuck_wide
                && let Some(last) = rows.last_mut()
            {
                // (`grid_line_fill` writes the `@@@` over the row that is there: the cells of 'showbreak' and the `>` stay when they are left of it.)
                let g = if ww.rest > ww.first { 0 } else { gutter.min(w) };
                let tail = w.min(3);
                let mut cells: Vec<char> = " "
                    .repeat(g)
                    .chars()
                    .chain(sbr_shown.chars())
                    .chain(std::iter::once('>'))
                    .collect();
                cells.resize(w, ' ');
                for c in &mut cells[w - tail..] {
                    *c = '@';
                }
                *last = vec![Span {
                    style: Style::NonText,
                    text: cells.into_iter().collect(),
                }];
            } else if self.buf.opts.dy("lastline")
                && !stuck_top
                && let Some(last) = rows.last_mut()
            {
                let tail = w.min(3);
                *last = vec![Span {
                    style: Style::NonText,
                    text: format!(
                        "{}{}",
                        "@".repeat(w - tail).chars().take(1).collect::<String>()
                            + &" ".repeat((w - tail).saturating_sub(1)),
                        "@".repeat(tail)
                    ),
                }];
            }
            cut = None;
            // `win_update`: a line that did not fit is the bottom of the window (the one below the top line when that is it: "a single line that
            // does not fit"), so a cursor below it scrolls the window at the next `update_topline`.
            self.win.view.botline = if stuck_top {
                stuck_line + 2
            } else {
                stuck_line + 1
            } as _;
            self.win.view.valid |= super::topline::VALID_BOTLINE | super::topline::VALID_BOTLINE_AP;
            // (`win_update` sets `w_empty_rows` to 0 and `set_empty_rows` gives the rows from the line to the end of the window only for a line
            // that is not the top one.)
            self.win.view.empty_rows = if stuck_top {
                0
            } else {
                self.win.rows.saturating_sub(at.saturating_sub(2)) as isize
            };
        }
        // `win_update`: `w_botline` changed, so `w_topline` is checked once more and the window drawn again when it moved (`recursive`).
        if active && self.win.view.botline != old_botline && !self.stuck_scrolled {
            let top = self.win.top;
            self.win.view.valid &= !super::topline::VALID_TOPLINE;
            self.update_topline();
            if self.win.top != top {
                (self.stc_redraw, self.stuck_scrolled) = (true, true);
            }
        }
        let scroll = index_for_scroll
            .as_ref()
            .and_then(|ix| Drawn::scroll_from(ix, &keys));
        // The rows 'display' draws over are not the text of the lines for the next frame.
        let dy_none = !self.buf.opts.dy("lastline") && !self.buf.opts.dy("truncate");
        let marker = self.skipcol() > 0
            && !rows.is_empty()
            && self.sbr_text().is_empty()
            && !(self.win.opts.list
                && super::options::parse_listchars(&self.buf.opts.listchars)
                    .is_ok_and(|l| l.prec.is_some()));
        if marker {
            (keys[0], text_rows[0]) = (None, None);
        }
        if let Some(first) = cut {
            for r in if dy_none {
                first..rows.len()
            } else {
                rows.len() - 1..rows.len()
            } {
                (keys[r], text_rows[r]) = (None, None);
            }
        }
        // The rows each line took in this draw (`wl_size` is `row - srow` of `win_line`: for a line with hidden wide chars that is not what `plines` counts).
        let mut drawn_rows: std::collections::HashMap<usize, usize> =
            std::collections::HashMap::new();
        for k in keys.iter().flatten() {
            if k.1 != FOLD && conc_drawn.borrow().contains(&k.0) {
                *drawn_rows.entry(k.0).or_default() += 1;
            }
        }
        self.save_wlines(&drawn_rows);
        // `win_line` of the cursor line leaves `w_cline_row` and `w_cline_height` as it drew it (a line with hidden text takes more rows than `plines` says).
        if self.win.line != self.win.top && conc_drawn.borrow().iter().any(|&l| l < self.win.line) {
            let at: Vec<usize> = keys
                .iter()
                .enumerate()
                .filter(|(_, k)| k.is_some_and(|k| k.0 == self.win.line && k.1 != FOLD))
                .map(|(r, _)| r)
                .collect();
            if let (Some(&first), Some(&last)) = (at.first(), at.last()) {
                let v = &mut self.win.view;
                (v.cline_row, v.cline_height) = (first as isize, (last - first + 1) as isize);
                v.valid |= super::topline::VALID_CHEIGHT | super::topline::VALID_CROW;
            }
        }
        self.win.drawn = Some(Drawn {
            buf: self.buf.id,
            text: text.clone(),
            log_pos: self.buf.redraw_log.pos(),
            geometry,
            text_sig,
            keys,
            text_rows,
        });
        // (Neovim mirrors the cells of a 'rightleft' window, not the glyphs: the char cut at the end of the text is a `>` there too.)
        for r in &mut rows {
            for sp in r
                .iter_mut()
                .filter(|sp| sp.text.contains(['\u{2}', '\u{3}']))
            {
                sp.text = sp.text.replace('\u{2}', ">").replace('\u{3}', "<");
            }
        }
        let at_rows = cut.is_some() && dy_none;
        if at_rows {
            self.draw_cut_line(&mut rows, cut, w, fdc, sc, num_w);
        }
        if self.win.opts.rightleft {
            // `grid_line_mirror`: every row is drawn from the right edge; what scrolls and the gutter are not looked at as they were.
            let mut cursor = cursor;
            let shape = self.buf.opts.arabicshape && !self.buf.opts.termbidi;
            let digits_stay = self.win.opts.number && self.win.opts.relativenumber;
            let mut rows = rows
                .into_iter()
                .enumerate()
                .map(|(i, r)| mirror_row(r, w, shape, (marker && i == 0).then_some(digits_stay)))
                .collect::<Vec<_>>();
            if cut.is_some() && !at_rows {
                self.draw_cut_line(&mut rows, cut, w, fdc, sc, num_w);
            }
            // `curs_columns`: the cursor of a double-wide char is on its left cell.
            let wide = {
                let c = self.char_at((self.win.line, self.win.col));
                graphemes::width(&c.to_string(), 1) == 2 && !c.is_control()
            };
            cursor.0 = (w - 1).saturating_sub(cursor.0 + usize::from(wide));
            let n = rows.len();
            return Pane {
                rows,
                cursor,
                cursor_rows,
                gutter: 0,
                scroll: None,
                gutter_spans: vec![0; n],
            };
        }
        if cut.is_some() && !at_rows {
            self.draw_cut_line(&mut rows, cut, w, fdc, sc, num_w);
        }
        if marker {
            skipcol_marker(
                &mut rows[0],
                w,
                self.win.opts.number && self.win.opts.relativenumber,
            );
        }
        if self.buf.opts.arabicshape && !self.buf.opts.termbidi {
            rows.iter_mut().for_each(arabic_shape_row);
        }
        Pane {
            rows,
            cursor,
            cursor_rows,
            gutter,
            scroll,
            gutter_spans,
        }
    }

    /// What 'display' makes of the last line of a window that does not fit (`win_update`): `truncate` has `@@@` in the last row and blanks
    /// after them, `lastline` has them over its last cells (`@@@@` where that would split a wide char), and with neither the rows of the line
    /// are blank (`win_draw_end`: the margin, an `@` and the rest of the row cleared).
    #[allow(clippy::too_many_arguments)]
    fn draw_cut_line(
        &self,
        rows: &mut [Vec<Span>],
        cut: Option<usize>,
        w: usize,
        fdc: usize,
        sc: usize,
        num_w: usize,
    ) {
        let Some(first) = cut else { return };
        let last = rows.len() - 1;
        let at = |n: usize, c: &str| Span {
            style: Style::NonText,
            text: c.repeat(n),
        };
        let fill = self.fillchar("lastline", FILL_LASTLINE).to_string();
        if self.buf.opts.dy("truncate") {
            rows[last] = vec![at(w.min(3), &fill), at(w.saturating_sub(3), " ")];
        } else if self.buf.opts.dy("lastline") {
            // A wide char the first of the `@` would split is a blank, and one more cell is `@`.
            let mut x = 0;
            let mut split = false;
            for sp in &rows[last] {
                for g in graphemes::iter(&sp.text) {
                    let cw = graphemes::width(g, 1);
                    split |= cw == 2 && x + 1 == w.saturating_sub(3);
                    x += cw;
                }
            }
            let width = if split { 4 } else { 3 }.min(w);
            let mut row = take_cols(&rows[last], 0, w - width);
            let used: usize = row.iter().map(|s| str_width(&s.text)).sum();
            if used < w - width {
                row.push(Span {
                    style: Style::Plain,
                    text: " ".repeat(w - width - used),
                });
            }
            row.push(at(width, &fill));
            rows[last] = row;
        } else {
            for slot in &mut rows[first..] {
                let mut row = Vec::new();
                let mut used = 0;
                if fdc > 0 {
                    row.push(Span {
                        style: self.fold_column_style(false),
                        text: " ".repeat(fdc.min(w)),
                    });
                    used += fdc.min(w);
                }
                if sc > 0 {
                    let sign = self.sign_col_spans(None, false, false);
                    used += sign.iter().map(|s| str_width(&s.text)).sum::<usize>();
                    row.extend(sign);
                }
                if num_w > 0 && !self.buf.opts.cpoptions.contains('n') {
                    row.push(Span {
                        style: Style::Number,
                        text: " ".repeat(num_w.min(w.saturating_sub(used))),
                    });
                    used += num_w.min(w.saturating_sub(used));
                }
                if used < w {
                    row.push(at(1, &fill));
                    row.push(at(w - used - 1, " "));
                }
                *slot = row;
            }
        }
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
        let area = Rect {
            x: 0,
            y: 0,
            w: w.max(1),
            h: h.saturating_sub(self.buf.opts.cmdheight).max(1),
        };
        self.screen_changed(area);
        (self.cols, self.screen_drawn) = (area.w, true);
        self.msg_geom();
        (self.buf.opts.columns, self.global_opts.columns) = (area.w, area.w);
        if let Some((_, _, w, h)) = self.win_box(self.win.id) {
            let rows = h.max(1);
            if rows != self.win.rows {
                self.win.rows = rows;
                self.comp_scroll();
            }
            self.win.text_w = w.saturating_sub(self.gutter()).max(1);
            self.win.width = w;
        }
    }

    /// `same_rows` for this window, and the hashes of its rows kept for the next frame.
    #[allow(clippy::too_many_arguments)]
    fn row_flags(
        &mut self,
        rect: (usize, usize, usize, usize),
        gutter_w: usize,
        base_seq: u64,
        seq: u64,
        gutter: Vec<u64>,
        text: Vec<u64>,
        scroll: Option<(usize, usize, usize, bool)>,
        cursor_rows: Range<usize>,
        cursor_y: usize,
        gcols: bool,
    ) -> (Vec<Same>, isize) {
        // The gutter scrolls alone (with relative numbers, when the terminal can scroll columns) only where the text did not scroll.
        let gshift = if gcols && scroll.is_none() {
            gutter_shift(
                self.win.row_hashes.as_ref(),
                rect,
                gutter_w,
                base_seq,
                &gutter,
                cursor_y,
            )
        } else {
            0
        };
        let flags = same_rows(
            self.win.row_hashes.as_ref(),
            rect,
            gutter_w,
            base_seq,
            &gutter,
            &text,
            scroll,
            gshift,
            &cursor_rows,
        );
        self.win.row_hashes = Some(RowHashes {
            rect,
            seq,
            gutter_w,
            gutter,
            text,
            cursor_y,
            cursor_rows,
        });
        (flags, gshift)
    }

    /// Lays out a `w`×`h` screen: the windows, then the status or command row.
    /// The size of the screen and of the windows on it for a frame of `w` by `h`.
    pub(super) fn lay_out_screen(
        &mut self,
        w: usize,
        h: usize,
    ) -> (usize, Rect, Vec<(usize, Rect)>) {
        let w = w.max(1);
        self.set_term_rows(h);
        let area = Rect {
            x: 0,
            y: 0,
            w,
            h: h.saturating_sub(self.buf.opts.cmdheight).max(1),
        };
        self.screen_changed(area);
        self.cols = w;
        self.msg_geom();
        self.screen_drawn = true;
        let rects = self.win_rects();
        (w, area, rects)
    }

    /// What a frame leaves for the next command, without making the rows: the size of the current window and its top line, cursor cell
    /// and `w_botline` (`normal_redraw` does this after every command, drawn or not). A loop that has input waiting calls this instead
    /// of `frame` and `draw`; the rows are made by the next frame, which the windows do not need to have had in between.
    pub fn settle(&mut self, w: usize, h: usize) {
        self.rows_stale = Some((w, h));
        // `update_screen` shows `keep_msg` and forgets it, drawn or not: the message stays the last one, the next frame shows it.
        self.show_keep_msg();
        // A key typed on the command line leaves the windows as they are (`getcmdline` makes no `update_topline` or `validate_cursor`):
        // laying the window out again when nothing it reads changed gives what the last time gave. Counting its rows at each key of a
        // typed search was half the time of the search (`feel_check`).
        // (An option set on the way, by a `<Cmd>` mapping or a `CmdlineChanged` autocommand, counts in `opt_tick`.)
        let cmdline = matches!(
            self.mode,
            Mode::Command(_) | Mode::Search(_) | Mode::Expr(_)
        );
        let key = |e: &Self| {
            let (win, v) = (&e.win, &e.win.view);
            (
                win.id,
                e.windows.len(),
                e.opt_tick,
                (win.line, win.col),
                (win.top, win.top_sub, win.left, win.topfill),
                v.valid,
                (w, h),
            )
        };
        if cmdline
            && self
                .cmd_settled
                .as_ref()
                .is_some_and(|(t, k)| t.ptr_eq(self.buf.doc.text()) && *k == key(self))
        {
            return;
        }
        // `insert_check` with keys waiting: `update_topline` and `validate_cursor`, nothing drawn and no row of the window counted from its
        // top (`win_update` does that when the keys stop). It needs the window's size from a layout of this screen and window; laying it
        // out at each typed key was four times Neovim's time to type (`feel_check`).
        let shape = self.window_shape(w, h);
        if self.mode != Mode::Insert {
            self.ins_view.old_top = None;
        } else if self.settled_shape == Some(shape) {
            self.insert_check_view();
            return;
        }
        self.settle_layout(w, h);
        self.cmd_settled = cmdline.then(|| (self.buf.doc.text().clone(), key(self)));
        self.settled_shape = Some(shape);
    }

    /// What the size of the current window's text comes from: the screen, the window and the split, and the columns before its text
    /// (fold, sign and number columns). An option set on the way (`<Cmd>`, an autocommand) lays the windows out when it is set.
    fn window_shape(&self, w: usize, h: usize) -> WindowShape {
        (
            w,
            h,
            self.win.id,
            self.windows.len(),
            self.fdc_count() + self.sign_cells() + self.num_cols(self.line_count(), self.win.rows),
        )
    }

    fn settle_layout(&mut self, w: usize, h: usize) {
        let (_, _, rects) = self.lay_out_screen(w, h);
        // A float is as big as its config says (`win_config_float`).
        let size = match self.win.float {
            Some(g) => Some((g.width, g.height)),
            None => rects
                .iter()
                .find(|(id, _)| *id == self.win.id)
                .map(|(_, r)| {
                    (
                        r.w,
                        r.h.saturating_sub(1 + self.above_of(self.win.id) as usize)
                            .max(1),
                    )
                }),
        };
        if let Some((rw, rh)) = size {
            let old = self.window_layout(rw, rh, true).old_botline;
            // The check of `w_topline` that `win_update` makes when `w_botline` changed.
            if self.win.view.botline != old {
                self.win.view.valid &= !super::topline::VALID_TOPLINE;
                self.update_topline();
            }
        }
    }

    /// Whether `settle` is enough after a command: what a frame decides on its own (a message of several rows and its prompt, the bell,
    /// the clipboard, a pop-up, the wildmenu or list of matches of the command line, the width a `'statuscolumn'` takes) is not there to decide.
    pub fn can_settle(&self, w: usize) -> bool {
        // `wild_draw` keeps where the menu items are (`menu_hit`) for the mouse: a frame left out would leave a click on the old places.
        !self.wild.as_ref().is_some_and(|wi| wi.menu || wi.list)
            && self.popup.is_none()
            && self.bell.is_none()
            && self.regs.clipboard.is_none()
            && self.tty.ui_send.is_empty()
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
        // A drawn screen has its message grid (`msg_grid_validate()` of `screenclear`).
        self.msgs.grid = true;
        // A frame is drawn when the keys stop (or after `MAX_SKIP`): the preview that was left for the last key is made if none waits.
        if self.incsearch_postponed
            && matches!(self.mode, Mode::Search(_) | Mode::Command(_))
            && !self.char_avail()
        {
            self.line_changed(true);
        }
        // The 'inccommand' preview is drawn with the command's change in place (`update_screen` in `cmdpreview_may_show`).
        if let Some(f) = self.cmdpreview_frame(w, h) {
            return f;
        }
        self.frame_now(w, h)
    }

    /// `frame` once the previews are made.
    /// `update_screen` ran after each Normal mode command even with keys typed ahead: a command line starts over the windows it drew.
    /// `settle` stood in for that frame, so the windows are laid out now for the rows a message that scrolls up leaves (`frozen_rows`).
    pub(super) fn draw_skipped_frame(&mut self) {
        if let Some((w, h)) = self.rows_stale {
            // (`update_screen` leaves `keep_msg` to `normal_redraw`.)
            let _ = self.screen_update(w, h);
        }
    }

    /// `update_screen` in the middle of a command: the frame is made for the windows it draws, `keep_msg` is left to `normal_redraw`.
    pub(super) fn screen_update(&mut self, w: usize, h: usize) -> Frame {
        let keep = self.keep_msg.take();
        self.update_screen = true;
        let f = self.frame(w, h);
        self.update_screen = false;
        self.keep_msg = keep;
        f
    }

    pub(super) fn frame_now(&mut self, w: usize, h: usize) -> Frame {
        // 'incsearch': the first redraw of a search line typed at a hit-enter prompt takes the messages above it away (`skip_redraw`).
        if self.msgs.under && self.buf.opts.incsearch && matches!(self.mode, Mode::Search(_)) {
            self.msgs.clear();
            self.msgs.under = false;
        }
        // `update_screen`: once the intro may not be shown it never comes back.
        if self.still_may_intro && !self.may_show_intro() {
            self.still_may_intro = false;
        }
        // May have postponed updating diffs.
        self.diff_flush();
        if self.diffg.need_redraw {
            self.diff_redraw(true);
        }
        self.rows_stale = None;
        let base_seq = self.frame_seq;
        self.frame_seq += 1;
        let seq = self.frame_seq;
        // `update_screen` shows `keep_msg` and forgets it.
        self.show_keep_msg();
        // `ins_redraw`: `pum_check_clear`.
        self.pum_check_clear();
        // `start_search_hl`: 'hlsearch' has `'redrawtime'` for all the windows of this redraw.
        self.hl_deadline
            .set(super::undo::limit_after(std::time::Duration::from_millis(
                self.buf.opts.redrawtime as u64,
            )));
        self.settled_shape = Some(self.window_shape(w, h));
        // `win_update` clears `b_mod_set`; `insert_check` left the top line it saw before this redraw.
        self.ins_view.mod_set = false;
        self.ins_view.old_top =
            (self.mode == Mode::Insert).then_some((self.win.top, self.win.topfill));
        // Set again by `syntax_lines` if a window still waits for a parse: a frame that does not ask for it needs no more.
        self.parse_pending = false;
        let (w, area, rects) = self.lay_out_screen(w, h);
        // `draw_tabline`: the first row of the screen.
        // `win_check_ns_hl(NULL)`: what is not in a window is drawn with the global namespace.
        self.win_check_ns_hl(None);
        let tabline = (self.tl_h > 0).then(|| self.tabline_spans(w));
        let single = rects.len() == 1;
        // `laststatus`: a status row per window, never, only with several windows, or always.
        let has_status = true;
        // The message row shows the ruler when the current window has no status row to show it: with 'laststatus' 0 the windows at
        // the bottom have their (hidden) status row below the screen area.
        let cur_status = self.buf.opts.laststatus == 3
            || self.below_of(self.win.id) == 1
                && rects
                    .iter()
                    .find(|(id, _)| *id == self.win.id)
                    .is_none_or(|(_, r)| r.y + r.h <= area.h);
        // Each screen row: segments by column, each exactly as wide as its window.
        let mut grid: Vec<Vec<(usize, Vec<Span>)>> = (0..area.h)
            .map(|_| Vec::with_capacity(if single { 2 } else { 4 }))
            .collect();
        let mut put = |x: usize, y: usize, spans: Vec<Span>| {
            if let Some(row) = grid.get_mut(y) {
                row.push((x, spans));
            }
        };
        // 'laststatus' 3: one status line at the bottom for the current window; the windows that are not at the bottom have a
        // horizontal separator instead of their status row (`global_stl_height`, `draw_hsep_win`).
        let global = self.buf.opts.laststatus == 3;
        let (mut global_spans, mut hseps, mut vseps, mut corners) = (
            Vec::new(),
            Vec::new(),
            Vec::<(usize, usize, usize, Style)>::new(),
            Vec::<(usize, usize, Style)>::new(),
        );
        let (mut cursor, mut cursor_rows, mut cursor_cols, mut cursor_cols_rest) =
            ((0, 0), 0..0, 0..w, 0..w);
        let mut other_lines: Vec<(usize, Range<usize>)> = Vec::new();
        // Cells where `Frame::cursor_line` and `other_lines` do not apply: `Frame::no_line`.
        let mut no_line: Vec<(usize, Range<usize>)> = Vec::new();
        let mut panes = Vec::new();
        // Whether the gutter of a window can scroll alone: the terminal scrolls a range of columns (`DECSLRM`).
        let gcols = self.shown.tui.scrolls_columns();
        // For each row, whether every window on it has it as the terminal has it (`same_rows`); not with one status line for all windows.
        let mut same_acc: Vec<Option<bool>> = vec![None; area.h];
        let skippable = !global;
        // For each row, what of each window's segment of it `draw` need not build: where the segment is, and how.
        let mut skip_info: Vec<Vec<(usize, SegSkip)>> = (0..area.h).map(|_| Vec::new()).collect();
        let (env, generation) = (self.buf.opts.env(), self.hl_groups.generation());
        let (ui, ui_alt) = match self.ui_cache {
            Some((g, e, ui, ui_alt)) if (g, e) == (generation, env) => (ui, ui_alt),
            _ => {
                let (ui, ui_alt) = (
                    hl::Ui::new(&self.hl_groups, env),
                    hl::Ui::new(
                        &self.hl_groups,
                        hl::Env {
                            gui: !env.gui,
                            ..env
                        },
                    ),
                );
                self.ui_cache = Some((generation, env, ui, ui_alt));
                (ui, ui_alt)
            }
        };
        for (id, r) in rects {
            self.win_check_ns_hl(Some(id));
            // `hl_attr_active`: the builtin groups of the window's namespace.
            let (ui, ui_alt) = if self.hl_groups.active_ns() > 0 {
                let alt = hl::Env {
                    gui: !env.gui,
                    ..env
                };
                (
                    hl::Ui::new(&self.hl_groups, env),
                    hl::Ui::new(&self.hl_groups, alt),
                )
            } else {
                (ui, ui_alt)
            };
            // `win_grid_alloc`: the offset of the window's grid on the screen.
            if let Some(w) = if id == self.win.id {
                Some(&mut self.win)
            } else {
                self.windows.iter_mut().find(|w| w.id == id)
            } {
                w.grid_off = (r.y as i64, r.x as i64);
            }
            let above = self.above_of(id) as usize;
            let text_h = if has_status {
                r.h.saturating_sub(1 + above).max(1)
            } else {
                r.h
            };
            let text_y = r.y + above;
            let status_y = r.y + r.h - 1;
            let active = id == self.win.id;
            // 'laststatus' 3 has one status line, for the current window and as wide as the screen.
            let (want, sw) = if global {
                (active, w)
            } else {
                (self.below_of(id) == 1, r.w)
            };
            let (pane, status, winbar) = if active {
                let pane = self.window_rows(r.w, text_h, true);
                let wb = (above > 0).then(|| self.winbar_spans(r.w, true));
                (pane, want.then(|| self.status_line_spans(sw, true)), wb)
            } else {
                // `win_line`: the Visual area is drawn in every window of the current buffer (`VIsual_active && wp->w_buffer ==
                // curwin->w_buffer`), up to the cursor of the current window.
                let vis = matches!(self.mode, Mode::Visual(_))
                    .then_some(((self.win.line, self.win.col), self.buf.id));
                let blk = (
                    self.win.coladd,
                    self.win.want_col == usize::MAX && !self.win.want_set,
                    self.ve_flags() & super::options::VE_BLOCK != 0,
                );
                self.with_window(id, |e| {
                    e.visual_other = vis.filter(|v| v.1 == e.buf.id).map(|v| v.0);
                    e.visual_other_blk = blk;
                    let pane = e.window_rows(r.w, text_h, false);
                    e.visual_other = None;
                    let wb = (above > 0).then(|| e.winbar_spans(r.w, false));
                    (pane, want.then(|| e.status_line_spans(sw, false)), wb)
                })
            };
            if let Some(spans) = winbar {
                put(r.x, r.y, spans);
                if let Some(a) = same_acc.get_mut(r.y) {
                    *a = Some(false);
                }
            }
            // 'winhighlight' of the window.
            let mut pane = pane;
            // `win_line`: 'cursorline' is drawn in every window that has it; the current one's is `Frame::cursor_line`.
            if !active && self.window_by_id(id).is_some_and(|w| w.opts.cul_text()) {
                let (g1, g2) = self.cursor_gutters;
                for (k, i) in pane.cursor_rows.clone().enumerate() {
                    let g = if k == 0 { g1 } else { g2 };
                    // To the end of the window.
                    if let Some(row) = pane.rows.get_mut(i) {
                        let used: usize = row.iter().map(|s| str_width(&s.text)).sum();
                        if used < r.w {
                            row.push(Span {
                                style: Style::Plain,
                                text: " ".repeat(r.w - used),
                            });
                        }
                    }
                    // (With 'rightleft' the gutter is on the right.)
                    let cols = if self.window_by_id(id).is_some_and(|w| w.opts.rightleft) {
                        r.x..(r.x + r.w).saturating_sub(g)
                    } else {
                        (r.x + g).min(r.x + r.w)..r.x + r.w
                    };
                    other_lines.push((text_y + i, cols));
                }
            }
            let whl = self.win_hl(id, false);
            if !whl.is_empty() {
                // (The cursor line has `CursorLine` under the groups of its text, over the window's `Normal`.)
                let cul = (self.window_by_id(id).is_some_and(|w| w.opts.cul_text())
                    && !(active && matches!(self.mode, Mode::Visual(_))))
                .then(|| {
                    let env = self.buf.opts.env();
                    let n = |e: hl::Env| self.hl_groups.style("CursorLine", e).unwrap_or_default();
                    whl.group("CursorLine").unwrap_or_else(|| {
                        (
                            n(env),
                            n(hl::Env {
                                gui: !env.gui,
                                ..env
                            }),
                        )
                    })
                });
                let (g1, g2) = self.cursor_gutters;
                let rl = self.window_by_id(id).is_some_and(|w| w.opts.rightleft);
                let first = pane.cursor_rows.start;
                for (i, row) in pane.rows.iter_mut().enumerate() {
                    let c = cul.filter(|_| pane.cursor_rows.contains(&i));
                    if c.is_some() {
                        no_line.push((text_y + i, r.x..r.x + r.w));
                    }
                    *row = winhl_row(
                        &whl,
                        row,
                        c,
                        if i == first { g1 } else { g2 },
                        r.w,
                        rl,
                        &ui,
                        &ui_alt,
                    );
                }
            }
            if active {
                cursor = (r.x + pane.cursor.0, text_y + pane.cursor.1);
                cursor_rows = text_y + pane.cursor_rows.start..text_y + pane.cursor_rows.end;
                // The gutter has its own highlights: the background of 'cursorline' is the text's.
                let (g1, g2) = self.cursor_gutters;
                let span = |g: usize| {
                    if self.win.opts.rightleft {
                        r.x..(r.x + r.w).saturating_sub(g)
                    } else {
                        (r.x + g).min(r.x + r.w)..r.x + r.w
                    }
                };
                (cursor_cols, cursor_cols_rest) = (span(g1), span(g2));
                // The text of the cursor line is not highlighted while Visual mode is active: it is not clear what is selected then.
                if matches!(self.mode, Mode::Visual(_)) {
                    (cursor_cols, cursor_cols_rest) = (0..0, 0..0);
                }
            }
            let cursor_rows_in_pane = pane.cursor_rows.clone();
            panes.push(PaneRect {
                x: r.x,
                y: text_y,
                w: r.w,
                h: pane.rows.len().min(text_h),
                gutter: pane.gutter,
                scroll: pane.scroll,
                gutter_shift: 0,
            });
            let (mut gutter_hashes, mut text_hashes) = (
                Vec::with_capacity(pane.rows.len()),
                Vec::with_capacity(pane.rows.len()),
            );
            for (i, mut spans) in pane.rows.into_iter().enumerate() {
                // One window needs no padding: rows are cleared to their end.
                if !single {
                    let used: usize = spans.iter().map(|s| str_width(&s.text)).sum();
                    if used < r.w {
                        spans.push(Span {
                            style: Style::Plain,
                            text: " ".repeat(r.w - used),
                        });
                    }
                }
                if skippable {
                    let g = pane
                        .gutter_spans
                        .get(i)
                        .copied()
                        .unwrap_or(0)
                        .min(spans.len());
                    gutter_hashes.push(row_hash(&spans[..g]));
                    text_hashes.push(row_hash(&spans[g..]));
                }
                put(r.x, text_y + i, spans);
            }
            let mut row_same: Vec<Same> = Vec::new();
            if skippable {
                let rect = (r.x, text_y, r.w, text_h);
                // The cursor line has the background of `CursorLine` on the spans `draw` makes of it, whatever the spans say.
                // (The other windows with 'cursorline' have theirs too: `Frame::other_lines`.)
                let cursor_rows = if self.window_by_id(id).is_some_and(|w| w.opts.cul_text()) {
                    cursor_rows_in_pane.clone()
                } else {
                    0..0
                };
                let cursor_y = cursor_rows_in_pane.start;
                let (same, gshift) = if active {
                    self.row_flags(
                        rect,
                        pane.gutter,
                        base_seq,
                        seq,
                        gutter_hashes,
                        text_hashes,
                        pane.scroll,
                        cursor_rows,
                        cursor_y,
                        gcols,
                    )
                } else {
                    self.with_window(id, |e| {
                        e.row_flags(
                            rect,
                            pane.gutter,
                            base_seq,
                            seq,
                            gutter_hashes,
                            text_hashes,
                            pane.scroll,
                            cursor_rows,
                            cursor_y,
                            gcols,
                        )
                    })
                };
                row_same = same;
                if let Some(p) = panes.last_mut() {
                    p.gutter_shift = gshift;
                }
                let end = if single { w } else { r.x + r.w };
                for (i, same) in row_same.iter().enumerate() {
                    if let Some(a) = same_acc.get_mut(text_y + i) {
                        *a = Some(a.unwrap_or(true) && *same == Same::All);
                    }
                    if let Some(info) = skip_info.get_mut(text_y + i) {
                        info.push((
                            r.x,
                            SegSkip {
                                same: *same,
                                gut_spans: pane.gutter_spans.get(i).copied().unwrap_or(0),
                                gutter_w: pane.gutter,
                                end,
                            },
                        ));
                    }
                }
            }
            if global {
                if let Some(spans) = status {
                    global_spans = spans;
                }
                if r.y + r.h < area.h {
                    hseps.push((
                        r.x,
                        r.x + r.w,
                        status_y,
                        whl.apply(Style::Split, &ui, &ui_alt),
                    ));
                }
                let st = whl.apply(Style::Split, &ui, &ui_alt);
                for (cx, cy) in [
                    (r.x.checked_sub(1), r.y.checked_sub(1)),
                    (Some(r.x + r.w), r.y.checked_sub(1)),
                    (r.x.checked_sub(1), Some(status_y)),
                    (Some(r.x + r.w), Some(status_y)),
                ] {
                    if let (Some(cx), Some(cy)) = (cx, cy) {
                        corners.push((cx, cy, st));
                    }
                }
            } else if let Some(spans) = status {
                put(r.x, status_y, spans);
                if let Some(a) = same_acc.get_mut(status_y) {
                    *a = Some(false);
                }
            }
            if r.x + r.w < w {
                let end = if global { status_y } else { r.y + r.h };
                if global {
                    vseps.push((r.x + r.w, r.y, end, whl.apply(Style::Split, &ui, &ui_alt)));
                } else {
                    // `win_redr_status`: the cell below the separator is the status line's when it goes on in the window on the right.
                    let stl_cell =
                        (self.below_of(id) == 1 && self.split.stl_connected(id)).then(|| {
                            let (item, group) = if active {
                                ("stl", "StatusLine")
                            } else {
                                ("stlnc", "StatusLineNC")
                            };
                            let fill = if active {
                                self.fillchar_pub(item, ' ')
                            } else {
                                self.with_window(id, |e| e.fillchar_pub(item, ' '))
                            };
                            let env = self.buf.opts.env();
                            let st =
                                |e: hl::Env| self.hl_groups.style(group, e).unwrap_or_default();
                            Span {
                                style: Style::Dual(
                                    st(env),
                                    st(hl::Env {
                                        gui: !env.gui,
                                        ..env
                                    }),
                                ),
                                text: fill.to_string(),
                            }
                        });
                    for y in r.y..end {
                        let cell = if y == status_y {
                            stl_cell.clone()
                        } else {
                            None
                        };
                        // (`win_draw_vsep`: `WinSeparator` of the window's namespace.)
                        put(
                            r.x + r.w,
                            y,
                            vec![cell.unwrap_or(Span {
                                style: whl.apply(Style::Split, &ui, &ui_alt),
                                text: super::options::fcs_def('│').to_string(),
                            })],
                        );
                        // The separator is where the window's right edge is: as the rows of the window are, it is.
                        if y >= text_y
                            && let Some(Same::All) = row_same.get(y - text_y).copied()
                            && let Some(info) = skip_info.get_mut(y)
                        {
                            info.push((
                                r.x + r.w,
                                SegSkip {
                                    same: Same::All,
                                    gut_spans: 0,
                                    gutter_w: 0,
                                    end: r.x + r.w + 1,
                                },
                            ));
                        } else if let Some(a) = same_acc.get_mut(y) {
                            *a = Some(false);
                        }
                    }
                }
            }
        }
        if global {
            let is_h = |x: usize, y: usize| {
                hseps
                    .iter()
                    .any(|&(x0, x1, hy, _)| hy == y && (x0..x1).contains(&x))
            };
            let is_v = |x: usize, y: usize| {
                vseps
                    .iter()
                    .any(|&(vx, y0, y1, _)| vx == x && (y0..y1).contains(&y))
            };
            // The cells where a horizontal separator ends at a vertical one (or at the corner of its window) get the character that
            // joins them (`draw_sep_connectors_win`).
            let mut joins = Vec::new();
            for &(x0, x1, y, _) in &hseps {
                if x0 > 0 {
                    joins.push((x0 - 1, y));
                }
                if x1 < w {
                    joins.push((x1, y));
                }
            }
            // (And where a vertical separator meets a horizontal one above or below it: the corners of the windows.)
            for &(x, y0, y1, _) in &vseps {
                if y0 > 0 && is_h(x, y0 - 1) {
                    joins.push((x, y0 - 1));
                }
                if is_h(x, y1) {
                    joins.push((x, y1));
                }
            }
            joins.sort_unstable();
            joins.dedup();
            // (The segments of a row do not overlap: a horizontal separator is drawn in the runs between the cells of its joins.)
            for &(x0, x1, y, st) in &hseps {
                let mut x = x0;
                for jx in joins
                    .iter()
                    .filter(|&&(jx, jy)| jy == y && (x0..x1).contains(&jx))
                    .map(|&(jx, _)| jx)
                    .chain([x1])
                {
                    if jx > x {
                        put(
                            x,
                            y,
                            vec![Span {
                                style: st,
                                text: "─".repeat(jx - x),
                            }],
                        );
                    }
                    x = jx + 1;
                }
            }
            for &(x, y0, y1, st) in &vseps {
                for y in y0..y1 {
                    if !joins.contains(&(x, y)) {
                        put(
                            x,
                            y,
                            vec![Span {
                                style: st,
                                text: super::options::fcs_def('│').to_string(),
                            }],
                        );
                    }
                }
            }
            for (x, y) in joins {
                let (l, r, u, d) = (
                    x > 0 && is_h(x - 1, y),
                    is_h(x + 1, y),
                    y > 0 && is_v(x, y - 1),
                    is_v(x, y + 1),
                );
                let glyph = match (l, r, u, d) {
                    (true, true, true, true) => "┼",
                    (true, true, false, true) => "┬",
                    (true, true, true, false) => "┴",
                    (true, false, true, true) => "┤",
                    (false, true, true, true) => "├",
                    (true, _, false, false) | (_, true, false, false) => "─",
                    _ => "│",
                };
                let glyph =
                    &*super::options::fcs_def(glyph.chars().next().expect("a glyph")).to_string();
                // `draw_sep_connectors_win` of each window in turn: the last one with a corner there gives its group.
                let st = corners
                    .iter()
                    .rev()
                    .find(|c| (c.0, c.1) == (x, y))
                    .map_or(Style::Split, |c| c.2);
                put(
                    x,
                    y,
                    vec![Span {
                        style: st,
                        text: glyph.into(),
                    }],
                );
            }
            if area.h > 0 {
                // `win_redr_status` of the current window when it is a float: it draws the global status line over it.
                if self.is_float(self.win.id) {
                    global_spans = self.status_line_spans(w, true);
                }
                put(0, area.h - 1, global_spans);
            }
        }
        if let Some(spans) = tabline {
            put(0, 0, spans);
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
                let mut row: Vec<Span> = if segs.len() == 1 {
                    Vec::new()
                } else {
                    Vec::with_capacity(segs.iter().map(|(_, s)| s.len()).sum())
                };
                let mut one = None;
                let len = segs.len();
                for (x, spans) in segs {
                    let at = row.len();
                    if let Some((_, sk)) = info.iter().find(|(ix, _)| *ix == x) {
                        match sk.same {
                            Same::All => runs.push(SkipRun {
                                spans: at..at + spans.len(),
                                cols: x..sk.end,
                            }),
                            Same::Text if sk.gut_spans < spans.len() => runs.push(SkipRun {
                                spans: at + sk.gut_spans..at + spans.len(),
                                cols: x + sk.gutter_w..sk.end,
                            }),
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
        // `ui_comp`: the floats over the windows, lowest first; the cursor goes into the current window when it is one.
        // The intro is on the screen grid, under the floats (`intro_message`); `:intro` clears it first (`screenclear`).
        if self.intro_colon {
            rows.iter_mut().for_each(Vec::clear);
        }
        let mut intro_drawn = false;
        if self.still_may_intro || self.intro_colon {
            let intro = self.intro_rows(w, h, area.h, self.intro_colon);
            intro_drawn = !intro.is_empty() || self.intro_colon;
            for (y, x, spans) in intro {
                if let Some(row) = rows.get_mut(y) {
                    overlay(row, x, spans);
                }
            }
        }
        let floats_drawn = !self.floats.is_empty();
        if floats_drawn && let Some(at) = self.floats_draw(&mut rows, &ui, &ui_alt, &mut no_line) {
            cursor = at;
            self.cursor_cell = at;
            (cursor_rows, cursor_cols, cursor_cols_rest) = (0..0, 0..0, 0..0);
        }
        self.win_check_ns_hl(None);
        // A message taller than 'cmdheight' (`msg_scrolled`, the condition of the hit-enter prompt below) written by a command line:
        // nothing redraws the windows until the prompt is answered, they keep the rows the last frame gave them (`frozen`).
        let cmd_mode = matches!(
            self.mode,
            Mode::Command(_) | Mode::Search(_) | Mode::Expr(_) | Mode::Confirm
        );
        let scrolled_up = self.msgs.hit_enter && !self.msgs.hint && !cmd_mode;
        if !scrolled_up {
            self.frozen = false;
        }
        // A frame drawn while a command runs (a prompt or dialog waiting for a key) has the windows of the last `update_screen`.
        let hold = self.frozen || self.scripts.depth > 0 && !self.update_screen;
        // (With the 'cursorline' cells of that frame.)
        match &self.frozen_rows {
            Some(old) if hold && old.0.len() == rows.len() => {
                rows.clone_from(&old.0);
                (cursor_rows, cursor_cols, cursor_cols_rest) =
                    (old.1.clone(), old.2.clone(), old.3.clone());
                (other_lines, no_line) = (old.4.clone(), old.5.clone());
            }
            _ if hold => {}
            _ => {
                self.frozen_rows = Some((
                    rows.clone(),
                    cursor_rows.clone(),
                    cursor_cols.clone(),
                    cursor_cols_rest.clone(),
                    other_lines.clone(),
                    no_line.clone(),
                ))
            }
        }
        let input = match &self.mode {
            // The lines of a here document have no `:` (`getexline` with no first character).
            Mode::Command(s)
                if self.scripts.pending_here.is_some()
                    || self.scripts.pending_func.is_some()
                    || self.scripts.pending_append.is_some() =>
            {
                Some((s.clone(), self.line_pos))
            }
            // `input()`: the prompt, then the line (`*` for each char of a secret one).
            Mode::Command(s) if self.input_line.is_some() => {
                let i = self.input_line.as_ref().unwrap();
                if i.secret {
                    let before = s[..self.line_pos.min(s.len())].chars().count();
                    Some((
                        format!("{}{}", i.prompt, "*".repeat(s.chars().count())),
                        i.prompt.len() + before,
                    ))
                } else {
                    Some((format!("{}{s}", i.prompt), i.prompt.len() + self.line_pos))
                }
            }
            Mode::Command(s) => Some((format!(":{s}"), 1 + self.line_pos)),
            Mode::Search(s) => Some((
                format!("{}{s}", if self.search_back { '?' } else { '/' }),
                1 + self.line_pos,
            )),
            Mode::Expr(s) => Some((format!("={s}"), 1 + self.line_pos)),
            _ => None,
        };
        // Rows are the windows' own but for the command line row: no command line typed, no message over them, no menu.
        let mut quiet = input.is_none()
            && self.buf.opts.cmdheight > 0
            && skippable
            && !floats_drawn
            && !intro_drawn;
        let grid_rows = rows.len();
        // `cursor_get_mode_idx`: Replace, Insert, the command line (at its end, overstriking, inserting), an operator waiting, Visual, Normal.
        let in_mode = match &self.mode {
            _ if self.showing_match => super::cursor::SM,
            Mode::Insert if self.replacing.is_some() => super::cursor::R,
            Mode::Insert => super::cursor::I,
            Mode::Visual(_) if self.sel_exclusive() => super::cursor::VE,
            Mode::Visual(_) => super::cursor::V,
            _ if super::parse::op_pending(&self.npending()) => super::cursor::O,
            _ => super::cursor::N,
        };
        let line_idx = match &self.mode {
            Mode::Command(s) | Mode::Search(s) | Mode::Expr(s) if self.line_pos < s.len() => {
                if self.line_over {
                    super::cursor::CR
                } else {
                    super::cursor::CI
                }
            }
            _ => super::cursor::C,
        };
        // `redrawcmdprompt`: the prompt of `input()` in its group (`ccline.hl_id`): its bytes and the group.
        let prompt_hl = self
            .input_line
            .as_ref()
            .filter(|i| i.hl != 0 && matches!(self.mode, Mode::Command(_)))
            .map(|i| (i.prompt.len(), i.hl));
        let mut msg_below = None;
        let (cmd_rows, cursor, bar) = if let Some((input, upto)) = input {
            // The line wraps onto the rows above the last one, which the windows give up.
            let (row, x) = wrap_cursor(&input[..upto], w);
            // 'rightleftcmd': each row is written from the right edge to the left (`msg_puts_display` with `cmdmsg_rl`), the cursor with it.
            let rl = self.rl_search_line();
            // (Without a screen a line that does not fit one row leaves the row blank: `screenstring()` of headless Neovim.)
            let (x, input) = if rl && self.headless && str_width(&input) >= w {
                (0, String::new())
            } else if rl {
                (w - 1 - x, input)
            } else {
                (x, input)
            };
            let mut lines = wrap(&input, w);
            lines.resize(lines.len().max(row + 1), String::new());
            if rl {
                lines = lines
                    .into_iter()
                    .map(|l| {
                        format!(
                            "{}{}",
                            " ".repeat(w.saturating_sub(str_width(&l))),
                            graphemes::iter(&l).rev().collect::<String>()
                        )
                    })
                    .collect();
            }
            let n = lines.len();
            let mut left = prompt_hl.filter(|_| !rl).map_or(0, |p| p.0);
            let ps = prompt_hl.map_or(Style::Plain, |(_, id)| {
                Style::Syntax(self.hl_groups.style_of_id(id, self.buf.opts.env()))
            });
            let cmd_rows: Vec<Vec<Span>> = lines
                .into_iter()
                .map(|text| {
                    let k = left.min(text.len());
                    left -= k;
                    if k == 0 {
                        vec![Span {
                            style: Style::Plain,
                            text,
                        }]
                    } else {
                        vec![
                            Span {
                                style: ps,
                                text: text[..k].into(),
                            },
                            Span {
                                style: Style::Plain,
                                text: text[k..].into(),
                            },
                        ]
                    }
                })
                .collect();
            // 'cmdheight' 0: a line of more rows has its first row blank (recorded from Neovim 0.13.0: the row `msg_scroll_up` scrolled in).
            let mut cmd_rows = cmd_rows;
            if self.buf.opts.cmdheight == 0 && n > 1 {
                cmd_rows[0].clear();
            }
            // `input()` goes on below what this command line has shown (`msg_row`): the messages and the lines of its prompt before
            // the last line break stay above it.
            // (So does a command line typed at a hit-enter or more prompt: `msgs.under`, `cmdline_row = msg_row`.)
            let cmd_rows = match (self.input_line.is_some() || self.msgs.under)
                .then(|| self.msgs.text())
                .filter(|t| {
                    !t.is_empty() && (self.msgs.under || self.msgs.didout || t.ends_with('\n'))
                }) {
                Some(t) => {
                    let t = t.strip_suffix('\n').unwrap_or(t);
                    let mut head: Vec<Vec<Span>> = self
                        .msg_lines(t, w)
                        .iter()
                        .map(|(l, style, r)| self.msg_line_spans(l, *style, r))
                        .collect();
                    head.extend(cmd_rows);
                    head
                }
                None => cmd_rows,
            };
            // (The line starts on the first row of 'cmdheight', or higher when it has more rows.)
            let ch = self.buf.opts.cmdheight;
            (
                cmd_rows,
                (x, (area.h + ch).saturating_sub(n.max(ch)) + row),
                line_idx,
            )
        } else if self.buf.opts.cmdheight == 0 && self.msgs.text().is_empty() {
            // 'cmdheight' 0: no mode, ruler or pending keys, the row is the windows' until a message needs it.
            (Vec::new(), cursor, in_mode)
        } else if self.buf.opts.cmdheight > 1 {
            let rows = self.message_rows(w, cur_status, self.buf.opts.cmdheight);
            // `showmode` with nothing in the message area since `command_height` cleared it: only the last row was written
            // (`msg_pos_mode`), `msg_clr_eos` fills from there down; the rows above keep the attr 0 of `grid_clear`.
            if self.msgs.area_plain
                && rows
                    .last()
                    .is_some_and(|r| r.iter().any(|s| !s.text.is_empty()))
            {
                msg_below = Some(rows.len() - 1);
            }
            (rows, cursor, in_mode)
        } else {
            (vec![self.message_row(w, cur_status)], cursor, in_mode)
        };
        // The grid shapes every line it flushes (`line_do_arabic_shape`), also the command line and the messages.
        let mut cmd_rows = cmd_rows;
        if self.buf.opts.arabicshape && !self.buf.opts.termbidi {
            cmd_rows.iter_mut().for_each(arabic_shape_row);
        }
        // What does not fit 'cmdheight' is drawn over the last rows of the windows (with 'cmdheight' 0 all of it); the rest of the rows of
        // 'cmdheight' is blank.
        let ch = self.buf.opts.cmdheight;
        let cmd_len = cmd_rows.len();
        rows.truncate(rows.len().saturating_sub(cmd_len.saturating_sub(ch)));
        // A command line taller than 'cmdheight' scrolled the screen up: the `msgsep` row is above it (`ui_comp_msg_set_pos`).
        if cmd_len > ch.max(1)
            && !rows.is_empty()
            && matches!(
                self.mode,
                Mode::Command(_) | Mode::Search(_) | Mode::Expr(_)
            )
        {
            rows.pop();
            let (c, style) = self.msgsep();
            rows.push(vec![Span {
                style,
                text: c
                    .to_string()
                    .repeat(w / graphemes::count_cells(&c.to_string()).max(1)),
            }]);
        }
        let cmd_start = rows.len();
        // The message grid starts at the command line rows (or at the first row of what scrolled up, below the `msgsep` row).
        let mut msg_top = if let Some(b) = msg_below {
            cmd_start + b
        } else if (cmd_rows.is_empty() && ch == 0)
            || (self.msgs.area_plain
                && !matches!(
                    self.mode,
                    Mode::Command(_) | Mode::Search(_) | Mode::Expr(_)
                ))
        {
            usize::MAX
        } else {
            cmd_start
        };
        rows.extend(cmd_rows);
        rows.extend((cmd_len..ch).map(|_| Vec::new()));
        let wild = self.wild_draw(w, cmd_start);
        quiet &= wild.is_empty();
        for (y, x, spans) in wild {
            overlay(&mut rows[y], x, spans);
        }
        // The menu is drawn in the context of the current window.
        self.win_check_ns_hl(Some(self.win.id));
        let compl = self.compl_pum_draw();
        self.win_check_ns_hl(None);
        let compl = self.blend_pum(
            &rows,
            compl,
            self.win.opts.cul_text().then(|| {
                (
                    cursor_rows.clone(),
                    cursor_cols.clone(),
                    cursor_cols_rest.clone(),
                )
            }),
        );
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
        // `:intro` clears the command line rows too (`screenclear`).
        if self.intro_colon {
            rows[cmd_start..].iter_mut().for_each(Vec::clear);
        }
        let (mut cursor, mut bar) = (cursor, bar);
        // A message of several rows (or one wider than the screen) covers the bottom of the screen
        // and waits for a key, like vim's hit-enter prompt.
        let lines = self.msg_lines(self.msgs.text(), w);
        // The question of `:s///c` (`prompt_for_input`) scrolls up as a message does, and waits for its key without a hit-enter prompt.
        let asking = matches!(self.mode, Mode::Confirm) && !self.dialog;
        let ch_rows = self.buf.opts.cmdheight.max(1);
        // The prompt was decided when the command ended (`check_wait_return`); the frame only draws it.
        if !self.msgs.hint
            && (asking && (self.msg_scrolled() || self.msg_runs_into())
                || self.msgs.hit_enter && !cmd_mode)
        {
            quiet = false;
            let total = rows.len();
            if !asking
                && self.buf.opts.more
                && lines.len() + 1 > total.saturating_add(self.msgs.more_at.unwrap_or(0))
            {
                // Taller than the screen: a pager shows a page at a time (keys in `Editor::pager_key`).
                let page = total - 1;
                const PRESS: &str = "Press ENTER or type command to continue";
                let press =
                    if self.msgs.more_end || self.msgs.pager.unwrap_or(0) + page >= lines.len() {
                        wrap(PRESS, w)
                    } else {
                        Vec::new()
                    };
                let last = self.msgs.more_end || self.msgs.pager.unwrap_or(0) + page >= lines.len();
                let content = if last {
                    total.saturating_sub(press.len()).max(1)
                } else {
                    page
                };
                let top = if last {
                    lines.len().saturating_sub(content)
                } else {
                    self.msgs.pager.unwrap_or(0)
                };
                (
                    self.msgs.pager,
                    self.msgs.page,
                    self.msgs.total,
                    self.msgs.prompt,
                ) = (Some(top), page, lines.len(), true);
                rows.clear();
                msg_top = 0;
                rows.extend(
                    lines[top..(top + content).min(lines.len())]
                        .iter()
                        .map(|(l, style, r)| self.msg_line_spans(l, *style, r)),
                );
                if last {
                    // The hit-enter prompt wraps as the message does (`msg_putchar` of `wait_return`).
                    rows.extend(press.into_iter().map(|text| {
                        vec![Span {
                            style: Style::MoreMsg,
                            text,
                        }]
                    }));
                    let last_w = rows
                        .last()
                        .and_then(|r| r.first())
                        .map_or(0, |s| str_width(&s.text));
                    (cursor, bar) = ((last_w.min(w - 1), rows.len() - 1), super::cursor::N);
                } else {
                    rows.push(vec![Span {
                        style: Style::MoreMsg,
                        text: fit("-- More --", w),
                    }]);
                    (cursor, bar) = (
                        (str_width("-- More --").min(w - 1), rows.len() - 1),
                        super::cursor::N,
                    );
                }
            } else {
                self.msgs.pager = None;
                // shortcut: with `nomore` output taller than the screen shows its last rows, when someone needs them cut differently
                rows.truncate(rows.len().saturating_sub(ch_rows));
                // "Press ENTER" is text of the message grid: it wraps as the rest does.
                const PRESS: &str = "Press ENTER or type command to continue";
                let press = if !asking && self.msgs.prompt && !self.dialog {
                    wrap(PRESS, w)
                } else {
                    Vec::new()
                };
                // `hit_return_msg`: after a line break nothing is on the row (`msg_didout` off), the prompt goes on it.
                let mut lines = lines;
                // `msg_scroll_flush` never sent the row the message wrote before its scroll was throttled (`unflushed_row`).
                if self.buf.opts.cmdheight == 0
                    && self.msgs.unflushed_row
                    && lines.len() > 1
                    && let Some(first) = lines.first_mut()
                {
                    first.0.clear();
                }
                if !press.is_empty() && self.msgs.nl_open && self.msgs.text().ends_with('\n') {
                    lines.pop();
                }
                let room = (rows.len() + ch_rows).saturating_sub(press.len());
                let keep = room.min(lines.len());
                // `ui_comp_msg_set_pos`: the row above a message that scrolled up is the `msgsep` item of 'fillchars' in `MsgSeparator`.
                let sep = usize::from(keep < room);
                rows.truncate(room - keep - sep);
                if sep == 1 {
                    let (c, style) = self.msgs.sep.unwrap_or_else(|| self.msgsep());
                    rows.push(vec![Span {
                        style,
                        text: c
                            .to_string()
                            .repeat(w / graphemes::count_cells(&c.to_string()).max(1)),
                    }]);
                }
                msg_top = rows.len();
                rows.extend(
                    lines[lines.len() - keep..]
                        .iter()
                        .map(|(l, style, r)| self.msg_line_spans(l, *style, r)),
                );
                if asking {
                    // The cursor waits after the question.
                    (cursor, bar) = (
                        (
                            lines.last().map_or(0, |l| str_width(&l.0)).min(w - 1),
                            rows.len() - 1,
                        ),
                        in_mode,
                    );
                } else if self.dialog {
                    // The rows stay until the answer.
                } else if !self.msgs.prompt {
                    let wait = self.buf.opts.msg_wait.unwrap_or(0);
                    self.msgs
                        .deadline
                        .get_or_insert_with(|| Instant::now() + Duration::from_millis(wait as u64));
                } else {
                    let last = press.last().map_or(0, |l| str_width(l)).min(w - 1);
                    rows.extend(press.into_iter().map(|text| {
                        vec![Span {
                            style: Style::MoreMsg,
                            text,
                        }]
                    }));
                    (cursor, bar) = ((last, rows.len() - 1), super::cursor::N);
                }
            }
        }
        // A command line, a message or a menu over the windows: the terminal shows them, not the rows the windows hashed, so the next frame
        // cannot take its rows for the ones that are there.
        if !quiet {
            self.win.row_hashes = None;
            self.windows.iter_mut().for_each(|w| w.row_hashes = None);
        }
        // `next_search_hl`: a search of 'hlsearch' that ran past `'redrawtime'` stops it (`set_no_hlsearch(true)`, as `:nohlsearch`).
        if self.hl_timed_out.take() {
            self.set_no_hlsearch(true);
        }
        let mut msg_planes = Vec::new();
        for (y, row) in rows.iter_mut().enumerate() {
            for (i, sp) in row.iter_mut().enumerate() {
                if let Style::MsgGroup(a, b) = sp.style {
                    sp.style = Style::Syntax(a);
                    msg_planes.push((y, i, b));
                }
            }
        }
        Frame {
            same: (0..rows.len())
                .map(|y| quiet && y < grid_rows && same_acc.get(y).copied().flatten() == Some(true))
                .collect(),
            skips: if quiet {
                skips.resize(rows.len(), Vec::new());
                skips
            } else {
                vec![Vec::new(); rows.len()]
            },
            seq,
            base_seq,
            msg_top,
            msg_planes,
            rows,
            cursor,
            cursor_style: self.cursor_style(bar),
            bell: self.bell.take(),
            cursor_line: self.win.opts.cul_text().then_some(cursor_rows),
            cursor_cols,
            cursor_cols_rest,
            other_lines,
            no_line,
            ui,
            ui_alt,
            clipboard: self.regs.clipboard.take(),
            ui_send: std::mem::take(&mut self.tty.ui_send),
            width: w,
            panes,
        }
    }

    /// The floats over `rows`, lowest first (`ui_comp_put_grid` of each): the rows of the window over `NormalFloat` (the window's `Normal`,
    /// `win_bg_attr`) and its border (`grid_draw_border`). The cursor's cell when the current window is a float.
    /// `covered`: the cells the floats take, which have the cursor line of their own window only.
    fn floats_draw(
        &mut self,
        rows: &mut [Vec<Span>],
        ui: &hl::Ui,
        alt: &hl::Ui,
        covered: &mut Vec<(usize, Range<usize>)>,
    ) -> Option<(usize, usize)> {
        let env = self.buf.opts.env();
        let alt_env = hl::Env {
            gui: !env.gui,
            ..env
        };
        let mut cursor = None;
        self.floats_check_anchored();
        // `compose_line` blends a float with the grid of the windows (`default_grid`), not with the floats under it.
        let base: Vec<Vec<Span>> = rows.to_vec();
        for id in self.float_layers() {
            self.win_check_ns_hl(Some(id));
            self.float_place(id);
            let Some(g) = self.window_by_id(id).and_then(|w| w.float) else {
                continue;
            };
            if let Some(w) = if id == self.win.id {
                Some(&mut self.win)
            } else {
                self.windows.iter_mut().find(|w| w.id == id)
            } {
                w.grid_off = (g.adj[0] as i64, g.adj[3] as i64);
            }
            let active = id == self.win.id;
            let above = self.above_of(id) as usize;
            let text_h = g.height.saturating_sub(above);
            let status = self.status_height(id);
            let (pane, winbar, stl) = if active {
                let pane = self.window_rows(g.width, text_h, true);
                let wb = (above > 0).then(|| self.winbar_spans(g.width, true));
                let stl = (status > 0).then(|| self.status_line_spans(g.width, true));
                (pane, wb, stl)
            } else {
                self.with_window(id, |e| {
                    let pane = e.window_rows(g.width, text_h, false);
                    let wb = (above > 0).then(|| e.winbar_spans(g.width, false));
                    let stl = (status > 0).then(|| e.status_line_spans(g.width, false));
                    (pane, wb, stl)
                })
            };
            let group = |e: &Self, id: usize| {
                (
                    e.hl_groups.style_of_id(id, env),
                    e.hl_groups.style_of_id(id, alt_env),
                )
            };
            let named = |e: &Self, n: &str| {
                (
                    e.hl_groups.style(n, env).unwrap_or_default(),
                    e.hl_groups.style(n, alt_env).unwrap_or_default(),
                )
            };
            let hl = self.win_hl(id, true);
            // (With `fixed` a float may start left of the screen: what is there is not drawn.)
            let (y0, x0) = (g.row.max(0) as usize, g.col);
            let (ty, tx) = (y0 + g.adj[0], x0 + g.adj[3] as i64);
            // `w_config.shadow`: a group of the border with `blend` makes the grid of the float blend with what is under it (`check_blending`).
            let c = self
                .window_by_id(id)
                .map(|w| w.config.clone())
                .unwrap_or_default();
            let blending = c.border
                && c.border_hl
                    .iter()
                    .any(|&h| h != 0 && self.hl_groups.style_of_id(h, env).blend > 0);
            let bl = Blend {
                ui,
                alt,
                gui: env.gui,
                light: env.light,
            };
            let put_at = |rows: &mut [Vec<Span>], y: usize, x: i64, spans: Vec<Span>| {
                let spans = if x < 0 {
                    take_cols(&spans, (-x) as usize, usize::MAX)
                } else {
                    spans
                };
                if let Some(row) = rows.get_mut(y)
                    && !spans.is_empty()
                {
                    if blending {
                        bl.overlay(
                            row,
                            base.get(y).map_or(&[][..], Vec::as_slice),
                            x.max(0) as usize,
                            spans,
                        );
                    } else {
                        overlay(row, x.max(0) as usize, spans);
                    }
                }
            };
            // The grid of the float (`w_grid_alloc`): its text, then its border, title and footer, each put over what is there
            // (`grid_draw_border`); then the grid is composed over the screen (`compose_line`). The status line of the float is
            // inside the border, below its height (`w_height_outer` counts it).
            let (oh, ow) = g.outer(status);
            let mut grid: Vec<Vec<(String, Style)>> =
                vec![vec![(" ".to_string(), hl.apply(Style::Plain, ui, alt)); ow]; oh];
            // `grid_line_puts`: a wide char that does not fit at the end is a `>`; a char put over half of a wide one blanks the other half.
            let set = |grid: &mut Vec<Vec<(String, Style)>>,
                       y: usize,
                       x: usize,
                       text: &str,
                       st: Style| {
                let Some(row) = grid.get_mut(y) else { return };
                for (i, gph) in graphemes::iter(text).enumerate().scan(x, |at, (_, gph)| {
                    let here = *at;
                    *at += span_cw(gph).max(1);
                    Some((here, gph))
                }) {
                    if i >= ow {
                        break;
                    }
                    let wide = span_cw(gph) == 2;
                    let (gph, wide) = if wide && i + 1 >= ow {
                        (">", false)
                    } else {
                        (gph, wide)
                    };
                    if row[i].0.is_empty() && i > 0 {
                        row[i - 1].0 = " ".into();
                    }
                    let end = i + usize::from(wide);
                    if row.get(end + 1).is_some_and(|c| c.0.is_empty()) {
                        row[end + 1].0 = " ".into();
                    }
                    row[i] = (gph.to_string(), st);
                    if wide {
                        row[i + 1] = (String::new(), st);
                    }
                }
            };
            // (The cursor line has `CursorLine` under the groups of its text, over `NormalFloat`.)
            let cul = (self.window_by_id(id).is_some_and(|w| w.opts.cul_text())
                && !(active && matches!(self.mode, Mode::Visual(_))))
            .then(|| {
                hl.group("CursorLine")
                    .unwrap_or_else(|| named(self, "CursorLine"))
            });
            let (g1, g2) = self.cursor_gutters;
            let rl = self.window_by_id(id).is_some_and(|w| w.opts.rightleft);
            if let Some(spans) = winbar {
                for (k, (t, st)) in cells_of(&spans).into_iter().take(g.width).enumerate() {
                    if let Some(cell) = grid.get_mut(g.adj[0]).and_then(|r| r.get_mut(k + g.adj[3]))
                    {
                        *cell = (t, st);
                    }
                }
            }
            if let Some(spans) = stl {
                for (k, (t, st)) in cells_of(&spans).into_iter().take(g.width).enumerate() {
                    if let Some(cell) = grid
                        .get_mut(g.adj[0] + g.height)
                        .and_then(|r| r.get_mut(k + g.adj[3]))
                    {
                        *cell = (t, st);
                    }
                }
            }
            for i in 0..text_h {
                let c = cul.filter(|_| pane.cursor_rows.contains(&i));
                let row = pane.rows.get(i).map_or(&[][..], Vec::as_slice);
                let mut spans = if c.is_some() || !row.is_empty() {
                    winhl_row(
                        &hl,
                        row,
                        c,
                        if i == pane.cursor_rows.start { g1 } else { g2 },
                        if c.is_some() { g.width } else { 0 },
                        rl,
                        ui,
                        alt,
                    )
                } else {
                    Vec::new()
                };
                spans = take_cols(&spans, 0, g.width);
                for (k, (t, st)) in cells_of(&spans).into_iter().enumerate() {
                    if let Some(cell) = grid
                        .get_mut(i + g.adj[0] + above)
                        .and_then(|r| r.get_mut(k + g.adj[3]))
                    {
                        *cell = (t, st);
                    }
                }
            }
            if active {
                cursor = Some((
                    (tx + pane.cursor.0 as i64).max(0) as usize,
                    ty + above + pane.cursor.1,
                ));
            }
            if c.border {
                let border = hl
                    .group("FloatBorder")
                    .unwrap_or_else(|| named(self, "FloatBorder"));
                // (`hl_get_ui_attr(ns_id, HLF_BORDER, border_hl_ids[i])`: the group of a border char is looked up in the namespace too.)
                let attr = |e: &Self, i: usize| {
                    if c.border_hl[i] == 0 {
                        return Style::Dual(border.0, border.1);
                    }
                    let ns = e
                        .hl_groups
                        .group_name(c.border_hl[i] as i64)
                        .and_then(|n| e.hl_groups.link_chain(n).iter().find_map(|n| hl.group(n)));
                    let s = ns.unwrap_or_else(|| group(e, c.border_hl[i]));
                    Style::Dual(s.0, s.1)
                };
                let ch = |i: usize| {
                    if c.border_chars[i].is_empty() {
                        " ".to_string()
                    } else {
                        c.border_chars[i].clone()
                    }
                };
                let (irow, icol) = (g.height + status, g.width);
                let adj = g.adj;
                let put = |grid: &mut Vec<Vec<(String, Style)>>, y: usize, x: usize, i: usize| {
                    set(grid, y, x, &ch(i), attr(self, i))
                };
                if adj[0] == 1 {
                    if adj[3] == 1 {
                        put(&mut grid, 0, 0, 0);
                    }
                    for i in 0..icol {
                        put(&mut grid, 0, i + adj[3], 1);
                    }
                    if let Some(t) = &c.title {
                        for (y, x, sp) in self.bordertext(
                            t,
                            c.title_width,
                            c.title_pos,
                            icol,
                            0,
                            hl.group("FloatTitle")
                                .unwrap_or_else(|| named(self, "FloatTitle")),
                            env,
                            alt_env,
                        ) {
                            set(&mut grid, y, x, &sp.text, sp.style);
                        }
                    }
                    if adj[1] == 1 {
                        put(&mut grid, 0, icol + adj[3], 2);
                    }
                }
                for i in 0..irow {
                    if adj[3] == 1 {
                        put(&mut grid, i + adj[0], 0, 7);
                    }
                    if adj[1] == 1 {
                        let ic = if i == 0 && adj[0] == 0 && !c.border_chars[2].is_empty() {
                            2
                        } else {
                            3
                        };
                        put(&mut grid, i + adj[0], icol + adj[3], ic);
                    }
                }
                if adj[2] == 1 {
                    let y = irow + adj[0];
                    if adj[3] == 1 {
                        put(&mut grid, y, 0, 6);
                    }
                    for i in 0..icol {
                        let ic = if i == 0 && adj[3] == 0 && !c.border_chars[6].is_empty() {
                            6
                        } else {
                            5
                        };
                        put(&mut grid, y, i + adj[3], ic);
                    }
                    if let Some(t) = &c.footer {
                        for (y, x, sp) in self.bordertext(
                            t,
                            c.footer_width,
                            c.footer_pos,
                            icol,
                            y,
                            hl.group("FloatFooter")
                                .unwrap_or_else(|| named(self, "FloatFooter")),
                            env,
                            alt_env,
                        ) {
                            set(&mut grid, y, x, &sp.text, sp.style);
                        }
                    }
                    if adj[1] == 1 {
                        put(&mut grid, y, icol + adj[3], 4);
                    }
                }
            }
            for (y, row) in grid.into_iter().enumerate() {
                put_at(rows, y0 + y, x0, spans_of(row));
                covered.push((y0 + y, x0.max(0) as usize..(x0 + ow as i64).max(0) as usize));
            }
        }
        cursor
    }

    /// What 'winhighlight' of window `id` makes of the groups it draws (`update_window_hl`, `win_hl_attr`); `float`: the window is a float,
    /// whose `Normal` is `NormalFloat`.
    /// `parse_winhl_opt` with a window: the namespace 'winhighlight' fills is made the first time it is set and becomes the window's
    /// unless `nvim_win_set_hl_ns()` gave it one; an empty value gives the window namespace 0 back. `force` after the option is set, else
    /// when the value changed since or the window has not had it yet.
    pub(super) fn win_ns_sync(&mut self, id: usize, force: bool) {
        let cur = id == self.win.id;
        let (spec, dead) = if cur {
            (self.buf.opts.winhighlight.clone(), self.buf.opts.winhl_dead)
        } else {
            self.window_by_id(id)
                .map(|w| (w.opts.winhighlight.clone(), w.opts.winhl_dead))
                .unwrap_or_default()
        };
        let Some(w) = self.window_by_id(id) else {
            return;
        };
        let st = (w.ns_hl, w.ns_hl_winhl, w.ns_owner, w.ns_spec.clone());
        if let Some(st) = self.parse_winhl_opt(id, st, spec, dead, force)
            && let Some(w) = self.window_mut_any(id)
        {
            (w.ns_hl, w.ns_hl_winhl, w.ns_owner, w.ns_spec) = st;
        }
    }

    /// `parse_winhl_opt` for window `id` whose namespace state is `(ns_hl, ns_hl_winhl, ns_owner, ns_spec)`: the state after it, `None`
    /// when nothing changed.
    pub(super) fn parse_winhl_opt(
        &mut self,
        id: usize,
        (ns_hl, ns_hl_winhl, ns_owner, ns_spec): (i64, i64, usize, String),
        spec: String,
        dead: bool,
        force: bool,
    ) -> Option<(i64, i64, usize, String)> {
        let spec_empty = spec.is_empty();
        // A refused value spoilt the namespace (`hl_valid++` before the parse failed): its items are gone, nothing defines new ones.
        let spec = if dead { format!("\0{spec}") } else { spec };
        let (mut ns, mut winhl) = if ns_owner != id {
            (-1, 0)
        } else if !force && ns_spec == spec {
            return None;
        } else {
            (ns_hl, ns_hl_winhl)
        };
        if spec_empty {
            if winhl > 0 && ns == winhl {
                ns = 0;
            }
        } else {
            if winhl == 0 {
                winhl = i64::from(self.ext_next_ns);
                self.ext_next_ns += 1;
            }
            if ns <= 0 {
                ns = winhl;
            }
        }
        // `parse_winhl_opt`: the namespace holds a link for each pair (`HL_GLOBAL`: its target in namespace 0).
        if winhl > 0 {
            self.hl_groups.ns_clear(winhl);
            for part in spec.split(',').filter(|p| !p.is_empty() && !dead) {
                if let Some((from, to)) = part.split_once(':')
                    && let Ok(from) = self.hl_groups.syn_check_group_pub(from)
                {
                    let to = if to.is_empty() {
                        Some(0)
                    } else {
                        self.hl_groups.syn_check_group_pub(to).ok()
                    };
                    if let Some(to) = to {
                        self.hl_groups.winhl_def(winhl, from, to);
                    }
                }
            }
        }
        Some((ns, winhl, id, spec))
    }

    /// What group `id` draws in both color planes; a group the active namespace defines with nothing in it is still an attribute of
    /// its own (`syn_ns_id2attr`: `ns_get_hl` gives the table entry `hl_get_syn_attr` made), not attribute 0.
    pub(super) fn id_style(&self, id: usize) -> Style {
        match self.both_planes(|e| self.hl_groups.style_of_id(id, e)) {
            Style::Dual(a, b)
                if a == hl::Style::default()
                    && b == hl::Style::default()
                    && self.hl_groups.ns_own_attr(id) =>
            {
                Style::Tag(a, b, super::screen::EXPLICIT)
            }
            st => st,
        }
    }

    /// `win_check_ns_hl`: the groups are drawn with the namespace of window `id` from now on, or the global one (`None`, or a window
    /// without its own).
    pub(super) fn win_check_ns_hl(&mut self, id: Option<usize>) {
        let win = id.map_or(-1, |id| {
            self.win_ns_sync(id, false);
            self.window_by_id(id).map_or(-1, |w| w.ns_hl)
        });
        // `hl_check_ns`: the namespace of `nvim_set_hl_ns_fast()` comes first, then the window's, then the global one.
        self.hl_groups.set_active_ns(if self.ns_hl_fast > 0 {
            self.ns_hl_fast
        } else if win >= 0 {
            win
        } else {
            self.ns_hl_global
        });
    }

    pub(super) fn win_hl(&mut self, id: usize, float: bool) -> WinHl {
        let env = self.buf.opts.env();
        let alt_env = hl::Env {
            gui: !env.gui,
            ..env
        };
        self.win_ns_sync(id, false);
        // `win_check_ns_hl`: the window's namespace, or the global one; 'winhighlight' is its own namespace, which another replaces.
        let (ns, winhl_ns) = self
            .window_by_id(id)
            .map_or((-1, 0), |w| (w.ns_hl, w.ns_hl_winhl));
        let ns = if self.ns_hl_fast > 0 {
            self.ns_hl_fast
        } else if ns < 0 {
            self.ns_hl_global
        } else {
            ns
        };
        let spec = self
            .window_by_id(id)
            .filter(|w| !w.opts.winhl_dead && ns == winhl_ns)
            .map(|w| w.opts.winhighlight.clone())
            .unwrap_or_default();
        let mut map: Vec<(String, (hl::Style, hl::Style), u32)> = Vec::new();
        if ns > 0 && ns != winhl_ns {
            map.extend(
                self.hl_groups
                    .ns_styles(ns, env)
                    .into_iter()
                    // A group of the namespace with nothing in it is still an attribute of its own (`syn_ns_get_final_id`).
                    .map(|(n, st)| {
                        let empty = st.0 == hl::Style::default() && st.1 == hl::Style::default();
                        (n, st, if empty { super::screen::EXPLICIT } else { 0 })
                    }),
            );
        }
        for part in spec.split(',').filter(|p| !p.is_empty()) {
            let Some((from, to)) = part.split_once(':') else {
                continue;
            };
            // An empty `{hl-to}` is a group with nothing in it (`hl_id` -1); `Normal` draws with its colors, as any other group.
            let st = if to.is_empty() {
                (hl::Style::default(), hl::Style::default())
            } else {
                let id = self.hl_groups.syn_check_group_pub(to).unwrap_or(0);
                (
                    self.hl_groups.style_of_id(id, env),
                    self.hl_groups.style_of_id(id, alt_env),
                )
            };
            // `parse_winhl_opt`: a group with nothing in it (`hl_id` -1) is defined with `HL_GLOBAL`, which goes into the cells drawn with it.
            // A group that draws nothing is still an attribute of its own (`hl_get_ui_attr` is not optional once the namespace gave the
            // group: `syn_ns_get_final_id`), not attribute 0: `EXPLICIT`.
            let empty = st.0 == hl::Style::default() && st.1 == hl::Style::default();
            let tag = u32::from(to.is_empty())
                | if empty && !to.is_empty() {
                    super::screen::EXPLICIT
                } else {
                    0
                };
            map.retain(|(f, ..)| f != from);
            map.push((from.to_string(), st, tag));
        }
        // `syn_ns_get_final_id`: the namespace is looked up at each group of a chain of links, a group that links to one the option names
        // draws as that one.
        if !map.is_empty() {
            let mut extra = Vec::new();
            for name in WINHL_GROUPS {
                if map.iter().any(|(f, ..)| f == name) {
                    continue;
                }
                if let Some(e) = self
                    .hl_groups
                    .link_chain(name)
                    .iter()
                    .skip(1)
                    .find_map(|n| map.iter().find(|(f, ..)| f == n))
                {
                    extra.push((name.to_string(), e.1, e.2));
                }
            }
            map.extend(extra);
        }
        let get = |n: &str| {
            map.iter()
                .find(|(f, ..)| f == n)
                .map(|&(_, st, tag)| (st, tag))
        };
        // `update_window_hl`: the `Normal` of the window.
        let group = |n: &str| {
            (
                (
                    self.hl_groups.style(n, env).unwrap_or_default(),
                    self.hl_groups.style(n, alt_env).unwrap_or_default(),
                ),
                0,
            )
        };
        let normal = match (float.then(|| get("NormalFloat")).flatten(), get("Normal")) {
            // `win_bg_attr`: while `nvim_set_hl_ns_fast()` holds a namespace, the window's own `Normal` is not looked at.
            _ if self.ns_hl_fast >= 0 => get("Normal"),
            (Some(n), _) => Some(n),
            (None, Some(n)) => Some(n),
            (None, None) if float => Some(group("NormalFloat")),
            _ => None,
        };
        WinHl { normal, map }
    }

    /// `grid_draw_bordertext`: the cells of a title or footer in border row `y`, from the column `get_bordertext_col` gives; one wider
    /// than the border shows its end after a `<`.
    #[allow(clippy::too_many_arguments)]
    fn bordertext(
        &self,
        chunks: &[super::script::extmarkapi::VChunk],
        width: usize,
        pos: u8,
        icol: usize,
        y: usize,
        def: (hl::Style, hl::Style),
        env: hl::Env,
        alt_env: hl::Env,
    ) -> Vec<(usize, usize, Span)> {
        let (tw, ic) = (width as i64, icol as i64);
        let mut col = match pos {
            0 => 1,
            1 => ((ic - tw) / 2 + 1).max(1),
            _ => (ic - tw + 1).max(1),
        } as usize;
        let mut overflow = tw - ic;
        let mut out = Vec::new();
        if overflow > 0 {
            out.push((
                y,
                1,
                Span {
                    style: Style::Dual(def.0, def.1),
                    text: "<".into(),
                },
            ));
            col += 1;
            overflow += 1;
        }
        // `next_virt_text_chunk`: the groups of a chunk with no text combine with the next one.
        let mut hl: Option<(hl::Style, hl::Style)> = None;
        for c in chunks {
            if c.hl >= 0 {
                let s = (
                    self.hl_groups.style_of_id(c.hl as usize, env),
                    self.hl_groups.style_of_id(c.hl as usize, alt_env),
                );
                hl = Some(hl.map_or(s, |h| (h.0.combine(s.0), h.1.combine(s.1))));
            }
            let Some(text) = &c.text else { continue };
            let st = hl.take().unwrap_or(def);
            let mut text: &str = text;
            if overflow > 0 {
                let cells = str_width(text) as i64;
                if overflow >= cells {
                    overflow -= cells;
                    continue;
                }
                while overflow > 0 && !text.is_empty() {
                    let g = graphemes::iter(text).next().expect("a cluster");
                    overflow -= span_cw(g) as i64;
                    text = &text[g.len()..];
                }
            }
            out.push((
                y,
                col,
                Span {
                    style: Style::Dual(st.0, st.1),
                    text: text.to_string(),
                },
            ));
            col += str_width(text);
        }
        out
    }

    /// `normal_redraw`: `keep_msg` is written again after the redraw (`msg()` out of the history: a redirection gets it again) and
    /// forgotten; its `msg_clr_eos` clears the ruler and the shown command beside it until the next key.
    fn show_keep_msg(&mut self) {
        if let Some((seq, _)) = self.keep_msg.take()
            && matches!(self.mode, Mode::Normal | Mode::Visual(_))
            && seq == self.msgs.seq
            && !self.msgs.text().is_empty()
        {
            let text = self.msgs.text().to_string();
            self.capture_msg(&text, false);
            self.msgs.eos = Some(seq);
        }
    }

    /// `msg_scrolled > 0`: the message took more rows than 'cmdheight' (at least one), so `msg_puts_display` scrolled the screen up
    /// and set `need_wait_return`. Measured at the width of the screen (`Columns`), as the message was written.
    pub(super) fn msg_scrolled(&self) -> bool {
        self.msg_lines(self.msgs.text(), self.cols).len() > self.buf.opts.cmdheight.max(1)
    }

    /// `normal_check_stuff_buffer`: `need_wait_return` (the message scrolled the screen up, or `msg_check` found it running into the
    /// shown command) calls `wait_return` once the command is over and before the screen is drawn or the next key read. A command
    /// line, a search line or a question being typed has none yet; headless Neovim without a UI never waits; `:normal` and `:g` run
    /// their commands without the main loop.
    /// Tells the messages the width of the screen and 'cmdheight', which decide when their rows scroll the screen up.
    pub(super) fn msg_geom(&mut self) {
        (self.msgs.cols, self.msgs.ch) = (self.cols, self.buf.opts.cmdheight);
    }

    pub(super) fn check_wait_return(&mut self) {
        self.msgs.waiting = false;
        if self.msgs.hint
            || self.headless && !self.ui_active
            || self.ex_normal != 0
            || !self.line_marks.is_empty()
            || matches!(
                self.mode,
                Mode::Command(_) | Mode::Search(_) | Mode::Expr(_) | Mode::Confirm
            )
        {
            return;
        }
        // (`Messages::show` guessed it from the line breaks, without the size of the screen.)
        self.msgs.hit_enter = self.msg_scrolled() || self.msg_runs_into();
        self.msgs.waiting = self.msgs.hit_enter;
        if self.msgs.hit_enter {
            self.msgs.prompt = self.buf.opts.msg_hit_enter && !self.dialog;
        }
    }

    /// `msg_check`: the message has one row, the last of the screen, and runs into the shown command; or one before it in this command
    /// line did, and a command line of `:normal` took the row (`need_wait_return` stays set).
    pub(super) fn msg_runs_into(&self) -> bool {
        let (sc_col, w) = (self.sc_col(), self.cols);
        let ch = self.buf.opts.cmdheight;
        if (self.msgs.wait == Some(self.msgs.seq) || self.msgs.need_wait)
            && !self.msgs.text().is_empty()
        {
            return true;
        }
        let lines = self.msg_lines(self.msgs.text(), w);
        ch > 0
            && lines.len() == ch
            && self.msgs.no_wait != Some(self.msgs.seq)
            && lines.last().is_some_and(|(l, ..)| str_width(l) >= sc_col)
    }

    /// The message row when no command line is being typed: the message, or the mode and the
    /// recording register, with the pending keys and the cursor position on the right.
    fn message_row(&mut self, w: usize, has_status: bool) -> Vec<Span> {
        self.message_row_of(w, has_status, None)
    }

    /// The rows of the command line area ('cmdheight' over 1) when no command line is being typed: the message (or the command line
    /// typed last) from its first row down, the mode, the shown command and the ruler on its last row (`msg_pos_mode`, `comp_col`), over
    /// the message when it reaches that row.
    fn message_rows(&mut self, w: usize, has_status: bool, ch: usize) -> Vec<Vec<Span>> {
        let text = self.msgs.text().to_string();
        let lines: Vec<(String, Style, MsgRuns)> = if !text.is_empty() {
            self.msg_lines(&text, w)
        } else if let Some((_, _, t)) = self
            .cmdline_left
            .as_ref()
            .filter(|(seq, cl, _)| *seq == self.msgs.seq && *cl == self.msgs.cleared)
        {
            wrap(&msg_cells(t), w)
                .into_iter()
                .map(|l| (l, Style::Plain, Vec::new()))
                .collect()
        } else {
            Vec::new()
        };
        let mut out: Vec<Vec<Span>> = lines
            .iter()
            .take(ch - 1)
            .map(|(l, style, r)| self.msg_line_spans(l, *style, r))
            .collect();
        out.resize(ch - 1, Vec::new());
        let last = lines.get(ch - 1).cloned();
        out.push(self.message_row_of(w, has_status, Some(last)));
        out
    }

    /// `message_row` with the last row of the message given (`Some`: none when the message ends above it) instead of the message.
    fn message_row_of(
        &mut self,
        w: usize,
        has_status: bool,
        part: Option<Option<(String, Style, MsgRuns)>>,
    ) -> Vec<Span> {
        let has_msg = part
            .as_ref()
            .map_or(!self.msgs.text().is_empty(), Option::is_some);
        let o = &self.buf.opts;
        let (style, left, sub) = if !has_msg {
            // With the language mappings in use the name of the keymap follows the mode (`get_keymap_str`).
            let lang = if self.win.opts.arabic {
                Some(" Arabic".to_string())
            } else {
                self.keymap_label().map(|l| format!(" ({l})"))
            };
            let lang = if matches!(self.mode, Mode::Insert) {
                let paste = if o.paste { " (paste)" } else { "" };
                lang.unwrap_or_default() + paste
            } else {
                String::new()
            };
            let mode = match self.mode {
                Mode::Insert if self.replacing == Some(super::replace::Replace::Virtual) => {
                    format!("-- VREPLACE{lang} --")
                }
                Mode::Insert if self.replacing.is_some() => format!("-- REPLACE{lang} --"),
                Mode::Insert => format!("-- INSERT{lang} --"),
                Mode::Visual(VKind::Char) if self.select => "-- SELECT --".to_string(),
                Mode::Visual(VKind::Line) if self.select => "-- SELECT LINE --".to_string(),
                Mode::Visual(VKind::Block) if self.select => "-- SELECT BLOCK --".to_string(),
                Mode::Visual(VKind::Char) => "-- VISUAL --".to_string(),
                Mode::Visual(VKind::Line) => "-- VISUAL LINE --".to_string(),
                Mode::Visual(VKind::Block) => "-- VISUAL BLOCK --".to_string(),
                _ => String::new(),
            };
            let rec = self
                .recording
                .map_or_else(String::new, |r| format!("recording @{r}"));
            // `showmode()` with `edit_submode`: "--", the name of the completion mode and what `ins_compl_show_statusmsg` says after it,
            // without the closing " --" (`'shortmess'` `c` leaves the name out).
            if let Some(submode) = self.compl.submode.as_deref().filter(|_| {
                o.showmode && !o.shortmess.contains('c') && matches!(self.mode, Mode::Insert)
            }) {
                // These messages can get long, avoid a wrap in a narrow window. Prefer showing edit_submode_extra.
                let mut left = "--".to_string();
                let mut tail = None;
                let pre = if self.compl.submode_pre {
                    " Adding"
                } else {
                    ""
                };
                let mut length = w as isize
                    - 3
                    - self
                        .compl
                        .extra
                        .as_ref()
                        .map_or(0, |(t, _)| str_width(t) as isize);
                if length > 0 {
                    length -= str_width(pre) as isize;
                    if length - str_width(submode) as isize > 0 {
                        left.push_str(pre);
                        left.push_str(submode);
                    }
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
                }
                (Style::ModeMsg, left, tail)
            } else {
                (
                    Style::ModeMsg,
                    format!("{}{rec}", if o.showmode { mode.as_str() } else { "" }),
                    None,
                )
            }
        } else if let Some(Some((l, st, _))) = &part {
            (*st, l.clone(), None)
        } else {
            (
                msg_style(self.msgs.level()),
                msg_cells(self.msgs.text()),
                None,
            )
        };
        // The command line typed last is still there while no message and no mode was written over it.
        let mut from_cmd = false;
        let (style, left) = if has_msg {
            (style, left)
        } else if !left.is_empty() || sub.is_some() {
            self.cmdline_left = None;
            (style, left)
        } else if let Some((_, _, text)) = self.cmdline_left.as_ref().filter(|(seq, cl, _)| {
            part.is_none() && *seq == self.msgs.seq && *cl == self.msgs.cleared
        }) {
            from_cmd = true;
            (Style::Plain, msg_cells(text))
        } else {
            (style, left)
        };
        // The runs of a message of one row in their own group (none for the mode), moved as `msg_cells` moved the text.
        let runs: MsgRuns = if let Some(p) = &part {
            p.as_ref().map_or_else(Vec::new, |l| l.2.clone())
        } else if self.msgs.text().is_empty()
            || self.msgs.text().contains('\n')
            || self.msgs.marks.is_empty()
        {
            Vec::new()
        } else {
            let line: MsgRuns = self
                .msgs
                .marks
                .iter()
                .filter(|m| m.0 == 0)
                .map(|m| (m.1.clone(), m.2))
                .collect();
            let (cells, runs) = msg_cells_marked(self.msgs.text(), &line);
            if cells == left { runs } else { Vec::new() }
        };
        // The pending keys and the ruler go where `comp_col` puts them, when the message leaves room.
        let (sc_col, _) = self.comp_col(w, has_status);
        let keys = if o.showcmd && o.showcmdloc == "last" {
            self.showcmd_text()
        } else {
            String::new()
        };
        // (Not while `:s///c` waits for its key: nothing is redrawn under its question.)
        let is_msg = (has_msg || from_cmd) && self.mode != Mode::Confirm;
        let mut right: Vec<(usize, Vec<Span>)> = Vec::new();
        if is_msg && self.msgs.sc_over == Some(self.msgs.seq) && str_width(&left) > sc_col {
            // A key of Normal mode found the message on the screen: the shown command was written over ten of its cells
            // (`display_showcmd`).
            let shown: String = take_cols(
                &[Span {
                    style: Style::Plain,
                    text: keys,
                }],
                0,
                SHOWCMD_COLS,
            )
            .into_iter()
            .map(|s| s.text)
            .collect();
            let pad = " ".repeat(SHOWCMD_COLS - str_width(&shown));
            right.push((
                sc_col,
                vec![Span {
                    style: Style::Plain,
                    text: shown + &pad,
                }],
            ));
        } else if !keys.is_empty() {
            right.push((
                sc_col,
                vec![Span {
                    style: Style::Plain,
                    text: keys,
                }],
            ));
        }
        if !has_status && let Some(r) = self.ruler_cells(w) {
            right.push(r);
        }
        if is_msg && (self.msgs.eos == Some(self.msgs.seq) || self.msgs.mode_delay.is_some()) {
            right.clear();
        }
        let mut spans = Vec::new();
        let lw = str_width(&left) + sub.as_ref().map_or(0, |(t, _)| str_width(t));
        let mut at = lw;
        let mut tail = Vec::new();
        for (col, sp) in &right {
            if *col < at + usize::from(at > 0) {
                tail.clear();
                if is_msg {
                    // A message that stays (a question and its answer) has them written over it, as the grid of Neovim does.
                    let text = fit(&left, w);
                    let have = str_width(text.trim_end_matches(' '));
                    let mut row = self.msg_line_spans(text.trim_end_matches(' '), style, &runs);
                    row.push(Span {
                        style: Style::Plain,
                        text: " ".repeat(w - have),
                    });
                    for (col, sp) in right {
                        let end = col + sp.iter().map(|s| str_width(&s.text)).sum::<usize>();
                        let mut next = take_cols(&row, 0, col);
                        next.extend(sp);
                        next.extend(take_cols(&row, end.min(w), w));
                        row = next;
                    }
                    return take_cols(&row, 0, w);
                }
                break;
            }
            tail.push(Span {
                style: Style::Plain,
                text: " ".repeat(col - at),
            });
            at = col + sp.iter().map(|s| str_width(&s.text)).sum::<usize>();
            tail.extend(sp.iter().cloned());
        }
        if let Some((text, st)) = sub {
            // The name of the completion mode and what follows it, in their own groups.
            let mut row = self.msg_line_spans(&left, style, &[]);
            row.push(Span { style: st, text });
            if tail.is_empty() {
                let have = str_width(&left) + row.last().map_or(0, |s| str_width(&s.text));
                row = take_cols(&row, 0, w);
                row.push(Span {
                    style,
                    text: " ".repeat(w.saturating_sub(have)),
                });
            }
            spans.extend(row);
            spans.extend(tail);
        } else if tail.is_empty() {
            // `msg_clr_eos`: the rest of the row is cleared, without the group of the message.
            let left = fit(&left, w);
            let text = left.trim_end_matches(' ');
            let have = str_width(text);
            spans.extend(self.msg_line_spans(text, style, &runs));
            if have < w {
                spans.push(Span {
                    style: Style::Plain,
                    text: " ".repeat(w - have),
                });
            }
        } else {
            spans.extend(self.msg_line_spans(&left, style, &runs));
            spans.extend(tail);
        }
        spans
    }

    /// A line of a message as spans: in the listing of `:highlight` the `xxx` after the name of a group is drawn with the group; the
    /// `runs` of the line (its bytes) in their own group, without the one of the message (`msg_puts_hl`).
    /// The rows of the message `text` (the current one, or its start), each with its level's style and its runs, cut at `w` cells.
    pub(super) fn msg_lines(&self, text: &str, w: usize) -> Vec<(String, Style, MsgRuns)> {
        if text.is_empty() {
            return Vec::new();
        }
        text.split('\n')
            .enumerate()
            .flat_map(|(i, part)| {
                let style = msg_style(self.msgs.line_level(i));
                let runs: MsgRuns = self
                    .msgs
                    .marks
                    .iter()
                    .filter(|m| m.0 == i)
                    .map(|m| (m.1.clone(), m.2))
                    .collect();
                if runs.is_empty() {
                    wrap(&msg_cells(part), w)
                        .into_iter()
                        .map(|l| (l, style, Vec::new()))
                        .collect::<Vec<_>>()
                } else {
                    let (cells, runs) = msg_cells_marked(part, &runs);
                    wrap_marked(&cells, w, &runs)
                        .into_iter()
                        .map(|(l, r)| (l, style, r))
                        .collect()
                }
            })
            .collect()
    }

    fn msg_line_spans(
        &self,
        line: &str,
        style: Style,
        runs: &[(std::ops::Range<usize>, MsgHl)],
    ) -> Vec<Span> {
        if !runs.is_empty() {
            let env = self.buf.opts.env();
            let mut out: Vec<Span> = Vec::new();
            let mut at = 0;
            for (r, g) in runs {
                let (s, e) = (r.start.min(line.len()), r.end.min(line.len()));
                if s < at || s >= e || !line.is_char_boundary(s) || !line.is_char_boundary(e) {
                    continue;
                }
                if s > at {
                    out.push(Span {
                        style,
                        text: line[at..s].into(),
                    });
                }
                let alt = hl::Env {
                    gui: !env.gui,
                    ..env
                };
                let planes = match *g {
                    MsgHl::Name(n) => self
                        .hl_groups
                        .style(n, env)
                        .zip(self.hl_groups.style(n, alt)),
                    MsgHl::Id(0) => None,
                    MsgHl::Id(id) => Some((
                        self.hl_groups.style_of_id(id, env),
                        self.hl_groups.style_of_id(id, alt),
                    )),
                };
                let st = planes.map_or(style, |(a, b)| Style::MsgGroup(a, b));
                out.push(Span {
                    style: st,
                    text: line[s..e].into(),
                });
                at = e;
            }
            if at < line.len() {
                out.push(Span {
                    style,
                    text: line[at..].into(),
                });
            }
            return out;
        }
        if self.msgs.hi_seq == self.msgs.seq
            && let Some(name) = line.split_whitespace().next()
            && let Some(p) = line
                .find("xxx")
                .filter(|&p| p > name.len() && line[name.len()..p].bytes().all(|b| b == b' '))
            && let Some(g) = self.hl_groups.style(name, self.buf.opts.env())
        {
            return vec![
                Span {
                    style,
                    text: line[..p].into(),
                },
                Span {
                    style: Style::Syntax(g),
                    text: "xxx".into(),
                },
                Span {
                    style,
                    text: line[p + 3..].into(),
                },
            ];
        }
        vec![Span {
            style,
            text: line.into(),
        }]
    }

    /// The pop-up menu (`pum_redraw`), as `(row, column, spans)` to lay over the rows: a space before the text, the text cut with a `>` when it does
    /// not fit and filled with spaces, the row of the selected item in `PmenuSel`.
    fn popup_draw(&self, nrows: usize) -> Vec<(usize, usize, Vec<Span>)> {
        let Some(p) = &self.popup else {
            return Vec::new();
        };
        (0..p.height)
            .filter(|i| p.row + i < nrows)
            .map(|i| {
                let text = &p.items[i];
                let cut = str_width(text) > p.width;
                let mut t = if p.rl {
                    // The text turned round, against the right edge; a cut item has the `<` on the left (`fcs_trunc`).
                    let rev: String = if cut {
                        format!(
                            "<{}",
                            fit(text, p.width.saturating_sub(1))
                                .chars()
                                .rev()
                                .collect::<String>()
                        )
                    } else {
                        fit(text, p.width).chars().rev().collect()
                    };
                    let mut t = format!(
                        "{}{rev}",
                        " ".repeat(p.width.saturating_sub(str_width(&rev)))
                    );
                    if p.extra_space {
                        t.push(' ');
                    }
                    t
                } else if cut {
                    format!("{}>", fit(text, p.width.saturating_sub(1)))
                } else {
                    fit(text, p.width)
                };
                if p.col > 0 && !p.rl {
                    t.insert(0, ' ');
                }
                let style = if p.sel == Some(i) {
                    Style::PmenuSel
                } else {
                    Style::Pmenu
                };
                (p.row + i, p.left, vec![Span { style, text: t }])
            })
            .collect()
    }

    /// The completion menu or the list of matches, as `(row, column, spans)` to lay over the rows
    /// of the frame; `cmd_start` is the first row of the command line.
    fn wild_draw(&mut self, w: usize, cmd_start: usize) -> Vec<(usize, usize, Vec<Span>)> {
        let o = &self.buf.opts;
        let (pum, pumheight, pumwidth) = (
            o.wildoptions.split(',').any(|x| x == "pum"),
            usize::try_from(o.pumheight).unwrap_or(0),
            usize::try_from(o.pumwidth).unwrap_or(0),
        );
        self.menu_hit.clear();
        let Mode::Command(line) = &self.mode else {
            return Vec::new();
        };
        let Some(wi) = self
            .wild
            .as_mut()
            .filter(|wi| (wi.menu || wi.list) && cmd_start > 0)
        else {
            return Vec::new();
        };
        let x_word = 1 + str_width(&line[..wi.start().min(line.len())]);
        let pad = |s: &str, n: usize| {
            let t = fit(s, n);
            format!("{t}{}", " ".repeat(n.saturating_sub(str_width(&t))))
        };
        let n = wi.items.len();
        if wi.list {
            let rows = match &wi.details {
                Some(d) => super::wild::listfiles_rows(&wi.items, d, w, cmd_start),
                None => super::wild::list_rows(&wi.items, w, cmd_start),
            };
            let k = rows.len();
            return rows
                .into_iter()
                .enumerate()
                .map(|(i, r)| {
                    (
                        cmd_start - k + i,
                        0,
                        vec![Span {
                            style: Style::Plain,
                            text: pad(&r, w),
                        }],
                    )
                })
                .collect();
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
            let mut spans = vec![Span {
                style: Style::Status,
                text: if wi.top > 0 { "< ".into() } else { "  ".into() },
            }];
            let (mut used, mut last) = (0, wi.top);
            for i in wi.top..n {
                if used + width(i) > room && i > wi.top {
                    break;
                }
                let style = if wi.sel == Some(i) {
                    Style::WildMenu
                } else {
                    Style::Status
                };
                let item = &wi.items[i];
                let text = if str_width(item) > room {
                    fit(item, room)
                } else {
                    item.clone()
                };
                let x0: usize = spans.iter().map(|s| str_width(&s.text)).sum();
                hits.push((y, x0, x0 + str_width(&text), i));
                spans.push(Span { style, text });
                spans.push(Span {
                    style: Style::Status,
                    text: "  ".into(),
                });
                used += width(i);
                last = i + 1;
            }
            let have: usize = spans.iter().map(|s| str_width(&s.text)).sum();
            spans.push(Span {
                style: Style::Status,
                text: pad(if last < n { ">" } else { "" }, w.saturating_sub(have)),
            });
            self.menu_hit = hits;
            return vec![(y, 0, spans)];
        }
        // The popup: above the command line, from the column of the word, scrolled to the selection.
        let h = n
            .min(if pumheight > 0 { pumheight } else { cmd_start })
            .min(cmd_start)
            .max(1);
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
        let body = (widest + 2)
            .max(pumwidth)
            .min(w.saturating_sub(usize::from(bar)).max(1));
        let width = body + usize::from(bar);
        let x = if x_word + width > w {
            w.saturating_sub(width)
        } else {
            x_word
        };
        let thumb_len = (h * h / n).max(1);
        let thumb = if n > h {
            wi.top * (h - thumb_len) / (n - h)
        } else {
            0
        };
        let hits: Vec<_> = (0..h)
            .map(|i| (cmd_start - h + i, x, x + body, wi.top + i))
            .collect();
        self.menu_hit = hits;
        (0..h)
            .map(|i| {
                let idx = wi.top + i;
                let style = if wi.sel == Some(idx) {
                    Style::PmenuSel
                } else {
                    Style::Pmenu
                };
                let mut spans = vec![Span {
                    style,
                    text: pad(&format!(" {} ", wi.items[idx]), body),
                }];
                if bar {
                    let on = (thumb..thumb + thumb_len).contains(&i);
                    spans.push(Span {
                        style: if on {
                            Style::PmenuThumb
                        } else {
                            Style::PmenuSbar
                        },
                        text: " ".into(),
                    });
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
        // The search left for the last key is made by this frame: `ui_flush` first, the command line as typed (see `may_do_incsearch`).
        if self.incsearch_postponed
            && matches!(self.mode, Mode::Search(_) | Mode::Command(_))
            && !self.char_avail()
            && self.flusher.is_some()
        {
            self.render_flush(out)?;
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

    /// `ui_flush`: the screen as the state has it now, with no preview made for it (`frame_now`).
    pub fn render_flush(&mut self, out: &mut impl Write) -> io::Result<()> {
        let (w, h) = crate::term::size()?;
        if self.shown.size != (w, h) {
            self.shown.reset((w, h));
        }
        let f = self.frame_now(w.into(), h.into());
        draw(&f, &mut self.shown, out)?;
        out.flush()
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
        // `screen_resize`, redrawing right now: the bound windows follow.
        if self.win.opts.scrollbind {
            self.do_check_scrollbind(true);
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
        let (margins, sync) = (
            self.shown.tui.has_left_and_right_margin_mode,
            self.shown.tui.has_sync_mode,
        );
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
    graphemes::col_of(
        &text.slice(ls..text.floor_char_boundary((start + 16).min(le))),
        start - ls,
    )
}

/// `win_col_off` for the number column: `number_width` (the digits of the last line, or of the window height for `'relativenumber'`
/// alone, at least `'numberwidth'` minus one) and the space after it; 0 without `'number'` and `'relativenumber'`.
pub(super) fn gutter_width(
    o: &super::options::WinOpts,
    lines: usize,
    rows: usize,
    sign_num: bool,
) -> usize {
    if !o.number && !o.relativenumber {
        return 0;
    }
    let lnum = if o.relativenumber && !o.number {
        rows
    } else {
        lines
    };
    let n = (lnum.max(1).ilog10() as usize + 1).max(o.numberwidth.saturating_sub(1));
    // With 'signcolumn' `number` and a sign to show the number column is at least two cells wide.
    (if n < 2 && sign_num { 2 } else { n }) + 1
}

/// vim `number`/`relativenumber`: both → absolute on the cursor line and distances elsewhere
/// (counts for `j`/`k`/`dj` read off the gutter); `number` → absolute; `relativenumber` → distances,
/// `0` on the cursor line. Distances never exceed `line_count`, so the column still fits (`'relativenumber'` alone: the distances are at most the window height).
#[cfg(test)]
pub(super) fn line_number(line: usize, cursor: usize, nu: bool, rnu: bool) -> usize {
    if !rnu || (nu && line == cursor) {
        line + 1
    } else {
        line.abs_diff(cursor)
    }
}

/// Screen cells of a char alone: tabs `ts`, control chars 1 (drawn as `?`), others by unicode-width
/// (0 for a combining mark; `graphemes::width` gives a cluster at least 1).
pub(super) fn cell_width(c: char, ts: usize) -> usize {
    match c {
        '\t' => ts,
        // ASCII is one cell, control chars included (drawn as `?`).
        c if c.is_ascii() => {
            if c.is_ascii_control() {
                if graphemes::uhex() { 4 } else { 2 }
            } else {
                1
            }
        }
        // `setcellwidths()` comes before the widths of Unicode (`utf_char2cells`).
        c if let Some(w) = graphemes::cell_override(c) => w,
        // The common wide chars (ideographs, kana, Hangul syllables) without the table lookup: it is
        // what a long CJK line pays per char (`wide_fast_path_agrees_with_unicode_width` checks the ranges).
        '\u{4E00}'..='\u{9FFF}'
        | '\u{3041}'..='\u{3096}'
        | '\u{30A1}'..='\u{30FA}'
        | '\u{AC00}'..='\u{D7A3}' => 2,
        // U+0080-U+009F are drawn as `<80>`, a char `utf_printable` refuses as `<200b>`.
        c if c.is_control() => 4,
        c if graphemes::transchar(c).is_some() => 6,
        c => graphemes::uni_cells(c),
    }
}

/// A match (search, window match, the `hl_group` of a mark) over the colors of the syntax `syn` (both planes): `win_line` combines the
/// syntax attribute under it (`hl_combine_attr(syntax_attr, search_attr)`), a group with only a background keeps the syntax foreground.
/// `hl_combine_attr(char_attr_base, hl_combine_attr(line_attr, search_attr))`: under a match the line attribute `line` goes over the colors
/// of the text `base` (`hl_combine_attr` is associative).
fn under_line(base: Option<SynColor>, line: Option<SynColor>) -> Option<SynColor> {
    line.map_or(base, |(ls, lh)| {
        Some(base.map_or((ls, lh), |(a, b)| (a.combine(ls), b.combine(lh))))
    })
}

pub(super) fn over_syntax(syn: Option<SynColor>, s: Style) -> Style {
    let Some((c, o)) = syn else { return s };
    let under = |u: Under| Style::DecorUnder(c, o, u);
    match s {
        Style::Match => under(Under::Match),
        Style::CurSearch => under(Under::CurSearch),
        Style::IncSearch => under(Under::IncSearch),
        Style::Substitute => under(Under::Substitute),
        Style::Dual(a, b) => Style::Dual(c.combine_gui(a), o.combine(b)),
        Style::DecorUnder(a, b, u) => Style::DecorUnder(c.combine_gui(a), o.combine(b), u),
        other => other,
    }
}

/// The Visual area over a cluster with the syntax colors `syn` and the match `m`: `win_line` combines the syntax under the match and the
/// area (`hl_combine_attr(char_attr_base, char_attr_pri)`).
/// The 'hlsearch' match shows in the area too; the match of 'incsearch' (`highlight_match`) and the preview of a substitution do not.
/// The line attribute of a cell (`line_attr`: a sign's `linehl`, `QuickFixLine`, a `CursorLine` with a foreground) and the groups of the
/// search, which the Visual area puts under it (`hl_combine_attr(search_attr, hl_combine_attr(line_attr, area_attr))`).
#[derive(Clone, Copy)]
pub(super) struct LineAttr {
    pub line: SynColor,
    pub search: SynColor,
    pub cur_search: SynColor,
}

pub(super) fn visual_over(
    syn: Option<SynColor>,
    m: Option<Style>,
    line: Option<LineAttr>,
) -> Style {
    if let Some(l) = line {
        // `hl_combine_attr(char_attr_base, hl_combine_attr(search_attr, hl_combine_attr(line_attr, area_attr)))`: the match under the line
        // attribute, the area over both (the match of 'incsearch' and the preview of a substitution are not shown).
        let base = syn.unwrap_or_default();
        let (a, b) = match m.map(|m| over_syntax(syn, m)) {
            Some(Style::Dual(a, b)) => (a, b),
            Some(Style::Match | Style::DecorUnder(_, _, Under::Match)) => (
                base.0.combine_gui(l.search.0),
                base.1.combine_gui(l.search.1),
            ),
            Some(Style::CurSearch | Style::DecorUnder(_, _, Under::CurSearch)) => (
                base.0.combine_gui(l.cur_search.0),
                base.1.combine_gui(l.cur_search.1),
            ),
            _ => base,
        };
        return Style::VisualOver(a.combine(l.line.0), b.combine(l.line.1));
    }
    let (c, o) = syn.unwrap_or_default();
    match m.map(|m| over_syntax(syn, m)) {
        Some(Style::Match) => Style::DecorVisual(c, o, Under::Match),
        Some(Style::CurSearch) => Style::DecorVisual(c, o, Under::CurSearch),
        Some(Style::Dual(a, b)) => Style::VisualOver(a, b),
        Some(Style::DecorUnder(a, b, u))
            if matches!(u, Under::Match | Under::CurSearch)
                || !matches!(m, Some(Style::IncSearch | Style::Substitute)) =>
        {
            Style::DecorVisual(a, b, u)
        }
        _ if syn.is_some() => Style::VisualOver(c, o),
        _ => Style::Reverse,
    }
}

/// The style of the line break is one of the area (`area_over`), which draws it as a cell (`win_line`: "do at least one character").
fn area_cell(st: Style) -> bool {
    matches!(
        st,
        Style::Reverse | Style::VisualOver(..) | Style::DecorVisual(..) | Style::IncSearch
    )
}

/// The area over a cluster: the Visual one (`visual_over`), or the match `:s///c` asks about (`confirm`), which is `IncSearch` over the
/// syntax and nothing else (`highlight_match`: `vi_attr` is `HLF_I`, the search does not show in it).
pub(super) fn area_over(
    confirm: bool,
    syn: Option<SynColor>,
    m: Option<Style>,
    line: Option<LineAttr>,
) -> Style {
    if confirm {
        over_syntax(under_line(syn, line.map(|l| l.line)), Style::IncSearch)
    } else {
        visual_over(syn, m, line)
    }
}

/// The style of cluster `i` of a line (the selection over search matches over the syntax) and where its run ends, past which it may
/// change: the same as `style_at` of `window_rows_once` without a Visual block, a run at a time.
pub(super) fn style_run(
    i: usize,
    sel: &Range<usize>,
    matches: &[(Range<usize>, Style)],
    syntax: &[Option<SynColor>],
    line: Option<LineAttr>,
    confirm: bool,
) -> (Style, usize) {
    if sel.contains(&i) {
        // The colors of a window match under the area are in its cells too; the run ends where the match starts or ends.
        let color = syntax.get(i).copied().flatten();
        let (style, limit) = match matches.get(matches.partition_point(|(r, _)| r.end <= i)) {
            Some((r, s)) if r.start <= i => (area_over(confirm, color, Some(*s), line), r.end),
            Some((r, _)) => (area_over(confirm, color, None, line), r.start),
            None => (area_over(confirm, color, None, line), usize::MAX),
        };
        // (The run ends where the syntax changes too.)
        let same = syntax.get(i..).map_or(usize::MAX, |rest| {
            rest.iter().take_while(|c| **c == color).count().max(1)
        });
        return (style, sel.end.min(limit).min(i.saturating_add(same)));
    }
    // The selection starts ahead.
    let mut end = if i < sel.start && sel.start < sel.end {
        sel.start
    } else {
        usize::MAX
    };
    let at = matches.partition_point(|(r, _)| r.end <= i);
    match matches.get(at) {
        Some((r, s)) if r.start <= i => {
            // (The run ends where the syntax under the match changes too.)
            let color = syntax.get(i).copied().flatten();
            let same = syntax.get(i..).map_or(usize::MAX, |rest| {
                rest.iter().take_while(|c| **c == color).count().max(1)
            });
            (
                over_syntax(under_line(color, line.map(|l| l.line)), *s),
                end.min(r.end).min(i.saturating_add(same)),
            )
        }
        next => {
            if let Some((r, _)) = next {
                end = end.min(r.start);
            }
            let color = syntax.get(i).copied().flatten();
            // The run of the same syntax style; past the styles everything is plain.
            let same = syntax
                .get(i..)
                .map_or(0, |rest| rest.iter().take_while(|c| **c == color).count());
            if i + same < syntax.len() || color.is_some() {
                end = end.min(i + same.max(1));
            }
            (color.map_or(Style::Plain, |(a, b)| Style::Code(a, b)), end)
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
fn ascii_row_spans(
    line: &str,
    vcol0: usize,
    runs: &dyn Fn(usize) -> (Style, usize),
    style_at: &dyn Fn(usize, usize, usize) -> Style,
    left: usize,
    right: usize,
    last: bool,
) -> Vec<Span> {
    let mut spans: Vec<Span> = Vec::new();
    // The bytes whose cell is inside the window: `left <= vcol0 + i < right`.
    let hi = right.saturating_sub(vcol0).min(line.len());
    let mut i = left.saturating_sub(vcol0);
    while i < hi {
        let (style, end) = runs(i);
        let end = end.clamp(i + 1, hi);
        match spans.last_mut() {
            Some(s) if s.style == style => s.text.push_str(&line[i..end]),
            _ => spans.push(Span {
                style,
                text: line[i..end].to_string(),
            }),
        }
        i = end;
    }
    // The line break shows as one cell after the last row of the line when selected.
    let eol = style_at(line.len(), usize::MAX, usize::MAX);
    if last && (left..right).contains(&(vcol0 + line.len())) && area_cell(eol) {
        match spans.last_mut() {
            Some(s) if s.style == eol => s.text.push(' '),
            _ => spans.push(Span {
                style: eol,
                text: " ".into(),
            }),
        }
    }
    spans
}

/// The `style_at` query that asks whether a window match ends at a cluster.
const MATCH_END: (usize, usize) = (usize::MAX - 1, usize::MAX - 2);
/// The `style_at` query that asks whether the group of a cluster is the one of a mark's `hl_group` alone (answer `NonTextEdge`).
const DECOR_ONLY: (usize, usize) = (usize::MAX - 3, usize::MAX - 4);
/// The `style_at` query that asks whether a char drawn as cells of its own has its group over the colors of the cell (answer
/// `NonTextEdge`): a diff line out of a match (`hl_combine_attr(char_attr, extra_attr)` unless `search_attr_from_match`).
const DIFF_LINE: (usize, usize) = (usize::MAX - 5, usize::MAX - 6);

/// Cells of `line` between screen columns `left` and `left + width`, styled per cluster.
/// Tabs expand to spaces (`>` then spaces with `list`), control chars show as `?`, a cluster of no
/// width (a lone combining mark) is drawn on a space, and a wide cluster cut by the edge shows as
/// spaces.
/// `cc(cluster, x, style)` puts 'colorcolumn' and 'cursorcolumn' into the style of the cell at column `x` (`vcol_hlc`); `runs` is none
/// when it can.
#[allow(clippy::too_many_arguments)]
pub(super) fn row_spans(
    line: &str,
    whole: &str,
    base: usize,
    vcol0: usize,
    style_at: impl Fn(usize, usize, usize) -> Style,
    cc: &dyn Fn(usize, usize, Style) -> Style,
    runs: Option<&dyn Fn(usize) -> (Style, usize)>,
    left: usize,
    width: usize,
    tabs: graphemes::Tabs,
    wrap: graphemes::Wrap,
    last: bool,
    list: Option<&ListCtx>,
    rl: bool,
    conceal: Option<&ConcealRow>,
) -> Vec<Span> {
    if let Some(runs) = runs
        && list.is_none()
        && conceal.is_none()
        && wrap.plain()
        && tabs.inl.is_empty()
        && line.bytes().all(|b| (0x20..0x7f).contains(&b))
    {
        return ascii_row_spans(line, vcol0, runs, &style_at, left, left + width, last);
    }
    let mut spans: Vec<Span> = Vec::new();
    let (mut x, mut i) = (vcol0, 0);
    let right = left + width;
    let left_edge = left;
    // The row after the first starts with the text of 'showbreak' (drawn by the caller); the cells of the text begin after it.
    let left = if wrap.head() > 0 && left > 0 && !wrap.is_none() {
        left + wrap.head().min(width)
    } else {
        left
    };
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
            if spans.last().is_none_or(|s| s.style != Style::NonTextEdge) {
                spans.push(Span {
                    style: Style::NonTextEdge,
                    text: String::new(),
                });
            }
            // (`\u{2}` is the `>` of the end of the text, `\u{3}` the `<` of its start.)
            spans.last_mut().expect("just pushed").text.push('\u{2}');
            return false;
        }
        if let Glyph::Cells(t, over) = &glyph {
            // `^A`, `<80>`, a Tab with 'list' (the chars of 'listchars'): a cell of the text each, so a cut shows what is left of it. The
            // group of the chars wins over the highlight of the text, but for a selection or a match.
            for x in start..end {
                let base = style_at(i, x, x + 1);
                let style = match over {
                    Some(o)
                        if base == Style::Plain
                            || (matches!(base, Style::Code(..))
                                && style_at(i, DECOR_ONLY.0, DECOR_ONLY.1)
                                    != Style::NonTextEdge) =>
                    {
                        *o
                    }
                    Some(o) => match (Under::of(base), Top::of(*o)) {
                        (Some(u), Some(t)) => Style::Over(u, t),
                        (None, Some(t))
                            if style_at(i, DIFF_LINE.0, DIFF_LINE.1) == Style::NonTextEdge =>
                        {
                            match base {
                                Style::Dual(a, b) | Style::Virt(a, b) => Style::DecorOver(a, b, t),
                                _ => base,
                            }
                        }
                        (None, Some(t))
                            if style_at(i, DECOR_ONLY.0, DECOR_ONLY.1) == Style::NonTextEdge =>
                        {
                            match base {
                                Style::Code(a, b) => Style::DecorOver(a, b, t),
                                _ => base,
                            }
                        }
                        _ => base,
                    },
                    None => base,
                };
                let style = cc(i, x, style);
                if spans.last().is_none_or(|s| s.style != style) {
                    spans.push(Span {
                        style,
                        text: String::new(),
                    });
                }
                // What is left of a char that a row ends in the middle of is drawn after the head of the next row (`n_extra` goes on after
                // 'showbreak'): the cells of the head are not cells of the char.
                let crossed = if wrap.is_none() {
                    0
                } else {
                    wrap.row_of(x).saturating_sub(wrap.row_of(x0))
                };
                let idx = (x - x0).saturating_sub(wrap.head() * crossed);
                spans
                    .last_mut()
                    .expect("just pushed")
                    .text
                    .push(t.chars().nth(idx).unwrap_or(' '));
            }
            return true;
        }
        if let Glyph::Tab = glyph {
            // A Tab is drawn cell by cell: a Visual block may cover only some of its cells.
            for x in start..end {
                let style = cc(i, x, style_at(i, x, x + 1));
                if spans.last().is_none_or(|s| s.style != style) {
                    spans.push(Span {
                        style,
                        text: String::new(),
                    });
                }
                spans.last_mut().expect("just pushed").text.push(' ');
            }
            return true;
        }
        // The left edge of a 'nowrap' window cuts a wide char: its visible half is a `<` (`\u{3}`, a `>` in a 'rightleft' window).
        let cut_left = x0 < left
            && x1 - x0 == 2
            && end - start == 1
            && matches!(glyph, Glyph::Char(_) | Glyph::Str(_));
        // The `>` a wide char leaves at the end of a row and the `<` of the left edge are `NonText`.
        let raw = if matches!(glyph, Glyph::Filler) || cut_left {
            Style::NonTextEdge
        } else {
            style_at(i, x0, x1)
        };
        // (The column of a char is the one of its first cell, the `>` of a wide char at the end of a row has its own.)
        let style = if raw == Style::NonTextEdge {
            if matches!(glyph, Glyph::Filler) {
                cc(i, x0, raw)
            } else {
                raw
            }
        } else {
            cc(i, x0, raw)
        };
        if spans.last().is_none_or(|s| s.style != style) {
            spans.push(Span {
                style,
                text: String::new(),
            });
        }
        let out = &mut spans.last_mut().expect("just pushed").text;
        let whole = start == x0 && end == x1;
        match glyph {
            Glyph::Filler => out.push('>'),
            _ if cut_left => out.push('\u{3}'),
            // (A char of 'breakat' that 'linebreak' gave the cells up to the end of the row is followed by blanks.)
            Glyph::Char(c) if start == x0 && end - start >= cell_width(c, tabs.ts) => {
                out.push(c);
                let blanks = (end - start).saturating_sub(cell_width(c, tabs.ts));
                if blanks == 0 {
                    return true;
                }
                // The blanks are not in a match that ends at the char (`on_last_col`), as the cells of `Item::TabCell`.
                let next = style_at(i + 1, x1, x1 + 1);
                let blank = if matches!(
                    raw,
                    Style::Code(..)
                        | Style::Dual(..)
                        | Style::Match
                        | Style::CurSearch
                        | Style::IncSearch
                ) && style_at(i, DECOR_ONLY.0, DECOR_ONLY.1) != Style::NonTextEdge
                    && (next != raw || style_at(i, MATCH_END.0, MATCH_END.1) == Style::NonTextEdge)
                {
                    Style::Plain
                } else {
                    raw
                };
                // (Each blank is a cell of its own column.)
                for x in end - blanks..end {
                    let st = cc(i, x, blank);
                    match spans.last_mut() {
                        Some(l) if l.style == st => l.text.push(' '),
                        _ => spans.push(Span {
                            style: st,
                            text: " ".into(),
                        }),
                    }
                }
            }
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
    let mut more = false;
    // `win_line` draws a Tab at the start of a row (after the 'breakindent' and 'showbreak' cells) with the padding of the column it is then
    // at, not of the one `charsize_regular` counted: the text after it is where the drawing puts it (`drift`).
    let mut drift: isize = 0;
    // The cells come from the whole line: 'linebreak' looks at the word after a blank, and 'breakindent' at the start of the line.
    let mut cluster_cells =
        graphemes::cells(whole, base, vcol0, tabs, wrap, base + line.len()).peekable();
    // The clusters of the row: with text hidden the right edge is not reached where it would be, the clusters of the next row must not be drawn.
    let row_clusters = conceal.map(|_| graphemes::count(line));
    while let Some(c) = cluster_cells.next() {
        if row_clusters.is_some_and(|n| i >= n) {
            break;
        }
        let g = &whole[c.a..c.e];
        let mut chars = g.chars();
        let virt = c.vleft + c.vright;
        let (mut cw, mut at) = if virt > 0 {
            (c.own, c.end() - c.own)
        } else {
            (c.cells - c.head, c.start())
        };
        // The cells of the inline virtual text before the char: blanks here, painted over by the caller.
        // (With a `>` at the end of the row the char is on the next one: only the cells of the text are blanks here.)
        if virt > 0
            && !put(
                i,
                c.start(),
                if c.filler > 0 { virt } else { at - c.start() },
                Glyph::Tab,
            )
        {
            more = true;
            break;
        }
        // (A Tab at the start of a row is drawn sized before the row's 'showbreak' and 'breakindent', as `charsize_regular` counts it.)
        // (What is left of a 'nowrap' window is skipped before anything is hidden: its cells do not move the text after them.)
        if let Some(cc) = conceal.filter(|_| c.end() > left_edge) {
            let natural = (c.cells - c.head) as isize;
            if let Some(replacement) = cc.conceal(i) {
                // Hidden: nothing, or the replacement in the first cell of the run; the text after it moves left.
                let here = (c.start() as isize + drift) as usize;
                if let Some(r) = replacement {
                    let rw = cell_width(r, tabs.ts).max(1);
                    if !put(i, here, rw, Glyph::Char(r)) {
                        more = true;
                        break;
                    }
                    drift += rw as isize - natural;
                } else {
                    drift -= natural;
                }
                (x, i) = ((c.end() as isize + drift) as usize, i + 1);
                more = cluster_cells.peek().is_some() || x > right;
                continue;
            }
            // A Tab after hidden text has the cells that were hidden, so that the text after it stays where it was (`fix_for_boguscols`).
            if drift < 0 && whole.as_bytes().get(c.a) == Some(&b'\t') && !tabs.ctrl {
                cw += (-drift) as usize;
            }
        }
        at = (at as isize + drift) as usize;
        drift += cw as isize - (if virt > 0 { c.own } else { c.cells - c.head }) as isize;
        let mut glyph = match (chars.next(), chars.next()) {
            (Some('\t'), None) if tabs.ctrl => Glyph::Cells("^I".into(), Some(Style::SpecialKey)),
            (Some('\t'), None) => Glyph::Tab,
            // (In a 'rightleft' window the `<xx>` is written backwards, so that the row mirrored shows it as it is: `rl_mirror_ascii`.)
            _ if g.chars().next().and_then(graphemes::transchar).is_some() => {
                let t = g
                    .chars()
                    .next()
                    .and_then(graphemes::transchar)
                    .expect("checked");
                Glyph::Cells(
                    if rl && t.starts_with('<') {
                        t.chars().rev().collect()
                    } else {
                        t
                    },
                    Some(Style::SpecialKey),
                )
            }
            (Some(ch), None) if cell_width(ch, tabs.ts) > 0 => Glyph::Char(ch),
            _ => Glyph::Str(g),
        };
        if let Some(ctx) = list
            && let Some(listed) = ctx.glyph(g, c.a - base, cw)
        {
            glyph = listed;
        }
        // A wide char that would start in the last cell of a row leaves a `>` there and is drawn on the next row.
        if c.filler > 0
            && (!put(
                i,
                (c.vcol as isize + drift) as usize + virt,
                c.filler,
                Glyph::Filler,
            ) || drift != 0)
        {
            // (With hidden text before it the char would fit the row as drawn, but it is the first of the next one.)
            more = true;
            break;
        }
        // The cells 'linebreak' adds to a Tab go on as blanks of the text: only the cells up to the tabstop are the `tab` of 'listchars'.
        let natural = if g == "\t"
            && !tabs.ctrl
            && wrap.lbr != 0
            && c.head == 0
            && virt == 0
            && conceal.is_none()
        {
            tabs.pad(c.vcol).min(cw)
        } else {
            cw
        };
        if natural < cw
            && let Glyph::Cells(t, over) = &glyph
        {
            let head: String = t.chars().take(natural).collect();
            if !put(i, at, natural, Glyph::Cells(head, *over))
                || !put(i, at + natural, cw - natural, Glyph::Tab)
            {
                more = true;
                break;
            }
        } else if !put(i, at, cw, glyph) {
            more = true;
            break;
        }
        (x, i) = ((c.end() as isize + drift) as usize, i + 1);
        // The last cell of the row is `extends` when there is more text, or an `eol` to show.
        more = cluster_cells.peek().is_some()
            || (last && list.is_some_and(|l| l.lcs.eol.is_some()) && x >= right)
            || x > right;
    }
    // Inline virtual text at the end of the line: blanks where it goes, painted over by the caller.
    if last && !tabs.inl.is_empty() {
        let (vl, vr) = tabs.virt_at(whole.len());
        if vl + vr > 0 {
            let end_v = graphemes::cells(whole, 0, 0, tabs, wrap, usize::MAX)
                .last()
                .map_or(0, |c| c.end());
            put(i, end_v, vl + vr, Glyph::Tab);
            x = x.max(end_v + vl + vr);
        }
    }
    // The line break shows as one cell after the last row of the line when selected, or as the `eol` of 'listchars' with `list`.
    if last && x < right {
        if let Some(eol) = list.and_then(|l| l.lcs.eol) {
            put(i, x, 1, Glyph::Cells(eol.to_string(), Some(Style::NonText)));
        } else if area_cell(style_at(i, usize::MAX, usize::MAX)) {
            put(i, x, 1, Glyph::Char(' '));
        }
    }
    // 'nowrap': `precedes` stands for what is left of the window and `extends` for what is right of it (`win_line`).
    if let Some(l) = list.filter(|l| l.nowrap) {
        let used: usize = spans.iter().map(|s| str_width(&s.text)).sum();
        if let (Some(c), true) = (l.lcs.prec, left > 0 && used > 0) {
            replace_cell(&mut spans, 0, c);
        }
        // (Only a char that starts in the last cell is replaced: the right half of a wide char is not looked at.)
        let wide_end = {
            let mut x = 0;
            let mut wide = false;
            for sp in &spans {
                for g in graphemes::iter(&sp.text) {
                    let cw = graphemes::width(g, 1);
                    wide |= cw == 2 && x + 2 == width;
                    x += cw;
                }
            }
            wide
        };
        if let (Some(c), true) = (l.lcs.ext, more && used >= width && width > 0 && !wide_end) {
            replace_cell(&mut spans, width - 1, c);
        }
    }
    spans
}

/// The spans of a row `conceal::conceal_flow` made, colored by the cluster each cell belongs to.
/// `cc(cluster, x, style)` puts 'colorcolumn' and 'cursorcolumn' into the style of a cell at column `x0 + x` (the cells as shown: hidden
/// text takes none, `vcol_hlc`).
#[allow(clippy::too_many_arguments)]
fn conc_row_spans(
    items: &[conceal::Item],
    gap: Option<(Style, Style)>,
    s: &str,
    style_at: &dyn Fn(usize, usize, usize) -> Style,
    cc: &dyn Fn(usize, usize, Style) -> Style,
    x0: usize,
    list: Option<&ListCtx>,
    tabs: graphemes::Tabs,
    rl: bool,
    eol: Option<(usize, usize, &dyn Fn() -> bool)>,
    conceal_style: &dyn Fn(usize) -> Style,
) -> Vec<Span> {
    use conceal::Item;
    let mut spans: Vec<Span> = Vec::new();
    let mut push = |style: Style, text: &str| match spans.last_mut() {
        Some(l) if l.style == style => l.text.push_str(text),
        _ => spans.push(Span {
            style,
            text: text.to_string(),
        }),
    };
    // A char drawn as cells of its own ('listchars', `^A`, `<80>`): the group of the chars wins over the text, but for a selection or a match.
    let over_style = |i: usize, base: Style, over: Option<Style>| match over {
        Some(o)
            if base == Style::Plain
                || (matches!(base, Style::Code(..))
                    && style_at(i, DECOR_ONLY.0, DECOR_ONLY.1) != Style::NonTextEdge) =>
        {
            o
        }
        Some(o) => match (Under::of(base), Top::of(o)) {
            (Some(u), Some(t)) => Style::Over(u, t),
            (None, Some(t)) if style_at(i, DIFF_LINE.0, DIFF_LINE.1) == Style::NonTextEdge => {
                match base {
                    Style::Dual(a, b) | Style::Virt(a, b) => Style::DecorOver(a, b, t),
                    _ => base,
                }
            }
            (None, Some(t)) if style_at(i, DECOR_ONLY.0, DECOR_ONLY.1) == Style::NonTextEdge => {
                match base {
                    Style::Code(a, b) => Style::DecorOver(a, b, t),
                    _ => base,
                }
            }
            _ => base,
        },
        None => base,
    };
    let mut x = 0;
    // The cells of the text itself (`wlv.vcol`), which the cursor cell and the area are in: hidden text does not move them.
    let nat: Vec<usize> = graphemes::cells(s, 0, 0, tabs, graphemes::Wrap::NONE, usize::MAX)
        .map(|c| c.vcol)
        .collect();
    let nv = |i: usize, k: usize| nat.get(i).copied().unwrap_or(0) + k;
    for it in items {
        match it {
            Item::Head(t) => {
                for g in graphemes::iter(t) {
                    push(
                        cc(usize::MAX, x0 + x, gap.map_or(Style::NonText, |g| g.1)),
                        g,
                    );
                    x += str_width(g);
                }
            }
            Item::Indent(n) => {
                for _ in 0..*n {
                    push(
                        cc(usize::MAX, x0 + x, gap.map_or(Style::Plain, |g| g.0)),
                        " ",
                    );
                    x += 1;
                }
            }
            Item::Text(i, r) => {
                let g = &s[r.clone()];
                let glyph = (g == "\t" && tabs.ctrl)
                    .then(|| Glyph::Cells("^I".into(), Some(Style::SpecialKey)))
                    .or_else(|| {
                        list.and_then(|l| l.glyph(g, r.start, graphemes::width(g, tabs.ts)))
                    })
                    .or_else(|| {
                        g.chars().next().and_then(graphemes::transchar).map(|t| {
                            Glyph::Cells(
                                if rl && t.starts_with('<') {
                                    t.chars().rev().collect()
                                } else {
                                    t
                                },
                                Some(Style::SpecialKey),
                            )
                        })
                    });
                if let Some(Glyph::Cells(t, over)) = glyph {
                    // (A char of 2 cells or more: the flow gives the others as `CtlCell`.)
                    let n = 1;
                    for ch in t.chars().take(n) {
                        push(
                            cc(
                                *i,
                                x0 + x,
                                over_style(*i, style_at(*i, nv(*i, 0), nv(*i, 0) + 1), over),
                            ),
                            ch.encode_utf8(&mut [0; 4]),
                        );
                        x += 1;
                    }
                } else {
                    let cw = graphemes::width(g, tabs.ts).max(1);
                    push(cc(*i, x0 + x, style_at(*i, nv(*i, 0), nv(*i, 0) + cw)), g);
                    x += cw;
                }
            }
            Item::TabCell(i, k, n) => {
                // The cells of a Tab (`n` of them, this is the `k`th), or the blanks 'linebreak' adds to a char (`n` is 0).
                let at = items_tab_start(s, *i);
                if *n > 0 && at.is_some_and(|b| s.as_bytes()[b] == b'\t') {
                    let (ch, over) = match list.and_then(|l| l.glyph("\t", at.unwrap_or(0), *n)) {
                        Some(Glyph::Cells(t, o)) => (t.chars().nth(*k).unwrap_or(' '), o),
                        _ => (' ', None),
                    };
                    push(
                        cc(
                            *i,
                            x0 + x,
                            over_style(*i, style_at(*i, nv(*i, *k), nv(*i, *k) + 1), over),
                        ),
                        ch.encode_utf8(&mut [0; 4]),
                    );
                } else {
                    // The cells 'linebreak' adds after a blank: where the match ends at the blank they are not in it (`on_last_col`).
                    let here = style_at(*i, nv(*i, 1), nv(*i, 2));
                    let next = style_at(*i + 1, nv(*i + 1, 0), nv(*i + 1, 1));
                    let blank = if matches!(
                        here,
                        Style::Code(..)
                            | Style::Dual(..)
                            | Style::Match
                            | Style::CurSearch
                            | Style::IncSearch
                    ) && style_at(*i, DECOR_ONLY.0, DECOR_ONLY.1)
                        != Style::NonTextEdge
                        && (next != here
                            || style_at(*i, MATCH_END.0, MATCH_END.1) == Style::NonTextEdge)
                    {
                        Style::Plain
                    } else {
                        here
                    };
                    push(cc(*i, x0 + x, blank), " ");
                }
                x += 1;
            }
            Item::CtlCell(i, k) => {
                let g = cluster_at(s, *i).map(|r| &s[r]).unwrap_or(" ");
                let glyph = (g == "\t" && tabs.ctrl)
                    .then(|| Glyph::Cells("^I".into(), Some(Style::SpecialKey)))
                    .or_else(|| {
                        list.and_then(|l| {
                            l.glyph(
                                g,
                                cluster_at(s, *i).map_or(0, |r| r.start),
                                graphemes::width(g, tabs.ts),
                            )
                        })
                    })
                    .or_else(|| {
                        g.chars().next().and_then(graphemes::transchar).map(|t| {
                            Glyph::Cells(
                                if rl && t.starts_with('<') {
                                    t.chars().rev().collect()
                                } else {
                                    t
                                },
                                Some(Style::SpecialKey),
                            )
                        })
                    });
                let (ch, over) = match glyph {
                    Some(Glyph::Cells(t, o)) => (t.chars().nth(*k).unwrap_or(' '), o),
                    _ => (' ', None),
                };
                push(
                    cc(
                        *i,
                        x0 + x,
                        over_style(*i, style_at(*i, nv(*i, *k), nv(*i, *k) + 1), over),
                    ),
                    ch.encode_utf8(&mut [0; 4]),
                );
                x += 1;
            }
            Item::Repl(i, c) => {
                // `win_line` gives the replacement the `Conceal` group alone (`wlv.char_attr = conceal_attr`, the group of the mark when it has one): not the selection or a match.
                let cw = cell_width(*c, tabs.ts).max(1);
                push(
                    cc(*i, x0 + x, conceal_style(*i)),
                    c.encode_utf8(&mut [0; 4]),
                );
                x += cw;
            }
            Item::Filler => {
                push(Style::NonTextEdge, ">");
                x += 1;
            }
            Item::Left => {
                push(Style::NonTextEdge, "\u{3}");
                x += 1;
            }
            Item::Eol => {
                if let Some(e) = list.and_then(|l| l.lcs.eol) {
                    push(
                        cc(usize::MAX, x0 + x, Style::NonText),
                        e.encode_utf8(&mut [0; 4]),
                    );
                }
                x += 1;
            }
        }
    }
    // The line break of the last row is a cell of the area as in `row_spans` (`win_line`: "Invert at least one char"), unless the `eol` of
    // 'listchars' stands there. A conceal that goes on past the end of the line leaves its `conceal_attr` in the cell (`decor_conceal` at
    // the NUL). A row that fills the window has its last cell colored instead ("just overwrite that one").
    if let Some((len, w, nul_hidden)) =
        eol.filter(|_| !items.iter().any(|it| matches!(it, Item::Eol)))
    {
        let st = style_at(len, usize::MAX, usize::MAX);
        if area_cell(st) {
            let st = if nul_hidden() {
                conceal_style(len.saturating_sub(1))
            } else {
                st
            };
            if x < w {
                push(st, " ");
            } else if let Some(last) = spans.last_mut() {
                // (The cell keeps its char: only its attribute is the one of the line break.)
                let g = graphemes::iter(&last.text)
                    .next_back()
                    .unwrap_or("")
                    .to_string();
                last.text.truncate(last.text.len() - g.len());
                if last.text.is_empty() {
                    spans.pop();
                }
                spans.push(Span { style: st, text: g });
            }
        }
    }
    spans
}

/// `spans` with the style of each cluster given by `f(x, style)`, `x` its column from `x0` (of its first cell).
fn restyle_cells(spans: &[Span], x0: usize, f: impl Fn(usize, Style) -> Style) -> Vec<Span> {
    let mut out: Vec<Span> = Vec::new();
    let mut x = x0;
    for sp in spans {
        // (`\u{2}` and `\u{3}` stand for the `>` and `<` of an edge: one cell each.)
        for g in graphemes::iter(&sp.text) {
            let st = f(x, sp.style);
            match out.last_mut() {
                Some(l) if l.style == st => l.text.push_str(g),
                _ => out.push(Span {
                    style: st,
                    text: g.to_string(),
                }),
            }
            x += if matches!(g, "\u{2}" | "\u{3}") {
                1
            } else {
                str_width(g)
            };
        }
    }
    out
}

/// The byte range of the cluster number `i` of `s`.
fn cluster_at(s: &str, i: usize) -> Option<Range<usize>> {
    graphemes::cells(
        s,
        0,
        0,
        graphemes::Tabs {
            ts: 8,
            vts: &[],
            ctrl: false,
            eol: false,
            inl: &[],
            conc: &[],
        },
        graphemes::Wrap::NONE,
        usize::MAX,
    )
    .nth(i)
    .map(|c| c.a..c.e)
}

/// The byte of the cluster number `i` of `s` (the clusters `graphemes::cells` gives), None past the end.
fn items_tab_start(s: &str, i: usize) -> Option<usize> {
    graphemes::cells(
        s,
        0,
        0,
        graphemes::Tabs {
            ts: 8,
            vts: &[],
            ctrl: false,
            eol: false,
            inl: &[],
            conc: &[],
        },
        graphemes::Wrap::NONE,
        usize::MAX,
    )
    .nth(i)
    .map(|c| c.a)
}

/// The cluster ranges per line of `lines` that the window match `m` (`matchadd()`, `:match`) covers.
pub(super) fn win_match_ranges(
    m: &super::script::hlfuncs::MatchItem,
    opts: &super::options::Options,
    text: &piece_tree::Text,
    lines: Range<usize>,
    deadline: std::time::Instant,
) -> Vec<Vec<Range<usize>>> {
    if m.pattern.is_some() {
        // (A match whose search ran past the time stops for this redraw: `shl->rm.regprog = NULL` until `init_search_hl`.)
        return match m.regex(opts) {
            Some(re) => search::visible_matches(text, &re, lines, deadline).0,
            None => vec![Vec::new(); lines.len()],
        };
    }
    let count = text.line_count();
    let pos = m
        .pos
        .iter()
        .take_while(|p| p.0 != 0)
        .filter(|p| p.0 as usize <= count)
        .map(|&(l, c, len)| {
            let (start, end) = (
                text.line_to_offset(l as usize - 1),
                text.line_end(l as usize - 1),
            );
            if c == 0 {
                start..end
            } else {
                (start + c as usize - 1).min(end)..(start + (c - 1 + len) as usize).min(end)
            }
        });
    let mut pos: Vec<_> = pos.filter(|r| !r.is_empty()).collect();
    pos.sort_by_key(|r| r.start);
    search::visible_ranges(text, pos, lines)
}

/// What a row needs of the line to draw it with 'list': the chars of 'listchars' and where the leading and trailing blanks are.
pub(super) struct ListCtx<'a> {
    pub lcs: &'a super::options::ListChars,
    whole: &'a str,
    /// The byte of `whole` the text of the row starts at.
    base: usize,
    /// `leadcol` of `win_line`: one past the first byte that is not blank, 0 for no leading blanks to look at.
    lead: usize,
    /// `trailcol`: the byte the trailing blanks start at (`usize::MAX`: none to look at).
    trail: usize,
    /// 'nowrap': `extends` and `precedes` are drawn.
    pub nowrap: bool,
    /// `extra_check`: some item of 'listchars' stands for a blank or a no-break space; without one the blanks are not looked at.
    extra: bool,
}

impl<'a> ListCtx<'a> {
    pub fn new(
        lcs: &'a super::options::ListChars,
        whole: &'a str,
        base: usize,
        nowrap: bool,
    ) -> Self {
        let white = |b: u8| b == b' ' || b == b'\t';
        let b = whole.as_bytes();
        let mut trail = usize::MAX;
        if lcs.trail.is_some() {
            trail = b.len();
            while trail > 0 && white(b[trail - 1]) {
                trail -= 1;
            }
        }
        let mut lead = 0;
        if lcs.lead.is_some() || !lcs.leadmultispace.is_empty() || lcs.leadtab.is_some() {
            let n = b.iter().take_while(|&&c| white(c)).count();
            // In a line full of blanks all of them are treated as trailing.
            lead = if n == b.len() { 0 } else { n + 1 };
        }
        let extra = lcs.space.is_some()
            || !lcs.multispace.is_empty()
            || !lcs.leadmultispace.is_empty()
            || lcs.trail.is_some()
            || lcs.lead.is_some()
            || lcs.nbsp.is_some();
        Self {
            lcs,
            whole,
            base,
            lead,
            trail,
            nowrap,
            extra,
        }
    }

    /// The cells the cluster `g` at byte `a` of the row is drawn as, when 'listchars' says so: a Tab, a blank, a no-break space.
    fn glyph(&self, g: &str, a: usize, cells: usize) -> Option<Glyph<'static>> {
        let l = self.lcs;
        let ws = Some(Style::Whitespace);
        let pos = self.base + a;
        let b = self.whole.as_bytes();
        let ch = g.chars().next()?;
        // `ptr` of `win_line` is past the char.
        let end = pos + g.len();
        if ch == '\t' && g.len() == 1 {
            let (c1, c2, c3) = (self.lead != 0 && end < self.lead)
                .then_some(l.leadtab)
                .flatten()
                .or(l.tab)?;
            let mut t = String::new();
            for k in 0..cells.max(1) {
                t.push(if cells <= 1 {
                    c3.unwrap_or(c1)
                } else if k == 0 {
                    c1
                } else if k + 1 == cells {
                    c3.unwrap_or(c2)
                } else {
                    c2
                });
            }
            return Some(Glyph::Cells(t, ws));
        }
        if !self.extra {
            return None;
        }
        if (ch == '\u{a0}' && g.len() == 2 || ch == '\u{202f}' && g.len() == 3)
            && let Some(n) = l.nbsp
        {
            return Some(Glyph::Cells(n.to_string(), ws));
        }
        if ch != ' ' || g.len() != 1 {
            return None;
        }
        let in_multispace = b.get(pos + 1) == Some(&b' ') || (pos > 0 && b[pos - 1] == b' ');
        // The place in a run of blanks the 'multispace' items go by.
        let run = || {
            let mut s = pos;
            while s > 0 && b[s - 1] == b' ' {
                s -= 1;
            }
            pos - s
        };
        // An inner blank: `space`, or `multispace` for a run of them.
        if (l.space.is_some() || (in_multispace && !l.multispace.is_empty()))
            && end >= self.lead
            && end <= self.trail
        {
            let c = if in_multispace && !l.multispace.is_empty() {
                l.multispace[run() % l.multispace.len()]
            } else {
                l.space?
            };
            return Some(Glyph::Cells(c.to_string(), ws));
        }
        // A leading or trailing blank.
        if (self.trail != usize::MAX && end > self.trail) || (self.lead != 0 && end < self.lead) {
            let c = if self.lead != 0
                && in_multispace
                && end < self.lead
                && !l.leadmultispace.is_empty()
            {
                Some(l.leadmultispace[run() % l.leadmultispace.len()])
            } else if end > self.trail && l.trail.is_some() {
                l.trail
            } else if end < self.lead && l.lead.is_some() {
                l.lead
            } else if self.lead != 0 {
                l.space
            } else {
                None
            };
            // (The group of 'listchars' is there even when the blank itself stays one.)
            return Some(Glyph::Cells(c.unwrap_or(' ').to_string(), ws));
        }
        None
    }
}

/// `line_do_arabic_shape` of the cells of a screen row (`'rightleft'` has mirrored it, a wide char is its cell and an empty one): the cells that
/// hold Arabic letters take the forms of their place: a letter between the cell that follows it on the screen (the one before it in the text) and
/// the one that comes before it on the screen.
fn shape_cells(cells: &mut [(String, Style)]) {
    let two = |c: &str| {
        let mut it = c.chars();
        (
            it.next().map_or(0, |c| c as u32),
            it.next().map_or(0, |c| c as u32),
        )
    };
    // The first cell in the block (lead byte `0xD8` or `0xD9`).
    let Some(start) = cells.iter().position(|(c, _)| {
        c.chars()
            .next()
            .is_some_and(|c| matches!(c as u32, 0x600..=0x67f))
    }) else {
        return;
    };
    let mut c0prev = 0;
    let (mut c0, mut c1) = two(&cells[start].0);
    for i in start..cells.len() {
        let (c0next, c1next) = cells.get(i + 1).map_or((0, 0), |c| two(&c.0));
        if c0 & 0xFF00 == 0x0600 {
            let mut c1new = c1;
            let c0new = super::arabic::shape(c0, &mut c1new, c0next, c1next, c0prev);
            if c0new != c0 || c1new != c1 {
                let cp_len = |c: u32| {
                    if c == 0 {
                        0
                    } else {
                        char::from_u32(c).map_or(0, char::len_utf8)
                    }
                };
                let skip = cp_len(c0) + cp_len(c1);
                let mut new = String::new();
                new.extend(char::from_u32(c0new));
                if c1new != 0 {
                    new.extend(char::from_u32(c1new));
                }
                new.push_str(&cells[i].0[skip..]);
                cells[i].0 = new;
            }
        }
        (c0prev, c0, c1) = (c0, c0next, c1next);
    }
}

/// The cells of `row` (a wide char is its cell and an empty one) and back.
fn cells_of(row: &[Span]) -> Vec<(String, Style)> {
    let mut cells = Vec::new();
    for sp in row {
        for g in graphemes::iter(&sp.text) {
            cells.push((g.to_string(), sp.style));
            if graphemes::width(g, 1) == 2 {
                cells.push((String::new(), sp.style));
            }
        }
    }
    cells
}

fn spans_of(cells: Vec<(String, Style)>) -> Vec<Span> {
    let mut out: Vec<Span> = Vec::new();
    for (t, st) in cells {
        match out.last_mut() {
            Some(l) if l.style == st => l.text.push_str(&t),
            _ => out.push(Span { style: st, text: t }),
        }
    }
    out
}

/// `line_do_arabic_shape` of a row that was not mirrored.
fn arabic_shape_row(row: &mut Vec<Span>) {
    // Quickly skip over text that has nothing in the block: U+0600..=U+067F are the chars whose UTF-8 lead byte is 0xD8 or 0xD9.
    if !row
        .iter()
        .any(|s| memchr::memchr2(0xd8, 0xd9, s.text.as_bytes()).is_some())
    {
        return;
    }
    let mut cells = cells_of(row);
    shape_cells(&mut cells);
    *row = spans_of(cells);
}

/// `<<<` at the start of the first row when the top line is scrolled (`w_skipcol`), after the digits of the number with both 'number' and
/// 'relativenumber', in `NonText`; the second half of a wide char it breaks is a blank. Only the cells the row draws take it:
/// `wlv_put_linebuf` writes the marker into the line buffer and puts it up to `endcol`, where the text of a last row ends.
fn skipcol_marker(row: &mut Vec<Span>, w: usize, digits_stay: bool) {
    let endcol: usize = row.iter().map(|s| str_width(&s.text)).sum::<usize>().min(w);
    let mut off = 0;
    if digits_stay {
        let text: String = row.iter().flat_map(|s| s.text.chars()).take(w).collect();
        off = text.chars().take_while(char::is_ascii_digit).count();
    }
    if off >= endcol {
        return;
    }
    let n = 3.min(endcol - off);
    let mut out = take_cols(row, 0, off);
    out.push(Span {
        style: Style::NonText,
        text: "<".repeat(n),
    });
    out.extend(take_cols(row, off + n, w));
    *row = out;
}

/// The cell `at` of `spans` is `c` in `NonText` (a cell of a wide char it cuts is a blank).
fn replace_cell(spans: &mut Vec<Span>, at: usize, c: char) {
    let total: usize = spans.iter().map(|s| str_width(&s.text)).sum();
    let mut out = take_cols(spans, 0, at);
    out.push(Span {
        style: Style::NonText,
        text: c.to_string(),
    });
    out.extend(take_cols(spans, at + 1, total));
    *spans = out;
}

/// What `row_spans` draws for a cluster.
enum Glyph<'a> {
    Tab,
    /// The `>` that stands where a wide char did not fit at the end of a row.
    Filler,
    Char(char),
    Str(&'a str),
    /// Text drawn a char per cell (`transchar`, 'listchars'), in the group the second field says.
    Cells(String, Option<Style>),
}

/// Width of `s` as `fit` draws it (a tab as one cell, like a control char).
/// `compose_line` of a grid that blends (`grid->blending`): a cell whose group has `blend` is mixed with the cell under it
/// (`hl_blend_attrs`), and a blank of it shows the char under it (`thru`).
struct Blend<'a> {
    ui: &'a hl::Ui,
    alt: &'a hl::Ui,
    gui: bool,
    light: bool,
}

impl Blend<'_> {
    fn overlay(&self, row: &mut Vec<Span>, base: &[Span], x: usize, spans: Vec<Span>) {
        let mut cells = cells_of(row);
        let mut under = cells_of(base);
        let front = cells_of(&spans);
        if cells.len() < x + front.len() {
            cells.resize(x + front.len(), (" ".into(), Style::Plain));
        }
        if under.len() < x + front.len() {
            under.resize(x + front.len(), (" ".into(), Style::Plain));
        }
        let mut i = 0;
        while i < front.len() {
            let (ft, fs) = &front[i];
            let at = x + i;
            let fa = super::screen::plane(*fs, self.ui, false);
            let fb = super::screen::plane(*fs, self.alt, true);
            let ratio = fa.blend;
            if ratio <= 0 {
                cells[at] = front[i].clone();
                i += 1;
                continue;
            }
            let blank = |t: &str| t == " " || t == "\u{2800}";
            let wide = under.get(at + 1).is_some_and(|c| c.0.is_empty());
            let mut thru = blank(ft) && !under[at].0.is_empty();
            if wide {
                thru &= front.get(i + 1).is_some_and(|c| blank(&c.0));
            }
            let (bs, n) = (under[at].1, if wide && thru { 2 } else { 1 });
            let (ba, bb) = (
                super::screen::plane(bs, self.ui, false),
                super::screen::plane(bs, self.alt, true),
            );
            let (sa, sb) = (
                self.blend(ba, fa, ratio, thru, self.gui, self.ui),
                self.blend(bb, fb, ratio, thru, !self.gui, self.alt),
            );
            for k in 0..n {
                let text = if thru {
                    under[at + k].0.clone()
                } else {
                    front[i + k].0.clone()
                };
                cells[at + k] = (text, Style::Dual(sa, sb));
            }
            i += n;
        }
        *row = spans_of(cells);
    }

    /// `hl_blend_attrs` in one plane: the `gui` colors (`rgb_*`, with the default colors forced: `get_colors_force`) or the `cterm` ones.
    fn blend(
        &self,
        back: hl::Style,
        front: hl::Style,
        ratio: i16,
        thru: bool,
        gui: bool,
        ui: &hl::Ui,
    ) -> hl::Style {
        let r = i32::from(ratio);
        if !gui {
            // The `cterm` numbers are kept plus one, 0 for none (`sg_cterm_fg`), and blended as they are.
            let enc = |c: Option<hl::Color>| match c {
                Some(hl::Color::Ansi(n)) => i32::from(n) + 1,
                _ => 0,
            };
            let dec = |n: i32| (n > 0).then(|| hl::Color::Ansi((n - 1) as u8));
            return if thru {
                hl::Style {
                    fg: dec(rgb2cterm(rgb_blend(
                        r,
                        cterm2rgb(enc(back.fg)),
                        cterm2rgb(enc(front.bg)),
                    ))),
                    bg: front.bg,
                    attrs: back.attrs,
                    blend: -1,
                }
            } else {
                hl::Style { blend: -1, ..front }
            };
        }
        let rgb = |c: Option<hl::Color>, normal: Option<hl::Color>, default: i32| match c.or(normal)
        {
            Some(hl::Color::Rgb(r, g, b)) => {
                (i32::from(r) << 16) | (i32::from(g) << 8) | i32::from(b)
            }
            Some(hl::Color::Ansi(n)) => cterm2rgb(i32::from(n)),
            None => default,
        };
        let (dfg, dbg) = if self.light {
            (0, 0xFF_FFFF)
        } else {
            (0xFF_FFFF, 0)
        };
        let force = |s: hl::Style| {
            let (mut fg, mut bg) = (rgb(s.fg, ui.normal.fg, dfg), rgb(s.bg, ui.normal.bg, dbg));
            if s.attrs.has(hl::Attrs::REVERSE) {
                std::mem::swap(&mut fg, &mut bg);
            }
            (fg, bg, s.attrs.without(hl::Attrs::REVERSE))
        };
        let (bf, bb, battrs) = force(back);
        let (ff, fb, fattrs) = force(front);
        let col = |v: i32| Some(hl::Color::Rgb((v >> 16) as u8, (v >> 8) as u8, v as u8));
        let (fg, attrs) = if thru {
            (rgb_blend(r, bf, fb), battrs)
        } else {
            (rgb_blend(r / 2, bf, ff), fattrs)
        };
        let bg = if (r == 100 && back.bg.is_none()) || (back.bg.is_none() && front.bg.is_none()) {
            None
        } else {
            col(rgb_blend(r, bb, fb))
        };
        hl::Style {
            fg: col(fg),
            bg,
            attrs,
            blend: -1,
        }
    }
}

/// `rgb_blend`.
fn rgb_blend(ratio: i32, a: i32, b: i32) -> i32 {
    let ch = |v: i32, s: i32| (v >> s) & 0xFF;
    let mix = |s: i32| (ratio * ch(a, s) + (100 - ratio) * ch(b, s)) / 100;
    (mix(16) << 16) + (mix(8) << 8) + mix(0)
}

/// `hl_rgb2cterm_color`.
fn rgb2cterm(rgb: i32) -> i32 {
    let (r, g, b) = ((rgb >> 16) & 0xFF, (rgb >> 8) & 0xFF, rgb & 0xFF);
    (r * 6 / 256) * 36 + (g * 6 / 256) * 6 + (b * 6 / 256)
}

/// `hl_cterm2rgb_color`: xterm's colors.
fn cterm2rgb(nr: i32) -> i32 {
    const CUBE: [i32; 6] = [0x00, 0x5F, 0x87, 0xAF, 0xD7, 0xFF];
    const ANSI: [(i32, i32, i32); 16] = [
        (0, 0, 0),
        (224, 0, 0),
        (0, 224, 0),
        (224, 224, 0),
        (0, 0, 224),
        (224, 0, 224),
        (0, 224, 224),
        (224, 224, 224),
        (128, 128, 128),
        (255, 64, 64),
        (64, 255, 64),
        (255, 255, 64),
        (64, 64, 255),
        (255, 64, 255),
        (64, 255, 255),
        (255, 255, 255),
    ];
    let (r, g, b) = if nr < 0 {
        (0, 0, 0)
    } else if nr < 16 {
        ANSI[nr as usize]
    } else if nr < 232 {
        let i = nr - 16;
        (
            CUBE[(i / 36 % 6) as usize],
            CUBE[(i / 6 % 6) as usize],
            CUBE[(i % 6) as usize],
        )
    } else if nr < 256 {
        let v = 0x08 + (nr - 232) * 10;
        (v, v, v)
    } else {
        (0, 0, 0)
    };
    (r << 16) + (g << 8) + b
}

/// The cells of a cluster of a span: the `\u{2}` and `\u{3}` that stand for the `>` and `<` of a wide char cut by an edge are one cell each.
fn span_cw(g: &str) -> usize {
    if g == "\u{2}" || g == "\u{3}" {
        1
    } else {
        graphemes::width(g, 1)
    }
}

pub(super) fn str_width(s: &str) -> usize {
    // ASCII, control chars and tabs included, is one cell per byte here.
    if s.bytes().all(|b| (0x20..0x7f).contains(&b)) {
        s.len()
    } else {
        graphemes::iter(s).map(span_cw).sum()
    }
}

/// The spans of `row` between columns `from` and `to` (a wide cluster cut by an edge becomes spaces).
pub(super) fn take_cols(row: &[Span], from: usize, to: usize) -> Vec<Span> {
    let (mut out, mut x) = (Vec::new(), 0);
    for s in row {
        let mut text = String::new();
        for g in graphemes::iter(&s.text) {
            let cw = span_cw(g);
            let (a, b) = (x.max(from), (x + cw).min(to));
            if a < b {
                if b - a == cw {
                    text.push_str(g)
                } else {
                    text.push_str(&" ".repeat(b - a))
                }
            }
            x += cw;
        }
        if !text.is_empty() {
            out.push(Span {
                style: s.style,
                text,
            });
        }
    }
    out
}

/// `grid_line_mirror` of a row of `w` cells: the clusters in the other order, from the right edge; the row is cleared on the left.
fn mirror_row(row: Vec<Span>, w: usize, shape: bool, marker: Option<bool>) -> Vec<Span> {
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
    let mut out: Vec<(String, Style)> =
        (used..w).map(|_| (" ".to_string(), Style::Plain)).collect();
    for (g, style, cw) in cells.into_iter().rev() {
        out.push((g, style));
        if cw == 2 {
            out.push((String::new(), style));
        }
    }
    // `<<<` of a scrolled top line: in the cells of the row before they are shaped, as they are drawn (the digits of a number stay).
    if let Some(digits_stay) = marker {
        let off = if digits_stay {
            out.iter()
                .take_while(|(c, _)| c.len() == 1 && c.as_bytes()[0].is_ascii_digit())
                .count()
        } else {
            0
        };
        if off < w {
            let n = 3.min(w - off);
            for cell in &mut out[off..off + n] {
                *cell = ("<".into(), Style::NonText);
            }
            // The second half of a wide char that the marker cut is a blank.
            if let Some(next) = out.get_mut(off + n)
                && next.0.is_empty()
            {
                *next = (" ".into(), next.1);
            }
        }
    }
    // The cells are shaped as they are drawn, in the order they have on the screen.
    if shape {
        shape_cells(&mut out);
    }
    spans_of(out)
}

/// `rl_mirror_ascii` of the number of a line: its digits the other way round, as the row they are in is mirrored.
fn rl_digits(s: &str) -> String {
    let (lead, rest) = s.split_at(s.len() - s.trim_start().len());
    let digits = rest.trim_end();
    format!(
        "{lead}{}{}",
        digits.chars().rev().collect::<String>(),
        &rest[digits.len()..]
    )
}

/// Puts `spans` over the cells of `row` from column `x`.
fn overlay(row: &mut Vec<Span>, x: usize, spans: Vec<Span>) {
    let w: usize = spans.iter().map(|s| str_width(&s.text)).sum();
    let mut left = take_cols(row, 0, x);
    let have: usize = left.iter().map(|s| str_width(&s.text)).sum();
    if have < x {
        left.push(Span {
            style: Style::Plain,
            text: " ".repeat(x - have),
        });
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
            Some(c) if graphemes::transchar(c).is_some() => {
                out.push_str(&graphemes::transchar(c).expect("checked"))
            }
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
pub(super) fn msg_cells(line: &str) -> String {
    msg_cells_marked(line, &[]).0
}

/// `msg_cells` with `runs` over the bytes of `line`, moved to the bytes of the result: a cell keeps the group of the char written
/// there last, the blanks of a Tab the one of the Tab (`msg_puts_display` writes them with its attribute).
fn msg_cells_marked(line: &str, runs: &[(std::ops::Range<usize>, MsgHl)]) -> (String, MsgRuns) {
    if !line.contains(['\t', '\r']) {
        return (line.to_string(), runs.to_vec());
    }
    let group = |b: usize| runs.iter().find(|(r, _)| r.contains(&b)).map(|&(_, g)| g);
    let mut cells: Vec<(char, Option<MsgHl>)> = Vec::new();
    let mut col = 0;
    for (b, c) in line.char_indices() {
        match c {
            '\t' => {
                let to = (col / 8 + 1) * 8;
                while col < to {
                    if col >= cells.len() {
                        cells.push((' ', group(b)));
                    }
                    col += 1;
                }
            }
            '\r' => col = 0,
            c => {
                if col < cells.len() {
                    cells[col] = (c, group(b));
                } else {
                    cells.push((c, group(b)));
                }
                col += 1;
            }
        }
    }
    let (mut out, mut rr): (String, MsgRuns) = (String::new(), Vec::new());
    for (c, g) in cells {
        let start = out.len();
        out.push(c);
        if let Some(g) = g {
            match rr.last_mut() {
                Some((r, gr)) if r.end == start && *gr == g => r.end = out.len(),
                _ => rr.push((start..out.len(), g)),
            }
        }
    }
    (out, rr)
}

fn msg_style(level: Level) -> Style {
    match level {
        Level::Info => Style::Plain,
        Level::More => Style::MoreMsg,
        Level::Warning => Style::WarningMsg,
        Level::Error => Style::ErrorMsg,
    }
}

/// `s` cut into rows of at most `w` columns: at every newline and when a row is full.
/// The runs of a row of a message in their own group: bytes of the row, the group.
type MsgRuns = Vec<(std::ops::Range<usize>, MsgHl)>;
use super::messages::MsgHl;

/// `wrap` of one line of a message with `runs` over its bytes: each row with the runs moved to its own bytes (a char drawn as
/// `^X` keeps the group of the char).
fn wrap_marked(
    line: &str,
    w: usize,
    runs: &[(std::ops::Range<usize>, MsgHl)],
) -> Vec<(String, MsgRuns)> {
    let mut out = Vec::new();
    let (mut row, mut rr, mut x): (String, MsgRuns, usize) = (String::new(), Vec::new(), 0);
    let mut src = 0;
    for g in graphemes::iter(line) {
        let cw = if g == "\t" { 2 } else { graphemes::width(g, 1) };
        if x + cw > w && !row.is_empty() {
            out.push((mem::take(&mut row), mem::take(&mut rr)));
            x = 0;
        }
        x += cw;
        let start = row.len();
        match g.chars().next() {
            Some('\t') => row.push_str("^I"),
            Some(c) if graphemes::transchar(c).is_some() => {
                row.push_str(&graphemes::transchar(c).expect("checked"))
            }
            _ => row.push_str(g),
        }
        if let Some(&(_, group)) = runs.iter().find(|(r, _)| r.contains(&src)) {
            match rr.last_mut() {
                Some((r, gr)) if r.end == start && *gr == group => r.end = row.len(),
                _ => rr.push((start..row.len(), group)),
            }
        }
        src += g.len();
    }
    out.push((row, rr));
    out
}

/// The rows `text` takes in the message area `w` cells wide (`msg_lines` without the runs).
pub(super) fn msg_rows(text: &str, w: usize) -> usize {
    if text.is_empty() {
        return 0;
    }
    text.split('\n')
        .map(|part| wrap(&msg_cells(part), w).len())
        .sum()
}

/// The byte of `line` (no line break) where its last row in the message area `w` cells wide starts, as `wrap` cuts it; 0 for a line
/// with Tabs or carriage returns, whose cells are not its bytes.
pub(super) fn last_row_start(line: &str, w: usize) -> usize {
    if line.contains(['\t', '\r']) {
        return 0;
    }
    let (mut start, mut x, mut b) = (0, 0, 0);
    for g in graphemes::iter(line) {
        let cw = graphemes::width(g, 1);
        if x + cw > w && b > start {
            (start, x) = (b, 0);
        }
        x += cw;
        b += g.len();
    }
    start
}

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
                Some(c) if graphemes::transchar(c).is_some() => {
                    row.push_str(&graphemes::transchar(c).expect("checked"))
                }
                _ => row.push_str(g),
            }
        }
        out.push(row);
    }
    out
}

/// See `Editor::window_shape`.
pub(super) type WindowShape = (usize, usize, usize, usize, usize);

#[cfg(test)]
mod msg_tests {
    use super::MsgHl::Name;

    #[cfg_attr(
        miri,
        ignore = "safe message layout; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn runs_follow_the_cells_a_tab_and_a_carriage_return_move() {
        // "a\tB" with B marked: the Tab fills to column 8, B lands at byte 8.
        assert_eq!(
            super::msg_cells_marked("a\tB", &[(2..3, Name("X"))]),
            ("a       B".to_string(), vec![(8..9, Name("X"))])
        );
        // The blanks of a marked Tab carry its group; a carriage return writes over cells and their group.
        assert_eq!(
            super::msg_cells_marked("a\tb", &[(1..2, Name("T"))]),
            ("a       b".to_string(), vec![(1..8, Name("T"))])
        );
        assert_eq!(
            super::msg_cells_marked("XY\rz", &[(0..2, Name("G"))]),
            ("zY".to_string(), vec![(1..2, Name("G"))])
        );
        assert_eq!(
            super::msg_cells_marked("plain", &[(0..1, Name("G"))]),
            ("plain".to_string(), vec![(0..1, Name("G"))])
        );
    }
}
