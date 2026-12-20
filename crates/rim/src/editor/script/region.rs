//! `getregion()` and `getregionpos()` (`eval/funcs.c`): the text or the positions of a Visual-like region between two positions, as the type
//! and 'selection' say.
// shortcut: no 'virtualedit' in rim, so `virtual_op` is always off (`coladd` is 0, a tab is never part of a selection)

use super::{Value, funcs::int};
use crate::editor::{
    Editor,
    block::{BOp, BlockOp, block_prep},
    graphemes,
};

/// What the argument check of `getregionpos` found.
struct Region {
    /// The corners as (line, byte column), the first before the second.
    p1: (usize, usize),
    p2: (usize, usize),
    inclusive: bool,
    kind: Kind,
    /// The block (`oap`) of a blockwise region.
    block: Option<BlockOp>,
    buf: usize,
}

#[derive(PartialEq, Eq, Clone, Copy)]
enum Kind {
    Char,
    Line,
    Block,
}

/// `list2fpos`: `[fnum, lnum, col, off]`.
fn list2fpos(e: &mut Editor, v: &Value) -> Option<(i64, i64, i64)> {
    let Value::List(l) = v else { return None };
    let items = l.borrow().to_vec();
    if !(3..=4).contains(&items.len()) {
        return None;
    }
    let (fnum, lnum, col) = (e.nr_chk(&items[0])?, e.nr_chk(&items[1])?, e.nr_chk(&items[2])?);
    if let Some(off) = items.get(3) {
        e.nr_chk(off)?;
    }
    Some((fnum, lnum, col))
}

/// `getregionpos`: `None` is `FAIL`.
fn getregionpos(e: &mut Editor, a: &[Value]) -> Option<Region> {
    if !e.check_arg(matches!(a[0], Value::List(_)), "E1211: List", 0) || !e.check_arg(matches!(a[1], Value::List(_)), "E1211: List", 1) {
        return None;
    }
    if let Some(o) = a.get(2)
        && !e.check_arg(matches!(o, Value::Dict(_)), "E1206: Dictionary", 2)
    {
        return None;
    }
    let (f1, l1, c1) = list2fpos(e, &a[0])?;
    let (f2, l2, c2) = list2fpos(e, &a[1])?;
    if f1 != f2 {
        return None;
    }
    let mut exclusive = e.sel_exclusive();
    let mut ty = "v".to_string();
    if let Some(Value::Dict(d)) = a.get(2) {
        let map = d.borrow().to_map();
        if let Some(v) = map.get("exclusive") {
            exclusive = e.nr_chk(v)? != 0;
        }
        if let Some(v) = map.get("type") {
            ty = e.str_chk(v)?;
        }
    }
    let mut width = 0i64;
    let kind = match ty.as_str() {
        "v" => Kind::Char,
        "V" => Kind::Line,
        t if t.starts_with('\x16') => {
            let digits = &t[1..];
            if !digits.is_empty() {
                match digits.parse::<i64>() {
                    Ok(w) if w > 0 && digits.bytes().all(|b| b.is_ascii_digit()) => width = w,
                    _ => {
                        e.error(format!("E475: Invalid value for argument type: {ty}"));
                        return None;
                    }
                }
            }
            Kind::Block
        }
        _ => {
            e.error(format!("E475: Invalid value for argument type: {ty}"));
            return None;
        }
    };
    let id = if f1 != 0 { f1 as usize } else { e.buf.id };
    if e.buffer(id).is_none_or(|b| b.unloaded) {
        e.error("E681: Buffer is not loaded");
        return None;
    }
    e.with_buffer(id, |e| {
        let count = e.line_count() as i64;
        let mut pos = [(l1, c1), (l2, c2)];
        for (l, c) in &mut pos {
            if *l < 1 || *l > count {
                e.error(format!("E966: Invalid line number: {l}"));
                return None;
            }
            let len = e.buf.doc.text().line(*l as usize - 1).len() as i64;
            if *c == 0x7fff_ffff {
                *c = len + 1;
            } else if *c < 1 || *c > len + 1 {
                e.error(format!("E964: Invalid column number: {c}"));
                return None;
            }
        }
        // Adjustment: the columns are bytes from 0.
        let mut p1 = (pos[0].0 as usize - 1, pos[0].1 as usize - 1);
        let mut p2 = (pos[1].0 as usize - 1, pos[1].1 as usize - 1);
        if p1 >= p2 {
            std::mem::swap(&mut p1, &mut p2);
        }
        let mut inclusive = true;
        let mut block = None;
        match kind {
            Kind::Char => {
                // 'selection' exclusive: the end goes one char back, to the line before when it was in column 0 (the break is then in).
                if exclusive && p1 != p2 {
                    inclusive = !e.unadjust_inner_bytes(&mut p2);
                }
                // On the NUL the end is not inclusive.
                if inclusive && p2.1 >= e.buf.doc.text().line(p2.0).len() {
                    inclusive = false;
                }
            }
            Kind::Block => {
                let (tabs, w) = (e.buf.opts.tabs(), e.wrap_w());
                let cells = |l: usize, b: usize| {
                    let s = e.buf.doc.text().line(l);
                    let (x, end) = graphemes::cell_range(&s, graphemes::col_of(&s, s.floor_char_boundary(b.min(s.len()))), tabs, w);
                    (x as isize, end as isize - 1)
                };
                let ((sc1, ec1), (sc2, ec2)) = (cells(p1.0, p1.1), cells(p2.0, p2.1));
                let start_vcol = sc1.min(sc2);
                let end_vcol = if width > 0 {
                    start_vcol + width as isize - 1
                } else if exclusive && ec1 < sc2 && 0 < sc2 && ec2 > ec1 {
                    sc2 - 1
                } else {
                    ec1.max(ec2)
                };
                let fb = |e: &Editor, p: (usize, usize)| {
                    let s = e.buf.doc.text().line(p.0);
                    s.floor_char_boundary(p.1.min(s.len()))
                };
                block = Some(BlockOp { op: BOp::Yank, start: (p1.0, e.line_col(p1.0, fb(e, p1))), end: (p2.0, e.line_col(p2.0, fb(e, p2))), start_add: 0, end_add: 0, start_vcol, end_vcol, inclusive: true, is_max: false });
            }
            Kind::Line => {}
        }
        // The last byte of a multibyte char at the end is part of it.
        let line = e.buf.doc.text().line(p2.0);
        if let Some(c) = line.get(p2.1..).and_then(|r| r.chars().next()) {
            p2.1 += c.len_utf8() - 1;
        }
        Some(Region { p1, p2, inclusive, kind, block, buf: id })
    })
}

/// What of line `l` is in the region, as `block_def` says it: (startspaces, text range, endspaces, is one char).
fn piece(e: &Editor, r: &Region, l: usize) -> (isize, (usize, usize), isize, bool, isize) {
    let line = e.buf.doc.text().line(l);
    if let Some(op) = &r.block {
        let bd = block_prep(&line, e.buf.opts.tabs(), e.wrap_w(), op, false, false);
        return (bd.startspaces, (bd.textcol, bd.textlen), bd.endspaces, bd.is_one_char, bd.start_char_vcols);
    }
    // `charwise_block_prep`.
    let startcol = if l == r.p1.0 { r.p1.1 } else { 0 };
    let mut endcol = if l == r.p2.0 { r.p2.1 } else { usize::MAX };
    if endcol == usize::MAX {
        endcol = line.len();
    }
    let len = if startcol > endcol { 0 } else { endcol - startcol + usize::from(r.inclusive) };
    (0, (startcol, len), 0, false, 0)
}

pub(super) fn f_getregion(e: &mut Editor, a: &[Value]) -> Value {
    let mut out = Vec::new();
    let Some(r) = getregionpos(e, a) else { return Value::list(out) };
    e.with_buffer(r.buf, |e| {
        for l in r.p1.0..=r.p2.0 {
            let line = e.buf.doc.text().line(l);
            let text = if r.kind == Kind::Line || (r.kind == Kind::Char && r.p1.0 < l && l < r.p2.0) {
                line.to_string()
            } else {
                let (start, (textcol, textlen), end, _, _) = piece(e, &r, l);
                // (A string stops at a NUL: what is past the end of the line is not there.)
                let from = textcol.min(line.len());
                format!("{}{}{}", " ".repeat(start.max(0) as usize), line.get(from..(textcol + textlen).min(line.len())).unwrap_or(""), " ".repeat(end.max(0) as usize))
            };
            out.push(Value::Str(text.replace('\0', "\n").into()));
        }
    });
    Value::list(out)
}

pub(super) fn f_getregionpos(e: &mut Editor, a: &[Value]) -> Value {
    let mut out = Vec::new();
    let Some(r) = getregionpos(e, a) else { return Value::list(out) };
    let allow_eol = match a.get(2) {
        Some(Value::Dict(d)) => {
            let v = d.borrow().to_map().get("eol").cloned();
            v.is_some_and(|v| e.nr_chk(&v).unwrap_or(0) != 0)
        }
        _ => false,
    };
    let fnum = r.buf as i64;
    e.with_buffer(r.buf, |e| {
        for l in r.p1.0..=r.p2.0 {
            let line = e.buf.doc.text().line(l);
            let line_len = line.len() as i64;
            let max = 0x7fff_ffffi64;
            let (mut c1, mut off1, mut c2, mut off2);
            if r.kind == Kind::Line {
                (c1, off1, c2, off2) = (1, 0, max, 0);
            } else {
                let (startspaces, (textcol, textlen), endspaces, mut one_char, start_char_vcols) = piece(e, &r, l);
                let (textcol, textlen) = (textcol as i64, textlen as i64);
                let prev = |i: usize| line[..line.floor_char_boundary(i.min(line.len()))].char_indices().next_back().map_or(0, |(p, _)| p) as i64;
                let (start_vcol_bd, op_start_vcol) = match &r.block {
                    Some(op) => (block_prep(&line, e.buf.opts.tabs(), e.wrap_w(), op, false, false).start_vcol as i64, op.start_vcol as i64),
                    None => (0, 0),
                };
                if one_char {
                    // The selection is entirely inside one char.
                    if r.kind == Kind::Block {
                        c1 = prev(textcol as usize) + 1;
                        off1 = start_char_vcols as i64 - (start_vcol_bd - op_start_vcol);
                    } else {
                        c1 = r.p1.1 as i64 + 1;
                        off1 = 0;
                    }
                } else if r.kind == Kind::Block && op_start_vcol > start_vcol_bd {
                    // A block entirely beyond the end of the line.
                    c1 = max;
                    off1 = op_start_vcol - start_vcol_bd;
                    one_char = true;
                } else if startspaces > 0 {
                    c1 = prev(textcol as usize) + 1;
                    off1 = start_char_vcols as i64 - startspaces as i64;
                } else {
                    c1 = textcol + 1;
                    off1 = 0;
                }
                if one_char {
                    c2 = c1;
                    off2 = off1 + startspaces as i64 + endspaces as i64;
                } else if endspaces > 0 {
                    c2 = textcol + textlen + 1;
                    off2 = endspaces as i64;
                } else {
                    c2 = textcol + textlen;
                    off2 = 0;
                }
            }
            if !allow_eol && c1 > line_len {
                (c1, off1) = (0, 0);
            } else if c1 > line_len + 1 {
                c1 = line_len + 1;
            }
            if !allow_eol && c2 > line_len {
                c2 = if c1 == 0 { 0 } else { line_len };
                off2 = 0;
            } else if c2 > line_len + 1 {
                c2 = line_len + 1;
            }
            let pos = |c: i64, off: i64| Value::list(vec![int(fnum), int(l as i64 + 1), int(c), int(off)]);
            out.push(Value::list(vec![pos(c1, off1), pos(c2, off2)]));
        }
    });
    Value::list(out)
}

impl Editor {
    /// `unadjust_for_sel_inner` on a position in bytes: one char back, or the end of the line before (true).
    fn unadjust_inner_bytes(&self, p: &mut (usize, usize)) -> bool {
        if p.1 > 0 {
            let line = self.buf.doc.text().line(p.0);
            p.1 = line.floor_char_boundary(p.1.min(line.len()) - 1);
        } else if p.0 > 0 {
            p.0 -= 1;
            p.1 = self.buf.doc.text().line(p.0).len();
            return true;
        }
        false
    }
}
