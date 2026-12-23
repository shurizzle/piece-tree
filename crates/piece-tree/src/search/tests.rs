use super::*;
use crate::test_util::{Rng, TextExt};
use crate::{Document, chunk::MAX_ADD_BYTES};

/// `s` split into pieces of random lengths (inserting at the front never extends a piece).
fn pieced(s: &str, rng: &mut Rng) -> Text {
    let bounds: Vec<usize> = (0..=s.len()).filter(|&i| s.is_char_boundary(i)).collect();
    let mut cuts = vec![0];
    while *cuts.last().unwrap() < s.len() {
        let next = bounds
            .iter()
            .copied()
            .find(|&b| b > *cuts.last().unwrap() + rng.below(6))
            .unwrap_or(s.len());
        cuts.push(next);
    }
    cuts.windows(2)
        .rev()
        .fold(Text::new(), |t, w| t.ins(0, &s[w[0]..w[1]]))
}

/// Texts to search: empty, one piece, many pieces, and random edits on top.
fn texts(rng: &mut Rng) -> Vec<(Text, String)> {
    let mut out = vec![(Text::new(), String::new())];
    for _ in 0..if cfg!(miri) { 1 } else { 6 } {
        let s = rng.text(if cfg!(miri) { 8 } else { 40 });
        out.push((Text::from(s.as_str()), s.clone()));
        let t = pieced(&s, rng);
        assert_eq!(t.to_string(), s);
        out.push((t, s));
    }
    out
}

const PATTERNS: &[&str] = &[
    "a",
    "bc",
    r"(?m)^\w+$",
    r"\bxyz\b",
    r"\p{L}+",
    "a*",
    "é|🦀",
    r"\n\n",
    ".",
    "(?s).",
    "(a)|(b)",
    r"(?<w>\w)(\w)",
    "x(y)?z",
    "$",
    "^",
    r"(?m)$",
    r"\s+",
    r"(?s)a.*b",
    r"[\s\S]*?z",
    r"a\s*b|\s*",
];

fn patterns() -> &'static [&'static str] {
    PATTERNS
}

fn walk_forward(c: &mut TextCursor<'_>) -> Vec<(usize, String)> {
    let mut seen = vec![(c.offset(), String::from_utf8(c.chunk().to_vec()).unwrap())];
    while c.advance() {
        seen.push((c.offset(), String::from_utf8(c.chunk().to_vec()).unwrap()));
    }
    seen
}

fn chunks_with_offsets(t: &Text) -> Vec<(usize, String)> {
    let mut off = 0;
    t.chunks()
        .map(|c| {
            off += c.len();
            (off - c.len(), c.to_string())
        })
        .collect()
}

#[test]
fn cursor_walks_like_chunks_both_ways() {
    let mut rng = Rng(1);
    for (t, _) in texts(&mut rng).into_iter().skip(1) {
        let expected = chunks_with_offsets(&t);
        let mut c = t.cursor();
        assert_eq!(c.total_bytes(), Some(t.len()));
        assert!(c.utf8_aware());
        assert_eq!(walk_forward(&mut c), expected);
        let last = c.chunk().as_ptr();
        assert!(!c.advance() && c.chunk().as_ptr() == last, "end: no move");
        let mut back = vec![(c.offset(), String::from_utf8(c.chunk().to_vec()).unwrap())];
        while c.backtrack() {
            back.push((c.offset(), String::from_utf8(c.chunk().to_vec()).unwrap()));
        }
        back.reverse();
        assert_eq!(back, expected);
        let first = c.chunk().as_ptr();
        assert!(
            !c.backtrack() && c.chunk().as_ptr() == first,
            "start: no move"
        );
    }
}

#[test]
fn cursor_at_every_offset() {
    let mut rng = Rng(2);
    for (t, s) in texts(&mut rng).into_iter().skip(1) {
        let all = chunks_with_offsets(&t);
        for off in 0..=s.len() {
            let mut c = t.cursor_at(off);
            let i = all
                .iter()
                .position(|&(o, ref ch)| o <= off && off < o + ch.len())
                .unwrap_or(all.len() - 1);
            assert_eq!(walk_forward(&mut c), all[i..], "from offset {off}");
        }
    }
}

#[test]
fn cursor_on_empty_text() {
    let t = Text::new();
    let mut c = t.cursor();
    assert!(c.chunk().is_empty() && c.offset() == 0 && c.total_bytes() == Some(0));
    assert!(!c.advance() && !c.backtrack());
    assert!(t.cursor_at(0).chunk().is_empty());
}

#[test]
#[should_panic(expected = "out of bounds")]
fn cursor_at_out_of_bounds_panics() {
    Text::from("ab").cursor_at(3);
}

#[test]
#[cfg_attr(
    miri,
    ignore = "regex engine logic, no unsafe: TextCursor reads are covered by cursor_* and literal_alternation_across_piece_boundaries"
)]
fn find_iter_and_find_from_match_regex() {
    let mut rng = Rng(3);
    let texts = texts(&mut rng);
    for p in patterns() {
        let (ours, oracle) = (Regex::new(p).unwrap(), regex::Regex::new(p).unwrap());
        for (t, s) in &texts {
            let expected: Vec<_> = oracle.find_iter(s).map(|m| m.range()).collect();
            assert_eq!(
                t.find_iter(&ours).collect::<Vec<_>>(),
                expected,
                "{p:?} on {s:?}"
            );
            for off in (0..=s.len()).filter(|&o| s.is_char_boundary(o)) {
                let expected = oracle.find_at(s, off).map(|m| m.range());
                assert_eq!(
                    t.find_from(&ours, off),
                    expected,
                    "{p:?} from {off} on {s:?}"
                );
            }
        }
    }
}

const REPLACEMENTS: &[&str] = &["X", "", "<$1>", "${w}!", "$$", "[$0]", "a\r\nb\n", "$2-$1"];

#[test]
#[cfg_attr(
    miri,
    ignore = "regex engine logic, no unsafe: TextCursor reads are covered by cursor_* and literal_alternation_across_piece_boundaries"
)]
fn replace_all_matches_regex() {
    let mut rng = Rng(4);
    let texts = texts(&mut rng);
    for p in patterns() {
        let (ours, oracle) = (Regex::new(p).unwrap(), regex::Regex::new(p).unwrap());
        for rep in REPLACEMENTS {
            for (t, s) in &texts {
                let (out, n) = t.replace_all(&ours, rep);
                let expected = oracle.replace_all(s, *rep).replace("\r\n", "\n");
                tree::check(out.root());
                assert_eq!(out.to_string(), expected, "{p:?} -> {rep:?} on {s:?}");
                assert_eq!(n, oracle.find_iter(s).count());
                assert_eq!(t.to_string(), *s, "the old version is unchanged");
            }
        }
    }
}

#[test]
#[cfg_attr(
    miri,
    ignore = "regex engine logic, no unsafe: TextCursor reads are covered by cursor_* and literal_alternation_across_piece_boundaries"
)]
fn replace_matching_matches_regex_on_the_kept_matches() {
    let mut rng = Rng(5);
    let texts = texts(&mut rng);
    for p in patterns() {
        let (ours, oracle) = (Regex::new(p).unwrap(), regex::Regex::new(p).unwrap());
        for rep in REPLACEMENTS {
            for (t, s) in &texts {
                // Keep every other match: the oracle replaces kept ones and copies the rest.
                let mut i = 0;
                let (out, n) = t.replace_matching(&ours, rep, |_| {
                    i += 1;
                    i % 2 == 1
                });
                let mut expected = String::new();
                let mut last = 0;
                for (j, caps) in oracle.captures_iter(s).enumerate() {
                    let m = caps.get(0).unwrap();
                    expected.push_str(&s[last..m.start()]);
                    if j % 2 == 0 {
                        caps.expand(rep, &mut expected);
                    } else {
                        expected.push_str(m.as_str());
                    }
                    last = m.end();
                }
                expected.push_str(&s[last..]);
                tree::check(out.root());
                assert_eq!(
                    out.to_string(),
                    expected.replace("\r\n", "\n"),
                    "{p:?} -> {rep:?} on {s:?}"
                );
                assert_eq!(n, oracle.find_iter(s).count().div_ceil(2));
            }
        }
    }
}

#[test]
fn replace_matching_sees_ranges_and_can_reject_all() {
    let t = Text::from("a1 b22 c333");
    let re = Regex::new(r"\d+").unwrap();
    let mut seen = Vec::new();
    let (out, n) = t.replace_matching(&re, "#", |m| {
        seen.push(m.clone());
        m.len() > 1
    });
    assert_eq!(
        (out.to_string().as_str(), n, seen),
        ("a1 b# c#", 2, vec![1..2, 4..6, 8..11])
    );
    let (out, n) = t.replace_matching(&re, "<$0>", |_| false);
    assert!(n == 0 && out.ptr_eq(&t));
    let mut doc = Document::new("x x");
    assert_eq!(
        doc.replace_matching(&Regex::new("x").unwrap(), "y", |m| m.start == 2),
        1
    );
    assert_eq!(doc.text().to_string(), "x y");
    assert!(doc.undo() && !doc.undo());
    assert_eq!(
        doc.replace_matching(&Regex::new("x").unwrap(), "y", |_| false),
        0
    );
    assert!(!doc.undo(), "no accepted match, no undo step");
}

#[test]
fn replace_all_without_matches_keeps_the_version() {
    let t = Text::from("abc");
    let (out, n) = t.replace_all(&Regex::new("z").unwrap(), "y");
    assert!(n == 0 && out.ptr_eq(&t));
}

#[test]
fn replace_all_with_a_large_replacement() {
    let big = "z".repeat(MAX_ADD_BYTES + 1);
    let (out, n) = Text::from("a-a").replace_all(&Regex::new("a").unwrap(), &big);
    assert_eq!((n, out.len()), (2, 2 * big.len() + 1));
    assert_eq!(
        out.chunks().count(),
        3,
        "both matches share the one stored replacement"
    );
    tree::check(out.root());
}

#[test]
fn replace_all_keeps_typing_extensible() {
    let (out, _) = Text::from("ab").replace_all(&Regex::new("b").unwrap(), "c");
    let t = out.ins(out.len(), "d");
    assert_eq!(
        (t.to_string().as_str(), t.chunks().last()),
        ("acd", Some("cd"))
    );
}

#[test]
fn document_replace_all_is_one_undo_step() {
    let mut doc = Document::new("a a a");
    let before = doc.text().clone();
    assert_eq!(doc.replace_all(&Regex::new("a").unwrap(), "bb"), 3);
    assert_eq!(doc.text().to_string(), "bb bb bb");
    assert!(doc.undo() && doc.text().ptr_eq(&before));
    assert!(!doc.undo());
    assert_eq!(doc.replace_all(&Regex::new("z").unwrap(), "y"), 0);
    assert!(!doc.undo(), "no match, no undo step");
}

#[test]
fn literal_alternation_across_piece_boundaries() {
    // Unpatched regex-cursor 0.1.5 skips the middle match here: its literal
    // search restarted from the chunk left by the previous search.
    let t = Text::from("é").ins(0, "é").ins(0, "é");
    assert_eq!(t.chunks().count(), 3);
    let re = Regex::new("é|🦀").unwrap();
    assert_eq!(t.find_iter(&re).collect::<Vec<_>>(), [0..2, 2..4, 4..6]);
}

#[test]
fn a_span_that_ends_inside_a_piece_reads_no_chunk_past_it() {
    // Unpatched regex-cursor 0.1.5 underflows the end of the chunk here: its literal search reads on past the span to tell an
    // ambiguous match apart (`get_chunk_end`, vendor/regex-cursor/PATCHES.md).
    let t = Text::from("x").ins(0, "é ").ins(0, " € ");
    assert_eq!(t.chunks().count(), 3);
    let re = Regex::new("é|🦀").unwrap();
    assert_eq!(
        re.0.find(regex_cursor::Input::new(t.cursor_at(0)).range(0..7))
            .map(|m| m.range()),
        Some(5..7)
    );
}

#[test]
fn a_highlight_search_stops_at_its_deadline() {
    // `next_search_hl` with `'redrawtime'`: a deadline passed before a search ends the iteration with what was found; one that passes
    // inside a search (the clock is read at each window of text) gives `TimedOut` and ends it.
    let s: String = (0..400).map(|i| format!("line {i} with words\n")).collect();
    let t = Text::from(s.as_str());
    let (a, b) = (t.line_to_offset(100), t.line_to_offset(110));
    let past = Instant::now();
    let far = past + std::time::Duration::from_secs(3600);
    let one = std::time::Duration::from_millis(1);
    for p in ["line", r"l\w+", r"\s+x", r"(?s)zz.*qq"] {
        let re = Regex::new(p).unwrap();
        assert_eq!(t.find_iter_in_until(&re, a..b, past).count(), 0, "{p}");
        let all: Vec<_> = t.find_iter_in(&re, a..b).collect();
        assert_eq!(
            t.find_iter_in_core(&re, a..b, one, Some(far), 4, true)
                .collect::<Result<Vec<_>, _>>(),
            Ok(all),
            "{p}"
        );
    }
    // Inside a search: the patterns that read past the lines of the range, a window of 4 bytes, the deadline passed, no look between.
    for (p, budget) in [
        (r"\s+x", one),
        (r"(?s)zz.*qq", one),
        (r"(?s)zz.*qq", std::time::Duration::ZERO),
        (r"\s+line", one),
    ] {
        let re = Regex::new(p).unwrap();
        let got: Vec<_> = t
            .find_iter_in_core(&re, a..b, budget, Some(past), 4, false)
            .collect();
        assert_eq!(got, vec![Err(TimedOut)], "{p} {budget:?}");
    }
    // Each search of a pattern that goes over lines times out on its own: the one with no end after a near match, the one after the
    // anchored searches, an anchored one (the first search, to the line end, fits in a window of 64 bytes and does not).
    let t = Text::from(format!("ab\n{}", "x b ".repeat(200)).as_str());
    for (p, budget) in [
        (r"(?s)a.*b", one),
        (r"(?s)zz.*qq", std::time::Duration::ZERO),
        (r"(?s)a.*qq", std::time::Duration::from_secs(3600)),
    ] {
        let re = Regex::new(p).unwrap();
        let got: Vec<_> = t
            .find_iter_in_core(&re, 0..1, budget, Some(past), 64, false)
            .collect();
        assert_eq!(got, vec![Err(TimedOut)], "{p} {budget:?}");
    }
}

#[test]
fn a_newline_in_a_match_is_seen_in_every_kind_of_pattern() {
    // `has_newline` decides how far past its range `find_iter_in` reads: each kind of node, with and without a `\n`.
    let has = |p: &str| Regex::new(p).unwrap().2;
    for p in [
        r"\n",
        r"a\nb",
        r"[\n-z]",
        r"(?-u:[\n-z])",
        r"\s",
        r"(?s).",
        r"(a\n)+",
        r"(?:b|\n)",
        r"x(?:y|\n)z",
        r"[^a]",
    ] {
        assert!(has(p), "{p}");
    }
    for p in [
        "",
        "a",
        "[a-z]",
        r"(?-u:[a-z])",
        ".",
        r"\b",
        "^$",
        r"(?m)^a$",
        "(ab)+",
        "a|b",
        r"[^a\n]",
        r"\w+",
    ] {
        assert!(!has(p), "{p}");
    }
}

#[test]
fn invalid_pattern_is_an_error() {
    let err = Regex::new("(").err().expect("unclosed group");
    assert!(err.to_string().contains("unclosed group"), "{err}");
    let _: &dyn std::error::Error = &err;
}

fn boundaries(s: &str) -> impl Iterator<Item = usize> + '_ {
    (0..=s.len()).filter(|&i| s.is_char_boundary(i))
}

/// Text before the match in `rfind_before_crosses_windows`: past the 4 KiB first window and its
/// first doubling (several windows) without Miri interpreting 20 KB of scans.
#[cfg(not(miri))]
const WINDOWS_TEXT: usize = 20_000;
#[cfg(miri)]
const WINDOWS_TEXT: usize = 9_000;

#[test]
#[cfg_attr(
    miri,
    ignore = "regex engine logic, no unsafe: TextCursor reads are covered by cursor_* and literal_alternation_across_piece_boundaries"
)]
fn rfind_before_matches_a_brute_force_oracle() {
    let mut rng = Rng(21);
    let texts = texts(&mut rng);
    for p in patterns() {
        let (ours, oracle) = (Regex::new(p).unwrap(), regex::Regex::new(p).unwrap());
        for (t, s) in &texts {
            for off in boundaries(s) {
                // The largest start before `off` where a search from there starts right there.
                let expected = boundaries(s)
                    .filter(|&b| b < off)
                    .filter_map(|b| {
                        oracle
                            .find_at(s, b)
                            .filter(|m| m.start() == b)
                            .map(|m| m.range())
                    })
                    .last();
                assert_eq!(
                    t.rfind_before(&ours, off),
                    expected,
                    "{p:?} before {off} in {s:?}"
                );
            }
        }
    }
}

#[test]
fn rfind_before_crosses_windows() {
    // A match far before `off` needs several doubling windows; one at the end of the text is found too.
    let s = format!("x{}", "-".repeat(WINDOWS_TEXT));
    let t = Text::from(s.as_str());
    let re = Regex::new("x").unwrap();
    assert_eq!(t.rfind_before(&re, t.len()), Some(0..1));
    assert_eq!(t.rfind_before(&re, 0), None);
    assert_eq!(
        Text::from("ab").rfind_before(&Regex::new("").unwrap(), 2),
        Some(1..1)
    );
    assert_eq!(
        Text::from("ab").rfind_before(&Regex::new("$").unwrap(), 2),
        None
    );
    let e = std::panic::catch_unwind(|| Text::new().rfind_before(&re, 1)).unwrap_err();
    assert!(
        e.downcast_ref::<String>()
            .unwrap()
            .contains("out of bounds")
    );
}

#[test]
#[cfg_attr(
    miri,
    ignore = "regex engine logic, no unsafe: TextCursor reads are covered by cursor_* and literal_alternation_across_piece_boundaries"
)]
fn find_iter_in_matches_regex_in_a_range() {
    let mut rng = Rng(22);
    let texts = texts(&mut rng);
    for p in patterns() {
        let (ours, oracle) = (Regex::new(p).unwrap(), regex::Regex::new(p).unwrap());
        for (t, s) in &texts {
            for _ in 0..8 {
                let r = rng.range(s);
                // regex's own iteration from `r.start`, look-behind included, cut at the end.
                let next = |i: usize| {
                    (i + 1..=s.len() + 1)
                        .find(|&j| j > s.len() || s.is_char_boundary(j))
                        .unwrap()
                };
                let (mut expected, mut at, mut last_end) = (Vec::new(), r.start, None);
                while at <= s.len() {
                    let Some(m) = oracle.find_at(s, at) else {
                        break;
                    };
                    if m.start() >= r.end {
                        break;
                    }
                    // `regex` skips an empty match right where the previous match ended.
                    if m.is_empty() && Some(m.start()) == last_end {
                        at = next(m.start());
                        continue;
                    }
                    expected.push(m.range());
                    last_end = Some(m.end());
                    at = if m.is_empty() { next(m.end()) } else { m.end() };
                }
                let got: Vec<_> = t.find_iter_in(&ours, r.clone()).collect();
                assert_eq!(got, expected, "{p:?} in {r:?} of {s:?}");
                // With no time for the anchored searches of each start, and with all of it; with a deadline far off, in windows of
                // a few bytes.
                for budget in [std::time::Duration::ZERO, std::time::Duration::MAX / 4] {
                    let got: Vec<_> = t.find_iter_in_for(&ours, r.clone(), budget).collect();
                    assert_eq!(got, expected, "{p:?} in {r:?} of {s:?}, {budget:?}");
                    let far = Instant::now() + std::time::Duration::from_secs(3600);
                    let got: Vec<_> = t
                        .find_iter_in_core(&ours, r.clone(), budget, Some(far), 4, true)
                        .collect::<Result<_, _>>()
                        .unwrap();
                    assert_eq!(got, expected, "{p:?} in {r:?} of {s:?}, {budget:?}, until");
                }
                assert_eq!(
                    t.find_iter_in_until(
                        &ours,
                        r.clone(),
                        Instant::now() + std::time::Duration::from_secs(3600)
                    )
                    .collect::<Result<Vec<_>, _>>(),
                    Ok(expected.clone())
                );
            }
        }
    }
    // A pattern with a longest match is searched up to `range.end` plus that length: a match that starts in the range and ends past it
    // is whole, look-around past the span still sees the text; greedy and multi-line patterns have no longest match and are searched to
    // the end.
    let t = Text::from("xxabbbbb foobar a b b b b b\nb b");
    assert_eq!(
        t.find_iter_in(&Regex::new("ab{0,5}").unwrap(), 0..3)
            .collect::<Vec<_>>(),
        vec![2..8]
    );
    assert_eq!(
        t.find_iter_in(&Regex::new(r"\bfoo\b").unwrap(), 0..10)
            .count(),
        0
    );
    assert_eq!(
        t.find_iter_in(&Regex::new("a.*b").unwrap(), 15..17)
            .collect::<Vec<_>>(),
        vec![16..27]
    );
    assert_eq!(
        t.find_iter_in(&Regex::new(r"a[\s\S]*b").unwrap(), 15..17)
            .collect::<Vec<_>>(),
        vec![16..31]
    );
    assert_eq!(
        t.find_iter_in(&Regex::new("b").unwrap(), 0..4)
            .collect::<Vec<_>>(),
        vec![3..4]
    );
    let t = Text::from("ab");
    let (hi, lo) = (2, 1); // bindings: a literal reversed range trips clippy
    assert!(
        std::panic::catch_unwind(|| t.find_iter_in(&Regex::new("a").unwrap(), hi..lo).count())
            .is_err()
    );
    let e = std::panic::catch_unwind(|| t.find_iter_in(&Regex::new("a").unwrap(), 0..3).count())
        .unwrap_err();
    assert!(
        e.downcast_ref::<String>()
            .unwrap()
            .contains("invalid range")
    );
}

#[test]
#[cfg_attr(
    miri,
    ignore = "regex engine logic, no unsafe: TextCursor reads are covered by cursor_* and literal_alternation_across_piece_boundaries"
)]
fn replacement_at_expands_one_match() {
    let t = Text::from("k=v x=y");
    let re = Regex::new(r"(?<a>\w)=(\w)").unwrap();
    assert_eq!(
        t.replacement_at(&re, 0, "$2=${a}"),
        Some((0..3, "v=k".into()))
    );
    assert_eq!(
        t.replacement_at(&re, 1, "[$0]\r\n"),
        Some((4..7, "[x=y]\n".into()))
    );
    assert_eq!(t.replacement_at(&re, 5, "z"), None);
    let mut rng = Rng(23);
    let texts = texts(&mut rng);
    for p in patterns() {
        let (ours, oracle) = (Regex::new(p).unwrap(), regex::Regex::new(p).unwrap());
        for (t, s) in &texts {
            for off in boundaries(s) {
                for rep in ["<$0>", "$1|$2", "${w}"] {
                    let expected = oracle.captures_at(s, off).map(|c| {
                        let mut out = String::new();
                        c.expand(rep, &mut out);
                        (c.get(0).unwrap().range(), out)
                    });
                    assert_eq!(
                        t.replacement_at(&ours, off, rep),
                        expected,
                        "{p:?} at {off} in {s:?}"
                    );
                }
            }
        }
    }
    assert!(std::panic::catch_unwind(|| Text::new().replacement_at(&re, 1, "")).is_err());
}

/// Windows small enough to cut chars and pieces of the test texts in every way.
const SMALL_WINDOWS: &[usize] = &[4, 5, 7, 13];

fn far() -> Instant {
    Instant::now() + std::time::Duration::from_secs(3600)
}

#[test]
fn until_cursor_walks_the_text_in_windows_both_ways() {
    let mut rng = Rng(34);
    let mut texts = texts(&mut rng);
    let big = "é🦀ab".repeat(9);
    texts.push((Text::from(big.as_str()), big));
    for (t, s) in &texts {
        for &w in SMALL_WINDOWS {
            let mut c = Until::at(t, 0, w, far());
            assert!(c.utf8_aware());
            let mut seen = vec![(c.offset(), c.chunk().to_vec())];
            while c.advance() {
                seen.push((c.offset(), c.chunk().to_vec()));
            }
            let mut off = 0;
            for (o, chunk) in &seen {
                assert_eq!(*o, off, "w {w} on {s:?}");
                // Both ends go down to a char start: up to 3 bytes more than `w`, never empty.
                assert!(
                    chunk.len() < w + 4 && (!chunk.is_empty() || s.is_empty()),
                    "w {w} on {s:?}"
                );
                off += chunk.len();
            }
            assert_eq!(
                seen.iter().flat_map(|(_, c)| c.clone()).collect::<Vec<_>>(),
                s.as_bytes()
            );
            let mut back = vec![(c.offset(), c.chunk().to_vec())];
            while c.backtrack() {
                back.push((c.offset(), c.chunk().to_vec()));
            }
            back.reverse();
            assert_eq!(back, seen, "w {w} on {s:?}");
            // Started anywhere, the cursor is on the window that holds the offset (the last one at the end).
            for off in boundaries(s) {
                let c = Until::at(t, off, w, far());
                let end = c.offset() + c.chunk().len();
                assert!(
                    c.offset() <= off && (off < end || off == s.len() && end == s.len()),
                    "{off} w {w} on {s:?}"
                );
            }
        }
    }
}

#[test]
#[cfg_attr(
    miri,
    ignore = "regex engine logic, no unsafe: TextCursor reads are covered by cursor_* and literal_alternation_across_piece_boundaries"
)]
fn searches_with_a_far_deadline_match_the_ones_without() {
    let mut rng = Rng(35);
    let texts = texts(&mut rng);
    for p in patterns() {
        let re = Regex::new(p).unwrap();
        for (t, s) in &texts {
            for off in boundaries(s) {
                for &w in SMALL_WINDOWS {
                    assert_eq!(
                        t.find_from_in_windows(&re, off, far(), w),
                        Ok(t.find_from(&re, off)),
                        "{p:?} from {off} w {w} in {s:?}"
                    );
                }
                assert_eq!(
                    t.find_from_until(&re, off, far()),
                    Ok(t.find_from(&re, off)),
                    "{p:?} from {off} in {s:?}"
                );
                assert_eq!(
                    t.rfind_before_until(&re, off, far()),
                    Ok(t.rfind_before(&re, off)),
                    "{p:?} before {off} in {s:?}"
                );
            }
        }
    }
}

#[test]
fn a_search_past_its_deadline_times_out_unless_it_had_its_answer() {
    let s = format!("x{}", "-".repeat(WINDOWS_TEXT));
    let t = Text::from(s.as_str());
    let (x, z, past) = (
        Regex::new("x").unwrap(),
        Regex::new("z").unwrap(),
        Instant::now(),
    );
    assert_eq!(t.find_from_in_windows(&z, 0, past, 64), Err(TimedOut));
    assert_eq!(t.find_from_in_windows(&x, 0, past, 64), Ok(Some(0..1)));
    assert_eq!(
        t.rfind_with(t.len(), |p| t.find_from_in_windows(&x, p, past, 64)),
        Err(TimedOut)
    );
    assert_eq!(t.rfind_before_until(&z, 0, past), Ok(None));
    // One window of the public size: nothing to time out.
    assert_eq!(t.rfind_before_until(&x, t.len(), past), Ok(Some(0..1)));
    assert_eq!(TimedOut.to_string(), "search timed out");
    let e = std::panic::catch_unwind(|| Text::new().find_from_until(&x, 1, past)).unwrap_err();
    assert!(
        e.downcast_ref::<String>()
            .unwrap()
            .contains("out of bounds")
    );
}
