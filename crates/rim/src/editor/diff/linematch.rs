//! A port of Neovim's `linematch.c`: the lines of a diff block of several buffers are paired where they have the most chars in common.

/// `MATCH_CHAR_MAX_LEN`: only so many bytes of a line are compared.
const MATCH_CHAR_MAX_LEN: usize = 800;

/// `diffcmppath_T`: a cell of the tensor, the best score that reaches it and the cells it may come from.
#[derive(Clone, Default)]
struct Path {
    lev_score: i32,
    /// `df_decision` and `df_choice`: the cell before and the buffers it moved along.
    decision: Vec<(usize, i32)>,
    /// `df_choice_mem`: the fewest changes of direction from here to the start, by the direction it is entered with (-1: not known).
    choice_mem: Vec<i32>,
    optimal_choice: usize,
}

/// `line_len`: the line at the start of `m`, without its line break.
fn line(m: &[u8]) -> &[u8] {
    match memchr::memchr(b'\n', m) {
        Some(e) => &m[..e],
        None => m,
    }
}

/// `matching_chars`: the chars two lines have in common in the same order.
fn matching_chars(m1: &[u8], m2: &[u8]) -> i32 {
    let (s1, s2) = (line(m1), line(m2));
    let (s1, s2) = (
        &s1[..s1.len().min(MATCH_CHAR_MAX_LEN - 1)],
        &s2[..s2.len().min(MATCH_CHAR_MAX_LEN - 1)],
    );
    let mut matrix = [
        vec![0i32; MATCH_CHAR_MAX_LEN],
        vec![0i32; MATCH_CHAR_MAX_LEN],
    ];
    // save space by storing only two rows for i axis
    let mut icur = true;
    for &c1 in s1 {
        icur = !icur;
        let (a, b) = matrix.split_at_mut(1);
        let (e1, e2) = if icur {
            (&mut b[0], &a[0])
        } else {
            (&mut a[0], &b[0])
        };
        for (j, &c2) in s2.iter().enumerate() {
            // skip char in s1
            if e2[j + 1] > e1[j + 1] {
                e1[j + 1] = e2[j + 1];
            }
            // skip char in s2
            if e1[j] > e1[j + 1] {
                e1[j + 1] = e1[j];
            }
            // compare char in s1 and s2
            if c1 == c2 && e2[j] + 1 > e1[j + 1] {
                e1[j + 1] = e2[j] + 1;
            }
        }
    }
    matrix[usize::from(icur)][s2.len()]
}

/// `matching_chars_iwhite`: `matching_chars` without the blanks.
fn matching_chars_iwhite(s1: &[u8], s2: &[u8]) -> i32 {
    let strip = |s: &[u8]| -> Vec<u8> {
        let slen = (MATCH_CHAR_MAX_LEN - 1).min(line(s).len());
        // (The byte after the line is its line break, which ends the copy as it ends a line.)
        s[..=slen.min(s.len().saturating_sub(1))]
            .iter()
            .copied()
            .filter(|&e| e != b' ' && e != b'\t')
            .collect()
    };
    matching_chars(&strip(s1), &strip(s2))
}

/// `count_n_matched_chars`: the chars the lines have in common, two by two.
fn count_n_matched_chars(sp: &[Option<&[u8]>], iwhite: bool) -> i32 {
    let (mut matched_chars, mut matched) = (0, 0);
    for i in 0..sp.len() {
        for j in i + 1..sp.len() {
            if let (Some(a), Some(b)) = (sp[i], sp[j]) {
                matched += 1;
                matched_chars += if iwhite {
                    matching_chars_iwhite(a, b)
                } else {
                    matching_chars(a, b)
                };
            }
        }
    }
    // prioritize a match of 3 (or more lines) equally to a match of 2 lines
    if matched >= 2 {
        matched_chars *= 2;
        matched_chars /= matched;
    }
    matched_chars
}

/// `fastforward_buf_to_lnum`: the text from line `lnum` (from 1).
fn fastforward(mut s: &[u8], lnum: i64) -> &[u8] {
    for _ in 0..lnum - 1 {
        match memchr::memchr(b'\n', s) {
            Some(e) => s = &s[e + 1..],
            None => return &[],
        }
    }
    s
}

/// `unwrap_indexes`: the place of a cell in the flattened tensor.
fn unwrap_indexes(values: &[i64], diff_len: &[usize]) -> usize {
    let mut scalar: usize = diff_len.iter().map(|l| l + 1).product();
    let mut idx = 0;
    for (k, &v) in values.iter().enumerate() {
        scalar /= diff_len[k] + 1;
        idx += scalar * v as usize;
    }
    idx
}

struct Tensor<'a> {
    paths: Vec<Path>,
    diff_len: &'a [usize],
    blk: &'a [Vec<u8>],
    iwhite: bool,
}

impl Tensor<'_> {
    /// `try_possible_paths`: every set of the buffers in `paths` that move to reach the cell `iters`.
    fn try_possible_paths(
        &mut self,
        iters: &[i64],
        paths: &[usize],
        path_idx: usize,
        choice: &mut i32,
    ) {
        if path_idx == paths.len() {
            if *choice > 0 {
                let n = iters.len();
                let mut from = iters.to_vec();
                let mut lines: Vec<Option<&[u8]>> = vec![None; n];
                for k in 0..n {
                    // get the index at all of the places
                    if *choice & (1 << k) != 0 {
                        from[k] -= 1;
                        lines[k] = Some(fastforward(&self.blk[k], iters[k]));
                    }
                }
                let (ifrom, ito) = (
                    unwrap_indexes(&from, self.diff_len),
                    unwrap_indexes(iters, self.diff_len),
                );
                let matched_chars = count_n_matched_chars(&lines, self.iwhite);
                let score = self.paths[ifrom].lev_score + matched_chars;
                let to = &mut self.paths[ito];
                if score > to.lev_score {
                    to.decision = vec![(ifrom, *choice)];
                    to.lev_score = score;
                } else if score == to.lev_score {
                    to.decision.push((ifrom, *choice));
                }
            }
            return;
        }
        let bit = paths[path_idx];
        *choice |= 1 << bit; // set it to 1
        self.try_possible_paths(iters, paths, path_idx + 1, choice);
        *choice &= !(1 << bit); // set it to 0
        self.try_possible_paths(iters, paths, path_idx + 1, choice);
    }

    /// `populate_tensor`: the cells in order, each from the ones before it.
    fn populate(&mut self, iters: &mut Vec<i64>, ch_dim: usize) {
        let n = self.diff_len.len();
        if ch_dim == n {
            let paths: Vec<usize> = (0..n).filter(|&j| iters[j] > 0).collect();
            let mut choice = 0;
            let to = unwrap_indexes(iters, self.diff_len);
            self.paths[to].lev_score = -1;
            let it = iters.clone();
            self.try_possible_paths(&it, &paths, 0, &mut choice);
            return;
        }
        for i in 0..=self.diff_len[ch_dim] {
            iters[ch_dim] = i as i64;
            self.populate(iters, ch_dim + 1);
        }
    }

    /// `test_charmatch_paths`: the fewest changes of direction from cell `node` to the start.
    fn test_charmatch_paths(&mut self, node: usize, lastdecision: i32) -> i32 {
        // memoization
        if self.paths[node].choice_mem[lastdecision as usize] == -1 {
            if self.paths[node].decision.is_empty() {
                // we have reached the end of the tree
                self.paths[node].choice_mem[lastdecision as usize] = 0;
            } else {
                // the minimum amount of turns required to reach the end
                let mut minimum_turns = i32::MAX;
                for i in 0..self.paths[node].decision.len() {
                    let (from, choice) = self.paths[node].decision[i];
                    // recurse
                    let t = self
                        .test_charmatch_paths(from, choice)
                        .saturating_add(i32::from(lastdecision != choice));
                    if t < minimum_turns {
                        self.paths[node].optimal_choice = i;
                        minimum_turns = t;
                    }
                }
                self.paths[node].choice_mem[lastdecision as usize] = minimum_turns;
            }
        }
        self.paths[node].choice_mem[lastdecision as usize]
    }
}

/// `linematch_nbuffers`: for the block of the buffers whose lines are `blk` (`diff_len` lines each), the decisions of the best pairing,
/// from the first line: for each step the bits of the buffers that move one line.
pub(super) fn linematch_nbuffers(blk: &[Vec<u8>], diff_len: &[usize], iwhite: bool) -> Vec<i32> {
    let n = diff_len.len();
    let memsize: usize = diff_len.iter().map(|l| l + 1).product();
    let path = Path {
        choice_mem: vec![-1; 1 << n],
        ..Path::default()
    };
    let mut t = Tensor {
        paths: vec![path; memsize],
        diff_len,
        blk,
        iwhite,
    };
    let mut iters = vec![0i64; n];
    t.populate(&mut iters, 0);
    let mut node = unwrap_indexes(
        &diff_len.iter().map(|&l| l as i64).collect::<Vec<_>>(),
        diff_len,
    );
    t.test_charmatch_paths(node, 0);
    let mut decisions = Vec::new();
    while !t.paths[node].decision.is_empty() {
        let (from, choice) = t.paths[node].decision[t.paths[node].optimal_choice];
        decisions.push(choice);
        node = from;
    }
    decisions.reverse();
    decisions
}
