//! Arabic shaping (`arabic.c`): with 'arabicshape' (and 'termbidi' off) the cells of a screen row that hold Arabic letters are replaced by the
//! presentation forms (isolated, initial, medial, final) of the letters, and a lam with an alef is the ligature (`arabic_shape`).
#![allow(non_upper_case_globals)]

const A_HAMZA: u32 = 0x0621;
const A_ALEF_MADDA: u32 = 0x0622;
const A_ALEF_HAMZA_ABOVE: u32 = 0x0623;
const A_ALEF_HAMZA_BELOW: u32 = 0x0625;
const A_ALEF: u32 = 0x0627;
const A_LAM: u32 = 0x0644;
const A_s_LAM_ALEF_MADDA_ABOVE: u32 = 0xfef5;
const A_f_LAM_ALEF_MADDA_ABOVE: u32 = 0xfef6;
const A_s_LAM_ALEF_HAMZA_ABOVE: u32 = 0xfef7;
const A_f_LAM_ALEF_HAMZA_ABOVE: u32 = 0xfef8;
const A_s_LAM_ALEF_HAMZA_BELOW: u32 = 0xfef9;
const A_f_LAM_ALEF_HAMZA_BELOW: u32 = 0xfefa;
const A_s_LAM_ALEF: u32 = 0xfefb;
const A_f_LAM_ALEF: u32 = 0xfefc;

/// `achars`: the char, its isolated, initial, medial and final forms (0: none), sorted by the char.
const ACHARS: &[(u32, u32, u32, u32, u32)] = &[
    (0x0621, 0xfe80, 0, 0, 0),
    (0x0622, 0xfe81, 0, 0, 0xfe82),
    (0x0623, 0xfe83, 0, 0, 0xfe84),
    (0x0624, 0xfe85, 0, 0, 0xfe86),
    (0x0625, 0xfe87, 0, 0, 0xfe88),
    (0x0626, 0xfe89, 0xfe8b, 0xfe8c, 0xfe8a),
    (0x0627, 0xfe8d, 0, 0, 0xfe8e),
    (0x0628, 0xfe8f, 0xfe91, 0xfe92, 0xfe90),
    (0x0629, 0xfe93, 0, 0, 0xfe94),
    (0x062a, 0xfe95, 0xfe97, 0xfe98, 0xfe96),
    (0x062b, 0xfe99, 0xfe9b, 0xfe9c, 0xfe9a),
    (0x062c, 0xfe9d, 0xfe9f, 0xfea0, 0xfe9e),
    (0x062d, 0xfea1, 0xfea3, 0xfea4, 0xfea2),
    (0x062e, 0xfea5, 0xfea7, 0xfea8, 0xfea6),
    (0x062f, 0xfea9, 0, 0, 0xfeaa),
    (0x0630, 0xfeab, 0, 0, 0xfeac),
    (0x0631, 0xfead, 0, 0, 0xfeae),
    (0x0632, 0xfeaf, 0, 0, 0xfeb0),
    (0x0633, 0xfeb1, 0xfeb3, 0xfeb4, 0xfeb2),
    (0x0634, 0xfeb5, 0xfeb7, 0xfeb8, 0xfeb6),
    (0x0635, 0xfeb9, 0xfebb, 0xfebc, 0xfeba),
    (0x0636, 0xfebd, 0xfebf, 0xfec0, 0xfebe),
    (0x0637, 0xfec1, 0xfec3, 0xfec4, 0xfec2),
    (0x0638, 0xfec5, 0xfec7, 0xfec8, 0xfec6),
    (0x0639, 0xfec9, 0xfecb, 0xfecc, 0xfeca),
    (0x063a, 0xfecd, 0xfecf, 0xfed0, 0xfece),
    (0x0640, 0, 0x0640, 0x0640, 0x0640),
    (0x0641, 0xfed1, 0xfed3, 0xfed4, 0xfed2),
    (0x0642, 0xfed5, 0xfed7, 0xfed8, 0xfed6),
    (0x0643, 0xfed9, 0xfedb, 0xfedc, 0xfeda),
    (0x0644, 0xfedd, 0xfedf, 0xfee0, 0xfede),
    (0x0645, 0xfee1, 0xfee3, 0xfee4, 0xfee2),
    (0x0646, 0xfee5, 0xfee7, 0xfee8, 0xfee6),
    (0x0647, 0xfee9, 0xfeeb, 0xfeec, 0xfeea),
    (0x0648, 0xfeed, 0, 0, 0xfeee),
    (0x0649, 0xfeef, 0, 0, 0xfef0),
    (0x064a, 0xfef1, 0xfef3, 0xfef4, 0xfef2),
    (0x064b, 0xfe70, 0, 0, 0),
    (0x064c, 0xfe72, 0, 0, 0),
    (0x064d, 0xfe74, 0, 0, 0),
    (0x064e, 0xfe76, 0, 0xfe77, 0),
    (0x064f, 0xfe78, 0, 0xfe79, 0),
    (0x0650, 0xfe7a, 0, 0xfe7b, 0),
    (0x0651, 0xfe7c, 0, 0xfe7c, 0),
    (0x0652, 0xfe7e, 0, 0xfe7f, 0),
    (0x0653, 0, 0, 0, 0),
    (0x0654, 0, 0, 0, 0),
    (0x0655, 0, 0, 0, 0),
    (0x067e, 0xfb56, 0xfb58, 0xfb59, 0xfb57),
    (0x0686, 0xfb7a, 0xfb7c, 0xfb7d, 0xfb7b),
    (0x0698, 0xfb8a, 0, 0, 0xfb8b),
    (0x06a9, 0xfb8e, 0xfb90, 0xfb91, 0xfb8f),
    (0x06af, 0xfb92, 0xfb94, 0xfb95, 0xfb93),
    (0x06cc, 0xfbfc, 0xfbfe, 0xfbff, 0xfbfd),
];

fn find_achar(c: u32) -> Option<&'static (u32, u32, u32, u32, u32)> {
    ACHARS
        .binary_search_by_key(&c, |a| a.0)
        .ok()
        .map(|i| &ACHARS[i])
}

/// `chg_c_laa2i`: the isolated ligature of a lam and the alef `hid_c`.
fn laa2i(hid_c: u32) -> u32 {
    match hid_c {
        A_ALEF_MADDA => A_s_LAM_ALEF_MADDA_ABOVE,
        A_ALEF_HAMZA_ABOVE => A_s_LAM_ALEF_HAMZA_ABOVE,
        A_ALEF_HAMZA_BELOW => A_s_LAM_ALEF_HAMZA_BELOW,
        A_ALEF => A_s_LAM_ALEF,
        _ => 0,
    }
}

/// `chg_c_laa2f`: the final one.
fn laa2f(hid_c: u32) -> u32 {
    match hid_c {
        A_ALEF_MADDA => A_f_LAM_ALEF_MADDA_ABOVE,
        A_ALEF_HAMZA_ABOVE => A_f_LAM_ALEF_HAMZA_ABOVE,
        A_ALEF_HAMZA_BELOW => A_f_LAM_ALEF_HAMZA_BELOW,
        A_ALEF => A_f_LAM_ALEF,
        _ => 0,
    }
}

/// `can_join`: `c1` may be joined to the char after it, and `c2` to the one before it.
fn can_join(c1: u32, c2: u32) -> bool {
    matches!((find_achar(c1), find_achar(c2)), (Some(a1), Some(a2)) if (a1.2 != 0 || a1.3 != 0) && (a2.4 != 0 || a2.3 != 0))
}

/// `arabic_combine` (shaping on): a lam and an alef.
fn combine(one: u32, two: u32) -> bool {
    one == A_LAM
        && matches!(
            two,
            A_ALEF_MADDA | A_ALEF_HAMZA_ABOVE | A_ALEF_HAMZA_BELOW | A_ALEF
        )
}

fn is_ok(c: u32) -> bool {
    find_achar(c).is_some() || c == 0xfeff
}

fn is_valid(c: u32) -> bool {
    is_ok(c) && c != A_HAMZA
}

/// `arabic_shape`: the form of `c` between `prev_c` and `next_c` (as they are in the cells of the row, which `'rightleft'` has mirrored: the
/// caller names them the other way round); `c1` is its second code point, which becomes 0 when it is the alef of a ligature.
pub fn shape(c: u32, c1: &mut u32, prev_c: u32, prev_c1: u32, next_c: u32) -> u32 {
    // Deal only with Arabic characters, pass back all others.
    if !is_ok(c) {
        return c;
    }
    let curr_laa = combine(c, *c1);
    let prev_laa = combine(prev_c, prev_c1);
    let mut curr_c;
    if curr_laa {
        curr_c = if is_valid(prev_c) && can_join(prev_c, A_LAM) && !prev_laa {
            laa2f(*c1)
        } else {
            laa2i(*c1)
        };
        // Remove the composing character.
        *c1 = 0;
    } else {
        let Some(a) = find_achar(c) else { return c };
        let backward = !prev_laa && can_join(prev_c, c);
        let forward = can_join(c, next_c);
        curr_c = match (backward, forward) {
            (true, true) => a.3,
            (true, false) => a.4,
            (false, true) => a.2,
            (false, false) => a.1,
        };
    }
    // A char that is not in the table is as it was.
    if curr_c == 0 {
        curr_c = c;
    }
    curr_c
}
