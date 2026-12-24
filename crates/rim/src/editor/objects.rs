//! Text objects (`iw`, `ap`, `i(`, `at`, ...).

use std::ops::Range;

use super::{Editor, Pos};

/// A text object's extent.
#[derive(Debug, PartialEq, Eq)]
pub(super) enum Obj {
    /// Byte range, possibly empty (`i(` on `()`).
    Chars(Range<usize>),
    /// First and last line.
    Lines(usize, usize),
}

/// Objects a repeat in Visual mode grows outward (`vi(i(`).
pub(super) const NESTED: &str = "()b[]{}B<>tfca";

/// `find_next_quote`: the byte column of the first `q` from `col` that no char of `escape` (which also skips the char after it) hides.
fn find_next_quote(line: &str, mut col: usize, q: u8, escape: Option<&str>) -> Option<usize> {
    let bytes = line.as_bytes();
    loop {
        let c = *bytes.get(col)?;
        if escape.is_some_and(|e| e.as_bytes().contains(&c)) {
            col += 1;
            if col >= bytes.len() {
                return None;
            }
        } else if c == q {
            return Some(col);
        }
        col += line[col..].chars().next().map_or(1, char::len_utf8);
    }
}

/// `find_prev_quote`: the byte column of the last `q` before `col`, or 0 when there is none; a quote after an odd run of `escape` chars is skipped.
fn find_prev_quote(line: &str, mut col: usize, q: u8, escape: Option<&str>) -> usize {
    let bytes = line.as_bytes();
    while col > 0 {
        col -= 1;
        while !line.is_char_boundary(col) {
            col -= 1;
        }
        let mut n = 0;
        if let Some(e) = escape {
            while col - n > 0 && e.as_bytes().contains(&bytes[col - n - 1]) {
                n += 1;
            }
        }
        if n & 1 == 1 {
            col -= n;
        } else if bytes[col] == q {
            break;
        }
    }
    col
}

/// The 'matchpairs' `nv_object` sets while it looks for a block.
const OBJECT_MPS: &str = "(:),{:},[:],<:>";

/// What `current_quote` decides, in byte columns of the cursor line.
struct Quote {
    /// Start of the area for an operator.
    start: usize,
    /// End of the area for an operator; the cursor in Visual mode.
    cursor: usize,
    /// New Visual anchor, when it moves.
    vis: Option<usize>,
    inclusive: bool,
}

impl Editor {
    pub(super) fn text_object(&self, around: bool, obj: char, n: usize) -> Option<Obj> {
        self.obj_inclusive.set(None);
        self.obj_no_adj.set(false);
        self.obj_adds.set((0, 0));
        let (open, close) = match obj {
            'w' | 'W' => {
                let cur = (self.win.line, self.win.col);
                let (start, end, inclusive) =
                    match self.current_word(cur, None, n, around, obj == 'W') {
                        Ok(r) => r,
                        Err((_, p)) => {
                            self.obj_fail.set(Some(p));
                            return None;
                        }
                    };
                // The area runs from the smaller position to the larger; an inclusive end on the NUL takes nothing (`op_yank`'s
                // `is_oneChar`, `del_bytes` stops at the end of the line).
                // `do_pending_operator` orders `oap->start` and the cursor by position and `coladd`.
                let (sa, ea) = self.obj_adds.get();
                let (start, end) = if (end, ea) < (start, sa) {
                    self.obj_adds.set((ea, sa));
                    (end, start)
                } else {
                    (start, end)
                };
                let to = if inclusive && end.1 < self.line_chars(end.0) {
                    self.offset_of(end) + self.cluster_len(end)
                } else {
                    self.offset_of(end)
                };
                self.obj_inclusive.set(Some(inclusive));
                self.obj_end_nul
                    .set((inclusive && end.1 >= self.line_chars(end.0)).then_some(end));
                return Some(Obj::Chars(self.offset_of(start)..to));
            }
            'p' => {
                return match self.current_par(self.win.line, None, n, around) {
                    Ok((a, b, _)) => Some(Obj::Lines(a as usize, b as usize)),
                    Err(l) => {
                        self.obj_fail.set(l.map(|l| (l as usize, 0)));
                        None
                    }
                };
            }
            's' => {
                let (start, end, inclusive) =
                    self.current_sent(self.sent_p(self.win.line, self.win.col), None, n, around);
                let (start, end) = (self.sent_pos(start), self.sent_pos(end));
                let (start, end) = if end < start {
                    (end, start)
                } else {
                    (start, end)
                };
                let to = if inclusive && end.1 < self.line_chars(end.0) {
                    self.offset_of(end) + self.cluster_len(end)
                } else {
                    self.offset_of(end)
                };
                self.obj_inclusive.set(Some(inclusive));
                self.obj_end_nul
                    .set((inclusive && end.1 >= self.line_chars(end.0)).then_some(end));
                return Some(Obj::Chars(self.offset_of(start)..to));
            }
            't' => return self.tag_object(around, n),
            'f' | 'c' | 'a' => return self.syntax_object(around, obj, n).map(Obj::Chars),
            '"' | '\'' | '`' => return self.quote_object(around, obj, n),
            '(' | ')' | 'b' => ('(', ')'),
            '[' | ']' => ('[', ']'),
            '{' | '}' | 'B' => ('{', '}'),
            '<' | '>' => ('<', '>'),
            _ => return None,
        };
        let cur = (self.win.line, self.win.col);
        let (start, end, inclusive) = match self.current_block(cur, None, n, around, open, close) {
            Ok(r) => r,
            Err(()) => return None,
        };
        let to = if inclusive && end.1 < self.line_chars(end.0) {
            self.offset_of(end) + self.cluster_len(end)
        } else {
            self.offset_of(end)
        };
        self.obj_inclusive.set(Some(inclusive));
        self.obj_end_nul.set(None);
        Some(Obj::Chars(self.offset_of(start)..to))
    }

    /// `incl`: `inc`, once more when it ended on the NUL (so on the first char of the next line); -1 at the end of the text.
    pub(super) fn incl(&self, p: &mut Pos) -> super::words::Step {
        let mut r = self.inc_cur(p);
        if r >= 1 && p.1 > 0 {
            r = self.inc_cur(p);
        }
        r
    }

    /// `decl`: `dec`, once more when it went to the NUL of the line before (so on its last char).
    pub(super) fn decl(&self, p: &mut Pos) -> super::words::Step {
        let mut r = self.dec_cur(p);
        if r == 1 && p.1 > 0 {
            r = self.dec_cur(p);
        }
        r
    }

    /// `back_in_line`: back to the start of the word or the white space under `p`, in its line.
    fn back_in_line(&self, mut p: Pos, big: bool) -> Pos {
        let sclass = self.cls(p, big);
        while p.1 > 0 {
            p.1 -= 1;
            if self.cls(p, big) != sclass {
                p.1 += 1;
                break;
            }
        }
        p
    }

    /// `current_word` (`iw`, `aw`, `iW`, `aW`): from the cursor `cur`, with the Visual anchor `vis` when Visual mode is active. Returns
    /// the new anchor (the start of the area for an operator), the cursor, and whether the end is inclusive; `None` when it fails.
    pub(super) fn current_word(
        &self,
        cur: Pos,
        vis: Option<Pos>,
        mut count: usize,
        include: bool,
        big: bool,
    ) -> Result<(Pos, Pos, bool), (Pos, Pos)> {
        let (mut cursor, mut anchor) = (cur, vis);
        let (mut start_pos, mut inclusive, mut include_white) = (cur, true, false);
        let mut op_start = cur;
        // The `coladd` of `oap->start` and of the cursor: only a virtual `oneleft` puts the end inside a Tab.
        let (mut start_add, mut end_add) = (0, 0);
        // 'selection' exclusive: the cursor is one char after the end of the area, so the object starts from the char before it.
        if self.sel_exclusive() && vis.is_some_and(|v| v < cursor) {
            self.dec_cur(&mut cursor);
        }
        // When Visual mode is not active, or when the area is only one character, the word and/or white space under the cursor is
        // selected.
        if vis.is_none() || vis == Some(cursor) {
            cursor = self.back_in_line(cursor, big);
            start_pos = cursor;
            // `back_in_line` keeps the `coladd` only when it does not move.
            if cursor == cur && cur.1 == 0 {
                start_add = self.win.coladd;
            }
            if (self.cls(cursor, big) == 0) == include {
                // On white space and it is included, or on a word that is not: find the end of the word.
                let (p, ok) = self.end_word(cursor, 1, big, true, true);
                cursor = p;
                if !ok {
                    return Err((anchor.unwrap_or(op_start), cursor));
                }
            } else {
                // Find the start of the next word; a single-char word that ends at the first column of the next line backs up to
                // the end of the line.
                (cursor, _) = self.fwd_word(cursor, 1, big, true);
                if cursor.1 == 0 {
                    self.decl(&mut cursor);
                } else {
                    (cursor, end_add) = self.word_oneleft(cursor);
                }
                if include {
                    include_white = true;
                }
            }
            if vis.is_some() {
                anchor = Some(start_pos);
            } else {
                op_start = start_pos;
            }
            count -= 1;
        }
        // When the count is still > 0, extend with more objects.
        while count > 0 {
            inclusive = true;
            end_add = 0;
            if anchor.is_some_and(|v| cursor < v) {
                // In Visual mode with the cursor at the start: move the cursor back.
                if self.decl(&mut cursor) == -1 {
                    return Err((anchor.unwrap_or(op_start), cursor));
                }
                if include != (self.cls(cursor, big) != 0) {
                    let (p, ok) = self.bck_word(cursor, 1, big, true);
                    cursor = p;
                    if !ok {
                        return Err((anchor.unwrap_or(op_start), cursor));
                    }
                } else {
                    let (p, ok, _) = self.bckend_word(cursor, 1, big, true);
                    cursor = p;
                    if !ok {
                        return Err((anchor.unwrap_or(op_start), cursor));
                    }
                    self.incl(&mut cursor);
                }
            } else {
                // Move the cursor forward one word and/or white area.
                if self.incl(&mut cursor) == -1 {
                    return Err((anchor.unwrap_or(op_start), cursor));
                }
                if include != (self.cls(cursor, big) == 0) {
                    let (p, ok) = self.fwd_word(cursor, 1, big, true);
                    cursor = p;
                    if !ok && count > 1 {
                        return Err((anchor.unwrap_or(op_start), cursor));
                    }
                    // If the end is just past a new-line, the first character of the line is not included.
                    if cursor.1 == 0 {
                        inclusive = false;
                    } else {
                        (cursor, end_add) = self.word_oneleft(cursor);
                    }
                } else {
                    let (p, ok) = self.end_word(cursor, 1, big, true, true);
                    cursor = p;
                    if !ok {
                        return Err((anchor.unwrap_or(op_start), cursor));
                    }
                }
            }
            count -= 1;
        }
        if include_white && (self.cls(cursor, big) != 0 || (cursor.1 == 0 && !inclusive)) {
            // White space is not included at the end: the start moves to include some there (not the indent of the line).
            let mut p = start_pos;
            if p.1 > 0 {
                p.1 -= 1;
                p = self.back_in_line(p, big);
                if self.cls(p, big) == 0 && p.1 > 0 {
                    if vis.is_some() {
                        anchor = Some(p);
                    } else {
                        op_start = p;
                        start_add = 0;
                    }
                }
            }
        }
        let start = if vis.is_some() {
            anchor.unwrap_or(op_start)
        } else {
            op_start
        };
        if vis.is_some() && self.sel_exclusive() && inclusive && start <= cursor {
            self.inc_cur(&mut cursor);
        }
        self.obj_adds.set((start_add, end_add));
        Ok((start, cursor, inclusive))
    }

    /// `oneleft` from `p` (`coladd` 0), with the `coladd` it ends with: 'virtualedit' stops on the last cell of a Tab.
    fn word_oneleft(&self, p: Pos) -> (Pos, usize) {
        if !self.virtual_active() {
            return ((p.0, p.1 - 1), 0);
        }
        let v = self.vvcol(p.0, p.1, 0).2;
        let (c, a) = self.oneleft_from(p.0, v, (p.1, 0));
        ((p.0, c), a)
    }

    /// `current_quote` (`i"`, `a"`, `i'`, ...): `vis` is the Visual anchor when Visual mode is active. Columns are bytes, as in C.
    fn current_quote(
        &self,
        vis: Option<Pos>,
        count: usize,
        include: bool,
        q: u8,
    ) -> Result<Quote, ()> {
        let line = self.buf.doc.text().line(self.win.line);
        let line: &str = &line;
        let at = |i: usize| line.as_bytes().get(i).copied().unwrap_or(0);
        let escape = Some(self.buf.opts.quoteescape.as_str());
        let cur = self.line_byte(self.win.line, self.win.col);
        let mut col_start = cur;
        let mut col_end;
        let (mut vis_empty, mut vis_bef_curs, mut inside_quotes, mut selected_quote) =
            (true, false, false, false);
        let vcol = match vis {
            Some(v) => {
                // This only works within one line.
                if v.0 != self.win.line {
                    return Err(());
                }
                let vcol = self.line_byte(v.0, v.1);
                vis_bef_curs = vcol < cur;
                vis_empty = vcol == cur;
                vcol
            }
            None => 0,
        };
        let next = |i: usize| i + 1;
        if !vis_empty {
            // Check if the existing selection exactly spans the text inside quotes.
            let mut i;
            if vis_bef_curs {
                inside_quotes = vcol > 0 && at(vcol - 1) == q && at(cur) != 0 && at(next(cur)) == q;
                i = vcol;
                col_end = cur;
            } else {
                inside_quotes = cur > 0 && at(cur - 1) == q && at(vcol) != 0 && at(next(vcol)) == q;
                i = cur;
                col_end = vcol;
            }
            // Find out if we have a quote in the selection.
            while i <= col_end {
                if at(i) == 0 {
                    break;
                }
                i += 1;
                if at(i - 1) == q {
                    selected_quote = true;
                    break;
                }
            }
        }
        if !vis_empty && at(col_start) == q {
            // Already selecting something and on a quote character: find the next quoted string.
            if vis_bef_curs {
                // Assume we are on a closing quote: move to after the next opening quote.
                col_start = find_next_quote(line, col_start + 1, q, None).ok_or(())?;
                match find_next_quote(line, col_start + 1, q, escape) {
                    Some(e) => col_end = e,
                    None => {
                        // We were on a starting quote perhaps?
                        col_end = col_start;
                        col_start = cur;
                    }
                }
            } else {
                col_end = find_prev_quote(line, col_start, q, None);
                if at(col_end) != q {
                    return Err(());
                }
                col_start = find_prev_quote(line, col_end, q, escape);
                if at(col_start) != q {
                    // We were on an ending quote perhaps?
                    col_start = col_end;
                    col_end = cur;
                }
            }
        } else if at(col_start) == q || !vis_empty {
            let mut first_col = col_start;
            if !vis_empty {
                first_col = if vis_bef_curs {
                    find_next_quote(line, col_start, q, None).unwrap_or(usize::MAX)
                } else {
                    find_prev_quote(line, col_start, q, None)
                };
            }
            // The cursor is on a quote, we don't know if it's the opening or closing quote: search from the start of the line.
            col_start = 0;
            loop {
                col_start = find_next_quote(line, col_start, q, None).ok_or(())?;
                if col_start > first_col {
                    return Err(());
                }
                col_end = find_next_quote(line, col_start + 1, q, escape).ok_or(())?;
                // If the cursor is between the start and end quote, it is the target text object.
                if col_start <= first_col && first_col <= col_end {
                    break;
                }
                col_start = col_end + 1;
            }
        } else {
            // Search backward for a starting quote.
            col_start = find_prev_quote(line, col_start, q, escape);
            if at(col_start) != q {
                // No quote before the cursor, look after the cursor.
                col_start = find_next_quote(line, col_start, q, None).ok_or(())?;
            }
            col_end = find_next_quote(line, col_start + 1, q, escape).ok_or(())?;
        }
        // When "include" is true, include spaces after the closing quote or before the starting quote.
        let white = |c: u8| matches!(c, b' ' | b'\t');
        if include {
            if white(at(col_end + 1)) {
                while white(at(col_end + 1)) {
                    col_end += 1;
                }
            } else {
                while col_start > 0 && white(at(col_start - 1)) {
                    col_start -= 1;
                }
            }
        }
        // After vi" another i" must include the ". For v2i" include the quotes.
        if !include && count < 2 && (vis_empty || !inside_quotes) {
            col_start += 1;
        }
        let mut out = Quote {
            start: col_start,
            cursor: col_start,
            vis: None,
            inclusive: false,
        };
        if vis.is_some() {
            // Set the start of the Visual area when it was empty, we were just inside quotes or it did not start at a quote and
            // did not include a quote.
            if vis_empty
                || (vis_bef_curs
                    && !selected_quote
                    && (inside_quotes || (at(vcol) != q && (vcol == 0 || at(vcol - 1) != q))))
            {
                out.vis = Some(col_start);
            }
        }
        // Set the end position: `inc_cursor() == 2` is the move onto the NUL.
        out.cursor = col_end;
        if include || count > 1 || (!vis_empty && inside_quotes) {
            col_end += line[col_end..].chars().next().map_or(1, char::len_utf8);
            out.cursor = col_end;
            out.inclusive = col_end >= line.len();
        }
        if vis.is_some() {
            let dec = |c: usize| line[..c].char_indices().next_back().map_or(0, |(i, _)| i);
            if vis_empty || vis_bef_curs {
                // Decrement the cursor when 'selection' is not exclusive.
                if !self.sel_exclusive() {
                    out.cursor = dec(out.cursor);
                }
            } else {
                // The cursor is at the start of the Visual area: set its end when it was just inside quotes or did not end at a quote.
                if inside_quotes
                    || (!selected_quote && at(vcol) != q && (at(vcol) == 0 || at(next(vcol)) != q))
                {
                    out.vis = Some(dec(out.cursor));
                }
                out.cursor = col_start;
            }
        }
        Ok(out)
    }

    /// `i"`, `a"`... as an operator's area.
    fn quote_object(&self, around: bool, q: char, n: usize) -> Option<Obj> {
        let r = self.current_quote(None, n, around, q as u8).ok()?;
        let off = self.buf.doc.text().line_to_offset(self.win.line);
        let end = self.pos_of(off + r.cursor);
        self.obj_inclusive.set(Some(r.inclusive));
        self.obj_end_nul
            .set((r.inclusive && end.1 >= self.line_chars(end.0)).then_some(end));
        Some(Obj::Chars(off + r.start..off + r.cursor))
    }

    /// `findmatch(NULL, c)` (`backwards`: with `FM_BACKWARD`, else `FM_FORWARD`) for the objects: 'matchpairs' is `(:),{:},[:],<:>` there
    /// (`nv_object`); the first searches of `current_block` run with `'cpoptions'` `%` (quotes are not skipped), `M` stays.
    fn find_unmatched(&self, p: Pos, c: char, backwards: bool, no_quotes: bool) -> Option<Pos> {
        let cpo = &self.buf.opts.cpoptions;
        let flags = (no_quotes || cpo.contains('%'), cpo.contains('M'));
        let (l, col, _) = self.findmatchlimit(
            p.0,
            self.line_byte(p.0, p.1),
            c,
            if backwards { -1 } else { 1 },
            flags,
            OBJECT_MPS,
        )?;
        Some((l, self.line_col(l, col)))
    }

    /// `inindent(extra)` at `p`: the char is in the indent of its line.
    pub(super) fn in_indent_at(&self, p: Pos, extra: usize) -> bool {
        let indent = self
            .buf
            .doc
            .text()
            .line(p.0)
            .chars()
            .take_while(|c| matches!(c, ' ' | '\t'))
            .count();
        indent >= p.1 + extra
    }

    /// `current_block` (`ib`, `ab`, `i{`, `a{`, `i[`, `a<`...): from `cur`, with the Visual anchor `vis` when Visual mode is active.
    /// Returns the start of the area, the cursor (the end), and whether the end is exclusive-after-the-line-break (`sol`, only
    /// for an operator: the end is the last char and the caller takes the break) and inclusive; `Err` when there is no block.
    pub(super) fn current_block(
        &self,
        cur: Pos,
        vis: Option<Pos>,
        mut count: usize,
        include: bool,
        what: char,
        other: char,
    ) -> Result<(Pos, Pos, bool), ()> {
        let mut cursor = cur;
        let mut old_end = cur;
        let mut old_start = old_end;
        let gchar = |e: &Self, p: Pos| {
            if p.1 < e.line_chars(p.0) {
                Some(e.char_at(p))
            } else {
                None
            }
        };
        // If we start on '(', '{', ')', '}', etc., use the whole block inclusive.
        if vis.is_none_or(|v| v == cursor) {
            if what == '{' {
                // Ignore the indent.
                while self.in_indent_at(cursor, 1) {
                    if self.inc_cur(&mut cursor) != 0 {
                        break;
                    }
                }
            }
            if gchar(self, cursor) == Some(what) {
                cursor.1 += 1;
            }
        } else if let Some(v) = vis {
            if v < cursor {
                old_start = v;
                cursor = v;
            } else {
                old_end = v;
            }
        }
        // Search backwards for the unclosed '(', '{', etc.
        let mut found = self.find_unmatched(cursor, what, true, true);
        let mut start_pos = cur;
        if found.is_some() {
            while count > 0 {
                count -= 1;
                let Some(p) = self.find_unmatched(cursor, what, true, true) else {
                    found = None;
                    break;
                };
                found = Some(p);
                cursor = p;
                start_pos = p;
            }
        } else {
            while count > 0 {
                count -= 1;
                let Some(p) = self.find_unmatched(cursor, what, false, true) else {
                    found = None;
                    break;
                };
                found = Some(p);
                cursor = p;
                start_pos = p;
            }
        }
        // Search for the matching ')', '}', etc.
        let Some(_) = found else { return Err(()) };
        let Some(mut end_pos) = self.find_unmatched(cursor, other, false, false) else {
            return Err(());
        };
        cursor = end_pos;
        // Try to exclude the '(', '{', ')', '}', etc. when "include" is false. If the ending '}', ')' or ']' is only preceded by indent,
        // skip that indent. But only if the resulting area is not smaller than what we started with.
        let mut sol = false;
        loop {
            if include {
                break;
            }
            self.incl(&mut start_pos);
            sol = cursor.1 == 0;
            self.decl(&mut cursor);
            while self.in_indent_at(cursor, 1) {
                sol = true;
                if self.decl(&mut cursor) != 0 {
                    break;
                }
            }
            // In Visual mode, when the resulting area is empty there is no inner block to select: abort.
            if start_pos == end_pos && vis.is_some() {
                return Err(());
            }
            // In Visual mode, when the resulting area is not bigger than what we started with, extend it to the next block, and then
            // exclude again. Don't try to expand the area if the area is empty.
            if start_pos >= old_start && cursor <= old_end && start_pos != cursor && vis.is_some() {
                cursor = old_start;
                self.decl(&mut cursor);
                let Some(p) = self.find_unmatched(cursor, what, true, false) else {
                    return Err(());
                };
                start_pos = p;
                cursor = p;
                let Some(e) = self.find_unmatched(cursor, other, false, false) else {
                    return Err(());
                };
                end_pos = e;
                cursor = e;
            } else {
                break;
            }
        }
        if vis.is_some() {
            if self.sel_exclusive() {
                self.inc_cur(&mut cursor);
            }
            if sol && gchar(self, cursor).is_some() {
                // Include the line break.
                self.inc_cur(&mut cursor);
            }
            return Ok((start_pos, cursor, true));
        }
        let inclusive;
        if sol {
            self.incl(&mut cursor);
            inclusive = false;
        } else if start_pos <= cursor {
            // Include the character under the cursor.
            inclusive = true;
        } else {
            // The end is before the start (no text in between <>, [], etc.): don't operate on any text.
            cursor = start_pos;
            inclusive = false;
        }
        Ok((start_pos, cursor, inclusive))
    }

    /// A position of the sentence code: line and byte column.
    fn sent_p(&self, l: usize, c: usize) -> super::sentence::P {
        super::sentence::P {
            l,
            c: self.offset_of((l, c)) - self.buf.doc.text().line_to_offset(l),
        }
    }

    fn sent_pos(&self, p: super::sentence::P) -> Pos {
        self.pos_of(self.buf.doc.text().line_to_offset(p.l) + p.c)
    }

    /// `linewhite`: the line holds only blanks.
    pub(super) fn linewhite(&self, l: i64) -> bool {
        self.buf
            .doc
            .text()
            .line(l as usize)
            .bytes()
            .all(|c| c == b' ' || c == b'\t')
    }

    /// `current_par` (`ip`, `ap`) with 0-based lines. `vis` is the Visual anchor line and whether the mode is linewise. Returns the
    /// first and last line of the area; `ext` is set when a multi-line Visual area is extended (the first line is then the new
    /// cursor line and the anchor stays). `Err` is the cursor line a failed extension left.
    pub(super) fn current_par(
        &self,
        cur: usize,
        vis: Option<(usize, bool)>,
        count: usize,
        include: bool,
    ) -> Result<(i64, i64, bool), Option<i64>> {
        let last = self.buf.doc.text().line_count() as i64 - 1;
        let mut start = cur as i64;
        let extend = |mut start: i64, v: i64| -> Result<i64, Option<i64>> {
            let dir = if start < v { -1 } else { 1 };
            let edge = if dir < 0 { 0 } else { last };
            for _ in 0..count {
                if start == edge {
                    return Err(Some(start));
                }
                let mut prev_white = None;
                for _ in 0..2 {
                    start += dir;
                    let white = self.linewhite(start);
                    if prev_white == Some(white) {
                        start -= dir;
                        break;
                    }
                    while start != edge
                        && white == self.linewhite(start + dir)
                        && (white
                            || !self.start_ps((start + i64::from(dir > 0)) as usize, 0, false))
                    {
                        start += dir;
                    }
                    if !include || start == edge {
                        break;
                    }
                    prev_white = Some(white);
                }
            }
            Ok(start)
        };
        if let Some((v, _)) = vis
            && start != v as i64
        {
            return extend(start, v as i64).map(|l| (l, l, true));
        }
        // First move back to the start of the paragraph or white lines.
        let white_in_front = self.linewhite(start);
        while start > 0 {
            if white_in_front {
                if !self.linewhite(start - 1) {
                    break;
                }
            } else if self.linewhite(start - 1) || self.start_ps(start as usize, 0, false) {
                break;
            }
            start -= 1;
        }
        // Move past the end of any white lines.
        let mut end = start;
        while end <= last && self.linewhite(end) {
            end += 1;
        }
        end -= 1;
        let mut i = count as i64;
        if !include && white_in_front {
            i -= 1;
        }
        while i > 0 {
            i -= 1;
            if end == last {
                return Err(None);
            }
            let do_white = !include && self.linewhite(end + 1);
            if include || !do_white {
                end += 1;
                while end < last
                    && !self.linewhite(end + 1)
                    && !self.start_ps((end + 1) as usize, 0, false)
                {
                    end += 1;
                }
            }
            if i == 0 && white_in_front && include {
                break;
            }
            if include || do_white {
                while end < last && self.linewhite(end + 1) {
                    end += 1;
                }
            }
        }
        // With no empty lines at the end, take some at the start.
        if !white_in_front && !self.linewhite(end) && include {
            while start > 0 && self.linewhite(start - 1) {
                start -= 1;
            }
        }
        if let Some((v, true)) = vis
            && start == cur as i64
        {
            // `Vipipip` must not get stuck on a single white line.
            return extend(start, v as i64).map(|l| (l, l, true));
        }
        Ok((start, end, false))
    }

    /// `it`: between the tags of the `n`-th element enclosing the cursor; `at` includes the tags.
    fn tag_object(&self, around: bool, n: usize) -> Option<Obj> {
        let cur = (self.win.line, self.win.col);
        self.obj_no_adj.set(true);
        let t = self.current_tagblock(cur, None, n, around).ok()?;
        let (start, end) = if t.end < t.start {
            (t.end, t.start)
        } else {
            (t.start, t.end)
        };
        let to = if t.inclusive && end.1 < self.line_chars(end.0) {
            self.offset_of(end) + self.cluster_len(end)
        } else {
            self.offset_of(end)
        };
        self.obj_inclusive.set(Some(t.inclusive));
        self.obj_end_nul
            .set((t.inclusive && end.1 >= self.line_chars(end.0)).then_some(end));
        Some(Obj::Chars(self.offset_of(start)..to))
    }

    /// Makes a text object the Visual selection; a line object switches to linewise.
    pub(super) fn select_object(&mut self, obj: Obj) {
        match obj {
            Obj::Lines(a, b) => {
                self.set_anchor((a, 0));
                self.win.line = b;
                self.set_col(self.win.col.min(self.line_chars(b)));
                self.mode = super::Mode::Visual(super::VKind::Line);
            }
            Obj::Chars(r) if !r.is_empty() => {
                self.set_anchor(self.pos_of(r.start));
                (self.win.line, self.win.col) = self.pos_of(r.end - 1);
                self.win.want_set = true;
                self.mode = super::Mode::Visual(super::VKind::Char);
            }
            Obj::Chars(_) => {}
        }
    }

    /// Visual `i<obj>`/`a<obj>`: a nested object (brackets, tags) that would not grow the current
    /// selection is retried one level further out.
    pub(super) fn visual_object(&mut self, around: bool, obj: char, n: usize) {
        self.visual_object_inner(around, obj, n);
        // `nv_object` ends with `adjust_cursor_col` (not on the NUL, but in Visual mode with 'selection' other than "old") and `w_set_curswant`.
        if self.win.col > 0 && !self.visual_past() && self.win.col >= self.line_chars(self.win.line)
        {
            self.win.col -= 1;
        }
        self.win.want_set = true;
    }

    fn visual_object_inner(&mut self, around: bool, obj: char, n: usize) {
        if let Some((what, other)) = match obj {
            '(' | ')' | 'b' => Some(('(', ')')),
            '[' | ']' => Some(('[', ']')),
            '{' | '}' | 'B' => Some(('{', '}')),
            '<' | '>' => Some(('<', '>')),
            _ => None,
        } {
            let cur = (self.win.line, self.win.col);
            match self.current_block(cur, Some(self.anchor), n, around, what, other) {
                Ok((a, c, _)) => {
                    self.set_anchor(a);
                    (self.win.line, self.win.col) = c;
                    self.win.want_set = true;
                    self.mode = super::Mode::Visual(super::VKind::Char);
                }
                Err(()) => self.beep_flush(),
            }
            return;
        }
        if matches!(obj, '"' | '\'' | '`') {
            // 'selection' exclusive: the cursor is moved to where it would be with "inclusive", so the logic is the same; it goes
            // forward again after the area is found (or when it is not).
            let line = self.win.line;
            let (mut did_adj, mut restore) = (false, false);
            let (mut anchor, mut col) = (self.anchor, self.win.col);
            if self.sel_exclusive() && anchor.0 == line {
                if anchor.1 < col {
                    col -= 1;
                    did_adj = true;
                } else if anchor.1 > col {
                    anchor.1 -= 1;
                    did_adj = true;
                }
                if anchor.1 > col {
                    std::mem::swap(&mut anchor.1, &mut col);
                    restore = true;
                }
            }
            let saved_col = self.win.col;
            self.win.col = col;
            let found = self.current_quote(Some(anchor), n, around, obj as u8);
            match found {
                Ok(r) => {
                    self.set_anchor(anchor);
                    if let Some(v) = r.vis {
                        self.set_anchor((line, self.line_col(line, v)));
                    }
                    self.win.col = self.line_col(line, r.cursor);
                    self.win.want_set = true;
                    // A linewise selection becomes charwise.
                    if matches!(self.mode, super::Mode::Visual(super::VKind::Line)) {
                        self.mode = super::Mode::Visual(super::VKind::Char);
                    }
                }
                Err(()) => {
                    // `abort_search`.
                    if self.sel_exclusive() && anchor.0 == line {
                        if did_adj {
                            col += 1;
                        }
                        if restore {
                            std::mem::swap(&mut anchor.1, &mut col);
                        }
                        self.set_anchor(anchor);
                        self.win.col = col;
                    } else {
                        self.win.col = saved_col;
                    }
                    self.beep_flush();
                }
            }
            return;
        }
        if obj == 's' {
            let (a, c, fresh) = self.current_sent(
                self.sent_p(self.win.line, self.win.col),
                Some(self.sent_p(self.anchor.0, self.anchor.1)),
                n,
                around,
            );
            self.set_anchor(self.sent_pos(a));
            (self.win.line, self.win.col) = self.sent_pos(c);
            self.win.want_set = true;
            // A new area is charwise (`VIsual_mode = 'v'`).
            if fresh {
                self.mode = super::Mode::Visual(super::VKind::Char);
            }
            return;
        }
        if obj == 'p' {
            let vis = (
                self.anchor.0,
                matches!(self.mode, super::Mode::Visual(super::VKind::Line)),
            );
            let ext = |this: &mut Self, l: i64| {
                this.win.line = l as usize;
                this.win.col = 0;
                this.win.want_set = true;
            };
            match self.current_par(self.win.line, Some(vis), n, around) {
                Ok((a, _, true)) => ext(self, a),
                Ok((a, b, false)) => {
                    if self.anchor.0 as i64 != a {
                        self.set_anchor((a as usize, 0));
                    }
                    self.mode = super::Mode::Visual(super::VKind::Line);
                    ext(self, b);
                }
                Err(l) => {
                    if let Some(l) = l {
                        ext(self, l);
                    }
                    self.beep_flush();
                }
            }
            return;
        }
        if obj == 't' {
            match self.current_tagblock((self.win.line, self.win.col), Some(self.anchor), n, around)
            {
                Ok(t) => {
                    self.set_anchor(t.start);
                    (self.win.line, self.win.col) = t.end;
                    self.win.want_set = true;
                    self.mode = super::Mode::Visual(super::VKind::Char);
                }
                Err(()) => self.beep_flush(),
            }
            return;
        }
        if matches!(obj, 'w' | 'W') {
            let cur = (self.win.line, self.win.col);
            let (anchor, cursor) =
                match self.current_word(cur, Some(self.anchor), n, around, obj == 'W') {
                    Ok((a, c, _)) => (a, c),
                    Err((a, p)) => {
                        // The area stays where the failed object left it.
                        self.set_anchor(a);
                        (self.win.line, self.win.col) = p;
                        self.win.want_set = true;
                        return self.beep_flush();
                    }
                };
            self.set_anchor(anchor);
            (self.win.line, self.win.col) = cursor;
            self.win.want_set = true;
            // A linewise selection becomes charwise.
            if matches!(self.mode, super::Mode::Visual(super::VKind::Line)) {
                self.mode = super::Mode::Visual(super::VKind::Char);
            }
            return;
        }
        // 'selection' exclusive: the cursor is one char past the area, the object is looked for from the last char of it
        // (`current_tagblock`: `decl(&old_end)`), and ends one char after it (`inc_cursor`).
        let cursor = (self.win.line, self.win.col);
        let excl = self.sel_exclusive() && self.anchor < cursor;
        if excl {
            let mut p = cursor;
            self.dec_cur(&mut p);
            (self.win.line, self.win.col) = p;
        }
        let (a, b) = super::sorted(self.anchor, (self.win.line, self.win.col));
        let sel = self.range(a, b, super::Kind::Inclusive);
        let grows = NESTED.contains(obj) && a != b;
        let mut n = n;
        if matches!(obj, 'f' | 'c' | 'a') {
            self.sync_syntax();
        }
        loop {
            // `nv_object`: no such object is `clearopbeep`.
            let Some(o) = self.text_object(around, obj, n) else {
                (self.win.line, self.win.col) = cursor;
                return self.beep_flush();
            };
            if let Obj::Chars(r) = &o
                && grows
                && sel.start <= r.start
                && r.end <= sel.end
                && n < super::MAX_COUNT
            {
                n += 1;
                continue;
            }
            let chars = matches!(&o, Obj::Chars(r) if !r.is_empty());
            self.select_object(o);
            if self.sel_exclusive() && chars {
                let mut p = (self.win.line, self.win.col);
                self.inc_cur(&mut p);
                (self.win.line, self.win.col) = p;
            }
            return;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn finds_quotes_as_neovim() {
        let l = r#"a "b\"c" d"#;
        assert_eq!(find_next_quote(l, 0, b'"', Some("\\")), Some(2));
        assert_eq!(find_next_quote(l, 3, b'"', Some("\\")), Some(7));
        assert_eq!(find_next_quote(l, 3, b'"', None), Some(5));
        // An escape char at the end of the line finds nothing.
        assert_eq!(find_next_quote("a\\", 0, b'"', Some("\\")), None);
        assert_eq!(find_prev_quote(l, 9, b'"', Some("\\")), 7);
        assert_eq!(find_prev_quote(l, 7, b'"', Some("\\")), 2);
        assert_eq!(find_prev_quote(l, 7, b'"', None), 5);
        // Multibyte chars before the quote.
        assert_eq!(find_prev_quote("日\"é", 5, b'"', None), 3);
        assert_eq!(find_next_quote("日é\"", 0, b'"', None), Some(5));
    }
}
