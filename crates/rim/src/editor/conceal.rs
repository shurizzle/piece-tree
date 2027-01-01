//! `'conceallevel'` and `'concealcursor'`: the text a window match with the `Conceal` group hides (`drawline.c`).
//!
//! `win_line` draws a concealed run as nothing, or as one replacement char at its first cell (the `conceal` char of the match, the
//! `conceal:` of 'listchars', or a blank with 'conceallevel' 1), and moves the text after it to the left within the row. With 'wrap' the
//! row breaks where it would without concealing ("`boguscols`"): the cells that were hidden are left blank at the end of the row. A Tab
//! after hidden text gets the cells that were hidden, so the text after it stays where it was (`fix_for_boguscols`).
//!
//! The matches of the window (`matchadd()`, `:match`), the `conceal` of tree-sitter queries and of extmarks hide text; `:syntax` items
//! do not (rim has none).

use std::ops::Range;

use piece_tree::Text;

use super::{Editor, Mode, drawflow::Sizer, graphemes, render, search, sorted};

/// Set in the group of a concealed stretch that a query of the grammar hides: its replacement is drawn with the style of the capture, as the
/// text of the capture is (one plane, like all the colors of the grammar).
pub(super) const TS_GROUP: usize = 1 << 40;

/// A stretch of a line (cluster columns) that a window match hides.
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct ConcSeg {
    pub range: Range<usize>,
    /// The cluster column the match starts at in this line: its first cell shows the replacement (`has_match_conc` 2).
    pub start: usize,
    /// The `conceal` char of the match.
    pub ch: Option<char>,
    /// The group of the mark that conceals (`conceal_attr`): its replacement is drawn with it instead of `Conceal`.
    pub hl: usize,
}

/// The cells of a line the decorations conceal (cluster column), with the char and group of the one that starts there.
type Decor = std::collections::BTreeMap<usize, Option<(Option<char>, usize)>>;

/// What a row needs to be drawn concealed.
pub(super) struct ConcealRow<'a> {
    pub segs: &'a [ConcSeg],
    /// The cluster column of the first cluster of the row.
    pub first: usize,
    pub level: usize,
    /// The `conceal:` char of 'listchars'.
    pub lcs: Option<char>,
}

impl ConcealRow<'_> {
    fn seg_at(&self, col: usize) -> Option<&ConcSeg> {
        let at = self.segs.partition_point(|s| s.range.end <= col);
        self.segs.get(at).filter(|s| s.range.start <= col)
    }

    /// What the cluster `i` of the row (`natural` cells) becomes: None when it is drawn as it is; else the char drawn in its place, if
    /// any (the first cell of a run, `win_line`: `(has_match_conc > 1 && (match_conc || 'conceallevel' == 1) && 'conceallevel' != 3)`).
    pub fn conceal(&self, i: usize) -> Option<Option<char>> {
        let col = self.first + i;
        let seg = self.seg_at(col)?;
        let draws = col == seg.start && self.level != 3 && (seg.ch.is_some() || self.level == 1);
        Some(draws.then(|| seg.ch.or(self.lcs).unwrap_or(' ')))
    }
}

impl Editor {
    /// `conceal_cursor_line`: whether the cursor line is concealed in the mode the editor is in.
    pub(super) fn conceal_cursor_line(&self) -> bool {
        let cocu = &self.win.opts.concealcursor;
        let mode = match &self.mode {
            Mode::Visual(_) => 'v',
            Mode::Insert => 'i',
            Mode::Normal => 'n',
            Mode::Command(_) | Mode::Search(_) => 'c',
            _ => return false,
        };
        cocu.contains(mode)
    }

    /// `decor_conceal_line(curwin, row, check_cursor)`: whether a mark with `conceal_lines` hides the line `row` (it takes no rows). The cursor line
    /// is shown unless 'concealcursor' has the mode, and `check_cursor` asks as if it were not the cursor line.
    pub(in crate::editor) fn decor_conceal_line(&self, row: usize, check_cursor: bool) -> bool {
        if self.win.opts.conceallevel < 2
            || self.buf.extmarks.is_empty()
            || (!check_cursor && row == self.win.line && !self.conceal_cursor_line())
        {
            return false;
        }
        // `marktree_itr_get_overlap(row, 0)` and the marks that start in the row: a range covers every row from its start row to its end row
        // (the end column does not matter), and the row of each key does: the end of a range that is before its start hides its row too.
        self.buf.extmarks.iter().any(|m| {
            m.conceal_lines
                && !m.invalid
                && m.end.map_or(m.row == row, |e| {
                    m.row == row || e.0 == row || (m.row < row && e.0 > row)
                })
        })
    }

    /// Whether `line` of the window is drawn concealed (`current`: it is the window with the cursor).
    pub(super) fn conceal_line_on(&self, line: usize, current: bool) -> bool {
        if self.win.opts.conceallevel == 0 {
            return false;
        }
        if current && line == self.win.line && !self.conceal_cursor_line() {
            return false;
        }
        if let (true, Mode::Visual(_)) = (current, &self.mode) {
            // `lnum_in_visual_area`: a line of the Visual area is not concealed unless 'concealcursor' has `v`.
            let (a, b) = sorted(self.anchor, (self.win.line, self.win.col));
            if (a.0..=b.0).contains(&line) && !self.win.opts.concealcursor.contains('v') {
                return false;
            }
        }
        true
    }

    /// The runs of the lines `visible` that the matches of the window hide, per line. Empty without 'conceallevel' or a match with the
    /// `Conceal` group. A match over them that has another group takes the concealing away (`update_search_hl`: the last match that covers
    /// the cell decides), the ones of higher priority win.
    pub(super) fn conceal_segments(&self, text: &Text, visible: Range<usize>) -> Vec<Vec<ConcSeg>> {
        if self.win.opts.conceallevel == 0 || visible.is_empty() {
            return Vec::new();
        }
        let conceal_id = self.hl_groups.name2id_pub("Conceal");
        let (decor, any) = self.decor_conceal_cells(text, visible.clone());
        if !any && (conceal_id == 0 || !self.win.matches.iter().any(|m| m.hlg_id == conceal_id)) {
            return Vec::new();
        }
        type Run = Option<(usize, Option<char>, usize)>;
        let mut lines: Vec<Vec<(Range<usize>, Run)>> = vec![Vec::new(); visible.len()];
        let overlay = |v: &mut Vec<(Range<usize>, Run)>, r: &Range<usize>, run: Run| {
            *v = std::mem::take(v)
                .into_iter()
                .flat_map(|(m, s)| {
                    [
                        (m.start..m.end.min(r.start), s),
                        (m.start.max(r.end)..m.end, s),
                    ]
                })
                .filter(|(m, _)| !m.is_empty())
                .collect();
            v.push((r.clone(), run));
        };
        let first = visible.start;
        // (`init_search_hl`: the matches of the window have `'redrawtime'` from here.)
        let deadline = super::undo::limit_after(std::time::Duration::from_millis(
            self.buf.opts.redrawtime as u64,
        ));
        let add_match = |lines: &mut Vec<Vec<(Range<usize>, Run)>>,
                         m: &super::script::hlfuncs::MatchItem| {
            for (i, ranges) in
                render::win_match_ranges(m, &self.buf.opts, text, visible.clone(), deadline)
                    .iter()
                    .enumerate()
            {
                for r in ranges {
                    let run = (m.hlg_id == conceal_id)
                        .then(|| (r.start, m.conceal.filter(|&c| c != '\0'), 0));
                    overlay(&mut lines[i], r, run);
                }
            }
        };
        // The matches with a priority up to 0 come before the one of 'hlsearch', the others after it (`SEARCH_HL_PRIORITY`).
        for m in self.win.matches.iter().filter(|m| m.priority <= 0) {
            add_match(&mut lines, m);
        }
        if let Some(re) = self.highlight() {
            let (lo, hi) = (self.inc_is.first, self.inc_is.last);
            let in_range = |i: usize| {
                !matches!(self.mode, Mode::Command(_))
                    || lo == 0
                    || (lo..=hi).contains(&(first + i + 1))
            };
            let (found, how) =
                search::visible_matches(text, &re, visible.clone(), self.hl_deadline.get());
            if how == search::HlEnd::TimedOut {
                self.hl_timed_out.set(true);
            }
            for (i, ranges) in found.iter().enumerate() {
                if in_range(i) {
                    for r in ranges {
                        overlay(&mut lines[i], r, None);
                    }
                }
            }
        }
        for m in self.win.matches.iter().filter(|m| m.priority > 0) {
            add_match(&mut lines, m);
        }
        lines
            .into_iter()
            .zip(decor)
            .map(|(mut v, d)| {
                v.sort_by_key(|(r, _)| r.start);
                // The cells the matches conceal: where a match starts (with its char, if it has one) or goes on.
                let mut cells: std::collections::BTreeMap<usize, (bool, Option<char>)> =
                    std::collections::BTreeMap::new();
                for (range, run) in v {
                    let Some((start, ch, _)) = run else { continue };
                    for col in range {
                        cells.insert(col, (col == start, ch));
                    }
                }
                let cols: std::collections::BTreeSet<usize> =
                    cells.keys().chain(d.keys()).copied().collect();
                cols.into_iter()
                    .map(|col| {
                        let (m_start, m_ch) = cells.get(&col).copied().unwrap_or((false, None));
                        let d_start = d.get(&col).copied().flatten();
                        let starts = m_start || d_start.is_some();
                        // `has_match_conc && match_conc` first, then the char of the decoration that starts here.
                        let (ch, hl) = match (m_start.then_some(m_ch).flatten(), d_start) {
                            (Some(c), _) => (Some(c), 0),
                            // (`conceal_attr` is used with the char only.)
                            (None, Some((c, h))) => (c, if c.is_some() { h } else { 0 }),
                            _ => (None, 0),
                        };
                        ConcSeg {
                            range: col..col + 1,
                            start: if starts { col } else { usize::MAX },
                            ch,
                            hl,
                        }
                    })
                    .collect()
            })
            .collect()
    }

    /// The cells of each line of `visible` (cluster columns) that the decorations conceal (`decor_state`), and the char and group of the one
    /// that starts there; whether there are any such decorations at all.
    fn decor_conceal_cells(&self, text: &Text, visible: Range<usize>) -> (Vec<Decor>, bool) {
        // What the decorations conceal (`decor_state`): the queries of the grammar (`(#set! conceal "x")`) and the marks of `nvim_buf_set_extmark()`
        // with `conceal`, the one of the higher priority later. Each cell they cover is concealed; the cell a range starts at has its char.
        let mut queried: Vec<(Range<usize>, Option<char>, usize)> = self
            .buf
            .syntax
            .as_ref()
            .map(|s| {
                s.conceals(
                    text,
                    text.line_to_offset(visible.start)..text.line_end(visible.end - 1),
                )
            })
            .unwrap_or_default()
            .into_iter()
            .map(|(r, c, name)| {
                (
                    r,
                    c,
                    Some(self.hl_groups.capture_group(&name))
                        .filter(|&g| g > 0)
                        .map_or(0, |g| g | TS_GROUP),
                )
            })
            .collect();
        let mut marks: Vec<&super::script::extmarkapi::Extmark> = self
            .buf
            .extmarks
            .iter()
            .filter(|m| m.conceal.is_some() && m.end.is_some() && !m.invalid)
            .collect();
        marks.sort_by_key(|m| (m.priority, m.ord[0]));
        for m in marks {
            let (Some(ch), Some(end)) = (m.conceal, m.end) else {
                continue;
            };
            let at = |(row, col): (usize, usize)| {
                if row >= text.line_count() {
                    text.len()
                } else {
                    (text.line_to_offset(row) + col).min(text.line_end(row))
                }
            };
            let (a, b) = (at((m.row, m.col)), at(end));
            if a < b {
                queried.push((a..b, ch, m.hl));
            }
        }
        let mut decor: Vec<Decor> = vec![Decor::new(); visible.len()];
        for (r, ch, hl) in &queried {
            // (Only the first line of a range shows the replacement.)
            let start_line = text.offset_to_line(r.start);
            for (i, ranges) in search::visible_ranges(text, [r.clone()], visible.clone())
                .iter()
                .enumerate()
            {
                for range in ranges {
                    for col in range.clone() {
                        let starts = visible.start + i == start_line && col == range.start;
                        // (`decor_redraw_col`: the last range that covers the cell decides, it starts there or it does not.)
                        decor[i].insert(col, starts.then(|| (ch.filter(|&c| c != '\0'), *hl)));
                    }
                }
            }
        }
        (decor, !queried.is_empty())
    }
}

/// A run of bytes of a line that extmark-conceal hides (`ConcealSpan` of `plines.c`): the conceal of marks and of the queries of the grammar,
/// the ones that reflow with 'wrap' (the matches of the window do not).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct ExtSpan {
    pub start: usize,
    /// The byte after the run.
    pub end: usize,
    /// Shown at `start` (`conceal_replacement`), None when the run is all hidden.
    pub repl: Option<char>,
    /// The highlight of the mark's own replacement (`decor_extconceal_char`), 0 for none or a replacement of 'listchars'.
    pub hl: usize,
}

/// `conceal_span_at`: the span that holds byte `b`.
pub(super) fn ext_span_at(spans: &[ExtSpan], b: usize) -> Option<&ExtSpan> {
    let at = spans.partition_point(|s| s.end <= b);
    spans.get(at).filter(|s| s.start <= b)
}

/// `CharSize.hidden` of the cluster at byte `b` (its own cells `own`, `tab` for a Tab drawn with tab stops): the cells extmark-conceal hides of
/// it, added to `off` (`CharsizeArg.extconceal_off`). A Tab that is not concealed undoes the cells hidden since the previous one, to keep its
/// tab stop, but keeps one cell.
pub(super) fn ext_hidden(
    spans: &[ExtSpan],
    b: usize,
    own: usize,
    tab: bool,
    ts: usize,
    off: &mut isize,
) -> isize {
    let hidden = match ext_span_at(spans, b) {
        Some(sp) => match sp.repl.filter(|_| sp.start == b) {
            Some(c) => own as isize - render::cell_width(c, ts) as isize,
            None => own as isize,
        },
        None if tab => (-*off).min(own as isize - 1),
        None => 0,
    };
    *off += hidden;
    hidden
}

impl Editor {
    /// `line_has_extconceal`: extmark-conceal may hide cells of `line` (0-based) in the window: 'wrap' and 'conceallevel' are on and
    /// 'concealcursor' does not reveal the line (`conceal_cursor_reveals_line`).
    pub(super) fn line_has_extconceal(&self, line: usize) -> bool {
        self.win.opts.wrap
            && self.win.opts.conceallevel > 0
            && line < self.buf.doc.text().line_count()
            && self.conceal_line_on(line, true)
    }

    /// `has_extconceal`: extmark-conceal, of marks or of a grammar's query (`_on_conceal`), may change the layout of the window.
    pub(super) fn has_extconceal(&self) -> bool {
        self.win.opts.wrap
            && self.win.opts.conceallevel > 0
            && (self.buf.syntax.is_some() || self.buf.extmarks.iter().any(|m| m.conceal.is_some()))
    }

    /// `conceal_spans_collect` of `line` when `line_has_extconceal`, else nothing.
    pub(super) fn extconceal_spans(&self, line: usize) -> Vec<ExtSpan> {
        if !self.line_has_extconceal(line)
            || (self.buf.syntax.is_none() && !self.buf.extmarks.iter().any(|m| m.conceal.is_some()))
        {
            return Vec::new();
        }
        let text = self.buf.doc.text().clone();
        let (decor, _) = self.decor_conceal_cells(&text, line..line + 1);
        let Some(d) = decor.into_iter().next().filter(|d| !d.is_empty()) else {
            return Vec::new();
        };
        let s = text.line(line);
        let (level, lcs) = (
            self.win.opts.conceallevel,
            super::options::parse_listchars(&self.buf.opts.listchars)
                .ok()
                .and_then(|l| l.conceal),
        );
        let mut out: Vec<ExtSpan> = Vec::new();
        // (The cells of `d` are cluster columns: walked to bytes once, in order; the one past the last cluster is the end of the line.)
        let (mut i, mut b) = (0, 0);
        for (col, start) in d {
            while i < col && b < s.len() {
                (i, b) = (i + 1, graphemes::next(&s, b));
            }
            if i < col {
                break;
            }
            let e = if b < s.len() {
                graphemes::next(&s, b)
            } else {
                b + 1
            };
            match start {
                // `conceal_replacement`.
                Some((ch, hl)) => {
                    let repl = if level == 3 || (ch.is_none() && level != 1) {
                        None
                    } else {
                        Some(ch.or(lcs).unwrap_or(' '))
                    };
                    out.push(ExtSpan {
                        start: b,
                        end: e,
                        repl,
                        hl: if repl.is_some() && ch.is_some() {
                            hl
                        } else {
                            0
                        },
                    });
                }
                // A continuation (no replacement of its own) extends the previous span.
                None => match out.last_mut() {
                    Some(l) if l.end == b => l.end = e,
                    _ => out.push(ExtSpan {
                        start: b,
                        end: e,
                        repl: None,
                        hl: 0,
                    }),
                },
            }
        }
        out
    }

    /// `extconceal_vcol_map`: `target` on line `l` mapped between raw and displayed vcols (`to_disp`: raw to displayed). `cell`: `target` is a
    /// cell (it stays in its char), else the boundary before it.
    pub(super) fn extconceal_vcol_map(
        &self,
        l: usize,
        target: usize,
        to_disp: bool,
        cell: bool,
    ) -> usize {
        if target < usize::from(!cell) {
            return target;
        }
        let spans = self.extconceal_spans(l);
        if spans.is_empty() {
            return target;
        }
        let line = self.buf.doc.text().line(l);
        let inl = self.inline_of(l);
        let (tabs, w) = (
            graphemes::Tabs {
                inl: &inl,
                ..self.buf.opts.tabs()
            },
            self.wrap_w(),
        );
        let raws = graphemes::cells(&line, 0, 0, tabs, w, usize::MAX);
        let disps = graphemes::cells(
            &line,
            0,
            0,
            graphemes::Tabs {
                conc: &spans,
                ..tabs
            },
            w,
            usize::MAX,
        );
        // Positions of `target`'s kind in `from`, of the other kind in `to`.
        let (mut from, mut to) = (0usize, 0usize);
        for (r, c) in raws.zip(disps) {
            if to_disp && from >= target {
                break;
            }
            let (from_w, to_w) = if to_disp {
                (r.cells, c.cells)
            } else {
                (c.cells, r.cells)
            };
            // The whole char comes before `target`.
            if target - from >= from_w {
                (from, to) = (from + from_w, to + to_w);
                continue;
            }
            // A Tab undoes hidden cells at its start (see `CharSize.hidden`): its cells are aligned at the end.
            let tab_end =
                line.as_bytes()[c.a] == b'\t' && !tabs.ctrl && ext_span_at(&spans, c.a).is_none();
            // Within the char, part by part: wrap prefix, its own cells, 'linebreak' tail.
            let raw_parts = [r.cells - r.tail - r.own, r.own, r.tail];
            let disp_parts = [c.cells - c.tail - c.own, c.own, c.tail];
            let (fp, tp) = if to_disp {
                (raw_parts, disp_parts)
            } else {
                (disp_parts, raw_parts)
            };
            let to_start = to;
            let mut rem = target - from;
            for k in 0..3 {
                if rem < fp[k] {
                    to += if k == 1 && tab_end {
                        (rem + tp[k]).saturating_sub(fp[k])
                    } else {
                        rem.min(tp[k])
                    };
                    break;
                }
                rem -= fp[k];
                to += tp[k];
            }
            if cell && to_w > 0 {
                // Like :syntax conceal, a replacement stands for the last cell of its source.
                to = if !to_disp && c.hidden > 0 {
                    to_start + to_w - 1
                } else {
                    to.min(to_start + to_w - 1)
                };
            }
            from = target;
            break;
        }
        // Past the end of the line, positions map one to one.
        to + target - from
    }

    /// `disp_vcol2vcol`: the raw vcol of the displayed cell `v` of line `l`; `usize::MAX` stays.
    pub(super) fn disp_vcol2vcol(&self, l: usize, v: usize) -> usize {
        if v == usize::MAX {
            v
        } else {
            self.extconceal_vcol_map(l, v, false, true)
        }
    }

    /// `vcol2disp_vcol`: the displayed vcol of the raw cell `v` of line `l`.
    pub(super) fn vcol2disp_vcol(&self, l: usize, v: usize) -> usize {
        if v == usize::MAX {
            v
        } else {
            self.extconceal_vcol_map(l, v, true, true)
        }
    }

    /// Whether the cell of cluster `start` of line `l` is where the line ends once the cells extmark-conceal hides are left out (`win_line`:
    /// `wlv.vcol == wlv.fromcol` at the NUL, both displayed vcols).
    pub(super) fn area_starts_at_disp_eol(&self, l: usize, start: usize) -> bool {
        !self.extconceal_spans(l).is_empty()
            && self.vcol2disp_vcol(l, self.vcols_at((l, start)).0) == self.linetabsize_disp(l)
    }

    /// Whether a decoration conceals the line break of line `l` too (a range that goes on to the next line): `decor_conceal` at the NUL.
    pub(super) fn decor_conceals_eol(&self, l: usize) -> bool {
        let text = self.buf.doc.text().clone();
        let nl = text.line_end(l);
        let over = |a: usize, b: usize| a <= nl && b > nl;
        self.buf.syntax.as_ref().is_some_and(|s| {
            s.conceals(&text, text.line_to_offset(l)..(nl + 1).min(text.len()))
                .iter()
                .any(|(r, _, _)| over(r.start, r.end))
        }) || self.buf.extmarks.iter().any(|m| {
            let at = |(row, col): (usize, usize)| {
                if row >= text.line_count() {
                    text.len()
                } else {
                    (text.line_to_offset(row) + col).min(text.line_end(row))
                }
            };
            m.conceal.is_some()
                && !m.invalid
                && m.end.is_some_and(|e| over(at((m.row, m.col)), at(e)))
        })
    }

    /// `linetabsize_disp`: `linetabsize` without the cells extmark-conceal hides.
    pub(super) fn linetabsize_disp(&self, l: usize) -> usize {
        let spans = self.extconceal_spans(l);
        if spans.is_empty() {
            return self.linetabsize(l);
        }
        let s = self.buf.doc.text().line(l);
        let inl = self.inline_of(l);
        let end = graphemes::cells(
            &s,
            0,
            0,
            graphemes::Tabs {
                inl: &inl,
                conc: &spans,
                ..self.buf.opts.tabs()
            },
            self.wrap_w(),
            usize::MAX,
        )
        .last()
        .map_or(0, |c| c.end());
        end + inl
            .iter()
            .filter(|i| i.byte >= s.len())
            .map(|i| i.left + i.right)
            .sum::<usize>()
    }

    /// `getvcol` with `GETVCOL_DISP` of the cursor: its cell as it is displayed, the cells extmark-conceal hides before it left out
    /// (`cursor_disp_vcol`); `raw` is what `cursor_vcols` gives.
    pub(super) fn cursor_disp_vcol(&self, raw: (usize, usize, usize)) -> usize {
        self.disp_vcol_at(self.win.line, self.win.col, raw)
    }

    /// The same for the position `(l, col)` whose raw vcols are `raw` (`vcols_at`).
    pub(super) fn disp_vcol_at(&self, l: usize, col: usize, raw: (usize, usize, usize)) -> usize {
        let spans = self.extconceal_spans(l);
        if spans.is_empty() {
            return raw.2;
        }
        let line = self.buf.doc.text().line(l);
        let inl = self.inline_of(l);
        let tabs = graphemes::Tabs {
            inl: &inl,
            conc: &spans,
            ..self.buf.opts.tabs()
        };
        let normal = matches!(self.mode, Mode::Normal | Mode::Visual(_));
        let (a, e, vl, vr, on_nul) =
            graphemes::cell_range_inl(&line, col, tabs, self.wrap_w(), normal);
        if self.virtual_active() {
            // (`raw` of `getvvcol` counts `coladd` in all three: the cursor is that far from the start of its char.)
            return a + raw.2.saturating_sub(self.vcols_at((l, col)).0);
        }
        let b = graphemes::byte_of(&line, col);
        // The cursor sits at the end of a Tab, unless extmark-conceal hides or replaces the Tab.
        let tab_end = raw.2 + 1 == raw.1
            && raw.2 > raw.0
            && line[b..].starts_with('\t')
            && ext_span_at(&spans, b).is_none();
        let off = if !on_nul || !normal { vl } else { 0 } + if !on_nul && normal { vr } else { 0 };
        if tab_end { e - 1 } else { a + off }
    }
}

impl Editor {
    /// The cluster of `line` drawn in the cell `cell` of its row `k` when the line is concealed (`grid->vcols[]` of `win_line`: the click goes to
    /// the char that is drawn there), None when the line is not drawn by `conceal_flow` or the cell has no char of the line.
    pub(super) fn conceal_click(&self, line: usize, k: usize, cell: usize) -> Option<usize> {
        if !self.conceal_line_on(line, true) || self.win.top_sub > 0 {
            return None;
        }
        let text = self.buf.doc.text().clone();
        let segs = self.conceal_segments(&text, line..line + 1);
        let segs = segs.first().filter(|s| !s.is_empty())?;
        let vts = self.buf.opts.vts_array.clone();
        let tabs = graphemes::Tabs {
            ts: self.buf.opts.tabstop,
            vts: &vts,
            ctrl: self.buf.opts.tabs().ctrl,
            eol: self.buf.opts.tabs().eol,
            inl: &[],
            conc: &[],
        };
        let (wrap, ww) = (self.win.opts.wrap, self.wrap_w());
        if wrap && ww.first != ww.rest {
            return None;
        }
        let s = text.line(line);
        let lcs = super::options::parse_listchars(&self.buf.opts.listchars)
            .ok()
            .and_then(|l| l.conceal);
        let sbr = self.sbr_text();
        let ext = self.extconceal_spans(line);
        let params = FlowParams {
            list_tab: self.win.opts.list,
            nowrap_lbr: !wrap && self.win.opts.linebreak,
            w: if wrap { ww.rest } else { self.win.text_w },
            wrap,
            sbr: if wrap { &sbr } else { "" },
            bri: if wrap {
                (ww.bri_cells, ww.bri.is_some_and(|b| b.sbr))
            } else {
                (0, false)
            },
            tabs,
            lbr: if wrap { ww.lbr } else { 0 },
            leftcol: if wrap { 0 } else { self.win.left },
            eol: super::options::parse_listchars(&self.buf.opts.listchars)
                .is_ok_and(|l| l.eol.is_some())
                && self.win.opts.list,
            want_vcol: usize::MAX,
            max_rows: k + 2,
            ext: &ext,
            ww,
        };
        let flow = conceal_flow(
            &s,
            &params,
            &ConcealRow {
                segs,
                first: 0,
                level: self.win.opts.conceallevel,
                lcs,
            },
        );
        let mut x = 0;
        for it in flow.rows.get(k)? {
            let (idx, cells) = match it {
                Item::Head(t) => (None, t.chars().count()),
                Item::Indent(n) => (None, *n),
                Item::Text(i, r) => (Some(*i), graphemes::width(&s[r.clone()], tabs.ts).max(1)),
                Item::TabCell(i, ..) | Item::CtlCell(i, _) => (Some(*i), 1),
                Item::Repl(i, c) => (Some(*i), render::cell_width(*c, tabs.ts).max(1)),
                Item::Filler | Item::Left | Item::Eol => (None, 1),
            };
            if cell < x + cells {
                return idx;
            }
            x += cells;
        }
        // The blank cells after the text of a row have the vcol the row ended on (`linebuf_vcol` of the cells that are not drawn): the last
        // char of the line on its last row, the last one drawn on the others.
        if k + 1 >= flow.rows.len() {
            return graphemes::count(&s).checked_sub(1);
        }
        flow.rows[k].iter().rev().find_map(|it| match it {
            Item::Text(i, _) | Item::TabCell(i, ..) | Item::CtlCell(i, _) | Item::Repl(i, _) => {
                Some(*i)
            }
            _ => None,
        })
    }
}

/// One drawn piece of a row of a concealed line (`conceal_flow`).
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) enum Item {
    /// The text of 'showbreak' at the start of a row after the first.
    Head(String),
    /// The cells of 'breakindent' there.
    Indent(usize),
    /// A cluster of the line, drawn as it is (its index in the line, for the colors, and its bytes).
    Text(usize, Range<usize>),
    /// A cell of a Tab.
    TabCell(usize, usize, usize),
    /// The cell `k` (from 1) of a char of 2 cells or more that is not wide (`^A`, `<80>`, the `^I` of 'list'): the row may end between them.
    CtlCell(usize, usize),
    /// What stands for the cells that are hidden: the char, and the cluster it is the first cell of.
    Repl(usize, char),
    /// The `>` of a wide char that does not fit the last cell of the row.
    Filler,
    /// The `<` that stands for the right half of a wide char cut by the left edge.
    Left,
    /// The `eol` of 'listchars' after the last char.
    Eol,
}

/// The rows `win_line` draws for a line with hidden text ('wrap', no 'list', 'linebreak' or 'breakindent'), and where the cursor is.
#[derive(Debug, Default)]
pub(super) struct ConcFlow {
    pub rows: Vec<Vec<Item>>,
    /// `w_wrow` and `w_wcol` of the cursor cell (without the columns before the text): `col - boguscols` where `vcol` first reaches `w_virtcol`.
    pub cursor: Option<(usize, usize)>,
    /// For each row after the first, the cluster that was next when the row ended: the one before it is the char whose decoration the cells of 'showbreak' and 'breakindent' have.
    pub breaks: Vec<usize>,
}

/// What `conceal_flow` needs of the window.
pub(super) struct FlowParams<'a> {
    /// 'linebreak' is on in a 'nowrap' window (the flow does not use it there, `win_line` still looks at it for the Tabs of 'list').
    pub nowrap_lbr: bool,
    /// 'list' is on with a `tab:` in 'listchars' (the Tab is drawn as the chars of it).
    pub list_tab: bool,
    /// The cells of the text of a row.
    pub w: usize,
    /// 'wrap': the cells that are hidden keep `col` going; without it the text is only moved left and the row ends at `w`.
    pub wrap: bool,
    pub sbr: &'a str,
    /// The indent of 'breakindent' (cells) and whether 'showbreak' comes before it (`sbr` in 'breakindentopt').
    pub bri: (usize, bool),
    pub tabs: graphemes::Tabs<'a>,
    /// The chars of 'breakat' when 'linebreak' is set, else 0.
    pub lbr: u128,
    /// `w_leftcol` of a 'nowrap' window: the cells left of it are skipped before anything is hidden.
    pub leftcol: usize,
    /// 'list' with an `eol` in 'listchars': the end of the line is a cell of its own.
    pub eol: bool,
    /// `w_virtcol` of the cursor, `usize::MAX` for a line that has none.
    pub want_vcol: usize,
    pub max_rows: usize,
    /// The extmark-conceal of the line (`extconceal_spans`): with 'wrap' it reflows, the cells it hides are not drawn and do not count
    /// (`conceal_reflow` of `win_line`); the window matches keep their `boguscols`. `ww` is the layout it is sized with.
    pub ext: &'a [ExtSpan],
    pub ww: graphemes::Wrap,
}

/// `win_line` for a line with hidden text, cell by cell: hidden cells keep `col` going (`boguscols`) so that the row breaks where it would
/// without hiding, and are left out of the row; a Tab takes the cells that were hidden before it (`fix_for_boguscols`), a wide char that
/// does not fit leaves a `>` that is itself hidden or replaced when the char is.
#[allow(unused_assignments)]
pub(super) fn conceal_flow(s: &str, p: &FlowParams, row: &ConcealRow) -> ConcFlow {
    let (w, wrap, tabs) = (p.w, p.wrap, p.tabs);
    let z = Sizer::new(s, w, p.sbr, p.bri.0, tabs, if wrap { p.lbr } else { 0 });
    let (sbr, sbr_text_w) = (
        p.sbr,
        p.sbr
            .chars()
            .map(|c| graphemes::width(c.encode_utf8(&mut [0; 4]), tabs.ts))
            .sum::<usize>(),
    );
    let (bri, bri_sbr) = p.bri;
    let sbr_w = sbr_text_w + bri;
    let mut out = ConcFlow::default();
    let (mut cur, mut col, mut vcol, mut bog, mut off_co, mut vcol_sbr) = (
        Vec::<Item>::new(),
        0usize,
        0usize,
        0usize,
        0usize,
        usize::MAX,
    );
    let (mut i, mut guard) = (0usize, 0usize);
    let (mut inl_done, mut inl_left) = (None::<usize>, 0usize);
    // `extconceal_off` (the cells extmark-conceal hid, for the tab stops), and the sizes of `charsize_regular` with it (the 'linebreak' tails).
    let mut eoff = 0isize;
    let lay: Vec<graphemes::Cell> = if wrap && !p.ext.is_empty() {
        graphemes::cells(
            s,
            0,
            0,
            graphemes::Tabs {
                conc: p.ext,
                ..tabs
            },
            p.ww,
            usize::MAX,
        )
        .collect()
    } else {
        Vec::new()
    };
    let disp_len = lay.last().map_or(0, |c| c.end()) + usize::from(p.eol);
    let lay_tail = |i: usize| lay.get(i).map_or(0, |c| c.tail);
    // `lbr_size.width` of `win_line`: the cells of `charsize_regular` with the ones extmark-conceal hid (a Tab's 'showbreak' too).
    let lay_width = |i: usize| {
        lay.get(i)
            .map_or(0, |c| c.cells.saturating_add_signed(c.hidden))
    };
    // A wide replacement is two cells wide whatever the char it stands for.
    let wide_repl = |r: char| graphemes::width(r.encode_utf8(&mut [0; 4]), tabs.ts) > 1;
    // 'nowrap' scrolled: `win_line` walks the cells left of `w_leftcol` first, and starts at the char the edge cuts with `skip_cells` of it left.
    let mut skip = 0usize;
    if !wrap && p.leftcol > 0 {
        let (mut v, mut j, mut size, mut prev) = (0usize, 0usize, 0usize, 0usize);
        while v < p.leftcol && j < z.cl.len() {
            size = z.width_of(j, v);
            v += size;
            prev = j;
            j += 1;
        }
        if v > p.leftcol {
            v -= size;
            j = prev;
        }
        (vcol, i, skip) = (v, j, p.leftcol.saturating_sub(v));
    }
    // One cell or char of text: skipped while cells are skipped at the left edge (a wide one cut there leaves a `<`).
    macro_rules! store {
        ($item:expr, $cells:expr) => {
            if skip > 0 {
                if $cells == 2 {
                    if skip == 1 {
                        cur.push(Item::Left);
                        col += 1;
                    }
                    skip = 0;
                } else {
                    skip -= 1;
                }
            } else {
                cur.push($item);
                col += $cells;
            }
        };
    }
    // (A row that is the last one leaves its counters unread: the macro is shared by every place a row can end.)
    macro_rules! new_row {
        () => {{
            out.rows.push(std::mem::take(&mut cur));
            out.breaks.push(i);
            (col, bog, off_co) = (0, 0, 0);
            if sbr_w > 0 {
                let (head, indent) = (Item::Head(sbr.to_string()), Item::Indent(bri));
                if bri_sbr {
                    cur.extend([head, indent]);
                } else {
                    cur.extend([indent, head]);
                }
                col = sbr_w;
                vcol += sbr_w;
                vcol_sbr = vcol;
            }
        }};
    }
    // The cells hidden in a 'wrap' window go on counting in `col`.
    macro_rules! bogus {
        ($n:expr) => {
            if wrap {
                col += $n;
                bog += $n;
            }
        };
    }
    // The `>` of a wide char that does not fit the last cell; the char is tried again on the next row.
    macro_rules! edge_filler {
        () => {{
            cur.push(Item::Filler);
            col += 1;
            vcol += 1;
        }};
    }
    // `wlv.vcol + skip_cells >= w_virtcol`: the cursor cell is where the drawing is first at or past its column.
    // (A hidden char is looked at with `skip_cells` 1 in `win_line`: the cursor is reached one cell early there.)
    macro_rules! at_cursor {
        () => {
            at_cursor!(0)
        };
        ($skip:expr) => {
            if out.cursor.is_none() && vcol + $skip >= p.want_vcol {
                out.cursor = Some((out.rows.len(), col - bog));
            }
        };
    }
    while i < z.cl.len() && out.rows.len() < p.max_rows {
        guard += 1;
        if guard > 8000 {
            break;
        }
        if col >= w {
            if !wrap {
                break;
            }
            // A tail extmark-conceal hides gets no row (`linetabsize_disp_eol`, see `plines_win_nofold`).
            if !lay.is_empty() && ext_span_at(p.ext, z.cl[i].0).is_some() && vcol >= disp_len {
                break;
            }
            new_row!();
            continue;
        }
        let (a, e) = z.cl[i];
        // Inline virtual text before the char takes cells of the row (`n_extra` of `win_line`): blanks here, painted over by the caller.
        if inl_done != Some(i) {
            inl_done = Some(i);
            let (l, r) = tabs.virt_at(a);
            inl_left = l + r;
        }
        if inl_left > 0 {
            store!(Item::TabCell(i, 0, 0), 1);
            vcol += 1;
            inl_left -= 1;
            continue;
        }
        let g = &s[a..e];
        // (With 'list' and no `tab:` a Tab is the two cells of `^I`, a char like `^A`: no padding to a stop.)
        let tab = g == "\t" && !tabs.ctrl;
        let cells = if tab {
            0
        } else if g == "\t" {
            2
        } else {
            graphemes::width(g, tabs.ts)
        };
        // (`^A` is two ASCII cells: a row may end between them, only a multibyte char is moved whole.)
        let wide = cells == 2 && !g.starts_with(|c: char| c.is_ascii_control());
        // A char the left edge of a 'nowrap' window cuts is drawn as it is even when it is hidden (`skip_cells` is not 0 where it would hide it).
        let ext = if wrap {
            ext_span_at(p.ext, a).copied()
        } else {
            None
        };
        // `conceal_reflow`: the replacement takes its own cells, the cells it stands for and the hidden ones go to `extconceal_off`.
        if let Some(sp) = ext {
            let own = if tab {
                tabs.pad(vcol.saturating_add_signed(eoff))
            } else {
                cells.max(1)
            };
            match sp.repl.filter(|_| sp.start == a) {
                Some(r) => {
                    let rw = graphemes::width(r.encode_utf8(&mut [0; 4]), tabs.ts).max(1);
                    // A wide replacement that does not fit the last cell is a `>` there and is drawn at the start of the next row.
                    if rw == 2 && col + 1 >= w {
                        at_cursor!();
                        edge_filler!();
                        continue;
                    }
                    at_cursor!();
                    eoff += own as isize - rw as isize;
                    store!(Item::Repl(i, r), rw);
                    vcol += rw;
                    // 'linebreak' after it: blanks to the end of the row.
                    for _ in 0..lay_tail(i) {
                        if col >= w {
                            new_row!();
                        }
                        store!(Item::TabCell(i, 0, 0), 1);
                        vcol += 1;
                    }
                }
                None => {
                    at_cursor!();
                    eoff += own as isize;
                }
            }
            i += 1;
            continue;
        }
        let hidden = row.conceal(i).filter(|h| skip == 0 || h.is_some());
        // (Where extmark-conceal is on the line, 'linebreak' is sized by `charsize_regular` with it.)
        let lbr_here = if lay.is_empty() {
            z.lbr_here(i)
        } else {
            lay.get(i).is_some_and(|c| c.lbr)
        };
        if tab {
            // A Tab at the start of a row is sized before the row's 'showbreak' and 'breakindent' (`prefix_vcol`).
            let adjusted = if sbr_w > 0 && vcol == vcol_sbr {
                vcol - sbr_w
            } else {
                vcol
            };
            // (Tab stops count the cells hidden by extmark-conceal.)
            let natural_pad = tabs.pad(adjusted.saturating_add_signed(eoff));
            let mut n_extra = natural_pad - 1;
            if lbr_here {
                n_extra = if lay.is_empty() {
                    z.csize(i, vcol).saturating_sub(1)
                } else {
                    lay_width(i).saturating_sub(1)
                };
                if n_extra + col > w {
                    n_extra = tabs.pad(vcol.saturating_add_signed(eoff)) - 1;
                }
            }
            // The cells of the Tab that are the `tab` of 'listchars' (`n_attr` of `win_line`): all of them, but where 'linebreak' made the Tab longer than
            // its tabstop or ('nowrap') the hidden text moved it: then the ones up to the tabstop, unless text was hidden before on the row ('wrap').
            let list_cells = |total: usize, off_co: usize, bog: usize, eoff0: isize| {
                if !p.list_tab {
                    total
                } else if wrap && lbr_here {
                    if bog > 0 {
                        total
                    } else {
                        // ('list': the hidden cells are `tab` too, absorbed at "Tab alignment".)
                        total.min(natural_pad + off_co + eoff0.max(0) as usize)
                    }
                } else if !wrap && p.nowrap_lbr {
                    total.min(tabs.pad(adjusted.saturating_sub(off_co)))
                } else {
                    total
                }
            };
            let (off_co0, bog0, eoff0) = (off_co, bog, eoff);
            // `fix_for_boguscols`
            n_extra += off_co;
            vcol -= off_co;
            off_co = 0;
            if wrap {
                col -= bog;
            }
            bog = 0;
            // `tab_absorb_extconceal`: the Tab takes the cells extmark-conceal hid before it, keeping one of its own.
            if eoff != 0 {
                let ne = n_extra as isize + eoff;
                eoff = ne.min(0);
                n_extra = ne.max(0) as usize;
            }
            // A wide replacement that does not fit the last cell is a `>` there and starts the next row. (`win_line` checks the char of the buffer, not the
            // replacement: Neovim stores it over the edge, where it is lost. A bug that rim does not copy.)
            if matches!(hidden, Some(Some(r)) if wide_repl(r) && col + 2 > w) {
                edge_filler!();
                continue;
            }
            at_cursor!();
            match hidden {
                Some(Some(r)) => {
                    off_co += n_extra;
                    vcol += n_extra;
                    bogus!(n_extra);
                    let rw = graphemes::width(r.encode_utf8(&mut [0; 4]), tabs.ts).max(1);
                    store!(Item::Repl(i, r), rw);
                    vcol += rw;
                }
                Some(None) => {
                    off_co += 1 + n_extra;
                    vcol += n_extra + 1;
                    bogus!(n_extra + 1);
                }
                None => {
                    for k in 0..=n_extra {
                        if col >= w {
                            if !wrap {
                                break;
                            }
                            new_row!();
                        }
                        at_cursor!();
                        // 'nowrap' with 'linebreak': only the cells up to the tabstop are the `tab` of 'listchars'; the ones that make up for hidden text are blanks.
                        let beyond = k >= list_cells(n_extra + 1, off_co0, bog0, eoff0);
                        store!(Item::TabCell(i, k, if beyond { 0 } else { n_extra + 1 }), 1);
                        vcol += 1;
                    }
                }
            }
            i += 1;
            continue;
        }
        // A wide char that does not fit the last cell is a `>` there, and is tried again on the next row. A hidden one takes no cell: it is not
        // tried again (Neovim moves its `ptr` by one byte there and draws the rest of the char as `<xx>`: a bug that rim does not copy).
        if wide && col + 1 >= w && !matches!(hidden, Some(None)) {
            at_cursor!(usize::from(hidden.is_some()));
            edge_filler!();
            continue;
        }
        // A wide replacement that does not fit what is left of the row: the same (see the Tab above).
        if matches!(hidden, Some(Some(r)) if wide_repl(r) && col - bog + 2 > w) {
            edge_filler!();
            continue;
        }
        // (The chars of a hidden run after the first have `skip_cells` 1 there.)
        at_cursor!(usize::from(
            hidden.is_some() && i > 0 && row.conceal(i - 1).is_some()
        ));
        let multi = !wide && cells > 1;
        let n_extra = if lbr_here && !lay.is_empty() {
            cells + lay_tail(i) - 1
        } else if lbr_here {
            z.csize(i, vcol).saturating_sub(1)
        } else if multi {
            cells - 1
        } else {
            0
        };
        match hidden {
            None if multi => {
                // The cells of `^A` go one at a time: the row may end between them.
                store!(Item::Text(i, a..e), 1);
                vcol += 1;
                for k in 1..cells {
                    if col >= w {
                        if !wrap {
                            break;
                        }
                        new_row!();
                    }
                    store!(Item::CtlCell(i, k), 1);
                    vcol += 1;
                }
                // 'linebreak' after it: blanks to the end of the row.
                for _ in cells..=n_extra {
                    if col >= w {
                        if !wrap {
                            break;
                        }
                        new_row!();
                    }
                    store!(Item::TabCell(i, 0, 0), 1);
                    vcol += 1;
                }
            }
            None => {
                store!(Item::Text(i, a..e), cells.max(1));
                vcol += cells.max(1);
                // 'linebreak': the cells up to the end of the row after a blank.
                for _ in 0..n_extra {
                    if col >= w {
                        if !wrap {
                            break;
                        }
                        new_row!();
                    }
                    store!(Item::TabCell(i, 0, 0), 1);
                    vcol += 1;
                }
            }
            Some(Some(r)) => {
                let rw = graphemes::width(r.encode_utf8(&mut [0; 4]), tabs.ts).max(1);
                let extra = n_extra + usize::from(wide);
                off_co += extra;
                vcol += extra;
                // (The cells it hides are not drawn: where it is drawn is where the row was before them.)
                bogus!(extra);
                store!(Item::Repl(i, r), rw);
                vcol += rw;
            }
            Some(None) => {
                off_co += 1 + n_extra;
                vcol += n_extra;
                bogus!(n_extra);
                if wide {
                    off_co += 1;
                    vcol += 1;
                    bogus!(1);
                }
                bogus!(1);
                vcol += 1;
            }
        }
        i += 1;
    }
    at_cursor!();
    if p.eol && i >= z.cl.len() {
        if col >= w && wrap {
            new_row!();
        }
        if col < w {
            cur.push(Item::Eol);
        }
    }
    out.rows.push(cur);
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The rows as text, for a line whose clusters in `hidden` are hidden (each one a run of its own).
    fn rows(
        s: &str,
        w: usize,
        level: usize,
        hidden: impl Fn(char) -> Option<Option<char>>,
    ) -> Vec<String> {
        let tabs = graphemes::Tabs {
            ts: 8,
            vts: &[],
            ctrl: false,
            eol: false,
            inl: &[],
            conc: &[],
        };
        let segs: Vec<ConcSeg> = s
            .chars()
            .enumerate()
            .filter_map(|(i, c)| {
                hidden(c).map(|ch| ConcSeg {
                    range: i..i + 1,
                    start: i,
                    ch: ch.filter(|&c| c != '\0'),
                    hl: 0,
                })
            })
            .collect();
        let row = ConcealRow {
            segs: &segs,
            first: 0,
            level,
            lcs: None,
        };
        conceal_flow(
            s,
            &FlowParams {
                list_tab: false,
                nowrap_lbr: false,
                w,
                wrap: true,
                sbr: "",
                bri: (0, false),
                tabs,
                lbr: 0,
                leftcol: 0,
                eol: false,
                want_vcol: usize::MAX,
                max_rows: 20,
                ext: &[],
                ww: graphemes::Wrap::NONE,
            },
            &row,
        )
        .rows
        .iter()
        .map(|r| {
            r.iter()
                .map(|it| match it {
                    Item::Head(t) => t.clone(),
                    Item::Indent(n) => " ".repeat(*n),
                    Item::Text(_, r) => s[r.clone()].to_string(),
                    Item::TabCell(..) => " ".into(),
                    Item::CtlCell(..) => "^".into(),
                    Item::Repl(_, c) => c.to_string(),
                    Item::Filler => ">".into(),
                    Item::Left => "<".into(),
                    Item::Eol => "$".into(),
                })
                .collect::<String>()
                .trim_end()
                .to_string()
        })
        .collect()
    }

    #[test]
    #[cfg_attr(
        miri,
        ignore = "safe layout logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    fn a_hidden_run_keeps_the_rows_of_the_text_and_leaves_blanks() {
        // 'conceallevel' 2, a window of 12 cells, `[語日😀]` with the conceal char `X`. Neovim 0.12.7 draws the `X` at the last cell too, where the `>` of the wide char
        // should be (it takes the replacement and keeps the `>` color): a bug that rim does not copy.
        let wide = |c: char| "語日😀".contains(c).then_some(Some('X'));
        assert_eq!(
            rows("é本本本本aa語日😀語bc", 12, 2, wide),
            ["é本本本本aa>", "XXXXbc"]
        );
        // The same without a replacement ('conceallevel' 3): the hidden chars take no cell on the screen, but go on counting for where the row ends (`boguscols`). (Neovim moves its pointer one byte on there, reads the rest of the char as
        // `<xx>` and draws a row of 8 cells: a bug that rim does not copy.)
        assert_eq!(
            rows("é本本本本aa語日😀語bc", 12, 3, |c| "語日😀"
                .contains(c)
                .then_some(None)),
            ["é本本本本aa", "bc"]
        );
    }

    #[test]
    #[cfg_attr(
        miri,
        ignore = "safe layout logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    fn a_tab_after_hidden_text_takes_its_cells() {
        // `[ae]` hidden with 'conceallevel' 3: the text after the Tab stays where it was.
        assert_eq!(
            rows("ab\tc", 12, 3, |c| (c == 'a').then_some(None)),
            ["b       c"]
        );
    }

    #[test]
    #[cfg_attr(
        miri,
        ignore = "safe layout logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    fn a_replacement_stands_for_the_first_cell_only() {
        let tabs = graphemes::Tabs {
            ts: 8,
            vts: &[],
            ctrl: false,
            eol: false,
            inl: &[],
            conc: &[],
        };
        let segs = [ConcSeg {
            range: 1..4,
            start: 1,
            ch: Some('+'),
            hl: 0,
        }];
        let row = ConcealRow {
            segs: &segs,
            first: 0,
            level: 2,
            lcs: None,
        };
        assert_eq!(row.conceal(0), None);
        assert_eq!(row.conceal(1), Some(Some('+')));
        assert_eq!(row.conceal(2), Some(None));
        // 'conceallevel' 1 shows a blank, or the `conceal:` of 'listchars', for a run without a char; 3 shows nothing.
        let seg = [ConcSeg {
            range: 0..2,
            start: 0,
            ch: None,
            hl: 0,
        }];
        assert_eq!(
            ConcealRow {
                segs: &seg,
                first: 0,
                level: 1,
                lcs: Some('#')
            }
            .conceal(0),
            Some(Some('#'))
        );
        assert_eq!(
            ConcealRow {
                segs: &seg,
                first: 0,
                level: 1,
                lcs: None
            }
            .conceal(0),
            Some(Some(' '))
        );
        assert_eq!(
            ConcealRow {
                segs: &seg,
                first: 0,
                level: 2,
                lcs: Some('#')
            }
            .conceal(0),
            Some(None)
        );
        assert_eq!(
            ConcealRow {
                segs: &seg,
                first: 0,
                level: 3,
                lcs: Some('#')
            }
            .conceal(0),
            Some(None)
        );
        let _ = tabs;
    }

    #[test]
    #[cfg_attr(
        miri,
        ignore = "safe layout logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    fn the_cursor_is_where_the_drawing_reaches_its_column() {
        let tabs = graphemes::Tabs {
            ts: 8,
            vts: &[],
            ctrl: false,
            eol: false,
            inl: &[],
            conc: &[],
        };
        let segs = [ConcSeg {
            range: 0..3,
            start: 0,
            ch: None,
            hl: 0,
        }];
        let row = ConcealRow {
            segs: &segs,
            first: 0,
            level: 3,
            lcs: None,
        };
        // Three cells hidden: the cursor on the fourth char is in the first cell.
        assert_eq!(
            conceal_flow(
                "abcdef",
                &FlowParams {
                    list_tab: false,
                    nowrap_lbr: false,
                    w: 10,
                    wrap: true,
                    sbr: "",
                    bri: (0, false),
                    tabs,
                    lbr: 0,
                    leftcol: 0,
                    eol: false,
                    want_vcol: 3,
                    max_rows: 5,
                    ext: &[],
                    ww: graphemes::Wrap::NONE
                },
                &row
            )
            .cursor,
            Some((0, 0))
        );
        assert_eq!(
            conceal_flow(
                "abcdef",
                &FlowParams {
                    list_tab: false,
                    nowrap_lbr: false,
                    w: 10,
                    wrap: true,
                    sbr: "",
                    bri: (0, false),
                    tabs,
                    lbr: 0,
                    leftcol: 0,
                    eol: false,
                    want_vcol: 5,
                    max_rows: 5,
                    ext: &[],
                    ww: graphemes::Wrap::NONE
                },
                &row
            )
            .cursor,
            Some((0, 2))
        );
    }
}
