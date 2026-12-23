//! The timestamps of the files of the buffers (`fileio.c`: `check_timestamps`, `buf_check_timestamp`, `buf_reload`,
//! `buf_store_file_info`, `time_differs`; `bufwrite.c`: `check_mtime`; `ex_cmds2.c`: `ex_checktime`): a file changed outside the
//! editor is read again ('autoread') or reported (`W11`, `W12`, `W13`, `W16`, `E211`), `FileChangedShell` decides when it is there.

use std::fs::{self, Metadata};
use std::os::unix::fs::MetadataExt;
use std::path::Path;

use super::Editor;
use super::buffers::Buffer;
use super::script::{Value, auevents};

/// The file of a buffer as it was read or written.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct Stamp {
    /// `b_mtime`, `b_mtime_ns`: 0 when not known, -1 when the file went away (it is checked again to see if it comes back).
    pub mtime: i64,
    pub mtime_ns: i64,
    /// `b_mtime_read`, `b_mtime_read_ns`: the time of the file when it was read or written, for `check_mtime`.
    pub read: i64,
    pub read_ns: i64,
    /// `b_orig_size`, `b_orig_mode`.
    pub size: u64,
    pub mode: u32,
}

impl Stamp {
    /// `buf_store_file_info`.
    fn store(&mut self, md: &Metadata) {
        (self.mtime, self.mtime_ns, self.size, self.mode) =
            (md.mtime(), md.mtime_nsec(), md.len(), md.mode());
    }

    /// `ml_timestamp`, and the file read by `readfile`: the file as it is now, its time as the one read; all zero when it does not exist.
    pub(super) fn of_file(path: &Path) -> Self {
        let mut s = Self::default();
        if let Ok(md) = fs::metadata(path) {
            s.store(&md);
            (s.read, s.read_ns) = (s.mtime, s.mtime_ns);
        }
        s
    }
}

/// `time_differs`: on Linux a second either way is no change (a FAT file system rounds the time when it flushes the inode).
fn time_differs(md: &Metadata, mtime: i64, mtime_ns: i64) -> bool {
    if cfg!(target_os = "linux") {
        md.mtime_nsec() != mtime_ns || md.mtime() - mtime > 1 || mtime - md.mtime() > 1
    } else {
        md.mtime_nsec() != mtime_ns || md.mtime() != mtime
    }
}

/// The state of the checks.
#[derive(Default)]
pub(super) struct Checks {
    /// `need_check_timestamps`: a check is due when the main loop runs again (after a shell command, or one postponed).
    pub need: bool,
    /// `did_check_timestamps`: checked since the last key (a focus event does not check twice).
    pub did: bool,
    /// `already_warned` of `check_timestamps`: the next message of the same check is an error.
    already_warned: bool,
    /// `busy` of `buf_check_timestamp`: `FileChangedShell` runs.
    busy: bool,
    /// `allbuf_lock`: `FileChangedShell` runs, no buffer may change (`E811`).
    pub allbuf_lock: u32,
    /// `last_time` of `do_autocmd_focusgained`.
    pub focus_checked: Option<std::time::Instant>,
}

/// What `buf_check_timestamp` reads the buffer again with.
#[derive(Clone, Copy, PartialEq, Eq)]
enum Reload {
    None,
    /// `RELOAD_NORMAL`: the text only, 'fileformat' kept.
    Normal,
    /// `RELOAD_DETECT`: the file as when it is edited ("Load File and Options", `v:fcs_choice` "edit").
    Detect,
}

impl Buffer {
    /// `readfile` of the file of the buffer (not standard input, not `BufReadCmd`): its time is remembered, `W13` may come again.
    pub(super) fn read_stamp(&mut self) {
        self.stamp = self.path.as_deref().map(Stamp::of_file).unwrap_or_default();
        self.new_warned = false;
    }
}

impl Editor {
    /// `check_timestamps(focus)`: the files of the buffers in a window are checked; postponed while keys are replayed, a `:global`
    /// or autocommands run, or the buffer is locked. 2 when a message was given, 1 when a file changed.
    pub(super) fn check_timestamps(&mut self, focus: bool) -> i32 {
        // Avoid doing a check twice. The OK/Reload dialog can cause a focus event and we would keep on checking if the file is
        // steadily growing. Do check again after typing something.
        if focus && self.ts.did {
            self.ts.need = true;
            return 0;
        }
        if self.exec_normal > 0
            || self.replaying
            || !self.pending.is_empty()
            || self.scripts.global_busy
            || self.au.busy
            || self.buf.ro_locked > 0
            || self.ts.allbuf_lock > 0
        {
            // check later
            self.ts.need = true;
            return 0;
        }
        self.ts.did = true;
        self.ts.already_warned = false;
        let mut didit = 0;
        let mut ids = self.buffer_ids();
        let mut k = 0;
        while let Some(&id) = ids.get(k) {
            k += 1;
            // Only check buffers in a window.
            if self.buf_windows(id) == 0 {
                continue;
            }
            let n = self.buf_check_timestamp(id);
            didit = didit.max(n);
            if n > 0 && self.buffer(id).is_none() {
                // Autocommands have removed the buffer, start at the first one again.
                (ids, k) = (self.buffer_ids(), 0);
            }
        }
        self.ts.need = false;
        didit
    }

    /// `need_check_timestamps` where the main loop of Normal and Insert mode checks it (`normal_check_stuff_buffer`, `insert_check`).
    pub(super) fn may_check_timestamps(&mut self) {
        if self.exec_normal > 0 || self.replaying || !self.pending.is_empty() {
            return;
        }
        self.ts.did = false;
        if self.ts.need {
            self.check_timestamps(false);
        }
    }

    /// `b_nwindows` of buffer `id`: the windows of every tab page that show it.
    fn buf_windows(&self, id: usize) -> usize {
        usize::from(self.win.buf == id) + self.windows.iter().filter(|w| w.buf == id).count()
    }

    /// `buf_check_timestamp(buf)`: 1 when the file of buffer `id` changed, 2 when a message was given, 0 otherwise. Also checks
    /// whether the file of a new buffer appeared.
    pub(super) fn buf_check_timestamp(&mut self, id: usize) -> i32 {
        let saving = self.saving_buf(id);
        let Some(b) = self.buffer(id) else { return 0 };
        // If there is no file name, the buffer is not loaded, 'buftype' is set, we are in the middle of a save or being called
        // recursively: ignore this buffer.
        let Some(path) = b.path.clone() else { return 0 };
        if b.unloaded || !b.opts.buftype.is_empty() || saving || self.ts.busy {
            return 0;
        }
        let (orig_size, orig_mode) = (b.stamp.size, b.stamp.mode);
        let fname = b.path_name().unwrap_or_default();
        let (mut retval, mut mesg, mut mesg2, mut helpmesg, mut can_reload, mut reload) =
            (0, None::<&str>, "", false, false, Reload::None);
        let md = fs::metadata(&path).ok();
        let st = b.stamp;
        if !b.notedited
            && st.mtime != 0
            && md
                .as_ref()
                .is_none_or(|m| time_differs(m, st.mtime, st.mtime_ns) || m.mode() != st.mode)
        {
            let prev_mtime = st.mtime;
            retval = 1;
            // set b_mtime to stop further warnings (e.g., when executing FileChangedShell autocmd)
            let b = self.buffer_mut(id).expect("checked above");
            match &md {
                // Check the file again later to see if it re-appears.
                None => (b.stamp.mtime, b.stamp.size, b.stamp.mode) = (-1, 0, 0),
                Some(m) => b.stamp.store(m),
            }
            let (dirty, autoread) = (
                b.is_dirty(),
                b.opts.local_autoread.unwrap_or(self.global_opts.autoread),
            );
            if Path::new(&fname).is_dir() {
                // Don't do anything for a directory. Might contain the file explorer.
            } else if autoread && !dirty && md.is_some() {
                // If 'autoread' is set, the buffer has no changes and the file still exists, reload the buffer.
                reload = Reload::Normal;
            } else {
                let new_size = self.buffer(id).map_or(0, |b| b.stamp.size);
                let reason = if md.is_none() {
                    "deleted"
                } else if dirty {
                    "conflict"
                } else if orig_size != new_size || self.buf_contents_changed(id) {
                    "changed"
                } else if md.as_ref().is_some_and(|m| m.mode() != orig_mode) {
                    "mode"
                } else {
                    "time"
                };
                // Only give the warning if there are no FileChangedShell autocommands. Avoid being called recursively by setting "busy".
                self.ts.busy = true;
                self.set_vv("fcs_reason", reason);
                self.set_vv("fcs_choice", "");
                self.ts.allbuf_lock += 1;
                let mut n = self.apply_autocmds(
                    auevents::EVENT_FILECHANGEDSHELL,
                    Some(&fname),
                    Some(&fname),
                    false,
                    Some(id),
                );
                self.ts.allbuf_lock -= 1;
                self.ts.busy = false;
                if n {
                    if self.buffer(id).is_none() {
                        self.error("E246: FileChangedShell autocommand deleted buffer");
                    }
                    let s = self
                        .vim_vars
                        .borrow()
                        .get("fcs_choice")
                        .map(Value::echo)
                        .unwrap_or_default();
                    match s.as_str() {
                        "reload" if reason != "deleted" => reload = Reload::Normal,
                        "edit" => reload = Reload::Detect,
                        "ask" => n = false,
                        _ => return 2,
                    }
                }
                if !n {
                    if reason == "deleted" {
                        // Only give the message once.
                        if prev_mtime != -1 {
                            mesg = Some("E211: File \"%s\" no longer available");
                        }
                    } else {
                        helpmesg = true;
                        can_reload = true;
                        // Check if the file contents really changed to avoid giving a warning when only the timestamp was set (e.g.,
                        // checked out of CVS). Always warn when the buffer was changed.
                        match reason {
                            "conflict" => {
                                mesg = Some(
                                    "W12: Warning: File \"%s\" has changed and the buffer was changed in Vim as well",
                                );
                                mesg2 = "See \":help W12\" for more info.";
                            }
                            "changed" => {
                                mesg = Some(
                                    "W11: Warning: File \"%s\" has changed since editing started",
                                );
                                mesg2 = "See \":help W11\" for more info.";
                            }
                            "mode" => {
                                mesg = Some(
                                    "W16: Warning: Mode of file \"%s\" has changed since editing started",
                                );
                                mesg2 = "See \":help W16\" for more info.";
                            }
                            _ => {
                                // Only timestamp changed, store it to avoid a warning in check_mtime() later.
                                if let Some(b) = self.buffer_mut(id) {
                                    (b.stamp.read, b.stamp.read_ns) =
                                        (b.stamp.mtime, b.stamp.mtime_ns);
                                }
                            }
                        }
                    }
                }
            }
        } else if b.new_file && !b.new_warned && path.exists() {
            retval = 1;
            mesg = Some("W13: Warning: File \"%s\" has been created after editing started");
            if let Some(b) = self.buffer_mut(id) {
                b.new_warned = true;
            }
            can_reload = true;
        }
        if let Some(mesg) = mesg {
            let path = super::script::home_replace(&fname);
            if !helpmesg {
                mesg2 = "";
            }
            let mut tbuf = mesg.replacen("%s", &path, 1);
            // Set warningmsg here, before the unimportant and output-specific mesg2 has been appended.
            self.set_vv("warningmsg", &tbuf);
            if can_reload {
                if !mesg2.is_empty() {
                    tbuf = format!("{tbuf}\n{mesg2}");
                }
                match super::script::inputfuncs::do_dialog(
                    self,
                    &tbuf,
                    "&OK\n&Load File\nLoad File &and Options",
                    1,
                ) {
                    2 => reload = Reload::Normal,
                    3 => reload = Reload::Detect,
                    _ => {}
                }
            } else if matches!(
                self.mode,
                super::Mode::Command(_) | super::Mode::Search(_) | super::Mode::Expr(_)
            ) || self.ts.already_warned
            {
                if !mesg2.is_empty() {
                    tbuf = format!("{tbuf}; {mesg2}");
                }
                self.error(tbuf);
                retval = 2;
            } else {
                if !self.au.busy {
                    // `msg_puts_hl(tbuf, HLF_E)`: a message with the colors of an error, not an error.
                    self.capture_msg(&format!("{tbuf}{mesg2}"), false);
                    if self.scripts.msg_silent == 0 {
                        let keep = self.buf.opts.msg_history;
                        self.msgs.show(
                            super::messages::Level::Error,
                            format!("{tbuf}{mesg2}"),
                            keep,
                        );
                    }
                }
                self.ts.already_warned = true;
            }
        }
        if reload != Reload::None {
            // Reload the buffer.
            self.buf_reload(id, orig_mode, reload == Reload::Detect);
        }
        // Trigger FileChangedShell when the file was changed in any way.
        if self.buffer(id).is_some() && retval != 0 {
            let fname = self.buffer(id).and_then(Buffer::path_name).unwrap_or(fname);
            self.apply_autocmds(
                auevents::EVENT_FILECHANGEDSHELLPOST,
                Some(&fname),
                Some(&fname),
                false,
                Some(id),
            );
        }
        retval
    }

    pub(super) fn set_vv(&mut self, name: &str, value: &str) {
        self.vim_vars
            .borrow_mut()
            .insert(name.into(), Value::Str(value.into()));
    }

    /// `buf_contents_changed`: the file has other lines than the buffer (or cannot be read), as `readfile` with the 'fileformat' of the
    /// buffer reads it.
    fn buf_contents_changed(&self, id: usize) -> bool {
        let Some(b) = self.buffer(id) else {
            return true;
        };
        let Some(path) = &b.path else { return true };
        match super::read_doc(path) {
            Ok((doc, _, _)) => {
                doc.text().len() != b.doc.text().len()
                    || doc.text().to_string() != b.doc.text().to_string()
            }
            Err(_) => true,
        }
    }

    /// `buf_reload(buf, orig_mode, reload_options)`: the text of buffer `id` is read again from its file, with the buffer current
    /// (`aucmd_prepbuf`). Unless `reload_options`, only the text: 'fileformat' is kept (`prep_exarg`), the marks, the options and
    /// the diffs stay. A reload of a buffer of up to 'undoreload' lines can be undone.
    pub(super) fn buf_reload(&mut self, id: usize, orig_mode: u32, reload_options: bool) {
        if self.buffer(id).is_none() {
            return;
        }
        self.with_buffer(id, |e| e.buf_reload_cur(orig_mode, reload_options));
    }

    fn buf_reload_cur(&mut self, orig_mode: u32, reload_options: bool) {
        let Some(path) = self.buf.path.clone() else {
            return;
        };
        let old_ro = self.buf.opts.readonly;
        let keep_eol = (!reload_options).then(|| self.buf.doc.eol());
        let (old_line, old_col, old_top) = (self.win.line, self.win.col, self.win.top);
        let lc = self.line_count();
        // `'undoreload'`: save all the text, so that the reload can be undone. Sync first so that this is a separate undo-able action.
        let ur = self.buf.opts.undoreload;
        let keep_undo = ur < 0 || lc as i64 <= ur;
        // `readfile` with `BF_CHECK_RO`: 'readonly' is reset, and set again for a file this process may not write (before the save:
        // `u_savecommon(.., reload)` gives no `change_warning`).
        self.buf.opts.readonly = false;
        if keep_undo {
            self.u_sync(false);
            self.u_savecommon_lc(0, lc + 1, 0, lc);
        }
        let denied = fs::File::open(&path).is_err();
        // A `BufReadPre` autocommand sees the buffer empty and the file is read after it (`read_pre`): the text it gives is what was
        // read, the old text comes back to be replaced as one change.
        let pre_reads = !denied
            && self.buf.path_name().is_some_and(|f| {
                self.has_autocmd(
                    super::script::auevents::EVENT_BUFREADPRE,
                    &f,
                    Some(self.buf.id),
                )
            });
        let mut old_doc =
            pre_reads.then(|| std::mem::replace(&mut self.buf.doc, piece_tree::Document::new("")));
        // `READ_KEEP_UNDO`: the read keeps the undo tree.
        let undo = pre_reads
            .then(|| std::mem::replace(&mut self.buf.undo, super::undo::UndoTree::new(false)));
        if !denied {
            self.read_pre();
        }
        if let Some(u) = undo {
            self.buf.undo = u;
        }
        let read = if denied {
            Err(())
        } else if let Some(old) = old_doc.take() {
            let had = !self.buf.empty_at_open;
            Ok((
                std::mem::replace(&mut self.buf.doc, old),
                self.buf.opts.endofline,
                had,
            ))
        } else {
            super::read_doc(&path).map_err(|_| ())
        };
        let Ok((mut doc, endofline, had_bytes)) = read else {
            if !self.aborting() {
                let name = self.buf.path_name().unwrap_or_default();
                self.error(format!("E321: Could not reload \"{name}\""));
            }
            self.buf.opts.readonly |= old_ro;
            return;
        };
        if let Some(eol) = keep_eol {
            doc.set_eol(eol);
        }
        self.buf.read_stamp();
        self.buf.new_file = false;
        let file_ro = path.is_file() && super::script::sysfuncs::file_readonly(&path);
        self.buf.opts.endofline = endofline;
        if keep_undo {
            let (new, len) = (
                doc.text().slice(0..doc.text().len()).into_owned(),
                self.buf.doc.text().len(),
            );
            let old = self.buf.doc.text().clone();
            let marks = self.buf.marks.clone();
            self.edit(|d| {
                d.splice(0..len, &new);
                d.set_eol(doc.eol());
            });
            // The lines are taken out and read again (`ml_delete`, `ml_append`): no mark moves.
            self.buf.marks = marks;
            self.u_find_first_changed(&old);
            self.buf.undo.empty = doc.text().is_empty() && !had_bytes;
            // Mark all undo states as changed.
            self.buf.undo.unchanged();
        } else {
            let tick = self.buf.changedtick;
            self.buf.doc = doc;
            self.buf.undo = super::undo::UndoTree::new(self.buf.doc.text().is_empty());
            self.u_clearline();
            self.buf.changedtick = tick + 1;
        }
        // Mark the buffer as unmodified and free undo info.
        self.buf.set_modified(false);
        self.buf.save_file_ff();
        self.buf.empty_at_open = !had_bytes;
        self.buf.chunks |= had_bytes;
        self.buf.changedtick += 1;
        self.buf.read_ticks();
        if file_ro {
            self.buf.opts.readonly = true;
        }
        self.read_post();
        // Invalidate diff info if necessary.
        let id = self.buf.id;
        self.diff_invalidate(id);
        // Restore the topline and cursor position and check it (lines may have been removed).
        let lc = self.line_count();
        self.win.top = old_top.min(lc.saturating_sub(1));
        (self.win.line, self.win.col) = (old_line, old_col);
        // `check_cursor_lnum`: if there is a closed fold at the end of the file, put the cursor in its first line.
        if old_line >= lc
            && let Some((first, _)) = self.has_folding(lc as i64)
        {
            self.win.line = (first - 1) as usize;
        }
        self.clamp();
        self.update_topline();
        // Update folds unless they are defined manually.
        for w in self
            .windows
            .iter_mut()
            .chain([&mut self.win])
            .filter(|w| w.buf == id && !w.opts.fold.is_manual())
        {
            w.fold.invalid.set(true);
            w.view.wl.clear();
        }
        // If the mode didn't change and 'readonly' was set, keep the old value; the user probably used the ":view" command. But
        // don't reset it, might have had a read error.
        if orig_mode == self.buf.stamp.mode {
            self.buf.opts.readonly |= old_ro;
        }
        // Modelines must override settings done by autocommands.
        self.do_modelines();
    }

    /// `check_mtime` before a write over the file of buffer `id` (not with `!`): the file changed since it was read, the user is asked
    /// (`ask_yesno`). False: do not write.
    pub(super) fn check_mtime(&mut self, id: usize, path: &Path) -> bool {
        let Some(st) = self.buffer(id).map(|b| b.stamp) else {
            return true;
        };
        let Ok(md) = fs::metadata(path) else {
            return true;
        };
        if st.read != 0 && time_differs(&md, st.read, st.read_ns) {
            // Don't use emsg() here, don't want to flush the buffers.
            let silent = std::mem::take(&mut self.scripts.msg_silent);
            self.capture_msg(
                "WARNING: The file has been changed since reading it!!!",
                false,
            );
            let keep = self.buf.opts.msg_history;
            self.msgs.show(
                super::messages::Level::Error,
                "WARNING: The file has been changed since reading it!!!".into(),
                keep,
            );
            let answer =
                super::script::inputfuncs::ask_yesno(self, "Do you really want to write to it");
            self.scripts.msg_silent = silent;
            if answer == 'n' {
                return false;
            }
        }
        true
    }

    /// `ml_timestamp(buf)` after a write over the file of buffer `id`, or a new name (`setfname`).
    pub(super) fn ml_timestamp(&mut self, id: usize) {
        if let Some(b) = self.buffer_mut(id) {
            b.stamp = b.path.as_deref().map(Stamp::of_file).unwrap_or_default();
        }
        if self.swap_enabled {
            self.swap_timestamp(id);
        }
    }

    /// `:checktime [N]` (`ex_checktime`): every buffer in a window, or buffer `N`.
    pub(super) fn ex_checktime(&mut self, addr_count: u32, line2: i64) {
        if addr_count == 0 {
            // default is all buffers
            self.check_timestamps(false);
        } else if let Some(id) = usize::try_from(line2)
            .ok()
            .filter(|&n| self.buffer(n).is_some())
        {
            self.buf_check_timestamp(id);
        }
    }

    /// `allbuf_locked`: `FileChangedShell` runs (`E811`).
    pub(super) fn allbuf_locked(&mut self) -> bool {
        if self.ts.allbuf_lock > 0 {
            self.error("E811: Not allowed to change buffer information now");
            return true;
        }
        false
    }
}
