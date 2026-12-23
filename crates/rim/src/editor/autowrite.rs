//! 'autowrite', 'autowriteall', 'write', 'confirm' and `:confirm`: what happens to a changed buffer that a command would abandon
//! (`ex_cmds2.c`: `autowrite`, `autowrite_all`, `check_changed`, `can_abandon`, `dialog_changed`; `ex_cmds.c`: `not_writing`).

use super::Editor;

/// `CCGD_AW`: try 'autowrite' first.
pub(super) const CCGD_AW: u8 = 1;
/// `CCGD_MULTWIN`: check also when the buffer is in several windows.
pub(super) const CCGD_MULTWIN: u8 = 2;
/// `CCGD_FORCEIT`: `!` was used.
pub(super) const CCGD_FORCEIT: u8 = 4;
/// `CCGD_ALLBUF`: the dialog may write or discard every buffer.
pub(super) const CCGD_ALLBUF: u8 = 8;
/// `CCGD_EXCMD`: the message asks for `!`.
pub(super) const CCGD_EXCMD: u8 = 16;

/// `e_no_write_since_last_change`: the message of a command that has no `!`.
pub(super) const DIRTY_NOBANG: &str = "E37: No write since last change";

impl Editor {
    /// `p_confirm || (cmdmod.cmod_flags & CMOD_CONFIRM)`.
    pub(super) fn confirm_on(&self) -> bool {
        self.buf.opts.confirm || self.scripts.cmod_confirm
    }

    /// `p_aw || p_awa`, and `p_write`.
    fn aw_on(&self) -> bool {
        (self.buf.opts.autowrite || self.buf.opts.autowriteall) && self.buf.opts.write
    }

    /// `p_awa ? CCGD_AW : 0`.
    pub(super) fn ccgd_awa(&self) -> u8 {
        if self.buf.opts.autowriteall {
            CCGD_AW
        } else {
            0
        }
    }

    /// `bufIsChanged` of buffer `id`; false when it is gone.
    pub(super) fn buf_changed(&self, id: usize) -> bool {
        self.buffer(id)
            .is_some_and(super::buffers::Buffer::is_dirty)
    }

    /// `b_nwindows` of buffer `id`: the windows of every tab page that show it.
    pub(super) fn nwindows_of(&self, id: usize) -> usize {
        self.win_list_all_tabs_showing(id)
    }

    /// `buf_write_all`: buffer `id` is written whole, waiting for the write. False when it failed.
    fn buf_write_all(&mut self, id: usize, forceit: bool) -> bool {
        let before = self.buf.id;
        let ok = self.save_buffer_in(id, true, true, forceit);
        if self.buf.id != before {
            self.info("Warning: Entered other buffer unexpectedly (check autocommands)");
        }
        ok
    }

    /// `autowrite`: with 'autowrite' or 'autowriteall' (and 'write') buffer `id` is written, unless it is `nofile`, `nowrite`, has no
    /// name or is 'readonly' without `forceit`. True when it was written and is no longer changed.
    pub(super) fn autowrite(&mut self, id: usize, forceit: bool) -> bool {
        let Some(b) = self.buffer(id) else {
            return false;
        };
        if !self.aw_on()
            || b.opts.bt_dontwrite()
            || (!forceit && b.opts.readonly)
            || b.path.is_none()
        {
            return false;
        }
        let r = self.buf_write_all(id, forceit);
        // Writing may succeed but the buffer still be changed (an autocommand).
        r && !self.buf_changed(id)
    }

    /// `autowrite_all`: every changed buffer that is not 'readonly' and can be written is written (`:make`, `:!`, `:stop`...).
    pub(super) fn autowrite_all(&mut self) {
        if !self.aw_on() {
            return;
        }
        let mut ids: Vec<usize> = self.all_buffers().iter().map(|b| b.id).collect();
        ids.sort_unstable();
        for id in ids {
            let Some(b) = self.buffer(id) else { continue };
            if b.is_dirty() && !b.opts.readonly && !b.opts.bt_dontwrite() {
                self.buf_write_all(id, false);
            }
        }
    }

    /// `can_abandon`: buffer `id` may be left: it is hidden, not changed, in another window, written by 'autowrite', or `forceit`.
    pub(super) fn can_abandon(&mut self, id: usize, forceit: bool) -> bool {
        let Some(b) = self.buffer(id) else {
            return true;
        };
        self.buf_hide_of(b)
            || !b.is_dirty()
            || self.nwindows_of(id) > 1
            || self.autowrite(id, forceit)
            || forceit
    }

    /// `getfile` before it goes to another file: a changed buffer in no other window, not hidden, is written by 'autowrite'; 'confirm'
    /// (the option, not `:confirm`) asks; else `E37` with "add ! to override". False then.
    pub(super) fn getfile_abandon(&mut self, forceit: bool) -> bool {
        let id = self.buf.id;
        if forceit
            || self.nwindows_of(id) != 1
            || self.buf_hide()
            || !self.buf.is_dirty()
            || self.autowrite(id, forceit)
        {
            return true;
        }
        if self.buf.opts.confirm && self.buf.opts.write {
            self.dialog_changed(id, false);
        }
        if self.buf_changed(id) {
            self.error(super::ex::DIRTY);
            return false;
        }
        true
    }

    /// `do_ecmd`: the current buffer may not be abandoned when the same file is edited again (`other` false), or when it is in this
    /// window only and not hidden (`hide`: `ECMD_HIDE`); `check_changed` with 'autowriteall'. True when refused.
    pub(super) fn ecmd_check_changed(&mut self, other: bool, hide: bool, forceit: bool) -> bool {
        let id = self.buf.id;
        if other && (self.nwindows_of(id) != 1 || hide) {
            return false;
        }
        let flags = self.ccgd_awa()
            | if other { 0 } else { CCGD_MULTWIN }
            | if forceit { CCGD_FORCEIT } else { 0 }
            | if self.ecmd_no_eap { 0 } else { CCGD_EXCMD };
        self.check_changed(id, flags)
    }

    /// `check_changed(buf, flags)`: true when buffer `id` is changed and may not be abandoned (after 'autowrite' with `CCGD_AW`, and
    /// the dialog of 'confirm'); the message is `E37` (with "add ! to override" for `CCGD_EXCMD`).
    pub(super) fn check_changed(&mut self, id: usize, flags: u8) -> bool {
        let forceit = flags & CCGD_FORCEIT != 0;
        if forceit
            || !self.buf_changed(id)
            || (flags & CCGD_MULTWIN == 0 && self.nwindows_of(id) > 1)
        {
            return false;
        }
        if flags & CCGD_AW != 0 && self.autowrite(id, forceit) {
            return false;
        }
        if self.confirm_on() && self.buf.opts.write {
            let count = if flags & CCGD_ALLBUF != 0 {
                self.all_buffers()
                    .iter()
                    .filter(|b| b.is_dirty() && b.path.is_some())
                    .count()
            } else {
                0
            };
            if self.buffer(id).is_none() {
                return false;
            }
            self.dialog_changed(id, count > 1);
            return self.buf_changed(id);
        }
        self.error(if flags & CCGD_EXCMD != 0 {
            super::ex::DIRTY
        } else {
            DIRTY_NOBANG
        });
        true
    }

    /// `dialog_changed(buf, checkall)`: "Save changes to ...?" Yes writes it (an unnamed buffer as `Untitled`), No makes it unchanged,
    /// Save All writes every changed buffer that is not 'readonly', Discard All makes them all unchanged. Check 'write' first.
    pub(super) fn dialog_changed(&mut self, id: usize, checkall: bool) {
        let Some(b) = self.buffer(id) else { return };
        let msg = format!(
            "Save changes to \"{}\"?",
            b.path_name().unwrap_or_else(|| "Untitled".into())
        );
        let buttons = if checkall {
            "&Yes\n&No\nSave &All\n&Discard All\n&Cancel"
        } else {
            "&Yes\n&No\n&Cancel"
        };
        let ret = super::script::inputfuncs::do_dialog(self, &msg, buttons, 1);
        match (ret, checkall) {
            (1, _) => {
                let unnamed = self.buffer(id).is_some_and(|b| b.path.is_none());
                if unnamed && let Some(b) = self.buffer_mut(id) {
                    // `buf_set_name(buf->b_fnum, "Untitled")`.
                    (b.path, b.sfname) = (Some(super::fname("Untitled")), Some("Untitled".into()));
                }
                if self.check_overwrite_own(id, &mut false) && self.buf_write_all(id, false) {
                    return;
                }
                // Back to no name when the write failed or was cancelled.
                if unnamed && let Some(b) = self.buffer_mut(id) {
                    (b.path, b.sfname) = (None, None);
                }
            }
            (2, _) => self.unchanged_buf(id),
            (3, true) => {
                let mut ids: Vec<usize> = self.all_buffers().iter().map(|b| b.id).collect();
                ids.sort_unstable();
                for id in ids {
                    let Some(b) = self.buffer(id) else { continue };
                    if b.is_dirty()
                        && b.path.is_some()
                        && !b.opts.readonly
                        && self.check_overwrite_own(id, &mut false)
                    {
                        self.buf_write_all(id, false);
                    }
                }
            }
            (4, true) => {
                let ids: Vec<usize> = self.all_buffers().iter().map(|b| b.id).collect();
                for id in ids {
                    self.unchanged_buf(id);
                }
            }
            _ => {}
        }
    }

    /// `unchanged(buf, true, false)`: the buffer is no longer changed, its file format is the one it has now.
    pub(super) fn unchanged_buf(&mut self, id: usize) {
        let Some(b) = self.buffer_mut(id) else { return };
        if b.modified || b.ff_differs() {
            b.set_modified(false);
            b.modified_was_set = false;
            b.save_file_ff();
            b.changedtick += 1;
        }
    }

    /// `check_overwrite(eap, buf, fname, ffname, other)`: a file that exists is not written over without `!` (or `append`) when it
    /// is not the buffer's own (`other`), or the buffer was not edited from it or is new; 'confirm' asks ("Overwrite existing
    /// file"), a yes sets `forceit`. 'writeany' skips the check. True to go on.
    pub(super) fn check_overwrite(
        &mut self,
        id: usize,
        path: &std::path::Path,
        fname: &str,
        other: bool,
        forceit: &mut bool,
        append: bool,
    ) -> bool {
        // shortcut: no `BF_READERR` (a buffer whose file could not be read is not asked about before it is written over)
        let fresh = self
            .buffer(id)
            .is_some_and(|b| !b.opts.bt_nofilename() && (b.notedited || b.new_file));
        if !(other || fresh) || self.buf.opts.writeany || !path.exists() {
            return true;
        }
        if !*forceit && !append {
            if path.is_dir() {
                self.error(format!("E17: \"{}\" is a directory", path.display()));
                return false;
            }
            if self.confirm_on() {
                if super::script::inputfuncs::do_dialog(
                    self,
                    &format!("Overwrite existing file \"{fname}\"?"),
                    "&Yes\n&No",
                    2,
                ) != 1
                {
                    return false;
                }
                *forceit = true;
            } else {
                self.error("E13: File exists (add ! to override)");
                return false;
            }
        }
        // For ":w! filename" check that no swap file exists for "filename".
        if other && self.scripts.emsg_silent == 0 {
            let swapname = self.swap_name_for_write(fname);
            if std::path::Path::new(&swapname).exists() {
                if self.confirm_on() {
                    if super::script::inputfuncs::do_dialog(
                        self,
                        &format!("Swap file \"{swapname}\" exists, overwrite anyway?"),
                        "&Yes\n&No",
                        2,
                    ) != 1
                    {
                        return false;
                    }
                    *forceit = true;
                } else {
                    self.error(format!(
                        "E768: Swap file exists: {swapname} (:silent! overrides)"
                    ));
                    return false;
                }
            }
        }
        true
    }

    /// `check_overwrite` of a write of buffer `id` to its own file (`dialog_changed`, `:wall`).
    fn check_overwrite_own(&mut self, id: usize, forceit: &mut bool) -> bool {
        let Some(b) = self.buffer(id) else {
            return false;
        };
        let (Some(path), name) = (b.path.clone(), b.path_name().unwrap_or_default()) else {
            return true;
        };
        self.check_overwrite(id, &path, &name, false, forceit, false)
    }

    /// `not_writing`: 'write' is off, `E142`. True then.
    pub(super) fn not_writing(&mut self) -> bool {
        if self.buf.opts.write {
            return false;
        }
        self.error("E142: File not written: Writing is disabled by 'write' option");
        true
    }

    /// `check_readonly(&forceit, buf)`: a 'readonly' buffer, or one whose file may not be written, is not written without `!`;
    /// 'confirm' asks, a yes sets `forceit`. True when it may not be written.
    pub(super) fn check_readonly(&mut self, forceit: &mut bool, id: usize) -> bool {
        let Some(b) = self.buffer(id) else {
            return true;
        };
        let ro = b.opts.readonly;
        let perm = b
            .path
            .as_deref()
            .is_some_and(|p| std::fs::metadata(p).is_ok_and(|m| m.permissions().readonly()));
        if *forceit || !(ro || perm) {
            return false;
        }
        let name = b.path_name().unwrap_or_default();
        if self.confirm_on() && b.path.is_some() {
            let msg = if ro {
                format!("'readonly' option is set for \"{name}\".\nDo you wish to write anyway?")
            } else {
                format!(
                    "File permissions of \"{name}\" are read-only.\nIt may still be possible to write it.\nDo you wish to try?"
                )
            };
            if super::script::inputfuncs::do_dialog(self, &msg, "&Yes\n&No", 2) == 1 {
                // Set forceit, to force the writing of a readonly file
                *forceit = true;
                return false;
            }
            return true;
        }
        if ro {
            self.error("E45: 'readonly' option is set (add ! to override)");
        } else {
            self.error(format!("E505: \"{name}\" is read-only (add ! to override)"));
        }
        true
    }
}
