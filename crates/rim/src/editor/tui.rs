//! The terminal side of drawing, a port of Neovim's TUI (`tui/tui.c` and `tui/ugrid.c`, v0.12): a grid of the cells the terminal shows,
//! lines of cells to put on it, scrolls of rectangles, and the cheapest way to get the cursor, the colors and the attributes where they
//! have to be, all by the capabilities of the terminal (`caps.rs`).
//!
//! Neovim's TUI has no idea what the editor did: it is told which cells to print (`raw_line`) and which rectangles moved
//! (`grid_scroll`), and it keeps its own grid (`UGrid`) so that what a terminal cannot scroll is drawn again from it (`invalidate`).

pub mod caps;
mod expand;

use std::{
    io::{self, Write},
    ops::Range,
    sync::atomic::{AtomicBool, Ordering},
};

/// A cursor color was set and the terminal has to be given its own back on the way out (`cursor_has_color` of `terminfo_stop`); read by
/// `TerminalGuard`, which has no access to the `Tui`.
pub static CURSOR_COLORED: AtomicBool = AtomicBool::new(false);

use super::highlight::{self as hl, Attrs};
use caps::{Cap, Caps};

/// A char (0: the right half of a wide char, which prints nothing), or `CLUSTER` and the index of a cluster of several.
pub type Schar = u32;
const CLUSTER: u32 = 0x8000_0000;

/// What a cell shows: `data` and the id of its colors and attributes in `Tui::attr`.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct UCell {
    pub data: Schar,
    pub attr: u32,
}

/// What an id of attributes stands for. `None` colors are the default ones (`Tui::clear_attrs`).
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Hash)]
pub struct HlAttrs {
    pub fg: Option<hl::Color>,
    pub bg: Option<hl::Color>,
    pub attrs: Attrs,
    /// Not drawn: what the same group is in the other color plane (the colors of `termguicolors` when it is off, the `cterm` ones when
    /// it is on). Neovim keeps both in an attribute, and two cells have one id of `screenattr()` only when both planes are the same.
    pub hidden: (Option<hl::Color>, Option<hl::Color>, Attrs),
    /// `hl_blend`, 0 for none (not drawn: there is no blending without 'winblend' and 'pumblend'), which tells attributes apart as Neovim
    /// does.
    pub blend: i32,
    /// `HL_GLOBAL` (`Style::Tag`), not drawn: it tells attributes apart as Neovim does.
    pub tag: u32,
}

/// The cells the terminal shows, and where its cursor is (`row` is -1 when that is not known).
struct UGrid {
    width: i32,
    height: i32,
    cells: Vec<UCell>,
    row: i32,
    col: i32,
}

impl UGrid {
    fn at(&self, row: i32, col: i32) -> &UCell {
        &self.cells[(row * self.width + col) as usize]
    }

    fn at_mut(&mut self, row: i32, col: i32) -> &mut UCell {
        &mut self.cells[(row * self.width + col) as usize]
    }

    fn clear_region(&mut self, top: i32, bot: i32, left: i32, right: i32, attr: u32) {
        for row in top..=bot {
            for col in left..=right {
                *self.at_mut(row, col) = UCell {
                    data: ' ' as u32,
                    attr,
                };
            }
        }
    }

    fn goto(&mut self, row: i32, col: i32) {
        (self.row, self.col) = (row, col);
    }

    /// `ugrid_scroll`: the rows `top..=bot` of the columns `left..=right` move up by `count` (down when negative).
    fn scroll(&mut self, top: i32, bot: i32, left: i32, right: i32, count: i32) {
        let (start, stop, step) = if count > 0 {
            (top, bot - count + 1, 1)
        } else {
            (bot, top - count - 1, -1)
        };
        let mut i = start;
        while i != stop {
            let (to, from) = (
                (i * self.width + left) as usize,
                ((i + count) * self.width + left) as usize,
            );
            self.cells
                .copy_within(from..from + (right - left + 1) as usize, to);
            i += step;
        }
    }
}

/// A region to draw again from the grid (`bot` and `right` are one past).
#[derive(Clone, Copy, Debug)]
struct Rect {
    top: i32,
    bot: i32,
    left: i32,
    right: i32,
}

pub struct Tui {
    pub caps: Caps,
    grid: UGrid,
    width: i32,
    height: i32,
    /// The colors and attributes by id; 0 is the default.
    attrs: Vec<HlAttrs>,
    /// The attributes `attr_id` was last asked for, and their id.
    last_attr: Option<(HlAttrs, u32)>,
    clusters: Vec<Box<str>>,
    /// What is used to clear: the default colors (`Normal`).
    clear_attrs: HlAttrs,
    /// The attributes the terminal is set to (-1: not known).
    print_attr_id: i32,
    default_attr: bool,
    can_clear_attr: bool,
    can_scroll: bool,
    can_change_scroll_region: bool,
    can_set_lr_margin: bool,
    can_erase_chars: bool,
    /// The terminal has left and right margins (`DECSLRM`), which a query at start found out.
    pub has_left_and_right_margin_mode: bool,
    /// The terminal has synchronized output (mode 2026).
    pub has_sync_mode: bool,
    invalid: Vec<Rect>,
    /// Where the cursor has to be after a flush.
    pub row: i32,
    pub col: i32,
    buf: Vec<u8>,
    is_invisible: bool,
    /// Whether the cursor is a bar, once written.
    cursor_style: Option<Option<super::cursor::Style>>,
    /// The cursor is hidden because the group of its mode is fully blended (`want_invisible`), and a color was set (`cursor_has_color`).
    want_invisible: bool,
    cursor_has_color: bool,
}

impl Tui {
    pub fn new(caps: Caps) -> Tui {
        let can_scroll = [
            Cap::DeleteLine,
            Cap::ParmDeleteLine,
            Cap::InsertLine,
            Cap::ParmInsertLine,
        ]
        .iter()
        .all(|&c| caps.get(c).is_some());
        let (csr, lr, ech) = (
            caps.get(Cap::ChangeScrollRegion).is_some(),
            caps.get(Cap::SetLrMargin).is_some(),
            caps.get(Cap::EraseChars).is_some(),
        );
        Tui {
            grid: UGrid {
                width: 0,
                height: 0,
                cells: Vec::new(),
                row: -1,
                col: 0,
            },
            width: 0,
            height: 0,
            attrs: vec![HlAttrs::default()],
            last_attr: None,
            clusters: Vec::new(),
            clear_attrs: HlAttrs::default(),
            print_attr_id: -1,
            default_attr: false,
            can_clear_attr: false,
            can_scroll,
            can_change_scroll_region: csr,
            can_set_lr_margin: lr,
            can_erase_chars: ech,
            has_left_and_right_margin_mode: false,
            has_sync_mode: false,
            invalid: Vec::new(),
            row: 0,
            col: 0,
            buf: Vec::new(),
            is_invisible: false,
            cursor_style: None,
            want_invisible: false,
            cursor_has_color: false,
            caps,
        }
    }

    // The ids the editor draws with.

    /// The id of `a` (`hl_attr_define`).
    pub fn attr_id(&mut self, a: HlAttrs) -> u32 {
        // The spans of a row repeat the attributes they just had (a run of one style, and the next row's start), and the table has
        // tens of entries to search.
        if let Some(&(last, id)) = self.last_attr.as_ref()
            && last == a
        {
            return id;
        }
        let id = match self.attrs.iter().rposition(|x| *x == a) {
            Some(i) => i as u32,
            None => {
                self.attrs.push(a);
                (self.attrs.len() - 1) as u32
            }
        };
        self.last_attr = Some((a, id));
        id
    }

    /// The chars `g` as a cell shows them.
    pub fn schar(&mut self, g: &str) -> Schar {
        let mut chars = g.chars();
        match (chars.next(), chars.next()) {
            (Some(c), None) => c as u32,
            _ => match self.clusters.iter().position(|c| &**c == g) {
                Some(i) => CLUSTER | i as u32,
                None => {
                    self.clusters.push(g.into());
                    CLUSTER | (self.clusters.len() - 1) as u32
                }
            },
        }
    }

    /// Clusters kept: when there are many the table starts again at the next clear.
    pub fn clusters(&self) -> usize {
        self.clusters.len()
    }

    pub(super) fn schar_str(&self, s: Schar) -> String {
        if s & CLUSTER != 0 {
            self.clusters[(s & !CLUSTER) as usize].to_string()
        } else {
            char::from_u32(s)
                .filter(|&c| c != '\0')
                .map(String::from)
                .unwrap_or_default()
        }
    }

    /// `tui_default_colors_set`.
    pub fn default_colors_set(&mut self, clear: HlAttrs) {
        self.clear_attrs = clear;
        self.print_attr_id = -1;
        self.invalidate(0, self.grid.height, 0, self.grid.width);
    }

    // Output.

    fn out(&mut self, s: &[u8]) {
        self.buf.extend_from_slice(s);
    }

    fn ti(&mut self, cap: Cap) {
        self.caps.format(cap, &[], &mut self.buf);
    }

    fn ti1(&mut self, cap: Cap, a: i32) {
        self.caps.format(cap, &[a], &mut self.buf);
    }

    fn ti2(&mut self, cap: Cap, a: i32, b: i32) {
        self.caps.format(cap, &[a, b], &mut self.buf);
    }

    /// Bytes for the terminal that are not a capability (the clipboard, OSC 52).
    pub fn raw(&mut self, s: &[u8]) {
        self.out(s);
    }

    fn attrs_differ(&self, id1: i32, id2: i32) -> bool {
        if id1 == id2 {
            false
        } else if id1 < 0 || id2 < 0 {
            true
        } else {
            self.attrs[id1 as usize] != self.attrs[id2 as usize]
        }
    }

    fn update_attrs(&mut self, attr_id: i32) {
        if !self.attrs_differ(attr_id, self.print_attr_id) {
            self.print_attr_id = attr_id;
            return;
        }
        self.print_attr_id = attr_id;
        let a = self.attrs[attr_id as usize];
        let (bold, italic, reverse, strikethrough) = (
            a.attrs.has(Attrs::BOLD),
            a.attrs.has(Attrs::ITALIC),
            a.attrs.has(Attrs::REVERSE),
            a.attrs.has(Attrs::STRIKETHROUGH),
        );
        let smulx = self.caps.get(Cap::SetUnderlineStyle).is_some();
        // Without extended underlines every kind of underline is a plain one.
        let (underline, undercurl) = if smulx {
            (a.attrs.has(Attrs::UNDERLINE), a.attrs.has(Attrs::UNDERCURL))
        } else {
            (
                a.attrs.has(Attrs::UNDERLINE) || a.attrs.has(Attrs::UNDERCURL),
                false,
            )
        };
        let has_any_underline = underline || undercurl;

        if self.caps.get(Cap::SetAttributes).is_some() {
            if bold || reverse || underline {
                // standout, underline, reverse, blink, dim, bold, blank, protect, alternate character set
                self.caps.format(
                    Cap::SetAttributes,
                    &[
                        0,
                        i32::from(underline),
                        i32::from(reverse),
                        0,
                        0,
                        i32::from(bold),
                        0,
                        0,
                        0,
                    ],
                    &mut self.buf,
                );
            } else if !self.default_attr {
                self.ti(Cap::ExitAttributeMode);
            }
        } else {
            if !self.default_attr {
                self.ti(Cap::ExitAttributeMode);
            }
            if bold {
                self.ti(Cap::EnterBoldMode);
            }
            if underline {
                self.ti(Cap::EnterUnderlineMode);
            }
            if reverse {
                self.ti(Cap::EnterReverseMode);
            }
        }
        if italic {
            self.ti(Cap::EnterItalicsMode);
        }
        if strikethrough {
            self.ti(Cap::EnterStrikethroughMode);
        }
        if smulx && undercurl {
            self.ti1(Cap::SetUnderlineStyle, 3);
        }

        let fg = a.fg.or(self.clear_attrs.fg);
        match fg {
            Some(hl::Color::Rgb(r, g, b)) => self.caps.format(
                Cap::SetRgbForeground,
                &[r.into(), g.into(), b.into()],
                &mut self.buf,
            ),
            Some(hl::Color::Ansi(n)) => self.ti1(Cap::SetAForeground, n.into()),
            None => {}
        }
        let bg = a.bg.or(self.clear_attrs.bg);
        match bg {
            Some(hl::Color::Rgb(r, g, b)) => self.caps.format(
                Cap::SetRgbBackground,
                &[r.into(), g.into(), b.into()],
                &mut self.buf,
            ),
            Some(hl::Color::Ansi(n)) => self.ti1(Cap::SetABackground, n.into()),
            None => {}
        }

        self.default_attr = fg.is_none()
            && bg.is_none()
            && !bold
            && !italic
            && !has_any_underline
            && !reverse
            && !strikethrough;
        // Non-BCE terminals can't clear with non-default background color. Some BCE terminals don't support attributes either, so don't
        // rely on it. But assume italic and bold has no effect if there is no text.
        self.can_clear_attr =
            !reverse && !has_any_underline && !strikethrough && (self.caps.bce || bg.is_none());
    }

    fn final_column_wrap(&mut self) {
        if self.grid.row != -1 && self.grid.col == self.width {
            self.grid.col = 0;
            if self.grid.row < self.height.min(self.grid.height - 1) {
                self.grid.row += 1;
            }
        }
    }

    /// It is undocumented, but in the majority of terminals and terminal emulators printing at the right margin does not cause an
    /// automatic wrap until the next character is printed, holding the cursor in place until then.
    fn print_cell(&mut self, s: &str, attr: u32) {
        if !self.caps.immediate_wrap_after_last_column {
            // Printing the next character finally advances the cursor.
            self.final_column_wrap();
        }
        self.update_attrs(attr as i32);
        self.out(s.as_bytes());
        self.grid.col += 1;
        if self.caps.immediate_wrap_after_last_column {
            // Printing at the right margin immediately advances the cursor.
            self.final_column_wrap();
        }
    }

    fn cheap_to_print(&self, row: i32, col: i32, next: i32) -> bool {
        for i in 0..next {
            let cell = self.grid.at(row, col + i);
            if self.attrs_differ(cell.attr as i32, self.print_attr_id) && self.default_attr {
                return false;
            }
            // Not ascii.
            if cell.data == 0 || cell.data >= 0x80 {
                return false;
            }
        }
        true
    }

    /// This optimizes several cases where it is cheaper to do something other than send a full cursor positioning control sequence.
    /// However, there are some further optimizations that may seem obvious but that will not work.
    ///
    /// We cannot use VT (ASCII 0/11) for moving the cursor up, because VT means move the cursor down on a DEC terminal. Similarly, on a
    /// DEC terminal FF (ASCII 0/12) means the same thing and does not mean home. VT, CVT, and TAB also stop at software-defined
    /// tabulation stops, not at a fixed set of row/column positions.
    fn cursor_goto(&mut self, row: i32, col: i32) {
        if row == self.grid.row && col == self.grid.col {
            return;
        }
        if row == 0 && col == 0 {
            self.ti(Cap::CursorHome);
            self.grid.goto(row, col);
            return;
        }
        if self.grid.row != -1 {
            let gcol = self.grid.col;
            let to_left_margin = if col == 0 {
                col != gcol
            } else if row != self.grid.row {
                false
            } else if col == 1 {
                gcol > 2 && self.cheap_to_print(self.grid.row, 0, col)
            } else if col == 2 {
                gcol > 5 && self.cheap_to_print(self.grid.row, 0, col)
            } else {
                false
            };
            if to_left_margin {
                // Motion to left margin from anywhere else, or CR + printing chars is even less expensive than using BSes or CUB.
                self.ti(Cap::CarriageReturn);
                self.grid.goto(self.grid.row, 0);
            }
            if row == self.grid.row {
                // Deferred right margin wrap terminals have inconsistent ideas about where the cursor actually is during a deferred wrap.
                // Relative motion calculations have OBOEs that cannot be compensated for, because two terminals that claim to be the same
                // will implement different cursor positioning rules.
                if col < self.grid.col
                    && (self.caps.immediate_wrap_after_last_column || self.grid.col < self.width)
                {
                    let n = self.grid.col - col;
                    if n <= 4 {
                        // This might be just BS, so it is considered really cheap.
                        for _ in 0..n {
                            self.ti(Cap::CursorLeft);
                        }
                    } else {
                        self.ti1(Cap::ParmLeftCursor, n);
                    }
                    self.grid.goto(row, col);
                    return;
                } else if col > self.grid.col {
                    let n = col - self.grid.col;
                    if n <= 2 {
                        for _ in 0..n {
                            self.ti(Cap::CursorRight);
                        }
                    } else {
                        self.ti1(Cap::ParmRightCursor, n);
                    }
                    self.grid.goto(row, col);
                    return;
                }
            }
            if col == self.grid.col {
                if row > self.grid.row {
                    let n = row - self.grid.row;
                    if n <= 4 {
                        // This might be just LF, so it is considered really cheap.
                        for _ in 0..n {
                            self.ti(Cap::CursorDown);
                        }
                    } else {
                        self.ti1(Cap::ParmDownCursor, n);
                    }
                    self.grid.goto(row, col);
                    return;
                } else if row < self.grid.row {
                    let n = self.grid.row - row;
                    if n <= 2 {
                        for _ in 0..n {
                            self.ti(Cap::CursorUp);
                        }
                    } else {
                        self.ti1(Cap::ParmUpCursor, n);
                    }
                    self.grid.goto(row, col);
                    return;
                }
            }
        }
        self.ti2(Cap::CursorAddress, row, col);
        self.grid.goto(row, col);
    }

    fn print_spaces(&mut self, width: i32) {
        self.buf.resize(self.buf.len() + width as usize, b' ');
        self.grid.col += width;
        if self.caps.immediate_wrap_after_last_column {
            // Printing at the right margin immediately advances the cursor.
            self.final_column_wrap();
        }
    }

    /// Move cursor to the position given by `row` and `col` and print the char in `cell`.
    // shortcut: chars of ambiguous width and `setcellwidths()` do not exist here, so the grid and the terminal never differ about the width of a char, when they do (`print_cell_at_pos` of Neovim)
    fn print_cell_at_pos(&mut self, row: i32, col: i32, cell: UCell) {
        if self.grid.row == -1 && cell.data == 0 {
            // If cursor needs repositioning and there is nothing to print, don't move cursor.
            return;
        }
        self.cursor_goto(row, col);
        let s = self.schar_str(cell.data);
        self.print_cell(&s, cell.attr);
    }

    /// Clears `top..bot` rows and `left..right` columns (one past) with the colors of `attr_id`.
    fn clear_region(&mut self, top: i32, bot: i32, left: i32, right: i32, attr_id: u32) {
        self.update_attrs(attr_id as i32);
        // Background is set to the default color and the right edge matches the screen end, try to use terminal codes for clearing the
        // requested area.
        if self.can_clear_attr && left == 0 && right == self.width && bot == self.height {
            if top == 0 {
                self.ti(Cap::ClearScreen);
                self.grid.goto(top, left);
            } else {
                self.cursor_goto(top, 0);
                self.ti(Cap::ClrEos);
            }
        } else {
            let width = right - left;
            // Iterate through each line and clear.
            for row in top..bot {
                self.cursor_goto(row, left);
                if self.can_clear_attr && right == self.width {
                    self.ti(Cap::ClrEol);
                } else if self.can_erase_chars && self.can_clear_attr && width >= 5 {
                    self.ti1(Cap::EraseChars, width);
                } else {
                    self.print_spaces(width);
                }
            }
        }
    }

    fn set_scroll_region(&mut self, top: i32, bot: i32, left: i32, right: i32) {
        self.ti2(Cap::ChangeScrollRegion, top, bot);
        if left != 0 || right != self.width - 1 {
            self.set_term_mode(69, true);
            self.ti2(Cap::SetLrMargin, left, right);
        }
        self.grid.row = -1;
    }

    fn reset_scroll_region(&mut self, fullwidth: bool) {
        if let Some(s) = self.caps.ext.reset_scroll_region {
            self.out(s.as_bytes());
        } else {
            self.ti2(Cap::ChangeScrollRegion, 0, self.height - 1);
        }
        if !fullwidth {
            // The margins are set back before the mode is turned off: some terminals (WezTerm) keep them when it is.
            self.ti2(Cap::SetLrMargin, 0, self.width - 1);
            self.set_term_mode(69, false);
        }
        self.grid.row = -1;
    }

    /// `tui_set_term_mode`: DECSET or DECRST of a private mode.
    fn set_term_mode(&mut self, mode: u32, set: bool) {
        self.out(format!("\x1b[?{mode}{}", if set { 'h' } else { 'l' }).as_bytes());
    }

    // What the editor tells.

    /// `tui_grid_resize`.
    pub fn grid_resize(&mut self, width: i32, height: i32) {
        self.grid.cells = vec![UCell::default(); (width * height) as usize];
        (self.grid.width, self.grid.height, self.width, self.height) =
            (width, height, width, height);
        // Resize might not always be followed by a clear before flush so clip the invalid region.
        let (h, w) = (self.grid.height, self.grid.width);
        for r in &mut self.invalid {
            r.bot = r.bot.min(h);
            r.right = r.right.min(w);
        }
    }

    /// `tui_grid_clear`.
    pub fn grid_clear(&mut self) {
        self.grid
            .clear_region(0, self.grid.height - 1, 0, self.grid.width - 1, 0);
        self.invalid.clear();
        self.clear_region(0, self.height, 0, self.width, 0);
    }

    /// The terminal shows something else than what the grid says: nothing is known of where its cursor is or how it draws.
    pub fn forget(&mut self) {
        self.grid.row = -1;
        self.print_attr_id = -1;
    }

    /// A range of columns of the screen scrolls alone (`grid_scroll` without `invalidate`): the terminal has left and right margins.
    pub fn scrolls_columns(&self) -> bool {
        self.can_scroll
            && self.can_change_scroll_region
            && self.has_left_and_right_margin_mode
            && self.can_set_lr_margin
    }

    /// `tui_grid_scroll`: the rows `startrow..endrow` of the columns `startcol..endcol` move up by `rows` (down when negative).
    pub fn grid_scroll(
        &mut self,
        startrow: i32,
        endrow: i32,
        startcol: i32,
        endcol: i32,
        rows: i32,
    ) {
        let (top, bot, left, right) = (startrow, endrow - 1, startcol, endcol - 1);
        let fullwidth = left == 0 && right == self.width - 1;
        let full_screen_scroll = fullwidth && top == 0 && bot == self.height - 1;
        self.grid.scroll(top, bot, left, right, rows);
        let has_lr_margins = self.has_left_and_right_margin_mode && self.can_set_lr_margin;
        let can_scroll = self.can_scroll
            && (full_screen_scroll
                || (self.can_change_scroll_region && (fullwidth || has_lr_margins)));
        if can_scroll {
            // Change terminal scroll region and move cursor to the top.
            if !full_screen_scroll {
                self.set_scroll_region(top, bot, left, right);
            }
            self.cursor_goto(top, left);
            self.update_attrs(0);
            if rows > 0 {
                if rows == 1 {
                    self.ti(Cap::DeleteLine)
                } else {
                    self.ti1(Cap::ParmDeleteLine, rows)
                }
            } else if rows == -1 {
                self.ti(Cap::InsertLine);
            } else {
                self.ti1(Cap::ParmInsertLine, -rows);
            }
            // Restore terminal scroll region and cursor.
            if !full_screen_scroll {
                self.reset_scroll_region(fullwidth);
            }
        } else {
            // Mark the moved region as invalid for redrawing later.
            let (mut startrow, mut endrow) = (startrow, endrow);
            if rows > 0 {
                endrow -= rows;
            } else {
                startrow -= rows;
            }
            self.invalidate(startrow, endrow, startcol, endcol);
        }
    }

    /// `tui_raw_line`: the cells `chunk` (with the ids of their attributes `attrs`) at the columns `cols` of `row`, then the cells up to
    /// `clearcol` cleared with `clearattr`.
    pub fn raw_line(
        &mut self,
        row: i32,
        cols: Range<i32>,
        (clearcol, clearattr): (i32, u32),
        chunk: &[Schar],
        attrs: &[u32],
    ) {
        let (startcol, endcol) = (cols.start, cols.end);
        for c in startcol..endcol {
            *self.grid.at_mut(row, c) = UCell {
                data: chunk[(c - startcol) as usize],
                attr: attrs[(c - startcol) as usize],
            };
        }
        for col in startcol..endcol {
            let cell = *self.grid.at(row, col);
            self.print_cell_at_pos(row, col, cell);
        }
        if clearcol > endcol {
            for col in endcol..clearcol {
                *self.grid.at_mut(row, col) = UCell {
                    data: ' ' as u32,
                    attr: clearattr,
                };
            }
            self.clear_region(row, row + 1, endcol, clearcol, clearattr);
        }
        // shortcut: no line wrap flag (`kLineFlagWrap`): a long line is not marked as continued for the terminal's own selection, when that matters
    }

    fn invalidate(&mut self, top: i32, bot: i32, left: i32, right: i32) {
        // Adjacent regions are treated as overlapping.
        let hit = self
            .invalid
            .iter_mut()
            .find(|r| !(top > r.bot || bot < r.top) && !(left > r.right || right < r.left));
        match hit {
            // If it intersects an invalid rect it is replaced by the union.
            Some(r) => {
                r.top = top.min(r.top);
                r.bot = bot.max(r.bot);
                r.left = left.min(r.left);
                r.right = right.max(r.right);
            }
            None => self.invalid.push(Rect {
                top,
                bot,
                left,
                right,
            }),
        }
    }

    /// `tui_set_mode`: the shape of the cursor (`'guicursor'`: the `Ss` number of the mode) and its color (the group's `guibg`, `Cs`; the
    /// terminal's own for `reverse`, `Cr`; none at all for `blend=100`) when the terminal has not them already; none gives the shape back to
    /// the terminal (`Se`).
    pub fn set_cursor_style(&mut self, style: Option<super::cursor::Style>) {
        use super::cursor::Color;
        if self.cursor_style == Some(style) {
            return;
        }
        self.cursor_style = Some(style);
        let Some(style) = style else {
            self.ti(Cap::ResetCursorStyle);
            return;
        };
        match style.color {
            Color::Group {
                invisible,
                inverse,
                bg,
            } => {
                self.want_invisible = invisible;
                if !invisible && inverse {
                    self.ti(Cap::ResetCursorColor);
                } else if let (false, Some(bg)) = (invisible, bg) {
                    let mut b = Vec::new();
                    self.caps.set_cursor_color(bg, &mut b);
                    self.buf.extend_from_slice(&b);
                    self.cursor_has_color = true;
                    CURSOR_COLORED.store(true, Ordering::Relaxed);
                }
            }
            Color::Default if self.want_invisible || self.cursor_has_color => {
                self.want_invisible = false;
                self.cursor_has_color = false;
                CURSOR_COLORED.store(false, Ordering::Relaxed);
                self.ti(Cap::ResetCursorColor);
            }
            Color::Default | Color::Keep => {}
        }
        self.ti1(Cap::SetCursorStyle, i32::from(style.ss));
    }

    /// `tui_bell` and `tui_visual_bell`.
    pub fn bell(&mut self, visual: bool) {
        self.ti(if visual { Cap::FlashScreen } else { Cap::Bell });
    }

    /// `tui_flush`: draws what is invalid from the grid, puts the cursor where it has to be and writes all to `out`.
    pub fn flush(&mut self, out: &mut impl Write) -> io::Result<()> {
        while let Some(r) = self.invalid.pop() {
            for row in r.top..r.bot {
                let clear_attr = self.grid.at(row, r.right - 1).attr;
                let mut clear_col = r.right;
                while clear_col > 0 {
                    let cell = self.grid.at(row, clear_col - 1);
                    if !(cell.data == ' ' as u32 && cell.attr == clear_attr) {
                        break;
                    }
                    clear_col -= 1;
                }
                for col in r.left..clear_col {
                    let cell = *self.grid.at(row, col);
                    self.print_cell_at_pos(row, col, cell);
                }
                if clear_col < r.right {
                    self.clear_region(row, row + 1, clear_col, r.right, clear_attr);
                }
            }
        }
        self.cursor_goto(self.row, self.col);
        self.flush_buf(out)
    }

    /// `flush_buf`: the buffer to the terminal, with the cursor out of the way (or all in one synchronized update).
    fn flush_buf(&mut self, out: &mut impl Write) -> io::Result<()> {
        if self.buf.is_empty() && self.is_invisible == self.want_invisible {
            return Ok(());
        }
        let mut pre = Vec::new();
        if self.has_sync_mode {
            pre.extend_from_slice(b"\x1b[?2026h");
        } else if !self.is_invisible {
            self.is_invisible = true;
            self.caps.format(Cap::CursorInvisible, &[], &mut pre);
        }
        let mut post = Vec::new();
        if self.has_sync_mode {
            post.extend_from_slice(b"\x1b[?2026l");
        }
        // `flush_buf_end`: the cursor is shown again unless the group of its mode hides it.
        if self.is_invisible && !self.want_invisible {
            self.caps.format(Cap::CursorNormal, &[], &mut post);
            self.is_invisible = false;
        } else if !self.is_invisible && self.want_invisible {
            self.caps.format(Cap::CursorInvisible, &[], &mut post);
            self.is_invisible = true;
        }
        out.write_all(&pre)?;
        out.write_all(&self.buf)?;
        out.write_all(&post)?;
        self.buf.clear();
        out.flush()
    }

    /// The cells of the grid, for a check of what the terminal shows.
    #[cfg(test)]
    fn cell(&self, row: i32, col: i32) -> UCell {
        *self.grid.at(row, col)
    }

    /// Takes the bytes not yet flushed.
    #[cfg(test)]
    fn take(&mut self) -> String {
        String::from_utf8(std::mem::take(&mut self.buf)).unwrap()
    }
}

#[cfg(test)]
mod tests;
