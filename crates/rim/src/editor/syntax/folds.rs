//! Folds from the syntax tree: `vim.treesitter.foldexpr()` of Neovim (`_fold.lua`) over the `@fold` captures of `folds.scm`.

use std::rc::Rc;

use piece_tree::Text;
use tree_sitter::{Node, QueryCursor, QueryPredicateArg, StreamingIterator};

use super::{Syntax, query::Nodes};

/// The value `'foldexpr'` gives per line: the level, and whether a fold starts there (`>N`).
type FoldLevels = Vec<(i64, bool)>;

/// The levels of one parse for the options they were worked out with.
pub(super) struct FoldCache {
    version: usize,
    minlines: i64,
    nestmax: i64,
    levels: Rc<FoldLevels>,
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
    let src = text.slice(node.byte_range());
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
    /// `foldexpr` of every line of `text` (a synced tree): the cache of `compute_folds_levels` in `_fold.lua`. `minlines` and `nestmax`
    /// are 'foldminlines' and 'foldnestmax'.
    // shortcut: all the levels are worked out again after any edit (Neovim updates the edited rows), when that matters
    pub fn fold_levels(&self, text: &Text, minlines: i64, nestmax: i64) -> Rc<FoldLevels> {
        if let Some(c) = &*self.folds.borrow()
            && c.version == self.version
            && (c.minlines, c.nestmax) == (minlines, nestmax)
        {
            return c.levels.clone();
        }
        let levels = Rc::new(self.compute_folds(text, minlines, nestmax));
        *self.folds.borrow_mut() = Some(FoldCache { version: self.version, minlines, nestmax, levels: levels.clone() });
        levels
    }

    fn compute_folds(&self, text: &Text, minlines: i64, nestmax: i64) -> FoldLevels {
        let nlines = text.line_count();
        // Folds starting and ending on each line, from 1 (index 0: a fold that ended on the line before the first).
        let (mut enter, mut leave) = (vec![0i64; nlines + 2], vec![0i64; nlines + 2]);
        let (mut prev_start, mut prev_stop) = (-1, -1);
        // shortcut: the injected layers have no folds. Neovim parses an injection only where the highlighter has (on screen, and not at all
        // without it), so there is nothing to match; when that matters, fold the layers too
        let (Some(q), Some(tree)) = (&self.lang.folds, &self.tree) else { return vec![(0, false); nlines] };
        let Some(fold) = q.capture_index_for_name("fold") else { return vec![(0, false); nlines] };
        let mut cursor = QueryCursor::new();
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
        let mut out = Vec::with_capacity(nlines);
        let (mut level0_prev, mut leave_prev) = (0, leave[0]);
        for lnum in 1..=nlines {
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
            out.push((clamped, starts));
            (leave_prev, level0_prev) = (leave_line, adjusted);
        }
        out
    }
}
