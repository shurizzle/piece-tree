//! String, number and time builtins of `strings.c`, `eval/funcs.c`, `eval/fs.c`, `charset.c` and `path.c`: the index
//! conversions (`byteidx()`, `charidx()`, `utf16idx()`...), `strtrans()`, `keytrans()`, `simplify()`, `pathshorten()`,
//! `glob2regpat()`, `rand()`/`srand()`, `indexof()` and the clock (`strftime()`, `strptime()`, `reltime()`).

use std::{
    cell::{Cell, RefCell},
    ffi::CString,
    time::Instant,
};

use super::{Value, funcs::int, value::RcStr};
use crate::editor::{Editor, graphemes, wordclass};

fn string(s: impl Into<RcStr>) -> Value {
    Value::Str(s.into())
}

impl Editor {
    /// `tv_check_for_string_arg`.
    fn check_string_arg(&mut self, a: &[Value], idx: usize) -> bool {
        self.check_arg(matches!(a[idx], Value::Str(_)), "E1174: String", idx)
    }

    /// `tv_check_for_opt_bool_arg`: a Bool, or the Number 0 or 1, when it is there.
    pub(in crate::editor) fn check_opt_bool_arg(&mut self, a: &[Value], idx: usize) -> bool {
        a.get(idx).is_none_or(|v| {
            self.check_arg(
                matches!(v, Value::Bool(_) | Value::Int(0 | 1)),
                "E1212: Bool",
                idx,
            )
        })
    }

    /// `tv_get_bool`: `tv_get_number_chk(tv, NULL)`, so -1 (true) after an error.
    pub(in crate::editor) fn tv_bool(&mut self, v: &Value) -> bool {
        self.nr_chk(v).unwrap_or(-1) != 0
    }

    /// `tv_get_bool_chk` of an argument that must be 0 or 1 (`E1023`); None after an error.
    fn bool01(&mut self, v: &Value) -> Option<bool> {
        let n = self.nr_chk(v)?;
        if !(0..=1).contains(&n) {
            // `semsg("%d", varnumber_T)` prints the low 32 bits.
            self.error(format!("E1023: Using a Number as a Bool: {}", n as i32));
            return None;
        }
        Some(n != 0)
    }
}

/// `utf_ptr2len` (`cc`: count composing chars apart) or `utfc_ptr2len` (the whole cluster) at byte `p` of `s`.
fn ptr2len(s: &str, p: usize, cc: bool) -> usize {
    if cc {
        s[p..].chars().next().map_or(1, char::len_utf8)
    } else {
        graphemes::next(s, p) - p
    }
}

fn char_at(s: &str, p: usize) -> u32 {
    s[p..].chars().next().map_or(0, u32::from)
}

// ---- indexes -------------------------------------------------------------------------------------

/// `byteidx_common`: `byteidx()` (clusters) and `byteidxcomp()` (`comp`: composing chars apart).
pub(super) fn byteidx_common(e: &mut Editor, a: &[Value], comp: bool) -> Value {
    let s = e.str_chk(&a[0]);
    let idx = e.nr_chk(&a[1]).unwrap_or(-1);
    let Some(s) = s.filter(|_| idx >= 0) else {
        return int(-1);
    };
    let mut utf16 = false;
    if let Some(b) = a.get(2) {
        let Some(v) = e.bool01(b) else { return int(-1) };
        utf16 = v;
    }
    let (mut t, mut idx) = (0usize, idx);
    while idx > 0 {
        if t >= s.len() {
            return int(-1);
        }
        if utf16 {
            let clen = ptr2len(&s, t, comp);
            if char_at(&s, t) > 0xFFFF {
                idx -= 1;
            }
            if idx > 0 {
                t += clen;
            }
        } else if idx > 0 {
            t += ptr2len(&s, t, comp);
        }
        idx -= 1;
    }
    int(t as i64)
}

/// The checks of `charidx()` and `utf16idx()`: a String, a Number (`opt`: or nothing) and two optional Bools; then the
/// string, the index and the two flags.
fn idx_args(e: &mut Editor, a: &[Value]) -> Option<(String, i64, bool, bool)> {
    let num_ok = matches!(a[1], Value::Int(_));
    if !e.check_string_arg(a, 0)
        || !e.check_arg(num_ok, "E1210: Number", 1)
        || !e.check_opt_bool_arg(a, 2)
        || (a.len() > 2 && !e.check_opt_bool_arg(a, 3))
    {
        return None;
    }
    let s = e.str_chk(&a[0])?;
    let idx = e.nr_chk(&a[1]).unwrap_or(-1);
    if idx < 0 {
        return None;
    }
    let first = a.get(2).is_some_and(|v| e.tv_bool(v));
    let second = a.get(3).is_some_and(|v| e.tv_bool(v));
    Some((s, idx, first, second))
}

/// `charidx({string}, {idx} [, {countcc} [, {utf16}]])`.
pub(super) fn f_charidx(e: &mut Editor, a: &[Value]) -> Value {
    let Some((s, mut idx, countcc, utf16)) = idx_args(e, a) else {
        return int(-1);
    };
    let (mut p, mut len) = (0usize, 0i64);
    while if utf16 { idx >= 0 } else { p as i64 <= idx } {
        if p >= s.len() {
            // An index of exactly the length of the string gives its length in characters.
            return int(if (utf16 && idx == 0) || (!utf16 && p as i64 == idx) {
                len
            } else {
                -1
            });
        }
        if utf16 {
            idx -= 1;
            if char_at(&s, p) > 0xFFFF {
                idx -= 1;
            }
        }
        p += ptr2len(&s, p, countcc);
        len += 1;
    }
    int(if len > 0 { len - 1 } else { 0 })
}

/// `utf16idx({string}, {idx} [, {countcc} [, {charidx}]])`.
pub(super) fn f_utf16idx(e: &mut Editor, a: &[Value]) -> Value {
    let Some((s, mut idx, countcc, charidx)) = idx_args(e, a) else {
        return int(-1);
    };
    let (mut p, mut len, mut utf16idx) = (0usize, 0i64, 0i64);
    while if charidx { idx >= 0 } else { p as i64 <= idx } {
        if p >= s.len() {
            // An index of exactly the length of the string gives its length in UTF-16 code units.
            return int(if (charidx && idx == 0) || (!charidx && p as i64 == idx) {
                len
            } else {
                -1
            });
        }
        utf16idx = len;
        if char_at(&s, p) > 0xFFFF {
            len += 1;
        }
        p += ptr2len(&s, p, countcc);
        if charidx {
            idx -= 1;
        }
        len += 1;
    }
    int(utf16idx)
}

/// `strutf16len({string} [, {countcc}])`.
pub(super) fn f_strutf16len(e: &mut Editor, a: &[Value]) -> Value {
    if !e.check_string_arg(a, 0) || !e.check_opt_bool_arg(a, 1) {
        return int(-1);
    }
    let countcc = a.get(1).is_some_and(|v| e.tv_bool(v));
    let s = e.tv_str(&a[0]);
    let (mut p, mut len) = (0usize, 0i64);
    while p < s.len() {
        if char_at(&s, p) > 0xFFFF {
            len += 1;
        }
        len += 1;
        // `mb_cptr2char_adv` steps one char with `countcc`, `mb_ptr2char_adv` the whole cluster.
        p += ptr2len(&s, p, countcc);
    }
    int(len)
}

/// `strcharpart({src}, {start} [, {len} [, {skipcc}]])`.
pub(super) fn f_strcharpart(e: &mut Editor, a: &[Value]) -> Value {
    let p = e.tv_str(&a[0]);
    let slen = p.len() as i64;
    let mut nbyte: i64 = 0;
    let mut skipcc = false;
    if let Some(nchar) = e.nr_chk(&a[1]) {
        if a.len() > 3 {
            // The result stays the Number it started as.
            let Some(v) = e.bool01(&a[3]) else {
                return int(0);
            };
            skipcc = v;
        }
        if nchar > 0 {
            let mut nchar = nchar;
            while nchar > 0 && nbyte < slen {
                nbyte += ptr2len(&p, nbyte as usize, !skipcc) as i64;
                nchar -= 1;
            }
        } else {
            // `(int)nchar`.
            nbyte = i64::from(nchar as i32);
        }
    }
    let mut len: i64 = 0;
    if let Some(l) = a.get(2) {
        let mut charlen = i64::from(e.nr(l) as i32);
        while charlen > 0 && nbyte + len < slen {
            let off = nbyte + len;
            len += if off < 0 {
                1
            } else {
                ptr2len(&p, off as usize, !skipcc) as i64
            };
            charlen -= 1;
        }
    } else {
        len = slen - nbyte;
    }
    // Only the overlap of the part asked for and the string is returned.
    if nbyte < 0 {
        len += nbyte;
        nbyte = 0;
    } else if nbyte > slen {
        nbyte = slen;
    }
    if len < 0 {
        len = 0;
    } else if nbyte + len > slen {
        len = slen - nbyte;
    }
    // `(int)nchar` of a negative start can land inside a char: the bytes are taken as they are.
    string(RcStr::from_utf8_lossy(
        &p.as_bytes()[nbyte as usize..(nbyte + len) as usize],
    ))
}

/// `strgetchar({str}, {index})`: the char at char index `index`, composing chars counted apart.
pub(super) fn f_strgetchar(e: &mut Editor, a: &[Value]) -> Value {
    let Some(s) = e.str_chk(&a[0]) else {
        return int(-1);
    };
    let Some(idx) = e.nr_chk(&a[1]) else {
        return int(-1);
    };
    usize::try_from(idx)
        .ok()
        .and_then(|i| s.chars().nth(i))
        .map_or(int(-1), |c| int(i64::from(u32::from(c))))
}

// ---- text ----------------------------------------------------------------------------------------

/// `transchar_hex`: `<xx>`, `<xxxx>` or `<xxxxxx>`.
fn transchar_hex(c: u32) -> String {
    match c {
        0..=0xff => format!("<{c:02x}>"),
        0x100..=0xffff => format!("<{c:04x}>"),
        _ => format!("<{c:06x}>"),
    }
}

/// `vim_isprintc` with the default 'isprint' (`@,161-255`; Neovim makes 0xa0-0xff printable in UTF-8).
fn vim_isprintc(c: u32) -> bool {
    match c {
        0x100.. => graphemes::utf_printable(c),
        0x20..=0x7e | 0xa0..=0xff => true,
        _ => false,
    }
}

/// `strtrans({string})`: `transstr(s, true)`, a Tab is `^I` too.
pub(super) fn f_strtrans(e: &mut Editor, a: &[Value]) -> Value {
    let s = e.tv_str(&a[0]);
    let mac = e.buf.doc.eol() == piece_tree::LineEnding::Cr;
    let mut out = String::with_capacity(s.len());
    let mut p = 0;
    while p < s.len() {
        let l = ptr2len(&s, p, false);
        let c = char_at(&s, p);
        if l > 1 {
            if vim_isprintc(c) {
                out.push_str(&s[p..p + l]);
            } else {
                out.extend(s[p..p + l].chars().map(|ch| transchar_hex(ch.into())));
            }
        } else if vim_isprintc(c) {
            out.push(c as u8 as char);
        } else {
            // `transchar_nonprint`: a NL stands for a NUL, and a CR for a NL with 'fileformat' "mac".
            let c = match c {
                0x0a => 0,
                0x0d if mac => 0x0a,
                c => c,
            };
            out.push('^');
            out.push((c as u8 ^ 0x40) as char);
        }
        p += l;
    }
    string(out)
}

/// `keytrans({string})`: `str2special_save(.., true, true)`, the keys of the string by their names.
pub(super) fn f_keytrans(e: &mut Editor, a: &[Value]) -> Value {
    if !e.check_string_arg(a, 0) {
        return string("");
    }
    let s = e.tv_str(&a[0]);
    let mut out = String::new();
    for c in s.chars() {
        // A key is a private-use char in rim's strings (`mkey_char`).
        if let Some(k) = crate::editor::getchar::char_mkey(c).filter(|k| k.code < 0 || k.mods != 0)
        {
            out.push_str(&super::keycodes::special_key_name_mods(k.code, k.mods));
        } else if (c as u32) < 0x20 || c == ' ' || c == '<' {
            out.push_str(&super::keycodes::special_key_name_mods(c as i32, 0));
        } else {
            out.push(c);
        }
    }
    string(out)
}

/// `mb_get_class` of the current buffer: 0 blank, 1 punctuation, 2 word, 3 emoji, or the class of a script.
pub(super) fn f_charclass(e: &mut Editor, a: &[Value]) -> Value {
    if !e.check_string_arg(a, 0) {
        return int(0);
    }
    let s = e.tv_str(&a[0]);
    match s.chars().next() {
        None => int(0),
        // A NL is the NUL of a string: a plain byte that is neither white nor a word char.
        Some('\n') => int(1),
        Some(c) => int(i64::from(wordclass::class(c, &e.buf.opts.kw))),
    }
}

fn is_sep(b: u8) -> bool {
    b == b'/'
}

/// `path_tail`: the part after the last separator.
fn path_tail(s: &[u8]) -> usize {
    s.iter().rposition(|&b| is_sep(b)).map_or(0, |i| i + 1)
}

/// `pathshorten({path} [, {len}])`: `shorten_dir_len`.
pub(super) fn f_pathshorten(e: &mut Editor, a: &[Value]) -> Value {
    let mut trim_len = 1;
    if let Some(l) = a.get(1) {
        trim_len = (e.nr(l) as i32).max(1);
    }
    let Some(s) = e.str_chk(&a[0]) else {
        return string("");
    };
    string(shorten_dir_len(&s, trim_len))
}

/// `shorten_dir_len`: each directory of `s` cut to `trim_len` chars, the tail kept (`pathshorten()`, the labels of the tab pages line).
pub(in crate::editor) fn shorten_dir_len(s: &str, trim_len: i32) -> String {
    let b = s.as_bytes();
    let tail = path_tail(b);
    let mut out = Vec::with_capacity(b.len());
    let (mut skip, mut dirchunk_len, mut i) = (false, 0, 0);
    while i < b.len() {
        if i >= tail {
            out.extend_from_slice(&b[i..]);
            break;
        } else if is_sep(b[i]) {
            out.push(b[i]);
            skip = false;
            dirchunk_len = 0;
            i += 1;
        } else if !skip {
            let l = ptr2len(s, i, false);
            out.extend_from_slice(&b[i..i + l]);
            // A leading "~" or "." is copied and not counted.
            if b[i] != b'~' && b[i] != b'.' {
                dirchunk_len += 1;
                if dirchunk_len >= trim_len {
                    skip = true;
                }
            }
            i += l;
        } else {
            i += 1;
        }
    }
    String::from_utf8_lossy(&out).into_owned()
}

fn at(b: &[u8], i: usize) -> u8 {
    b.get(i).copied().unwrap_or(0)
}

fn os_path(b: &[u8]) -> &std::path::Path {
    use std::os::unix::ffi::OsStrExt;
    std::path::Path::new(std::ffi::OsStr::from_bytes(b))
}

/// `os_fileinfo_id_equal`: the same device and inode.
fn same_file(a: &std::fs::Metadata, b: Option<&std::fs::Metadata>) -> bool {
    use std::os::unix::fs::MetadataExt;
    b.is_some_and(|b| a.dev() == b.dev() && a.ino() == b.ino())
}

/// `simplify_filename`: "./" and "//" are removed, "dir/.." too when it means the same file (Unix rules).
pub(in crate::editor) fn simplify_filename(f: &mut Vec<u8>) {
    let mut components = 0;
    let mut stripping_disabled = false;
    let mut relative = true;
    let mut p = 0;
    if is_sep(at(f, p)) {
        relative = false;
        while is_sep(at(f, p)) {
            p += 1;
        }
    }
    let mut start = p;
    // Posix says that "//path" is unchanged but "///path" is "/path".
    if start > 2 {
        f.drain(1..p);
        start = 1;
        p = 1;
    }
    loop {
        // `p` is after a single "/" or at the start of the (absolute or relative) name.
        if is_sep(at(f, p)) {
            f.remove(p);
        } else if at(f, p) == b'.' && (is_sep(at(f, p + 1)) || at(f, p + 1) == 0) {
            if p == start && relative {
                // Keep a single "." or a leading "./".
                p += 1 + usize::from(at(f, p + 1) != 0);
            } else {
                // Strip "./" or ".///"; at the end, "/." after the start or the "." of an absolute name.
                let mut tail = p + 1;
                if at(f, p + 1) != 0 {
                    while is_sep(at(f, tail)) {
                        tail += 1;
                    }
                } else if p > start {
                    p -= 1;
                }
                f.drain(p..tail);
            }
        } else if at(f, p) == b'.'
            && at(f, p + 1) == b'.'
            && (is_sep(at(f, p + 2)) || at(f, p + 2) == 0)
        {
            let mut tail = p + 2;
            while is_sep(at(f, tail)) {
                tail += 1;
            }
            if components > 0 {
                let mut do_strip = false;
                if !stripping_disabled {
                    // A preceding component that does not exist (a link to nothing too) is stripped.
                    if std::fs::symlink_metadata(os_path(&f[..p - 1])).is_err() {
                        do_strip = true;
                    }
                    p -= 1;
                    while p > start && !is_sep(f[p - 1]) {
                        p -= 1;
                    }
                    if !do_strip {
                        // One that exists is stripped only when that keeps the meaning of the name: "dir/.." must be
                        // the directory the stripped name is (not so through a link).
                        match std::fs::metadata(os_path(&f[..tail])) {
                            Ok(info) => {
                                let new = if p == start && relative {
                                    std::fs::metadata(".")
                                } else {
                                    std::fs::metadata(os_path(&f[..p]))
                                };
                                do_strip = same_file(&info, new.as_ref().ok());
                            }
                            Err(_) => stripping_disabled = true,
                        }
                    }
                }
                if !do_strip {
                    // Skip the ".." and count the components that can be stripped from here.
                    p = tail;
                    components = 0;
                } else {
                    if p == start && relative && f[tail - 1] == b'.' {
                        // Nothing would be left: a single ".".
                        f.truncate(p);
                        f.push(b'.');
                        break;
                    }
                    if p > start && f[tail - 1] == b'.' {
                        p -= 1;
                    }
                    f.drain(p..tail);
                    components -= 1;
                }
            } else if p == start && !relative {
                // A leading "/.." or "/../".
                f.drain(p..tail);
            } else {
                if p == start + 2 && f[p - 2] == b'.' {
                    // A leading "./../".
                    f.drain(p - 2..p);
                    tail -= 2;
                }
                p = tail;
            }
        } else {
            components += 1;
            // `path_next_component`.
            while at(f, p) != 0 && !is_sep(at(f, p)) {
                p += 1;
            }
            if at(f, p) != 0 {
                p += 1;
            }
        }
        if at(f, p) == 0 {
            break;
        }
    }
}

/// `simplify({filename})`.
pub(super) fn f_simplify(e: &mut Editor, a: &[Value]) -> Value {
    let mut f = e.tv_str(&a[0]).into_bytes();
    simplify_filename(&mut f);
    string(String::from_utf8_lossy(&f).into_owned())
}

/// `glob2regpat({string})`.
pub(super) fn f_glob2regpat(e: &mut Editor, a: &[Value]) -> Value {
    let Some(pat) = e.str_chk(&a[0]) else {
        return string("");
    };
    match crate::editor::bufarg::file_pat_to_reg_pat(&pat) {
        Ok(r) => string(r),
        Err(m) => {
            e.error(m);
            string("")
        }
    }
}

// ---- lists ---------------------------------------------------------------------------------------

/// `indexof_eval_expr`: whether `expr` is true for `v:key` and `v:val`.
fn indexof_eval_expr(e: &mut Editor, expr: &Value, key: i64, val: &Value) -> bool {
    let new = if matches!(expr, Value::Str(_)) {
        super::funcs::eval_expr_typval(e, expr)
    } else {
        e.call_value(expr, vec![int(key), val.clone()], None)
            .map_err(|m| e.error(m))
            .ok()
    };
    new.and_then(|v| e.nr_chk(&v)).is_some_and(|n| n != 0)
}

/// `indexof({object}, {expr} [, {opts}])`.
pub(super) fn f_indexof(e: &mut Editor, a: &[Value]) -> Value {
    let fn_ok = matches!(a[1], Value::Str(_) | Value::Func(_) | Value::Partial(_));
    if !e.check_arg(
        matches!(a[0], Value::List(_) | Value::Blob(_)),
        "E1226: List or Blob",
        0,
    ) || !e.check_arg(fn_ok, "E1256: String or function", 1)
        || !a
            .get(2)
            .is_none_or(|o| e.check_arg(matches!(o, Value::Dict(_)), "E1206: Dictionary", 2))
    {
        return int(-1);
    }
    if matches!(&a[1], Value::Str(s) if s.is_empty()) {
        return int(-1);
    }
    let mut startidx = 0;
    if let Some(Value::Dict(d)) = a.get(2) {
        let v = d.borrow().get("startidx").cloned();
        if let Some(v) = v {
            startidx = e.nr(&v);
        }
    }
    let save_val = e.vim_vars.borrow_mut().remove("val");
    let save_key = e.vim_vars.borrow_mut().remove("key");
    let save_did_emsg = e.scripts.did_emsg;
    e.scripts.did_emsg = false;
    let called_start = e.scripts.called_emsg;
    let mut found = -1;
    match &a[0] {
        Value::Blob(b) => {
            let len = b.borrow().bytes.len() as i64;
            // A negative index counts from the end.
            let mut idx = if startidx < 0 {
                (len + startidx).max(0)
            } else {
                startidx
            };
            while idx < b.borrow().bytes.len() as i64 {
                let val = int(i64::from(b.borrow().bytes[idx as usize]));
                e.vim_vars.borrow_mut().insert("key".into(), int(idx));
                e.vim_vars.borrow_mut().insert("val".into(), val.clone());
                if indexof_eval_expr(e, &a[1], idx, &val) {
                    found = idx;
                    break;
                }
                if e.scripts.called_emsg != called_start {
                    break;
                }
                idx += 1;
            }
        }
        Value::List(l) => {
            // `VAR_FIXED` while the expression runs (9.2.1361): it cannot change the List.
            let prev_lock = std::mem::replace(&mut l.borrow_mut().lock, super::value::Lock::Fixed);
            let len = l.borrow().len();
            // `tv_list_uidx`: a negative index counts from the end; out of range finds nothing.
            let first = if startidx < 0 {
                startidx + len as i64
            } else {
                startidx
            };
            let mut idx = if (0..len as i64).contains(&first) {
                first
            } else {
                len as i64
            };
            while idx < l.borrow().len() as i64 {
                let val = l.borrow()[idx as usize].clone();
                e.vim_vars.borrow_mut().insert("key".into(), int(idx));
                e.vim_vars.borrow_mut().insert("val".into(), val.clone());
                let hit = indexof_eval_expr(e, &a[1], idx, &val);
                e.vim_vars.borrow_mut().remove("val");
                if hit {
                    found = idx;
                    break;
                }
                if e.scripts.called_emsg != called_start {
                    break;
                }
                idx += 1;
            }
            l.borrow_mut().lock = prev_lock;
        }
        _ => {}
    }
    for (k, v) in [("key", save_key), ("val", save_val)] {
        match v {
            Some(v) => e.vim_vars.borrow_mut().insert(k.into(), v),
            None => e.vim_vars.borrow_mut().remove(k),
        };
    }
    e.scripts.did_emsg |= save_did_emsg;
    int(found)
}

// ---- random numbers ------------------------------------------------------------------------------

fn splitmix32(x: &mut u32) -> u32 {
    *x = x.wrapping_add(0x9e37_79b9);
    let mut z = *x;
    z = (z ^ (z >> 16)).wrapping_mul(0x85eb_ca6b);
    z = (z ^ (z >> 13)).wrapping_mul(0xc2b2_ae35);
    z ^ (z >> 16)
}

fn xoshiro128starstar(s: &mut [u32; 4]) -> u32 {
    let [x, y, z, w] = s;
    let result = y.wrapping_mul(5).rotate_left(7).wrapping_mul(9);
    let t = *y << 9;
    *z ^= *x;
    *w ^= *y;
    *y ^= *z;
    *x ^= *w;
    *z ^= t;
    *w = w.rotate_left(11);
    result
}

/// `init_srand`: a seed from the system, here the clock and the process ID (Neovim's fallback).
fn init_srand() -> u32 {
    let nanos = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map_or(0, |d| d.as_nanos());
    (nanos as u32) ^ std::process::id()
}

thread_local! {
    /// The global seed of `rand()` without an argument.
    static SEED: Cell<Option<[u32; 4]>> = const { Cell::new(None) };
}

/// `rand([{expr}])`.
pub(super) fn f_rand(e: &mut Editor, a: &[Value]) -> Value {
    match a.first() {
        None => {
            let mut s = SEED.get().unwrap_or_else(|| {
                let mut x = init_srand();
                [
                    splitmix32(&mut x),
                    splitmix32(&mut x),
                    splitmix32(&mut x),
                    splitmix32(&mut x),
                ]
            });
            let r = xoshiro128starstar(&mut s);
            SEED.set(Some(s));
            return int(i64::from(r));
        }
        Some(Value::List(l))
            if l.borrow().len() == 4 && l.borrow().iter().all(|v| matches!(v, Value::Int(_))) =>
        {
            let mut s = [0u32; 4];
            for (i, v) in l.borrow().iter().enumerate() {
                s[i] = match v {
                    Value::Int(n) => *n as u32,
                    _ => 0,
                };
            }
            let r = xoshiro128starstar(&mut s);
            for (i, n) in s.into_iter().enumerate() {
                l.borrow_mut()[i] = int(i64::from(n));
            }
            return int(i64::from(r));
        }
        _ => {}
    }
    let shown = e.tv_str(&a[0]);
    e.error(format!("E475: Invalid argument: {shown}"));
    int(-1)
}

/// `srand([{expr}])`: the four numbers of a seed.
pub(super) fn f_srand(e: &mut Editor, a: &[Value]) -> Value {
    let mut x = match a.first() {
        None => init_srand(),
        Some(v) => match e.nr_chk(v) {
            Some(n) => n as u32,
            None => return Value::list(Vec::new()),
        },
    };
    Value::list((0..4).map(|_| int(i64::from(splitmix32(&mut x)))).collect())
}

// ---- time ----------------------------------------------------------------------------------------

unsafe extern "C" {
    fn tzset();
}

thread_local! {
    /// The `$TZ` `tzset` last saw (`os_localtime_r`'s `tz_cache`).
    static TZ_CACHE: RefCell<String> = const { RefCell::new(String::new()) };
}

/// `os_localtime_r`: `localtime_r` after a `tzset` when `$TZ` changed, which `localtime_r` does not check.
fn localtime(t: i64) -> Option<libc::tm> {
    let tz = std::env::var("TZ").unwrap_or_default();
    TZ_CACHE.with_borrow_mut(|cache| {
        if *cache != tz {
            // SAFETY: `tzset` reads the environment and sets libc's time zone globals; rim calls the libc time functions
            // from the main thread only.
            unsafe { tzset() };
            *cache = tz;
        }
    });
    let t = t as libc::time_t;
    // SAFETY: `tm` is plain data that `localtime_r` fills in; `t` lives across the call.
    unsafe {
        let mut tm: libc::tm = std::mem::zeroed();
        (!libc::localtime_r(&t, &mut tm).is_null()).then_some(tm)
    }
}

fn now() -> i64 {
    std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .map_or(0, |d| d.as_secs() as i64)
}

/// `localtime()`.
pub(super) fn f_localtime(_: &mut Editor, _: &[Value]) -> Value {
    int(now())
}

/// `strftime({format} [, {time}])`: at most 255 bytes, else empty.
pub(super) fn f_strftime(e: &mut Editor, a: &[Value]) -> Value {
    let fmt = e.tv_str(&a[0]);
    let t = match a.get(1) {
        Some(v) => e.nr(v),
        None => now(),
    };
    let Some(tm) = localtime(t) else {
        return string("(Invalid)");
    };
    // A NUL ends the format, as in C.
    let fmt = CString::new(fmt.split('\0').next().unwrap_or_default()).unwrap_or_default();
    let mut buf = [0u8; 256];
    // SAFETY: `strftime` writes at most `buf.len()` bytes into `buf` and reads the NUL-terminated format and `tm`.
    let n = unsafe { libc::strftime(buf.as_mut_ptr().cast(), buf.len(), fmt.as_ptr(), &tm) };
    string(String::from_utf8_lossy(&buf[..n]).into_owned())
}

/// `strptime({format}, {timestring})`: the time, 0 when the string does not match.
pub(super) fn f_strptime(e: &mut Editor, a: &[Value]) -> Value {
    let fmt = e.tv_str(&a[0]);
    let s = e.tv_str(&a[1]);
    let (Ok(fmt), Ok(s)) = (CString::new(fmt), CString::new(s)) else {
        return int(0);
    };
    // Keep the time zone current, as `strftime()` does.
    let _ = localtime(0);
    // SAFETY: `strptime` reads the two NUL-terminated strings and writes the fields of `tm`, which `mktime` then reads
    // and normalizes; all three live across the calls.
    let t = unsafe {
        let mut tm: libc::tm = std::mem::zeroed();
        tm.tm_isdst = -1;
        if libc::strptime(s.as_ptr(), fmt.as_ptr(), &mut tm).is_null() {
            return int(0);
        }
        libc::mktime(&mut tm)
    };
    int(if t == -1 { 0 } else { t })
}

thread_local! {
    /// What the clock of `reltime()` counts from: `os_hrtime` is a monotonic count of nanoseconds.
    static EPOCH: Instant = Instant::now();
}

/// `profile_start`: nanoseconds of a monotonic clock (one past its start, so never 0).
fn hrtime() -> u64 {
    EPOCH.with(|t| t.elapsed().as_nanos() as u64 + 1)
}

/// `list2proftime`: a List of two Numbers, the high and the low 32 bits.
fn list2proftime(e: &mut Editor, v: &Value) -> Option<u64> {
    let Value::List(l) = v else { return None };
    let items = l.borrow().to_vec();
    if items.len() != 2 {
        return None;
    }
    let n1 = e.nr_chk(&items[0]);
    let n2 = e.nr_chk(&items[1]);
    let (n1, n2) = (n1?, n2?);
    Some((u64::from(n1 as i32 as u32) << 32) | u64::from(n2 as i32 as u32))
}

/// `profile_signed`: past `i64::MAX` the difference after the unsigned wraparound, negative.
fn profile_signed(tm: u64) -> i64 {
    if tm <= i64::MAX as u64 {
        tm as i64
    } else {
        -((u64::MAX - tm) as i64)
    }
}

/// `reltime([{start} [, {end}]])`.
pub(super) fn f_reltime(e: &mut Editor, a: &[Value]) -> Value {
    let res = match a {
        [] => hrtime(),
        [start] => {
            let Some(t) = list2proftime(e, start) else {
                return int(0);
            };
            hrtime().wrapping_sub(t)
        }
        [start, end, ..] => {
            let Some(s) = list2proftime(e, start) else {
                return int(0);
            };
            let Some(t) = list2proftime(e, end) else {
                return int(0);
            };
            t.wrapping_sub(s)
        }
    };
    Value::list(vec![
        int(i64::from((res >> 32) as u32 as i32)),
        int(i64::from(res as u32 as i32)),
    ])
}

/// `reltimefloat({time})`.
pub(super) fn f_reltimefloat(e: &mut Editor, a: &[Value]) -> Value {
    Value::Float(
        list2proftime(e, &a[0]).map_or(0.0, |t| profile_signed(t) as f64 / 1_000_000_000.0),
    )
}

/// `reltimestr({time})`: `profile_msg`, `%10.6lf` seconds.
pub(super) fn f_reltimestr(e: &mut Editor, a: &[Value]) -> Value {
    string(list2proftime(e, &a[0]).map_or(String::new(), |t| {
        format!("{:10.6}", profile_signed(t) as f64 / 1_000_000_000.0)
    }))
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The libc time functions behind `strftime()` and `strptime()` agree with each other in UTC, and a change of `$TZ`
    /// reaches them.
    #[cfg_attr(
        miri,
        ignore = "calls foreign C code: tzset, localtime_r, strftime, strptime and mktime of libc"
    )]
    #[test]
    fn clock_round_trips_through_libc() {
        let mut e = crate::editor::tests::ed("");
        let old = std::env::var("TZ").ok();
        // SAFETY: the test sets the variable before reading it on this thread; other tests do not read `$TZ`.
        unsafe { std::env::set_var("TZ", "UTC") };
        let s = f_strftime(&mut e, &[string("%Y-%m-%d %H:%M:%S"), int(1_000_000_000)]);
        assert_eq!(s.text(), "2001-09-09 01:46:40");
        let t = f_strptime(&mut e, &[string("%Y-%m-%d %H:%M:%S"), s]);
        assert!(matches!(t, Value::Int(1_000_000_000)), "{t:?}");
        assert!(matches!(
            f_strptime(&mut e, &[string("%Y"), string("x")]),
            Value::Int(0)
        ));
        // SAFETY: see above.
        unsafe {
            match old {
                Some(v) => std::env::set_var("TZ", v),
                None => std::env::remove_var("TZ"),
            }
        }
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn simplify_follows_neovim_without_a_file_system() {
        for (from, to) in [
            ("./a//b/./c", "./a/b/c"),
            ("///x/y", "/x/y"),
            ("//x", "//x"),
            ("/..", "/"),
            ("a/./", "a/"),
            (".", "."),
            ("./../x", "../x"),
        ] {
            let mut f = from.as_bytes().to_vec();
            simplify_filename(&mut f);
            assert_eq!(String::from_utf8(f).unwrap(), to, "{from}");
        }
    }
}
