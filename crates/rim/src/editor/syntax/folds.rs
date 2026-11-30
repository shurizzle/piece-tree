//! Folds from the syntax tree: `vim.treesitter.foldexpr()` of Neovim (`_fold.lua`) over the `@fold` captures of `folds.scm`.

use piece_tree::{Edit, Text};
use tree_sitter::{Node, Point, QueryCursor, QueryPredicateArg, StreamingIterator, Tree};

use super::{Syntax, query::Nodes};

/// The value `'foldexpr'` gives per line: the level, and whether a fold starts there (`>N`).
type FoldLevels = Vec<(i64, bool)>;

/// `TS.FoldInfo` of `_fold.lua`: the cache `foldexpr` reads, kept up to date from the event loop (`Editor::run_scheduled`).
pub(super) struct FoldInfo {
    /// `levels`: the value `foldexpr` gives per line; a line that was just added is `(-1, false)` (the Number -1) until it is worked out.
    pub(super) levels: FoldLevels,
    /// `levels0`: the raw level per line, the base of the next partial computation.
    levels0: Vec<i64>,
    /// The first computation is scheduled: `foldexpr` gives 0 until it ran (the parse is asynchronous).
    pub(super) init_pending: bool,
    /// `on_bytes_range`: rows (0-based, end exclusive) edited since the scheduled callback last ran.
    pub(super) on_bytes_range: Option<(i64, i64)>,
    /// `foldupdate_range`: rows whose folds are to be worked out (deferred while in Insert mode).
    pub(super) foldupdate_range: Option<(i64, i64)>,
    /// The `InsertLeave` autocommand is registered.
    pub(super) insert_leave: bool,
    /// The tree of the last parse made for the folds, edited like the buffer: `changed_ranges` of the next parse (`on_changedtree`).
    tree: Option<Tree>,
    /// The tree the last parse made, until `fold_parse_changes` compares it with `tree`.
    parsed: Option<Tree>,
}

impl FoldInfo {
    /// `empty`: the buffer has no line yet, so the first computation of `M.foldexpr` returns at once and nothing is scheduled (the
    /// edits that fill it do).
    pub(super) fn new(empty: bool) -> Self {
        FoldInfo { levels: Vec::new(), levels0: Vec::new(), init_pending: !empty, on_bytes_range: None, foldupdate_range: None, insert_leave: false, tree: None, parsed: None }
    }

    /// `FoldInfo:remove_range`: the levels of rows `srow..erow` (0-based) are gone.
    fn remove_range(&mut self, srow: i64, erow: i64) {
        let (s, e) = (srow.max(0) as usize, (erow.max(0) as usize).min(self.levels.len()));
        if s < e {
            self.levels.drain(s..e);
        }
        let e = (erow.max(0) as usize).min(self.levels0.len());
        if s < e {
            self.levels0.drain(s..e);
        }
    }

    /// `FoldInfo:add_range`: rows `srow..erow` are new, their level is the Number -1.
    fn add_range(&mut self, srow: i64, erow: i64) {
        let n = (erow - srow).max(0) as usize;
        let s = (srow.max(0) as usize).min(self.levels.len());
        self.levels.splice(s..s, std::iter::repeat_n((-1, false), n));
        let s = (srow.max(0) as usize).min(self.levels0.len());
        self.levels0.splice(s..s, std::iter::repeat_n(-1, n));
    }

    /// `on_bytes` of `_fold.lua` for one change (`start_col`, rows and columns as an extmark splice has them).
    fn on_bytes(&mut self, start_row: i64, start_col: i64, old: (i64, i64), new: (i64, i64)) {
        let (old_row, old_col) = old;
        let (new_row, new_col) = new;
        if new_row == old_row {
            return;
        }
        let end_row_old = start_row + old_row + 1;
        let end_row_new = start_row + new_row + 1;
        if new_row < old_row {
            if start_col == 0 && new_row == 0 && new_col == 0 {
                self.remove_range(start_row, start_row + (end_row_old - end_row_new));
            } else {
                self.remove_range(end_row_new, end_row_old);
            }
        } else if start_col == 0 && old_row == 0 && old_col == 0 {
            self.add_range(start_row, start_row + (end_row_new - end_row_old));
        } else {
            self.add_range(end_row_old, end_row_new);
        }
        match &mut self.on_bytes_range {
            Some(r) => edit_range(r, start_row, end_row_old, end_row_new),
            None => self.on_bytes_range = Some((start_row, end_row_new)),
        }
        if let Some(r) = &mut self.foldupdate_range {
            edit_range(r, start_row, end_row_old, end_row_new);
        }
    }
}

/// 'foldminlines' and 'foldnestmax' of the window, and whether the buffer never had a line.
#[derive(Clone, Copy)]
pub(super) struct FoldCfg {
    pub minlines: i64,
    pub nestmax: i64,
    pub fresh: bool,
}

/// `edit_range` of `_fold.lua`.
pub(super) fn edit_range(range: &mut (i64, i64), srow: i64, erow_old: i64, erow_new: i64) {
    range.0 = range.0.min(srow);
    if erow_old <= range.1 {
        range.1 += erow_new - erow_old;
    }
    range.1 = range.1.max(erow_new);
}

/// `%s` of a Lua pattern.
fn is_space(c: char) -> bool {
    matches!(c, ' ' | '\t' | '\n' | '\u{b}' | '\u{c}' | '\r')
}

/// `#trim!` of Neovim: the range of `node` without the blank lines and blanks the flags ask for, `None` when nothing is left of it.
fn trim(text: &Text, node: Node, flags: [bool; 4]) -> Option<(i64, i64, i64, i64)> {
    let [trim_start_lines, trim_start_cols, trim_end_lines, trim_end_cols] = flags;
    let (mut start_row, mut start_col) = (node.start_position().row as i64, node.start_position().column as i64);
    let (mut end_row, mut end_col) = (node.end_position().row as i64, node.end_position().column as i64);
    // The fold tree has a line break past the text.
    let r = node.byte_range();
    let end = r.end.min(text.len());
    let mut src = text.slice(r.start.min(end)..end).into_owned();
    if r.end > text.len() {
        src.push('\n');
    }
    let lines: Vec<&str> = src.split('\n').collect();
    let (mut end_idx, mut start_idx) = (lines.len(), 1);
    let blank = |l: &str| l.chars().all(is_space);
    if trim_end_lines {
        while end_idx > 0 && blank(lines[end_idx - 1]) {
            end_idx -= 1;
            end_row -= 1;
            // The last column of the line before, or 0 when the last line went.
            end_col = if end_idx > 0 { lines[end_idx - 1].len() as i64 } else { 0 };
        }
    }
    if trim_end_cols {
        if end_idx == 0 {
            (end_row, end_col) = (start_row, start_col);
        } else {
            end_col = lines[end_idx - 1].trim_end_matches(is_space).len() as i64 + if end_idx == 1 { start_col } else { 0 };
        }
    }
    if trim_start_lines {
        while start_idx <= end_idx && blank(lines[start_idx - 1]) {
            start_idx += 1;
            start_row += 1;
            start_col = 0;
        }
    }
    if trim_start_cols && let Some(l) = lines.get(start_idx - 1) {
        start_col = if start_idx == 1 { start_col } else { 0 } + (l.len() - l.trim_start_matches(is_space).len()) as i64;
    }
    (start_row < end_row || (start_row == end_row && start_col <= end_col)).then_some((start_row, start_col, end_row, end_col))
}

impl Syntax {
    /// `foldexpr` of every line of `text` (a synced tree) worked out at once: the first computation of `_fold.lua`. `minlines` and
    /// `nestmax` are 'foldminlines' and 'foldnestmax'.
    #[cfg(test)]
    pub fn fold_levels(&mut self, text: &Text, minlines: i64, nestmax: i64) -> FoldLevels {
        let mut info = FoldInfo::new(false);
        let Some(tree) = self.fold_parse(&mut info, text) else { return vec![(0, false); text.line_count()] };
        self.compute_folds_levels(&tree, &mut info, text, 0, text.line_count() as i64, FoldCfg { minlines, nestmax, fresh: false });
        if info.levels.is_empty() {
            return vec![(0, false); text.line_count()];
        }
        info.levels
    }

    /// `on_bytes` of `_fold.lua`: the text from `start` (row, column) of extent `old` (rows, columns) became one of extent `new`.
    /// These are the splices the signs follow (`extmark_splice`), also when an undo or redo replays them.
    pub(in crate::editor) fn fold_splice(&mut self, start: (usize, usize), old: (usize, usize), new: (usize, usize)) {
        if let Some(info) = self.fold.as_mut() {
            info.on_bytes(start.0 as i64, start.1 as i64, (old.0 as i64, old.1 as i64), (new.0 as i64, new.1 as i64));
        }
    }

    /// The text changed some way the edits do not say (more than one `Document` call for one `edit`): the fold's own tree takes the
    /// difference as one edit, so the next parse still reports only what changed.
    pub(super) fn fold_tree_resync(&mut self, old: &Text, new: &Text) {
        let Some(t) = self.fold.as_mut().and_then(|i| i.tree.as_mut()) else { return };
        let (a, b) = (old.slice(0..old.len()), new.slice(0..new.len()));
        let (a, b) = (a.as_bytes(), b.as_bytes());
        let pre = a.iter().zip(b).take_while(|(x, y)| x == y).count();
        let suf = a[pre..].iter().rev().zip(b[pre..].iter().rev()).take_while(|(x, y)| x == y).count();
        // Whole characters: the tree has byte offsets of the text, and a cut inside a char is no position.
        let (mut pre, mut suf) = (pre, suf);
        while pre > 0 && !old.is_char_boundary(pre) {
            pre -= 1;
        }
        while suf > 0 && !(old.is_char_boundary(old.len() - suf) && new.is_char_boundary(new.len() - suf)) {
            suf -= 1;
        }
        let (old_end, new_end) = (old.len() - suf, new.len() - suf);
        t.edit(&tree_sitter::InputEdit {
            start_byte: pre,
            old_end_byte: old_end,
            new_end_byte: new_end,
            start_position: super::point(old, pre),
            old_end_position: super::point(old, old_end),
            new_end_position: super::point(new, new_end),
        });
    }

    /// The edit that turned the tree of the last fold parse into the one now (`tree.edit` of the fold's own copy).
    pub(super) fn fold_tree_edit(&mut self, before: &Text, edits: &[Edit], after: &Text, merged: &tree_sitter::InputEdit) {
        let Some(t) = self.fold.as_mut().and_then(|i| i.tree.as_mut()) else { return };
        // Neovim edits its tree once per `on_bytes` (a `>>` over many lines is one edit per line), and `changed_ranges` tells what each
        // left different, so the edits go one by one when they are in order (each `start` is where the earlier ones left the text).
        let mut cum = 0isize;
        let mut prev_end = 0;
        let mut each = Vec::with_capacity(edits.len());
        for e in edits {
            let bs = e.start as isize - cum;
            cum += e.new_len as isize - e.old_len as isize;
            if e.start < prev_end || bs < 0 || bs as usize + e.old_len > before.len() || e.start + e.new_len > after.len() {
                t.edit(merged);
                return;
            }
            prev_end = e.start + e.new_len;
            let removed = before.slice(bs as usize..bs as usize + e.old_len);
            let start = super::point(after, e.start);
            let end_of = |from: Point, text: &str| match text.rfind('\n') {
                None => Point { row: from.row, column: from.column + text.len() },
                Some(i) => Point { row: from.row + text.matches('\n').count(), column: text.len() - i - 1 },
            };
            let inserted = after.slice(e.start..e.start + e.new_len);
            // A line added is `\nX` at the end of a line for the text edit and `X\n` at the start of the next one for Neovim
            // (`appended_lines_mark`), which is what its tree is edited with: `changed_ranges` starts at that row.
            // (only at the end of a line: in the middle one it is a line split, which Neovim sends as it is.)
            let line_end_at = |off: usize| off >= before.len() || { let r = before.offset_to_line(off); off == before.line_to_offset(r) + before.line(r).len() };
            if e.old_len == 0 && inserted.starts_with('\n') && line_end_at(bs as usize) {
                let at = Point { row: start.row + 1, column: 0 };
                let rotated = format!("{}\n", &inserted[1..]);
                each.push(tree_sitter::InputEdit { start_byte: e.start + 1, old_end_byte: e.start + 1, new_end_byte: e.start + 1 + e.new_len, start_position: at, old_end_position: at, new_end_position: end_of(at, &rotated) });
                continue;
            }
            // A join, as the command asks it: at the end of the first row, whatever `Document` trimmed from the two sides.
            if let (Some((off, taken, put)), 1) = (self.line_join, edits.len()) {
                let row = before.offset_to_line(off);
                let col = off - before.line_to_offset(row);
                let at = Point { row, column: col };
                let blanks = taken - 1;
                each.push(tree_sitter::InputEdit { start_byte: off, old_end_byte: off + taken, new_end_byte: off + put, start_position: at, old_end_position: Point { row: row + 1, column: blanks }, new_end_position: Point { row, column: col + put } });
                continue;
            }
            // Lines added, the command says which (`appended_lines_mark`): `X\n` from the start of the first new row (past the end of the
            // text the line break after the last row is the one of the tree).
            if let Some(row) = self.line_add.filter(|_| e.old_len == 0 && e.new_len > 0) {
                let at = Point { row, column: 0 };
                let start_byte = if row >= before.line_count() { before.len() + 1 } else { before.line_to_offset(row) };
                let rows = after.slice(e.start..e.start + e.new_len).matches('\n').count();
                each.push(tree_sitter::InputEdit { start_byte, old_end_byte: start_byte, new_end_byte: start_byte + e.new_len, start_position: at, old_end_position: at, new_end_position: Point { row: row + rows, column: 0 } });
                continue;
            }
            // Lines taken away, the command says which (`deleted_lines_mark`): `X\n` from the start of the first row.
            if let Some((row, count)) = self.line_del.filter(|_| e.new_len == 0 && e.old_len > 0) {
                let at = Point { row, column: 0 };
                let start_byte = before.line_to_offset(row);
                each.push(tree_sitter::InputEdit { start_byte, old_end_byte: start_byte + e.old_len, new_end_byte: start_byte, start_position: at, old_end_position: Point { row: row + count, column: 0 }, new_end_position: at });
                continue;
            }
            // The same for lines taken away (`deleted_lines_mark`): `\nX` at the end of a line goes as `X\n` from the start of the next one.
            if e.new_len == 0 && removed.starts_with('\n') && line_end_at(bs as usize + e.old_len) {
                let at = Point { row: start.row + 1, column: 0 };
                let rotated = format!("{}\n", &removed[1..]);
                each.push(tree_sitter::InputEdit { start_byte: e.start + 1, old_end_byte: e.start + 1 + e.old_len, new_end_byte: e.start + 1, start_position: at, old_end_position: end_of(at, &rotated), new_end_position: at });
                continue;
            }
            each.push(tree_sitter::InputEdit {
                start_byte: e.start,
                old_end_byte: e.start + e.old_len,
                new_end_byte: e.start + e.new_len,
                start_position: start,
                old_end_position: end_of(start, &removed),
                new_end_position: super::point(after, e.start + e.new_len),
            });
        }
        for ie in &each {
            t.edit(ie);
        }
    }

    /// The tree of `text` for the folds, from the fold's own last tree (edited like the buffer).
    fn fold_parse(&mut self, _info: &mut FoldInfo, _text: &Text) -> Option<Tree> {
        // The tree of the buffer is parsed with the line break after the last line, like the tree of Neovim's folds: no second parse.
        self.tree.clone()
    }

    /// `compute_folds_levels` of `_fold.lua` for the rows `srow..erow` (0-based, `erow` exclusive: the lines `srow + 1..=erow`), after
    /// the tree is parsed. Rows outside it keep their levels.
    pub(super) fn compute_folds_levels(&self, tree: &Tree, info: &mut FoldInfo, text: &Text, srow: i64, erow: i64, cfg: FoldCfg) {
        let FoldCfg { minlines, nestmax, fresh } = cfg;
        let nlines = text.line_count();
        let erow = (erow.max(0) as usize).min(nlines);
        let srow = (srow.max(0) as usize).min(erow);
        let Some(q) = &self.lang.folds else { return };
        // Parsing an empty buffer results in problems with the parsing state: nothing is worked out (`line2byte(1) <= 0`, which only a
        // buffer that never had a line says; one emptied by an edit or an undo has an empty line).
        if fresh {
            return;
        }
        let Some(fold) = q.capture_index_for_name("fold") else { return };
        // Folds starting and ending on each line, from 1 (index 0: a fold that ended on the line before the first).
        let (mut enter, mut leave) = (vec![0i64; nlines + 2], vec![0i64; nlines + 2]);
        let (mut prev_start, mut prev_stop) = (-1, -1);
        // shortcut: the injected layers have no folds. Neovim parses an injection only where the highlighter has (on screen, and not at all
        // without it), so there is nothing to match; when that matters, fold the layers too
        let mut cursor = QueryCursor::new();
        // Collect folds starting from srow - 1, because the folds that end at srow - 1 are subtracted from the level of srow - 1.
        cursor.set_point_range(Point { row: srow.saturating_sub(1), column: 0 }..Point { row: erow, column: 0 });
        let mut it = cursor.matches(q, tree.root_node(), Nodes(text));
        while let Some(m) = it.next() {
            let nodes: Vec<Node> = m.captures().iter().filter(|c| c.index == fold).map(|c| c.node).collect();
            let Some(first) = nodes.first() else { continue };
            let (mut start, mut stop, mut stop_col) = (first.start_position().row as i64, first.end_position().row as i64, first.end_position().column as i64);
            if nodes.len() > 1 {
                let last = nodes[nodes.len() - 1];
                (stop, stop_col) = (last.end_position().row as i64, last.end_position().column as i64);
            } else {
                for p in q.general_predicates(m.pattern_index).iter().filter(|p| &*p.operator == "trim!") {
                    if !matches!(p.args.first(), Some(QueryPredicateArg::Capture(c)) if *c == fold) {
                        continue;
                    }
                    let flag = |i: usize| matches!(p.args.get(i), Some(QueryPredicateArg::String(s)) if &**s == "1");
                    // The end lines are trimmed by default.
                    let flags = [flag(1), flag(2), flag(3) || p.args.len() < 2, flag(4)];
                    if let Some((sr, _, er, ec)) = trim(text, *first, flags) {
                        (start, stop, stop_col) = (sr, er, ec);
                    }
                }
            }
            if stop_col == 0 {
                stop -= 1;
            }
            if stop - start + 1 > minlines && !(start == prev_start && stop == prev_stop) {
                if let Some(e) = enter.get_mut((start + 1) as usize) {
                    *e += 1;
                }
                if let Some(l) = leave.get_mut((stop + 1) as usize) {
                    *l += 1;
                }
                (prev_start, prev_stop) = (start, stop);
            }
        }
        if info.levels.len() < erow {
            info.levels.resize(erow, (-1, false));
        }
        if info.levels0.len() < erow {
            info.levels0.resize(erow, -1);
        }
        let mut level0_prev = if srow == 0 { 0 } else { info.levels0[srow - 1] };
        let mut leave_prev = leave[srow];
        for lnum in srow + 1..=erow {
            let (enter_line, mut leave_line) = (enter[lnum], leave[lnum]);
            let level0 = level0_prev - leave_prev + enter_line;
            let (mut adjusted, mut starts) = (level0, false);
            if enter_line > 0 {
                starts = true;
                if leave_line > 0 {
                    // The fold that ends here ends on the line before, so that the one that starts has its level on this line.
                    adjusted = level0 - leave_line;
                    leave_line = 0;
                }
            }
            let mut clamped = adjusted;
            if adjusted > nestmax {
                starts = false;
                clamped = nestmax;
            }
            // The "real" level is the base of later partial computations.
            info.levels0[lnum - 1] = adjusted;
            info.levels[lnum - 1] = (clamped, starts);
            (leave_prev, level0_prev) = (leave_line, adjusted);
        }
    }

    /// The first half of what `_fold.lua` does when the tree is parsed: the `on_bytes` callback (`work`: its rows) works the levels of its rows
    /// out; returns the rows `foldupdate` is called for.
    pub(super) fn fold_parse_work(&mut self, text: &Text, work: Option<(i64, i64)>, cfg: FoldCfg) -> Option<(i64, i64)> {
        let mut info = self.fold.take()?;
        let tree = self.fold_parse(&mut info, text);
        let done = tree.as_ref().and_then(|tree| {
            let (s, e) = work?;
            self.compute_folds_levels(tree, &mut info, text, s, e, cfg);
            Some((s, e))
        });
        info.parsed = tree;
        self.fold = Some(info);
        done
    }

    /// The second half, `on_changedtree` (scheduled by the parse, so after the first one and its `foldupdate`): the rows the parse changed
    /// are worked out; returns the rows `foldupdate` is called for.
    pub(super) fn fold_parse_changes(&mut self, text: &Text, cfg: FoldCfg) -> Option<(i64, i64)> {
        let FoldCfg { minlines, .. } = cfg;
        let mut info = self.fold.take()?;
        let Some(tree) = info.parsed.take() else {
            self.fold = Some(info);
            return None;
        };
        let max_erow = text.line_count() as i64;
        let changes: Vec<(i64, i64, usize)> = match &info.tree {
            Some(old) => old.changed_ranges(&tree).map(|r| (r.start_point.row as i64, r.end_point.row as i64, r.end_point.column)).collect(),
            None => {
                let r = tree.root_node().range();
                vec![(r.start_point.row as i64, r.end_point.row as i64, r.end_point.column)]
            }
        };
        let (mut upd_s, mut upd_e): (Option<i64>, Option<i64>) = (None, None);
        for &(srow, mut erow, ecol) in &changes {
            if erow > max_erow || erow < 0 {
                erow = max_erow;
            } else if ecol > 0 {
                erow += 1;
            }
            let srow = (srow - minlines).max(0);
            upd_s = Some(upd_s.map_or(srow, |u| u.min(srow)));
            upd_e = Some(upd_e.map_or(erow, |u| u.max(erow)));
            self.compute_folds_levels(&tree, &mut info, text, srow, erow, cfg);
        }
        info.tree = Some(tree);
        self.fold = Some(info);
        upd_s.zip(upd_e)
    }
}
