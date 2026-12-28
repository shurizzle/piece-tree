//! Grapheme clusters: the unit of cursor columns (`Pos.1`) and of screen cells.
//!
//! Lines are scanned in spans: a run of ASCII bytes (each its own cluster) or one cluster. Text made
//! of chars that never join a neighbor of the same kind (ASCII but `\r`, Latin, Greek, Cyrillic, the
//! common CJK ranges) skips the segmentation tables; anything else goes through
//! `unicode-segmentation`. A long line also gets a `LineIndex`, so a conversion scans a few KiB.

use std::ops::Range;

use piece_tree::{Edit, Text};
use unicode_segmentation::{GraphemeCursor, UnicodeSegmentation};
use unicode_width::UnicodeWidthStr;

use super::render::cell_width;

/// Whether the char with lead byte `c0` (then `c1`, `c2`, or 0 past the string) is not "simple".
/// A simple char is one a boundary always separates from a neighbor of this kind: it is neither
/// `\r`, a mark that extends the cluster before it (Extend, SpacingMark, ZWJ), a prepended mark, a
/// regional indicator nor a Hangul jamo. The simple ones are those of the common scripts that hold
/// none of them: ASCII but `\r`; U+0080–U+02FF; Greek and Cyrillic but their combining marks;
/// Latin and Greek extended (U+1E00–U+1FFF); punctuation, symbols, arrows and dingbats (U+2000–U+2FFF)
/// but ZWNJ/ZWJ and the marks for symbols; CJK symbols, kana and extension A (U+3000–U+3FFF) but
/// the tone and voicing marks; ideographs; Yi, Lisu, Vai and Cyrillic extended up to its marks;
/// Hangul syllables; compatibility ideographs; fullwidth and halfwidth forms but the voicing marks.
/// Emoji count as not simple (they are 4 bytes). Continuation bytes give false. Decided on the bytes,
/// without decoding, so a block of positions can be tested at once (`run_end`).
/// `tests::simple_chars_are_their_own_clusters` checks every char this accepts.
#[inline(always)]
fn complex(c0: u8, c1: u8, c2: u8) -> bool {
    // Bitwise only, no branches, so `run_end` vectorizes it.
    let r = |c: u8, lo: u8, hi: u8| c.wrapping_sub(lo) <= hi - lo;
    // Not displayed as they are (`transchar`): the controls, U+0080-U+009F, U+200B-U+200F, U+202A-U+202E, U+2060-U+206F.
    let e2 = (c1 == 0x80) & ((c2 == 0x8C) | (c2 == 0x8D) | r(c2, 0x8B, 0x8F) | r(c2, 0xAA, 0xAE))
        | (c1 == 0x81) & r(c2, 0xA0, 0xAF)
        | (c1 == 0x83) & (c2 >= 0x90)
        | (c1 == 0xB3) & r(c2, 0xAF, 0xB1)
        | (c1 == 0xB5) & (c2 == 0xBF)
        | (c1 == 0xB7) & (c2 >= 0xA0);
    let e3 = (c1 == 0x80) & r(c2, 0xAA, 0xAF) | (c1 == 0x82) & r(c2, 0x99, 0x9A);
    let ef_simple = r(c1, 0xA4, 0xAB)
        | (c1 == 0xBC) & (c2 >= 0x81)
        | (c1 == 0xBD)
        | (c1 == 0xBE) & !r(c2, 0x9E, 0x9F)
        | (c1 == 0xBF) & (c2 <= 0xAF);
    ((c0 < 0x20) & (c0 != b'\t'))
        | (c0 == 0x7f)
        | (c0 == 0xC2) & (c1 < 0xA0)
        | r(c0, 0xC0, 0xC1)
        | (c0 == 0xCC)
        | (c0 == 0xCD) & (c1 < 0xB0)
        | (c0 == 0xD2) & r(c1, 0x83, 0x89)
        | (c0 == 0xD4) & (c1 >= 0xB0)
        | r(c0, 0xD5, 0xE0)
        | (c0 == 0xE1) & (c1 < 0xB8)
        | (c0 == 0xE2) & e2
        | (c0 == 0xE3) & e3
        | (c0 == 0xEA) & ((c1 == 0x99) & (c2 >= 0xAF) | r(c1, 0x9A, 0xAF))
        | (c0 == 0xED) & ((c1 > 0x9E) | (c1 == 0x9E) & (c2 > 0xA3))
        | (c0 == 0xEE)
        | (c0 == 0xEF) & !ef_simple
        | (c0 >= 0xF0)
}

/// Length of the char at `b[i]` (a lead byte) if it is simple (see `complex`), 0 otherwise.
#[inline]
fn simple(b: &[u8], i: usize) -> usize {
    let at = |k: usize| b.get(i + k).copied().unwrap_or(0);
    if complex(b[i], at(1), at(2)) {
        0
    } else {
        char_len(b[i])
    }
}

/// Tier 1 of `run_end`: the lead byte alone, a superset of `complex` (ASCII but `\r`, Latin, Greek,
/// Cyrillic, ideographs and Hangul E4–E9, EB, EC never match).
#[inline(always)]
fn maybe_lead(c: u8) -> bool {
    let never = (c.wrapping_sub(0xE4) <= 0x05)
        | (c == 0xEB)
        | (c == 0xEC)
        | (c.wrapping_sub(0xC3) <= 0x08)
        | (c.wrapping_sub(0xCE) <= 0x03);
    ((c < 0x20) & (c != b'\t')) | (c == 0x7f) | (c >= 0xC0) & !never
}

/// Tier 2 of `run_end`: a superset of `complex` deciding punctuation and kana (E2, E3) on their
/// bytes, other leads as `maybe_lead`.
#[inline(always)]
fn maybe_char(c: u8, c1: u8, c2: u8) -> bool {
    let e3 = (c == 0xE3)
        & ((c1 == 0x80) & (c2.wrapping_sub(0xAA) <= 0x05)
            | (c1 == 0x82) & (c2.wrapping_sub(0x99) <= 0x01));
    let e2 = (c == 0xE2)
        & ((c1 == 0x80) & (c2 >= 0x8B)
            | (c1 == 0x81) & (c2 >= 0xA0)
            | (c1 == 0x83) & (c2 >= 0x8C)
            | (c1 == 0xB3) & (c2 >= 0x8C)
            | (c1 == 0xB5) & (c2 >= 0x8C)
            | (c1 == 0xB7) & (c2 >= 0x8C));
    maybe_lead(c) & (c.wrapping_sub(0xE2) > 0x01) | e3 | e2
}

/// First byte in `j..lim` that is the lead of a non-simple char (`lim` when none). `j` is a char
/// boundary; `lim` is one too. Blocks of 32 positions are tested at once (vectorized: each position
/// looks at its byte and the next two, which continuation bytes never match), through cheaper
/// supersets of `complex` first.
pub(super) fn run_end(b: &[u8], mut j: usize, lim: usize) -> usize {
    const W: usize = 32;
    while j + W <= lim && j + W + 2 <= b.len() {
        let (x0, x1, x2) = (&b[j..j + W], &b[j + 1..j + W + 1], &b[j + 2..j + W + 2]);
        let mut lead = 0u8;
        for &c in x0 {
            lead |= u8::from(maybe_lead(c));
        }
        if lead != 0 {
            let mut maybe = 0u8;
            for k in 0..W {
                maybe |= u8::from(maybe_char(x0[k], x1[k], x2[k]));
            }
            if maybe != 0 {
                let mut any = 0u8;
                for k in 0..W {
                    any |= u8::from(complex(x0[k], x1[k], x2[k]));
                }
                if any != 0 {
                    break;
                }
            }
        }
        j += W;
    }
    while j < lim {
        let at = |k: usize| b.get(j + k).copied().unwrap_or(0);
        if complex(b[j], at(1), at(2)) {
            return j;
        }
        j += 1;
    }
    lim
}

/// Spans of `s` from byte `i` (a cluster boundary): `(start, end, n, run)`. A `run` is `n` chars
/// that are each a cluster (ASCII, or chars `simple` says never join their neighbors); any other
/// span is one cluster (`n == 1`).
pub(super) struct Spans<'a> {
    s: &'a str,
    i: usize,
    /// Runs stop here (a cut inside a run is a boundary); a cluster may end past it.
    limit: usize,
}

impl Iterator for Spans<'_> {
    type Item = (usize, usize, usize, bool);

    fn next(&mut self) -> Option<Self::Item> {
        let (s, i) = (self.s, self.i);
        let b = s.as_bytes();
        if i >= b.len() {
            return None;
        }
        let lim = self.limit.min(b.len()).max(i);
        let j = run_end(b, i, lim);
        let mut n = str_indices::chars::count(&s[i..j]);
        let mut j = j;
        // The run's last char may start a cluster with what follows (`e` + U+0301).
        if j < b.len() && n > 0 {
            j = s.floor_char_boundary(j - 1);
            n -= 1;
        }
        if n > 0 {
            self.i = j;
            return Some((i, j, n, true));
        }
        let e = arabic_extend(s, i, i + s[i..].graphemes(true).next().map_or(0, str::len));
        self.i = e;
        Some((i, e, 1, false))
    }
}

fn spans(s: &str) -> Spans<'_> {
    Spans {
        s,
        i: 0,
        limit: usize::MAX,
    }
}

/// Byte of the `k`-th char of a run `r` of `n` chars (ASCII when `n` is its length).
fn run_byte(r: &str, n: usize, k: usize) -> usize {
    if n == r.len() {
        k
    } else {
        str_indices::chars::to_byte_idx(r, k)
    }
}

/// Chars in run prefix `r` (ASCII when `ascii`).
fn run_chars(r: &str, ascii: bool) -> usize {
    if ascii {
        r.len()
    } else {
        str_indices::chars::count(r)
    }
}

/// Whether every byte of `b` is printable ASCII (a space to `~`): 32 bytes at a time with no early exit, which vectorizes, where a byte at
/// a time cost each key typed at the end of a line of 3000 chars a scan of its start (`feel_check`).
pub(super) fn printable_ascii(b: &[u8]) -> bool {
    let (chunks, rest) = b.as_chunks::<32>();
    let bad = |c: &[u8]| {
        c.iter().fold(0u8, |m, &x| {
            m | u8::from(x.wrapping_sub(b' ') > b'~' - b' ')
        })
    };
    chunks.iter().all(|c| bad(c) == 0) && bad(rest) == 0
}

/// Whether each byte of `b` is a cluster: ASCII joins nothing but CR LF. Two vectorized passes, where `spans` lays the run out and counts its
/// chars: the column of each key typed at the end of a line of 3000 chars was three times Neovim's time to type them (`feel_check`).
pub(super) fn ascii_clusters(b: &[u8]) -> bool {
    b.is_ascii() && memchr::memchr(b'\r', b).is_none()
}

/// Clusters in `s`.
pub(super) fn count(s: &str) -> usize {
    if ascii_clusters(s.as_bytes()) {
        return s.len();
    }
    spans(s).map(|(_, _, n, _)| n).sum()
}

/// Byte where cluster `col` of `s` starts; `s.len()` for `col` at or past the end.
pub(super) fn byte_of(s: &str, mut col: usize) -> usize {
    // Cluster `col` starts at byte `col` when the bytes up to it, and itself (which a mark could join to the one before), are ASCII.
    if ascii_clusters(&s.as_bytes()[..s.len().min(col.saturating_add(1))]) {
        return col.min(s.len());
    }
    for (a, b, n, _) in spans(s) {
        if col < n {
            return a + run_byte(&s[a..b], n, col);
        }
        col -= n;
    }
    s.len()
}

/// Column of the cluster holding byte `b` of `s` (the count of clusters ending at or before it).
pub(super) fn col_of(s: &str, b: usize) -> usize {
    locate(s, b).0
}

/// Column and start byte of the cluster holding byte `b` of `s`; `(count, len)` past the end.
pub(super) fn locate(s: &str, b: usize) -> (usize, usize) {
    let bytes = s.as_bytes();
    if ascii_clusters(&bytes[..s.len().min(b.saturating_add(1))]) {
        return if b < s.len() {
            (b, b)
        } else {
            (s.len(), s.len())
        };
    }
    let mut col = 0;
    for (start, end, n, run) in spans(s) {
        if end > b {
            if !run {
                return (col, start);
            }
            let c = s.floor_char_boundary(b);
            return (col + run_chars(&s[start..c], n == end - start), c);
        }
        col += n;
    }
    (col, s.len())
}

/// End of the cluster starting at byte `b` (a boundary, `b < s.len()`). Looks one char ahead in
/// the common case, so stepping through a line costs its length once.
pub(super) fn next(s: &str, b: usize) -> usize {
    let bytes = s.as_bytes();
    let n = simple(bytes, b);
    if n > 0 && (b + n == bytes.len() || simple(bytes, b + n) > 0) {
        return b + n;
    }
    arabic_extend(s, b, b + s[b..].graphemes(true).next().map_or(0, str::len))
}

/// The last cluster boundary before byte `b` (a char boundary, `b > 0`): the start of the cluster
/// ending at `b` when `b` is a boundary.
pub(super) fn prev(s: &str, b: usize) -> usize {
    let bytes = s.as_bytes();
    // A char that never joins its neighbor of the same kind is a cluster when the char before is one too.
    let c = s[..b].chars().next_back().map_or(0, char::len_utf8);
    let a = b - c;
    if simple(bytes, a) == c && (a == 0 || simple(bytes, s.floor_char_boundary(a - 1)) > 0) {
        return a;
    }
    let p = GraphemeCursor::new(b, s.len(), true)
        .prev_boundary(s, 0)
        .ok()
        .flatten()
        .unwrap_or(0);
    // A cluster that starts with an alef after a lone lam is the lam's (`arabic_combine`).
    if ARSHAPE.get()
        && p > 0
        && s[p..].starts_with(is_alef)
        && let Some(q) = GraphemeCursor::new(p, s.len(), true)
            .prev_boundary(s, 0)
            .ok()
            .flatten()
        && &s[q..p] == "\u{644}"
    {
        return q;
    }
    p
}

thread_local! {
    /// 'arabicshape' with 'termbidi' off: a lam and the alef after it are one cluster (`arabic_maycombine`).
    static ARSHAPE: std::cell::Cell<bool> = const { std::cell::Cell::new(true) };
}

pub(super) fn set_arshape(on: bool) {
    ARSHAPE.set(on);
}

/// The alefs a lam combines with (`arabic_maycombine`).
fn is_alef(c: char) -> bool {
    matches!(c, '\u{622}' | '\u{623}' | '\u{625}' | '\u{627}')
}

/// `arabic_combine`: the cluster `s[start..end]`, a lone lam, takes the cluster of the alef that follows it.
fn arabic_extend(s: &str, start: usize, end: usize) -> usize {
    if ARSHAPE.get() && &s[start..end] == "\u{644}" && s[end..].starts_with(is_alef) {
        return end + s[end..].graphemes(true).next().map_or(0, str::len);
    }
    end
}

/// The clusters of `s` in order.
pub(super) fn iter(s: &str) -> Clusters<'_> {
    Clusters {
        s,
        a: 0,
        b: s.len(),
        run: 0,
    }
}

/// Iterator over the clusters of a string, both ways (`iter`). Forward it keeps the end of the
/// current run of simple chars, so inside a run each cluster is one char, found from its lead byte.
pub(super) struct Clusters<'a> {
    s: &'a str,
    a: usize,
    b: usize,
    run: usize,
}

/// Bytes of the UTF-8 char whose lead byte is `c`.
fn char_len(c: u8) -> usize {
    match c {
        0..0xE0 => 1 + usize::from(c >= 0xC0),
        0xE0..0xF0 => 3,
        _ => 4,
    }
}

impl<'a> Iterator for Clusters<'a> {
    type Item = &'a str;

    #[inline]
    fn next(&mut self) -> Option<&'a str> {
        if self.a >= self.b {
            return None;
        }
        if self.a >= self.run {
            match (Spans {
                s: self.s,
                i: self.a,
                limit: self.b,
            })
            .next()
            {
                Some((_, e, _, true)) => self.run = e,
                Some((_, e, _, false)) => {
                    let g = &self.s[self.a..e.min(self.b)];
                    self.a = e.min(self.b);
                    return Some(g);
                }
                None => return None,
            }
        }
        let e = self.a + char_len(self.s.as_bytes()[self.a]);
        let g = &self.s[self.a..e];
        self.a = e;
        Some(g)
    }
}

impl DoubleEndedIterator for Clusters<'_> {
    fn next_back(&mut self) -> Option<Self::Item> {
        if self.a >= self.b {
            return None;
        }
        let p = prev(self.s, self.b).max(self.a);
        let g = &self.s[p..self.b];
        self.b = p;
        // A run found forward may reach past the new end.
        self.run = self.run.min(p);
        Some(g)
    }
}

thread_local! {
    /// The table of `setcellwidths()` (`cw_table`): ranges of chars, sorted, with the cells they take. Per thread: the editor is on
    /// one, and the tests that run side by side each have their own.
    static CELL_WIDTHS: std::cell::RefCell<Vec<(u32, u32, u8)>> = const { std::cell::RefCell::new(Vec::new()) };
    static CELL_WIDTHS_ON: std::cell::Cell<bool> = const { std::cell::Cell::new(false) };
}

/// Replaces the table of `setcellwidths()`; the old one.
pub(super) fn set_cell_widths(t: Vec<(u32, u32, u8)>) -> Vec<(u32, u32, u8)> {
    CELL_WIDTHS_ON.set(!t.is_empty());
    CELL_WIDTHS.replace(t)
}

thread_local! {
    /// 'ambiwidth' `double` and 'emoji' (`p_ambw`, `p_emoji`) for `utf_char2cells`.
    static AMBW_DOUBLE: std::cell::Cell<bool> = const { std::cell::Cell::new(false) };
    static EMOJI: std::cell::Cell<bool> = const { std::cell::Cell::new(true) };
}

/// Sets 'ambiwidth' `double` and 'emoji'; the old pair.
pub(super) fn set_widths(double: bool, emoji: bool) -> (bool, bool) {
    (AMBW_DOUBLE.replace(double), EMOJI.replace(emoji))
}

/// `utf_char2cells` past `cw_value` for a printable char that is not ASCII: 2 for a wide char, for one of ambiguous width
/// with 'ambiwidth' `double`, and with 'emoji' for an emoji from U+1F000 that is not ambiguous (`prop_is_emojilike`).
pub(super) fn uni_cells(c: char) -> usize {
    use unicode_width::UnicodeWidthChar;
    let ambiguous = || in_table(super::widths::AMBIGUOUS, c);
    if in_table(super::widths::WIDE, c) || (AMBW_DOUBLE.get() && ambiguous()) {
        return 2;
    }
    // A combining mark alone is 0 here (`graphemes::width` gives a cluster at least 1).
    if c.width() == Some(0) {
        return 0;
    }
    if EMOJI.get() && c >= '\u{1F000}' && !ambiguous() && emojilike(c) {
        return 2;
    }
    1
}

/// `prop_is_emojilike` of utf8proc: Extended_Pictographic or a regional indicator.
fn emojilike(c: char) -> bool {
    in_table(super::widths::EMOJILIKE, c)
}

fn in_table(t: &[(u32, u32)], c: char) -> bool {
    let n = c as u32;
    let i = t.partition_point(|r| r.1 < n);
    t.get(i).is_some_and(|r| r.0 <= n)
}

/// Whether 'emoji' is on (a VS16 after an emoji makes it wide: `utf_ClusterInfo`).
pub(super) fn emoji_on() -> bool {
    EMOJI.get()
}

/// The table of `setcellwidths()`.
pub(super) fn cell_widths() -> Vec<(u32, u32, u8)> {
    CELL_WIDTHS.with_borrow(Clone::clone)
}

/// `cw_value` of `utf_char2cells`: the cells the table of `setcellwidths()` gives a printable char; none when it has nothing for it.
#[inline]
pub(super) fn cell_override(c: char) -> Option<usize> {
    if !CELL_WIDTHS_ON.get() || (c as u32) < 0x80 || c.is_control() || transchar(c).is_some() {
        return None;
    }
    let n = c as u32;
    CELL_WIDTHS.with_borrow(|t| {
        let i = t.partition_point(|r| r.1 < n);
        t.get(i).filter(|r| r.0 <= n).map(|r| r.2 as usize)
    })
}

/// Screen cells of a cluster that is not a Tab: a single char by `cell_width`, a longer cluster by its
/// width; at least 1 (a lone combining mark is drawn on a space) and at most 2. A Tab is `size`'s.
pub(super) fn width(g: &str, ts: usize) -> usize {
    let mut it = g.chars();
    match (it.next(), it.next()) {
        (Some(c), None) => cell_width(c, ts).max(1),
        (None, _) => 0,
        // A char that is shown as `^A` or `<200b>` takes that many cells; what follows it adds none.
        (Some(c), Some(_)) if transchar(c).is_some() => cell_width(c, ts),
        // `utf_ClusterInfo`: an ASCII base is never made wide by what follows it (an emoji modifier after `x`).
        (Some(c), Some(_)) if c.is_ascii() => 1,
        // `utf_ptr2cells`: a cluster has the cells of its first char when the table of `setcellwidths()` names it.
        (Some(c), Some(d)) => cell_override(c).unwrap_or_else(|| {
            if c == '\u{644}' && is_alef(d) && ARSHAPE.get() {
                1
            } else {
                // `utf_ClusterInfo`: the cells of the first char; a VS16 after an emoji makes it wide only with 'emoji'.
                let base = super::render::cell_width(c, 1).clamp(1, 2);
                if !emoji_on() && emojilike(c) {
                    base
                } else {
                    g.width().max(base).clamp(1, 2)
                }
            }
        }),
    }
}

/// The tab stops of a buffer: every `ts` columns, or the list `vts` (`'vartabstop'`) with its last value repeating.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Tabs<'a> {
    pub ts: usize,
    pub vts: &'a [usize],
    /// 'list' without a `tab:` in 'listchars': a Tab is shown as `^I`, two cells wherever it is.
    pub ctrl: bool,
    /// 'list' with an `eol` in 'listchars': the char after the end of the line takes a cell, so a line that fills its last row needs another.
    pub eol: bool,
    /// The inline virtual text of the line (`virt_text_pos` `inline`), sorted by byte: the cells it adds to the char at its byte.
    pub inl: &'a [Inl],
    /// The extmark-conceal of the line under 'wrap', sorted by byte (`CharsizeArg.extconceal`): the cells it hides are not displayed vcols, and
    /// the vcols of `Cells` are displayed ones.
    pub conc: &'a [super::conceal::ExtSpan],
}

/// Inline virtual text at byte `byte` of a line: `left` cells of marks with `right_gravity` false and `right` of the ones with it
/// (`cur_text_width_left`, `cur_text_width_right` of `charsize_regular`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Inl {
    pub byte: usize,
    pub left: usize,
    pub right: usize,
}

impl Tabs<'_> {
    /// The inline cells before the char at byte `a` (`left`, `right`).
    pub fn virt_at(&self, a: usize) -> (usize, usize) {
        if self.inl.is_empty() {
            return (0, 0);
        }
        self.inl
            .iter()
            .filter(|i| i.byte == a)
            .fold((0, 0), |(l, r), i| (l + i.left, r + i.right))
    }

    /// Stops every `ts` columns.
    #[cfg(test)]
    pub fn every(ts: usize) -> Tabs<'static> {
        Tabs {
            ts,
            vts: &[],
            ctrl: false,
            eol: false,
            inl: &[],
            conc: &[],
        }
    }

    /// `tabstop_padding`: the cells a Tab takes at virtual column `vcol`, up to the next stop.
    pub fn pad(&self, vcol: usize) -> usize {
        if self.ctrl {
            return 2;
        }
        let Some(&last) = self.vts.last() else {
            let ts = self.ts.max(1);
            return ts - vcol % ts;
        };
        let mut tabcol = 0;
        for &stop in self.vts {
            tabcol += stop;
            if tabcol > vcol {
                return tabcol - vcol;
            }
        }
        last - (vcol - tabcol) % last
    }

    /// `tabstop_at`: the size of the tab interval right of `col` (with `left`, left of it): what a shift is when 'shiftwidth' is 0.
    pub fn at(&self, col: usize, left: bool) -> usize {
        if self.vts.is_empty() {
            return self.ts;
        }
        let mut tabcol = 0;
        for (i, &stop) in self.vts.iter().enumerate() {
            tabcol += stop;
            if tabcol > col {
                return if left && i == 0 {
                    col
                } else {
                    self.vts[i - usize::from(left)]
                };
            }
        }
        self.vts[self.vts.len() - 1]
    }

    /// `tabstop_start`: the column of the stop at or before `col`.
    pub fn start(&self, col: usize) -> usize {
        let Some(&last) = self.vts.last() else {
            return col - col % self.ts.max(1);
        };
        let mut tabcol = 0;
        for &stop in self.vts {
            tabcol += stop;
            if tabcol > col {
                return tabcol - stop;
            }
        }
        col - (col - tabcol % last) % last
    }

    /// `tabstop_fromto`: the tabs and spaces that fill the columns `start..end`, as `(tabs, spaces)`.
    pub fn fromto(&self, start: usize, end: usize) -> (usize, usize) {
        let mut spaces = end - start;
        let Some(&last) = self.vts.last() else {
            let ts = self.ts.max(1);
            let mut tabs = 0;
            let init = ts - start % ts;
            if spaces >= init {
                spaces -= init;
                tabs += 1;
            }
            return (tabs + spaces / ts, spaces % ts);
        };
        // The padding to the next stop.
        let (mut tabcol, mut t) = (0, 0);
        let mut padding = 0;
        while t < self.vts.len() {
            tabcol += self.vts[t];
            t += 1;
            if tabcol > start {
                padding = tabcol - start;
                break;
            }
        }
        if t == self.vts.len() && tabcol <= start {
            padding = last - (start - tabcol) % last;
        }
        // With less to fill than the padding no Tab fits.
        if spaces < padding {
            return (0, spaces);
        }
        let mut tabs = 1;
        spaces -= padding;
        // At least one Tab was used: see if more fit.
        while spaces != 0 && t < self.vts.len() {
            let stop = self.vts[t];
            t += 1;
            if spaces < stop {
                return (tabs, spaces);
            }
            tabs += 1;
            spaces -= stop;
        }
        (tabs + spaces / last, spaces % last)
    }
}

/// Where a window wraps: the cells of the first row of a line (`width1`) and of the rows after it (`width2`). They differ
/// with `'cpoptions'` `n` and a number column: the wrapped rows then use the cells under the number too (`win_col_off2`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Wrap {
    pub first: usize,
    pub rest: usize,
    /// The cells of 'showbreak': at the start of each row after the first. They are part of the virtual columns of the line.
    pub sbr: usize,
    /// 'linebreak' with the chars of 'breakat' (ASCII, a bit each): 0 for none.
    pub lbr: u128,
    /// 'breakindent': how much the rows after the first are indented (`briopt`), and the cells it gives this line (`bri_cells`, known once
    /// the line is: `resolve`).
    pub bri: Option<Bri>,
    pub bri_cells: usize,
    pub resolved: bool,
}

/// 'breakindentopt' and what the indent depends on besides the line.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Bri {
    pub shift: i32,
    pub min: i32,
    pub sbr: bool,
    pub list: i32,
    pub column: i32,
    /// The pattern of 'formatlistpat' (`flp::id`).
    pub flp: u32,
}

impl Wrap {
    /// A window that does not wrap: a line is one row.
    pub const NONE: Wrap = Wrap {
        first: usize::MAX,
        rest: usize::MAX,
        sbr: 0,
        lbr: 0,
        bri: None,
        bri_cells: 0,
        resolved: false,
    };

    pub const fn new(first: usize, rest: usize) -> Wrap {
        Wrap {
            first,
            rest,
            ..Wrap::NONE
        }
    }

    /// Without 'showbreak', 'linebreak' and 'breakindent' the cells of a line follow from its chars alone (the fast paths).
    pub const fn plain(self) -> bool {
        self.sbr == 0 && self.lbr == 0 && self.bri.is_none()
    }

    /// The cells at the start of the rows after the first: 'showbreak' and 'breakindent'.
    pub const fn head(self) -> usize {
        self.sbr + self.bri_cells
    }

    pub fn is_break(self, b: u8) -> bool {
        b < 128 && self.lbr & (1u128 << b) != 0
    }

    /// `get_breakindent_win`: the cells 'breakindent' adds to the rows after the first of `line`, given to the layout (once).
    pub fn resolve(self, line: &str, tabs: Tabs) -> Wrap {
        let Some(b) = self.bri.filter(|_| !self.resolved && !self.is_none()) else {
            return Wrap {
                resolved: true,
                ..self
            };
        };
        let off2 = (self.rest - self.first) as i64;
        let mut bri;
        let mut list_extra = 0;
        if b.column != 0 {
            bri = i64::from(b.column);
        } else {
            let mut indent = if tabs.ctrl {
                indent_no_ts(line)
            } else {
                indent_ts(line, tabs)
            } as i64;
            if b.list != 0
                && let Some((start, end)) = super::flp::find(b.flp, line)
            {
                if b.list > 0 {
                    list_extra = i64::from(b.list);
                } else {
                    indent = line[start..end].chars().fold(0, |x, c| {
                        x + if c == '\t' {
                            tabs.pad(x as usize) as i64
                        } else {
                            i64::from(cell_width(c, tabs.ts) as i32)
                        }
                    });
                }
            }
            bri = indent + i64::from(b.shift);
        }
        bri += off2;
        if b.list > 0 && b.column == 0 {
            bri += list_extra;
        }
        if b.sbr {
            bri -= self.sbr as i64;
        }
        let eff = self.rest as i64;
        bri = if bri < 0 {
            0
        } else if bri > eff - i64::from(b.min) {
            (eff - i64::from(b.min)).max(0)
        } else {
            bri
        };
        Wrap {
            bri_cells: bri as usize,
            resolved: true,
            ..self
        }
    }

    /// With the cells of 'showbreak' at the start of the rows after the first.
    pub const fn with_sbr(self, sbr: usize) -> Wrap {
        Wrap { sbr, ..self }
    }

    pub const fn with_lbr(self, lbr: u128) -> Wrap {
        Wrap { lbr, ..self }
    }

    pub const fn with_bri(self, bri: Option<Bri>) -> Wrap {
        Wrap { bri, ..self }
    }

    /// `charsize_regular` for 'showbreak': for a cluster of `size` cells at virtual column `vcol`, the cells of the text of
    /// 'showbreak' it skips because it starts in them (`head_prev`), and the ones that fall inside it where it goes over the end
    /// of a row (`head_mid`, once for each row it reaches).
    pub fn sbr_extra(self, vcol: usize, size: usize) -> (usize, usize) {
        if self.head() == 0 || self.is_none() || size == 0 {
            return (0, 0);
        }
        let s = self.head();
        // The place of the cluster in its row, and the width of the row.
        let (shift, wcol, width) = if vcol >= self.first {
            let wcol = (vcol - self.first) % self.rest;
            if wcol < s {
                (s - wcol, s, self.rest)
            } else {
                (0, wcol, self.rest)
            }
        } else {
            (0, vcol, self.first)
        };
        let mut mid = 0;
        if wcol + size > width {
            // (`prev_rem` is negative when 'showbreak' is wider than the row.)
            let prev_rem = width as i64 - wcol as i64;
            let room = self.rest.saturating_sub(s).max(1) as i64;
            mid = ((size as i64 - prev_rem + room - 1) / room) as usize * s;
        }
        (shift, mid)
    }

    /// The part of `head` that `getvcol` adds for a char that starts at or past the end of a row (`max_head_vcol` is -1 there, the cursor
    /// asked for): `charsize_regular` counts the cells of 'showbreak' the cursor has to go over (`(1 + (off - prev_rem) / width) * head_mid`),
    /// which is none when the char starts inside the row. `off` is the `>` a wide char leaves at the end of a row (`filler`).
    pub fn sbr_cursor_extra(self, vcol: usize, size: usize, filler: usize) -> usize {
        if self.head() == 0 || self.is_none() || size == 0 {
            return 0;
        }
        let s = self.head();
        let (shift, wcol, width) = if vcol >= self.first {
            let wcol = (vcol - self.first) % self.rest;
            if wcol < s {
                (s - wcol, s, self.rest)
            } else {
                (0, wcol, self.rest)
            }
        } else {
            (0, vcol, self.first)
        };
        let _ = shift;
        if wcol + size <= width {
            return 0;
        }
        let prev_rem = width as i64 - wcol as i64;
        let off = filler as i64;
        if off < prev_rem {
            return 0;
        }
        let room = self.rest.saturating_sub(s).max(1) as i64;
        let size = size as i64;
        let n = if size > off {
            1 + (off - prev_rem) / room
        } else {
            (off - prev_rem + room - 1) / room
        };
        usize::try_from(n).unwrap_or(0) * s
    }

    pub fn is_none(self) -> bool {
        self.first == usize::MAX
    }

    /// Row of a line that virtual column `vcol` is in.
    pub fn row_of(self, vcol: usize) -> usize {
        if vcol < self.first {
            0
        } else {
            1 + (vcol - self.first) / self.rest
        }
    }

    /// Virtual column row `k` starts at (`usize::MAX` when there is no such row).
    pub fn row_start(self, k: usize) -> usize {
        if k == 0 {
            0
        } else {
            (k - 1)
                .checked_mul(self.rest)
                .and_then(|n| n.checked_add(self.first))
                .unwrap_or(usize::MAX)
        }
    }

    /// Width of row `k`.
    pub fn row_width(self, k: usize) -> usize {
        if k == 0 { self.first } else { self.rest }
    }

    /// Whether `vcol` is the last cell of a row (`in_win_border`).
    pub fn at_border(self, vcol: usize) -> bool {
        if self.is_none() || vcol + 1 < self.first {
            false
        } else if vcol + 1 == self.first {
            true
        } else {
            (vcol - self.first) % self.rest == self.rest - 1
        }
    }
}

impl From<usize> for Wrap {
    fn from(w: usize) -> Wrap {
        Wrap {
            first: w,
            rest: w,
            ..Wrap::NONE
        }
    }
}

/// `(cells, head)` of a char of `cw` cells at virtual column `vcol` in a window that wraps at `w` (`Wrap::NONE` when it
/// does not): a double-width char that would start in the last cell of a row takes that cell as a filler (`head`) and is
/// drawn on the next row (`charsize_fast_impl`, `in_win_border`).
#[inline]
pub(super) fn fit(cw: usize, vcol: usize, w: Wrap) -> (usize, usize) {
    if cw == 2 && w.at_border(vcol) {
        (3, 1)
    } else {
        (cw, 0)
    }
}

/// `(cells, head)` of cluster `g` at virtual column `vcol` (`charsize`): a Tab by its stop, the others by `fit`.
pub(super) fn size(g: &str, vcol: usize, tabs: Tabs, w: Wrap) -> (usize, usize) {
    if g.starts_with('\t') {
        (tabs.pad(vcol), 0)
    } else if g.starts_with(|c: char| c.is_ascii_control()) {
        // `^A` is two ASCII cells: a row may end between them (only a multibyte wide char is moved to the next row).
        (width(g, tabs.ts), 0)
    } else {
        fit(width(g, tabs.ts), vcol, w)
    }
}

/// One cluster laid out by `Cells`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Cell {
    /// Bytes of the cluster in the line.
    pub a: usize,
    pub e: usize,
    /// Virtual column before the cluster, its cells (the head included), its head and the cells of the head that are the `>` a wide char
    /// leaves at the end of a row (the rest of the head are cells of 'showbreak').
    pub vcol: usize,
    pub cells: usize,
    pub head: usize,
    pub filler: usize,
    /// What `getvcol` adds to `head` when a char starts past the end of a row (`Wrap::sbr_cursor_extra`).
    pub chead: isize,
    /// The same when the cursor is not in Normal mode (it is before the inline text of the right gravity).
    pub chead_ins: isize,
    /// The cells of inline virtual text before the char (they are in `cells`): left and right gravity (`cur_text_width_left/right`).
    pub vleft: usize,
    pub vright: usize,
    /// The cells of the char itself, without the inline text before it, 'showbreak' and the filler (what the char is drawn on, at the end).
    pub own: usize,
    /// The cells 'linebreak' adds after it (`CharSize.tail`), and the ones of the char extmark-conceal hides (`CharSize.hidden`, not in `cells`).
    pub tail: usize,
    pub hidden: isize,
    /// It ends a run of 'breakat' chars followed by a word (`CharSize.linebreak`), even when the word fits and `tail` is 0.
    pub lbr: bool,
}

impl Cell {
    /// First cell the cluster itself is drawn on.
    pub fn start(&self) -> usize {
        self.vcol + self.head
    }

    /// The column `getvcol` calls the start of the cluster: the cursor is put there.
    pub fn cursor_start(&self) -> usize {
        (self.vcol + self.head).saturating_add_signed(self.chead)
    }

    /// `cursor_start` when the cursor is not in Normal mode.
    pub fn cursor_start_ins(&self) -> usize {
        (self.vcol + self.head).saturating_add_signed(self.chead_ins)
    }

    /// Virtual column after it.
    pub fn end(&self) -> usize {
        self.vcol + self.cells
    }
}

/// The clusters of a line with their cells, from byte `from` (a cluster boundary) at virtual column `vcol`.
pub(super) struct Cells<'a> {
    s: &'a str,
    spans: Spans<'a>,
    /// Bytes left of the run being read.
    run: Range<usize>,
    vcol: usize,
    tabs: Tabs<'a>,
    w: Wrap,
    /// `CharsizeArg.extconceal_off`: the cells extmark-conceal hid so far (`vcol` plus it is the raw vcol, where a Tab has its stop).
    off: isize,
}

/// The cells of `s` from byte `from` (a cluster boundary) at virtual column `vcol`; `w` is the wrap width
/// (`usize::MAX` without `wrap`). Runs of simple chars are read up to byte `limit` only (a cluster may end past
/// it), so a caller that stops early does not scan the rest of a long line.
pub(super) fn cells<'a>(
    s: &'a str,
    from: usize,
    vcol: usize,
    tabs: Tabs<'a>,
    w: Wrap,
    limit: usize,
) -> Cells<'a> {
    let w = w.resolve(s, tabs);
    Cells {
        s,
        spans: Spans {
            s,
            i: from,
            limit: s.ceil_char_boundary(limit.min(s.len())),
        },
        run: 0..0,
        vcol,
        tabs,
        w,
        off: 0,
    }
}

/// `cells` that goes on from a layout stopped at byte `from` with `off` cells hidden by extmark-conceal before it.
pub(super) fn cells_off<'a>(
    s: &'a str,
    from: usize,
    vcol: usize,
    off: isize,
    tabs: Tabs<'a>,
    w: Wrap,
    limit: usize,
) -> Cells<'a> {
    let mut c = cells(s, from, vcol, tabs, w, limit);
    c.off = off;
    c
}

impl Cells<'_> {
    /// `CharsizeArg.extconceal_off` after the clusters given so far.
    pub fn off(&self) -> isize {
        self.off
    }

    /// The raw vcol (the hidden cells counted) where a Tab gets its tab stop.
    fn raw_vcol(&self) -> usize {
        self.vcol.saturating_add_signed(self.off)
    }

    /// The cluster `a..e` of `cells` cells (and `filler` of them the `>` of a wide char at the end of a row) at the current column,
    /// with what 'showbreak' adds (`Wrap::sbr_extra`).
    #[inline]
    fn place(&mut self, a: usize, e: usize, cells: usize, filler: usize) -> Cell {
        let (vleft, vright) = self.tabs.virt_at(a);
        let virt = vleft + vright;
        // A wide char that comes after inline text is looked at where it is drawn: it may not fit the last cell of the row there.
        let (cells, filler) = if virt > 0 && filler == 0 && cells == 2 && !self.s[a..e].is_ascii() {
            fit(cells, self.vcol + virt, self.w)
        } else {
            (cells, filler)
        };
        // (A Tab starts after the text inserted before it: `charsize_regular` takes its padding again from there.)
        let own = if virt > 0 && self.s.as_bytes().get(a) == Some(&b'\t') && !self.tabs.ctrl {
            // (The cells of 'showbreak' of the rows the inline text goes over are in the column the Tab starts at.)
            let (s0, m0) = self.w.sbr_extra(self.vcol, virt);
            self.tabs.pad(self.raw_vcol() + s0 + virt + m0)
        } else {
            cells - filler
        };
        // The cells extmark-conceal hides of the char (`CharSize.hidden`), and the char 'linebreak' looks at: a replacement, not its source.
        let (mut own, mut filler, mut lbr_char, mut hidden) = (
            own,
            filler,
            if e == a + 1 {
                u32::from(self.s.as_bytes()[a])
            } else {
                0
            },
            0,
        );
        if !self.tabs.conc.is_empty() {
            let span = super::conceal::ext_span_at(self.tabs.conc, a);
            let tab = self.s.as_bytes()[a] == b'\t' && !self.tabs.ctrl;
            hidden = super::conceal::ext_hidden(
                self.tabs.conc,
                a,
                own,
                tab,
                self.tabs.ts,
                &mut self.off,
            );
            own = own.saturating_add_signed(-hidden);
            if let Some(sp) = span {
                let repl = sp.repl.filter(|_| sp.start == a);
                lbr_char = repl.map_or(0, u32::from);
                filler = usize::from(
                    repl.is_some_and(|c| cell_width(c, self.tabs.ts) == 2)
                        && self.w.at_border(self.vcol + virt),
                );
            }
        }
        let cells = own + virt + filler;
        // When "size" is 0, no new screen line is started.
        let (shift, mid) = if cells == 0 {
            (0, 0)
        } else {
            self.w.sbr_extra(self.vcol, cells)
        };
        let before_lbr = cells + shift + mid;
        let mut total = before_lbr;
        let mut lbr = false;
        if self.w.lbr != 0 && lbr_char != 0 && lbr_char < 128 && self.w.is_break(lbr_char as u8) {
            let t = self.linebreak_from(
                a,
                e,
                self.vcol,
                total,
                hidden,
                own.saturating_add_signed(hidden) + virt,
            );
            lbr = t.is_some();
            total = t.unwrap_or(total);
        }
        // (A wide char with its `>` has the 'showbreak' of the rows it goes over in `head`; `getvcol` counts only the first one when the char
        // does not fit a row after 'showbreak' either, hence a difference that is negative.)
        // (`virt_text_cursor_off`: the cursor is after the inline text of the left gravity, and in Normal mode after the other too.)
        let extra = |voff: usize| {
            if filler > 0 {
                self.w.sbr_cursor_extra(self.vcol, cells, filler + voff) as isize - mid as isize
            } else {
                self.w.sbr_cursor_extra(self.vcol, cells, voff) as isize
            }
        };
        let (chead, chead_ins) = (extra(vleft + vright), extra(vleft));
        let c = Cell {
            a,
            e,
            vcol: self.vcol,
            cells: total,
            head: if virt > 0 {
                shift
            } else {
                filler + shift + if filler > 0 { mid } else { 0 }
            },
            filler,
            chead,
            chead_ins,
            vleft,
            vright,
            own,
            tail: total - before_lbr,
            hidden,
            lbr,
        };
        self.vcol += c.cells;
        c
    }

    /// The `need_lbr` part of `charsize_regular` for the char at bytes `a..e`, at displayed vcol `vcol0`, with `total` cells so far, `hidden` of
    /// them hidden by extmark-conceal and `body` its raw cells: a char of 'breakat' that is followed by one that is not (and is not in the
    /// blanks the line starts with) takes the cells up to the end of the row when the word after it does not fit in the rest of the row. `None`
    /// where 'linebreak' is not needed here, else its cells (`total` when the word fits).
    fn linebreak_from(
        &self,
        a: usize,
        e: usize,
        vcol0: usize,
        total: usize,
        hidden: isize,
        body: usize,
    ) -> Option<usize> {
        let w = self.w;
        let (b, conc) = (self.s.as_bytes(), self.tabs.conc);
        if w.is_none() || w.first == 0 {
            return None;
        }
        // A byte hidden by extmark-conceal never reaches the screen, so the run of 'breakat' chars ends at the next displayed byte.
        let disp_byte = |p: usize| match super::conceal::ext_span_at(conc, p) {
            None => b[p],
            Some(sp) => sp
                .repl
                .filter(|_| sp.start == p)
                .map_or(0, |c| c.encode_utf8(&mut [0; 4]).as_bytes()[0]),
        };
        let mut p = e;
        let next_c = loop {
            if p >= b.len() {
                break 0;
            }
            if conc.is_empty() {
                break b[p];
            }
            let c = disp_byte(p);
            if c != 0 {
                break c;
            }
            p = next(self.s, p);
        };
        if w.is_break(next_c) {
            return None;
        }
        // 'linebreak' is only needed when not in leading whitespace.
        let lead = b.iter().position(|&c| !w.is_break(c)).unwrap_or(b.len());
        if a < lead {
            return None;
        }
        let (vcol, first, off2) = (vcol0 as i64, w.first as i64, (w.rest - w.first) as i64);
        let col_adj = total as i64 - 1;
        let mut colmax = first - col_adj;
        if vcol >= colmax {
            colmax += col_adj;
            let n = colmax + off2;
            if n > 0 {
                colmax += ((vcol + col_adj - colmax) / n + 1) * n - col_adj;
            }
        }
        // `win_chartabsize` of the char at `p`: the cells it has (a Tab its padding), nothing of 'showbreak' or 'linebreak'.
        let chartabsize = |ch: char, vcol: i64| -> i64 {
            (if ch == '\t' && !self.tabs.ctrl {
                self.tabs.pad(vcol.max(0) as usize)
            } else if ch == '\t' {
                2
            } else {
                cell_width(ch, self.tabs.ts)
            }) as i64
        };
        // Cells hidden since the previous Tab (see `CharSize.hidden`); measure from raw vcols once extmark-conceal separates them from displayed vcols.
        let mut lbr_off = self.off as i64;
        let mut use_raw = lbr_off != 0;
        // (`self.off` has the cells of this char already.)
        let mut raw_vcol2 = self.raw_vcol() as i64 - hidden as i64 + body as i64;
        let (mut vcol2, mut prev_break, mut pos) = (vcol, true, a);
        loop {
            pos += self.s[pos..].chars().next().map_or(1, char::len_utf8);
            let Some(&c0) = b.get(pos) else {
                return Some(total);
            };
            let ch = self.s[pos..].chars().next().unwrap_or('\0');
            let mut c = u32::from(c0);
            let (vl, vr) = self.tabs.virt_at(pos);
            let virt = (vl + vr) as i64;
            let tab = ch == '\t' && !self.tabs.ctrl;
            // Size at the raw vcol (where Tabs get their tab stops), and the size this walk counts.
            let raw_w = if conc.is_empty() {
                0
            } else if tab {
                self.tabs.pad((raw_vcol2 + virt) as usize) as i64
            } else {
                chartabsize(ch, raw_vcol2)
            };
            let mut wd = if use_raw {
                raw_w
            } else {
                chartabsize(ch, vcol2 + virt)
            };
            let span = super::conceal::ext_span_at(conc, pos);
            let mut lh = match span {
                None => 0,
                Some(sp) => match sp.repl.filter(|_| sp.start == pos) {
                    Some(r) => wd - cell_width(r, self.tabs.ts) as i64,
                    None => wd,
                },
            };
            // From the first hidden cell on, size at raw vcols, so a later Tab counts what it absorbs.
            if !use_raw && lh != 0 {
                use_raw = true;
                if tab {
                    lh += raw_w - wd;
                    wd = raw_w;
                }
            }
            if use_raw && tab && span.is_none() {
                lh = (-lbr_off).min(wd - 1);
            }
            lbr_off += lh;
            raw_vcol2 += raw_w + virt;
            // A fully hidden char takes no cell: it neither ends nor widens the word.
            if wd == lh && virt == 0 {
                continue;
            }
            // A replacement, not its source, decides whether this is a break char.
            if let Some(r) = span.and_then(|sp| sp.repl.filter(|_| sp.start == pos)) {
                c = u32::from(r);
            }
            let is_break = c < 128 && w.is_break(c as u8);
            // The word ends where the next one starts, after break chars.
            if !is_break && prev_break && vcol2 != vcol {
                return Some(total);
            }
            prev_break = is_break;
            vcol2 += wd + virt - lh;
            if vcol2 >= colmax {
                return Some((colmax - vcol + col_adj).max(0) as usize);
            }
        }
    }
}

impl Iterator for Cells<'_> {
    type Item = Cell;

    #[inline]
    fn next(&mut self) -> Option<Cell> {
        if self.run.start >= self.run.end {
            let (a, e, _, run) = self.spans.next()?;
            if !run {
                let (cells, filler) = if self.off != 0 && self.s.as_bytes()[a] == b'\t' {
                    (self.tabs.pad(self.raw_vcol()), 0)
                } else {
                    size(&self.s[a..e], self.vcol, self.tabs, self.w)
                };
                return Some(self.place(a, e, cells, filler));
            }
            self.run = a..e;
        }
        let a = self.run.start;
        let ch = self.s[a..].chars().next().expect("a char");
        let e = a + ch.len_utf8();
        let (cells, filler) = if ch == '\t' {
            (self.tabs.pad(self.raw_vcol()), 0)
        } else {
            fit(cell_width(ch, self.tabs.ts).max(1), self.vcol, self.w)
        };
        self.run.start = e;
        Some(self.place(a, e, cells, filler))
    }
}

/// `indent_size_ts`: the cells of the blanks a line starts with.
fn indent_ts(line: &str, tabs: Tabs) -> usize {
    line.bytes()
        .take_while(|&b| b == b' ' || b == b'\t')
        .fold(0, |x, b| x + if b == b'\t' { tabs.pad(x) } else { 1 })
}

/// `indent_size_no_ts`: the same where a Tab is the two cells of `^I`.
fn indent_no_ts(line: &str) -> usize {
    line.bytes()
        .take_while(|&b| b == b' ' || b == b'\t')
        .map(|b| if b == b'\t' { 2 } else { 1 })
        .sum()
}

/// `(start, end)` virtual columns of the cells of the first cluster after `col` clusters of `s`
/// (`getvcol`'s start and end + 1): past the last cluster the cell of the line end, one wide.
pub(super) fn cell_range(s: &str, col: usize, tabs: Tabs, w: Wrap) -> (usize, usize) {
    let (a, e, ..) = cell_range_inl(s, col, tabs, w, true);
    (a, e)
}

/// `cell_range` with the cells of inline virtual text at the cluster (left and right gravity) and whether the cluster is the end of the
/// line (`getvcol`: `cur_text_width_left`, `cur_text_width_right`, `on_NUL`).
pub(super) fn cell_range_inl(
    s: &str,
    col: usize,
    tabs: Tabs,
    w: Wrap,
    normal: bool,
) -> (usize, usize, usize, usize, bool) {
    // Printable ASCII up to the char after `col` (which a mark or a variation selector would join to it): a cell per byte, in one vectorized
    // pass where `spans` lays the run out and counts its chars (the cursor of each key typed at the end of a long line).
    if tabs.inl.is_empty()
        && tabs.conc.is_empty()
        && w.plain()
        && printable_ascii(&s.as_bytes()[..s.len().min(col.saturating_add(2))])
    {
        return if col < s.len() {
            (col, col + 1, 0, 0, false)
        } else {
            (s.len(), s.len() + 1, 0, 0, true)
        };
    }
    let (mut vcol, mut left) = (0, col);
    // (Extmark-conceal carries the hidden cells from the start of the line: one pass.)
    if !tabs.conc.is_empty() {
        for c in cells(s, 0, 0, tabs, w, usize::MAX) {
            if left == 0 {
                return (
                    if normal {
                        c.cursor_start()
                    } else {
                        c.cursor_start_ins()
                    },
                    c.end(),
                    c.vleft,
                    c.vright,
                    false,
                );
            }
            (vcol, left) = (c.end(), left - 1);
        }
        let (vl, vr) = tabs.virt_at(s.len());
        return (vcol, vcol + 1 + vl + vr, vl, vr, true);
    }
    for (a, e, n, run) in spans(s) {
        let r = &s[a..e];
        // ASCII without a Tab: a cell per char, nothing to look at.
        if tabs.inl.is_empty()
            && run
            && w.plain()
            && n == r.len()
            && memchr::memchr(b'\t', r.as_bytes()).is_none()
        {
            if left < n {
                return (vcol + left, vcol + left + 1, 0, 0, false);
            }
            (vcol, left) = (vcol + n, left - n);
            continue;
        }
        // (From the whole line: 'linebreak' looks at the word after a blank, 'breakindent' at the start of the line.)
        for c in cells(s, a, vcol, tabs, w, e) {
            if c.a >= e {
                break;
            }
            if left == 0 {
                return (
                    if normal {
                        c.cursor_start()
                    } else {
                        c.cursor_start_ins()
                    },
                    c.end(),
                    c.vleft,
                    c.vright,
                    false,
                );
            }
            (vcol, left) = (c.end(), left - 1);
        }
    }
    // The cell of the line end, and the virtual text there.
    let (vl, vr) = tabs.virt_at(s.len());
    (vcol, vcol + 1 + vl + vr, vl, vr, true)
}

/// Index of the cluster of `s` (laid out from `vcol`) whose cells hold virtual column `target`; the cluster
/// count when `target` is past the end.
pub(super) fn col_at_vcol(s: &str, vcol: usize, tabs: Tabs, w: Wrap, target: usize) -> usize {
    let mut n = 0;
    for c in cells(s, 0, vcol, tabs, w, usize::MAX) {
        if c.end() > target {
            return n;
        }
        n += 1;
    }
    n
}

/// `col_at_vcol` for the clusters of `s` from byte `from` on (a row of a line), laid out from `vcol`: the line is all of `s` so that
/// 'linebreak' and 'breakindent' see it.
pub(super) fn col_at_vcol_from(
    s: &str,
    from: usize,
    vcol: usize,
    tabs: Tabs,
    w: Wrap,
    target: usize,
) -> usize {
    let mut n = 0;
    for c in cells(s, from, vcol, tabs, w, usize::MAX) {
        if c.end() > target {
            return n;
        }
        n += 1;
    }
    n
}

/// Virtual column where cluster `col` of `s` starts.
#[cfg(test)]
pub(super) fn screen_col(s: &str, col: usize, tabs: Tabs, w: Wrap) -> usize {
    cell_range(s, col, tabs, w).0
}

/// Lines at least this long (bytes) get a `LineIndex`; shorter ones are scanned whole.
pub(super) const INDEXED: usize = 4096;

/// Bytes between two checkpoints of a `LineIndex`.
const STEP: usize = 4096;

/// Bytes past the last span trusted in a window of a longer line: a span is only certain once the
/// next char is known, and a cluster this long is not expected.
const MARGIN: usize = 64;

/// Columns of one long line of one text version: checkpoints `(byte, column)` on cluster boundaries
/// about `STEP` bytes apart, so a conversion scans one window (a slice, copied only when it spans
/// pieces). An edit inside the line rescans from the checkpoint before it to the first checkpoint
/// after it that is still a boundary (`update`), so typing in a huge line costs the window.
pub(super) struct LineIndex {
    text: Text,
    line: usize,
    /// Byte offset of the line in `text`, and its length.
    start: usize,
    len: usize,
    count: usize,
    /// The first is `(0, 0)`; bytes and columns increase.
    marks: Vec<(usize, usize)>,
}

impl LineIndex {
    pub fn build(text: &Text, line: usize) -> Self {
        let start = text.line_to_offset(line);
        let s = text.line(line);
        let mut ix = Self {
            text: text.clone(),
            line,
            start,
            len: s.len(),
            count: 0,
            marks: vec![(0, 0)],
        };
        ix.count = ix.scan(&s, 0, 0, s.len());
        ix
    }

    /// Whether this indexes `line` of `text`.
    pub fn is(&self, text: &Text, line: usize) -> bool {
        self.line == line && self.text.ptr_eq(text)
    }

    /// Whether this indexes a line of `text`.
    pub fn is_of(&self, text: &Text) -> bool {
        self.text.ptr_eq(text)
    }

    pub fn count(&self) -> usize {
        self.count
    }

    /// Lays clusters of `s` (line bytes from `from`, a boundary of column `col`) out until byte
    /// `until` (relative to the line), adding checkpoints; returns the column reached. Every span
    /// of `s` is certain: `s` ends at a boundary.
    fn scan(&mut self, s: &str, from: usize, mut col: usize, until: usize) -> usize {
        for (a, b, n, run) in spans(s) {
            if from + a >= until {
                break;
            }
            self.mark_span(&s[a..b], from + a, n, run, col);
            col += n;
        }
        col
    }

    /// Adds the checkpoints falling in span `r` (at line byte `a`, column `col`, `n` clusters).
    /// Inside a run every char boundary is a cluster boundary.
    fn mark_span(&mut self, r: &str, a: usize, n: usize, run: bool, col: usize) {
        let last = self.marks.last().expect("the first mark").0;
        if !run {
            if a >= last + STEP {
                self.marks.push((a, col));
            }
            return;
        }
        let ascii = n == r.len();
        let (mut q, mut c) = (a, col);
        let mut p = (last + STEP).max(a);
        while p < a + r.len() {
            let to = a + r.floor_char_boundary(p - a);
            c += run_chars(&r[q - a..to - a], ascii);
            q = to;
            if q > self.marks.last().expect("the first mark").0 {
                self.marks.push((q, c));
            }
            p = q + STEP;
        }
    }

    /// Line bytes between checkpoint `k` and the next one (or the line end), and the checkpoint.
    fn window(&self, k: usize) -> (std::borrow::Cow<'_, str>, (usize, usize)) {
        let m = self.marks[k];
        let end = self.marks.get(k + 1).map_or(self.len, |n| n.0);
        (self.text.slice(self.start + m.0..self.start + end), m)
    }

    /// Byte (in the line) where cluster `col` starts; the line length past the end.
    pub fn byte_of(&self, col: usize) -> usize {
        if col >= self.count {
            return self.len;
        }
        let k = self.marks.partition_point(|m| m.1 <= col) - 1;
        let (w, (b0, c0)) = self.window(k);
        b0 + byte_of(&w, col - c0)
    }

    /// Column of the cluster holding byte `b` of the line; the count past the end.
    pub fn col_of(&self, b: usize) -> usize {
        if b >= self.len {
            return self.count;
        }
        let k = self.marks.partition_point(|m| m.0 <= b) - 1;
        let (w, (b0, c0)) = self.window(k);
        c0 + col_of(&w, b - b0)
    }

    /// Follows the edits of one `Document` call (applied in order) to `new`. False when the index no
    /// longer describes a line of `new` the same way (the caller drops it).
    pub fn update(&mut self, edits: &[Edit], new: &Text) -> bool {
        let Some((at, old, new_len)) = cover(edits) else {
            return true;
        };
        let (s, end) = (self.start, self.start + self.len);
        if at > end {
            // After the line end and its line break.
        } else if at + old < s {
            // Before the line break ending the previous line: the line moves.
            self.start = s + new_len - old;
            self.line = new.offset_to_line(self.start);
            if new.line_to_offset(self.line) != self.start {
                return false;
            }
        } else if at >= s && at + old <= end {
            let has_nl = |t: &Text, r: Range<usize>| super::newlines_in(t, r) > 0;
            if has_nl(&self.text, at..at + old) || has_nl(new, at..at + new_len) {
                return false;
            }
            self.rescan(at - s, old, new_len, new);
        } else {
            return false;
        }
        self.text = new.clone();
        true
    }

    /// Lays the line out again after `old` bytes at line byte `a` became `new_len` bytes in `new`,
    /// from the checkpoint before the change to the first later checkpoint found again as a boundary.
    fn rescan(&mut self, a: usize, old: usize, new_len: usize, new: &Text) {
        let keep = self.marks.partition_point(|m| m.0 < a).max(1);
        let tail: Vec<(usize, usize)> = self
            .marks
            .iter()
            .filter(|m| m.0 > a + old)
            .map(|&(b, c)| (b + new_len - old, c))
            .collect();
        let (old_count, len) = (self.count, self.len + new_len - old);
        self.marks.truncate(keep);
        (self.len, self.text) = (len, new.clone());
        let (mut p, mut col) = self.marks[keep - 1];
        let mut ti = 0;
        let mut size = STEP;
        while p < len {
            // The window ends past the next checkpoint to find, or at the line end.
            let target = tail.get(ti).map_or(len, |t| t.0);
            let we = new.floor_char_boundary(self.start + (target.max(p + size) + MARGIN).min(len))
                - self.start;
            let w = new.slice(self.start + p..self.start + we);
            let trusted = if we == len { len } else { we - MARGIN };
            let mut stop = None;
            for (x, y, mut n, run) in spans(&w) {
                let (x, mut y) = (p + x, p + y);
                let ascii = run && n == y - x;
                if y > trusted && we < len {
                    // Inside a run every char boundary is a cluster boundary: keep its trusted part.
                    let t = x + w[x - p..y - p].floor_char_boundary(trusted.saturating_sub(x));
                    if !run || t <= x {
                        stop = Some((x, col));
                        break;
                    }
                    n = run_chars(&w[x - p..t - p], ascii);
                    y = t;
                    stop = Some((y, col + n));
                }
                while tail.get(ti).is_some_and(|t| t.0 < x) {
                    ti += 1;
                }
                // Back on an old checkpoint: the rest of the line is laid out as before.
                if let Some(&(tb, tc)) = tail.get(ti)
                    && (tb == x || (run && tb < y))
                {
                    let land = col + run_chars(&w[x - p..tb - p], ascii);
                    let base = self.marks.last().expect("the first mark").0;
                    self.marks.extend(
                        tail[ti..]
                            .iter()
                            .filter(|m| m.0 > base)
                            .map(|&(b, c)| (b, land + c - tc)),
                    );
                    self.count = land + old_count - tc;
                    return;
                }
                self.mark_span(&w[x - p..y - p], x, n, run, col);
                col += n;
                if stop.is_some() {
                    break;
                }
            }
            match stop {
                Some((x, c)) => {
                    // `x` is a boundary: continue from it with a larger window if no progress was made.
                    if x == p {
                        size *= 2;
                    }
                    (p, col) = (x, c);
                }
                None => p = we,
            }
        }
        self.count = col;
    }
}

/// One edit covering a list of edits applied in order: `(start, old length, new length)`, the
/// old range in the text before them and the new one in the text after.
fn cover(edits: &[Edit]) -> Option<(usize, usize, usize)> {
    let (first, rest) = edits.split_first()?;
    let (mut at, mut old, mut new) = (first.start, first.old_len, first.new_len);
    for e in rest {
        let lo = at.min(e.start);
        // The end in the current text, before `e`: past both ranges.
        let hi = (at + new).max(e.start + e.old_len);
        // Bytes past the covered range are unchanged, so the old end is `hi` shifted back.
        let old_end = hi + old - new;
        (at, old, new) = (lo, old_end - lo, hi + e.new_len - e.old_len - lo);
    }
    Some((at, old, new))
}

/// `mb_string2cells`: the cells the text takes, a Tab counted as one (the register width of a block).
pub(super) fn count_cells(s: &str) -> usize {
    iter(s)
        .map(|g| {
            if g.starts_with(|c: char| c.is_ascii()) {
                1
            } else {
                width(g, 1)
            }
        })
        .sum()
}

/// `utf_printable`: whether a char of U+0100 and above is shown as it is.
pub(super) fn utf_printable(c: u32) -> bool {
    !matches!(c, 0x070f | 0x180b..=0x180e | 0x200b..=0x200f | 0x202a..=0x202e | 0x2060..=0x206f | 0xd800..=0xdfff | 0xfeff | 0xfff9..=0xfffb | 0xfffe..=0xffff)
}

thread_local! {
    static UHEX: std::cell::Cell<bool> = const { std::cell::Cell::new(false) };
}

/// 'display' has `uhex`: the chars that are not printable are `<xx>`, not `^X`.
pub(super) fn set_uhex(on: bool) {
    UHEX.set(on);
}

pub(super) fn uhex() -> bool {
    UHEX.get()
}

/// `transchar`: how a char that is not shown as it is gets drawn: `^A` for a control, `^?` for DEL, `<80>` for U+0080-U+009F
/// and `<200b>` for the chars `utf_printable` refuses. Each char of the text is a cell. A Tab is not one of them (`size`).
pub(super) fn transchar(c: char) -> Option<String> {
    let n = c as u32;
    match n {
        0x09 => None,
        0..0x20 | 0x7f if UHEX.get() => Some(format!("<{n:02x}>")),
        0..0x20 => Some(format!("^{}", (n as u8 + b'@') as char)),
        0x7f => Some("^?".into()),
        0x80..0xa0 => Some(format!("<{n:02x}>")),
        _ if let Some(b) = super::script::bytestr::raw_byte(c) => Some(format!("<{b:02x}>")),
        0x100.. if !utf_printable(n) => Some(format!("<{n:04x}>")),
        _ => None,
    }
}

/// `transstr(s, true)` (status lines and status columns): as `transstr`, and a Tab is `^I` too.
pub(super) fn transstr_untab(s: &str) -> String {
    if s.bytes().all(|b| (0x20..0x7f).contains(&b)) {
        return s.to_owned();
    }
    let mut out = String::with_capacity(s.len());
    for c in s.chars() {
        match c {
            '\t' => out.push_str("^I"),
            _ => match transchar(c) {
                Some(t) => out.push_str(&t),
                None => out.push(c),
            },
        }
    }
    out
}

/// `transstr`: the text with each char as `transchar` draws it (printable ASCII is copied as it is, with no look at each char).
pub(super) fn transstr(s: &str) -> String {
    if printable_ascii(s.as_bytes()) {
        return s.to_owned();
    }
    let mut out = String::with_capacity(s.len());
    for c in s.chars() {
        match transchar(c) {
            Some(t) => out.push_str(&t),
            None => out.push(c),
        }
    }
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Chars that exercise every rule: CR LF, combining marks, ZWJ emoji, regional indicators,
    /// Hangul jamo and syllables, a prepend mark, CJK, kana and its voiced mark, tabs.
    const ALPHABET: &[&str] = &[
        "a",
        " ",
        "\t",
        "\r",
        "\n",
        "e",
        "\u{301}",
        "\u{200d}",
        "\u{1f468}",
        "\u{1f1ee}",
        "\u{1f1f9}",
        "\u{1100}",
        "\u{1161}",
        "\u{11a8}",
        "\u{ac00}",
        "\u{0600}",
        "\u{65e5}",
        "\u{30c6}",
        "\u{3099}",
        "\u{fe0f}",
        "\u{0915}",
        "\u{094d}",
    ];

    fn random(seed: &mut u64, len: usize) -> String {
        (0..len)
            .map(|_| {
                *seed = seed
                    .wrapping_mul(6364136223846793005)
                    .wrapping_add(1442695040888963407);
                ALPHABET[(*seed >> 33) as usize % ALPHABET.len()]
            })
            .collect()
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn spans_agree_with_unicode_segmentation() {
        let mut seed = 7;
        for len in (0..400).map(|i| i % 40) {
            let s = random(&mut seed, len);
            let starts: Vec<usize> = s.grapheme_indices(true).map(|(i, _)| i).collect();
            assert_eq!(count(&s), starts.len(), "{s:?}");
            for (col, &b) in starts.iter().enumerate() {
                assert_eq!(byte_of(&s, col), b, "{s:?} {col}");
                assert_eq!(col_of(&s, b), col, "{s:?} {b}");
                let end = starts.get(col + 1).copied().unwrap_or(s.len());
                assert_eq!(next(&s, b), end, "{s:?} {b}");
                assert_eq!(prev(&s, end), b, "{s:?} {end}");
                // Inside a cluster the column is the cluster's.
                for m in (b..end).filter(|&m| s.is_char_boundary(m)) {
                    assert_eq!(locate(&s, m), (col, b), "{s:?} {m}");
                }
            }
            assert_eq!(byte_of(&s, starts.len()), s.len());
            assert_eq!(col_of(&s, s.len()), starts.len());
            let want: Vec<&str> = s.graphemes(true).collect();
            assert_eq!(iter(&s).collect::<Vec<_>>(), want, "{s:?}");
            assert_eq!(
                iter(&s).rev().collect::<Vec<_>>(),
                want.iter().rev().copied().collect::<Vec<_>>(),
                "{s:?}"
            );
            // Alternating ends meet in the middle without skipping or repeating a cluster.
            let (mut it, mut front, mut back) = (iter(&s), Vec::new(), Vec::new());
            for k in 0.. {
                let g = if k % 3 == 0 {
                    it.next_back().inspect(|&g| back.push(g))
                } else {
                    it.next().inspect(|&g| front.push(g))
                };
                if g.is_none() {
                    break;
                }
            }
            front.extend(back.into_iter().rev());
            assert_eq!(front, want, "{s:?}");
            let cells: usize = cells(&s, 0, 0, Tabs::every(4), Wrap::NONE, usize::MAX)
                .map(|c| c.cells)
                .sum();
            assert_eq!(
                screen_col(&s, starts.len(), Tabs::every(4), Wrap::NONE),
                cells,
                "{s:?}"
            );
        }
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn printable_ascii_is_a_space_to_a_tilde_in_every_place() {
        for len in [0, 1, 31, 32, 33, 64, 70] {
            let s = vec![b'a'; len];
            assert!(printable_ascii(&s));
            for at in 0..len {
                for bad in [0x1f, 0x7f, 0x80, 0xff, 0x00] {
                    let mut t = s.clone();
                    t[at] = bad;
                    assert!(!printable_ascii(&t), "len {len} at {at} {bad:#x}");
                }
                for good in *b" ~" {
                    let mut t = s.clone();
                    t[at] = good;
                    assert!(printable_ascii(&t), "len {len} at {at} {good:#x}");
                }
            }
        }
    }

    /// Mostly ASCII, where `count`, `byte_of` and `locate` take each byte for a cluster up to what they look at: a CR, a CR LF, a
    /// control, a mark that joins the ASCII char before it, a wide char, at every place.
    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn ascii_text_is_cut_into_clusters_as_unicode_segmentation_cuts_it() {
        let mut seed = 5u64;
        let mut rnd = |n: usize| {
            seed = seed
                .wrapping_mul(6364136223846793005)
                .wrapping_add(1442695040888963407);
            (seed >> 33) as usize % n
        };
        let odd = [
            "\r", "\r\n", "\n", "\u{1}", "\u{7f}", "\u{301}", "\u{65e5}", "\t",
        ];
        for len in 0..60 {
            for _ in 0..12 {
                let mut s: String = (0..len).map(|_| char::from(b'a' + rnd(26) as u8)).collect();
                if len > 0 && rnd(4) != 0 {
                    let at = rnd(len + 1);
                    s.insert_str(at, odd[rnd(odd.len())]);
                }
                let starts: Vec<usize> = s.grapheme_indices(true).map(|(i, _)| i).collect();
                assert_eq!(count(&s), starts.len(), "{s:?}");
                for (col, &b) in starts.iter().enumerate() {
                    assert_eq!(byte_of(&s, col), b, "{s:?} {col}");
                    let end = starts.get(col + 1).copied().unwrap_or(s.len());
                    for m in (b..end).filter(|&m| s.is_char_boundary(m)) {
                        assert_eq!(locate(&s, m), (col, b), "{s:?} {m}");
                    }
                }
                for past in [starts.len(), starts.len() + 1, usize::MAX] {
                    assert_eq!(byte_of(&s, past), s.len(), "{s:?} {past}");
                }
                for past in [s.len(), s.len() + 1, usize::MAX] {
                    assert_eq!(locate(&s, past), (starts.len(), s.len()), "{s:?} {past}");
                }
            }
        }
    }

    /// The cells of the cursor in mostly ASCII text are those the layout of its clusters gives: a Tab, a control, a mark or a variation
    /// selector after an ASCII char, a wide char, at every place; with and without 'showbreak'.
    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn cursor_cells_of_ascii_text_are_those_of_its_clusters() {
        let slow = |s: &str, col: usize, tabs: Tabs, w: Wrap, normal: bool| {
            let (mut vcol, mut left) = (0, col);
            for c in cells(s, 0, 0, tabs, w, usize::MAX) {
                if left == 0 {
                    return (
                        if normal {
                            c.cursor_start()
                        } else {
                            c.cursor_start_ins()
                        },
                        c.end(),
                        c.vleft,
                        c.vright,
                        false,
                    );
                }
                (vcol, left) = (c.end(), left - 1);
            }
            (vcol, vcol + 1, 0, 0, true)
        };
        let mut seed = 9u64;
        let mut rnd = |n: usize| {
            seed = seed
                .wrapping_mul(6364136223846793005)
                .wrapping_add(1442695040888963407);
            (seed >> 33) as usize % n
        };
        let odd = [
            "\t", "\u{1}", "\u{7f}", "\u{301}", "\u{fe0f}", "\u{65e5}", "\r\n", "\u{200d}",
        ];
        for w in [Wrap::NONE, Wrap::new(7, 7), Wrap::new(7, 7).with_sbr(2)] {
            for len in 0..40 {
                for _ in 0..8 {
                    let mut s: String =
                        (0..len).map(|_| char::from(b' ' + rnd(95) as u8)).collect();
                    if rnd(3) != 0 {
                        let at = rnd(len + 1);
                        s.insert_str(at, odd[rnd(odd.len())]);
                    }
                    for col in 0..=count(&s) + 1 {
                        for normal in [false, true] {
                            assert_eq!(
                                cell_range_inl(&s, col, Tabs::every(4), w, normal),
                                slow(&s, col, Tabs::every(4), w, normal),
                                "{s:?} {col} {normal}"
                            );
                        }
                    }
                }
            }
        }
    }

    /// Edits random lines of mixed text and checks the index kept across them against a fresh one.
    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn line_index_kept_across_edits_matches_a_fresh_one() {
        let mut seed = 11u64;
        let mut rnd = |n: usize| {
            seed = seed
                .wrapping_mul(6364136223846793005)
                .wrapping_add(1442695040888963407);
            (seed >> 33) as usize % n
        };
        for round in 0..10 {
            // Long lines, so windows and checkpoints are exercised; mostly simple text with rare joiners.
            let unit: String = (0..20 + rnd(40))
                .map(|_| {
                    if rnd(10) == 0 {
                        ALPHABET[rnd(ALPHABET.len())]
                    } else {
                        ["a", "日", " ", "é"][rnd(4)]
                    }
                })
                .collect();
            // `Text` turns a lone `\r` into a line break.
            let unit = unit.replace(['\n', '\r'], "");
            let line = unit.repeat(12_000 / unit.len().max(1) + 1);
            let mut text = Text::new();
            text.insert(0, &format!("x\n{line}\nz"));
            let mut ix = LineIndex::build(&text, 1);
            for _ in 0..8 {
                let (start, end) = (text.line_to_offset(1), text.line_end(1));
                let at = text.floor_char_boundary(start + rnd(end - start + 1));
                let del = text.floor_char_boundary((at + rnd(3) * rnd(200)).min(end)) - at;
                let ins: String = (0..rnd(4))
                    .map(|_| ALPHABET[rnd(ALPHABET.len())])
                    .filter(|c| !matches!(*c, "\n" | "\r"))
                    .collect();
                // Sometimes an edit elsewhere: before the line (it moves) or after it.
                let (at, del) = match rnd(6) {
                    0 => (0, 0),
                    1 => (text.len(), 0),
                    _ => (at, del),
                };
                let mut new = text.clone();
                new.delete(at..at + del);
                new.insert(at, &ins);
                let edits = [
                    Edit {
                        start: at,
                        old_len: del,
                        new_len: 0,
                    },
                    Edit {
                        start: at,
                        old_len: 0,
                        new_len: ins.len(),
                    },
                ];
                assert!(ix.update(&edits, &new), "round {round}");
                text = new;
                let line_no = text.offset_to_line(ix.start);
                let fresh = LineIndex::build(&text, line_no);
                assert_eq!(
                    (ix.line, ix.start, ix.len, ix.count),
                    (fresh.line, fresh.start, fresh.len, fresh.count),
                    "round {round}"
                );
                let s = text.line(ix.line);
                for col in [
                    0,
                    1,
                    rnd(ix.count + 1),
                    ix.count / 2,
                    ix.count.saturating_sub(1),
                    ix.count,
                ] {
                    assert_eq!(ix.byte_of(col), byte_of(&s, col), "round {round} col {col}");
                }
                for b in [0, rnd(s.len() + 1), s.len()] {
                    let b = s.floor_char_boundary(b);
                    assert_eq!(ix.col_of(b), col_of(&s, b), "round {round} byte {b}");
                }
                assert!(
                    ix.marks
                        .windows(2)
                        .all(|m| m[0].0 < m[1].0 && m[0].1 < m[1].1)
                );
            }
        }
        // A line break in the change drops the index.
        let mut text = Text::new();
        text.insert(0, &"a".repeat(9000));
        let mut ix = LineIndex::build(&text, 0);
        let mut new = text.clone();
        new.insert(5, "\n");
        assert!(!ix.update(
            &[Edit {
                start: 5,
                old_len: 0,
                new_len: 1
            }],
            &new
        ));
    }

    /// Every char `simple` accepts forms a boundary with any other accepted char on both sides, and
    /// with nothing it does not accept before it but what segmentation agrees with.
    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn simple_chars_are_their_own_clusters() {
        let accepted: Vec<char> = (0..=0x10FFFFu32)
            .filter_map(char::from_u32)
            .filter(|c| {
                let mut buf = [0; 4];
                let s = c.encode_utf8(&mut buf);
                simple(s.as_bytes(), 0) == s.len()
            })
            .collect();
        // A sample of neighbors from every accepted range, against each accepted char.
        let probes: Vec<char> = accepted
            .iter()
            .step_by(4999)
            .copied()
            .chain(['a', '\u{e9}', '\u{65e5}', '\u{2014}'])
            .collect();
        for &c in &accepted {
            for &p in &probes {
                let s = format!("{p}{c}{p}");
                assert_eq!(
                    s.graphemes(true).count(),
                    3,
                    "{:04x} next to {:04x}",
                    c as u32,
                    p as u32
                );
            }
        }
    }

    /// The block tiers of `run_end` never miss what `complex` matches: every lead byte with every
    /// pair of continuation bytes (or nothing after it).
    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn run_end_tiers_cover_complex() {
        let next = || [0u8].into_iter().chain(0x80..=0xBF);
        for c in 0..=255u8 {
            for c1 in next() {
                for c2 in next() {
                    if complex(c, c1, c2) {
                        assert!(
                            maybe_char(c, c1, c2) && maybe_lead(c),
                            "{c:02x} {c1:02x} {c2:02x}"
                        );
                    }
                }
            }
        }
        // `run_end` on long text, blocks included, against the char-by-char scan.
        let mut seed = 5u64;
        for _ in 0..200 {
            let mut rnd = |n: usize| {
                seed = seed
                    .wrapping_mul(6364136223846793005)
                    .wrapping_add(1442695040888963407);
                (seed >> 33) as usize % n
            };
            // Mostly simple text, so blocks are skipped, with one char of any kind somewhere.
            let mut parts: Vec<&str> = (0..300)
                .map(|_| {
                    [
                        "a", "\u{65e5}", "\u{30c6}", "\u{3001}", "\u{2014}", "\u{e9}",
                    ][rnd(6)]
                })
                .collect();
            let at = rnd(parts.len());
            parts[at] = ALPHABET[rnd(ALPHABET.len())];
            let s: String = parts.concat();
            let b = s.as_bytes();
            for from in [0, 1, 50, 200].map(|k| s.floor_char_boundary(k)) {
                let want = (from..b.len())
                    .find(|&j| s.is_char_boundary(j) && simple(b, j) == 0)
                    .unwrap_or(b.len());
                assert_eq!(run_end(b, from, b.len()), want, "{s:?} {from}");
            }
        }
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn tab_stops_of_a_list_and_every_ts() {
        let t = Tabs {
            ts: 8,
            vts: &[4, 8],
            ctrl: false,
            eol: false,
            inl: &[],
            conc: &[],
        };
        // `tabstop_padding`: the list, then its last value over and over.
        let pads: Vec<usize> = [0, 3, 4, 11, 12, 13, 20]
            .iter()
            .map(|&c| t.pad(c))
            .collect();
        assert_eq!(pads, [4, 1, 8, 1, 8, 7, 8]);
        assert_eq!(
            (
                Tabs::every(4).pad(0),
                Tabs::every(4).pad(3),
                Tabs::every(4).pad(4)
            ),
            (4, 1, 4)
        );
        assert_eq!(
            Tabs {
                ts: 4,
                vts: &[3],
                ctrl: false,
                eol: false,
                inl: &[],
                conc: &[]
            }
            .pad(7),
            2
        );
        // `tabstop_fromto` is the greedy fill with `pad`.
        let mut seed = 0x1234_5678_9abc_def0u64;
        let mut next = |n: u64| {
            seed = seed
                .wrapping_mul(6364136223846793005)
                .wrapping_add(1442695040888963407);
            ((seed >> 33) % n) as usize
        };
        for _ in 0..3000 {
            let stops: Vec<usize> = (0..next(4)).map(|_| 1 + next(9)).collect();
            let tabs = Tabs {
                ts: 1 + next(9),
                vts: &stops,
                ctrl: false,
                eol: false,
                inl: &[],
                conc: &[],
            };
            let (start, end) = (next(40), 0);
            let end = start + next(60) + end;
            let (mut col, mut want) = (start, 0);
            while col + tabs.pad(col) <= end {
                col += tabs.pad(col);
                want += 1;
            }
            assert_eq!(
                tabs.fromto(start, end),
                (want, end - col),
                "{start}..{end} {tabs:?}"
            );
        }
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn ascii_runs_and_cluster_widths() {
        let s = "abcdefghijklmnopqrstuvwxyz\te\u{301}x";
        assert_eq!(count(s), 29);
        assert_eq!(byte_of(s, 27), 27);
        assert_eq!(byte_of(s, 28), 30);
        assert_eq!(screen_col(s, 27, Tabs::every(4), Wrap::NONE), 28);
        assert_eq!(width("e\u{301}", 4), 1);
        assert_eq!(width("\u{65e5}", 4), 2);
        assert_eq!(width("\u{1f468}\u{200d}\u{1f469}", 4), 2);
        assert_eq!(width("\u{1f1ee}\u{1f1f9}", 4), 2);
        assert_eq!(width("\u{301}", 4), 1);
        assert_eq!(count("\r\n"), 1);
    }
}
