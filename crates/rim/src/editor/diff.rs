//! Diff mode: a port of Neovim's `diff.c` (the diff blocks of a tab page, `:diffthis`, `:diffoff`, `:diffsplit`, `:diffupdate`,
//! `:diffget`, `:diffput`, `do`, `dp`, `]c`, `[c`, 'diffopt', the filler lines, the inline changes, `diff_filler()`, `diff_hlID()`)
//! and of `linematch.c`. The line diff itself is `xdiff.rs`.
//!
//! The blocks are a `Vec` in the order of `tp_first_diff`; an index stands for a `diff_T *`, the length for `NULL`. The diffs of the
//! current tab page are in a cell: `diff_check` brings them up to date from functions that only read (`win_get_fill`), and what
//! `ex_diffupdate` does to the windows then (`diff_redraw`, `DiffUpdated`) waits for `Editor::diff_flush`.

use std::borrow::Cow;
use std::cell::{Cell, RefCell};

use super::{Editor, graphemes, xdiff};

mod linematch;
#[cfg(test)]
mod tests;
mod update;

/// The default of 'diffopt'.
pub(super) const DEFAULT_DIFFOPT: &str =
    "internal,filler,closeoff,indent-heuristic,inline:char,linematch:40";

/// `DB_COUNT`: the buffers a tab page can diff.
pub(super) const DB_COUNT: usize = 8;

const DIFF_FILLER: u32 = 0x001;
const DIFF_IBLANK: u32 = 0x002;
const DIFF_ICASE: u32 = 0x004;
const DIFF_IWHITE: u32 = 0x008;
const DIFF_IWHITEALL: u32 = 0x010;
const DIFF_IWHITEEOL: u32 = 0x020;
const DIFF_HORIZONTAL: u32 = 0x040;
const DIFF_VERTICAL: u32 = 0x080;
const DIFF_HIDDEN_OFF: u32 = 0x100;
const DIFF_INTERNAL: u32 = 0x200;
const DIFF_CLOSE_OFF: u32 = 0x400;
const DIFF_FOLLOWWRAP: u32 = 0x800;
const DIFF_LINEMATCH: u32 = 0x1000;
const DIFF_INLINE_NONE: u32 = 0x2000;
const DIFF_INLINE_SIMPLE: u32 = 0x4000;
const DIFF_INLINE_CHAR: u32 = 0x8000;
const DIFF_INLINE_WORD: u32 = 0x10000;
const DIFF_ANCHOR: u32 = 0x20000;
const ALL_WHITE_DIFF: u32 = DIFF_IWHITE | DIFF_IWHITEALL | DIFF_IWHITEEOL;
const ALL_INLINE: u32 = DIFF_INLINE_NONE | DIFF_INLINE_SIMPLE | DIFF_INLINE_CHAR | DIFF_INLINE_WORD;
const ALL_INLINE_DIFF: u32 = DIFF_INLINE_CHAR | DIFF_INLINE_WORD;

/// `MAXCOL` and `INT_MAX`.
const MAXCOL: i64 = 0x7fff_ffff;
const INT_MAX: i64 = i32::MAX as i64;

/// `MAX_XDIFF_SIZE`: a text longer than this is not given to xdiff.
const MAX_XDIFF_SIZE: usize = 1024 * 1024 * 1023;
/// The anchors 'diffanchors' may have in a buffer.
const MAX_DIFF_ANCHORS: usize = 20;

/// `parse_diffanchors(check_only = true)`: whether `dia` is a list of addresses, read as `get_address` skips them (no mark is looked
/// up, no pattern searched) in the current window: `cur` is its cursor line and the line count of its buffer. The error is the
/// message given before the `E474` of the option, if any.
pub(super) fn check_diffanchors(
    dia: &str,
    cur: (i64, i64),
    magic: bool,
) -> Result<(), Option<String>> {
    let b = dia.as_bytes();
    let (mut p, mut i) = (0, 0);
    while i < MAX_DIFF_ANCHORS && p < b.len() {
        // don't allow empty values
        if b[p] == b',' {
            return Err(None);
        }
        p = skip_address(dia, p, cur, magic)?;
        if p < b.len() && b[p] != b',' {
            return Err(None);
        }
        if p < b.len() {
            p += 1;
        }
        i += 1;
    }
    if i == MAX_DIFF_ANCHORS && p < b.len() {
        return Err(Some(format!(
            "E1549: Cannot have more than {MAX_DIFF_ANCHORS} diff anchors"
        )));
    }
    Ok(())
}

/// `get_address(.., ADDR_LINES, skip = true, ..)` from byte `p` of `s`: where the address ends. `(cursor, last)`: the lines of `.` and
/// `$`.
fn skip_address(
    s: &str,
    mut p: usize,
    (cursor, last): (i64, i64),
    magic: bool,
) -> Result<usize, Option<String>> {
    let b = s.as_bytes();
    let white = |p: &mut usize| {
        while matches!(b.get(*p), Some(b' ' | b'\t')) {
            *p += 1;
        }
    };
    let digits = |p: &mut usize| {
        let st = *p;
        while b.get(*p).is_some_and(u8::is_ascii_digit) {
            *p += 1;
        }
        s[st..*p].parse::<i64>().unwrap_or(MAXLNUM)
    };
    let out_of_range = || Some("E1247: Line number out of range".to_string());
    white(&mut p);
    let mut lnum: Option<i64> = None;
    loop {
        match b.get(p) {
            Some(b'.') => {
                p += 1;
                lnum = Some(cursor);
            }
            Some(b'$') => {
                p += 1;
                lnum = Some(last);
            }
            Some(b'\'') => {
                p += 1;
                let Some(c) = s[p..].chars().next() else {
                    return Err(None);
                };
                p += c.len_utf8();
            }
            Some(&d @ (b'/' | b'?')) => {
                p += 1;
                p = super::script::cmdline::skip_regexp_magic(s, p, d, magic);
                if b.get(p) == Some(&d) {
                    p += 1;
                }
            }
            Some(b'\\') => {
                p += 1;
                if !matches!(b.get(p), Some(b'&' | b'?' | b'/')) {
                    return Err(Some("E10: \\ should be followed by /, ? or &".into()));
                }
                p += 1;
            }
            Some(c) if c.is_ascii_digit() => lnum = Some(digits(&mut p)),
            _ => {}
        }
        loop {
            white(&mut p);
            let c = b.get(p).copied();
            if !matches!(c, Some(b'-' | b'+')) && !c.is_some_and(|c| c.is_ascii_digit()) {
                break;
            }
            // "+1" is same as ".+1"
            let base = lnum.unwrap_or(cursor);
            let sign = if c.is_some_and(|c| c.is_ascii_digit()) {
                b'+'
            } else {
                p += 1;
                c.unwrap_or(b'+')
            };
            let n = if b.get(p).is_some_and(u8::is_ascii_digit) {
                let n = digits(&mut p);
                if n >= MAXLNUM {
                    return Err(out_of_range());
                }
                n
            } else {
                1
            };
            if sign != b'-' && base >= 0 && n >= MAXLNUM - base {
                return Err(out_of_range());
            }
            lnum = Some(if sign == b'-' { base - n } else { base + n });
        }
        if !matches!(b.get(p), Some(b'/' | b'?')) {
            break;
        }
    }
    Ok(p)
}

/// The ids `diff_hlID()` gives: the `hlf_T` of `HLF_ADD`, `HLF_CHD`, `HLF_TXD`, `HLF_TXA`, which are the ids of `DiffAdd`,
/// `DiffChange`, `DiffText` and `DiffTextAdd` (the groups are made in the order of `hlf_names`).
pub(super) const HLF_ADD: i64 = 30;
pub(super) const HLF_CHD: i64 = 31;
pub(super) const HLF_TXD: i64 = 33;
pub(super) const HLF_TXA: i64 = 34;

const E_INTERNAL: &str = "E960: Problem creating the internal diff";

/// What 'diffopt' says (`diff_flags`, `diff_algorithm`, `diff_context`, `diff_foldcolumn`, `linematch_lines`).
#[derive(Clone, Copy, PartialEq, Debug)]
pub(super) struct DiffOpts {
    flags: u32,
    algorithm: u64,
    pub context: i64,
    pub foldcolumn: i64,
    linematch_lines: i64,
}

impl Default for DiffOpts {
    fn default() -> Self {
        parse_diffopt(DEFAULT_DIFFOPT).expect("the default parses")
    }
}

/// `diffopt_changed` without its effects: the flags a value of 'diffopt' stands for (a repeated key: the last one), None when it
/// is refused (by the schema of 'diffopt', or both `horizontal` and `vertical`).
pub(super) fn parse_diffopt(v: &str) -> Option<DiffOpts> {
    use super::options::{opt_key, opt_key_num};
    super::options::diffopt_schema_ok(v).then_some(())?;
    let has = |k: &str| opt_key(v, k).is_some();
    let named = [
        ("filler", DIFF_FILLER),
        ("anchor", DIFF_ANCHOR),
        ("iblank", DIFF_IBLANK),
        ("icase", DIFF_ICASE),
        ("iwhiteall", DIFF_IWHITEALL),
        ("iwhiteeol", DIFF_IWHITEEOL),
        ("iwhite", DIFF_IWHITE),
        ("horizontal", DIFF_HORIZONTAL),
        ("vertical", DIFF_VERTICAL),
        ("closeoff", DIFF_CLOSE_OFF),
        ("hiddenoff", DIFF_HIDDEN_OFF),
        ("followwrap", DIFF_FOLLOWWRAP),
        ("internal", DIFF_INTERNAL),
    ];
    let mut flags = named
        .iter()
        .filter(|(k, _)| has(k))
        .fold(0, |f, (_, b)| f | b);
    if has("linematch") {
        // linematch needs filler
        flags |= DIFF_LINEMATCH | DIFF_FILLER;
    }
    if let Some(Some(i)) = opt_key(v, "inline") {
        flags = (flags & !ALL_INLINE)
            | match i {
                "simple" => DIFF_INLINE_SIMPLE,
                "char" => DIFF_INLINE_CHAR,
                "word" => DIFF_INLINE_WORD,
                _ => DIFF_INLINE_NONE,
            };
    }
    let mut algorithm = if has("indent-heuristic") {
        xdiff::INDENT_HEURISTIC
    } else {
        0
    };
    algorithm |= match opt_key(v, "algorithm").flatten() {
        Some("minimal") => xdiff::NEED_MINIMAL,
        Some("patience") => xdiff::PATIENCE_DIFF,
        Some("histogram") => xdiff::HISTOGRAM_DIFF,
        _ => 0, // "myers"
    };
    // Can't have both "horizontal" and "vertical".
    if flags & DIFF_HORIZONTAL != 0 && flags & DIFF_VERTICAL != 0 {
        return None;
    }
    let context = opt_key_num(v, "context").unwrap_or(6);
    Some(DiffOpts {
        flags,
        algorithm,
        context: if context == 0 { 1 } else { context },
        foldcolumn: opt_key_num(v, "foldcolumn").unwrap_or(2),
        linematch_lines: opt_key_num(v, "linematch").unwrap_or(0),
    })
}

/// `diffline_change_T`: a change of an inline diff, for each buffer the byte range and the line of the block it starts and ends in.
#[derive(Clone, Copy, Default, Debug)]
struct Change {
    start: [i64; DB_COUNT],
    end: [i64; DB_COUNT],
    start_off: [i64; DB_COUNT],
    end_off: [i64; DB_COUNT],
}

/// `diff_T`: a block of lines that differ, for each buffer its first line and its count.
#[derive(Clone, Debug)]
pub(super) struct Block {
    /// Who the block is (its address in Neovim), for the scan finger.
    id: u64,
    lnum: [i64; DB_COUNT],
    count: [i64; DB_COUNT],
    linematched: bool,
    /// The block `diffgetput` looks for after `mark_adjust` (`valid_diff`).
    tag: bool,
    /// `has_changes`, `df_changes`: the inline changes worked out for the block.
    has_changes: bool,
    changes: Vec<Change>,
}

impl Default for Block {
    /// `diff_alloc_new`: a new block; the list changed, the scan finger is invalidated.
    fn default() -> Self {
        FINGER.set(None);
        let id = NEXT_ID.get();
        NEXT_ID.set(id + 1);
        Self {
            id,
            lnum: [0; DB_COUNT],
            count: [0; DB_COUNT],
            linematched: false,
            tag: false,
            has_changes: false,
            changes: Vec::new(),
        }
    }
}

/// `diff_finger_dp`, `diff_finger_tp`, `diff_finger_idx`, `diff_finger_lnum`: where `diff_infold()` and
/// `diff_check_with_linestatus()` resume their scan (e7e29d9b6d), as Neovim keeps it, also when the list is not in order.
#[derive(Clone, Copy)]
struct Finger {
    tab: u64,
    idx: usize,
    lnum: i64,
    block: u64,
}

thread_local! {
    static FINGER: Cell<Option<Finger>> = const { Cell::new(None) };
    static NEXT_ID: Cell<u64> = const { Cell::new(1) };
}

/// `diff_scan_start`: the block to start a forward scan for line `lnum` of buffer index `idx`: the finger when it is still valid
/// and `lnum` did not move backwards, else the first block.
fn diff_scan_start(d: &DiffTab, idx: usize, lnum: i64) -> usize {
    match FINGER.get() {
        Some(f) if f.tab == d.id && f.idx == idx && lnum >= f.lnum => {
            d.blocks.iter().position(|b| b.id == f.block).unwrap_or(0)
        }
        _ => 0,
    }
}

/// `diff_scan_remember`: `le` (the last block the scan saw with `lnum[idx] <= lnum`), else the first block, is the next finger.
fn diff_scan_remember(d: &DiffTab, idx: usize, lnum: i64, le: Option<usize>) {
    let block = le
        .or((!d.blocks.is_empty()).then_some(0))
        .map(|i| d.blocks[i].id);
    FINGER.set(block.map(|block| Finger {
        tab: d.id,
        idx,
        lnum,
        block,
    }));
}

/// What a tab page knows of its diffs (`tp_diffbuf`, `tp_first_diff`, `tp_diff_invalid`, `tp_diff_update`).
pub(super) struct DiffTab {
    /// Who the tab page is, for the scan finger.
    id: u64,
    bufs: [Option<usize>; DB_COUNT],
    blocks: Vec<Block>,
    invalid: bool,
    update: bool,
}

impl DiffTab {
    /// What stands in for the diffs of a tab page while they are worked on (no diffs, nothing to update).
    fn placeholder() -> Self {
        Self {
            invalid: false,
            ..Self::default()
        }
    }
}

impl Default for DiffTab {
    /// `alloc_tabpage`: a new tab page has its diffs to make (`tp_diff_invalid`).
    fn default() -> Self {
        let id = NEXT_ID.get();
        NEXT_ID.set(id + 1);
        Self {
            id,
            bufs: [None; DB_COUNT],
            blocks: Vec::new(),
            invalid: true,
            update: false,
        }
    }
}

impl DiffTab {
    /// `diff_buf_idx`.
    fn idx(&self, buf: usize) -> usize {
        self.bufs
            .iter()
            .position(|&b| b == Some(buf))
            .unwrap_or(DB_COUNT)
    }
}

/// What `diff_win_options` keeps for `ex_diffoff` (`w_p_diff_saved` and the `w_p_*_save` of the window).
#[derive(Clone, Default, PartialEq, Debug)]
pub(super) struct DiffSave {
    saved: bool,
    scb: bool,
    crb: bool,
    wrap: bool,
    fdm: String,
    fen: bool,
    fdl: i64,
    fdc: String,
}

/// The globals and statics of `diff.c`.
#[derive(Default)]
pub(super) struct DiffGlobals {
    pub opts: DiffOpts,
    /// `diff_busy`, `diff_need_update`.
    busy: Cell<bool>,
    need_update: Cell<bool>,
    /// `need_diff_redraw`, `diff_need_scrollbind`.
    pub need_redraw: bool,
    pub need_scrollbind: bool,
    /// The change `fold_changed` follows adds or deletes lines: its `mark_adjust`, which rim runs after the folds follow, sets
    /// `need_diff_redraw` for a diff buffer.
    pub lines_follow: bool,
    /// `ex_diffupdate` ran from a function that only reads: `diff_redraw(true)` and `DiffUpdated` are owed, and the messages it gave.
    owed: Cell<bool>,
    msgs: RefCell<Vec<String>>,
    /// The statics of `f_diff_hlID`: `prev_lnum`, `changedtick`, `fnum`, `prev_diff_flags`, `change_start`, `change_end`, `hlID`.
    hl_cache: (i64, u64, usize, u32, i64, i64, i64),
    /// `diff_a_works`: whether `diff -a` works, None while it was not tried.
    a_works: Option<bool>,
}

/// `diffline_T` with its changes copied out of the block.
#[derive(Default)]
struct DiffLine {
    changes: Vec<Change>,
    /// The change came from the simple algorithm (`simple_diffline_change`).
    simple: bool,
    bufidx: usize,
    lineoff: i64,
}

fn iswhite(c: u8) -> bool {
    c == b' ' || c == b'\t'
}

/// `skipwhite` from byte `i`.
fn skipwhite(s: &[u8], mut i: usize) -> usize {
    while i < s.len() && iswhite(s[i]) {
        i += 1;
    }
    i
}

/// `utf_fold`.
pub(super) fn utf_fold(c: char) -> char {
    super::tag::fold(c)
}

/// `utfc_ptr2len` at byte `i` of `s`: the bytes of the char and its composing chars, 0 at the end.
fn utfc_len(s: &str, i: usize) -> usize {
    if i >= s.len() {
        0
    } else {
        graphemes::next(s, i) - i
    }
}

/// `utf_head_off`: how far byte `i` is past the start of its char (with the composing chars before it).
fn head_off(s: &str, i: usize) -> usize {
    if i >= s.len() {
        0
    } else {
        i - graphemes::locate(s, i).1
    }
}

/// The char at byte `i` (`utf_ptr2char`).
fn char_at(s: &str, i: usize) -> char {
    s[s.floor_char_boundary(i)..].chars().next().unwrap_or('\0')
}

/// `diff_equal_char`: the chars at `i1` and `i2` are equal, maybe but for the case; their length.
fn diff_equal_char(flags: u32, s1: &str, i1: usize, s2: &str, i2: usize) -> Option<usize> {
    let l = utfc_len(s1, i1);
    if l != utfc_len(s2, i2) {
        return None;
    }
    let (b1, b2) = (s1.as_bytes(), s2.as_bytes());
    if l > 1 {
        if b1[i1..i1 + l] != b2[i2..i2 + l]
            && (flags & DIFF_ICASE == 0 || utf_fold(char_at(s1, i1)) != utf_fold(char_at(s2, i2)))
        {
            return None;
        }
        Some(l)
    } else {
        let (c1, c2) = (
            b1.get(i1).copied().unwrap_or(0),
            b2.get(i2).copied().unwrap_or(0),
        );
        if c1 != c2 && (flags & DIFF_ICASE == 0 || !c1.eq_ignore_ascii_case(&c2)) {
            return None;
        }
        Some(1)
    }
}

/// `diff_cmp`: the lines differ for 'diffopt'.
fn diff_cmp(flags: u32, s1: &str, s2: &str) -> bool {
    let (b1, b2) = (s1.as_bytes(), s2.as_bytes());
    if flags & DIFF_IBLANK != 0 && (skipwhite(b1, 0) == b1.len() || skipwhite(b2, 0) == b2.len()) {
        return false;
    }
    if flags & (DIFF_ICASE | ALL_WHITE_DIFF) == 0 {
        return s1 != s2;
    }
    if flags & DIFF_ICASE != 0 && flags & ALL_WHITE_DIFF == 0 {
        return !s1.chars().map(utf_fold).eq(s2.chars().map(utf_fold));
    }
    let (mut p1, mut p2) = (0, 0);
    // Ignore white space changes and possibly ignore case.
    while p1 < b1.len() && p2 < b2.len() {
        if (flags & DIFF_IWHITE != 0 && iswhite(b1[p1]) && iswhite(b2[p2]))
            || (flags & DIFF_IWHITEALL != 0 && (iswhite(b1[p1]) || iswhite(b2[p2])))
        {
            p1 = skipwhite(b1, p1);
            p2 = skipwhite(b2, p2);
        } else {
            let Some(l) = diff_equal_char(flags, s1, p1, s2, p2) else {
                break;
            };
            p1 += l;
            p2 += l;
        }
    }
    // Ignore trailing white space.
    skipwhite(b1, p1) < b1.len() || skipwhite(b2, p2) < b2.len()
}

/// `diff_write_buffer` of the lines of `text`, folded for `icase`: each line ends in a line break.
fn write_lines<'a>(flags: u32, lines: impl Iterator<Item = Cow<'a, str>>) -> Vec<u8> {
    let mut out = Vec::new();
    for s in lines {
        if flags & DIFF_ICASE != 0 {
            // xdiff doesn't support ignoring case, fold-case the text.
            let mut i = 0;
            while i < s.len() {
                let c = char_at(&s, i);
                let c_len = c.len_utf8();
                let f = utf_fold(c);
                let orig_len = utfc_len(&s, i);
                if f.len_utf8() != c_len {
                    out.extend_from_slice(&s.as_bytes()[i..i + orig_len]);
                } else {
                    let mut buf = [0; 4];
                    out.extend_from_slice(f.encode_utf8(&mut buf).as_bytes());
                    // Copy remaining composing characters
                    out.extend_from_slice(&s.as_bytes()[i + c_len..i + orig_len]);
                }
                i += orig_len;
            }
        } else {
            out.extend_from_slice(s.as_bytes());
        }
        out.push(b'\n');
    }
    out
}

/// `xdl_diff` with the flags of 'diffopt' (`diff_file_internal`): the hunks with lines from 1 (`xdiff_out`).
fn diff_file_internal(opts: &DiffOpts, a: &[u8], b: &[u8]) -> Result<Vec<xdiff::Hunk>, ()> {
    let mut flags = opts.algorithm;
    for (f, x) in [
        (DIFF_IWHITE, xdiff::IGNORE_WHITESPACE_CHANGE),
        (DIFF_IWHITEALL, xdiff::IGNORE_WHITESPACE),
        (DIFF_IWHITEEOL, xdiff::IGNORE_WHITESPACE_AT_EOL),
        (DIFF_IBLANK, xdiff::IGNORE_BLANK_LINES),
    ] {
        if opts.flags & f != 0 {
            flags |= x;
        }
    }
    if a.len() > MAX_XDIFF_SIZE || b.len() > MAX_XDIFF_SIZE {
        return Err(());
    }
    let mut hunks = xdiff::diff(a, b, flags).map_err(|_| ())?;
    for h in &mut hunks {
        h.start_a += 1;
        h.start_b += 1;
    }
    Ok(hunks)
}

/// `diff_copy_entry`.
fn diff_copy_entry(
    blocks: &mut [Block],
    dprev: Option<usize>,
    dp: usize,
    idx_orig: usize,
    idx_new: usize,
) {
    let off = dprev.map_or(0, |p| {
        (blocks[p].lnum[idx_orig] + blocks[p].count[idx_orig])
            - (blocks[p].lnum[idx_new] + blocks[p].count[idx_new])
    });
    blocks[dp].lnum[idx_new] = blocks[dp].lnum[idx_orig] - off;
    blocks[dp].count[idx_new] = blocks[dp].count[idx_orig];
}

/// `diff_free(tp, dprev, dp)`: `dp` goes, and with it what is between `dprev` and it (the list skips from `dprev` to the block after
/// `dp`); the index of the block after it.
fn diff_free(blocks: &mut Vec<Block>, dprev: Option<usize>, dp: usize) -> usize {
    let from = dprev.map_or(0, |p| p + 1);
    blocks.drain(from..=dp);
    from
}

/// `process_hunk`.
#[allow(clippy::too_many_arguments)]
fn process_hunk(
    blocks: &mut Vec<Block>,
    bufs: &[Option<usize>; DB_COUNT],
    dp: &mut usize,
    dprev: &mut Option<usize>,
    idx_orig: usize,
    idx_new: usize,
    h: &xdiff::Hunk,
    notset: &mut bool,
) {
    let (lnum_orig, count_orig, lnum_new, count_new) = (
        h.start_a as i64,
        h.count_a as i64,
        h.start_b as i64,
        h.count_b as i64,
    );
    // Go over blocks before the change, for which orig and new are equal. Copy blocks from orig to new.
    while *dp < blocks.len() && lnum_orig > blocks[*dp].lnum[idx_orig] + blocks[*dp].count[idx_orig]
    {
        if *notset {
            diff_copy_entry(blocks, *dprev, *dp, idx_orig, idx_new);
        }
        *dprev = Some(*dp);
        *dp += 1;
        *notset = true;
    }
    let d = *dp;
    if d < blocks.len()
        && lnum_orig <= blocks[d].lnum[idx_orig] + blocks[d].count[idx_orig]
        && lnum_orig + count_orig >= blocks[d].lnum[idx_orig]
    {
        // New block overlaps with existing block(s). First find last block that overlaps.
        let mut dpl = d;
        while dpl + 1 < blocks.len() {
            if lnum_orig + count_orig < blocks[dpl + 1].lnum[idx_orig] {
                break;
            }
            dpl += 1;
        }
        // If the newly found block starts before the old one, set the start back a number of lines.
        let mut off = blocks[d].lnum[idx_orig] - lnum_orig;
        if off > 0 {
            for i in idx_orig..idx_new {
                if bufs[i].is_some() {
                    blocks[d].lnum[i] -= off;
                    blocks[d].count[i] += off;
                }
            }
            blocks[d].lnum[idx_new] = lnum_new;
            blocks[d].count[idx_new] = count_new;
        } else if *notset {
            // new block inside existing one, adjust new block
            blocks[d].lnum[idx_new] = lnum_new + off;
            blocks[d].count[idx_new] = count_new - off;
        } else {
            // second overlap of new block with existing block
            let orig_size_in_dp =
                count_orig.min(blocks[d].lnum[idx_orig] + blocks[d].count[idx_orig] - lnum_orig);
            let size_diff = count_new - orig_size_in_dp;
            blocks[d].count[idx_new] += size_diff;
            // grow existing block to include the overlap completely
            off = lnum_new + count_new - (blocks[d].lnum[idx_new] + blocks[d].count[idx_new]);
            if off > 0 {
                blocks[d].count[idx_new] += off;
            }
        }
        // Adjust the size of the block to include all the lines to the end of the existing block or the new diff, whatever ends last.
        off = (lnum_orig + count_orig) - (blocks[dpl].lnum[idx_orig] + blocks[dpl].count[idx_orig]);
        if off < 0 {
            // new change ends in existing block, adjust the end. We only need to do this once per block or we will over-adjust.
            if *notset || d != dpl {
                blocks[d].count[idx_new] += -off;
            }
            off = 0;
        }
        for i in idx_orig..idx_new {
            if bufs[i].is_some() {
                blocks[d].count[i] =
                    blocks[dpl].lnum[i] + blocks[dpl].count[i] - blocks[d].lnum[i] + off;
            }
        }
        // Delete the diff blocks that have been merged into one.
        blocks.drain(d + 1..=dpl);
    } else {
        // Allocate a new diffblock.
        blocks.insert(d, Block::default());
        let b = &mut blocks[d];
        (
            b.lnum[idx_orig],
            b.count[idx_orig],
            b.lnum[idx_new],
            b.count[idx_new],
        ) = (lnum_orig, count_orig, lnum_new, count_new);
        // Set values for other buffers, these must be equal to the original buffer, otherwise there would have been a change already.
        for (i, _) in bufs
            .iter()
            .enumerate()
            .take(idx_new)
            .skip(idx_orig + 1)
            .filter(|(_, b)| b.is_some())
        {
            diff_copy_entry(blocks, *dprev, d, idx_orig, i);
        }
    }
    *notset = false;
}

/// `diff_read` of the hunks of the internal diff.
fn diff_read(
    blocks: &mut Vec<Block>,
    bufs: &[Option<usize>; DB_COUNT],
    idx_orig: usize,
    idx_new: usize,
    hunks: &[xdiff::Hunk],
) {
    let (mut dp, mut dprev, mut notset) = (0, None, true);
    for h in hunks {
        process_hunk(
            blocks,
            bufs,
            &mut dp,
            &mut dprev,
            idx_orig,
            idx_new,
            h,
            &mut notset,
        );
    }
    // for remaining diff blocks orig and new are equal
    while dp < blocks.len() {
        if notset {
            diff_copy_entry(blocks, dprev, dp, idx_orig, idx_new);
        }
        dprev = Some(dp);
        dp += 1;
        notset = true;
    }
}

/// `get_max_diff_length`.
fn max_len(bufs: &[Option<usize>; DB_COUNT], b: &Block) -> i64 {
    (0..DB_COUNT)
        .filter(|&k| bufs[k].is_some())
        .map(|k| b.count[k])
        .fold(0, i64::max)
}

/// `linemap_entry_T`.
#[derive(Clone, Copy)]
struct LineMap {
    byte_start: i64,
    num_bytes: i64,
    lineoff: i64,
}

impl Editor {
    /// `ml_get_buf(buf, lnum)` ("" past the end).
    fn dline(&self, buf: Option<usize>, lnum: i64) -> Cow<'_, str> {
        match buf.and_then(|b| self.buffer(b)) {
            Some(b) if lnum >= 1 && (lnum as usize) <= b.doc.text().line_count() => {
                b.doc.text().line(lnum as usize - 1)
            }
            _ => Cow::Borrowed(""),
        }
    }

    /// `buf->b_ml.ml_line_count`.
    fn dcount(&self, buf: Option<usize>) -> i64 {
        buf.and_then(|b| self.buffer(b))
            .map_or(0, |b| b.doc.text().line_count() as i64)
    }

    /// `diff_write_buffer(buf, start, end)` (`end` -1: the last line).
    fn diff_write_buffer(&self, buf: usize, start: i64, end: i64) -> Vec<u8> {
        let Some(b) = self.buffer(buf) else {
            return Vec::new();
        };
        let text = b.doc.text();
        let end = if end < 0 {
            text.line_count() as i64
        } else {
            end
        };
        if b.ml_empty() || end < start {
            return Vec::new();
        }
        write_lines(
            self.diffg.opts.flags,
            (start..=end).map(|l| text.line(l as usize - 1)),
        )
    }

    /// `diff_internal`: the internal diff is used.
    pub(super) fn diff_internal(&self) -> bool {
        self.diffg.opts.flags & DIFF_INTERNAL != 0 && self.buf.opts.diffexpr.is_empty()
    }

    /// `diff_check_sanity`: the block has no line past the end of its buffer.
    fn diff_check_sanity(&self, d: &DiffTab, b: &Block) -> bool {
        (0..DB_COUNT)
            .all(|i| d.bufs[i].is_none() || b.lnum[i] + b.count[i] - 1 <= self.dcount(d.bufs[i]))
    }

    /// `diff_equal_entry`.
    fn diff_equal_entry(&self, d: &DiffTab, b: &Block, idx1: usize, idx2: usize) -> bool {
        if b.count[idx1] != b.count[idx2] || !self.diff_check_sanity(d, b) {
            return false;
        }
        let flags = self.diffg.opts.flags;
        (0..b.count[idx1]).all(|i| {
            !diff_cmp(
                flags,
                &self.dline(d.bufs[idx1], b.lnum[idx1] + i),
                &self.dline(d.bufs[idx2], b.lnum[idx2] + i),
            )
        })
    }

    /// `diff_check_unchanged`: the lines at the start and the end of block `dp` that are equal leave it.
    fn diff_check_unchanged(&self, d: &mut DiffTab, dp: usize) {
        // Find the first buffers, use it as the original, compare the other buffer lines against this one.
        let Some(i_org) = (0..DB_COUNT).find(|&i| d.bufs[i].is_some()) else {
            return;
        };
        if !self.diff_check_sanity(d, &d.blocks[dp]) {
            return;
        }
        let flags = self.diffg.opts.flags;
        let (mut off_org, mut off_new) = (0, 0);
        for backward in [false, true] {
            // Repeat until a line is found which is different or the number of lines has become zero.
            while d.blocks[dp].count[i_org] > 0 {
                let b = &d.blocks[dp];
                if backward {
                    off_org = b.count[i_org] - 1;
                }
                let line_org = self.dline(d.bufs[i_org], b.lnum[i_org] + off_org);
                let mut i_new = i_org + 1;
                while i_new < DB_COUNT {
                    if d.bufs[i_new].is_none() {
                        i_new += 1;
                        continue;
                    }
                    if backward {
                        off_new = b.count[i_new] - 1;
                    }
                    // if other buffer doesn't have this line, it was inserted
                    if off_new < 0 || off_new >= b.count[i_new] {
                        break;
                    }
                    if diff_cmp(
                        flags,
                        &line_org,
                        &self.dline(d.bufs[i_new], b.lnum[i_new] + off_new),
                    ) {
                        break;
                    }
                    i_new += 1;
                }
                // Stop when a line isn't equal in all diff buffers.
                if i_new != DB_COUNT {
                    break;
                }
                // Line matched in all buffers, remove it from the diff.
                for i in i_org..DB_COUNT {
                    if d.bufs[i].is_some() {
                        if !backward {
                            d.blocks[dp].lnum[i] += 1;
                        }
                        d.blocks[dp].count[i] -= 1;
                    }
                }
            }
        }
    }

    /// `diff_mark_adjust_tp` for the diffs `d` in which the buffer is `idx`; `line2` is `MAXLNUM` for an insert.
    fn diff_mark_adjust_tp(
        &self,
        d: &mut DiffTab,
        idx: usize,
        line1: i64,
        line2: i64,
        amount: i64,
        amount_after: i64,
    ) {
        // May shift the lines of the blocks: the finger is invalidated.
        FINGER.set(None);
        let busy = self.diffg.busy.get();
        if self.diff_internal() {
            // Will update diffs before redrawing. Set _invalid to update the diffs themselves, set _update to also update folds
            // properly just before redrawing. Do update marks here, it is needed for :%diffput.
            d.invalid = true;
            d.update = true;
        }
        let (inserted, mut deleted) = if line2 == MAXLNUM {
            // mark_adjust(99, MAXLNUM, 9, 0): insert lines
            (amount, 0)
        } else if amount_after > 0 {
            // mark_adjust(99, 98, MAXLNUM, 9): a change that inserts lines
            (amount_after, 0)
        } else {
            // mark_adjust(98, 99, MAXLNUM, -2): delete lines
            (0, -amount_after)
        };
        let (mut dprev, mut dp): (Option<usize>, usize) = (None, 0);
        let mut lnum_deleted = line1; // lnum of remaining deletion
        loop {
            // If the change is after the previous diff block and before the next diff block, thus not touching an existing change,
            // create a new diff block. Don't do this when ex_diffgetput() is busy.
            let end = dp >= d.blocks.len();
            if (end
                || d.blocks[dp].lnum[idx] - 1 > line2
                || (line2 == MAXLNUM && d.blocks[dp].lnum[idx] > line1))
                && dprev.is_none_or(|p| d.blocks[p].lnum[idx] + d.blocks[p].count[idx] < line1)
                && !busy
            {
                d.blocks.insert(dp, Block::default());
                let mut nb = Block::default();
                nb.lnum[idx] = line1;
                nb.count[idx] = inserted;
                for i in 0..DB_COUNT {
                    if d.bufs[i].is_some() && i != idx {
                        nb.lnum[i] = match dprev {
                            None => line1,
                            Some(p) => {
                                line1 + (d.blocks[p].lnum[i] + d.blocks[p].count[i])
                                    - (d.blocks[p].lnum[idx] + d.blocks[p].count[idx])
                            }
                        };
                        nb.count[i] = deleted;
                    }
                }
                d.blocks[dp] = nb;
                // `dp` is still the block it was; `dprev` too, so a merge below unlinks the new one as `diff_free` does.
                dp += 1;
            }
            // if at end of the list, quit
            if dp >= d.blocks.len() {
                break;
            }
            // compute last line of this change
            let last = d.blocks[dp].lnum[idx] + d.blocks[dp].count[idx] - 1;
            // 1. change completely above line1: nothing to do
            if last >= line1 - 1 {
                if busy {
                    // Currently in the middle of updating diff blocks. All we want is to adjust the line numbers and nothing else.
                    if d.blocks[dp].lnum[idx] > line2 {
                        d.blocks[dp].lnum[idx] += amount_after;
                    }
                    dprev = Some(dp);
                    dp += 1;
                    continue;
                }
                // 6. change below line2: only adjust for amount_after; also when "deleted" became zero when deleted all lines between
                // two diffs.
                if d.blocks[dp].lnum[idx] - i64::from(deleted + inserted != 0) > line2 {
                    if amount_after == 0 {
                        // nothing left to change
                        break;
                    }
                    d.blocks[dp].lnum[idx] += amount_after;
                } else {
                    let mut check_unchanged = false;
                    // 2. 3. 4. 5.: inserted/deleted lines touching this diff.
                    if deleted > 0 {
                        let n;
                        let mut off = 0;
                        let next = d.blocks.get(dp + 1).map(|b| b.lnum[idx]);
                        let b = &mut d.blocks[dp];
                        if b.lnum[idx] >= line1 {
                            if last <= line2 {
                                // 4. delete all lines of diff
                                if let Some(nl) = next.filter(|&nl| nl - 1 <= line2) {
                                    // delete continues in next diff, only do lines until that one
                                    let mut m = nl - lnum_deleted;
                                    deleted -= m;
                                    m -= b.count[idx];
                                    lnum_deleted = nl;
                                    n = m;
                                } else {
                                    n = deleted - b.count[idx];
                                }
                                b.count[idx] = 0;
                            } else {
                                // 5. delete lines at or just before top of diff
                                off = b.lnum[idx] - lnum_deleted;
                                n = off;
                                b.count[idx] -= line2 - b.lnum[idx] + 1;
                                check_unchanged = true;
                            }
                            b.lnum[idx] = line1;
                        } else if last < line2 {
                            // 2. delete at end of diff
                            b.count[idx] -= last - lnum_deleted + 1;
                            if let Some(nl) = next.filter(|&nl| nl - 1 <= line2) {
                                // delete continues in next diff, only do lines until that one
                                n = nl - 1 - last;
                                deleted -= nl - lnum_deleted;
                                lnum_deleted = nl;
                            } else {
                                n = line2 - last;
                            }
                            check_unchanged = true;
                        } else {
                            // 3. delete lines inside the diff
                            n = 0;
                            b.count[idx] -= deleted;
                        }
                        for i in 0..DB_COUNT {
                            if d.bufs[i].is_some() && i != idx {
                                let b = &mut d.blocks[dp];
                                if b.lnum[i] > off {
                                    b.lnum[i] -= off;
                                } else {
                                    b.lnum[i] = 1;
                                }
                                b.count[i] += n;
                            }
                        }
                    } else {
                        let b = &mut d.blocks[dp];
                        if b.lnum[idx] <= line1 {
                            // inserted lines somewhere in this diff
                            b.count[idx] += inserted;
                            check_unchanged = true;
                        } else {
                            // inserted lines somewhere above this diff
                            b.lnum[idx] += inserted;
                        }
                    }
                    if check_unchanged {
                        // Check if inserted lines are equal, may reduce the size of the diff.
                        self.diff_check_unchanged(d, dp);
                    }
                }
            }
            // check if this block touches the previous one, may merge them.
            if let Some(p) = dprev
                && !d.blocks[dp].linematched
                && !busy
                && d.blocks[p].lnum[idx] + d.blocks[p].count[idx] == d.blocks[dp].lnum[idx]
            {
                for i in 0..DB_COUNT {
                    if d.bufs[i].is_some() {
                        d.blocks[p].count[i] += d.blocks[dp].count[i];
                    }
                }
                dp = diff_free(&mut d.blocks, dprev, dp);
            } else {
                dprev = Some(dp);
                dp += 1;
            }
        }
        // All counts are zero, remove this entry.
        let bufs = d.bufs;
        d.blocks
            .retain(|b| (0..DB_COUNT).any(|i| bufs[i].is_some() && b.count[i] != 0));
    }

    /// `diff_mark_adjust(buf, line1, line2, amount, amount_after)` for the current buffer, from `mark_adjust` (`line2` `MAXLNUM`: an
    /// insert).
    pub(super) fn diff_mark_adjust(
        &mut self,
        line1: i64,
        line2: i64,
        amount: i64,
        amount_after: i64,
    ) {
        let id = self.buf.id;
        let cur = self.diff.get_mut().idx(id);
        if cur != DB_COUNT {
            let mut d = std::mem::replace(self.diff.get_mut(), DiffTab::placeholder());
            self.diff_mark_adjust_tp(&mut d, cur, line1, line2, amount, amount_after);
            *self.diff.get_mut() = d;
            // Don't redraw right away, this updates the diffs, which can be slow.
            self.diffg.need_redraw = true;
            // Need to recompute the scroll binding, may remove or add filler lines (e.g., when adding lines above w_topline). But
            // it's slow when making many changes, postpone until redrawing.
            self.diffg.need_scrollbind = true;
        }
        for t in 0..self.tabs.len() {
            if t == self.cur_tab {
                continue;
            }
            let idx = self.tabs[t].diff.idx(id);
            if idx != DB_COUNT {
                let mut d = std::mem::replace(&mut self.tabs[t].diff, DiffTab::placeholder());
                self.diff_mark_adjust_tp(&mut d, idx, line1, line2, amount, amount_after);
                self.tabs[t].diff = d;
            }
        }
    }

    /// `changed_common` of a change at line `lnum` (from 1) of the current buffer: the diff is updated before the next redraw, and
    /// the inline changes of the block are worked out again (`diff_update_line`).
    pub(super) fn diff_changed(&mut self, lnum: i64) {
        let id = self.buf.id;
        let shown = self.win_list().into_iter().any(|w| {
            self.window_by_id(w)
                .is_some_and(|x| x.buf == id && x.opts.diff)
        });
        if !shown || !self.diff_internal() {
            return;
        }
        let flags = self.diffg.opts.flags;
        let d = self.diff.get_mut();
        d.update = true;
        // We only care if we are doing inline-diff where we cache the diff results
        let idx = d.idx(id);
        if flags & ALL_INLINE_DIFF == 0 || idx == DB_COUNT {
            return;
        }
        if let Some(b) = d
            .blocks
            .iter_mut()
            .find(|b| lnum <= b.lnum[idx] + b.count[idx])
        {
            b.has_changes = false;
            b.changes.clear();
        }
    }

    /// The diffs are made again when they are out of date (`if (curtab->tp_diff_invalid) ex_diffupdate(NULL)`) from a function that
    /// only reads: what it does to the windows waits for `diff_flush`.
    fn diff_valid(&self) {
        let (invalid, bufs) = {
            let d = self.diff.borrow();
            (d.invalid, d.bufs)
        };
        // (What needs more than the buffers waits for the next command: `diff_sync`.)
        if invalid && !self.diff_update_needs_mut(&bufs) && self.diff_update_blocks() {
            self.diffg.owed.set(true);
        }
    }

    /// `if (curtab->tp_diff_invalid) ex_diffupdate(NULL)` of a function that reads the diffs, where the editor may change: what
    /// `diff_valid` leaves for a command (`diff_update_needs_mut`) is done at once, as Neovim does.
    pub(super) fn diff_valid_mut(&mut self) {
        let d = self.diff.get_mut();
        let (invalid, bufs) = (d.invalid, d.bufs);
        if invalid && self.diff_update_needs_mut(&bufs) {
            self.ex_diffupdate(false);
        }
    }

    /// `need_diff_redraw` as `foldUpdate` sees it after a change to the current buffer: `diff_mark_adjust` sets it for a diff buffer
    /// when the change adds or deletes lines (rim's folds follow the change before the marks do: `lines_follow`).
    pub(super) fn diff_redraw_pending(&self) -> bool {
        self.diffg.need_redraw
            || (self.diffg.lines_follow && self.diff.borrow().idx(self.buf.id) != DB_COUNT)
    }

    /// `if (curtab->tp_diff_invalid) ex_diffupdate(NULL)` where a command first asks for the diffs: they are made again with what that
    /// does to the windows, then and there.
    pub(super) fn diff_sync(&mut self) {
        if self.diff.get_mut().invalid {
            self.ex_diffupdate(false);
        }
        self.diff_flush();
    }

    /// What a `diff_valid` owes: `diff_redraw(true)` and `DiffUpdated`, and its messages.
    pub(super) fn diff_flush(&mut self) {
        let msgs = std::mem::take(&mut *self.diffg.msgs.borrow_mut());
        for m in msgs {
            self.error(m);
        }
        if self.diffg.owed.take() {
            self.diff_redraw(true);
            self.apply_autocmds(
                super::script::auevents::EVENT_DIFFUPDATED,
                None,
                None,
                false,
                Some(self.buf.id),
            );
        }
    }

    /// The start of `ex_diffupdate`: the blocks are deleted; the diff buffers and the one that is the original text, or whether a
    /// redraw is owed when there is nothing to compare.
    fn diff_update_start(&self) -> Result<([Option<usize>; DB_COUNT], usize), bool> {
        if self.diffg.busy.get() {
            self.diffg.need_update.set(true);
            return Err(false);
        }
        let bufs = {
            let mut d = self.diff.borrow_mut();
            let had = !d.blocks.is_empty();
            // Delete all diffblocks.
            d.blocks.clear();
            d.invalid = false;
            if had {
                self.diffg.owed.set(true);
            }
            d.bufs
        };
        // Use the first buffer as the original text.
        let Some(idx_orig) = (0..DB_COUNT).find(|&i| bufs[i].is_some()) else {
            return Err(self.diffg.owed.get());
        };
        // Only need to do something when there is another buffer.
        if !(idx_orig + 1..DB_COUNT).any(|i| bufs[i].is_some()) {
            return Err(self.diffg.owed.get());
        }
        Ok((bufs, idx_orig))
    }

    /// The first half of `ex_diffupdate` with the internal diff and no anchors, which only reads the buffers: the blocks are made
    /// again; whether there were or are diffs (a redraw is needed).
    fn diff_update_blocks(&self) -> bool {
        let (bufs, idx_orig) = match self.diff_update_start() {
            Ok(v) => v,
            Err(owed) => return owed,
        };
        let mut blocks = Vec::new();
        let opts = self.diffg.opts;
        let orig = self.diff_write_buffer(bufs[idx_orig].expect("found"), 1, -1);
        for idx_new in idx_orig + 1..DB_COUNT {
            let Some(b) = bufs[idx_new] else { continue };
            // skip buffer that isn't loaded
            if self.buffer(b).is_none_or(|b| b.unloaded) {
                continue;
            }
            let new = self.diff_write_buffer(b, 1, -1);
            match diff_file_internal(&opts, &orig, &new) {
                Ok(hunks) => diff_read(&mut blocks, &bufs, idx_orig, idx_new, &hunks),
                Err(()) => self.diffg.msgs.borrow_mut().push(E_INTERNAL.into()),
            }
        }
        let now = !blocks.is_empty();
        self.diff.borrow_mut().blocks = blocks;
        self.diffg.owed.get() || now
    }

    /// `ex_diffupdate(eap)`; `force` is `:diffupdate!`.
    pub(super) fn ex_diffupdate(&mut self, force: bool) {
        if self.diffg.busy.get() {
            self.diffg.need_update.set(true);
            return;
        }
        self.diffg.owed.set(false);
        let bufs = self.diff.get_mut().bufs;
        let redraw = if force || self.diff_update_needs_mut(&bufs) {
            match self.diff_update_start() {
                Ok((bufs, idx_orig)) => {
                    let blocks = self.diff_try_update(bufs, idx_orig, force);
                    let now = !blocks.is_empty();
                    self.diff.get_mut().blocks = blocks;
                    self.diffg.owed.get() || now
                }
                Err(owed) => owed,
            }
        } else {
            self.diff_update_blocks()
        };
        // force updating cursor position on screen
        self.clear_valid(
            super::topline::VALID_WROW
                | super::topline::VALID_WCOL
                | super::topline::VALID_VIRTCOL
                | super::topline::VALID_CROW,
        );
        // A redraw is needed if there were diffs and they were cleared, or there are diffs now, which means they got updated.
        self.diffg.owed.set(redraw);
        self.diff_flush();
    }

    /// `diff_redraw(dofold)`: the diff windows of the tab page are redrawn; their filler lines at the top are checked.
    pub(super) fn diff_redraw(&mut self, dofold: bool) {
        self.diffg.need_redraw = false;
        // (`diff_check_fill` of the windows below makes the diffs again when they are out of date.)
        self.diff_valid_mut();
        let cur = self.win.id;
        let (mut wp_other, mut used_max_fill_other, mut used_max_fill_curwin) =
            (None, false, false);
        for w in self.win_list() {
            // when closing windows or wiping buffers skip invalid window
            let Some(win) = self.window_by_id(w) else {
                continue;
            };
            if !win.opts.diff || self.buffer(win.buf).is_none() {
                continue;
            }
            if w != cur {
                wp_other = Some(w);
            }
            let other_seen = wp_other.is_some();
            self.with_window(w, |e| {
                if dofold && e.win.opts.fold.is_diff() {
                    e.fold_update_all();
                }
                // `foldUpdateAll` leaves the folds to the next `hasFolding`: the `diff_check_fill` below asks for them (`checkupdate`)
                // only when there are diffs for the buffer; in Insert mode `foldUpdate` does nothing and the request is dropped.
                if e.diffg.opts.flags & DIFF_FILLER != 0
                    && e.diff_check_idx(e.win.top as i64 + 1).is_some()
                {
                    e.fold_checkupdate();
                }
                // A change may have made filler lines invalid, need to take care of that for other windows.
                let n = e.diff_check_fill(e.win.top as i64 + 1);
                if (w != cur && e.win.topfill > 0) || n > 0 {
                    if e.win.topfill > n {
                        e.win.topfill = n.max(0);
                    } else if n > 0 && n > e.win.topfill {
                        e.win.topfill = n;
                        if w == cur {
                            used_max_fill_curwin = true;
                        } else if other_seen {
                            used_max_fill_other = true;
                        }
                    }
                    e.check_topfill(false);
                }
            });
        }
        if let Some(o) = wp_other
            && self.win.opts.scrollbind
        {
            if used_max_fill_curwin {
                // The current window was set to use the maximum number of filler lines, may need to reduce them.
                self.diff_set_topline(o, cur);
            } else if used_max_fill_other {
                // The other window was set to use the maximum number of filler lines, may need to reduce them.
                self.diff_set_topline(cur, o);
            }
        }
    }

    /// `diff_buf_idx(buf, curtab)`.
    fn diff_idx(&self, buf: usize) -> usize {
        self.diff.borrow().idx(buf)
    }

    /// `diff_buf_add`: the buffer joins the diffs of the tab page.
    pub(super) fn diff_buf_add(&mut self, buf: usize) {
        let d = self.diff.get_mut();
        if d.idx(buf) != DB_COUNT {
            // It's already there.
            return;
        }
        if let Some(i) = d.bufs.iter().position(Option::is_none) {
            d.bufs[i] = Some(buf);
            d.invalid = true;
            self.diff_redraw(true);
            return;
        }
        self.error(format!("E96: Cannot diff more than {DB_COUNT} buffers"));
    }

    /// `diff_buf_clear`.
    fn diff_buf_clear(&mut self) {
        for i in 0..DB_COUNT {
            let d = self.diff.get_mut();
            if d.bufs[i].is_some() {
                d.bufs[i] = None;
                d.invalid = true;
                self.diff_redraw(true);
            }
        }
    }

    /// `diff_buf_adjust(win)`: the buffer of the window joins the diffs or, when no window shows it with 'diff' set, leaves them.
    pub(super) fn diff_buf_adjust(&mut self, win: usize) {
        let Some(w) = self.window_by_id(win) else {
            return;
        };
        let (buf, diff) = (w.buf, w.opts.diff);
        if diff {
            self.diff_buf_add(buf);
            return;
        }
        // When there is no window showing a diff for this buffer, remove it from the diffs.
        let found_win = self.win_list().into_iter().any(|w| {
            self.window_by_id(w)
                .is_some_and(|x| x.buf == buf && x.opts.diff)
        });
        if !found_win {
            let d = self.diff.get_mut();
            let i = d.idx(buf);
            if i != DB_COUNT {
                d.bufs[i] = None;
                d.invalid = true;
                self.diff_redraw(true);
            }
        }
    }

    /// `diff_buf_delete`: a buffer deleted or unloaded leaves the diffs of every tab page.
    pub(super) fn diff_buf_delete(&mut self, buf: usize) {
        let d = self.diff.get_mut();
        let i = d.idx(buf);
        if i != DB_COUNT {
            d.bufs[i] = None;
            d.invalid = true;
            // don't redraw right away, more might change or buffer state is invalid right now
            self.diffg.need_redraw = true;
        }
        for (t, tab) in self.tabs.iter_mut().enumerate() {
            let i = tab.diff.idx(buf);
            if t != self.cur_tab && i != DB_COUNT {
                tab.diff.bufs[i] = None;
                tab.diff.invalid = true;
            }
        }
    }

    /// `diff_invalidate`: the diffs with the buffer are made again when they are needed.
    pub(super) fn diff_invalidate(&mut self, buf: usize) {
        for (t, tab) in self.tabs.iter_mut().enumerate() {
            if t != self.cur_tab && tab.diff.idx(buf) != DB_COUNT {
                tab.diff.invalid = true;
            }
        }
        let d = self.diff.get_mut();
        if d.idx(buf) != DB_COUNT {
            d.invalid = true;
            self.diff_redraw(true);
        }
    }

    /// `diff_mode_buf`: the buffer is in diff mode in some tab page.
    pub(super) fn diff_mode_buf(&self, buf: usize) -> bool {
        self.diff_idx(buf) != DB_COUNT
            || self
                .tabs
                .iter()
                .enumerate()
                .any(|(t, tab)| t != self.cur_tab && tab.diff.idx(buf) != DB_COUNT)
    }

    /// `diff_clear(curtab)` when the tab page has no diff window left.
    fn diff_clear(&mut self) {
        self.diff.get_mut().blocks.clear();
    }

    /// `diff_clear(tp)` of a tab page that is closed: its blocks go.
    pub(super) fn diff_need_update(&self) -> bool {
        let d = self.diff.borrow();
        d.update || d.invalid
    }

    /// The end of a Normal mode command (`normal_check`): the diffs postponed by changes are updated, and the scroll binding of diff
    /// mode is checked.
    pub(super) fn diff_normal_check(&mut self) {
        // Updating diffs from changed() does not always work properly, esp. updating folds. Do an update just before redrawing if
        // needed.
        if self.diff_need_update() {
            self.ex_diffupdate(false);
            self.diff.get_mut().update = false;
        }
        // Scroll-binding for diff mode may have been postponed until here. Avoids doing it for every change.
        if std::mem::take(&mut self.diffg.need_scrollbind) {
            self.check_scrollbind(0, 0);
        }
    }

    /// `diff_check_with_linestatus(curwin, lnum, &linestatus)`: the filler lines above line `lnum` of the current window and the status
    /// of the line: 0 nothing, -1 changed, -2 added or deleted.
    pub(super) fn diff_check_ls(&self, lnum: i64) -> (i64, i32) {
        let Some(idx) = self.diff_check_idx(lnum) else {
            return (0, 0);
        };
        // A closed fold never has filler lines.
        if self.has_folding(lnum).is_some() || self.decor_conceal_line(lnum as usize - 1, false) {
            return (0, 0);
        }
        // search for a change that includes "lnum" in the list of diffblocks.
        // Resume from the scan finger to avoid restarting at the first block.
        let found = {
            let d = self.diff.borrow();
            let (mut le, mut found) = (None, None);
            for (i, b) in d
                .blocks
                .iter()
                .enumerate()
                .skip(diff_scan_start(&d, idx, lnum))
            {
                if b.lnum[idx] <= lnum {
                    le = Some(i);
                }
                if lnum <= b.lnum[idx] + b.count[idx] {
                    found = Some(i);
                    break;
                }
            }
            diff_scan_remember(&d, idx, lnum, le);
            found
        };
        let Some(mut dp) = found else { return (0, 0) };
        if lnum < self.diff.borrow().blocks[dp].lnum[idx] {
            return (0, 0);
        }
        // Don't run linematch when lnum is offscreen. Useful for scrollbind calculations which need to count all the filler lines
        // above the screen.
        if lnum > self.win.top as i64 && lnum < self.win.view.botline as i64 {
            let run = {
                let d = self.diff.borrow();
                let b = &d.blocks[dp];
                !b.linematched && self.diff_linematch(&d, b) && self.diff_check_sanity(&d, b)
            };
            if run {
                self.run_linematch_algorithm(dp);
            }
        }
        let d = self.diff.borrow();
        let flags = self.diffg.opts.flags;
        // Insert filler lines above the line just below the change. Will return 0 when this buf had the max count.
        let mut num_fill = 0;
        while lnum == d.blocks[dp].lnum[idx] + d.blocks[dp].count[idx] {
            // Only calculate fill lines if 'diffopt' contains "filler". Otherwise returns 0 filler lines.
            if flags & DIFF_FILLER != 0 {
                num_fill += max_len(&d.bufs, &d.blocks[dp]) - d.blocks[dp].count[idx];
            }
            // If there are adjacent blocks (e.g. linematch or anchor), loop through them. It's possible for multiple adjacent blocks
            // to contribute to filler lines. This also helps us find the last diff block in the list of adjacent blocks which is
            // necessary when it is a change/inserted line right after added lines.
            match d.blocks.get(dp + 1) {
                Some(n) if lnum >= n.lnum[idx] && lnum <= n.lnum[idx] + n.count[idx] => dp += 1,
                _ => break,
            }
        }
        let b = &d.blocks[dp];
        if lnum < b.lnum[idx] + b.count[idx] {
            let mut zero = false;
            // Changed or inserted line. If the other buffers have a count of zero, the lines were inserted. If the other buffers have the
            // same count, check if the lines are identical.
            let mut cmp = false;
            for i in 0..DB_COUNT {
                if i != idx && d.bufs[i].is_some() {
                    if b.count[i] == 0 {
                        zero = true;
                    } else {
                        if b.count[i] != b.count[idx] {
                            return (num_fill, -1);
                        }
                        cmp = true;
                    }
                }
            }
            if cmp {
                // Compare all lines. If they are equal the lines were inserted in some buffers, deleted in others, but not changed.
                for i in 0..DB_COUNT {
                    if i != idx
                        && d.bufs[i].is_some()
                        && b.count[i] != 0
                        && !self.diff_equal_entry(&d, b, idx, i)
                    {
                        return (num_fill, -1);
                    }
                }
            }
            // If there is no buffer with zero lines then there is no difference any longer. Happens when making a change (or undo) that
            // removes the difference. Can't remove the entry here, we might be halfway through updating the window. Just report the text
            // as unchanged. Other windows might still show the change though.
            if !zero {
                return (num_fill, 0);
            }
            return (num_fill, -2);
        }
        (num_fill, 0)
    }

    /// The checks of `diff_check_with_linestatus` before it asks `hasFolding`: the index of the buffer when there are diffs for line
    /// `lnum` of it.
    pub(super) fn diff_check_idx(&self, lnum: i64) -> Option<usize> {
        self.diff_valid();
        if !self.win.opts.diff || self.diff.borrow().blocks.is_empty() {
            return None;
        }
        // safety check: "lnum" must be a buffer line
        if lnum < 1 || lnum > self.line_count() as i64 + 1 {
            return None;
        }
        let idx = self.diff_idx(self.buf.id);
        (idx != DB_COUNT).then_some(idx)
    }

    /// `diff_check_fill(curwin, lnum)`: the filler lines above line `lnum`.
    pub(super) fn diff_check_fill(&self, lnum: i64) -> i64 {
        // be quick when there are no filler lines
        if self.diffg.opts.flags & DIFF_FILLER == 0 {
            return 0;
        }
        self.diff_check_ls(lnum).0.max(0)
    }

    /// `diffopt_filler`.
    pub(super) fn diffopt_filler(&self) -> bool {
        self.diffg.opts.flags & DIFF_FILLER != 0
    }

    /// `diffopt_hiddenoff`, `diffopt_closeoff`.
    pub(super) fn diffopt_hiddenoff(&self) -> bool {
        self.diffg.opts.flags & DIFF_HIDDEN_OFF != 0
    }

    pub(super) fn diffopt_closeoff(&self) -> bool {
        self.diffg.opts.flags & DIFF_CLOSE_OFF != 0
    }

    /// `diff_linematch(dp)`.
    fn diff_linematch(&self, d: &DiffTab, b: &Block) -> bool {
        if self.diffg.opts.flags & DIFF_LINEMATCH == 0 {
            return false;
        }
        // are there more than three diff buffers?
        let mut tsize = 0;
        for i in 0..DB_COUNT {
            if d.bufs[i].is_some() {
                // for the rare case (bug?) that the count of a diff block is negative, do not run the algorithm because this will try
                // to allocate a negative amount of space and crash
                if b.count[i] < 0 {
                    return false;
                }
                tsize += b.count[i];
            }
        }
        // avoid allocating a huge array because it will lag
        tsize <= self.diffg.opts.linematch_lines
    }

    /// `run_linematch_algorithm(dp)` and `apply_linematch_results`: block `dp` is split where its lines match best.
    fn run_linematch_algorithm(&self, dp: usize) {
        let mut d = self.diff.borrow_mut();
        let mut texts = Vec::new();
        let mut lens = Vec::new();
        for i in 0..DB_COUNT {
            if let Some(buf) = d.bufs[i] {
                let b = &d.blocks[dp];
                texts.push(if b.count[i] > 0 {
                    self.diff_write_buffer(buf, b.lnum[i], b.lnum[i] + b.count[i] - 1)
                } else {
                    Vec::new()
                });
                lens.push(b.count[i] as usize);
            }
        }
        let iwhite = self.diffg.opts.flags & (DIFF_IWHITEALL | DIFF_IWHITE) != 0;
        let decisions = linematch::linematch_nbuffers(&texts, &lens, iwhite);
        // get the start line number here in each diff buffer, and then increment
        let mut line_numbers = [0i64; DB_COUNT];
        let mut outputmap = Vec::new();
        for i in 0..DB_COUNT {
            if d.bufs[i].is_some() {
                line_numbers[i] = d.blocks[dp].lnum[i];
                d.blocks[dp].count[i] = 0;
                outputmap.push(i);
            }
        }
        // write the diffs starting with the current diff block
        let mut s = dp;
        for (k, &dec) in decisions.iter().enumerate() {
            // Don't allocate on first iter since we can reuse the initial diffblock
            if k != 0 && decisions[k - 1] != dec {
                // create new sub diff blocks to segment the original diff block which we further divided by running the linematch
                // algorithm
                s += 1;
                let mut nb = Block {
                    linematched: true,
                    ..Block::default()
                };
                for j in 0..DB_COUNT {
                    if d.bufs[j].is_some() {
                        nb.lnum[j] = line_numbers[j];
                    }
                }
                d.blocks.insert(s, nb);
            }
            for (j, &o) in outputmap.iter().enumerate() {
                if dec & (1 << j) != 0 {
                    d.blocks[s].count[o] += 1;
                    line_numbers[o] += 1;
                }
            }
        }
        d.blocks[dp].linematched = true;
    }

    /// `find_top_diff_block`: the first block of the chain of adjacent blocks that holds `topline`, and the block after the chain.
    fn find_top_diff_block(
        d: &DiffTab,
        fromidx: usize,
        topline: i64,
    ) -> (Option<usize>, Option<usize>) {
        let (mut thistop, mut next) = (None, None);
        let mut localtop: Option<usize> = None;
        let mut change = false;
        for t in 0..d.blocks.len() {
            // set the top of the current overlapping diff block set as we iterate through all of the sets of overlapping diff blocks
            if localtop.is_none() || change {
                localtop = Some(t);
                change = false;
            }
            let b = &d.blocks[t];
            // check if the fromwin topline is matched by the current diff. if so, set it to the top of the diff block
            if topline >= b.lnum[fromidx]
                && topline <= b.lnum[fromidx] + b.count[fromidx]
                && thistop.is_none()
            {
                thistop = localtop;
            }
            // check if the next set of overlapping diff blocks is next
            if !d
                .blocks
                .get(t + 1)
                .is_some_and(|n| n.lnum[fromidx] == b.lnum[fromidx] + b.count[fromidx])
            {
                // mark that the next diff block is belongs to a different set of overlapping diff blocks
                change = true;
                // if we already have found that the line number is inside a diff block, set the marker of the next block and finish the
                // iteration
                if thistop.is_some() {
                    next = Some(t + 1).filter(|&n| n < d.blocks.len());
                    break;
                }
            }
        }
        (thistop, next)
    }

    /// `calculate_topfill_and_topline`: the top line and filler lines of the window of `toidx` that fit the window of `fromidx`.
    #[allow(clippy::too_many_arguments)]
    fn calculate_topfill_and_topline(
        &self,
        d: &DiffTab,
        fromidx: usize,
        toidx: usize,
        from_topline: i64,
        from_topfill: i64,
        topfill: &mut i64,
        topline: &mut i64,
    ) {
        let (thistop, next) = Self::find_top_diff_block(d, fromidx, from_topline);
        let end = next.unwrap_or(d.blocks.len());
        // count the virtual lines (either filler or concrete line) that have been passed in the source buffer. There could be multiple
        // diff blocks if there are adjacent empty blocks (count == 0 at fromidx).
        let mut virtual_lines_passed = 0;
        let mut cur = thistop.unwrap_or(d.blocks.len());
        while cur < d.blocks.len()
            && d.blocks[cur].lnum[fromidx] + d.blocks[cur].count[fromidx] <= from_topline
        {
            virtual_lines_passed += max_len(&d.bufs, &d.blocks[cur]);
            cur += 1;
        }
        if cur != end {
            virtual_lines_passed += from_topline - d.blocks[cur].lnum[fromidx];
        }
        virtual_lines_passed -= from_topfill;
        // clamp negative values in case from_topfill hasn't been updated yet and is larger than total virtual lines, which could happen
        // when setting diffopt multiple times
        virtual_lines_passed = virtual_lines_passed.max(0);
        // move the same amount of virtual lines in the target buffer to find the cursor's line number
        let mut curlinenum_to = thistop.map_or(1, |t| d.blocks[t].lnum[toidx]);
        let mut left = virtual_lines_passed;
        let mut cur = thistop.unwrap_or(d.blocks.len());
        while left > 0 && cur < d.blocks.len() && cur != end {
            curlinenum_to += left.min(d.blocks[cur].count[toidx]);
            left -= left.min(max_len(&d.bufs, &d.blocks[cur]));
            cur += 1;
        }
        // count the total number of virtual lines between the top diff block and the found line in the target buffer
        let mut max_virt_lines = 0;
        for b in &d.blocks[thistop.unwrap_or(d.blocks.len())..] {
            if b.lnum[toidx] + b.count[toidx] <= curlinenum_to {
                max_virt_lines += max_len(&d.bufs, b);
            } else {
                if b.lnum[toidx] <= curlinenum_to {
                    max_virt_lines += curlinenum_to - b.lnum[toidx];
                }
                break;
            }
        }
        if self.diffg.opts.flags & DIFF_FILLER != 0 {
            // should always be non-negative as max_virt_lines is larger
            *topfill = max_virt_lines - virtual_lines_passed;
        }
        *topline = curlinenum_to;
    }

    /// `diff_set_topline(fromwin, towin)`: window `to` shows the lines that window `from` shows.
    pub(super) fn diff_set_topline(&mut self, from: usize, to: usize) {
        let (Some(fw), Some(tw)) = (self.window_by_id(from), self.window_by_id(to)) else {
            return;
        };
        let (frombuf, tobuf, lnum, from_topfill) = (fw.buf, tw.buf, fw.top as i64 + 1, fw.topfill);
        let fromidx = self.diff_idx(frombuf);
        if fromidx == DB_COUNT {
            return;
        }
        if self.diff.get_mut().invalid {
            // update after a big change
            self.ex_diffupdate(false);
        }
        let (from_lines, to_lines) = (self.dcount(Some(frombuf)), self.dcount(Some(tobuf)));
        let d = self.diff.replace(DiffTab::placeholder());
        let mut topfill = 0;
        // search for a change that includes "lnum" in the list of diffblocks.
        let dp = d
            .blocks
            .iter()
            .position(|b| lnum <= b.lnum[fromidx] + b.count[fromidx]);
        let topline = match dp {
            // After last change, compute topline relative to end of file; no filler lines.
            None => to_lines - (from_lines - lnum),
            Some(p) => {
                let toidx = d.idx(tobuf);
                if toidx == DB_COUNT {
                    *self.diff.get_mut() = d;
                    return;
                }
                let mut topline = lnum + (d.blocks[p].lnum[toidx] - d.blocks[p].lnum[fromidx]);
                if lnum >= d.blocks[p].lnum[fromidx] {
                    self.calculate_topfill_and_topline(
                        &d,
                        fromidx,
                        toidx,
                        lnum,
                        from_topfill,
                        &mut topfill,
                        &mut topline,
                    );
                }
                topline
            }
        };
        *self.diff.get_mut() = d;
        self.with_window(to, |e| {
            let (mut topline, mut topfill) = (topline, topfill);
            // safety check (if diff info gets outdated strange things may happen)
            if topline > to_lines {
                topline = to_lines;
            }
            if topline < 1 {
                topline = 1;
                topfill = 0;
            }
            e.win.top = topline as usize - 1;
            e.win.topfill = topfill;
            // When w_topline changes need to recompute w_botline and cursor position
            e.clear_valid(
                super::topline::VALID_BOTLINE
                    | super::topline::VALID_BOTLINE_AP
                    | super::topline::VALID_WROW
                    | super::topline::VALID_CROW
                    | super::topline::VALID_CHEIGHT
                    | super::topline::VALID_TOPLINE,
            );
            e.check_topfill(false);
            // (`hasFolding` does `checkupdate`.)
            e.fold_checkupdate();
            if let Some((first, _)) = e.has_folding(e.win.top as i64 + 1) {
                e.win.top = first as usize - 1;
            }
            e.set_topline_valid();
        });
    }

    /// `diff_infold(curwin, lnum)`: line `lnum` is not near a diff block, it is in a fold.
    pub(super) fn diff_infold(&self, lnum: i64) -> bool {
        // Return if 'diff' isn't set.
        if !self.win.opts.diff {
            return false;
        }
        let (idx, other) = {
            let d = self.diff.borrow();
            let idx = d.idx(self.buf.id);
            (idx, (0..DB_COUNT).any(|i| i != idx && d.bufs[i].is_some()))
        };
        // return here if there are no diffs in the window
        if idx == DB_COUNT || !other {
            return false;
        }
        self.diff_valid();
        let d = self.diff.borrow();
        // Return if there are no diff blocks. All lines will be folded.
        if d.blocks.is_empty() {
            return true;
        }
        let ctx = self.diffg.opts.context;
        // Resume from the scan finger to avoid restarting at the first block.
        let (mut le, mut result) = (None, true);
        for (i, b) in d
            .blocks
            .iter()
            .enumerate()
            .skip(diff_scan_start(&d, idx, lnum))
        {
            if b.lnum[idx] <= lnum {
                le = Some(i);
            }
            // If this change is below the line there can't be any further match.
            if b.lnum[idx] - ctx > lnum {
                break;
            }
            // If this change ends before the line we have a match.
            if b.lnum[idx] + b.count[idx] + ctx > lnum {
                result = false;
                break;
            }
        }
        diff_scan_remember(&d, idx, lnum, le);
        result
    }

    /// `diff_move_to(dir, count)` (`]c`, `[c`): the line of the start of the diff block the cursor goes to, None when it does not move.
    pub(super) fn diff_move_to(&mut self, forward: bool, count: usize) -> Option<usize> {
        let mut lnum = self.win.line as i64 + 1;
        let idx = self.diff_idx(self.buf.id);
        if idx == DB_COUNT || self.diff.get_mut().blocks.is_empty() {
            return None;
        }
        if self.diff.get_mut().invalid {
            // update after a big change
            self.ex_diffupdate(false);
        }
        let d = self.diff.get_mut();
        // no diffs today
        if d.blocks.is_empty() {
            return None;
        }
        for _ in 0..count {
            // Check if already before first diff.
            if !forward && lnum <= d.blocks[0].lnum[idx] {
                break;
            }
            for (k, b) in d.blocks.iter().enumerate() {
                if (forward && lnum < b.lnum[idx])
                    || (!forward && d.blocks.get(k + 1).is_none_or(|n| lnum <= n.lnum[idx]))
                {
                    lnum = b.lnum[idx];
                    break;
                }
            }
        }
        // don't end up past the end of the file
        lnum = lnum.min(self.line_count() as i64);
        // When the cursor didn't move at all we fail.
        if lnum == self.win.line as i64 + 1 {
            return None;
        }
        Some(lnum as usize - 1)
    }

    /// `diff_get_corresponding_line(buf1, lnum1)`: the line of the current buffer closest to line `lnum1` of `buf1`.
    pub(super) fn diff_get_corresponding_line(&mut self, buf1: usize, lnum1: i64) -> i64 {
        let lnum = self.diff_get_corresponding_line_int(buf1, lnum1);
        // don't end up past the end of the file
        lnum.min(self.line_count() as i64)
    }

    fn diff_get_corresponding_line_int(&mut self, buf1: usize, lnum1: i64) -> i64 {
        let (idx1, idx2) = (self.diff_idx(buf1), self.diff_idx(self.buf.id));
        if idx1 == DB_COUNT || idx2 == DB_COUNT || self.diff.get_mut().blocks.is_empty() {
            return lnum1;
        }
        if self.diff.get_mut().invalid {
            // update after a big change
            self.ex_diffupdate(false);
        }
        let cursor = self.win.line as i64 + 1;
        let d = self.diff.get_mut();
        // no diffs today
        if d.blocks.is_empty() {
            return lnum1;
        }
        let mut baseline = 0;
        for b in &d.blocks {
            if b.lnum[idx1] > lnum1 {
                return lnum1 - baseline;
            }
            if b.lnum[idx1] + b.count[idx1] > lnum1 {
                // Inside the diffblock
                baseline = (lnum1 - b.lnum[idx1]).min(b.count[idx2]);
                return b.lnum[idx2] + baseline;
            }
            if b.lnum[idx1] == lnum1
                && b.count[idx1] == 0
                && b.lnum[idx2] <= cursor
                && b.lnum[idx2] + b.count[idx2] > cursor
            {
                // Special case: if the cursor is just after a zero-count block (i.e. all filler) and the target cursor is already inside
                // the corresponding block, leave the target cursor unmoved. This makes repeated CTRL-W W operations work as expected.
                return cursor;
            }
            baseline = (b.lnum[idx1] + b.count[idx1]) - (b.lnum[idx2] + b.count[idx2]);
        }
        // If we get here then the cursor is after the last diff
        lnum1 - baseline
    }

    /// `diff_lnum_win(lnum, wp)`: the line of window `win` that is line `lnum` of the current window, 0 for none.
    pub(super) fn diff_lnum_win(&mut self, lnum: i64, win: usize) -> i64 {
        let idx = self.diff_idx(self.buf.id);
        if idx == DB_COUNT {
            return 0;
        }
        if self.diff.get_mut().invalid {
            // update after a big change
            self.ex_diffupdate(false);
        }
        let Some(wbuf) = self.window_by_id(win).map(|w| w.buf) else {
            return 0;
        };
        let (wcount, ccount) = (self.dcount(Some(wbuf)), self.line_count() as i64);
        let d = self.diff.get_mut();
        // search for a change that includes "lnum" in the list of diffblocks.
        let Some(b) = d.blocks.iter().find(|b| lnum <= b.lnum[idx] + b.count[idx]) else {
            // When after the last change, compute relative to the last line number.
            return wcount - (ccount - lnum);
        };
        let i = d.idx(wbuf);
        if i == DB_COUNT {
            return 0;
        }
        (lnum + (b.lnum[i] - b.lnum[idx])).min(b.lnum[i] + b.count[i])
    }

    /// `diffopt_changed` after 'diffopt' took a value: the flags change, the diffs are made again when they changed.
    pub(super) fn diffopt_changed(&mut self) {
        let Some(new) = parse_diffopt(&self.buf.opts.diffopt) else {
            return;
        };
        let old = self.diffg.opts;
        // If flags were added or removed, or the algorithm was changed, need to update the diff.
        if old.flags != new.flags || old.algorithm != new.algorithm {
            self.diff.get_mut().invalid = true;
            for t in &mut self.tabs {
                t.diff.invalid = true;
            }
        }
        self.diffg.opts = new;
        self.diff_redraw(true);
        // recompute the scroll binding with the new option value, may remove or add filler lines
        self.check_scrollbind(0, 0);
    }

    /// `diffanchors_changed(buflocal)` after 'diffanchors' took a value (checked by `Options::set`): with `anchor` in 'diffopt' the diffs
    /// of every tab page are out of date, or of those that compare the current buffer for its own value.
    pub(super) fn diffanchors_changed(&mut self, buflocal: bool) {
        if self.diffg.opts.flags & DIFF_ANCHOR == 0 {
            return;
        }
        let id = self.buf.id;
        let d = self.diff.get_mut();
        if !buflocal || d.idx(id) != DB_COUNT {
            d.invalid = true;
        }
        for (t, tab) in self.tabs.iter_mut().enumerate() {
            if t != self.cur_tab && (!buflocal || tab.diff.idx(id) != DB_COUNT) {
                tab.diff.invalid = true;
            }
        }
    }

    /// `set_diff_option(wp, value)`: 'diff' of window `win` is set as `:setlocal` does.
    fn set_diff_option(&mut self, win: usize, value: bool) {
        self.with_window(win, |e| {
            let _ = e.set_cmd_in(
                if value { "diff" } else { "nodiff" },
                super::options::Scope::Local,
            );
        });
    }

    /// `diff_win_options(wp, addbuf)`: window `win` takes the options of diff mode, saving what `:diffoff` gives back.
    pub(super) fn diff_win_options(&mut self, win: usize, addbuf: bool) {
        let (flags, fdc) = (self.diffg.opts.flags, self.diffg.opts.foldcolumn);
        self.with_window(win, |e| {
            // close the manually opened folds
            e.new_fold_level();
            let o = &mut e.win.opts;
            let was = o.diff;
            // Use 'scrollbind' and 'cursorbind' when available
            if !was {
                o.diff_save.scb = o.scrollbind;
                o.diff_save.crb = o.cursorbind;
            }
            (o.scrollbind, o.cursorbind) = (true, true);
            if flags & DIFF_FOLLOWWRAP == 0 {
                if !was {
                    o.diff_save.wrap = o.wrap;
                }
                o.wrap = false;
                e.win.top_sub = 0;
            }
            let o = &mut e.win.opts;
            if !was {
                o.diff_save.fdm = o.fold.method.clone();
            }
            o.fold.method = "diff".into();
            if !was {
                (o.diff_save.fen, o.diff_save.fdl, o.diff_save.fdc) =
                    (o.fold.enable, o.fold.level, o.fold.column.clone());
            }
            o.fold.column = fdc.to_string();
            (o.fold.enable, o.fold.level) = (true, 0);
            e.win.fdc_seen = e.lead_cols();
            e.fold_update_all();
            e.fold_checkupdate();
            // make sure topline is not halfway through a fold
            e.changed_window_setting();
        });
        if !self.buf.opts.scrollopt.split(',').any(|f| f.contains('h')) {
            self.do_cmdline(Some("set sbo+=hor".into()), false, false, false);
        }
        // Save the current values, to be restored in ex_diffoff().
        if let Some(w) = self.window_mut_any(win) {
            w.opts.diff_save.saved = true;
        }
        self.set_diff_option(win, true);
        if addbuf && let Some(b) = self.window_by_id(win).map(|w| w.buf) {
            self.diff_buf_add(b);
        }
    }

    /// `ex_diffthis`.
    pub(super) fn ex_diffthis(&mut self) {
        // Set 'diff', 'scrollbind' on and 'wrap' off.
        self.diff_win_options(self.win.id, true);
    }

    /// `ex_diffoff`: the current window, or with `!` every window of the tab page, leaves diff mode.
    pub(super) fn ex_diffoff(&mut self, forceit: bool) {
        let mut diffwin = false;
        let cur = self.win.id;
        let flags = self.diffg.opts.flags;
        for w in self.win_list() {
            let Some(win) = self.window_by_id(w) else {
                continue;
            };
            if if forceit { win.opts.diff } else { w == cur } {
                // Set 'diff' off. If option values were saved in diff_win_options(), restore the ones whose settings seem to have been
                // left over from diff mode.
                self.set_diff_option(w, false);
                self.with_window(w, |e| {
                    let o = &mut e.win.opts;
                    if o.diff_save.saved {
                        if o.scrollbind {
                            o.scrollbind = o.diff_save.scb;
                        }
                        if o.cursorbind {
                            o.cursorbind = o.diff_save.crb;
                        }
                        if flags & DIFF_FOLLOWWRAP == 0 && !o.wrap && o.diff_save.wrap {
                            o.wrap = true;
                            e.win.left = 0;
                        }
                        let o = &mut e.win.opts;
                        o.fold.method = if o.diff_save.fdm.is_empty() {
                            "manual".into()
                        } else {
                            o.diff_save.fdm.clone()
                        };
                        o.fold.column = if o.diff_save.fdc.is_empty() {
                            "0".into()
                        } else {
                            o.diff_save.fdc.clone()
                        };
                        if o.fold.level == 0 {
                            o.fold.level = o.diff_save.fdl;
                        }
                        // Only restore 'foldenable' when 'foldmethod' is not "manual", otherwise we continue to show the diff folds.
                        if o.fold.enable {
                            o.fold.enable = if o.fold.is_manual() {
                                false
                            } else {
                                o.diff_save.fen
                            };
                        }
                        e.win.fdc_seen = e.lead_cols();
                        e.fold_update_all();
                        e.fold_checkupdate();
                    }
                    // remove filler lines
                    e.win.topfill = 0;
                    // make sure topline is not halfway a fold and cursor is invalidated
                    e.changed_window_setting();
                });
                // Note: 'sbo' is not restored, it's a global option.
                self.diff_buf_adjust(w);
            }
            diffwin |= self.window_by_id(w).is_some_and(|x| x.opts.diff);
        }
        // Also remove hidden buffers from the list.
        if forceit {
            self.diff_buf_clear();
        }
        if !diffwin {
            self.diffg.need_update.set(false);
            let d = self.diff.get_mut();
            (d.invalid, d.update) = (false, false);
            self.diff_clear();
        }
        // Remove "hor" from 'scrollopt' if there are no diff windows left.
        if !diffwin && self.buf.opts.scrollopt.contains('h') {
            self.do_cmdline(Some("set sbo-=hor".into()), false, false, false);
        }
    }

    /// `ex_diffsplit`: the file is edited in a new window and both are in diff mode.
    pub(super) fn ex_diffsplit(&mut self, arg: &str, bang: bool) -> Result<(), String> {
        let (old_win, old_buf) = (self.win.id, self.buf.id);
        // Need to compute w_fraction when no redraw happened yet.
        self.validate_cursor();
        let h = self.win.rows;
        self.set_fraction(h);
        // don't use a new tab page, each tab page has its own diffs
        self.scripts.cmod_tab = 0;
        let vertical = self.diffg.opts.flags & DIFF_VERTICAL != 0;
        if !self.split_window(vertical, 0) {
            return Ok(());
        }
        // Pretend it was a ":split fname" command
        self.win.opts.diff = true;
        let r = if arg.is_empty() {
            Ok(())
        } else {
            self.edit_file(arg, bang, false)
        };
        if self.win.id == old_win {
            // split didn't work
            return r;
        }
        // Set 'diff', 'scrollbind' on and 'wrap' off.
        self.diff_win_options(self.win.id, true);
        if self.window_by_id(old_win).is_some() {
            self.diff_win_options(old_win, true);
            if self.buffer(old_buf).is_some() {
                // Move the cursor position to that of the old window.
                let l = self.window_by_id(old_win).map_or(1, |w| w.line as i64 + 1);
                let n = self.diff_get_corresponding_line(old_buf, l);
                self.win.line = (n.max(1) - 1) as usize;
            }
        }
        // Now that lines are folded scroll to show the cursor at the same relative position.
        self.scroll_to_fraction_cur();
        r
    }

    /// `nv_diffgetput(put, count)`: `dp` and `do`.
    pub(super) fn nv_diffgetput(&mut self, put: bool, count: Option<usize>) {
        if self.buf.opts.buftype == "prompt" {
            self.beep_flush();
            return;
        }
        let arg = count.map_or(String::new(), |c| c.to_string());
        let l = self.win.line as i64 + 1;
        self.ex_diffgetput(put, &arg, 0, l, l);
    }

    /// `ex_diffgetput`: `:diffget` and `:diffput` (`put`) of lines `line1` to `line2`, `addr_count` addresses given.
    pub(super) fn ex_diffgetput(
        &mut self,
        put: bool,
        arg: &str,
        addr_count: u32,
        mut line1: i64,
        mut line2: i64,
    ) {
        // Find the current buffer in the list of diff buffers.
        let idx_cur = self.diff_idx(self.buf.id);
        if idx_cur == DB_COUNT {
            self.error("E99: Current buffer is not in diff mode");
            return;
        }
        let bufs = self.diff.get_mut().bufs;
        let modifiable = |e: &Self, b: usize| e.buffer(b).is_some_and(|b| b.opts.modifiable);
        let idx_other;
        if arg.is_empty() {
            let mut found_not_ma = false;
            // No argument: Find the other buffer in the list of diff buffers.
            let mut i = 0;
            while i < DB_COUNT {
                if let Some(b) = bufs[i].filter(|&b| b != self.buf.id) {
                    if !put || modifiable(self, b) {
                        break;
                    }
                    found_not_ma = true;
                }
                i += 1;
            }
            if i == DB_COUNT {
                self.error(if found_not_ma {
                    "E793: No other buffer in diff mode is modifiable"
                } else {
                    "E100: No other buffer in diff mode"
                });
                return;
            }
            idx_other = i;
            // Check that there isn't a third buffer in the list
            if (idx_other + 1..DB_COUNT)
                .any(|i| bufs[i].is_some_and(|b| b != self.buf.id && (!put || modifiable(self, b))))
            {
                self.error("E101: More than two buffers in diff mode, don't know which one to use");
                return;
            }
        } else {
            // Buffer number or pattern given. Ignore trailing white space.
            let p = arg.trim_end_matches([' ', '\t']);
            let n = if !p.is_empty() && p.bytes().all(|c| c.is_ascii_digit()) {
                // digits only
                p.parse::<i64>().unwrap_or(i64::MAX)
            } else {
                let i = self.buflist_findpat_shown(p, arg, false, true);
                if i < 0 {
                    // error message already given
                    return;
                }
                i
            };
            let Some(b) = self.buflist_findnr(n) else {
                self.error(format!("E102: Can't find buffer \"{arg}\""));
                return;
            };
            if b == self.buf.id {
                // nothing to do
                return;
            }
            idx_other = self.diff_idx(b);
            if idx_other == DB_COUNT {
                self.error(format!("E103: Buffer \"{arg}\" is not in diff mode"));
                return;
            }
        }
        self.diffg.busy.set(true);
        // When no range given include the line above or below the cursor.
        if addr_count == 0 {
            // Make it possible that ":diffget" on the last line gets line below the cursor line when there is no difference above the
            // cursor.
            let last = self.line_count() as i64;
            if line1 == last
                && self.diff_check_ls(line1) == (0, 0)
                && (line1 == 1 || {
                    let (f, s) = self.diff_check_ls(line1 - 1);
                    f >= 0 && s == 0
                })
            {
                line2 += 1;
            } else if line1 > 0 {
                line1 -= 1;
            }
        }
        let (idx_from, idx_to) = if put {
            (idx_cur, idx_other)
        } else {
            (idx_other, idx_cur)
        };
        let target = bufs[idx_to].expect("a diff buffer");
        let typed = self.key_typed;
        let run = |e: &mut Self| {
            // (The warning for a changed buffer, and its `FileChangedRO`, come with the `u_save` of `diffgetput`, before any change: the
            // check for `E787` of Neovim is after them.)
            e.diffgetput(addr_count, idx_cur, idx_from, idx_to, line1, line2);
            // Syncing undo only works for the current buffer, but we change another buffer. Sync undo if the command was typed. This
            // isn't 100% right when ":diffput" is used in a function or mapping.
            if put && typed {
                e.u_sync(false);
            }
        };
        if put {
            // Need to make the other buffer the current buffer to be able to make changes in it.
            self.with_buffer(target, run);
        } else {
            run(self);
        }
        self.diffg.busy.set(false);
        if self.diffg.need_update.get() {
            self.ex_diffupdate(false);
        }
        // Check that the cursor is on a valid character and update its position. When there were filler lines the topline has become
        // invalid.
        self.clamp();
        self.clear_valid(
            super::topline::VALID_WROW
                | super::topline::VALID_CROW
                | super::topline::VALID_CHEIGHT
                | super::topline::VALID_TOPLINE,
        );
        // If all diffs are gone, update folds in all diff windows.
        if self.diff.get_mut().blocks.is_empty() {
            for w in self.win_list() {
                if self.window_by_id(w).is_some_and(|x| {
                    x.opts.diff && x.opts.fold.method.starts_with('d') && x.opts.fold.enable
                }) {
                    // (Worked out when they are asked for: `need_diff_redraw` is still set, `foldUpdate` would do nothing now.)
                    self.with_window(w, Self::fold_update_all);
                }
            }
        }
        if self.diffg.need_update.take() {
            // redraw already done by ex_diffupdate()
        } else {
            // Also need to redraw the other buffers.
            self.diff_redraw(false);
            self.apply_autocmds(
                super::script::auevents::EVENT_DIFFUPDATED,
                None,
                None,
                false,
                Some(self.buf.id),
            );
        }
    }

    /// `diffgetput`: the lines of the blocks in the range go from buffer `idx_from` to buffer `idx_to`, which is the current one.
    fn diffgetput(
        &mut self,
        addr_count: u32,
        idx_cur: usize,
        idx_from: usize,
        idx_to: usize,
        line1: i64,
        line2: i64,
    ) {
        let mut off = 0;
        let mut dprev: Option<usize> = None;
        let mut dp = 0;
        while dp < self.diff.get_mut().blocks.len() {
            let d = self.diff.get_mut();
            if addr_count == 0 {
                // Handle the case with adjacent diff blocks (e.g. using linematch or anchors) at/above the cursor. Since a range wasn't
                // specified, we just want to grab one diff block rather than all of them in the vicinity.
                while let Some(n) = d.blocks.get(dp + 1)
                    && n.lnum[idx_cur] == d.blocks[dp].lnum[idx_cur] + d.blocks[dp].count[idx_cur]
                    && n.lnum[idx_cur] == line1 + off + 1
                {
                    dprev = Some(dp);
                    dp += 1;
                }
            }
            if d.blocks[dp].lnum[idx_cur] > line2 + off {
                // past the range that was specified
                break;
            }
            let mut dfree: Option<Block> = None;
            let blk = d.blocks[dp].clone();
            let mut lnum = blk.lnum[idx_to];
            let mut count = blk.count[idx_to];
            if blk.lnum[idx_cur] + blk.count[idx_cur] > line1 + off
                && self.u_save((lnum - 1).max(0) as usize, (lnum + count) as usize)
            {
                // Inside the specified range and saving for undo worked.
                let (mut start_skip, mut end_skip) = (0, 0);
                if addr_count > 0 {
                    // A range was specified: check if lines need to be skipped.
                    start_skip = line1 + off - blk.lnum[idx_cur];
                    if start_skip > 0 {
                        // range starts below start of current diff block
                        if start_skip > count {
                            lnum += count;
                            count = 0;
                        } else {
                            count -= start_skip;
                            lnum += start_skip;
                        }
                    } else {
                        start_skip = 0;
                    }
                    end_skip = blk.lnum[idx_cur] + blk.count[idx_cur] - 1 - (line2 + off);
                    if end_skip > 0 {
                        // range ends above end of current/from diff block
                        if idx_cur == idx_from {
                            // :diffput
                            count = count.min(blk.count[idx_cur] - start_skip - end_skip);
                        } else {
                            // :diffget
                            count -= end_skip;
                            end_skip = (blk.count[idx_from] - start_skip - count).max(0);
                        }
                    } else {
                        end_skip = 0;
                    }
                }
                let from_buf = self.diff.get_mut().bufs[idx_from];
                let mut lines: Vec<String> = Vec::new();
                for i in 0..blk.count[idx_from] - start_skip - end_skip {
                    let nr = blk.lnum[idx_from] + start_skip + i;
                    if nr > self.dcount(from_buf) {
                        break;
                    }
                    lines.push(self.dline(from_buf, nr).into_owned());
                }
                let added = self.diff_replace_lines(lnum, count, &lines);
                let new_count = blk.count[idx_to] + added;
                self.diff.get_mut().blocks[dp].count[idx_to] = new_count;
                let mut did_free = false;
                if start_skip == 0 && end_skip == 0 {
                    // Check if there are any other buffers and if the diff is equal in them.
                    let d = self.diff.replace(DiffTab::placeholder());
                    let equal = (0..DB_COUNT).all(|i| {
                        d.bufs[i].is_none()
                            || i == idx_from
                            || i == idx_to
                            || self.diff_equal_entry(&d, &d.blocks[dp], idx_from, i)
                    });
                    *self.diff.get_mut() = d;
                    if equal {
                        // delete the diff entry, the buffers are now equal here
                        let d = self.diff.get_mut();
                        dfree = Some(d.blocks[dp].clone());
                        did_free = true;
                        dp = diff_free(&mut d.blocks, dprev, dp);
                    }
                }
                // `valid_diff(dp)`: the block `dp` is (the one after the freed one, or none) is found again after `mark_adjust`.
                if let Some(b) = self.diff.get_mut().blocks.get_mut(dp) {
                    b.tag = true;
                }
                if added != 0 {
                    // Adjust marks. This will change the following entries!
                    self.mark_adjust((lnum - 1) as usize, count as usize, None, added as isize);
                    let cur = self.win.line as i64 + 1;
                    if cur >= lnum {
                        // Adjust the cursor position if it's in/after the changed lines.
                        if cur >= lnum + count {
                            // When the buffer was previously empty, the cursor may now be beyond the last line, so clamp cursor lnum.
                            self.win.line =
                                ((cur + added).min(self.line_count() as i64) - 1) as usize;
                        } else if added < 0 {
                            self.win.line = (lnum - 1) as usize;
                        }
                    }
                }
                if let Some(f) = dfree {
                    // Diff is deleted, update folds in other windows.
                    self.diff_fold_update(&f, idx_to);
                }
                // mark_adjust() may have made "dp" invalid. We don't know where to continue then, bail out.
                let found = self.diff.get_mut().blocks.iter().position(|b| b.tag);
                if let Some(f) = found {
                    self.diff.get_mut().blocks[f].tag = false;
                    (dprev, dp) = (f.checked_sub(1), f);
                }
                if added != 0 && found.is_none() {
                    break;
                }
                if !did_free {
                    // mark_adjust() may have changed the count in a wrong way
                    if let Some(b) = self.diff.get_mut().blocks.get_mut(dp) {
                        b.count[idx_to] = new_count;
                    }
                }
                // When changing the current buffer, keep track of line numbers
                if idx_cur == idx_to {
                    off += added;
                }
                if did_free {
                    continue;
                }
            }
            // If before the range or not deleted, go to next diff.
            dprev = Some(dp);
            dp += 1;
        }
    }

    /// The `ml_delete` and `ml_append` of `diffgetput`: `count` lines from line `lnum` of the current buffer are replaced by `lines`; the
    /// lines added (negative: removed). The marks are left to the caller (`mark_adjust` once for all).
    fn diff_replace_lines(&mut self, lnum: i64, count: i64, lines: &[String]) -> i64 {
        let n = self.line_count() as i64;
        // `buf_is_empty`: one empty line.
        let was_empty = n == 1 && self.buf.doc.text().line(0).is_empty();
        self.marks_manual = true;
        let text = self.buf.doc.text().clone();
        // The lines as one stretch of text: `count` lines from `lnum`, with the line breaks that go with them.
        let joined = lines.join("\n");
        if count > 0 {
            let first = (lnum - 1) as usize;
            let last = (lnum + count - 2) as usize;
            if last + 1 < text.line_count() {
                let range = text.line_to_offset(first)..text.line_to_offset(last + 1);
                self.edit_replace(
                    range,
                    &if lines.is_empty() {
                        String::new()
                    } else {
                        format!("{joined}\n")
                    },
                );
            } else if first > 0 {
                let range = text.line_end(first - 1)..text.len();
                self.edit_replace(
                    range,
                    &if lines.is_empty() {
                        String::new()
                    } else {
                        format!("\n{joined}")
                    },
                );
            } else {
                self.edit_replace(0..text.len(), &joined);
            }
        } else if !lines.is_empty() {
            if was_empty && lnum == 1 {
                // Added the first line into an empty buffer, need to delete the dummy empty line.
                self.edit_replace(0..text.len(), &joined);
            } else if was_empty {
                // (The line appended below the empty one is the second line, which goes as the dummy.)
                if lines.len() > 1 {
                    self.edit_insert(text.len(), &format!("\n{}", lines[1..].join("\n")));
                }
            } else if lnum - 1 < n {
                self.edit_insert(
                    text.line_to_offset((lnum - 1) as usize),
                    &format!("{joined}\n"),
                );
            } else {
                self.edit_insert(text.len(), &format!("\n{joined}"));
            }
        }
        self.marks_manual = false;
        lines.len() as i64 - count
    }

    /// `diff_fold_update(dp, skip_idx)`: the folds of the windows of the other diff buffers around the block.
    fn diff_fold_update(&mut self, b: &Block, skip_idx: usize) {
        // (The cursor may be past the lines until `check_cursor`; rim leaves the window only from a line that exists.)
        self.win.line = self.win.line.min(self.line_count() - 1);
        let bufs = self.diff.get_mut().bufs;
        for w in self.win_list() {
            let Some(wb) = self.window_by_id(w).map(|x| x.buf) else {
                continue;
            };
            for i in 0..DB_COUNT {
                if bufs[i] == Some(wb) && i != skip_idx {
                    let (top, bot) = (b.lnum[i], b.lnum[i] + b.count[i]);
                    self.with_window(w, |e| e.fold_update(top, bot));
                }
            }
        }
    }

    /// `diff_find_change_simple`: the first and last byte of what differs in line `lnum` (`startp`, `endp`); whether it was added.
    fn diff_find_change_simple(
        &self,
        d: &DiffTab,
        lnum: i64,
        b: &Block,
        idx: usize,
        startp: &mut i64,
        endp: &mut i64,
    ) -> bool {
        let flags = self.diffg.opts.flags;
        // We only care about the return value, not the actual string comparisons.
        let line_org = if flags & DIFF_INLINE_NONE != 0 {
            Cow::Borrowed("")
        } else {
            self.dline(Some(self.buf.id), lnum)
        };
        let lo = line_org.as_bytes();
        let mut added = true;
        let off = lnum - b.lnum[idx];
        for i in 0..DB_COUNT {
            if d.bufs[i].is_none() || i == idx {
                continue;
            }
            // Skip lines that are not in the other change (filler lines).
            if off >= b.count[i] {
                continue;
            }
            added = false;
            if flags & DIFF_INLINE_NONE != 0 {
                break; // early terminate as we only care about the return value
            }
            let line_new = self.dline(d.bufs[i], b.lnum[i] + off);
            let ln = line_new.as_bytes();
            let at = |s: &[u8], k: i64| {
                if k >= 0 && (k as usize) < s.len() {
                    s[k as usize]
                } else {
                    0
                }
            };
            // Search for start of difference
            let (mut si_org, mut si_new) = (0usize, 0usize);
            while si_org < lo.len() {
                if (flags & DIFF_IWHITE != 0
                    && iswhite(at(lo, si_org as i64))
                    && iswhite(at(ln, si_new as i64)))
                    || (flags & DIFF_IWHITEALL != 0
                        && (iswhite(at(lo, si_org as i64)) || iswhite(at(ln, si_new as i64))))
                {
                    si_org = skipwhite(lo, si_org);
                    si_new = skipwhite(ln, si_new);
                } else {
                    let Some(l) = diff_equal_char(flags, &line_org, si_org, &line_new, si_new)
                    else {
                        break;
                    };
                    si_org += l;
                    si_new += l;
                }
            }
            // Move back to first byte of character in both lines (may have "nn^" in line_org and "n^ in line_new).
            si_org -= head_off(&line_org, si_org);
            si_new -= head_off(&line_new, si_new);
            *startp = (*startp).min(si_org as i64);
            // Search for end of difference, if any.
            if si_org < lo.len() || si_new < ln.len() {
                let (mut ei_org, mut ei_new) = (lo.len() as i64, ln.len() as i64);
                while ei_org >= *startp && ei_new >= si_new as i64 && ei_org >= 0 && ei_new >= 0 {
                    if (flags & DIFF_IWHITE != 0
                        && iswhite(at(lo, ei_org))
                        && iswhite(at(ln, ei_new)))
                        || (flags & DIFF_IWHITEALL != 0
                            && (iswhite(at(lo, ei_org)) || iswhite(at(ln, ei_new))))
                    {
                        while ei_org >= *startp && iswhite(at(lo, ei_org)) {
                            ei_org -= 1;
                        }
                        while ei_new >= si_new as i64 && iswhite(at(ln, ei_new)) {
                            ei_new -= 1;
                        }
                    } else {
                        let p1 = ei_org as usize - head_off(&line_org, ei_org as usize);
                        let p2 = ei_new as usize - head_off(&line_new, ei_new as usize);
                        let Some(l) = diff_equal_char(flags, &line_org, p1, &line_new, p2) else {
                            break;
                        };
                        ei_org -= l as i64;
                        ei_new -= l as i64;
                    }
                }
                *endp = (*endp).max(ei_org);
            }
        }
        added
    }

    /// `diff_find_change_inline_diff(dp)`: the inline changes of block `dp`, by a diff of its chars or words.
    fn diff_find_change_inline_diff(&self, dp: usize) {
        let mut opts = self.diffg.opts;
        // always use indent-heuristics to slide diff splits along whitespace
        opts.algorithm |= xdiff::INDENT_HEURISTIC;
        let flags = opts.flags;
        let (orig_bufs, block) = {
            let d = self.diff.borrow();
            (d.bufs, d.blocks[dp].clone())
        };
        // diff_read() also uses curtab->tp_diffbuf to determine what's an active buffer
        let mut bufs = orig_bufs;
        let mut linemap: [Vec<LineMap>; DB_COUNT] = Default::default();
        let mut new_diff: Vec<Block> = Vec::new();
        let mut file1: Vec<u8> = Vec::new();
        let mut file1_idx: Option<usize> = None;
        let mut failed = false;
        for i in 0..DB_COUNT {
            let Some(buf) = bufs[i] else { continue };
            // skip buffer that isn't loaded
            if self.buffer(buf).is_none_or(|b| b.unloaded) {
                continue;
            }
            if block.count[i] == 0 {
                // skip buffers that don't have any texts in this block so we don't end up marking the entire block as modified in
                // multi-buffer diff
                bufs[i] = None;
                continue;
            }
            let f1 = *file1_idx.get_or_insert(i);
            let chartab = self
                .buffer(orig_bufs[f1].expect("first"))
                .map(|b| b.opts.kw)
                .unwrap_or_default();
            let mut cur: Vec<u8> = Vec::new();
            let mut numlines = 0i64;
            // Split each line into chars/words and populate fake file buffer as newline-delimited tokens as that's what xdiff requires.
            for off in 0..block.count[i] {
                let curline = self.dline(Some(buf), block.lnum[i] + off);
                let s = curline.as_bytes();
                let mut in_keyword = false;
                // iwhiteeol support vars
                let mut last_white = false;
                let (mut eol_ga_len, mut eol_linemap_len, mut eol_numlines): (
                    Option<usize>,
                    usize,
                    i64,
                ) = (None, 0, 0);
                let mut p = 0;
                while p < s.len() {
                    let mut new_in_keyword = false;
                    if flags & DIFF_INLINE_WORD != 0 {
                        // Always use the first buffer's 'iskeyword' to have a consistent diff. For multibyte chars, only treat
                        // alphanumeric chars (class 2) as "word", as other classes such as emojis and CJK ideographs do not usually
                        // benefit from word diff as Vim doesn't have a good way to segment them.
                        new_in_keyword =
                            super::wordclass::class(char_at(&curline, p), &chartab) == 2;
                    }
                    if in_keyword && !new_in_keyword {
                        cur.push(b'\n');
                        numlines += 1;
                    }
                    if iswhite(s[p]) {
                        if flags & DIFF_IWHITEALL != 0 {
                            in_keyword = false;
                            p = skipwhite(s, p);
                            continue;
                        } else if flags & (DIFF_IWHITEEOL | DIFF_IWHITE) != 0 && !last_white {
                            (eol_ga_len, eol_linemap_len, eol_numlines) =
                                (Some(cur.len()), linemap[i].len(), numlines);
                            last_white = true;
                        }
                    } else if flags & (DIFF_IWHITEEOL | DIFF_IWHITE) != 0 {
                        last_white = false;
                        eol_ga_len = None;
                    }
                    let mut char_len = utfc_len(&curline, p);
                    if iswhite(s[p]) && flags & DIFF_IWHITE != 0 {
                        // Treat the entire white space span as a single char.
                        char_len = skipwhite(s, p) - p;
                    }
                    if flags & DIFF_ICASE != 0 {
                        // xdiff doesn't support ignoring case, fold-case the text manually.
                        let c = char_at(&curline, p);
                        let c_len = c.len_utf8();
                        let mut b4 = [0; 4];
                        cur.extend_from_slice(utf_fold(c).encode_utf8(&mut b4).as_bytes());
                        if char_len > c_len {
                            // There may be remaining composing characters. Write those back in. Composing characters don't need case
                            // folding.
                            cur.extend_from_slice(&s[p + c_len..p + char_len]);
                        }
                    } else {
                        cur.extend_from_slice(&s[p..p + char_len]);
                    }
                    if !new_in_keyword {
                        cur.push(b'\n');
                        numlines += 1;
                    }
                    if !new_in_keyword || !in_keyword {
                        // create a new mapping entry from the xdiff mmfile back to original line/col.
                        linemap[i].push(LineMap {
                            lineoff: off,
                            byte_start: p as i64,
                            num_bytes: char_len as i64,
                        });
                    } else if let Some(last) = linemap[i].last_mut() {
                        // Still inside a keyword. Just increment byte count but don't make a new entry.
                        last.num_bytes += char_len as i64;
                    }
                    in_keyword = new_in_keyword;
                    p += char_len;
                }
                if in_keyword {
                    cur.push(b'\n');
                    numlines += 1;
                }
                if flags & (DIFF_IWHITEEOL | DIFF_IWHITE) != 0 {
                    // Need to trim trailing whitespace. Do this simply by resetting arrays back to before we encountered them.
                    if let Some(g) = eol_ga_len {
                        cur.truncate(g);
                        linemap[i].truncate(eol_linemap_len);
                        numlines = eol_numlines;
                    }
                }
                if flags & DIFF_IWHITEALL == 0 {
                    // Add an empty line token mapped to the end-of-line in the original file. This helps diff newline differences among
                    // files, which will be visualized when using 'list' as the eol listchar will be highlighted.
                    cur.push(b'\n');
                    numlines += 1;
                    // (`sizeof(NL)`: the size of an int.)
                    linemap[i].push(LineMap {
                        lineoff: off,
                        byte_start: s.len() as i64,
                        num_bytes: 4,
                    });
                }
            }
            let _ = numlines;
            if f1 == i {
                file1 = cur;
            } else {
                // Perform diff with first file and read the results
                match diff_file_internal(&opts, &file1, &cur) {
                    Ok(hunks) => diff_read(&mut new_diff, &bufs, 0, i, &hunks),
                    Err(()) => {
                        self.diffg.msgs.borrow_mut().push(E_INTERNAL.into());
                        failed = true;
                        break;
                    }
                }
            }
        }
        let mut changes = Vec::new();
        if !failed {
            if let Some(f1) = file1_idx {
                if flags & DIFF_INLINE_WORD != 0 {
                    self.refine_inline_word(&mut new_diff, &bufs, &linemap, f1, block.lnum[f1]);
                } else if flags & DIFF_INLINE_CHAR != 0 {
                    refine_inline_char(&mut new_diff, &linemap, f1);
                }
            }
            // After the diff, use the linemap to obtain the original line/col of the changes and cache them in dp.
            for nd in &new_diff {
                let mut c = Change::default();
                for i in 0..DB_COUNT {
                    if nd.lnum[i] <= 0 {
                        // should never be < 0. Checking just for safety
                        continue;
                    }
                    let lnum0 = nd.lnum[i] - 1; // use zero-index
                    let lnum_end = lnum0 + nd.count[i];
                    let lm = &linemap[i];
                    if lnum0 >= lm.len() as i64 {
                        (c.start[i], c.start_off[i]) = (MAXCOL, INT_MAX);
                    } else {
                        (c.start[i], c.start_off[i]) =
                            (lm[lnum0 as usize].byte_start, lm[lnum0 as usize].lineoff);
                    }
                    if lnum0 == lnum_end {
                        (c.end[i], c.end_off[i]) = (c.start[i], c.start_off[i]);
                    } else if lnum_end > lm.len() as i64 {
                        (c.end[i], c.end_off[i]) = (MAXCOL, INT_MAX);
                    } else {
                        let e = lm[(lnum_end - 1) as usize];
                        (c.end[i], c.end_off[i]) = (e.byte_start + e.num_bytes, e.lineoff);
                    }
                }
                changes.push(c);
            }
        }
        let mut d = self.diff.borrow_mut();
        let b = &mut d.blocks[dp];
        b.changes = changes;
        b.has_changes = true;
    }

    /// `diff_refine_inline_word_highlight`: blocks only apart by blanks or punctuation are merged.
    fn refine_inline_word(
        &self,
        blocks: &mut Vec<Block>,
        bufs: &[Option<usize>; DB_COUNT],
        linemap: &[Vec<LineMap>; DB_COUNT],
        idx1: usize,
        start_lnum: i64,
    ) {
        let chartab = self
            .buffer(bufs[idx1].expect("first buffer"))
            .map(|b| b.opts.kw)
            .unwrap_or_default();
        for _pass in 1..=4 {
            let mut dp = 0;
            while dp + 1 < blocks.len() {
                let (a, n) = (&blocks[dp], &blocks[dp + 1]);
                let lm = &linemap[idx1];
                // Only merge blocks on the same line
                if a.lnum[idx1] + a.count[idx1] > lm.len() as i64 || n.lnum[idx1] > lm.len() as i64
                {
                    dp += 1;
                    continue;
                }
                // (Neovim reads before the map when the first block has no token of this buffer on the first line: skipped.)
                let k1 = a.lnum[idx1] + a.count[idx1] - 2;
                if k1 < 0 {
                    dp += 1;
                    continue;
                }
                let (e1, e2) = (lm[k1 as usize], lm[(n.lnum[idx1] - 1) as usize]);
                // Skip if blocks are on different lines
                if e1.lineoff != e2.lineoff {
                    dp += 1;
                    continue;
                }
                // Calculate the gap between blocks
                let gap_start = e1.byte_start + e1.num_bytes;
                let gap_size = e2.byte_start - gap_start;
                // Merge adjacent diff blocks separated by small gaps to reduce visual fragmentation.
                if gap_size <= 0 || gap_size > 5 {
                    dp += 1;
                    continue;
                }
                // Get the text between the two blocks
                let line = self.dline(bufs[idx1], start_lnum + e1.lineoff);
                // Check if gap contains only whitespace and/or punctuation
                let (mut only_non_word, mut has_content) = (true, false);
                let mut k = gap_start as usize;
                while k < (gap_start + gap_size) as usize && k < line.len() {
                    has_content = true;
                    // class 2 is word characters, if we find any, don't merge
                    if super::wordclass::class(char_at(&line, k), &chartab) == 2 {
                        only_non_word = false;
                        break;
                    }
                    k += 1;
                }
                // Merge if the gap is small and contains only non-word characters
                if has_content && only_non_word {
                    let mut total: i64 = 0;
                    for i in 0..DB_COUNT {
                        if bufs[i].is_some() {
                            for blk in [a, n] {
                                for k in 0..blk.count[i] {
                                    let ix = blk.lnum[i] + k - 1;
                                    if ix >= 0 && (ix as usize) < linemap[i].len() {
                                        total += linemap[i][ix as usize].num_bytes;
                                    }
                                }
                            }
                        }
                    }
                    if total >= gap_size * 2 {
                        // Merge the blocks by extending the first block to include the next
                        let n = blocks[dp + 1].clone();
                        for i in 0..DB_COUNT {
                            if bufs[i].is_some() {
                                blocks[dp].count[i] = n.lnum[i] + n.count[i] - blocks[dp].lnum[i];
                            }
                        }
                        blocks.remove(dp + 1);
                        // Don't advance dp, check if can merge with the next block too
                        continue;
                    }
                }
                dp += 1;
            }
        }
    }

    /// `diff_find_change(curwin, lnum, &diffline)`: the changes of line `lnum`; whether the line was added.
    fn diff_find_change(&self, lnum: i64, dl: &mut DiffLine) -> bool {
        let idx = self.diff_idx(self.buf.id);
        if idx == DB_COUNT {
            return false;
        }
        // search for a change that includes "lnum" in the list of diffblocks.
        let dp = {
            let d = self.diff.borrow();
            match d
                .blocks
                .iter()
                .position(|b| lnum < b.lnum[idx] + b.count[idx])
            {
                Some(p) if self.diff_check_sanity(&d, &d.blocks[p]) => p,
                _ => return false,
            }
        };
        let flags = self.diffg.opts.flags;
        let off = lnum - self.diff.borrow().blocks[dp].lnum[idx];
        if flags & ALL_INLINE_DIFF == 0 {
            // Use simple algorithm
            let (mut change_start, mut change_end) = (MAXCOL, -1);
            let d = self.diff.borrow();
            let ret = self.diff_find_change_simple(
                &d,
                lnum,
                &d.blocks[dp],
                idx,
                &mut change_start,
                &mut change_end,
            );
            // convert from inclusive end to exclusive end per diffline's contract
            change_end += 1;
            let mut c = Change::default();
            c.start[idx] = change_start;
            c.end[idx] = change_end;
            c.start_off[idx] = off;
            c.end_off[idx] = off;
            *dl = DiffLine {
                changes: vec![c],
                simple: true,
                bufidx: idx,
                lineoff: off,
            };
            return ret;
        }
        // Use inline diff algorithm. The diff changes are usually cached so we check that first.
        if !self.diff.borrow().blocks[dp].has_changes {
            self.diff_find_change_inline_diff(dp);
        }
        let d = self.diff.borrow();
        let changes = &d.blocks[dp].changes;
        let mut first = None;
        let mut num = 0;
        let mut change_idx = 0;
        while change_idx < changes.len() {
            let c = &changes[change_idx];
            if c.end_off[idx] < off {
                change_idx += 1;
                continue;
            }
            if c.start_off[idx] > off {
                break;
            }
            first.get_or_insert(change_idx);
            num += 1;
            change_idx += 1;
        }
        *dl = DiffLine {
            changes: first.map_or(Vec::new(), |f| changes[f..f + num].to_vec()),
            simple: false,
            bufidx: idx,
            lineoff: off,
        };
        // Detect simple cases of added lines in the end within a diff block. This has to be the last change of this diff block, and all
        // other buffers are considering this to be an addition past their last line. Other scenarios will be considered a changed line
        // instead.
        if num == 1 && change_idx == changes.len() {
            let last = &changes[changes.len() - 1];
            let added = (0..DB_COUNT)
                .all(|i| i == idx || d.bufs[i].is_none() || last.start_off[i] == INT_MAX);
            // Text appended to a line is not an added line. Leading white space may not be a token when ignoring white space.
            let c = &dl.changes[0];
            let line = self.buf.doc.text().line(lnum as usize - 1);
            let lead = line
                .bytes()
                .take_while(|&b| b == b' ' || b == b'\t')
                .count() as i64;
            return added && !(c.start_off[idx] == off && c.start[idx] > lead);
        }
        false
    }

    /// `diff_change_parse`: the byte range of `change` in the line; whether it was added (no other buffer has it).
    fn diff_change_parse(&self, dl: &DiffLine, c: &Change) -> (bool, i64, i64) {
        let b = dl.bufidx;
        let start = if c.start_off[b] < dl.lineoff {
            0
        } else {
            c.start[b]
        };
        let end = if c.end_off[b] > dl.lineoff {
            INT_MAX
        } else {
            c.end[b]
        };
        if dl.simple {
            // This is what we returned from simple inline diff. We always consider the range to be changed, rather than added for now.
            return (false, start, end);
        }
        // Find out whether this is an addition.
        let bufs = self.diff.borrow().bufs;
        let _ = bufs;
        let added = (0..DB_COUNT)
            .all(|i| i == b || (c.start[i] == c.end[i] && c.end_off[i] == c.start_off[i]));
        (added, start, end)
    }

    /// `diff_filler({lnum})`.
    pub(super) fn f_diff_filler(&mut self, lnum: i64) -> i64 {
        if self.diff.get_mut().invalid {
            self.ex_diffupdate(false);
        }
        // (`hasFoldingWin` of `diff_check_with_linestatus` does `checkupdate`.)
        if self.win.opts.diff {
            self.fold_checkupdate();
        }
        let n = self.diff_check_fill(lnum).max(0);
        self.diff_flush();
        n
    }

    /// `diff_hlID({lnum}, {col})`.
    /// What `win_line` draws line `lnum` (from 1) of the current window with, when it is a line of a diff block: the `diff_hlf` of each
    /// byte of `line` (the group of the char that starts there, the same for the rest of its bytes) and, last, the one of the end of the
    /// line. `diff_hlf` is worked out char by char as `win_line` does (the change it is in moves on one change a char).
    pub(super) fn diff_line_hl(&self, lnum: i64, line: &str) -> Option<Vec<u8>> {
        if !self.win.opts.diff {
            return None;
        }
        let (_, linestatus) = self.diff_check_ls(lnum);
        if linestatus >= 0 {
            return None;
        }
        let mut dl = DiffLine::default();
        let (mut hlf, mut change_index) = (HLF_ADD, -1i64);
        let (mut change_start, mut change_end) = (MAXCOL, -1);
        if linestatus == -1 {
            if self.diff_find_change(lnum, &mut dl) {
                // added line
                hlf = HLF_ADD;
            } else if !dl.changes.is_empty() {
                let (added, s, e) = self.diff_change_parse(&dl, &dl.changes[0]);
                (change_start, change_end) = (s, e);
                hlf = if s == 0 {
                    if added { HLF_TXA } else { HLF_TXD }
                } else {
                    HLF_CHD
                };
                change_index = 0;
            } else {
                // changed line
                hlf = HLF_CHD;
                change_index = 0;
            }
        }
        let n = dl.changes.len() as i64;
        let mut out = vec![0u8; line.len() + 1];
        let mut at = 0;
        loop {
            let p = at as i64;
            if n > 0
                && change_index >= 0
                && change_index < n - 1
                && p >= dl.changes[change_index as usize + 1].start[dl.bufidx]
            {
                change_index += 1;
            }
            let mut added = false;
            if n > 0 && change_index >= 0 && change_index < n {
                (added, change_start, change_end) =
                    self.diff_change_parse(&dl, &dl.changes[change_index as usize]);
            }
            if hlf == HLF_CHD && p >= change_start {
                hlf = if added { HLF_TXA } else { HLF_TXD };
            }
            if (hlf == HLF_TXD || hlf == HLF_TXA) && p >= change_end {
                hlf = HLF_CHD;
            }
            let len = line[at.min(line.len())..]
                .chars()
                .next()
                .map_or(1, char::len_utf8);
            let end = (at + len).min(out.len());
            out[at..end].fill(hlf as u8);
            at += len;
            if at > line.len() {
                break;
            }
        }
        Some(out)
    }

    pub(super) fn f_diff_hlid(&mut self, lnum: i64, col: i64) -> i64 {
        if self.diff.get_mut().invalid {
            self.ex_diffupdate(false);
        }
        let flags = self.diffg.opts.flags;
        let mut dl = DiffLine::default();
        // Remember the results if using simple since it's recalculated per call. Otherwise just call diff_find_change() every time since
        // internally the result is cached internally.
        let cache_results = flags & ALL_INLINE_DIFF == 0;
        let lnum = lnum.max(0); // ignore type error in {lnum} arg
        let (prev_lnum, tick, fnum, prev_flags, mut change_start, mut change_end, mut hl) =
            self.diffg.hl_cache;
        if !cache_results
            || lnum != prev_lnum
            || tick != self.buf.changedtick
            || fnum != self.buf.id
            || flags != prev_flags
        {
            // New line, buffer, change: need to get the values.
            let (_, linestatus) = self.diff_check_ls(lnum);
            if linestatus < 0 {
                if linestatus == -1 {
                    change_start = MAXCOL;
                    change_end = -1;
                    if self.diff_find_change(lnum, &mut dl) {
                        hl = HLF_ADD; // added line
                    } else {
                        hl = HLF_CHD; // changed line
                        if !dl.changes.is_empty() && cache_results {
                            change_start = dl.changes[0].start[dl.bufidx];
                            change_end = dl.changes[0].end[dl.bufidx];
                        }
                    }
                } else {
                    hl = HLF_ADD; // added line
                }
            } else {
                hl = 0;
            }
            if cache_results {
                self.diffg.hl_cache = (
                    lnum,
                    self.buf.changedtick,
                    self.buf.id,
                    flags,
                    change_start,
                    change_end,
                    hl,
                );
            }
        }
        if hl == HLF_CHD || hl == HLF_TXD {
            let col = col - 1;
            if cache_results {
                hl = if col >= change_start && col < change_end {
                    HLF_TXD
                } else {
                    HLF_CHD
                };
            } else {
                hl = HLF_CHD;
                for c in &dl.changes {
                    let (added, s, e) = self.diff_change_parse(&dl, c);
                    if col >= s && col < e {
                        hl = if added { HLF_TXA } else { HLF_TXD };
                        break;
                    }
                    if col < s {
                        // the remaining changes are past this column and not relevant
                        break;
                    }
                }
            }
        }
        self.diff_flush();
        hl
    }
}

/// `diff_refine_inline_char_highlight`: blocks only apart by a few chars are merged.
fn refine_inline_char(blocks: &mut Vec<Block>, linemap: &[Vec<LineMap>; DB_COUNT], idx1: usize) {
    // Perform multiple passes so that newly merged blocks will now be long enough which may cause other previously unmerged gaps to be
    // merged as well.
    for _pass in 1..=4 {
        let (mut has_unmerged_gaps, mut has_merged_gaps) = (false, false);
        let mut dp = 0;
        while dp + 1 < blocks.len() {
            let lm = &linemap[idx1];
            let (a, n) = (&blocks[dp], &blocks[dp + 1]);
            // Only use first buffer to calculate the gap because the gap is unchanged text, which would be the same in all buffers.
            if a.lnum[idx1] + a.count[idx1] > lm.len() as i64 || n.lnum[idx1] > lm.len() as i64 {
                dp += 1;
                continue;
            }
            // If the gap occurs over different lines, don't consider it
            let (e1, e2) = (
                lm[(a.lnum[idx1] + a.count[idx1] - 1) as usize],
                lm[(n.lnum[idx1] - 1) as usize],
            );
            if e1.lineoff != e2.lineoff {
                dp += 1;
                continue;
            }
            let gap = n.lnum[idx1] - (a.lnum[idx1] + a.count[idx1]);
            if gap <= 3 {
                let max_df_count = (0..DB_COUNT)
                    .map(|i| a.count[i] + n.count[i])
                    .fold(0, i64::max);
                if max_df_count >= gap * 4 {
                    // Merge current block with the next one. Don't advance the pointer so we try the same merged block against the next one.
                    let n = n.clone();
                    for i in 0..DB_COUNT {
                        blocks[dp].count[i] = n.lnum[i] + n.count[i] - blocks[dp].lnum[i];
                    }
                    blocks.remove(dp + 1);
                    has_merged_gaps = true;
                    continue;
                }
                has_unmerged_gaps = true;
            }
            dp += 1;
        }
        if !has_unmerged_gaps || !has_merged_gaps {
            break;
        }
    }
}

/// `MAXLNUM`.
pub(super) const MAXLNUM: i64 = 0x7fff_ffff;
