//! Folding by indent, expr, marker and syntax (`foldUpdateIEMS` and its helpers in `fold.c`); 'syntax' is the `expr` machinery on the
//! levels of the syntax tree (`syntax/folds.rs`).
//!
//! The folds of a window are worked out from the level of each line. `foldUpdateIEMSRecurse` walks the lines of one fold and its
//! nested folds, re-using the folds that are there so their state (open, closed) is kept. A "pointer into the array" of the C code is
//! an index here (`None` for NULL, one past the end for the pointer `foldFind` gives when nothing holds the line); the array of
//! nested folds is found by its path from the root, so the level getters, which may run a script, can use the editor in between.

use std::cell::Cell;

use super::{
    Editor,
    fold::{
        FD_LEVEL, FD_OPEN, Fold, MAXLNUM, Small, fold_find, fold_remove, fold_split, gap_mut,
        mark_adjust_rec, set_fold_changed,
    },
    script::Value,
};

/// `MAX_LEVEL`: the deepest nesting of folds.
pub(super) const MAX_LEVEL: i64 = 20;

/// The level getter of `foldUpdateIEMS` (`LevelGetter`).
#[derive(Clone, Copy, PartialEq, Eq)]
enum Getter {
    Indent,
    Expr,
    Marker,
    Diff,
}

/// `fline_T`: the level of a line, and what it says about folds starting and ending there.
#[derive(Default)]
struct FLine {
    lnum: i64,
    /// The offset of the line numbers (of a nested fold) to the line number in the buffer.
    off: i64,
    lvl: i64,
    lvl_next: i64,
    start: i64,
    end: i64,
    had_end: i64,
    lnum_save: i64,
}

impl Editor {
    fn fg(&mut self, path: &[usize]) -> &mut Vec<Fold> {
        gap_mut(&mut self.win.fold.folds, path)
    }

    fn getter(&self) -> Getter {
        let o = &self.win.opts.fold;
        if o.is_marker() {
            Getter::Marker
        } else if o.is_expr() {
            Getter::Expr
        } else if o.is_syntax() {
            // Neovim's tree-sitter folds are an expr fold (`vim.treesitter.foldexpr()`): rim has no `:syntax` regions, so 'syntax' is that.
            Getter::Expr
        } else if o.is_diff() {
            Getter::Diff
        } else {
            Getter::Indent
        }
    }

    /// `foldUpdateIEMS`: the folds of the window from line `top` to `bot` (from 1) are worked out again, at least; the lines below
    /// that do not change are left alone as soon as a fold ends there.
    pub(super) fn fold_update_iems(&mut self, mut top: i64, mut bot: i64) {
        // Avoid problems when being called recursively.
        if self.win.fold.invalid_top != 0 {
            return;
        }
        let nlines = self.line_count() as i64;
        if self.win.fold.invalid.get() {
            top = 1;
            bot = nlines;
            self.win.fold.invalid.set(false);
            set_small_maybe(&mut self.win.fold.folds);
        }
        super::fold::FOLD_CHANGED.with(|c| c.set(false));
        let g = self.getter();
        if g == Getter::Diff {
            let ctx = self.diffg.opts.context;
            top = if top > ctx { top - ctx } else { 1 };
            bot += ctx;
        }
        top = top.min(nlines);
        let mut fline = FLine {
            lvl: 0,
            lvl_next: -1,
            end: MAX_LEVEL + 1,
            had_end: MAX_LEVEL + 1,
            ..Default::default()
        };
        self.win.fold.invalid_top = top;
        self.win.fold.invalid_bot = bot;
        if g == Getter::Marker {
            if top > 1 {
                let level = self.win.fold.level_at(top - 1);
                fline.lnum = top - 1;
                fline.lvl = level;
                self.fold_getlevel(g, &mut fline);
                if fline.lvl > level {
                    fline.lvl = level - (fline.lvl - fline.lvl_next);
                } else {
                    fline.lvl = fline.lvl_next;
                }
            }
            fline.lnum = top;
            self.fold_getlevel(g, &mut fline);
        } else {
            fline.lnum = top;
            if matches!(g, Getter::Expr | Getter::Indent) && top > 1 {
                fline.lnum -= 1;
            }
            fline.lvl = -1;
            loop {
                fline.lvl_next = -1;
                self.fold_getlevel(g, &mut fline);
                if fline.lvl >= 0 {
                    break;
                }
                fline.lnum -= 1;
            }
        }
        let mut start = fline.lnum;
        let mut end = bot;
        if start > end && end < nlines {
            end = start;
        }
        loop {
            if fline.lnum > nlines {
                break;
            }
            if fline.lnum > end {
                if !matches!(g, Getter::Marker | Getter::Expr) {
                    break;
                }
                let folds = &self.win.fold.folds;
                let mut fp: Option<usize> = None;
                if start <= end
                    && let Ok(i) = fold_find(folds, end)
                {
                    fp = Some(i).filter(|&i| folds[i].top + folds[i].len - 1 > end);
                }
                if fp.is_none()
                    && fline.lvl == 0
                    && let Ok(i) = fold_find(folds, fline.lnum)
                {
                    fp = Some(i).filter(|&i| folds[i].top < fline.lnum);
                }
                if let Some(i) = fp {
                    end = folds[i].top + folds[i].len - 1;
                } else {
                    break;
                }
            }
            if fline.lvl > 0 {
                self.win.fold.invalid_top = fline.lnum;
                self.win.fold.invalid_bot = end;
                end = self.iems_recurse(&[], 1, start, &mut fline, g, end, FD_LEVEL);
                start = fline.lnum;
            } else {
                if fline.lnum == nlines {
                    break;
                }
                fline.lnum += 1;
                fline.lvl = fline.lvl_next;
                self.fold_getlevel(g, &mut fline);
            }
        }
        // There can't be any folds from start until end now.
        fold_remove(&mut self.win.fold.folds, start, end);
        // If some fold changed, need to redraw and position cursor.
        if super::fold::FOLD_CHANGED.with(Cell::get) && self.win.opts.fold.enable {
            self.changed_window_setting();
        }
        self.win.fold.invalid_top = 0;
    }

    /// `foldUpdateIEMSRecurse`: the folds of the array at `path` (`level` deep) for the lines from `startlnum`; the line numbers are
    /// relative to the start of the fold that holds the array. Returns `bot`, which grows for lines that need to be looked at too.
    #[allow(clippy::too_many_arguments)]
    fn iems_recurse(
        &mut self,
        path: &[usize],
        level: i64,
        startlnum: i64,
        flp: &mut FLine,
        g: Getter,
        mut bot: i64,
        topflags: u8,
    ) -> i64 {
        let mut fp: Option<usize> = None;
        // With the marker method, a start line that does not start a fold of this level and a level that is not zero: use the
        // previous fold, but not one that starts at or below `startlnum`, it must be deleted.
        if g == Getter::Marker && flp.start <= flp.lvl - level && flp.lvl > 0 {
            let gap = self.fg(path);
            if !gap.is_empty() {
                let (Ok(i) | Err(i)) = fold_find(gap, startlnum - 1);
                fp = (i < gap.len() && gap[i].top < startlnum).then_some(i);
            }
        }
        let mut lvl;
        let mut startlnum2 = startlnum;
        let firstlnum = flp.lnum;
        let mut finish = false;
        let linecount = self.line_count() as i64 - flp.off;
        let continues = matches!(g, Getter::Marker | Getter::Expr);
        flp.lnum_save = flp.lnum;
        loop {
            // The level of the line `flp.lnum`; after the first line of a fold with `start` set, or when the previous line ended a
            // fold, it is zero to end the fold.
            lvl = flp.lvl.min(MAX_LEVEL);
            if flp.lnum > firstlnum && (level > lvl - flp.start || level >= flp.had_end) {
                lvl = 0;
            }
            if flp.lnum > bot && !finish && fp.is_some() {
                // Marker, expr and syntax: a nested fold that was removed makes us go on until where it ended, a nested fold that was
                // created or a fold that continues below its old end makes us finish this fold.
                if !continues {
                    break;
                }
                let fpi = fp.unwrap_or(0);
                let (ftop, flen) = {
                    let f = &self.fg(path)[fpi];
                    (f.top, f.len)
                };
                let mut i = 0;
                if lvl >= level {
                    // How deep the folds are now: if deeper than `lvl`, some must be deleted.
                    let mut ll = flp.lnum - ftop;
                    let mut p: Vec<usize> = path.to_vec();
                    p.push(fpi);
                    loop {
                        let g2 = self.fg(&p);
                        let Ok(j) = fold_find(g2, ll) else { break };
                        i += 1;
                        ll -= g2[j].top;
                        p.push(j);
                    }
                }
                if lvl < level + i {
                    let mut p: Vec<usize> = path.to_vec();
                    p.push(fpi);
                    let nested = self.fg(&p);
                    // (`foldFind` gives NULL when there are no nested folds; the pointer past the last one has nothing to read.)
                    if !nested.is_empty() {
                        let (Ok(j) | Err(j)) = fold_find(nested, flp.lnum - ftop);
                        if let Some(f) = nested.get(j) {
                            bot = f.top + f.len - 1 + ftop;
                        }
                    }
                } else if ftop + flen <= flp.lnum && lvl >= level {
                    finish = true;
                } else {
                    break;
                }
            }
            // At the start of the first nested fold and at the end of the current fold: existing folds at this level before the
            // current one may need to be deleted or truncated.
            if fp.is_none()
                && (lvl != level
                    || flp.lnum_save >= bot
                    || flp.start != 0
                    || flp.had_end <= MAX_LEVEL
                    || flp.lnum == linecount)
            {
                // Remove or update folds that have lines between startlnum and firstlnum.
                loop {
                    // Whether this fold may be concatenated with a previous one that touches it.
                    let concat = if flp.start != 0 || flp.had_end <= MAX_LEVEL {
                        0
                    } else {
                        1
                    };
                    // Find an existing fold to re-use: one that includes `startlnum`, or one that ends just before it or starts after.
                    let gap = self.fg(path);
                    let len = gap.len();
                    let mut cond = false;
                    let mut f = 0;
                    if len > 0 {
                        match fold_find(gap, startlnum) {
                            Ok(i) => {
                                f = i;
                                cond = true;
                            }
                            Err(i) => f = i,
                        }
                        if !cond && f < len && gap[f].top <= firstlnum {
                            cond = true;
                        }
                        if !cond {
                            match fold_find(gap, firstlnum - concat) {
                                Ok(i) => {
                                    f = i;
                                    cond = true;
                                }
                                Err(i) => f = i,
                            }
                        }
                        if !cond
                            && f < len
                            && ((lvl < level && gap[f].top < flp.lnum)
                                || (lvl >= level && gap[f].top <= flp.lnum_save))
                        {
                            cond = true;
                        }
                        fp = Some(f);
                    }
                    if cond {
                        let mut fpi = f;
                        let (ftop, flen) = (gap[fpi].top, gap[fpi].len);
                        if ftop + flen + concat > firstlnum {
                            // Use the existing fold for the new fold. If it starts before where we started looking, extend it. If it
                            // starts at another line, the nested folds keep their position (their `top` is relative).
                            if ftop == firstlnum {
                                // A fold beginning exactly where we want one.
                            } else if ftop >= startlnum {
                                let mut p: Vec<usize> = path.to_vec();
                                p.push(fpi);
                                if ftop > firstlnum {
                                    // The start of this fold moves up: the nested folds move down.
                                    mark_adjust_rec(
                                        self.fg(&p),
                                        0,
                                        MAXLNUM,
                                        ftop - firstlnum,
                                        0,
                                        false,
                                    );
                                } else {
                                    // The fold moves down: the nested folds move relatively up.
                                    mark_adjust_rec(
                                        self.fg(&p),
                                        0,
                                        firstlnum - ftop - 1,
                                        MAXLNUM,
                                        ftop - firstlnum,
                                        false,
                                    );
                                }
                                let gap = self.fg(path);
                                gap[fpi].len += gap[fpi].top - firstlnum;
                                gap[fpi].top = firstlnum;
                                gap[fpi].small.set(Small::Maybe);
                                set_fold_changed();
                            } else if (flp.start != 0 && lvl == level) || firstlnum != startlnum {
                                // The fold spanned from above `startlnum` to below `firstlnum`; it is valid above `startlnum` but
                                // now has a break: split it, in the nested folds too.
                                let (breakstart, breakend) = if firstlnum != startlnum {
                                    (startlnum, firstlnum)
                                } else {
                                    (flp.lnum, flp.lnum)
                                };
                                let mut p: Vec<usize> = path.to_vec();
                                p.push(fpi);
                                fold_remove(self.fg(&p), breakstart - ftop, breakend - ftop);
                                fold_split(self.fg(path), fpi, breakstart, breakend - 1);
                                fpi += 1;
                                fp = Some(fpi);
                                // Marker, expr and syntax: continue until the end of the fold is found.
                                if continues {
                                    finish = true;
                                }
                            }
                            let gap = self.fg(path);
                            if gap[fpi].top == startlnum && concat != 0 && fpi != 0 {
                                let (prev_top, prev_len) = (gap[fpi - 1].top, gap[fpi - 1].len);
                                if prev_top + prev_len == gap[fpi].top {
                                    merge_folds(gap, fpi - 1, fpi);
                                    fpi -= 1;
                                    fp = Some(fpi);
                                }
                            }
                            break;
                        }
                        let gap = self.fg(path);
                        if gap[fpi].top >= startlnum {
                            // A fold that starts at or after `startlnum` and stops before the new fold is deleted; look for the next.
                            gap.remove(fpi);
                        } else {
                            // A fold with some lines above `startlnum` stops just above it.
                            gap[fpi].len = startlnum - gap[fpi].top;
                            let fl = gap[fpi].len;
                            let mut p: Vec<usize> = path.to_vec();
                            p.push(fpi);
                            mark_adjust_rec(self.fg(&p), fl, MAXLNUM, MAXLNUM, 0, false);
                            set_fold_changed();
                        }
                    } else {
                        // Insert a new fold.
                        let gap = self.fg(path);
                        let i = if gap.is_empty() { 0 } else { f };
                        gap.insert(
                            i,
                            Fold {
                                top: firstlnum,
                                len: bot - firstlnum + 1,
                                nested: Vec::new(),
                                flags: FD_OPEN,
                                small: Cell::new(Small::Maybe),
                            },
                        );
                        // The new fold continues until `bot`, unless the end is found earlier. When the containing fold is open the new
                        // one is open; the first fold depends on the containing fold, any other is closed if the one above it is.
                        if topflags == FD_OPEN {
                            self.win.fold.manual = true;
                            self.fg(path)[i].flags = FD_OPEN;
                        } else if i == 0 {
                            self.fg(path)[i].flags = topflags;
                            if topflags != FD_LEVEL {
                                self.win.fold.manual = true;
                            }
                        } else {
                            let above = self.fg(path)[i - 1].flags;
                            self.fg(path)[i].flags = above;
                        }
                        fp = Some(i);
                        if continues {
                            finish = true;
                        }
                        set_fold_changed();
                        break;
                    }
                }
            }
            if lvl < level || flp.lnum > linecount {
                // A line with a lower fold level: this fold ends just above `flp.lnum`.
                break;
            }
            // The fold includes the line `flp.lnum` and `flp.lnum_save`.
            if lvl > level && fp.is_some() {
                // A nested fold: at least one line is done (can happen when `finish` is set).
                let fpi = fp.unwrap_or(0);
                bot = bot.max(flp.lnum);
                // The line numbers in the nested fold are relative to the start of this fold.
                let (ftop, fflags) = {
                    let f = &self.fg(path)[fpi];
                    (f.top, f.flags)
                };
                flp.lnum = flp.lnum_save - ftop;
                flp.off += ftop;
                let mut p: Vec<usize> = path.to_vec();
                p.push(fpi);
                bot =
                    self.iems_recurse(&p, level + 1, startlnum2 - ftop, flp, g, bot - ftop, fflags);
                let ftop = self.fg(path)[fpi].top;
                flp.lnum += ftop;
                flp.lnum_save += ftop;
                flp.off -= ftop;
                bot += ftop;
                startlnum2 = flp.lnum;
                // This fold may end at the same line, so `flp.lnum` is not incremented.
            } else {
                // The level of the next line; lines with an undefined level are skipped to find the one after them. The last line of
                // the file always has a valid level.
                flp.lnum = flp.lnum_save;
                let ll = flp.lnum + 1;
                loop {
                    // The previous level is available to `foldlevel()`.
                    self.win.fold.prev_lnum = flp.lnum;
                    self.win.fold.prev_lnum_lvl = flp.lvl;
                    flp.lnum += 1;
                    if flp.lnum > linecount {
                        break;
                    }
                    flp.lvl = flp.lvl_next;
                    self.fold_getlevel(g, flp);
                    if flp.lvl >= 0 || flp.had_end <= MAX_LEVEL {
                        break;
                    }
                }
                self.win.fold.prev_lnum = 0;
                if flp.lnum > linecount {
                    break;
                }
                // `lnum_save` is the line that was used to get the level, `lnum` the next line.
                flp.lnum_save = flp.lnum;
                flp.lnum = ll;
            }
        }
        let Some(mut fpi) = fp else { return bot };
        // Here: `lvl < level` (the fold ends just above `flp.lnum`) or `lvl >= level` (the fold continues below `bot`). The fold
        // extends at least until `lnum`.
        let gap = self.fg(path);
        if gap[fpi].len < flp.lnum - gap[fpi].top {
            gap[fpi].len = flp.lnum - gap[fpi].top;
            gap[fpi].small.set(Small::Maybe);
            set_fold_changed();
        } else if gap[fpi].top + gap[fpi].len > linecount {
            // Running into the end of the buffer (the last line was deleted).
            gap[fpi].len = linecount - gap[fpi].top + 1;
        }
        // Delete the contained folds from the end of the last one found until where we stopped looking.
        let ftop = gap[fpi].top;
        fold_remove(&mut gap[fpi].nested, startlnum2 - ftop, flp.lnum - 1 - ftop);
        if lvl < level {
            // The end of the fold: its length is updated when it got shorter.
            let (ftop, flen) = (gap[fpi].top, gap[fpi].len);
            if flen != flp.lnum - ftop {
                if ftop + flen - 1 > bot {
                    // The fold continued below `bot`.
                    if continues {
                        // Truncate the fold and make sure the lines it included are processed again.
                        bot = ftop + flen - 1;
                        gap[fpi].len = flp.lnum - ftop;
                    } else {
                        // Indent: split the fold to create a new one below `bot`.
                        fold_split(gap, fpi, flp.lnum, bot);
                    }
                } else {
                    gap[fpi].len = flp.lnum - ftop;
                }
                set_fold_changed();
            }
        }
        // Delete the following folds that end before the current line.
        loop {
            let gap = self.fg(path);
            let i2 = fpi + 1;
            if i2 >= gap.len() || gap[i2].top > flp.lnum {
                break;
            }
            if gap[i2].top + gap[i2].len > flp.lnum {
                if gap[i2].top < flp.lnum {
                    // Make the fold that includes `lnum` start at `lnum`.
                    let (t2, mut p) = (gap[i2].top, path.to_vec());
                    p.push(i2);
                    mark_adjust_rec(
                        self.fg(&p),
                        0,
                        flp.lnum - t2 - 1,
                        MAXLNUM,
                        t2 - flp.lnum,
                        false,
                    );
                    let gap = self.fg(path);
                    gap[i2].len -= flp.lnum - t2;
                    gap[i2].top = flp.lnum;
                    set_fold_changed();
                }
                if lvl >= level {
                    // Merge the new fold with the existing fold that follows.
                    merge_folds(self.fg(path), fpi, i2);
                }
                break;
            }
            set_fold_changed();
            gap.remove(i2);
        }
        let _ = &mut fpi;
        // The lines that were inspected might be further down than asked for.
        bot.max(flp.lnum - 1)
    }

    /// The level of a line: `foldlevelIndent`, `foldlevelExpr`, `foldlevelMarker` and `foldlevelDiff` (`foldlevelSyntax` is the tree-sitter levels, see `syntax/folds.rs`).
    fn fold_getlevel(&mut self, g: Getter, flp: &mut FLine) {
        match g {
            Getter::Indent => self.foldlevel_indent(flp),
            Getter::Expr => self.foldlevel_expr(flp),
            Getter::Marker => self.foldlevel_marker(flp),
            Getter::Diff => flp.lvl = i64::from(self.diff_infold(flp.lnum + flp.off)),
        }
    }

    /// `foldlevelIndent`: the indent of the line divided by 'shiftwidth', -1 for a line the level of which depends on the ones around.
    fn foldlevel_indent(&mut self, flp: &mut FLine) {
        let lnum = flp.lnum + flp.off;
        let line = self.buf.doc.text().line(lnum as usize - 1).to_string();
        let s = line.trim_start_matches([' ', '\t']);
        let nlines = self.line_count() as i64;
        // An empty line or one that starts with a char of 'foldignore': the level depends on the surrounding lines; the first and the
        // last line can't be undefined.
        if s.is_empty()
            || self
                .win
                .opts
                .fold
                .ignore
                .as_bytes()
                .contains(&s.as_bytes()[0])
        {
            flp.lvl = if lnum == 1 || lnum == nlines { 0 } else { -1 };
        } else {
            let blanks = &line[..line.len() - s.len()];
            flp.lvl = (self.buf.opts.indent_width(blanks) / self.buf.opts.sw_value().max(1)) as i64;
        }
        flp.lvl = flp.lvl.min(self.win.opts.fold.nestmax.max(0));
    }

    /// `foldlevelMarker`: the markers of the line. `flp.lvl` is the level of the previous line.
    fn foldlevel_marker(&mut self, flp: &mut FLine) {
        let start_lvl = flp.lvl;
        let marker = self.win.opts.fold.marker.clone();
        let (fstart, fend) = marker.split_once(',').unwrap_or((marker.as_str(), ""));
        // Default: no start found, the next level is the one of this line.
        flp.start = 0;
        flp.lvl_next = flp.lvl;
        let line = self
            .buf
            .doc
            .text()
            .line((flp.lnum + flp.off) as usize - 1)
            .to_string();
        let mut s = line.as_str();
        let atoi = |s: &str| -> i64 {
            s.bytes().take_while(u8::is_ascii_digit).fold(0i64, |n, d| {
                n.saturating_mul(10).saturating_add(i64::from(d - b'0'))
            })
        };
        while !s.is_empty() {
            if !fstart.is_empty() && s.starts_with(fstart) {
                // A start marker: set the level.
                s = &s[fstart.len()..];
                if s.as_bytes().first().is_some_and(u8::is_ascii_digit) {
                    let n = atoi(s);
                    if n > 0 {
                        flp.lvl = n;
                        flp.lvl_next = n;
                        flp.start = (n - start_lvl).max(1);
                    }
                } else {
                    flp.lvl += 1;
                    flp.lvl_next += 1;
                    flp.start += 1;
                }
            } else if !fend.is_empty() && s.starts_with(fend) {
                // An end marker: set the next level.
                s = &s[fend.len()..];
                if s.as_bytes().first().is_some_and(u8::is_ascii_digit) {
                    let n = atoi(s);
                    if n > 0 {
                        flp.lvl = n;
                        flp.lvl_next = n - 1;
                        // Never start a fold with an end marker.
                        flp.lvl_next = flp.lvl_next.min(start_lvl);
                    }
                } else {
                    flp.lvl_next -= 1;
                }
            } else {
                let c = s.chars().next().map_or(1, char::len_utf8);
                s = &s[c..];
            }
        }
        // The level can't go negative: a start marker is missing.
        flp.lvl_next = flp.lvl_next.max(0);
    }

    /// `foldlevelExpr`: the level `'foldexpr'` gives for the line (`v:lnum`), with the special values: `a1` add, `s1` subtract, `>1` start
    /// a fold of that level, `<1` end it, `=` no change, `-1` undefined.
    fn foldlevel_expr(&mut self, flp: &mut FLine) {
        let lnum = flp.lnum + flp.off;
        let syntax = self.win.opts.fold.is_syntax();
        if !syntax {
            self.vim_vars
                .borrow_mut()
                .insert("lnum".into(), Value::Int(lnum));
        }
        flp.start = 0;
        flp.had_end = flp.end;
        flp.end = MAX_LEVEL + 1;
        if lnum <= 1 {
            flp.lvl = 0;
        }
        let (n, c) = if syntax {
            let (n, starts) = self.syntax_foldexpr(lnum);
            (n, starts.then_some('>'))
        } else {
            self.eval_foldexpr()
        };
        match c {
            // "a1", "a2", ..: add to the fold level.
            Some('a') => {
                if flp.lvl >= 0 {
                    flp.lvl += n;
                    flp.lvl_next = flp.lvl;
                }
                flp.start = n;
            }
            // "s1", "s2", ..: subtract from the fold level.
            Some('s') => {
                if flp.lvl >= 0 {
                    flp.lvl_next = if n > flp.lvl { 0 } else { flp.lvl - n };
                    flp.end = flp.lvl_next + 1;
                }
            }
            // ">1", ">2", ..: start a fold with a certain level.
            Some('>') => {
                flp.lvl = n;
                flp.lvl_next = n;
                flp.start = 1;
            }
            // "<1", "<2", ..: end a fold with a certain level. The next level must not exceed the level of the current fold.
            Some('<') => {
                flp.lvl_next = flp.lvl.min(n - 1);
                flp.end = n;
            }
            // "=": no change in level.
            Some('=') => flp.lvl_next = flp.lvl,
            // "-1", "0", "1", ..: set the fold level.
            _ => {
                // A negative level uses the current level for the next line, so that "a1" works there.
                flp.lvl_next = if n < 0 { flp.lvl } else { n };
                flp.lvl = n;
            }
        }
        // If the level is unknown for the first or the last line in the file, use level 0.
        if flp.lvl < 0 {
            if lnum <= 1 {
                flp.lvl = 0;
                flp.lvl_next = 0;
            }
            if lnum == self.line_count() as i64 {
                flp.lvl_next = 0;
            }
        }
    }

    /// `eval_foldexpr`: the value of 'foldexpr' as a number and the special char before it, if any.
    fn eval_foldexpr(&mut self) -> (i64, Option<char>) {
        let arg = self
            .win
            .opts
            .fold
            .expr
            .trim_start_matches([' ', '\t'])
            .to_string();
        // `eval_foldexpr`: `emsg_off`, errors are given only as 'debug' asks.
        self.scripts.emsg_off += 1;
        let r = self.eval0(&arg).0;
        if let Err(m) = &r {
            self.error(m.clone());
        }
        self.scripts.emsg_off -= 1;
        let Ok(v) = r else {
            return (0, None);
        };
        match v {
            Value::Int(n) => (n, None),
            Value::Str(s) => {
                let mut it = s.as_ref();
                let mut c = None;
                if let Some(first) = it.chars().next()
                    && !first.is_ascii_digit()
                    && first != '-'
                {
                    c = Some(first);
                    it = &it[first.len_utf8()..];
                }
                // `atol`: blanks, a sign and digits.
                let t = it.trim_start_matches([' ', '\t', '\n', '\r', '\x0b', '\x0c']);
                let (neg, digits) = match t.as_bytes().first() {
                    Some(b'-') => (true, &t[1..]),
                    Some(b'+') => (false, &t[1..]),
                    _ => (false, t),
                };
                let n = digits
                    .bytes()
                    .take_while(u8::is_ascii_digit)
                    .fold(0i64, |n, d| {
                        n.saturating_mul(10).saturating_add(i64::from(d - b'0'))
                    });
                (if neg { -n } else { n }, c)
            }
            _ => (0, None),
        }
    }
}

/// `foldMerge`: the fold `i2` of the array is joined to the fold `i1`, which comes before it.
fn merge_folds(gap: &mut Vec<Fold>, i1: usize, i2: usize) {
    let fp2 = gap.remove(i2);
    merge_into(&mut gap[i1], fp2);
    set_fold_changed();
}

fn merge_into(fp1: &mut Fold, fp2: Fold) {
    let Fold {
        len: len2,
        nested: mut gap2,
        ..
    } = fp2;
    // If the last nested fold in `fp1` touches the first nested fold in `fp2`, merge them recursively.
    if let (Ok(i3), Ok(i4)) = (fold_find(&fp1.nested, fp1.len - 1), fold_find(&gap2, 0)) {
        let f4 = gap2.remove(i4);
        merge_into(&mut fp1.nested[i3], f4);
    }
    // Move the nested folds in `fp2` to the end of `fp1`.
    for mut f in gap2 {
        f.top += fp1.len;
        fp1.nested.push(f);
    }
    fp1.len += len2;
}

/// `setSmallMaybe`: the size of every fold must be looked at again.
fn set_small_maybe(gap: &mut [Fold]) {
    for f in gap {
        f.small.set(Small::Maybe);
        set_small_maybe(&mut f.nested);
    }
}
