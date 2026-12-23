//! The part of `ex_diffupdate` that needs the editor (`diff_try_update`): the anchors of 'diffanchors' (`parse_diffanchors`), the
//! external `diff` command and 'diffexpr' (`diff_write`, `check_external_diff`, `diff_file`, `extract_hunk`, `eval_diff`).

use std::path::{Path, PathBuf};

use piece_tree::LineEnding;

use super::{
    Block, DB_COUNT, DIFF_ANCHOR, DIFF_IBLANK, DIFF_ICASE, DIFF_IWHITE, DIFF_IWHITEALL,
    DIFF_IWHITEEOL, E_INTERNAL, MAX_DIFF_ANCHORS, diff_file_internal, diff_read, xdiff,
};
use crate::editor::Editor;
use crate::editor::script::{AddrType, auevents};

/// `diffio_T` of the external diff: the three temp files (`din_fname`, `dout_fname`).
struct DiffFiles {
    orig: PathBuf,
    new: PathBuf,
    out: PathBuf,
}

/// `diffstyle_T`.
#[derive(Clone, Copy, PartialEq)]
enum DiffStyle {
    None,
    Ed,
    Unified,
}

impl Editor {
    /// Whether making the diffs needs more than reading the buffers: the anchors of 'diffanchors', the external `diff`, 'diffexpr'.
    /// A function that only reads leaves them out of date then, for the next `ex_diffupdate` of a command.
    pub(super) fn diff_update_needs_mut(&self, bufs: &[Option<usize>; DB_COUNT]) -> bool {
        !self.diff_internal()
            || (self.diffg.opts.flags & DIFF_ANCHOR != 0
                && bufs
                    .iter()
                    .flatten()
                    .any(|&b| !self.diffanchors_of(b).is_empty()))
    }

    /// 'diffanchors' of buffer `buf`: its own value, else the global one.
    fn diffanchors_of(&self, buf: usize) -> String {
        match self.buffer(buf) {
            Some(b) if !b.opts.local_diffanchors.is_empty() => b.opts.local_diffanchors.clone(),
            _ => self.global_opts.diffanchors.clone(),
        }
    }

    /// `diff_try_update(dio, idx_orig, eap)`: the blocks of the diffs of `bufs` against buffer `idx_orig`, cut at the anchors.
    pub(super) fn diff_try_update(
        &mut self,
        bufs: [Option<usize>; DB_COUNT],
        idx_orig: usize,
        force: bool,
    ) -> Vec<Block> {
        let internal = self.diff_internal();
        let files = if internal {
            None
        } else {
            // We need three temp file names.
            let name = || crate::editor::script::sysfuncs::vim_tempname().map(PathBuf::from);
            let (Some(orig), Some(new), Some(out)) = (name(), name(), name()) else {
                return Vec::new();
            };
            let files = DiffFiles { orig, new, out };
            // Check external diff is actually working.
            if !self.check_external_diff(&files) {
                return Vec::new();
            }
            Some(files)
        };
        // :diffupdate!
        if force {
            for idx_new in idx_orig..DB_COUNT {
                let buf = self.diff.get_mut().bufs[idx_new];
                if let Some(b) = buf.filter(|&b| self.buffer(b).is_some()) {
                    self.buf_check_timestamp(b);
                }
            }
        }
        // Parse and sort diff anchors if enabled
        let mut num_anchors = usize::MAX;
        let mut anchors = [[0i64; MAX_DIFF_ANCHORS]; DB_COUNT];
        if self.diffg.opts.flags & DIFF_ANCHOR != 0 {
            for (idx, b) in bufs.iter().enumerate() {
                let Some(b) = *b else { continue };
                match self.parse_diffanchors(b) {
                    Ok(mut v) => {
                        num_anchors = num_anchors.min(v.len());
                        v.sort_unstable();
                        anchors[idx][..v.len()].copy_from_slice(&v);
                    }
                    Err(()) => {
                        self.error("E1550: Failed to find all diff anchors");
                        num_anchors = 0;
                        anchors = [[0; MAX_DIFF_ANCHORS]; DB_COUNT];
                        break;
                    }
                }
            }
        }
        if num_anchors == usize::MAX {
            num_anchors = 0;
        }
        // Split the files into multiple sections by anchors. Each section starts from one anchor (inclusive) and ends at the next
        // anchor (exclusive). Diff each section separately before combining the results. If we don't have any anchors, we will have one
        // big section of the entire file.
        let range = |idx: usize, i: usize| {
            (
                if i == 0 { 1 } else { anchors[idx][i - 1] },
                if i == num_anchors {
                    -1
                } else {
                    anchors[idx][i] - 1
                },
            )
        };
        let mut blocks = Vec::new();
        for anchor_i in 0..=num_anchors {
            let mut section = Vec::new();
            // Write the first buffer to a tempfile or mmfile_t.
            let (start, end) = range(idx_orig, anchor_i);
            let Some(orig) = self.diff_write(
                bufs[idx_orig].expect("the first buffer"),
                start,
                end,
                files.as_ref().map(|f| &*f.orig),
            ) else {
                // Clean up in-progress diff blocks
                blocks.clear();
                break;
            };
            // Make a difference between the first buffer and every other.
            for idx_new in idx_orig + 1..DB_COUNT {
                let Some(b) = bufs[idx_new] else { continue };
                // skip buffer that isn't loaded
                if self.buffer(b).is_none_or(|b| b.unloaded) {
                    continue;
                }
                let (start, end) = range(idx_new, anchor_i);
                // Write the other buffer and diff with the first one.
                let Some(new) = self.diff_write(b, start, end, files.as_ref().map(|f| &*f.new))
                else {
                    continue;
                };
                let Some(hunks) = self.diff_file(files.as_ref(), &orig, &new) else {
                    continue;
                };
                // Read the diff output and add each entry to the diff list.
                diff_read(&mut section, &bufs, idx_orig, idx_new, &hunks);
                if let Some(f) = &files {
                    let _ = std::fs::remove_file(&f.new);
                    let _ = std::fs::remove_file(&f.out);
                }
            }
            if let Some(f) = &files {
                let _ = std::fs::remove_file(&f.orig);
            }
            if anchor_i != 0 {
                // Combine the new diff blocks with the existing ones
                for b in &mut section {
                    for (idx, a) in anchors.iter().enumerate() {
                        if a[anchor_i - 1] > 0 {
                            b.lnum[idx] += a[anchor_i - 1] - 1;
                        }
                    }
                }
            }
            blocks.extend(section);
        }
        blocks
    }

    /// `parse_diffanchors(false, buf, ..)`: the lines the addresses of 'diffanchors' stand for in buffer `buf`, looked for in its first
    /// diff window (`.` and `''` are of that window). Err after an error, given or not.
    fn parse_diffanchors(&mut self, buf: usize) -> Result<Vec<i64>, ()> {
        let dia = self.diffanchors_of(buf);
        // Find the first window tied to this buffer and ignore the rest. Will only matter for window-specific addresses like `.` or `''`.
        let bufwin = self.win_list().into_iter().find(|&w| {
            self.window_by_id(w)
                .is_some_and(|w| w.buf == buf && w.opts.diff)
        });
        let Some(bufwin) = bufwin else {
            if dia.is_empty() {
                return Ok(Vec::new());
            }
            // The buffer is hidden.
            self.error("E1562: Diff anchors cannot be used with hidden diff windows");
            return Err(());
        };
        let b = dia.as_bytes();
        let (mut p, mut lines) = (0, Vec::new());
        while lines.len() < MAX_DIFF_ANCHORS && p < b.len() {
            // don't allow empty values
            if b[p] == b',' {
                return Err(());
            }
            let r = self.with_window(bufwin, |e| {
                let cur = e.win.line as i64 + 1;
                e.get_address(&dia[p..], AddrType::Lines, false, true, cur, false)
            });
            let (lnum, end) = match r {
                Ok(r) => r,
                Err(m) => {
                    if !m.is_empty() {
                        self.error(m);
                    }
                    return Err(());
                }
            };
            p += end;
            if p < b.len() && b[p] != b',' {
                return Err(());
            }
            let lnum = lnum.unwrap_or(super::MAXLNUM);
            if lnum == super::MAXLNUM || lnum <= 0 || lnum > self.dcount(Some(buf)) + 1 {
                self.error("E16: Invalid range");
                return Err(());
            }
            lines.push(lnum);
            if p < b.len() {
                p += 1;
            }
        }
        if lines.len() == MAX_DIFF_ANCHORS && p < b.len() {
            self.error(format!(
                "E1549: Cannot have more than {MAX_DIFF_ANCHORS} diff anchors"
            ));
            return Err(());
        }
        Ok(lines)
    }

    /// `diff_write(buf, din, start, end)`: lines `start` to `end` (-1: the last) of buffer `buf`, in memory, or written to `path` with
    /// 'fileformat' "unix" (`buf_write` of a filter: `FilterWritePre`, `FilterWritePost`, no message). None when the write failed.
    fn diff_write(
        &mut self,
        buf: usize,
        start: i64,
        end: i64,
        path: Option<&Path>,
    ) -> Option<Vec<u8>> {
        let Some(path) = path else {
            return Some(self.diff_write_buffer(buf, start, end));
        };
        self.filter_write(buf, start, end, path, true)
            .then(Vec::new)
    }

    /// `buf_write(buf, fname, NULL, start, end, NULL, false, false, false, true)`: the lines of a filter, written to `path` with
    /// `FilterWritePre` and `FilterWritePost` and no message; `unix` writes them with 'fileformat' "unix" (`diff_write`).
    fn filter_write(&mut self, buf: usize, start: i64, end: i64, path: &Path, unix: bool) -> bool {
        let count = self.dcount(Some(buf));
        let end = if end < 0 { count } else { end };
        let name = path.to_string_lossy().into_owned();
        let event = |e: &mut Editor, ev: usize| {
            e.with_buffer(buf, |e| {
                e.apply_autocmds_exarg(
                    ev,
                    None,
                    Some(&name),
                    false,
                    Some(buf),
                    (String::new(), false),
                )
            });
        };
        // Always use 'fileformat' set to "unix" (it is the line ending of the document: the one the file was read with goes along, so
        // the buffer does not look modified meanwhile).
        let save_ff = if unix {
            self.buffer_mut(buf).map(|b| {
                let saved = (b.doc.eol(), b.start_eol);
                b.doc.set_eol(LineEnding::Lf);
                b.start_eol = LineEnding::Lf;
                saved
            })
        } else {
            None
        };
        event(self, auevents::EVENT_FILTERWRITEPRE);
        let Some(b) = self.buffer(buf) else {
            return false;
        };
        let eol = b.doc.eol();
        let text = b.doc.text();
        // The line range specifies a completely empty file.
        let empty = end < start || b.ml_empty();
        let mut part = text.clone();
        let final_eol = if empty {
            part = piece_tree::Text::default();
            true
        } else {
            let (a, z) = ((start - 1) as usize, (end - 1) as usize);
            part.delete(text.line_end(z)..text.len());
            part.delete(0..text.line_to_offset(a));
            // The last line of the buffer keeps its break on 'endofline' alone (`bufwrite.c`).
            let o = &b.opts;
            end < count || !((o.binary || !o.fixendofline) && !o.endofline)
        };
        let ok = crate::editor::ex::write_atomic(path, &part, eol, final_eol, empty).is_ok();
        event(self, auevents::EVENT_FILTERWRITEPOST);
        if let (Some((eol, start)), Some(b)) = (save_ff, self.buffer_mut(buf)) {
            b.doc.set_eol(eol);
            b.start_eol = start;
        }
        ok
    }

    /// `ex_diffpatch`: `:diffpatch {patchfile}`: a new version of the current buffer from it and a patch file, in a new window, both in
    /// diff mode. The buffer is written to a file, also for unmodified buffers (the file could have been produced by autocommands).
    pub(in crate::editor) fn ex_diffpatch(&mut self, arg: &str) -> Result<(), String> {
        let old_win = self.win.id;
        // We need two temp file names.
        let name = || crate::editor::script::sysfuncs::vim_tempname().map(PathBuf::from);
        let (Some(tmp_orig), Some(tmp_new)) = (name(), name()) else {
            return Ok(());
        };
        let r = self.diffpatch_files(arg, &tmp_orig, &tmp_new, old_win);
        let _ = std::fs::remove_file(&tmp_orig);
        let _ = std::fs::remove_file(&tmp_new);
        r
    }

    fn diffpatch_files(
        &mut self,
        arg: &str,
        tmp_orig: &Path,
        tmp_new: &Path,
        old_win: usize,
    ) -> Result<(), String> {
        // Write the current buffer to "tmp_orig".
        if !self.filter_write(self.buf.id, 1, -1, tmp_orig, false) {
            return Ok(());
        }
        // Get the absolute path of the patchfile, changing directory below.
        let fullname = crate::editor::script::evalvars::full_name(arg, false);
        let esc_name = self.shell_escape(&fullname, true, true);
        // Temporarily chdir to /tmp, to avoid patching files in the current directory when the patch file contains more than one
        // patch. Don't change directory if we can't return to the current.
        let dirbuf = std::env::current_dir()
            .ok()
            .filter(|d| std::env::set_current_dir(d).is_ok());
        if dirbuf.is_some() {
            let tempdir =
                crate::editor::script::sysfuncs::vim_gettempdir().unwrap_or_else(|| "/tmp".into());
            let _ = std::env::set_current_dir(tempdir);
            self.shorten_fnames();
        }
        let [orig, new] = [tmp_orig, tmp_new].map(|p| p.to_string_lossy().into_owned());
        if !self.buf.opts.patchexpr.is_empty() {
            // Use 'patchexpr' to generate the new file.
            self.eval_fname_expr(
                "patchexpr",
                &[
                    ("fname_in", &orig),
                    ("fname_diff", &fullname),
                    ("fname_out", &new),
                ],
            );
        } else {
            // Build the patch command and execute it. Ignore errors.
            let cmd = format!("patch -o {new} {orig} < {esc_name}");
            // Avoid ShellCmdPost stuff
            self.au.blocked += 1;
            let (status, out) = crate::editor::script::run_command(&self.shell_argv(&cmd), None);
            self.au.blocked -= 1;
            // `call_shell(.., kShellOptFilter, ..)`: the output is forwarded in a message of its own (`msg_start`, even when there is
            // none), then the status when it failed.
            let mut text = String::from_utf8_lossy(&out.unwrap_or_default()).into_owned();
            if status != 0 && self.scripts.emsg_silent == 0 {
                text.push_str(&format!("\nshell returned {status}"));
            }
            if text.is_empty() {
                // (the line `msg_start` begins, nothing on it)
                self.capture_msg("", false);
            } else {
                self.info(text);
            }
        }
        if let Some(d) = dirbuf {
            if std::env::set_current_dir(d).is_err() {
                self.error("E459: Cannot go back to previous directory");
            }
            self.shorten_fnames();
        }
        // Delete any .orig or .rej file created.
        for ext in [".orig", ".rej"] {
            let mut p = tmp_new.as_os_str().to_owned();
            p.push(ext);
            let _ = std::fs::remove_file(p);
        }
        // Only continue if the output file was created.
        if std::fs::metadata(tmp_new).map_or(0, |m| m.len()) == 0 {
            return Err("E816: Cannot read patch output".into());
        }
        let newname = self.buf.path_name().map(|n| format!("{n}.new"));
        // don't use a new tab page, each tab page has its own diffs
        self.scripts.cmod_tab = 0;
        let vertical = self.diffg.opts.flags & super::DIFF_VERTICAL != 0;
        if !self.split_window(vertical, 0) {
            return Ok(());
        }
        // Pretend it was a ":split fname" command
        let r = self.edit_file(&new, false, false);
        // check that split worked and editing tmp_new
        if self.win.id != old_win && self.window_by_id(old_win).is_some() {
            // Set 'diff', 'scrollbind' on and 'wrap' off.
            self.diff_win_options(self.win.id, true);
            self.diff_win_options(old_win, true);
            if let Some(newname) = newname {
                // do a ":file filename.new" on the patched buffer
                let l2 = self.win.line as i64 + 1;
                self.ex_file(false, 0, l2, &newname)?;
                // Do filetype detection with the new name.
                if self.au.augroup_find("filetypedetect") > 0 {
                    self.command(":doau filetypedetect BufRead");
                }
            }
        }
        r
    }

    /// `check_external_diff`: a quick test if "diff" really works (otherwise it looks like there are no differences), first with `-a`
    /// then without.
    fn check_external_diff(&mut self, files: &DiffFiles) -> bool {
        let mut io_error = false;
        let ok = loop {
            let mut ok = false;
            if std::fs::write(&files.orig, "line1\n").is_err() {
                io_error = true;
            } else {
                if std::fs::write(&files.new, "line2\n").is_err() {
                    io_error = true;
                } else {
                    self.diff_file_external(files);
                    match std::fs::read(&files.out) {
                        // For normal diff there must be a line that contains "1c1". For unified diff "@@ -1 +1 @@".
                        Ok(out) => {
                            ok = out
                                .split(|&c| c == b'\n')
                                .any(|l| l.starts_with(b"1c1") || l.starts_with(b"@@ -1 +1 @@"))
                        }
                        Err(_) => io_error = true,
                    }
                    let _ = std::fs::remove_file(&files.out);
                    let _ = std::fs::remove_file(&files.new);
                }
                let _ = std::fs::remove_file(&files.orig);
            }
            // When using 'diffexpr' break here.
            if !self.buf.opts.diffexpr.is_empty() {
                break ok;
            }
            // If we checked if "-a" works already, break here.
            if self.diffg.a_works.is_some() {
                break ok;
            }
            self.diffg.a_works = Some(ok);
            // If "-a" works break here, otherwise retry without "-a".
            if ok {
                break ok;
            }
        };
        if !ok {
            if io_error {
                self.error("E810: Cannot read or write temp files");
            }
            self.error("E97: Cannot create diffs");
            self.diffg.a_works = None;
        }
        ok
    }

    /// `diff_file(dio)` and `diff_read`'s reading of its output: the hunks of the diff of `orig` and `new` (in memory) or of the temp
    /// files. None when there is none to read (`diff_read` gives up before it copies the blocks it did not see).
    fn diff_file(
        &mut self,
        files: Option<&DiffFiles>,
        orig: &[u8],
        new: &[u8],
    ) -> Option<Vec<xdiff::Hunk>> {
        let Some(files) = files else {
            return match diff_file_internal(&self.diffg.opts, orig, new) {
                Ok(h) => Some(h),
                Err(()) => {
                    self.error(E_INTERNAL);
                    None
                }
            };
        };
        self.diff_file_external(files);
        let Ok(out) = std::fs::read(&files.out) else {
            self.error("E98: Cannot read diff output");
            return None;
        };
        Some(extract_hunks(&out))
    }

    /// `diff_file` with temp files: 'diffexpr' (`eval_diff`) or the `diff` command.
    fn diff_file_external(&mut self, files: &DiffFiles) {
        let [orig, new, out] =
            [&files.orig, &files.new, &files.out].map(|p| p.to_string_lossy().into_owned());
        if !self.buf.opts.diffexpr.is_empty() {
            // Use 'diffexpr' to generate the diff file.
            self.eval_diff(&orig, &new, &out);
            return;
        }
        // We don't want $DIFF_OPTIONS to get in the way.
        if std::env::var_os("DIFF_OPTIONS").is_some() {
            let _ = crate::editor::script::set_env("DIFF_OPTIONS", None);
        }
        // Build the diff command and execute it. Always use -a, binary differences are of no use. Ignore errors, diff returns non-zero
        // when differences have been found.
        let flags = self.diffg.opts.flags;
        let f = |flag: u32, s: &'static str| if flags & flag != 0 { s } else { "" };
        let mut cmd = format!(
            "diff {}{}{}{}{}{}{} {}",
            if self.diffg.a_works == Some(false) {
                ""
            } else {
                "-a "
            },
            f(DIFF_IWHITE, "-b "),
            f(DIFF_IWHITEALL, "-w "),
            f(DIFF_IWHITEEOL, "-Z "),
            f(DIFF_IBLANK, "-B "),
            f(DIFF_ICASE, "-i "),
            orig,
            new
        );
        let srr = self.global_opts.shellredir.clone();
        self.append_redir(&mut cmd, &srr, &out);
        // Avoid ShellCmdPost stuff
        self.au.blocked += 1;
        let _ = crate::editor::script::run_command(&self.shell_argv(&cmd), None);
        self.au.blocked -= 1;
    }

    /// `eval_diff(origfile, newfile, outfile)`: 'diffexpr' with `v:fname_in`, `v:fname_new` and `v:fname_out` set, in the script that set
    /// it; its value is not used.
    fn eval_diff(&mut self, orig: &str, new: &str, out: &str) {
        self.eval_fname_expr(
            "diffexpr",
            &[("fname_in", orig), ("fname_new", new), ("fname_out", out)],
        );
    }

    /// `eval_diff`, `eval_patch`: the global option `name` evaluated with the `v:` variables `vars` set to these names, in the script of
    /// the option (`get_option_sctx`); errors are given, the value is not used, and the variables are emptied after.
    pub(super) fn eval_fname_expr(&mut self, name: &str, vars: &[(&str, &str)]) {
        for (k, v) in vars {
            self.vim_vars
                .borrow_mut()
                .insert((*k).into(), crate::editor::script::Value::Str((*v).into()));
        }
        let sid = self
            .opt_last_set
            .get(&(name.to_string(), false))
            .map(|c| c.0);
        let saved = sid.map(|s| std::mem::replace(&mut self.scripts.cur, s));
        let expr = if name == "diffexpr" {
            self.buf.opts.diffexpr.clone()
        } else {
            self.buf.opts.patchexpr.clone()
        };
        // errors are ignored
        if let Err(m) = self.eval(&expr)
            && !m.is_empty()
        {
            self.error(m);
        }
        for (k, _) in vars {
            self.vim_vars
                .borrow_mut()
                .insert((*k).into(), crate::editor::script::Value::Str("".into()));
        }
        if let Some(s) = saved {
            self.scripts.cur = s;
        }
    }

    /// `nvim -d`: 'diff' is set in the first window before the init file, so that it can be checked for there.
    pub fn diff_mode_init(&mut self) {
        let id = self.win.id;
        self.diff_win_options(id, false);
    }

    /// `nvim -d` after the init file: `create_windows` and `edit_buffers` of `main.c` with a window for each file of the
    /// argument list (`window_count = GARGCOUNT`), side by side unless 'diffopt' has "horizontal" (`set_window_layout`), then
    /// `diff_win_options` in each window that edits its argument.
    pub fn diff_mode_windows(&mut self) {
        let names = self.global_arg_names();
        let vertical = self.diffg.opts.flags & super::DIFF_HORIZONTAL == 0;
        let count = if names.len() > 1 {
            // Don't change the windows if there was a command in the init file that already split some windows.
            if self.window_ids().len() == 1 {
                self.make_windows(names.len(), vertical)
            } else {
                self.window_ids().len()
            }
        } else {
            1
        };
        // `create_windows` rewinds to the first window.
        if let Some(&first) = self.window_ids().first() {
            self.win_enter(first);
        }
        // Don't execute Win/Buf Enter/Leave autocommands here
        self.au_no_enter += 1;
        self.au_no_leave += 1;
        let first_buf = self.buf.id;
        let mut arg_idx = 1;
        for _ in 1..count {
            let wins = self.window_ids();
            let Some(&next) = wins
                .iter()
                .position(|&w| w == self.win.id)
                .and_then(|k| wins.get(k + 1))
            else {
                break;
            };
            self.win_enter(next);
            // Only open the file if there is no file in this window yet (that can happen when the init file has ":sall").
            if self.buf.id == first_buf || self.buf.path.is_none() {
                self.win.arg_idx = arg_idx;
                if let Some(name) = names.get(arg_idx) {
                    // `do_ecmd(0, name, NULL, NULL, ECMD_LASTL, ECMD_HIDE, curwin)`
                    self.ecmd_hide = true;
                    let _ = self.edit_file_noj(name);
                    self.ecmd_hide = false;
                }
                if arg_idx + 1 == names.len() {
                    self.arg_had_last = true;
                }
                arg_idx += 1;
            }
        }
        self.au_no_enter -= 1;
        // make the first window the current window; avoid making a preview window the current window.
        let wins = self.window_ids();
        let first = wins
            .iter()
            .copied()
            .find(|&w| !self.window_by_id(w).is_some_and(|x| x.opts.previewwindow))
            .or(wins.first().copied());
        if let Some(w) = first {
            self.win_enter(w);
        }
        self.au_no_leave -= 1;
        if count > 1 {
            self.win_equal(self.win.id, false, 'b', &[]);
        }
        // set options in each window for "nvim -d".
        for w in self.window_ids() {
            if !self.window_by_id(w).is_some_and(|x| x.arg_idx_invalid) {
                self.diff_win_options(w, true);
            }
        }
    }

    /// `make_windows(count, vertical)`: `count` windows from the current one (as many as fit), each new one above or left of the
    /// current one; the number of windows made.
    fn make_windows(&mut self, count: usize, vertical: bool) -> usize {
        let o = &self.buf.opts;
        let maxcount = if vertical {
            // Each window needs at least 'winminwidth' lines and a separator column.
            (self.win.width + o.winminwidth).saturating_sub(o.winwidth) / (o.winminwidth + 1)
        } else {
            // Each window needs at least 'winminheight' lines and a statusline.
            let status = usize::from(o.laststatus >= 2);
            (self.win.rows + status + o.winminheight).saturating_sub(o.winheight)
                / (o.winminheight + 1)
        };
        let count = count.min(maxcount.max(2));
        // Don't execute autocommands while creating the windows.
        self.au.blocked += 1;
        let mut todo = count - 1;
        while todo > 0 {
            let size = if vertical {
                (self.win.width - (self.win.width.saturating_sub(todo)) / (todo + 1))
                    .saturating_sub(1)
            } else {
                let h = self.win.rows;
                (h - (h.saturating_sub(todo)) / (todo + 1)).saturating_sub(1)
            };
            if !self.split_window_flags(vertical, size, crate::editor::script::cmdline::WSP_ABOVE) {
                break;
            }
            todo -= 1;
        }
        self.au.blocked -= 1;
        count - todo
    }
}

/// `extract_hunk` over the output of the external diff: ed style (`{first}[,{last}]c{first}[,{last}]`...) or unified with no context
/// (`@@ -oldline,oldcount +newline,newcount @@`), found from the first line that is one of them.
fn extract_hunks(out: &[u8]) -> Vec<xdiff::Hunk> {
    let text = String::from_utf8_lossy(out);
    let mut lines = text.split_inclusive('\n');
    let mut style = DiffStyle::None;
    let mut hunks = Vec::new();
    while let Some(mut line) = lines.next() {
        if style == DiffStyle::None {
            // Determine diff style.
            if line.as_bytes().first().is_some_and(u8::is_ascii_digit) {
                style = DiffStyle::Ed;
            } else if line.starts_with("@@ ") {
                style = DiffStyle::Unified;
            } else if line.starts_with("--- ") {
                let (Some(a), Some(b)) = (lines.next(), lines.next()) else {
                    continue;
                };
                if !(a.starts_with("+++ ") && b.starts_with("@@ ")) {
                    continue;
                }
                style = DiffStyle::Unified;
                line = b;
            } else {
                // Format not recognized yet, skip over this line. Cygwin diff may put a warning at the start of the file.
                continue;
            }
        }
        let hunk = if style == DiffStyle::Ed {
            // not the start of a diff block
            if !line.as_bytes().first().is_some_and(u8::is_ascii_digit) {
                continue;
            }
            parse_diff_ed(line)
        } else {
            if !line.starts_with("@@ ") {
                continue;
            }
            parse_diff_unified(line)
        };
        if let Some(h) = hunk {
            hunks.push(h);
        }
    }
    hunks
}

/// `getdigits_int(&p, true, 0)`: the number at `*p` (0 when there is none or it does not fit in an int).
fn getdigits(s: &[u8], p: &mut usize) -> i64 {
    let st = *p;
    while s.get(*p).is_some_and(u8::is_ascii_digit) {
        *p += 1;
    }
    std::str::from_utf8(&s[st..*p])
        .ok()
        .and_then(|d| d.parse::<i32>().ok())
        .map_or(0, i64::from)
}

/// `parse_diff_ed`: a change `{first}[,{last}]c{first}[,{last}]`, an append `{first}a{first}[,{last}]` or a delete
/// `{first}[,{last}]d{first}`.
fn parse_diff_ed(line: &str) -> Option<xdiff::Hunk> {
    let s = line.as_bytes();
    let mut p = 0;
    let f1 = getdigits(s, &mut p);
    let l1 = if s.get(p) == Some(&b',') {
        p += 1;
        getdigits(s, &mut p)
    } else {
        f1
    };
    let difftype = *s.get(p).filter(|c| matches!(c, b'a' | b'c' | b'd'))?;
    p += 1;
    let f2 = getdigits(s, &mut p);
    let l2 = if s.get(p) == Some(&b',') {
        p += 1;
        getdigits(s, &mut p)
    } else {
        f2
    };
    if l1 < f1 || l2 < f2 {
        return None;
    }
    let (lnum_orig, count_orig) = if difftype == b'a' {
        (f1 + 1, 0)
    } else {
        (f1, l1 - f1 + 1)
    };
    let (lnum_new, count_new) = if difftype == b'd' {
        (f2 + 1, 0)
    } else {
        (f2, l2 - f2 + 1)
    };
    Some(hunk(lnum_orig, count_orig, lnum_new, count_new))
}

/// `parse_diff_unified`: `@@ -oldline,oldcount +newline,newcount @@` of a unified diff with zero(!) context lines.
fn parse_diff_unified(line: &str) -> Option<xdiff::Hunk> {
    let s = line.as_bytes();
    if !s.starts_with(b"@@ -") {
        return None;
    }
    let mut p = 4;
    let mut oldline = getdigits(s, &mut p);
    let oldcount = if s.get(p) == Some(&b',') {
        p += 1;
        getdigits(s, &mut p)
    } else {
        1
    };
    if !s[p..].starts_with(b" +") {
        // invalid diff format
        return None;
    }
    p += 2;
    let mut newline = getdigits(s, &mut p);
    let newcount = if s.get(p) == Some(&b',') {
        p += 1;
        getdigits(s, &mut p)
    } else {
        1
    };
    if oldcount == 0 {
        oldline += 1;
    }
    if newcount == 0 {
        newline += 1;
    }
    if newline == 0 {
        newline = 1;
    }
    Some(hunk(oldline, oldcount, newline, newcount))
}

/// `diffhunk_T` as the internal diff gives it (`xdiff_out`, lines from 1).
fn hunk(lnum_orig: i64, count_orig: i64, lnum_new: i64, count_new: i64) -> xdiff::Hunk {
    let u = |n: i64| n.max(0) as usize;
    xdiff::Hunk {
        start_a: u(lnum_orig),
        count_a: u(count_orig),
        start_b: u(lnum_new),
        count_b: u(count_new),
    }
}

#[cfg(test)]
mod tests {
    use super::{extract_hunks, hunk};

    #[test]
    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    fn ed_and_unified_output_give_the_hunks_of_the_internal_diff() {
        let h = |v: &[(i64, i64, i64, i64)]| {
            v.iter()
                .map(|&(a, b, c, d)| hunk(a, b, c, d))
                .collect::<Vec<_>>()
        };
        assert_eq!(
            extract_hunks(b"warning\n2c2\n< a\n---\n> b\n4a5,6\n> x\n> y\n7,8d8\n< p\n< q\n"),
            h(&[(2, 1, 2, 1), (5, 0, 5, 2), (7, 2, 9, 0)])
        );
        assert_eq!(extract_hunks(b"--- a\t1\n+++ b\t2\n@@ -2 +2 @@\n-a\n+b\n@@ -4,0 +5,2 @@\n+x\n+y\n@@ -7,2 +8,0 @@\n"), h(&[(2, 1, 2, 1), (5, 0, 5, 2), (7, 2, 9, 0)]));
        assert_eq!(extract_hunks(b"@@ -0,0 +0,1 @@\n+x\n"), h(&[(1, 0, 1, 1)]));
    }
}
