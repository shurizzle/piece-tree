//! Folds: `fold.c` of Neovim.
//!
//! Line numbers here are Neovim's (from 1) and `i64`, as the C code is followed line by line. A window keeps a tree of folds
//! (`w_folds`): `top` of a nested fold is relative to the fold that holds it. The editor wrappers (`Editor::has_folding`...)
//! live in `fold_cmds.rs`.

use std::cell::Cell;

thread_local! {
    /// `fold_changed`: a fold was made, moved or taken away since `foldUpdateIEMS` started (`fold.c` keeps it in a static).
    pub(super) static FOLD_CHANGED: Cell<bool> = const { Cell::new(false) };
}

/// `fold_changed = true`.
pub(super) fn set_fold_changed() {
    FOLD_CHANGED.with(|c| c.set(true));
}

/// `MAXLNUM`.
pub(super) const MAXLNUM: i64 = i32::MAX as i64;

/// `fd_flags`: the fold is open (nested ones can be closed), closed, or depends on `'foldlevel'` (nested folds too).
pub(super) const FD_OPEN: u8 = 0;
pub(super) const FD_CLOSED: u8 = 1;
pub(super) const FD_LEVEL: u8 = 2;

/// `done` of `setManualFold`: a fold was closed or opened, a fold was found.
pub(super) const DONE_NOTHING: u8 = 0;
pub(super) const DONE_ACTION: u8 = 1;
pub(super) const DONE_FOLD: u8 = 2;

/// `fd_small`: whether the fold is smaller than `'foldminlines'` (`kNone` applies to the nested folds too).
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub(super) enum Small {
    Yes,
    No,
    Maybe,
}

/// `fold_T`.
#[derive(Clone, Debug)]
pub(super) struct Fold {
    /// First line of the fold; of a nested fold relative to its parent.
    pub top: i64,
    pub len: i64,
    pub nested: Vec<Fold>,
    pub flags: u8,
    /// Worked out when a fold is looked at (`check_closed`), so it is behind a `Cell`.
    pub small: Cell<Small>,
}

/// The fold state of a window (`w_folds`, `w_fold_manual`, `w_foldinvalid`).
#[derive(Clone, Debug, Default)]
pub(super) struct FoldState {
    pub folds: Vec<Fold>,
    /// Some fold was opened or closed by hand, so `'foldlevel'` does not decide for it any more.
    pub manual: bool,
    /// The folds must be worked out again before they are used (`w_foldinvalid`); a `Cell`, as the `checkupdate` of a read that has
    /// nothing to work out (Insert mode, manual folds) clears it.
    pub invalid: Cell<bool>,
    /// `invalid_top` and `invalid_bot` of `foldUpdateIEMS`: while the folds are updated the levels of the lines between them are
    /// undefined (0 when no update runs).
    pub invalid_top: i64,
    pub invalid_bot: i64,
    /// The line the update was asking the level of, and the level it has (`prev_lnum`, `prev_lnum_lvl`).
    pub prev_lnum: i64,
    pub prev_lnum_lvl: i64,
}

/// The window-local fold options (`w_p_fen`, `w_p_fdl`, `w_p_fdm`, `w_p_fml`, `w_p_fdn`, `w_p_fmr`, `w_p_fdi`, `w_p_fde`, `w_p_fdt`,
/// `w_p_fdc`).
#[derive(Clone, PartialEq, Eq, Debug)]
pub struct FoldOpts {
    pub enable: bool,
    pub level: i64,
    pub method: String,
    pub minlines: i64,
    pub nestmax: i64,
    pub marker: String,
    pub ignore: String,
    pub expr: String,
    pub text: String,
    pub column: String,
    /// 'signcolumn': not a fold option, but a window option that travels with them.
    pub signcolumn: String,
    /// 'statuscolumn' (window-local): kept here with the other options of the columns before the text.
    pub statuscolumn: String,
    /// 'eventignorewin' (window-local): travels with the window options here.
    pub eventignorewin: String,
    /// 'lhistory' (window-local): the location lists the window keeps.
    pub lhistory: i64,
}

impl Default for FoldOpts {
    fn default() -> Self {
        Self {
            enable: true,
            level: 0,
            method: "manual".into(),
            minlines: 1,
            nestmax: 20,
            marker: "{{{,}}}".into(),
            ignore: "#".into(),
            expr: "0".into(),
            text: "foldtext()".into(),
            column: "0".into(),
            signcolumn: "auto".into(),
            statuscolumn: String::new(),
            eventignorewin: String::new(),
            lhistory: 10,
        }
    }
}

impl FoldOpts {
    /// `foldmethodIsManual`.
    pub(super) fn is_manual(&self) -> bool {
        self.method == "manual"
    }
    pub(super) fn is_indent(&self) -> bool {
        self.method == "indent"
    }
    pub(super) fn is_expr(&self) -> bool {
        self.method == "expr"
    }
    pub(super) fn is_marker(&self) -> bool {
        self.method == "marker"
    }
    pub(super) fn is_syntax(&self) -> bool {
        self.method == "syntax"
    }
    pub(super) fn is_diff(&self) -> bool {
        self.method == "diff"
    }
}

/// What the fold code asks of its window: the options and the height of a line.
pub(super) struct FoldEnv<'a> {
    pub fdl: i64,
    pub fml: i64,
    pub nlines: i64,
    /// `plines_win_nofold`: the rows of line `lnum` ignoring folds and `'wrap'`.
    pub plines: &'a dyn Fn(i64) -> i64,
}

/// `foldinfo_T`.
#[derive(Clone, Copy, Default, Debug, PartialEq, Eq)]
pub(super) struct FoldInfo {
    pub level: i64,
    pub low_level: i64,
    pub lnum: i64,
    /// Number of folded lines from `lnum`, 0 when the line is not folded.
    pub lines: i64,
}

/// `foldFind`: the index of the fold of `gap` that holds `lnum` (`Ok`), or of the first fold below it, which can be one past the
/// end (`Err`).
pub(super) fn fold_find(gap: &[Fold], lnum: i64) -> Result<usize, usize> {
    let (mut low, mut high) = (0i64, gap.len() as i64 - 1);
    while low <= high {
        let i = (low + high) / 2;
        let f = &gap[i as usize];
        if f.top > lnum {
            high = i - 1;
        } else if f.top + f.len <= lnum {
            low = i + 1;
        } else {
            return Ok(i as usize);
        }
    }
    Err(low as usize)
}

/// `check_closed`: whether fold `fp` is closed, and the state to check the folds it holds.
pub(super) fn check_closed(
    env: &FoldEnv,
    fp: &Fold,
    use_level: &mut bool,
    level: i64,
    maybe_small: &mut bool,
    lnum_off: i64,
) -> bool {
    let mut closed = false;
    // If the flag is `FD_LEVEL` this fold and all folds it contains depend on 'foldlevel'.
    if *use_level || fp.flags == FD_LEVEL {
        *use_level = true;
        if level >= env.fdl {
            closed = true;
        }
    } else if fp.flags == FD_CLOSED {
        closed = true;
    }
    // A small fold isn't closed anyway.
    if fp.small.get() == Small::Maybe {
        *maybe_small = true;
    }
    if closed {
        if *maybe_small {
            fp.small.set(Small::Maybe);
        }
        check_small(env, fp, lnum_off);
        if fp.small.get() == Small::Yes {
            closed = false;
        }
    }
    closed
}

/// `checkSmall`: updates `fd_small` of `fp`.
fn check_small(env: &FoldEnv, fp: &Fold, lnum_off: i64) {
    if fp.small.get() != Small::Maybe {
        return;
    }
    // Mark any nested folds to maybe-small.
    for n in &fp.nested {
        n.small.set(Small::Maybe);
    }
    if fp.len > env.fml {
        fp.small.set(Small::No);
    } else {
        let mut count = 0;
        for n in 0..fp.len {
            count += (env.plines)(fp.top + lnum_off + n);
            if count > env.fml {
                fp.small.set(Small::No);
                return;
            }
        }
        fp.small.set(Small::Yes);
    }
}

impl FoldState {
    /// `hasFoldingWin` without the cache of displayed lines: the first and last line of the closed fold that holds `lnum`, and the fold
    /// info (`infop`).
    pub fn has_folding(&self, env: &FoldEnv, lnum: i64) -> (Option<(i64, i64)>, FoldInfo) {
        let (mut first, mut last) = (0i64, 0i64);
        let (mut lnum_rel, mut level, mut low_level) = (lnum, 0i64, 0i64);
        let (mut maybe_small, mut use_level, mut had_folded) = (false, false, false);
        let mut gap: &[Fold] = &self.folds;
        while let Ok(i) = fold_find(gap, lnum_rel) {
            let fp = &gap[i];
            // Remember lowest level of fold that starts in `lnum`.
            if lnum_rel == fp.top && low_level == 0 {
                low_level = level + 1;
            }
            first += fp.top;
            last += fp.top;
            had_folded = check_closed(
                env,
                fp,
                &mut use_level,
                level,
                &mut maybe_small,
                lnum - lnum_rel,
            );
            if had_folded {
                last += fp.len - 1;
                break;
            }
            // Fold found, but it's open: check nested folds, the line number relative to the containing fold.
            gap = &fp.nested;
            lnum_rel -= fp.top;
            level += 1;
        }
        if !had_folded {
            return (
                None,
                FoldInfo {
                    level,
                    lnum: lnum - lnum_rel,
                    low_level: if low_level == 0 { level } else { low_level },
                    lines: 0,
                },
            );
        }
        last = last.min(env.nlines);
        let info = FoldInfo {
            level: level + 1,
            lnum: first,
            low_level: if low_level == 0 { level + 1 } else { low_level },
            lines: last - lnum + 1,
        };
        (Some((first, last)), info)
    }

    /// `foldLevelWin`: the fold level at `lnum`.
    pub fn level_at(&self, lnum: i64) -> i64 {
        let (mut lnum_rel, mut level) = (lnum, 0);
        let mut gap: &[Fold] = &self.folds;
        while let Ok(i) = fold_find(gap, lnum_rel) {
            lnum_rel -= gap[i].top;
            gap = &gap[i].nested;
            level += 1;
        }
        level
    }

    /// `getDeepestNesting`.
    pub fn deepest_nesting(&self) -> i64 {
        fn rec(gap: &[Fold]) -> i64 {
            gap.iter().map(|f| rec(&f.nested) + 1).max().unwrap_or(0)
        }
        rec(&self.folds)
    }
}

/// The fold at `path` (indexes from the root).
pub(super) fn node<'a>(folds: &'a [Fold], path: &[usize]) -> &'a Fold {
    let mut f = &folds[path[0]];
    for &i in &path[1..] {
        f = &f.nested[i];
    }
    f
}

pub(super) fn node_mut<'a>(folds: &'a mut [Fold], path: &[usize]) -> &'a mut Fold {
    let mut f = &mut folds[path[0]];
    for &i in &path[1..] {
        f = &mut f.nested[i];
    }
    f
}

/// The array of folds that holds the children of the fold at `path` (the root when it is empty).
pub(super) fn gap_mut<'a>(folds: &'a mut Vec<Fold>, path: &[usize]) -> &'a mut Vec<Fold> {
    let mut g = folds;
    for &i in path {
        g = &mut g[i].nested;
    }
    g
}

/// `foldOpenNested`: opens all nested folds of `fpr` recursively.
fn open_nested(fpr: &mut Fold) {
    for f in &mut fpr.nested {
        open_nested(f);
        f.flags = FD_OPEN;
    }
}

/// What `setManualFoldWin` found.
pub(super) struct ManualResult {
    /// The line number of the next line that could be closed; only valid when opening.
    pub next: i64,
    pub done: u8,
    pub found_fold: bool,
}

impl FoldState {
    /// `setManualFoldWin`: opens or closes the fold that holds `lnum`. The caller gives `E490` when nothing was found and it has no
    /// `donep`, and redraws when `done & DONE_ACTION`.
    pub fn set_manual_fold(
        &mut self,
        fdl: i64,
        lnum: i64,
        opening: bool,
        recurse: bool,
    ) -> ManualResult {
        let (mut lnum, mut off, mut level) = (lnum, 0i64, 0i64);
        let (mut use_level, mut found_fold) = (false, false);
        let (mut next, mut done) = (MAXLNUM, 0u8);
        let mut path: Vec<usize> = Vec::new();
        let mut found: Option<Vec<usize>> = None;
        loop {
            let gap: &[Fold] = if path.is_empty() {
                &self.folds
            } else {
                &node(&self.folds, &path).nested
            };
            let i = match fold_find(gap, lnum) {
                Ok(i) => i,
                Err(low) => {
                    // If there is a following fold, continue there next time.
                    if low < gap.len() {
                        next = gap[low].top + off;
                    }
                    break;
                }
            };
            // `lnum` is inside this fold.
            found_fold = true;
            if i + 1 < gap.len() {
                next = gap[i + 1].top + off;
            }
            path.push(i);
            let fp = node_mut(&mut self.folds, &path);
            // Change from level-dependent folding to manual.
            if use_level || fp.flags == FD_LEVEL {
                use_level = true;
                fp.flags = if level >= fdl { FD_CLOSED } else { FD_OPEN };
                for n in &mut fp.nested {
                    n.flags = FD_LEVEL;
                }
            }
            // Simple case: close recursively means closing the fold.
            if !opening && recurse {
                if fp.flags != FD_CLOSED {
                    done |= DONE_ACTION;
                    fp.flags = FD_CLOSED;
                }
            } else if fp.flags == FD_CLOSED {
                // When opening, open topmost closed fold.
                if opening {
                    fp.flags = FD_OPEN;
                    done |= DONE_ACTION;
                    if recurse {
                        open_nested(fp);
                    }
                }
                break;
            }
            // The fold is open, check nested folds.
            found = Some(path.clone());
            lnum -= fp.top;
            off += fp.top;
            level += 1;
        }
        if found_fold {
            // When closing and not recurse, close deepest open fold.
            if !opening && let Some(p) = found {
                node_mut(&mut self.folds, &p).flags = FD_CLOSED;
                done |= DONE_ACTION;
            }
            self.manual = true;
            done |= DONE_FOLD;
        }
        ManualResult {
            next,
            done,
            found_fold,
        }
    }

    /// `newFoldLevelWin` (the part before `changed_window_setting`): the first level of folds depends on `'foldlevel'` again.
    pub fn new_fold_level(&mut self) {
        if self.manual {
            for f in &mut self.folds {
                f.flags = FD_LEVEL;
            }
            self.manual = false;
        }
    }

    /// `checkCloseRec`: applies `'foldlevel'` to the manually opened folds that do not hold `lnum`.
    pub fn check_close(&mut self, lnum: i64, level: i64) -> bool {
        fn rec(gap: &mut [Fold], lnum: i64, level: i64) -> bool {
            let mut ret = false;
            for f in gap {
                // Only manually opened folds may need to be closed.
                if f.flags == FD_OPEN {
                    if level <= 0 && (lnum < f.top || lnum >= f.top + f.len) {
                        f.flags = FD_LEVEL;
                        ret = true;
                    } else {
                        ret |= rec(&mut f.nested, lnum - f.top, level - 1);
                    }
                }
            }
            ret
        }
        rec(&mut self.folds, lnum, level)
    }

    /// `foldCreate` for a method that keeps its folds in the array (not `marker`): the new fold from `start` to `end`, closed.
    pub fn create(&mut self, fdl: i64, start: i64, end: i64) {
        let (mut start_rel, mut end_rel) = (start, end);
        let (mut use_level, mut closed, mut level) = (false, false, 0i64);
        // Find the place to insert the new fold.
        let mut path: Vec<usize> = Vec::new();
        let mut i = 0;
        if !self.folds.is_empty() {
            loop {
                let gap: &[Fold] = if path.is_empty() {
                    &self.folds
                } else {
                    &node(&self.folds, &path).nested
                };
                match fold_find(gap, start_rel) {
                    Err(low) => {
                        i = low;
                        break;
                    }
                    Ok(j) => {
                        i = j;
                        let fp = &gap[j];
                        if fp.top + fp.len > end_rel {
                            // The new fold is completely inside this fold: go one level deeper.
                            start_rel -= fp.top;
                            end_rel -= fp.top;
                            if use_level || fp.flags == FD_LEVEL {
                                use_level = true;
                                if level >= fdl {
                                    closed = true;
                                }
                            } else if fp.flags == FD_CLOSED {
                                closed = true;
                            }
                            level += 1;
                            path.push(j);
                        } else {
                            // This fold and the new fold overlap: insert here and move some folds inside the new fold.
                            break;
                        }
                    }
                }
            }
            if gap_mut(&mut self.folds, &path).is_empty() {
                i = 0;
            }
        }
        let gap = gap_mut(&mut self.folds, &path);
        // Count the number of folds that will be contained in the new fold.
        let mut cont = 0usize;
        while i + cont < gap.len() {
            if gap[i + cont].top > end_rel {
                break;
            }
            cont += 1;
        }
        let mut inner: Vec<Fold> = Vec::new();
        if cont > 0 {
            // If the first fold starts before the new fold, let the new fold start there. Otherwise the existing fold would change.
            start_rel = start_rel.min(gap[i].top);
            // When the last contained fold isn't completely contained, adjust the end of the new fold.
            end_rel = end_rel.max(gap[i + cont - 1].top + gap[i + cont - 1].len - 1);
            inner = gap.drain(i..i + cont).collect();
            for f in &mut inner {
                f.top -= start_rel;
            }
        }
        gap.insert(
            i,
            Fold {
                top: start_rel,
                len: end_rel - start_rel + 1,
                nested: inner,
                flags: FD_CLOSED,
                small: Cell::new(Small::Maybe),
            },
        );
        path.push(i);
        // We want the new fold to be closed. If it would remain open because of using 'foldlevel', need to adjust `fd_flags` of the
        // containing folds.
        if use_level && !closed && level < fdl {
            self.set_manual_fold(fdl, start, false, false);
        }
        if !use_level {
            self.manual = true;
        }
        node_mut(&mut self.folds, &path).flags = FD_CLOSED;
        node_mut(&mut self.folds, &path).small.set(Small::Maybe);
    }

    /// `deleteFoldEntry`: deletes fold `idx` of the array at `gap_path`; with `recursive` the folds it holds go too, else they move
    /// one level up.
    pub fn delete_entry(&mut self, gap_path: &[usize], idx: usize, recursive: bool) {
        let gap = gap_mut(&mut self.folds, gap_path);
        if recursive || gap[idx].nested.is_empty() {
            gap.remove(idx);
        } else {
            let mut fp = gap.remove(idx);
            // Adjust `fd_top` and `fd_flags` for the moved folds.
            for n in &mut fp.nested {
                n.top += fp.top;
                if fp.flags == FD_LEVEL {
                    n.flags = FD_LEVEL;
                }
                if fp.small.get() == Small::Maybe {
                    n.small.set(Small::Maybe);
                }
            }
            let moved = fp.nested;
            let tail = gap.split_off(idx);
            gap.extend(moved);
            gap.extend(tail);
        }
    }

    /// `foldMoveTo` for one count: the line the cursor at `cursor` goes to (`cursor` when it stays). With `updown` false the start or
    /// end of the open fold the cursor is in (`[z`, `]z`); with `updown` true the fold at the same level above or below (`zk`, `zj`).
    pub fn move_target(&self, env: &FoldEnv, cursor: i64, updown: bool, forward: bool) -> i64 {
        let (mut lnum_off, mut level) = (0i64, 0i64);
        let (mut use_level, mut maybe_small, mut last) = (false, false, false);
        let mut lnum_found = cursor;
        let mut gap: &[Fold] = &self.folds;
        loop {
            // `fp` is an index that can be -1 (the fold above the first one) or `len` (past the last one).
            let fp: isize = match fold_find(gap, cursor - lnum_off) {
                Ok(i) => i as isize,
                Err(low) => {
                    if !updown || gap.is_empty() {
                        break;
                    }
                    // When moving up, consider a fold above the cursor; when moving down consider a fold below the cursor.
                    if forward {
                        if low >= gap.len() {
                            break;
                        }
                        // Don't look for contained folds, they will always move the cursor too far.
                        last = true;
                        low as isize - 1
                    } else {
                        if low == 0 {
                            break;
                        }
                        last = true;
                        low as isize
                    }
                }
            };
            if !last {
                // Check if this fold is closed.
                if check_closed(
                    env,
                    &gap[fp as usize],
                    &mut use_level,
                    level,
                    &mut maybe_small,
                    lnum_off,
                ) {
                    last = true;
                }
                // `[z` and `]z` stop at a closed fold.
                if last && !updown {
                    break;
                }
            }
            if updown {
                if forward {
                    // To the start of the next fold if there is one.
                    if ((fp + 1) as usize) < gap.len() {
                        let lnum = gap[(fp + 1) as usize].top + lnum_off;
                        if lnum > cursor {
                            lnum_found = lnum;
                        }
                    }
                } else if fp > 0 {
                    // To the end of the previous fold if there is one.
                    let p = &gap[fp as usize - 1];
                    let lnum = p.top + lnum_off + p.len - 1;
                    if lnum < cursor {
                        lnum_found = lnum;
                    }
                }
            } else {
                // An open fold found: the cursor goes to its start or end, then the nested folds are checked.
                let f = &gap[fp as usize];
                if forward {
                    let lnum = f.top + lnum_off + f.len - 1;
                    if lnum > cursor {
                        lnum_found = lnum;
                    }
                } else {
                    let lnum = f.top + lnum_off;
                    if lnum < cursor {
                        lnum_found = lnum;
                    }
                }
            }
            if last {
                break;
            }
            // Check the nested folds, if any.
            let f = &gap[fp as usize];
            lnum_off += f.top;
            gap = &f.nested;
            level += 1;
        }
        lnum_found
    }

    /// `foldMarkAdjust`: updates the line numbers of the folds for inserted and deleted lines. `insert_mode` is `State & MODE_INSERT`.
    pub fn mark_adjust(
        &mut self,
        mut line1: i64,
        mut line2: i64,
        amount: i64,
        amount_after: i64,
        insert_mode: bool,
    ) {
        // If deleting marks from line1 to line2, but not deleting all those lines, set line2 so that only deleted lines have their folds
        // removed.
        if amount == MAXLNUM && line2 >= line1 && line2 - line1 >= -amount_after {
            line2 = line1 - amount_after - 1;
        }
        if line2 < line1 {
            line2 = line1;
        }
        // If appending a line in Insert mode, it should be included in the fold just above the line.
        if insert_mode && amount == 1 && line2 == MAXLNUM {
            line1 -= 1;
        }
        mark_adjust_rec(
            &mut self.folds,
            line1,
            line2,
            amount,
            amount_after,
            insert_mode,
        );
    }
}

pub(super) fn mark_adjust_rec(
    gap: &mut Vec<Fold>,
    line1: i64,
    line2: i64,
    amount: i64,
    amount_after: i64,
    insert_mode: bool,
) {
    if gap.is_empty() {
        return;
    }
    // In Insert mode an inserted line at the top of a fold is considered part of the fold, otherwise it isn't.
    let top = if insert_mode && amount == 1 && line2 == MAXLNUM {
        line1 + 1
    } else {
        line1
    };
    // Find the fold containing or just below `line1`.
    let mut i = match fold_find(gap, line1) {
        Ok(i) | Err(i) => i,
    };
    // Adjust all folds below `line1` that are affected.
    while i < gap.len() {
        let last = gap[i].top + gap[i].len - 1;
        // 1. fold completely above line1: nothing to do
        if last < line1 {
            i += 1;
            continue;
        }
        // 6. fold below line2: only adjust for amount_after
        if gap[i].top > line2 {
            if amount_after == 0 {
                break;
            }
            gap[i].top += amount_after;
        } else if gap[i].top >= top && last <= line2 {
            // 4. fold completely contained in range
            if amount == MAXLNUM {
                // Deleting lines: delete the fold completely.
                gap.remove(i);
                continue;
            }
            gap[i].top += amount;
        } else if gap[i].top < top {
            // 2 or 3: need to correct nested folds too
            let fp_top = gap[i].top;
            mark_adjust_rec(
                &mut gap[i].nested,
                line1 - fp_top,
                line2 - fp_top,
                amount,
                amount_after,
                insert_mode,
            );
            if last <= line2 {
                // 2. fold contains line1, line2 is below fold
                if amount == MAXLNUM {
                    gap[i].len = line1 - fp_top;
                } else {
                    gap[i].len += amount;
                }
            } else {
                // 3. fold contains line1 and line2
                gap[i].len += amount_after;
            }
        } else {
            // 5. fold is below line1 and contains line2; need to correct nested folds too
            let fp_top = gap[i].top;
            if amount == MAXLNUM {
                mark_adjust_rec(
                    &mut gap[i].nested,
                    0,
                    line2 - fp_top,
                    amount,
                    amount_after + (fp_top - top),
                    insert_mode,
                );
                gap[i].len -= line2 - fp_top + 1;
                gap[i].top = line1;
            } else {
                mark_adjust_rec(
                    &mut gap[i].nested,
                    0,
                    line2 - fp_top,
                    amount,
                    amount_after - amount,
                    insert_mode,
                );
                gap[i].len += amount_after - amount;
                gap[i].top += amount;
            }
        }
        i += 1;
    }
}

fn fold_end(f: &Fold) -> i64 {
    f.top + f.len - 1
}

/// `truncate_fold`: the fold ends at line `end`.
fn truncate_fold(f: &mut Fold, end: i64) {
    let end = end + 1;
    fold_remove(&mut f.nested, end - f.top, MAXLNUM);
    f.len = end - f.top;
}

/// `foldSplit`: fold `i` continues below `bot`, so the part from `bot + 1` becomes a fold of its own.
pub(super) fn fold_split(gap: &mut Vec<Fold>, i: usize, top: i64, bot: i64) {
    let rel = bot + 1 - gap[i].top;
    let mut next = Fold {
        top: bot + 1,
        len: gap[i].len - rel,
        nested: Vec::new(),
        flags: gap[i].flags,
        small: Cell::new(Small::Maybe),
    };
    gap[i].small.set(Small::Maybe);
    // Nested folds below `bot` go to the new fold; the caller removed the ones between `top` and `bot`.
    let (Ok(k) | Err(k)) = fold_find(&gap[i].nested, rel);
    let mut moved = gap[i].nested.split_off(k);
    for m in &mut moved {
        m.top -= rel;
    }
    next.nested = moved;
    gap[i].len = top - gap[i].top;
    gap.insert(i + 1, next);
    set_fold_changed();
}

/// `foldRemove`: the lines `top` to `bot` are not in a fold any more.
pub(super) fn fold_remove(gap: &mut Vec<Fold>, top: i64, bot: i64) {
    if bot < top {
        return;
    }
    while !gap.is_empty() {
        // Find a fold that includes `top` or a following one.
        let found = fold_find(gap, top);
        let i = match found {
            Ok(i) | Err(i) => i,
        };
        if found.is_ok() && gap[i].top < top {
            // 2 or 3: need to delete nested folds.
            let ft = gap[i].top;
            fold_remove(&mut gap[i].nested, top - ft, bot - ft);
            if ft + gap[i].len - 1 > bot {
                // 3: need to split it.
                fold_split(gap, i, top, bot);
            } else {
                // 2: truncate the fold at `top`.
                gap[i].len = top - ft;
            }
            set_fold_changed();
            continue;
        }
        if i >= gap.len() || gap[i].top > bot {
            // 6: found a fold below `bot`, can stop looking.
            break;
        }
        if gap[i].top >= top {
            // Found an entry below top.
            set_fold_changed();
            if gap[i].top + gap[i].len - 1 > bot {
                // 5: make the fold that includes `bot` start below `bot`.
                let ft = gap[i].top;
                mark_adjust_rec(
                    &mut gap[i].nested,
                    0,
                    bot - ft,
                    MAXLNUM,
                    ft - bot - 1,
                    false,
                );
                gap[i].len -= bot - ft + 1;
                gap[i].top = bot + 1;
                break;
            }
            // 4: delete a completely contained fold.
            gap.remove(i);
        }
    }
}

fn reverse_order(gap: &mut [Fold], start: isize, end: isize) {
    let (mut s, mut e) = (start, end);
    while s < e {
        gap.swap(s as usize, e as usize);
        s += 1;
        e -= 1;
    }
}

/// `foldMoveRange`: the lines `line1` to `line2` move to below `dest` (`:move`).
pub(super) fn fold_move_range(gap: &mut [Fold], line1: i64, line2: i64, dest: i64) {
    let range_len = line2 - line1 + 1;
    let move_len = dest - line2;
    let mut fp;
    match fold_find(gap, line1 - 1) {
        Ok(i) => {
            let end = fold_end(&gap[i]);
            let t = gap[i].top;
            if end > dest {
                // 4: this fold does not change, but the nested folds move.
                fold_move_range(&mut gap[i].nested, line1 - t, line2 - t, dest - t);
                return;
            } else if end > line2 {
                // 3: remove nested folds between `line1` and `line2` and reduce the length of the fold.
                mark_adjust_rec(
                    &mut gap[i].nested,
                    line1 - t,
                    line2 - t,
                    MAXLNUM,
                    -range_len,
                    false,
                );
                gap[i].len -= range_len;
            } else {
                // 2: truncate the fold above `line1`.
                truncate_fold(&mut gap[i], line1 - 1);
            }
            // The next fold is treated as the first after `line1`.
            fp = i + 1;
        }
        Err(i) => fp = i,
    }
    if fp >= gap.len() || gap[fp].top > dest {
        // 10: no folds after `line1` and before `dest`.
        return;
    } else if gap[fp].top > line2 {
        while fp < gap.len() && fold_end(&gap[fp]) <= dest {
            // 9: shift up.
            gap[fp].top -= range_len;
            fp += 1;
        }
        if fp < gap.len() && gap[fp].top <= dest {
            // 8: truncated at `dest`, shift up.
            truncate_fold(&mut gap[fp], dest);
            gap[fp].top -= range_len;
        }
        return;
    } else if fold_end(&gap[fp]) > dest {
        // 7: remove nested folds and shrink.
        let t = gap[fp].top;
        mark_adjust_rec(
            &mut gap[fp].nested,
            line2 + 1 - t,
            dest - t,
            MAXLNUM,
            -move_len,
            false,
        );
        gap[fp].len -= move_len;
        gap[fp].top += move_len;
        return;
    }
    // 5 or 6: the changes rely on whether there are folds between the end of this fold and `dest`.
    let move_start = fp;
    let mut move_end = 0usize;
    while fp < gap.len() && gap[fp].top <= dest {
        if gap[fp].top <= line2 {
            // 5, or 6: truncate before moving.
            if fold_end(&gap[fp]) > line2 {
                truncate_fold(&mut gap[fp], line2);
            }
            gap[fp].top += move_len;
            fp += 1;
            continue;
        }
        // Record the index of the first fold after the moved range.
        if move_end == 0 {
            move_end = fp;
        }
        if fold_end(&gap[fp]) > dest {
            truncate_fold(&mut gap[fp], dest);
        }
        gap[fp].top -= range_len;
        fp += 1;
    }
    let dest_index = fp;
    // All folds are right now, but not in the right order: swap those in `[move_end, dest_index)` with those in `[move_start, move_end)`.
    if move_end == 0 {
        return;
    }
    let (ms, me, di) = (move_start as isize, move_end as isize, dest_index as isize);
    reverse_order(gap, ms, di - 1);
    reverse_order(gap, ms, ms + di - me - 1);
    reverse_order(gap, ms + di - me, di - 1);
}
