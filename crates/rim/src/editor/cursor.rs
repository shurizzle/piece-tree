//! `'guicursor'` (`parse_shape_opt` of `cursor_shape.c`): the shape of the cursor in each mode, as the number of `DECSCUSR`.

/// The modes of `shape_table`, in Neovim's order.
const MODES: [&str; 11] = ["n", "v", "i", "r", "c", "ci", "cr", "sm", "o", "ve", "t"];

pub const N: usize = 0;
pub const V: usize = 1;
pub const I: usize = 2;
pub const R: usize = 3;
pub const C: usize = 4;
pub const CI: usize = 5;
pub const CR: usize = 6;
pub const O: usize = 8;

/// What 'guicursor' says for each mode: the number `Ss` is given (block 1, underline 3, bar 5, plus 1 when it does not blink), none for
/// an empty option, which leaves the terminal's cursor alone.
pub type Shapes = [Option<u8>; 11];

pub const DEFAULT: &str = "n-v-c-sm:block,i-ci-ve:ver25,r-cr-o:hor20,t:block-blinkon500-blinkoff500-TermCursor";

#[derive(Clone, Copy)]
struct Info {
    /// 1 block, 3 horizontal, 5 vertical.
    shape: u8,
    blinkon: i64,
}

fn digits(b: &[u8], p: &mut usize) -> Option<i64> {
    let start = *p;
    while b.get(*p).is_some_and(u8::is_ascii_digit) {
        *p += 1;
    }
    (*p > start).then(|| std::str::from_utf8(&b[start..*p]).ok()?.parse().ok()).flatten().or((*p > start).then_some(i64::from(i32::MAX)))
}

/// Parses `value`; the error is the message of Neovim.
pub fn parse(value: &str) -> Result<Shapes, &'static str> {
    let mut table = [Info { shape: 1, blinkon: 0 }; 11];
    let b = value.as_bytes();
    let mut part = 0;
    while part < b.len() {
        let end = b[part..].iter().position(|&c| c == b',').map_or(b.len(), |i| part + i);
        let colon = b[part..end].iter().position(|&c| c == b':').map(|i| part + i).ok_or("E545: Missing colon")?;
        // The modes before the colon: `a` is all of them, one letter if a `-` or the colon follows it, else two.
        let mut idxs: Vec<usize> = Vec::new();
        let mut m = part;
        while m < colon {
            let len = if matches!(b.get(m + 1), Some(b'-' | b':')) { 1 } else { 2 };
            let name = value.get(m..m + len).ok_or("E546: Illegal mode")?;
            if len == 1 && name.eq_ignore_ascii_case("a") {
                idxs.extend(0..MODES.len());
            } else {
                idxs.push(MODES.iter().position(|n| n.len() == len && n.eq_ignore_ascii_case(name)).or_else(|| (len == 1).then(|| MODES.iter().position(|n| n[..1].eq_ignore_ascii_case(name))).flatten()).ok_or("E546: Illegal mode")?);
            }
            m += len + 1;
        }
        let (mut shape, mut blinkon) = (None, None);
        let mut p = colon + 1;
        while p < end {
            let rest = &value[p..end];
            if let Some(n) = ["ver", "hor", "block"].iter().find(|n| rest.starts_with(**n)) {
                p += n.len();
                shape = Some(match *n { "ver" => 5, "hor" => 3, _ => 1 });
                if *n != "block" {
                    let pct = digits(b, &mut p).ok_or("E548: Digit expected")?;
                    if pct <= 0 {
                        return Err("E549: Illegal percentage");
                    }
                }
            } else if let Some(n) = ["blinkwait", "blinkon", "blinkoff"].iter().find(|n| rest.starts_with(**n)) {
                p += n.len();
                let v = digits(b, &mut p).ok_or("E548: Digit expected")?;
                if *n == "blinkon" {
                    blinkon = Some(v);
                }
            } else {
                // A highlight group, and maybe the one of 'langmap' after a slash.
                while p < end && b[p] != b'-' {
                    p += 1;
                }
            }
            if b.get(p) == Some(&b'-') {
                p += 1;
            }
        }
        for i in idxs {
            if let Some(s) = shape {
                table[i].shape = s;
            }
            if let Some(n) = blinkon {
                table[i].blinkon = n;
            }
        }
        part = end + 1;
    }
    Ok(if value.is_empty() { [None; 11] } else { table.map(|i| Some(i.shape + u8::from(i.blinkon == 0))) })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_default_is_a_steady_block_and_bar() {
        let s = parse(DEFAULT).unwrap();
        assert_eq!((s[N], s[V], s[C], s[I], s[3], s[8]), (Some(2), Some(2), Some(2), Some(6), Some(4), Some(4)));
        // `t` blinks.
        assert_eq!(s[10], Some(1));
    }

    #[test]
    fn what_is_given_overrides_and_the_rest_stays() {
        let s = parse("a:hor10,i:ver50-blinkon300,n:block-blinkon1").unwrap();
        assert_eq!((s[N], s[V], s[I]), (Some(1), Some(4), Some(5)));
    }

    #[test]
    fn errors_are_neovims() {
        for (v, e) in [("block", "E545"), (",n:block", "E545"), ("x:block", "E546"), ("all:block", "E546"), ("n:ver", "E548"), ("n:blinkon-x", "E548"), ("n:ver0", "E549")] {
            assert!(parse(v).unwrap_err().starts_with(e), "{v}");
        }
        for v in ["n:", "n:ver101", "n-i:block-blinkon1-Foo/Bar", "n:block,", "n:block-", "n:blinkwait5", "n:hor20-blinkon1x", "a:block", "o-r:ver10", "i:ver25-Foo-bar"] {
            assert!(parse(v).is_ok(), "{v}");
        }
        assert_eq!(parse("").unwrap(), [None; 11]);
    }
}
