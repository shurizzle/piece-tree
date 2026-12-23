//! The window of a quickfix or location list (`quickfix.c`): `:copen`, `:cwindow`, `:cclose`, `:cbottom` and their `l` forms, the
//! buffer that shows the list (`qf_fill_buffer`, 'quickfixtextfunc'), the cursor kept on the current entry (`qf_win_pos_update`) and
//! `<CR>` in it (`qf_view_result`).

use super::Editor;
use super::quickfix::{QF_STACK, QF_WINHEIGHT, Qflt, qf_fmt_text, qf_range_text, qf_types};
use super::script::Value;
use super::script::funcs::int;
use super::script::value::DictMap;

impl Editor {
    /// `is_qf_win`: whether window `w` shows stack `qi`.
    fn is_qf_win(&self, w: usize, qi: usize) -> bool {
        // A window displaying the quickfix buffer will have the w_llist_ref field set to NULL.  A window displaying a location list buffer
        // will have the w_llist_ref pointing to the location list.
        let Some(win) = self.window_by_id(w) else {
            return false;
        };
        if !self.buffer(win.buf).is_some_and(|b| b.opts.bt_quickfix()) {
            return false;
        }
        let kind = self.qf.stacks.get(&qi).map(|q| q.kind);
        (kind == Some(Qflt::Quickfix) && win.llist_ref.is_none())
            || (kind == Some(Qflt::Location) && win.llist_ref == Some(qi))
    }

    /// `qf_find_win`: the window that shows stack `qi`.
    pub(super) fn qf_find_win(&self, qi: usize) -> Option<usize> {
        self.win_list().into_iter().find(|&w| self.is_qf_win(w, qi))
    }

    /// `qf_find_buf`: the buffer of the window of stack `qi`.
    fn qf_find_buf(&mut self, qi: usize) -> Option<usize> {
        let bufnr = self.qf.stacks.get(&qi)?.bufnr;
        if bufnr != 0 {
            if self.buffer(bufnr).is_some() {
                return Some(bufnr);
            }
            // buffer is no longer present
            self.qf_set_bufnr(qi, 0);
        }
        self.all_tab_windows()
            .into_iter()
            .find(|&w| self.is_qf_win(w, qi))
            .and_then(|w| self.window_by_id(w))
            .map(|w| w.buf)
    }

    /// `qf_set_title_var`: `w:quickfix_title` of window `w` when the list has a title.
    fn qf_set_title_var(&mut self, w: usize, title: Option<&str>) {
        let Some(t) = title else { return };
        if let Some(win) = self.window_mut_any(w) {
            win.vars
                .borrow_mut()
                .insert("quickfix_title".into(), Value::Str(t.into()));
        }
    }

    /// `qf_update_win_titlevar`: `w:quickfix_title` in the windows of stack `qi`.
    pub(super) fn qf_update_win_titlevar(&mut self, qi: usize) {
        let title = self
            .qi(qi)
            .lists
            .get(self.qi(qi).curlist)
            .and_then(|l| l.title.clone());
        for w in self.all_tab_windows() {
            if self.is_qf_win(w, qi) {
                self.qf_set_title_var(w, title.as_deref());
            }
        }
    }

    /// `qf_win_goto`: the cursor of the list window `w` on line `lnum` (1-based).
    fn qf_win_goto(&mut self, w: usize, lnum: usize) {
        self.with_window(w, |e| {
            e.win.line = lnum.saturating_sub(1).min(e.line_count().saturating_sub(1));
            e.win.col = 0;
            e.win.want_col = 0;
            e.win.want_set = false;
            e.update_topline();
        });
    }

    /// `qf_win_pos_update`: the cursor of the list window on the current entry; whether there is such a window.
    pub(super) fn qf_win_pos_update(&mut self, qi: usize, old_qf_index: usize) -> bool {
        let qf_index = self
            .qi(qi)
            .lists
            .get(self.qi(qi).curlist)
            .map_or(0, |l| l.index);
        // Put the cursor on the current error in the quickfix window, so that it's viewable.
        let win = self.qf_find_win(qi);
        if let Some(w) = win {
            let count = self
                .window_by_id(w)
                .and_then(|x| self.buffer(x.buf))
                .map_or(0, |b| b.doc.text().line_count());
            if qf_index <= count && old_qf_index != qf_index {
                self.qf_win_goto(w, qf_index);
            }
        }
        win.is_some()
    }

    /// `qf_current_entry`: the number of the current entry of the list window `w` shows.
    pub(super) fn qf_current_entry(&self, w: usize) -> usize {
        let qi = if self.is_ll_window(w) {
            self.window_by_id(w).and_then(|x| x.llist_ref)
        } else {
            Some(QF_STACK)
        };
        qi.and_then(|q| self.qf.stacks.get(&q))
            .and_then(|q| q.lists.get(q.curlist))
            .map_or(0, |l| l.index)
    }

    /// `qf_update_buffer`: the buffer of the window of stack `qi`, if there is one, shows the current list again (from the entry after
    /// `old_last` only, for entries added).
    pub(super) fn qf_update_buffer(&mut self, qi: usize, old_last: Option<usize>) {
        // Check if a buffer for the quickfix list exists.  Update it.
        let Some(buf) = self.qf_find_buf(qi) else {
            return;
        };
        let mut qf_winid = 0;
        if self.qi(qi).kind == Qflt::Location {
            let win = if self.win.llist == Some(qi) {
                Some(self.win.id)
            } else {
                // Find the file window (non-quickfix) with this location list
                self.qf_find_win_with_loclist(qi)
                    .or_else(|| self.qf_find_win(qi))
            };
            let Some(w) = win else { return };
            qf_winid = w;
        }
        let run = |e: &mut Editor| {
            e.qf_update_win_titlevar(qi);
            e.qf_fill_buffer(qi, old_last, qf_winid);
            // (`qf_update_buffer` sets `b_changed`: no `unchanged()`.)
            e.buf.modified = false;
            if old_last.is_none() {
                e.qf_win_pos_update(qi, 0);
            }
        };
        if old_last.is_none() {
            // set curwin/curbuf to buf and save a few things
            self.with_buffer(buf, run);
        } else {
            self.with_buffer(buf, run);
        }
    }

    /// `call_qftf_func`: the lines 'quickfixtextfunc' (of the list, else the global one) gives for entries `start..=end`.
    fn call_qftf_func(
        &mut self,
        qi: usize,
        qf_winid: usize,
        start: usize,
        end: usize,
    ) -> Option<Vec<Value>> {
        // this doesn't work properly recursively
        if self.qf.qftf_recursive {
            return None;
        }
        let l = &self.qi(qi).lists[self.qi(qi).curlist];
        // If 'quickfixtextfunc' is set, then use the user-supplied function to get the text to display. Use the local value of
        // 'quickfixtextfunc' if it is set.
        let cb = l.qftf.clone().or_else(|| self.qf.qftf_cb.clone())?;
        let (is_qf, id) = (l.kind == Qflt::Quickfix, l.id);
        self.qf.qftf_recursive = true;
        // create the dict argument
        let mut d = DictMap::new();
        d.insert("quickfix".into(), int(i64::from(is_qf)));
        d.insert("winid".into(), int(qf_winid as i64));
        d.insert("id".into(), int(i64::from(id)));
        d.insert("start_idx".into(), int(start as i64));
        d.insert("end_idx".into(), int(end as i64));
        let arg = Value::dict(d);
        if let Value::Dict(x) = &arg {
            x.borrow_mut().lock = super::script::value::Lock::Fixed;
        }
        self.scripts.textlock += 1;
        let r = self.call_value(&cb, vec![arg], None);
        self.scripts.textlock -= 1;
        self.qf.qftf_recursive = false;
        match r {
            Ok(Value::List(l)) => Some(l.borrow().items.iter().map(|i| i.tv.clone()).collect()),
            Ok(_) => None,
            Err(m) => {
                self.error(m);
                None
            }
        }
    }

    /// `qf_buf_add_line`: the line of an entry in the list window.
    fn qf_buf_line(&self, q: &super::quickfix::QfLine, qftf_str: Option<&str>) -> String {
        // If the 'quickfixtextfunc' function returned a non-empty custom string for this entry, then use it.
        if let Some(s) = qftf_str.filter(|s| !s.is_empty()) {
            return s.to_string();
        }
        let mut g = String::new();
        if let Some(m) = &q.module {
            g.push_str(m);
        } else if q.fnum != 0
            && let Some(name) = self.buffer(q.fnum).and_then(|b| b.path_name())
        {
            g.push_str(q.fname.as_deref().unwrap_or(&name));
        }
        g.push('|');
        if q.lnum > 0 {
            g.push_str(&qf_range_text(q));
            g.push_str(&qf_types(q.typ, q.nr));
        } else if let Some(p) = &q.pattern {
            g.push_str(&qf_fmt_text(p));
        }
        g.push_str("| ");
        // Remove newlines and leading whitespace from the text.  For an unrecognized line keep the indent, the compiler may mark a word with
        // ^^^^.
        let t = if g.len() > 3 {
            q.text.trim_start_matches([' ', '\t'])
        } else {
            &q.text
        };
        g.push_str(&qf_fmt_text(t));
        g
    }

    /// `qf_fill_buffer`: the current buffer (the one of the list window) gets a line for each entry of the current list of `qi`, in place of
    /// its text, or after it from the entry after `old_last`.
    fn qf_fill_buffer(&mut self, qi: usize, old_last: Option<usize>, qf_winid: usize) {
        // `ml_delete` and `ml_append` save nothing for undo and ignore 'modifiable'.
        let (ma, synced, sandbox, modified) = (
            self.buf.opts.modifiable,
            self.buf.undo.synced,
            self.scripts.sandbox,
            self.buf.modified,
        );
        (
            self.buf.opts.modifiable,
            self.buf.undo.synced,
            self.scripts.sandbox,
        ) = (true, false, 0);
        self.qf_fill_buffer_raw(qi, old_last, qf_winid);
        // (Nor do they call `changed()`.)
        self.buf.modified = modified;
        if self.buf.opts.modifiable {
            self.buf.opts.modifiable = ma;
        }
        self.scripts.sandbox = sandbox;
        self.buf.undo.synced = synced;
        // shortcut: the undo steps of lines added to the list (`old_last`) go too (Neovim keeps steps that no longer match the text, only
        // reachable with 'modifiable' set by hand); when rim's undo can take a change it did not see
        if old_last.is_some() {
            self.buf.undo = super::undo::UndoTree::new(self.buf.doc.text().is_empty());
        }
    }

    fn qf_fill_buffer_raw(&mut self, qi: usize, old_last: Option<usize>, qf_winid: usize) {
        let old_key_typed = self.key_typed;
        if old_last.is_none() {
            // delete all existing lines
            let n = self.line_count();
            if !(n == 1 && self.buf.doc.text().is_empty()) {
                self.delete_lines(0, n - 1);
            }
            let id = self.buf.id;
            for w in self.all_tab_windows() {
                if self.window_by_id(w).is_some_and(|x| x.buf == id)
                    && let Some(x) = self.window_mut_any(w)
                {
                    x.top_sub = 0;
                }
            }
        }
        // Check if there is anything to display
        let l = self.qi(qi).lists.get(self.qi(qi).curlist).cloned();
        if let Some(l) = l.filter(|l| !l.items.is_empty()) {
            // Add one line for each error
            let (mut k, mut lnum) = match old_last {
                None => (0, 0),
                Some(o) => (
                    if o + 1 < l.items.len() { o + 1 } else { o },
                    self.line_count(),
                ),
            };
            let qftf_list = self.call_qftf_func(qi, qf_winid, lnum + 1, l.items.len());
            let mut qftf_i = 0;
            let mut invalid_val = false;
            let mut lines = Vec::new();
            while lnum < l.items.len() {
                let mut qftf_str = None;
                // Use the text supplied by the user defined function (if any).  If the returned value is not string, then ignore the rest
                // of the returned values and use the default.
                if let Some(v) = qftf_list.as_ref().and_then(|q| q.get(qftf_i))
                    && !invalid_val
                {
                    match self.str_chk(v) {
                        Some(s) => qftf_str = Some(s),
                        None => invalid_val = true,
                    }
                }
                lines.push(self.qf_buf_line(&l.items[k], qftf_str.as_deref()));
                lnum += 1;
                k += 1;
                if k >= l.items.len() {
                    break;
                }
                qftf_i += 1;
            }
            let block = lines.join("\n");
            match old_last {
                None => {
                    // The empty line left is the first one: it is replaced.
                    let end = self.buf.doc.text().len();
                    self.edit_insert(end, &block);
                }
                Some(_) => {
                    let after = self.line_count();
                    self.insert_lines(after, &block);
                }
            }
        }
        if old_last.is_none() {
            // Remove all undo information
            self.buf.undo = super::undo::UndoTree::new(self.buf.doc.text().is_empty());
        }
        // Correct cursor position.
        self.check_lnums_qf();
        if old_last.is_none() {
            // Set the 'filetype' to "qf" each time after filling the buffer.  This resembles reading a file into a buffer, it's more logical
            // when using autocommands.
            self.buf.ro_locked += 1;
            let _ = self.set_cmd_in("filetype=qf", super::options::Scope::Local);
            self.buf.opts.modifiable = false;
            let b = self.buf.id;
            self.apply_autocmds(
                super::script::auevents::EVENT_BUFREADPOST,
                Some("quickfix"),
                None,
                false,
                Some(b),
            );
            self.apply_autocmds(
                super::script::auevents::EVENT_BUFWINENTER,
                Some("quickfix"),
                None,
                false,
                Some(b),
            );
            self.buf.ro_locked -= 1;
        }
        // Restore KeyTyped, setting 'filetype' may reset it.
        self.key_typed = old_key_typed;
    }

    /// `check_lnums(true)`: the cursor of the windows of the current buffer within its lines.
    fn check_lnums_qf(&mut self) {
        let (id, last) = (self.buf.id, self.line_count().saturating_sub(1));
        for w in self.all_tab_windows() {
            if let Some(x) = self.window_mut_any(w)
                && x.buf == id
                && x.line > last
            {
                x.line = last;
            }
        }
    }

    /// `win_close_buffer`: when a quickfix/location list window is closed and the buffer is displayed in only one window, then unlist the
    /// buffer.
    pub(super) fn qf_unlist_on_close(&mut self, w: usize) {
        let Some(buf) = self.window_by_id(w).map(|x| x.buf) else {
            return;
        };
        // `b_nwindows`: the windows of every tab page.
        let shown = self
            .all_tab_windows()
            .into_iter()
            .filter(|&x| self.window_by_id(x).is_some_and(|y| y.buf == buf))
            .count();
        if shown == 1
            && let Some(b) = self.buffer_mut(buf)
            && b.opts.bt_quickfix()
        {
            b.listed = false;
        }
    }

    /// `qi->qf_bufnr = n`; the buffer of the quickfix stack is the `[Quickfix List]` (`qf_stack_get_bufnr` of `buf_spname`).
    pub(super) fn qf_set_bufnr(&mut self, qi: usize, n: usize) {
        if qi == QF_STACK {
            let old = self.qi(qi).bufnr;
            if let Some(b) = self.buffer_mut(old) {
                b.qf_stack_buf = false;
            }
            if let Some(b) = self.buffer_mut(n) {
                b.qf_stack_buf = true;
            }
        }
        self.qi_mut(qi).bufnr = n;
    }

    // ---- commands ----------------------------------------------------------------------------------------------------------------

    /// `ex_cwindow`: the list window is opened when the list has valid entries, closed when not.
    pub(super) fn ex_cwindow(&mut self, loclist: bool, count: Option<i64>) {
        let Some(qi) = self.qf_cmd_get_stack(loclist, true) else {
            return;
        };
        // Look for an existing quickfix window.
        let win = self.qf_find_win(qi);
        // If a quickfix window is open but we have no errors to display, close the window.  If a quickfix window is not open, then open it
        // if we have errors; otherwise, leave it closed.
        let q = self.qi(qi);
        if q.lists.is_empty() || q.cur().nonevalid || q.cur().items.is_empty() {
            if win.is_some() {
                self.ex_cclose(loclist);
            }
        } else if win.is_none() {
            self.ex_copen(loclist, count);
        }
    }

    /// `ex_cclose`.
    pub(super) fn ex_cclose(&mut self, loclist: bool) {
        let Some(qi) = self.qf_cmd_get_stack(loclist, false) else {
            return;
        };
        // Find existing quickfix window and close it.
        if let Some(w) = self.qf_find_win(qi)
            && let Err(e) = self.win_close(w, false)
        {
            self.error(e);
        }
    }

    /// `qf_goto_cwindow`: to the list window, made `sz` high (wide for `vertsplit`) for `resize`.
    fn qf_goto_cwindow(&mut self, qi: usize, resize: bool, sz: usize, vertsplit: bool) -> bool {
        let Some(w) = self.qf_find_win(qi) else {
            return false;
        };
        self.win_enter(w);
        if resize {
            let rect = self
                .win_rects()
                .into_iter()
                .find(|(id, _)| *id == w)
                .map(|(_, r)| r);
            if let Some(r) = rect {
                if vertsplit {
                    if sz != r.w {
                        self.win_set_size(w, true, sz);
                    }
                } else if sz != r.h.saturating_sub(1)
                    && r.h + self.win_area(self.screen).y < self.screen.h
                {
                    self.win_set_size(w, false, sz);
                }
            }
        }
        true
    }

    /// `qf_open_new_cwindow`: a window for the list, below the current one (at the bottom for the quickfix list).
    fn qf_open_new_cwindow(&mut self, qi: usize, height: usize) -> bool {
        use super::script::cmdline::{WSP_BELOW, WSP_BOT, WSP_NEWLOC, WSP_QUICKFIX};
        let qf_buf = self.qf_find_buf(qi);
        let prevtab = self.tabs[self.cur_tab].handle;
        // The current window becomes the previous window afterwards.
        let win = self.win.id;
        let is_qf = self.qi(qi).kind == Qflt::Quickfix;
        // Default is to open the window below the current window or at the bottom, except when :belowright or :aboveleft is used.
        let mut flags = if self.scripts.cmod_split == 0 {
            if is_qf { WSP_BOT } else { WSP_BELOW }
        } else {
            0
        };
        flags |= WSP_NEWLOC;
        // Create a snapshot for quickfix window (not for location list) so that when closing it, we can restore to the previous window
        if is_qf {
            flags |= WSP_QUICKFIX;
        }
        if !self.split_window_flags(false, height, flags) {
            // not enough room for window
            return false;
        }
        self.reset_binding();
        if !is_qf {
            // For the location list window, create a reference to the location list stack from the window 'win'.
            self.win.llist_ref = Some(qi);
            self.qi_mut(qi).refcount += 1;
        }
        match qf_buf {
            // Use the existing quickfix buffer
            Some(b) => {
                // `do_ecmd(.., ECMD_HIDE + ECMD_OLDBUF + ECMD_NOWINENTER)`: the buffer is listed, a loaded one gets `msg_start`.
                if b != self.buf.id {
                    let prev = self.buf.id;
                    self.enter_buffer_msg(b, false);
                    self.unload_if_unused(prev, false);
                } else {
                    self.list_buffer(b);
                }
            }
            None => {
                // Create a new quickfix buffer
                if self.enew(true, true, true).is_err() {
                    return false;
                }
                // save the number of the new buffer
                let id = self.buf.id;
                self.qf_set_bufnr(qi, id);
            }
        }
        // Set the options for the quickfix buffer/window (if not already done) Do this even if the quickfix buffer was already present, as
        // an autocmd might have previously deleted (:bdelete) the quickfix buffer.
        if !self.buf.opts.bt_quickfix() {
            // `qf_set_cwindow_options`.
            use super::options::Scope::Local;
            let _ = self.set_cmd_in("noswapfile", Local);
            let _ = self.set_cmd_in("buftype=quickfix", Local);
            let _ = self.set_cmd_in("bufhidden=hide", Local);
            self.reset_binding();
            let _ = self.set_cmd_in("foldmethod=manual", Local);
        }
        // Only set the height when still in the same tab page and there is no window to the side.
        let w = self.win.id;
        if self.tabs[self.cur_tab].handle == prevtab
            && self
                .win_rects()
                .into_iter()
                .find(|(id, _)| *id == w)
                .is_some_and(|(_, r)| r.w == self.cols)
        {
            self.win_set_size(w, false, height);
        }
        // set 'winfixheight'
        self.win.opts.winfixheight = true;
        if self.window_by_id(win).is_some() {
            self.prevwin = Some(win);
        }
        true
    }

    /// `ex_copen`: `:copen`, `:lopen`: to the window of the list, opened when there is none.
    pub(super) fn ex_copen(&mut self, loclist: bool, count: Option<i64>) {
        let Some(qi) = self.qf_cmd_get_stack(loclist, true) else {
            return;
        };
        self.incr_quickfix_busy();
        let height = count.map_or(QF_WINHEIGHT, |n| n.max(0) as usize);
        // stop Visual mode
        self.end_visual_mode();
        // Find an existing quickfix window, or open a new one.
        let vert = self.scripts.cmod_split & super::script::cmdline::WSP_VERT != 0;
        // Find an existing quickfix window (not for `:tab copen`), or open a new one.
        if !(self.scripts.cmod_tab == 0 && self.qf_goto_cwindow(qi, count.is_some(), height, vert))
            && !self.qf_open_new_cwindow(qi, height)
        {
            self.decr_quickfix_busy();
            return;
        }
        let (title, lnum) = {
            let q = self.qi(qi);
            q.lists
                .get(q.curlist)
                .map_or((None, 0), |l| (l.title.clone(), l.index))
        };
        let w = self.win.id;
        self.qf_set_title_var(w, title.as_deref());
        // Fill the buffer with the quickfix list.
        if !self.qi(qi).lists.is_empty() {
            self.qf_fill_buffer(qi, None, w);
        } else {
            self.qf_fill_empty();
        }
        self.decr_quickfix_busy();
        self.win.line = lnum
            .saturating_sub(1)
            .min(self.line_count().saturating_sub(1));
        self.win.col = 0;
        self.clamp_normal();
        // scroll to show the line
        self.update_topline();
    }

    /// `qf_fill_buffer(NULL, ...)` of a stack without lists: the buffer is emptied and gets its 'filetype'.
    fn qf_fill_empty(&mut self) {
        let n = self.line_count();
        if !(n == 1 && self.buf.doc.text().is_empty()) {
            self.delete_lines(0, n - 1);
        }
        self.buf.undo = super::undo::UndoTree::new(self.buf.doc.text().is_empty());
        self.check_lnums_qf();
        self.buf.ro_locked += 1;
        let _ = self.set_cmd_in("filetype=qf", super::options::Scope::Local);
        self.buf.opts.modifiable = false;
        let b = self.buf.id;
        self.apply_autocmds(
            super::script::auevents::EVENT_BUFREADPOST,
            Some("quickfix"),
            None,
            false,
            Some(b),
        );
        self.apply_autocmds(
            super::script::auevents::EVENT_BUFWINENTER,
            Some("quickfix"),
            None,
            false,
            Some(b),
        );
        self.buf.ro_locked -= 1;
    }

    /// `ex_cbottom`: the cursor of the list window on its last line.
    pub(super) fn ex_cbottom(&mut self, loclist: bool) {
        let Some(qi) = self.qf_cmd_get_stack(loclist, true) else {
            return;
        };
        if let Some(w) = self.qf_find_win(qi) {
            let (line, count) = self.window_by_id(w).map_or((0, 0), |x| {
                (
                    x.line,
                    self.buffer(x.buf).map_or(0, |b| b.doc.text().line_count()),
                )
            });
            let line = if w == self.win.id {
                self.win.line
            } else {
                line
            };
            if line + 1 != count {
                self.qf_win_goto(w, count);
            }
        }
    }

    /// `qf_view_result`: `<CR>` in a list window goes to the entry under the cursor; `CTRL-W <CR>` (`split`) in a new window.
    pub(super) fn qf_view_result(&mut self, split: bool) {
        let ll = self.is_ll_window(self.win.id);
        let qi = if ll {
            self.get_loc_list(self.win.id)
        } else {
            Some(self.ql_info())
        };
        let Some(qi) = qi else { return };
        if self.qi(qi).cur_empty() {
            self.error(super::quickfix::E_NO_ERRORS);
            return;
        }
        if split {
            // Open the selected entry in a new window
            let l = self.win.line as i64 + 1;
            self.qf_jump_newwin(qi, super::quickfix::Dir::None, l, false, true);
            self.do_cmdline(Some("clearjumps".into()), false, false, false);
            return;
        }
        self.do_cmdline(
            Some(if ll { ".ll" } else { ".cc" }.into()),
            false,
            false,
            false,
        );
    }
}
