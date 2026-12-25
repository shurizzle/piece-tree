//! What the editor knows of where the text moved on the screen (the part of Neovim's `win_update` that scrolls): each window remembers
//! which line and which row of it every screen row showed, the buffer logs the lines its edits replaced, and a window that is drawn
//! again maps the old rows through the log and finds how far the rows that stayed moved. The terminal is told to scroll that rectangle
//! (`tui::grid_scroll`); whatever is still different is written by the comparison with the grid, which is what keeps a wrong guess
//! harmless.

use std::{collections::HashMap, ops::Range};

use piece_tree::{Edit, Text};

use super::{
    highlight::{self as hl, Attrs},
    render::{Span, Style},
    syntax::LineStyles,
};

/// What a screen row of a window showed: a line and the row of it (`FOLD` for a closed fold).
pub(super) type RowKey = (usize, u16);
pub(super) const FOLD: u16 = u16::MAX;

/// Rows that moved together that a scroll must have, below which writing them is as cheap.
const MIN_MOVED: usize = 2;

/// Lines of a buffer replaced by an edit (`changed_lines`: the first, how many it had, how many it has).
#[derive(Clone, Copy, Debug)]
pub(super) enum Change {
    Lines {
        line: usize,
        old: usize,
        new: usize,
    },
    /// An edit of which the lines are not known (several at once).
    Unknown,
}

/// Edits made in one go, as most `Change::Lines` (more are `Unknown`: the cost of combining them grows with the square of their number).
const MAX_EDITS: usize = 128;

/// Where offset `off` of the text left by `e` was before it.
fn unmap(e: Edit, off: usize) -> usize {
    if off < e.start {
        off
    } else if off >= e.start + e.new_len {
        off - e.new_len + e.old_len
    } else {
        e.start
    }
}

/// The lines that the `edits`, made in order to the text `before` that became `after`, replaced: from the first line they touched to
/// the last, how many `before` had there and how many `after` has (`changed_lines`). Everything outside is the same text.
pub(super) fn change_of(edits: &[Edit], before: &Text, after: &Text) -> Change {
    if edits.is_empty() || edits.len() > MAX_EDITS {
        return Change::Unknown;
    }
    let (mut lo, mut hi_before, mut hi_after) = (usize::MAX, 0, 0);
    for (k, e) in edits.iter().enumerate() {
        // The range the edit replaced, as offsets of `before`, and the one it filled, as offsets of `after`.
        let back = |off: usize| edits[..k].iter().rev().fold(off, |o, &e| unmap(e, o));
        let forward = |off: usize| edits[k + 1..].iter().fold(off, |o, e| e.map(o));
        lo = lo.min(back(e.start));
        hi_before = hi_before.max(back(e.start + e.old_len));
        hi_after = hi_after.max(forward(e.start + e.new_len));
    }
    let line = before.offset_to_line(lo.min(before.len()));
    Change::Lines {
        line,
        old: before.offset_to_line(hi_before.min(before.len())) - line + 1,
        new: after
            .offset_to_line(hi_after.min(after.len()))
            .saturating_sub(line)
            + 1,
    }
}

/// The edits of a buffer since a position, to map the rows a window showed. It keeps the last `MAX_LOG`.
#[derive(Default)]
pub(super) struct ChangeLog {
    start: usize,
    entries: Vec<Change>,
}

const MAX_LOG: usize = 256;

impl ChangeLog {
    pub fn push(&mut self, c: Change) {
        if self.entries.len() >= MAX_LOG {
            self.entries.drain(..MAX_LOG / 2);
            self.start += MAX_LOG / 2;
        }
        self.entries.push(c);
    }

    /// Where the log is now.
    pub fn pos(&self) -> usize {
        self.start + self.entries.len()
    }

    /// The edits since `pos`; none when the log no longer goes back that far.
    pub(super) fn since(&self, pos: usize) -> Option<&[Change]> {
        pos.checked_sub(self.start)
            .and_then(|i| self.entries.get(i..))
    }
}

/// The spans of the text of a row (what `row_spans` made, before the colors of a sign line and the cursor line's padding), with what they were
/// made from that can change while the text of the line does not: the colors of the line (the same `Rc` while nothing asked for them again)
/// and its search matches.
pub(super) struct TextRow {
    pub spans: Vec<Span>,
    pub styles: Option<LineStyles>,
    pub matches: Vec<(Range<usize>, super::render::Style)>,
}

/// The options the text of a row depends on, besides the geometry: tabs, 'cpoptions' `n` and 'showbreak'.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub(super) struct TextSig {
    pub ts: usize,
    pub vts: Vec<usize>,
    pub cpo_n: bool,
    pub sbr: String,
    /// 'breakat' with 'linebreak', 'breakindentopt' with 'breakindent': what the rows of a line depend on besides its text.
    pub lbr: Option<String>,
    pub bri: Option<String>,
}

/// What a window's rows were the last time, to know which are the very cells the terminal shows now: a hash of the spans of the gutter and
/// of the text of each row, how wide the gutter was, where the window was and the frame it was drawn in.
pub(super) struct RowHashes {
    pub rect: (usize, usize, usize, usize),
    pub seq: u64,
    pub gutter_w: usize,
    pub gutter: Vec<u64>,
    pub text: Vec<u64>,
    /// The row of the pane the cursor was on: with `'relativenumber'` the gutter moves with it.
    pub cursor_y: usize,
    /// Rows with the background of the cursor line, which `draw` gives to the spans of those rows (they are not the same as the hash says).
    pub cursor_rows: Range<usize>,
}

/// How much of a row the terminal already has in its place.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum Same {
    No,
    /// The text, after the gutter (the number column of `'relativenumber'` changed, the text did not).
    Text,
    /// All of it.
    All,
}

/// The color of a span as a word.
fn color_word(c: Option<hl::Color>) -> u64 {
    match c {
        None => 0,
        Some(hl::Color::Ansi(n)) => 0x0100_0000 | u64::from(n),
        Some(hl::Color::Rgb(r, g, b)) => {
            0x0200_0000 | u64::from(r) << 16 | u64::from(g) << 8 | u64::from(b)
        }
    }
}

/// The colors, attributes and blend of a highlight as two words.
fn hl_words(st: hl::Style) -> (u64, u64) {
    let attrs = [
        Attrs::BOLD,
        Attrs::ITALIC,
        Attrs::UNDERLINE,
        Attrs::UNDERCURL,
        Attrs::STRIKETHROUGH,
        Attrs::REVERSE,
    ]
    .iter()
    .enumerate()
    .fold(0u64, |m, (i, &a)| m | u64::from(st.attrs.has(a)) << i);
    (
        color_word(st.fg),
        attrs << 32 | u64::from(st.blend as u16) << 48 | color_word(st.bg),
    )
}

/// What a style says, as words (the group it is, or the colors it carries with the kind of style that carries them), and how many there are.
fn style_words(s: Style) -> ([u64; 5], usize) {
    // The kinds of the styles that carry colors, above the numbers of `Style::group` (which says `u64::MAX` for all of them).
    let two = |kind: u64, extra: u64, a: hl::Style, b: hl::Style| {
        let ((a0, a1), (b0, b1)) = (hl_words(a), hl_words(b));
        ([kind << 40 | extra, a0, a1, b0, b1], 5)
    };
    match s {
        Style::Syntax(st) => {
            let (a, b) = hl_words(st);
            ([1 << 40 | a, b, 0, 0, 0], 2)
        }
        Style::Dual(a, b) => two(2, 0, a, b),
        Style::Code(a, b) | Style::MsgGroup(a, b) => two(9, 0, a, b),
        Style::Virt(a, b) => two(3, 0, a, b),
        Style::VisualOver(a, b) => two(4, 0, a, b),
        Style::DecorUnder(a, b, u) => two(5, u as u64, a, b),
        Style::DecorVisual(a, b, u) => two(6, u as u64, a, b),
        Style::DecorOver(a, b, t) => two(7, t as u64, a, b),
        Style::Tag(a, b, t) => two(8, u64::from(t), a, b),
        other => ([other.group() + 2, 0, 0, 0, 0], 2),
    }
}

/// The hash of the spans of a row: a word at a time, the styles in full, the text and its length, so that spans cut at another place give
/// another hash. 64 bits of a multiply-and-rotate mix: two rows are taken for the same only if the screen has them as they were, and one
/// that differs by anything shows up in the mix of every word after it.
pub(super) fn row_hash(spans: &[Span]) -> u64 {
    const K: u64 = 0x9e37_79b9_7f4a_7c15;
    let mix = |h: u64, w: u64| (h.rotate_left(5) ^ w).wrapping_mul(K);
    let mut h = spans.len() as u64;
    for sp in spans {
        let (words, n) = style_words(sp.style);
        h = words[..n].iter().fold(h, |h, &w| mix(h, w));
        let bytes = sp.text.as_bytes();
        let (words, rest) = bytes.as_chunks::<8>();
        for w in words {
            h = mix(h, u64::from_le_bytes(*w));
        }
        let mut last = [0u8; 8];
        last[..rest.len()].copy_from_slice(rest);
        h = mix(mix(h, u64::from_le_bytes(last)), bytes.len() as u64);
    }
    h ^ h >> 32
}

/// Which rows of a window are those of `old` (the gutter and the text of each by their hashes), in the same place once `scroll` (what the
/// terminal is told: first and last row, how many rows, up) has moved them: the window was where it is now in the frame before the last one
/// drawn (`base`) with a gutter as wide, and its rows with the cursor line's background (`cursor_rows`, now and before) are never the same.
#[allow(clippy::too_many_arguments)]
pub(super) fn same_rows(
    old: Option<&RowHashes>,
    rect: (usize, usize, usize, usize),
    gutter_w: usize,
    base: u64,
    gutter: &[u64],
    text: &[u64],
    scroll: Option<(usize, usize, usize, bool)>,
    gshift: isize,
    cursor_rows: &Range<usize>,
) -> Vec<Same> {
    let Some(old) = old.filter(|o| o.rect == rect && o.gutter_w == gutter_w && o.seq == base)
    else {
        return vec![Same::No; text.len()];
    };
    (0..text.len())
        .map(|y| {
            // The row the terminal has at `y` once the scroll is done; none for one that came in.
            let from = match scroll {
                Some((top, bottom, n, up)) if (top..=bottom).contains(&y) => {
                    if up {
                        (y + n <= bottom).then_some(y + n)
                    } else {
                        y.checked_sub(n).filter(|&o| o >= top)
                    }
                }
                _ => Some(y),
            };
            match from {
                Some(o)
                    if old.text.get(o) == Some(&text[y])
                        && !cursor_rows.contains(&y)
                        && !old.cursor_rows.contains(&o) =>
                {
                    // With the gutter scrolled alone (`gutter_shift`) the terminal has at `y` the gutter that was `gshift` rows above.
                    let g = if gshift == 0 {
                        Some(o)
                    } else {
                        y.checked_add_signed(-gshift)
                    };
                    if g.and_then(|g| old.gutter.get(g)) == Some(&gutter[y]) {
                        Same::All
                    } else {
                        Same::Text
                    }
                }
                _ => Same::No,
            }
        })
        .collect()
}

/// How many rows the gutter of a window moved since the last frame drawn (down when positive), when it is worth scrolling its columns
/// alone: with `'relativenumber'` a move of the cursor by `d` rows changes every number, and the number at `y` is the one that was at
/// `y - d`. 0 when the rows that hold the gutter they had `d` rows above are not more than those that hold it where it was.
pub(super) fn gutter_shift(
    old: Option<&RowHashes>,
    rect: (usize, usize, usize, usize),
    gutter_w: usize,
    base: u64,
    gutter: &[u64],
    cursor_y: usize,
) -> isize {
    let Some(old) =
        old.filter(|o| o.rect == rect && o.gutter_w == gutter_w && o.seq == base && gutter_w > 0)
    else {
        return 0;
    };
    let d = cursor_y as isize - old.cursor_y as isize;
    if d == 0 {
        return 0;
    }
    let (mut moved, mut stayed) = (0, 0);
    for (y, g) in gutter.iter().enumerate() {
        stayed += usize::from(old.gutter.get(y) == Some(g));
        moved += usize::from(y.checked_add_signed(-d).and_then(|o| old.gutter.get(o)) == Some(g));
    }
    if moved >= MIN_MOVED && moved > stayed {
        d
    } else {
        0
    }
}

/// What a window drew last: for the buffer, the text and the place in its log, in this geometry, the key of each row (none: a blank
/// row, or one whose line the edits since changed) and the text of the rows that can be drawn again as they were.
pub(super) struct Drawn {
    pub buf: usize,
    pub text: Text,
    pub log_pos: usize,
    /// Text width, rows, gutter width, wrap, first column: rows only move as they are when none of these changed.
    pub geometry: (usize, usize, usize, bool, usize),
    pub text_sig: TextSig,
    pub keys: Vec<Option<RowKey>>,
    pub text_rows: Vec<Option<TextRow>>,
}

/// A line of the buffer after the edits in `log`, none when one of them replaced it.
fn map_line(mut line: usize, log: &[Change]) -> Option<usize> {
    for c in log {
        match *c {
            Change::Lines { line: l, old, new } => {
                if line >= l + old {
                    line = line - old + new;
                } else if line >= l {
                    return None;
                }
            }
            Change::Unknown => return None,
        }
    }
    Some(line)
}

impl Drawn {
    /// Where the rows of this are now: for each (line, row) of the text `text` of buffer `buf` that this showed, in this geometry, the
    /// screen row it was on, through the edits since. None when nothing is known of how the text changed.
    pub fn index(
        &self,
        geometry: (usize, usize, usize, bool, usize),
        buf: usize,
        text: &Text,
        log: &ChangeLog,
    ) -> Option<HashMap<RowKey, usize>> {
        if self.buf != buf || self.geometry != geometry {
            return None;
        }
        let edits: &[Change] = if self.text.ptr_eq(text) && log.pos() == self.log_pos {
            &[]
        } else {
            // The text is not the one drawn and there is nothing that says how it changed: nothing is known of what stayed.
            let edits = log.since(self.log_pos)?;
            if edits.is_empty() {
                return None;
            }
            edits
        };
        let mut index: HashMap<RowKey, usize> = HashMap::with_capacity(self.keys.len());
        for (y, k) in self.keys.iter().enumerate() {
            if let Some((line, sub)) = *k
                && let Some(line) = map_line(line, edits)
            {
                index.entry((line, sub)).or_insert(y);
            }
        }
        Some(index)
    }

    /// How the rows that stay moved: the rows `top..=bottom` moved `n` rows up (or down), when that is a scroll worth telling. `index` is
    /// `index()` of this, `keys` those of the rows now.
    pub fn scroll_from(
        index: &HashMap<RowKey, usize>,
        keys: &[Option<RowKey>],
    ) -> Option<(usize, usize, usize, bool)> {
        // How many rows moved by each distance, and the first and the last of them.
        let mut votes: Vec<(isize, usize, usize, usize)> = Vec::new();
        for (y, k) in keys.iter().enumerate() {
            let Some(&o) = k.as_ref().and_then(|k| index.get(k)) else {
                continue;
            };
            let delta = o as isize - y as isize;
            if delta == 0 {
                continue;
            }
            match votes.iter_mut().find(|v| v.0 == delta) {
                Some(v) => (v.1, v.3) = (v.1 + 1, y),
                None => votes.push((delta, 1, y, y)),
            }
        }
        let &(delta, count, first, last) = votes.iter().max_by_key(|v| v.1)?;
        if count < MIN_MOVED {
            return None;
        }
        let n = delta.unsigned_abs();
        let rows = keys.len();
        // Up: the row at `first` came from `first + n`, so the region starts there and ends below the last one; down: it starts above.
        let (top, bottom) = if delta > 0 {
            (first, (last + n).min(rows - 1))
        } else {
            (first.saturating_sub(n), last)
        };
        (bottom + 1 - top > n).then_some((top, bottom, n, delta > 0))
    }

    /// The scroll from this to rows with `keys` (see `index` and `scroll_from`).
    #[cfg(test)]
    pub fn scroll_to(
        &self,
        keys: &[Option<RowKey>],
        geometry: (usize, usize, usize, bool, usize),
        buf: usize,
        text: &Text,
        log: &ChangeLog,
    ) -> Option<(usize, usize, usize, bool)> {
        Drawn::scroll_from(&self.index(geometry, buf, text, log)?, keys)
    }
}

#[cfg(test)]
mod tests {
    use super::super::render::{Top, Under};
    use super::*;

    fn keys(v: &[(usize, u16)]) -> Vec<Option<RowKey>> {
        v.iter().map(|&k| Some(k)).collect()
    }

    fn drawn(v: &[(usize, u16)]) -> Drawn {
        Drawn {
            buf: 1,
            text: Text::from("a\nb"),
            log_pos: 0,
            geometry: (80, v.len(), 4, true, 0),
            text_sig: TextSig::default(),
            keys: keys(v),
            text_rows: Vec::new(),
        }
    }

    fn lines(a: usize, n: usize) -> Vec<(usize, u16)> {
        (a..a + n).map(|l| (l, 0)).collect()
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn rows_that_moved_up_or_down_are_a_scroll() {
        let d = drawn(&lines(10, 20));
        let (g, t, log) = ((80, 20, 4, true, 0), d.text.clone(), ChangeLog::default());
        // Three lines further down the text: the rows move up, the last three are new.
        assert_eq!(
            d.scroll_to(&keys(&lines(13, 20)), g, 1, &t, &log),
            Some((0, 19, 3, true))
        );
        assert_eq!(
            d.scroll_to(&keys(&lines(7, 20)), g, 1, &t, &log),
            Some((0, 19, 3, false))
        );
        // Nothing moved, or too far to share a row: no scroll.
        assert_eq!(d.scroll_to(&keys(&lines(10, 20)), g, 1, &t, &log), None);
        assert_eq!(d.scroll_to(&keys(&lines(100, 20)), g, 1, &t, &log), None);
        // Another buffer or another geometry.
        assert_eq!(d.scroll_to(&keys(&lines(13, 20)), g, 2, &t, &log), None);
        assert_eq!(
            d.scroll_to(&keys(&lines(13, 20)), (80, 20, 5, true, 0), 1, &t, &log),
            None
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn rows_of_a_wrapped_line_and_a_fold_have_their_own_keys() {
        let rows = vec![
            (1, 0),
            (1, 1),
            (2, 0),
            (3, FOLD),
            (6, 0),
            (7, 0),
            (8, 0),
            (9, 0),
            (10, 0),
            (11, 0),
        ];
        let d = drawn(&rows);
        let g = (80, 10, 4, true, 0);
        let (t, log) = (d.text.clone(), ChangeLog::default());
        // The fold of the lines 3 to 5 is opened: its rows come in, what follows moves down by two rows, from where the fold was.
        let new = keys(&[
            (1, 0),
            (1, 1),
            (2, 0),
            (3, 0),
            (4, 0),
            (5, 0),
            (6, 0),
            (7, 0),
            (8, 0),
            (9, 0),
        ]);
        assert_eq!(d.scroll_to(&new, g, 1, &t, &log), Some((4, 9, 2, false)));
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn a_deleted_line_moves_the_rows_below_it_up() {
        let mut d = drawn(&lines(10, 20));
        let mut log = ChangeLog::default();
        let t = Text::from("a\nb\nc");
        d.log_pos = log.pos();
        // Line 14 was deleted: the rows from its place on show the next lines.
        log.push(Change::Lines {
            line: 14,
            old: 1,
            new: 0,
        });
        let mut new = lines(10, 4);
        new.extend(lines(14, 16));
        let g = (80, 20, 4, true, 0);
        assert_eq!(
            d.scroll_to(&keys(&new), g, 1, &t, &log),
            Some((4, 19, 1, true))
        );
        // Lines inserted: the rows below move down.
        let mut log = ChangeLog::default();
        d.log_pos = log.pos();
        log.push(Change::Lines {
            line: 14,
            old: 1,
            new: 3,
        });
        let mut new = lines(10, 4);
        new.extend([(14, 0), (15, 0), (16, 0)]);
        new.extend(lines(17, 13));
        assert_eq!(
            d.scroll_to(&keys(&new), g, 1, &t, &log),
            Some((5, 19, 2, false))
        );
        // The text changed and nothing says how, or the log was left behind, or an edit is not known: nothing is known.
        let log = ChangeLog::default();
        assert_eq!(d.scroll_to(&keys(&new), g, 1, &t, &log), None);
        let mut log = ChangeLog::default();
        log.push(Change::Unknown);
        assert_eq!(d.scroll_to(&keys(&new), g, 1, &t, &log), None);
    }

    fn lines_of(c: Change) -> (usize, usize, usize) {
        match c {
            Change::Lines { line, old, new } => (line, old, new),
            Change::Unknown => panic!("unknown"),
        }
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn the_lines_of_edits_made_in_order_are_combined() {
        let before = Text::from("a\nb\nc\nd\ne\nf");
        // One edit: "c\n" deleted; two lines opened after "a\n" in two edits, as an undo of `2O` does.
        let mut after = before.clone();
        after.delete(4..6);
        assert_eq!(
            lines_of(change_of(
                &[Edit {
                    start: 4,
                    old_len: 2,
                    new_len: 0
                }],
                &before,
                &after
            )),
            (2, 2, 1)
        );
        let mut after = before.clone();
        after.insert(2, "x\n");
        after.insert(4, "y\n");
        let edits = [
            Edit {
                start: 2,
                old_len: 0,
                new_len: 2,
            },
            Edit {
                start: 4,
                old_len: 0,
                new_len: 2,
            },
        ];
        assert_eq!(lines_of(change_of(&edits, &before, &after)), (1, 1, 3));
        // The same two lines taken away again.
        let edits = [
            Edit {
                start: 4,
                old_len: 2,
                new_len: 0,
            },
            Edit {
                start: 2,
                old_len: 2,
                new_len: 0,
            },
        ];
        assert_eq!(lines_of(change_of(&edits, &after, &before)), (1, 3, 1));
        // A change inside a line is that line; no edit or many are not known.
        let mut after = before.clone();
        after.insert(1, "zz");
        assert_eq!(
            lines_of(change_of(
                &[Edit {
                    start: 1,
                    old_len: 0,
                    new_len: 2
                }],
                &before,
                &after
            )),
            (0, 1, 1)
        );
        assert!(matches!(change_of(&[], &before, &before), Change::Unknown));
        assert!(matches!(
            change_of(
                &[Edit {
                    start: 0,
                    old_len: 0,
                    new_len: 0
                }; MAX_EDITS + 1],
                &before,
                &before
            ),
            Change::Unknown
        ));
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn rows_are_the_same_where_the_terminal_has_them_after_the_scroll() {
        use Same::{All, No, Text};
        let old = RowHashes {
            rect: (0, 0, 10, 6),
            seq: 4,
            gutter_w: 3,
            gutter: vec![0, 1, 2, 3, 4, 5],
            text: vec![10, 11, 12, 13, 14, 15],
            cursor_y: 2,
            cursor_rows: 2..3,
        };
        let r = (0, 0, 10, 6);
        let g = [0, 1, 2, 3, 4, 5];
        // Nothing moved: the rows that hash the same are the same, but the cursor line's.
        assert_eq!(
            same_rows(
                Some(&old),
                r,
                3,
                4,
                &g,
                &[10, 11, 99, 13, 14, 98],
                None,
                0,
                &(0..0)
            ),
            [All, All, No, All, All, No]
        );
        assert_eq!(
            same_rows(
                Some(&old),
                r,
                3,
                4,
                &g,
                &[10, 11, 12, 13, 14, 15],
                None,
                0,
                &(4..5)
            ),
            [All, All, No, All, No, All]
        );
        // The number column changed (relative numbers), the text did not: the text is the same.
        assert_eq!(
            same_rows(
                Some(&old),
                r,
                3,
                4,
                &[9, 8, 7, 6, 5, 4],
                &[10, 11, 12, 13, 14, 99],
                None,
                0,
                &(0..0)
            ),
            [Text, Text, No, Text, Text, No]
        );
        // Two rows up: the row now at `y` was at `y + 2`; the last two are new.
        assert_eq!(
            same_rows(
                Some(&old),
                r,
                3,
                4,
                &[2, 3, 4, 5, 8, 9],
                &[12, 13, 14, 15, 70, 71],
                Some((0, 5, 2, true)),
                0,
                &(0..0)
            ),
            [No, All, All, All, No, No]
        );
        // One row down inside the rows 1 to 4: the row at 2 came from 1; the ones outside stay (the row that was the cursor line is not).
        assert_eq!(
            same_rows(
                Some(&old),
                r,
                3,
                4,
                &[0, 9, 1, 2, 3, 5],
                &[10, 99, 11, 12, 13, 15],
                Some((1, 4, 1, false)),
                0,
                &(0..0)
            ),
            [All, No, All, No, All, All]
        );
        // Another window place or gutter width, another frame than the last drawn, or none before: nothing is known.
        assert_eq!(
            same_rows(
                Some(&old),
                (0, 0, 9, 6),
                3,
                4,
                &g,
                &[10; 6],
                None,
                0,
                &(0..0)
            ),
            [No; 6]
        );
        assert_eq!(
            same_rows(Some(&old), r, 4, 4, &g, &[10; 6], None, 0, &(0..0)),
            [No; 6]
        );
        assert_eq!(
            same_rows(Some(&old), r, 3, 5, &g, &[10; 6], None, 0, &(0..0)),
            [No; 6]
        );
        assert_eq!(
            same_rows(None, r, 3, 4, &g, &[10; 6], None, 0, &(0..0)),
            [No; 6]
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn a_gutter_that_moved_with_the_cursor_is_found_and_its_rows_are_the_same_after_it() {
        use Same::{All, Text};
        // Relative numbers: the distance to the cursor line (10 + distance), 100 for the cursor line itself.
        let old = RowHashes {
            rect: (0, 0, 10, 6),
            seq: 4,
            gutter_w: 3,
            gutter: vec![12, 11, 100, 11, 12, 13],
            text: vec![10, 11, 12, 13, 14, 15],
            cursor_y: 2,
            cursor_rows: 0..0,
        };
        let r = (0, 0, 10, 6);
        let (down, up) = ([13, 12, 11, 100, 11, 12], [11, 100, 11, 12, 13, 14]);
        assert_eq!(gutter_shift(Some(&old), r, 3, 4, &down, 3), 1);
        assert_eq!(gutter_shift(Some(&old), r, 3, 4, &up, 1), -1);
        // The number at `y` is the one that was at `y - gshift`: the row that came in is not known, the others are all the same.
        let text = [10, 11, 12, 13, 14, 15];
        assert_eq!(
            same_rows(Some(&old), r, 3, 4, &down, &text, None, 1, &(0..0)),
            [Text, All, All, All, All, All]
        );
        assert_eq!(
            same_rows(Some(&old), r, 3, 4, &up, &text, None, -1, &(0..0)),
            [All, All, All, All, All, Text]
        );
        // Without it the gutter in place is another one.
        assert_eq!(
            same_rows(Some(&old), r, 3, 4, &down, &text, None, 0, &(0..0)),
            [Text; 6]
        );
        // The cursor did not move, the gutter did not either, nothing moves together, or it is not what the last frame left.
        assert_eq!(gutter_shift(Some(&old), r, 3, 4, &down, 2), 0);
        assert_eq!(gutter_shift(Some(&old), r, 3, 4, &old.gutter, 3), 0);
        assert_eq!(gutter_shift(Some(&old), r, 3, 4, &[1, 2, 3, 4, 5, 6], 3), 0);
        assert_eq!(gutter_shift(Some(&old), (0, 0, 9, 6), 3, 4, &down, 3), 0);
        assert_eq!(gutter_shift(Some(&old), r, 4, 4, &down, 3), 0);
        assert_eq!(gutter_shift(Some(&old), r, 3, 5, &down, 3), 0);
        assert_eq!(gutter_shift(Some(&old), r, 0, 4, &down, 3), 0);
        assert_eq!(gutter_shift(None, r, 3, 4, &down, 3), 0);
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn rows_hash_alike_only_when_their_spans_are_alike() {
        let sp = |style: Style, t: &str| Span {
            style,
            text: t.into(),
        };
        let st = |n: u8| {
            Style::Syntax(hl::Style {
                fg: Some(hl::Color::Ansi(n)),
                bg: None,
                attrs: Attrs::default(),
                blend: -1,
            })
        };
        let base = [
            sp(Style::Number, "  12 "),
            sp(st(1), "let x = 1;"),
            sp(Style::Plain, "  "),
        ];
        assert_eq!(row_hash(&base), row_hash(&base.clone()));
        let mut seen = std::collections::HashSet::from([row_hash(&base)]);
        let variants: Vec<Vec<Span>> = vec![
            vec![
                sp(Style::CurrentNumber, "  12 "),
                sp(st(1), "let x = 1;"),
                sp(Style::Plain, "  "),
            ],
            vec![
                sp(Style::Number, "  13 "),
                sp(st(1), "let x = 1;"),
                sp(Style::Plain, "  "),
            ],
            vec![
                sp(Style::Number, "  12 "),
                sp(st(2), "let x = 1;"),
                sp(Style::Plain, "  "),
            ],
            vec![
                sp(Style::Number, "  12 "),
                sp(st(1), "let x = 2;"),
                sp(Style::Plain, "  "),
            ],
            vec![
                sp(Style::Number, "  12 "),
                sp(st(1), "let x = 1;"),
                sp(Style::Plain, "   "),
            ],
            vec![
                sp(Style::Number, "  12 "),
                sp(st(1), "let x = "),
                sp(st(1), "1;"),
                sp(Style::Plain, "  "),
            ],
            vec![sp(Style::Number, "  12 "), sp(st(1), "let x = 1;")],
            vec![
                sp(Style::Number, "  12 "),
                sp(
                    Style::Syntax(hl::Style {
                        fg: Some(hl::Color::Rgb(0, 0, 1)),
                        bg: None,
                        attrs: Attrs::default(),
                        blend: -1,
                    }),
                    "let x = 1;",
                ),
                sp(Style::Plain, "  "),
            ],
            vec![
                sp(Style::Number, "  12 "),
                sp(
                    Style::Syntax(hl::Style {
                        fg: Some(hl::Color::Ansi(1)),
                        bg: Some(hl::Color::Ansi(1)),
                        attrs: Attrs::default(),
                        blend: -1,
                    }),
                    "let x = 1;",
                ),
                sp(Style::Plain, "  "),
            ],
            vec![
                sp(Style::Number, "  12 "),
                sp(
                    Style::Syntax(hl::Style {
                        fg: Some(hl::Color::Ansi(1)),
                        bg: None,
                        attrs: Attrs::BOLD,
                        blend: -1,
                    }),
                    "let x = 1;",
                ),
                sp(Style::Plain, "  "),
            ],
            vec![],
            vec![sp(Style::Plain, "")],
        ];
        // The styles that carry two highlights: each kind, each of the two, what they are over, and the blend (they hashed as `CurrentNumber`).
        let (a, b) = (
            hl::Style {
                fg: Some(hl::Color::Ansi(1)),
                ..Default::default()
            },
            hl::Style {
                fg: Some(hl::Color::Ansi(2)),
                ..Default::default()
            },
        );
        let blended = hl::Style { blend: 30, ..a };
        let composites = [
            Style::Dual(a, b),
            Style::Dual(b, a),
            Style::Dual(blended, b),
            Style::Virt(a, b),
            Style::VisualOver(a, b),
            Style::DecorUnder(a, b, Under::Reverse),
            Style::DecorUnder(a, b, Under::Match),
            Style::DecorVisual(a, b, Under::Reverse),
            Style::DecorOver(a, b, Top::SpecialKey),
            Style::DecorOver(a, b, Top::NonText),
        ];
        let variants: Vec<Vec<Span>> = variants
            .into_iter()
            .chain(composites.iter().map(|&s| {
                vec![
                    sp(Style::Number, "  12 "),
                    sp(s, "let x = 1;"),
                    sp(Style::Plain, "  "),
                ]
            }))
            .collect();
        for v in &variants {
            assert!(seen.insert(row_hash(v)), "{v:?}");
        }
        // The same characters cut in other places, in each position of a long row.
        let long: String = (0..200)
            .map(|i| char::from(b'a' + (i % 26) as u8))
            .collect();
        let mut hashes = std::collections::HashSet::new();
        for i in 0..long.len() {
            let mut t = long.clone().into_bytes();
            t[i] ^= 1;
            assert!(hashes.insert(row_hash(&[sp(
                Style::Plain,
                &String::from_utf8(t).unwrap()
            )])));
        }
        for cut in 1..long.len() {
            assert!(hashes.insert(row_hash(&[
                sp(Style::Plain, &long[..cut]),
                sp(Style::Plain, &long[cut..])
            ])));
        }
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn the_log_forgets_its_oldest_entries() {
        let mut log = ChangeLog::default();
        for _ in 0..MAX_LOG + 10 {
            log.push(Change::Unknown);
        }
        assert_eq!(log.pos(), MAX_LOG + 10);
        assert!(
            log.since(0).is_none()
                && log.since(MAX_LOG).is_some()
                && log.since(log.pos()).unwrap().is_empty()
        );
    }
}
