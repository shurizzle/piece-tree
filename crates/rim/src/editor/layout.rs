//! Row layout of one line under `wrap`, laid out lazily and kept between frames for the cursor line.
//!
//! A row ends where the next cluster would not fit, so row starts depend on the whole prefix of the
//! line. `Rows` therefore lays a line out only as far as asked (the rows on screen, the cursor row)
//! and `Layout` keeps the rows of the cursor line across frames: after an edit the rows that end
//! before the first changed byte stay valid and layout resumes from the last of them, so typing in a
//! huge line costs the window around the cursor, not the line.

use piece_tree::Text;

use std::rc::Rc;

use super::conceal::ExtSpan;
use super::graphemes::{self, Inl, Tabs, Wrap};

/// Where a row of a line starts: the first cluster with a cell in it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct RowStart {
    /// Index and byte of that cluster, and the virtual column it starts at (its filler, if any, included).
    pub col: usize,
    pub b: usize,
    pub vcol: usize,
    /// Byte where the row before this one ends: after the last cluster with a cell in it, which is this
    /// row's first one when a Tab or a wide char with its filler goes over the edge.
    prev_end: usize,
}

/// Row starts of one line at one width, found on demand. The virtual column runs on over the whole line
/// as in Neovim, so row `k` shows the cells `w.row_start(k)..w.row_start(k + 1)`: a Tab goes over the edge into the next
/// row, and a wide char that would start in the last cell of a row leaves it as a filler and is drawn
/// on the next one (`charsize_fast_impl`).
#[derive(Debug)]
pub(super) struct Rows {
    w: Wrap,
    ts: usize,
    vts: Rc<[usize]>,
    ctrl: bool,
    eol: bool,
    /// The inline virtual text of the line.
    inl: Vec<Inl>,
    /// The extmark-conceal of the line, and the cells it hid before `b` (`CharsizeArg.extconceal_off`).
    conc: Vec<ExtSpan>,
    off: isize,
    /// The first is the start of the line.
    starts: Vec<RowStart>,
    /// Layout state: next byte and cluster to place, its virtual column, and the size of the next window of the
    /// plain loop (see `extend`).
    b: usize,
    i: usize,
    x: usize,
    window: usize,
    done: bool,
}

impl Rows {
    pub fn new(w: Wrap, tabs: Tabs) -> Self {
        // Without a width limit a line is one row and there is nothing to lay out.
        Self {
            w,
            ts: tabs.ts,
            vts: tabs.vts.into(),
            ctrl: tabs.ctrl,
            eol: tabs.eol,
            inl: tabs.inl.to_vec(),
            conc: tabs.conc.to_vec(),
            off: 0,
            starts: vec![RowStart {
                col: 0,
                b: 0,
                vcol: 0,
                prev_end: 0,
            }],
            b: 0,
            i: 0,
            x: 0,
            window: 16,
            done: w.is_none(),
        }
    }

    /// Rows found so far (all of them once `done`).
    pub fn len(&self) -> usize {
        self.starts.len()
    }

    pub fn done(&self) -> bool {
        self.done
    }

    /// Lays out `line` until `stop` accepts the row starts found so far, or the line ends.
    /// Runs of plain ASCII are skipped 64 bytes at a time; anything else is laid out by a plain per-cluster
    /// loop over a window of bytes. Each failed ASCII check doubles the window (up to 4 KiB), so dense
    /// non-ASCII text costs the plain loop and a run after a lone accent is found again within 16 bytes.
    pub fn extend(&mut self, line: &str, stop: impl Fn(&[RowStart]) -> bool) {
        let (w, vts, bytes) = (self.w, Rc::clone(&self.vts), line.as_bytes());
        let inl = std::mem::take(&mut self.inl);
        let conc = std::mem::take(&mut self.conc);
        let tabs = Tabs {
            ts: self.ts,
            vts: &vts,
            ctrl: self.ctrl,
            eol: self.eol,
            inl: &inl,
            conc: &conc,
        };
        let (mut b, mut i, mut x, mut window) = (self.b, self.i, self.x, self.window);
        while !self.done {
            if stop(&self.starts) {
                break;
            }
            if b >= bytes.len() {
                // The `eol` of 'listchars' is drawn in the cell after the text: in a row of its own when the text fills the last one.
                if tabs.eol && !w.is_none() && w.row_of(x) >= self.starts.len() {
                    self.starts.push(RowStart {
                        col: i,
                        b: bytes.len(),
                        vcol: x,
                        prev_end: bytes.len(),
                    });
                }
                // Inline virtual text at the end of the line takes cells of its own, and rows when it goes over the edge.
                let (vl, vr) = tabs.virt_at(bytes.len());
                if vl + vr > 0 && !w.is_none() {
                    // ('showbreak' takes cells of the rows it goes over: `charsize_regular` of the cell after the text.)
                    let (shift, mid) = w.sbr_extra(x, vl + vr);
                    for m in self.starts.len()..=w.row_of(x + shift + mid + vl + vr - 1) {
                        self.starts.push(RowStart {
                            col: i,
                            b: bytes.len(),
                            vcol: x,
                            prev_end: bytes.len(),
                        });
                        let _ = m;
                    }
                }
                self.done = true;
                break;
            }
            let room = bytes.len() - b;
            let mut end = b + 1;
            let room = room.min(64);
            let chunk = &bytes[b..b + room];
            if inl.is_empty()
                && conc.is_empty()
                && w.plain()
                && chunk.iter().all(|b| (0x20..0x7f).contains(b))
            {
                // The last byte may start a cluster with a non-ASCII char after it (`e` + U+0301).
                let room = if bytes.get(b + room).is_none_or(u8::is_ascii) {
                    room
                } else {
                    room - 1
                };
                if room > 0 {
                    // Every byte is a cell: a row starts at each multiple of `w` inside the chunk.
                    while let Some(d) = w
                        .row_start(self.starts.len())
                        .checked_sub(x)
                        .filter(|&d| d < room)
                    {
                        self.starts.push(RowStart {
                            col: i + d,
                            b: b + d,
                            vcol: x + d,
                            prev_end: b + d,
                        });
                    }
                    (x, b, i, window) = (x + room, b + room, i + room, 16);
                    continue;
                }
            }
            end = end.max((b + window).min(bytes.len()));
            window = (window * 2).min(4096);
            // Whole clusters: the last one may end past `end`.
            let mut cs = graphemes::cells_off(line, b, x, self.off, tabs, w, end);
            while let Some(c) = cs.next() {
                if c.a >= end {
                    break;
                }
                // A char extmark-conceal hides all of takes no cell: no row starts at it.
                if c.cells == 0 {
                    (b, i, self.off) = (c.e, i + 1, cs.off());
                    continue;
                }
                let (r0, r1) = (w.row_of(c.vcol), w.row_of(c.end() - 1));
                for m in self.starts.len()..=r1 {
                    self.starts.push(RowStart {
                        col: i,
                        b: c.a,
                        vcol: c.vcol,
                        prev_end: if r0 < m { c.e } else { c.a },
                    });
                }
                (b, x, i, self.off) = (c.e, c.end(), i + 1, cs.off());
            }
        }
        (self.b, self.i, self.x, self.window) = (b, i, x, window);
        self.inl = inl;
        self.conc = conc;
    }

    /// Lays out until the text of rows `0..=k` is known (or the line ended).
    pub fn ensure(&mut self, line: &str, k: usize) {
        self.extend(line, |s| s.len() > k + 1);
    }

    /// Cluster index and text of row `k`; the row must be known (`ensure`).
    pub fn row<'a>(&self, line: &'a str, k: usize) -> (usize, &'a str) {
        let s = self.starts[k];
        (
            s.col,
            &line[s.b..self.starts.get(k + 1).map_or(line.len(), |n| n.prev_end)],
        )
    }

    /// The byte of the line row `k` starts at.
    pub fn row_byte(&self, k: usize) -> usize {
        self.starts[k].b
    }

    /// Virtual column of the first cluster of row `k`.
    pub fn row_vcol(&self, k: usize) -> usize {
        self.starts[k].vcol
    }

    /// Index of the row showing virtual column `vcol` (the last row when the line ends before it), laid out.
    pub fn row_of(&mut self, line: &str, vcol: usize) -> usize {
        let k = if self.w.is_none() {
            0
        } else {
            self.w.row_of(vcol)
        };
        self.ensure(line, k);
        k.min(self.starts.len() - 1)
    }

    /// Number of rows of the line, counted up to `cap` (at least 1).
    pub fn height_to(&mut self, line: &str, cap: usize) -> usize {
        self.extend(line, |s| s.len() >= cap);
        self.starts.len().min(cap)
    }

    /// Drops what depends on bytes from `keep` on: `keep` is the start of the cluster the change
    /// may extend, and a row start was decided by the cluster at it and the clusters before it.
    fn retain(&mut self, keep: usize) {
        while self.starts.len() > 1 && self.starts.last().is_some_and(|s| s.b >= keep) {
            self.starts.pop();
        }
        let s = self.starts[self.starts.len() - 1];
        (self.b, self.i, self.x, self.window, self.done) =
            (s.b, s.col, s.vcol, 16, self.w.is_none());
    }
}

/// The rows of the cursor line and the text they were laid out from.
#[derive(Default)]
pub(super) struct Layout {
    line: String,
    rows: Option<Rows>,
    /// The version of the text and the line `line` was read from. The clone keeps that version alive,
    /// so a later version that is `ptr_eq` to it is the same text without comparing any bytes.
    at: Option<(Text, usize)>,
}

impl Layout {
    /// The cached rows, when they already describe line `n` of `text` at width `w`.
    pub fn cached(
        &mut self,
        text: &Text,
        n: usize,
        w: Wrap,
        tabs: Tabs,
    ) -> Option<(&str, &mut Rows)> {
        let hit = self
            .at
            .as_ref()
            .is_some_and(|(t, l)| *l == n && t.ptr_eq(text));
        let rows = self.rows.as_mut().filter(|r| {
            hit && r.w == w
                && r.ts == tabs.ts
                && *r.vts == *tabs.vts
                && r.ctrl == tabs.ctrl
                && r.eol == tabs.eol
                && r.inl == tabs.inl
                && *r.conc == *tabs.conc
        })?;
        Some((&self.line, rows))
    }

    /// Makes the cached rows describe `line`, line `n` of `text`, at width `w`: it keeps the rows that
    /// end before the first byte differing from the text they came from, and returns the cached copy
    /// with its rows.
    pub fn sync(
        &mut self,
        line: &str,
        text: &Text,
        n: usize,
        w: Wrap,
        tabs: Tabs,
    ) -> (&str, &mut Rows) {
        let rows = match self.rows.take() {
            Some(mut r)
                if r.w == w
                    && r.ts == tabs.ts
                    && *r.vts == *tabs.vts
                    && r.ctrl == tabs.ctrl
                    && r.eol == tabs.eol
                    && r.inl == tabs.inl
                    && *r.conc == *tabs.conc =>
            {
                // With 'linebreak' the cells of a blank depend on the word after it: an edit changes rows before it.
                // So do the spans of extmark-conceal, which hold bytes of the line.
                if self.line != line && (w.lbr != 0 || !r.conc.is_empty()) {
                    line.clone_into(&mut self.line);
                    r = Rows::new(w, tabs);
                } else if self.line != line {
                    let mut common = common_prefix(self.line.as_bytes(), line.as_bytes());
                    while !(self.line.is_char_boundary(common) && line.is_char_boundary(common)) {
                        common -= 1;
                    }
                    // Boundaries before `common` are the same in both lines; the one at it may not be.
                    r.retain(if common == 0 {
                        0
                    } else {
                        graphemes::prev(&self.line, common)
                    });
                    self.line.truncate(common);
                    self.line.push_str(&line[common..]);
                }
                r
            }
            _ => {
                line.clone_into(&mut self.line);
                Rows::new(w, tabs)
            }
        };
        self.at = Some((text.clone(), n));
        (&self.line, self.rows.insert(rows))
    }
}

/// Lines at least this long (bytes) keep their rows between frames even when they are not the cursor
/// line: laying one out again costs more than remembering it (`gk` into a huge line, then back).
pub(super) const LONG_LINE: usize = 8192;

/// A few cached lines, the most recently used last.
#[derive(Default)]
pub(super) struct Layouts {
    slots: Vec<Layout>,
}

impl Layouts {
    const SLOTS: usize = 4;

    /// Whether some slot has rows of line `n`, of any version of the text.
    pub fn holds(&self, n: usize) -> bool {
        self.slots
            .iter()
            .any(|l| l.at.as_ref().is_some_and(|(_, l)| *l == n))
    }

    /// The cached rows, when some slot already describes line `n` of `text` at width `w`.
    pub fn cached(
        &mut self,
        text: &Text,
        n: usize,
        w: Wrap,
        tabs: Tabs,
    ) -> Option<(&str, &mut Rows)> {
        let i = self
            .slots
            .iter_mut()
            .position(|l| l.cached(text, n, w, tabs).is_some())?;
        let slot = self.slots.remove(i);
        self.slots.push(slot);
        self.slots.last_mut()?.cached(text, n, w, tabs)
    }

    /// Slot of line `n` (an older version of it, or the least recently used one), synced to `line`.
    pub fn sync(
        &mut self,
        line: &str,
        text: &Text,
        n: usize,
        w: Wrap,
        tabs: Tabs,
    ) -> (&str, &mut Rows) {
        let slot = match self
            .slots
            .iter()
            .position(|l| l.at.as_ref().is_some_and(|(_, l)| *l == n))
        {
            Some(i) => self.slots.remove(i),
            None if self.slots.len() == Self::SLOTS => self.slots.remove(0),
            None => Layout::default(),
        };
        self.slots.push(slot);
        self.slots
            .last_mut()
            .expect("just pushed")
            .sync(line, text, n, w, tabs)
    }
}

/// Length of the common prefix of `a` and `b`, comparing in blocks (`memcmp`) before bytes.
fn common_prefix(a: &[u8], b: &[u8]) -> usize {
    let n = a.len().min(b.len());
    let mut i = 0;
    while i < n {
        let end = (i + 4096).min(n);
        if a[i..end] != b[i..end] {
            // Eight bytes at a time to the first that differs: an insert near the end of a block found it a byte at a time, the cost of
            // each key typed in a long line (`feel_check`).
            let (wa, wb) = (a[i..end].as_chunks::<8>().0, b[i..end].as_chunks::<8>().0);
            for (k, (x, y)) in wa.iter().zip(wb).enumerate() {
                let d = u64::from_le_bytes(*x) ^ u64::from_le_bytes(*y);
                if d != 0 {
                    return i + k * 8 + d.trailing_zeros() as usize / 8;
                }
            }
            let j = i + wa.len() * 8;
            return j + a[j..end]
                .iter()
                .zip(&b[j..end])
                .take_while(|(x, y)| x == y)
                .count();
        }
        i = end;
    }
    n
}

/// Rows of `line` at text width `w`: cluster index and text of each (a Tab over the edge is in both rows), and an
/// empty line is one row.
#[cfg(test)]
pub(super) fn segments<'a>(line: &'a str, w: Wrap, tabs: Tabs) -> Vec<(usize, &'a str)> {
    let mut rows = Rows::new(w, tabs);
    rows.extend(line, |_| false);
    (0..rows.len()).map(|k| rows.row(line, k)).collect()
}

#[cfg(test)]
mod tests {
    use super::common_prefix;

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn the_common_prefix_is_where_the_first_byte_differs() {
        // Around the edges of the words of 8 and of the blocks of 4096, and with one slice the prefix of the other.
        for len in [0, 1, 7, 8, 9, 15, 16, 17, 4095, 4096, 4097, 8200] {
            let a: Vec<u8> = (0..len).map(|i| (i % 251) as u8).collect();
            assert_eq!(common_prefix(&a, &a), len);
            for at in (0..len)
                .filter(|&i| i < 20 || i % 8 == 0 || i % 8 == 7 || i + 20 > len || i % 4096 < 2)
            {
                let mut b = a.clone();
                b[at] ^= 0x80;
                assert_eq!(common_prefix(&a, &b), at, "len {len} at {at}");
                assert_eq!(common_prefix(&a[..at], &a), at, "len {len} at {at}");
                assert_eq!(
                    common_prefix(&b, &a[..at.max(1) - 1]),
                    at.max(1) - 1,
                    "len {len} at {at}"
                );
            }
        }
    }
}
