//! The pop-up menu of Insert mode completion (`popupmenu.c`): where it goes and how big it is (`pum_display`; `pum_getpos()`, the
//! `CompleteChanged` event and `pumvisible()` read what it worked out) and how it is drawn (`pum_redraw`: `compl_pum_draw`).
//!
//! shortcut: only the menu of Insert mode (the command line one has `wild.rs`), without `'rightleft'`, the floating info window of
//! `'completeopt'` `popup` and a menu of an external UI, when someone needs them: `docs/reference/limitations.md`

use super::{
    Editor, Mode, graphemes, highlight as hl,
    render::{Span, Style, str_width},
    screen::plane,
    script::Value,
};

/// `pumitem_T`: what one item shows.
#[derive(Clone, Debug, Default)]
pub(super) struct PumItem {
    pub text: String,
    pub kind: Option<String>,
    pub extra: Option<String>,
    /// The text of the preview window of 'completeopt' `preview` and `popup`.
    pub info: Option<String>,
    /// `pum_user_abbr_hlattr`, `pum_user_kind_hlattr`: the groups of the item's own highlights.
    pub abbr_hl: Option<String>,
    pub kind_hl: Option<String>,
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
    /// `pum_rl`: the window is 'rightleft', so is the menu; `win_end` is the column after the window (`W_ENDCOL`).
    pub rl: bool,
    pub win_end: i32,
}

/// `PUM_DEF_HEIGHT`.
const PUM_DEF_HEIGHT: i32 = 10;

/// `vim_strsize`: a control char, a Tab too, is two cells (`^I`).
fn cells(s: &str) -> i32 {
    let w: usize = s
        .chars()
        .map(|c| {
            if c == '\t' {
                2
            } else {
                graphemes::transchar(c).map_or_else(|| char_cells(c), |t| t.len())
            }
        })
        .sum();
    i32::try_from(w).unwrap_or(i32::MAX)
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

    /// `pum_check_clear`: once the menu is gone, the float of `popup` goes too, at the end of Insert mode and at a redraw.
    pub(super) fn pum_check_clear(&mut self) {
        if !self.pum.visible
            && let Some(wp) = self.win_float_find_preview()
        {
            let _ = self.win_close(wp, false);
        }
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
    fn pum_compute_vertical_placement(
        &mut self,
        size: i32,
        pum_win_row: i32,
        above_row: i32,
        below_row: i32,
        border: i32,
    ) {
        let p_ph = i32::try_from(self.buf.opts.pumheight).unwrap_or(0);
        let cmdline_row = self.screen.h as i32;
        // Figure out the size and position of the pum.
        let mut height = size.min(PUM_DEF_HEIGHT);
        if p_ph > 0 && height > p_ph {
            height = p_ph;
        }
        let row;
        // Put the pum below "pum_win_row" if possible. If there are few lines decide on where there is more room.
        if pum_win_row + 2 + border >= below_row - height
            && pum_win_row - above_row > (below_row - above_row) / 2
        {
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
            if border > 0 && border + r + h >= pum_win_row {
                if r < 2 {
                    h -= border;
                } else {
                    r -= border;
                }
            }
            (row, height) = (r, h);
        } else {
            // pum below "pum_win_row"
            self.pum.above = false;
            // Leave three lines of context if possible.
            self.validate_cheight();
            let cline_visible_offset =
                (self.win.view.cline_row + self.win.view.cline_height - self.win.wrow) as i32;
            let context_lines = 3.min(cline_visible_offset);
            row = pum_win_row + context_lines;
            height = (below_row - row).min(size);
            if p_ph > 0 && height > p_ph {
                height = p_ph;
            }
            if row + height + border >= cmdline_row {
                height -= border;
            }
        }
        // If there is a preview window above avoid drawing over it: there is none here.
        (self.pum.row, self.pum.height) = (row, height);
    }

    /// `set_pum_width_aligned_with_cursor`: `pum_width` for `width`, true when it fits in `available`.
    fn set_pum_width_aligned_with_cursor(&mut self, mut width: i32, available: i32) -> bool {
        let p_pw = i32::try_from(self.buf.opts.pumwidth).unwrap_or(15);
        let p_pmw = i32::try_from(self.buf.opts.pummaxwidth).unwrap_or(0);
        let mut end_padding = true;
        if width < p_pw {
            width = p_pw;
            end_padding = false;
        }
        // 'pummaxwidth' takes precedence over 'pumwidth'.
        if p_pmw > 0 && width > p_pmw {
            width = p_pmw;
            end_padding = false;
        }
        self.pum.width = width + i32::from(end_padding && width >= p_pw);
        available >= self.pum.width
    }

    /// `pum_compute_horizontal_placement`: `pum_col` and `pum_width`.
    fn pum_compute_horizontal_placement(&mut self, cursor_col: i32, border: i32) {
        let p_pw = i32::try_from(self.buf.opts.pumwidth).unwrap_or(15);
        let max_col = (self.screen.w as i32).max(0);
        let desired = self.pum.base_width + self.pum.kind_width + self.pum.extra_width;
        let rl = self.pum.rl;
        let mut available = if rl {
            cursor_col - self.pum.scrollbar + 1 - border
        } else {
            max_col - cursor_col - self.pum.scrollbar - border
        };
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
        if rl {
            available = max_col - self.pum.scrollbar - border;
        } else {
            available += cursor_col;
        }
        if available > p_pw {
            // Truncate beyond 'pum_width'.
            self.pum.width = p_pw + 1;
            self.pum.col = if rl {
                self.pum.width + self.pum.scrollbar + border
            } else {
                max_col - self.pum.width - self.pum.scrollbar - border
            };
            return;
        }
        // Not enough room anywhere, use what we have.
        self.pum.col = if rl { max_col - 1 } else { 0 };
        self.pum.width = max_col - self.pum.scrollbar - border;
    }

    /// `pum_border_width`: nothing for no border, one for the right and bottom of a shadow, two for the others.
    pub(super) fn pum_border_width(&self) -> i32 {
        match self.buf.opts.pumborder.as_str() {
            "" | "none" => 0,
            "shadow" => 1,
            _ => 2,
        }
    }

    /// `pum_set_selected`: the first item that is shown follows the selected one, and with `preview` in 'completeopt' the info of
    /// the item is shown in the preview window. `repeat`: 0 the preview window is opened normally, 1 its size is not set, 2 it is
    /// not opened. True when the window was resized and the place of the menu must be worked out again.
    fn pum_set_selected(&mut self, n: i32, repeat: i32) -> bool {
        let mut resized = false;
        let prev_selected = self.pum.selected;
        self.pum.selected = n;
        // Close the floating preview window if 'selected' is -1, indicating a return to the original state. It is also closed when the
        // selected item has no corresponding info item.
        if self.cot() & super::insexpand::COT_POPUP != 0
            && (n < 0
                || self
                    .pum
                    .items
                    .get(n as usize)
                    .is_none_or(|i| i.info.is_none()))
            && let Some(wp) = self.win_float_find_preview()
            && let Some(mut c) = self.window_by_id(wp).map(|w| w.config.clone())
        {
            c.hide = true;
            self.win_config_float(wp, c);
        }
        let p = &mut self.pum;
        let mut context = p.height / 2;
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
            // Show extra info in the preview window if there is something and 'completeopt' contains "preview". Skip this when tried
            // twice already. Skip this also when there is not much room. Skip this for command-window when 'completeopt' contains
            // "preview".
            let cot = self.cot();
            let info = self.pum.items.get(n as usize).and_then(|i| i.info.clone());
            if let Some(info) = info
                && self.buf.opts.lines > 10
                && repeat <= 1
                && cot & (super::insexpand::COT_PREVIEW | super::insexpand::COT_POPUP) != 0
                && !(cot & super::insexpand::COT_PREVIEW != 0 && self.cmdwin.is_some())
            {
                resized = self.pum_preview(&info, n, prev_selected, repeat);
            }
        }
        resized
    }

    /// The preview window of `pum_set_selected`: it is opened (3 lines by default, 'previewheight' if set and smaller) and shows
    /// `info` in a "wipeout" buffer; the window that was current is entered again. True when the window was made or got taller.
    fn pum_preview(&mut self, info: &str, n: i32, prev_selected: i32, repeat: i32) -> bool {
        let save = self.win.id;
        let pvh = self.buf.opts.previewheight;
        let height = if pvh > 0 && pvh < 3 { pvh } else { 3 };
        let use_float = self.cot() & super::insexpand::COT_POPUP != 0;
        // `block_autocmds()` for the float.
        let saved = use_float.then(|| self.au_event_disable_all());
        let resized =
            self.pum_preview_in(info, n, prev_selected, repeat, save, pvh, height, use_float);
        if let Some(old) = saved {
            self.au_event_restore(old);
        }
        resized
    }

    #[allow(clippy::too_many_arguments)]
    fn pum_preview_in(
        &mut self,
        info: &str,
        n: i32,
        prev_selected: i32,
        repeat: i32,
        save: usize,
        pvh: i64,
        height: i64,
        use_float: bool,
    ) -> bool {
        let mut resized = false;
        if !use_float {
            resized = self.prepare_tagpreview(height);
        } else if let Some(wp) = self.win_float_find_preview() {
            self.win_enter(wp);
        } else if self.win_float_create_preview(true, true).is_some() {
            resized = true;
        }
        if !self.win.opts.previewwindow && !self.win.float_is_info {
            return resized;
        }
        let o = &self.buf.opts;
        let ok = if !resized
            && self.buf_nwindows() == 1
            && self.buf.path.is_none()
            && o.buftype == "nofile"
            && o.bufhidden.starts_with('w')
        {
            // Already a "wipeout" buffer, make it empty.
            true
        } else if self.enew(false, false, false).is_ok() {
            // Edit a new, empty buffer (`do_ecmd` without `ECMD_HIDE`: the buffer left is unloaded). Set options for a "wipeout"
            // buffer.
            self.command("setlocal nobuflisted buftype=nofile bufhidden=wipe");
            true
        } else {
            false
        };
        if ok {
            let (lnum, max_info_width) = self.pum_preview_set_text(info);
            // Increase the height of the preview window to show the text, but no more than 'previewheight' lines.
            if repeat == 0 && !use_float {
                let lnum = (lnum as i64).min(pvh);
                if (self.win.rows as i64) < lnum {
                    self.resize_window(false, super::windows::Resize::To(lnum as usize));
                    resized = true;
                }
            }
            self.buf.opts.modifiable = false;
            self.buf.modified = false;
            if n != prev_selected {
                self.win.top = 0;
            } else if self.win.top >= self.line_count() {
                self.win.top = self.line_count() - 1;
            }
            (self.win.line, self.win.col) = (0, 0);
            // adjust floating window by actually height and max info text width
            if use_float
                && !self.pum_adjust_info_position(max_info_width)
                && self.win_list().contains(&save)
            {
                self.win_enter(save);
            }
            if self.win.id != save && self.win_list().contains(&save) {
                // Return cursor to where we were
                self.validate_cursor();
                self.win_enter(save);
                if resized {
                    self.update_topline();
                }
            }
        }
        resized
    }

    /// `pum_set_info` of `nvim__complete_set()`: the info of item `selected` (the selected one only) in the float of `popup`, made (not
    /// entered, 'winfixbuf' set) when there is none. The float, or None when the menu is not shown or there is no room beside it.
    pub(super) fn pum_set_info(&mut self, selected: i64, info: &str) -> Option<usize> {
        if !self.pum.visible || !self.compl_match_curr_select(selected) {
            return None;
        }
        // `block_autocmds()`
        let saved = self.au_event_disable_all();
        let wp = match self.win_float_find_preview() {
            Some(wp) => Some(wp),
            None => self.win_float_create_preview(false, true).inspect(|&wp| {
                if let Some(w) = self.window_mut_any(wp) {
                    (w.top, w.opts.winfixbuf) = (0, true);
                }
            }),
        };
        let shown = wp.filter(|&wp| {
            self.with_window(wp, |e| {
                let (_, max_info_width) = e.pum_preview_set_text(info);
                e.pum_adjust_info_position(max_info_width)
            })
        });
        self.au_event_restore(saved);
        shown
    }

    /// `pum_adjust_info_position`: the float of `popup` goes right of the menu or left of it, as wide as the widest line of the info if there
    /// is room, as tall as its lines; hidden when there are less than 10 columns on both sides.
    fn pum_adjust_info_position(&mut self, width: usize) -> bool {
        let wp = self.win.id;
        let border_width = self.pum_border_width();
        let col = self.pum.col + self.pum.width + 1 + border_width.max(self.pum.scrollbar);
        let right_extra = self.cols as i32 - col;
        let left_extra = self.pum.col - 2;
        let max_extra = right_extra.max(left_extra);
        let Some(mut c) = self.window_by_id(wp).map(|w| w.config.clone()) else {
            return false;
        };
        // Close info window if there's insufficient space
        if max_extra < 10 {
            if let Some(w) = self.window_mut_any(wp) {
                w.config.hide = true;
            }
            return false;
        }
        let width = width as i32;
        if right_extra > width {
            (c.width, c.col) = (i64::from(width), f64::from(col - 1));
        } else if left_extra > width {
            (c.width, c.col) = (i64::from(width), f64::from(self.pum.col - width - 1));
        } else {
            // either width is enough just use the biggest one.
            c.width = i64::from(max_extra);
            c.col = f64::from(if right_extra > left_extra {
                col - 1
            } else {
                self.pum.col - max_extra - 1
            });
        }
        c.anchor = 0;
        // `plines_m_win` at the new width.
        let (text_w, width, rows) = (self.win.text_w, self.win.width, self.win.rows);
        self.win.width = c.width.max(1) as usize;
        self.win.text_w = self.win.width.saturating_sub(self.gutter()).max(1);
        let mut h = 0;
        for l in self.win.top..self.line_count() {
            h += self.height_to(l, self.term_rows);
            if h >= self.term_rows {
                h = self.term_rows;
                break;
            }
        }
        (self.win.text_w, self.win.width, self.win.rows) = (text_w, width, rows);
        c.height = h as i64;
        c.row = f64::from(self.pum.row);
        c.hide = false;
        self.win_config_float(wp, c);
        true
    }

    /// `pum_preview_set_text`: the lines of `info` in the buffer (an empty last line is left out); how many, and the cells of the widest
    /// (as 'nowrap' counts them).
    fn pum_preview_set_text(&mut self, info: &str) -> (usize, usize) {
        let mut lines: Vec<&str> = info.split('\n').collect();
        // Only skip if this is an empty line AND it's the last line
        if lines.last() == Some(&"") {
            lines.pop();
        }
        self.buf.opts.modifiable = true;
        let n = self.line_count();
        if self.u_save(0, n + 1) {
            let len = self.buf.doc.text().len();
            self.edit_replace(0..len, &lines.join("\n"));
        }
        self.buf.opts.modifiable = false;
        (
            lines.len(),
            lines
                .iter()
                .map(|l| self.str_cells(l, 0))
                .max()
                .unwrap_or(0),
        )
    }

    /// `pum_display` for Insert mode: the menu with `items`, `selected` is the one that is selected (-1: none), under the start
    /// of the text that is completed (`col`, a byte of the cursor line).
    pub(super) fn pum_display(&mut self, items: Vec<PumItem>, selected: i32, col: usize) {
        // `pum_call_update_screen`: the window shows the cursor where the match put it (it scrolls when the line got longer) before the
        // cell of the start of the completed text is looked at.
        self.changed_window_setting();
        self.update_topline();
        self.validate_cursor();
        // The cell of the start of the completed text (the cursor goes there while the menu is placed).
        let keep = self.win.col;
        let line_col = self.line_col(
            self.win.line,
            col.min(self.buf.doc.text().line(self.win.line).len()),
        );
        self.set_col(line_col);
        self.validate_cursor();
        let n_items = items.len();
        let mut items = Some(items);
        let mut redo_count = 0;
        loop {
            self.validate_cursor();
            let (wrow, wcol) = (self.win.wrow as i32, self.win.wcol as i32);
            // (`w_wincol`, `w_winrow` of a float are where its text is: `pum_win_row_offset`.)
            let (_, (y, x)) = self.win_pos(self.win.id);
            let (wx, wy) = (x as i32, y as i32);
            let view_height = self.win.rows as i32;
            // Mark the pum as visible already here.
            self.pum.visible = true;
            // `pum_rl`: with 'rightleft' the menu is anchored to the cell the word starts in, counted from the right edge of the window.
            let view_width = self
                .win_box(self.win.id)
                .map_or(self.screen.w as i32, |b| b.2 as i32);
            self.pum.rl = self.win.opts.rightleft;
            self.pum.win_end = wx + view_width;
            let cursor_col = if self.pum.rl {
                wx + view_width - wcol - 1
            } else {
                wcol + wx
            };
            let pum_win_row = wrow + wy;
            let (mut above_row, mut below_row) = (0, (self.screen.h as i32).max(wy + view_height));
            // The menu does not go over the preview window.
            if let Some(pv) = self.preview_win()
                && let Some((_, r)) = self.win_rects().into_iter().find(|(id, _)| *id == pv)
            {
                let (row, rows) = (
                    r.y as i32,
                    self.window_by_id(pv).map_or(0, |w| w.rows as i32),
                );
                if row < wy {
                    above_row = row + rows;
                } else if row > wy + view_height {
                    below_row = row;
                }
            }
            let size = i32::try_from(n_items).unwrap_or(i32::MAX);
            // Figure out the vertical size and position of the pum.
            let border = self.pum_border_width();
            self.pum_compute_vertical_placement(size, pum_win_row, above_row, below_row, border);
            // don't display when we only have room for one line
            if border == 0 && (self.pum.height < 1 || (self.pum.height == 1 && size > 1)) {
                self.set_col(keep);
                self.validate_cursor();
                return;
            }
            if let Some(items) = items.take() {
                self.pum.items = items;
            }
            // Set "pum_size" before returning so that pum_set_event_info() gets the correct size.
            self.pum.size = size;
            self.pum_compute_size();
            // if there are more items than room we need a scrollbar
            self.pum.scrollbar = i32::from(self.pum.height < size);
            // Figure out the horizontal size and position of the pum.
            self.pum_compute_horizontal_placement(cursor_col, border);
            // Set selected item and redraw.  If the window size changed need to redo the positioning.  Limit this to two times, when
            // there is not much room the window size will keep changing.
            if !self.pum_set_selected(selected, redo_count) {
                break;
            }
            redo_count += 1;
            if redo_count > 2 {
                break;
            }
        }
        // `pum_redraw` keeps the first item it shows inside the list.
        self.pum.first = self.pum.first.min((self.pum.size - self.pum.height).max(0));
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

    /// The resolved style of a style of the menu, to combine an item's own highlight over it.
    fn pum_base_style(ui: &hl::Ui, s: Style) -> hl::Style {
        match s {
            Style::Pmenu | Style::PmenuRaw => ui.pmenu,
            Style::PmenuSel => ui.pmenu_sel,
            Style::PmenuKind => ui.pmenu_kind,
            Style::PmenuKindSel => ui.pmenu_kind_sel,
            Style::PmenuExtra => ui.pmenu_extra,
            Style::PmenuExtraSel => ui.pmenu_extra_sel,
            Style::PmenuMatch => ui.pmenu_match,
            Style::PmenuMatchSel => ui.pmenu_match_sel,
            _ => hl::Style::default(),
        }
    }

    /// `pum_redraw` for Insert mode: the rows of the menu as `(screen row, column, spans)`, to lay over the screen.
    pub(super) fn compl_pum_draw(&self) -> Vec<(usize, usize, Vec<Span>)> {
        let p = &self.pum;
        let border_w = self.pum_border_width();
        if !p.visible || !matches!(self.mode, Mode::Insert) || (p.height < 1 && border_w == 0) {
            return Vec::new();
        }
        let o = &self.buf.opts;
        let border = super::options::parse_border(&o.pumborder).flatten();
        let shadow = border.as_ref().is_some_and(|b| b.shadow);
        let (width, height, size) = (
            p.width.max(0) as usize,
            p.height.max(0) as usize,
            p.size.max(1) as usize,
        );
        // The column left of the menu is a blank when there is room; a border is one more column on each side (none on the left of a
        // shadow), the scroll bar is one more on the right (the right border's, with a border).
        let extra_space = if p.rl {
            p.col < p.win_end - 1
        } else {
            p.col > 0
        };
        let mut col_off = usize::from(extra_space);
        // With 'rightleft' the grid is the row mirrored: the menu ends at the cell of the word (and one more for the blank), the scroll bar
        // is on its left.
        let left = if p.rl {
            (p.col - (width as i32 - 1) - p.scrollbar).max(0) as usize
        } else {
            (p.col.max(0) as usize).saturating_sub(col_off)
        };
        let drawn_border = border.is_some() && !shadow;
        if drawn_border {
            col_off += 1;
        }
        let chars: Vec<String> = border
            .as_ref()
            .map(|b| b.chars().to_vec())
            .unwrap_or_default();
        let scroll_range = (size - height.min(size)) as i64;
        let first = i64::from(p.first).min(scroll_range).max(0);
        let (thumb_pos, thumb_height) = if p.scrollbar != 0 && scroll_range > 0 {
            let th = (height * height / size).max(1) as i64;
            (
                (first * (height as i64 - th) + scroll_range / 2) / scroll_range,
                th,
            )
        } else {
            (0, 1)
        };
        // `pum_compute_text_attrs`: the leader inside the word, unless the match groups look like the plain ones.
        let env = o.env();
        let ui = hl::Ui::new(&self.hl_groups, env);
        let env_alt = hl::Env {
            gui: !env.gui,
            ..env
        };
        let ui_alt = hl::Ui::new(&self.hl_groups, env_alt);
        let leader = self.compl.leader_or_orig();
        let plain = |g: &str| self.hl_groups.style(g, env);
        let matching = !leader.is_empty()
            && (plain("PmenuMatch") != plain("Pmenu")
                || plain("PmenuMatchSel") != plain("PmenuSel"));
        // An item's own group (`abbr_hlgroup`, `kind_hlgroup`), in both color planes; a group that is not there or sets nothing is none.
        let user = |name: &Option<String>| {
            let n = name.as_deref()?;
            let (a, b) = (
                plain(n)?,
                self.hl_groups.style(n, env_alt).unwrap_or_default(),
            );
            (a != hl::Style::default() || b != hl::Style::default()).then_some((a, b))
        };
        let over = |s: Style, u: (hl::Style, hl::Style)| {
            Style::Dual(
                Self::pum_base_style(&ui, s).combine(u.0),
                Self::pum_base_style(&ui_alt, s).combine(u.1),
            )
        };
        // `pum_align_order`: the order of the parts (`'completeitemalign'`).
        let order: [usize; 3] = if o.cia_flags == 0 {
            [0, 1, 2]
        } else {
            [
                (o.cia_flags / 100) as usize,
                (o.cia_flags / 10 % 10) as usize,
                (o.cia_flags % 10) as usize,
            ]
        };
        let widths = [
            p.base_width.max(0) as usize,
            p.kind_width.max(0) as usize,
            p.extra_width.max(0) as usize,
        ];
        let basic_width = widths[order[0]];
        let last_isabbr = order[2] == 0;
        let (top, border_attr_row) = (usize::from(drawn_border), Style::PmenuBorder);
        let mut out = Vec::new();
        let y0 = p.row.max(0) as usize;
        let total = width
            + usize::from(extra_space)
            + if drawn_border {
                2
            } else if p.scrollbar != 0 {
                1
            } else {
                0
            };
        let put = |row: &mut Cells, c: &str, st: Style| {
            if !c.is_empty() {
                row.put(c, st);
            }
        };
        // The top border.
        if drawn_border {
            let mut row = Cells::default();
            put(&mut row, &chars[0], border_attr_row);
            for _ in 0..total.saturating_sub(2) {
                put(&mut row, &chars[1], border_attr_row);
            }
            put(&mut row, &chars[2], border_attr_row);
            out.push((y0, left, row.spans()));
        }
        // The right halves of the wide chars the row before left in `linebuf`: `grid_line_puts` turns the cell before a char drawn over one into `>`.
        let mut stale_zero: Vec<bool> = Vec::new();
        for i in 0..height {
            let idx = first as usize + i;
            let Some(item) = p.items.get(idx) else { break };
            let mut abbr_cells: Vec<usize> = Vec::new();
            let sel = i64::from(p.selected) == idx as i64;
            let (word, kind, extra) = if sel {
                (Style::PmenuSel, Style::PmenuKindSel, Style::PmenuExtraSel)
            } else {
                (Style::Pmenu, Style::PmenuKind, Style::PmenuExtra)
            };
            let styles = [word, kind, extra];
            let mut row = Cells::default();
            if drawn_border {
                put(&mut row, &chars[7], border_attr_row);
            }
            if extra_space {
                row.put(" ", word);
            }
            let parts = [
                Some(item.text.as_str()),
                item.kind.as_deref(),
                item.extra.as_deref(),
            ];
            let (mut totwidth, mut need_trunc, mut orig) = (0usize, false, word);
            for j in 0..3 {
                let t = order[j];
                let (text, style) = (parts[t], styles[t]);
                orig = style;
                let next_isempty = j + 1 >= 3 || parts[order[j + 1]].is_none();
                // `pum_user_attr_combine`: the item's own group over the part (the word and the kind).
                let user_style = if t == 0 {
                    user(&item.abbr_hl)
                } else if t == 1 {
                    user(&item.kind_hl)
                } else {
                    None
                };
                let own = user_style.map(|u| over(style, u));
                if let Some(text) = text {
                    let mut segs = text.split('\t').peekable();
                    while let Some(seg) = segs.next() {
                        // The text up to a char that does not fit after `totwidth`.
                        let mut take = String::new();
                        let mut cut = false;
                        for c in seg.chars() {
                            if totwidth + char_cells(c) > width {
                                cut = true;
                                break;
                            }
                            take.push(c);
                        }
                        let st: String = take
                            .chars()
                            .map(|c| graphemes::transchar(c).unwrap_or_else(|| c.to_string()))
                            .collect();
                        let cells = str_width(&st);
                        let pad = if next_isempty { 0 } else { 2 };
                        if (width as i64 - totwidth as i64) < (cells + pad) as i64 {
                            need_trunc = true;
                        }
                        // The leader is looked for in the whole text; what is cut off the end is not drawn.
                        let marks = if t == 0 && matching {
                            Some(match_styles(&st, sel, leader))
                        } else {
                            None
                        };
                        let avail = if need_trunc {
                            width.saturating_sub(totwidth)
                        } else {
                            usize::MAX
                        };
                        let mut shown = 0;
                        for (n, c) in st.chars().enumerate() {
                            let gw = char_cells(c);
                            if shown + gw > avail {
                                break;
                            }
                            shown += gw;
                            let mut s = marks.as_ref().map_or(style, |m| m[n]);
                            if let Some(u) = user_style {
                                s = over(s, u);
                            }
                            if marks.is_some() {
                                abbr_cells.push(row.0.len());
                            }
                            row.put(
                                &c.to_string(),
                                if marks.is_none() {
                                    own.unwrap_or(style)
                                } else {
                                    s
                                },
                            );
                        }
                        if cut || segs.peek().is_none() {
                            break;
                        }
                        // A Tab is two spaces.
                        row.put("  ", own.unwrap_or(style));
                        totwidth += 2;
                    }
                }
                let n = if j > 0 {
                    widths[order[1]] + usize::from(!last_isabbr)
                } else {
                    usize::from(order[j] == 0)
                };
                if j == 2
                    || (next_isempty && (j == 1 || (j == 0 && parts[order[j + 2]].is_none())))
                    || basic_width + n >= width
                {
                    break;
                }
                row.fill_to(col_off + basic_width + n, style);
                totwidth = basic_width + n;
            }
            row.fill_to(col_off + width, orig);
            row.clip(col_off + width);
            if need_trunc {
                row.truncate_mark(
                    if sel {
                        Style::PmenuSelRaw
                    } else {
                        Style::PmenuRaw
                    },
                    if p.rl { '<' } else { '>' },
                );
            }
            if p.scrollbar != 0 {
                let thumb = (i as i64) >= thumb_pos && (i as i64) < thumb_pos + thumb_height;
                if thumb {
                    row.put(" ", Style::PmenuThumb);
                } else if drawn_border {
                    put(&mut row, &chars[3], border_attr_row);
                } else {
                    row.put(" ", Style::PmenuSbar);
                }
            } else if drawn_border {
                put(&mut row, &chars[3], border_attr_row);
            }
            if shadow {
                // The shadow is blended with what is under it: the first row's cell lets it through.
                row.put(
                    " ",
                    if i == 0 {
                        Style::PmenuShadowThrough
                    } else {
                        Style::PmenuShadow
                    },
                );
            }
            if p.rl {
                row.0.reverse();
                let n = row.0.len();
                let mut cols = Vec::with_capacity(n);
                let mut at = 0;
                for (s, _) in &row.0 {
                    cols.push(at);
                    at += str_width(s);
                }
                // Per char of the text, in the order it is drawn (the lowest column first): the first one has nothing written to its right.
                if extra_space || drawn_border {
                    for (k, &e) in abbr_cells.iter().rev().enumerate() {
                        let r = n - 1 - e;
                        if k >= 1
                            && r > 0
                            && stale_zero.get(cols[r]) == Some(&true)
                            && str_width(&row.0[r - 1].0) == 1
                        {
                            row.0[r - 1].0 = ">".into();
                        }
                    }
                }
                stale_zero = row
                    .0
                    .iter()
                    .flat_map(|(s, _)| {
                        if str_width(s) == 2 {
                            vec![false, true]
                        } else {
                            vec![false]
                        }
                    })
                    .collect();
            }
            out.push((y0 + top + i, left, row.spans()));
        }
        // The bottom border, or the shadow below the menu.
        if drawn_border {
            let mut row = Cells::default();
            put(&mut row, &chars[6], border_attr_row);
            for _ in 0..total.saturating_sub(2) {
                put(&mut row, &chars[5], border_attr_row);
            }
            put(&mut row, &chars[4], border_attr_row);
            out.push((y0 + 1 + height, left, row.spans()));
        } else if shadow {
            // The first cell of the row is not drawn by the menu (an empty char): the cell under it shows as a blank, blended but not through.
            let mut row = Cells::default();
            row.put("\u{1}", Style::PmenuShadowThrough);
            for _ in 0..total {
                row.put(" ", Style::PmenuShadow);
            }
            out.push((y0 + height, left, row.spans()));
        }
        out
    }
}

fn char_cells(c: char) -> usize {
    use unicode_width::UnicodeWidthChar;
    c.width().unwrap_or(1)
}

/// `pum_compute_text_attrs`: the style of each char of `text`, the first case-insensitive occurrence of `leader` over `PmenuMatch`.
/// `matched_len` counts down per char from the length of the leader in bytes, as in Neovim.
fn match_styles(text: &str, sel: bool, leader: &str) -> Vec<Style> {
    let (plain, hit) = if sel {
        (Style::PmenuSel, Style::PmenuMatchSel)
    } else {
        (Style::Pmenu, Style::PmenuMatch)
    };
    let chars: Vec<char> = text.chars().collect();
    let lead: Vec<char> = leader.chars().collect();
    let mut matched: i64 = -1;
    let mut out = Vec::with_capacity(chars.len());
    for i in 0..chars.len() {
        if matched < 0
            && chars.len() - i >= lead.len()
            && lead
                .iter()
                .zip(&chars[i..])
                .all(|(a, b)| a.to_lowercase().eq(b.to_lowercase()))
        {
            matched = leader.len() as i64;
        }
        out.push(if matched > 0 {
            matched -= 1;
            hit
        } else {
            plain
        });
    }
    out
}

/// The cells of one row of the menu, left to right: a char and the style it is drawn with.
#[derive(Default)]
struct Cells(Vec<(String, Style)>);

impl Cells {
    fn width(&self) -> usize {
        self.0.iter().map(|(s, _)| str_width(s)).sum()
    }

    fn put(&mut self, text: &str, style: Style) {
        for g in graphemes::iter(text) {
            self.0.push((g.to_string(), style));
        }
    }

    /// `grid_line_fill`: blanks up to column `to`.
    fn fill_to(&mut self, to: usize, style: Style) {
        for _ in self.width()..to {
            self.0.push((" ".into(), style));
        }
    }

    /// Cells past column `end` are not part of the row (a Tab is drawn two spaces wide at the end of a text that is cut).
    fn clip(&mut self, end: usize) {
        let mut w = 0;
        let mut keep = 0;
        for (i, (s, st)) in self.0.iter().enumerate() {
            let cw = str_width(s);
            if w + cw > end {
                // A wide char that does not fit is a blank.
                if w < end {
                    self.0[i] = (" ".into(), *st);
                    keep = i + 1;
                }
                break;
            }
            w += cw;
            keep = i + 1;
        }
        self.0.truncate(keep);
    }

    /// The `>` of 'fillchars' `trunc` in the last cell; a wide char cut by it becomes a blank.
    fn truncate_mark(&mut self, style: Style, mark: char) {
        if let Some((s, st)) = self.0.pop()
            && str_width(&s) == 2
        {
            self.0.push((" ".into(), st));
        }
        self.0.push((mark.to_string(), style));
    }

    fn spans(self) -> Vec<Span> {
        let mut out: Vec<Span> = Vec::new();
        for (s, style) in self.0 {
            match out.last_mut() {
                Some(l) if l.style == style => l.text.push_str(&s),
                _ => out.push(Span { style, text: s }),
            }
        }
        out
    }
}

// `hl_blend_attrs`: what a cell of the menu looks like over the cell under it, when its group has `blend=` (or 'pumblend' says so).

/// An xterm color as `hl_cterm2rgb_color` gives it (`nr` is the number as Neovim stores it: one more than the index).
fn cterm2rgb(nr: usize) -> i32 {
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
    const CUBE: [i32; 6] = [0x00, 0x5F, 0x87, 0xAF, 0xD7, 0xFF];
    let (r, g, b) = if nr < 16 {
        ANSI[nr]
    } else if nr < 232 {
        let i = nr - 16;
        (CUBE[i / 36 % 6], CUBE[i / 6 % 6], CUBE[i % 6])
    } else if nr < 256 {
        let v = 0x08 + 10 * (nr as i32 - 232);
        (v, v, v)
    } else {
        (0, 0, 0)
    };
    (r << 16) + (g << 8) + b
}

/// `hl_rgb2cterm_color`.
fn rgb2cterm(rgb: i32) -> i32 {
    let (r, g, b) = ((rgb >> 16) & 0xff, (rgb >> 8) & 0xff, rgb & 0xff);
    (r * 6 / 256) * 36 + (g * 6 / 256) * 6 + (b * 6 / 256)
}

/// `rgb_blend`: `ratio` percent of `a`, the rest of `b`.
fn rgb_blend(ratio: i32, a: i32, b: i32) -> i32 {
    let mix =
        |sh: u32| ((ratio * ((a >> sh) & 0xff) + (100 - ratio) * ((b >> sh) & 0xff)) / 100) << sh;
    mix(16) + mix(8) + mix(0)
}

fn color_rgb(c: hl::Color) -> i32 {
    match c {
        hl::Color::Rgb(r, g, b) => (i32::from(r) << 16) + (i32::from(g) << 8) + i32::from(b),
        // The colors of the terminal, as the xterm table has them (not Neovim's stored number).
        hl::Color::Ansi(n) => cterm2rgb(usize::from(n)),
    }
}

fn rgb_color(v: i32) -> hl::Color {
    hl::Color::Rgb((v >> 16) as u8, (v >> 8) as u8, v as u8)
}

/// The colors of a style as `get_colors_force` makes them: never unset, and reverse is gone (the colors are swapped).
fn forced(s: hl::Style, normal: hl::Style) -> (i32, i32, hl::Attrs) {
    let fg = s.fg.or(normal.fg).map_or(0xffffff, color_rgb);
    let bg = s.bg.or(normal.bg).map_or(0, color_rgb);
    if s.attrs.has(hl::Attrs::REVERSE) {
        (bg, fg, s.attrs.without(hl::Attrs::REVERSE))
    } else {
        (fg, bg, s.attrs)
    }
}

/// `hl_blend_attrs` for one color plane: `rgb` is the plane of RGB colors, else the `cterm` one.
pub(super) fn blend_plane(
    ratio: i32,
    back: hl::Style,
    front: hl::Style,
    through: bool,
    rgb: bool,
    normal: hl::Style,
) -> hl::Style {
    if rgb {
        let (bfg, bbg, battrs) = forced(back, normal);
        let (ffg, fbg, fattrs) = forced(front, normal);
        let (fg, attrs) = if through {
            (rgb_blend(ratio, bfg, fbg), battrs)
        } else {
            (rgb_blend(ratio / 2, bfg, ffg), fattrs)
        };
        // Both unset, or all of the layer under it, keeps the background unset.
        let bg = if (ratio == 100 && back.bg.is_none()) || (back.bg.is_none() && front.bg.is_none())
        {
            None
        } else {
            Some(rgb_color(rgb_blend(ratio, bbg, fbg)))
        };
        hl::Style {
            fg: Some(rgb_color(fg)),
            bg,
            attrs,
            blend: -1,
        }
    } else if through {
        // `cterm_blend` takes the number Neovim stores (the index plus one, none is 0).
        let stored = |c: Option<hl::Color>| match c {
            Some(hl::Color::Ansi(n)) => usize::from(n) + 1,
            _ => 0,
        };
        let v = rgb2cterm(rgb_blend(
            ratio,
            cterm2rgb(stored(back.fg)),
            cterm2rgb(stored(front.bg)),
        ));
        hl::Style {
            fg: (v > 0).then(|| hl::Color::Ansi((v - 1) as u8)),
            bg: front.bg,
            attrs: back.attrs,
            blend: -1,
        }
    } else {
        hl::Style { blend: -1, ..front }
    }
}

impl Editor {
    /// The menu rows over the screen rows `rows`, with the cells that have a `blend` taking what is under them: a blank one shows
    /// the text under it (`compose_line`).
    pub(super) fn blend_pum(
        &self,
        rows: &[Vec<Span>],
        pum: Vec<(usize, usize, Vec<Span>)>,
        line: Option<(
            std::ops::Range<usize>,
            std::ops::Range<usize>,
            std::ops::Range<usize>,
        )>,
    ) -> Vec<(usize, usize, Vec<Span>)> {
        let o = &self.buf.opts;
        let border = super::options::parse_border(&o.pumborder).flatten();
        if o.pumblend <= 0 && !border.as_ref().is_some_and(|b| b.shadow) {
            return pum;
        }
        let env = o.env();
        let env_alt = hl::Env {
            gui: !env.gui,
            ..env
        };
        let (ui, ui_alt) = (
            hl::Ui::new(&self.hl_groups, env),
            hl::Ui::new(&self.hl_groups, env_alt),
        );
        // 'pumblend' is the blend of the groups of the menu that say none.
        let pb = o.pumblend as i16;
        let menu = |s: Style| {
            !matches!(
                s,
                Style::PmenuBorder | Style::PmenuShadow | Style::PmenuShadowThrough | Style::Plain
            )
        };
        let cells_of = |row: &[Span]| -> Vec<(String, Style)> {
            let mut v = Vec::new();
            for s in row {
                for g in graphemes::iter(&s.text) {
                    v.push((g.to_string(), s.style));
                    if graphemes::width(g, 1) == 2 {
                        v.push((String::new(), s.style));
                    }
                }
            }
            v
        };
        let mut out = Vec::new();
        let status_rows: Vec<usize> = if self.buf.opts.laststatus == 2 || !self.windows.is_empty() {
            self.win_rects()
                .iter()
                .map(|(_, r)| r.y + r.h.saturating_sub(1))
                .collect()
        } else {
            Vec::new()
        };
        for (y, x, spans) in pum {
            // A menu over the status row of a window blends with the default cell there, not with the colors of the status line.
            let back: Vec<(String, Style)> = rows.get(y).map(|r| cells_of(r)).unwrap_or_default();
            let back = if status_rows.contains(&y) {
                // (The colors of the row above, as far as the text goes: the status line is not what the menu blends with.)
                let above = y
                    .checked_sub(1)
                    .and_then(|r| rows.get(r))
                    .map(|r| cells_of(r))
                    .unwrap_or_default();
                back.into_iter()
                    .enumerate()
                    .map(|(i, (t, _))| (t, above.get(i).map_or(Style::EndOfBuffer, |c| c.1)))
                    .collect()
            } else {
                back
            };
            // The front cells (grapheme, style, width) with the column each starts at.
            let mut front: Vec<(usize, String, Style, usize)> = Vec::new();
            let mut at = x;
            for sp in &spans {
                for g in graphemes::iter(&sp.text) {
                    // (The marker of the cell the menu leaves empty is a control char, which would take two cells.)
                    let w = if g == "\u{1}" {
                        1
                    } else {
                        graphemes::width(g, 1).max(1)
                    };
                    front.push((at, g.to_string(), sp.style, w));
                    at += w;
                }
            }
            let blank = (" ".to_string(), Style::Plain);
            let mut cells: Vec<(String, Style)> = Vec::new();
            let mut k = 0;
            while k < front.len() {
                let (col, g, style, w) = (front[k].0, front[k].1.as_str(), front[k].2, front[k].3);
                k += 1;
                let (mut fs, mut fh) = (plane(style, &ui, false), plane(style, &ui_alt, true));
                if fs.blend < 0 && menu(style) && pb > 0 {
                    (fs.blend, fh.blend) = (pb, pb);
                }
                let ratio = i32::from(fs.blend);
                // A cell past the end of the row's spans is a blank one.
                let (btext, bstyle) = back.get(col).unwrap_or(&blank);
                if ratio <= 0 {
                    cells.push((g.to_string(), style));
                    if w == 2 {
                        cells.push((String::new(), style));
                    }
                    continue;
                }
                // The cell the menu leaves empty shows as a blank with the highlight of the cell under it.
                if g == "\u{1}" {
                    cells.push((" ".to_string(), *bstyle));
                    continue;
                }
                let line_bg = line.as_ref().is_some_and(|(r, c, rest)| {
                    r.contains(&y)
                        && if y == r.start {
                            c.contains(&col)
                        } else {
                            rest.contains(&col)
                        }
                });
                let under = |st: Style, ui: &hl::Ui, alt: bool| {
                    let mut b = plane(st, ui, alt);
                    if line_bg && b.bg.is_none() {
                        b.bg = ui.cursor_line.bg;
                    }
                    b
                };
                let (bs, bh) = (under(*bstyle, &ui, false), under(*bstyle, &ui_alt, true));
                // A blank (or U+2800) of a shadow over a cell that is not the second half of a wide char shows the cell under it; when
                // that is a wide char the next front cell has to be blank too, and both go together.
                let is_blank = |t: &str| t == " " || t == "\u{2800}";
                let mut pair = false;
                // (Neovim lets a blank cell through only where the menu draws a shadow: probed with `pumblend` over text, the blank cells of the
                // menu itself stay blank.)
                let mut through = is_blank(g)
                    && !btext.is_empty()
                    && matches!(style, Style::PmenuShadow | Style::PmenuShadowThrough);
                if through && back.get(col + 1).is_some_and(|b| b.0.is_empty()) {
                    pair = true;
                    through = front
                        .get(k)
                        .is_some_and(|n| n.0 == col + 1 && is_blank(&n.1));
                }
                if through && ratio >= 100 {
                    cells.push((btext.clone(), *bstyle));
                    if pair {
                        cells.push((String::new(), *bstyle));
                        k += 1;
                    }
                    continue;
                }
                let (shown_rgb, hidden_rgb) = (env.gui, !env.gui);
                let shown = blend_plane(ratio, bs, fs, through, shown_rgb, ui.normal);
                let hidden = blend_plane(ratio, bh, fh, through, hidden_rgb, ui_alt.normal);
                cells.push((
                    if through {
                        btext.clone()
                    } else {
                        g.to_string()
                    },
                    Style::Dual(shown, hidden),
                ));
                if w == 2 {
                    cells.push((String::new(), Style::Dual(shown, hidden)));
                }
                if through && pair {
                    // The second half of the wide char under it: the style of the cell next to it.
                    cells.push((String::new(), Style::Dual(shown, hidden)));
                    k += 1;
                }
            }
            let mut merged: Vec<Span> = Vec::new();
            for (t, st) in cells {
                match merged.last_mut() {
                    Some(l) if l.style == st => l.text.push_str(&t),
                    _ => merged.push(Span { style: st, text: t }),
                }
            }
            out.push((y, x, merged));
        }
        out
    }
}
