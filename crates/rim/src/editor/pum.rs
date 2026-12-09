//! The pop-up menu of Insert mode completion (`popupmenu.c`): where it goes and how big it is. `pum_getpos()`, the
//! `CompleteChanged` event and `pumvisible()` read what `pum_display()` worked out here; nothing is drawn by this module.
//!
//! shortcut: only the menu of Insert mode (the command line one has `wild.rs`), without `'pumborder'`, `'pumblend'`,
//! `'pummaxwidth'`, `'rightleft'`, the preview window of `'completeopt'` `preview`/`popup` and a menu of an external UI,
//! when someone needs them: `docs/reference/limitations.md`

use super::{Editor, script::Value};

/// `pumitem_T`: what one item shows.
#[derive(Clone, Debug, Default)]
pub(super) struct PumItem {
    pub text: String,
    pub kind: Option<String>,
    pub extra: Option<String>,
    /// The text of the preview window of 'completeopt' `preview` and `popup`, which rim does not have.
    #[allow(dead_code)]
    pub info: Option<String>,
}

/// The `static` variables of `popupmenu.c`.
#[derive(Clone, Debug, Default)]
pub(super) struct Pum {
    /// `pum_is_visible`.
    pub visible: bool,
    pub items: Vec<PumItem>,
    /// `pum_size`, `pum_selected`, `pum_first`.
    pub size: i32,
    pub selected: i32,
    pub first: i32,
    /// `pum_height`, `pum_width`, `pum_base_width`, `pum_kind_width`, `pum_extra_width`.
    pub height: i32,
    pub width: i32,
    pub base_width: i32,
    pub kind_width: i32,
    pub extra_width: i32,
    /// `pum_scrollbar`: 1 when there is one.
    pub scrollbar: i32,
    /// `pum_row`, `pum_col`: the top left cell.
    pub row: i32,
    pub col: i32,
    /// `pum_above`: the menu is above the cursor line.
    pub above: bool,
}

/// `PUM_DEF_HEIGHT`.
const PUM_DEF_HEIGHT: i32 = 10;

fn cells(s: &str) -> i32 {
    use unicode_width::UnicodeWidthStr;
    i32::try_from(s.width()).unwrap_or(i32::MAX)
}

impl Editor {
    /// `pum_visible`.
    pub(super) fn pum_visible(&self) -> bool {
        self.pum.visible
    }

    /// `pum_undisplay`: the menu goes away.
    pub(super) fn pum_undisplay(&mut self) {
        self.pum.visible = false;
        self.pum.items.clear();
    }

    /// `pum_clear`: the first item shown is the first one.
    pub(super) fn pum_clear(&mut self) {
        self.pum.first = 0;
    }

    /// `pum_compute_size`: the widest text, kind and extra.
    fn pum_compute_size(&mut self) {
        let p = &mut self.pum;
        (p.base_width, p.kind_width, p.extra_width) = (0, 0, 0);
        for it in &p.items {
            p.base_width = p.base_width.max(cells(&it.text));
            if let Some(k) = &it.kind {
                p.kind_width = p.kind_width.max(cells(k) + 1);
            }
            if let Some(x) = &it.extra {
                p.extra_width = p.extra_width.max(cells(x) + 1);
            }
        }
    }

    /// `pum_compute_vertical_placement` for a window: `pum_row` and `pum_height`.
    fn pum_compute_vertical_placement(&mut self, size: i32, pum_win_row: i32, above_row: i32, below_row: i32) {
        let p_ph = i32::try_from(self.buf.opts.pumheight).unwrap_or(0);
        let cmdline_row = self.screen.h as i32;
        // Figure out the size and position of the pum.
        let mut height = size.min(PUM_DEF_HEIGHT);
        if p_ph > 0 && height > p_ph {
            height = p_ph;
        }
        let row;
        // Put the pum below "pum_win_row" if possible. If there are few lines decide on where there is more room.
        if pum_win_row + 2 >= below_row - height && pum_win_row - above_row > (below_row - above_row) / 2 {
            // pum above "pum_win_row"
            self.pum.above = true;
            // Leave two lines of context if possible.
            let context_lines = 2.min(self.win.wrow as i32 - self.win.view.cline_row as i32);
            let (mut r, mut h);
            if pum_win_row >= size + context_lines {
                r = pum_win_row - size - context_lines;
                h = size;
            } else {
                r = 0;
                h = pum_win_row - context_lines;
            }
            if p_ph > 0 && h > p_ph {
                r += h - p_ph;
                h = p_ph;
            }
            (row, height) = (r, h);
        } else {
            // pum below "pum_win_row"
            self.pum.above = false;
            // Leave three lines of context if possible.
            self.validate_cheight();
            let cline_visible_offset = (self.win.view.cline_row + self.win.view.cline_height - self.win.wrow) as i32;
            let context_lines = 3.min(cline_visible_offset);
            row = pum_win_row + context_lines;
            height = (below_row - row).min(size);
            if p_ph > 0 && height > p_ph {
                height = p_ph;
            }
        }
        let _ = cmdline_row;
        // If there is a preview window above avoid drawing over it: there is none here.
        (self.pum.row, self.pum.height) = (row, height);
    }

    /// `set_pum_width_aligned_with_cursor`: `pum_width` for `width`, true when it fits in `available`.
    fn set_pum_width_aligned_with_cursor(&mut self, mut width: i32, available: i32) -> bool {
        let p_pw = i32::try_from(self.buf.opts.pumwidth).unwrap_or(15);
        let mut end_padding = true;
        if width < p_pw {
            width = p_pw;
            end_padding = false;
        }
        self.pum.width = width + i32::from(end_padding && width >= p_pw);
        available >= self.pum.width
    }

    /// `pum_compute_horizontal_placement`: `pum_col` and `pum_width`.
    fn pum_compute_horizontal_placement(&mut self, cursor_col: i32) {
        let p_pw = i32::try_from(self.buf.opts.pumwidth).unwrap_or(15);
        let max_col = (self.screen.w as i32).max(0);
        let desired = self.pum.base_width + self.pum.kind_width + self.pum.extra_width;
        let mut available = max_col - cursor_col - self.pum.scrollbar;
        // Align pum with "cursor_col".
        self.pum.col = cursor_col;
        if self.set_pum_width_aligned_with_cursor(desired, available) {
            return;
        }
        // Show the pum truncated, provided it is at least as wide as 'pum_width'.
        if available > p_pw {
            self.pum.width = available;
            return;
        }
        // Truncated pum is no longer aligned with "cursor_col".
        available += cursor_col;
        if available > p_pw {
            // Truncate beyond 'pum_width'.
            self.pum.width = p_pw + 1;
            self.pum.col = max_col - self.pum.width - self.pum.scrollbar;
            return;
        }
        // Not enough room anywhere, use what we have.
        self.pum.col = 0;
        self.pum.width = max_col - self.pum.scrollbar;
    }

    /// `pum_set_selected` without the preview window: the first item that is shown follows the selected one. False: the window
    /// was not resized.
    fn pum_set_selected(&mut self, n: i32) -> bool {
        let p = &mut self.pum;
        let mut context = p.height / 2;
        p.selected = n;
        let scroll_offset = p.selected - p.height;
        if p.selected >= 0 && p.selected < p.size {
            if p.first > p.selected - 4 {
                // scroll down; when we did a jump it's probably a PageUp then scroll a whole page
                if p.first > p.selected - 2 {
                    p.first -= p.height - 2;
                    if p.first < 0 {
                        p.first = 0;
                    } else if p.first > p.selected {
                        p.first = p.selected;
                    }
                } else {
                    p.first = p.selected;
                }
            } else if p.first < scroll_offset + 5 {
                // scroll up; when we did a jump it's probably a PageDown then scroll a whole page
                if p.first < scroll_offset + 3 {
                    p.first = (p.first + p.height - 2).max(scroll_offset + 1);
                } else {
                    p.first = scroll_offset + 1;
                }
            }
            // Give a few lines of context when possible.
            context = context.min(3);
            if p.height > 2 {
                if p.first > p.selected - context {
                    // scroll down
                    p.first = (p.selected - context).max(0);
                } else if p.first < p.selected + context - p.height + 1 {
                    // up
                    p.first = p.selected + context - p.height + 1;
                }
            }
            // adjust for the number of lines displayed
            p.first = p.first.min(p.size - p.height);
        }
        false
    }

    /// `pum_display` for Insert mode: the menu with `items`, `selected` is the one that is selected (-1: none), under the start
    /// of the text that is completed (`col`, a byte of the cursor line).
    pub(super) fn pum_display(&mut self, items: Vec<PumItem>, selected: i32, col: usize) {
        // The cell of the start of the completed text (the cursor goes there while the menu is placed).
        let keep = self.win.col;
        let line_col = self.line_col(self.win.line, col.min(self.buf.doc.text().line(self.win.line).len()));
        self.set_col(line_col);
        self.validate_cursor();
        let (wrow, wcol) = (self.win.wrow as i32, self.win.wcol as i32);
        let rect = self.win_rects().into_iter().find(|(id, _)| *id == self.win.id).map(|(_, r)| r);
        let (wx, wy) = rect.map_or((0, 0), |r| (r.x as i32, r.y as i32));
        let view_height = self.win.rows as i32;
        // Mark the pum as visible already here.
        self.pum.visible = true;
        let (pum_win_row, cursor_col) = (wrow + wy, wcol + wx);
        let (above_row, below_row) = (0, (self.screen.h as i32).max(wy + view_height));
        let size = i32::try_from(items.len()).unwrap_or(i32::MAX);
        // Figure out the vertical size and position of the pum.
        self.pum_compute_vertical_placement(size, pum_win_row, above_row, below_row);
        // don't display when we only have room for one line
        if self.pum.height < 1 || (self.pum.height == 1 && size > 1) {
            self.set_col(keep);
            self.validate_cursor();
            return;
        }
        self.pum.items = items;
        // Set "pum_size" before returning so that pum_set_event_info() gets the correct size.
        self.pum.size = size;
        self.pum_compute_size();
        // if there are more items than room we need a scrollbar
        self.pum.scrollbar = i32::from(self.pum.height < size);
        // Figure out the horizontal size and position of the pum.
        self.pum_compute_horizontal_placement(cursor_col);
        self.pum_set_selected(selected);
        self.set_col(keep);
        self.validate_cursor();
    }

    /// `pum_set_event_info`: what `pum_getpos()` and `v:event` of `CompleteChanged` tell about the menu.
    pub(super) fn pum_event_info(&self) -> Vec<(&'static str, Value)> {
        if !self.pum.visible {
            return Vec::new();
        }
        let p = &self.pum;
        vec![
            ("height", Value::Float(f64::from(p.height))),
            ("width", Value::Float(f64::from(p.width))),
            ("row", Value::Float(f64::from(p.row))),
            ("col", Value::Float(f64::from(p.col))),
            ("size", Value::Int(i64::from(p.size))),
            ("scrollbar", Value::Bool(p.scrollbar != 0)),
        ]
    }
}
