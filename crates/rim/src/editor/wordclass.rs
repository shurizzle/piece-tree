//! Word classes of Neovim (`utf_class_tab`, `mbyte.c`): what `w`, `b`, `e`, `cw`, `iw`, `aw`, `*` and `Ctrl+W` call a word.
//! 0 is blank, 1 punctuation, 2 a word char, 3 an emoji, any bigger number one script (Hiragana, Katakana, ideographs,
//! Hangul, braille, super- and subscripts): two chars of different classes are two words.

use std::sync::LazyLock;

use regex::Regex;

/// `{first, last, class}`, sorted and not overlapping: the table of `utf_class_tab`, copied from it. No crate has it; it is
/// Neovim's own choice (a class per script, and which blocks are punctuation), not a Unicode property.
const CLASSES: &[(u32, u32, u32)] = &[
    (0x037e, 0x037e, 1), // Greek question mark
    (0x0387, 0x0387, 1), // Greek ano teleia
    (0x055a, 0x055f, 1), // Armenian punctuation
    (0x0589, 0x0589, 1), // Armenian full stop
    (0x05be, 0x05be, 1),
    (0x05c0, 0x05c0, 1),
    (0x05c3, 0x05c3, 1),
    (0x05f3, 0x05f4, 1),
    (0x060c, 0x060c, 1),
    (0x061b, 0x061b, 1),
    (0x061f, 0x061f, 1),
    (0x066a, 0x066d, 1),
    (0x06d4, 0x06d4, 1),
    (0x0700, 0x070d, 1), // Syriac punctuation
    (0x0964, 0x0965, 1),
    (0x0970, 0x0970, 1),
    (0x0df4, 0x0df4, 1),
    (0x0e4f, 0x0e4f, 1),
    (0x0e5a, 0x0e5b, 1),
    (0x0f04, 0x0f12, 1),
    (0x0f3a, 0x0f3d, 1),
    (0x0f85, 0x0f85, 1),
    (0x104a, 0x104f, 1), // Myanmar punctuation
    (0x10fb, 0x10fb, 1), // Georgian punctuation
    (0x1361, 0x1368, 1), // Ethiopic punctuation
    (0x166d, 0x166e, 1), // Canadian Syl. punctuation
    (0x1680, 0x1680, 0),
    (0x169b, 0x169c, 1),
    (0x16eb, 0x16ed, 1),
    (0x1735, 0x1736, 1),
    (0x17d4, 0x17dc, 1), // Khmer punctuation
    (0x1800, 0x180a, 1), // Mongolian punctuation
    (0x2000, 0x200b, 0), // spaces
    (0x200c, 0x2027, 1), // punctuation and symbols
    (0x2028, 0x2029, 0),
    (0x202a, 0x202e, 1), // punctuation and symbols
    (0x202f, 0x202f, 0),
    (0x2030, 0x205e, 1), // punctuation and symbols
    (0x205f, 0x205f, 0),
    (0x2060, 0x206f, 1),      // punctuation and symbols
    (0x2070, 0x207f, 0x2070), // superscript
    (0x2080, 0x2094, 0x2080), // subscript
    (0x20a0, 0x27ff, 1),      // all kinds of symbols
    (0x2800, 0x28ff, 0x2800), // braille
    (0x2900, 0x2998, 1),      // arrows, brackets, etc.
    (0x29d8, 0x29db, 1),
    (0x29fc, 0x29fd, 1),
    (0x2e00, 0x2e7f, 1), // supplemental punctuation
    (0x3000, 0x3000, 0), // ideographic space
    (0x3001, 0x3020, 1), // ideographic punctuation
    (0x3030, 0x3030, 1),
    (0x303d, 0x303d, 1),
    (0x3040, 0x309f, 0x3040), // Hiragana
    (0x30a0, 0x30ff, 0x30a0), // Katakana
    (0x3300, 0x9fff, 0x4e00), // CJK Ideographs
    (0xac00, 0xd7a3, 0xac00), // Hangul Syllables
    (0xf900, 0xfaff, 0x4e00), // CJK Ideographs
    (0xfd3e, 0xfd3f, 1),
    (0xfe30, 0xfe6b, 1),        // punctuation forms
    (0xff00, 0xff0f, 1),        // half/fullwidth ASCII
    (0xff1a, 0xff20, 1),        // half/fullwidth ASCII
    (0xff3b, 0xff40, 1),        // half/fullwidth ASCII
    (0xff5b, 0xff65, 1),        // half/fullwidth ASCII
    (0x1d000, 0x1d24f, 1),      // Musical notation
    (0x1d400, 0x1d7ff, 1),      // Mathematical Alphanumeric Symbols
    (0x1f000, 0x1f2ff, 1),      // Game pieces; enclosed characters
    (0x1f300, 0x1f9ff, 1),      // Many symbol blocks
    (0x20000, 0x2a6df, 0x4e00), // CJK Ideographs
    (0x2a700, 0x2b73f, 0x4e00), // CJK Ideographs
    (0x2b740, 0x2b81f, 0x4e00), // CJK Ideographs
    (0x2f800, 0x2fa1f, 0x4e00), // CJK Ideographs
];

/// `prop_is_emojilike`: Extended_Pictographic or Regional_Indicator (the properties of `utf8proc`, here those of
/// `regex-syntax`).
static EMOJI: LazyLock<Regex> = LazyLock::new(|| {
    Regex::new(r"^(?:\p{Extended_Pictographic}|\p{Regional_Indicator})$").expect("valid pattern")
});

/// The chars above Latin-1 that `vim_iswordc_tab` calls keyword chars (`utf_class_tab` at least 2): all but the blank and
/// punctuation entries of `CLASSES`, emoji excepted (they are class 3 wherever the table puts them).
pub(super) static KEYWORD_HIGH: LazyLock<regex_syntax::hir::ClassUnicode> = LazyLock::new(|| {
    use regex_syntax::hir::{ClassUnicode, ClassUnicodeRange, HirKind};
    let hir = regex_syntax::Parser::new()
        .parse(r"[\p{Extended_Pictographic}\p{Regional_Indicator}]")
        .expect("valid class");
    let HirKind::Class(regex_syntax::hir::Class::Unicode(emoji)) = hir.into_kind() else {
        unreachable!("a Unicode class")
    };
    let mut low = ClassUnicode::new(CLASSES.iter().filter(|e| e.2 < 2).map(|&(a, b, _)| {
        ClassUnicodeRange::new(
            char::from_u32(a).unwrap_or('\0'),
            char::from_u32(b).unwrap_or('\0'),
        )
    }));
    low.difference(&emoji);
    let mut all = ClassUnicode::new([ClassUnicodeRange::new('\u{100}', char::MAX)]);
    all.difference(&low);
    all
});

/// First char above Latin-1 that is Extended_Pictographic (U+203C); a Regional_Indicator is U+1F1E6 and up.
const FIRST_EMOJI: u32 = 0x203c;

/// The default of `'iskeyword'`.
pub(super) const ISKEYWORD: &str = "@,48-57,_,192-255";

/// `b_chartab` of `buf_init_chartab`: the chars below 0x100 that `'iskeyword'` makes keyword chars, as a bit set.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Chartab([u64; 4]);

impl Chartab {
    /// The table of an `'iskeyword'` value; None where `parse_isopt` fails.
    pub(super) fn parse(opt: &str) -> Option<Self> {
        let mut tab = [false; 256];
        parse_isopt(opt, &mut tab).then(|| {
            let mut bits = [0u64; 4];
            for (c, _) in tab.iter().enumerate().filter(|&(_, &on)| on) {
                bits[c >> 6] |= 1 << (c & 63);
            }
            Self(bits)
        })
    }

    /// `GET_CHARTAB_TAB`.
    pub(super) fn has(&self, c: u32) -> bool {
        c < 0x100 && self.0[(c >> 6) as usize] >> (c & 63) & 1 != 0
    }
}

impl Default for Chartab {
    fn default() -> Self {
        Self::parse(ISKEYWORD).expect("the default 'iskeyword' is valid")
    }
}

/// `parse_isopt`: sets, in `tab`, the chars a list of `'isident'`, `'iskeyword'`, `'isprint'` or `'isfname'` names (numbers,
/// chars and ranges, `^` takes them out, `@` is the letters). False for a value Neovim refuses.
pub(super) fn parse_isopt(opt: &str, tab: &mut [bool; 256]) -> bool {
    let c: Vec<char> = opt.chars().collect();
    let mut p = 0;
    let num = |p: &mut usize| -> i64 {
        let mut n: i64 = 0;
        while c.get(*p).is_some_and(char::is_ascii_digit) {
            n = n
                .saturating_mul(10)
                .saturating_add(i64::from(c[*p] as u8 - b'0'));
            *p += 1;
        }
        n
    };
    while p < c.len() {
        let mut tilde = false;
        if c[p] == '^' && p + 1 < c.len() {
            tilde = true;
            p += 1;
        }
        let mut lo = if c[p].is_ascii_digit() {
            num(&mut p)
        } else {
            p += 1;
            i64::from(c[p - 1] as u32)
        };
        let mut hi: i64 = -1;
        if c.get(p) == Some(&'-') && p + 1 < c.len() {
            p += 1;
            hi = if c[p].is_ascii_digit() {
                num(&mut p)
            } else {
                p += 1;
                i64::from(c[p - 1] as u32)
            };
        }
        if lo <= 0
            || lo >= 256
            || (hi < lo && hi != -1)
            || hi >= 256
            || !(p >= c.len() || c[p] == ',')
        {
            return false;
        }
        let trail = p < c.len() && c[p] == ',';
        if trail {
            p += 1;
        }
        while c.get(p) == Some(&' ') {
            p += 1;
        }
        if trail && p >= c.len() {
            return false;
        }
        let mut alpha = false;
        if hi == -1 {
            if lo == i64::from(b'@') {
                (alpha, lo, hi) = (true, 1, 255);
            } else {
                hi = lo;
            }
        }
        for ch in lo..=hi {
            // `@`: the letters (`mb_islower`/`mb_isupper`).
            let letter = || {
                let chr = char::from_u32(ch as u32).unwrap_or('\0');
                chr.is_ascii_alphabetic()
                    || (ch >= 0x80
                        && (chr.to_uppercase().next() != Some(chr)
                            || chr.to_lowercase().next() != Some(chr)
                            || ch == 0xDF))
            };
            if !alpha || letter() {
                tab[ch as usize] = !tilde;
            }
        }
    }
    true
}

/// `vim_iswordc_tab`: a keyword char of `'iskeyword'` (above Latin-1 the class decides).
pub(super) fn iswordc(c: char, tab: &Chartab) -> bool {
    let n = u32::from(c);
    if n >= 0x100 {
        class(c, tab) >= 2
    } else {
        n > 0 && tab.has(n)
    }
}

/// `utf_class_tab` (`utf_class_buf` of the buffer whose table is `tab`).
pub(super) fn class(c: char, tab: &Chartab) -> u32 {
    let c = u32::from(c);
    if c < 0x100 {
        return match c {
            // A line break reads as blank (the iterators of rim see it as a char; Neovim has the NUL that ends the line).
            0 | 0x09 | 0x0a | 0x20 | 0xa0 => 0,
            _ if tab.has(c) => 2,
            _ => 1,
        };
    }
    if (c >= FIRST_EMOJI)
        && char::from_u32(c).is_some_and(|ch| EMOJI.is_match(ch.encode_utf8(&mut [0; 4])))
    {
        return 3;
    }
    let i = CLASSES.partition_point(|&(_, last, _)| last < c);
    match CLASSES.get(i) {
        Some(&(first, _, cls)) if first <= c => cls,
        _ => 2,
    }
}

#[cfg(test)]
mod tests {
    use super::{Chartab, class as class_of, iswordc, parse_isopt};

    fn class(c: char) -> u32 {
        static TAB: std::sync::LazyLock<Chartab> = std::sync::LazyLock::new(Chartab::default);
        class_of(c, &TAB)
    }

    /// Where the data differs on purpose: emoji that the Unicode version of `regex-syntax` has and the `utf8proc` of Neovim does
    /// not (class 3 here, 2 there; the reserved pictographic blocks too), and the skin tone modifiers, which Neovim's probe takes
    /// as composing with the `a` before them.
    const DIFFERENT: &[(u32, u32)] = &[
        (0x1f3fb, 0x1f3ff),
        (0x1fa00, 0x1fa6f),
        (0x1fa7d, 0x1fa7f),
        (0x1fac7, 0x1fac7),
        (0x1fac9, 0x1facb),
        (0x1fade, 0x1fade),
        (0x1faec, 0x1faee),
        (0x1fafb, 0x1faff),
        (0x1fc00, 0x1fffd),
    ];

    /// The chars from U+0100 to U+2FFFF that Neovim keeps in the same word as `a` (class 2), recorded with
    /// `tools/wordclass_probe.vim` (`e` from `a<char>a`): the table, the emoji and the default case all have to agree.
    #[cfg_attr(
        miri,
        ignore = "safe logic over 200k chars; the regex matcher is slow under Miri"
    )]
    #[test]
    fn class_two_is_what_neovim_calls_a_word_char() {
        let ranges: Vec<(u32, u32)> = include_str!("script/cases/wordclass.ranges")
            .lines()
            .map(|l| {
                let (a, b) = l.split_once(' ').expect("two numbers");
                (a.parse().expect("number"), b.parse().expect("number"))
            })
            .collect();
        let in_set = |c: u32| {
            ranges
                .binary_search_by(|&(a, b)| {
                    if b < c {
                        std::cmp::Ordering::Less
                    } else if a > c {
                        std::cmp::Ordering::Greater
                    } else {
                        std::cmp::Ordering::Equal
                    }
                })
                .is_ok()
        };
        let bad: Vec<String> = (0x100..=0x2ffff_u32)
            .filter_map(|c| char::from_u32(c).map(|ch| (c, ch, class(ch))))
            // The probe cannot tell blanks (`e` skips them) and chars of no width (they compose with the `a` before them).
            .filter(|&(_, ch, k)| k != 0 && unicode_width::UnicodeWidthChar::width(ch) != Some(0))
            .map(|(c, _, k)| (c, k))
            .filter(|&(c, _)| !DIFFERENT.iter().any(|&(a, b)| (a..=b).contains(&c)))
            .filter(|&(c, k)| (k == 2) != in_set(c))
            .take(100000)
            .map(|(c, k)| format!("U+{c:04X} class {k}"))
            .collect();
        let mut spans: Vec<(String, String)> = Vec::new();
        for b in &bad {
            let n = u32::from_str_radix(&b[2..b.find(" ").unwrap()], 16).unwrap();
            match spans.last_mut() {
                Some((_, e)) if u32::from_str_radix(e, 16).unwrap() + 1 == n => {
                    *e = format!("{n:X}")
                }
                _ => spans.push((format!("{n:X}"), format!("{n:X}"))),
            }
        }
        assert!(bad.is_empty(), "{} mismatches: {spans:?}", bad.len());
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn latin1_and_the_numbers_of_the_scripts() {
        assert_eq!(
            [
                class(' '),
                class('\t'),
                class('\u{a0}'),
                class('\u{b5}'),
                class('\u{aa}'),
                class('\u{d7}'),
                class('.')
            ],
            [0, 0, 0, 2, 1, 2, 1]
        );
        assert_eq!(
            [
                class('日'),
                class('ひ'),
                class('カ'),
                class('한'),
                class('😀'),
                class('🇮'),
                class('⠁'),
                class('\u{3000}')
            ],
            [0x4e00, 0x3040, 0x30a0, 0xac00, 3, 3, 0x2800, 0]
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn iskeyword_values() {
        let tab = |v: &str| Chartab::parse(v).expect(v);
        let isk = tab("@,48-57,_,192-255,-");
        assert!(iswordc('-', &isk) && iswordc('a', &isk) && !iswordc('.', &isk));
        // `^` takes chars out, `@-@` is the char `@`, a number is a char code.
        let isk = tab("@,^a,48-57,@-@,45");
        assert!(
            !iswordc('a', &isk)
                && iswordc('b', &isk)
                && iswordc('@', &isk)
                && iswordc('-', &isk)
                && !iswordc('_', &isk)
        );
        // A char of 'iskeyword' can be a blank for `iswordc`, never for `class`.
        let isk = tab("32");
        assert!(iswordc(' ', &isk) && class_of(' ', &isk) == 0);
        assert!(!iswordc('\0', &isk));
        for bad in ["300", "a-", "9-1", ",,", "a,", "0", "256", "a b"] {
            assert!(Chartab::parse(bad).is_none(), "{bad}");
        }
        let mut t = [false; 256];
        assert!(parse_isopt("", &mut t) && !t.iter().any(|&b| b));
        assert_eq!(Chartab::default(), tab("@,48-57,_,192-255"));
        assert!(Chartab::default().has(0xb5) && !Chartab::default().has(0x100));
    }
}
