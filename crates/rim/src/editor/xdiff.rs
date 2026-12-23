//! Port of Neovim's `src/xdiff` (LibXDiff as git ships it): the line diff of 'diffopt' `internal`.
//!
//! Only the part Neovim calls is here: `xdl_diff` with a `hunk_func` and no context lines
//! (`diff_file_internal` of `diff.c`), over the Myers, patience and histogram algorithms, the
//! whitespace flags, `XDF_IGNORE_BLANK_LINES` and the indent heuristic. Neovim passes no anchors.
//! The names follow the C ones so that the two can be read side by side.

use std::ops::{Index, IndexMut};

pub const NEED_MINIMAL: u64 = 1 << 0;
pub const IGNORE_WHITESPACE: u64 = 1 << 1;
pub const IGNORE_WHITESPACE_CHANGE: u64 = 1 << 2;
pub const IGNORE_WHITESPACE_AT_EOL: u64 = 1 << 3;
pub const IGNORE_CR_AT_EOL: u64 = 1 << 4;
const WHITESPACE_FLAGS: u64 =
    IGNORE_WHITESPACE | IGNORE_WHITESPACE_CHANGE | IGNORE_WHITESPACE_AT_EOL | IGNORE_CR_AT_EOL;
pub const IGNORE_BLANK_LINES: u64 = 1 << 7;
pub const PATIENCE_DIFF: u64 = 1 << 14;
pub const HISTOGRAM_DIFF: u64 = 1 << 15;
const ALGORITHM_MASK: u64 = PATIENCE_DIFF | HISTOGRAM_DIFF;
pub const INDENT_HEURISTIC: u64 = 1 << 23;

fn alg(flags: u64) -> u64 {
    flags & ALGORITHM_MASK
}

/// What `hunk_func` gets: 0-based first lines and counts. A side with no lines has its start at
/// the line before which the other side's lines go.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Hunk {
    pub start_a: usize,
    pub count_a: usize,
    pub start_b: usize,
    pub count_b: usize,
}

/// `xdl_diff` failed: the histogram algorithm found a hash chain of 64 different lines
/// (`scanA`). Neovim gives "E960: Problem creating the internal diff" then.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct DiffError;

/// `XDL_ISSPACE` in the C locale.
// Neovim calls `isspace` under the user's locale: on macOS a UTF-8 locale makes the byte 0xa0 (the
// end of `à`, of U+00A0...) a blank. A byte of a UTF-8 char is not a blank: limitations.md, "Neovim
// bugs not copied".
fn isspace(c: u8) -> bool {
    matches!(c, b' ' | b'\t' | b'\n' | 0x0b | 0x0c | b'\r')
}

fn bogosqrt(mut n: i64) -> i64 {
    let mut i = 1;
    while n > 0 {
        i <<= 1;
        n >>= 2;
    }
    i
}

fn hashbits(size: u32) -> u32 {
    let (mut val, mut bits) = (1u32, 0u32);
    while val < size && bits < u32::BITS {
        val = val.wrapping_shl(1);
        bits += 1;
    }
    if bits != 0 { bits } else { 1 }
}

/// `XDL_HASHLONG`.
fn hashlong(v: u64, b: u32) -> u64 {
    v.wrapping_add(v >> b) & ((1u64 << b) - 1)
}

/// One step of the djb2 hash, over a `char` that is signed as on macOS and x86_64: the value only
/// places lines in hash chains.
fn hstep(ha: u64, c: u8) -> u64 {
    ha.wrapping_add(ha << 5) ^ (c as i8 as i64 as u64)
}

fn guess_lines(d: &[u8], sample: i64) -> i64 {
    let (mut nl, mut cur) = (0i64, 0usize);
    while nl < sample && cur < d.len() {
        nl += 1;
        cur = memchr::memchr(b'\n', &d[cur..]).map_or(d.len(), |i| cur + i + 1);
    }
    let tsize = cur as i64;
    if nl != 0 && tsize != 0 {
        nl = d.len() as i64 / (tsize / nl);
    }
    nl + 1
}

fn blankline(line: &[u8], flags: u64) -> bool {
    if flags & WHITESPACE_FLAGS == 0 {
        return line.len() <= 1;
    }
    line.iter().all(|&c| isspace(c))
}

/// Everything eaten but an optional CR at the very end of a complete line.
fn ends_with_optional_cr(l: &[u8], i: usize) -> bool {
    let complete = l.last() == Some(&b'\n');
    let s = l.len() - complete as usize;
    s == i || (complete && s == i + 1 && l[i] == b'\r')
}

fn recmatch(l1: &[u8], l2: &[u8], flags: u64) -> bool {
    if l1 == l2 {
        return true;
    }
    if flags & WHITESPACE_FLAGS == 0 {
        return false;
    }
    let (s1, s2) = (l1.len(), l2.len());
    let (mut i1, mut i2) = (0, 0);
    if flags & IGNORE_WHITESPACE != 0 {
        loop {
            while i1 < s1 && isspace(l1[i1]) {
                i1 += 1;
            }
            while i2 < s2 && isspace(l2[i2]) {
                i2 += 1;
            }
            if !(i1 < s1 && i2 < s2) {
                break;
            }
            if l1[i1] != l2[i2] {
                return false;
            }
            i1 += 1;
            i2 += 1;
        }
    } else if flags & IGNORE_WHITESPACE_CHANGE != 0 {
        while i1 < s1 && i2 < s2 {
            if isspace(l1[i1]) && isspace(l2[i2]) {
                while i1 < s1 && isspace(l1[i1]) {
                    i1 += 1;
                }
                while i2 < s2 && isspace(l2[i2]) {
                    i2 += 1;
                }
                continue;
            }
            if l1[i1] != l2[i2] {
                return false;
            }
            i1 += 1;
            i2 += 1;
        }
    } else if flags & IGNORE_WHITESPACE_AT_EOL != 0 {
        while i1 < s1 && i2 < s2 && l1[i1] == l2[i2] {
            i1 += 1;
            i2 += 1;
        }
    } else {
        // IGNORE_CR_AT_EOL alone.
        while i1 < s1 && i2 < s2 && l1[i1] == l2[i2] {
            i1 += 1;
            i2 += 1;
        }
        return ends_with_optional_cr(l1, i1) && ends_with_optional_cr(l2, i2);
    }
    // The side that is left must be all blanks.
    if i1 < s1 {
        while i1 < s1 && isspace(l1[i1]) {
            i1 += 1;
        }
        if s1 != i1 {
            return false;
        }
    }
    if i2 < s2 {
        while i2 < s2 && isspace(l2[i2]) {
            i2 += 1;
        }
        return s2 == i2;
    }
    true
}

/// `xdl_hash_record`: hashes the line at `*cur` and moves `*cur` past its newline.
fn hash_record(d: &[u8], cur: &mut usize, flags: u64) -> u64 {
    let top = d.len();
    let mut ha: u64 = 5381;
    let mut p = *cur;
    if flags & WHITESPACE_FLAGS == 0 {
        while p < top && d[p] != b'\n' {
            ha = hstep(ha, d[p]);
            p += 1;
        }
    } else {
        let cr_at_eol_only = flags & WHITESPACE_FLAGS == IGNORE_CR_AT_EOL;
        while p < top && d[p] != b'\n' {
            if cr_at_eol_only {
                // A CR at the end of an incomplete line counts.
                if d[p] == b'\r' && p + 1 < top && d[p + 1] == b'\n' {
                    p += 1;
                    continue;
                }
            } else if isspace(d[p]) {
                let p2 = p;
                while p + 1 < top && isspace(d[p + 1]) && d[p + 1] != b'\n' {
                    p += 1;
                }
                let at_eol = top <= p + 1 || d[p + 1] == b'\n';
                if flags & IGNORE_WHITESPACE != 0 {
                } else if flags & IGNORE_WHITESPACE_CHANGE != 0 && !at_eol {
                    ha = hstep(ha, b' ');
                } else if flags & IGNORE_WHITESPACE_AT_EOL != 0 && !at_eol {
                    for &c in &d[p2..=p] {
                        ha = hstep(ha, c);
                    }
                }
                p += 1;
                continue;
            }
            ha = hstep(ha, d[p]);
            p += 1;
        }
    }
    *cur = if p < top { p + 1 } else { p };
    ha
}

/// `xrecord_t`: a line with its newline. `ha` is the hash, then the class number (`xdl_classify_record`)
/// for the algorithms other than histogram.
#[derive(Clone, Copy)]
struct Rec {
    ptr: usize,
    size: usize,
    ha: u64,
}

/// `xdfile_t`.
struct XdFile<'a> {
    data: &'a [u8],
    recs: Vec<Rec>,
    /// `rchg` with the zero of index -1 in front and the one of `nrec` at the end.
    rchg: Vec<u8>,
    rindex: Vec<i64>,
    ha: Vec<u64>,
    nreff: i64,
    dstart: i64,
    dend: i64,
}

impl<'a> XdFile<'a> {
    fn nrec(&self) -> i64 {
        self.recs.len() as i64
    }

    fn line(&self, i: i64) -> &'a [u8] {
        let r = self.recs[i as usize];
        &self.data[r.ptr..r.ptr + r.size]
    }

    fn chg(&self, i: i64) -> bool {
        self.rchg[(i + 1) as usize] != 0
    }

    fn set_chg(&mut self, i: i64, v: bool) {
        self.rchg[(i + 1) as usize] = v as u8;
    }
}

/// `xdlclass_t`.
struct Class<'a> {
    next: usize,
    ha: u64,
    line: &'a [u8],
    len1: i64,
    len2: i64,
}

const NONE: usize = usize::MAX;

/// `xdlclassifier_t`: lines that match get the same number.
struct Classifier<'a> {
    hbits: u32,
    rchash: Vec<usize>,
    rcrecs: Vec<Class<'a>>,
    flags: u64,
}

impl<'a> Classifier<'a> {
    fn new(size: i64, flags: u64) -> Self {
        let hbits = hashbits(size as u32);
        Classifier {
            hbits,
            rchash: vec![NONE; 1 << hbits],
            rcrecs: Vec::new(),
            flags,
        }
    }

    fn classify(&mut self, pass: u32, rec: &mut Rec, line: &'a [u8]) {
        let hi = hashlong(rec.ha, self.hbits) as usize;
        let mut c = self.rchash[hi];
        while c != NONE {
            let r = &self.rcrecs[c];
            if r.ha == rec.ha && recmatch(r.line, line, self.flags) {
                break;
            }
            c = r.next;
        }
        if c == NONE {
            c = self.rcrecs.len();
            self.rcrecs.push(Class {
                next: self.rchash[hi],
                ha: rec.ha,
                line,
                len1: 0,
                len2: 0,
            });
            self.rchash[hi] = c;
        }
        if pass == 1 {
            self.rcrecs[c].len1 += 1;
        } else {
            self.rcrecs[c].len2 += 1;
        }
        rec.ha = c as u64;
    }
}

fn prepare_ctx<'a>(
    pass: u32,
    data: &'a [u8],
    narec: i64,
    flags: u64,
    mut cf: Option<&mut Classifier<'a>>,
) -> XdFile<'a> {
    let mut recs = Vec::with_capacity(narec.max(0) as usize);
    let mut cur = 0;
    while cur < data.len() {
        let prev = cur;
        let ha = hash_record(data, &mut cur, flags);
        let mut rec = Rec {
            ptr: prev,
            size: cur - prev,
            ha,
        };
        if let Some(cf) = cf.as_deref_mut() {
            cf.classify(pass, &mut rec, &data[prev..cur]);
        }
        recs.push(rec);
    }
    let nrec = recs.len();
    XdFile {
        data,
        recs,
        rchg: vec![0; nrec + 2],
        rindex: vec![0; nrec + 1],
        ha: vec![0; nrec + 1],
        nreff: 0,
        dstart: 0,
        dend: nrec as i64 - 1,
    }
}

/// `xdl_prepare_env`.
fn prepare_env<'a>(a: &'a [u8], b: &'a [u8], flags: u64) -> (XdFile<'a>, XdFile<'a>) {
    let sample = if alg(flags) == HISTOGRAM_DIFF {
        20
    } else {
        256
    };
    let enl1 = guess_lines(a, sample) + 1;
    let enl2 = guess_lines(b, sample) + 1;
    if alg(flags) == HISTOGRAM_DIFF {
        return (
            prepare_ctx(1, a, enl1, flags, None),
            prepare_ctx(2, b, enl2, flags, None),
        );
    }
    let mut cf = Classifier::new(enl1 + enl2 + 1, flags);
    let mut x1 = prepare_ctx(1, a, enl1, flags, Some(&mut cf));
    let mut x2 = prepare_ctx(2, b, enl2, flags, Some(&mut cf));
    if alg(flags) != PATIENCE_DIFF {
        trim_ends(&mut x1, &mut x2);
        cleanup_records(&cf, &mut x1, &mut x2);
    }
    (x1, x2)
}

const KPDIS_RUN: i64 = 4;
const MAX_EQLIMIT: i64 = 1024;
const SIMSCAN_WINDOW: i64 = 100;

/// Whether the multimatch line `i` sits in a run of lines without a match, and can go.
fn clean_mmatch(dis: &[u8], i: i64, mut s: i64, mut e: i64) -> bool {
    if i - s > SIMSCAN_WINDOW {
        s = i - SIMSCAN_WINDOW;
    }
    if e - i > SIMSCAN_WINDOW {
        e = i + SIMSCAN_WINDOW;
    }
    let (mut rdis0, mut rpdis0) = (0, 1);
    let mut r = 1;
    while i - r >= s {
        match dis[(i - r) as usize] {
            0 => rdis0 += 1,
            2 => rpdis0 += 1,
            _ => break,
        }
        r += 1;
    }
    if rdis0 == 0 {
        return false;
    }
    let (mut rdis1, mut rpdis1) = (0, 1);
    r = 1;
    while i + r <= e {
        match dis[(i + r) as usize] {
            0 => rdis1 += 1,
            2 => rpdis1 += 1,
            _ => break,
        }
        r += 1;
    }
    if rdis1 == 0 {
        return false;
    }
    rdis1 += rdis0;
    rpdis1 += rpdis0;
    rpdis1 * KPDIS_RUN < rpdis1 + rdis1
}

/// `xdl_cleanup_records`: lines without a match on the other side leave the problem, and so do
/// lines with many matches in a run of those.
fn cleanup_records(cf: &Classifier, x1: &mut XdFile, x2: &mut XdFile) {
    fn dis(cf: &Classifier, x: &XdFile, first: bool) -> Vec<u8> {
        let mlim = bogosqrt(x.nrec()).min(MAX_EQLIMIT);
        let mut dis = vec![0u8; x.recs.len() + 1];
        for i in x.dstart..=x.dend {
            let c = &cf.rcrecs[x.recs[i as usize].ha as usize];
            let nm = if first { c.len2 } else { c.len1 };
            dis[i as usize] = if nm == 0 {
                0
            } else if nm >= mlim {
                2
            } else {
                1
            };
        }
        dis
    }
    fn keep(x: &mut XdFile, dis: &[u8]) {
        let mut nreff = 0;
        for i in x.dstart..=x.dend {
            let d = dis[i as usize];
            if d == 1 || (d == 2 && !clean_mmatch(dis, i, x.dstart, x.dend)) {
                x.rindex[nreff] = i;
                x.ha[nreff] = x.recs[i as usize].ha;
                nreff += 1;
            } else {
                x.set_chg(i, true);
            }
        }
        x.nreff = nreff as i64;
    }
    let dis1 = dis(cf, x1, true);
    let dis2 = dis(cf, x2, false);
    keep(x1, &dis1);
    keep(x2, &dis2);
}

/// `xdl_trim_ends`.
fn trim_ends(x1: &mut XdFile, x2: &mut XdFile) {
    let lim = x1.nrec().min(x2.nrec());
    let mut i = 0;
    while i < lim && x1.recs[i as usize].ha == x2.recs[i as usize].ha {
        i += 1;
    }
    x1.dstart = i;
    x2.dstart = i;
    let lim = lim - i;
    let (n1, n2) = (x1.nrec(), x2.nrec());
    i = 0;
    while i < lim && x1.recs[(n1 - 1 - i) as usize].ha == x2.recs[(n2 - 1 - i) as usize].ha {
        i += 1;
    }
    x1.dend = n1 - i - 1;
    x2.dend = n2 - i - 1;
}

const MAX_COST_MIN: i64 = 256;
const HEUR_MIN_COST: i64 = 256;
const LINE_MAX: i64 = i64::MAX;
const SNAKE_CNT: i64 = 20;
const K_HEUR: i64 = 4;

/// A K vector, indexed by diagonal (negative ones too).
struct Kv {
    v: Vec<i64>,
    o: i64,
}

impl Index<i64> for Kv {
    type Output = i64;
    fn index(&self, d: i64) -> &i64 {
        &self.v[(d + self.o) as usize]
    }
}

impl IndexMut<i64> for Kv {
    fn index_mut(&mut self, d: i64) -> &mut i64 {
        &mut self.v[(d + self.o) as usize]
    }
}

struct Split {
    i1: i64,
    i2: i64,
    min_lo: bool,
    min_hi: bool,
}

/// `xdl_split`: the middle snake of Myers' "An O(ND) Difference Algorithm and its Variations",
/// cut short by heuristics on expensive boxes unless `need_min`.
#[allow(clippy::too_many_arguments)]
fn split(
    ha1: &[u64],
    off1: i64,
    lim1: i64,
    ha2: &[u64],
    off2: i64,
    lim2: i64,
    kvdf: &mut Kv,
    kvdb: &mut Kv,
    need_min: bool,
    mxcost: i64,
) -> Split {
    let (dmin, dmax) = (off1 - lim2, lim1 - off2);
    let (fmid, bmid) = (off1 - off2, lim1 - lim2);
    let odd = (fmid - bmid) & 1 != 0;
    let (mut fmin, mut fmax, mut bmin, mut bmax) = (fmid, fmid, bmid, bmid);
    let h1 = |i: i64| ha1[i as usize];
    let h2 = |i: i64| ha2[i as usize];
    kvdf[fmid] = off1;
    kvdb[bmid] = lim1;
    let mut ec = 1;
    loop {
        let mut got_snake = false;
        if fmin > dmin {
            fmin -= 1;
            kvdf[fmin - 1] = -1;
        } else {
            fmin += 1;
        }
        if fmax < dmax {
            fmax += 1;
            kvdf[fmax + 1] = -1;
        } else {
            fmax -= 1;
        }
        let mut d = fmax;
        while d >= fmin {
            let mut i1 = if kvdf[d - 1] >= kvdf[d + 1] {
                kvdf[d - 1] + 1
            } else {
                kvdf[d + 1]
            };
            let prev1 = i1;
            let mut i2 = i1 - d;
            while i1 < lim1 && i2 < lim2 && h1(i1) == h2(i2) {
                i1 += 1;
                i2 += 1;
            }
            if i1 - prev1 > SNAKE_CNT {
                got_snake = true;
            }
            kvdf[d] = i1;
            if odd && bmin <= d && d <= bmax && kvdb[d] <= i1 {
                return Split {
                    i1,
                    i2,
                    min_lo: true,
                    min_hi: true,
                };
            }
            d -= 2;
        }

        if bmin > dmin {
            bmin -= 1;
            kvdb[bmin - 1] = LINE_MAX;
        } else {
            bmin += 1;
        }
        if bmax < dmax {
            bmax += 1;
            kvdb[bmax + 1] = LINE_MAX;
        } else {
            bmax -= 1;
        }
        d = bmax;
        while d >= bmin {
            let mut i1 = if kvdb[d - 1] < kvdb[d + 1] {
                kvdb[d - 1]
            } else {
                kvdb[d + 1] - 1
            };
            let prev1 = i1;
            let mut i2 = i1 - d;
            while i1 > off1 && i2 > off2 && h1(i1 - 1) == h2(i2 - 1) {
                i1 -= 1;
                i2 -= 1;
            }
            if prev1 - i1 > SNAKE_CNT {
                got_snake = true;
            }
            kvdb[d] = i1;
            if !odd && fmin <= d && d <= fmax && i1 <= kvdf[d] {
                return Split {
                    i1,
                    i2,
                    min_lo: true,
                    min_hi: true,
                };
            }
            d -= 2;
        }

        if need_min {
            ec += 1;
            continue;
        }

        // A good snake past the trigger cost: take a diagonal that went far enough.
        if got_snake && ec > HEUR_MIN_COST {
            let mut best = 0;
            let mut spl = Split {
                i1: 0,
                i2: 0,
                min_lo: true,
                min_hi: false,
            };
            d = fmax;
            while d >= fmin {
                let dd = if d > fmid { d - fmid } else { fmid - d };
                let i1 = kvdf[d];
                let i2 = i1 - d;
                let v = (i1 - off1) + (i2 - off2) - dd;
                if v > K_HEUR * ec
                    && v > best
                    && off1 + SNAKE_CNT <= i1
                    && i1 < lim1
                    && off2 + SNAKE_CNT <= i2
                    && i2 < lim2
                {
                    let mut k = 1;
                    while h1(i1 - k) == h2(i2 - k) {
                        if k == SNAKE_CNT {
                            best = v;
                            spl.i1 = i1;
                            spl.i2 = i2;
                            break;
                        }
                        k += 1;
                    }
                }
                d -= 2;
            }
            if best > 0 {
                return spl;
            }
            spl = Split {
                i1: 0,
                i2: 0,
                min_lo: false,
                min_hi: true,
            };
            d = bmax;
            while d >= bmin {
                let dd = if d > bmid { d - bmid } else { bmid - d };
                let i1 = kvdb[d];
                let i2 = i1 - d;
                let v = (lim1 - i1) + (lim2 - i2) - dd;
                if v > K_HEUR * ec
                    && v > best
                    && off1 < i1
                    && i1 <= lim1 - SNAKE_CNT
                    && off2 < i2
                    && i2 <= lim2 - SNAKE_CNT
                {
                    let mut k = 0;
                    while h1(i1 + k) == h2(i2 + k) {
                        if k == SNAKE_CNT - 1 {
                            best = v;
                            spl.i1 = i1;
                            spl.i2 = i2;
                            break;
                        }
                        k += 1;
                    }
                }
                d -= 2;
            }
            if best > 0 {
                return spl;
            }
        }

        // Enough: the furthest reaching path by `i1 + i2`.
        if ec >= mxcost {
            let (mut fbest, mut fbest1) = (-1, -1);
            d = fmax;
            while d >= fmin {
                let mut i1 = kvdf[d].min(lim1);
                let mut i2 = i1 - d;
                if lim2 < i2 {
                    i1 = lim2 + d;
                    i2 = lim2;
                }
                if fbest < i1 + i2 {
                    fbest = i1 + i2;
                    fbest1 = i1;
                }
                d -= 2;
            }
            let (mut bbest, mut bbest1) = (LINE_MAX, LINE_MAX);
            d = bmax;
            while d >= bmin {
                let mut i1 = off1.max(kvdb[d]);
                let mut i2 = i1 - d;
                if i2 < off2 {
                    i1 = off2 + d;
                    i2 = off2;
                }
                if i1 + i2 < bbest {
                    bbest = i1 + i2;
                    bbest1 = i1;
                }
                d -= 2;
            }
            return if (lim1 + lim2) - bbest < fbest - (off1 + off2) {
                Split {
                    i1: fbest1,
                    i2: fbest - fbest1,
                    min_lo: true,
                    min_hi: false,
                }
            } else {
                Split {
                    i1: bbest1,
                    i2: bbest - bbest1,
                    min_lo: false,
                    min_hi: true,
                }
            };
        }
        ec += 1;
    }
}

/// `diffdata_t`.
struct Dd<'x> {
    ha: &'x [u64],
    rindex: &'x [i64],
    rchg: &'x mut [u8],
}

/// `xdl_recs_cmp`: divide and conquer over the box.
#[allow(clippy::too_many_arguments)]
fn recs_cmp(
    dd1: &mut Dd,
    mut off1: i64,
    mut lim1: i64,
    dd2: &mut Dd,
    mut off2: i64,
    mut lim2: i64,
    kvdf: &mut Kv,
    kvdb: &mut Kv,
    need_min: bool,
    mxcost: i64,
) {
    let (ha1, ha2) = (dd1.ha, dd2.ha);
    while off1 < lim1 && off2 < lim2 && ha1[off1 as usize] == ha2[off2 as usize] {
        off1 += 1;
        off2 += 1;
    }
    while off1 < lim1 && off2 < lim2 && ha1[(lim1 - 1) as usize] == ha2[(lim2 - 1) as usize] {
        lim1 -= 1;
        lim2 -= 1;
    }
    if off1 == lim1 {
        for i in off2..lim2 {
            dd2.rchg[(dd2.rindex[i as usize] + 1) as usize] = 1;
        }
    } else if off2 == lim2 {
        for i in off1..lim1 {
            dd1.rchg[(dd1.rindex[i as usize] + 1) as usize] = 1;
        }
    } else {
        let spl = split(
            ha1, off1, lim1, ha2, off2, lim2, kvdf, kvdb, need_min, mxcost,
        );
        // Deep boxes recurse deeply.
        stacker::maybe_grow(64 * 1024, 1024 * 1024, || {
            recs_cmp(
                dd1, off1, spl.i1, dd2, off2, spl.i2, kvdf, kvdb, spl.min_lo, mxcost,
            );
            recs_cmp(
                dd1, spl.i1, lim1, dd2, spl.i2, lim2, kvdf, kvdb, spl.min_hi, mxcost,
            );
        });
    }
}

/// `xdl_do_diff`: marks the changed lines of both files.
fn do_diff<'a>(
    a: &'a [u8],
    b: &'a [u8],
    flags: u64,
) -> Result<(XdFile<'a>, XdFile<'a>), DiffError> {
    if alg(flags) == PATIENCE_DIFF {
        let (mut x1, mut x2) = prepare_env(a, b, flags);
        let (n1, n2) = (x1.nrec(), x2.nrec());
        patience_diff(&mut x1, &mut x2, flags, 1, n1, 1, n2)?;
        return Ok((x1, x2));
    }
    if alg(flags) == HISTOGRAM_DIFF {
        let (mut x1, mut x2) = prepare_env(a, b, flags);
        let (l1, c1) = (x1.dstart + 1, x1.dend - x1.dstart + 1);
        let (l2, c2) = (x2.dstart + 1, x2.dend - x2.dstart + 1);
        histogram_diff(&mut x1, &mut x2, flags, l1, c1, l2, c2)?;
        return Ok((x1, x2));
    }
    let (mut x1, mut x2) = prepare_env(a, b, flags);
    let ndiags = x1.nreff + x2.nreff + 3;
    let o = x2.nreff + 1;
    let mut kvdf = Kv {
        v: vec![0; ndiags as usize],
        o,
    };
    let mut kvdb = Kv {
        v: vec![0; ndiags as usize],
        o,
    };
    let mxcost = bogosqrt(ndiags).max(MAX_COST_MIN);
    let (n1, n2) = (x1.nreff, x2.nreff);
    let mut dd1 = Dd {
        ha: &x1.ha,
        rindex: &x1.rindex,
        rchg: &mut x1.rchg,
    };
    let mut dd2 = Dd {
        ha: &x2.ha,
        rindex: &x2.rindex,
        rchg: &mut x2.rchg,
    };
    recs_cmp(
        &mut dd1,
        0,
        n1,
        &mut dd2,
        0,
        n2,
        &mut kvdf,
        &mut kvdb,
        flags & NEED_MINIMAL != 0,
        mxcost,
    );
    Ok((x1, x2))
}

/// `xdl_fall_back_diff`: Myers over the lines `line1..line1 + count1` and `line2..line2 + count2`
/// (1-based), diffed as files of their own.
fn fall_back_diff(
    x1: &mut XdFile,
    x2: &mut XdFile,
    flags: u64,
    line1: i64,
    count1: i64,
    line2: i64,
    count2: i64,
) -> Result<(), DiffError> {
    let flags = flags & !ALGORITHM_MASK;
    let sub = |x: &XdFile<'_>, line: i64, count: i64| {
        let (s, e) = (
            x.recs[(line - 1) as usize],
            x.recs[(line + count - 2) as usize],
        );
        (s.ptr, e.ptr + e.size)
    };
    let (s1, e1) = sub(x1, line1, count1);
    let (s2, e2) = sub(x2, line2, count2);
    let (d1, d2) = (x1.data, x2.data);
    let (y1, y2) = do_diff(&d1[s1..e1], &d2[s2..e2], flags)?;
    x1.rchg[line1 as usize..(line1 + count1) as usize]
        .copy_from_slice(&y1.rchg[1..=count1 as usize]);
    x2.rchg[line2 as usize..(line2 + count2) as usize]
        .copy_from_slice(&y2.rchg[1..=count2 as usize]);
    Ok(())
}

fn mark(x: &mut XdFile, line: i64, count: i64) {
    for l in line..line + count {
        x.set_chg(l - 1, true);
    }
}

const NON_UNIQUE: u64 = u64::MAX;

/// An entry of the patience `hashmap`: a line of the first file, by class.
#[derive(Clone, Copy, Default)]
struct Entry {
    hash: u64,
    /// 0 unused, else the 1-based line.
    line1: u64,
    /// 0 no match, `NON_UNIQUE`, else the 1-based line of the second file.
    line2: u64,
    next: Option<usize>,
    previous: Option<usize>,
}

struct HashMap {
    entries: Vec<Entry>,
    first: Option<usize>,
    last: Option<usize>,
    nr: usize,
    has_matches: bool,
}

impl HashMap {
    fn insert(&mut self, x: &XdFile, line: i64, pass: u32) {
        let ha = x.recs[(line - 1) as usize].ha;
        let alloc = self.entries.len();
        let mut index = ((ha << 1) % alloc as u64) as usize;
        while self.entries[index].line1 != 0 {
            if self.entries[index].hash != ha {
                index += 1;
                if index >= alloc {
                    index = 0;
                }
                continue;
            }
            if pass == 2 {
                self.has_matches = true;
            }
            let e = &mut self.entries[index];
            e.line2 = if pass == 1 || e.line2 != 0 {
                NON_UNIQUE
            } else {
                line as u64
            };
            return;
        }
        if pass == 2 {
            return;
        }
        self.entries[index].line1 = line as u64;
        self.entries[index].hash = ha;
        if self.first.is_none() {
            self.first = Some(index);
        }
        if let Some(last) = self.last {
            self.entries[last].next = Some(index);
            self.entries[index].previous = Some(last);
        }
        self.last = Some(index);
        self.nr += 1;
    }

    /// `find_longest_common_sequence`: the longest increasing run of the unique common lines.
    fn longest_common_sequence(&mut self) -> Option<usize> {
        let mut sequence: Vec<usize> = vec![0; self.nr];
        let mut longest = 0usize;
        let mut entry = self.first;
        while let Some(e) = entry {
            let line2 = self.entries[e].line2;
            if line2 != 0 && line2 != NON_UNIQUE {
                // The longest sequence whose last line2 is smaller.
                let (mut left, mut right) = (-1i64, longest as i64);
                while left + 1 < right {
                    let middle = left + (right - left) / 2;
                    if self.entries[sequence[middle as usize]].line2 > line2 {
                        right = middle;
                    } else {
                        left = middle;
                    }
                }
                self.entries[e].previous = if left < 0 {
                    None
                } else {
                    Some(sequence[left as usize])
                };
                let i = (left + 1) as usize;
                sequence[i] = e;
                if i == longest {
                    longest += 1;
                }
            }
            entry = self.entries[e].next;
        }
        if longest == 0 {
            return None;
        }
        let mut e = sequence[longest - 1];
        self.entries[e].next = None;
        while let Some(p) = self.entries[e].previous {
            self.entries[p].next = Some(e);
            e = p;
        }
        Some(e)
    }
}

#[allow(clippy::too_many_arguments)]
fn walk_common_sequence(
    map: &HashMap,
    x1: &mut XdFile,
    x2: &mut XdFile,
    flags: u64,
    mut first: Option<usize>,
    mut line1: i64,
    count1: i64,
    mut line2: i64,
    count2: i64,
) -> Result<(), DiffError> {
    let (end1, end2) = (line1 + count1, line2 + count2);
    let matches = |x1: &XdFile, x2: &XdFile, l1: i64, l2: i64| {
        x1.recs[(l1 - 1) as usize].ha == x2.recs[(l2 - 1) as usize].ha
    };
    loop {
        // Grow the ranges of common lines.
        let (mut next1, mut next2);
        if let Some(f) = first {
            next1 = map.entries[f].line1 as i64;
            next2 = map.entries[f].line2 as i64;
            while next1 > line1 && next2 > line2 && matches(x1, x2, next1 - 1, next2 - 1) {
                next1 -= 1;
                next2 -= 1;
            }
        } else {
            next1 = end1;
            next2 = end2;
        }
        while line1 < next1 && line2 < next2 && matches(x1, x2, line1, line2) {
            line1 += 1;
            line2 += 1;
        }
        if next1 > line1 || next2 > line2 {
            patience_diff(x1, x2, flags, line1, next1 - line1, line2, next2 - line2)?;
        }
        let Some(mut f) = first else { return Ok(()) };
        while let Some(n) = map.entries[f].next {
            let (e, ne) = (map.entries[f], map.entries[n]);
            if ne.line1 != e.line1 + 1 || ne.line2 != e.line2 + 1 {
                break;
            }
            f = n;
        }
        line1 = map.entries[f].line1 as i64 + 1;
        line2 = map.entries[f].line2 as i64 + 1;
        first = map.entries[f].next;
    }
}

/// `patience_diff`: the unique common lines first, Myers where there are none.
fn patience_diff(
    x1: &mut XdFile,
    x2: &mut XdFile,
    flags: u64,
    line1: i64,
    count1: i64,
    line2: i64,
    count2: i64,
) -> Result<(), DiffError> {
    if count1 == 0 {
        mark(x2, line2, count2);
        return Ok(());
    }
    if count2 == 0 {
        mark(x1, line1, count1);
        return Ok(());
    }
    let mut map = HashMap {
        entries: vec![Entry::default(); (count1 * 2) as usize],
        first: None,
        last: None,
        nr: 0,
        has_matches: false,
    };
    for l in line1..line1 + count1 {
        map.insert(x1, l, 1);
    }
    for l in line2..line2 + count2 {
        map.insert(x2, l, 2);
    }
    if !map.has_matches {
        mark(x1, line1, count1);
        mark(x2, line2, count2);
        return Ok(());
    }
    match map.longest_common_sequence() {
        Some(first) => stacker::maybe_grow(64 * 1024, 1024 * 1024, || {
            walk_common_sequence(
                &map,
                x1,
                x2,
                flags,
                Some(first),
                line1,
                count1,
                line2,
                count2,
            )
        }),
        None => fall_back_diff(x1, x2, flags, line1, count1, line2, count2),
    }
}

/// A `struct record` of the histogram index: a line of the first file and how many times it occurs.
struct HRec {
    ptr: u32,
    cnt: u32,
    next: usize,
}

/// `struct histindex`.
struct HistIndex {
    records: Vec<usize>,
    pool: Vec<HRec>,
    line_map: Vec<usize>,
    next_ptrs: Vec<u32>,
    table_bits: u32,
    ptr_shift: u32,
    cnt: u32,
    has_common: bool,
}

const MAX_CHAIN_LENGTH: u32 = 64;

#[derive(Default)]
struct Region {
    begin1: u32,
    end1: u32,
    begin2: u32,
    end2: u32,
}

fn cmp_recs(x1: &XdFile, l1: u32, x2: &XdFile, l2: u32, flags: u64) -> bool {
    let (r1, r2) = (x1.recs[(l1 - 1) as usize], x2.recs[(l2 - 1) as usize]);
    r1.ha == r2.ha && recmatch(x1.line(l1 as i64 - 1), x2.line(l2 as i64 - 1), flags)
}

impl HistIndex {
    fn table_hash(&self, x: &XdFile, line: u32) -> usize {
        hashlong(x.recs[(line - 1) as usize].ha, self.table_bits) as usize
    }

    fn next_ptr(&mut self, ptr: u32) -> &mut u32 {
        &mut self.next_ptrs[(ptr - self.ptr_shift) as usize]
    }

    fn cnt_of(&self, ptr: u32) -> u32 {
        self.pool[self.line_map[(ptr - self.ptr_shift) as usize]].cnt
    }

    /// `scanA`: indexes the lines of the first file, last to first.
    fn scan_a(
        &mut self,
        x1: &XdFile,
        flags: u64,
        line1: i64,
        count1: i64,
    ) -> Result<(), DiffError> {
        let mut ptr = (line1 + count1 - 1) as u32;
        while line1 <= ptr as i64 {
            let tbl_idx = self.table_hash(x1, ptr);
            let mut rec = self.records[tbl_idx];
            let mut chain_len = 0;
            let mut found = false;
            while rec != NONE {
                if cmp_recs(x1, self.pool[rec].ptr, x1, ptr, flags) {
                    // Same as another line: goes to the front of its chain.
                    *self.next_ptr(ptr) = self.pool[rec].ptr;
                    self.pool[rec].ptr = ptr;
                    self.pool[rec].cnt = self.pool[rec].cnt.saturating_add(1).min(i32::MAX as u32);
                    self.line_map[(ptr - self.ptr_shift) as usize] = rec;
                    found = true;
                    break;
                }
                rec = self.pool[rec].next;
                chain_len += 1;
            }
            if !found {
                if chain_len == MAX_CHAIN_LENGTH {
                    return Err(DiffError);
                }
                let r = self.pool.len();
                self.pool.push(HRec {
                    ptr,
                    cnt: 1,
                    next: self.records[tbl_idx],
                });
                self.records[tbl_idx] = r;
                self.line_map[(ptr - self.ptr_shift) as usize] = r;
            }
            ptr -= 1;
        }
        Ok(())
    }

    #[allow(clippy::too_many_arguments)]
    fn try_lcs(
        &mut self,
        x1: &XdFile,
        x2: &XdFile,
        flags: u64,
        lcs: &mut Region,
        b_ptr: u32,
        line1: i64,
        count1: i64,
        line2: i64,
        count2: i64,
    ) -> u32 {
        let mut b_next = b_ptr + 1;
        let end1 = line1 + count1 - 1;
        let end2 = line2 + count2 - 1;
        let mut rec = self.records[self.table_hash(x2, b_ptr)];
        while rec != NONE {
            let (rptr, rcnt, rnext) = (self.pool[rec].ptr, self.pool[rec].cnt, self.pool[rec].next);
            if rcnt > self.cnt {
                if !self.has_common {
                    self.has_common = cmp_recs(x1, rptr, x2, b_ptr, flags);
                }
                rec = rnext;
                continue;
            }
            let mut as_ = rptr;
            if !cmp_recs(x1, as_, x2, b_ptr, flags) {
                rec = rnext;
                continue;
            }
            self.has_common = true;
            loop {
                let mut np = *self.next_ptr(as_);
                let mut bs = b_ptr;
                let mut ae = as_;
                let mut be = bs;
                let mut rc = rcnt;
                while line1 < as_ as i64
                    && line2 < bs as i64
                    && cmp_recs(x1, as_ - 1, x2, bs - 1, flags)
                {
                    as_ -= 1;
                    bs -= 1;
                    if 1 < rc {
                        rc = rc.min(self.cnt_of(as_));
                    }
                }
                while (ae as i64) < end1
                    && (be as i64) < end2
                    && cmp_recs(x1, ae + 1, x2, be + 1, flags)
                {
                    ae += 1;
                    be += 1;
                    if 1 < rc {
                        rc = rc.min(self.cnt_of(ae));
                    }
                }
                if b_next <= be {
                    b_next = be + 1;
                }
                if lcs.end1 - lcs.begin1 < ae - as_ || rc < self.cnt {
                    *lcs = Region {
                        begin1: as_,
                        end1: ae,
                        begin2: bs,
                        end2: be,
                    };
                    self.cnt = rc;
                }
                if np == 0 {
                    break;
                }
                while np <= ae {
                    np = *self.next_ptr(np);
                    if np == 0 {
                        break;
                    }
                }
                if np == 0 {
                    break;
                }
                as_ = np;
            }
            rec = rnext;
        }
        b_next
    }
}

/// `find_lcs`: `Ok(true)` asks for the fall back to Myers.
#[allow(clippy::too_many_arguments)]
fn find_lcs(
    x1: &XdFile,
    x2: &XdFile,
    flags: u64,
    lcs: &mut Region,
    line1: i64,
    count1: i64,
    line2: i64,
    count2: i64,
) -> Result<bool, DiffError> {
    let table_bits = hashbits(count1 as u32);
    let mut index = HistIndex {
        records: vec![NONE; 1 << table_bits],
        pool: Vec::with_capacity((count1 / 4 + 1) as usize),
        line_map: vec![NONE; count1 as usize],
        next_ptrs: vec![0; count1 as usize],
        table_bits,
        ptr_shift: line1 as u32,
        cnt: 0,
        has_common: false,
    };
    index.scan_a(x1, flags, line1, count1)?;
    index.cnt = MAX_CHAIN_LENGTH + 1;
    let mut b_ptr = line2 as u32;
    while (b_ptr as i64) < line2 + count2 {
        b_ptr = index.try_lcs(x1, x2, flags, lcs, b_ptr, line1, count1, line2, count2);
    }
    Ok(index.has_common && MAX_CHAIN_LENGTH < index.cnt)
}

fn histogram_diff(
    x1: &mut XdFile,
    x2: &mut XdFile,
    flags: u64,
    mut line1: i64,
    mut count1: i64,
    mut line2: i64,
    mut count2: i64,
) -> Result<(), DiffError> {
    loop {
        if count1 <= 0 && count2 <= 0 {
            return Ok(());
        }
        if count1 == 0 {
            mark(x2, line2, count2);
            return Ok(());
        }
        if count2 == 0 {
            mark(x1, line1, count1);
            return Ok(());
        }
        let mut lcs = Region::default();
        if find_lcs(x1, x2, flags, &mut lcs, line1, count1, line2, count2)? {
            return fall_back_diff(x1, x2, flags, line1, count1, line2, count2);
        }
        if lcs.begin1 == 0 && lcs.begin2 == 0 {
            mark(x1, line1, count1);
            mark(x2, line2, count2);
            return Ok(());
        }
        stacker::maybe_grow(64 * 1024, 1024 * 1024, || {
            histogram_diff(
                x1,
                x2,
                flags,
                line1,
                lcs.begin1 as i64 - line1,
                line2,
                lcs.begin2 as i64 - line2,
            )
        })?;
        count1 = line1 + count1 - 1 - lcs.end1 as i64;
        line1 = lcs.end1 as i64 + 1;
        count2 = line2 + count2 - 1 - lcs.end2 as i64;
        line2 = lcs.end2 as i64 + 1;
    }
}

fn recs_match(x: &XdFile, i: i64, j: i64, flags: u64) -> bool {
    x.recs[i as usize].ha == x.recs[j as usize].ha && recmatch(x.line(i), x.line(j), flags)
}

const MAX_INDENT: i32 = 200;
const MAX_BLANKS: i32 = 20;

/// `xget_indent`: TABs are 8 columns, -1 for a blank line.
fn get_indent(line: &[u8]) -> i32 {
    let mut ret = 0;
    for &c in line {
        if !isspace(c) {
            return ret;
        } else if c == b' ' {
            ret += 1;
        } else if c == b'\t' {
            ret += 8 - ret % 8;
        }
        if ret >= MAX_INDENT {
            return MAX_INDENT;
        }
    }
    -1
}

/// `struct split_measurement`.
struct Measure {
    end_of_file: bool,
    indent: i32,
    pre_blank: i32,
    pre_indent: i32,
    post_blank: i32,
    post_indent: i32,
}

fn measure_split(x: &XdFile, split: i64) -> Measure {
    let (end_of_file, indent) = if split >= x.nrec() {
        (true, -1)
    } else {
        (false, get_indent(x.line(split)))
    };
    let mut m = Measure {
        end_of_file,
        indent,
        pre_blank: 0,
        pre_indent: -1,
        post_blank: 0,
        post_indent: -1,
    };
    let mut i = split - 1;
    while i >= 0 {
        m.pre_indent = get_indent(x.line(i));
        if m.pre_indent != -1 {
            break;
        }
        m.pre_blank += 1;
        if m.pre_blank == MAX_BLANKS {
            m.pre_indent = 0;
            break;
        }
        i -= 1;
    }
    i = split + 1;
    while i < x.nrec() {
        m.post_indent = get_indent(x.line(i));
        if m.post_indent != -1 {
            break;
        }
        m.post_blank += 1;
        if m.post_blank == MAX_BLANKS {
            m.post_indent = 0;
            break;
        }
        i += 1;
    }
    m
}

const START_OF_FILE_PENALTY: i32 = 1;
const END_OF_FILE_PENALTY: i32 = 21;
const TOTAL_BLANK_WEIGHT: i32 = -30;
const POST_BLANK_WEIGHT: i32 = 6;
const RELATIVE_INDENT_PENALTY: i32 = -4;
const RELATIVE_INDENT_WITH_BLANK_PENALTY: i32 = 10;
const RELATIVE_OUTDENT_PENALTY: i32 = 24;
const RELATIVE_OUTDENT_WITH_BLANK_PENALTY: i32 = 17;
const RELATIVE_DEDENT_PENALTY: i32 = 23;
const RELATIVE_DEDENT_WITH_BLANK_PENALTY: i32 = 17;
const INDENT_WEIGHT: i32 = 60;
const INDENT_HEURISTIC_MAX_SLIDING: i64 = 100;

/// `struct split_score`: smaller is better.
#[derive(Clone, Copy, Default)]
struct Score {
    effective_indent: i32,
    penalty: i32,
}

fn score_add_split(m: &Measure, s: &mut Score) {
    if m.pre_indent == -1 && m.pre_blank == 0 {
        s.penalty += START_OF_FILE_PENALTY;
    }
    if m.end_of_file {
        s.penalty += END_OF_FILE_PENALTY;
    }
    let post_blank = if m.indent == -1 { 1 + m.post_blank } else { 0 };
    let total_blank = m.pre_blank + post_blank;
    s.penalty += TOTAL_BLANK_WEIGHT * total_blank;
    s.penalty += POST_BLANK_WEIGHT * post_blank;
    let indent = if m.indent != -1 {
        m.indent
    } else {
        m.post_indent
    };
    let any_blanks = total_blank != 0;
    s.effective_indent += indent;
    if indent == -1 || m.pre_indent == -1 || indent == m.pre_indent {
    } else if indent > m.pre_indent {
        s.penalty += if any_blanks {
            RELATIVE_INDENT_WITH_BLANK_PENALTY
        } else {
            RELATIVE_INDENT_PENALTY
        };
    } else if m.post_indent != -1 && m.post_indent > indent {
        // Likely the start of a block.
        s.penalty += if any_blanks {
            RELATIVE_OUTDENT_WITH_BLANK_PENALTY
        } else {
            RELATIVE_OUTDENT_PENALTY
        };
    } else {
        // Likely the end of a block.
        s.penalty += if any_blanks {
            RELATIVE_DEDENT_WITH_BLANK_PENALTY
        } else {
            RELATIVE_DEDENT_PENALTY
        };
    }
}

fn score_cmp(s1: &Score, s2: &Score) -> i32 {
    let cmp_indents = (s1.effective_indent > s2.effective_indent) as i32
        - ((s1.effective_indent < s2.effective_indent) as i32);
    INDENT_WEIGHT * cmp_indents + (s1.penalty - s2.penalty)
}

/// `struct xdlgroup`: a run of changed lines, maybe empty, between unchanged ones.
#[derive(Clone, Copy)]
struct Group {
    start: i64,
    end: i64,
}

fn group_init(x: &XdFile) -> Group {
    let mut g = Group { start: 0, end: 0 };
    while x.chg(g.end) {
        g.end += 1;
    }
    g
}

fn group_next(x: &XdFile, g: &mut Group) -> bool {
    if g.end == x.nrec() {
        return false;
    }
    g.start = g.end + 1;
    g.end = g.start;
    while x.chg(g.end) {
        g.end += 1;
    }
    true
}

fn group_previous(x: &XdFile, g: &mut Group) -> bool {
    if g.start == 0 {
        return false;
    }
    g.end = g.start - 1;
    g.start = g.end;
    while x.chg(g.start - 1) {
        g.start -= 1;
    }
    true
}

fn group_slide_down(x: &mut XdFile, g: &mut Group, flags: u64) -> bool {
    if g.end < x.nrec() && recs_match(x, g.start, g.end, flags) {
        x.set_chg(g.start, false);
        g.start += 1;
        x.set_chg(g.end, true);
        g.end += 1;
        while x.chg(g.end) {
            g.end += 1;
        }
        true
    } else {
        false
    }
}

fn group_slide_up(x: &mut XdFile, g: &mut Group, flags: u64) -> bool {
    if g.start > 0 && recs_match(x, g.start - 1, g.end - 1, flags) {
        g.start -= 1;
        x.set_chg(g.start, true);
        g.end -= 1;
        x.set_chg(g.end, false);
        while x.chg(g.start - 1) {
            g.start -= 1;
        }
        true
    } else {
        false
    }
}

/// `xdl_change_compact`: slides the groups of changes up and down to merge them, to line them up
/// with the other file's and, with the indent heuristic, to where they read best.
fn change_compact(x: &mut XdFile, xo: &XdFile, flags: u64) {
    let mut g = group_init(x);
    let mut go = group_init(xo);
    loop {
        if g.end != g.start {
            let mut groupsize;
            let mut earliest_end;
            let mut end_matching_other;
            loop {
                groupsize = g.end - g.start;
                end_matching_other = -1;
                while group_slide_up(x, &mut g, flags) {
                    assert!(group_previous(xo, &mut go), "group sync broken sliding up");
                }
                earliest_end = g.end;
                if go.end > go.start {
                    end_matching_other = g.end;
                }
                while group_slide_down(x, &mut g, flags) {
                    assert!(group_next(xo, &mut go), "group sync broken sliding down");
                    if go.end > go.start {
                        end_matching_other = g.end;
                    }
                }
                if groupsize == g.end - g.start {
                    break;
                }
            }
            if g.end == earliest_end {
            } else if end_matching_other != -1 {
                while go.end == go.start {
                    assert!(group_slide_up(x, &mut g, flags), "match disappeared");
                    assert!(
                        group_previous(xo, &mut go),
                        "group sync broken sliding to match"
                    );
                }
            } else if flags & INDENT_HEURISTIC != 0 {
                let mut shift = earliest_end
                    .max(g.end - groupsize - 1)
                    .max(g.end - INDENT_HEURISTIC_MAX_SLIDING);
                let mut best_shift = -1;
                let mut best_score = Score::default();
                while shift <= g.end {
                    let mut score = Score::default();
                    score_add_split(&measure_split(x, shift), &mut score);
                    score_add_split(&measure_split(x, shift - groupsize), &mut score);
                    if best_shift == -1 || score_cmp(&score, &best_score) <= 0 {
                        best_score = score;
                        best_shift = shift;
                    }
                    shift += 1;
                }
                while g.end > best_shift {
                    assert!(group_slide_up(x, &mut g, flags), "best shift unreached");
                    assert!(
                        group_previous(xo, &mut go),
                        "group sync broken sliding to blank line"
                    );
                }
            }
        }
        if !group_next(x, &mut g) {
            break;
        }
        assert!(
            group_next(xo, &mut go),
            "group sync broken moving to next group"
        );
    }
    assert!(!group_next(xo, &mut go), "group sync broken at end of file");
}

/// `xdl_diff` with a `hunk_func` and `ctxlen` 0, as `diff_file_internal` calls it: one hunk per
/// change, without the changes of only blank lines under `IGNORE_BLANK_LINES` (`xdl_get_hunk`
/// with no context drops each ignorable change and joins nothing).
pub fn diff(a: &[u8], b: &[u8], flags: u64) -> Result<Vec<Hunk>, DiffError> {
    let (mut x1, mut x2) = do_diff(a, b, flags)?;
    change_compact(&mut x1, &x2, flags);
    change_compact(&mut x2, &x1, flags);
    // `xdl_build_script`, walked forwards: two changes always have an unchanged line between them.
    let mut hunks = Vec::new();
    let (n1, n2) = (x1.nrec(), x2.nrec());
    let (mut i1, mut i2) = (0, 0);
    while i1 < n1 || i2 < n2 {
        if x1.chg(i1) || x2.chg(i2) {
            let (s1, s2) = (i1, i2);
            while x1.chg(i1) {
                i1 += 1;
            }
            while x2.chg(i2) {
                i2 += 1;
            }
            let ignore = flags & IGNORE_BLANK_LINES != 0
                && (s1..i1).all(|i| blankline(x1.line(i), flags))
                && (s2..i2).all(|i| blankline(x2.line(i), flags));
            if !ignore {
                hunks.push(Hunk {
                    start_a: s1 as usize,
                    count_a: (i1 - s1) as usize,
                    start_b: s2 as usize,
                    count_b: (i2 - s2) as usize,
                });
            }
        } else {
            i1 += 1;
            i2 += 1;
        }
    }
    Ok(hunks)
}

#[cfg(test)]
mod tests;
