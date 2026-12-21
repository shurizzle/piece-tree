//! `:mkview` and `:loadview` (`ex_mkrc`, `ex_loadview`, `put_view`, `get_view_file`, `ses_arglist`, `ses_escape_fname` of
//! `ex_session.c`, `put_folds` of `fold.c`, `makefoldset`, `put_set` of `option.c`, `put_escstr` of `mapping.c`).
//!
//! `:mksession`, `:mkexrc` and `:mkvimrc` are not here.

use std::fs;
use std::path::Path;

use super::fold::{Fold, FD_CLOSED, FD_LEVEL};
use super::script::funcs::os_strerror;
use super::options::long;
use super::short_name;
use super::viewopts::VIEW_OPTIONS;
use super::Editor;

type Res<T> = Result<T, String>;

/// `put_escstr(fd, s, 2)`: a value written for `:set`; a blank, `"` and `\` get a backslash, a control char, a byte over `~` (also
/// each byte of a multibyte char, `mb_unescape` only knows the escaped `K_SPECIAL` bytes) and `|` get `Ctrl-V`.
fn put_escstr(out: &mut Vec<u8>, s: &str) {
    for &c in s.as_bytes() {
        if c == b'\n' {
            out.extend_from_slice(b"\\\x16\n");
            continue;
        }
        if c == b' ' || c == b'\t' || c == b'"' || c == b'\\' {
            out.push(b'\\');
        } else if !(b' '..=b'~').contains(&c) || c == b'|' {
            out.push(0x16);
        }
        out.push(c);
    }
}

/// `put_set` of a string option.
fn put_set_str(out: &mut Vec<u8>, name: &str, value: &str) {
    out.extend_from_slice(format!("setlocal {name}=").as_bytes());
    put_escstr(out, value);
    out.push(b'\n');
}

/// `put_folds_recurse`: the commands that create the manual folds, the nested ones first (they are made closed).
fn put_folds_recurse(out: &mut String, gap: &[Fold], off: i64) {
    for fp in gap {
        put_folds_recurse(out, &fp.nested, off + fp.top);
        out.push_str(&format!("sil! {},{}fold\n", fp.top + off, fp.top + off + fp.len - 1));
    }
}

/// `put_fold_open_close`.
fn put_fold_open_close(out: &mut String, fp: &Fold, off: i64) {
    out.push_str(&format!("{}\nsil! normal! z{}\n", fp.top + off, if fp.flags == FD_CLOSED { 'c' } else { 'o' }));
}

impl Editor {
    /// `put_foldopen_recurse`: the commands that open and close the folds that were opened or closed by hand.
    fn put_foldopen_recurse(&self, out: &mut String, gap: &[Fold], off: i64) {
        for fp in gap {
            if fp.flags == FD_LEVEL {
                continue;
            }
            if !fp.nested.is_empty() {
                // Open the nested folds while this fold is open, ignoring errors.
                out.push_str(&format!("{}\nsil! normal! zo\n", fp.top + off));
                self.put_foldopen_recurse(out, &fp.nested, off + fp.top);
                // Close the parent when needed.
                if fp.flags == FD_CLOSED {
                    put_fold_open_close(out, fp, off);
                }
            } else {
                // Open or close the leaf according to the window 'foldlevel'; a leaf already closed is not closed again, as that
                // would close the parent.
                let level = self.win.fold.level_at(off + fp.top);
                let fdl = self.win.opts.fold.level;
                if (fp.flags == FD_CLOSED && fdl >= level) || (fp.flags != FD_CLOSED && fdl < level) {
                    put_fold_open_close(out, fp, off);
                }
            }
        }
    }

    /// `put_folds`: the commands that restore the manual folds of the current window.
    fn put_folds(&self) -> String {
        let mut out = String::new();
        if self.win.opts.fold.is_manual() {
            out.push_str("silent! normal! zE\n");
            put_folds_recurse(&mut out, &self.win.fold.folds, 0);
            out.push_str("let &fdl = &fdl\n");
        }
        // Some folds were opened or closed by hand: restore that.
        if self.win.fold.manual {
            self.put_foldopen_recurse(&mut out, &self.win.fold.folds, 0);
        }
        out
    }

    /// `makeset` with `OPT_LOCAL` and `local_only`: the local value of every buffer-local and window-local option, in Neovim's order.
    /// The options rim has are written from their values; the others as Neovim writes them for a fresh buffer (`viewopts.rs`).
    // shortcut: an option rim does not have is written with its default, and global-local options only for 'scrolloff', 'sidescrolloff'
    // and 'fillchars' (the others have no local value here), when rim has those options
    fn make_set(&mut self) -> Vec<u8> {
        self.opts_in();
        let mut out = Vec::new();
        for &(name, default) in VIEW_OPTIONS {
            // A global-local option is written only when its local value is set.
            let local = match name {
                "scrolloff" => Some(self.win.opts.scrolloff.map(|n| n.to_string())),
                "sidescrolloff" => Some(self.win.opts.sidescrolloff.map(|n| n.to_string())),
                "fillchars" => Some(Some(self.win.opts.fillchars.clone()).filter(|f| !f.is_empty())),
                "listchars" => Some(Some(self.win.opts.listchars.clone()).filter(|f| !f.is_empty())),
                "statusline" => Some(Some(self.win.opts.statusline.clone()).filter(|f| !f.is_empty())),
                "winbar" => Some(Some(self.win.opts.winbar.clone()).filter(|f| !f.is_empty())),
                n if super::options::GLOBAL_LOCAL.contains(&n) => Some(self.buf.opts.gl_local(n).filter(|p| !p.is_empty()).map(str::to_string)),
                _ => None,
            };
            if default.is_empty() {
                if let Some(Some(v)) = local {
                    out.extend_from_slice(format!("setlocal {name}=").as_bytes());
                    put_escstr(&mut out, &v);
                    out.push(b'\n');
                }
                continue;
            }
            let Some(long) = long(name) else {
                out.extend_from_slice(default);
                continue;
            };
            let shown = self.buf.opts.show(long);
            let (cmd_name, value) = shown.split_once('=').map_or((shown.as_str(), None), |(n, v)| (n, Some(v)));
            match value {
                None => out.extend_from_slice(format!("setlocal {cmd_name}\n").as_bytes()),
                Some(v) => {
                    // 'filetype' and 'syntax' are set again only when the value is not right already (that reloads the files).
                    let wrap = matches!(name, "filetype" | "syntax");
                    if wrap {
                        out.extend_from_slice(format!("if &{name} != '{v}'\n").as_bytes());
                    }
                    out.extend_from_slice(format!("setlocal {name}=").as_bytes());
                    put_escstr(&mut out, v);
                    out.push(b'\n');
                    if wrap {
                        out.extend_from_slice(b"endif\n");
                    }
                }
            }
        }
        out
    }

    /// `makefoldset`: the local fold options.
    fn make_fold_set(&self) -> Vec<u8> {
        let o = &self.win.opts.fold;
        let mut out = Vec::new();
        put_set_str(&mut out, "foldmethod", &o.method);
        put_set_str(&mut out, "foldexpr", &o.expr);
        put_set_str(&mut out, "foldmarker", &o.marker);
        put_set_str(&mut out, "foldignore", &o.ignore);
        out.extend_from_slice(format!("setlocal foldlevel={}\nsetlocal foldminlines={}\nsetlocal foldnestmax={}\n", o.level, o.minlines, o.nestmax).as_bytes());
        out.extend_from_slice(if o.enable { b"setlocal foldenable\n" } else { b"setlocal nofoldenable\n" });
        out
    }

    /// `ses_escape_fname`: `~` for the home directory, `/` for `\`, and what `:edit` would take for a pattern escaped.
    fn ses_escape_fname(&self, name: &str) -> String {
        let short = short_name(name, &std::env::var("HOME").unwrap_or_default()).replace('\\', "/");
        self.fname_escape(&short)
    }

    /// `put_view`: the commands that restore the view of the current window. `viewoptions` is the list of 'viewoptions'.
    fn put_view(&mut self, add_edit: bool) -> Res<Vec<u8>> {
        let vop = self.global_opts.viewoptions.clone();
        let has = |w: &str| vop.split(',').any(|f| f == w);
        let mut out: Vec<u8> = Vec::new();
        let mut do_cursor = has("cursor");

        // The argument list: the global one, or a local one written out (`ses_arglist`, with full names for a view).
        if self.win.alist == 0 {
            out.extend_from_slice(b"argglobal\n");
        } else {
            out.extend_from_slice(b"arglocal\n%argdel\n");
            let names: Vec<String> = self.alist().iter().map(|a| self.alist_name(a)).collect();
            for n in names {
                let full = super::script::full_name(&n, false);
                out.extend_from_slice(format!("$argadd {}\n", self.ses_escape_fname(&full)).as_bytes());
            }
        }

        // Edit the file.
        if add_edit {
            let path = self.buf.path.as_ref().map(|p| p.display().to_string());
            let fname_esc = path.as_deref().map(|p| self.ses_escape_fname(p)).unwrap_or_default();
            if self.buf.opts.buftype == "help" {
                // A help buffer needs some options: a new empty buffer with 'buftype' help, then `:help` reuses it.
                out.extend_from_slice(b"enew | setl bt=help\nhelp \n");
            } else if path.is_some() && !self.buf_nofilename() {
                out.extend_from_slice(
                    format!(
                        "if bufexists(fnamemodify(\"{fname_esc}\", \":p\")) | buffer {fname_esc} | else | edit {fname_esc} | endif\nif &buftype ==# 'terminal'\n  silent file {fname_esc}\nendif\n"
                    )
                    .as_bytes(),
                );
            } else {
                // No file in this buffer, just make it empty.
                out.extend_from_slice(b"enew\n");
                if path.is_some() {
                    out.extend_from_slice(format!("file {fname_esc}\n").as_bytes());
                }
                do_cursor = false;
            }
        }

        // Local options. Some folding options are always stored when "folds" is included, otherwise the folds would not be restored.
        if has("options") || has("localoptions") {
            out.extend(self.make_set());
        } else if has("folds") {
            out.extend(self.make_fold_set());
        }

        // Save the folds when 'buftype' is empty and for help files.
        if has("folds") && self.buf.path.is_some() && (self.buf.opts.buftype.is_empty() || self.buf.opts.buftype == "help") {
            out.extend_from_slice(self.put_folds().as_bytes());
        }

        // Set the cursor after creating folds, since that moves the cursor.
        if do_cursor {
            self.put_cursor(&mut out);
        }

        // The local directory when 'viewoptions' has "curdir".
        if has("curdir")
            && let Some(dir) = self.win.localdir.clone()
        {
            out.extend_from_slice(format!("lcd {}\n", self.ses_escape_fname(&dir)).as_bytes());
        }
        Ok(out)
    }

    /// The `do_cursor` part of `put_view`: the cursor line in the file and relatively in the window, and its column.
    fn put_cursor(&mut self, out: &mut Vec<u8>) {
        // `w_virtcol` as it is, valid or not (`check_cursor_moved` does not run for `:mkview`).
        let virtcol = self.win.view.virtcol;
        let (lnum, top) = (self.win.line as i64 + 1, self.win.top as i64 + 1);
        let height = self.win.rows as i64;
        if height <= 0 {
            out.extend_from_slice(format!("let s:l = {lnum}\n").as_bytes());
        } else {
            out.extend_from_slice(format!("let s:l = {lnum} - (({} * winheight(0) + {}) / {height})\n", lnum - top, height / 2).as_bytes());
        }
        out.extend_from_slice(format!("if s:l < 1 | let s:l = 1 | endif\nkeepjumps exe s:l\nnormal! zt\nkeepjumps {lnum}\n").as_bytes());
        // Restore the cursor column and the left offset when not wrapping.
        let curpos = |indent: &str, e: &Self| -> String {
            if e.win.want_col == usize::MAX { format!("{indent}normal! $\n") } else { format!("{indent}normal! 0{}|\n", virtcol + 1) }
        };
        if self.win.col == 0 {
            out.extend_from_slice(b"normal! 0\n");
        } else {
            let width = (self.win.text_w + self.gutter()) as i64;
            let (virtcol, leftcol) = (virtcol as i64, self.win.left as i64);
            if !self.win.opts.wrap && leftcol > 0 && width > 0 {
                out.extend_from_slice(
                    format!(
                        "let s:c = {} - (({} * winwidth(0) + {}) / {width})\nif s:c > 0\n  exe 'normal! ' . s:c . '|zs' . {} . '|'\nelse\n",
                        virtcol + 1,
                        virtcol - leftcol,
                        width / 2,
                        virtcol + 1
                    )
                    .as_bytes(),
                );
                out.extend_from_slice(curpos("  ", self).as_bytes());
                out.extend_from_slice(b"endif\n");
            } else {
                out.extend_from_slice(curpos("", self).as_bytes());
            }
        }
    }

    /// `bt_nofilename`: 'buftype' `nofile`, `quickfix`, `terminal`, `prompt`.
    fn buf_nofilename(&self) -> bool {
        matches!(self.buf.opts.buftype.as_str(), "nofile" | "quickfix" | "terminal" | "prompt")
    }

    /// `get_view_file`: the view file of the current buffer, in 'viewdir'. `c` is the first char of the argument (none: the name ends at
    /// the `=`, as the NUL of `*s++ = c` ends the C string).
    fn view_file(&mut self, c: Option<char>) -> Res<String> {
        let Some(path) = self.buf.path.as_ref().map(|p| p.display().to_string()) else {
            return Err("E32: No file name".into());
        };
        let sname = short_name(&path, &std::env::var("HOME").unwrap_or_default());
        let mut out = self.global_opts.viewdir.clone();
        if !out.ends_with('/') {
            out.push('/');
        }
        for ch in sname.chars() {
            match ch {
                '=' => out.push_str("=="),
                '/' => out.push_str("=+"),
                _ => out.push(ch),
            }
        }
        out.push('=');
        if let Some(c) = c {
            out.push(c);
            out.push_str(".vim");
        }
        Ok(out)
    }

    /// `:loadview [nr]`.
    pub(super) fn loadview_cmd(&mut self, arg: &str) -> Res<()> {
        let name = self.view_file(arg.chars().next())?;
        self.source_name(&name).map(|_| ())
    }

    /// `:mkview [nr | file]` (`ex_mkrc`).
    pub(super) fn mkview_cmd(&mut self, bang: bool, arg: &str) -> Res<()> {
        let mut using_vdir = false;
        let mut bang = bang;
        let fname = if arg.is_empty() || (arg.len() == 1 && arg.as_bytes()[0].is_ascii_digit()) {
            // ":mkview" or ":mkview 9": the file name is made with 'viewdir'.
            bang = true;
            using_vdir = true;
            self.view_file(arg.chars().next())?
        } else {
            arg.to_string()
        };

        // When using 'viewdir' the directory may have to be created.
        if using_vdir {
            let dir = self.global_opts.viewdir.clone();
            if let (false, Err(e)) = (Path::new(&dir).is_dir(), fs::create_dir(&dir)) {
                self.error(format!("E739: Cannot create directory {dir}: {}", os_strerror(&e)));
            }
        }

        // `open_exfile`
        let path = Path::new(&fname);
        if path.is_dir() {
            return Err(format!("E17: \"{fname}\" is a directory"));
        }
        if !bang && path.exists() {
            return Err(format!("E189: \"{fname}\" exists (add ! to override)"));
        }

        let mut out: Vec<u8> = Vec::new();
        out.extend_from_slice(b"let s:so_save = &g:so | let s:siso_save = &g:siso | setg so=0 siso=0 | setl so=-1 siso=-1\n");
        out.extend(self.put_view(!using_vdir)?);
        out.extend_from_slice(b"let &g:so = s:so_save | let &g:siso = s:siso_save\n");
        if self.global_opts.hlsearch {
            out.extend_from_slice(b"set hlsearch\n");
        }
        if self.no_hlsearch() {
            out.extend_from_slice(b"nohlsearch\n");
        }
        out.extend_from_slice(b"doautoall SessionLoadPost\n\" vim: set ft=vim :\n");

        let written = fs::write(path, out).is_ok();
        // `ex_mkrc` ends with `SessionWritePost`, also after a write that failed.
        let buf = self.buf.id;
        self.apply_autocmds(super::script::auevents::EVENT_SESSIONWRITEPOST, None, None, false, Some(buf));
        if !written {
            return Err(format!("E190: Cannot open \"{fname}\" for writing"));
        }
        Ok(())
    }

    /// `no_hlsearch`: `:nohlsearch` ran and no pattern was stored since (`save_re_pat`) nor 'hlsearch' set.
    fn no_hlsearch(&self) -> bool {
        self.noh_done
    }

    /// A search pattern is stored: `save_re_pat` turns the highlighting on again.
    pub(super) fn set_last_search(&mut self, s: Option<super::search::Search>) {
        self.last_search = s.clone();
        if let Some(mut s) = s {
            // `save_re_pat`: the timestamp, the magic and the smartcase state as the pattern was saved.
            s.timestamp = super::undo::now();
            s.magic = true;
            s.additional = Default::default();
            self.search_pat = Some(s);
        }
        self.last_sub_used = false;
        // `save_re_pat`.
        self.set_no_hlsearch(false);
    }

    /// `save_re_pat(RE_SUBST)`: the last substitute pattern, also the last used one (`last_idx` 1).
    pub(super) fn set_sub_search(&mut self, s: super::search::Search) {
        let mut p = s.clone();
        p.timestamp = super::undo::now();
        p.magic = true;
        p.additional = Default::default();
        self.last_search = Some(p.clone());
        self.sub_pat = Some(p);
        self.last_sub_used = true;
        self.set_no_hlsearch(false);
    }

    /// `do_autocmd_focusgained`: the terminal window got or lost the focus.
    pub fn focus(&mut self, gained: bool) {
        let buf = self.buf.id;
        let event = if gained { super::script::auevents::EVENT_FOCUSGAINED } else { super::script::auevents::EVENT_FOCUSLOST };
        self.apply_autocmds(event, None, None, false, Some(buf));
        // When activated: Check if any file was modified outside of Vim. Only do this when not done within the last two seconds as:
        // 1. Some filesystems have modification time granularity in seconds. Fat32 has a granularity of 2 seconds.
        // 2. We could get multiple notifications in a row.
        if gained && self.ts.focus_checked.is_none_or(|t| t.elapsed() > std::time::Duration::from_secs(2)) {
            self.check_timestamps(true);
            self.ts.focus_checked = Some(std::time::Instant::now());
        }
    }
}
