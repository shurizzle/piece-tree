//! Regex search through piece-tree's `Regex` (Rust `regex` syntax).

use std::{ops::Range, rc::Rc, time::Instant};

use piece_tree::{Regex, Text, TimedOut};

use super::graphemes;

/// Where the cursor lands relative to a match (vim's search offset: `/pat/e+1`).
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(super) enum Offset {
    #[default]
    None,
    /// `+N`/`-N`: lines below/above the match, linewise.
    Lines(isize),
    /// `s+N`/`b+N`: chars from the match start.
    Start(isize),
    /// `e+N`: chars from the match's last char, inclusive.
    End(isize),
}

impl Offset {
    /// Parses the part after the closing delimiter (`e`, `s-1`, `+2`, empty) as `do_search` does:
    /// what follows the offset is ignored (`/a/x` has none, `/a/e+x` is `e+1`).
    pub fn parse(s: &str) -> Offset {
        Offset::parse_len(s).0
    }

    /// [`Offset::parse`] and the bytes the offset takes (a `;` after them chains another search).
    pub fn parse_len(s: &str) -> (Offset, usize) {
        let b = s.as_bytes();
        let (kind, mut i): (fn(isize) -> Offset, usize) = match b.first() {
            Some(b'+' | b'-' | b'0'..=b'9') => (Offset::Lines, 0),
            Some(b'e') => (Offset::End, 1),
            Some(b's' | b'b') => (Offset::Start, 1),
            _ => return (Offset::None, 0),
        };
        let n = match b.get(i) {
            Some(&c @ (b'+' | b'-' | b'0'..=b'9')) => {
                let neg = c == b'-';
                let n = if c != b'+' && c != b'-' || b.get(i + 1).is_some_and(u8::is_ascii_digit) {
                    // `atol`: the digits after the sign, saturating.
                    let d = i + usize::from(!c.is_ascii_digit());
                    let n = b[d..]
                        .iter()
                        .take_while(|c| c.is_ascii_digit())
                        .fold(0isize, |n, &d| {
                            n.saturating_mul(10).saturating_add(isize::from(d - b'0'))
                        });
                    if neg { -n } else { n }
                } else if neg {
                    -1
                } else {
                    1
                };
                // (The sign or first digit, then the digits after it.)
                i += 1;
                i += b[i..].iter().take_while(|c| c.is_ascii_digit()).count();
                n
            }
            _ => 0,
        };
        (kind(n), i)
    }
}

/// A compiled search: pattern, regex, direction of the `/`/`?` that set it, and its offset.
#[derive(Clone)]
pub(super) struct Search {
    pub pat: String,
    pub re: Rc<Regex>,
    pub back: bool,
    pub offset: Offset,
    /// `magic` of a ShaDa search pattern entry.
    pub magic: bool,
    /// `no_scs` of a ShaDa search pattern entry (`smartcase` off).
    pub no_scs: bool,
    /// Time the pattern was saved (`spats[].timestamp`).
    pub timestamp: i64,
    /// Additional data from a ShaDa file.
    pub additional: crate::editor::buffers::AdditionalData,
}

impl Search {
    pub fn new(pat: &str) -> Result<Search, String> {
        Regex::new(pat)
            .map(|re| Search {
                pat: pat.into(),
                re: Rc::new(re),
                back: false,
                offset: Offset::None,
                magic: true,
                no_scs: false,
                timestamp: 0,
                additional: Default::default(),
            })
            .map_err(|e| format!("Invalid pattern: {e}"))
    }

    /// `*`/`#`: `word` as a whole word when it is an identifier (`whole`, Neovim's `\<`/`\>`), else as it is; ignoring case with
    /// `ignorecase` (`smartcase` does not apply, as in vim).
    pub fn word(word: &str, whole: bool, ignore_case: bool) -> Search {
        let b = if whole { r"\b" } else { "" };
        Search::new(&format!(
            "{}{b}{}{b}",
            if ignore_case { "(?i)" } else { "" },
            regex::escape(word)
        ))
        .expect("an escaped word is a valid pattern")
    }
}

/// `\c` and `\C` anywhere in a pattern (`regcomp_start`: `RF_ICASE`, `RF_NOICASE`): the pattern without them and the case
/// they ask for; `\c` wins over `\C`, both over 'ignorecase' and 'smartcase'.
pub(super) fn case_flags(pat: &str) -> (std::borrow::Cow<'_, str>, Option<bool>) {
    if !pat.contains("\\c") && !pat.contains("\\C") {
        return (pat.into(), None);
    }
    let (mut out, mut flag) = (String::with_capacity(pat.len()), None);
    let mut it = pat.chars();
    while let Some(c) = it.next() {
        if c != '\\' {
            out.push(c);
            continue;
        }
        match it.next() {
            Some('c') => flag = Some(true),
            Some('C') => flag = flag.or(Some(false)),
            Some(n) => {
                out.push(c);
                out.push(n);
            }
            None => out.push(c),
        }
    }
    (out.into(), flag)
}

/// `pat` as a Rust regex over a String that ignores case for `ic`, or as its `\c`/`\C` say.
pub(super) fn with_case(pat: &str, ic: bool) -> String {
    with_case_in(pat, ic, false)
}

/// `with_case` over the lines of a buffer (`lines`) or a String.
pub(super) fn with_case_in(pat: &str, ic: bool, lines: bool) -> String {
    let (pat, flag) = case_flags(pat);
    let pat = vim_classes(&pat, lines);
    if flag.unwrap_or(ic) {
        format!("(?i){pat}")
    } else {
        pat.into_owned()
    }
}

/// The character classes of Vim's patterns (`\s \d \w \a \l \u \x \o \h`, their negations in uppercase, the `\_` forms that
/// also take a line break) as the ASCII classes `regexp.c` gives them. Over the `lines` of a buffer a negation takes no line break
/// (in Vim a line end is no char), over a String it takes a `\n` as any other char. Inside
/// `[...]` nothing changes. The output has no such atom left, so translating twice is harmless.
// shortcut: `\i`, `\k`, `\f`, `\p` and their negations are left to the `regex` crate (they follow 'isident', 'iskeyword',
// 'isfname', 'isprint'), when a pattern needs them, pass the buffer's char tables here.
pub(super) fn vim_classes(pat: &str, lines: bool) -> std::borrow::Cow<'_, str> {
    if !pat.contains('\\') {
        return pat.into();
    }
    let (mut out, mut it) = (
        String::with_capacity(pat.len() + 16),
        pat.chars().peekable(),
    );
    let mut in_class = false;
    while let Some(c) = it.next() {
        if in_class {
            out.push(c);
            match c {
                '\\' => out.extend(it.next()),
                '[' if it.peek() == Some(&':') => {
                    // `[:alpha:]`: up to its `:]`.
                    while let Some(n) = it.next() {
                        out.push(n);
                        if n == ':' && it.peek() == Some(&']') {
                            out.extend(it.next());
                            break;
                        }
                    }
                }
                ']' => in_class = false,
                _ => {}
            }
            continue;
        }
        if c == '[' {
            out.push(c);
            in_class = true;
            // A `]` first (after `^`) is itself.
            if it.peek() == Some(&'^') {
                out.extend(it.next());
            }
            if it.peek() == Some(&']') {
                out.extend(it.next());
            }
            continue;
        }
        if c != '\\' {
            out.push(c);
            continue;
        }
        let nl = it.peek() == Some(&'_');
        let mut look = it.clone();
        if nl {
            look.next();
        }
        match look.next().and_then(super::flp::class_of) {
            Some((set, neg)) => {
                it = look;
                let set = set.replace('\t', "\\t");
                out.push_str(&match (neg, nl) {
                    (false, false) => format!("[{set}]"),
                    (false, true) => format!("[{set}\\n]"),
                    (true, false) if lines => format!("[^{set}\\n]"),
                    (true, _) => format!("[^{set}]"),
                });
            }
            None => {
                out.push(c);
                out.extend(it.next());
            }
        }
    }
    out.into()
}

/// `searchit` without 'wrapscan': the end of the text was reached without a match.
pub(super) fn no_wrap_error(back: bool, pat: &str) -> String {
    if back {
        format!("E384: Search hit TOP without match for: {pat}")
    } else {
        format!("E385: Search hit BOTTOM without match for: {pat}")
    }
}

/// One search of a `/` or `?` command: its pattern (empty for the last one), whether it goes backward, its offset (none when nothing
/// was typed for it, `/<CR>`: the last offset stays).
pub(super) type Segment<'a> = (&'a str, bool, Option<Offset>);

/// The searches of what was typed after `/` (or `?`, `delim`): `/pat/;/foo/+3;?bar` is three (`do_search`), each from where the one
/// before put the cursor. The flag is a `;` followed by neither `/` nor `?` after the last one (`E386` once they are done).
pub(super) fn segments(typed: &str, delim: char) -> (Vec<Segment<'_>>, bool) {
    let (mut rest, mut delim) = (typed, delim);
    let mut out = Vec::new();
    loop {
        let (pat, off) = split_typed(rest, delim);
        let (offset, n) = Offset::parse_len(off);
        out.push((pat, delim == '?', (!rest.is_empty()).then_some(offset)));
        let Some(next) = off[n..].strip_prefix(';') else {
            return (out, false);
        };
        delim = match next.chars().next() {
            Some(d @ ('/' | '?')) => d,
            _ => return (out, true),
        };
        rest = &next[1..];
    }
}

/// Splits what was typed after `/` (or `?`, `delim`) into the pattern and the offset text, at
/// the first unescaped delimiter.
pub(super) fn split_typed(typed: &str, delim: char) -> (&str, &str) {
    let mut escaped = false;
    for (i, c) in typed.char_indices() {
        if c == delim && !escaped {
            return (&typed[..i], &typed[i + 1..]);
        }
        escaped = c == '\\' && !escaped;
    }
    (typed, "")
}

/// First match starting at or after byte `next` (just past the cursor), or the first match of
/// the text when there is none; the flag says it wrapped (started at or before `cur`).
pub(super) fn find_forward(
    text: &Text,
    re: &Regex,
    cur: usize,
    next: usize,
) -> Option<(Range<usize>, bool)> {
    find_forward_until(text, re, cur, next, None).expect("no deadline")
}

/// [`find_forward`] that gives up at `deadline` (`TimedOut`), as `searchit` with `sa_tm`; the
/// try and the wrap share it.
pub(super) fn find_forward_until(
    text: &Text,
    re: &Regex,
    cur: usize,
    next: usize,
    deadline: Option<Instant>,
) -> Result<Option<(Range<usize>, bool)>, TimedOut> {
    let from = |p| {
        deadline.map_or_else(
            || Ok(text.find_from(re, p)),
            |d| text.find_from_until(re, p, d),
        )
    };
    if let Some(m) = from(next)? {
        return Ok(Some((m, false)));
    }
    Ok(from(0)?.map(|m| {
        let wrapped = m.start <= cur;
        (m, wrapped)
    }))
}

/// Last match starting before byte `cur` (`Text::rfind_before`), or the last of the text.
pub(super) fn find_backward(text: &Text, re: &Regex, cur: usize) -> Option<(Range<usize>, bool)> {
    find_backward_until(text, re, cur, None).expect("no deadline")
}

/// [`find_backward`] that gives up at `deadline` (see [`find_forward_until`]).
pub(super) fn find_backward_until(
    text: &Text,
    re: &Regex,
    cur: usize,
    deadline: Option<Instant>,
) -> Result<Option<(Range<usize>, bool)>, TimedOut> {
    let before = |p| {
        deadline.map_or_else(
            || Ok(text.rfind_before(re, p)),
            |d| text.rfind_before_until(re, p, d),
        )
    };
    if let Some(m) = before(cur)? {
        return Ok(Some((m, false)));
    }
    // Nothing before: wrap to the last match, which then starts at or after `cur`.
    let last = match before(text.len())? {
        Some(m) => m,
        None => match deadline.map_or_else(
            || Ok(text.find_from(re, text.len())),
            |d| text.find_from_until(re, text.len(), d),
        )? {
            Some(m) => m,
            None => return Ok(None),
        },
    };
    Ok(Some((last, true)))
}

/// Non-empty matches starting in lines `lines` (from `Text::find_iter_in` over their bytes),
/// cut into cluster column ranges per line: entry `i` is for line `lines.start + i`. Matches spanning line
/// breaks are split at them.
/// The search is the one of a highlight with until `deadline` (`next_search_hl` with `'redrawtime'`): the matches found in time, and
/// how it ended.
pub(super) fn visible_matches(
    text: &Text,
    re: &Regex,
    lines: Range<usize>,
    deadline: std::time::Instant,
) -> (Vec<Vec<Range<usize>>>, HlEnd) {
    if lines.is_empty() {
        return (Vec::new(), HlEnd::All);
    }
    let (start, end) = (
        text.line_to_offset(lines.start),
        text.line_end(lines.end - 1),
    );
    let mut timed_out = false;
    let found: Vec<Range<usize>> = text
        .find_iter_in_until(re, start..end, deadline)
        .map_while(|r| r.map_err(|_| timed_out = true).ok())
        .collect();
    let how = if timed_out {
        HlEnd::TimedOut
    } else if std::time::Instant::now() >= deadline {
        HlEnd::Late
    } else {
        HlEnd::All
    };
    (visible_ranges(text, found, lines), how)
}

/// How the search of a highlight ended: with all its matches, with the time gone between two searches (lines may be left out), or
/// with a search that ran past the time (Neovim stops using the pattern: `set_no_hlsearch` for 'hlsearch').
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum HlEnd {
    All,
    Late,
    TimedOut,
}

/// The byte ranges `ranges` (in order, none empty is drawn) as cluster columns per line of `lines`, split at line breaks.
pub(super) fn visible_ranges(
    text: &Text,
    ranges: impl IntoIterator<Item = Range<usize>>,
    lines: Range<usize>,
) -> Vec<Vec<Range<usize>>> {
    let mut out = vec![Vec::new(); lines.len()];
    if lines.is_empty() {
        return out;
    }
    let (start, end) = (
        text.line_to_offset(lines.start),
        text.line_end(lines.end - 1),
    );
    // Matches come in order, so the column of each one is counted from the previous one: a
    // line with many matches costs its length once, not once per match. The lines are read once (in
    // place unless they span several pieces) so each count is a slice, not a tree descent.
    let region = text.slice(start..end);
    // Cluster column and start byte of the cluster holding `b`, counted from `a` (a cluster start).
    let locate = |a: usize, b: usize| {
        let (c, rel) = graphemes::locate(&region[a - start..], b - a);
        (c, a + rel)
    };
    let (mut l, mut line_end) = (lines.start, text.line_end(lines.start));
    let (mut at, mut col) = (start, 0);
    for m in ranges
        .into_iter()
        .filter(|m| !m.is_empty() && m.end > start && m.start <= end)
    {
        let m = m.start.max(start)..m.end.min(text.len());
        while m.start > line_end {
            (l, at, col) = (l + 1, line_end + 1, 0);
            line_end = text.line_end(l);
        }
        let (dc, cluster) = locate(at, m.start);
        let c0 = col + dc;
        (at, col) = (cluster, c0);
        if m.end <= line_end {
            // The last cluster touched by the match ends the range.
            out[l - lines.start].push(c0..c0 + locate(at, m.end - 1).0 + 1);
            continue;
        }
        // Spanning line breaks: split at them.
        let l1 = text.offset_to_line(m.end);
        let s1 = text.line_to_offset(l1);
        let c1 = if m.end > s1 {
            graphemes::col_of(&text.line(l1), m.end - 1 - s1) + 1
        } else {
            0
        };
        for k in l..=l1.min(lines.end - 1) {
            let from = if k == l { c0 } else { 0 };
            let to = if k == l1 {
                c1
            } else {
                graphemes::count(&text.line(k))
            };
            if from < to {
                out[k - lines.start].push(from..to);
            }
        }
    }
    out
}

#[cfg(test)]
#[allow(clippy::single_range_in_vec_init)] // expected per-line match lists
mod tests {
    use super::*;
    use piece_tree::Document;

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn invalid_patterns_report_the_cause() {
        let e = Search::new("(").err().unwrap();
        assert!(
            e.starts_with("Invalid pattern: ") && e.len() > "Invalid pattern: ".len(),
            "{e}"
        );
        assert_eq!(Search::word("foo", true, false).pat, r"\bfoo\b");
        assert_eq!(Search::word("foo", true, true).pat, r"(?i)\bfoo\b");
        assert_eq!(Search::word("a.b", false, false).pat, r"a\.b");
        assert_eq!(with_case(r"\cb", false), "(?i)b");
        assert_eq!(with_case(r"b\C", true), "b");
        assert_eq!(with_case(r"\Cb\c", false), "(?i)b");
        assert_eq!(with_case(r"\\c\", false), r"\\c\");
        assert_eq!(
            with_case(r"^Vim(\a+):\d\D", false),
            r"^Vim([A-Za-z]+):[0-9][^0-9]"
        );
        assert_eq!(with_case_in(r"\D", true, true), r"(?i)[^0-9\n]");
        assert_eq!(
            vim_classes(r"\_s\_S\s\\a[\d\a[:alpha:]\]]\x\k", true),
            r"[ \t\n][^ \t][ \t]\\a[\d\a[:alpha:]\]][0-9A-Fa-f]\k"
        );
        assert_eq!(vim_classes(r"[]\a][^]\a]\", false), r"[]\a][^]\a]\");
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn offsets_and_typed_splits() {
        let cases = [
            ("", Offset::None),
            ("e", Offset::End(0)),
            ("e-1", Offset::End(-1)),
            ("s+2", Offset::Start(2)),
            ("b-", Offset::Start(-1)),
            ("+", Offset::Lines(1)),
            ("-3", Offset::Lines(-3)),
            ("2", Offset::Lines(2)),
            ("0", Offset::Lines(0)),
            // What follows the offset is ignored, as `do_search` does.
            ("x", Offset::None),
            ("e+x", Offset::End(1)),
            ("b-x", Offset::Start(-1)),
            ("e2x", Offset::End(2)),
            ("+-", Offset::Lines(1)),
            ("sx", Offset::Start(0)),
            ("99999999999999999999999", Offset::Lines(isize::MAX)),
            ("-99999999999999999999999", Offset::Lines(-isize::MAX)),
        ];
        for (s, want) in cases {
            assert_eq!(Offset::parse(s), want, "{s}");
        }
        assert_eq!(split_typed("a/b/e", '/'), ("a", "b/e"));
        assert_eq!(split_typed(r"a\/b/e", '/'), (r"a\/b", "e"));
        assert_eq!(split_typed(r"a\\/e", '/'), (r"a\\", "e"));
        assert_eq!(split_typed("a?", '?'), ("a", ""));
        assert_eq!(split_typed("abc", '/'), ("abc", ""));
        for (s, want) in [
            ("e+2;", 3),
            ("-;", 1),
            ("12x", 2),
            ("s", 1),
            (";", 0),
            ("b-x", 2),
        ] {
            assert_eq!(Offset::parse_len(s).1, want, "{s}");
        }
        assert_eq!(
            segments("a/e;?b?+1;/", '/'),
            (
                vec![
                    ("a", false, Some(Offset::End(0))),
                    ("b", true, Some(Offset::Lines(1))),
                    ("", false, None)
                ],
                false
            )
        );
        assert_eq!(
            segments("a/;x", '/'),
            (vec![("a", false, Some(Offset::None))], true)
        );
        assert_eq!(
            segments("a/x;/b", '/'),
            (vec![("a", false, Some(Offset::None))], false)
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn forward_and_backward_wrap() {
        let t = Text::from("a1 b22 c3");
        let re = Regex::new(r"\d+").unwrap();
        assert_eq!(find_forward(&t, &re, 0, 1), Some((1..2, false)));
        assert_eq!(find_forward(&t, &re, 1, 2), Some((4..6, false)));
        assert_eq!(find_forward(&t, &re, 8, 9), Some((1..2, true)));
        assert_eq!(find_backward(&t, &re, 4), Some((1..2, false)));
        assert_eq!(find_backward(&t, &re, 1), Some((8..9, true)));
        let z = Regex::new("z").unwrap();
        assert_eq!(
            (find_forward(&t, &z, 0, 1), find_backward(&t, &z, 0)),
            (None, None)
        );
        // Only an empty match at the very end: found when wrapping backward.
        assert_eq!(
            find_backward(&t, &Regex::new("$").unwrap(), 0),
            Some((9..9, true))
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn finds_matches_across_pieces() {
        let mut doc = Document::new("cd");
        doc.insert(0, "cdab");
        doc.insert(0, "xab");
        let t = doc.text();
        assert_eq!(t.chunks().collect::<Vec<_>>(), ["xab", "cdab", "cd"]);
        let re = Regex::new("bc").unwrap();
        assert_eq!(find_forward(t, &re, 0, 1), Some((2..4, false)));
        assert_eq!(find_forward(t, &re, 2, 3), Some((6..8, false)));
        assert_eq!(find_backward(t, &re, 6), Some((2..4, false)));
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn visible_matches_per_line() {
        let visible_matches_far = |t: &Text, re: &Regex, lines: Range<usize>| {
            visible_matches(
                t,
                re,
                lines,
                std::time::Instant::now() + std::time::Duration::from_secs(3600),
            )
            .0
        };
        let re = |p| Regex::new(p).unwrap();
        let t = Text::from("日a日a\nfoo\nbar foo");
        assert_eq!(
            visible_matches_far(&t, &re("a"), 0..3),
            [vec![1..2, 3..4], vec![], vec![1..2]]
        );
        assert_eq!(
            visible_matches_far(&t, &re("x*"), 0..3),
            vec![Vec::<Range<usize>>::new(); 3]
        );
        // Spanning a line break: split per line; only the visible lines.
        assert_eq!(
            visible_matches_far(&t, &re("o\nb"), 1..3),
            [vec![2..3], vec![0..1]]
        );
        assert_eq!(visible_matches_far(&t, &re("a\nf"), 0..1), [vec![3..4]]);
        assert_eq!(visible_matches_far(&t, &re(r"\bfoo\b"), 2..3), [vec![4..7]]);
        assert!(visible_matches_far(&t, &re("a"), 1..1).is_empty());
        assert_eq!(
            visible_matches_far(&t, &re("\n"), 0..2),
            vec![Vec::<Range<usize>>::new(); 2]
        );
    }
}
