//! Tab pages (`window.c`: `win_new_tabpage`, `leave_tabpage`, `enter_tabpage`, `goto_tabpage`, `tabpage_move`; `ex_docmd.c`: `:tabnext`,
//! `:tabclose`, `:tabonly`, `:tabmove`, `:tabs`, `get_tabpage_arg`).
//!
//! Every window is in `Editor::windows` (or is `Editor::win`); a tab page owns its layout: the frames, the floats, `prevwin`, `t:`, the
//! directory of `:tcd`, the quickfix snapshot and the 'cmdheight' it was left with. The current tab page has them in the fields of the
//! editor; the others keep them in their `TabPage`, and `swap_tab` exchanges the two when the current tab page changes.

use super::Editor;
use super::script::auevents::{
    EVENT_BUFENTER, EVENT_BUFLEAVE, EVENT_TABCLOSED, EVENT_TABCLOSEDPRE, EVENT_TABENTER,
    EVENT_TABLEAVE, EVENT_TABNEW, EVENT_TABNEWENTERED, EVENT_WINENTER, EVENT_WINLEAVE,
    EVENT_WINNEW,
};
use super::windows::{Rect, Split};

/// `tabpage_T`: what a tab page that is not the current one keeps (for the current one the fields are stale).
pub(super) struct TabPage {
    /// `handle`: the number `nvim_list_tabpages()` and the like give, never used again.
    pub handle: usize,
    pub split: Split,
    /// `tp_curwin`.
    pub curwin: usize,
    pub prevwin: Option<usize>,
    pub top_h: usize,
    pub dh: std::collections::BTreeMap<usize, isize>,
    pub qf_snapshot: Option<(super::frames::Frame, usize)>,
    /// `tp_vars`: `t:`.
    pub vars: super::script::Vars,
    pub localdir: Option<String>,
    pub prevdir: Option<String>,
    pub floats: Vec<usize>,
    /// The screen the frames were laid out for and the rows the tab page line took then (`tp_old_Rows_avail`, `tp_old_Columns`,
    /// `firstwin->w_winrow`).
    pub screen: Rect,
    pub tl_h: usize,
    /// `tp_ch_used`: 'cmdheight' in this tab page.
    pub ch_used: usize,
    /// 'laststatus' the frames were made for (`last_status` when the tab page is entered).
    pub ls_used: i64,
    /// `tp_did_tabclosedpre`.
    pub did_tabclosedpre: bool,
    /// The diffs of the tab page.
    pub diff: super::diff::DiffTab,
}

impl TabPage {
    pub fn new(handle: usize, curwin: usize, ch: usize, ls: i64) -> Self {
        Self {
            handle,
            split: Split::Win(curwin),
            curwin,
            prevwin: None,
            top_h: 0,
            dh: Default::default(),
            qf_snapshot: None,
            vars: super::script::new_vars(),
            localdir: None,
            prevdir: None,
            floats: Vec::new(),
            screen: Rect {
                x: 0,
                y: 0,
                w: 0,
                h: 0,
            },
            tl_h: 0,
            ch_used: ch,
            ls_used: ls,
            did_tabclosedpre: false,
            diff: Default::default(),
        }
    }
}

/// `LAST_TAB_NR` of `get_tabpage_arg` (a count larger than any).
const LAST_TAB_NR: i64 = 9999;

/// A color in both color planes.
type Attr = (super::highlight::Style, super::highlight::Style);

/// The cells of the tab pages line as `draw_tabline` puts them (`grid_line_put_schar`, `grid_line_puts`).
struct TabLineCells(Vec<(String, Attr)>);

impl TabLineCells {
    fn put(&mut self, col: usize, c: &str, attr: Attr) {
        if let Some(cell) = self.0.get_mut(col) {
            *cell = (c.into(), attr);
        }
    }

    /// `grid_line_puts`: the text from `col` while it fits; the cells it took.
    fn puts(&mut self, mut col: usize, s: &str, attr: Attr) -> usize {
        let start = col;
        for c in s.chars() {
            let w = super::stl::cells_of_pub(c.encode_utf8(&mut [0; 4]).as_bytes());
            if col + w > self.0.len() {
                break;
            }
            self.put(col, &c.to_string(), attr);
            for k in 1..w {
                self.put(col + k, "", attr);
            }
            col += w;
        }
        col - start
    }
}

impl Editor {
    /// `draw_tabline`: the row of the tab pages line, `cols` wide; what a click on each cell does goes to `tab_click_defs`.
    pub(super) fn tabline_spans(&mut self, cols: usize) -> Vec<super::render::Span> {
        use super::render::{Span, Style};
        use super::stl::ClickDef;
        // Clicking outside of tabs has no effect.
        self.tab_click_defs = vec![ClickDef::default(); cols];
        // Use the 'tabline' option if it's set (`win_redr_custom(NULL)`: its own window is the current one).
        let tal = self.buf.opts.tabline.clone();
        if !tal.is_empty() {
            let (spans, out) = self.custom_spans_dual(
                &tal,
                super::stl::StlOpt::Tabline,
                ' ',
                cols,
                "TabLineFill",
                true,
            );
            self.tab_click_defs = super::stl::click_defs(&out, cols, false);
            return spans;
        }
        let env = self.buf.opts.env();
        let env_alt = super::highlight::Env {
            gui: !env.gui,
            ..env
        };
        let global = |e: &Self, name: &str| -> Attr {
            (
                e.hl_groups.style(name, env).unwrap_or_default(),
                e.hl_groups.style(name, env_alt).unwrap_or_default(),
            )
        };
        // `win_hl_attr(wp, hlf)`: the group as 'winhighlight' of the window makes it.
        let of_win = |e: &Self, whl: &super::render::WinHl, name: &str| -> Attr {
            whl.group(name).unwrap_or_else(|| global(e, name))
        };
        // `hl_combine_attr(attr_fill, ..)`: the labels are drawn over `TabLineFill`, as the groups of a 'tabline' are (0.13).
        let over_fill =
            |fill: Attr, a: Attr| -> Attr { (fill.0.combine(a.0), fill.1.combine(a.1)) };
        let attr_fill = global(self, "TabLineFill");
        let attr_nosel = over_fill(attr_fill, global(self, "TabLine"));
        // `t_colors < 8`: the labels are told apart by `|` and the rest is `_`.
        let use_sep_chars = self.tty_caps().max_colors < 8;
        let cols_i = cols as i64;
        let mut cells = TabLineCells(vec![(" ".into(), attr_fill); cols]);
        let ntabs = self.tabs.len() as i64;
        let tabwidth = if ntabs > 0 {
            (cols_i - 1 + ntabs / 2) / ntabs
        } else {
            0
        }
        .max(6);
        let (mut attr, mut tabcount, mut col) = (attr_nosel, 0, 0i64);
        for i in 0..self.tabs.len() {
            if col >= cols_i - 4 {
                break;
            }
            let scol = col;
            let cwp = if i == self.cur_tab {
                self.win.id
            } else {
                self.tabs[i].curwin
            };
            let whl = self.win_hl(cwp, false);
            if i == self.cur_tab {
                attr = over_fill(attr_fill, of_win(self, &whl, "TabLineSel"));
            }
            if use_sep_chars && col > 0 {
                cells.put(col as usize, "|", attr);
                col += 1;
            }
            if i != self.cur_tab {
                attr = over_fill(attr_fill, of_win(self, &whl, "TabLine"));
            }
            cells.put(col as usize, " ", attr);
            col += 1;
            let (mut modified, mut wincount) = (false, 0);
            for w in self.tab_win_list(i) {
                let Some(w) = self.window_by_id(w) else {
                    continue;
                };
                if !w.config.focusable || w.config.hide {
                    continue;
                }
                wincount += 1;
                modified |= self.buffer(w.buf).is_some_and(|b| b.is_dirty());
            }
            if modified || wincount > 1 {
                if wincount > 1 {
                    let n = wincount.to_string();
                    if col + n.len() as i64 >= cols_i - 3 {
                        break;
                    }
                    let t = of_win(self, &whl, "Title");
                    cells.puts(col as usize, &n, (attr.0.combine(t.0), attr.1.combine(t.1)));
                    col += n.len() as i64;
                }
                if modified {
                    cells.put(col as usize, "+", attr);
                    col += 1;
                }
                cells.put(col as usize, " ", attr);
                col += 1;
            }
            let room = scol - col + tabwidth - 1;
            if room > 0 {
                let buf = self.window_by_id(cwp).map_or(self.buf.id, |w| w.buf);
                let name = self
                    .buffer(buf)
                    .map(super::stl::get_trans_bufname)
                    .unwrap_or_default();
                let name = super::script::shorten_dir_len(&name, 1);
                let width = |s: &str| super::stl::cells_of_pub(s.as_bytes()) as i64;
                let (mut len, mut p) = (width(&name), name.as_str());
                while len > room {
                    let Some(c) = p.chars().next() else { break };
                    len -= width(&p[..c.len_utf8()]);
                    p = &p[c.len_utf8()..];
                }
                let len = len.min(cols_i - col - 1);
                cells.puts(col as usize, p, attr);
                col += len;
            }
            cells.put(col as usize, " ", attr);
            col += 1;
            // Store the tab page number in tab_click_defs[], so that the mouse knows where each one is.
            tabcount += 1;
            let (a, b) = (scol.max(0) as usize, (col.max(0) as usize).min(cols));
            self.tab_click_defs[a..b.max(a)].fill(ClickDef {
                kind: 1,
                tabnr: tabcount,
                func: None,
            });
        }
        // Use 0 as tabpage number here, so that double-click opens a tabpage after the last one, and single-click goes to the next tabpage.
        let col = (col.max(0) as usize).min(cols);
        self.tab_click_defs[col..cols].fill(ClickDef {
            kind: 1,
            tabnr: 0,
            func: None,
        });
        for c in col..cols {
            cells.put(c, if use_sep_chars { "_" } else { " " }, attr_fill);
        }
        // Draw the 'showcmd' information if 'showcmdloc' == "tabline".
        if self.buf.opts.showcmd && self.buf.opts.showcmdloc == "tabline" {
            let several = i64::from(tabcount > 1);
            let n = cols_i - col as i64 - several * 3;
            let sc_width = n.min(10);
            if sc_width > 0 {
                let sc: String = self
                    .showcmd_text()
                    .chars()
                    .take(sc_width as usize)
                    .collect();
                cells.puts((cols_i - sc_width - several * 2) as usize, &sc, attr_nosel);
            }
        }
        // Put an "X" for closing the current tab if there are several.
        if tabcount > 1 && cols > 0 {
            cells.put(cols - 1, "X", attr_nosel);
            self.tab_click_defs[cols - 1] = ClickDef {
                kind: 2,
                tabnr: 999,
                func: None,
            };
        }
        let mut spans: Vec<Span> = Vec::new();
        for (text, (a, b)) in cells.0 {
            let style = Style::Dual(a, b);
            match spans.last_mut() {
                Some(l) if l.style == style => l.text.push_str(&text),
                _ => spans.push(Span { style, text }),
            }
        }
        spans
    }

    /// The number of tab pages.
    pub(super) fn tab_count(&self) -> usize {
        self.tabs.len()
    }

    /// `tabpage_index(curtab)`: the number of the current tab page (the first is 1).
    pub(super) fn cur_tabnr(&self) -> usize {
        self.cur_tab + 1
    }

    /// The index of the tab page with handle `h`.
    pub(super) fn tab_by_handle(&self, h: usize) -> Option<usize> {
        self.tabs.iter().position(|t| t.handle == h)
    }

    /// `tabline_height`: the row of the tab pages line ('showtabline': never, with two tab pages or more, always).
    pub(super) fn tabline_height(&self) -> usize {
        match self.buf.opts.showtabline {
            0 => 0,
            1 => usize::from(self.tabs.len() > 1),
            _ => 1,
        }
    }

    /// The windows of tab page `i` as a script sees them (`FOR_ALL_WINDOWS_IN_TAB`): the layout, then the floats.
    pub(super) fn tab_win_list(&self, i: usize) -> Vec<usize> {
        if i == self.cur_tab {
            return self.win_list();
        }
        let t = &self.tabs[i];
        let mut ids = Vec::new();
        t.split.leaves(&mut ids);
        ids.extend(t.floats.iter().copied());
        ids
    }

    /// The current window of tab page `i`.
    pub(super) fn tab_curwin(&self, i: usize) -> usize {
        if i == self.cur_tab {
            self.win.id
        } else {
            self.tabs[i].curwin
        }
    }

    /// `find_tabpage(n)`: 0 is the current tab page, 1 the first; None for no such tab page.
    pub(super) fn find_tabpage(&self, n: i64) -> Option<usize> {
        match n {
            0 => Some(self.cur_tab),
            n if n >= 1 && n as usize <= self.tabs.len() => Some(n as usize - 1),
            _ => None,
        }
    }

    /// `tp_localdir` of tab page `i`.
    pub(super) fn tab_localdir(&self, i: usize) -> Option<String> {
        if i == self.cur_tab {
            self.tp_localdir.clone()
        } else {
            self.tabs[i].localdir.clone()
        }
    }

    /// `tp_vars` of tab page `i`.
    pub(super) fn tab_vars_of(&self, i: usize) -> super::script::Vars {
        if i == self.cur_tab {
            self.tab_vars.clone()
        } else {
            self.tabs[i].vars.clone()
        }
    }

    /// `switch_win(win, tp, true)` and `restore_win`: `f` runs with tab page `i` and its window `id` current, as far as the layout
    /// goes (`unuse_tabpage`, `use_tabpage`: no autocommands, no screen work); the current tab page and window come back after,
    /// and the current window of tab page `i` stays what it was.
    pub(super) fn with_tab_window<R>(
        &mut self,
        i: usize,
        id: usize,
        f: impl FnOnce(&mut Self) -> R,
    ) -> R {
        if i == self.cur_tab {
            return self.with_window(id, f);
        }
        let (back, orig) = (self.cur_tab, self.win.id);
        let (h_back, h_i) = (self.tabs[back].handle, self.tabs[i].handle);
        let old_tp_curwin = self.tabs[i].curwin;
        self.tabs[back].curwin = orig;
        self.swap_tab(back);
        self.swap_tab(i);
        self.cur_tab = i;
        let actual = self
            .actual_cur
            .replace(self.actual_cur.unwrap_or((orig, self.buf.id)));
        // (`switch_win_noblock` and `restore_win_noblock` leave `w_cursor` alone: no `check_cursor`.)
        self.park_and_take_ext(id, false);
        let r = f(self);
        self.actual_cur = actual;
        // `restore_win_noblock`: the tab page comes back if it is still there (autocommands may have gone to it already).
        if let Some(j) = self.tab_by_handle(h_back) {
            let c = self.cur_tab;
            if c != j {
                let keep = self.tabs[c].curwin;
                self.swap_tab(c);
                // Don't change the curwin of the tabpage we temporarily visited.
                self.tabs[c].curwin = if self.tabs[c].handle == h_i {
                    old_tp_curwin
                } else {
                    keep
                };
                self.swap_tab(j);
                self.cur_tab = j;
            }
        }
        // The window comes back if it is still there; else the current window is one of the tab page.
        let list = self.win_list();
        if list.contains(&orig) {
            if self.win.id != orig {
                self.park_and_take_ext(orig, false);
            }
        } else if !list.contains(&self.win.id)
            && let Some(&w) = list.first()
        {
            self.park_and_take(w);
        }
        r
    }

    /// `b_nwindows`: the windows of every tab page that show buffer `buf`.
    pub(super) fn win_list_all_tabs_showing(&self, buf: usize) -> usize {
        self.all_tab_windows()
            .into_iter()
            .filter(|&w| self.win_buf(w) == buf)
            .count()
    }

    /// `FOR_ALL_TAB_WINDOWS`: the windows of every tab page, the tab pages in order.
    pub(super) fn all_tab_windows(&self) -> Vec<usize> {
        (0..self.tabs.len())
            .flat_map(|i| self.tab_win_list(i))
            .collect()
    }

    /// `win_find_tabpage`: the index of the tab page window `id` is in.
    pub(super) fn tab_of_win(&self, id: usize) -> Option<usize> {
        (0..self.tabs.len()).find(|&i| {
            self.tab_win_list(i).contains(&id) || (i == self.cur_tab && id == self.win.id)
        })
    }

    /// Exchanges the layout of the editor with the one tab page `i` keeps.
    pub(super) fn swap_tab(&mut self, i: usize) {
        use std::mem::swap;
        let t = &mut self.tabs[i];
        swap(&mut self.split, &mut t.split);
        swap(&mut self.prevwin, &mut t.prevwin);
        swap(&mut self.top_h, &mut t.top_h);
        swap(&mut self.dh, &mut t.dh);
        swap(&mut self.qf_snapshot, &mut t.qf_snapshot);
        swap(&mut self.tab_vars, &mut t.vars);
        swap(&mut self.tp_localdir, &mut t.localdir);
        swap(&mut self.tp_prevdir, &mut t.prevdir);
        swap(&mut self.floats, &mut t.floats);
        swap(&mut self.screen, &mut t.screen);
        swap(&mut self.tl_h, &mut t.tl_h);
        swap(self.diff.get_mut(), &mut t.diff);
        // What was worked out for the layout of the other tab page.
        (self.settled_shape, self.float_layout, self.cmd_settled) = (None, None, None);
    }

    /// The area the windows and the tab pages line have now (`Rows` less 'cmdheight').
    fn cur_area(&self) -> Rect {
        Rect {
            x: 0,
            y: 0,
            w: self.cols.max(1),
            h: self
                .term_rows
                .saturating_sub(self.buf.opts.cmdheight)
                .max(1),
        }
    }

    /// `win_new_screen_rows` and `win_new_screen_cols` of the current tab page: its frames take the area there is now (the screen or
    /// the tab pages line changed), the windows get their new sizes (`win_new_height`: `scroll_to_fraction`).
    pub(super) fn tab_refit(&mut self) {
        let area = self.cur_area();
        if !self.screen_drawn {
            self.screen = area;
            self.tl_h = self.tabline_height();
            return;
        }
        if area == self.screen && self.tl_h == self.tabline_height() {
            return;
        }
        let before = self.win_rects();
        self.screen_changed(area);
        self.layout_cur = Some(self.win.id);
        self.layout_changed(&before, true);
        self.layout_cur = None;
    }

    /// `leave_tabpage`: Visual mode ends and, with `leave_au`, `BufLeave` (when `new_curbuf` is another buffer), `WinLeave` and
    /// `TabLeave` run; false when they went to another tab page. Then the layout goes to the tab page.
    fn leave_tabpage(&mut self, new_curbuf: Option<usize>, leave_au: bool) -> bool {
        let tp = self.tabs[self.cur_tab].handle;
        let same = |e: &Self| e.tabs.get(e.cur_tab).is_some_and(|t| t.handle == tp);
        // `reset_VIsual_and_resel`.
        self.end_visual_mode();
        if leave_au {
            if new_curbuf != Some(self.buf.id) {
                self.au_buf(EVENT_BUFLEAVE, self.buf.id);
                if !same(self) {
                    return false;
                }
            }
            self.au_buf(EVENT_WINLEAVE, self.buf.id);
            if !same(self) {
                return false;
            }
            self.au_buf(EVENT_TABLEAVE, self.buf.id);
            if !same(self) {
                return false;
            }
        }
        let i = self.cur_tab;
        self.tabs[i].curwin = self.win.id;
        self.tabs[i].ch_used = self.buf.opts.cmdheight;
        self.tabs[i].ls_used = self.buf.opts.laststatus;
        self.swap_tab(i);
        true
    }

    /// `enter_tabpage`: tab page `i` becomes the current one (its layout comes back), its window is entered and, with `enter_au`,
    /// `WinEnter`, `TabEnter` and `BufEnter` (when the buffer is another one) run.
    fn enter_tabpage(&mut self, i: usize, old_curbuf: usize, enter_au: bool) {
        let next_prevwin = self.tabs[i].prevwin;
        let old_tab = self.tabs[self.cur_tab].handle;
        let (ch, ls) = (self.tabs[i].ch_used, self.tabs[i].ls_used);
        self.swap_tab(i);
        self.cur_tab = i;
        // `tp_ch_used`: each tab page has its 'cmdheight'; the frames are right for it.
        if self.buf.opts.cmdheight != ch {
            self.buf.opts.cmdheight = ch;
            self.on_global(|g| g.cmdheight = ch);
            self.share_global();
            self.min_set_ch = ch;
        }
        // `win_enter_ext(tp->tp_curwin, WEE_CURWIN_INVALID | ...)`: no `WinLeave`, the window that was current is not the previous one.
        let cur = self.tabs[i].curwin;
        let spk_c = self.spk_cursor();
        if cur != self.win.id {
            if spk_c {
                self.update_topline();
            }
            self.park_and_take(cur);
        }
        if !spk_c {
            self.win_enter_fix_cursor(false);
        }
        self.update_cwd(true);
        if enter_au {
            self.au_buf(EVENT_WINENTER, self.buf.id);
        }
        self.prevwin = next_prevwin.filter(|&p| self.window_by_id(p).is_some());
        // `last_status(false)`: 'laststatus' may have changed while the tab page was not current.
        if ls != self.buf.opts.laststatus && self.screen_drawn {
            let now = self.buf.opts.laststatus;
            self.buf.opts.laststatus = ls;
            let (rects, below) = (self.win_rects(), self.all_below());
            self.buf.opts.laststatus = now;
            self.laststatus_changed(&rects, &below, ls);
        }
        // `win_new_screen_rows`, `win_new_screen_cols`: the screen or the tab pages line changed since the tab page was left.
        self.tab_refit();
        self.enforce_win_size();
        self.diffg.need_scrollbind = true;
        self.lastused_tab = Some(old_tab);
        if enter_au {
            self.au_buf(EVENT_TABENTER, self.buf.id);
            if old_curbuf != self.buf.id {
                self.au_buf(EVENT_BUFENTER, self.buf.id);
            }
        }
        self.invalidate_screen();
    }

    /// `goto_tabpage_tp`: tab page `i` becomes the current one.
    pub(super) fn goto_tabpage_tp(&mut self, i: usize, enter_au: bool, leave_au: bool) {
        // `set_keep_msg(NULL, 0)`: no message is repeated in another tab page.
        self.keep_msg = None;
        if i == self.cur_tab {
            return;
        }
        let h = self.tabs[i].handle;
        let new_buf = self.win_buf(self.tabs[i].curwin);
        let old_curbuf = self.buf.id;
        self.skip_win_fix_scroll = true;
        if self.leave_tabpage(Some(new_buf), leave_au) {
            // Autocommands may have closed the tab page: the current one comes back.
            match self.tab_by_handle(h) {
                Some(j) => self.enter_tabpage(j, old_curbuf, enter_au),
                None => {
                    let j = self.cur_tab;
                    self.enter_tabpage(j, old_curbuf, enter_au);
                }
            }
        }
    }

    /// `goto_tabpage(n)` (`:tabnext N`, `Ngt`): 0 is the next tab page (the first after the last), a negative number goes that many back,
    /// 9999 is the last one; beeps when there is no such tab page.
    pub(super) fn goto_tabpage(&mut self, n: i64) {
        if self.scripts.textlock > 0 {
            // `text_locked_msg`.
            self.error("E565: Not allowed to change text or change window");
            return;
        }
        let count = self.tabs.len();
        if count == 1 {
            if n > 1 {
                self.beep_flush();
            }
            return;
        }
        let i = if n == 0 {
            (self.cur_tab + 1) % count
        } else if n < 0 {
            let back = (-n) as usize % count;
            (self.cur_tab + count - back) % count
        } else if n == LAST_TAB_NR {
            count - 1
        } else if (n as usize) <= count {
            n as usize - 1
        } else {
            self.beep_flush();
            return;
        };
        self.goto_tabpage_tp(i, true, true);
    }

    /// `goto_tabpage_lastused`: the tab page used before (`g<Tab>`); false when there is none.
    pub(super) fn goto_tabpage_lastused(&mut self) -> bool {
        let Some(i) = self.lastused_tab.and_then(|h| self.tab_by_handle(h)) else {
            return false;
        };
        self.goto_tabpage_tp(i, true, true);
        true
    }

    /// `goto_tabpage_win`: tab page `i`, then its window `id`.
    pub(super) fn goto_tabpage_win(&mut self, i: usize, id: usize) {
        self.goto_tabpage_tp(i, true, true);
        if self
            .tabs
            .get(self.cur_tab)
            .is_some_and(|t| Some(t.handle) == self.tabs.get(i).map(|t| t.handle))
            && self.win_list().contains(&id)
        {
            self.win_enter(id);
        }
    }

    /// `tabpage_move(nr)`: the current tab page goes after tab page `nr` (0: first).
    pub(super) fn tabpage_move(&mut self, nr: i64) {
        if self.tabs.len() == 1 || self.tabpage_move_disallowed > 0 {
            return;
        }
        // The tab page it goes after: `nr`, or the last one.
        let dst = (nr.max(1) as usize).min(self.tabs.len()) - 1;
        if dst == self.cur_tab || (nr > 0 && dst + 1 == self.cur_tab) {
            return;
        }
        let old_nr = self.cur_tab + 1;
        let t = self.tabs.remove(self.cur_tab);
        let at = if nr <= 0 {
            0
        } else if dst < self.cur_tab {
            dst + 1
        } else {
            dst
        };
        self.tabs.insert(at, t);
        self.cur_tab = at;
        self.tabmoved_au(old_nr, at + 1);
    }

    /// `win_new_tabpage(after, filename, true)`: a new tab page after tab page `after` (0: the current one, 1: first) with one window
    /// made like the current one, entered. False when it could not be made.
    pub(super) fn win_new_tabpage(&mut self, after: i64, filename: Option<&str>) -> bool {
        self.win_new_tabpage_ext(after, filename, true).is_some()
    }

    /// `win_new_tabpage(after, filename, enter, &first)`: the handle of the new tab page and its window. Without `enter` the current
    /// tab page stays (`unuse_tabpage`, no `leave_tabpage`); `WinNew` and `TabNew` run in the new window (`switch_win_noblock`).
    pub(super) fn win_new_tabpage_ext(
        &mut self,
        after: i64,
        filename: Option<&str>,
        enter: bool,
    ) -> Option<(usize, usize)> {
        if self.window_layout_locked() {
            return None;
        }
        if !enter {
            return Some(self.win_new_tabpage_noenter(after, filename));
        }
        let old = self.cur_tab;
        if !self.leave_tabpage(Some(self.buf.id), true) {
            return None;
        }
        self.last_tab_handle += 1;
        let handle = self.last_tab_handle;
        // `win_alloc_firstwin(old_curtab->tp_curwin)`: `win_init` makes it like the window of the old tab page.
        let mut w = self.new_split_window();
        self.copy_loclist_stack(self.win.id, &mut w);
        (w.jumps, w.jump_add, w.jump_idx) = (
            self.win.jumps.clone(),
            self.win.jump_add.clone(),
            self.win.jump_idx,
        );
        (w.tagstack, w.tagstackidx) = (self.win.tagstack.clone(), self.win.tagstackidx);
        (w.wrow, w.fraction, w.prev_fraction_row) =
            (self.win.wrow, self.win.fraction, self.win.prev_fraction_row);
        // We don't want cursor- and scroll-binding in the first window.
        (w.opts.scrollbind, w.opts.cursorbind) = (false, false);
        self.spk_win_init_tab(&mut w);
        let id = w.id;
        let mut tp = TabPage::new(
            handle,
            id,
            self.buf.opts.cmdheight,
            self.buf.opts.laststatus,
        );
        tp.localdir = self.tabs[old].localdir.clone();
        let at = match after {
            1 => 0,
            a if a > 1 => (a as usize - 1).min(self.tabs.len()),
            _ => old + 1,
        };
        self.tabs.insert(at, tp);
        self.spk_tab_size(&mut w);
        self.windows.push(w);
        // `win_init_size`, `last_status`: the window takes the whole area.
        self.swap_tab(at);
        self.cur_tab = at;
        self.screen = self.cur_area();
        self.tl_h = self.tabline_height();
        self.dh.clear();
        self.top_h = 0;
        self.park_and_take(id);
        self.prevwin = None;
        if let Some((_, _, w, h)) = self.win_box(id) {
            self.set_inner_size(w, h);
        }
        self.invalidate_screen();
        self.lastused_tab = Some(self.tabs[if old >= at { old + 1 } else { old }].handle);
        self.au_buf(EVENT_WINNEW, self.buf.id);
        self.au_buf(EVENT_WINENTER, self.buf.id);
        self.apply_autocmds(EVENT_TABNEW, filename, filename, false, Some(self.buf.id));
        self.au_buf(EVENT_TABENTER, self.buf.id);
        Some((handle, id))
    }

    /// `win_init` with 'splitkeep': the first window of a new tab page starts with the bottom line of the old window.
    fn spk_win_init_tab(&self, w: &mut super::windows::Window) {
        if !self.spk_cursor() {
            if self.buf.opts.splitkeep.starts_with('t') {
                w.top_sub = self.win.top_sub;
            }
            w.view.botline = self.win.view.botline;
        }
    }

    /// `win_init_size` and `last_status` of a new tab page (in the list already): its window takes the whole height and the row
    /// under the tab pages line as the ones 'splitkeep' looks from.
    fn spk_tab_size(&self, w: &mut super::windows::Window) {
        let tl = self.tabline_height();
        (w.prev_height, w.prev_winrow) = (self.cur_area().h.saturating_sub(tl + 1), tl);
    }

    /// The part of `win_new_tabpage` without `enter`.
    fn win_new_tabpage_noenter(&mut self, after: i64, filename: Option<&str>) -> (usize, usize) {
        let old = self.cur_tab;
        self.last_tab_handle += 1;
        let handle = self.last_tab_handle;
        let mut w = self.new_split_window();
        self.copy_loclist_stack(self.win.id, &mut w);
        (w.jumps, w.jump_add, w.jump_idx) = (
            self.win.jumps.clone(),
            self.win.jump_add.clone(),
            self.win.jump_idx,
        );
        (w.tagstack, w.tagstackidx) = (self.win.tagstack.clone(), self.win.tagstackidx);
        (w.wrow, w.fraction, w.prev_fraction_row) =
            (self.win.wrow, self.win.fraction, self.win.prev_fraction_row);
        // We don't want cursor- and scroll-binding in the first window.
        (w.opts.scrollbind, w.opts.cursorbind) = (false, false);
        self.spk_win_init_tab(&mut w);
        let id = w.id;
        let mut tp = TabPage::new(
            handle,
            id,
            self.buf.opts.cmdheight,
            self.buf.opts.laststatus,
        );
        tp.localdir = self.tabs[old].localdir.clone();
        let at = match after {
            1 => 0,
            a if a > 1 => (a as usize - 1).min(self.tabs.len()),
            _ => old + 1,
        };
        self.tabs.insert(at, tp);
        if at <= old {
            self.cur_tab += 1;
        }
        self.spk_tab_size(&mut w);
        self.windows.push(w);
        // `win_init_size`, `last_status`: the window takes the whole area of the new tab page.
        self.with_tab_window(at, id, |e| {
            e.screen = e.cur_area();
            e.tl_h = e.tabline_height();
            e.dh.clear();
            e.top_h = 0;
            e.prevwin = None;
            if let Some((_, _, w, h)) = e.win_box(id) {
                e.set_inner_size(w, h);
            }
        });
        // Tabline maybe added, or its contents changed.
        self.tab_refit();
        self.invalidate_screen();
        // Trigger autocommands in the context of the new window.
        if let Some(i) = self
            .tab_by_handle(handle)
            .filter(|&i| self.tab_win_list(i).contains(&id))
        {
            self.with_tab_window(i, id, |e| {
                e.au_buf(EVENT_WINNEW, e.buf.id);
                e.apply_autocmds(EVENT_TABNEW, filename, filename, false, Some(e.buf.id));
            });
        }
        (handle, id)
    }

    /// `may_open_tabpage`: `:tab {cmd}` opens a new tab page instead of splitting a window (once for the command).
    pub(super) fn may_open_tabpage(&mut self) -> bool {
        let n = if self.scripts.cmod_tab == 0 {
            self.postponed_split_tab
        } else {
            self.scripts.cmod_tab
        };
        if n == 0 {
            return false;
        }
        self.scripts.cmod_tab = 0;
        self.postponed_split_tab = 0;
        let ok = self.win_new_tabpage(n, None);
        if ok {
            self.au_buf(EVENT_TABNEWENTERED, self.buf.id);
        }
        ok
    }

    /// `trigger_tabclosedpre(tp)`: `TabClosedPre` with tab page `i` current.
    pub(super) fn trigger_tabclosedpre(&mut self, i: usize) {
        if !self.au.has_event(EVENT_TABCLOSEDPRE) || self.in_tabclosedpre {
            return;
        }
        let ptp = self.tabs[self.cur_tab].handle;
        self.goto_tabpage_tp(i, false, false);
        self.in_tabclosedpre = true;
        (self.split_disallowed, self.close_disallowed) =
            (self.split_disallowed + 1, self.close_disallowed + 1);
        self.apply_autocmds(EVENT_TABCLOSEDPRE, None, None, false, None);
        (self.split_disallowed, self.close_disallowed) =
            (self.split_disallowed - 1, self.close_disallowed - 1);
        self.in_tabclosedpre = false;
        // The tab page may have been closed: the first one then.
        let back = self.tab_by_handle(ptp).unwrap_or(0);
        self.goto_tabpage_tp(back, false, false);
    }

    /// `alt_tabpage`: the tab page that becomes current when the current one closes ('tabclose': `uselast`, `left`; else the next one).
    fn alt_tabpage(&self) -> usize {
        let tcl = &self.buf.opts.tabclose;
        let has = |f: &str| tcl.split(',').any(|x| x == f);
        if has("uselast")
            && let Some(i) = self.lastused_tab.and_then(|h| self.tab_by_handle(h))
            && i != self.cur_tab
        {
            return i;
        }
        // Use the next tab page if it exists and 'tabclose' does not contain 'left'.
        if !has("left") && self.cur_tab + 1 < self.tabs.len() {
            return self.cur_tab + 1;
        }
        // Find the last but one tab page.
        if self.cur_tab > 0 {
            self.cur_tab - 1
        } else {
            1
        }
    }

    /// `close_last_window_tabpage`: window `id`, the only one of the current tab page, is closed by going to another tab page first
    /// and closing it there; false when the tab page has other windows.
    pub(super) fn close_last_window_tabpage(&mut self, id: usize, free_buf: bool) -> bool {
        if self.win_list().len() != 1 || self.tabs.len() == 1 {
            return false;
        }
        let old_curbuf = self.buf.id;
        let prev = self.tabs[self.cur_tab].handle;
        let save_lastused = self.lastused_tab;
        // Leave autocommands run, the enter ones below.
        let alt = self.alt_tabpage();
        self.goto_tabpage_tp(alt, false, true);
        // Autocommands may have gone back to the tab page or closed the window.
        if let Some(i) = self.tab_by_handle(prev)
            && i != self.cur_tab
            && self.tab_win_list(i).first() == Some(&id)
        {
            self.win_close_othertab(id, free_buf, i);
        }
        // Entering the other tab page made the closed one the last used: the one before comes back when it is still there.
        if let Some(h) = save_lastused
            && self.tab_by_handle(h).is_some_and(|i| i != self.cur_tab)
        {
            self.lastused_tab = Some(h);
        }
        self.au_buf(EVENT_WINENTER, self.buf.id);
        self.au_buf(EVENT_TABENTER, self.buf.id);
        if old_curbuf != self.buf.id {
            self.au_buf(EVENT_BUFENTER, self.buf.id);
        }
        true
    }

    /// `win_close_othertab(win, free_buf, tp)`: window `id` of tab page `i`, which is not the current one, is closed; the tab page
    /// goes with its last window (`TabClosed`). False when it stays.
    pub(super) fn win_close_othertab(&mut self, id: usize, free_buf: bool, i: usize) -> bool {
        if self.split_disallowed > 0 || self.close_disallowed > 0 {
            self.error(super::windows::E1312);
            return false;
        }
        if self.aucmd_win == Some(id) {
            self.error(super::windows::E813);
            return false;
        }
        let h = self.tabs[i].handle;
        self.trigger_winclosed(id);
        if self.window_by_id(id).is_none() {
            return false;
        }
        let only = |e: &Self| {
            e.tab_by_handle(h)
                .is_some_and(|i| e.tab_win_list(i).len() == 1)
        };
        if only(self) && !self.tabs[i].did_tabclosedpre {
            self.trigger_tabclosedpre(i);
            if self.window_by_id(id).is_none() {
                return false;
            }
        }
        let Some(buf) = self.window_by_id(id).map(|w| w.buf) else {
            return false;
        };
        // `close_buffer`: the buffer leaves the window (it is hidden or unloaded).
        self.qf_unlist_on_close(id);
        let (b, opts, lnum, col) = {
            let w = self.window_by_id(id).expect("checked");
            (
                w.buf,
                w.opts.clone(),
                if w.line == 0 { 0 } else { w.line + 1 },
                w.col,
            )
        };
        self.save_winopts(b, id, opts, (lnum, col));
        // `close_buffer(win, buf, free_buf ? DOBUF_UNLOAD : 0)`: `BufWinLeave` and the unload when no other window shows it.
        if !self.shown_in_a_window_but(buf, id) {
            let action =
                self.leave_action(buf, free_buf.then_some(super::bufdel::BufAction::Unload));
            self.au.left = Some(buf);
            self.au_win_leave(buf, action.is_some());
            if let Some(a) = action
                && !self.shown_in_a_window_but(buf, id)
            {
                self.close_buffer_action(buf, a);
            }
        }
        // Autocommands may have closed the tab page or made it the current one.
        let Some(i) = self.tab_by_handle(h) else {
            return false;
        };
        if i == self.cur_tab || !self.tab_win_list(i).contains(&id) {
            return false;
        }
        let mut free_idx = 0;
        if self.tabs[i].split.first_leaf() == id && self.tab_win_list(i).len() == 1 {
            free_idx = i + 1;
            let tl = self.tabline_height();
            let t = self.tabs.remove(i);
            if i < self.cur_tab {
                self.cur_tab -= 1;
            }
            if self.lastused_tab == Some(t.handle) {
                self.lastused_tab = None;
            }
            if tl != self.tabline_height() {
                self.tab_refit();
            }
        } else {
            // The frames of the other tab page: its window goes, the others take the room as they would there.
            self.swap_tab(i);
            let saved_cur = std::mem::replace(&mut self.cur_tab, i);
            self.split.remove(id, None);
            if let Some(t) = self.floats.iter().position(|&f| f == id) {
                self.floats.remove(t);
            }
            self.split.equalize();
            if self.tabs[i].curwin == id {
                self.tabs[i].curwin = self.split.first_leaf();
            }
            if self.prevwin == Some(id) {
                self.prevwin = None;
            }
            self.cur_tab = saved_cur;
            self.swap_tab(i);
        }
        let alist = self.window_by_id(id).map_or(0, |w| w.alist);
        self.qf_free_all(Some(id));
        self.windows.retain(|w| w.id != id);
        self.alist_unlink_check(alist);
        self.free_window(id);
        if free_idx > 0 {
            let s = free_idx.to_string();
            let b = if self.buffer(buf).is_some() {
                buf
            } else {
                self.buf.id
            };
            self.apply_autocmds(EVENT_TABCLOSED, Some(&s), Some(&s), false, Some(b));
        }
        true
    }

    /// `get_tabpage_arg`: the tab page `:tabnext`, `:tabclose`, `:tabonly`, `:tabmove` name with their argument or count; the
    /// error is the command's.
    pub(super) fn get_tabpage_arg(
        &self,
        name: &str,
        arg: &str,
        count: Option<i64>,
        cmd_before: &str,
    ) -> Result<i64, String> {
        let unaccept0 = i64::from(name != "tabmove");
        let cur = self.cur_tabnr() as i64;
        let last = self.tabs.len() as i64;
        let invarg = || format!("E475: Invalid argument: {arg}");
        if !arg.is_empty() {
            let (relative, p) = match arg.as_bytes()[0] {
                b'-' => (-1, &arg[1..]),
                b'+' => (1, &arg[1..]),
                _ => (0, arg),
            };
            let digits = p.bytes().take_while(u8::is_ascii_digit).count();
            let n: i64 = p[..digits].parse().unwrap_or(0);
            let rest = &p[digits..];
            let mut tab = n;
            if relative == 0 {
                if rest == "$" && digits == 0 {
                    tab = last;
                } else if rest == "#" && digits == 0 {
                    match self.lastused_tab.and_then(|h| self.tab_by_handle(h)) {
                        Some(i) => tab = i as i64 + 1,
                        None => return Err(format!("E475: Invalid value for argument {arg}")),
                    }
                } else if digits == 0 || !rest.is_empty() || n > last {
                    return Err(invarg());
                }
            } else {
                if p.is_empty() {
                    tab = 1;
                } else if digits == 0 || p.starts_with('-') || !rest.is_empty() || n == 0 {
                    return Err(invarg());
                }
                tab = tab * relative + cur;
                if unaccept0 == 0 && relative == -1 {
                    tab -= 1;
                }
            }
            if tab < unaccept0 || tab > last {
                return Err(invarg());
            }
            Ok(tab)
        } else if let Some(n) = count {
            if unaccept0 == 1 && n == 0 {
                return Err("E16: Invalid range".into());
            }
            let mut tab = n;
            // `:-tabmove`: the count follows a `-`.
            if unaccept0 == 0
                && cmd_before
                    .trim_end_matches(|c: char| c.is_ascii_digit() || c == ' ' || c == '\t')
                    .ends_with('-')
            {
                tab -= 1;
                if tab < unaccept0 {
                    return Err("E16: Invalid range".into());
                }
            }
            Ok(tab)
        } else {
            Ok(match name {
                "tabnext" => {
                    if cur + 1 > last {
                        1
                    } else {
                        cur + 1
                    }
                }
                "tabmove" => last,
                _ => cur,
            })
        }
    }

    /// `ex_tabnext` (`:tabnext`, `:tabprevious`, `:tabNext`, `:tabfirst`, `:tabrewind`, `:tablast`).
    pub(super) fn ex_tabnext(
        &mut self,
        name: &str,
        arg: &str,
        count: Option<i64>,
        before: &str,
    ) -> Result<(), String> {
        match name {
            "tabfirst" | "tabrewind" => self.goto_tabpage(1),
            "tablast" => self.goto_tabpage(LAST_TAB_NR),
            "tabprevious" | "tabNext" => {
                let n = if !arg.is_empty() {
                    let ok = arg.bytes().all(|b| b.is_ascii_digit());
                    let n: i64 = arg.parse().unwrap_or(0);
                    if !ok || n == 0 {
                        return Err(format!("E475: Invalid argument: {arg}"));
                    }
                    n
                } else {
                    match count {
                        None => 1,
                        Some(n) if n < 1 => return Err("E16: Invalid range".into()),
                        Some(n) => n,
                    }
                };
                self.goto_tabpage(-n);
            }
            _ => {
                let n = self.get_tabpage_arg("tabnext", arg, count, before)?;
                self.goto_tabpage(n);
            }
        }
        Ok(())
    }

    /// `ex_splitview` of `:tabnew`, `:tabedit` and `:tabfind`: a new tab page (after the `:tab` one, or tab page `count`), then
    /// `do_exedit`; `TabNewEntered`; the window left gets the file as its alternate one.
    pub(super) fn ex_tab_splitview(
        &mut self,
        name: &str,
        forceit: bool,
        count: Option<i64>,
        arg: &str,
    ) -> Result<(), String> {
        let old = self.win.id;
        let fname = if name == "tabfind" {
            let f = if !self.get_findfunc().0.is_empty() {
                self.findfunc_find_file(arg, count.unwrap_or(1))
            } else {
                let mut st = super::script::filesearch::Find::empty();
                self.find_file_in_path(&mut st, Some(arg), super::script::filesearch::FNAME_MESS)
            };
            let Some(f) = f else { return Ok(()) };
            f
        } else {
            arg.to_string()
        };
        let after = if self.scripts.cmod_tab != 0 {
            self.scripts.cmod_tab
        } else {
            count.map_or(0, |n| n + 1)
        };
        if !self.win_new_tabpage(after, Some(&fname)) {
            return Ok(());
        }
        let r = if fname.is_empty() {
            self.enew(forceit, true, true)
        } else {
            self.edit_file(&fname, forceit, false)
        };
        self.au_buf(EVENT_TABNEWENTERED, self.buf.id);
        let cur = self.buf.id;
        // (`win_valid`: only a window of the current tab page, which the old one is only when autocommands went back.)
        if self.win.id != old
            && self.win_list().contains(&old)
            && self.window_by_id(old).is_some_and(|w| w.buf != cur)
        {
            self.with_window(old, |e| e.win.alt = Some(cur));
        }
        r
    }

    /// `tabpage_new`: `:tabnew`.
    pub(super) fn tabpage_new(&mut self) {
        if let Err(e) = self.ex_tab_splitview("tabnew", false, None, "") {
            self.error(e);
        }
    }

    /// `qf_goto_tabwin_with_file`: the first window of any tab page that shows buffer `fnum` is entered.
    pub(super) fn qf_goto_tabwin_with_file(&mut self, fnum: usize) -> bool {
        for i in 0..self.tabs.len() {
            if let Some(w) = self
                .tab_win_list(i)
                .into_iter()
                .find(|&w| self.win_buf(w) == fnum)
            {
                self.goto_tabpage_win(i, w);
                return true;
            }
        }
        false
    }

    /// `ex_tabmove`.
    pub(super) fn ex_tabmove(
        &mut self,
        arg: &str,
        count: Option<i64>,
        before: &str,
    ) -> Result<(), String> {
        let n = self.get_tabpage_arg("tabmove", arg, count, before)?;
        self.tabpage_move(n);
        Ok(())
    }

    /// `ex_tabclose`.
    pub(super) fn ex_tabclose(
        &mut self,
        forceit: bool,
        arg: &str,
        count: Option<i64>,
        before: &str,
    ) -> Result<(), String> {
        if self.tabs.len() == 1 {
            self.error("E784: Cannot close last tab page");
            return Ok(());
        }
        if self.window_layout_locked() {
            return Ok(());
        }
        let n = self.get_tabpage_arg("tabclose", arg, count, before)?;
        let Some(i) = (n >= 1 && (n as usize) <= self.tabs.len()).then(|| n as usize - 1) else {
            self.beep_flush();
            return Ok(());
        };
        if i != self.cur_tab {
            self.tabpage_close_other(i, forceit);
        } else if self.scripts.textlock == 0 && self.buf.ro_locked == 0 {
            self.tabpage_close(forceit);
        }
        Ok(())
    }

    /// `ex_tabonly`.
    pub(super) fn ex_tabonly(
        &mut self,
        forceit: bool,
        arg: &str,
        count: Option<i64>,
        before: &str,
    ) -> Result<(), String> {
        if self.tabs.len() == 1 {
            self.info("Already only one tab page");
            return Ok(());
        }
        if self.window_layout_locked() {
            return Ok(());
        }
        let n = self.get_tabpage_arg("tabonly", arg, count, before)?;
        self.goto_tabpage(n);
        // Repeat this up to a 1000 times, because autocommands may mess up the lists.
        for _ in 0..1000 {
            let Some(i) = (0..self.tabs.len()).find(|&i| i != self.cur_tab) else {
                break;
            };
            let h = self.tabs[i].handle;
            self.tabpage_close_other(i, forceit);
            // if we failed to close it quit
            if self.tab_by_handle(h).is_some() {
                break;
            }
            if self.tabs.len() == 1 {
                break;
            }
        }
        Ok(())
    }

    /// `tabpage_close`: the windows of the current tab page are closed, the last one closes it.
    pub(super) fn tabpage_close(&mut self, forceit: bool) {
        if self.window_layout_locked() {
            return;
        }
        let i = self.cur_tab;
        self.trigger_tabclosedpre(i);
        let h = self.tabs[self.cur_tab].handle;
        self.tabs[self.cur_tab].did_tabclosedpre = true;
        while self.win.float.is_some() {
            let id = self.win.id;
            if self.ex_win_close(forceit, id).is_err() || self.win.id == id {
                break;
            }
        }
        if self.win_list().len() > 1 {
            self.only_window(forceit, true, true);
        }
        if self.win_list().len() == 1 {
            let id = self.win.id;
            if let Err(e) = self.ex_win_close(forceit, id) {
                self.error(e);
            }
        }
        if let Some(i) = self.tab_by_handle(h)
            && i == self.cur_tab
        {
            self.tabs[i].did_tabclosedpre = false;
        }
    }

    /// `tabpage_close_other`: the windows of tab page `i` (not the current one) are closed, the last one first.
    pub(super) fn tabpage_close_other(&mut self, i: usize, forceit: bool) {
        if self.window_layout_locked() {
            return;
        }
        self.trigger_tabclosedpre(i);
        let h = self.tabs[i].handle;
        if let Some(i) = self.tab_by_handle(h) {
            self.tabs[i].did_tabclosedpre = true;
        }
        for _ in 0..1000 {
            let Some(i) = self.tab_by_handle(h) else {
                return;
            };
            let Some(&wp) = self.tab_win_list(i).last() else {
                return;
            };
            self.ex_win_close_other(forceit, wp, i);
            // Autocommands may delete the tab page under our fingers.
            let Some(i) = self.tab_by_handle(h) else {
                return;
            };
            // We may fail to close a window with a modified buffer.
            if self.tab_win_list(i).last() == Some(&wp) {
                self.tabs[i].did_tabclosedpre = false;
                return;
            }
        }
    }

    /// `ex_win_close(forceit, win, tp)` for a window of another tab page: a changed buffer that would be lost is not closed (`E37`,
    /// `E162` with 'confirm').
    fn ex_win_close_other(&mut self, forceit: bool, id: usize, i: usize) {
        let Some(buf) = self.window_by_id(id).map(|w| w.buf) else {
            return;
        };
        let hidden = self
            .buffer(buf)
            .is_some_and(|b| b.opts.bufhidden.starts_with('h'))
            || (self.buf_hide()
                && !self
                    .buffer(buf)
                    .is_some_and(|b| b.opts.bufhidden.starts_with(['u', 'd', 'w'])));
        let mut dirty = self.buffer(buf).is_some_and(|b| b.is_dirty());
        let nwin = usize::from(self.win.buf == buf)
            + self
                .windows
                .iter()
                .filter(|w| w.buf == buf && Some(w.id) != self.aucmd_win)
                .count();
        if !hidden && dirty && nwin <= 1 && !forceit {
            if !(self.confirm_on() && self.buf.opts.write) {
                self.error(super::ex::DIRTY);
                return;
            }
            self.dialog_changed(buf, false);
            if self.buffer(buf).is_some() && self.buf_changed(buf) {
                return;
            }
            dirty = false;
        }
        self.win_close_othertab(id, !hidden && !dirty, i);
    }

    /// `ex_tabs`: `:tabs`, the tab pages and their windows (`>` current window, `#` the window of the tab page used before, `+`
    /// changed).
    pub(super) fn ex_tabs(&mut self) {
        let lastused_win = self
            .lastused_tab
            .and_then(|h| self.tab_by_handle(h))
            .map(|i| self.tab_curwin(i));
        let home = std::env::var("HOME").unwrap_or_default();
        let mut rows = Vec::new();
        for i in 0..self.tabs.len() {
            rows.push(format!("Tab page {}", i + 1));
            for id in self.tab_win_list(i) {
                if self
                    .window_by_id(id)
                    .is_some_and(|w| !w.config.focusable || w.config.hide)
                {
                    continue;
                }
                let b = self.win_buf(id);
                let mark = if id == self.win.id {
                    '>'
                } else if Some(id) == lastused_win {
                    '#'
                } else {
                    ' '
                };
                let dirty = self.buffer(b).is_some_and(|b| b.is_dirty());
                let name = self
                    .buffer(b)
                    .map(|b| super::short_name(&b.name(), &home))
                    .unwrap_or_default();
                rows.push(format!(
                    "{mark} {} {}",
                    if dirty { '+' } else { ' ' },
                    super::messages::trans(&name, false)
                ));
            }
        }
        self.info_rows_paged(rows.join("\n"), false, super::messages::AfterQ::RowText);
    }
}

// ---- the API of tab pages (`api/tabpage.c`, `nvim_list_tabpages()` and its relatives of `api/vim.c`, `nvim_win_get_tabpage()`) ----

use super::script::Value;
use super::script::usercmd::{api_err, api_type};

/// A `Tabpage` argument (`Wrong type ...` before the call).
fn api_tabpage(v: &Value, argn: usize, fname: &str) -> Result<i64, String> {
    match v {
        Value::Int(n) => Ok(*n),
        _ => Err(format!(
            "Wrong type for argument {argn} when calling {fname}, expecting Tabpage"
        )),
    }
}

/// A `String` argument.
fn api_string(v: &Value, argn: usize, fname: &str) -> Result<String, String> {
    match v {
        Value::Str(s) => Ok(s.to_string()),
        _ => Err(format!(
            "Wrong type for argument {argn} when calling {fname}, expecting String"
        )),
    }
}

/// A `Boolean` argument: a Boolean, or a Number that is not negative.
pub(in crate::editor) fn api_arg_bool(v: &Value, argn: usize, fname: &str) -> Result<bool, String> {
    match v {
        Value::Bool(b) => Ok(*b),
        Value::Int(n) if *n >= 0 => Ok(*n != 0),
        _ => Err(format!(
            "Wrong type for argument {argn} when calling {fname}, expecting Boolean"
        )),
    }
}

/// `vim_to_object` and back (`object_to_vim`): what a value is once it went through the API. Funcrefs and a container met again inside
/// itself are nil, a Blob is a String; Lists and Dictionaries are new ones.
pub(in crate::editor) fn api_roundtrip(v: &Value) -> Value {
    use super::script::value::Gc;
    fn same(a: &Value, b: &Value) -> bool {
        match (a, b) {
            (Value::List(x), Value::List(y)) => Gc::ptr_eq(x, y),
            (Value::Dict(x), Value::Dict(y)) => Gc::ptr_eq(x, y),
            _ => false,
        }
    }
    fn go(v: &Value, seen: &mut Vec<Value>) -> Value {
        match v {
            Value::Func(_) | Value::Partial(_) => Value::None,
            Value::Blob(b) => super::script::bytestr::str_value(&b.borrow().bytes),
            Value::List(_) | Value::Dict(_) if seen.iter().any(|s| same(s, v)) => Value::None,
            Value::List(l) => {
                seen.push(v.clone());
                let items = l.borrow().iter().map(|x| go(x, seen)).collect();
                seen.pop();
                Value::list(items)
            }
            Value::Dict(d) => {
                seen.push(v.clone());
                let items = d
                    .borrow()
                    .iter()
                    .map(|(k, x)| (k.clone(), go(x, seen)))
                    .collect();
                seen.pop();
                Value::dict(items)
            }
            v => v.clone(),
        }
    }
    go(v, &mut Vec::new())
}

impl Editor {
    /// `find_tab_by_handle`: 0 is the current tab page.
    fn find_tab_by_handle(&self, n: i64) -> Result<usize, String> {
        if n == 0 {
            return Ok(self.cur_tab);
        }
        usize::try_from(n)
            .ok()
            .and_then(|h| self.tab_by_handle(h))
            .ok_or_else(|| format!("Invalid tabpage id: {n}"))
    }

    /// `textlock_check`: the API functions with `FUNC_API_TEXTLOCK` fail while the text is locked (`E565`).
    fn api_textlock(&self) -> Result<(), String> {
        if self.scripts.textlock > 0 {
            return Err("E565: Not allowed to change text or change window".into());
        }
        Ok(())
    }
}

fn api_result(e: &mut Editor, r: Result<Value, String>) -> Value {
    r.unwrap_or_else(|m| api_err(e, m))
}

/// `nvim_list_tabpages()`.
pub(in crate::editor) fn f_nvim_list_tabpages(e: &mut Editor, _: &[Value]) -> Value {
    Value::list(e.tabs.iter().map(|t| Value::Int(t.handle as i64)).collect())
}

/// `nvim_get_current_tabpage()`.
pub(in crate::editor) fn f_nvim_get_current_tabpage(e: &mut Editor, _: &[Value]) -> Value {
    Value::Int(e.tabs[e.cur_tab].handle as i64)
}

/// `nvim_set_current_tabpage({tabpage})`: `goto_tabpage_tp` with the autocommands.
pub(in crate::editor) fn f_nvim_set_current_tabpage(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| {
        let n = api_tabpage(&a[0], 1, "nvim_set_current_tabpage")?;
        e.api_textlock()?;
        let i = e.find_tab_by_handle(n)?;
        let ((), m) = e.api_try(|e| e.goto_tabpage_tp(i, true, true));
        m.map_or(Ok(Value::None), Err)
    })();
    api_result(e, r)
}

/// `nvim_tabpage_list_wins({tabpage})`.
pub(in crate::editor) fn f_nvim_tabpage_list_wins(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| -> Result<Value, String> {
        let i = e.find_tab_by_handle(api_tabpage(&a[0], 1, "nvim_tabpage_list_wins")?)?;
        Ok(Value::list(
            e.tab_win_list(i)
                .into_iter()
                .map(|w| Value::Int(w as i64))
                .collect(),
        ))
    })();
    match r {
        Ok(v) => v,
        Err(m) => api_err(e, m),
    }
}

/// `nvim_tabpage_get_var({tabpage}, {name})`: `dict_get_value`.
pub(in crate::editor) fn f_nvim_tabpage_get_var(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| {
        let n = api_tabpage(&a[0], 1, "nvim_tabpage_get_var")?;
        let name = api_string(&a[1], 2, "nvim_tabpage_get_var")?;
        let i = e.find_tab_by_handle(n)?;
        let vars = e.tab_vars_of(i);
        let v = vars.borrow().get(&name).cloned();
        v.map(|v| api_roundtrip(&v))
            .ok_or_else(|| format!("Key not found: {name}"))
    })();
    api_result(e, r)
}

/// `nvim_tabpage_set_var({tabpage}, {name}, {value})` and `nvim_tabpage_del_var({tabpage}, {name})`: `dict_set_var`.
fn tabpage_set_var(e: &mut Editor, a: &[Value], del: bool) -> Value {
    let fname = if del {
        "nvim_tabpage_del_var"
    } else {
        "nvim_tabpage_set_var"
    };
    let r = (|| {
        let n = api_tabpage(&a[0], 1, fname)?;
        let name = api_string(&a[1], 2, fname)?;
        let i = e.find_tab_by_handle(n)?;
        let vars = e.tab_vars_of(i);
        let mut d = vars.borrow_mut();
        // `dict_check_writable`.
        if let Some(it) = d.map.get(name.as_str()) {
            use super::script::value::{DI_FIX, DI_LOCK, DI_RO};
            if it.flags & DI_RO != 0 {
                return Err(format!("Key is read-only: {name}"));
            } else if it.flags & DI_LOCK != 0 || it.lock != super::script::value::Lock::Unlocked {
                return Err(format!("Key is locked: {name}"));
            } else if del && it.flags & DI_FIX != 0 {
                return Err(format!("Key is fixed: {name}"));
            }
        }
        if del {
            d.remove(&name)
                .ok_or_else(|| format!("Key not found: {name}"))?;
        } else {
            d.insert(name.as_str().into(), api_roundtrip(&a[2]));
        }
        Ok(Value::None)
    })();
    api_result(e, r)
}

pub(in crate::editor) fn f_nvim_tabpage_set_var(e: &mut Editor, a: &[Value]) -> Value {
    tabpage_set_var(e, a, false)
}

pub(in crate::editor) fn f_nvim_tabpage_del_var(e: &mut Editor, a: &[Value]) -> Value {
    tabpage_set_var(e, a, true)
}

/// `nvim_tabpage_get_win({tabpage})`: `tp_curwin`.
pub(in crate::editor) fn f_nvim_tabpage_get_win(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| {
        let i = e.find_tab_by_handle(api_tabpage(&a[0], 1, "nvim_tabpage_get_win")?)?;
        Ok(Value::Int(if i == e.cur_tab {
            e.win.id
        } else {
            e.tabs[i].curwin
        } as i64))
    })();
    api_result(e, r)
}

/// `nvim_tabpage_set_win({tabpage}, {win})`: `win_goto` in the current tab page, else it becomes `tp_curwin` of the other one.
pub(in crate::editor) fn f_nvim_tabpage_set_win(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| {
        let n = api_tabpage(&a[0], 1, "nvim_tabpage_set_win")?;
        let Value::Int(w) = &a[1] else {
            return Err(
                "Wrong type for argument 2 when calling nvim_tabpage_set_win, expecting Window"
                    .into(),
            );
        };
        let i = e.find_tab_by_handle(n)?;
        let wp = e.find_window_by_handle(*w)?;
        if !e.tab_win_list(i).contains(&wp) {
            return Err(format!(
                "Window does not belong to tabpage {}",
                e.tabs[i].handle
            ));
        }
        if i == e.cur_tab {
            let ((), m) = e.api_try(|e| e.win_goto(wp));
            if let Some(m) = m {
                return Err(m);
            }
        } else if e.tabs[i].curwin != wp {
            e.tabs[i].prevwin = Some(e.tabs[i].curwin);
            e.tabs[i].curwin = wp;
        }
        Ok(Value::None)
    })();
    api_result(e, r)
}

/// `nvim_tabpage_get_number({tabpage})`: `tabpage_index`.
pub(in crate::editor) fn f_nvim_tabpage_get_number(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| {
        Ok(Value::Int(
            e.find_tab_by_handle(api_tabpage(&a[0], 1, "nvim_tabpage_get_number")?)? as i64 + 1,
        ))
    })();
    api_result(e, r)
}

/// `nvim_tabpage_is_valid({tabpage})`.
pub(in crate::editor) fn f_nvim_tabpage_is_valid(e: &mut Editor, a: &[Value]) -> Value {
    match api_tabpage(&a[0], 1, "nvim_tabpage_is_valid") {
        Ok(n) => Value::Bool(e.find_tab_by_handle(n).is_ok()),
        Err(m) => api_err(e, m),
    }
}

/// `nvim_win_get_tabpage({window})`: `win_find_tabpage`.
pub(in crate::editor) fn f_nvim_win_get_tabpage(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| {
        let Value::Int(w) = &a[0] else {
            return Err(
                "Wrong type for argument 1 when calling nvim_win_get_tabpage, expecting Window"
                    .into(),
            );
        };
        let id = e.find_window_by_handle(*w)?;
        Ok(Value::Int(
            e.tab_of_win(id).map_or(0, |i| e.tabs[i].handle) as i64
        ))
    })();
    api_result(e, r)
}

/// `nvim_open_tabpage({buffer}, {enter}, {config})`: `win_new_tabpage(after + 1, NULL, enter)`, then the buffer in its window.
pub(in crate::editor) fn f_nvim_open_tabpage(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| {
        const F: &str = "nvim_open_tabpage";
        let Value::Int(bn) = &a[0] else {
            return Err(format!(
                "Wrong type for argument 1 when calling {F}, expecting Buffer"
            ));
        };
        let enter = api_arg_bool(&a[1], 2, F)?;
        let o = super::script::usercmd::keydict(&a[2], &["after"]).map_err(|m| {
            if m.is_empty() {
                format!(
                    "Wrong type for argument 3 when calling {F}, expecting Dict(tabpage_config) *"
                )
            } else {
                m
            }
        })?;
        let mut after = -1;
        for (k, v) in &o {
            match v {
                Value::Int(n) => after = *n,
                v => {
                    return Err(format!(
                        "Invalid '{k}': expected Integer, got {}",
                        api_type(v)
                    ));
                }
            }
        }
        e.api_textlock()?;
        let b = super::script::usercmd::find_buffer(e, *bn)?;
        let (r, m) = e.api_try(|e| e.win_new_tabpage_ext(after + 1, None, enter));
        let Some((tp, wp)) = r else {
            return Err(m.unwrap_or_else(|| "Failed to create new tabpage".into()));
        };
        let closed = |e: &Editor| e.tab_by_handle(tp).is_none();
        if closed(e) {
            return Err("Tabpage was closed immediately".into());
        }
        // Set the buffer in the new window if different from current.
        let i = e.tab_by_handle(tp).expect("checked");
        if e.tab_win_list(i).contains(&wp) && e.win_buf(wp) != b {
            // If not entering `wp`, block Enter and Leave events.
            let no_enter_leave = e.win.id != wp;
            if no_enter_leave {
                (e.au_no_enter, e.au_no_leave) = (e.au_no_enter + 1, e.au_no_leave + 1);
            }
            let r = e.win_set_buf(wp, b);
            if no_enter_leave {
                (e.au_no_enter, e.au_no_leave) = (e.au_no_enter - 1, e.au_no_leave - 1);
            }
            if closed(e) {
                return Err("Tabpage was closed immediately".into());
            }
            r?;
        }
        Ok(Value::Int(tp as i64))
    })();
    api_result(e, r)
}
