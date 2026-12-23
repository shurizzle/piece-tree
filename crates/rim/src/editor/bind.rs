//! 'scrollbind', 'cursorbind', 'scrollopt' and `:syncbind`: ports of `do_check_scrollbind`, `check_scrollbind` (`normal.c`),
//! `do_check_cursorbind` (`move.c`), `ex_syncbind` (`ex_docmd.c`), `did_set_scrollbind` (`option.c`), `get_vtopline`,
//! `plines_m_win_fill` (`plines.c`) and `RESET_BINDING` (`macros_defs.h`).

use super::Editor;

/// `w_scbind_pos` that is the top line of the window once it is worked out (`do_ecmd` after `update_topline`).
pub(super) const SCBIND_AT_TOP: i64 = i64::MIN;

/// The statics of `do_check_scrollbind` and `do_check_cursorbind`, and `did_syncbind`.
#[derive(Default)]
pub(super) struct BindState {
    /// `old_curwin`, `old_vtopline`, `old_buf`, `old_leftcol` of `do_check_scrollbind`.
    old_curwin: Option<usize>,
    old_vtopline: i64,
    old_buf: usize,
    old_leftcol: usize,
    /// `did_syncbind`: a `:syncbind` was just used, the next check only takes the positions.
    pub did_syncbind: bool,
    /// `prev_curwin`, `prev_curbuf`, `prev_changedtick`, `prev_cursor` of `do_check_cursorbind`.
    prev_curwin: Option<usize>,
    prev_curbuf: usize,
    prev_changedtick: u64,
    prev_cursor: (usize, usize, usize),
}

impl Editor {
    /// `plines_m_win_fill(wp, first, last)`: the lines `first` to `last` (from 1) and the filler lines above them, folds and wrapping
    /// not counted.
    pub(super) fn plines_m_win_fill(&self, first: i64, last: i64) -> i64 {
        let mut count = last - first + 1;
        if self.win_may_fill() {
            count += (first..=last)
                .map(|l| self.win_fill(l as isize) as i64)
                .sum::<i64>();
        }
        count.max(0)
    }

    /// `w_scbind_pos` of the current window, taken from its top line when the window got another buffer.
    fn scbind_pos(&mut self) -> i64 {
        if self.win.scbind_pos == SCBIND_AT_TOP {
            self.update_topline();
            self.win.scbind_pos = self.plines_m_win_fill(1, self.win.top as i64 + 1);
        }
        self.win.scbind_pos
    }

    /// `get_vtopline(curwin)`: the top line counted with the filler lines above it, less the ones scrolled off.
    pub(super) fn get_vtopline(&self) -> i64 {
        self.plines_m_win_fill(1, self.win.top as i64 + 1) - self.win.topfill
    }

    /// `RESET_BINDING(curwin)`: the current window no longer scrolls or moves with the others. Only the value for the buffer it shows
    /// (`w_onebuf_opt`): the global values come back with another buffer (`get_winopts`).
    pub(super) fn reset_binding(&mut self) {
        (self.win.opts.scrollbind, self.win.opts.cursorbind) = (false, false);
    }

    /// The end of `normal_cmd` (and each turn of `edit`): 'scrollbind' and 'cursorbind' windows follow the current one.
    pub(super) fn check_binds(&mut self) {
        if self.win.opts.scrollbind || self.win.opts.cursorbind {
            self.diff_sync();
        }
        if self.win.opts.scrollbind {
            // May need to update the first column.
            self.validate_cursor();
            self.do_check_scrollbind(true);
        }
        if self.win.opts.cursorbind {
            self.validate_cursor();
            self.do_check_cursorbind();
        }
    }

    /// `do_check_scrollbind(check)`: without `check` the position is taken before a command that scrolls; with it, the other
    /// 'scrollbind' windows follow what the current one scrolled since then.
    pub(super) fn do_check_scrollbind(&mut self, check: bool) {
        let vtopline = self.get_vtopline();
        if check && self.win.opts.scrollbind {
            if self.bind.did_syncbind {
                // A `:syncbind` was just used: no scroll, only the values are taken.
                self.bind.did_syncbind = false;
            } else if self.bind.old_curwin == Some(self.win.id) {
                // Not after an `:edit`.
                if (self.buf.id == self.bind.old_buf || self.win.opts.diff)
                    && (vtopline != self.bind.old_vtopline
                        || self.win.left != self.bind.old_leftcol)
                {
                    self.check_scrollbind(
                        vtopline - self.bind.old_vtopline,
                        self.win.left as i64 - self.bind.old_leftcol as i64,
                    );
                }
            } else if self.has_sbo("jump") {
                // Going to another window: the relative offset is made valid for it, the others jump when they must.
                let pos = self.scbind_pos();
                self.check_scrollbind(vtopline - pos, 0);
            }
            self.win.scbind_pos = vtopline;
        }
        let b = &mut self.bind;
        (b.old_curwin, b.old_vtopline, b.old_buf, b.old_leftcol) =
            (Some(self.win.id), vtopline, self.buf.id, self.win.left);
    }

    /// `VIsual_active = VIsual_select = false` while the other windows are visited.
    fn visual_off(&mut self) -> Option<(super::Mode, bool)> {
        if !matches!(self.mode, super::Mode::Visual(_)) {
            return None;
        }
        Some((
            std::mem::replace(&mut self.mode, super::Mode::Normal),
            std::mem::take(&mut self.select),
        ))
    }

    fn visual_back(&mut self, v: Option<(super::Mode, bool)>) {
        if let Some((mode, select)) = v {
            (self.mode, self.select) = (mode, select);
        }
    }

    fn has_sbo(&self, flag: &str) -> bool {
        self.buf.opts.scrollopt.split(',').any(|f| f == flag)
    }

    /// `check_scrollbind(vtopline_diff, leftcol_diff)`: the 'scrollbind' windows of the tab page scroll as many lines as the current one
    /// did (`ver` of 'scrollopt'), and to its first column (`hor`).
    pub(super) fn check_scrollbind(&mut self, vtopline_diff: i64, leftcol_diff: i64) {
        let from_diff = self.win.opts.diff;
        if from_diff {
            // (`diff_set_topline` and the filler lines read the diffs.)
            self.diff_valid_mut();
        }
        let want_ver = from_diff || (self.has_sbo("ver") && vtopline_diff != 0);
        let want_hor = self.has_sbo("hor") && (leftcol_diff != 0 || vtopline_diff != 0);
        let tgt_leftcol = self.win.left;
        let cur = self.win.id;
        // Visual mode is off while the others scroll (`VIsual_active`, `VIsual_select`).
        let visual = self.visual_off();
        for w in self.win_list() {
            if w == cur || !self.window_by_id(w).is_some_and(|x| x.opts.scrollbind) {
                continue;
            }
            self.with_window(w, |e| {
                if want_ver {
                    if from_diff && e.win.opts.diff {
                        e.diff_set_topline(cur, w);
                    } else {
                        e.win.scbind_pos = e.scbind_pos() + vtopline_diff;
                        let curr_vtopline = e.get_vtopline();
                        let max_vtopline = curr_vtopline
                            + e.win.topfill
                            + e.plines_m_win_fill(e.win.top as i64 + 2, e.nlines() as i64);
                        let new_vtopline = e.win.scbind_pos.min(max_vtopline).max(1);
                        let y = new_vtopline - curr_vtopline;
                        if y > 0 {
                            e.scrollup(y as isize, false);
                        } else {
                            e.scrolldown((-y) as usize, false);
                        }
                    }
                    e.cursor_correct();
                }
                if want_hor {
                    e.set_leftcol(tgt_leftcol);
                }
            });
        }
        self.visual_back(visual);
    }

    /// `do_check_cursorbind`: the 'cursorbind' windows of the tab page put their cursor on the line and column of the current one.
    pub(super) fn do_check_cursorbind(&mut self) {
        let pos = (self.win.line, self.win.col, self.win.coladd);
        // After a change the corresponding line in a diff may be different.
        let tick = self.buf.changedtick;
        if self.bind.prev_curwin == Some(self.win.id)
            && self.bind.prev_curbuf == self.buf.id
            && self.bind.prev_changedtick == tick
            && self.bind.prev_cursor == pos
        {
            return;
        }
        (
            self.bind.prev_curwin,
            self.bind.prev_curbuf,
            self.bind.prev_changedtick,
            self.bind.prev_cursor,
        ) = (Some(self.win.id), self.buf.id, tick, pos);
        let (line, old_curbuf) = (self.win.line, self.buf.id);
        let col = self.line_byte(line, self.win.col);
        let coladd = self.win.coladd;
        let (curswant, set_curswant) = (self.win.want_col, self.win.want_set);
        let cur = self.win.id;
        let visual = self.visual_off();
        for w in self.win_list() {
            if w == cur || !self.window_by_id(w).is_some_and(|x| x.opts.cursorbind) {
                continue;
            }
            self.with_window(w, |e| {
                e.win.line = if e.win.opts.diff {
                    (e.diff_get_corresponding_line(old_curbuf, line as i64 + 1) - 1).max(0) as usize
                } else {
                    line
                }
                .min(e.line_count() - 1);
                // `do_check_cursorbind`: the byte column and `coladd` of the source, then `check_cursor` with `restart_edit` set (the
                // cursor may be just past the end of the line) and `mb_adjust_cursor`.
                let line_bytes = e.buf.doc.text().line(e.win.line).len();
                let mut bcol = col.min(line_bytes);
                let oldcol = col;
                let oldcoladd = oldcol + coladd;
                let mut add = coladd;
                if line_bytes == 0 {
                    bcol = 0;
                } else if oldcol >= line_bytes {
                    bcol = line_bytes;
                }
                // `check_cursor_col` with 'virtualedit' "all": the visual column is kept on a shorter line.
                if e.ve_flags() == super::options::VE_ALL {
                    if oldcoladd > bcol {
                        add = oldcoladd - bcol;
                        if bcol + 1 < line_bytes {
                            let cluster = e.line_col(e.win.line, bcol);
                            let (a, end, _) = e.vcols_at((e.win.line, cluster));
                            add = add.min((end as isize - 1 - a as isize).max(0) as usize);
                        }
                    } else {
                        add = 0;
                    }
                }
                let cluster = e.line_col(e.win.line, bcol);
                e.win.col = cluster;
                // `mb_adjust_cursor`: a `coladd` of 1 on the right half of a wide char is 0.
                e.win.coladd = e.adjust_wide_coladd((e.win.line, cluster), add);
                (e.win.want_col, e.win.want_set) = (curswant, set_curswant);
                e.clear_valid(
                    super::topline::VALID_WROW
                        | super::topline::VALID_WCOL
                        | super::topline::VALID_VIRTCOL
                        | super::topline::VALID_CROW
                        | super::topline::VALID_CHEIGHT,
                );
                // Avoid a scroll here for the cursor position, 'scrollbind' is more important.
                if !e.win.opts.scrollbind {
                    e.validate_cursor();
                }
                // Only scroll when 'scrollbind' hasn't done this.
                if !e.win.opts.scrollbind {
                    e.update_topline();
                } else {
                    // A later view query must not scroll an already bound view.
                    e.set_topline_valid();
                }
            });
        }
        self.visual_back(visual);
    }

    /// `ex_syncbind`: every 'scrollbind' window of the tab page is put at the same relative top line.
    pub(super) fn ex_syncbind(&mut self) {
        let old_linenr = self.win.line;
        // `setpcmark`, then `checkpcmark`: the previous context mark comes back when the cursor did not move.
        let prev_pcmark = self.buf.marks.get(&'\'').copied();
        self.set_jump();
        // The highest top line all of them can have.
        let vtopline = if self.win.opts.scrollbind {
            let so = self.so_value() as i64;
            let mut v = self.get_vtopline();
            for w in self.win_list() {
                if self.window_by_id(w).is_some_and(|x| x.opts.scrollbind) {
                    let y = self.with_window(w, |e| e.plines_m_win_fill(1, e.nlines() as i64)) - so;
                    v = v.min(y);
                }
            }
            v.max(1)
        } else {
            1
        };
        // Set all scrollbind windows to the same topline.
        for w in self.win_list() {
            if self.window_by_id(w).is_some_and(|x| x.opts.scrollbind) {
                self.with_window(w, |e| {
                    let y = vtopline - e.get_vtopline();
                    if y > 0 {
                        e.scrollup(y as isize, true);
                    } else {
                        e.scrolldown((-y) as usize, true);
                    }
                    e.win.scbind_pos = vtopline;
                    e.cursor_correct();
                });
            }
        }
        if self.win.opts.scrollbind {
            self.bind.did_syncbind = true;
            if let Some(prev) = prev_pcmark
                && self
                    .buf
                    .marks
                    .get(&'\'')
                    .is_some_and(|m| self.mark_offset(*m) == self.offset())
            {
                self.buf.marks.insert('\'', prev);
            }
            if old_linenr != self.win.line {
                // The cursor moved: `Ctrl+O` goes back where it was.
                self.ins_typebuf(
                    &[super::mapping::MKey {
                        code: 0x0f,
                        mods: 0,
                    }],
                    super::mapping::Remap::None,
                );
            }
        }
    }

    /// `did_set_scrollbind`: setting 'scrollbind' takes the position as it is, so the end of the command does not jump.
    pub(super) fn did_set_scrollbind(&mut self) {
        if !self.win.opts.scrollbind {
            return;
        }
        self.do_check_scrollbind(false);
        self.win.scbind_pos = self.get_vtopline();
    }
}
