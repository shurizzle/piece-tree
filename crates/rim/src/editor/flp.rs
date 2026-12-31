//! 'formatlistpat': the pattern that recognizes the header of a list item, which `breakindentopt=list:N` looks at
//! (`get_breakindent_win`). It is a Vim pattern (magic), so a small translator turns the part of the syntax a list header needs into
//! the syntax of the `regex` crate; a pattern with anything else (`\%[`, `\z`, backreferences, `\&`...) matches nothing.

use std::cell::RefCell;

thread_local! {
    /// The patterns that were compiled, by their text: a `Bri` carries the index (plus one) of its own.
    static CACHE: RefCell<Vec<(String, Option<regex::Regex>)>> = const { RefCell::new(Vec::new()) };
}

/// A handle to the compiled form of `pat`, cheap to copy (`0` is none).
pub(super) fn id(pat: &str) -> u32 {
    CACHE.with(|c| {
        let mut c = c.borrow_mut();
        if let Some(i) = c.iter().position(|(p, _)| p == pat) {
            return i as u32 + 1;
        }
        let re = translate(pat).and_then(|t| regex::Regex::new(&t).ok());
        c.push((pat.to_string(), re));
        c.len() as u32
    })
}

/// The first match of the pattern `id` stands for in `line`, as byte offsets.
pub(super) fn find(id: u32, line: &str) -> Option<(usize, usize)> {
    CACHE.with(|c| {
        let c = c.borrow();
        let (_, re) = c.get((id as usize).checked_sub(1)?)?;
        re.as_ref()?.find(line).map(|m| (m.start(), m.end()))
    })
}

/// `\x{..}` for a char: it never means anything else in a `regex` class or outside one.
fn lit(c: char) -> String {
    format!("\\x{{{:x}}}", c as u32)
}

pub(super) fn class_of(c: char) -> Option<(&'static str, bool)> {
    Some(match c {
        's' => (" \t", false),
        'S' => (" \t", true),
        'd' => ("0-9", false),
        'D' => ("0-9", true),
        'w' => ("0-9A-Za-z_", false),
        'W' => ("0-9A-Za-z_", true),
        'a' => ("A-Za-z", false),
        'A' => ("A-Za-z", true),
        'l' => ("a-z", false),
        'L' => ("a-z", true),
        'u' => ("A-Z", false),
        'U' => ("A-Z", true),
        'x' => ("0-9A-Fa-f", false),
        'X' => ("0-9A-Fa-f", true),
        'o' => ("0-7", false),
        'O' => ("0-7", true),
        'h' => ("A-Za-z_", false),
        'H' => ("A-Za-z_", true),
        _ => return None,
    })
}

/// A Vim pattern in the syntax of the `regex` crate, or none when it uses what is not translated.
fn translate(pat: &str) -> Option<String> {
    translate_ext(pat, None)
}

/// `translate`, with `\f` as `fclass` (a class of the `regex` crate made from 'isfname'; without it `\f` is not translated).
pub(super) fn translate_ext(pat: &str, fclass: Option<&str>) -> Option<String> {
    let cs: Vec<char> = pat.chars().collect();
    let mut out = String::new();
    let mut i = 0;
    // Whether a `^` here is the start of the pattern or of an alternative, and a `*` here is a plain char.
    let mut at_start = true;
    while i < cs.len() {
        let c = cs[i];
        i += 1;
        let was_start = std::mem::replace(&mut at_start, false);
        match c {
            '\\' => {
                let n = *cs.get(i)?;
                i += 1;
                if let Some((set, neg)) = class_of(n) {
                    out.push_str(&format!(
                        "[{}{}]",
                        if neg { "^" } else { "" },
                        set.replace('\t', "\\t")
                    ));
                    continue;
                }
                match n {
                    'f' if fclass.is_some() => out.push_str(fclass.expect("checked")),
                    't' => out.push_str("\\t"),
                    'e' => out.push_str("\\x1b"),
                    'r' => out.push_str("\\r"),
                    'n' => return None,
                    '+' | '?' | '=' => out.push(if n == '+' { '+' } else { '?' }),
                    '|' => {
                        out.push('|');
                        at_start = true;
                    }
                    '(' => {
                        out.push('(');
                        at_start = true;
                    }
                    ')' => out.push(')'),
                    '%' => {
                        if cs.get(i) != Some(&'(') {
                            return None;
                        }
                        i += 1;
                        out.push_str("(?:");
                        at_start = true;
                    }
                    '<' | '>' => out.push_str("\\b"),
                    '{' => {
                        let end = (i..cs.len()).find(|&k| cs[k] == '}')?;
                        let mut body: String = cs[i..end].iter().collect();
                        i = end + 1;
                        if body.ends_with('\\') {
                            body.pop();
                        }
                        let lazy = body.starts_with('-');
                        let body = body.trim_start_matches('-');
                        out.push_str(&match (body.is_empty(), body) {
                            (true, _) => "*".to_string(),
                            (_, b) if b.bytes().all(|x| x.is_ascii_digit() || x == b',') => {
                                format!(
                                    "{{{}}}",
                                    if b.starts_with(',') {
                                        format!("0{b}")
                                    } else {
                                        b.to_string()
                                    }
                                )
                            }
                            _ => return None,
                        });
                        if lazy {
                            out.push('?');
                        }
                    }
                    '.' | '*' | '[' | ']' | '\\' | '/' | '^' | '$' | '~' | ' ' | '-' | ':'
                    | ';' | ',' | '#' | '"' | '\'' | '!' | '@' | '&' | '}' | '_' => {
                        if n == '&' || n == '~' {
                            return None;
                        }
                        out.push_str(&lit(n));
                    }
                    n if !n.is_ascii_alphanumeric() => out.push_str(&lit(n)),
                    _ => return None,
                }
            }
            '^' if was_start => {
                out.push('^');
                at_start = true;
            }
            '$' if i == cs.len() || (cs[i] == '\\' && matches!(cs.get(i + 1), Some(')' | '|'))) => {
                out.push('$')
            }
            '.' => out.push('.'),
            '*' if !was_start => out.push('*'),
            '[' => {
                // A collection, or a plain `[` when nothing closes it.
                let mut k = i;
                let neg = cs.get(k) == Some(&'^');
                if neg {
                    k += 1;
                }
                let mut set = String::new();
                let mut first = true;
                let mut closed = false;
                let mut prev: Option<char> = None;
                while k < cs.len() {
                    let ch = cs[k];
                    if ch == ']' && !first {
                        closed = true;
                        k += 1;
                        break;
                    }
                    first = false;
                    let lit_ch = if ch == '\\' && k + 1 < cs.len() {
                        match cs[k + 1] {
                            ']' | '\\' | '^' | '-' => {
                                k += 1;
                                cs[k]
                            }
                            'e' => {
                                k += 1;
                                '\x1b'
                            }
                            't' => {
                                k += 1;
                                '\t'
                            }
                            'r' => {
                                k += 1;
                                '\r'
                            }
                            'b' => {
                                k += 1;
                                '\x08'
                            }
                            _ => '\\',
                        }
                    } else {
                        ch
                    };
                    k += 1;
                    // `a-z`: a `-` between two chars is a range.
                    if ch == '-' && prev.is_some() && cs.get(k).is_some_and(|&e| e != ']') {
                        let hi = cs[k];
                        k += 1;
                        let lo = prev.take()?;
                        set.truncate(set.len() - lit(lo).len());
                        set.push_str(&format!("{}-{}", lit(lo), lit(hi)));
                        continue;
                    }
                    set.push_str(&lit(lit_ch));
                    prev = Some(lit_ch);
                }
                if closed {
                    out.push_str(&format!("[{}{}]", if neg { "^" } else { "" }, set));
                    i = k;
                } else {
                    out.push_str(&lit('['));
                }
            }
            '~' => return None,
            c => out.push_str(&lit(c)),
        }
    }
    Some(out)
}

#[cfg(test)]
mod tests {
    use super::*;

    const DEFAULT: &str = "^\\s*\\d\\+[\\]:.)}\\t ]\\s*";

    #[test]
    #[cfg_attr(
        miri,
        ignore = "safe pattern logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    fn the_default_pattern_finds_the_header() {
        let id = id(DEFAULT);
        assert_eq!(find(id, "  12. text"), Some((0, 6)));
        assert_eq!(find(id, "1\tx"), Some((0, 2)));
        assert_eq!(find(id, "a 1. x"), None);
        assert_eq!(find(id, "12x"), None);
        assert_eq!(find(id, "3] y"), Some((0, 3)));
    }

    #[test]
    #[cfg_attr(
        miri,
        ignore = "safe pattern logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    fn other_patterns() {
        let t = |p: &str, l: &str| find(id(p), l);
        assert_eq!(t("^\\s*[-*+]\\s\\+", "  - item"), Some((0, 4)));
        assert_eq!(t("^\\s*\\(\\d\\+\\|[a-z]\\)[.)]\\s*", "b) x"), Some((0, 3)));
        assert_eq!(t("^\\s*\\d\\{2}\\.", "12. x"), Some((0, 3)));
        assert_eq!(t("^\\s*\\d\\{2}\\.", "1. x"), None);
        assert_eq!(t("^\\%(a\\|b\\)c$", "bc"), Some((0, 2)));
        assert_eq!(t("a*b", "aab"), Some((0, 3)));
        assert_eq!(t("[a-c]\\{-1,}x", "abx"), Some((0, 3)));
        assert_eq!(t("x[", "x["), Some((0, 2)));
        assert_eq!(t("a\\&b", "ab"), None);
        assert_eq!(t("a\\nb", "ab"), None);
        assert_eq!(t("\\zsa", "a"), None);
        assert_eq!(t("(a+)", "(a+)"), Some((0, 4)));
        assert_eq!(t("a$b", "a$b"), Some((0, 3)));
        assert_eq!(t("\\<ab\\>", "x ab y"), Some((2, 4)));
        assert_eq!(find(0, "x"), None);
    }
}
