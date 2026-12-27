//! `:[range]s/pat/rep/[flags]` parsing.

use super::ex::{self, LineRange};

/// `:s`, `:&`, `:~` as parsed: the pattern and replacement when typed, the text of the flags that follow.
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct Sub {
    /// First and last line; `None` is the cursor line.
    pub range: Option<LineRange>,
    /// The pattern typed; `None`: the last substitute pattern (`:s`, `:&`) or the last used one (`:~`).
    pub pat: Option<String>,
    /// `\/`, `\?` and `\&` instead of a pattern: which one to use.
    pub backslash: Option<char>,
    /// The replacement typed; `None`: the one of the last substitute.
    pub rep: Option<String>,
    /// The replacement as typed (the raw text `old_sub.sub` of Neovim, for ShaDa).
    pub raw_rep: Option<String>,
    /// What follows: `&`, the flags, a count.
    pub flags: String,
    /// `:~`: the last used pattern, not the last substitute one.
    pub tilde: bool,
    /// `has_second_delim`: the delimiter after the pattern was typed (the 'inccommand' preview substitutes only then).
    pub second_delim: bool,
}

/// The pattern and replacement of the last substitute (`old_sub`, and the last substitute pattern).
#[derive(Clone, Debug, PartialEq, Eq, Default)]
pub(super) struct LastSub {
    pub pat: String,
    pub rep: String,
}

/// `subflags_T`: they stay from one `:s` to the next, `&` keeps them.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct SubFlags {
    pub all: bool,
    pub ask: bool,
    pub count: bool,
    pub error: bool,
    pub print: bool,
    pub list: bool,
    pub number: bool,
    /// `Some(true)` for `i`, `Some(false)` for `I`.
    pub ic: Option<bool>,
}

impl Default for SubFlags {
    fn default() -> Self {
        Self {
            all: false,
            ask: false,
            count: false,
            error: true,
            print: false,
            list: false,
            number: false,
            ic: None,
        }
    }
}

impl SubFlags {
    /// `sub_parse_flags`: what is left of `cmd`, and whether `r` asked for the last used pattern; `gdefault` is 'gdefault'.
    pub fn parse<'a>(&mut self, cmd: &'a str, gdefault: bool) -> (&'a str, bool) {
        let mut rest = cmd;
        if let Some(r) = rest.strip_prefix('&') {
            rest = r;
        } else {
            *self = Self {
                all: gdefault,
                ..Self::default()
            };
        }
        let mut last_used = false;
        while let Some(c) = rest.chars().next() {
            // `g`, `c` and `e` always toggle; `r` never does.
            match c {
                'g' => self.all = !self.all,
                'c' => self.ask = !self.ask,
                'n' => self.count = true,
                'e' => self.error = !self.error,
                'r' => last_used = true,
                'p' => self.print = true,
                '#' => (self.print, self.number) = (true, true),
                'l' => (self.print, self.list) = (true, true),
                'i' => self.ic = Some(true),
                'I' => self.ic = Some(false),
                _ => break,
            }
            rest = &rest[1..];
        }
        if self.count {
            self.ask = false;
        }
        (rest, last_used)
    }
}

impl Sub {
    /// `&` (cursor line) or `g&` (whole text, `:%s//~/&`): the last substitute again.
    pub fn again(whole: bool) -> Sub {
        if whole {
            Sub {
                range: Some(LineRange::whole()),
                pat: Some(String::new()),
                raw_rep: Some("~".into()),
                backslash: None,
                rep: Some("~".into()),
                flags: "&".into(),
                tilde: false,
                second_delim: true,
            }
        } else {
            Sub {
                range: None,
                pat: None,
                raw_rep: None,
                backslash: None,
                rep: None,
                flags: String::new(),
                tilde: false,
                second_delim: false,
            }
        }
    }
}

/// `check_regexp_delim`.
const E146: &str = "E146: Regular expressions can't be delimited by letters";

/// Parses `:s`, `:&` and `:~`; `None` for other commands.
pub(super) fn parse(
    range: Option<LineRange>,
    name: &str,
    arg: &str,
    magic: bool,
) -> Option<Result<Sub, String>> {
    let tilde = name == "~";
    if matches!(name, "&" | "~") {
        return Some(Ok(Sub {
            range,
            pat: None,
            raw_rep: None,
            backslash: None,
            rep: None,
            flags: arg.to_string(),
            tilde,
            second_delim: false,
        }));
    }
    if !ex::abbr(name, "s", "substitute") {
        return None;
    }
    let first = arg.chars().next();
    // A new pattern and replacement, unless the argument starts with a blank, a flag, a digit, `|` or `"`.
    let new_pat = first.is_some_and(|c| !c.is_whitespace() && !"0123456789cegriIp|\"".contains(c));
    if !new_pat {
        return Some(Ok(Sub {
            range,
            pat: None,
            raw_rep: None,
            backslash: None,
            rep: None,
            flags: arg.to_string(),
            tilde: false,
            second_delim: false,
        }));
    }
    let d = first.expect("a first char");
    if d.is_alphabetic() {
        return Some(Err(E146.into()));
    }
    let mut s = &arg[d.len_utf8()..];
    let (pat, backslash, delim, second_delim) = if d == '\\' {
        // `\/sub/`, `\?sub?`, `\&sub&`: the last pattern.
        let Some(k) = s.chars().next().filter(|k| "/?&".contains(*k)) else {
            return Some(Err("E10: \\ should be followed by /, ? or &".into()));
        };
        s = &s[1..];
        (String::new(), Some(k), k, true)
    } else {
        let (pat, closed) = super::ex::pattern_field(&mut s, d, magic);
        (pat, None, d, closed)
    };
    // `skip_substitute`: the raw text up to the unescaped delimiter, backslashes kept (`vim_regsub` reads them).
    let mut end = s.len();
    let mut it = s.char_indices();
    while let Some((i, c)) = it.next() {
        if c == delim {
            end = i;
            break;
        }
        if c == '\\' {
            it.next();
        }
    }
    let raw_rep = s[..end].to_string();
    s = s.get(end + delim.len_utf8()..).unwrap_or("");
    let rep = match raw_rep.strip_prefix("\\=") {
        // `\=`: an expression, as typed up to the delimiter.
        Some(src) => format!("{SUB_EXPR}{src}"),
        None => raw_rep.clone(),
    };
    Some(Ok(Sub {
        range,
        pat: Some(pat),
        raw_rep: Some(raw_rep),
        backslash,
        rep: Some(rep),
        flags: s.to_string(),
        tilde: false,
        second_delim,
    }))
}

/// What a replacement starts with when it is the expression after `\=` (no typed char is a private-use one).
pub(super) const SUB_EXPR: char = '\u{E001}';

/// `regtilde` on a raw replacement (`old_sub.sub`): a `~` not escaped by `\` becomes `prev` (without 'magic' a `\~`).
pub(super) fn raw_tilde(raw: &str, prev: &str, magic: bool) -> String {
    let mut out = String::new();
    let mut it = raw.chars().peekable();
    while let Some(c) = it.next() {
        if !magic && c == '\\' && it.peek() == Some(&'~') {
            it.next();
            out.push_str(prev);
        } else if c == '\\' {
            out.push(c);
            if let Some(n) = it.next() {
                out.push(n);
            }
        } else if c == '~' && magic {
            out.push_str(prev);
        } else {
            out.push(c);
        }
    }
    out
}

/// A replacement as `Sub::rep` keeps it: the raw text, or `SUB_EXPR` and the expression after `\=`.
pub(super) fn raw_to_internal(raw: &str) -> String {
    match raw.strip_prefix("\\=") {
        Some(rest) => format!("{SUB_EXPR}{rest}"),
        None => raw.to_string(),
    }
}

/// `vim_regsub_both` of a replacement that is not an expression: `&` (`\&` without 'magic') and `\0`-`\9` are the groups that `group`
/// gives, `\u` `\U` `\l` `\L` change the case of the next char or of all the chars up to `\e`/`\E`, `\r` `\n` `\t` `\b` are CR, NL,
/// Tab and Ctrl+H, another escaped char is itself. With `lines` (`REGSUB_BACKSLASH` and the loop of `do_sub` that halves the
/// backslashes after it) the result is the text a `:s` puts in the buffer: a CR becomes a line break (`\r` and a CR typed alone, the
/// line breaks of a group too), `\n` the NUL the buffer keeps, an escaped CR stays one.
pub(super) fn regsub<'a>(
    src: &str,
    magic: bool,
    lines: bool,
    group: impl Fn(usize) -> Option<std::borrow::Cow<'a, str>>,
) -> String {
    let mut out = String::new();
    type Case = Option<fn(char) -> char>;
    let (mut one, mut all): (Case, Case) = (None, None);
    let case = |one: &mut Case, all: Case, c: char| match (one.take(), all) {
        (Some(f), _) | (None, Some(f)) => f(c),
        (None, None) => c,
    };
    let mut i = 0;
    while let Some(c) = src[i..].chars().next() {
        let next = src[i + c.len_utf8()..].chars().next();
        let mut no = None;
        if c == '&' && magic {
            no = Some(0);
        } else if c == '\\' && next.is_some() {
            match next.expect("checked") {
                '&' if !magic => no = Some(0),
                n @ '0'..='9' => no = Some(n as usize - '0' as usize),
                n @ ('u' | 'U' | 'l' | 'L' | 'e' | 'E') => {
                    i += 2;
                    match n {
                        'u' => one = Some(super::script::fuzzy::toupper),
                        'U' => all = Some(super::script::fuzzy::toupper),
                        'l' => one = Some(super::script::fuzzy::tolower),
                        'L' => all = Some(super::script::fuzzy::tolower),
                        _ => (one, all) = (None, None),
                    }
                    continue;
                }
                _ => {}
            }
        }
        if let Some(no) = no {
            i += if c == '&' { 1 } else { 2 };
            for g in group(no).iter().flat_map(|t| t.chars()) {
                // A CR or a backslash of the text is escaped for the loop of `do_sub`, which keeps it: no case for it. A line break
                // between two lines of the match is a CR there.
                if lines && matches!(g, '\r' | '\\' | '\n') {
                    out.push(g);
                } else {
                    out.push(case(&mut one, all, g));
                }
            }
            continue;
        }
        // The char and where its cluster is (`utfc_ptr2len`): the chars that combine with it are copied as they are.
        let (ch, at) = if c == '\\'
            && let Some(n) = next
        {
            let ch = match n {
                'r' if lines => '\n',
                'r' => '\r',
                'n' if lines => '\0',
                'n' => '\n',
                't' => '\t',
                'b' => '\x08',
                // `c = *src++`: a single byte, so a char of more is the char of its first byte.
                _ => char::from(src.as_bytes()[i + 1]),
            };
            (ch, i + 1)
        } else if lines && c == '\r' {
            ('\n', i)
        } else {
            (c, i)
        };
        out.push(case(&mut one, all, ch));
        let first = src[at..].chars().next().map_or(1, char::len_utf8);
        let end = super::graphemes::next(src, at);
        out.push_str(&src[at + first..end]);
        i = end;
    }
    out
}

#[cfg(test)]
mod tests {
    use super::{super::ex, *};

    fn parse(cmd: &str) -> Option<Result<Sub, String>> {
        match ex::parse(cmd) {
            Ok(c) => super::parse(c.range, c.name, c.arg, true),
            Err(e) => Some(Err(e)),
        }
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn patterns_replacements_and_the_text_of_the_flags() {
        let sub = |c: &str| parse(c).unwrap().unwrap();
        let s = sub("s/a/b/gi");
        assert_eq!(
            (s.pat.as_deref(), s.rep.as_deref(), s.flags.as_str()),
            (Some("a"), Some("b"), "gi")
        );
        assert_eq!(sub("s#a/b#c#g").pat.as_deref(), Some("a/b"));
        // The replacement is kept raw, as `skip_substitute` leaves it.
        assert_eq!(sub(r"s/a\/b/c\/d/").rep.as_deref(), Some(r"c\/d"));
        assert_eq!(sub(r"s/a/1\r2\n3\~/").rep.as_deref(), Some(r"1\r2\n3\~"));
        // No new pattern: a flag, a blank, a digit, `|` or `"` after the name.
        for c in ["s", "sg", "sI", "s 1", "&&g", "~"] {
            assert_eq!(sub(c).pat, None, "{c}");
        }
        // `\=`: the expression as typed, backslashes and all, up to the delimiter; the flags after it.
        let s = sub(r#"s/a/\=submatch(0) . "\/"/g"#);
        assert_eq!(
            (s.rep.as_deref(), s.flags.as_str()),
            (Some("\u{E001}submatch(0) . \"\\/\""), "g")
        );
        assert_eq!(sub(r"s/a/\=1").rep.as_deref(), Some("\u{E001}1"));
        assert_eq!(parse("set nu"), None);
        assert!(sub("~").tilde);
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn replacements_are_vim_regsub() {
        let groups = ["abc", "b"];
        let sub = |rep: &str, magic: bool, lines: bool| {
            regsub(rep, magic, lines, |i| groups.get(i).map(|g| (*g).into()))
        };
        assert_eq!(sub(r"[&|\&|\0|\1|\2|$1]", true, false), "[abc|&|abc|b||$1]");
        assert_eq!(sub(r"[&|\&]", false, false), "[&|abc]");
        assert_eq!(sub(r"\u&\U&\Ex\lAB\LXY\eZ", true, false), "AbcABCxaBxyZ");
        assert_eq!(sub(r"\r\n\t\b\\\/", true, false), "\r\n\t\x08\\/");
        assert_eq!(sub("\\r\\n\r\\\r\\", true, true), "\n\0\n\r\\");
        // An escaped char of more than one byte is the char of its first byte.
        assert_eq!(sub("\\é", true, false), "\u{C3}");
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn flags_toggle_and_stay() {
        let mut f = SubFlags::default();
        assert_eq!(f.parse("gg", false), ("", false));
        assert!(!f.all);
        assert_eq!(f.parse("gce x", false), (" x", false));
        assert!(f.all && f.ask && !f.error);
        // `&` keeps them, nothing else resets them; `n` takes `c` away.
        assert_eq!(f.parse("&np", false), ("", false));
        assert!(f.all && f.count && !f.ask && f.print && !f.error);
        assert_eq!(f.parse("r", false), ("", true));
        assert!(!f.all && f.error);
        assert_eq!(f.parse("#", false).0, "");
        assert!(f.print && f.number && !f.list);
    }
}
