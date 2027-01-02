//! Regex search through piece-tree's `Regex` (Rust `regex` syntax).

use std::{ops::Range, rc::Rc, time::Instant};

use piece_tree::{Regex, Text, TimedOut};
use regex_syntax::hir::{ClassUnicode, ClassUnicodeRange};

use super::graphemes;
use super::options::Options;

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
    /// What `re` is compiled from, to compile it again for the options of a later use (`last_pat_prog`, `searchit` with
    /// `RE_LAST`); None: `re` as it is.
    pub src: Option<Src>,
    /// The regex for the options it was last compiled with.
    pub cache: std::cell::RefCell<Option<(ReKey, Rc<Regex>)>>,
}

/// The source of a search regex that follows the options.
#[derive(Clone)]
pub(super) enum Src {
    /// A pattern as `Options::case_pattern` takes it.
    Pat(String),
    /// `*`/`#`: a Rust regex, 'ignorecase' without 'smartcase'.
    Word(String),
}

/// The options a search regex depends on: 'iskeyword', 'isident', 'isfname', 'ignorecase', 'smartcase'.
#[derive(Clone, PartialEq)]
pub(super) struct ReKey(String, String, String, bool, bool);

impl ReKey {
    fn of(o: &Options) -> ReKey {
        ReKey(
            o.iskeyword.clone(),
            o.isident.clone(),
            o.isfname.clone(),
            o.ignorecase,
            o.smartcase,
        )
    }

    fn is(&self, o: &Options) -> bool {
        self.0 == o.iskeyword
            && self.1 == o.isident
            && self.2 == o.isfname
            && self.3 == o.ignorecase
            && self.4 == o.smartcase
    }
}

impl Search {
    /// `src` is what `re` was compiled from with the options `o` (None: with other flags, compiled again at the first use).
    pub fn with_src(mut self, src: Src, o: Option<&Options>) -> Search {
        self.cache = o.map(|o| (ReKey::of(o), self.re.clone())).into();
        self.src = Some(src);
        self
    }

    /// The regex for the buffer options `o`, as Neovim compiles the last pattern again each time it is used (`n`, 'hlsearch'):
    /// rebuilt only when the options it depends on changed.
    pub fn regex(&self, o: &Options) -> Rc<Regex> {
        let Some(src) = &self.src else {
            return self.re.clone();
        };
        let mut c = self.cache.borrow_mut();
        if let Some((k, re)) = c.as_ref()
            && k.is(o)
        {
            return re.clone();
        }
        let full = match src {
            Src::Pat(p) => format!("(?m){}", o.case_pattern_scs(p, !self.no_scs)),
            Src::Word(w) if o.ignorecase => format!("(?i){w}"),
            Src::Word(w) => w.clone(),
        };
        let re = Regex::new(&full).map_or_else(|_| self.re.clone(), Rc::new);
        *c = Some((ReKey::of(o), re.clone()));
        re
    }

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
                src: None,
                cache: None.into(),
            })
            .map_err(|e| {
                if e678(pat) {
                    E678.to_string()
                } else {
                    format!("Invalid pattern: {e}")
                }
            })
    }

    /// `*`/`#`: `word` as a whole word when it is an identifier (`whole`, Neovim's `\<`/`\>`), else as it is; ignoring case with
    /// `ignorecase` (`smartcase` does not apply, as in vim).
    pub fn word(word: &str, whole: bool, ignore_case: bool) -> Search {
        let b = if whole { r"\b" } else { "" };
        let w = format!("{b}{}{b}", regex::escape(word));
        let s = Search::new(&format!("{}{w}", if ignore_case { "(?i)" } else { "" }))
            .expect("an escaped word is a valid pattern");
        // (Compiled again at the first use: the key of the options is not known here.)
        s.with_src(Src::Word(w), None)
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

/// `pat` as a Rust regex over a String that ignores case for `ic`, or as its `\c`/`\C` say; `o` gives the char tables of its
/// classes.
pub(super) fn with_case(pat: &str, ic: bool, o: &Options) -> String {
    with_case_in(pat, ic, false, o)
}

/// `with_case` over the lines of a buffer (`lines`) or a String.
pub(super) fn with_case_in(pat: &str, ic: bool, lines: bool, o: &Options) -> String {
    let (pat, flag) = case_flags(pat);
    let ic = flag.unwrap_or(ic);
    let pat = vim_classes(&pat, lines, ic, o);
    if ic {
        format!("(?i){pat}")
    } else {
        pat.into_owned()
    }
}

/// The character classes of Vim's patterns as `regexp.c` reads them (the NFA engine, the one Neovim picks): the atoms
/// `\s \d \w \a \l \u \x \o \h` (ASCII), `\i \k \f \p` (the tables of 'isident', the buffer's 'iskeyword' (`rex.reg_buf`),
/// 'isfname', `vim_isprintc`), their uppercase forms (a negation, or for the four tables the set without digits), the `\_`
/// forms that also take a line break, and the collections `[...]` (`[:name:]`, `[=x=]`, `[.x.]`, the escapes `\e \t \r \b
/// \n \d123 \o40 \x20 \u20AC \U...` unless 'cpoptions' has `l`, ranges, `[^...]`). Over the `lines` of a buffer a class takes
/// no line break but with `\_` or `\n` (in Vim a line end is no char), over a String a `\n` is a char as any other. A class
/// matches by its own case under `ic` (`check_char_class`, `ri_upper`), only the chars and ranges of a collection fold.
pub(super) fn vim_classes<'a>(
    pat: &'a str,
    lines: bool,
    ic: bool,
    o: &Options,
) -> std::borrow::Cow<'a, str> {
    if !pat.contains(['\\', '[']) {
        return pat.into();
    }
    let cs: Vec<char> = pat.chars().collect();
    let mut out = String::with_capacity(pat.len() + 16);
    let mut i = 0;
    while i < cs.len() {
        let c = cs[i];
        if c == '[' {
            match collection(&cs, i, false, lines, ic, o) {
                Some((class, next)) => {
                    out.push_str(&class);
                    i = next;
                }
                // No `]`: the `[` is itself.
                None => {
                    out.push_str("\\[");
                    i += 1;
                }
            }
            continue;
        }
        if c != '\\' {
            out.push(c);
            i += 1;
            continue;
        }
        let nl = cs.get(i + 1) == Some(&'_');
        let at = i + 1 + usize::from(nl);
        if nl
            && cs.get(at) == Some(&'[')
            && let Some((class, next)) = collection(&cs, at, true, lines, ic, o)
        {
            out.push_str(&class);
            i = next;
            continue;
        }
        let Some(&k) = cs.get(at) else {
            out.extend(&cs[i..]);
            break;
        };
        if let Some((set, neg)) = super::flp::class_of(k) {
            let set = set.replace('\t', "\\t");
            let class = match (neg, nl) {
                (false, false) => format!("[{set}]"),
                (false, true) => format!("[{set}\\n]"),
                (true, false) if lines => format!("[^{set}\\n]"),
                (true, _) => format!("[^{set}]"),
            };
            if ic && matches!(k, 'l' | 'L' | 'u' | 'U') {
                out.push_str(&format!("(?-i:{class})"));
            } else {
                out.push_str(&class);
            }
            i = at + 1;
        } else if let Some(mut set) = table_atom(k, o) {
            line_break(&mut set, lines, nl);
            out.push_str(&render(&set, ic));
            i = at + 1;
        } else if !nl && let Some(ch) = abbr_char(k) {
            // `backslash_trans` of `peekchr` (REGEXP_ABBR): the Rust `\e` does not exist and its `\b` is a word boundary.
            out.push_str(&format!(r"\x{{{:X}}}", u32::from(ch)));
            i = at + 1;
        } else if !nl
            && k == '%'
            && let Some(&kind) = cs.get(at + 1)
            && matches!(kind, 'd' | 'o' | 'x' | 'u' | 'U')
        {
            // `\%d123`, `\%o40`, `\%x2a`, `\%u20AC`, `\%U...` (`nfa_regatom`): a NUL is the char the text stores for it. No
            // digit, or a number past `INT_MAX`, is `E678`: a pattern that does not compile.
            match percent_char(&cs, at + 1) {
                Some((nr, next)) => {
                    // (rim keeps a NUL of a line as a NUL, Neovim as the NL a String has.)
                    let nr = if nr == 0 && !lines { 10 } else { nr };
                    match char::from_u32(nr) {
                        Some(ch) => out.push_str(&format!(r"\x{{{:X}}}", u32::from(ch))),
                        // (Surrogates and what is past Unicode are no char of the text: nothing matches.)
                        None => out.push_str(r"[^\x00-\x{10FFFF}]"),
                    }
                    i = next;
                }
                None => {
                    out.push_str(r"\%");
                    out.push(kind);
                    out.push('(');
                    i = at + 2;
                }
            }
        } else {
            out.push(c);
            out.push(cs[i + 1]);
            i += 2;
        }
    }
    out.into()
}

/// `backslash_trans` of the REGEXP_ABBR letters that are no atom outside a collection (`\n`, `\d`, `\o`, `\x`, `\u`, `\U`
/// are): `\r`, `\t`, `\e`, `\b`.
fn abbr_char(k: char) -> Option<char> {
    match k {
        'r' => Some('\r'),
        't' => Some('\t'),
        'e' => Some('\u{1b}'),
        'b' => Some('\u{8}'),
        _ => None,
    }
}

/// `getdecchrs`, `getoctchrs`, `gethexchrs` at the letter of `\%d`, `\%o`, `\%x`, `\%u`, `\%U`: the number and the index
/// past its digits; None without a digit or past `INT_MAX`.
fn percent_char(cs: &[char], p: usize) -> Option<(u32, usize)> {
    let (radix, max) = match cs[p] {
        'd' => (10, usize::MAX),
        'o' => (8, 3),
        'x' => (16, 2),
        'u' => (16, 4),
        _ => (16, 8),
    };
    let (mut nr, mut q) = (0i64, p + 1);
    while q - p - 1 < max && (radix != 8 || nr < 0o40) {
        let Some(d) = cs
            .get(q)
            .and_then(|c| c.is_ascii().then(|| c.to_digit(radix)).flatten())
        else {
            break;
        };
        nr = (nr * i64::from(radix) + i64::from(d)).min(i64::from(i32::MAX) + 1);
        q += 1;
    }
    (q > p + 1 && nr <= i64::from(i32::MAX)).then_some((nr as u32, q))
}

const E678: &str = "E678: Invalid character after \\%[dxouU]";

/// Whether the translation `rx` of `vim_classes` holds the `\%d(` it writes for a `\%[dxouU]` without a number: nothing
/// else leaves an unescaped `\%` and a letter of them before a `(`.
fn e678(rx: &str) -> bool {
    let b = rx.as_bytes();
    let mut i = 0;
    while i + 3 < b.len() {
        if b[i] == b'\\' {
            if b[i + 1] == b'%' && b"doxuU".contains(&b[i + 2]) && b[i + 3] == b'(' {
                return true;
            }
            i += 2;
        } else {
            i += 1;
        }
    }
    false
}

/// The error of a pattern that does not compile: `E678` of a `\%[dxouU]` without a number (`nfa_regatom`), else `E383`.
pub(crate) fn bad_pattern(pat: &str, o: &Options) -> String {
    if e678(&vim_classes(pat, false, false, o)) {
        E678.to_string()
    } else {
        format!("E383: Invalid search string: {pat}")
    }
}

/// A line break in `set`: over `lines` only when `nl` asks for one (`\_`, `\n`), over a String as the class has it.
fn line_break(set: &mut ClassUnicode, lines: bool, nl: bool) {
    let n = ClassUnicode::new([ClassUnicodeRange::new('\n', '\n')]);
    if nl {
        set.union(&n);
    } else if lines {
        set.difference(&n);
    }
}

/// `set` in the syntax of the `regex` crate, kept to its own case under `ic` (its chars are folded already where they fold).
fn render(set: &ClassUnicode, ic: bool) -> String {
    use std::fmt::Write;
    let mut s = String::from(if ic { "(?-i:[" } else { "[" });
    if set.ranges().is_empty() {
        s.push_str(r"^\x00-\x{10FFFF}");
    }
    for r in set.ranges() {
        let _ = write!(s, r"\x{{{:X}}}", u32::from(r.start()));
        if r.end() != r.start() {
            let _ = write!(s, r"-\x{{{:X}}}", u32::from(r.end()));
        }
    }
    s.push(']');
    if ic {
        s.push(')');
    }
    s
}

/// The chars from `a` to `b` (surrogates and what is past Unicode left out).
fn range(a: u32, b: u32) -> ClassUnicode {
    let lo = char::from_u32(a).or_else(|| (a <= 0xE000).then_some('\u{E000}'));
    let hi = char::from_u32(b.min(0x10FFFF)).or(Some('\u{D7FF}'));
    match (lo, hi) {
        (Some(lo), Some(hi)) if lo <= hi => ClassUnicode::new([ClassUnicodeRange::new(lo, hi)]),
        _ => ClassUnicode::empty(),
    }
}

/// The bytes 1 to 255 that `f` takes, as chars.
fn byte_set(f: impl Fn(u32) -> bool) -> ClassUnicode {
    ClassUnicode::new(
        (1u8..=255)
            .filter(|&c| f(u32::from(c)))
            .map(|c| ClassUnicodeRange::new(char::from(c), char::from(c))),
    )
}

/// `vim_isIDc`: 'isident', no char above 255.
fn ident_set(o: &Options) -> ClassUnicode {
    let mut tab = [false; 256];
    super::wordclass::parse_isopt(&o.isident, &mut tab);
    byte_set(|c| tab[c as usize])
}

/// `vim_iswordc_buf`: 'iskeyword', above 255 the word class.
fn keyword_set(o: &Options) -> ClassUnicode {
    let mut set = byte_set(|c| o.kw.has(c));
    set.union(&super::wordclass::KEYWORD_HIGH);
    set
}

/// `vim_isfilec`: 'isfname', every char above 255.
fn fname_set(o: &Options) -> ClassUnicode {
    let tab = super::script::isfname_table(&o.isfname).unwrap_or([false; 256]);
    let mut set = byte_set(|c| tab[c as usize]);
    set.union(&range(0x100, 0x10FFFF));
    set
}

/// `vim_isprintc`: the bytes with `0x60` set but DEL, above 255 `utf_printable`.
fn print_set() -> ClassUnicode {
    let mut set = byte_set(|c| c & 0x60 != 0 && c != 0x7f);
    set.union(&range(0x100, 0x10FFFF));
    for (a, b) in [
        (0x070f, 0x070f),
        (0x180b, 0x180e),
        (0x200b, 0x200f),
        (0x202a, 0x202e),
        (0x2060, 0x206f),
        (0xfeff, 0xfeff),
        (0xfff9, 0xfffb),
        (0xfffe, 0xffff),
    ] {
        set.difference(&range(a, b));
    }
    set
}

/// `\i \I \k \K \f \F \p \P` (`NFA_IDENT`...): the uppercase form leaves the digits out.
fn table_atom(k: char, o: &Options) -> Option<ClassUnicode> {
    let mut set = match k.to_ascii_lowercase() {
        'i' => ident_set(o),
        'k' => keyword_set(o),
        'f' => fname_set(o),
        'p' => print_set(),
        _ => return None,
    };
    if k.is_ascii_uppercase() {
        set.difference(&range(0x30, 0x39));
    }
    Some(set)
}

/// `mb_islower` (but `ª` and `º`, as `check_char_class`) or `mb_isupper` over every char, for the 'casemap' of now.
fn case_set(lower: bool) -> ClassUnicode {
    type Sets = Option<(u8, ClassUnicode, ClassUnicode)>;
    thread_local! {
        static SETS: std::cell::RefCell<Sets> = const { std::cell::RefCell::new(None) };
    }
    use super::script::fuzzy::{cmp_flags, tolower, toupper};
    let flags = cmp_flags();
    SETS.with(|s| {
        let mut s = s.borrow_mut();
        if !matches!(&*s, Some((f, _, _)) if *f == flags) {
            let run = |f: &dyn Fn(char) -> bool| {
                ClassUnicode::new(
                    ('\u{1}'..=char::MAX)
                        .filter(|&c| f(c))
                        .map(|c| ClassUnicodeRange::new(c, c)),
                )
            };
            let low = run(&|c| toupper(c) != c && c != '\u{aa}' && c != '\u{ba}');
            let up = run(&|c| tolower(c) != c);
            *s = Some((flags, low, up));
        }
        let (_, low, up) = s.as_ref().expect("just set");
        if lower { low.clone() } else { up.clone() }
    })
}

/// `check_char_class` of a `[:name:]`.
fn class_set(name: &str, o: &Options) -> ClassUnicode {
    let ascii = |f: fn(&u8) -> bool| byte_set(|c| c < 128 && f(&(c as u8)));
    match name {
        "alnum" => ascii(u8::is_ascii_alphanumeric),
        "alpha" => ascii(u8::is_ascii_alphabetic),
        "blank" => byte_set(|c| c == 0x20 || c == 9),
        "cntrl" => ascii(u8::is_ascii_control),
        "digit" => range(0x30, 0x39),
        "graph" => ascii(u8::is_ascii_graphic),
        "lower" => case_set(true),
        "print" => print_set(),
        "punct" => ascii(u8::is_ascii_punctuation),
        "space" => byte_set(|c| (9..=13).contains(&c) || c == 0x20),
        "upper" => case_set(false),
        "xdigit" => ascii(u8::is_ascii_hexdigit),
        "tab" => range(9, 9),
        "return" => range(13, 13),
        "backspace" => range(8, 8),
        "escape" => range(27, 27),
        "ident" => ident_set(o),
        "keyword" => keyword_set(o),
        _ => fname_set(o),
    }
}

/// The names of `get_char_class`.
const CLASS_NAMES: [&str; 19] = [
    "alnum",
    "alpha",
    "backspace",
    "blank",
    "cntrl",
    "digit",
    "escape",
    "fname",
    "graph",
    "ident",
    "keyword",
    "lower",
    "print",
    "punct",
    "return",
    "space",
    "tab",
    "upper",
    "xdigit",
];

/// What a `[` in a collection starts.
enum Item {
    /// `[:name:]`.
    Class(&'static str),
    /// `[=x=]`.
    Equi(char),
    /// `[.x.]`.
    Coll(char),
}

/// `get_char_class`, `get_equi_class`, `get_coll_element` at the `[` of `cs[p]`: the item and the index past it.
fn bracket_item(cs: &[char], p: usize) -> Option<(Item, usize)> {
    let at = |k: usize| cs.get(p + k).copied();
    if at(1) == Some(':') && (2..5).all(|k| at(k).is_some_and(|c| c.is_ascii_lowercase())) {
        for name in CLASS_NAMES {
            let n = name.len();
            if cs[p + 2..].iter().take(n).copied().eq(name.chars())
                && at(2 + n) == Some(':')
                && at(3 + n) == Some(']')
            {
                return Some((Item::Class(name), p + 4 + n));
            }
        }
    }
    match (at(1), at(2), at(3), at(4)) {
        (Some('='), Some(c), Some('='), Some(']')) => Some((Item::Equi(c), p + 5)),
        (Some('.'), Some(c), Some('.'), Some(']')) => Some((Item::Coll(c), p + 5)),
        _ => None,
    }
}

/// The chars always special after a `\` in a collection (`REGEXP_INRANGE`) and those that are unless 'cpoptions' has `l`
/// (`REGEXP_ABBR`).
const INRANGE: &str = "]^-n\\";
const ABBR: &str = "nrtebdoxuU";

/// Whether `cs[p]` is a `\` that a collection reads with the char after it.
fn coll_escape(cs: &[char], p: usize, lit: bool) -> bool {
    cs[p] == '\\'
        && cs
            .get(p + 1)
            .is_some_and(|&n| INRANGE.contains(n) || (!lit && ABBR.contains(n)))
}

/// `skip_anyof` from `cs[p]`, the char after a `[`: the index of the `]` that closes the collection, None without one.
fn skip_anyof(cs: &[char], mut p: usize, lit: bool) -> Option<usize> {
    if cs.get(p) == Some(&'^') {
        p += 1;
    }
    if matches!(cs.get(p), Some(']' | '-')) {
        p += 1;
    }
    while p < cs.len() && cs[p] != ']' {
        if cs[p] == '-' {
            p += 1;
            if p < cs.len() && cs[p] != ']' {
                p += 1;
            }
        } else if coll_escape(cs, p, lit) {
            p += 2;
        } else if cs[p] == '[' {
            p = bracket_item(cs, p).map_or(p + 1, |(_, q)| q);
        } else {
            p += 1;
        }
    }
    (p < cs.len()).then_some(p)
}

/// `coll_get_char` at the letter of `\d123`, `\o40`, `\x20`, `\u20AC`, `\U...`: the char and the index past its digits; without
/// digits a backslash, the letter then read as itself.
fn coll_get_char(cs: &[char], p: usize) -> (i64, usize) {
    let (radix, max) = match cs[p] {
        'd' => (10, usize::MAX),
        'o' => (8, 3),
        'x' => (16, 2),
        'u' => (16, 4),
        _ => (16, 8),
    };
    let (mut nr, mut q) = (0i64, p + 1);
    while q - p - 1 < max && (radix != 8 || nr < 0o40) {
        let Some(d) = cs
            .get(q)
            .and_then(|c| c.is_ascii().then(|| c.to_digit(radix)).flatten())
        else {
            break;
        };
        nr = (nr * i64::from(radix) + i64::from(d)).min(i64::from(i32::MAX) + 1);
        q += 1;
    }
    if q == p + 1 {
        (i64::from(b'\\'), p)
    } else {
        (nr.min(i64::from(i32::MAX)), q)
    }
}

/// A collection at the `[` of `cs[at]` as `nfa_regatom` reads it (`nl`: `\_[`): the class and the index past its `]`; None
/// without a `]` (the `[` is then a char). A reverse range, or a number past `INT_MAX`, gives a class that does not compile
/// (Neovim's `E944`, `E1541`).
fn collection(
    cs: &[char],
    at: usize,
    nl: bool,
    lines: bool,
    ic: bool,
    o: &Options,
) -> Option<(String, usize)> {
    // The `\n` of a collection over a buffer is a line break, not a char (`NFA_NEWL`).
    const NEWL: i64 = -2;
    let lit = o.cpoptions.contains('l');
    let endp = skip_anyof(cs, at + 1, lit)?;
    let mut p = at + 1;
    let negated = cs[p] == '^';
    if negated {
        p += 1;
    }
    let (mut chars, mut classes) = (ClassUnicode::empty(), ClassUnicode::empty());
    let (mut newl, mut bad) = (nl, false);
    let mut startc: i64 = -1;
    if cs[p] == '-' {
        startc = i64::from(b'-');
        chars.union(&range(0x2d, 0x2d));
        p += 1;
    }
    let mut emit_range = false;
    while p < endp {
        let old = startc;
        startc = -1;
        let mut got_coll_char = false;
        if cs[p] == '[' {
            match bracket_item(cs, p) {
                Some((Item::Class(name), q)) => {
                    classes.union(&class_set(name, o));
                    p = q;
                    continue;
                }
                Some((Item::Equi(c), q)) => {
                    let u = u32::from(c);
                    match super::equiclass::EQUI.iter().find(|g| g.contains(&u)) {
                        Some(g) => g.iter().for_each(|&e| chars.union(&range(e, e))),
                        None => chars.union(&range(u, u)),
                    }
                    p = q;
                    continue;
                }
                // `[.a.]-x` is a range; the char after the element is skipped, as in Neovim.
                Some((Item::Coll(c), q)) => {
                    startc = i64::from(u32::from(c));
                    p = q;
                }
                None => {}
            }
        }
        if cs.get(p) == Some(&'-') && old != -1 {
            emit_range = true;
            startc = old;
            p += 1;
            continue;
        }
        if p < cs.len() && coll_escape(cs, p, lit) {
            p += 1;
            match cs[p] {
                'n' => {
                    startc = if !lines || emit_range || cs.get(p + 1) == Some(&'-') {
                        10
                    } else {
                        NEWL
                    }
                }
                'd' | 'o' | 'x' | 'u' | 'U' => {
                    let (n, q) = coll_get_char(cs, p);
                    bad |= n == i64::from(i32::MAX);
                    startc = n;
                    got_coll_char = true;
                    p = q - 1;
                }
                c => {
                    startc = i64::from(u32::from(match c {
                        'r' => '\r',
                        't' => '\t',
                        'e' => '\u{1b}',
                        'b' => '\u{8}',
                        c => c,
                    }))
                }
            }
        }
        if startc == -1 {
            startc = cs.get(p).map_or(0, |&c| i64::from(u32::from(c)));
        }
        if emit_range {
            let endc = startc;
            startc = old;
            if startc > endc {
                bad = true;
            } else {
                chars.union(&range(startc.max(1) as u32, endc as u32));
            }
            emit_range = false;
            startc = -1;
        } else if startc == NEWL {
            newl |= !negated;
        } else if got_coll_char && startc == 0 {
            let nul = if lines { 0 } else { 10 };
            chars.union(&range(nul, nul));
        } else {
            chars.union(&range(startc as u32, startc as u32));
        }
        p += 1;
    }
    // A `-` last is a char.
    if cs.get(p.wrapping_sub(1)) == Some(&'-') {
        chars.union(&range(0x2d, 0x2d));
    }
    if bad {
        return Some((r"[\x{110000}]".into(), endp + 1));
    }
    if ic {
        chars.case_fold_simple();
    }
    chars.union(&classes);
    if negated {
        chars.negate();
        chars.difference(&range(0, 0));
    }
    line_break(&mut chars, lines, newl);
    Some((render(&chars, ic), endp + 1))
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

/// `text` with the line break of its last line, which a pattern sees as the end of every line (`reg_getline` gives the last line
/// a NUL that `\n` matches as any other line end): a match takes it, none starts past it.
pub(super) fn eol_hay(text: &Text) -> Text {
    let mut hay = text.clone();
    hay.insert(text.len(), "\n");
    hay
}

/// A match of `eol_hay(text)` in `text`: None for one past the last line, its end kept to the text.
fn in_text(text: &Text, m: Range<usize>) -> Option<Range<usize>> {
    (m.start <= text.len()).then(|| m.start..m.end.min(text.len()))
}

/// `re_multiline`: whether the pattern has an atom that matches a line break and sets `RF_HASNL` in the NFA engine (`\n`, `\_x`
/// of a class char such as `\_s` or `\_.`); a collection that takes one (`[\n]`, `\_[...]`) does not.
pub(super) fn re_multiline(pat: &str, o: &Options) -> bool {
    let cs: Vec<char> = pat.chars().collect();
    let lit = o.cpoptions.contains('l');
    let mut i = 0;
    while i < cs.len() {
        match cs[i] {
            '[' => i = skip_anyof(&cs, i + 1, lit).unwrap_or(i) + 1,
            '\\' => match (cs.get(i + 1), cs.get(i + 2)) {
                (Some('n'), _) => return true,
                (Some('_'), Some('[')) => i = skip_anyof(&cs, i + 3, lit).unwrap_or(i + 2) + 1,
                (Some('_'), Some(c)) if ".iIkKfFpPsSdDxXoOwWhHaAlLuU".contains(*c) => return true,
                _ => i += 2,
            },
            _ => i += 1,
        }
    }
    false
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
    let hay = eol_hay(text);
    let from = |p| {
        deadline
            .map_or_else(
                || Ok(hay.find_from(re, p)),
                |d| hay.find_from_until(re, p, d),
            )
            .map(|m| m.and_then(|m| in_text(text, m)))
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
    let hay = eol_hay(text);
    let before = |p| {
        deadline
            .map_or_else(
                || Ok(hay.rfind_before(re, p)),
                |d| hay.rfind_before_until(re, p, d),
            )
            .map(|m| m.and_then(|m| in_text(text, m)))
    };
    if let Some(m) = before(cur)? {
        return Ok(Some((m, false)));
    }
    // Nothing before: wrap to the last match, which then starts at or after `cur`.
    let last = match before(text.len())? {
        Some(m) => m,
        None => match deadline
            .map_or_else(
                || Ok(hay.find_from(re, text.len())),
                |d| hay.find_from_until(re, text.len(), d),
            )?
            .and_then(|m| in_text(text, m))
        {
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
        let o = Options::default();
        assert_eq!(with_case(r"\cb", false, &o), "(?i)b");
        assert_eq!(with_case(r"b\C", true, &o), "b");
        assert_eq!(with_case(r"\Cb\c", false, &o), "(?i)b");
        assert_eq!(with_case(r"\\c\", false, &o), r"\\c\");
        assert_eq!(
            with_case(r"^Vim(\a+):\d\D", false, &o),
            r"^Vim([A-Za-z]+):[0-9][^0-9]"
        );
        assert_eq!(
            with_case_in(r"\D\u", true, true, &o),
            r"(?i)[^0-9\n](?-i:[A-Z])"
        );
        assert_eq!(
            vim_classes(r"\_s\_S\s\\a\x", true, false, &o),
            r"[ \t\n][^ \t][ \t]\\a[0-9A-Fa-f]"
        );
        // Collections: `]` first is a char, `\d` without digits is a backslash, `\x41` a char, classes keep their case.
        assert_eq!(vim_classes(r"[]a]", false, false, &o), r"[\x{5D}\x{61}]");
        assert_eq!(vim_classes(r"[\d]", false, false, &o), r"[\x{5C}\x{64}]");
        assert_eq!(
            vim_classes(r"[^\x41-]", true, false, &o),
            r"[\x{1}-\x{9}\x{B}-\x{2C}\x{2E}-\x{40}\x{42}-\x{10FFFF}]"
        );
        assert_eq!(
            vim_classes(r"\_[a[:digit:]]", true, true, &o),
            r"(?-i:[\x{A}\x{30}-\x{39}\x{41}\x{61}])"
        );
        assert_eq!(
            vim_classes(r"[[.a.]b][[=e=]", false, false, &o),
            r"[\x{61}]\[[\x{3D}\x{65}]"
        );
        assert_eq!(
            vim_classes(r"[z-a]x[", false, false, &o),
            r"[\x{110000}]x\["
        );
        assert!(vim_classes(r"\I\_p", true, false, &o).len() > 10);
        assert_eq!(vim_classes(r"\\", false, false, &o), r"\\");
        assert_eq!(
            vim_classes(r"\e\t\r\b", false, false, &o),
            r"\x{1B}\x{9}\x{D}\x{8}"
        );
        assert_eq!(
            vim_classes(r"\%d65\%x4g\%o101", false, false, &o),
            r"\x{41}\x{4}g\x{41}"
        );
        assert_eq!(vim_classes(r"\%d0", true, false, &o), r"\x{0}");
        assert_eq!(vim_classes(r"\%d0", false, false, &o), r"\x{A}");
        assert_eq!(
            vim_classes(r"\%UFFFFFFF", false, false, &o),
            r"[^\x00-\x{10FFFF}]"
        );
        assert!(e678(&vim_classes(r"a\%dz", false, false, &o)));
        assert!(!e678(&vim_classes(r"\\%d(", false, false, &o)));
        assert!(bad_pattern(r"\%u", &o).starts_with("E678"));
        assert!(bad_pattern(r"(", &o).starts_with("E383"));
        assert_eq!(vim_classes("\\", false, false, &o), "\\");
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
            find_backward(&t, &Regex::new("(?m)$").unwrap(), 0),
            Some((9..9, true))
        );
        // The line break of the last line is matched, and kept out of the text.
        let nl = Regex::new("3\n").unwrap();
        assert_eq!(find_forward(&t, &nl, 0, 1), Some((8..9, false)));
        assert_eq!(find_backward(&t, &nl, 0), Some((8..9, true)));
        assert_eq!(
            find_forward(&t, &Regex::new("(?m)^").unwrap(), 9, 10),
            Some((0..0, true))
        );
        assert!(re_multiline("a\\n\\_s", &Options::default()));
        assert!(!re_multiline("[\\n]\\_[a]\\\\n", &Options::default()));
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
