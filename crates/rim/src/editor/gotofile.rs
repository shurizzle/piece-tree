//! `gf`, `gF`, `[f`, `]f`, their Visual forms and `CTRL-W f`, `CTRL-W F`, `CTRL-W CTRL-F` (`nv_gotofile` of `normal.c`, `wingotofile`
//! of `do_window` in `window.c`), and the names they take: `grab_file_name`, `file_name_in_line`, `find_file_name_in_path` and
//! `eval_includeexpr` of `file_search.c`.

use super::script::Value;
use super::script::filesearch::{
    FNAME_EXP, FNAME_HYP, FNAME_INCL, FNAME_MESS, FNAME_REL, FNAME_UNESC, Find,
};
use super::{Editor, Mode, graphemes};

impl Editor {
    /// `eval_includeexpr`: 'includeexpr' with `v:fname` set to `name`, as `eval_expr_option_tv` gives it (in the sandbox when the option
    /// was set from a modeline or in the sandbox); none after an error.
    fn eval_includeexpr(&mut self, name: &str) -> Option<String> {
        self.vim_vars
            .borrow_mut()
            .insert("fname".into(), Value::Str(name.into()));
        let insecure = self.buf.opts.includeexpr_insecure;
        let expr = self.buf.opts.includeexpr.clone();
        // `save_funccal`: the local variables of a calling function are not seen.
        let saved_calls = std::mem::take(&mut self.scripts.calls);
        if insecure {
            self.scripts.sandbox += 1;
        }
        self.scripts.textlock += 1;
        let r = self.eval(&expr);
        if insecure {
            self.scripts.sandbox -= 1;
        }
        self.scripts.textlock -= 1;
        self.scripts.calls = saved_calls;
        self.vim_vars
            .borrow_mut()
            .insert("fname".into(), Value::Str("".into()));
        match r {
            // `eval_expr_option_tv` and `tv_get_string`: a List or a Dictionary is `E730`/`E731` and an empty name.
            Ok(v) => Some(self.to_string(&v).unwrap_or_else(|m| {
                self.error(m);
                String::new()
            })),
            Err(m) => {
                if !m.is_empty() {
                    self.error(m);
                }
                None
            }
        }
    }

    /// `find_file_name_in_path`: the file `name` names, looked for in 'path' with `FNAME_EXP` (the `count`th one), through 'includeexpr'
    /// first with `FNAME_INCL` or when it is not found; `E447` with `FNAME_MESS` when there is none. Without `FNAME_EXP` the name itself.
    pub(super) fn find_file_name_in_path(
        &mut self,
        name: &str,
        options: u8,
        count: usize,
    ) -> Option<String> {
        if name.is_empty() {
            return None;
        }
        let mut ptr = name.to_string();
        if options & FNAME_HYP != 0
            && ptr.len() > 6
            && ptr.starts_with("file:/")
            && ptr.as_bytes()[6] != b'/'
        {
            let off = if super::script::path_has_drive_letter(&ptr[6..]) {
                6
            } else {
                5
            };
            ptr.drain(..off);
        }
        let inex = !self.buf.opts.includeexpr.is_empty();
        if options & FNAME_INCL != 0
            && inex
            && let Some(s) = self.eval_includeexpr(&ptr)
        {
            ptr = s;
        }
        if options & FNAME_EXP == 0 {
            return Some(ptr);
        }
        let mut st = Find::empty();
        let mut file_name = self.find_file_in_path(&mut st, Some(&ptr), options & !FNAME_MESS);
        // If the file could not be found in a normal way, try applying 'includeexpr' (unless done already).
        if file_name.is_none()
            && options & FNAME_INCL == 0
            && inex
            && let Some(s) = self.eval_includeexpr(&ptr)
        {
            ptr = s;
            file_name = self.find_file_in_path(&mut st, Some(&ptr), options & !FNAME_MESS);
        }
        if file_name.is_none() && options & FNAME_MESS != 0 {
            self.error(format!("E447: Can't find file \"{ptr}\" in path"));
        }
        // Repeat finding the file "count" times. This matters when it appears several times in the path.
        let mut count = count;
        while file_name.is_some() && count > 1 {
            count -= 1;
            file_name = self.find_file_in_path(&mut st, None, options);
        }
        file_name
    }

    /// `get_visual_text`: the text of a Visual area on one line (the whole line for `V`); Visual mode ends. None when the area covers
    /// more lines (it stays).
    pub(super) fn get_visual_text(&mut self) -> Option<(String, usize, usize)> {
        let Mode::Visual(kind) = self.mode else {
            return None;
        };
        if kind != super::VKind::Line {
            self.unadjust_for_sel();
        }
        if self.anchor.0 != self.win.line {
            return None;
        }
        let line = self.buf.doc.text().line(self.win.line).to_string();
        let (s, e) = if kind == super::VKind::Line {
            (0, line.len())
        } else {
            let (a, b) = if (self.win.line, self.win.col) < self.anchor {
                ((self.win.line, self.win.col), self.anchor)
            } else {
                (self.anchor, (self.win.line, self.win.col))
            };
            let s = self.line_byte(a.0, a.1);
            // The length takes all the bytes of the last char.
            let e = if s >= line.len() {
                s
            } else {
                graphemes::next(&line, self.line_byte(b.0, b.1).min(line.len() - 1)).max(s)
            };
            (s, e)
        };
        // `reset_VIsual_and_resel`.
        self.end_visual_mode();
        Some((line, s, e))
    }

    /// `grab_file_name`: the file under or after the cursor (the text of the Visual area in Visual mode), the `count`th one in 'path',
    /// and the line number written after it (`:123` after a Visual area).
    fn grab_file_name(&mut self, count: usize) -> (Option<String>, Option<i64>) {
        let options = FNAME_MESS | FNAME_EXP | FNAME_REL | FNAME_UNESC;
        if matches!(self.mode, Mode::Visual(_)) {
            let Some((line, s, e)) = self.get_visual_text() else {
                return (None, None);
            };
            let b = line.as_bytes();
            // Only recognize ":123" here.
            let mut lnum = None;
            if b.get(e) == Some(&b':') && b.get(e + 1).is_some_and(u8::is_ascii_digit) {
                let digits = &line
                    [e + 1..e + 1 + b[e + 1..].iter().take_while(|c| c.is_ascii_digit()).count()];
                // `getdigits_int32` with `strict` false: 0 when it does not fit.
                lnum = Some(digits.parse::<i32>().map_or(0, i64::from));
            }
            return (
                self.find_file_name_in_path(&line[s..e], options, count),
                lnum,
            );
        }
        let line = self.buf.doc.text().line(self.win.line).to_string();
        let col = self.line_byte(self.win.line, self.win.col);
        let tab = super::script::isfname_table(&self.buf.opts.isfname).unwrap_or([false; 256]);
        match super::script::file_name_span(&line, col, &tab, true, true) {
            None => {
                self.error("E446: No file name under cursor");
                (None, None)
            }
            Some((s, e, lnum)) => (
                self.find_file_name_in_path(&line[s..e], options | FNAME_HYP, count),
                lnum,
            ),
        }
    }

    /// `nv_gotofile`: `gf`, `gF` (`lnum`: to the line number after the name), `[f` and `]f`.
    pub(super) fn nv_gotofile(&mut self, count: usize, lnum: bool) {
        if self.text_or_curbuf_locked() {
            return;
        }
        // `check_can_set_curbuf_disabled`.
        if !self.check_can_set_curbuf(false) {
            return;
        }
        let (Some(ptr), file_lnum) = self.grab_file_name(count) else {
            return;
        };
        // do autowrite if necessary
        if self.buf.is_dirty() && self.nwindows_of(self.buf.id) <= 1 && !self.buf_hide() {
            self.autowrite(self.buf.id, false);
        }
        self.set_jump();
        match self.ecmd(&ptr, true) {
            Ok(()) => {
                if lnum && let Some(l) = file_lnum.filter(|&l| l >= 0) {
                    self.goto_lnum(l);
                }
            }
            Err(e) => self.error(e),
        }
    }

    /// `do_ecmd(0, name, NULL, NULL, ..)` without an `eap`: `E37` does not ask for `!`; an empty name is the file of the buffer again.
    /// `leave`: the window remembers its place in the buffer it leaves (an `oldwin`).
    fn ecmd(&mut self, name: &str, leave: bool) -> Result<(), String> {
        let saved = std::mem::replace(&mut self.ecmd_no_eap, true);
        let r = if name.is_empty() {
            if self.ecmd_check_changed(false, false, false) {
                Err(String::new())
            } else {
                self.wait_saves();
                self.reload();
                Ok(())
            }
        } else {
            let jumps = (
                self.win.jumps.clone(),
                self.win.jump_add.clone(),
                self.win.jump_idx,
            );
            let r = self.edit_file_ex(name, false, true, leave);
            // (`setpcmark` is the caller's.)
            (self.win.jumps, self.win.jump_add, self.win.jump_idx) = jumps;
            r
        };
        self.ecmd_no_eap = saved;
        r
    }

    /// `curwin->w_cursor.lnum = lnum; check_cursor_lnum(); beginline(BL_SOL | BL_FIX)`.
    fn goto_lnum(&mut self, l: i64) {
        let last = self.line_count() - 1;
        let l = usize::try_from(l.max(1) - 1).unwrap_or(0).min(last);
        self.line_wanted_col(l);
    }

    /// `CTRL-W f`, `CTRL-W F` (`lnum`), `CTRL-W CTRL-F`: the file under the cursor in a new window ('switchbuf' `useopen` or `usetab`:
    /// in the window that shows it).
    pub(super) fn win_gotofile(&mut self, count: usize, lnum: bool) {
        if self.text_or_curbuf_locked() {
            return;
        }
        let (Some(ptr), file_lnum) = self.grab_file_name(count) else {
            return;
        };
        let (oldtab, oldwin) = (self.tabs[self.cur_tab].handle, self.win.id);
        self.set_jump();
        // If 'switchbuf' is set to 'useopen' or 'usetab' and the file is already opened in a window, then jump to it.
        let mut wp = None;
        if self
            .global_opts
            .switchbuf
            .split(',')
            .any(|f| f == "useopen" || f == "usetab")
            && self.scripts.cmod_tab == 0
        {
            let buf = self.buflist_findname_exp(&ptr);
            wp = self.swbuf_goto_win_with_buf(buf);
        }
        if wp.is_none() && self.split_window(false, 0) {
            self.reset_binding();
            match self.ecmd(&ptr, false) {
                Ok(()) => wp = Some(self.win.id),
                Err(e) => {
                    self.error(e);
                    // Failed to open the file, close the window opened for it.
                    let id = self.win.id;
                    let _ = self.win_close(id, false);
                    if let Some(i) = self.tab_by_handle(oldtab) {
                        self.goto_tabpage_win(i, oldwin);
                    }
                }
            }
        }
        if wp.is_some()
            && lnum
            && let Some(l) = file_lnum.filter(|&l| l >= 0)
        {
            self.goto_lnum(l);
        }
    }

    /// `swbuf_goto_win_with_buf`: with 'switchbuf' `useopen` the window of the current tab page that shows `buf` (the current one
    /// first) is entered, with `usetab` one of any tab page (`buf_jump_open_tab`).
    pub(super) fn swbuf_goto_win_with_buf(&mut self, buf: Option<usize>) -> Option<usize> {
        let buf = buf?;
        let has = |e: &Self, f: &str| e.global_opts.switchbuf.split(',').any(|x| x == f);
        let mut wp = None;
        if has(self, "useopen") {
            wp = self.buf_jump_open_win(buf);
        }
        if wp.is_none() && has(self, "usetab") {
            wp = self.buf_jump_open_tab(buf);
        }
        wp
    }

    /// `buf_jump_open_win`: the first window of the current tab page that shows `buf` is entered.
    pub(super) fn buf_jump_open_win(&mut self, buf: usize) -> Option<usize> {
        if self.buf.id == buf {
            return Some(self.win.id);
        }
        let wp = self
            .win_list()
            .into_iter()
            .find(|&w| self.window_by_id(w).is_some_and(|w| w.buf == buf))?;
        self.win_enter(wp);
        Some(wp)
    }

    /// `buf_jump_open_tab`: the first window of any tab page (the current one first) that shows `buf` is entered.
    pub(super) fn buf_jump_open_tab(&mut self, buf: usize) -> Option<usize> {
        if let Some(w) = self.buf_jump_open_win(buf) {
            return Some(w);
        }
        for i in 0..self.tabs.len() {
            if i == self.cur_tab {
                continue;
            }
            if let Some(wp) = self
                .tab_win_list(i)
                .into_iter()
                .find(|&w| self.window_by_id(w).is_some_and(|w| w.buf == buf))
            {
                self.goto_tabpage_win(i, wp);
                // If the current window didn't switch, something went wrong.
                return (self.win.id == wp).then_some(wp);
            }
        }
        None
    }
}
