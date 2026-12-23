//! Signs: `:sign` and the `sign_*()` functions (`sign.c`), with the extmark calls they make (`extmark_set`, `extmark_del_id`) kept as a list
//! of marks per buffer in the order of Neovim's mark tree (by position, a mark put later before an equal one).
//!
//! A sign is an extmark with right gravity, `no_undo` and `invalidate`: it follows the text (`Buffer::signs_splice`, the rule of
//! `marktree_splice`) and goes when its line is deleted (`extmark_splice_delete`).
//!
//! The defined signs are the `PMap(cstr_t)` of Neovim: its iteration order is the one of the dense key array, a new key at the
//! end and a deleted one replaced by the last (`mh_delete_`), which is what a `Vec` with `swap_remove` does.

use std::rc::Rc;

use super::script::{Value, funcs::int, value::DictMap};
use super::{Editor, buffers::Buffer};

type Res<T> = Result<T, String>;

/// `SIGN_DEF_PRIO`.
const DEF_PRIO: i64 = 10;

/// `sign_T`: a defined sign. A highlight is a group number (`syn_check_group`), 0 for none.
#[derive(Clone, Debug, Default)]
pub(super) struct SignDef {
    pub name: Rc<str>,
    pub icon: Option<String>,
    /// `sn_text`: two `schar_T`, a char packed in its UTF-8 bytes (a single cell is followed by a blank).
    pub text: [u32; 2],
    pub priority: i64,
    pub line_hl: usize,
    pub text_hl: usize,
    pub cul_hl: usize,
    pub num_hl: usize,
}

/// `schar_from_buf` of a cluster: its UTF-8 bytes in a `u32` when they fit (0 for a longer one: Neovim interns it).
fn schar(g: &str) -> u32 {
    let b = g.as_bytes();
    if b.len() > 4 {
        return 0;
    }
    b.iter().rev().fold(0u32, |a, &x| (a << 8) | u32::from(x))
}

/// `describe_sign_text`: the text of the two cells of a sign.
pub(super) fn schar_text(t: [u32; 2]) -> String {
    let mut out = String::new();
    for v in t {
        if v == 0 {
            break;
        }
        out.push_str(&schar_str(v));
    }
    out
}

/// `schar_get`: the chars of a `schar_T`.
fn schar_str(v: u32) -> String {
    let bytes: Vec<u8> = v
        .to_le_bytes()
        .into_iter()
        .take_while(|&b| b != 0)
        .collect();
    String::from_utf8_lossy(&bytes).into_owned()
}

impl SignDef {
    /// `describe_sign_text`.
    pub fn text_str(&self) -> String {
        let mut out = String::new();
        for &t in &self.text {
            if t == 0 {
                break;
            }
            out.push_str(&schar_str(t));
        }
        out
    }

    pub fn has_text(&self) -> bool {
        self.text[0] != 0
    }
}

/// A sign placed in a buffer: the mark (`MTKey`) and what `DecorSignHighlight` copied from the definition.
#[derive(Clone, Debug)]
pub(super) struct Sign {
    /// The group: none for the global namespace.
    pub ns: Option<Rc<str>>,
    pub id: u32,
    pub row: usize,
    pub col: usize,
    pub prio: i64,
    pub name: Rc<str>,
    pub text: [u32; 2],
    pub text_hl: usize,
    pub line_hl: usize,
    pub num_hl: usize,
    pub cul_hl: usize,
    /// `MT_FLAG_DECOR_SIGNTEXT` and `MT_FLAG_DECOR_SIGNHL`: what the definition had when the sign was placed (a redefined sign does not
    /// change them).
    pub f_text: bool,
    pub f_hl: bool,
    /// `sign_add_id`.
    pub add_id: u64,
}

impl Sign {
    /// `mt_decor_sign`.
    pub fn is_sign(&self) -> bool {
        self.f_text || self.f_hl
    }
}

/// What an edit did to the signs of a buffer, kept in the undo header (`ExtmarkSplice`, `ExtmarkMove`).
#[derive(Clone, Copy, Debug)]
pub(super) enum SignOp {
    /// `by`: the same splice in bytes, as `on_bytes` of Neovim has it (the buffer has a line break after its last line).
    Splice {
        start: (usize, usize),
        old: (usize, usize),
        new: (usize, usize),
        by: By,
    },
    /// All the `n` rows of the buffer go (a splice to nothing for the signs); the buffer keeps one empty row, which the tree-sitter folds
    /// hear of (`on_bytes` has 1 new row).
    Whole { n: usize, by: By },
    /// The undo of `Whole`.
    Unwhole { n: usize, by: By },
    /// `by`: the bytes of the first row, of the `n` rows, and of the row they go to.
    Move {
        start: usize,
        n: usize,
        new_row: usize,
        by: By,
    },
    /// `ExtmarkSavePos`: where a key of an extmark was before a delete took the text it was in, or before `extmark_set` moved it inside an open
    /// undo block (`undo`, put back by an undo); where `extmark_set` put it, moved or created there (`redo`, put back by a redo: the splices only
    /// redo the shifts). None: the splices place it.
    SavePos {
        ns: u32,
        id: u32,
        end: bool,
        undo: Option<(usize, usize)>,
        redo: Option<(usize, usize)>,
        invalidated: bool,
    },
}

/// A splice as `on_bytes` has it: start, old extent, new extent, in bytes.
type Splice = ((usize, usize), (usize, usize), (usize, usize), By);

/// A splice in bytes: where it starts, and the size of the text before and after.
#[derive(Clone, Copy, Debug, Default)]
pub(super) struct By {
    pub start: usize,
    pub old: usize,
    pub new: usize,
}

impl By {
    pub(super) fn new(start: usize, old: usize, new: usize) -> Self {
        By { start, old, new }
    }

    /// The same splice seen from the text it made: an undo.
    fn rev(self) -> Self {
        By {
            start: self.start,
            old: self.new,
            new: self.old,
        }
    }
}

#[cfg(test)]
thread_local! {
    /// The splices `apply_sign_op` was given, as `on_bytes` of Neovim prints them (`splices` corpus).
    pub(super) static SPLICE_LOG: std::cell::RefCell<Vec<String>> = const { std::cell::RefCell::new(Vec::new()) };
}

/// `group_get_ns`: a group as a namespace filter.
#[derive(Clone, Debug, PartialEq)]
enum Ns {
    /// No group: the global namespace.
    Global,
    /// `*`: every namespace.
    All,
    Group(Rc<str>),
    /// A group no namespace was made for.
    Missing,
}

impl Ns {
    fn matches(&self, s: &Sign) -> bool {
        match self {
            Ns::Global => s.ns.is_none(),
            Ns::All => true,
            Ns::Group(g) => s.ns.as_deref() == Some(&**g),
            Ns::Missing => false,
        }
    }
}

/// `sign_item_cmp` after the row: priority and id and age, the higher first.
fn item_cmp(a: &Sign, b: &Sign) -> std::cmp::Ordering {
    b.prio
        .cmp(&a.prio)
        .then(b.id.cmp(&a.id))
        .then(b.add_id.cmp(&a.add_id))
}

/// `sign_row_cmp`.
fn row_cmp(a: &Sign, b: &Sign) -> std::cmp::Ordering {
    a.row.cmp(&b.row).then_with(|| item_cmp(a, b))
}

/// `vim_isprintc` for the first char of a cluster.
fn isprintc(c: char) -> bool {
    let n = u32::from(c);
    match n {
        0x20..=0x7e | 0xa1..=0xff => true,
        0x100.. => super::graphemes::utf_printable(n),
        _ => false,
    }
}

/// `init_sign_text` for a defined sign. A char that is not printable or does not fit in the two cells fails before it is written,
/// leaving the chars written before it.
fn init_sign_text(d: &mut SignDef, text: &str) -> Result<(), String> {
    // A backslash is taken out, so that a blank can be used; the char after it stays.
    let mut s = String::new();
    let mut chars = text.chars().peekable();
    while let Some(c) = chars.next() {
        if c == '\\' && chars.peek().is_some() {
            s.push(chars.next().expect("peeked"));
        } else {
            s.push(c);
        }
    }
    let mut cells = 0;
    for g in super::graphemes::iter(&s) {
        let first = g.chars().next().unwrap_or('\0');
        let w = super::graphemes::width(g, 8);
        if !isprintc(first) || cells + w > 2 {
            return Err(format!("E239: Invalid sign text: {s}"));
        }
        d.text[cells] = schar(g);
        if w == 2 {
            d.text[cells + 1] = 0;
        }
        cells += w;
    }
    if cells < 1 {
        d.text[0] = 0;
    } else if cells == 1 {
        d.text[1] = u32::from(b' ');
    }
    Ok(())
}

/// `extmark_splice_impl`'s `old_extent` and `new_extent`: the rows and the column of the end of a text of `s` that starts at column
/// `col`; the column is that of the end on its last row, relative to the start of the text only when it is one row.
fn extent(s: &str) -> (usize, usize) {
    match s.rfind('\n') {
        Some(i) => (s.matches('\n').count(), s.len() - i - 1),
        None => (0, s.len()),
    }
}

/// The bytes two texts share at the start and at the end (on char boundaries, the end not overlapping the start).
fn common_ends(a: &str, b: &str) -> (usize, usize) {
    let pre = a
        .chars()
        .zip(b.chars())
        .take_while(|(x, y)| x == y)
        .map(|(x, _)| x.len_utf8())
        .sum::<usize>();
    let suf = a[pre..]
        .chars()
        .rev()
        .zip(b[pre..].chars().rev())
        .take_while(|(x, y)| x == y)
        .map(|(x, _)| x.len_utf8())
        .sum::<usize>();
    (pre, suf)
}

/// `unrelative`: the end of a text with `extent` that starts at `start`.
fn end_of(start: (usize, usize), ext: (usize, usize)) -> (usize, usize) {
    if ext.0 == 0 {
        (start.0, start.1 + ext.1)
    } else {
        (start.0 + ext.0, ext.1)
    }
}

impl Buffer {
    pub(super) fn apply_sign_op(&mut self, op: SignOp) {
        // `on_bytes`: the splices in the form of Neovim's callback (one for a move: a delete and an insert).
        let splices: [Option<Splice>; 2] = match op {
            SignOp::Splice {
                start,
                old,
                new,
                by,
            } => [Some((start, old, new, by)), None],
            SignOp::Whole { n, by } => [Some(((0, 0), (n, 0), (1, 0), by)), None],
            SignOp::Unwhole { n, by } => [Some(((0, 0), (1, 0), (n, 0), by)), None],
            SignOp::Move {
                start,
                n,
                new_row,
                by,
            } => [
                Some(((start, 0), (n, 0), (0, 0), By::new(by.start, by.old, 0))),
                Some(((new_row, 0), (0, 0), (n, 0), By::new(by.new, 0, by.old))),
            ],
            SignOp::SavePos { .. } => [None, None],
        };
        for (start, old, new, by) in splices.into_iter().flatten() {
            #[cfg(test)]
            SPLICE_LOG.with(|l| {
                l.borrow_mut().push(format!(
                    "{} {} {} {} {} {} {} {} {}",
                    start.0, start.1, by.start, old.0, old.1, by.old, new.0, new.1, by.new
                ))
            });
            if let Some(s) = &mut self.syntax {
                s.fold_splice(start, old, new, By::new(by.start, by.old, by.new));
            }
        }
        match op {
            SignOp::Splice {
                start, old, new, ..
            } => {
                self.signs_splice(start, old, new);
                self.extmarks_splice(start, old, new);
            }
            SignOp::Whole { n, .. } => {
                self.signs_splice((0, 0), (n, 0), (0, 0));
                // (The buffer keeps one empty row: `on_bytes` has a splice to it.)
                self.extmarks_splice((0, 0), (n, 0), (1, 0));
            }
            SignOp::Unwhole { n, .. } => {
                self.signs_splice((0, 0), (0, 0), (n, 0));
                self.extmarks_splice((0, 0), (1, 0), (n, 0));
            }
            SignOp::Move {
                start, n, new_row, ..
            } => {
                self.signs_move(start, n, new_row);
                self.extmarks_move(start, n, new_row);
            }
            SignOp::SavePos { .. } => {}
        }
    }

    /// `marktree_move_region` for whole lines: the signs of the `n` rows from `start` go to `new_row` (counted without them).
    pub(super) fn signs_move(&mut self, start: usize, n: usize, new_row: usize) {
        if self.signs.is_empty() {
            return;
        }
        let end = (start + n, 0);
        let (saved, rest): (Vec<Sign>, Vec<Sign>) = std::mem::take(&mut self.signs)
            .into_iter()
            .partition(|s| (s.row, s.col) >= (start, 0) && (s.row, s.col) < end);
        self.signs = rest;
        self.signs_splice((start, 0), (n, 0), (0, 0));
        self.signs_splice((new_row, 0), (0, 0), (n, 0));
        for mut s in saved {
            s.row = new_row + (s.row - start);
            // `marktree_put_key`: the mark is put in its place in the tree.
            let at = self
                .signs
                .iter()
                .position(|o| (o.row, o.col) > (s.row, s.col))
                .unwrap_or(self.signs.len());
            self.signs.insert(at, s);
        }
    }

    /// `extmark_splice_delete` and `marktree_splice` for the signs: the text from `start` with `old` rows and columns of extent is
    /// replaced by one with `new`.
    pub(super) fn signs_splice(
        &mut self,
        start: (usize, usize),
        old: (usize, usize),
        new: (usize, usize),
    ) {
        if self.signs.is_empty() {
            return;
        }
        let old_end = end_of(start, old);
        let new_end = end_of(start, new);
        // A delete: the signs on the deleted lines go (`no_undo` and `invalidate`): those at or after the start and above the row the
        // deleted text ends on.
        if old != (0, 0) {
            self.signs
                .retain(|s| !((s.row, s.col) >= start && s.row < old_end.0));
        }
        for s in &mut self.signs {
            let p = (s.row, s.col);
            // A mark before the start stays; right gravity: one at the start moves with the text.
            if p < start {
                continue;
            }
            let np = if p < old_end {
                // Inside what was replaced: after the new text, with right gravity.
                new_end
            } else {
                // After it: the row moves, and the column on the row the old text ended on.
                let row = p.0 + new_end.0 - old_end.0;
                let col = if p.0 == old_end.0 {
                    p.1 + new_end.1 - old_end.1
                } else {
                    p.1
                };
                (row, col)
            };
            (s.row, s.col) = np;
        }
    }
}

impl Editor {
    /// The one empty line of a buffer is deleted: no text changes, but the buffer is `ML_EMPTY` and `deleted_lines_mark` takes the signs on
    /// the line (`extmark_adjust` with `made_empty`: one row replaced by one row).
    pub(super) fn sign_empty_line_deleted(&mut self) {
        self.sign_op(SignOp::Splice {
            start: (0, 0),
            old: (1, 0),
            new: (1, 0),
            by: By::new(0, 1, 1),
        });
    }

    /// The splice of an edit is kept in the open undo header and applied to the signs (`extmark_splice_impl`).
    pub(super) fn sign_op(&mut self, op: SignOp) {
        // `extmark_splice_delete`: the keys a delete takes along are saved in the undo header before the splice.
        let deleted = match op {
            SignOp::Splice { start, old, .. } if old != (0, 0) => Some((start, end_of(start, old))),
            SignOp::Whole { n, .. } => Some(((0, 0), (n, 0))),
            _ => None,
        };
        let saved = match (deleted, self.buf.undo.newhead) {
            (Some((l, u)), Some(_)) => {
                self.flush_held_splice();
                self.buf.ext_savepos(l, u)
            }
            _ => Vec::new(),
        };
        if let Some(h) = self
            .buf
            .undo
            .newhead
            .and_then(|n| self.buf.undo.headers.get_mut(n))
        {
            h.signs.extend(saved);
            // Small inserts within a line merge with each other, and so do small deletes (`extmark_splice_impl`).
            let merged = match (op, h.signs.last_mut()) {
                (
                    SignOp::Splice {
                        start,
                        old,
                        new,
                        by,
                    },
                    Some(SignOp::Splice {
                        start: ls,
                        old: lo,
                        new: ln,
                        by: lb,
                    }),
                ) if old.0 == 0 && new.0 == 0 && ls.0 == start.0 && lo.0 == 0 && ln.0 == 0 => {
                    if old.1 == 0 && start.1 >= ls.1 && start.1 <= ls.1 + ln.1 {
                        ln.1 += new.1;
                        lb.new += by.new;
                        true
                    } else if new.1 == 0 && start.1 == ls.1 + ln.1 {
                        lo.1 += old.1;
                        lb.old += by.old;
                        true
                    } else if new.1 == 0 && start.1 + old.1 == ls.1 {
                        (ls.1, lb.start) = (start.1, by.start);
                        lo.1 += old.1;
                        lb.old += by.old;
                        true
                    } else {
                        false
                    }
                }
                _ => false,
            };
            if !merged {
                h.signs.push(op);
            }
        }
        // `insertchar` inserts a batch of typed chars with one `ins_str`: one splice for all of them.
        if let Some(SignOp::Splice {
            start: hs,
            old: (0, 0),
            new: (0, hn),
            by: hb,
        }) = self.held_splice
            && let SignOp::Splice {
                start,
                old: (0, 0),
                new: (0, n),
                by,
            } = op
            && start == (hs.0, hs.1 + hn)
        {
            self.held_splice = Some(SignOp::Splice {
                start: hs,
                old: (0, 0),
                new: (0, hn + n),
                by: By::new(hb.start, 0, hb.new + by.new),
            });
        } else {
            self.flush_held_splice();
            self.held_splice = Some(op);
        }
        if !self.splice_hold {
            self.flush_held_splice();
        }
    }

    /// The splice held for a batch of typed chars is told to the signs and the fold tree.
    pub(super) fn flush_held_splice(&mut self) {
        if let Some(op) = self.held_splice.take() {
            self.buf.apply_sign_op(op);
        }
    }

    /// `extmark_apply_undo` of the splices of header `id`: backwards for an undo, forwards for a redo.
    pub(super) fn signs_undoredo(&mut self, id: usize) {
        let ops = self.buf.undo.headers[id].signs.clone();
        let undo = self.buf.undo.headers[id].signs_done;
        self.buf.undo.headers[id].signs_done = !undo;
        if undo {
            for op in ops.iter().rev() {
                self.buf.apply_sign_op(match *op {
                    SignOp::Splice {
                        start,
                        old,
                        new,
                        by,
                    } => SignOp::Splice {
                        start,
                        old: new,
                        new: old,
                        by: by.rev(),
                    },
                    SignOp::Whole { n, by } => SignOp::Unwhole { n, by: by.rev() },
                    SignOp::Unwhole { n, by } => SignOp::Whole { n, by: by.rev() },
                    SignOp::Move {
                        start,
                        n,
                        new_row,
                        by,
                    } => SignOp::Move {
                        start: new_row,
                        n,
                        new_row: start,
                        by: By {
                            start: by.new,
                            old: by.old,
                            new: by.start,
                        },
                    },
                    SignOp::SavePos {
                        ns,
                        id,
                        end,
                        undo,
                        invalidated,
                        ..
                    } => {
                        if let Some(pos) = undo {
                            self.buf.ext_setraw(ns, id, end, pos, invalidated);
                        }
                        continue;
                    }
                });
            }
        } else {
            for op in ops {
                match op {
                    // The mark was valid when it was set: one that undo invalidated is revived.
                    SignOp::SavePos {
                        ns,
                        id,
                        end,
                        redo: Some(pos),
                        ..
                    } => self.buf.ext_setraw(ns, id, end, pos, true),
                    SignOp::SavePos { .. } => {}
                    op => self.buf.apply_sign_op(op),
                }
            }
        }
    }

    /// The signs follow the edits the last `Document` call made to `before` (`extmark_splice` of each change).
    pub(super) fn signs_follow(&mut self, before: &piece_tree::Text) {
        // `:move` moves the signs with the lines (`extmark_move_region`), not the text edits it is made of.
        if self.undoing || self.marks_manual {
            return;
        }
        let after = self.buf.doc.text().clone();
        let edits: Vec<piece_tree::Edit> = self.buf.doc.last_edits().to_vec();
        let (mut cum, mut prev_end) = (0isize, 0usize);
        for ed in &edits {
            let bs = ed.start as isize - cum;
            cum += ed.new_len as isize - ed.old_len as isize;
            // The edits of an undo or redo step are not always in order: they are skipped as `adjust_marks` does.
            if ed.start < prev_end
                || bs < 0
                || bs as usize + ed.old_len > before.len()
                || ed.start + ed.new_len > after.len()
            {
                prev_end = prev_end.max(ed.start + ed.new_len);
                continue;
            }
            prev_end = ed.start + ed.new_len;
            let bs = bs as usize;
            let removed = before.slice(bs..bs + ed.old_len);
            let inserted = after.slice(ed.start..ed.start + ed.new_len);
            let row = after.offset_to_line(ed.start);
            let start = (row, ed.start - after.line_to_offset(row));
            // The edit as the command asks it (a join: the line break and the blanks around it go, a space may come, `do_join`).
            if let (Some((off, taken, put)), 1) = (self.splice_as_now, edits.len()) {
                let row = before.offset_to_line(off);
                let (old, new) = (
                    extent(&before.slice(off..off + taken)),
                    extent(&after.slice(off..off + put)),
                );
                self.sign_op(SignOp::Splice {
                    start: (row, off - before.line_to_offset(row)),
                    old,
                    new,
                    by: By::new(off, taken, put),
                });
                continue;
            }
            // Lines added, the command says which rows.
            if let Some(r) = self
                .line_add_now
                .filter(|_| ed.old_len == 0 && ed.new_len > 0)
            {
                self.sign_op(SignOp::Splice {
                    start: (r, 0),
                    old: (0, 0),
                    new: (inserted.matches('\n').count(), 0),
                    by: By::new(
                        after.line_to_offset(r.min(after.line_count() - 1)),
                        0,
                        ed.new_len,
                    ),
                });
                continue;
            }
            // Lines taken away, the command says which rows (the bytes can be `\nX` or `X\n` when a row is empty).
            if let Some((r, c)) = self
                .line_del_now
                .filter(|_| ed.new_len == 0 && ed.old_len > 0 && !self.marks_chardel)
            {
                let by = By::new(
                    before.line_to_offset(r.min(before.line_count() - 1)),
                    ed.old_len,
                    0,
                );
                self.sign_op(if r == 0 && c == before.line_count() {
                    SignOp::Whole {
                        n: c,
                        by: By::new(0, before.len() + 1, 1),
                    }
                } else {
                    SignOp::Splice {
                        start: (r, 0),
                        old: (c, 0),
                        new: (0, 0),
                        by,
                    }
                });
                continue;
            }
            // A delete of whole lines is `deleted_lines_mark`: `count` rows and no column. The text of the edit leaves out the line break
            // the last line of the buffer does not have, or takes the one before it.
            if ed.new_len == 0
                && ed.old_len > 0
                && (self.marks_dellines
                    || !removed.starts_with('\n')
                    || removed.len() > 1
                    || self.marks_chardel)
            {
                let to_end = bs + ed.old_len == before.len();
                let r = removed.matches('\n').count();
                if removed.starts_with('\n') && to_end && start != (0, 0) {
                    self.sign_op(SignOp::Splice {
                        start: (row + 1, 0),
                        old: (r, 0),
                        new: (0, 0),
                        by: By::new(ed.start + 1, ed.old_len, 0),
                    });
                    continue;
                }
                if !self.marks_chardel
                    && start.1 == 0
                    && (removed.ends_with('\n') || (to_end && row == 0))
                {
                    // The whole buffer goes with all its lines, the last one empty or not.
                    let n =
                        r + usize::from(!removed.ends_with('\n') || (to_end && start == (0, 0)));
                    let by = By::new(
                        ed.start,
                        ed.old_len + usize::from(!removed.ends_with('\n')),
                        0,
                    );
                    self.sign_op(if start == (0, 0) && after.is_empty() {
                        SignOp::Whole {
                            n,
                            by: By::new(0, before.len() + 1, 1),
                        }
                    } else {
                        SignOp::Splice {
                            start: (row, 0),
                            old: (n, 0),
                            new: (0, 0),
                            by,
                        }
                    });
                    continue;
                }
            }
            // Lines opened below a line (`appended_lines_mark(lnum, count)`: `extmark_adjust` puts the rows at the start of the next line,
            // so that what is on the line above does not move, an empty one too).
            // On an empty line the same text is also a line put above it (`:t0`): only the commands that open lines below say so.
            if ed.old_len == 0
                && inserted.starts_with('\n')
                && (before.slice(bs..before.floor_char_boundary((bs + 1).min(before.len())))
                    == "\n"
                    || bs == before.len())
                && self.marks_below
            {
                let n = inserted.matches('\n').count();
                self.sign_op(SignOp::Splice {
                    start: (row + 1, 0),
                    old: (0, 0),
                    new: (n, 0),
                    by: By::new(ed.start + 1, 0, ed.new_len),
                });
                continue;
            }
            // Whole lines replaced by whole lines (`:sort`: the new lines go in, then the old ones are deleted).
            let whole = |t: &str, to_end: bool| t.ends_with('\n') || to_end;
            if ed.old_len > 0
                && ed.new_len > 0
                && start.1 == 0
                && (removed.contains('\n') || inserted.contains('\n'))
                && whole(&removed, bs + ed.old_len == before.len())
                && whole(&inserted, ed.start + ed.new_len == after.len())
            {
                let n = removed.matches('\n').count() + usize::from(!removed.ends_with('\n'));
                let m = inserted.matches('\n').count() + usize::from(!inserted.ends_with('\n'));
                self.sign_op(SignOp::Splice {
                    start: (row, 0),
                    old: (n, 0),
                    new: (m, 0),
                    by: By::new(
                        ed.start,
                        ed.old_len + usize::from(!removed.ends_with('\n')),
                        ed.new_len + usize::from(!inserted.ends_with('\n')),
                    ),
                });
                continue;
            }
            // A replacement of a text by one that holds most of it (a line rewritten for a char) is the change of the middle only: that is
            // what the commands report (`del_bytes`, `ins_bytes`).
            let (pre, suf) = common_ends(&removed, &inserted);
            let (r, i) = (
                &removed[pre..removed.len() - suf],
                &inserted[pre..inserted.len() - suf],
            );
            // The same number of chars in one line (`gU`, `~`, `r`): one splice for each char that changed (`swapchar` deletes and
            // inserts a char at a time).
            if !r.contains('\n')
                && !i.contains('\n')
                && r.chars().count() == i.chars().count()
                && r.chars().count() > 1
            {
                let mut col = start.1 + pre;
                for (a, b) in r.chars().zip(i.chars()) {
                    if a != b {
                        self.sign_op(SignOp::Splice {
                            start: (start.0, col),
                            old: (0, a.len_utf8()),
                            new: (0, b.len_utf8()),
                            by: By::new(ed.start + (col - start.1), a.len_utf8(), b.len_utf8()),
                        });
                    }
                    col += b.len_utf8();
                }
                continue;
            }
            let start = (start.0, start.1 + pre);
            self.sign_op(SignOp::Splice {
                start,
                old: extent(r),
                new: extent(i),
                by: By::new(ed.start + pre, r.len(), i.len()),
            });
        }
    }

    fn sign_def_idx(&self, name: &str) -> Option<usize> {
        self.sign_defs.iter().position(|d| &*d.name == name)
    }

    /// `group_get_ns`.
    fn group_ns(&self, group: Option<&str>) -> Ns {
        match group {
            None => Ns::Global,
            Some("*") => Ns::All,
            Some(g) => match self.namespaces.iter().find(|n| &***n == g) {
                Some(n) => Ns::Group(n.clone()),
                None => Ns::Missing,
            },
        }
    }

    /// `sign_get_name`: the name of the definition, `[Deleted]` for one that is gone.
    fn sign_shown_name(&self, s: &Sign) -> String {
        if s.name.is_empty() {
            String::new()
        } else if self.sign_def_idx(&s.name).is_some() {
            s.name.to_string()
        } else {
            "[Deleted]".into()
        }
    }

    fn buf_signs(&self, buf: usize) -> &[Sign] {
        self.buffer(buf).map_or(&[], |b| &b.signs)
    }

    /// `buf_has_signs`.
    pub(in crate::editor) fn buf_has_signs(&self, buf: usize) -> bool {
        self.buf_signs(buf).iter().any(Sign::is_sign)
    }

    /// `buf_set_sign`: the sign extmark is made or changed (`extmark_set`); `id` is 0 for a new id.
    fn buf_set_sign(
        &mut self,
        buf: usize,
        id: &mut u32,
        group: Option<&str>,
        prio: i64,
        lnum: usize,
        def: &SignDef,
    ) {
        if let Some(g) = group.filter(|g| !self.namespaces.iter().any(|n| &**n == *g)) {
            self.namespaces.push(g.into());
        }
        let ns: Option<Rc<str>> = group.map(|g| {
            self.namespaces
                .iter()
                .find(|n| &***n == g)
                .expect("made")
                .clone()
        });
        self.sign_add_seq += 1;
        let add_id = self.sign_add_seq - 1;
        let lines = self.buffer(buf).map_or(1, |b| b.doc.text().line_count());
        let row = lnum.min(lines).saturating_sub(1);
        let has_hl = def.line_hl != 0 || def.num_hl != 0 || def.cul_hl != 0;
        let Some(b) = self.buffer_mut(buf) else {
            return;
        };
        let counter = b.sign_ids.entry(ns.clone()).or_insert(0);
        let mut mark = Sign {
            ns: ns.clone(),
            id: 0,
            row,
            col: 0,
            prio,
            name: def.name.clone(),
            text: def.text,
            text_hl: def.text_hl,
            line_hl: def.line_hl,
            num_hl: def.num_hl,
            cul_hl: def.cul_hl,
            f_text: def.has_text(),
            f_hl: has_hl,
            add_id,
        };
        if *id == 0 {
            *counter += 1;
            *id = *counter;
        } else {
            let old = b.signs.iter().position(|s| s.ns == ns && s.id == *id);
            match old {
                Some(i) if b.signs[i].row == row && b.signs[i].col == 0 => {
                    // Not paired and in the same place: it is revised in place.
                    mark.id = *id;
                    b.signs[i] = mark;
                    return;
                }
                Some(i) => {
                    b.signs.remove(i);
                }
                None => *counter = (*counter).max(*id),
            }
        }
        mark.id = *id;
        // `marktree_put`: after the marks at the same position, so that the older ones come first.
        let at = b
            .signs
            .iter()
            .position(|s| (s.row, s.col) > (row, 0))
            .unwrap_or(b.signs.len());
        b.signs.insert(at, mark);
    }

    /// `buf_mod_sign`: change the sign `id` of a group; its line, or 0 when there is none.
    fn buf_mod_sign(
        &mut self,
        buf: usize,
        id: &mut u32,
        group: Option<&str>,
        prio: i64,
        def: &SignDef,
    ) -> usize {
        let ns = self.group_ns(group);
        if matches!(ns, Ns::Missing) || (group.is_some() && ns == Ns::Global) {
            return 0;
        }
        let found = self
            .buf_signs(buf)
            .iter()
            .find(|s| ns.matches(s) && s.id == *id && !matches!(ns, Ns::All))
            .map(|s| s.row);
        match found {
            Some(row) => {
                self.buf_set_sign(buf, id, group, prio, row + 1, def);
                row + 1
            }
            None => 0,
        }
    }

    /// `buf_findsign`.
    fn buf_findsign(&self, buf: usize, id: u32, group: Option<&str>) -> usize {
        let ns = self.group_ns(group);
        if matches!(ns, Ns::Missing) {
            return 0;
        }
        match ns {
            Ns::All => 0,
            _ => self
                .buf_signs(buf)
                .iter()
                .find(|s| ns.matches(s) && s.id == id)
                .map_or(0, |s| s.row + 1),
        }
    }

    /// `buf_delete_signs`: false for FAIL.
    fn buf_delete_signs(
        &mut self,
        buf: usize,
        group: Option<&str>,
        id: u32,
        atlnum: usize,
    ) -> bool {
        let ns = self.group_ns(group);
        if matches!(ns, Ns::Missing) {
            return false;
        }
        let row = atlnum.saturating_sub(1);
        let Some(b) = self.buffer_mut(buf) else {
            return false;
        };
        if atlnum > 0 {
            if b.signs.is_empty() {
                return false;
            }
            // Signs at a line are collected, and the one of the highest priority goes. A row of 0 does not stop the walk (`row &&`).
            let mut found: Vec<Sign> = b
                .signs
                .iter()
                .filter(|s| {
                    s.row >= row
                        && !(row > 0 && s.row > row)
                        && s.is_sign()
                        && (id == 0 || s.id == id)
                        && ns.matches(s)
                })
                .cloned()
                .collect();
            if found.is_empty() {
                return false;
            }
            found.sort_by(row_cmp);
            let first = &found[0];
            if let Some(i) = b
                .signs
                .iter()
                .position(|s| s.ns == first.ns && s.id == first.id)
            {
                b.signs.remove(i);
            }
            return true;
        }
        b.signs
            .retain(|s| !(s.is_sign() && (id == 0 || s.id == id) && ns.matches(s)));
        true
    }

    /// `sign_unplace_inner`.
    fn sign_unplace_inner(
        &mut self,
        buf: usize,
        id: u32,
        group: Option<&str>,
        atlnum: usize,
    ) -> bool {
        if !self.buf_has_signs(buf) {
            return false;
        }
        if id == 0 || atlnum > 0 || group == Some("*") {
            return self.buf_delete_signs(buf, group, id, atlnum);
        }
        let ns = self.group_ns(group);
        if matches!(ns, Ns::Missing) {
            return false;
        }
        let Some(b) = self.buffer_mut(buf) else {
            return false;
        };
        match b.signs.iter().position(|s| ns.matches(s) && s.id == id) {
            Some(i) => {
                b.signs.remove(i);
                true
            }
            None => false,
        }
    }

    /// `sign_unplace`: one buffer, or every one with none.
    fn sign_unplace(
        &mut self,
        buf: Option<usize>,
        id: u32,
        group: Option<&str>,
        atlnum: usize,
    ) -> bool {
        match buf {
            Some(b) => self.sign_unplace_inner(b, id, group, atlnum),
            None => {
                let mut ok = true;
                for b in self.all_buffers().iter().map(|b| b.id).collect::<Vec<_>>() {
                    if !self.sign_unplace_inner(b, id, group, atlnum) {
                        ok = false;
                    }
                }
                ok
            }
        }
    }

    /// `sign_place`: false for FAIL (the message is given).
    fn sign_place(
        &mut self,
        id: &mut u32,
        group: Option<&str>,
        name: &str,
        buf: usize,
        lnum: usize,
        prio: i64,
    ) -> bool {
        if group.is_some_and(|g| g.is_empty() || g.starts_with('*')) {
            return false;
        }
        let Some(i) = self.sign_def_idx(name) else {
            self.error(format!("E155: Unknown sign: {name}"));
            return false;
        };
        let def = self.sign_defs[i].clone();
        // The default priority of the sign.
        let prio = if prio == -1 {
            if def.priority != -1 {
                def.priority
            } else {
                DEF_PRIO
            }
        } else {
            prio
        };
        let lnum = if lnum > 0 {
            self.buf_set_sign(buf, id, group, prio, lnum, &def);
            lnum
        } else {
            self.buf_mod_sign(buf, id, group, prio, &def)
        };
        if lnum == 0 {
            self.error(format!("E885: Not possible to change sign {name}"));
            return false;
        }
        true
    }

    /// `sign_define_by_name`; false for FAIL.
    #[allow(clippy::too_many_arguments)]
    fn sign_define_by_name(
        &mut self,
        name: &str,
        icon: Option<&str>,
        text: Option<&str>,
        linehl: Option<&str>,
        texthl: Option<&str>,
        culhl: Option<&str>,
        numhl: Option<&str>,
        prio: i64,
    ) -> bool {
        let new_sign = self.sign_def_idx(name).is_none();
        if new_sign {
            self.sign_defs.push(SignDef {
                name: name.into(),
                priority: 0,
                ..SignDef::default()
            });
        }
        let i = self.sign_def_idx(name).expect("just made");
        if let Some(icon) = icon {
            self.sign_defs[i].icon = Some(super::script::expand::backslash_halve(icon));
        }
        if let Some(text) = text {
            let mut d = self.sign_defs[i].clone();
            let r = init_sign_text(&mut d, text);
            self.sign_defs[i] = d;
            if let Err(m) = r {
                self.error(m);
                return false;
            }
        }
        self.sign_defs[i].priority = prio;
        let mut ids = [0usize; 4];
        for (k, arg) in [linehl, texthl, culhl, numhl].into_iter().enumerate() {
            if let Some(a) = arg {
                ids[k] = if a.is_empty() {
                    0
                } else {
                    self.syn_check_group_msg(a)
                };
            }
        }
        let d = &mut self.sign_defs[i];
        // An argument that is not there keeps the group.
        for (k, arg) in [linehl, texthl, culhl, numhl].into_iter().enumerate() {
            if arg.is_some() {
                match k {
                    0 => d.line_hl = ids[k],
                    1 => d.text_hl = ids[k],
                    2 => d.cul_hl = ids[k],
                    _ => d.num_hl = ids[k],
                }
            }
        }
        // The signs placed already take the new text and groups.
        if !new_sign {
            let d = self.sign_defs[i].clone();
            for b in self.buffers.iter_mut().chain([&mut self.buf]) {
                for s in b.signs.iter_mut().filter(|s| *s.name == *name) {
                    s.text = d.text;
                    (s.text_hl, s.line_hl, s.num_hl, s.cul_hl) =
                        (d.text_hl, d.line_hl, d.num_hl, d.cul_hl);
                }
            }
        }
        true
    }

    /// `syn_check_group` with its message.
    fn syn_check_group_msg(&mut self, name: &str) -> usize {
        match self.hl_groups.syn_check_group_pub(name) {
            Ok(id) => id,
            Err(m) => {
                self.error(m);
                0
            }
        }
    }

    /// `sign_undefine_by_name`.
    fn sign_undefine_by_name(&mut self, name: &str) -> bool {
        match self.sign_def_idx(name) {
            Some(i) => {
                self.sign_defs.swap_remove(i);
                true
            }
            None => {
                self.error(format!("E155: Unknown sign: {name}"));
                false
            }
        }
    }

    /// `sign_list_defined`: the text of the line.
    fn sign_list_defined(&self, d: &SignDef) -> String {
        let mut s = format!("sign {}", d.name);
        if let Some(icon) = &d.icon {
            s.push_str(&format!(
                " icon={} (not supported)",
                super::messages::trans(icon, false)
            ));
        }
        if d.has_text() {
            s.push_str(&format!(
                " text={}",
                super::messages::trans(&d.text_str(), false)
            ));
        }
        if d.priority > 0 {
            s.push_str(&format!(" priority={}", d.priority));
        }
        for (arg, hl) in [
            (" linehl=", d.line_hl),
            (" texthl=", d.text_hl),
            (" culhl=", d.cul_hl),
            (" numhl=", d.num_hl),
        ] {
            if hl > 0 {
                s.push_str(arg);
                s.push_str(self.hl_groups.group_name(hl as i64).unwrap_or("NONE"));
            }
        }
        s
    }

    /// `sign_list_placed`: the title, then the header and signs of every buffer (`got_int` is checked between buffers, not
    /// between the rows of one).
    fn sign_list_placed(&mut self, rbuf: Option<usize>, group: Option<&str>) {
        let ns = self.group_ns(group);
        let mut groups = vec![vec!["--- Signs ---".to_string()]];
        let bufs: Vec<usize> = match rbuf {
            Some(b) => vec![b],
            None => self.all_buffers().iter().map(|b| b.id).collect(),
        };
        for b in bufs {
            let mut rows = Vec::new();
            if self.buf_has_signs(b) {
                let name = self.buffer(b).map_or_else(
                    || "[NULL]".to_string(),
                    |x| {
                        if x.path.is_some() {
                            x.name()
                        } else {
                            "[NULL]".into()
                        }
                    },
                );
                rows.push(format!("Signs for {name}:"));
            }
            if !matches!(ns, Ns::Missing) {
                let mut signs: Vec<Sign> = self
                    .buf_signs(b)
                    .iter()
                    .filter(|s| s.is_sign() && ns.matches(s))
                    .cloned()
                    .collect();
                if !signs.is_empty() {
                    signs.sort_by(row_cmp);
                    for s in &signs {
                        let name = if s.name.is_empty() {
                            String::new()
                        } else {
                            format!("  name={}", self.sign_shown_name(s))
                        };
                        let grp =
                            s.ns.as_ref()
                                .map_or(String::new(), |g| format!("  group={g}"));
                        rows.push(format!(
                            "    line={}  id={}{grp}{name}  priority={}",
                            s.row + 1,
                            s.id,
                            s.prio
                        ));
                    }
                }
            }
            groups.push(rows);
            if rbuf.is_some() {
                break;
            }
        }
        self.info_rows_each_after_nl_grouped(groups);
    }

    /// `sign_jump`: the line, or -1.
    fn sign_jump(&mut self, id: u32, group: Option<&str>, buf: usize) -> i64 {
        let lnum = self.buf_findsign(buf, id, group);
        if lnum == 0 {
            self.error(format!("E157: Invalid sign ID: {id}"));
            return -1;
        }
        // `buf_jump_open_win`: the current window, or another one of the tab page that shows the buffer.
        if self.buf_jump_open_win(buf).is_some() {
            let line = lnum.min(self.line_count()).saturating_sub(1);
            self.win.line = line;
            let col = self.first_non_blank(line);
            self.set_col(col);
        } else {
            let Some(name) = self
                .buffer(buf)
                .and_then(|b| b.path.as_ref().map(|_| b.name()))
            else {
                self.error("E934: Cannot jump to a buffer that does not have a name");
                return -1;
            };
            self.do_cmdline(Some(format!("e +{lnum} {name}")), false, false, false);
        }
        self.fold_open_cursor();
        lnum as i64
    }

    /// `:sign define {name} {args}`.
    fn sign_define_cmd(&mut self, name: &str, cmdline: &str) {
        let (mut icon, mut text, mut linehl, mut texthl, mut culhl, mut numhl, mut prio) =
            (None, None, None, None, None, None, -1i64);
        let mut rest = cmdline;
        loop {
            let arg = rest.trim_start_matches([' ', '\t']);
            if arg.is_empty() {
                break;
            }
            let end = super::options::skip_to_white_esc(arg.as_bytes(), 0);
            let (word, tail) = (&arg[..end], &arg[end..]);
            if let Some(v) = word.strip_prefix("icon=") {
                icon = Some(v);
            } else if let Some(v) = word.strip_prefix("text=") {
                text = Some(v);
            } else if let Some(v) = word.strip_prefix("linehl=") {
                linehl = Some(v);
            } else if let Some(v) = word.strip_prefix("texthl=") {
                texthl = Some(v);
            } else if let Some(v) = word.strip_prefix("culhl=") {
                culhl = Some(v);
            } else if let Some(v) = word.strip_prefix("numhl=") {
                numhl = Some(v);
            } else if let Some(v) = word.strip_prefix("priority=") {
                prio = atoi(v);
            } else {
                self.error(format!("E475: Invalid argument: {arg}"));
                return;
            }
            if tail.is_empty() {
                break;
            }
            rest = &tail[1..];
        }
        self.sign_define_by_name(name, icon, text, linehl, texthl, culhl, numhl, prio);
    }

    /// `:sign place`.
    fn sign_place_cmd(
        &mut self,
        buf: Option<usize>,
        lnum: i64,
        name: Option<&str>,
        id: i64,
        group: Option<&str>,
        prio: i64,
    ) {
        if id <= 0 {
            if lnum >= 0 || name.is_some() || group == Some("") {
                self.error("E474: Invalid argument");
            } else {
                self.sign_list_placed(buf, group);
            }
        } else {
            let (Some(name), Some(buf)) = (name, buf) else {
                self.error("E474: Invalid argument");
                return;
            };
            if group == Some("") {
                self.error("E474: Invalid argument");
                return;
            }
            let mut uid = id as u32;
            self.sign_place(&mut uid, group, name, buf, lnum.max(0) as usize, prio);
        }
    }

    /// `:sign unplace`.
    fn sign_unplace_cmd(
        &mut self,
        buf: Option<usize>,
        lnum: i64,
        name: Option<&str>,
        id: i64,
        group: Option<&str>,
    ) {
        if lnum >= 0 || name.is_some() || group == Some("") {
            self.error("E474: Invalid argument");
            return;
        }
        let (mut buf, mut lnum) = (buf, lnum);
        if id == -1 {
            lnum = self.win.line as i64 + 1;
            buf = Some(self.buf.id);
        }
        if !self.sign_unplace(buf, id.max(0) as u32, group, lnum.max(0) as usize) && lnum > 0 {
            self.error("E159: Missing sign number");
        }
    }

    /// `:sign jump`.
    fn sign_jump_cmd(
        &mut self,
        buf: Option<usize>,
        lnum: i64,
        name: Option<&str>,
        id: i64,
        group: Option<&str>,
    ) {
        if name.is_none() && group.is_none() && id == -1 {
            self.error("E471: Argument required");
            return;
        }
        let Some(buf) = buf.filter(|_| group != Some("") && lnum < 0 && name.is_none()) else {
            self.error("E474: Invalid argument");
            return;
        };
        self.sign_jump(id.max(0) as u32, group, buf);
    }

    /// `parse_sign_cmd_args`: false after an error.
    #[allow(clippy::too_many_arguments)]
    fn parse_sign_cmd_args(
        &mut self,
        cmd: usize,
        arg: &str,
        name: &mut Option<String>,
        id: &mut i64,
        group: &mut Option<String>,
        prio: &mut i64,
        buf: &mut Option<usize>,
        lnum: &mut i64,
    ) -> bool {
        let mut arg = arg;
        let mut filename: Option<String> = None;
        let mut lnum_arg = false;
        let arg1 = arg;
        // The first argument could be the id of a placed sign.
        if arg.starts_with(|c: char| c.is_ascii_digit()) {
            let (digits, rest) = split_digits(arg);
            *id = digits
                .parse::<i64>()
                .map_or(i64::from(i32::MAX), |n| n.min(i64::from(i32::MAX)));
            if !rest.is_empty() && !rest.starts_with([' ', '\t']) {
                *id = -1;
                arg = arg1;
            } else {
                arg = rest.trim_start_matches([' ', '\t']);
            }
        }
        let towhite = |s: &str| s.find([' ', '\t']).unwrap_or(s.len());
        while !arg.is_empty() {
            if let Some(v) = arg.strip_prefix("line=") {
                *lnum = atoi(v);
                arg = &v[towhite(v)..];
                lnum_arg = true;
            } else if arg.starts_with('*') && cmd == 4 {
                if *id != -1 {
                    self.error("E474: Invalid argument");
                    return false;
                }
                *id = -2;
                arg = &arg[1 + towhite(&arg[1..])..];
            } else if let Some(v) = arg.strip_prefix("name=") {
                let end = towhite(v);
                let mut n = &v[..end];
                // Leading zeroes of a number are not part of the name.
                while n.len() > 1 && n.starts_with('0') {
                    n = &n[1..];
                }
                *name = Some(n.to_string());
                arg = v[end..].strip_prefix([' ', '\t']).unwrap_or(&v[end..]);
            } else if let Some(v) = arg.strip_prefix("group=") {
                let end = towhite(v);
                *group = Some(v[..end].to_string());
                arg = v[end..].strip_prefix([' ', '\t']).unwrap_or(&v[end..]);
            } else if let Some(v) = arg.strip_prefix("priority=") {
                *prio = atoi(v);
                arg = &v[towhite(v)..];
            } else if let Some(v) = arg.strip_prefix("file=") {
                filename = Some(v.to_string());
                *buf = self.buflist_findname_exp(v);
                break;
            } else if let Some(v) = arg.strip_prefix("buffer=") {
                filename = Some(v.to_string());
                let (digits, rest) = split_digits(v);
                *buf = self.buflist_findnr(digits.parse::<i64>().unwrap_or(0));
                if !rest.trim_start_matches([' ', '\t']).is_empty() {
                    self.error(format!("E488: Trailing characters: {rest}"));
                }
                break;
            } else {
                self.error("E474: Invalid argument");
                return false;
            }
            arg = arg.trim_start_matches([' ', '\t']);
        }
        if let Some(f) = &filename
            && buf.is_none()
        {
            self.error(format!("E158: Invalid buffer name: {f}"));
            return false;
        }
        // Without a file the current buffer is used for `:sign place line=` and `:sign jump`.
        if filename.is_none() && ((cmd == 3 && lnum_arg) || cmd == 5) {
            *buf = Some(self.buf.id);
        }
        true
    }

    /// `:sign`.
    pub(super) fn sign_cmd(&mut self, arg: &str) -> Res<()> {
        const CMDS: [&str; 6] = ["define", "undefine", "list", "place", "unplace", "jump"];
        let p = arg.find([' ', '\t']).unwrap_or(arg.len());
        let Some(idx) = CMDS.iter().position(|c| *c == &arg[..p]) else {
            self.error(format!("E160: Unknown sign command: {arg}"));
            return Ok(());
        };
        let arg = arg[p..].trim_start_matches([' ', '\t']);
        if idx <= 2 {
            if idx == 2 && arg.is_empty() {
                // `:sign list`: every sign, in the order of the map.
                let lines: Vec<String> = self
                    .sign_defs
                    .iter()
                    .map(|d| self.sign_list_defined(d))
                    .collect();
                for l in lines {
                    self.info(l);
                }
            } else if arg.is_empty() {
                self.error("E156: Missing sign name");
            } else {
                // The name; the leading zeroes of a number are not part of it ("099" is "99", "0" stays).
                let end = arg.find([' ', '\t']).unwrap_or(arg.len());
                let (mut name, rest) = (
                    &arg[..end],
                    arg[end..].strip_prefix([' ', '\t']).unwrap_or(&arg[end..]),
                );
                while name.len() > 1 && name.starts_with('0') {
                    name = &name[1..];
                }
                match idx {
                    0 => self.sign_define_cmd(name, rest),
                    2 => match self.sign_def_idx(name) {
                        Some(i) => {
                            let l = self.sign_list_defined(&self.sign_defs[i].clone());
                            self.info(l);
                        }
                        None => self.error(format!("E155: Unknown sign: {name}")),
                    },
                    _ => {
                        self.sign_undefine_by_name(name);
                    }
                }
            }
            return Ok(());
        }
        let (mut id, mut lnum, mut name, mut group, mut prio, mut buf) =
            (-1i64, -1i64, None, None, -1i64, None);
        if !self.parse_sign_cmd_args(
            idx, arg, &mut name, &mut id, &mut group, &mut prio, &mut buf, &mut lnum,
        ) {
            return Ok(());
        }
        let (name, group) = (name.as_deref(), group.as_deref());
        match idx {
            3 => self.sign_place_cmd(buf, lnum, name, id, group, prio),
            4 => self.sign_unplace_cmd(buf, lnum, name, id, group),
            _ => self.sign_jump_cmd(buf, lnum, name, id, group),
        }
        Ok(())
    }

    /// `buflist_findname_exp`: the buffer of a file name.
    pub(super) fn buflist_findname_exp(&mut self, fname: &str) -> Option<usize> {
        let path = super::fname(&super::script::docmd::expand_env(fname));
        self.all_buffers()
            .iter()
            .find(|b| {
                b.path
                    .as_deref()
                    .is_some_and(|p| super::buffers::same_file(p, &path))
            })
            .map(|b| b.id)
    }
}

/// `atoi`: the digits at the start, with a sign; 0 for none.
fn atoi(s: &str) -> i64 {
    let t = s.trim_start_matches([' ', '\t']);
    let (neg, t) = match t.strip_prefix('-') {
        Some(r) => (true, r),
        None => (false, t.strip_prefix('+').unwrap_or(t)),
    };
    let n: i64 = t.bytes().take_while(u8::is_ascii_digit).fold(0i64, |a, d| {
        a.wrapping_mul(10).wrapping_add(i64::from(d - b'0'))
    });
    i64::from(if neg { n.wrapping_neg() } else { n } as i32)
}

fn split_digits(s: &str) -> (&str, &str) {
    let n = s.bytes().take_while(u8::is_ascii_digit).count();
    s.split_at(n)
}

/// `sign_get_info_dict`.
fn info_dict(e: &Editor, d: &SignDef) -> Value {
    let mut m = DictMap::new();
    m.insert("name".into(), Value::Str(d.name.to_string().into()));
    if let Some(icon) = &d.icon {
        m.insert("icon".into(), Value::Str(icon.as_str().into()));
    }
    if d.has_text() {
        m.insert("text".into(), Value::Str(d.text_str().into()));
    }
    if d.priority > 0 {
        m.insert("priority".into(), int(d.priority));
    }
    for (key, hl) in [
        ("linehl", d.line_hl),
        ("texthl", d.text_hl),
        ("culhl", d.cul_hl),
        ("numhl", d.num_hl),
    ] {
        if hl > 0 {
            m.insert(
                key.into(),
                Value::Str(
                    e.hl_groups
                        .group_name(hl as i64)
                        .unwrap_or("NONE")
                        .to_string()
                        .into(),
                ),
            );
        }
    }
    Value::dict(m)
}

/// `sign_get_placed_info_dict`.
fn placed_dict(e: &Editor, s: &Sign) -> Value {
    let mut m = DictMap::new();
    m.insert("name".into(), Value::Str(e.sign_shown_name(s).into()));
    m.insert("id".into(), int(i64::from(s.id)));
    m.insert(
        "group".into(),
        Value::Str(s.ns.as_deref().unwrap_or("").to_string().into()),
    );
    m.insert("lnum".into(), int(s.row as i64 + 1));
    m.insert("priority".into(), int(s.prio));
    Value::dict(m)
}

impl Editor {
    /// `get_buffer_signs`: the signs of a buffer in the order of the mark tree.
    pub(in crate::editor) fn buffer_signs_list(&self, buf: usize) -> Value {
        Value::list(
            self.buf_signs(buf)
                .iter()
                .filter(|s| s.is_sign())
                .map(|s| placed_dict(self, s))
                .collect(),
        )
    }

    /// `get_buf_arg`: the buffer of a Number or a String, with `E158` when there is none.
    fn get_buf_arg(&mut self, v: &Value) -> Option<usize> {
        let found = self.tv_get_buf(v);
        if found.is_none() {
            let name = self.tv_str(v);
            self.error(format!("E158: Invalid buffer name: {name}"));
        }
        found
    }

    /// `tv_get_string` of an optional dictionary item.
    fn dict_str(&mut self, d: &Value, key: &str) -> Option<String> {
        let Value::Dict(dd) = d else { return None };
        let v = dd.borrow().get(key).cloned()?;
        Some(self.tv_str(&v))
    }

    fn dict_item(d: &Value, key: &str) -> Option<Value> {
        let Value::Dict(dd) = d else { return None };
        dd.borrow().get(key).cloned()
    }

    /// `sign_define_from_dict`: 0, or -1 on failure.
    fn sign_define_from_dict(&mut self, name: Option<&str>, dict: Option<&Value>) -> i64 {
        let name = match name {
            Some(n) => n.to_string(),
            None => match dict.and_then(|d| self.dict_str(d, "name")) {
                Some(n) if !n.is_empty() => n,
                _ => return -1,
            },
        };
        let (mut icon, mut linehl, mut text, mut texthl, mut culhl, mut numhl, mut prio) =
            (None, None, None, None, None, None, -1);
        if let Some(d) = dict {
            icon = self.dict_str(d, "icon");
            linehl = self.dict_str(d, "linehl");
            text = self.dict_str(d, "text");
            texthl = self.dict_str(d, "texthl");
            culhl = self.dict_str(d, "culhl");
            numhl = self.dict_str(d, "numhl");
            if let Some(v) = Self::dict_item(d, "priority") {
                prio = self.nr_chk(&v).unwrap_or(0);
            }
        }
        if self.sign_define_by_name(
            &name,
            icon.as_deref(),
            text.as_deref(),
            linehl.as_deref(),
            texthl.as_deref(),
            culhl.as_deref(),
            numhl.as_deref(),
            prio,
        ) {
            0
        } else {
            -1
        }
    }
}

/// `sign_define([{list}])` or `sign_define({name} [, {dict}])`.
pub(in crate::editor) fn f_sign_define(e: &mut Editor, a: &[Value]) -> Value {
    if let (Value::List(l), 1) = (&a[0], a.len()) {
        let items = l.borrow().to_vec();
        let mut out = Vec::new();
        for it in items {
            out.push(int(if matches!(it, Value::Dict(_)) {
                e.sign_define_from_dict(None, Some(&it))
            } else {
                e.error("E715: Dictionary required");
                -1
            }));
        }
        return Value::list(out);
    }
    let Some(name) = e.str_chk(&a[0]) else {
        return int(-1);
    };
    if let Some(d) = a.get(1)
        && !e.check_arg(matches!(d, Value::Dict(_)), "E1206: Dictionary", 1)
    {
        return int(-1);
    }
    int(e.sign_define_from_dict(Some(&name), a.get(1)))
}

/// `sign_getdefined([{name}])`.
pub(in crate::editor) fn f_sign_getdefined(e: &mut Editor, a: &[Value]) -> Value {
    let defs: Vec<SignDef> = match a.first() {
        None => e.sign_defs.clone(),
        Some(v) => {
            let n = e.tv_str(v);
            e.sign_defs
                .iter()
                .filter(|d| *d.name == *n)
                .cloned()
                .collect()
        }
    };
    Value::list(defs.iter().map(|d| info_dict(e, d)).collect())
}

/// `sign_getplaced([{buf} [, {dict}]])`.
pub(in crate::editor) fn f_sign_getplaced(e: &mut Editor, a: &[Value]) -> Value {
    let (mut buf, mut lnum, mut id, mut group) = (None, 0usize, 0i64, None::<String>);
    if let Some(b) = a.first() {
        let Some(bn) = e.get_buf_arg(b) else {
            return Value::list(Vec::new());
        };
        buf = Some(bn);
        if let Some(d) = a.get(1) {
            if !e.check_arg(matches!(d, Value::Dict(_)), "E1206: Dictionary", 1) {
                return Value::list(Vec::new());
            }
            if let Some(v) = Editor::dict_item(d, "lnum") {
                let n = super::script::funcs::tv_get_lnum(e, &v);
                if n <= 0 {
                    return Value::list(Vec::new());
                }
                lnum = n as usize;
            }
            if let Some(v) = Editor::dict_item(d, "id") {
                match e.nr_chk(&v) {
                    Some(n) => id = i64::from(n as i32),
                    None => return Value::list(Vec::new()),
                }
            }
            if let Some(v) = Editor::dict_item(d, "group") {
                let Some(g) = e.str_chk(&v) else {
                    return Value::list(Vec::new());
                };
                group = Some(g).filter(|g| !g.is_empty());
            }
        }
    }
    let mut out = Vec::new();
    match buf {
        Some(b) => placed_in_buf(e, b, lnum, id, group.as_deref(), &mut out),
        None => {
            for b in e.all_buffers().iter().map(|b| b.id).collect::<Vec<_>>() {
                if e.buf_has_signs(b) {
                    placed_in_buf(e, b, 0, id, group.as_deref(), &mut out);
                }
            }
        }
    }
    Value::list(out)
}

/// `sign_get_placed_in_buf`.
fn placed_in_buf(
    e: &Editor,
    buf: usize,
    lnum: usize,
    id: i64,
    group: Option<&str>,
    out: &mut Vec<Value>,
) {
    let mut d = DictMap::new();
    d.insert("bufnr".into(), int(buf as i64));
    let ns = e.group_ns(group);
    let mut list = Vec::new();
    if e.buf_has_signs(buf) && !matches!(ns, Ns::Missing) {
        let mut signs: Vec<&Sign> = e
            .buf_signs(buf)
            .iter()
            .filter(|s| {
                let row = s.row + 1;
                !(lnum > 0 && s.row >= lnum && row > lnum)
                    && ns.matches(s)
                    && ((lnum == 0 && id == 0)
                        || (id == 0 && lnum == row)
                        || (lnum == 0 && id == i64::from(s.id))
                        || (lnum == row && id == i64::from(s.id)))
                    && s.is_sign()
                    && (lnum == 0 || s.row + 1 >= lnum)
            })
            .collect();
        signs.sort_by(|a, b| row_cmp(a, b));
        list = signs.into_iter().map(|s| placed_dict(e, s)).collect();
    }
    d.insert("signs".into(), Value::list(list));
    out.push(Value::dict(d));
}

/// `sign_jump({id}, {group}, {buf})`.
pub(in crate::editor) fn f_sign_jump(e: &mut Editor, a: &[Value]) -> Value {
    let Some(id) = e.nr_chk(&a[0]) else {
        return int(-1);
    };
    if id <= 0 {
        e.error("E474: Invalid argument");
        return int(-1);
    }
    let Some(group) = e.str_chk(&a[1]) else {
        return int(-1);
    };
    let Some(buf) = e.get_buf_arg(&a[2]) else {
        return int(-1);
    };
    int(e.sign_jump(
        id as u32,
        Some(group).filter(|g| !g.is_empty()).as_deref(),
        buf,
    ))
}

impl Editor {
    /// `sign_place_from_dict`: the id, or -1.
    fn sign_place_from_dict(
        &mut self,
        id_tv: Option<&Value>,
        group_tv: Option<&Value>,
        name_tv: Option<&Value>,
        buf_tv: Option<&Value>,
        dict: Option<&Value>,
    ) -> i64 {
        let pick = |tv: Option<&Value>, key: &str| {
            tv.cloned()
                .or_else(|| dict.and_then(|d| Self::dict_item(d, key)))
        };
        let mut id = 0i64;
        if let Some(v) = pick(id_tv, "id") {
            let Some(n) = self.nr_chk(&v) else { return -1 };
            id = i64::from(n as i32);
            if id < 0 {
                self.error("E474: Invalid argument");
                return -1;
            }
        }
        let mut group = None;
        if let Some(v) = pick(group_tv, "group") {
            let Some(g) = self.str_chk(&v) else { return -1 };
            group = Some(g).filter(|g| !g.is_empty());
        }
        let Some(nv) = pick(name_tv, "name") else {
            return -1;
        };
        let Some(name) = self.str_chk(&nv) else {
            return -1;
        };
        let Some(bv) = pick(buf_tv, "buffer") else {
            return -1;
        };
        let Some(buf) = self.get_buf_arg(&bv) else {
            return -1;
        };
        let mut lnum = 0i64;
        if let Some(v) = dict.and_then(|d| Self::dict_item(d, "lnum")) {
            lnum = super::script::funcs::tv_get_lnum(self, &v);
            if lnum <= 0 {
                self.error("E474: Invalid argument");
                return -1;
            }
        }
        let mut prio = -1i64;
        if let Some(v) = dict.and_then(|d| Self::dict_item(d, "priority")) {
            let Some(n) = self.nr_chk(&v) else { return -1 };
            prio = i64::from(n as i32);
        }
        let mut uid = id as u32;
        if self.sign_place(&mut uid, group.as_deref(), &name, buf, lnum as usize, prio) {
            i64::from(uid)
        } else {
            -1
        }
    }

    /// `sign_unplace_from_dict`: 0, or -1.
    fn sign_unplace_from_dict(&mut self, group_tv: Option<&Value>, dict: Option<&Value>) -> i64 {
        let group = match group_tv {
            Some(g) => Some(self.tv_str(g)),
            None => dict.and_then(|d| self.dict_str(d, "group")),
        }
        .filter(|g| !g.is_empty());
        let (mut buf, mut id) = (None, 0u32);
        if let Some(d) = dict {
            if let Some(v) = Self::dict_item(d, "buffer") {
                let Some(b) = self.get_buf_arg(&v) else {
                    return -1;
                };
                buf = Some(b);
            }
            if let Some(v) = Self::dict_item(d, "id") {
                let n = i64::from(self.nr_chk(&v).unwrap_or(0) as i32);
                if n <= 0 {
                    self.error("E474: Invalid argument");
                    return -1;
                }
                id = n as u32;
            }
        }
        if self.sign_unplace(buf, id, group.as_deref(), 0) {
            0
        } else {
            -1
        }
    }
}

/// `sign_place({id}, {group}, {name}, {buf} [, {dict}])`.
pub(in crate::editor) fn f_sign_place(e: &mut Editor, a: &[Value]) -> Value {
    let dict = a.get(4);
    if let Some(d) = dict
        && !e.check_arg(matches!(d, Value::Dict(_)), "E1206: Dictionary", 4)
    {
        return int(-1);
    }
    int(e.sign_place_from_dict(Some(&a[0]), Some(&a[1]), Some(&a[2]), Some(&a[3]), dict))
}

/// `sign_placelist({list})`.
pub(in crate::editor) fn f_sign_placelist(e: &mut Editor, a: &[Value]) -> Value {
    let Value::List(l) = &a[0] else {
        e.error("E714: List required");
        return Value::list(Vec::new());
    };
    let items = l.borrow().to_vec();
    let mut out = Vec::new();
    for it in items {
        out.push(int(if matches!(it, Value::Dict(_)) {
            e.sign_place_from_dict(None, None, None, None, Some(&it))
        } else {
            e.error("E715: Dictionary required");
            -1
        }));
    }
    Value::list(out)
}

/// `sign_undefine([{name}])`.
pub(in crate::editor) fn f_sign_undefine(e: &mut Editor, a: &[Value]) -> Value {
    if let (Some(Value::List(l)), 1) = (a.first(), a.len()) {
        let items = l.borrow().to_vec();
        let mut out = Vec::new();
        for it in items {
            let ok = e.str_chk(&it).is_some_and(|n| e.sign_undefine_by_name(&n));
            out.push(int(if ok { 0 } else { -1 }));
        }
        return Value::list(out);
    }
    match a.first() {
        None => {
            // `free_signs`: every definition goes.
            while let Some(n) = e.sign_defs.first().map(|d| d.name.clone()) {
                e.sign_undefine_by_name(&n);
            }
            int(0)
        }
        Some(v) => match e.str_chk(v) {
            Some(n) if e.sign_undefine_by_name(&n) => int(0),
            _ => int(-1),
        },
    }
}

/// `sign_unplace({group} [, {dict}])`.
pub(in crate::editor) fn f_sign_unplace(e: &mut Editor, a: &[Value]) -> Value {
    if !e.check_arg(matches!(a[0], Value::Str(_)), "E1174: String", 0) {
        return int(-1);
    }
    if let Some(d) = a.get(1)
        && !e.check_arg(matches!(d, Value::Dict(_)), "E1206: Dictionary", 1)
    {
        return int(-1);
    }
    int(e.sign_unplace_from_dict(Some(&a[0]), a.get(1)))
}

/// `sign_unplacelist({list})`.
pub(in crate::editor) fn f_sign_unplacelist(e: &mut Editor, a: &[Value]) -> Value {
    let Value::List(l) = &a[0] else {
        e.error("E714: List required");
        return Value::list(Vec::new());
    };
    let items = l.borrow().to_vec();
    let mut out = Vec::new();
    for it in items {
        out.push(int(if matches!(it, Value::Dict(_)) {
            e.sign_unplace_from_dict(None, Some(&it))
        } else {
            e.error("E715: Dictionary required");
            -1
        }));
    }
    Value::list(out)
}

/// `SIGN_SHOW_MAX`: most signs shown on a line.
const SHOW_MAX: usize = 9;

/// The signs of a line as `decor_redraw_signs` gives them: the text of the first ones (the highest priority first) and the first
/// group of each kind.
#[derive(Clone)]
pub(super) struct RowSigns {
    pub cells: Vec<([u32; 2], usize)>,
    pub line_hl: usize,
    pub cul_hl: usize,
    pub num_hl: usize,
}

impl Editor {
    /// `check_signcolumn` of the current window: `(w_minscwidth, w_maxscwidth)`; -1 is `SCL_NO`, -2 `SCL_NUM`.
    fn scl_range(&self) -> (i32, i32) {
        scl_limits(&self.win.opts)
    }

    /// `b_signcols.max`: the most signs with text on one line of the buffer.
    fn sign_max_per_row(&self) -> usize {
        let mut best = 0;
        let signs = &self.buf.signs;
        let mut i = 0;
        while i < signs.len() {
            let row = signs[i].row;
            let n = signs
                .iter()
                .skip(i)
                .take_while(|s| s.row == row)
                .filter(|s| s.f_text && s.text[0] != 0)
                .count();
            best = best.max(n);
            i += signs.iter().skip(i).take_while(|s| s.row == row).count();
        }
        best.min(SHOW_MAX)
    }

    /// `win_redraw_signcols`: the width of the sign column of the current window is worked out from the signs of the buffer when the
    /// window is drawn (`w_scwidth`); `getwininfo()` and the layout read the width of the last time.
    pub(super) fn win_redraw_signcols(&mut self) {
        let (min, max) = self.scl_range();
        let has_text = self.buf.signs.iter().any(|s| s.f_text);
        let width = if min == 0 && max == 1 {
            usize::from(has_text)
        } else {
            (max.max(0) as usize).min(self.sign_max_per_row())
        };
        self.win.scwidth = (min.max(0) as usize).max(width);
    }

    /// `check_signcolumn` with a window: the limits of the option and the width they leave to the one the window has.
    pub(super) fn check_signcolumn(&mut self) {
        self.win.scwidth = check_scl(&self.win.opts, self.win.scwidth);
    }

    /// `w_scwidth`: the number of signs the sign column of the current window shows side by side.
    pub(super) fn sign_width(&self) -> usize {
        self.win.scwidth
    }

    /// The cells the sign column takes (`SIGN_WIDTH` each).
    pub(super) fn sign_cells(&self) -> usize {
        self.sign_width() * 2
    }

    /// `'signcolumn'` is `number` and there is a sign with text: the number column is at least two cells wide (`number_width`).
    pub(super) fn sign_num_min(&self) -> bool {
        self.scl_range().0 == -2 && self.buf.signs.iter().any(|s| s.f_text)
    }

    /// `decor_redraw_signs` for a row (0-based).
    pub(super) fn row_signs(&self, row: usize) -> Option<RowSigns> {
        let mut hits = self
            .buf
            .signs
            .iter()
            .filter(|s| s.row == row && s.is_sign())
            .peekable();
        hits.peek()?;
        let mut signs: Vec<&Sign> = hits.collect();
        let num_text = signs.iter().filter(|s| s.text[0] != 0).count();
        let width = if self.scl_range().0 == -2 {
            1
        } else {
            self.sign_width()
        };
        let len = width.min(num_text);
        signs.sort_by(|a, b| item_cmp(a, b));
        let mut out = RowSigns {
            cells: Vec::new(),
            line_hl: 0,
            cul_hl: 0,
            num_hl: 0,
        };
        for s in signs {
            if out.cells.len() < len && s.text[0] != 0 {
                out.cells.push((s.text, s.text_hl));
            }
            if out.num_hl == 0 {
                out.num_hl = s.num_hl;
            }
            if out.line_hl == 0 {
                out.line_hl = s.line_hl;
            }
            if out.cul_hl == 0 {
                out.cul_hl = s.cul_hl;
            }
        }
        Some(out)
    }

    /// The style of a highlight group number in both color planes: the one the terminal shows, and the other.
    pub(super) fn group_hl_both(
        &self,
        id: usize,
    ) -> Option<(super::highlight::Style, super::highlight::Style)> {
        let env = self.buf.opts.env();
        Some((
            self.group_hl_in(id, env)?,
            self.group_hl_in(
                id,
                super::highlight::Env {
                    gui: !env.gui,
                    ..env
                },
            )?,
        ))
    }

    /// The style of the number of a line: `LineNr`, `CursorLineNr` on the cursor line, over which the `numhl` of a sign goes.
    pub(super) fn number_style(
        &self,
        on_cursor: bool,
        rs: Option<&RowSigns>,
    ) -> super::render::Style {
        use super::render::Style;
        let plain = if on_cursor {
            Style::CurrentNumber
        } else {
            Style::Number
        };
        let Some(id) = rs
            .filter(|r| r.num_hl != 0 && self.group_hl(r.num_hl).is_some())
            .map(|r| r.num_hl)
        else {
            return plain;
        };
        self.both_planes(|env| {
            let base = self
                .hl_groups
                .style(if on_cursor { "CursorLineNr" } else { "LineNr" }, env)
                .unwrap_or_default();
            base.combine(self.group_hl_in(id, env).unwrap_or_default())
        })
    }

    /// The style of a highlight group number, none for 0.
    fn group_hl(&self, id: usize) -> Option<super::highlight::Style> {
        self.group_hl_in(id, self.buf.opts.env())
    }

    fn group_hl_in(
        &self,
        id: usize,
        env: super::highlight::Env,
    ) -> Option<super::highlight::Style> {
        let name = self.hl_groups.group_name(id as i64)?;
        self.hl_groups.style(name, env)
    }

    /// A style that is the same group in both color planes (the one the terminal shows and the other one): Neovim tells cells apart
    /// by both, and `Style::Syntax` has only the first.
    pub(super) fn both_planes(
        &self,
        f: impl Fn(super::highlight::Env) -> super::highlight::Style,
    ) -> super::render::Style {
        let env = self.buf.opts.env();
        super::render::Style::Dual(
            f(env),
            f(super::highlight::Env {
                gui: !env.gui,
                ..env
            }),
        )
    }
    /// The same for the group of a tree-sitter capture (`Style::Code`).
    pub(super) fn code_planes(
        &self,
        f: impl Fn(super::highlight::Env) -> super::highlight::Style,
    ) -> super::render::Style {
        let env = self.buf.opts.env();
        super::render::Style::Code(
            f(env),
            f(super::highlight::Env {
                gui: !env.gui,
                ..env
            }),
        )
    }

    /// The sign column of a row: the signs of `rs` side by side, blanks where there is none, or all blanks for the rows after the first
    /// of a wrapped line (`draw_sign`). `SignColumn`, or `CursorLineSign` on the cursor line with 'cursorline'.
    pub(super) fn sign_col_spans(
        &self,
        rs: Option<&RowSigns>,
        first_row: bool,
        on_cursor: bool,
    ) -> Vec<super::render::Span> {
        use super::render::Span;
        let width = self.sign_width();
        let cul = on_cursor && self.win.opts.cul_number();
        let base = |env| {
            self.hl_groups
                .style(if cul { "CursorLineSign" } else { "SignColumn" }, env)
                .unwrap_or_default()
        };
        let mut out = Vec::new();
        for i in 0..width {
            match rs
                .filter(|_| first_row)
                .and_then(|r| r.cells.get(i).map(|c| (r, c)))
            {
                Some((r, &(text, hl))) => {
                    // `sign_cul_attr` on the cursor line, else the group of the text.
                    let id = if cul && r.cul_hl != 0 { r.cul_hl } else { hl };
                    let mut t = schar_str(text[0]);
                    if text[1] != 0 {
                        t.push_str(&schar_str(text[1]));
                    }
                    out.push(Span {
                        style: self.both_planes(|env| {
                            base(env).combine(self.group_hl_in(id, env).unwrap_or_default())
                        }),
                        text: t,
                    });
                }
                None => out.push(Span {
                    style: self.both_planes(base),
                    text: "  ".into(),
                }),
            }
        }
        out
    }

    /// 'signcolumn' `number` and a sign with text on the line: the number column holds the sign (`draw_sign` with `nrcol`).
    pub(super) fn sign_in_number(
        &self,
        rs: Option<&RowSigns>,
        num_w: usize,
        on_cursor: bool,
    ) -> Option<super::render::Span> {
        use super::render::Span;
        if self.scl_range().0 != -2 || num_w < 3 {
            return None;
        }
        let &(text, hl) = rs?.cells.first()?;
        let cul = on_cursor && self.win.opts.cul_number();
        let base = |env| {
            self.hl_groups
                .style(if cul { "CursorLineSign" } else { "SignColumn" }, env)
                .unwrap_or_default()
        };
        let r = rs?;
        let id = if cul && r.cul_hl != 0 { r.cul_hl } else { hl };
        let mut t = schar_str(text[0]);
        if text[1] != 0 {
            t.push_str(&schar_str(text[1]));
        }
        Some(Span {
            style: self.both_planes(|env| {
                base(env).combine(self.group_hl_in(id, env).unwrap_or_default())
            }),
            text: format!("{}{t} ", " ".repeat(num_w - 3)),
        })
    }
}

/// `check_signcolumn`: `(w_minscwidth, w_maxscwidth)` of the option of a window; -1 is `SCL_NO`, -2 `SCL_NUM`.
pub(super) fn scl_limits(o: &super::options::WinOpts) -> (i32, i32) {
    let v = o.fold.signcolumn.as_str();
    let digit = |i: usize| i32::from(v.as_bytes().get(i).map_or(0, |b| b.wrapping_sub(b'0')));
    if v.starts_with("no") {
        (-1, -1)
    } else if v.starts_with("nu") && (o.number || o.relativenumber) {
        (-2, -2)
    } else if v.starts_with("yes:") {
        (digit(4), digit(4))
    } else if v.starts_with('y') {
        (1, 1)
    } else if v.starts_with("auto:") && v.len() == 8 {
        (digit(5), digit(7))
    } else if v.starts_with("auto:") {
        (0, digit(5))
    } else {
        (0, 1)
    }
}

/// The width `check_signcolumn` leaves a window that had `scwidth`.
pub(super) fn check_scl(o: &super::options::WinOpts, scwidth: usize) -> usize {
    let (min, max) = scl_limits(o);
    let kept = if min <= 0 {
        0
    } else {
        (max as usize).min(scwidth)
    };
    (min.max(0) as usize).max(kept)
}
