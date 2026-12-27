//! The argument list: `:args`, `:argadd`, `:argdelete`, `:argedit`, `:argument`, `:next`, `:previous`, `:first`, `:last`, their split
//! forms (`:sargument`, `:snext`...), `:argdedupe`, `:all`, `:sall`, and `argc()`, `argv()`, `argidx()`, `##` (`arglist.c`); `:argdo`,
//! `:bufdo`, `:windo`, `:tabdo` (`ex_listdo` of `ex_cmds2.c`).

use super::{Editor, script::full_name};

/// An entry of the list: the name as given and the buffer made for it (`aentry_T`).
#[derive(Clone)]
pub(super) struct ArgEntry {
    pub fname: String,
    pub fnum: usize,
}

/// `AL_SET`, `AL_ADD`, `AL_DEL`.
#[derive(Clone, Copy, PartialEq)]
enum What {
    Set,
    Add,
    Del,
}

/// `do_one_arg`: one argument of `s` with its backslashes taken out, and what is left after the blanks.
pub(super) fn do_one_arg(s: &str) -> (String, &str) {
    let b = s.as_bytes();
    let mut out = String::new();
    let mut i = 0;
    while i < b.len() && b[i] != b' ' && b[i] != b'\t' {
        // A backslash before a char (a blank, a backslash) is taken out; `\\` before a non-special one is kept.
        if b[i] == b'\\' && i + 1 < b.len() {
            i += 1;
        }
        let l = s[i..].chars().next().map_or(1, char::len_utf8);
        out.push_str(&s[i..i + l]);
        i += l;
    }
    (out, s[i..].trim_start_matches([' ', '\t']))
}

/// `path_fnamecmp(a, b) == 0`: the same name, ignoring case where file names do ('fileignorecase').
fn same_fname(a: &str, b: &str) -> bool {
    if super::script::expand::FIC {
        a.chars()
            .flat_map(char::to_lowercase)
            .eq(b.chars().flat_map(char::to_lowercase))
    } else {
        a == b
    }
}

/// `editing_arg_idx`: the buffer is the one of the entry the window is at, or has the file of it.
fn editing_arg_idx(
    list: &[ArgEntry],
    idx: usize,
    buf: &super::buffers::Buffer,
    name_of: impl Fn(&ArgEntry) -> String,
) -> bool {
    let Some(a) = list.get(idx) else { return false };
    a.fnum == buf.id
        || buf.path.as_deref().is_some_and(|p| {
            super::buffers::same_file(p, std::path::Path::new(&full_name(&name_of(a), false)))
        })
}

impl Editor {
    /// `check_arg_idx` of the current window: it sets `w_arg_idx_invalid` for a list of more than one entry that the window is not
    /// at.
    pub(super) fn check_arg_idx(&mut self) {
        let (invalid, last) = self.arg_idx_state(self.win.alist, self.win.arg_idx, &self.buf);
        self.win.arg_idx_invalid = invalid;
        self.arg_had_last |= last;
    }

    /// `check_arg_idx` of a window at entry `idx` of list `alist` that shows `buf`: whether it is not at that entry
    /// (`w_arg_idx_invalid`), and whether it edits the last file of the global list (`arg_had_last`).
    fn arg_idx_state(
        &self,
        alist: usize,
        idx: usize,
        buf: &super::buffers::Buffer,
    ) -> (bool, bool) {
        let list = if alist == 0 {
            &self.arglist
        } else {
            self.alists.get(&alist).unwrap_or(&self.arglist)
        };
        let global = alist == 0;
        if list.len() > 1 && !editing_arg_idx(list, idx, buf, |a| self.alist_name(a)) {
            let g = &self.arglist;
            let last = global
                && idx + 1 != list.len()
                && !g.is_empty()
                && idx < g.len()
                && editing_arg_idx(g, g.len() - 1, buf, |a| self.alist_name(a));
            (true, last)
        } else {
            (false, global && idx + 1 == list.len())
        }
    }

    /// `alist_check_arg_idx`: every window that has the list of the current one.
    fn alist_check_arg_idx(&mut self) {
        let id = self.win.alist;
        let states: Vec<(usize, (bool, bool))> = self
            .windows
            .iter()
            .filter(|w| w.alist == id)
            .map(|w| {
                let b = if w.buf == self.buf.id {
                    Some(&self.buf)
                } else {
                    self.buffers.iter().find(|b| b.id == w.buf)
                };
                (
                    w.id,
                    b.map_or((self.alist().len() > 1, false), |b| {
                        self.arg_idx_state(id, w.arg_idx, b)
                    }),
                )
            })
            .collect();
        for (wid, (inv, last)) in states {
            if let Some(w) = self.windows.iter_mut().find(|w| w.id == wid) {
                w.arg_idx_invalid = inv;
            }
            self.arg_had_last |= last;
        }
        self.check_arg_idx();
    }

    /// `append_arg_number`: ` (2 of 8)` after the file info, `((2) of 8)` when the window is not at that file; nothing for one file.
    pub(super) fn append_arg_number(&self) -> String {
        let n = self.alist().len();
        if n <= 1 {
            return String::new();
        }
        let i = self.win.arg_idx + 1;
        if self.win.arg_idx_invalid {
            format!(" (({i}) of {n})")
        } else {
            format!(" ({i} of {n})")
        }
    }

    /// `ARGLIST` of the current window: the global list, or the local one it was given by `:arglocal`.
    pub(super) fn alist(&self) -> &Vec<ArgEntry> {
        match self.win.alist {
            0 => &self.arglist,
            id => self.alists.get(&id).unwrap_or(&self.arglist),
        }
    }

    pub(super) fn alist_mut(&mut self) -> &mut Vec<ArgEntry> {
        match self.win.alist {
            id if id != 0 && self.alists.contains_key(&id) => {
                self.alists.get_mut(&id).expect("checked")
            }
            _ => &mut self.arglist,
        }
    }

    /// `WARGLIST(wp)` of window `id`; the global one with `-1`.
    pub(super) fn alist_of(&self, id: usize) -> Option<&Vec<ArgEntry>> {
        let alist = if id == self.win.id {
            self.win.alist
        } else {
            self.windows.iter().find(|w| w.id == id)?.alist
        };
        Some(match alist {
            0 => &self.arglist,
            a => self.alists.get(&a).unwrap_or(&self.arglist),
        })
    }

    /// `alist_unlink` of the list of window `alist`: a local list that no window uses any more is freed (the reference count is the
    /// number of windows that have it).
    pub(super) fn alist_unlink_check(&mut self, alist: usize) {
        if alist != 0
            && alist != self.alist_held
            && self.win.alist != alist
            && !self.windows.iter().any(|w| w.alist == alist)
        {
            self.alists.remove(&alist);
        }
    }

    /// `ex_args` for `:argglobal` and `:arglocal`: the window gets the global list or a new local one (a copy of the global list when
    /// no files are given).
    fn alist_switch(&mut self, local: bool, has_files: bool) {
        let old = self.win.alist;
        if local {
            self.max_alist_id += 1;
            self.win.alist = self.max_alist_id;
            self.alists.insert(self.win.alist, Vec::new());
        } else {
            self.win.alist = 0;
        }
        self.alist_unlink_check(old);
        if local && !has_files {
            let copy: Vec<ArgEntry> = self
                .arglist
                .iter()
                .filter(|a| !a.fname.is_empty())
                .cloned()
                .collect();
            *self.alist_mut() = copy;
        }
    }

    /// `alist_name`: the name of the buffer of the entry when there is one, else the name as given.
    pub(super) fn alist_name(&self, a: &ArgEntry) -> String {
        match self.buffer(a.fnum) {
            Some(b) if b.path.is_some() => b.name(),
            _ => a.fname.clone(),
        }
    }

    /// `arg_all`: the names with a blank between and a backslash before a blank, a backslash or a backtick.
    pub(super) fn arg_all(&self) -> String {
        let mut out = String::new();
        for a in self.alist() {
            if !out.is_empty() {
                out.push(' ');
            }
            for c in self.alist_name(a).chars() {
                if matches!(c, ' ' | '\\' | '`') {
                    out.push('\\');
                }
                out.push(c);
            }
        }
        out
    }

    /// `buflist_add(fname, BLN_LISTED)`: the buffer of a file, made (listed, not loaded) when there is none.
    pub(super) fn buflist_add_listed(&mut self, fname: &str) -> usize {
        let path = std::path::PathBuf::from(full_name(fname, false));
        if let Some(id) = self
            .all_buffers()
            .iter()
            .find(|b| {
                b.path
                    .as_deref()
                    .is_some_and(|p| super::buffers::same_file(p, &path))
            })
            .map(|b| b.id)
        {
            self.list_buffer(id);
            return id;
        }
        let id = self.buflist_add(&path.display().to_string());
        self.set_sfname(id, fname);
        if let Some(b) = self.buffer_mut(id) {
            b.listed = true;
        }
        self.au_buf_new(id, true);
        id
    }

    /// `do_arglist`: change the list from the words of `str`; false after an error.
    fn do_arglist(&mut self, str: &str, what: What, after: usize, will_edit: bool) -> bool {
        let mut str = str.to_string();
        let mut escaped = true;
        // The default for `:argadd` is the current file.
        if what == What::Add && str.is_empty() {
            if self.buf.path.is_none() {
                return false;
            }
            str = self.buf.name();
            escaped = false;
        }
        let mut words = Vec::new();
        let mut rest = str.as_str();
        while !rest.is_empty() {
            if escaped {
                let (w, r) = do_one_arg(rest);
                words.push(w);
                rest = r;
            } else {
                words.push(rest.to_string());
                break;
            }
        }
        if what == What::Del {
            self.arglist_del_files(&words);
        } else {
            use super::script::expand::{EW_ADDSLASH, EW_DIR, EW_FILE, EW_NOTFOUND};
            let pats: Vec<&str> = words.iter().map(String::as_str).collect();
            let files = self
                .expand_wildcards(&pats, EW_DIR | EW_FILE | EW_ADDSLASH | EW_NOTFOUND)
                .unwrap_or_default();
            if files.is_empty() {
                self.error("E479: No match");
                return false;
            }
            if what == What::Add {
                let after = after.min(self.alist().len());
                let old = self.alist().len();
                for (i, f) in files.iter().enumerate() {
                    // `BLN_CURBUF`: an empty buffer without a name that is going to be edited takes the first file.
                    let path = std::path::PathBuf::from(full_name(f, false));
                    let exists = self.all_buffers().iter().any(|b| {
                        b.path
                            .as_deref()
                            .is_some_and(|p| super::buffers::same_file(p, &path))
                    });
                    let fnum = if will_edit && !exists && self.curbuf_reusable() {
                        self.buf.path = Some(path);
                        self.buf.sfname = Some(f.clone());
                        self.buf.unloaded = true;
                        self.buf.listed = true;
                        // `clear_wininfo` and the entry of `buflist_new` for the window, at line 0.
                        self.buf.wininfo = vec![super::buffers::WinInfo {
                            win: Some(self.win.id),
                            opts: None,
                            lnum: 0,
                            col: 0,
                        }];
                        self.buf.id
                    } else {
                        self.buflist_add_listed(f)
                    };
                    self.alist_mut().insert(
                        after + i,
                        ArgEntry {
                            fname: f.clone(),
                            fnum,
                        },
                    );
                }
                if old > 0 && self.win.arg_idx >= after {
                    self.win.arg_idx += files.len();
                }
            } else {
                // `alist_set` of the global list.
                if self.win.alist == 0 {
                    self.arg_had_last = false;
                }
                self.alist_mut().clear();
                for f in &files {
                    // The first file takes over an empty buffer that is going to be edited.
                    // `buflist_new` finds a buffer of that file first: the current one is only taken over when there is none.
                    let path = std::path::PathBuf::from(full_name(f, false));
                    let exists = self.all_buffers().iter().any(|b| {
                        b.path
                            .as_deref()
                            .is_some_and(|p| super::buffers::same_file(p, &path))
                    });
                    let fnum = if will_edit && !exists && self.curbuf_reusable() {
                        self.buf.path = Some(std::path::PathBuf::from(full_name(f, false)));
                        self.buf.sfname = Some(f.clone());
                        self.buf.unloaded = true;
                        self.buf.wininfo = vec![super::buffers::WinInfo {
                            win: Some(self.win.id),
                            opts: None,
                            lnum: 0,
                            col: 0,
                        }];
                        self.buf.id
                    } else {
                        self.buflist_add_listed(f)
                    };
                    self.alist_mut().push(ArgEntry {
                        fname: f.clone(),
                        fnum,
                    });
                }
            }
        }
        self.alist_check_arg_idx();
        true
    }

    /// `arglist_del_files`: each word is a pattern for the names to take out.
    fn arglist_del_files(&mut self, words: &[String]) {
        for w in words {
            let Ok(pat) = super::bufarg::file_pat_to_reg_pat(w) else {
                break;
            };
            let Some(re) = super::bufarg::vim_regex_magic(
                &pat,
                cfg!(any(target_os = "macos", windows)),
                self.buf.opts.magic,
            ) else {
                break;
            };
            let mut didone = false;
            let mut i = 0;
            while i < self.alist().len() {
                if re.is_match(&self.alist_name(&self.alist()[i])) {
                    didone = true;
                    self.alist_mut().remove(i);
                    if self.win.arg_idx > i {
                        self.win.arg_idx -= 1;
                    }
                } else {
                    i += 1;
                }
            }
            if !didone {
                self.error(format!("E480: No match: {w}"));
            }
        }
    }

    /// `do_argfile`: edit entry `argn`.
    /// `do_argfile`: `split` for the forms that split the window first (`*eap->cmd == 's'`), `argdo` for `:argdo` (no `''` mark).
    fn do_argfile(&mut self, argn: isize, bang: bool, split: bool, argdo: bool) {
        let old = self.win.arg_idx;
        let count = self.alist().len() as isize;
        if argn < 0 || argn >= count {
            if count <= 1 {
                self.error("E163: There is only one file to edit");
            } else if argn < 0 {
                self.error("E164: Cannot go before first file");
            } else {
                self.error("E165: Cannot go beyond last file");
            }
            return;
        }
        if !split
            && self.alist()[argn as usize].fnum != self.buf.id
            && !self.check_can_set_curbuf(bang)
        {
            return;
        }
        self.set_jump();
        let name = self.alist_name(&self.alist()[argn as usize]);
        // split window or create new tab page first
        if split || self.scripts.cmod_tab != 0 {
            if !self.split_window(false, 0) {
                return;
            }
            self.reset_binding();
        } else {
            // With 'hidden' only the same file is checked for changes.
            let other = !self.buf_hide()
                || !self.buf.path.as_deref().is_some_and(|p| {
                    super::buffers::same_file(p, std::path::Path::new(&full_name(&name, false)))
                });
            use super::autowrite::{CCGD_AW, CCGD_EXCMD, CCGD_FORCEIT, CCGD_MULTWIN};
            let flags = CCGD_AW
                | if other { 0 } else { CCGD_MULTWIN }
                | if bang { CCGD_FORCEIT } else { 0 }
                | CCGD_EXCMD;
            if (!self.buf_hide() || !other) && self.check_changed(self.buf.id, flags) {
                return;
            }
        }
        self.win.arg_idx = argn as usize;
        if argn == count - 1 && self.win.alist == 0 {
            self.arg_had_last = true;
        }
        if let Err(e) = self.edit_file_ex(&name, bang, true, true) {
            self.error(e);
            self.win.arg_idx = old;
        } else if !argdo {
            self.set_jump();
        }
    }

    /// `ex_next` and its relatives: `:next [files]`, `:Next`, `:previous`, `:first`, `:last`, `:rewind`, `:argument`.
    pub(super) fn ex_arglist_cmd(
        &mut self,
        name: &str,
        bang: bool,
        addr_count: u32,
        line1: i64,
        line2: i64,
        arg: &str,
    ) -> Result<(), String> {
        let count = self.alist().len() as isize;
        // The split forms: the same command in a new window.
        let split = matches!(
            name,
            "sargument" | "snext" | "sNext" | "sprevious" | "srewind" | "sfirst" | "slast"
        );
        let name = if split { &name[1..] } else { name };
        match name {
            // `:argglobal` makes the window use the global list, which every window does here; with files it is `:next`.
            "argglobal" | "arglocal" => {
                self.alist_switch(name == "arglocal", !arg.is_empty());
                if !arg.is_empty() {
                    return self.ex_arglist_cmd("next", bang, addr_count, line1, line2, arg);
                }
            }
            "args" => {
                if arg.is_empty() {
                    if self.alist().is_empty() {
                        return Ok(());
                    }
                    let items: Vec<String> =
                        self.alist().iter().map(|a| self.alist_name(a)).collect();
                    let text = list_in_columns(&items, self.win.arg_idx, self.cols);
                    self.info_rows_paged(text, false, super::messages::AfterQ::Stop);
                    return Ok(());
                }
                return self.ex_arglist_cmd("next", bang, addr_count, line1, line2, arg);
            }
            "argdedupe" => self.ex_argdedupe(),
            // `ex_all`: no count is every entry.
            "all" | "sall" => {
                self.do_arg_all(if addr_count == 0 { 9999 } else { line2 }, bang, false)
            }
            "drop" => self.ex_drop(bang, arg),
            "wnext" | "wNext" | "wprevious" => {
                let i = if name == "wnext" {
                    self.win.arg_idx as isize + line2 as isize
                } else {
                    self.win.arg_idx as isize - line2 as isize
                };
                // `do_write` of the whole buffer (to the file argument), then `do_argfile` with the `!` a dialog may have set.
                let mut forceit = bang;
                match self.write_cmd_ex(None, &mut forceit, arg) {
                    Ok(()) => self.do_argfile(i, forceit, false, false),
                    Err(e) => self.error(e),
                }
            }
            "next" => {
                // Changes to the buffer are checked first.
                use super::autowrite::{CCGD_AW, CCGD_EXCMD, CCGD_FORCEIT};
                if !self.buf_hide()
                    && !split
                    && self.check_changed(
                        self.buf.id,
                        CCGD_AW | if bang { CCGD_FORCEIT } else { 0 } | CCGD_EXCMD,
                    )
                {
                    return Ok(());
                }
                let i = if arg.is_empty() {
                    self.win.arg_idx as isize + line2 as isize
                } else {
                    if !self.do_arglist(arg, What::Set, 0, true) {
                        return Ok(());
                    }
                    0
                };
                self.do_argfile(i, bang, split, false);
            }
            "previous" | "Next" => {
                let i = self.win.arg_idx as isize - line2 as isize;
                // Past the last one already: the last one.
                if i >= count {
                    self.do_argfile(count - 1, bang, split, false);
                } else {
                    self.do_argfile(i, bang, split, false);
                }
            }
            "rewind" | "first" => self.do_argfile(0, bang, split, false),
            "last" => self.do_argfile(count - 1, bang, split, false),
            "argument" => {
                let i = if addr_count > 0 {
                    line2 as isize - 1
                } else {
                    self.win.arg_idx as isize
                };
                self.do_argfile(i, bang, split, false);
            }
            "argadd" => {
                let after = if addr_count > 0 {
                    line2 as usize
                } else {
                    self.win.arg_idx + 1
                };
                self.do_arglist(arg, What::Add, after, false);
            }
            "argedit" => {
                let mut i = if addr_count > 0 {
                    line2 as usize
                } else {
                    self.win.arg_idx + 1
                };
                let reusable = self.curbuf_reusable();
                if !self.do_arglist(arg, What::Add, i, true) {
                    return Ok(());
                }
                if self.win.arg_idx == 0
                    && self.buf.doc.text().is_empty()
                    && (self.buf.path.is_none() || reusable)
                {
                    i = 0;
                }
                if i < self.alist().len() {
                    self.do_argfile(i as isize, bang, false, false);
                }
            }
            _ => {
                // `argdelete`
                if addr_count > 0 || arg.is_empty() {
                    // `correct_range`: line 0 is 1 where the command does not take it.
                    let (mut l1, mut l2) = ((line1 as isize).max(1), (line2 as isize).max(1));
                    if addr_count == 0 {
                        if self.win.arg_idx >= self.alist().len() {
                            self.error("E610: No argument to delete");
                            return Ok(());
                        }
                        l1 = self.win.arg_idx as isize + 1;
                        l2 = l1;
                    } else if l2 > count {
                        l2 = count;
                    }
                    let n = l2 - l1 + 1;
                    if !arg.is_empty() {
                        self.error("E474: Invalid argument");
                        return Ok(());
                    }
                    if n <= 0 {
                        // Not an error for `:%argdel` of an empty list.
                        if l1 != 1 || l2 != 0 {
                            self.error("E16: Invalid range");
                        }
                        return Ok(());
                    }
                    self.alist_mut().drain(l1 as usize - 1..l2 as usize);
                    let idx = self.win.arg_idx as isize;
                    if idx >= l2 {
                        self.win.arg_idx = (idx - n) as usize;
                    } else if idx > l1 {
                        self.win.arg_idx = l1 as usize;
                    }
                } else {
                    self.do_arglist(arg, What::Del, 0, false);
                }
                // 0.13: the index is kept inside the list after deleting by name too.
                if self.alist().is_empty() {
                    self.win.arg_idx = 0;
                } else if self.win.arg_idx >= self.alist().len() {
                    self.win.arg_idx = self.alist().len() - 1;
                }
            }
        }
        Ok(())
    }

    /// `GARGCOUNT`.
    pub(super) fn arglist_len(&self) -> usize {
        self.arglist.len()
    }

    /// `argv()` with no index: the list of names.
    pub(super) fn arg_names(&self) -> Vec<String> {
        self.alist().iter().map(|a| self.alist_name(a)).collect()
    }

    /// The names of the global argument list.
    pub(super) fn global_arg_names(&self) -> Vec<String> {
        self.arglist.iter().map(|a| self.alist_name(a)).collect()
    }

    /// The names of the argument list of window `id`.
    pub(super) fn win_arg_names(&self, id: usize) -> Option<Vec<String>> {
        Some(
            self.alist_of(id)?
                .iter()
                .map(|a| self.alist_name(a))
                .collect(),
        )
    }
}

impl Editor {
    /// `ex_argdedupe`: an entry whose full name an earlier one has goes; the window stays at the entry it was at (the earlier one
    /// for a removed one).
    fn ex_argdedupe(&mut self) {
        let mut i = 0;
        while i < self.alist().len() {
            let first = full_name(&self.alist()[i].fname, false);
            let mut j = i + 1;
            while j < self.alist().len() {
                if same_fname(&first, &full_name(&self.alist()[j].fname, false)) {
                    self.alist_mut().remove(j);
                    if self.win.arg_idx == j {
                        self.win.arg_idx = i;
                    } else if self.win.arg_idx > j {
                        self.win.arg_idx -= 1;
                    }
                } else {
                    j += 1;
                }
            }
            i += 1;
        }
    }

    /// `ex_listdo` of `:argdo`, `:bufdo`, `:windo` and `:tabdo`: `cmd` runs in each entry, listed buffer, window or tab page from
    /// `line1` to `line2`.
    pub(super) fn ex_listdo(
        &mut self,
        name: &str,
        forceit: bool,
        line1: i64,
        line2: i64,
        cmd: &str,
    ) {
        use super::buffers::BufStart;
        let (windo, tabdo, argdo, bufdo) = (
            name == "windo",
            name == "tabdo",
            name == "argdo",
            name == "bufdo",
        );
        let qfdo = matches!(name, "cdo" | "ldo" | "cfdo" | "lfdo");
        // A window that keeps its buffer: the previous window, else a new one.
        if self.win.opts.winfixbuf {
            // Disallow :ldo if 'winfixbuf' is applied
            if matches!(name, "ldo" | "lfdo") && !forceit {
                self.error(super::ex::WINFIXBUF);
                return;
            }
            if let Some(p) = self.prevwin.filter(|&p| {
                self.win_list().contains(&p)
                    && self.window_by_id(p).is_some_and(|w| !w.opts.winfixbuf)
            }) {
                self.win_enter(p);
            }
            if self.win.opts.winfixbuf {
                self.split_window(false, 0);
                // Autocommands set 'winfixbuf' or took the cursor to a window with it, or the split failed.
                if self.win.opts.winfixbuf {
                    self.error(super::ex::WINFIXBUF);
                    return;
                }
            }
        }
        // A file message does not overwrite the output of the command.
        self.scripts.listdo_overwrite += 1;
        // No `Syntax` autocommands while buffers are gone through.
        let save_ei = (!windo && !tabdo).then(|| self.au_event_disable(",Syntax"));
        // `check_changed(curbuf, CCGD_AW | CCGD_EXCMD)`: a changed buffer in no other window stops it (without `!` or 'hidden').
        use super::autowrite::{CCGD_AW, CCGD_EXCMD, CCGD_FORCEIT};
        if !windo
            && !tabdo
            && !self.buf_hide()
            && self.check_changed(
                self.buf.id,
                CCGD_AW | if forceit { CCGD_FORCEIT } else { 0 } | CCGD_EXCMD,
            )
        {
        } else {
            // Start at the `line1`th entry, window or tab page.
            let mut i: i64 = 0;
            let mut wp = None;
            let mut tp = None;
            if windo {
                let list = self.win_list();
                i = (line1 - 1).clamp(0, list.len() as i64);
                wp = list.get(i as usize).copied();
            } else if tabdo {
                i = (line1 - 1).clamp(0, self.tabs.len() as i64);
                tp = self.tabs.get(i as usize).map(|t| t.handle);
            } else if argdo {
                i = line1 - 1;
            }
            let mut go = true;
            let mut qf_size = 0;
            if qfdo {
                let loclist = name.starts_with('l');
                let fdo = matches!(name, "cfdo" | "lfdo");
                qf_size = self.qf_get_valid_size(loclist, fdo) as i64;
                if qf_size == 0 || line1 > qf_size {
                    go = false;
                } else {
                    self.ex_cc(name, loclist, forceit, Some((line1, line2)));
                    i = line1 - 1;
                    // (Without a range `line2` is every entry already: `EX_DFLALL`.)
                }
            } else if bufdo {
                // The first listed buffer from `line1` (one past `line2` that is not it ends the search).
                let mut found = None;
                for b in self.all_buffers() {
                    if b.id as i64 >= line1 && b.listed {
                        found = Some(b.id);
                        break;
                    }
                    if b.id as i64 > line2 {
                        break;
                    }
                }
                match found {
                    Some(id) => {
                        self.goto_buffer(false, |e| {
                            e.do_buffer_goto(false, BufStart::First, true, id as i64, forceit)
                        });
                    }
                    None => go = false,
                }
            } else {
                self.set_jump();
            }
            // (The marks of the jumps from here are not set.)
            self.scripts.listcmd_busy = true;
            if go {
                loop {
                    let mut execute = true;
                    let mut next_buf = None;
                    if argdo {
                        if i == self.alist().len() as i64 {
                            break;
                        }
                        // Not when the window is at the entry already: `do_argfile` would read the file again.
                        if self.win.arg_idx as i64 != i
                            || !editing_arg_idx(self.alist(), self.win.arg_idx, &self.buf, |a| {
                                self.alist_name(a)
                            })
                        {
                            self.do_argfile(i as isize, forceit, false, true);
                        }
                        if self.win.arg_idx as i64 != i {
                            break;
                        }
                    } else if windo {
                        let Some(w) = wp.filter(|w| self.win_list().contains(w)) else {
                            break;
                        };
                        // A float that is hidden or cannot be focused is skipped.
                        execute = self.window_by_id(w).is_some_and(|x| {
                            x.float.is_none() || (!x.config.hide && x.config.focusable)
                        });
                        if execute {
                            self.win_enter(w);
                            if self.win.id != w {
                                break;
                            }
                        }
                        let list = self.win_list();
                        wp = list
                            .iter()
                            .position(|&x| x == w)
                            .and_then(|p| list.get(p + 1))
                            .copied();
                    } else if tabdo {
                        // go to tab page "tp"
                        let Some(t) = tp.and_then(|h| self.tab_by_handle(h)) else {
                            break;
                        };
                        self.goto_tabpage_tp(t, true, true);
                        tp = tp
                            .and_then(|h| self.tab_by_handle(h))
                            .and_then(|t| self.tabs.get(t + 1))
                            .map(|t| t.handle);
                    } else {
                        // The next listed buffer, in case the command wipes it or autocommands do something strange.
                        let cur = self.buf.id;
                        next_buf = self
                            .all_buffers()
                            .iter()
                            .find(|b| b.id > cur && b.listed)
                            .map(|b| b.id);
                    }
                    i += 1;
                    // `do_cmdline(.., DOCMD_VERBOSE | DOCMD_NOWAIT)`.
                    if execute && !self.do_cmdline(Some(cmd.to_string()), false, false, true) {
                        self.quit = true;
                    }
                    if bufdo {
                        let Some(next) = next_buf.filter(|&n| n as i64 <= line2) else {
                            break;
                        };
                        if self.buffer(next).is_none() {
                            break;
                        }
                        self.goto_buffer(false, |e| {
                            e.do_buffer_goto(false, BufStart::First, true, next as i64, forceit)
                        });
                        // Autocommands took it elsewhere.
                        if self.buf.id != next {
                            break;
                        }
                    }
                    if qfdo {
                        if i >= qf_size || i >= line2 {
                            break;
                        }
                        let loclist = name.starts_with('l');
                        let qf_idx = self.qf_get_cur_idx(loclist);
                        self.ex_cnext(name, loclist, forceit, None);
                        // If jumping to the next quickfix entry fails, quit here.
                        if self.qf_get_cur_idx(loclist) == qf_idx {
                            break;
                        }
                    }
                    if windo && execute {
                        // The cursor may have moved: required when 'scrollbind' has been set.
                        self.validate_cursor();
                        if self.win.opts.scrollbind {
                            self.do_check_scrollbind(true);
                        }
                    }
                    if (windo || tabdo) && i + 1 > line2 {
                        break;
                    }
                    if argdo && i >= line2 {
                        break;
                    }
                }
            }
            self.scripts.listcmd_busy = false;
        }
        self.scripts.listdo_overwrite -= 1;
        if let Some(ei) = save_ei {
            self.au_event_restore(ei);
        }
    }

    /// `do_arg_all` of `:all` and `:sall`: a window for each of the first `count` entries (9999: all). The windows of files that are
    /// not in the list, and those that are not the whole width, are closed (when their buffer can go: 'hidden', `!`, another window or
    /// no change); the window of the first entry is the current one at the end.
    /// `ex_drop`: `:drop file...`: the argument list becomes the files; the first one is gone to in the window that shows it, else
    /// edited in the current window when its buffer may be left, else in a new one. `:tab drop` opens a tab page for each file no
    /// window shows (`:tab all` that keeps the windows).
    fn ex_drop(&mut self, bang: bool, arg: &str) {
        if !self.do_arglist(arg, What::Set, 0, true) || self.alist().is_empty() {
            return;
        }
        if self.scripts.cmod_tab != 0 {
            self.do_arg_all(9999, bang, true);
            self.scripts.cmod_tab = 0;
            self.do_argfile(0, bang, false, false);
            return;
        }
        let buf = self.alist()[0].fnum;
        let found = (0..self.tabs.len()).find_map(|t| {
            self.tab_win_list(t)
                .into_iter()
                .find(|&w| self.win_buf(w) == buf)
                .map(|w| (t, w))
        });
        if let Some((t, w)) = found {
            self.goto_tabpage_win(t, w);
            self.win.arg_idx = 0;
            if !self.buf.is_dirty() {
                // reload the file if it is newer
                let save_ar = self.buf.opts.local_autoread.replace(true);
                let id = self.buf.id;
                self.buf_check_timestamp(id);
                if let Some(b) = self.buffer_mut(id) {
                    b.opts.local_autoread = save_ar;
                }
            }
            if self.buf.ml_empty() {
                self.do_argfile(0, bang, false, false);
            }
            return;
        }
        // Check whether the current buffer is changed. If so, we will need to split the current window or data could be lost.
        let mut split = false;
        if !self.buf_hide() {
            self.scripts.emsg_skip += 1;
            split = self.check_changed(
                self.buf.id,
                super::autowrite::CCGD_AW | super::autowrite::CCGD_EXCMD,
            );
            self.scripts.emsg_skip -= 1;
        }
        // Fake a ":sfirst" or ":first" command edit the first argument.
        self.do_argfile(0, bang, split, false);
    }

    /// `keep_tabs`: `:tab drop`, the windows and tab pages stay, a window of a file of the list is only gone to.
    fn do_arg_all(&mut self, count: i64, forceit: bool, keep_tabs: bool) {
        if self.alist().is_empty() {
            // No error: `:all` may be in an init file.
            return;
        }
        self.set_jump();
        let alist = self.win.alist;
        let n = self.alist().len();
        let mut opened = vec![0u8; n];
        // The list stays while the windows that have it close.
        let held = std::mem::replace(&mut self.alist_held, alist);
        if matches!(self.mode, super::Mode::Visual(_)) {
            self.end_visual_mode();
        }
        let had_tab = self.scripts.cmod_tab;
        let new_lu_tp = self.tabs[self.cur_tab].handle;
        let (old_cur, old_tab) = (self.win.id, new_lu_tp);
        // The window of the first entry and its tab page.
        let (mut new_cur, mut new_tab, mut use_firstwin) = (None::<usize>, None::<usize>, false);
        // `arg_all_close_unused_windows`: with `:tab` in every tab page, from the first.
        if had_tab > 0 {
            self.goto_tabpage_tp(0, true, true);
        }
        // moving tabpages around in an autocommand may cause an endless loop
        self.tabpage_move_disallowed += 1;
        // The floats first, from the last, then the windows of the layout.
        let order = |e: &Editor| {
            e.floats
                .iter()
                .rev()
                .copied()
                .chain(e.window_ids())
                .collect::<Vec<usize>>()
        };
        loop {
            let tpnext = self.tabs.get(self.cur_tab + 1).map(|t| t.handle);
            let mut list = order(self);
            let mut k = 0;
            while k < list.len() {
                let (wp, next) = (list[k], list.get(k + 1).copied());
                k += 1;
                let Some(w) = self.window_by_id(wp) else {
                    continue;
                };
                let (bid, floating, walist) = (w.buf, w.float.is_some(), w.alist);
                let width = if floating {
                    w.config.width.max(0) as usize
                } else {
                    self.win_rects()
                        .iter()
                        .find(|(id, _)| *id == wp)
                        .map_or(0, |(_, r)| r.w)
                };
                // `b_nwindows`: the windows of every tab page.
                let nwin = usize::from(self.win.buf == bid)
                    + self.windows.iter().filter(|y| y.buf == bid).count();
                let Some(buf) = self.buffer(bid) else {
                    continue;
                };
                let (path, hide, changed) =
                    (buf.path.clone(), self.buf_hide_of(buf), buf.is_dirty());
                let mut i = n;
                if path.is_some()
                    && (keep_tabs
                        || (nwin <= 1
                            && width == self.cols
                            && !(floating && self.aucmd_win != Some(wp))))
                {
                    let entries = self.alist_of_id(alist).clone();
                    for (x, a) in entries.iter().enumerate().take(n) {
                        let same = a.fnum == bid
                            || path.as_deref().is_some_and(|p| {
                                super::buffers::same_file(
                                    p,
                                    std::path::Path::new(&full_name(&self.alist_name(a), false)),
                                )
                            });
                        if !same {
                            continue;
                        }
                        let here = self.tabs[self.cur_tab].handle == old_tab;
                        let weight = 1 + u8::from(here) + u8::from(here && old_cur == wp);
                        let mut x = x;
                        if weight > opened[x] {
                            opened[x] = weight;
                            if x == 0 {
                                if let Some(nc) = new_cur.and_then(|nc| self.window_mut_any(nc)) {
                                    nc.arg_idx = n;
                                }
                                new_cur = Some(wp);
                                new_tab = Some(self.tabs[self.cur_tab].handle);
                            }
                        } else if keep_tabs {
                            x = n;
                        }
                        // Every window with a file of the list uses the list.
                        if walist != alist {
                            if let Some(x) = self.window_mut_any(wp) {
                                x.alist = alist;
                            }
                            self.alist_unlink_check(walist);
                        }
                        i = x;
                        break;
                    }
                }
                if let Some(x) = self.window_mut_any(wp) {
                    x.arg_idx = i;
                }
                if i == n && !keep_tabs && (hide || forceit || nwin > 1 || !changed) {
                    // If the buffer was changed, and we would like to hide it, try autowriting.
                    let mut changed = changed;
                    if !hide && nwin <= 1 && changed {
                        self.autowrite(bid, false);
                        changed = self.buf_changed(bid);
                        // Check if autocommands removed the window.
                        if !self.win_list().contains(&wp) || self.buffer(bid).is_none() {
                            list = order(self);
                            k = 0;
                            continue;
                        }
                    }
                    // don't close last window
                    if self.win_list().len() == 1 && (self.tabs.len() == 1 || had_tab == 0) {
                        // The last window stays, it gets the first file.
                        use_firstwin = true;
                    } else {
                        let _ = self.win_close(wp, !hide && !changed);
                        // Autocommands closed the next window: start all over.
                        if next.is_some_and(|x| !self.win_list().contains(&x)) {
                            list = order(self);
                            k = 0;
                        }
                    }
                }
            }
            // Without the ":tab" modifier only do the current tab page.
            let Some(tpnext) = tpnext.filter(|_| had_tab > 0) else {
                break;
            };
            // check if autocommands removed the next tab page
            let t = self.tab_by_handle(tpnext).unwrap_or(0);
            self.goto_tabpage_tp(t, true, true);
        }
        self.tabpage_move_disallowed -= 1;
        let count = if count > n as i64 || count <= 0 {
            n
        } else {
            count as usize
        };
        // No `WinEnter`, `BufEnter`, `WinLeave`, `BufLeave` here.
        self.au_no_enter += 1;
        self.au_no_leave += 1;
        let (last_curwin, last_curtab) = (self.win.id, self.tabs[self.cur_tab].handle);
        if let Some(&last) = self.window_ids().last() {
            self.win_enter(last);
        }
        // ":tab drop file" should re-use an empty window to avoid "--remote-tab" leaving an empty tab page when executed locally.
        let tab_drop_empty_window = keep_tabs
            && self.buf.doc.text().is_empty()
            && self.buf_nwindows() == 1
            && self.buf.path.is_none()
            && !self.buf.modified;
        use_firstwin |= tab_drop_empty_window;
        let mut split_ok = true;
        let mut i = 0;
        while i < count {
            if alist == 0 && i + 1 == self.arglist.len() {
                self.arg_had_last = true;
            }
            if opened[i] > 0 {
                // The window that has it moves below the current one.
                if self.win.arg_idx != i {
                    let found = self
                        .win_list()
                        .into_iter()
                        .find(|&w| self.window_by_id(w).is_some_and(|x| x.arg_idx == i));
                    if let Some(w) = found.filter(|_| keep_tabs) {
                        new_cur = Some(w);
                        new_tab = Some(self.tabs[self.cur_tab].handle);
                    } else if let Some(w) = found.filter(|&w| !self.is_float(w)) {
                        self.win_move_after(w);
                        if self.win.id != w {
                            self.error("E249: Window layout changed unexpectedly");
                            i = count;
                        }
                    }
                }
            } else if split_ok {
                // trigger events for tab drop
                if tab_drop_empty_window && i + 1 == count {
                    self.au_no_enter -= 1;
                }
                if !use_firstwin {
                    // Room from all the windows.
                    let ea = std::mem::replace(&mut self.buf.opts.equalalways, true);
                    let gea = std::mem::replace(&mut self.global_opts.equalalways, true);
                    split_ok = self.split_window_flags(
                        false,
                        0,
                        super::script::cmdline::WSP_ROOM | super::script::cmdline::WSP_BELOW,
                    );
                    (self.buf.opts.equalalways, self.global_opts.equalalways) = (ea, gea);
                    if !split_ok {
                        i += 1;
                        continue;
                    }
                } else {
                    // The first window: the autocommands for leaving its buffer.
                    self.au_no_leave -= 1;
                }
                self.win.arg_idx = i;
                if i == 0 {
                    new_cur = Some(self.win.id);
                    new_tab = Some(self.tabs[self.cur_tab].handle);
                }
                let Some(a) = self.alist_of_id(alist).get(i).cloned() else {
                    break;
                };
                let name = self.alist_name(&a);
                // `do_ecmd(.., ECMD_ONE, ECMD_HIDE when the buffer may be hidden or is changed, ECMD_OLDBUF)`.
                let hide = self.buf_hide() || self.buf.is_dirty();
                self.ecmd_hide = hide;
                let _ = self.edit_file_noj(&name);
                self.ecmd_hide = false;
                if tab_drop_empty_window && i + 1 == count {
                    self.au_no_enter += 1;
                }
                if use_firstwin {
                    self.au_no_leave += 1;
                }
                use_firstwin = false;
            }
            // When ":tab" was used open a new tab for a new window repeatedly.
            // `tabpage_index(NULL)`: one past the last tab page.
            if had_tab > 0 && (self.tabs.len() as i64) < self.buf.opts.tabpagemax {
                self.scripts.cmod_tab = 9999;
            }
            i += 1;
        }
        self.alist_held = held;
        self.alist_unlink_check(alist);
        self.au_no_enter -= 1;
        // restore last referenced tabpage's curwin
        if new_tab != Some(last_curtab) {
            if let Some(t) = self.tab_by_handle(last_curtab) {
                self.goto_tabpage_tp(t, true, true);
            }
            if self.win_list().contains(&last_curwin) {
                self.win_enter(last_curwin);
            }
        }
        // to window with first arg
        if let Some(t) = new_tab.and_then(|h| self.tab_by_handle(h)) {
            self.goto_tabpage_tp(t, true, true);
        }
        // Now set the last used tabpage to where we started.
        if self.tab_by_handle(new_lu_tp).is_some() {
            self.lastused_tab = Some(new_lu_tp);
        }
        if let Some(w) = new_cur.filter(|w| self.win_list().contains(w)) {
            self.win_enter(w);
        }
        self.au_no_leave -= 1;
    }

    /// The argument list with id `alist` (0: the global one).
    fn alist_of_id(&self, alist: usize) -> &Vec<ArgEntry> {
        if alist == 0 {
            &self.arglist
        } else {
            self.alists.get(&alist).unwrap_or(&self.arglist)
        }
    }
}

/// `list_in_columns`: the items in columns as wide as the longest, the current one in `[ ]`.
fn list_in_columns(items: &[String], current: usize, columns: usize) -> String {
    use unicode_width::UnicodeWidthStr;
    let n = items.len();
    let width = items
        .iter()
        .enumerate()
        .map(|(i, s)| s.width() + if i == current { 2 } else { 0 })
        .max()
        .unwrap_or(0)
        + 1;
    let mut out = String::new();
    if columns < width {
        // One per line.
        for (i, s) in items.iter().enumerate() {
            if i > 0 {
                out.push('\n');
            }
            out.push_str(&if i == current {
                format!("[{s}]")
            } else {
                s.clone()
            });
        }
        return out;
    }
    let ncol = (columns + 1) / width;
    let nrow = n / ncol + usize::from(!n.is_multiple_of(ncol));
    let mut cur_row = 1;
    let mut col = 0usize;
    for i in 0..nrow * ncol {
        let idx = i / ncol + (i % ncol) * nrow;
        if idx < n {
            let last_col = (i + 1) % ncol == 0;
            let text = if idx == current {
                format!("[{}]", items[idx])
            } else {
                items[idx].clone()
            };
            col += text.width();
            out.push_str(&text);
            if last_col {
                if col > 0 && cur_row < nrow {
                    out.push('\n');
                    col = 0;
                }
                cur_row += 1;
            } else {
                while !col.is_multiple_of(width) {
                    out.push(' ');
                    col += 1;
                }
            }
        } else if col > 0 {
            if cur_row < nrow {
                out.push('\n');
            }
            col = 0;
            cur_row += 1;
        }
    }
    out
}
