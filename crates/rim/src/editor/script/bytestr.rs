//! Raw bytes in Vimscript Strings. Strings stay valid UTF-8 (`Rc<str>`); a byte that is not part of valid UTF-8 (always
//! 0x80..=0xff) is carried as the private-use code point `U+FFF00 + byte` (`U+FFF80..=U+FFFFF`, the end of plane 15: its start holds the keys of `getchar.rs` `SPECIAL_BASE` and the paste ids) and becomes
//! the byte again wherever rim writes bytes out (`writefile()`, `msgpackdump()`, `msgpackparse()`, `chansend()`...).

use std::borrow::Cow;

use super::value::Value;

const BASE: u32 = 0xfff00;

/// The bytes as a String, each byte outside valid UTF-8 escaped.
pub(crate) fn encode(b: &[u8]) -> Cow<'_, str> {
    if let Ok(s) = std::str::from_utf8(b) {
        return Cow::Borrowed(s);
    }
    let mut out = String::with_capacity(b.len() + 8);
    for chunk in b.utf8_chunks() {
        out.push_str(chunk.valid());
        for &c in chunk.invalid() {
            out.push(escape(c));
        }
    }
    Cow::Owned(out)
}

/// The bytes a String stands for, escaped bytes turned back into themselves.
pub(crate) fn decode(s: &str) -> Cow<'_, [u8]> {
    // Every escape is encoded as F3 BF BE/BF xx.
    if memchr::memchr(0xf3, s.as_bytes()).is_none() {
        return Cow::Borrowed(s.as_bytes());
    }
    let mut out = Vec::with_capacity(s.len());
    for c in s.chars() {
        match raw_byte(c) {
            Some(b) => out.push(b),
            None => out.extend_from_slice(c.encode_utf8(&mut [0; 4]).as_bytes()),
        }
    }
    Cow::Owned(out)
}

/// The byte an escape stands for (drawn `<xx>` as Neovim draws a byte that is not UTF-8).
pub(crate) fn raw_byte(c: char) -> Option<u8> {
    let n = u32::from(c);
    (0xfff80..=0xfffff).contains(&n).then(|| (n - BASE) as u8)
}

/// The char that carries byte `b` (0x80..=0xff) in a String.
pub(crate) fn escape(b: u8) -> char {
    char::from_u32(BASE + u32::from(b)).expect("plane 15")
}

/// `utf_char2bytes`: the bytes Neovim stores for `nr`, also a surrogate or a number past U+10FFFF (up to six bytes).
pub(crate) fn utf_char2bytes(nr: u32) -> Vec<u8> {
    let (n, lead) = match nr {
        0..0x80 => return vec![nr as u8],
        0x80..0x800 => (2, 0xc0),
        0x800..0x1_0000 => (3, 0xe0),
        0x1_0000..0x20_0000 => (4, 0xf0),
        0x20_0000..0x400_0000 => (5, 0xf8),
        _ => (6, 0xfc),
    };
    let mut out = vec![0u8; n];
    let mut v = nr;
    for b in out[1..].iter_mut().rev() {
        *b = 0x80 | (v & 0x3f) as u8;
        v >>= 6;
    }
    out[0] = lead | v as u8;
    out
}

/// `encode` as a String value.
pub(crate) fn str_value(b: &[u8]) -> Value {
    Value::Str(crate::rc::Rc::<str>::from(&*encode(b)))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    #[cfg_attr(miri, ignore = "safe logic, no unsafe reached")]
    fn bytes_round_trip() {
        let b = b"a\xff\xc3\xa9\xc3\x80\x93";
        let s = encode(b);
        assert_eq!(s.chars().nth(1), Some('\u{fffff}'));
        assert_eq!(utf_char2bytes(0xd800), b"\xed\xa0\x80");
        assert_eq!(utf_char2bytes(0xe9), "é".as_bytes());
        assert_eq!(&*decode(&s), b);
        assert!(matches!(encode("é".as_bytes()), Cow::Borrowed(_)));
        assert!(matches!(decode("é"), Cow::Borrowed(_)));
    }
}
