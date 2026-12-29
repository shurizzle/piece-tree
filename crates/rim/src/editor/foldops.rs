//! The editor side of the folds (`fold.c`): the commands and the questions the rest of the editor asks.
//!
//! Line numbers are Neovim's (from 1) and `i64`; the cursor of the window is `win.line` (from 0).

use super::{
    Editor,
    fold::{DONE_ACTION, DONE_FOLD, DONE_NOTHING, FoldEnv, FoldInfo, MAXLNUM, fold_find},
    highlight::Style,
    layout::Rows,
    script::{List, Value},
};

/// What `get_foldtext` gives: the text, or (a 'foldtext' that returned a List) the chunks `(text, style)`
/// with an empty text.
pub(super) struct FoldText {
    pub text: String,
    pub chunks: Vec<(String, Style)>,
}

impl FoldText {
    /// The text of the fold as `foldtextresult()` returns it: the chunks are joined.
    pub fn joined(&self) -> String {
        self.chunks
            .iter()
            .fold(self.text.clone(), |t, (c, _)| t + c)
    }
}

/// One character of `transstr()`: a NL is a NUL in Vimscript strings (`^@`), the rest is `transchar`.
fn transstr_char(c: char) -> String {
    if c == '\n' {
        "^@".into()
    } else {
        super::graphemes::transchar(c).unwrap_or_else(|| c.to_string())
    }
}

/// `e_nofold`.
pub(super) const E_NOFOLD: &str = "E490: No fold found";

impl Editor {
    /// The text width follows the fold column when its width changes with the folds (`'foldcolumn'` `auto`): `win_col_off` is worked out
    /// when it is used in Neovim.
    pub(super) fn fdc_sync(&mut self) {
        let now = self.lead_cols();
        if now != self.win.fdc_seen {
            if self.screen_drawn && self.win.text_w != usize::MAX {
                self.win.text_w = (self.win.text_w + self.win.fdc_seen)
                    .saturating_sub(now)
                    .max(1);
            }
            self.win.fdc_seen = now;
            self.changed_window_setting();
        }
    }

    /// `(fdo_flags & flag) && KeyTyped`: the cursor line is opened (`foldOpenCursor`) when a command that the 'foldopen' flag names was typed.
    pub(super) fn fdo_open(&mut self, flag: &str) {
        if self.key_typed && self.global_opts.foldopen.split(',').any(|f| f == flag) {
            self.fold_open_cursor();
        }
    }

    /// The 'foldopen' checks at the end of the motions of `normal.c` (`nv_right`, `nv_left`, `nv_dollar`, `nv_csearch`, `nv_wordcmd`,
    /// `nv_bck_word`, `nv_beginline`, `nv_brace`, `nv_findpar`, `nv_percent`, `normal_search`, `nv_gomark`, `nv_goto`), with no operator.
    pub(super) fn fdo_motion(&mut self, key: char, from: (usize, usize)) {
        // (A motion that failed is `clearopbeep`: it has no `foldOpenCursor`.)
        if !self.key_typed || self.flush_typeahead || self.has_no_folds_at_all() {
            return;
        }
        let now = (self.win.line, self.win.col);
        let flag = match key {
            // `n != cap->count1`: the cursor moved at least once.
            'h' | 'l' | ' ' | '\x08' if now != from => "hor",
            '$' | 'f' | 'F' | 't' | 'T' | ';' | ',' | '0' | '^' | 'w' | 'W' | 'e' | 'E' | 'b'
            | 'B' => "hor",
            '(' | ')' | '{' | '}' => "block",
            '%' if now.0 != from.0 => "percent",
            'n' | 'N' | '*' | '#' => "search",
            '\'' if now.0 != from.0 => "mark",
            '`' if now != from => "mark",
            'G' | 'g' => "jump",
            _ => return,
        };
        self.fdo_open(flag);
    }

    fn has_no_folds_at_all(&self) -> bool {
        !self.has_any_folding()
    }

    /// `plines_win_nofold`: the rows of line `lnum` with no regard to folds or `'wrap'`.
    /// `foldtext_cleanup`: removes 'foldmarker' and 'commentstring' from `str`.
    pub(super) fn foldtext_cleanup(&self, text: &str) -> String {
        let white = |c: char| c == ' ' || c == '\t';
        // Ignore leading and trailing white space in 'commentstring'.
        let cms = self
            .buf
            .opts
            .commentstring
            .trim_start_matches(white)
            .trim_end_matches(white)
            .to_string();
        // Locate "%s" in 'commentstring': use the part before and after it.
        let (cms_start, cms_end) = match cms.find("%s") {
            Some(i) => (
                cms[..i].trim_end_matches(white).to_string(),
                Some(cms[i + 2..].trim_start_matches(white).to_string()),
            ),
            None => (cms.clone(), None),
        };
        let marker = &self.win.opts.fold.marker;
        let (fmr_start, fmr_end) = marker.split_once(',').unwrap_or((marker.as_str(), ""));
        let (mut did1, mut did2) = (false, false);
        let mut out = String::new();
        let mut s = text;
        while !s.is_empty() {
            let mut len = 0;
            if !fmr_start.is_empty() && s.starts_with(fmr_start) {
                len = fmr_start.len();
            } else if !fmr_end.is_empty() && s.starts_with(fmr_end) {
                len = fmr_end.len();
            }
            if len > 0 {
                if s.as_bytes().get(len).is_some_and(u8::is_ascii_digit) {
                    len += 1;
                }
                // May remove the 'commentstring' start: useful when it is a double quote and one was removed already.
                let before = out.trim_end_matches(white).len();
                if out[..before].ends_with(&cms_start) {
                    out.truncate(before - cms_start.len());
                }
            } else if let Some(end) = &cms_end {
                if !did1 && !cms_start.is_empty() && s.starts_with(&cms_start) {
                    len = cms_start.len();
                    did1 = true;
                } else if !did2 && !end.is_empty() && s.starts_with(end.as_str()) {
                    len = end.len();
                    did2 = true;
                }
            }
            if len != 0 {
                s = s[len..].trim_start_matches(white);
            } else {
                let c = s.chars().next().unwrap_or(' ');
                out.push(c);
                s = &s[c.len_utf8()..];
            }
        }
        out
    }

    /// `get_foldtext`: the text of the closed fold `lnum..=lnume` of the current window.
    pub(super) fn get_foldtext(&mut self, lnum: i64, lnume: i64, level: i64) -> FoldText {
        let mut text: Option<String> = None;
        let mut chunks = Vec::new();
        let fdt = self.win.opts.fold.text.clone();
        if !fdt.is_empty() {
            if self.fdt_last != Some((self.win.id, lnum))
                && (self
                    .fdt_last
                    .is_none_or(|(w, l)| w != self.win.id || l > lnum))
            {
                // Window changed (or the lines went back up): evaluate 'foldtext' once again.
                self.fdt_error = false;
            }
            let level = level.min(20);
            {
                let mut v = self.vim_vars.borrow_mut();
                v.insert("foldstart".into(), Value::Int(lnum));
                v.insert("foldend".into(), Value::Int(lnume));
                v.insert(
                    "folddashes".into(),
                    Value::Str("-".repeat(level as usize).into()),
                );
                v.insert("foldlevel".into(), Value::Int(level));
            }
            if !self.fdt_error {
                // `emsg_off++`: errors are not shown (and not thrown) unless 'debug' asks for them.
                self.scripts.emsg_off += 1;
                text = match self.eval0(&fdt).0 {
                    Ok(Value::Str(s)) => Some(s.to_string()),
                    // A List of [text, highlight] chunks (virtual text, `parse_virt_text`): an invalid one is an error.
                    Ok(Value::List(l)) => self.parse_virt_text(&l).map(|c| {
                        chunks = c;
                        String::new()
                    }),
                    Ok(v) => Some(self.tv_str(&v)),
                    Err(m) => {
                        self.error(m);
                        None
                    }
                };
                self.scripts.emsg_off -= 1;
                if text.is_none() {
                    self.fdt_error = true;
                }
            }
            self.fdt_last = Some((self.win.id, lnum));
            self.vim_vars
                .borrow_mut()
                .insert("folddashes".into(), Value::Str("".into()));
            // Replace unprintable characters, a TAB with a space.
            text = text.map(|t| {
                t.chars()
                    .map(|c| {
                        if c == '\t' {
                            " ".to_string()
                        } else {
                            transstr_char(c)
                        }
                    })
                    .collect()
            });
        }
        let text = text.unwrap_or_else(|| {
            let count = lnume - lnum + 1;
            if count == 1 {
                format!("+--{count:>3} line folded")
            } else {
                format!("+--{count:>3} lines folded ")
            }
        });
        FoldText { text, chunks }
    }

    /// `parse_virt_text`: the chunks `[text]` or `[text, group]` (`group` a name or a List of names,
    /// the styles of a List combine in order); `None` for anything else. The text goes through
    /// `transstr(.., false)`: unprintable characters are shown, a Tab stays.
    fn parse_virt_text(&mut self, list: &List) -> Option<Vec<(String, Style)>> {
        let env = self.buf.opts.env();
        // `object_to_hl_id`: a name (made when it is new, a bad one is 0) or the number of a group (out of range is 0).
        let mut group = |v: &Value| -> Option<Option<Style>> {
            let name = match v {
                Value::Str(n) if n.is_empty() => return Some(None),
                Value::Str(n) => {
                    let id = self.hl_groups.check_group(n);
                    self.hl_groups.group_name(id as i64).map(str::to_string)
                }
                Value::Int(id) => self.hl_groups.group_name(*id).map(str::to_string),
                _ => return None,
            };
            Some(name.and_then(|n| self.hl_groups.style(&n, env)))
        };
        let mut out = Vec::new();
        for item in list.borrow().items.iter() {
            let Value::List(c) = &item.tv else {
                return None;
            };
            let c = c.borrow();
            let (Some(Value::Str(t)), true) = (
                c.items.first().map(|i| &i.tv),
                (1..=2).contains(&c.items.len()),
            ) else {
                return None;
            };
            let mut style = Style::default();
            match c.items.get(1).map(|i| &i.tv) {
                Some(Value::List(g)) => {
                    for i in g.borrow().items.iter() {
                        style = style.combine(group(&i.tv)?.unwrap_or_default());
                    }
                }
                Some(g) => style = group(g)?.unwrap_or_default(),
                None => {}
            }
            let text: String = t.chars().map(transstr_char).collect();
            out.push((text, style));
        }
        Some(out)
    }

    pub(super) fn plines_nofold(&self, lnum: i64) -> i64 {
        // `ml_get_buf` of a line that is not there: `E315`, and `???` is the text (one row).
        if lnum < 1 || lnum > self.line_count() as i64 {
            self.fold_bad_lnum.borrow_mut().push(lnum);
            return 1;
        }
        // `width <= 0`: bigger than the number of screen lines.
        if self.no_text_room() {
            return 32000;
        }
        let line = self.buf.doc.text().line(lnum as usize - 1);
        Rows::new(self.wrap_w_any(), self.buf.opts.tabs()).height_to(&line, usize::MAX) as i64
    }

    fn fold_env<R>(&self, f: impl FnOnce(&FoldEnv) -> R) -> R {
        let plines = |l: i64| self.plines_nofold(l);
        let o = &self.win.opts.fold;
        f(&FoldEnv {
            fdl: o.level,
            fml: o.minlines,
            nlines: self.line_count() as i64,
            plines: &plines,
        })
    }

    /// `hasAnyFolding`: there may be folded lines in the window.
    pub(super) fn has_any_folding(&self) -> bool {
        let o = &self.win.opts.fold;
        o.enable && (!o.is_manual() || !self.win.fold.folds.is_empty())
    }

    /// `hasFolding(curwin, lnum, &first, &last)`: the first and last line of the closed fold that holds `lnum`.
    pub(in crate::editor) fn has_folding(&self, lnum: i64) -> Option<(i64, i64)> {
        self.fold_check_read();
        if !self.has_any_folding() {
            return None;
        }
        self.fold_env(|env| self.win.fold.has_folding(env, lnum).0)
    }

    /// `has_folding` and `fold_info` of `lnum` in one descent.
    pub(super) fn fold_and_info(&self, lnum: i64) -> (Option<(i64, i64)>, FoldInfo) {
        self.fold_check_read();
        if !self.has_any_folding() {
            return (None, FoldInfo::default());
        }
        self.fold_env(|env| self.win.fold.has_folding(env, lnum))
    }

    /// `fold_info(curwin, lnum)`.
    pub(super) fn fold_info(&self, lnum: i64) -> FoldInfo {
        self.fold_check_read();
        if !self.has_any_folding() {
            return FoldInfo::default();
        }
        self.fold_env(|env| self.win.fold.has_folding(env, lnum).1)
    }

    /// `foldLevel`: the fold level at `lnum` of the current window.
    pub(super) fn fold_level(&self, lnum: i64) -> i64 {
        // While the folds are updated the lines between `invalid_top` and `invalid_bot` have an undefined level (`foldLevel`).
        let f = &self.win.fold;
        if f.invalid_top == 0 {
            self.fold_check_read();
        } else {
            if lnum == f.prev_lnum && f.prev_lnum_lvl >= 0 {
                return f.prev_lnum_lvl;
            }
            if lnum >= f.invalid_top && lnum <= f.invalid_bot {
                return -1;
            }
        }
        if !self.has_any_folding() {
            0
        } else {
            f.level_at(lnum)
        }
    }

    /// `lineFolded`.
    pub(super) fn line_folded(&self, lnum: i64) -> bool {
        self.fold_info(lnum).lines != 0
    }

    /// `plines_win_full(curwin, lnum, &next, &folded, ..)` without filler lines: the rows of the line (a closed fold is one row), the
    /// last line of the fold, and whether it is folded. `limit` is `limit_winheight`.
    pub(super) fn plines_full(&self, lnum: i64, limit: bool) -> (i64, i64, bool) {
        match self.has_folding(lnum) {
            // (A concealed line takes no rows, a fold neither when its first line is concealed.)
            Some((first, last)) => (
                i64::from(!self.decor_conceal_line(first as usize - 1, false)),
                last,
                true,
            ),
            None => {
                let n = if self.decor_conceal_line(lnum as usize - 1, false) {
                    0
                } else if self.win.opts.wrap {
                    self.height_to(
                        lnum as usize - 1,
                        if limit { self.win.rows } else { usize::MAX },
                    ) as i64
                } else {
                    1
                } + self.fill_rows(lnum as isize) as i64;
                (n, lnum, false)
            }
        }
    }

    /// `foldManualAllowed`.
    pub(super) fn fold_manual_allowed(&mut self, create: bool) -> bool {
        let o = &self.win.opts.fold;
        if o.is_manual() || o.is_marker() {
            return true;
        }
        self.error(if create {
            "E350: Cannot create fold with current 'foldmethod'"
        } else {
            "E351: Cannot delete fold with current 'foldmethod'"
        });
        false
    }

    /// `setManualFold(pos, opening, recurse, donep)`: the fold at `lnum` of the current window, and in diff mode the one at the
    /// matching line of each other 'scrollbind' diff window; the line of the next fold that could be closed.
    pub(super) fn set_manual_fold(
        &mut self,
        lnum: i64,
        opening: bool,
        recurse: bool,
        donep: Option<&mut u8>,
    ) -> i64 {
        if self.win.opts.fold.is_diff() && self.win.opts.scrollbind {
            let cur = self.win.id;
            for w in self.win_list() {
                if w == cur
                    || !self
                        .window_by_id(w)
                        .is_some_and(|x| x.opts.fold.is_diff() && x.opts.scrollbind)
                {
                    continue;
                }
                // `diff_lnum_win` brings the diffs up to date after a change that made them invalid (`ex_diffupdate`).
                let dlnum = self.diff_lnum_win(self.win.line as i64 + 1, w);
                if dlnum != 0 {
                    // `setManualFoldWin(wp, dlnum, opening, recurse, NULL)`: no `E490` for another window.
                    self.with_window(w, |e| {
                        e.fold_checkupdate();
                        if e.win
                            .fold
                            .set_manual_fold(e.win.opts.fold.level, dlnum, opening, recurse)
                            .done
                            & DONE_ACTION
                            != 0
                        {
                            e.changed_window_setting();
                        }
                    });
                }
            }
        }
        let r = self
            .win
            .fold
            .set_manual_fold(self.win.opts.fold.level, lnum, opening, recurse);
        if !r.found_fold && donep.is_none() {
            self.error(E_NOFOLD);
        }
        if r.done & DONE_ACTION != 0 {
            self.changed_window_setting();
        }
        if let Some(d) = donep {
            *d |= r.done;
        }
        r.next
    }

    /// `setFoldRepeat`: opens or closes the fold at `lnum`, `count` times.
    fn set_fold_repeat(&mut self, lnum: i64, count: usize, open: bool) {
        for n in 0..count {
            let mut done = DONE_NOTHING;
            self.set_manual_fold(lnum, open, false, Some(&mut done));
            if done & DONE_ACTION == 0 {
                // Only give an error message when no fold could be opened.
                if n == 0 && done & DONE_FOLD == 0 {
                    self.error(E_NOFOLD);
                }
                break;
            }
        }
    }

    /// `closeFold`.
    pub(super) fn close_fold(&mut self, lnum: i64, count: usize) {
        self.set_fold_repeat(lnum, count, false);
    }

    /// `openFold`.
    pub(super) fn open_fold(&mut self, lnum: i64, count: usize) {
        self.set_fold_repeat(lnum, count, true);
    }

    /// `closeFoldRecurse`.
    pub(super) fn close_fold_recurse(&mut self, lnum: i64) {
        self.set_manual_fold(lnum, false, true, None);
    }

    /// `openFoldRecurse`.
    pub(super) fn open_fold_recurse(&mut self, lnum: i64) {
        self.set_manual_fold(lnum, true, true, None);
    }

    /// `opFoldRange`: opens or closes the folds in lines `first` to `last` (`zo`, `zO`, `zc`, `zC` in Visual mode, `:foldopen`,
    /// `:foldclose`).
    pub(super) fn op_fold_range(&mut self, first: i64, last: i64, opening: bool, recurse: bool) {
        let mut done = DONE_NOTHING;
        let mut lnum = first;
        while lnum <= last {
            let mut next = lnum;
            // Opening one level only: the next fold to open is after the one going to be opened.
            if opening
                && !recurse
                && let Some((_, l)) = self.has_folding(lnum)
            {
                next = l;
            }
            self.set_manual_fold(lnum, opening, recurse, Some(&mut done));
            // Closing one level only: the next line to close a fold is after the fold just closed.
            if !opening
                && !recurse
                && let Some((_, l)) = self.has_folding(lnum)
            {
                next = l;
            }
            lnum = next + 1;
        }
        if done == DONE_NOTHING {
            self.error(E_NOFOLD);
        }
    }

    /// `foldOpenCursor`: opens folds until the cursor line is not in a closed fold.
    pub(super) fn fold_open_cursor(&mut self) {
        self.fold_checkupdate();
        if self.has_any_folding() {
            loop {
                let mut done = DONE_NOTHING;
                let lnum = self.win.line as i64 + 1;
                self.set_manual_fold(lnum, true, false, Some(&mut done));
                if done & DONE_ACTION == 0 {
                    break;
                }
            }
        }
    }

    /// `newFoldLevel`: `'foldlevel'` changed.
    pub(super) fn new_fold_level(&mut self) {
        self.fold_checkupdate();
        self.win.fold.new_fold_level();
        self.changed_window_setting();
    }

    /// `foldCheckClose`: `'foldclose'` is `all`, so the folds the cursor is not in follow `'foldlevel'`.
    pub(super) fn fold_check_close(&mut self) {
        if self.global_opts.foldclose.is_empty() {
            return;
        }
        let (lnum, fdl) = (self.win.line as i64 + 1, self.win.opts.fold.level);
        if self.win.fold.check_close(lnum, fdl) {
            self.changed_window_setting();
        }
    }

    /// `foldCreate(curwin, start, end)`.
    pub(super) fn fold_create(&mut self, mut start: i64, mut end: i64) {
        if start > end {
            std::mem::swap(&mut start, &mut end);
        }
        // When 'foldmethod' is "marker" add markers, which creates the folds.
        if self.win.opts.fold.is_marker() {
            return self.fold_create_markers(start, end);
        }
        self.fold_checkupdate();
        let fdl = self.win.opts.fold.level;
        self.win.fold.create(fdl, start, end);
        self.changed_window_setting();
        self.fdc_sync();
    }

    /// `deleteFold(curwin, start, end, recursive, had_visual)` for the methods that keep their folds in the array.
    pub(super) fn delete_fold(&mut self, start: i64, end: i64, recursive: bool) {
        use super::fold::{Fold, check_closed, node};
        let (mut lnum, mut did_one) = (start, false);
        let (mut first_lnum, mut last_lnum) = (MAXLNUM, 0);
        // `level` and `maybe_small` are declared outside the loop in C: `level` keeps growing from one line to the next.
        let (mut level, mut maybe_small) = (0i64, false);
        while lnum <= end {
            // Find the deepest fold for `lnum`.
            let mut path: Vec<usize> = Vec::new();
            let mut found: Option<(Vec<usize>, i64)> = None;
            let mut lnum_off = 0i64;
            let mut use_level = false;
            loop {
                let gap: &[Fold] = if path.is_empty() {
                    &self.win.fold.folds
                } else {
                    &node(&self.win.fold.folds, &path).nested
                };
                let Ok(i) = fold_find(gap, lnum - lnum_off) else {
                    break;
                };
                // `lnum` is inside this fold, remember the info.
                path.push(i);
                found = Some((path.clone(), lnum_off));
                // If `lnum` is folded, don't check nesting.
                if self.fold_env(|env| {
                    check_closed(
                        env,
                        &gap[i],
                        &mut use_level,
                        level,
                        &mut maybe_small,
                        lnum_off,
                    )
                }) {
                    break;
                }
                lnum_off += gap[i].top;
                level += 1;
            }
            match found {
                None => lnum += 1,
                Some((p, off)) => {
                    let fp = node(&self.win.fold.folds, &p);
                    lnum = fp.top + fp.len + off;
                    if self.win.opts.fold.is_manual() {
                        let (idx, gap_path) = p.split_last().expect("a path has an entry");
                        self.win.fold.delete_entry(gap_path, *idx, recursive);
                    } else {
                        // The markers of the fold go (the folds follow the text, which is changed below).
                        first_lnum = first_lnum.min(fp.top + off);
                        last_lnum = last_lnum.max(lnum);
                        let fp = fp.clone();
                        self.fold_update_off += 1;
                        self.delete_fold_markers(&fp, recursive, off);
                        self.fold_update_off -= 1;
                    }
                    did_one = true;
                    self.changed_window_setting();
                }
            }
        }
        if !did_one {
            self.error(E_NOFOLD);
        } else {
            // Deleting markers may make the cursor column invalid.
            self.clamp_normal();
        }
        if last_lnum > 0 {
            self.fold_changed(first_lnum, last_lnum - 1);
        }
        self.fdc_sync();
    }

    /// `foldCreateMarkers`: the markers of 'foldmarker' are added to the lines `start` and `end`, which makes the fold.
    fn fold_create_markers(&mut self, start: i64, end: i64) {
        if !self.buf.opts.modifiable {
            return self.error("E21: Cannot make changes, 'modifiable' is off");
        }
        // `u_save`: `undo_allowed`.
        if self.check_secure() {
            return;
        }
        let marker = self.win.opts.fold.marker.clone();
        let (fstart, fend) = marker.split_once(',').unwrap_or((marker.as_str(), ""));
        // Both changes are updated together, so the folds below the start do not change when only the start marker is there.
        self.fold_update_off += 1;
        self.fold_add_marker(start, fstart);
        self.fold_add_marker(end, fend);
        self.fold_update_off -= 1;
        self.fold_changed(start, end - 1);
    }

    /// `foldAddMarker`: `marker` goes to the end of line `lnum`, with 'commentstring' around it.
    fn fold_add_marker(&mut self, lnum: i64, marker: &str) {
        let l = lnum as usize - 1;
        if !self.u_save(l + 1, l + 2) {
            return;
        }
        let cms = self.buf.opts.commentstring.clone();
        // A line that ends in a comment that is not closed takes the marker as it is (`skip_comment`).
        let line_is_comment = self
            .skip_comment(&self.buf.doc.text().line(l), false, false, false)
            .1;
        let add = match cms.find("%s") {
            Some(p) if !line_is_comment => format!("{}{marker}{}", &cms[..p], &cms[p + 2..]),
            _ => marker.to_string(),
        };
        let off = self.line_end_offset(l);
        self.edit_insert(off, &add);
    }

    /// `deleteFoldMarkers`: the markers of the fold and, when `recursive`, of its nested folds go from the text.
    fn delete_fold_markers(&mut self, fp: &super::fold::Fold, recursive: bool, lnum_off: i64) {
        if recursive {
            for n in &fp.nested {
                self.delete_fold_markers(n, true, lnum_off + fp.top);
            }
        }
        let marker = self.win.opts.fold.marker.clone();
        let (fstart, fend) = marker.split_once(',').unwrap_or((marker.as_str(), ""));
        self.fold_del_marker(fp.top + lnum_off, fstart);
        self.fold_del_marker(fp.top + lnum_off + fp.len - 1, fend);
    }

    /// `foldDelMarker`: `marker` goes from the line `lnum`, with 'commentstring' around it when that matches. A marker that is not there
    /// is no error: it could be a missing end marker.
    fn fold_del_marker(&mut self, lnum: i64, marker: &str) {
        // The end marker may be missing and the fold extend below the last line.
        if lnum > self.line_count() as i64 || marker.is_empty() {
            return;
        }
        let l = lnum as usize - 1;
        let line = self.buf.doc.text().line(l).to_string();
        let cms = self.buf.opts.commentstring.clone();
        let Some(mut p) = line.find(marker) else {
            return;
        };
        let mut len = marker.len();
        // Include a digit if it is there.
        if line.as_bytes().get(p + len).is_some_and(u8::is_ascii_digit) {
            len += 1;
        }
        if !cms.is_empty()
            && let Some(c2) = cms.find("%s")
        {
            // Also delete 'commentstring' if it matches.
            let (before, after) = (&cms[..c2], &cms[c2 + 2..]);
            if p >= before.len()
                && line[..p].ends_with(before)
                && line[p + len..].starts_with(after)
            {
                p -= before.len();
                len += cms.len() - 2;
            }
        }
        if self.u_save(l + 1, l + 2) {
            let start = self.buf.doc.text().line_to_offset(l) + p;
            self.edit_delete(start..start + len);
        }
    }

    /// `foldMoveTo`: with `updown` false, to the start or end of the fold; with `updown` true, to the fold at the same level. True
    /// when the cursor moved.
    pub(super) fn fold_move_to(&mut self, updown: bool, forward: bool, count: usize) -> bool {
        let mut moved = false;
        for _ in 0..count {
            if self.win.fold.folds.is_empty() {
                break;
            }
            let cur = self.win.line as i64 + 1;
            let found = self.fold_env(|env| self.win.fold.move_target(env, cur, updown, forward));
            if found == cur {
                break;
            }
            if !moved {
                self.push_jump();
            }
            self.win.line = found as usize - 1;
            self.win.col = 0;
            moved = true;
        }
        moved
    }

    /// `foldAdjustCursor`: the cursor goes to the first line of a closed fold.
    pub(super) fn fold_adjust_cursor(&mut self) {
        if let Some((first, _)) = self.has_folding(self.win.line as i64 + 1) {
            self.win.line = first as usize - 1;
        }
    }

    /// `foldUpdate(curwin, top, bot)` for the lines `top` to `bot` that changed.
    pub(super) fn fold_update(&mut self, top: i64, bot: i64) {
        if self.diffg.need_redraw {
            // will update later
            return;
        }
        let insert = matches!(self.mode, super::Mode::Insert);
        Self::fold_update_win(&mut self.win, top, bot, insert);
        if !self.win.opts.fold.is_manual() && (!insert || self.win.opts.fold.is_indent()) {
            self.fold_update_iems(top, bot);
        }
    }

    /// `foldUpdate` of a window: the folds from `top` to `bot` may be small now.
    pub(super) fn fold_update_win(
        win: &mut super::windows::Window,
        top: i64,
        bot: i64,
        insert: bool,
    ) {
        if insert && !win.opts.fold.is_indent() {
            return;
        }
        let gap = &win.fold.folds;
        if !gap.is_empty() {
            // Mark all folds from `top` to `bot` (or `bot` to `top`) as maybe-small.
            let (lo, hi) = (top.min(bot), top.max(bot));
            let (Ok(mut i) | Err(mut i)) = fold_find(gap, lo);
            while i < gap.len() && gap[i].top <= hi {
                gap[i].small.set(super::fold::Small::Maybe);
                i += 1;
            }
        }
    }

    /// The second half of `foldUpdate` for the windows that show the buffer: the folds of the methods indent, expr, marker, syntax and diff
    /// are worked out again from `top` to `bot`.
    pub(super) fn fold_update_iems_all(&mut self, top: i64, bot: i64, insert: bool) {
        let id = self.buf.id;
        let ids: Vec<usize> = self
            .windows
            .iter()
            .chain([&self.win])
            .filter(|w| {
                w.buf == id && !w.opts.fold.is_manual() && (!insert || w.opts.fold.is_indent())
            })
            .map(|w| w.id)
            .collect();
        for wid in ids {
            self.with_window(wid, |e| e.fold_update_iems(top, bot));
        }
    }

    /// `foldUpdateAfterInsert`: the folds are worked out again after Insert mode, unless the method is too slow for it.
    pub(super) fn fold_update_after_insert(&mut self) {
        let ctrl_c = std::mem::take(&mut self.left_by_ctrl_c);
        let o = &self.win.opts.fold;
        if o.is_syntax() {
            // `InsertLeave` of `_fold.lua` (once; `CTRL-C` does not trigger it).
            if !ctrl_c && self.take_insert_leave() {
                self.do_foldupdate();
            }
            return;
        }
        if o.is_manual() || o.is_expr() {
            return;
        }
        self.fold_update_all();
        self.fold_open_cursor();
    }

    /// `foldUpdateAll`: the folds are worked out again when they are used.
    pub(super) fn fold_update_all(&mut self) {
        self.win.fold.invalid.set(true);
        // `redraw_later(win, UPD_NOT_VALID)`: the rows drawn are not kept; the `w_valid` flags stay (`VALID_BOTLINE_AP` gates
        // `linematch` in diff mode).
        self.win.view.wl.clear();
    }

    /// `foldMarkAdjust` for the windows that show the buffer, from `mark_adjust`: `line1`..`line2` (from 1) move `amount` lines (`None`:
    /// are deleted), the lines below them `amount_after`.
    pub(super) fn fold_mark_adjust(
        &mut self,
        line1: i64,
        line2: i64,
        amount: Option<i64>,
        amount_after: i64,
    ) {
        if let Some(v) = &mut self.fold_adjust_defer {
            v.push((line1, line2, amount, amount_after));
            return;
        }
        let id = self.buf.id;
        let insert = matches!(self.mode, super::Mode::Insert);
        let amount = amount.unwrap_or(MAXLNUM);
        for w in self
            .windows
            .iter_mut()
            .chain([&mut self.win])
            .filter(|w| w.buf == id)
        {
            if w.opts.fold.enable || !w.fold.folds.is_empty() {
                w.fold
                    .mark_adjust(line1, line2, amount, amount_after, insert);
                // The lines changed are what `changed_lines` tells `foldUpdate`, which Neovim calls after `mark_adjust`: here the
                // edit came first, so the folds it changed are marked now. Lines that come (`appended_lines_mark`) are no such
                // change: `foldUpdate` gets the new lines only, and the folds below keep their `fd_small`.
                if amount == MAXLNUM {
                    // Lines that go (`deleted_lines_mark`): `changed_lines(lnum, 0, lnum + count, -count)` gives `foldUpdate` the line
                    // before and the one at the top of the gap, not the lines that went.
                    Self::fold_update_win(w, (line1 - 1).max(1), line1, insert);
                } else if !(line2 == MAXLNUM && amount > 0 && amount_after == 0) {
                    Self::fold_update_win(w, (line1 - 1).max(1), line2, insert);
                }
            }
        }
    }
}

impl Editor {
    /// The fold commands of `nv_zet` for `nchar` (`zo`, `zc`, `zR`...) in Normal mode; false when `nchar` is not one of them (`zt`,
    /// `zz`...: the scroll commands). `count0` is the count, 0 without one.
    pub(super) fn nv_zet_fold(&mut self, nchar: char, count0: usize) -> bool {
        let count1 = count0.max(1);
        // 0.13: the command picks the values; they are set at the end as an assignment sets them.
        let (mut foldlevel, mut foldenable): (Option<i64>, Option<bool>) = (None, None);
        let lnum = self.win.line as i64 + 1;
        let fdl = self.win.opts.fold.level;
        match nchar {
            // `zd`, `zD`: delete the fold at the cursor (recursively).
            'd' | 'D' => {
                if self.fold_manual_allowed(false) {
                    self.delete_fold(lnum, lnum, nchar == 'D');
                }
            }
            // `zE`: erase all folds.
            'E' => {
                if self.win.opts.fold.is_manual() {
                    self.win.fold.folds.clear();
                    self.win.fold.invalid.set(false);
                    self.changed_window_setting();
                } else if self.win.opts.fold.is_marker() {
                    let last = self.line_count() as i64;
                    self.delete_fold(1, last, true);
                } else {
                    self.error("E352: Cannot erase folds with current 'foldmethod'");
                }
            }
            'n' => foldenable = Some(false),
            'N' => foldenable = Some(true),
            'i' => foldenable = Some(!self.win.opts.fold.enable),
            'a' => {
                if self.has_folding(lnum).is_some() {
                    self.open_fold(lnum, count1);
                } else {
                    self.close_fold(lnum, count1);
                    foldenable = Some(true);
                }
            }
            'A' => {
                if self.has_folding(lnum).is_some() {
                    self.open_fold_recurse(lnum);
                } else {
                    self.close_fold_recurse(lnum);
                    foldenable = Some(true);
                }
            }
            'o' => self.open_fold(lnum, count1),
            'O' => self.open_fold_recurse(lnum),
            'c' => {
                self.close_fold(lnum, count1);
                foldenable = Some(true);
            }
            'C' => {
                self.close_fold_recurse(lnum);
                foldenable = Some(true);
            }
            'v' => self.fold_open_cursor(),
            // `zx`: re-apply 'foldlevel' and open folds at the cursor; `zX`: undo manual opens and closes, re-apply 'foldlevel'.
            'x' | 'X' => {
                foldenable = Some(true);
                self.win.fold.invalid.set(true);
                foldlevel = Some(fdl);
            }
            'm' => {
                foldlevel = Some((fdl - count1 as i64).max(0));
                foldenable = Some(true);
            }
            'M' => {
                foldlevel = Some(0);
                foldenable = Some(true);
            }
            'r' => {
                let level = (fdl + count1 as i64).min(self.win.fold.deepest_nesting());
                if level != fdl {
                    foldlevel = Some(level);
                }
            }
            'R' => foldlevel = Some(self.win.fold.deepest_nesting()),
            // `zj`, `zk`: move to the next fold downwards or upwards.
            'j' | 'k' => {
                if !self.fold_move_to(true, nchar == 'j', count1) {
                    self.beep_flush();
                }
            }
            _ => return false,
        }
        // Use the same validation, redraw and synchronization as explicit option assignments.
        let (win, buf) = (self.win.id, self.buf.id);
        if let Some(fen) = foldenable {
            self.zet_set_foldenable(fen);
            if (self.win.id, self.buf.id) != (win, buf) {
                return true;
            }
        }
        if let Some(level) = foldlevel {
            // Re-apply even an unchanged value to undo manual opens and closes.
            self.zet_set_option("foldlevel", level);
        }
        if nchar == 'x' && (self.win.id, self.buf.id) == (win, buf) {
            self.fold_open_cursor();
        }
        true
    }

    /// `set_option_value(kOptFoldenable, fen, OPT_LOCAL)` of the fold commands, only when the value changes.
    pub(super) fn zet_set_foldenable(&mut self, fen: bool) {
        if fen != self.win.opts.fold.enable {
            self.zet_set_option("foldenable", i64::from(fen));
        }
    }

    /// `set_option_value(opt, value, OPT_LOCAL)`: the checks, `did_set_*`, the redraw and `OptionSet` of `:let &l:opt = value`.
    fn zet_set_option(&mut self, name: &'static str, value: i64) {
        use super::options::Scope;
        let mut global = self.global_opts.clone();
        self.win.all_opts.store(&mut global, &self.global_opts);
        let olds = self.options_before(name, &global, Scope::Local);
        let r =
            self.with_local_scope(|e| e.let_option(name, '=', &super::script::Value::Int(value)));
        match r {
            Ok(None) => self.options_after(olds, &[name], Scope::Local, false),
            Ok(Some(m)) | Err(m) if !m.is_empty() => self.error(m),
            _ => {}
        }
    }
}

impl Editor {
    /// `checkupdate` of a read (`hasFoldingWin`, `foldLevel`): what `foldUpdate` does when it works nothing out (Insert mode, a pending
    /// diff redraw, manual folds), so the request is dropped as Neovim drops it. The folds of the other methods are worked out by the
    /// `fold_checkupdate` of the callers that may read them first.
    pub(super) fn fold_check_read(&self) {
        let f = &self.win.fold;
        if !f.invalid.get() {
            return;
        }
        let insert = matches!(self.mode, super::Mode::Insert);
        let o = &self.win.opts.fold;
        if self.diffg.need_redraw || (insert && !o.is_indent()) {
            f.invalid.set(false);
        } else if o.is_manual() {
            // Mark all folds as maybe-small.
            for fold in &f.folds {
                fold.small.set(super::fold::Small::Maybe);
            }
            f.invalid.set(false);
        } else {
            debug_assert!(
                false,
                "folds of window {} read before `fold_checkupdate` worked them out",
                self.win.id
            );
        }
    }

    /// `checkupdate`: the folds that `foldUpdateAll` marked are worked out again. Only the methods that compute their folds from the
    /// text have anything to do (4b); a manual fold tree is always right.
    pub(super) fn fold_checkupdate(&mut self) {
        if self.win.fold.invalid.get() {
            self.fold_update(1, MAXLNUM);
            self.win.fold.invalid.set(false);
        }
    }
}

impl Editor {
    /// `ex_fold`.
    pub(super) fn fold_cmd(&mut self, r: Option<&super::ex::LineRange>) -> Result<(), String> {
        let (a, b) = self.range0(r, false)?;
        if self.fold_manual_allowed(true) {
            self.fold_create(a as i64 + 1, b as i64 + 1);
        }
        Ok(())
    }

    /// `ex_foldopen`: `:foldopen` and `:foldclose`; `!` is recursive.
    pub(super) fn foldopen_cmd(
        &mut self,
        r: Option<&super::ex::LineRange>,
        bang: bool,
        open: bool,
    ) -> Result<(), String> {
        let (a, b) = self.range0(r, false)?;
        self.op_fold_range(a as i64 + 1, b as i64 + 1, open, bang);
        Ok(())
    }

    /// `ex_folddo`: `:folddoopen` and `:folddoclosed` run a command on the lines that are open or closed.
    pub(super) fn folddo_cmd(
        &mut self,
        r: Option<&super::ex::LineRange>,
        cmd: &str,
        closed: bool,
    ) -> Result<(), String> {
        let (a, b) = self.range0(r, true)?;
        // First mark all lines that are closed or open.
        let marked: Vec<usize> = (a..=b)
            .filter(|&l| self.has_folding(l as i64 + 1).is_some() == closed)
            .collect();
        self.global_exe(marked.into_iter(), cmd);
        Ok(())
    }
}

impl Editor {
    /// `cursor_up_inner` (lines from 0): `n` lines up from `line`, a closed fold counting as one line.
    pub(super) fn cursor_up_inner(&self, line: usize, n: usize, skip_conceal: bool) -> usize {
        let (lnum, mut n) = (line as i64 + 1, n as i64);
        if n >= lnum {
            return 0;
        }
        if !self.win_lines_concealed() {
            return (lnum - n) as usize - 1;
        }
        // Count each sequence of folded lines as one logical line: go to the start of the current fold.
        let mut lnum = self.has_folding(lnum).map_or(lnum, |(first, _)| first);
        while n > 0 {
            n -= 1;
            // Move up one line.
            lnum -= 1;
            if lnum <= 1 {
                break;
            }
            n += i64::from(skip_conceal && self.decor_conceal_line(lnum as usize - 1, true));
            // If we entered a fold, move to the beginning, unless in Insert mode or when 'foldopen' contains "all": it will open in
            // a moment.
            if n > 0 || !(matches!(self.mode, super::Mode::Insert) || self.fdo_all()) {
                lnum = self.has_folding(lnum).map_or(lnum, |(first, _)| first);
            }
        }
        lnum.max(1) as usize - 1
    }

    /// `cursor_down_inner` (lines from 0): `n` lines down from `line`, a closed fold counting as one line.
    pub(super) fn cursor_down_inner(&self, line: usize, n: usize, skip_conceal: bool) -> usize {
        let (mut lnum, mut n, count) = (line as i64 + 1, n as i64, self.line_count() as i64);
        if lnum + n >= count {
            lnum = count;
        } else if self.win_lines_concealed() {
            // Count each sequence of folded lines as one logical line.
            while n > 0 {
                n -= 1;
                lnum = self
                    .has_folding(lnum)
                    .map_or(lnum + 1, |(_, last)| last + 1);
                if lnum >= count {
                    break;
                }
                n += i64::from(skip_conceal && self.decor_conceal_line(lnum as usize - 1, true));
            }
            lnum = lnum.min(count);
        } else {
            lnum += n;
        }
        lnum as usize - 1
    }

    /// `cursor_down` fails when the cursor is in the last line, or in a closed fold that ends there.
    pub(super) fn cursor_down_fails(&self, line: usize) -> bool {
        let lnum = line as i64 + 1;
        self.has_folding(lnum).map_or(lnum, |(_, last)| last) >= self.line_count() as i64
    }

    /// `fdo_flags & kOptFdoFlagAll`.
    pub(super) fn fdo_all(&self) -> bool {
        self.global_opts.foldopen.split(',').any(|f| f == "all")
    }
}

impl Editor {
    /// `do_pending_operator`: the folded lines at the ends of the operated text are included completely (not in Visual mode).
    /// `from` is where the cursor was, `to` where the motion ended.
    pub(super) fn include_folds(
        &self,
        from: (usize, usize),
        to: (usize, usize),
        kind: super::Kind,
    ) -> ((usize, usize), (usize, usize)) {
        if !self.has_any_folding() {
            return (from, to);
        }
        let (mut start, mut cursor) = (from, to);
        let linewise = kind == super::Kind::Linewise;
        let fold = |l: usize| {
            self.has_folding(l as i64 + 1)
                .map(|(a, b)| (a as usize - 1, b as usize - 1))
        };
        if start < cursor {
            if let Some((first, _)) = fold(start.0) {
                start = (first, 0);
            }
            if (cursor.1 > 0 || kind == super::Kind::Inclusive || linewise)
                && let Some((_, last)) = fold(cursor.0)
            {
                cursor = (last, self.line_chars(last));
            }
        } else if linewise {
            if let Some((first, _)) = fold(cursor.0) {
                cursor = (first, 0);
            }
            if let Some((_, last)) = fold(start.0) {
                start = (last, self.line_chars(last));
            }
        }
        (start, cursor)
    }
}

impl Editor {
    /// The part of `changed_common` for folds: `foldUpdate(wp, lnum, last)` for every window of the buffer, and the top line of a window
    /// with folds goes to the start of its fold (`set_topline`).
    pub(super) fn fold_changed(&mut self, lnum: i64, last: i64) {
        // `disable_fold_update`: the caller updates the folds when all its changes are done.
        if self.fold_update_off > 0 {
            return;
        }
        let id = self.buf.id;
        // `foldUpdate`: with `need_diff_redraw` the folds are updated later.
        let pending = self.diff_redraw_pending();
        if !pending {
            let insert = matches!(self.mode, super::Mode::Insert);
            for w in self
                .windows
                .iter_mut()
                .chain([&mut self.win])
                .filter(|w| w.buf == id)
            {
                Self::fold_update_win(w, lnum, last, insert);
            }
            self.fold_update_iems_all(lnum, last, insert);
            self.flush_fold_errors();
        }
        // Take care of the side effects of setting the top line when folds have changed (`set_topline`).
        let ids: Vec<usize> = self
            .windows
            .iter()
            .filter(|w| {
                w.buf == id
                    && w.opts.fold.enable
                    && (!w.opts.fold.is_manual() || !w.fold.folds.is_empty())
            })
            .map(|w| w.id)
            .collect();
        // The `checkupdate` of the `hasFolding` of `set_topline`: with `need_diff_redraw` it drops the request.
        let check = |e: &mut Self| {
            if pending {
                e.win.fold.invalid.set(false);
            }
        };
        if self.has_any_folding() {
            check(self);
            self.set_topline_cur();
        }
        for wid in ids {
            self.with_window(wid, |e| {
                if e.has_any_folding() {
                    check(e);
                    e.set_topline_cur();
                }
            });
        }
    }

    /// `op_delete` of text over lines, as Neovim changes it: `truncate_line` of the first line, `del_lines` of the ones between, `del_bytes` of
    /// the last one, then `do_join` (the joined line, then `del_lines`); `foldUpdate` runs after each, on the text of that moment.
    /// `deferred` holds the `foldMarkAdjust` calls the edit made (the ones of the lines between, then of the join).
    pub(super) fn fold_charwise_delete(
        &mut self,
        before: &piece_tree::Text,
        range: std::ops::Range<usize>,
        deferred: Vec<super::FoldAdjust>,
    ) {
        let all = before.slice(0..before.len()).into_owned();
        // The lines the range touches: an end at the start of a line (a selection that took the line break) is that line, nothing of it
        // deleted.
        let (a, b) = (
            before.offset_to_line(range.start),
            before.offset_to_line(range.end),
        );
        let (fs, ls) = (before.line_to_offset(a), before.line_to_offset(b));
        let (first_end, last_end) = (fs + before.line(a).len(), ls + before.line(b).len());
        let (pre, head, tail) = (&all[..fs], &all[fs..range.start], &all[range.end..last_end]);
        let (last_orig, after_last) = (&all[ls..last_end], &all[last_end..]);
        let (mid_n, l1) = (b - a - 1, a as i64 + 1);
        self.fold_changed_in(format!("{pre}{head}{}", &all[first_end..]), l1, l1);
        let mut it = deferred.into_iter();
        if mid_n > 0 {
            if let Some((x, y, z, w)) = it.next() {
                self.fold_mark_adjust(x, y, z, w);
            }
            self.fold_changed_in(format!("{pre}{head}\n{last_orig}{after_last}"), l1 + 1, l1);
        }
        // `del_bytes` of nothing reports no change.
        if range.end > ls {
            self.fold_changed_in(format!("{pre}{head}\n{tail}{after_last}"), l1 + 1, l1 + 1);
        }
        self.fold_changed_in(format!("{pre}{head}{tail}\n{tail}{after_last}"), l1, l1);
        for (x, y, z, w) in it {
            self.fold_mark_adjust(x, y, z, w);
        }
        self.fold_changed(l1 + 1, l1);
    }

    /// The `E315` of the lines a fold asked for that are not in the buffer.
    pub(super) fn flush_fold_errors(&mut self) {
        let bad = std::mem::take(&mut *self.fold_bad_lnum.borrow_mut());
        for l in bad {
            self.error(format!("E315: ml_get: Invalid lnum: {l}"));
        }
    }

    /// Some window of the buffer has folds of the method indent, expr, marker, syntax or diff.
    pub(super) fn fold_iems_any(&self) -> bool {
        let id = self.buf.id;
        self.windows
            .iter()
            .chain([&self.win])
            .any(|w| w.buf == id && !w.opts.fold.is_manual())
    }

    /// `fold_changed` while the buffer holds `text`: the state `changed_lines` sees in the middle of a command (`do_join`).
    pub(super) fn fold_changed_in(&mut self, text: String, lnum: i64, last: i64) {
        let mut tmp = piece_tree::Document::from_string(text);
        std::mem::swap(&mut self.buf.doc, &mut tmp);
        self.fold_changed(lnum, last);
        std::mem::swap(&mut self.buf.doc, &mut tmp);
    }

    /// `set_topline(curwin, curwin->w_topline)`: the top line is the first of a closed fold, `w_botline` follows approximately.
    pub(super) fn set_topline_cur(&mut self) {
        let top = self.win.top as isize + 1;
        let lnum = self
            .has_folding(top as i64)
            .map_or(top, |(first, _)| first as isize);
        let nl = self.line_count() as isize;
        let v = &mut self.win.view;
        v.botline = (v.botline + lnum - top).min(nl + 1);
        if lnum != top {
            self.win.topfill = 0;
        }
        self.win.top = lnum as usize - 1;
        self.win.view.valid &= !(super::topline::VALID_WROW
            | super::topline::VALID_CROW
            | super::topline::VALID_BOTLINE
            | super::topline::VALID_TOPLINE);
    }
}

impl Editor {
    /// The fold operators in Visual mode (`nv_zet` with `VIsual_active`): `c` is the char after the `z`.
    pub(super) fn visual_fold(&mut self, c: char, kind: super::VKind, count: usize) {
        // `zF` is `zfzf`: the second `zf` is `nv_lineop`, which moves the cursor down `count - 1` lines, or fails.
        if c == 'F' && self.fold_manual_allowed(true) && count > 1 {
            if self.cursor_down_fails(self.win.line) {
                self.beep_flush();
                return;
            }
            self.win.line = self.cursor_down_inner(self.win.line, count - 1, false);
            self.win.col = self.col_wanted(self.win.line);
        }
        let cur = (self.win.line, self.win.col);
        let (a, b) = if self.anchor <= cur {
            (self.anchor, cur)
        } else {
            (cur, self.anchor)
        };
        let va = self.virtual_active();
        let (from, _, _) = self.visual_range(kind, a, b, va, false);
        match c {
            'f' | 'F' if !self.fold_manual_allowed(true) => {
                // `clearopbeep`
                self.beep_flush();
                return;
            }
            'd' | 'D' if !self.fold_manual_allowed(false) => return,
            _ => {}
        }
        // `do_pending_operator`: Visual mode ends and the cursor goes to the start of the area.
        self.mode = super::Mode::Normal;
        (self.win.line, self.win.col) = from;
        self.win.want_set = true;
        let (first, last) = (a.0 as i64 + 1, b.0 as i64 + 1);
        // `nv_zet` sets 'foldenable' before the operator runs.
        if matches!(c, 'f' | 'F' | 'c' | 'C') {
            self.zet_set_foldenable(true);
        }
        match c {
            'f' | 'F' => self.fold_create(first, last),
            'o' | 'O' => self.op_fold_range(first, last, true, c == 'O'),
            'c' | 'C' => self.op_fold_range(first, last, false, c == 'C'),
            _ => self.delete_fold(first, last, c == 'D'),
        }
    }
}

impl Editor {
    /// `foldAdjustVisual`: the Visual area includes a closed fold at its start or end completely.
    pub(super) fn fold_adjust_visual(&mut self) {
        if !matches!(self.mode, super::Mode::Visual(_)) || !self.has_any_folding() {
            return;
        }
        let cursor = (self.win.line, self.win.col);
        let cursor_first = cursor < self.anchor;
        let (mut start, mut end) = if cursor_first {
            (cursor, self.anchor)
        } else {
            (self.anchor, cursor)
        };
        if let Some((first, _)) = self.has_folding(start.0 as i64 + 1) {
            start = (first as usize - 1, 0);
        }
        if let Some((_, last)) = self.has_folding(end.0 as i64 + 1) {
            let l = last as usize - 1;
            // `foldAdjustVisual`: with 'selection' old the end is on the last char, not past it.
            end = (
                l,
                if self.buf.opts.selection == super::options::Selection::Old {
                    self.line_chars(l).saturating_sub(1)
                } else {
                    self.line_chars(l)
                },
            );
        }
        if cursor_first {
            (self.win.line, self.win.col) = start;
            self.set_anchor(end);
        } else {
            self.set_anchor(start);
            (self.win.line, self.win.col) = end;
        }
    }
}

impl Editor {
    /// `foldMoveRange` for the windows that show the buffer (`do_move`).
    pub(super) fn fold_move_range(&mut self, line1: i64, line2: i64, dest: i64) {
        let id = self.buf.id;
        for w in self
            .windows
            .iter_mut()
            .chain([&mut self.win])
            .filter(|w| w.buf == id)
        {
            super::fold::fold_move_range(&mut w.fold.folds, line1, line2, dest);
        }
    }
}
