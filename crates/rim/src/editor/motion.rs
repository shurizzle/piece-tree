//! Motions: char iterators, words, finds, brackets, screen lines, marks and searches.

use super::{
    Cmd, Editor, G_CARET, G_DOLLAR, G_DOWN, G_END, G_END_BACK, G_END_BACK_BIG, G_HOME, G_MID,
    G_MIDDLE, G_UNDER, G_UP, Kind, Mode, Pos, graphemes, search,
};

/// First char of each cluster of a line, then its `\n` if it has one, from byte `b` on.
#[cfg(test)]
struct FwdChars<'a> {
    s: std::borrow::Cow<'a, str>,
    b: usize,
    nl: bool,
}

#[cfg(test)]
impl Iterator for FwdChars<'_> {
    type Item = char;

    fn next(&mut self) -> Option<char> {
        match self.s[self.b..].chars().next() {
            Some(c) => {
                self.b = graphemes::next(&self.s, self.b);
                Some(c)
            }
            None => std::mem::take(&mut self.nl).then_some('\n'),
        }
    }
}

/// Clusters of a line backward from byte `b_end` (after the `\n` when `nl`), as their first char,
/// with the column of each.
struct BwdChars<'a> {
    s: std::borrow::Cow<'a, str>,
    b_end: usize,
    nl: bool,
    idx: usize,
}

impl Iterator for BwdChars<'_> {
    type Item = (usize, char);

    fn next(&mut self) -> Option<(usize, char)> {
        let c = if std::mem::take(&mut self.nl) {
            '\n'
        } else {
            if self.b_end == 0 {
                return None;
            }
            self.b_end = graphemes::prev(&self.s, self.b_end);
            self.s[self.b_end..].chars().next().expect("a cluster")
        };
        let idx = self.idx;
        self.idx = idx.wrapping_sub(1);
        Some((idx, c))
    }
}

/// The last char search (`lastc`, `lastcdir`, `last_t_cmd` of `search.c`): Neovim starts forward and with `t`, and
/// `setcharsearch()` can change the direction or the kind without a char.
#[derive(Clone, Copy)]
pub(super) struct CharSearch {
    pub ch: Option<char>,
    /// The composing chars that go with it.
    pub tail: super::parse::Tail,
    pub forward: bool,
    pub until: bool,
}

/// Motions that set the `''` mark when they move the cursor (vim "jumps").
pub(super) const JUMPS: &str = "Gg%nN*#HML`'(){}\u{E16F}";

/// `SEARCH_STAT_BUF_LEN`: the room of the count of a search.
const SEARCH_STAT_BUF_LEN: usize = 16;
/// `SEARCH_STAT_DEF_TIMEOUT` (ms).
const SEARCH_STAT_DEF_TIMEOUT: i64 = 40;

impl Editor {
    /// Clusters from `p` forward, as their first chars; each line but the last ends with `\n`. Lazy: a
    /// line is read in place and only as far as the caller consumes it, and the start is found
    /// through the line's index, so a word motion in a huge line costs the word.
    #[cfg(test)]
    pub(super) fn fwd(&self, p: Pos) -> impl Iterator<Item = (Pos, char)> + '_ {
        let text = self.buf.doc.text();
        let lines = text.line_count();
        let b0 = self.offset_of(p) - text.line_to_offset(p.0);
        (p.0..lines).flat_map(move |l| {
            let s = text.line(l);
            let (b, c0) = if l == p.0 { (b0, p.1) } else { (0, 0) };
            let chars = FwdChars {
                s,
                b,
                nl: l + 1 < lines,
            };
            chars.enumerate().map(move |(i, ch)| ((l, c0 + i), ch))
        })
    }

    /// Clusters from `p` backward, `p` included.
    pub(super) fn bwd(&self, p: Pos) -> impl Iterator<Item = (Pos, char)> + '_ {
        let text = self.buf.doc.text();
        let lines = text.line_count();
        let b0 = self.offset_of(p) - text.line_to_offset(p.0);
        (0..=p.0).rev().flat_map(move |l| {
            let s = text.line(l);
            let nl = l + 1 < lines;
            // `b_end`: end of the clusters still to give; `idx`: column of the next one (counted down).
            let (b_end, nl, idx) = if l == p.0 && b0 < s.len() {
                // The cursor is on a cluster of the line: start at it, the line break is after it.
                (graphemes::next(&s, b0), false, p.1)
            } else {
                // A line before the cursor's, or the cursor on the line break (or past it): all clusters.
                let n = self.line_chars(l);
                let nl = nl && (l < p.0 || p.1 >= n);
                (
                    s.len(),
                    nl,
                    (if nl { n } else { n.wrapping_sub(1) }).min(if l == p.0 {
                        p.1
                    } else {
                        usize::MAX
                    }),
                )
            };
            BwdChars { s, b_end, nl, idx }.map(move |(c, ch)| ((l, c), ch))
        })
    }

    /// `f`/`F`/`t`/`T` in the cursor line. Repeated `t`/`T` skip an adjacent match (vim default `cpo`).
    fn find(
        &self,
        kind: char,
        ch: char,
        tail: &super::parse::Tail,
        n: usize,
        repeat: bool,
    ) -> Option<(Pos, Kind)> {
        let line = self.buf.doc.text().line(self.win.line);
        let skip = usize::from(repeat && matches!(kind, 't' | 'T'));
        let needle: String = std::iter::once(ch)
            .chain(tail.chars().iter().copied())
            .collect();
        let needle = needle.as_bytes();
        // Byte searches (UTF-8 is self-synchronizing, so a hit is a char); columns are counted per hit.
        let hit = if matches!(kind, 'f' | 't') {
            let from = self.win.col + 1 + skip;
            let b = self.line_byte(self.win.line, from);
            let k = memchr::memmem::find_iter(&line.as_bytes()[b..], needle).nth(n - 1)?;
            from + graphemes::col_of(&line[b..], k)
        } else {
            let to = self.win.col.checked_sub(skip)?;
            let k = memchr::memmem::rfind_iter(
                &line.as_bytes()[..self.line_byte(self.win.line, to)],
                needle,
            )
            .nth(n - 1)?;
            self.line_col(self.win.line, k)
        };
        Some(match kind {
            'f' => ((self.win.line, hit), Kind::Inclusive),
            't' => ((self.win.line, hit - 1), Kind::Inclusive),
            'F' => ((self.win.line, hit), Kind::Exclusive),
            _ => ((self.win.line, hit + 1), Kind::Exclusive),
        })
    }

    /// `nv_csearch` after a successful char search: a Tab found by `f`, `t` (or `,` with an operator) keeps its width as `coladd`.
    fn csearch_coladd(&mut self, key: char, p: Pos, op: bool) {
        // (`cap->arg == FORWARD` is true for `f`, `t` and `,` only; `t_cmd` for `t` and `T`.)
        let tab = self.virtual_active()
            && self.char_at(p) == '\t'
            && matches!(key, 'f' | 't' | ',')
            && (key == 't' || op);
        self.pending_coladd = Some(if tab {
            self.cell_of(p).1.saturating_sub(1)
        } else {
            0
        });
    }

    /// `find_ident_at_pos` with `FIND_IDENT | FIND_STRING` (`*`, `#`, `Ctrl+R Ctrl+W`): the identifier under the cursor or the next
    /// one in the line, else the non-blank text; its start column, and whether it is an identifier (a word of class 2: `*` then
    /// matches it as a whole word). A word ends where the class of its chars changes (`日本語abc` is two).
    pub(super) fn word_under_cursor(&self) -> Option<(String, usize, bool)> {
        let line = self.buf.doc.text().line(self.win.line);
        let (b, end, ident) = find_ident_at(
            &line,
            self.line_byte(self.win.line, self.win.col),
            FIND_IDENT | FIND_STRING,
            &self.buf.opts.kw,
        )?;
        Some((line[b..end].to_string(), graphemes::col_of(&line, b), ident))
    }

    /// Byte offset of mark `m`, kept inside the text and on a char boundary (undo does not move marks).
    pub(super) fn mark(&self, m: char) -> Option<usize> {
        // `mark_get_motion`: `(`, `)`, `{` and `}` are where those motions would go from the cursor.
        if matches!(m, '(' | ')' | '{' | '}') {
            let text = self.buf.doc.text();
            let here = super::sentence::P {
                l: self.win.line,
                c: self.offset() - text.line_to_offset(self.win.line),
            };
            let p = if matches!(m, '(' | ')') {
                self.findsent(m == ')', 1, here)?
            } else {
                self.findpar(m == '}', 1, here.l, 0, false)?.0
            };
            return Some(text.line_to_offset(p.l) + p.c);
        }
        let mk = self.mark_get(m)?;
        Some(self.mark_offset(mk))
    }

    /// `linetabsize`: cells of the line, its end excluded.
    pub(super) fn linetabsize(&self, line: usize) -> usize {
        let s = self.buf.doc.text().line(line);
        let inl = self.inline_of(line);
        let end = graphemes::cells(
            &s,
            0,
            0,
            graphemes::Tabs {
                inl: &inl,
                ..self.buf.opts.tabs()
            },
            self.wrap_w(),
            usize::MAX,
        )
        .last()
        .map_or(0, |c| c.end());
        // `win_linetabsize` counts the inline text at the end of the line too (the size of its NUL).
        end + inl
            .iter()
            .filter(|i| i.byte >= s.len())
            .map(|i| i.left + i.right)
            .sum::<usize>()
    }

    /// `nv_screengo`: `dist` screen rows down or up from the cursor. The column wanted keeps the rows (it is a virtual
    /// column of the whole line, so `gj` then `gk` come back), and `$` sticks to the last column of a row. Returns
    /// the position reached and whether the cursor could move that far; the column wanted is left as Neovim does.
    pub(super) fn screengo(
        &mut self,
        down: bool,
        dist: usize,
        skip_conceal: bool,
    ) -> ((usize, usize), bool) {
        // `width1` is the text width of the first row of a line, `width2` of the others (wider with 'cpoptions' `n` and a number
        // column). A column wanted that goes below 0 is clipped to 0.
        // Before the first frame the width is `usize::MAX`: a line is one huge row.
        let wide = |w: usize| w.clamp(1, isize::MAX as usize / 4) as isize;
        let (w1, w2) = (wide(self.wrap_w().first), wide(self.wrap_w().rest));
        let last = self.line_count() - 1;
        let mut line = self.win.line;
        let from = line;
        // (Lines and columns are displayed ones: extmark-conceal under 'wrap' hides cells.)
        let mut linelen = self.linetabsize_disp(line) as isize;
        let atend = self.win.want_col == usize::MAX;
        let neg = self.win.want_neg;
        let mut cs = if atend {
            0
        } else if neg.0 < 0
            && !self.win.want_set
            && self.win.want_col == 0
            && (neg.1, neg.2) == (line, self.win.col)
        {
            neg.0
        } else {
            self.vcol2disp_vcol(line, self.win.want_col)
                .min(isize::MAX as usize) as isize
        };
        let rows_to = |linelen: isize| {
            if linelen > w1 {
                ((linelen - w1 - 1) / w2 + 1) * w2 + w1
            } else {
                w1
            }
        };
        if atend {
            let vcol = self.cursor_disp_vcol(self.cursor_vcols()) as isize;
            cs = w1 - 1;
            if vcol > cs {
                cs += ((vcol - cs - 1) / w2 + 1) * w2;
            }
        } else {
            cs = cs.min(rows_to(linelen) - 1);
        }
        let mut ok = true;
        for _ in 0..dist {
            if !down {
                if cs >= w1 && self.has_folding(line as i64 + 1).is_none() {
                    // This is negative when the rows after the first are the wider ones: coladvance clips it to column 0.
                    cs -= w2;
                } else {
                    if line == 0 {
                        ok = false;
                        break;
                    }
                    line = self.cursor_up_inner(line, 1, skip_conceal);
                    // (`w_cursor.lnum` moves with it: 'concealcursor' reveals the line it is in.)
                    self.win.line = line;
                    linelen = self.linetabsize_disp(line) as isize;
                    if linelen > w1 {
                        cs += ((linelen - w1 - 1) / w2 + 1) * w2;
                    }
                }
            } else if cs + w2 < rows_to(linelen) && self.has_folding(line as i64 + 1).is_none() {
                cs += w2;
            } else {
                if line >= last {
                    ok = false;
                    break;
                }
                line = self.cursor_down_inner(line, 1, skip_conceal);
                // (`w_cursor.lnum` moves with it: 'concealcursor' reveals the line it is in.)
                self.win.line = line;
                cs %= w2;
                // Below the number column when the first row is the narrower one.
                if cs >= w1 {
                    cs -= w2;
                }
                linelen = self.linetabsize_disp(line) as isize;
            }
        }
        // shortcut: the column wanted is kept as a count of cells, not negative, so a clipped column 0 is stored as 0 (Neovim keeps
        // the negative value until the next command); store it as it is when a signed column wanted exists.
        let negative = cs.min(0);
        let cs = cs.max(0) as usize;
        let (w1, w2) = (w1 as usize, w2 as usize);
        let (mut col, add) = if self.virtual_active() && atend {
            let (c, a, _) = self.coladvance2(line, false, true, usize::MAX);
            (c, a)
        } else {
            self.coladvance_pos(line, self.disp_vcol2vcol(line, cs))
        };
        self.pending_coladd = Some(add);
        if col > 0 && self.win.opts.wrap {
            // A char split at the end of the last row: advance a row, do not stay in it or move two.
            let mut virtcol = self.disp_vcol_at(line, col, self.vcols_at((line, col)));
            // The cells of 'showbreak' in front of the char are not its column (`vim_strsize(get_showbreak_value())`).
            if virtcol > w1 {
                virtcol = virtcol.saturating_sub(
                    self.sbr_text()
                        .chars()
                        .map(|c| graphemes::width(c.encode_utf8(&mut [0; 4]), 8))
                        .sum::<usize>(),
                );
            }
            let text = self.buf.doc.text().line(line);
            let c = text[graphemes::byte_of(&text, col)..]
                .chars()
                .next()
                .map_or(0, |c| c as u32);
            if down
                && virtcol < cs
                && cs <= w1
                && !super::messages::utf_printable(c)
                && c > 255
                && col < graphemes::count(&text).saturating_sub(1)
            {
                col += 1;
            }
            if virtcol > cs
                && (if cs < w1 {
                    cs > w1 / 2
                } else {
                    (cs - w1) % w2 > w2 / 2
                })
            {
                col -= 1;
            }
        }
        // Stick in the last column.
        // (Or keep the raw column wanted for `j`/`k`.)
        self.win.want_col = if atend {
            usize::MAX
        } else {
            self.disp_vcol2vcol(line, cs)
        };
        self.win.want_neg = (negative, line, col);
        self.win.line = from;
        ((line, col), ok)
    }

    /// Whether 'whichwrap' lets `key` (`h`, `l`, Space, Backspace, an arrow key) cross a line boundary.
    fn wraps(&self, key: char) -> bool {
        let ww = &self.buf.opts.whichwrap;
        match key {
            ' ' => ww.contains('s'),
            '\x08' => ww.contains('b'),
            'l' => {
                if self.arrow_key {
                    ww.contains('>')
                } else {
                    ww.contains('l')
                }
            }
            'h' => {
                if self.arrow_key {
                    ww.contains('<')
                } else {
                    ww.contains('h')
                }
            }
            _ => false,
        }
    }

    /// The end of `g<End>`: back over the blanks and the NUL (`ascii_iswhite_or_nul`, `oneleft`); the column wanted is the one it
    /// ends on when it moved.
    fn g_end_back(&mut self, mut pos: Pos) -> Pos {
        let from = pos;
        while pos.1 > 0
            && (pos.1 >= self.line_chars(pos.0) || matches!(self.char_at(pos), ' ' | '\t'))
        {
            pos.1 -= 1;
        }
        if pos != from {
            self.win.want_set = true;
        }
        pos
    }

    pub(super) fn motion(&mut self, cmd: &Cmd) -> Option<(Pos, Kind)> {
        // `nv_home`, `nv_end` with `CTRL`: `nv_goto` (`gg`, `G`); then `nv_dollar` for `<C-End>` (the count is the line only).
        if cmd.key == super::parse::CTRL_HOME_KEY {
            return self.motion(&Cmd { key: 'g', ..*cmd });
        }
        if cmd.key == super::parse::CTRL_END_KEY {
            let last = self.line_count() - 1;
            let l = cmd.count.map_or(last, |c| (c - 1).min(last));
            (self.win.want_col, self.win.want_set) = (usize::MAX, false);
            return Some(((l, self.line_chars(l).saturating_sub(1)), Kind::Inclusive));
        }
        if cmd.key == super::parse::HOME_KEY {
            // `nv_home`: `count0 = 1`, then `nv_pipe`.
            return self.motion(&Cmd {
                key: '|',
                count: None,
                ..*cmd
            });
        }
        let Cmd {
            key,
            count,
            op,
            arg,
            ..
        } = *cmd;
        self.no_adj_op_end = false;
        self.pending_coladd = None;
        let n = count.unwrap_or(1);
        let (line, col) = (self.win.line, self.win.col);
        let last = self.line_count() - 1;
        let first = |e: &Self, l: usize| ((l, e.first_non_blank(l)), Kind::Linewise);
        // `beginline(BL_SOL | BL_FIX)` after `G`, `gg`, `H`, `M`, `L` and `N%`.
        // `beginline(BL_WHITE | BL_FIX)`: not on the NUL of a line that is all blanks.
        let first_fix = |e: &Self, l: usize| {
            (
                (
                    l,
                    e.first_non_blank(l).min(e.line_chars(l).saturating_sub(1)),
                ),
                Kind::Linewise,
            )
        };
        Some(match key {
            // `nv_right` with 'virtualedit': each step asks for the cell right of the cursor (`oneright`).
            ' ' | 'l' if self.virtual_active() => {
                let (mut c, mut add) = (col, self.win.coladd);
                let mut moved = false;
                let mut inclusive = false;
                for _ in 0..n {
                    let v = self.vvcol(line, c, add).2;
                    let step = if c < self.line_chars(line) {
                        let ch = self.char_at((line, c));
                        if ch != '\t' && !ch.is_control() {
                            self.cell_of((line, c)).1
                        } else {
                            1
                        }
                    } else {
                        1
                    };
                    let want = v + step;
                    let (nc, na, _) = self.coladvance2(line, false, true, want);
                    if op.is_none() {
                        self.coladvance_cached(line, nc, want);
                    }
                    self.win.want_set = true;
                    if (nc, na) == (c, add) {
                        self.pending_coladd = Some(add);
                        if op.is_some() && !moved && self.line_chars(line) > 0 {
                            inclusive = true;
                        }
                        break;
                    }
                    (c, add, moved) = (nc, na, true);
                    self.pending_coladd = Some(add);
                }
                self.win.want_set = true;
                self.pending_coladd = Some(add);
                if !moved && op.is_none() {
                    self.beep_flush();
                }
                (
                    (line, c),
                    if inclusive {
                        Kind::Inclusive
                    } else {
                        Kind::Exclusive
                    },
                )
            }
            // `nv_left` with 'virtualedit': backwards until the cursor's cell is left of where it was (`oneleft`).
            'h' | '\x08' if self.virtual_active() => {
                let (l, mut c, mut add) = (line, col, self.win.coladd);
                let mut moved = false;
                for _ in 0..n {
                    let v = self.vvcol(l, c, add).2;
                    if v == 0 {
                        break;
                    }
                    let mut width = 1usize;
                    loop {
                        if width > v {
                            break;
                        }
                        let (nc, na, _) = self.coladvance2(l, false, true, v - width);
                        let nv = self.vvcol(l, nc, na).2;
                        if nv < v {
                            (c, add) = (nc, na);
                            break;
                        }
                        width += 1;
                    }
                    if add == 1 && c < self.line_chars(l) {
                        let ch = self.char_at((l, c));
                        if ch != '\t' && !ch.is_control() && self.cell_of((l, c)).1 > 1 {
                            add = 0;
                        }
                    }
                    moved = true;
                }
                self.pending_coladd = Some(add);
                if !moved && op.is_none() {
                    self.beep_flush();
                }
                ((l, c), Kind::Exclusive)
            }
            // `nv_right` and `nv_left` for the keys that can wrap to the next or the previous line ('whichwrap').
            ' ' | 'l' if key == ' ' || self.wraps(key) => {
                let visual = self.visual_past();
                let wrap = self.wraps(key);
                let (mut l, mut c, mut inclusive) = (line, col, false);
                for _ in 0..n {
                    let len = self.line_chars(l);
                    // `oneright` does not go on to the NUL, a Visual selection does (`past_line`).
                    if if visual { c < len } else { c + 1 < len } {
                        c += 1;
                        continue;
                    }
                    if wrap && l < last {
                        // The line break counts as a char for an operator: first the last char, then the break.
                        if op.is_some() && !inclusive && len > 0 {
                            inclusive = true;
                        } else {
                            (l, c, inclusive) = (l + 1, 0, false);
                        }
                        continue;
                    }
                    if op.is_some() && len > 0 {
                        inclusive = true;
                    }
                    break;
                }
                (
                    (l, c),
                    if inclusive {
                        Kind::Inclusive
                    } else {
                        Kind::Exclusive
                    },
                )
            }
            'h' | '\x08' if key == '\x08' || self.wraps(key) => {
                let wrap = self.wraps(key);
                let (mut l, mut c) = (line, col);
                for _ in 0..n {
                    if c > 0 {
                        c -= 1;
                        continue;
                    }
                    if wrap && l > 0 {
                        l -= 1;
                        c = self.coladvance(l, usize::MAX);
                        // The line break before the first char is deleted too: the cursor goes on the NUL.
                        if matches!(op, Some('d' | 'c')) && c < self.line_chars(l) {
                            c += 1;
                            self.no_adj_op_end = true;
                        }
                        continue;
                    }
                    break;
                }
                ((l, c), Kind::Exclusive)
            }
            'h' => ((line, col.saturating_sub(n)), Kind::Exclusive),
            // `nv_right` with an operator: the cursor goes as far right as `oneright` takes it, and a step that fails makes the motion
            // inclusive, with the cursor on the last char.
            'l' if op.is_some() && self.line_chars(line) > 0 => {
                let last = self.line_chars(line) - 1;
                if col + n > last {
                    ((line, last.max(col)), Kind::Inclusive)
                } else {
                    ((line, col + n), Kind::Exclusive)
                }
            }
            'l' => (
                (line, (col + n).min(self.line_chars(line))),
                Kind::Exclusive,
            ),
            // `cursor_down` and `cursor_up` fail on the last and the first line, so `dj` there changes nothing.
            'j' if self.cursor_down_fails(line) => return None,
            'k' if line == 0 => return None,
            'j' => {
                let l = self.cursor_down_inner(line, n, false);
                (self.vertical_wanted(l), Kind::Linewise)
            }
            'k' => {
                let l = self.cursor_up_inner(line, n, false);
                (self.vertical_wanted(l), Kind::Linewise)
            }
            // `nv_down` and `nv_up` with `cap->arg`: `j` and `k` that end on the first non-blank (`beginline(BL_WHITE | BL_FIX)`).
            '+' | '\r' if self.cursor_down_fails(line) => return None,
            '-' if line == 0 => return None,
            '+' | '\r' => {
                self.pending_coladd = Some(0);
                first_fix(self, self.cursor_down_inner(line, n, false))
            }
            '-' => {
                self.pending_coladd = Some(0);
                first_fix(self, self.cursor_up_inner(line, n, false))
            }
            // `nv_lineop` without an operator: `count - 1` lines down, the first non-blank.
            '_' if n > 1 && self.cursor_down_fails(line) => return None,
            '_' => {
                let l = if n > 1 {
                    self.cursor_down_inner(line, n - 1, false)
                } else {
                    line
                };
                // `nv_lineop`: a yank leaves the column alone, `d`, `<` and `>` (unless forced charwise or blockwise) go where the cursor
                // wanted, the others to the first non-blank.
                if op == Some('y')
                    || (matches!(op, Some('d' | '<' | '>'))
                        && !matches!(cmd.force, Some('v' | '\x16')))
                {
                    self.sol_wanted(l)
                } else {
                    self.pending_coladd = Some(0);
                    first_fix(self, l)
                }
            }
            // With 'nowrap' `gj` and `gk` work just like `j` and `k`.
            G_DOWN | G_UP if !self.win.opts.wrap => {
                if (key == G_DOWN && line >= last) || (key == G_UP && line == 0) {
                    return None;
                }
                let l = if key == G_DOWN {
                    (line + n).min(last)
                } else {
                    line.saturating_sub(n)
                };
                (self.vertical_wanted(l), Kind::Linewise)
            }
            G_DOWN | G_UP => {
                let inclusive = self.win.want_col == usize::MAX;
                let (pos, ok) = self.screengo(key == G_DOWN, n, false);
                if !ok {
                    // The cursor has moved to the column wanted before the move failed.
                    (self.win.line, self.win.col) = pos;
                    return None;
                }
                (
                    pos,
                    if inclusive {
                        Kind::Inclusive
                    } else {
                        Kind::Exclusive
                    },
                )
            }
            // `nv_g_home_m_cmd`: "g0", "g^" and "gm" are "0", "^" and the middle of the row of the cursor.
            G_HOME | G_CARET | G_MID => {
                let w = self.wrap_w();
                let wrap = self.win.opts.wrap && !w.is_none();
                let mut i = if wrap {
                    let (w1, w2) = (w.first, w.rest);
                    // (Rows hold displayed vcols: the cells extmark-conceal hides are left out.)
                    let vcol = self.cursor_disp_vcol(self.cursor_vcols());
                    let mut i = if vcol >= w1 && w2 > 0 {
                        (vcol - w1) / w2 * w2 + w1
                    } else {
                        0
                    };
                    // Below the 'smoothscroll' marker: just beyond it, so that the skipcol is not adjusted later.
                    if self.skipcol() > 0 && line == self.win.top {
                        let overlap =
                            self.sms_marker_overlap(self.gutter() as isize - self.col_off2());
                        if overlap > 0 && i as isize == self.skipcol() {
                            i += overlap as usize;
                        }
                    }
                    i
                } else {
                    self.win.left
                };
                if key == G_MID {
                    let off2 = if wrap && i > 0 { w.rest - w.first } else { 0 };
                    i += (self.win.text_w + off2) / 2;
                }
                let i = self.disp_vcol2vcol(line, i);
                let (mut c, add, _) = self.getvpos(line, i);
                self.pending_coladd = Some(add);
                self.win.want_set = true;
                if op.is_none() {
                    self.coladvance_cached(line, c, i);
                }
                if key == G_CARET {
                    // Also over the text extmark-conceal hides (`conceal_disp_byte` is NUL there); `oneright` does not go past the last
                    // char, but with 'virtualedit' it goes on to the end of the line.
                    let spans = self.extconceal_spans(line);
                    let n = self.line_chars(line);
                    let lim = if self.virtual_active() {
                        n
                    } else {
                        n.saturating_sub(1)
                    };
                    let from = c;
                    while c < lim && {
                        let b = self.line_byte(line, c);
                        match super::conceal::ext_span_at(&spans, b) {
                            None => matches!(self.char_at((line, c)), ' ' | '\t'),
                            Some(sp) => sp
                                .repl
                                .filter(|_| sp.start == b)
                                .is_none_or(|r| matches!(r, ' ' | '\t')),
                        }
                    } {
                        c += 1;
                    }
                    if c != from {
                        self.pending_coladd = Some(0);
                    }
                }
                ((line, c), Kind::Exclusive)
            }
            // "gM": the middle of the line, or `count` percent of it.
            G_MIDDLE => {
                let cells = self.linetabsize(line);
                let to = if count.is_some_and(|c| c > 0 && c <= 100) {
                    cells * n / 100
                } else {
                    cells / 2
                };
                self.win.want_set = true;
                let (c, add, _) = self.getvpos(line, to);
                self.pending_coladd = Some(add);
                if op.is_none() {
                    self.coladvance_cached(line, c, to);
                }
                ((line, c), Kind::Exclusive)
            }
            // `nv_g_dollar_cmd`: "$" for the screen row.
            G_DOLLAR | G_END => {
                let (pos, kind) = {
                    let w = self.wrap_w();
                    if self.win.opts.wrap && !w.is_none() {
                        self.win.want_col = usize::MAX;
                        if n == 1 {
                            // `update_curswant_force`: the column wanted is the one the cursor ends on.
                            (self.win.want_col, self.win.want_set) = (0, true);
                            let (w1, w2) = (w.first, w.rest);
                            let vcol = self.cursor_disp_vcol(self.cursor_vcols());
                            let mut i = w1 - 1;
                            if vcol >= w1 {
                                i += ((vcol - w1) / w2 + 1) * w2;
                            }
                            // (`i` is a displayed vcol, the cursor goes to its raw one.)
                            let ri = self.disp_vcol2vcol(line, i);
                            if self.virtual_active() {
                                let (c0, add0, _) = self.getvpos(line, ri);
                                let landed = self.vvcol(line, c0, add0).2;
                                self.win.want_col = landed;
                                self.win.want_set = false;
                                self.pending_coladd = Some(add0);
                                let disp = self.vcol2disp_vcol(line, landed);
                                let c = if c0 > 0 && disp > i { c0 - 1 } else { c0 };
                                ((line, c), Kind::Inclusive)
                            } else {
                                let mut c = self.coladvance(line, ri);
                                // A char that got split at the end of the row does not go on to the next one.
                                let raw = self.vcols_at((line, c));
                                let landed = raw.2;
                                if c > 0 && self.disp_vcol_at(line, c, raw) > i {
                                    // (The column wanted was set before the cursor moved back: it stays the one of the char it landed on.)
                                    (self.win.want_col, self.win.want_set) = (landed, false);
                                    c -= 1;
                                }
                                ((line, c), Kind::Inclusive)
                            }
                        } else {
                            let (pos, ok) = self.screengo(true, n - 1, false);
                            if !ok {
                                // `clearopbeep`, but `<End>` still goes back over the blanks.
                                (self.win.line, self.win.col) = if key == G_END {
                                    self.g_end_back(pos)
                                } else {
                                    pos
                                };
                                return None;
                            }
                            (pos, Kind::Inclusive)
                        }
                    } else {
                        (self.win.want_col, self.win.want_set) = (0, true);
                        let l = (line + n - 1).min(last);
                        let i = self.win.left + self.win.text_w - 1;
                        let (mut c, add) = if self.virtual_active() {
                            let (c, add, _) = self.getvpos(l, i);
                            (c, add)
                        } else {
                            (self.coladvance(l, i), 0)
                        };
                        // The char that does not fit moves one back.
                        // (`utf_ptr2cells` of the char: the inline text before it takes no part.)
                        let (_, e, _) = self.vcols_at((l, c));
                        let cw = {
                            let t = self.buf.doc.text().line(l);
                            let at = self.line_byte(l, c).min(t.len());
                            graphemes::iter(&t[at..])
                                .next()
                                .map_or(1, |g| graphemes::width(g, self.buf.opts.tabstop))
                        };
                        if c > 0 && cw > 1 && e > self.win.left + self.win.text_w {
                            c -= 1;
                        }
                        if self.virtual_active() {
                            let landed = self.vvcol(l, c, add).2;
                            self.win.want_col = landed;
                            self.win.want_set = false;
                            self.pending_coladd = Some(add);
                        }
                        ((l, c), Kind::Inclusive)
                    }
                };
                // `<End>` goes back over blanks (`ascii_iswhite_or_nul`, `oneleft`).
                let pos = if key == G_END {
                    self.g_end_back(pos)
                } else {
                    pos
                };
                (pos, kind)
            }
            // `nv_g_underscore_cmd`: the last non-blank of the line `count - 1` lines down.
            G_UNDER => {
                if n > 1 && line >= last {
                    // `curswant` is `MAXCOL` before `cursor_down` fails.
                    (self.win.want_col, self.win.want_set) = (usize::MAX, false);
                    return None;
                }
                let l = (line + n - 1).min(last);
                let mut c = self.line_chars(l).saturating_sub(1);
                while c > 0 && matches!(self.char_at((l, c)), ' ' | '\t') {
                    c -= 1;
                }
                ((l, c), Kind::Inclusive)
            }
            '0' => {
                self.pending_coladd = Some(0);
                ((line, 0), Kind::Exclusive)
            }
            // `nv_beginline` with `BL_WHITE | BL_FIX`: not onto the NUL of a line of blanks.
            '^' => {
                self.pending_coladd = Some(0);
                (
                    (
                        line,
                        self.first_non_blank(line)
                            .min(self.line_chars(line).saturating_sub(1)),
                    ),
                    Kind::Exclusive,
                )
            }
            '$' => {
                // `cursor_down` fails on the last line: the cursor stays and the operator is dropped.
                if n > 1 && line >= last {
                    (self.win.want_col, self.win.want_set) = (usize::MAX, false);
                    return None;
                }
                let l = (line + n - 1).min(last);
                let va = self.virtual_active();
                if !va || col < self.line_chars(line) || op.is_none() {
                    self.win.want_col = usize::MAX;
                }
                let (c, add, _) = self.getvpos(l, usize::MAX);
                if va && !matches!(self.mode, Mode::Visual(_)) {
                    // `coladvance2` with `finetune` sets `w_curswant` to the last cell, not `MAXCOL`.
                    let one_more = usize::from(
                        matches!(self.mode, Mode::Insert)
                            || self.visual_past()
                            || self.insert_one.is_some(),
                    );
                    let t = self.linetabsize(l) + one_more;
                    self.win.want_col = t.saturating_sub(1);
                }
                self.win.want_set = false;
                self.pending_coladd = Some(add);
                ((l, c), Kind::Inclusive)
            }
            // 'startofline' is off in Neovim: `G`, `gg`, `H`, `M`, `L` and `N%` keep the column the cursor wanted (`beginline(BL_SOL | BL_FIX)`).
            'g' | 'G' => {
                let l = count.map_or(if key == 'g' { 0 } else { last }, |c| (c - 1).min(last));
                self.sol_wanted(l)
            }
            // `nv_scroll`: `cursor_correct` keeps `scrolloff` lines between the cursor and the window edge, except with an operator.
            'H' | 'M' | 'L' => {
                let l = self.nv_scroll_line(key, n, op.is_none());
                self.sol_wanted(l)
            }
            // `N%` goes to N percent of the lines, rounded up (vim).
            '(' | ')' | '{' | '}' => {
                let r = self.sentence_motion(key, n)?;
                self.pending_coladd = Some(0);
                r
            }
            // `nv_brackets`: `[{`, `[(`, `]}`, `])`, `[#`, `]#`, `[*`, `[/`, `]*`, `]/`, `[m`, `]m`, `[M`, `]M`, and `[[`, `[]`, `]]`, `][`.
            '[' | ']' => {
                let a = arg?;
                if matches!(
                    (key, a),
                    ('[', '{' | '(' | '*' | '/' | '#' | 'm' | 'M')
                        | (']', '}' | ')' | '*' | '/' | '#' | 'm' | 'M')
                ) {
                    let p = self.bracket_block(key == '[', a, n)?;
                    self.pending_coladd = Some(0);
                    self.set_jump();
                    (p, Kind::Exclusive)
                } else if a == 'c' {
                    // "[c" and "]c": move to next or previous diff-change (`diff_move_to`, which sets the previous context mark).
                    let l = self.diff_move_to(key == ']', n)?;
                    self.pending_coladd = Some(0);
                    self.set_jump();
                    ((l, 0), Kind::Exclusive)
                } else if matches!(a, '[' | ']') {
                    // `[[` and `]]` go to a `{` in column 0, `[]` and `][` to a `}`; with an operator `]]` also stops at a `}`.
                    let what = if a == key { b'{' } else { b'}' };
                    let (p, inclusive) = self.findpar(
                        key == ']',
                        n,
                        line,
                        what,
                        op.is_some() && key == ']' && what == b'{',
                    )?;
                    // `both` can put the line after the last one: `check_cursor_lnum` keeps it in the buffer, on the end of the last line.
                    let last = self.line_count() - 1;
                    let pos = if p.l > last {
                        (last, 0)
                    } else {
                        self.pos_of(self.buf.doc.text().line_to_offset(p.l) + p.c)
                    };
                    // Without an operator the cursor goes to the first non-blank (`beginline(BL_WHITE | BL_FIX)`).
                    let pos = if op.is_none() {
                        (
                            pos.0,
                            self.first_non_blank(pos.0)
                                .min(self.line_chars(pos.0).saturating_sub(1)),
                        )
                    } else {
                        pos
                    };
                    self.pending_coladd = Some(0);
                    (
                        pos,
                        if inclusive {
                            Kind::Inclusive
                        } else {
                            Kind::Exclusive
                        },
                    )
                } else {
                    return None;
                }
            }
            // A search is typed on the command line (`search_op` for an operator): not a motion computed here.
            '/' | '?' => return None,
            '%' if count.is_some() => {
                let l = ((n.min(100) * (last + 1)).div_ceil(100)).saturating_sub(1);
                self.sol_wanted(l)
            }
            '%' => {
                // `nv_percent`: a `#if` is a linewise motion.
                self.pending_coladd = Some(0);
                let (p, linewise) = self.findmatch_percent()?;
                (
                    p,
                    if linewise {
                        Kind::Linewise
                    } else {
                        Kind::Inclusive
                    },
                )
            }
            // `nv_wordcmd`: `cw` is `ce` only with a char under the cursor (an empty line is the NUL, which is `dw`'s way) that is
            // no blank; a count of words of the same kind (`cpoptions` has `_`: `end_word(count, bigword, stop = true)`).
            'w' | 'W'
                if op == Some('c')
                    && col < self.line_chars(line)
                    && !matches!(self.char_at((line, col)), ' ' | '\t') =>
            {
                self.pending_coladd = Some(0);
                let (p, _) = self.end_word((line, col), n, key == 'W', true, false);
                (self.adjust_word_end((line, col), p), Kind::Inclusive)
            }
            'w' | 'W' => {
                self.pending_coladd = Some(0);
                let (p, ok) = self.fwd_word((line, col), n, key == 'W', op.is_some());
                if !ok && op.is_none() {
                    self.beep_flush();
                }
                // `nv_wordcmd` ends with `adjust_cursor`: a cursor on the NUL of a line goes back onto its last char and the motion is
                // inclusive (what a forced `v` then makes exclusive).
                let adjust = !self.virtual_active()
                    && !self.visual_past()
                    && self.ve_flags() & super::options::VE_ONEMORE == 0;
                if adjust && p.1 > 0 && p.1 >= self.line_chars(p.0) {
                    ((p.0, p.1 - 1), Kind::Inclusive)
                } else {
                    (p, Kind::Exclusive)
                }
            }
            'e' | 'E' => {
                self.pending_coladd = Some(0);
                let (p, ok) = self.end_word((line, col), n, key == 'E', false, false);
                if !ok && op.is_none() {
                    self.beep_flush();
                }
                (self.adjust_word_end((line, col), p), Kind::Inclusive)
            }
            // `nv_bck_word` and `nv_g_cmd`: a failing `b` or `ge` is `clearopbeep`, with an operator too.
            'b' | 'B' => {
                self.pending_coladd = Some(0);
                let (p, ok) = self.bck_word((line, col), n, key == 'B', false);
                if !ok {
                    self.beep_flush();
                    // The cursor stays where the counts that worked took it; an operator is dropped.
                    if op.is_some() {
                        return None;
                    }
                }
                (p, Kind::Exclusive)
            }
            G_END_BACK | G_END_BACK_BIG => {
                self.pending_coladd = Some(0);
                let (p, ok, finished) =
                    self.bckend_word((line, col), n, key == G_END_BACK_BIG, false);
                self.ge_early = !finished;
                if !ok {
                    self.beep_flush();
                    if op.is_some() {
                        return None;
                    }
                }
                (p, Kind::Inclusive)
            }
            'n' | 'N' => {
                let back = self.last_search.as_ref().is_some_and(|s| s.back);
                let forward = back == (key == 'N');
                let (to, kind, wrapped) = self.search_motion_wrapped(forward, n, None)?;
                self.pending_coladd = Some(0);
                // `nv_next`: an offset that puts the cursor back where it was (on the last char of the text) does not get stuck there: the
                // search is done again with one more.
                let shown = (to.0, to.1.min(self.line_chars(to.0).saturating_sub(1)));
                if !wrapped && kind != Kind::Linewise && shown == (self.win.line, self.win.col) {
                    let (to, kind) = self.search_motion(forward, n + 1, None)?;
                    (
                        (to.0, to.1.min(self.line_chars(to.0).saturating_sub(1))),
                        kind,
                    )
                } else {
                    // (`normal_search`: `check_cursor`, an offset past the end of the line is on its last char, the motion stays exclusive.)
                    (shown, kind)
                }
            }
            '*' | '#' => {
                let Some((word, start, ident)) = self.word_under_cursor() else {
                    self.error("E348: No string under cursor");
                    return None;
                };
                // `nv_ident`: the pattern as Neovim writes it goes into the search history.
                let aux = if key == '*' {
                    "/.*~[^$\\"
                } else {
                    "/?.*~[^$\\"
                };
                let mut hist = String::from(if ident { "\\<" } else { "" });
                for c in word.chars() {
                    if aux.contains(c) {
                        hist.push('\\');
                    }
                    hist.push(c);
                }
                if ident {
                    hist.push_str("\\>");
                }
                self.history.init(self.buf.opts.history);
                self.history
                    .add(super::cmdhist::HIST_SEARCH, &hist, '\0', Some(self.maptick));
                let mut s = search::Search::word(&word, ident, self.buf.opts.ignorecase);
                // (The pattern as Neovim makes it: what `n` writes and `searchcount()` counts.)
                s.pat = hist;
                s.back = key == '#';
                // `no_smartcase`: `*` and `#` do not use 'smartcase'.
                s.no_scs = true;
                self.set_last_search(Some(s));
                self.set_vim_var_nr("searchforward", i64::from(key == '*'));
                let from = self.offset_of((line, start));
                let r = self.search_motion(key == '*', n, Some(from))?;
                self.pending_coladd = Some(0);
                r
            }
            'f' | 'F' | 't' | 'T' => {
                let ch = arg.expect("parse requires an argument");
                self.last_find = CharSearch {
                    ch: Some(ch),
                    tail: cmd.tail,
                    forward: matches!(key, 'f' | 't'),
                    until: matches!(key, 't' | 'T'),
                };
                let p = self.find(key, ch, &cmd.tail, n, false)?;
                self.csearch_coladd(key, p.0, op.is_some());
                p
            }
            ';' | ',' => {
                let CharSearch {
                    ch,
                    tail,
                    forward,
                    until,
                } = self.last_find;
                let k = match (forward == (key == ';'), until) {
                    (true, false) => 'f',
                    (false, false) => 'F',
                    (true, true) => 't',
                    (false, true) => 'T',
                };
                let ch = ch?;
                let p = self.find(k, ch, &tail, n, true)?;
                self.csearch_coladd(key, p.0, op.is_some());
                p
            }
            '|' => {
                // `nv_pipe`: the column wanted is the one asked for, also when the line is shorter.
                (self.win.want_col, self.win.want_set) = (n - 1, false);
                let (c, add, _) = self.getvpos(line, n - 1);
                self.pending_coladd = Some(add);
                // `coladvance` leaves `w_virtcol` at the column it was asked for.
                if op.is_none() {
                    self.coladvance_cached(line, c, n - 1);
                }
                ((line, c), Kind::Exclusive)
            }
            super::G_BYTE => (self.pos_of(self.byte_pos(n - 1)), Kind::Exclusive),
            '`' | '\'' => {
                let m = match arg.expect("parse requires an argument") {
                    '`' => '\'',
                    m => m,
                };
                if m.is_ascii_uppercase() || m.is_ascii_digit() {
                    self.resolve_global_mark(m);
                }
                // A file mark of another buffer takes the window there.
                if let Some(id) = self.file_mark_elsewhere(m) {
                    // `buflist_getfile` -> `getfile`.
                    if op.is_some() || !self.check_can_set_curbuf(false) {
                        return None;
                    }
                    self.set_jump();
                    self.enter_buffer_msg(id, false);
                }
                let Some(off) = self.mark(m) else {
                    // `mark_check`: `mark_get` has no mark of that name (`:` is one only in a prompt buffer).
                    let known = m.is_ascii_alphanumeric() || "[]<>'`\"^.(){}".contains(m);
                    self.error(if known {
                        "E20: Mark not set"
                    } else {
                        "E78: Unknown mark"
                    });
                    return None;
                };
                let p = self.pos_of(off);
                let add = self.mark_get(m).map_or(0, |mk| mk.coladd);
                let add = self.adjust_wide_coladd(p, add);
                self.pending_coladd = Some(if key == '`' && self.virtual_active() {
                    add
                } else {
                    0
                });
                if key == '`' {
                    (p, Kind::Exclusive)
                } else {
                    first(self, p.0)
                }
            }
            _ => unreachable!("not a motion: {key:?}"),
        })
    }

    /// Char boundary at or before byte `b`, clamped to the text (`go`, `:goto`).
    pub(super) fn byte_pos(&self, b: usize) -> usize {
        self.buf.doc.text().floor_char_boundary(b)
    }

    /// `adjust_cursor` of `nv_wordcmd`: a word end that landed on the NUL of its line (and moved) is the last char of it.
    fn adjust_word_end(&self, start: Pos, p: Pos) -> Pos {
        let can = !self.virtual_active() && self.ve_flags() & super::options::VE_ONEMORE == 0;
        if can && p > start && p.1 > 0 && p.1 >= self.line_chars(p.0) && !self.visual_past() {
            (p.0, p.1 - 1)
        } else {
            p
        }
    }

    /// `beginline(BL_SOL | BL_FIX)`: with 'startofline' the first non-blank (column 0, no `coladd`), else `coladvance(w_curswant)`.
    fn sol_wanted(&mut self, l: usize) -> (Pos, Kind) {
        if self.global_opts.startofline {
            self.pending_coladd = Some(0);
            return ((l, self.sol_col(l)), Kind::Linewise);
        }
        let (c, add, _) = self.getvpos(l, self.win.want_col);
        self.pending_coladd = Some(add);
        if self.virtual_active()
            && self.win.want_col == usize::MAX
            && !matches!(self.mode, Mode::Visual(_))
        {
            let one_more = usize::from(
                matches!(self.mode, Mode::Insert)
                    || self.visual_past()
                    || self.insert_one.is_some(),
            );
            let t = self.linetabsize(l) + one_more;
            self.win.want_col = t.saturating_sub(1);
        }
        ((l, c), Kind::Linewise)
    }

    /// `cursor_down`/`cursor_up` after the line changed: `coladvance(w_curswant)`.
    fn vertical_wanted(&mut self, l: usize) -> Pos {
        let (c, add, _) = self.getvpos(l, self.win.want_col);
        self.pending_coladd = Some(add);
        if self.virtual_active()
            && self.win.want_col == usize::MAX
            && !matches!(self.mode, Mode::Visual(_))
        {
            let one_more = usize::from(
                matches!(self.mode, Mode::Insert)
                    || self.visual_past()
                    || self.insert_one.is_some(),
            );
            let t = self.linetabsize(l) + one_more;
            self.win.want_col = t.saturating_sub(1);
        }
        (l, c)
    }

    /// Moves the cursor to a motion's target in Normal or Visual mode; jumps set the `''` mark.
    pub(super) fn move_to(&mut self, key: char, to: Pos) {
        // `nv_goto` sets the mark whether the cursor moves or not.
        // `<C-Home>` and `<C-End>` set the mark as `gg` and `G` do, but `checkpcmark` takes it back when the cursor ends where it was.
        let ctrl_goto = matches!(
            key,
            super::parse::CTRL_HOME_KEY | super::parse::CTRL_END_KEY
        ) && to != (self.win.line, self.win.col);
        if ctrl_goto
            || (JUMPS.contains(key)
                && (to != (self.win.line, self.win.col) || matches!(key, 'G' | 'g')))
        {
            self.set_jump();
        }
        let key = match key {
            super::parse::HOME_KEY => '|',
            super::parse::CTRL_HOME_KEY => 'g',
            super::parse::CTRL_END_KEY => '$',
            k => k,
        };
        let from = (self.win.line, self.win.col);
        let add = self.pending_coladd.take();
        let old_add = self.win.coladd;
        self.win.line = to.0;
        let col = to.1.min(self.line_chars(to.0).saturating_sub(1));
        match key {
            // `coladvance` already allows the position past the end where the mode does (Visual).
            'j' | 'k' | G_DOWN | G_UP | '|' | 'g' | 'G' | 'H' | 'M' | 'L' | '%' => {
                self.win.col = to.1.min(self.line_chars(to.0));
                // `beginline` with 'startofline' sets `w_curswant`.
                self.win.want_set |=
                    self.global_opts.startofline && matches!(key, 'g' | 'G' | 'H' | 'M' | 'L');
                // A plain `%` (a bracket) and `{count}%` both leave the column wanted to be worked out again.
                self.win.want_set |= key == '%';
            }
            G_HOME | G_CARET | G_MID | G_MIDDLE | G_DOLLAR | G_END => {
                self.win.col = to.1.min(self.line_chars(to.0))
            }
            '$' => {
                // `coladvance(MAXCOL)`: in Visual mode the cursor goes on the position past the last char; the wanted column
                // was set by the motion (`nv_dollar`).
                self.win.col = to.1.min(self.line_chars(to.0));
            }
            // `oneright`/`oneleft` set `w_set_curswant` only when they moved.
            'h' | 'l' | ' ' | '\x08' => {
                // `nv_right`: in Visual mode `l` goes on to the position past the last char (`past_line`); 'onemore' and
                // 'virtualedit' too.
                let limit = if self.visual_past()
                    || self.virtual_active()
                    || self.ve_flags() & super::options::VE_ONEMORE != 0
                {
                    self.line_chars(to.0)
                } else {
                    self.line_chars(to.0).saturating_sub(1)
                };
                let col = to.1.min(limit);
                let moved = from != (to.0, col) || add.is_some_and(|a| old_add != a);
                self.win.col = col;
                self.win.want_set |= moved;
                // `nv_left`, `nv_right`: nothing moved at all.
                if !moved {
                    self.beep_flush();
                }
            }
            // `fwd_word` that fails on the last word leaves the cursor on the NUL, where Visual mode may stay (`check_cursor_col`).
            // `findsent` and `findpar` may end on the NUL where Visual mode allows the cursor.
            '(' | ')' | '{' | '}'
                if self.visual_past()
                    || self.virtual_active()
                    || self.ve_flags() & super::options::VE_ONEMORE != 0 =>
            {
                self.win.col = to.1.min(self.line_chars(to.0));
                self.win.want_set = true;
            }
            'w' | 'W' | 'e' | 'E'
                if self.visual_past()
                    || self.virtual_active()
                    || self.ve_flags() & super::options::VE_ONEMORE != 0 =>
            {
                self.win.col = to.1.min(self.line_chars(to.0));
                self.win.want_set = true;
            }
            _ => self.set_col(col),
        }
        if let Some(a) = add {
            self.win.coladd = a;
        }
        self.fdo_motion(key, from);
        // `oneright`, `oneleft`, `beginline`, `bck_word`, `bckend_word`, `nv_pipe` and `nv_screengo` end with `adjust_skipcol`
        // (`nv_pipe` for the column it ends in, not column zero).
        // `bckend_word` leaves early (no `adjust_skipcol`) at the start of the file or an `eol` stop.
        let early =
            std::mem::take(&mut self.ge_early) && matches!(key, G_END_BACK | G_END_BACK_BIG);
        if !early
            && matches!(
                key,
                G_HOME
                    | G_CARET
                    | G_MID
                    | G_MIDDLE
                    | ' '
                    | '\x08'
                    | 'h'
                    | 'l'
                    | 'b'
                    | 'B'
                    | '0'
                    | '^'
                    | '_'
                    | '+'
                    | '-'
                    | '\r'
                    | 'H'
                    | 'M'
                    | 'L'
                    | 'G'
                    | 'g'
                    | G_END_BACK
                    | G_END_BACK_BIG
                    | G_DOWN
                    | G_UP
                    | '|'
            )
        {
            self.adjust_skipcol();
        }
    }

    /// Records the cursor as the `''` mark and in the jump list before a jump.
    pub(super) fn set_jump(&mut self) {
        // `setpcmark`: for `:global` the mark is set only once, by `:global` itself; `:argdo` and its relatives set it before they run.
        if self.scripts.global_busy || self.scripts.listcmd_busy || self.scripts.cmod_keepjumps {
            return;
        }
        self.win.prev_pcmark = self.win.pcmark;
        self.win.pcmark = self.mark_at(self.offset());
        self.push_jump();
    }

    /// `checkpcmark`: when the cursor did not move since the context mark was set (or it is not set) the previous one comes back.
    pub(super) fn checkpcmark(&mut self) {
        if self.win.prev_pcmark.line != super::changemarks::GONE
            && (self.win.pcmark == self.mark_at(self.offset())
                || self.win.pcmark.line == super::changemarks::GONE)
        {
            self.win.pcmark = self.win.prev_pcmark;
        }
        // It has been checked.
        self.win.prev_pcmark.line = super::changemarks::GONE;
    }

    /// The `n`-th match of `last_search` forward or backward from byte `from` (the cursor by
    /// default), wrapping, with the search offset applied. Sets the wrap or not-found message.
    pub(super) fn search_motion(
        &mut self,
        forward: bool,
        n: usize,
        from: Option<usize>,
    ) -> Option<(Pos, Kind)> {
        self.search_motion_wrapped(forward, n, from)
            .map(|(p, k, _)| (p, k))
    }

    /// [`Editor::search_motion`], and whether the search wrapped around the end of the text.
    pub(super) fn search_motion_wrapped(
        &mut self,
        forward: bool,
        n: usize,
        from: Option<usize>,
    ) -> Option<(Pos, Kind, bool)> {
        let Some(s) = self.last_search.clone() else {
            self.error("E35: No previous regular expression");
            return None;
        };
        // `searchit` with `RE_LAST`: the last pattern compiled with the options as they are now.
        let re = s.regex(&self.buf.opts);
        self.set_no_hlsearch(false);
        // `SEARCH_END`: forward with an `e` offset, the end of a match has to be after the cursor.
        let end_fwd = forward && matches!(s.offset, search::Offset::End(_));
        let end_back = !forward && matches!(s.offset, search::Offset::End(_));
        // `do_search`: a char offset is taken back from where the search starts, so `?pat?e+2` or `/pat/s-2` does not find the match it
        // is on again; past the start or the end of the text, every match is after (before) it.
        let start = from.map_or((self.win.line, self.win.col), |f| self.pos_of(f));
        let k = match s.offset {
            search::Offset::Start(k) | search::Offset::End(k) => k,
            _ => 0,
        };
        let (start, edge) = self.step_chars_edge(start, -k);
        let mut cur = self.offset_of(start);
        let mut found = None;
        let mut any_wrapped = false;
        let dirc = if forward { '/' } else { '?' };
        let cursor = (self.win.line, self.win.col);
        let echo = self.search_echo(dirc, &s);
        for i in 0..n {
            let text = self.buf.doc.text();
            let r = if i == 0 && edge && forward == (k > 0) {
                if forward {
                    text.find_from(&re, 0).map(|m| (m, false))
                } else {
                    search::find_backward(text, &re, text.len())
                }
            } else if end_fwd {
                self.find_match_end(&re, cur)
            } else if end_back {
                self.find_match_end_back(&re, cur)
            } else {
                self.find_match(&re, forward, cur)
            };
            let Some((m, wrapped)) = r else {
                // (`searchit`: without 'wrapscan' the end it stopped at is the error.)
                self.error(if self.buf.opts.wrapscan {
                    format!("E486: Pattern not found: {}", s.pat)
                } else {
                    search::no_wrap_error(!forward, &s.pat)
                });
                return None;
            };
            if wrapped && !self.buf.opts.wrapscan {
                self.error(search::no_wrap_error(!forward, &s.pat));
                return None;
            }
            if wrapped {
                any_wrapped = true;
                // (Without `S` the count says it, a `W` before it.)
                if !self.buf.opts.shortmess('s') && self.buf.opts.shortmess('S') {
                    self.warn(if forward {
                        "search hit BOTTOM, continuing at TOP"
                    } else {
                        "search hit TOP, continuing at BOTTOM"
                    });
                }
            }
            // (`searchit` goes on from the end of a match with `SEARCH_END`: its last char.)
            cur = if (end_fwd || end_back) && !m.is_empty() {
                self.buf.doc.text().floor_char_boundary(m.end - 1)
            } else {
                m.start
            };
            found = Some(m);
        }
        let m = found?;
        // `do_search`: the pattern was found after the search wrapped.
        if any_wrapped {
            self.apply_autocmds(
                super::script::auevents::EVENT_SEARCHWRAPPED,
                None,
                None,
                false,
                None,
            );
        }
        let (p, k) = self.offset_target(&m, s.offset);
        if let Some(buf) = echo {
            // `cmdline_search_stat`: counted again for a count, an offset, or a closed fold the search does not open.
            let fold = !self.global_opts.foldopen.split(',').any(|f| f == "search")
                && self.has_folding(cursor.0 as i64 + 1).is_some();
            let recompute = n != 1 || p != self.pos_of(m.start) || fold;
            let top_bot = any_wrapped && !self.buf.opts.shortmess('s');
            self.search_stat_msg(dirc, buf, p, cursor, top_bot, recompute, &s.pat);
        }
        Some((p, k, any_wrapped))
    }

    /// The bytes of the shown search, as `do_search` sizes `msgbuf`: up to the shown command (all the rows a message scrolled), at least
    /// room for the count.
    fn search_msg_room(&self) -> usize {
        let ch = self.buf.opts.cmdheight.max(1);
        // (A search line that scrolled the screen: all the columns of its rows, `(Rows - msg_row) * Columns - 1`.)
        if self.msgs.typed_rows > 0 {
            self.msgs.typed_rows * self.cols - 1
        } else if self.msgs.scrolled {
            ch * self.cols - 1
        } else {
            (ch - 1) * self.cols + self.sc_col() - 1
        }
    }

    /// `do_search` with `SEARCH_ECHO`: before searching, the direction, the pattern and the offset are written (`msgbuf`, padded with
    /// blanks to where the count goes, cut in the middle when longer than the room). The padded text when the count follows (no `S` in
    /// 'shortmess').
    fn search_echo(&mut self, dirc: char, s: &search::Search) -> Option<String> {
        let stat = !self.buf.opts.shortmess('S');
        // (`messaging()`: nothing with 'cmdheight' 0.)
        if self.scripts.msg_silent > 0 || (self.cmd_silent && !stat) || self.buf.opts.cmdheight == 0
        {
            return None;
        }
        let off = match s.offset {
            search::Offset::None | search::Offset::Start(0) => String::new(),
            search::Offset::Start(k) => format!("{dirc}s{k:+}"),
            search::Offset::End(0) => format!("{dirc}e"),
            search::Offset::End(k) => format!("{dirc}e{k:+}"),
            search::Offset::Lines(k) => format!("{dirc}{k:+}"),
        };
        let size = if stat {
            self.search_msg_room()
                .max(s.pat.len() + off.len() + SEARCH_STAT_BUF_LEN + 3)
        } else {
            s.pat.len() + off.len() + 3
        };
        // A composing char first is drawn on a blank (`utf_iscomposing_first`: of no width).
        let lead = if s
            .pat
            .chars()
            .next()
            .is_some_and(|c| c != '\0' && unicode_width::UnicodeWidthChar::width(c) == Some(0))
        {
            " "
        } else {
            ""
        };
        // (Typed by a `<silent>` mapping only the count is written.)
        let mut buf = if self.cmd_silent {
            String::new()
        } else {
            format!("{dirc}{lead}{}{off}", s.pat)
        };
        let pad = (size - 1).saturating_sub(buf.len());
        buf.push_str(&" ".repeat(pad));
        // `msg_strtrunc(msgbuf, true)`.
        let room = self.search_msg_room();
        if room > 0 && super::messages::cells(&buf) > room {
            buf = super::messages::trunc_string(&buf, room);
        }
        if self.win.opts.rightleft && self.win.opts.rightleftcmd.starts_with('s') {
            // Shown on the left, reversed: the 'ruler' and 'showcmd' would blank it out on the right.
            let rev: String = super::graphemes::iter(&buf).rev().collect();
            let text = rev.trim_start_matches(' ');
            buf = format!("{text}{}", " ".repeat(rev.len() - text.len()));
        }
        if !self.cmd_silent {
            let keep = self.buf.opts.msg_history;
            self.capture_msg(&buf, false);
            // (Below the messages of a hit-enter prompt what comes next is written over it: `gotocmdline` goes back to its row.)
            if !self.msgs.under {
                self.msgs
                    .show_with(super::messages::Level::Info, buf.clone(), keep, false);
            }
            // (`gotocmdline` starts a message: a redirection gets its line break.)
            self.capture_msg("", false);
            // `gotocmdline`: `msg_start`, `msg_row = cmdline_row`, below the messages of a hit-enter prompt.
            (self.msgs.didout, self.msgs.below) = (false, self.msgs.under);
        }
        stat.then_some(buf)
    }

    /// `cmdline_search_stat`: `[cur/cnt]` (a `W` before it when the search wrapped) at the end of `buf`, written as a warning that stays
    /// after the redraw (`give_warning`, out of the history).
    #[allow(clippy::too_many_arguments)]
    fn search_stat_msg(
        &mut self,
        dirc: char,
        mut buf: String,
        p: Pos,
        cursor: Pos,
        wrapped: bool,
        recompute: bool,
        pat: &str,
    ) {
        let pos_t = |e: &Self, (l, c): Pos| {
            (
                l + 1,
                super::graphemes::byte_of(&e.buf.doc.text().line(l), c),
            )
        };
        let (p, cursor) = (pos_t(self, p), pos_t(self, cursor));
        let max = self.buf.opts.maxsearchcount as i64;
        let Some(st) = self.update_search_stat(
            dirc as u8,
            p,
            cursor,
            pat,
            recompute,
            max,
            SEARCH_STAT_DEF_TIMEOUT,
        ) else {
            return;
        };
        if st.cur <= 0 {
            return;
        }
        let rl = self.win.opts.rightleft && self.win.opts.rightleftcmd.starts_with('s');
        let (cur, cnt) = (st.cur, st.cnt);
        let mut t = if st.incomplete == 1 {
            "[?/??]".to_string()
        } else if cnt > max && cur > max {
            format!("[>{max}/>{max}]")
        } else if cnt > max {
            if rl {
                format!("[>{max}/{cur}]")
            } else {
                format!("[{cur}/>{max}]")
            }
        } else if rl {
            format!("[{cnt}/{cur}]")
        } else {
            format!("[{cur}/{cnt}]")
        };
        if wrapped && t.len() + 2 < SEARCH_STAT_BUF_LEN {
            t.insert_str(0, "W ");
        }
        let len = t.len().min(buf.len());
        let at = buf.floor_char_boundary(buf.len() - len);
        buf.truncate(at);
        buf.push_str(&t[..len]);
        // `give_warning(msgbuf, false, false)`: not in the group of warnings, kept for the redraw.
        self.set_vv("warningmsg", &buf);
        let keep = self.buf.opts.msg_history;
        self.capture_msg(&buf, false);
        self.msgs
            .show_with(super::messages::Level::Info, buf.clone(), keep, false);
        self.msgs.no_wait = Some(self.msgs.seq);
        if !self.msgs.scrolled {
            self.keep_msg = Some((self.msgs.seq, false));
        }
    }

    /// Where the search offset `offset` puts the cursor for match `m` (`do_search` after `searchit`), and the kind of motion.
    pub(super) fn offset_target(
        &self,
        m: &std::ops::Range<usize>,
        offset: search::Offset,
    ) -> (Pos, Kind) {
        let text = self.buf.doc.text();
        match offset {
            search::Offset::None => (self.pos_of(m.start), Kind::Exclusive),
            search::Offset::Start(k) => (self.step_chars(self.pos_of(m.start), k), Kind::Exclusive),
            search::Offset::End(k) => {
                let last = if m.is_empty() {
                    m.end
                } else {
                    text.char_to_offset(text.offset_to_char(m.end) - 1)
                };
                (self.step_chars(self.pos_of(last), k), Kind::Inclusive)
            }
            search::Offset::Lines(k) => {
                // (In column 1, not at the first non-blank: `do_search` sets `pos.col = 0`.)
                let l = self
                    .pos_of(m.start)
                    .0
                    .saturating_add_signed(k)
                    .min(self.line_count() - 1);
                ((l, 0), Kind::Linewise)
            }
        }
    }

    /// `k` chars from `p` as `incl`/`decl` step: over the line ends, where a line that is not empty has no position of its own; at the
    /// start of the text, or past the last char of the text, it stops.
    pub(super) fn step_chars(&self, p: Pos, k: isize) -> Pos {
        self.step_chars_edge(p, k).0
    }

    /// [`Editor::step_chars`], and whether it stopped short at the start or the end of the text.
    pub(super) fn step_chars_edge(&self, (mut line, mut col): Pos, k: isize) -> (Pos, bool) {
        let last = self.line_count() - 1;
        for _ in 0..k.unsigned_abs() {
            let len = self.line_chars(line);
            if k > 0 {
                if col + 1 < len {
                    col += 1;
                } else if line < last {
                    (line, col) = (line + 1, 0);
                } else {
                    // (`inc` reaches the NUL of the last line and stops there.)
                    col = len;
                    return ((line, col), true);
                }
            } else if col > 0 {
                col -= 1;
            } else if line > 0 {
                line -= 1;
                col = self.line_chars(line).saturating_sub(1);
            } else {
                return ((line, col), true);
            }
        }
        ((line, col), false)
    }

    /// `searchit` with `SEARCH_END` forward: from the start of the line of byte `cur`, the first match whose last char is after
    /// `cur`; else the first of the text (wrapped).
    pub(super) fn find_match_end(
        &self,
        re: &piece_tree::Regex,
        cur: usize,
    ) -> Option<(std::ops::Range<usize>, bool)> {
        let text = self.buf.doc.text();
        let mut p = text.line_to_offset(self.pos_of(cur).0);
        while let Some(m) = text.find_from(re, p) {
            let last = if m.is_empty() {
                m.start
            } else {
                text.char_to_offset(text.offset_to_char(m.end) - 1)
            };
            if last > cur {
                return Some((m, false));
            }
            p = if m.is_empty() {
                text.char_to_offset((text.offset_to_char(m.end) + 1).min(text.char_count()))
            } else {
                m.end
            };
            if p >= text.len() && m.is_empty() {
                break;
            }
        }
        text.find_from(re, 0).map(|m| (m, true))
    }

    /// `searchit` with `SEARCH_END` backward: the last match whose last char is before byte `cur` (an empty one at or before it); else the
    /// last of the text (wrapped).
    pub(super) fn find_match_end_back(
        &self,
        re: &piece_tree::Regex,
        cur: usize,
    ) -> Option<(std::ops::Range<usize>, bool)> {
        let text = self.buf.doc.text();
        let (mut before, mut any) = (None, None);
        let mut p = 0;
        while let Some(m) = text.find_from(re, p) {
            let ok = if m.is_empty() {
                m.start <= cur
            } else {
                text.char_to_offset(text.offset_to_char(m.end) - 1) < cur
            };
            if ok {
                before = Some(m.clone());
            }
            p = if m.is_empty() {
                text.char_to_offset((text.offset_to_char(m.end) + 1).min(text.char_count()))
            } else {
                m.end
            };
            let at_end = p >= text.len() && m.is_empty();
            any = Some(m);
            if at_end {
                break;
            }
        }
        before
            .map(|m| (m, false))
            .or_else(|| any.map(|m| (m, true)))
    }

    /// The match of `re` after byte `cur` (or the last before it), and whether it wrapped.
    pub(super) fn find_match(
        &self,
        re: &piece_tree::Regex,
        forward: bool,
        cur: usize,
    ) -> Option<(std::ops::Range<usize>, bool)> {
        self.find_match_until(re, forward, cur, None)
            .expect("no deadline")
    }

    /// [`Editor::find_match`] that gives up at `deadline` (`searchit` with `sa_tm`).
    pub(super) fn find_match_until(
        &self,
        re: &piece_tree::Regex,
        forward: bool,
        cur: usize,
        deadline: Option<std::time::Instant>,
    ) -> Result<Option<(std::ops::Range<usize>, bool)>, piece_tree::TimedOut> {
        let text = self.buf.doc.text();
        if !forward {
            return search::find_backward_until(text, re, cur, deadline);
        }
        // Past the char at `cur`; on a line end that is the next line's start.
        let (line, col) = self.pos_of(cur);
        let mut next = if col < self.line_chars(line) {
            self.offset_of((line, col + 1))
        } else {
            (cur + 1).min(text.len())
        };
        // `searchit`: a match on the NUL of the cursor line counts as on the char before it, where the cursor would be put; from its
        // last char (or an empty last line) the one at the end of the line is not after the cursor (`/$` does not get stuck).
        let end = text.line_end(line);
        if next == end && text.find_from(re, next).is_some_and(|m| m.start == end) {
            if end == text.len() {
                // (The last line: nothing is after it, the search wraps.)
                let first = deadline.map_or_else(
                    || Ok(text.find_from(re, 0)),
                    |d| text.find_from_until(re, 0, d),
                )?;
                return Ok(first.map(|m| (m, true)));
            }
            next = end + 1;
        }
        search::find_forward_until(text, re, cur, next, deadline)
    }
}

/// `find_ident_at_pos` flags.
pub(super) const FIND_IDENT: u8 = 1;
pub(super) const FIND_STRING: u8 = 2;
pub(super) const FIND_EVAL: u8 = 4;

/// `find_is_eval_item`: a char that belongs to a C expression (`s.var`, `s->var`, `a[x]`) while `FIND_EVAL` walks the line;
/// `col` moves one more char for the two-char `->`.
fn find_is_eval_item(line: &str, col: &mut usize, bn: &mut i32, backward: bool) -> bool {
    let b = line.as_bytes();
    let at = |i: usize| b.get(i).copied().unwrap_or(0);
    let p = *col;
    if (at(p) == b']' && backward) || (at(p) == b'[' && !backward) {
        *bn += 1;
    }
    if *bn > 0 {
        if (at(p) == b'[' && backward) || (at(p) == b']' && !backward) {
            *bn -= 1;
        }
        return true;
    }
    if at(p) == b'.' {
        return true;
    }
    let (gt, minus) = if backward {
        (at(p), p.checked_sub(1).map_or(0, at))
    } else {
        (at(p + 1), at(p))
    };
    if gt == b'>' && minus == b'-' {
        if backward {
            *col -= 1;
        } else {
            *col += 1;
        }
        return true;
    }
    false
}

/// `find_ident_at_pos`: the text at or after byte `startb` of `line`: `(start, end, is_identifier)`. `FIND_IDENT` looks for an
/// identifier first, `FIND_STRING` for any non-blank text after that, `FIND_EVAL` takes what a C expression is made of.
/// None where Neovim gives `E348`/`E349` (`FIND_STRING` set or not).
pub(super) fn find_ident_at(
    line: &str,
    startb: usize,
    find: u8,
    kw: &super::wordclass::Chartab,
) -> Option<(usize, usize, bool)> {
    use super::wordclass::class;
    let eval = find & FIND_EVAL != 0;
    let at = |i: usize| line.as_bytes().get(i).copied().unwrap_or(0);
    let cls = |b: usize| {
        line.get(b..)
            .and_then(|t| t.chars().next())
            .map_or(0, |c| class(c, kw))
    };
    let (mut col, mut this_class) = (0, 0);
    let mut bn;
    let mut i = if find & FIND_IDENT != 0 { 0 } else { 1 };
    while i < 2 {
        // 1. Skip to the start of the identifier (pass 0) or of any non-blank text (pass 1).
        col = startb;
        while col < line.len() {
            if eval && at(col) == b']' {
                break;
            }
            this_class = cls(col);
            if this_class != 0 && (i == 1 || this_class != 1) {
                break;
            }
            col = graphemes::next(line, col);
        }
        // 2. Back up to the start; the class of the char found decides.
        bn = i32::from(at(col) == b']');
        this_class = if eval && at(col) == b']' {
            class('a', kw)
        } else {
            cls(col)
        };
        while col > 0 && this_class != 0 {
            let mut prevcol = graphemes::prev(line, col);
            let prev_class = cls(prevcol);
            if this_class != prev_class
                && (i == 0 || prev_class == 0 || find & FIND_IDENT != 0)
                && (!eval || prevcol == 0 || !find_is_eval_item(line, &mut prevcol, &mut bn, true))
            {
                break;
            }
            col = prevcol;
        }
        this_class = this_class.min(2);
        if find & FIND_STRING == 0 || this_class == 2 {
            break;
        }
        i += 1;
    }
    if col >= line.len() || (i == 0 && this_class != 2) {
        return None;
    }
    // 3. The end: where the class changes (pass 0) or at a blank.
    let start = col;
    let (mut bn, first) = (0, cls(start));
    let mut end = start;
    while end < line.len()
        && (if i == 0 {
            cls(end) == first
        } else {
            cls(end) != 0
        } || (eval && end <= startb && find_is_eval_item(line, &mut end, &mut bn, false)))
    {
        end = graphemes::next(line, end);
    }
    Some((start, end, first >= 2))
}
