//! `op_addsub` and `do_addsub` of `ops.c`: `Ctrl+A` and `Ctrl+X` in Normal and Visual mode, by 'nrformats'.

use std::cell::Cell;

use super::block::BOp;
use super::{Editor, VKind, graphemes};

thread_local! {
    /// `static bool hexupper` of `do_addsub`: the case of the letters of the last number changed, kept from one call to the next.
    static HEXUPPER: Cell<bool> = const { Cell::new(false) };
}

/// `vim_str2nr` as `do_addsub` calls it (`STR2NR_BIN`, `STR2NR_OCT`, `STR2NR_HEX` by 'nrformats', no quotes): the prefix
/// (`'x'`/`'X'`, `'b'`/`'B'`, `'0'` for octal, 0 for decimal), the bytes of the number (a leading `-` included), its unsigned
/// value and whether it overflowed. `maxlen` 0 is no limit.
fn str2nr(s: &[u8], bin: bool, oct: bool, hex: bool, maxlen: isize) -> (u8, usize, u64, bool) {
    let at = |i: usize| s.get(i).copied().unwrap_or(0);
    let ended = |i: usize| maxlen != 0 && i as isize >= maxlen;
    let mut p = usize::from(at(0) == b'-');
    let mut pre = 0u8;
    let mut base = 10u64;
    if (bin || oct || hex)
        && !ended(p + 1)
        && at(p) == b'0'
        && at(p + 1) != b'8'
        && at(p + 1) != b'9'
    {
        pre = at(p + 1);
        if hex && !ended(p + 2) && matches!(pre, b'x' | b'X') && at(p + 2).is_ascii_hexdigit() {
            p += 2;
            base = 16;
        } else if bin
            && !ended(p + 2)
            && matches!(pre, b'b' | b'B')
            && matches!(at(p + 2), b'0' | b'1')
        {
            p += 2;
            base = 2;
        } else {
            // Old octal: 0 followed by octal digits only.
            pre = 0;
            if oct && at(p + 1).is_ascii_digit() {
                let mut i = 2;
                let mut dec = false;
                while !ended(p + i) && at(p + i).is_ascii_digit() {
                    if at(p + i) > b'7' {
                        dec = true;
                        break;
                    }
                    i += 1;
                }
                if !dec {
                    pre = b'0';
                    base = 8;
                }
            }
        }
    }
    let digit = |c: u8| match base {
        2 => matches!(c, b'0' | b'1').then(|| u64::from(c - b'0')),
        8 => (b'0'..=b'7').contains(&c).then(|| u64::from(c - b'0')),
        10 => c.is_ascii_digit().then(|| u64::from(c - b'0')),
        _ => (c as char).to_digit(16).map(u64::from),
    };
    let (mut un, mut overflow) = (0u64, false);
    while !ended(p) {
        let Some(d) = digit(at(p)) else {
            break;
        };
        if un < u64::MAX / base || (un == u64::MAX / base && (base != 10 || d <= u64::MAX % 10)) {
            un = base * un + d;
        } else {
            un = u64::MAX;
            overflow = true;
        }
        p += 1;
    }
    (pre, p, un, overflow)
}

impl Editor {
    /// `op_addsub`: `Ctrl+A` (`Ctrl+X` with `sub`) by `prenum1`; `visual` is the kind of the Visual area it works on, where `g_cmd`
    /// (`g Ctrl+A`) adds one step more on each changed line.
    pub(super) fn op_addsub(
        &mut self,
        sub: bool,
        prenum1: i64,
        g_cmd: bool,
        visual: Option<VKind>,
    ) {
        let Some(kind) = visual else {
            let pos = (
                self.win.line,
                self.line_byte(self.win.line, self.win.col),
                self.win.coladd,
            );
            if !self.u_save_cursor() {
                return;
            }
            if self.do_addsub(sub, pos, 0, prenum1, None) {
                // `changed_lines(pos.lnum, 0, ..)`.
                let off = self.buf.doc.text().line_to_offset(pos.0);
                self.set_dot(off);
            }
            return;
        };
        // `do_pending_operator`: the area is `oap`, the cursor goes to its start.
        if kind == VKind::Char {
            self.unadjust_for_sel();
        }
        let op = (kind == VKind::Block).then(|| self.block_oparg(BOp::Yank));
        let cur = (self.win.line, self.win.col, self.win.coladd);
        let anchor = (self.anchor.0, self.anchor.1, self.anchor_add);
        let (a, b) = if anchor <= cur {
            (anchor, cur)
        } else {
            (cur, anchor)
        };
        self.mode = super::Mode::Normal;
        let byte = |e: &Self, l: usize, c: usize| e.line_byte(l, c);
        let (start, end) = match &op {
            Some(op) => (
                (op.start.0, byte(self, op.start.0, op.start.1), op.start_add),
                (op.end.0, 0),
            ),
            None if kind == VKind::Line => ((a.0, 0, 0), (b.0, 0)),
            None => (
                (a.0, byte(self, a.0, a.1), a.2),
                (b.0, byte(self, b.0, b.1)),
            ),
        };
        (self.win.line, self.win.coladd) = (start.0, start.2);
        self.set_col(graphemes::col_of(
            &self.buf.doc.text().line(start.0),
            start.1,
        ));
        if !self.u_save_lines(start.0, end.0) {
            return;
        }
        let (mut amount, mut change_cnt) = (prenum1, 0usize);
        let mut startpos = None;
        let mut add = start.2;
        for l in start.0..=end.0 {
            let linelen = self.buf.doc.text().line(l).len() as isize;
            let (col, length) = match &op {
                Some(op) => {
                    let line = self.buf.doc.text().line(l).into_owned();
                    let bd = self.prep(l, &line, op, false);
                    (bd.textcol, bd.textlen as isize)
                }
                None if kind == VKind::Line => {
                    self.set_col(0);
                    (0, linelen)
                }
                None => {
                    let mut col = 0;
                    let mut length = linelen;
                    if l == start.0 {
                        col = start.1;
                        length -= start.1 as isize;
                    }
                    if l == end.0 {
                        let end_col = (end.1 as isize).min(linelen - 1);
                        length = end_col - col as isize + 1;
                    }
                    (col, length)
                }
            };
            let one_change = self.do_addsub(sub, (l, col, add), length, amount, Some(kind));
            add = 0;
            if one_change {
                if change_cnt == 0 {
                    startpos = self.buf.marks.get(&'[').copied();
                }
                change_cnt += 1;
            }
            if g_cmd && one_change {
                amount += prenum1;
            }
        }
        if change_cnt > 0 {
            let off = self.buf.doc.text().line_to_offset(start.0);
            self.set_dot(off);
            if !self.scripts.cmod_lockmarks
                && let Some(mk) = startpos
            {
                self.buf.marks.insert('[', mk);
            }
        }
        // `check_cursor_col`.
        let max = self.line_chars(self.win.line).saturating_sub(1);
        if self.win.col > max && !self.virtual_active() {
            self.set_col(max);
        }
        if change_cnt > self.buf.opts.report {
            self.info(format!("{change_cnt} lines changed"));
        }
    }

    /// `do_addsub`: adds `prenum1` to the number at or after `pos` (line, byte, `coladd`), subtracts it with `sub`; in Visual mode
    /// (`visual` is the kind of the area) only `length` bytes from `pos` are looked at. Whether the text changed.
    fn do_addsub(
        &mut self,
        sub: bool,
        pos: (usize, usize, usize),
        mut length: isize,
        prenum1: i64,
        visual: Option<VKind>,
    ) -> bool {
        let nf = self.buf.opts.nrformats.clone();
        let do_hex = nf.contains('x');
        let do_oct = nf.contains('o');
        let do_bin = nf.contains('b');
        let do_alpha = nf.contains('p');
        let do_unsigned = nf.contains('u');
        let do_blank = nf.contains('k');
        let virt = self.virtual_active();
        let save_coladd = if virt { pos.2 } else { 0 };
        let save_cursor = (self.win.line, self.win.col, self.win.coladd);
        let line = self.buf.doc.text().line(pos.0).into_owned();
        // `curwin->w_cursor = *pos` leaves `w_curswant` alone.
        self.win.line = pos.0;
        self.win.col = graphemes::col_of(&line, pos.1.min(line.len()));
        self.win.coladd = if virt { 0 } else { pos.2 };
        let ptr = line.as_bytes();
        let at = |i: usize| ptr.get(i).copied().unwrap_or(0);
        let boundary = |i: usize| line.is_char_boundary(i);
        let back = |i: usize| line.floor_char_boundary(i);
        let is_b = |c: u8| matches!(c, b'0' | b'1');
        let linelen = ptr.len();
        let mut col = pos.1;
        let mut did_change = false;
        'end: {
            if col + usize::from(save_coladd != 0) >= linelen {
                break 'end;
            }
            // First check if we are on a hexadecimal number, after the "0x".
            if visual.is_none() {
                if do_bin {
                    while col > 0 && is_b(at(col)) {
                        col = back(col - 1);
                    }
                }
                if do_hex {
                    while col > 0 && at(col).is_ascii_hexdigit() {
                        col = back(col - 1);
                    }
                }
                let hex_at = |col: usize| {
                    col > 0
                        && matches!(at(col), b'X' | b'x')
                        && at(col - 1) == b'0'
                        && boundary(col - 1)
                        && at(col + 1).is_ascii_hexdigit()
                };
                if do_bin && do_hex && !hex_at(col) {
                    // In case of binary/hexadecimal pattern overlap match, rescan.
                    col = pos.1;
                    while col > 0 && at(col).is_ascii_digit() {
                        col = back(col - 1);
                    }
                }
                if (do_hex && hex_at(col))
                    || (do_bin
                        && col > 0
                        && matches!(at(col), b'B' | b'b')
                        && at(col - 1) == b'0'
                        && boundary(col - 1)
                        && is_b(at(col + 1)))
                {
                    // Found hexadecimal or binary number, move to its start.
                    col = back(col - 1);
                } else {
                    // Search forward and then backward to find the start of number.
                    col = pos.1;
                    while at(col) != 0
                        && !at(col).is_ascii_digit()
                        && !(do_alpha && at(col).is_ascii_alphabetic())
                    {
                        col += 1;
                    }
                    while col > 0
                        && at(col - 1).is_ascii_digit()
                        && !(do_alpha && at(col).is_ascii_alphabetic())
                    {
                        col -= 1;
                    }
                }
            }
            let mut negative = false;
            let mut was_positive = true;
            let mut blank_unsigned = false;
            if visual.is_some() {
                while at(col) != 0
                    && length > 0
                    && !at(col).is_ascii_digit()
                    && !(do_alpha && at(col).is_ascii_alphabetic())
                {
                    let mb = (graphemes::next(&line, col) - col) as isize;
                    col += mb as usize;
                    length -= mb;
                }
                if length == 0 {
                    break 'end;
                }
                if col > pos.1 && at(col - 1) == b'-' && boundary(col - 1) && !do_unsigned {
                    if do_blank && col >= 2 && !matches!(at(col - 2), b' ' | b'\t') {
                        blank_unsigned = true;
                    } else {
                        negative = true;
                        was_positive = false;
                    }
                }
            }
            let mut firstdigit = at(col);
            if !firstdigit.is_ascii_digit() && !(do_alpha && firstdigit.is_ascii_alphabetic()) {
                self.beep_flush();
                break 'end;
            }
            let off = self.buf.doc.text().line_to_offset(pos.0);
            let (startpos, endpos);
            if do_alpha && firstdigit.is_ascii_alphabetic() {
                // Decrement or increment alphabetic character.
                let ord = i64::from(firstdigit.to_ascii_lowercase() - b'a');
                let upper = firstdigit.is_ascii_uppercase();
                if sub {
                    if ord < prenum1 {
                        firstdigit = if upper { b'A' } else { b'a' };
                    } else {
                        firstdigit -= prenum1 as u8;
                    }
                } else if 26 - ord - 1 < prenum1 {
                    firstdigit = if upper { b'Z' } else { b'z' };
                } else {
                    firstdigit += prenum1 as u8;
                }
                startpos = col;
                did_change = true;
                self.edit_replace(off + col..off + col + 1, &(firstdigit as char).to_string());
                endpos = col + 1;
                self.set_col(graphemes::col_of(&line, col));
            } else {
                if col > 0
                    && at(col - 1) == b'-'
                    && boundary(col - 1)
                    && visual.is_none()
                    && !do_unsigned
                {
                    if do_blank && col >= 2 && !matches!(at(col - 2), b' ' | b'\t') {
                        blank_unsigned = true;
                    } else {
                        // Negative number.
                        col -= 1;
                        negative = true;
                    }
                }
                // Get the number value (unsigned).
                let maxlen = match visual {
                    Some(k) if k != VKind::Line => {
                        if self.win.want_col == usize::MAX {
                            (linelen - col) as isize
                        } else {
                            length
                        }
                    }
                    _ => 0,
                };
                let (pre, len, mut n, overflow) =
                    str2nr(&ptr[col..], do_bin, do_oct, do_hex, maxlen);
                length = len as isize;
                // Ignore a leading '-' for hex, octal and bin numbers.
                if pre != 0 && negative {
                    col += 1;
                    length -= 1;
                    negative = false;
                }
                let subtract = sub ^ negative;
                let oldn = n;
                if !overflow {
                    n = if subtract {
                        n.wrapping_sub(prenum1 as u64)
                    } else {
                        n.wrapping_add(prenum1 as u64)
                    };
                }
                // Handle wraparound for decimal numbers.
                if pre == 0 {
                    if subtract {
                        if n > oldn {
                            n = 1u64.wrapping_add(!n);
                            negative = !negative;
                        }
                    } else if n < oldn {
                        n = !n;
                        negative = !negative;
                    }
                    if n == 0 {
                        negative = false;
                    }
                }
                if (do_unsigned || blank_unsigned) && negative {
                    // Sticking at zero or at 2^64 - 1.
                    n = if subtract { 0 } else { u64::MAX };
                    negative = false;
                }
                if visual.is_some() && !was_positive && !negative && col > 0 {
                    // Need to remove the '-'.
                    col -= 1;
                    length += 1;
                }
                // Delete the old number.
                startpos = col;
                did_change = true;
                if at(col) == b'-' {
                    length -= 1;
                }
                let mut del = 0;
                for c in line[col..]
                    .chars()
                    .take(length.max(0) as usize + usize::from(at(col) == b'-'))
                {
                    if c.is_ascii_alphabetic() {
                        HEXUPPER.set(c.is_ascii_uppercase());
                    }
                    del += c.len_utf8();
                }
                // Prepare the leading characters.
                let mut s = String::new();
                if negative && (visual.is_none() || was_positive) {
                    s.push('-');
                }
                if pre != 0 {
                    s.push('0');
                    length -= 1;
                }
                if matches!(pre, b'b' | b'B' | b'x' | b'X') {
                    s.push(pre as char);
                    length -= 1;
                }
                let buf2 = match pre {
                    b'b' | b'B' if n == 0 => String::new(),
                    b'b' | b'B' => format!("{n:b}"),
                    0 => n.to_string(),
                    b'0' => format!("{n:o}"),
                    _ if HEXUPPER.get() => format!("{n:X}"),
                    _ => format!("{n:x}"),
                };
                length -= buf2.len() as isize;
                // Adjust the number of zeros to the new number of digits, so the total length of the number remains the same.
                // Don't do this when the result may look like an octal number.
                if firstdigit == b'0' && !(do_oct && pre == 0) {
                    while length > 0 {
                        s.push('0');
                        length -= 1;
                    }
                }
                s.push_str(&buf2);
                self.edit_replace(off + col..off + col + del, &s);
                endpos = col + s.len();
                let new = self.buf.doc.text().line(pos.0).into_owned();
                self.set_col(graphemes::col_of(&new, endpos.saturating_sub(1)));
            }
            // Set the '[ and '] marks.
            self.set_op_marks_bytes((pos.0, startpos), (pos.0, endpos.saturating_sub(1)));
        }
        if visual.is_some() {
            (self.win.line, self.win.col, self.win.coladd) = save_cursor;
        } else if did_change {
            self.win.want_set = true;
        } else if virt {
            self.win.coladd = save_coladd;
        }
        did_change
    }
}
