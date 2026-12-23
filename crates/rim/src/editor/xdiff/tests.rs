use super::*;

fn decode_hex(h: &str) -> Vec<u8> {
    (0..h.len())
        .step_by(2)
        .map(|i| u8::from_str_radix(&h[i..i + 2], 16).unwrap())
        .collect()
}

fn text(alpha: &[Vec<u8>], idx: &str) -> Vec<u8> {
    let (idx, noeol) = match idx.strip_suffix('.') {
        Some(i) => (i, true),
        None => (idx, false),
    };
    let mut t = Vec::new();
    for c in idx.chars() {
        t.extend_from_slice(&alpha[(c as u32 - 0x30) as usize]);
        t.push(b'\n');
    }
    if noeol {
        t.pop();
    }
    t
}

// `xdiff.cases`: what `vim.diff()` of Neovim 0.13.0 gives (`tools/xdiff_oracle.py`).
#[test]
#[cfg_attr(miri, ignore = "safe logic, no unsafe")]
fn hunks_are_neovims() {
    let mut bad = Vec::new();
    for (n, line) in include_str!("../xdiff.cases").lines().enumerate() {
        let f: Vec<&str> = line.split('\t').collect();
        let flags: u64 = f[0].parse().unwrap();
        let alpha: Vec<Vec<u8>> = f[1].split(',').map(decode_hex).collect();
        let (a, b) = (text(&alpha, f[2]), text(&alpha, f[3]));
        let got = match diff(&a, &b, flags) {
            Ok(h) => h
                .iter()
                .map(|h| format!("{},{},{},{}", h.start_a, h.count_a, h.start_b, h.count_b))
                .collect::<Vec<_>>()
                .join(";"),
            Err(DiffError) => "ERR".to_string(),
        };
        if got != f[4] {
            bad.push(format!(
                "case {} (line {}): flags {flags} want {} got {got}",
                n,
                n + 1,
                f[4]
            ));
        }
    }
    assert!(
        bad.is_empty(),
        "{} of the cases differ:\n{}",
        bad.len(),
        bad[..bad.len().min(20)].join("\n")
    );
}

#[test]
#[cfg_attr(miri, ignore = "safe logic, no unsafe")]
fn empty_and_equal_texts_have_no_hunks() {
    assert_eq!(diff(b"", b"", 0), Ok(vec![]));
    assert_eq!(diff(b"a\nb\n", b"a\nb\n", HISTOGRAM_DIFF), Ok(vec![]));
    assert_eq!(
        diff(b"", b"x\n", PATIENCE_DIFF),
        Ok(vec![Hunk {
            start_a: 0,
            count_a: 0,
            start_b: 0,
            count_b: 1
        }])
    );
}

// The hashes are compared first everywhere, so the lines `recmatch` refuses only come with a hash
// collision; its rules are checked here directly.
#[test]
#[cfg_attr(miri, ignore = "safe logic, no unsafe")]
fn recmatch_follows_the_whitespace_flags() {
    assert!(!recmatch(b"a b\n", b"a c\n", IGNORE_WHITESPACE));
    assert!(recmatch(b" a b\n", b"ab \n", IGNORE_WHITESPACE));
    assert!(!recmatch(b"a b\n", b"ab\n", IGNORE_WHITESPACE_CHANGE));
    assert!(recmatch(b"a  b \n", b"a\tb\n", IGNORE_WHITESPACE_CHANGE));
    assert!(!recmatch(b"ab x\n", b"ab\n", IGNORE_WHITESPACE_CHANGE));
    assert!(!recmatch(b"ab\n", b"ab x\n", IGNORE_WHITESPACE_AT_EOL));
    assert!(recmatch(b"ab  \n", b"ab\n", IGNORE_WHITESPACE_AT_EOL));
    assert!(recmatch(b"ab\r\n", b"ab\n", IGNORE_CR_AT_EOL));
    assert!(!recmatch(b"ab\r", b"ab", IGNORE_CR_AT_EOL));
    assert!(!recmatch(b"ab\n", b"ac\n", 0));
}
