//! The rows `win_line` draws for a line, cell by cell (`drawline.c`), for the lines whose rows Neovim does not get from the
//! cell arithmetic of `charsize_regular` that `Cells` ports.
//!
//! `win_line` is an emitter: it writes the cells of a char one after the other, starts a new row (the text of 'showbreak' first)
//! when the row is full, and puts a wide char that does not fit in the last cell on the next row after a `>`. 'linebreak'
//! gives a Tab or a blank the size `charsize_regular` finds, unless that size goes past the end of the row: then the Tab has
//! its `tabstop_padding` cells. `getvcol` and `plines` keep the size, so the drawn rows and the cursor disagree there, and
//! only an emitter of its own tells what is drawn.

use super::graphemes::{self, Tabs};

/// Whether `win_line` draws a line with the rows of the emitter: 'linebreak' and 'showbreak' on, a Tab in the line, and a text that
/// leaves less than 6 cells in a row after 'showbreak'. `shortcut: only that case, where the arithmetic is known to be wrong; the
/// emitter equals Neovim in every other geometry tried but the rows lose the highlights of syntax, matches and the selection.`
pub(super) fn wanted(s: &str, w: usize, sbr_cells: usize, lbr: u128) -> bool {
    lbr != 0
        && sbr_cells > 0
        && w > sbr_cells
        && w - sbr_cells < 6
        && s.contains('\t')
        && !s.bytes().any(|b| b < 32 && b != b'\t' || b == 127)
}

/// The `>` of a wide char that does not fit the last cell of a row, in the text of a row (a char that is not in a line of this editor's text
/// here: control chars are not emulated); the caller draws it as `NonText`.
pub(super) const FILLER: &str = "\u{1}";

fn is_break(lbr: u128, c: Option<u8>) -> bool {
    c.is_some_and(|b| b < 128 && lbr & (1u128 << b) != 0)
}

/// `charsize_regular` over the clusters of a line: the cells of a cluster with the 'showbreak' ones it goes over and the 'linebreak' extra.
pub(super) struct Sizer<'a> {
    pub s: &'a str,
    /// The byte range of each cluster.
    pub cl: Vec<(usize, usize)>,
    w: usize,
    sbr_w: usize,
    tabs: Tabs<'a>,
    lbr: u128,
    lead: usize,
}

impl<'a> Sizer<'a> {
    pub fn new(s: &'a str, w: usize, sbr: &str, bri: usize, tabs: Tabs<'a>, lbr: u128) -> Self {
        // The cells at the start of the rows after the first: 'showbreak' and the indent of 'breakindent' (`head_prev` of `charsize_regular`).
        let sbr_w = sbr
            .chars()
            .map(|c| graphemes::width(c.encode_utf8(&mut [0; 4]), tabs.ts))
            .sum::<usize>()
            + bri;
        let cl: Vec<(usize, usize)> =
            graphemes::cells(s, 0, 0, tabs, graphemes::Wrap::NONE, usize::MAX)
                .map(|c| (c.a, c.e))
                .collect();
        let mut z = Sizer {
            s,
            cl,
            w,
            sbr_w,
            tabs,
            lbr,
            lead: 0,
        };
        z.lead = (0..z.cl.len())
            .find(|&i| !is_break(lbr, z.first_byte(i)))
            .unwrap_or(z.cl.len());
        z
    }

    pub fn first_byte(&self, i: usize) -> Option<u8> {
        self.cl.get(i).map(|&(a, _)| self.s.as_bytes()[a])
    }

    pub fn width_of(&self, i: usize, vcol: usize) -> usize {
        let (a, e) = self.cl[i];
        if self.s.as_bytes()[a] == b'\t' {
            self.tabs.pad(vcol)
        } else {
            graphemes::width(&self.s[a..e], self.tabs.ts)
        }
    }

    /// Whether 'linebreak' gives the cluster `i` more cells than its own (`need_lbr`): a char of 'breakat' before one that is not, past the
    /// blanks the line starts with.
    pub fn lbr_here(&self, i: usize) -> bool {
        self.lbr != 0
            && is_break(self.lbr, self.first_byte(i))
            && i + 1 < self.cl.len()
            && !is_break(self.lbr, self.first_byte(i + 1))
            && i >= self.lead
    }

    pub fn csize(&self, i: usize, vcol: usize) -> usize {
        let (w, sbr_w, lbr) = (self.w, self.sbr_w, self.lbr);
        let first_byte = |i: usize| self.first_byte(i);
        let width_of = |i: usize, vcol: usize| self.width_of(i, vcol);
        let cl = &self.cl;
        let lead = self.lead;
        let s = self.s;
        let mut size = width_of(i, vcol);
        let tab = s.as_bytes()[cl[i].0] == b'\t';
        if size == 2 && !tab {
            let v = vcol + size - 2;
            let border = if v + 1 < w {
                false
            } else if v + 1 == w {
                true
            } else {
                (v - w) % w == w - 1
            };
            if border {
                size += 1;
            }
        }
        if size > 0 && sbr_w > 0 {
            let mut wcol = vcol;
            let mut added = 0;
            if wcol >= w {
                wcol -= w;
                if wcol >= w {
                    wcol %= w;
                }
                if wcol < sbr_w {
                    added += sbr_w - wcol;
                    wcol = sbr_w;
                }
            }
            if wcol + size > w {
                let prev_rem = w - wcol;
                let width = if w > sbr_w { w - sbr_w } else { 1 };
                added += (size - prev_rem).div_ceil(width) * sbr_w;
            }
            size += added;
        }
        if is_break(lbr, first_byte(i))
            && i + 1 < cl.len()
            && !is_break(lbr, first_byte(i + 1))
            && i >= lead
        {
            let col_adj = size as i64 - 1;
            let mut colmax = w as i64 - col_adj;
            let v = vcol as i64;
            if v >= colmax {
                colmax += col_adj;
                if colmax > 0 {
                    colmax += ((v + col_adj - colmax) / colmax + 1) * colmax - col_adj;
                }
            }
            let (mut v2, mut j) = (v, i);
            loop {
                let ps = j;
                j += 1;
                let c = first_byte(j);
                if c.is_none() || !(is_break(lbr, c) || v2 == v || !is_break(lbr, first_byte(ps))) {
                    break;
                }
                v2 += width_of(j, v2 as usize) as i64;
                if v2 >= colmax {
                    size = (colmax - v + col_adj).max(0) as usize;
                    break;
                }
            }
        }
        size
    }
}

/// The rows `win_line` draws for `s` in a window `w` cells wide, as text; at most `max_rows` of them.
pub(super) fn flow_rows(
    s: &str,
    w: usize,
    sbr: &str,
    tabs: Tabs,
    lbr: u128,
    max_rows: usize,
) -> Vec<String> {
    let z = Sizer::new(s, w, sbr, 0, tabs, lbr);
    let sbr_w = z.sbr_w;
    let cl = &z.cl;
    let first_byte = |i: usize| z.first_byte(i);
    let csize = |i: usize, vcol: usize| z.csize(i, vcol);

    // The row being drawn.
    struct Em<'a> {
        rows: Vec<String>,
        row: String,
        col: usize,
        vcol: usize,
        vcol_sbr: usize,
        w: usize,
        sbr: &'a str,
        sbr_w: usize,
    }
    impl Em<'_> {
        fn new_row(&mut self) {
            self.rows.push(std::mem::take(&mut self.row));
            self.row = self.sbr.to_string();
            self.col = self.sbr_w;
            self.vcol += self.sbr_w;
            self.vcol_sbr = self.vcol;
        }

        /// One cell of text (`wlv.col` and `wlv.vcol` move by one).
        fn put(&mut self, text: &str) {
            if self.col >= self.w {
                self.new_row();
            }
            self.row.push_str(text);
            self.col += 1;
            self.vcol += 1;
        }
    }
    let mut em = Em {
        rows: Vec::new(),
        row: String::new(),
        col: 0,
        vcol: 0,
        vcol_sbr: usize::MAX,
        w,
        sbr,
        sbr_w,
    };
    let (mut i, mut seen, mut guard) = (0, false, 0);
    while i < cl.len() && em.rows.len() < max_rows {
        guard += 1;
        if guard > 4000 {
            break;
        }
        let (a, e) = cl[i];
        let b = s.as_bytes()[a];
        if !is_break(lbr, Some(b)) {
            seen = true;
        }
        if em.col >= w {
            em.new_row();
            continue;
        }
        let lbr_here =
            seen && is_break(lbr, Some(b)) && i + 1 < cl.len() && !is_break(lbr, first_byte(i + 1));
        if b == b'\t' {
            let adjusted = if sbr_w > 0 && em.vcol == em.vcol_sbr {
                em.vcol - sbr_w
            } else {
                em.vcol
            };
            let mut n = tabs.pad(adjusted);
            if lbr_here {
                let mut n_extra = csize(i, em.vcol).saturating_sub(1);
                if n_extra + em.col > w {
                    n_extra = tabs.pad(em.vcol) - 1;
                }
                n = n_extra + 1;
            }
            for _ in 0..n {
                em.put(" ");
            }
        } else {
            let cells = graphemes::width(&s[a..e], tabs.ts);
            if cells == 2 && em.col + 1 >= w {
                // A wide char that does not fit: a `>` in the last cell, the char goes to the next row.
                em.put(FILLER);
                continue;
            }
            if lbr_here {
                let n_extra = csize(i, em.vcol).saturating_sub(1);
                em.put(if b == b' ' { " " } else { &s[a..e] });
                for _ in 0..n_extra {
                    em.put(" ");
                }
            } else {
                em.row.push_str(&s[a..e]);
                em.col += cells;
                em.vcol += cells;
            }
        }
        i += 1;
    }
    em.rows.push(em.row);
    em.rows
}

#[cfg(test)]
mod tests {
    use super::*;

    const BREAKAT: &str = " \t!@*-+;:,./?";

    fn mask() -> u128 {
        BREAKAT.bytes().fold(0, |m, b| m | 1u128 << b)
    }

    fn rows(s: &str, w: usize, sbr: &str, ts: usize) -> Vec<String> {
        let tabs = Tabs {
            ts,
            vts: &[],
            ctrl: false,
            eol: false,
            inl: &[],
            conc: &[],
        };
        flow_rows(s, w, sbr, tabs, mask(), 12)
    }

    #[test]
    #[cfg_attr(
        miri,
        ignore = "safe layout logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    fn a_tab_that_goes_past_its_row_has_its_padding_only() {
        // Recorded from Neovim 0.13.0: 'showbreak' NONE, 'tabstop' 3, 'linebreak', a window of 7 cells.
        assert_eq!(
            rows("\talpha\tbeta - ", 7, "NONE", 3),
            ["   alph", "NONEa  ", "NONE be", "NONEta ", "NONE- "]
        );
    }

    #[test]
    #[cfg_attr(
        miri,
        ignore = "safe layout logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    fn a_wide_char_that_does_not_fit_leaves_a_filler() {
        // Without 'linebreak'.
        let r = flow_rows(
            "alpha-\u{65e5}\u{672c}ab\tgamma ",
            7,
            "XX",
            Tabs {
                ts: 3,
                vts: &[],
                ctrl: false,
                eol: false,
                inl: &[],
                conc: &[],
            },
            0,
            12,
        );
        assert_eq!(r[0], format!("alpha-{}", FILLER));
        assert_eq!(r[1], "XX\u{65e5}\u{672c}a");
    }

    #[test]
    #[cfg_attr(
        miri,
        ignore = "safe layout logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    fn only_a_line_with_a_tab_and_little_room_is_wanted() {
        assert!(wanted("a\tb", 7, 4, mask()));
        assert!(!wanted("ab", 7, 4, mask()));
        assert!(!wanted("a\tb", 20, 4, mask()));
        assert!(!wanted("a\tb", 7, 0, mask()));
        assert!(!wanted("a\tb", 7, 4, 0));
        assert!(!wanted("a\u{1}\tb", 7, 4, mask()));
    }
}
