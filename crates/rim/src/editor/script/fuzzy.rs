//! `matchfuzzy()` and `matchfuzzypos()`: a port of Neovim's `fuzzy.c`, the fzy algorithm over the characters of a
//! string (a character with its composing ones counts as one).

use super::{Value, funcs::int};
use crate::editor::{Editor, graphemes, wordclass};

/// `FUZZY_MATCH_MAX_LEN`: the characters that can be matched.
const MATCH_MAX_LEN: usize = 1024;
/// `FUZZY_SCORE_NONE`.
const SCORE_NONE: i32 = i32::MIN;
const SCORE_SCALE: f64 = 1000.0;
const SCORE_GAP_LEADING: f64 = -0.005;
const SCORE_GAP_TRAILING: f64 = -0.005;
const SCORE_GAP_INNER: f64 = -0.01;
const SCORE_MATCH_CONSECUTIVE: f64 = 1.0;
const SCORE_MATCH_SLASH: f64 = 0.9;
const SCORE_MATCH_WORD: f64 = 0.8;
const SCORE_MATCH_CAPITAL: f64 = 0.7;
const SCORE_MATCH_DOT: f64 = 0.6;

/// The first char of each character of `s` (`utf_ptr2char` while `MB_PTR_ADV` steps).
fn chars(s: &str) -> Vec<char> {
    let mut out = Vec::new();
    let mut b = 0;
    while b < s.len() {
        out.push(s[b..].chars().next().expect("a char boundary"));
        b = graphemes::next(s, b);
    }
    out
}

thread_local! {
    /// `cmp_flags`: 'casemap', which `Editor::share_global` keeps here.
    static CMP_FLAGS: std::cell::Cell<u8> = const { std::cell::Cell::new(CMP_INTERNAL | CMP_KEEPASCII) };
}

const CMP_INTERNAL: u8 = 1;
const CMP_KEEPASCII: u8 = 2;

/// `did_set_casemap`: the flags of a value of 'casemap' (already checked).
pub(in crate::editor) fn set_casemap(value: &str) {
    CMP_FLAGS.set(value.split(',').fold(0, |f, w| match w {
        "internal" => f | CMP_INTERNAL,
        "keepascii" => f | CMP_KEEPASCII,
        _ => f,
    }));
}

/// The flags of 'casemap' (`cmp_flags`).
pub(in crate::editor) fn cmp_flags() -> u8 {
    CMP_FLAGS.get()
}

/// `mb_tolower`: with 'casemap' `keepascii` an ASCII char is mapped as in the US, without `internal` the C library maps it
/// (`towlower`), else `utf8proc_tolower` (the simple mapping), but for ASCII, which the locale maps (`TOLOWER_LOC`).
pub(in crate::editor) fn tolower(c: char) -> char {
    let flags = CMP_FLAGS.get();
    if c.is_ascii() && flags & CMP_KEEPASCII != 0 {
        return c.to_ascii_lowercase();
    }
    if flags & CMP_INTERNAL == 0 || c.is_ascii() {
        return crate::editor::collate::towlower(c);
    }
    match c {
        // Its full mapping is `i` + U+0307, its simple one `i`.
        '\u{130}' => 'i',
        _ => single(c.to_lowercase(), c),
    }
}

/// `mb_toupper` as `tolower` (`utf8proc_toupper`, `towupper`, `TOUPPER_LOC`). Rust's mapping is the full one: where that gives
/// several chars, utf8proc's data has the simple one, or keeps the char.
pub(in crate::editor) fn toupper(c: char) -> char {
    let flags = CMP_FLAGS.get();
    if c.is_ascii() && flags & CMP_KEEPASCII != 0 {
        return c.to_ascii_uppercase();
    }
    if flags & CMP_INTERNAL == 0 || c.is_ascii() {
        return crate::editor::collate::towupper(c);
    }
    match c {
        // utf8proc maps `ß` to `ẞ`, which Unicode's simple mapping does not.
        '\u{df}' => '\u{1e9e}',
        // Greek with ypogegrammeni: the full mapping adds an `Ι`, the simple one is the titlecase form.
        '\u{1f80}'..='\u{1f87}' | '\u{1f90}'..='\u{1f97}' | '\u{1fa0}'..='\u{1fa7}' => {
            char::from_u32(c as u32 + 8).expect("a Greek letter")
        }
        '\u{1fb3}' => '\u{1fbc}',
        '\u{1fc3}' => '\u{1fcc}',
        '\u{1ff3}' => '\u{1ffc}',
        _ => single(c.to_uppercase(), c),
    }
}

fn single(mut m: impl Iterator<Item = char>, c: char) -> char {
    match (m.next(), m.next()) {
        (Some(x), None) => x,
        _ => c,
    }
}

/// `has_match`: every char of `needle` is in `haystack` in order, a lower case one matching either case.
fn has_match(needle: &[char], haystack: &[char]) -> bool {
    if needle.is_empty() {
        return false;
    }
    let mut h = haystack.iter();
    needle.iter().all(|&n| {
        let up = toupper(n);
        h.any(|&c| c == n || c == up)
    })
}

/// `compute_bonus_codepoint`.
fn bonus(last: char, c: char, kw: &wordclass::Chartab) -> f64 {
    if c.is_ascii_alphanumeric() || wordclass::iswordc(c, kw) {
        match last {
            '/' => return SCORE_MATCH_SLASH,
            '-' | '_' | ' ' => return SCORE_MATCH_WORD,
            '.' => return SCORE_MATCH_DOT,
            _ => {}
        }
        // `mb_isupper(c) && mb_islower(last)`.
        if tolower(c) != c && toupper(last) != last {
            return SCORE_MATCH_CAPITAL;
        }
    }
    0.0
}

/// `match_positions`: the score of the best alignment of `needle` in `haystack` (which `has_match` found) and, in
/// `positions`, the index of the character each needle char matched.
fn match_positions(
    needle: &[char],
    haystack: &[char],
    positions: &mut [u32],
    kw: &wordclass::Chartab,
) -> f64 {
    if needle.is_empty() {
        return f64::NEG_INFINITY;
    }
    let lower_needle: Vec<char> = needle
        .iter()
        .take(MATCH_MAX_LEN)
        .map(|&c| tolower(c))
        .collect();
    let mut lower_haystack = Vec::new();
    let mut match_bonus = Vec::new();
    let mut prev = '/';
    for &c in haystack.iter().take(MATCH_MAX_LEN) {
        lower_haystack.push(tolower(c));
        match_bonus.push(bonus(prev, c, kw));
        prev = c;
    }
    let (n, m) = (lower_needle.len(), lower_haystack.len());
    if haystack.len() > MATCH_MAX_LEN || n > m {
        return f64::NEG_INFINITY;
    }
    // After truncation to MATCH_MAX_LEN n == m can also happen for unequal strings, so check before taking the shortcut.
    if n == m && lower_needle == lower_haystack {
        for (i, p) in positions.iter_mut().enumerate().take(n) {
            *p = i as u32;
        }
        return f64::INFINITY;
    }
    // D: the best score ending with a match here; M: the best score here.
    let mut d = vec![vec![f64::NEG_INFINITY; m]; n];
    let mut mm = vec![vec![f64::NEG_INFINITY; m]; n];
    for i in 0..n {
        let gap = if i == n - 1 {
            SCORE_GAP_TRAILING
        } else {
            SCORE_GAP_INNER
        };
        let mut prev_score = f64::NEG_INFINITY;
        let (mut prev_d, mut prev_m) = (f64::NEG_INFINITY, f64::NEG_INFINITY);
        for j in 0..m {
            // Row 0 reads its own (still unset) row as the last one, as `match_row(.., D[0], M[0], D[0], M[0])` does.
            let (last_d, last_m) = if i == 0 {
                (d[0][j], mm[0][j])
            } else {
                (d[i - 1][j], mm[i - 1][j])
            };
            if lower_needle[i] == lower_haystack[j] {
                let mut score = f64::NEG_INFINITY;
                if i == 0 {
                    score = j as f64 * SCORE_GAP_LEADING + match_bonus[j];
                } else if j > 0 {
                    score = (prev_m + match_bonus[j]).max(prev_d + SCORE_MATCH_CONSECUTIVE);
                }
                (prev_d, prev_m) = (last_d, last_m);
                d[i][j] = score;
                prev_score = score.max(prev_score + gap);
                mm[i][j] = prev_score;
            } else {
                (prev_d, prev_m) = (last_d, last_m);
                d[i][j] = f64::NEG_INFINITY;
                prev_score += gap;
                mm[i][j] = prev_score;
            }
        }
    }
    // The positions of the best path, the latest one in the candidate when several are as good.
    let mut match_required = false;
    let mut j = m as isize - 1;
    for i in (0..n).rev() {
        while j >= 0 {
            let ju = j as usize;
            if d[i][ju] != f64::NEG_INFINITY && (match_required || d[i][ju] == mm[i][ju]) {
                match_required =
                    i > 0 && ju > 0 && mm[i][ju] == d[i - 1][ju - 1] + SCORE_MATCH_CONSECUTIVE;
                positions[i] = ju as u32;
                j -= 1;
                break;
            }
            j -= 1;
        }
    }
    mm[n - 1][m - 1]
}

/// `fuzzy_match`: the score of `pat` in `s` (each blank separated word of it, unless `matchseq`) and the positions
/// matched; None when a word does not match.
fn fuzzy_match(
    s: &str,
    pat: &str,
    matchseq: bool,
    positions: &mut [u32],
    kw: &wordclass::Chartab,
) -> Option<i32> {
    let hay = chars(s);
    let words: Vec<&str> = if matchseq {
        vec![pat]
    } else {
        pat.split([' ', '\t']).filter(|w| !w.is_empty()).collect()
    };
    let mut out: i32 = 0;
    let mut num = 0usize;
    for w in words {
        let needle = chars(w);
        // match_positions() always writes pat_chars entries, so bail if they won't fit.
        let pat_chars = needle.len().min(positions.len());
        if num > positions.len() - pat_chars || !has_match(&needle, &hay) {
            return None;
        }
        let f = match_positions(&needle, &hay, &mut positions[num..], kw);
        let score = if f == f64::NEG_INFINITY {
            return None;
        } else if f == f64::INFINITY {
            i32::MAX
        } else if f < 0.0 {
            (f * SCORE_SCALE - 0.5).ceil() as i32
        } else {
            (f * SCORE_SCALE + 0.5).floor() as i32
        };
        out = if score > 0 && out > i32::MAX - score {
            i32::MAX
        } else if score < 0 && out < i32::MIN + 1 - score {
            i32::MIN + 1
        } else {
            out + score
        };
        num += pat_chars;
        if num >= positions.len() {
            break;
        }
    }
    (num != 0).then_some(out).filter(|&s| s != SCORE_NONE)
}

/// `fuzzy_match_str`: the score of `pat` in `s` as one sequence, None when it does not match (`FUZZY_SCORE_NONE`).
pub(in crate::editor) fn fuzzy_match_str(
    s: &str,
    pat: &str,
    kw: &wordclass::Chartab,
) -> Option<i32> {
    let mut positions = [0u32; MATCH_MAX_LEN];
    fuzzy_match(s, pat, true, &mut positions, kw)
}

/// `fuzzy_match(s, pat, false, ...)`: the positions (chars) of the words of `pat` in `s`, as `:vimgrep /pat/f` takes them.
pub(in crate::editor) fn fuzzy_match_positions(
    s: &str,
    pat: &str,
    kw: &wordclass::Chartab,
) -> Option<Vec<u32>> {
    let mut positions = [0u32; MATCH_MAX_LEN];
    fuzzy_match(s, pat, false, &mut positions, kw)?;
    Some(positions.to_vec())
}

/// A match of `fuzzy_match_in_list`.
struct Item {
    idx: usize,
    item: Value,
    score: i32,
    positions: Vec<u32>,
    text: String,
    startpos: u32,
}

/// What a dictionary item is searched by: its `key` item or what `text_cb` returns for it.
enum By {
    Nothing,
    Key(String),
    Callback(Value),
}

fn do_fuzzymatch(e: &mut Editor, a: &[Value], retmatchpos: bool) -> Value {
    let kw = e.buf.opts.kw;
    let name = if retmatchpos {
        "matchfuzzypos()"
    } else {
        "matchfuzzy()"
    };
    let Value::List(l) = &a[0] else {
        e.error(format!("E686: Argument of {name} must be a List"));
        return int(0);
    };
    let Value::Str(pat) = &a[1] else {
        let s = e.tv_str(&a[1]);
        e.error(format!("E475: Invalid argument: {s}"));
        return int(0);
    };
    let pat = pat.to_string();
    let (mut by, mut matchseq, mut max_matches) = (By::Nothing, false, 0usize);
    if let Some(v) = a.get(2) {
        let Value::Dict(d) = v else {
            e.error("E1206: Dictionary required for argument 3");
            return int(0);
        };
        let (key, cb, limit, seq) = {
            let d = d.borrow();
            (
                d.get("key").cloned(),
                d.get("text_cb").cloned(),
                d.get("limit").cloned(),
                d.contains_key("matchseq"),
            )
        };
        if let Some(k) = key {
            match &k {
                Value::Str(s) if !s.is_empty() => by = By::Key(s.to_string()),
                _ => {
                    let s = e.tv_str(&k);
                    e.error(format!("E475: Invalid value for argument key: {s}"));
                    return int(0);
                }
            }
        } else if let Some(cb) = cb {
            // `tv_dict_get_callback` and `callback_from_typval`: a function with the `dict` flag gets the Dictionary of the options as
            // `self` (`set_selfdict`), also for `d.F`, whose `d` was bound by itself.
            let cb = if matches!(cb, Value::Func(_) | Value::Partial(_) | Value::Str(_)) {
                e.set_selfdict(cb, d.clone())
            } else {
                cb
            };
            let ok = match &cb {
                Value::Func(_) | Value::Partial(_) => {
                    by = By::Callback(cb.clone());
                    true
                }
                Value::Str(s) if s.starts_with(|c: char| c.is_ascii_digit()) => false,
                Value::Str(s) if s.is_empty() => true,
                Value::Str(s) => {
                    by = By::Callback(Value::Func(s.clone()));
                    true
                }
                _ => {
                    e.error("E6000: Argument is not a function or function name");
                    e.error("E475: Invalid value for argument text_cb");
                    return int(0);
                }
            };
            if !ok {
                e.error("E921: Invalid callback argument");
                e.error("E475: Invalid value for argument text_cb");
                return int(0);
            }
        }
        if let Some(lim) = limit {
            let Value::Int(n) = lim else {
                e.error("E475: Invalid value for argument limit");
                return int(0);
            };
            max_matches = usize::try_from(n as i32).unwrap_or(0);
        }
        matchseq = seq;
    }
    let items: Vec<Value> = l.borrow().iter().cloned().collect();
    // The "text_cb" callback must not change the List.  VAR_FIXED, so that :unlockvar can't undo it.
    let prev_lock = std::mem::replace(&mut l.borrow_mut().lock, super::value::Lock::Fixed);
    let mut found: Vec<Item> = Vec::new();
    let mut positions = vec![0u32; MATCH_MAX_LEN];
    for item in items {
        if max_matches > 0 && found.len() >= max_matches {
            break;
        }
        let text = match (&item, &by) {
            (Value::Str(s), _) => Some(s.to_string()),
            (Value::Dict(d), By::Key(k)) => d.borrow().get(k).map(Value::text),
            (Value::Dict(_), By::Callback(cb)) => {
                match e.call_value(cb, vec![item.clone()], None) {
                    Ok(Value::Str(s)) => Some(s.to_string()),
                    Ok(_) => None,
                    Err(m) => {
                        e.error(m);
                        None
                    }
                }
            }
            _ => None,
        };
        let Some(text) = text else { continue };
        let Some(score) = fuzzy_match(&text, &pat, matchseq, &mut positions, &kw) else {
            continue;
        };
        // The positions of the chars of the pattern but its blanks (all of them with `matchseq`).
        let n = chars(&pat)
            .into_iter()
            .filter(|c| matchseq || !matches!(c, ' ' | '\t'))
            .count()
            .min(MATCH_MAX_LEN);
        found.push(Item {
            idx: found.len(),
            item,
            score,
            positions: positions[..n].to_vec(),
            text,
            startpos: positions[0],
        });
    }
    l.borrow_mut().lock = prev_lock;
    // `fuzzy_match_item_compare`: the best score first; at the same score an exact match at the first position, then the
    // order of the List.
    found.sort_by(|x, y| {
        y.score.cmp(&x.score).then_with(|| {
            let exact = |it: &Item| {
                it.text
                    .as_bytes()
                    .get(it.startpos as usize..)
                    .is_some_and(|t| t.starts_with(pat.as_bytes()))
            };
            exact(y).cmp(&exact(x)).then(x.idx.cmp(&y.idx))
        })
    });
    let strings = Value::list(found.iter().map(|f| f.item.clone()).collect());
    if !retmatchpos {
        return strings;
    }
    let pos = found
        .iter()
        .map(|f| Value::list(f.positions.iter().map(|&p| int(i64::from(p))).collect()))
        .collect();
    let scores = found.iter().map(|f| int(i64::from(f.score))).collect();
    Value::list(vec![strings, Value::list(pos), Value::list(scores)])
}

/// `matchfuzzy({list}, {str} [, {dict}])`.
pub(super) fn f_matchfuzzy(e: &mut Editor, a: &[Value]) -> Value {
    do_fuzzymatch(e, a, false)
}

/// `matchfuzzypos({list}, {str} [, {dict}])`.
pub(super) fn f_matchfuzzypos(e: &mut Editor, a: &[Value]) -> Value {
    do_fuzzymatch(e, a, true)
}
