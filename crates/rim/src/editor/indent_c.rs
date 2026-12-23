//! `get_c_indent` and the helpers of `indent_c.c`.
#![allow(
    clippy::collapsible_if,
    clippy::collapsible_match,
    clippy::if_same_then_else,
    clippy::no_effect,
    clippy::while_let_loop
)]

use super::Editor;
use super::findmatch::check_linecomment_str;
use super::indent::CIndent;
use super::script::keycodes;

/// A position of a line: a 0-based line number and a byte column.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(super) struct CPos {
    lnum: usize,
    col: usize,
}

#[derive(Clone, Copy)]
struct CppBaseCache {
    found: bool,
    lpos: CPos,
}

const MAXCOL: i64 = i32::MAX as i64;
const BRACE_IN_COL0: i32 = 1;
const BRACE_AT_START: i32 = 2;
const BRACE_AT_END: i32 = 3;
const LOOKFOR_INITIAL: i32 = 0;
const LOOKFOR_IF: i32 = 1;
const LOOKFOR_DO: i32 = 2;
const LOOKFOR_CASE: i32 = 3;
const LOOKFOR_ANY: i32 = 4;
const LOOKFOR_TERM: i32 = 5;
const LOOKFOR_UNTERM: i32 = 6;
const LOOKFOR_SCOPEDECL: i32 = 7;
const LOOKFOR_NOBREAK: i32 = 8;
const LOOKFOR_CPP_BASECLASS: i32 = 9;
const LOOKFOR_ENUM_OR_INIT: i32 = 10;
const LOOKFOR_JS_KEY: i32 = 11;
const LOOKFOR_COMMA: i32 = 12;
const FIND_NAMESPACE_LIM: usize = 20;

fn at(b: &[u8], i: usize) -> u8 {
    b.get(i).copied().unwrap_or(0)
}

fn skip_white(b: &[u8], mut i: usize) -> usize {
    while matches!(at(b, i), b' ' | b'\t') {
        i += 1;
    }
    i
}

/// `vim_isIDc` for the bytes of the default `'isident'`.
fn is_idc(b: u8) -> bool {
    b.is_ascii_alphanumeric() || b == b'_' || b >= 0xC0
}

fn utf_len(b: &[u8], i: usize) -> usize {
    let c = at(b, i);
    let n = if c < 0x80 {
        1
    } else if c < 0xE0 {
        2
    } else if c < 0xF0 {
        3
    } else {
        4
    };
    n.min(b.len().saturating_sub(i)).max(1)
}

/// `skip_string` of `indent_c.c`: the index after a string, char or raw string at `i`, or `i` when none; past the end it
/// backs up to the last byte, as the C pointer does.
pub(super) fn skip_string(b: &[u8], mut i: usize) -> usize {
    loop {
        if at(b, i) == b'\'' {
            if at(b, i + 1) == 0 {
                break;
            }
            let mut j = i + 2;
            if at(b, i + 1) == b'\\' && at(b, i + 2) != 0 {
                j += 1;
                while at(b, j - 1).is_ascii_digit() {
                    j += 1;
                }
            }
            if at(b, j - 1) != 0 && at(b, j) == b'\'' {
                i = j + 1;
                continue;
            }
        } else if at(b, i) == b'"' {
            i += 1;
            while at(b, i) != 0 {
                if at(b, i) == b'\\' && at(b, i + 1) != 0 {
                    i += 1;
                } else if at(b, i) == b'"' {
                    break;
                }
                i += 1;
            }
            if at(b, i) == b'"' {
                i += 1;
                continue;
            }
        } else if at(b, i) == b'R' && at(b, i + 1) == b'"' {
            let delim_start = i + 2;
            if let Some(rel) = b[delim_start.min(b.len())..]
                .iter()
                .position(|&c| c == b'(')
            {
                let delim_len = rel;
                let delim = &b[delim_start..delim_start + rel];
                let mut j = delim_start + rel + 1;
                while j < b.len() {
                    if b[j] == b')'
                        && b.get(j + 1..j + 1 + delim_len) == Some(delim)
                        && b.get(j + delim_len + 1) == Some(&b'"')
                    {
                        i = j + delim_len + 2;
                        break;
                    }
                    j += 1;
                }
            }
            if at(b, i) == b'"' {
                i += 1;
                continue;
            }
        }
        break;
    }
    if i >= b.len() {
        b.len().saturating_sub(1)
    } else {
        i
    }
}

fn is_pos_in_string(line: &str, col: usize) -> bool {
    let b = line.as_bytes();
    let mut p = 0;
    while p < b.len() && p < col {
        p = skip_string(b, p) + 1;
    }
    p > col
}

/// `cin_skipcomment` without a comment option: skips white space and C comments.
fn skipcomment(b: &[u8], mut i: usize, hash_comment: i64) -> usize {
    while i < b.len() {
        let prev = i;
        i = skip_white(b, i);
        if hash_comment != 0 && i != prev && at(b, i) == b'#' {
            return b.len();
        }
        if at(b, i) != b'/' {
            break;
        }
        i += 1;
        if at(b, i) == b'/' {
            return b.len();
        }
        if at(b, i) != b'*' {
            break;
        }
        i += 1;
        while i < b.len() {
            if b[i] == b'*' && at(b, i + 1) == b'/' {
                i += 2;
                break;
            }
            i += 1;
        }
    }
    i
}

fn nocode(b: &[u8], i: usize, hash: i64) -> bool {
    skipcomment(b, i, hash) >= b.len()
}

fn is_comment(b: &[u8], i: usize) -> bool {
    at(b, i) == b'/' && matches!(at(b, i + 1), b'*' | b'/')
}

fn is_linecomment(b: &[u8], i: usize) -> bool {
    at(b, i) == b'/' && at(b, i + 1) == b'/'
}

fn islabel_skip(b: &[u8], mut i: usize, hash: i64) -> Option<usize> {
    if !is_idc(at(b, i)) {
        return None;
    }
    while i < b.len() && is_idc(b[i]) {
        i += utf_len(b, i);
    }
    i = skipcomment(b, i, hash);
    if at(b, i) == b':' && at(b, i + 1) != b':' {
        Some(i + 1)
    } else {
        None
    }
}

fn isdefault_s(s: &str, hash: i64) -> bool {
    let b = s.as_bytes();
    b.starts_with(b"default") && {
        let j = skipcomment(b, 7, hash);
        at(b, j) == b':' && at(b, j + 1) != b':'
    }
}

fn isscopedecl_s(s: &str, cinsd: &str, hash: i64) -> bool {
    let b = s.as_bytes();
    let i = skipcomment(b, 0, hash);
    for w in cinsd.split(',').filter(|w| !w.is_empty()) {
        let wb = w.as_bytes();
        if b.get(i..).is_some_and(|r| r.starts_with(wb)) {
            let j = skipcomment(b, i + wb.len(), hash);
            if at(b, j) == b':' && at(b, j + 1) != b':' {
                return true;
            }
        }
    }
    false
}

fn starts_with_id(s: &str, word: &str) -> bool {
    let b = s.as_bytes();
    b.starts_with(word.as_bytes()) && !is_idc(at(b, word.len()))
}

fn isif_s(s: &str) -> bool {
    starts_with_id(s, "if")
}

fn iselse_s(s: &str, hash: i64) -> bool {
    let b = s.as_bytes();
    let i = if at(b, 0) == b'}' {
        skipcomment(b, 1, hash)
    } else {
        0
    };
    b.get(i..).is_some_and(|r| r.starts_with(b"else")) && !is_idc(at(b, i + 4))
}

fn isdo_s(s: &str) -> bool {
    starts_with_id(s, "do")
}

fn isbreak_s(s: &str) -> bool {
    starts_with_id(s, "break")
}

fn has_js_key(s: &str, hash: i64) -> bool {
    let b = s.as_bytes();
    let mut i = skip_white(b, 0);
    let quote = if matches!(at(b, i), b'\'' | b'"') {
        let q = at(b, i);
        i += 1;
        q
    } else {
        0
    };
    if !is_idc(at(b, i)) {
        return false;
    }
    while i < b.len() && is_idc(b[i]) {
        i += 1;
    }
    if quote != 0 && at(b, i) == quote {
        i += 1;
    }
    i = skipcomment(b, i, hash);
    at(b, i) == b':' && at(b, i + 1) != b':'
}

fn skip_comment_and_string(b: &[u8], mut i: usize, hash: i64) -> usize {
    loop {
        let r = i;
        i = skipcomment(b, i, hash);
        if i < b.len() {
            i = skip_string(b, i);
        }
        if i == r {
            return i;
        }
    }
}

fn is_compound_init(b: &[u8], mut i: usize, hash: i64) -> bool {
    let mut r: Option<usize> = None;
    while i < b.len() {
        if b[i] == b'=' {
            i = skipcomment(b, i + 1, hash);
            r = Some(i);
        } else if b[i..].starts_with(b"return")
            && !is_idc(at(b, i + 6))
            && (i == 0 || !is_idc(at(b, i - 1)))
        {
            i = skipcomment(b, i + 6, hash);
            r = Some(i);
        } else {
            i = skip_comment_and_string(b, i + 1, hash);
        }
    }
    let Some(mut p) = r else { return false };
    if nocode(b, p, hash) {
        return true;
    }
    if at(b, p) == b'&' {
        p = skipcomment(b, p + 1, hash);
    }
    if at(b, p) == b'(' {
        let mut open_count = 1i32;
        loop {
            p = skip_comment_and_string(b, p + 1, hash);
            if nocode(b, p, hash) {
                return true;
            }
            open_count += i32::from(at(b, p) == b'(') - i32::from(at(b, p) == b')');
            if open_count == 0 {
                break;
            }
        }
        p = skipcomment(b, p + 1, hash);
        if nocode(b, p, hash) {
            return true;
        }
    }
    while at(b, p) == b'{' {
        p = skipcomment(b, p + 1, hash);
    }
    nocode(b, p, hash)
}

fn isinit_s(s: &str, hash: i64) -> bool {
    let b = s.as_bytes();
    let mut i = skipcomment(b, 0, hash);
    if b.get(i..).is_some_and(|r| r.starts_with(b"typedef")) {
        i = skipcomment(b, i + 7, hash);
    }
    loop {
        let mut matched = false;
        for w in ["static", "public", "protected", "private"] {
            if b.get(i..).is_some_and(|r| r.starts_with(w.as_bytes()))
                && !is_idc(at(b, i + w.len()))
            {
                i = skipcomment(b, i + w.len(), hash);
                matched = true;
                break;
            }
        }
        if !matched {
            break;
        }
    }
    if b.get(i..).is_some_and(|r| r.starts_with(b"enum")) && !is_idc(at(b, i + 4)) {
        return true;
    }
    is_compound_init(b, i, hash)
}

fn is_case_s(s: &str, strict: bool, hash: i64) -> bool {
    let b = s.as_bytes();
    let mut i = skipcomment(b, 0, hash);
    if b.get(i..).is_some_and(|r| r.starts_with(b"case")) && !is_idc(at(b, i + 4)) {
        i += 4;
        while i < b.len() {
            i = skipcomment(b, i, hash);
            if i >= b.len() {
                break;
            }
            if b[i] == b':' {
                if at(b, i + 1) == b':' {
                    i += 1;
                } else {
                    return true;
                }
            }
            if b[i] == b'\'' && at(b, i + 1) != 0 && at(b, i + 2) == b'\'' {
                i += 2;
            } else if b[i] == b'/' && matches!(at(b, i + 1), b'*' | b'/') {
                return false;
            } else if b[i] == b'"' {
                return !strict;
            }
            i += 1;
        }
        return false;
    }
    if b.get(i..).is_some_and(|r| r.starts_with(b"default")) {
        let j = skipcomment(b, i + 7, hash);
        return at(b, j) == b':' && at(b, j + 1) != b':';
    }
    false
}

fn after_label(s: &str, hash: i64) -> Option<usize> {
    let b = s.as_bytes();
    let mut i = 0usize;
    while i < b.len() {
        if b[i] == b':' {
            if at(b, i + 1) == b':' {
                i += 1;
            } else if !is_case_s(&s[i + 1..], false, hash) {
                break;
            }
        } else if b[i] == b'\'' && at(b, i + 1) != 0 && at(b, i + 2) == b'\'' {
            i += 2;
        }
        i += 1;
    }
    if i >= b.len() {
        return None;
    }
    let i = skipcomment(b, i + 1, hash);
    if i >= b.len() { None } else { Some(i) }
}

fn ends_in(s: &str, find: &str, hash: i64) -> bool {
    let b = s.as_bytes();
    let mut i = 0usize;
    while i < b.len() {
        i = skipcomment(b, i, hash);
        if i >= b.len() {
            break;
        }
        if b[i..].starts_with(find.as_bytes()) {
            let r = skip_white(b, i + find.len());
            if nocode(b, r, hash) {
                return true;
            }
        }
        i += 1;
    }
    false
}

fn is_terminated(s: &str, hash: i64, incl_open: bool, incl_comma: bool) -> u8 {
    let b = s.as_bytes();
    let mut i = skipcomment(b, 0, hash);
    let mut found_start = 0u8;
    let mut n_open = 0i64;
    let mut is_else = false;
    if at(b, i) == b'{' || (at(b, i) == b'}' && !iselse_s(&s[i..], hash)) {
        found_start = at(b, i);
    }
    if found_start == 0 {
        is_else = iselse_s(&s[i..], hash);
    }
    while i < b.len() {
        i = skipcomment(b, i, hash);
        i = skip_string(b, i);
        let c = at(b, i);
        if c == b'}' && n_open > 0 {
            n_open -= 1;
        }
        if (!is_else || n_open == 0)
            && (c == b';' || c == b'}' || (incl_comma && c == b','))
            && nocode(b, i + 1, hash)
        {
            return c;
        } else if c == b'{' {
            if incl_open && nocode(b, i + 1, hash) {
                return c;
            } else {
                n_open += 1;
            }
        }
        if i >= b.len() {
            break;
        }
        i += 1;
    }
    found_start
}

impl Editor {
    pub(super) fn cline(&self, l: usize) -> String {
        self.buf.doc.text().line(l).to_string()
    }

    fn vcol_at(&self, line: &str, col: usize) -> i64 {
        let c = col.min(line.len());
        let c = if line.is_char_boundary(c) { c } else { 0 };
        self.str_cells(&line[..c], 0) as i64
    }

    fn indent_at(&self, l: usize) -> i64 {
        self.get_indent_lnum(l) as i64
    }

    /// `findmatchlimit(NULL, initc, flags, maxtravel)`; `skipcomm` is `FM_SKIPCOMM` (9.2.0447: cindent ignores comments).
    #[allow(clippy::too_many_arguments)]
    fn mlim(
        &self,
        lnum: usize,
        col: usize,
        initc: char,
        dir: i32,
        maxtravel: i64,
        blockstop: bool,
        skipcomm: bool,
    ) -> Option<CPos> {
        if lnum >= self.line_count() {
            return None;
        }
        let line = self.cline(lnum);
        let col = col.min(line.len());
        let cpo = &self.buf.opts.cpoptions;
        let (l, c, _) = self.findmatchlimit_mt(
            lnum,
            col,
            initc,
            dir,
            maxtravel,
            blockstop,
            skipcomm,
            (cpo.contains('%'), cpo.contains('M')),
            &self.buf.opts.matchpairs,
        )?;
        Some(CPos { lnum: l, col: c })
    }

    fn ci_find_start_comment(&self, pos: CPos, maxcomment: i64) -> Option<CPos> {
        let mut cur_max = maxcomment;
        loop {
            let p = self.mlim(pos.lnum, pos.col, '*', -1, cur_max, false, false)?;
            if !is_pos_in_string(&self.cline(p.lnum), p.col) {
                return Some(p);
            }
            cur_max = pos.lnum as i64 - p.lnum as i64 - 1;
            if cur_max <= 0 {
                return None;
            }
        }
    }

    fn ci_find_start_rawstring(&self, pos: CPos, maxcomment: i64) -> Option<CPos> {
        let mut cur_max = maxcomment;
        loop {
            let p = self.mlim(pos.lnum, pos.col, 'R', -1, cur_max, false, false)?;
            if !is_pos_in_string(&self.cline(p.lnum), p.col) {
                return Some(p);
            }
            cur_max = pos.lnum as i64 - p.lnum as i64 - 1;
            if cur_max <= 0 {
                return None;
            }
        }
    }

    fn ci_ind_find_start_cors(
        &self,
        pos: CPos,
        cino: &CIndent,
        raw_start: Option<&mut Option<usize>>,
    ) -> Option<CPos> {
        let comment = self.ci_find_start_comment(pos, cino.maxcomment);
        let rs = self.ci_find_start_rawstring(pos, cino.maxcomment);
        let raw_first = rs.is_some()
            && comment.as_ref().is_none_or(|c| {
                let r = rs.expect("raw");
                r.lnum < c.lnum || (r.lnum == c.lnum && r.col < c.col)
            });
        if comment.is_none() || raw_first {
            if let (Some(slot), Some(r)) = (raw_start, rs) {
                *slot = Some(r.lnum);
            }
            return rs;
        }
        comment
    }

    fn ci_skip2pos(&self, pos: CPos, hash: i64) -> i64 {
        let line = self.cline(pos.lnum);
        let b = line.as_bytes();
        let mut p = 0usize;
        while p < b.len() && p < pos.col {
            if is_comment(b, p) {
                p = skipcomment(b, p, hash);
            } else {
                let np = skip_string(b, p);
                if np == p {
                    p += 1;
                } else {
                    p = np;
                }
            }
        }
        p as i64
    }

    fn ci_find_last_paren(
        &self,
        cur: &mut CPos,
        line: &str,
        start: u8,
        end: u8,
        hash: i64,
    ) -> bool {
        let b = line.as_bytes();
        cur.col = 0;
        let mut retval = false;
        let mut open_count = 0i64;
        let mut i = 0usize;
        while i < b.len() {
            i = skipcomment(b, i, hash);
            i = skip_string(b, i);
            if at(b, i) == start {
                open_count += 1;
            } else if at(b, i) == end {
                if open_count > 0 {
                    open_count -= 1;
                } else {
                    cur.col = i;
                    retval = true;
                }
            }
            i += 1;
        }
        retval
    }

    fn ci_find_match_char(
        &self,
        cur: &mut CPos,
        c: u8,
        ind_maxparen: i64,
        cino: &CIndent,
    ) -> Option<CPos> {
        let save = *cur;
        let mut maxp = ind_maxparen;
        let mut result = None;
        loop {
            let Some(trypos) = self.mlim(cur.lnum, cur.col, c as char, 0, maxp, false, true) else {
                break;
            };
            if self.ci_skip2pos(trypos, cino.hash_comment) > trypos.col as i64 {
                let wk = ind_maxparen - (save.lnum as i64 - trypos.lnum as i64);
                if wk > 0 {
                    cur.lnum = trypos.lnum;
                    cur.col = 0;
                    maxp = wk;
                    continue;
                }
                result = None;
                break;
            }
            let mut trypos_wk = self.ci_ind_find_start_cors(trypos, cino, None);
            if let Some(wk) = trypos_wk.take() {
                let w = ind_maxparen - (save.lnum as i64 - wk.lnum as i64);
                if w > 0 {
                    *cur = wk;
                    maxp = w;
                    continue;
                }
                result = None;
                break;
            }
            cur.lnum = trypos.lnum;
            cur.col = trypos.col;
            result = Some(trypos);
            break;
        }
        *cur = save;
        result
    }

    fn ci_find_match_paren(
        &self,
        cur: &mut CPos,
        ind_maxparen: i64,
        cino: &CIndent,
    ) -> Option<CPos> {
        self.ci_find_match_char(cur, b'(', ind_maxparen, cino)
    }

    fn ci_find_start_brace(&self, cur: &mut CPos, cino: &CIndent) -> Option<CPos> {
        let save = *cur;
        let mut result = None;
        loop {
            let Some(tp) = self.mlim(cur.lnum, cur.col, '{', 0, 0, true, true) else {
                break;
            };
            *cur = tp;
            if self.ci_skip2pos(tp, cino.hash_comment) == tp.col as i64 {
                if let Some(pos) = self.ci_ind_find_start_cors(*cur, cino, None) {
                    *cur = pos;
                    continue;
                }
                result = Some(tp);
                break;
            }
        }
        *cur = save;
        result
    }

    fn ci_find_match_paren_after_brace(
        &self,
        cur: &mut CPos,
        ind_maxparen: i64,
        cino: &CIndent,
    ) -> Option<CPos> {
        let trypos = self.ci_find_match_paren(cur, ind_maxparen, cino)?;
        if let Some(brace) = self.ci_find_start_brace(cur, cino) {
            let closer = if trypos.lnum != brace.lnum {
                trypos.lnum < brace.lnum
            } else {
                trypos.col < brace.col
            };
            if closer {
                return None;
            }
        }
        Some(trypos)
    }

    fn ci_corr_ind_maxparen(&self, cur: CPos, startpos: CPos, maxparen: i64) -> i64 {
        let n = startpos.lnum as i64 - cur.lnum as i64;
        if n > 0 && n < maxparen / 2 {
            maxparen - n
        } else {
            maxparen
        }
    }

    fn ci_islabel(&self, cur: &mut CPos, cino: &CIndent) -> bool {
        let line = self.cline(cur.lnum);
        self.ci_islabel_s(cur, cino, &line)
    }

    fn ci_islabel_s(&self, cur: &mut CPos, cino: &CIndent, line: &str) -> bool {
        let b = line.as_bytes();
        let s = skipcomment(b, 0, cino.hash_comment);
        if isdefault_s(&line[s..], cino.hash_comment)
            || isscopedecl_s(&line[s..], &self.buf.opts.cinscopedecls, cino.hash_comment)
        {
            return false;
        }
        if islabel_skip(b, s, cino.hash_comment).is_none() {
            return false;
        }
        if self.ci_ind_find_start_cors(*cur, cino, None).is_some() {
            return false;
        }
        let save = *cur;
        while cur.lnum > 0 {
            cur.lnum -= 1;
            cur.col = 0;
            if let Some(pos) = self.ci_ind_find_start_cors(*cur, cino, None) {
                *cur = pos;
            }
            let l = self.cline(cur.lnum);
            let lb = l.as_bytes();
            if skip_white(lb, 0) < lb.len() && lb[skip_white(lb, 0)] == b'#' {
                continue;
            }
            let s = skipcomment(lb, 0, cino.hash_comment);
            if s >= lb.len() {
                continue;
            }
            *cur = save;
            let ls = &l[s..];
            if is_terminated(ls, cino.hash_comment, true, false) != 0
                || isscopedecl_s(ls, &self.buf.opts.cinscopedecls, cino.hash_comment)
                || is_case_s(ls, true, cino.hash_comment)
                || islabel_skip(lb, s, cino.hash_comment)
                    .is_some_and(|e| nocode(lb, e, cino.hash_comment))
            {
                return true;
            }
            return false;
        }
        *cur = save;
        true
    }

    fn ci_get_indent_nolabel(&self, lnum: usize, cino: &CIndent) -> i64 {
        let line = self.cline(lnum);
        let Some(p) = after_label(&line, cino.hash_comment) else {
            return 0;
        };
        self.vcol_at(&line, p)
    }

    fn ci_skip_label(&self, cur: &mut CPos, lnum: usize, cino: &CIndent) -> (i64, String, usize) {
        let save = *cur;
        cur.lnum = lnum;
        cur.col = 0;
        let line = self.cline(lnum);
        let b = line.as_bytes();
        let (amount, line2, off) = if is_case_s(&line, false, cino.hash_comment)
            || isscopedecl_s(&line, &self.buf.opts.cinscopedecls, cino.hash_comment)
            || self.ci_islabel(cur, cino)
        {
            let amount = self.ci_get_indent_nolabel(lnum, cino);
            let l2 = self.cline(lnum);
            let off = after_label(&l2, cino.hash_comment).unwrap_or(0);
            (amount, l2, off)
        } else {
            (self.indent_at(lnum), line.clone(), 0)
        };
        *cur = save;
        let _ = b;
        (amount, line2, off)
    }

    fn ci_first_id_amount(&self, cur: CPos, cino: &CIndent) -> i64 {
        let line = self.cline(cur.lnum);
        let b = line.as_bytes();
        let mut p = skip_white(b, 0);
        let word_len = |b: &[u8], p: usize| -> usize {
            let mut i = p;
            while i < b.len() && !matches!(b[i], b' ' | b'\t') {
                i += 1;
            }
            i - p
        };
        let mut len = word_len(b, p);
        if len == 6 && b.get(p..p + 6) == Some(b"static") {
            p = skip_white(b, p + 6);
            len = word_len(b, p);
        }
        if len == 6 && b.get(p..p + 6) == Some(b"struct") {
            p = skip_white(b, p + 6);
        } else if len == 4 && b.get(p..p + 4) == Some(b"enum") {
            p = skip_white(b, p + 4);
        } else if (len == 8 && b.get(p..p + 8) == Some(b"unsigned"))
            || (len == 6 && b.get(p..p + 6) == Some(b"signed"))
        {
            let s = skip_white(b, p + len);
            let is_w = |w: &[u8]| {
                b.get(s..s + w.len()) == Some(w) && matches!(at(b, s + w.len()), b' ' | b'\t')
            };
            if is_w(b"int") || is_w(b"long") || is_w(b"short") || is_w(b"char") {
                p = s;
            }
        }
        let mut len = 0usize;
        while is_idc(at(b, p + len)) {
            len += utf_len(b, p + len);
        }
        if len == 0 || !matches!(at(b, p + len), b' ' | b'\t') || nocode(b, p, cino.hash_comment) {
            return 0;
        }
        p = skip_white(b, p + len);
        self.vcol_at(&line, p)
    }

    fn ci_get_equal_amount(&self, lnum: usize, cino: &CIndent) -> i64 {
        if lnum > 0 {
            let prev = self.cline(lnum - 1);
            if !prev.is_empty() && prev.as_bytes().last() == Some(&b'\\') {
                return -1;
            }
        }
        let line = self.cline(lnum);
        let b = line.as_bytes();
        let mut s = 0usize;
        while s < b.len() && !b"=;{}\"'".contains(&b[s]) {
            if is_comment(b, s) {
                s = skipcomment(b, s, cino.hash_comment);
            } else {
                s += 1;
            }
        }
        if at(b, s) != b'=' {
            return 0;
        }
        let mut s = skip_white(b, s + 1);
        if nocode(b, s, cino.hash_comment) {
            return 0;
        }
        if at(b, s) == b'"' {
            s += 1;
        }
        self.vcol_at(&line, s)
    }

    fn ci_ispreproc(&self, s: &str) -> bool {
        let b = s.as_bytes();
        at(b, skip_white(b, 0)) == b'#'
    }

    fn ci_ispreproc_cont(
        &self,
        cur: &mut CPos,
        pp: &mut String,
        amount: &mut i64,
        _cino: &CIndent,
    ) -> bool {
        let mut lnum = cur.lnum;
        let mut line = pp.clone();
        let mut retval = false;
        let mut candidate_amount = *amount;
        if !line.is_empty() && line.as_bytes().last() == Some(&b'\\') {
            candidate_amount = self.indent_at(lnum);
        }
        loop {
            if self.ci_ispreproc(&line) {
                retval = true;
                cur.lnum = lnum;
                break;
            }
            if lnum == 0 {
                break;
            }
            lnum -= 1;
            line = self.cline(lnum);
            if line.is_empty() || line.as_bytes().last() != Some(&b'\\') {
                break;
            }
        }
        if lnum != cur.lnum {
            *pp = self.cline(cur.lnum);
        }
        if retval {
            *amount = candidate_amount;
        }
        retval
    }

    fn ci_isfuncdecl(
        &self,
        cur: &mut CPos,
        sp: Option<&str>,
        first_lnum: usize,
        min_lnum: usize,
        cino: &CIndent,
    ) -> bool {
        let mut lnum = first_lnum;
        let save_lnum = cur.lnum;
        let mut retval = false;
        let mut just_started = true;
        let mut line = sp.map_or_else(|| self.cline(lnum), str::to_string);
        let mut i = 0usize;
        cur.lnum = lnum;
        if self.ci_find_last_paren(cur, &line, b'(', b')', cino.hash_comment) {
            if let Some(tp) = self.ci_find_match_paren(cur, cino.maxparen, cino) {
                lnum = tp.lnum;
                if lnum < min_lnum {
                    cur.lnum = save_lnum;
                    return false;
                }
                line = self.cline(lnum);
                i = 0;
            }
        }
        cur.lnum = save_lnum;
        if self.ci_ispreproc(&line[i..]) {
            return false;
        }
        {
            let b = line.as_bytes();
            while i < b.len() && !matches!(b[i], b'(' | b';' | b'\'' | b'"') {
                if is_comment(b, i) {
                    i = skipcomment(b, i, cino.hash_comment);
                } else if b[i] == b':' {
                    if at(b, i + 1) == b':' {
                        i += 2;
                    } else {
                        return false;
                    }
                } else {
                    i += 1;
                }
            }
            if at(b, i) != b'(' {
                return false;
            }
        }
        loop {
            let b = line.as_bytes();
            if i >= b.len() {
                break;
            }
            match b[i] {
                b';' | b'\'' | b'"' => break,
                b')' if nocode(b, i + 1, cino.hash_comment) => {
                    if first_lnum == 0 {
                        retval = true;
                    } else {
                        lnum = first_lnum - 1;
                        let prev = self.cline(lnum);
                        if prev.is_empty() || prev.as_bytes().last() != Some(&b'\\') {
                            retval = true;
                        }
                    }
                    break;
                }
                _ => {}
            }
            if (b[i] == b',' && nocode(b, i + 1, cino.hash_comment))
                || at(b, i + 1) == 0
                || nocode(b, i, cino.hash_comment)
            {
                let comma = b[i] == b',';
                loop {
                    if lnum + 1 >= self.line_count() {
                        break;
                    }
                    lnum += 1;
                    let l = self.cline(lnum);
                    if !self.ci_ispreproc(&l) {
                        line = l;
                        break;
                    }
                    line = l;
                }
                if lnum + 1 >= self.line_count() {
                    break;
                }
                let lb = line.as_bytes();
                i = skip_white(lb, 0);
                if !just_started && !comma && !matches!(at(lb, i), b',' | b')') {
                    break;
                }
                just_started = false;
            } else if is_comment(b, i) {
                i = skipcomment(b, i, cino.hash_comment);
            } else {
                i += 1;
                just_started = false;
            }
        }
        retval
    }

    fn ci_iswhileofdo(&self, cur: &mut CPos, p: &str, lnum: usize, cino: &CIndent) -> bool {
        let b = p.as_bytes();
        let mut i = skipcomment(b, 0, cino.hash_comment);
        if at(b, i) == b'}' {
            i = skipcomment(b, i + 1, cino.hash_comment);
        }
        let s = &p[i..];
        if starts_with_id(s, "while") {
            let save = *cur;
            cur.lnum = lnum;
            cur.col = 0;
            let line = self.cline(lnum);
            let lb = line.as_bytes();
            let mut col = 0usize;
            while col < lb.len() && lb[col] != b'w' {
                col += 1;
            }
            cur.col = col;
            let retval = if let Some(tp) = self.findmatchlimit_mt(
                cur.lnum,
                cur.col,
                '\0',
                0,
                cino.maxparen,
                false,
                true,
                {
                    let cpo = &self.buf.opts.cpoptions;
                    (cpo.contains('%'), cpo.contains('M'))
                },
                &self.buf.opts.matchpairs,
            ) {
                let l = self.cline(tp.0);
                let lb = l.as_bytes();
                at(lb, skipcomment(lb, tp.1 + 1, cino.hash_comment)) == b';'
            } else {
                false
            };
            *cur = save;
            return retval;
        }
        false
    }

    fn ci_is_if_for_while_before_offset(line: &str, poffset: &mut usize) -> bool {
        let b = line.as_bytes();
        let old = *poffset;
        if old < 2 {
            return false;
        }
        let mut offset = (old - 1) as i64;
        while offset > 2 && matches!(at(b, offset as usize), b' ' | b'\t') {
            offset -= 1;
        }
        offset -= 1;
        let mut found = false;
        if b.get(offset as usize..)
            .is_some_and(|r| r.starts_with(b"if"))
        {
            found = true;
        } else if offset >= 1 {
            offset -= 1;
            if b.get(offset as usize..)
                .is_some_and(|r| r.starts_with(b"for"))
            {
                found = true;
            } else if offset >= 2 {
                offset -= 2;
                if b.get(offset as usize..)
                    .is_some_and(|r| r.starts_with(b"while"))
                {
                    found = true;
                }
            }
        }
        if found && (offset == 0 || !is_idc(at(b, offset as usize - 1))) {
            *poffset = offset as usize;
            return true;
        }
        false
    }

    fn ci_iswhileofdo_end(&self, cur: &mut CPos, terminated: u8, cino: &CIndent) -> bool {
        if terminated != b';' {
            return false;
        }
        let mut line = self.cline(cur.lnum);
        let mut p = 0usize;
        while p < line.len() {
            let b = line.as_bytes();
            p = skipcomment(b, p, cino.hash_comment);
            if p >= line.len() {
                break;
            }
            if b[p] == b')' {
                let s = skip_white(b, p + 1);
                if at(b, s) == b';' && nocode(b, s + 1, cino.hash_comment) {
                    let i = p;
                    cur.col = i;
                    if let Some(tp) = self.ci_find_match_paren(cur, cino.maxparen, cino) {
                        let l = self.cline(tp.lnum);
                        let lb = l.as_bytes();
                        let mut si = skipcomment(lb, 0, cino.hash_comment);
                        if at(lb, si) == b'}' {
                            si = skipcomment(lb, si + 1, cino.hash_comment);
                        }
                        if starts_with_id(&l[si..], "while") {
                            cur.lnum = tp.lnum;
                            return true;
                        }
                    }
                    line = self.cline(cur.lnum);
                    p = i;
                }
            }
            if p < line.len() {
                p += 1;
            }
        }
        false
    }

    fn ci_has_js_key(&self, s: &str, cino: &CIndent) -> bool {
        has_js_key(s, cino.hash_comment)
    }

    fn ci_is_cinword(&self, s: &str, _cino: &CIndent) -> bool {
        let b = s.as_bytes();
        let si = skip_white(b, 0);
        for w in self.buf.opts.cinwords.split(',').filter(|w| !w.is_empty()) {
            let wb = w.as_bytes();
            if b.get(si..).is_some_and(|r| r.starts_with(wb))
                && (!self.ci_isword_byte(at(b, si + wb.len()))
                    || !self.ci_isword_byte(at(b, si + wb.len() - 1)))
            {
                return true;
            }
        }
        false
    }

    fn ci_isword_byte(&self, b: u8) -> bool {
        self.buf.opts.kw.has(b as u32)
    }

    fn ci_is_cpp_extern_c(&self, s: &str, hash: i64) -> bool {
        let b = s.as_bytes();
        let i = skipcomment(b, 0, hash);
        if b.get(i..).is_some_and(|r| r.starts_with(b"extern"))
            && (at(b, i + 6) == 0 || !self.ci_isword_byte(at(b, i + 6)))
        {
            let mut p = skipcomment(b, skip_white(b, i + 6), hash);
            let mut has_string_literal = false;
            while p < b.len() {
                if matches!(b[p], b' ' | b'\t') {
                    p = skipcomment(b, skip_white(b, p), hash);
                } else if b[p] == b'{' {
                    break;
                } else if b.get(p..p + 3) == Some(b"\"C\"") {
                    if has_string_literal {
                        return false;
                    }
                    has_string_literal = true;
                    p += 3;
                } else if b.get(p..p + 5) == Some(b"\"C++\"") {
                    if has_string_literal {
                        return false;
                    }
                    has_string_literal = true;
                    p += 5;
                } else {
                    return false;
                }
            }
            return has_string_literal;
        }
        false
    }

    fn ci_is_cpp_namespace(&self, s: &str, hash: i64) -> bool {
        let b = s.as_bytes();
        let mut i = skipcomment(b, 0, hash);
        while (b.get(i..).is_some_and(|r| r.starts_with(b"inline"))
            || b.get(i..).is_some_and(|r| r.starts_with(b"export")))
            && (at(b, i + 6) == 0 || !self.ci_isword_byte(at(b, i + 6)))
        {
            i = skipcomment(b, skip_white(b, i + 6), hash);
        }
        if b.get(i..).is_some_and(|r| r.starts_with(b"namespace"))
            && (at(b, i + 9) == 0 || !self.ci_isword_byte(at(b, i + 9)))
        {
            let mut p = skipcomment(b, skip_white(b, i + 9), hash);
            let mut has_name = false;
            let mut has_name_start = false;
            while p < b.len() {
                if matches!(b[p], b' ' | b'\t') {
                    has_name = true;
                    p = skipcomment(b, skip_white(b, p), hash);
                } else if b[p] == b'{' {
                    break;
                } else if self.ci_isword_byte(b[p]) {
                    has_name_start = true;
                    if has_name {
                        return false;
                    }
                    p += 1;
                } else if b.get(p..p + 3).is_some_and(|r| r.starts_with(b"::"))
                    && self.ci_isword_byte(at(b, p + 2))
                {
                    if !has_name_start || has_name {
                        return false;
                    }
                    p += 3;
                } else {
                    return false;
                }
            }
            return true;
        }
        false
    }

    fn ci_is_cpp_baseclass(&self, cur: CPos, cached: &mut CppBaseCache, cino: &CIndent) -> bool {
        let lnum_cur = cur.lnum;
        if cached.lpos.lnum <= lnum_cur {
            return cached.found;
        }
        cached.lpos.col = 0;
        let line = self.cline(lnum_cur);
        let b = line.as_bytes();
        let mut s = skip_white(b, 0);
        if at(b, s) == b'#' {
            return false;
        }
        s = skipcomment(b, s, cino.hash_comment);
        if s >= b.len() {
            return false;
        }
        let mut cpp_base_class = false;
        let mut lookfor_ctor_init = false;
        let mut class_or_struct = false;
        let mut lnum = lnum_cur;
        while lnum > 0 {
            let l = self.cline(lnum - 1);
            let lb = l.as_bytes();
            s = skip_white(lb, 0);
            if at(lb, s) == b'#' || s >= lb.len() {
                break;
            }
            loop {
                s = skipcomment(lb, s, cino.hash_comment);
                if at(lb, s) == b'{'
                    || at(lb, s) == b'}'
                    || (at(lb, s) == b';' && nocode(lb, s + 1, cino.hash_comment))
                {
                    break;
                }
                if s < lb.len() {
                    s += 1;
                } else {
                    break;
                }
            }
            if s < lb.len() {
                break;
            }
            lnum -= 1;
        }
        cached.lpos.lnum = lnum;
        let mut line = self.cline(lnum);
        let mut s = 0usize;
        loop {
            if s >= line.len() {
                if lnum == lnum_cur {
                    break;
                }
                lnum += 1;
                line = self.cline(lnum);
                s = 0;
            }
            if s == 0 {
                if is_case_s(&line, false, cino.hash_comment) {
                    break;
                }
                s = skipcomment(line.as_bytes(), 0, cino.hash_comment);
                if s >= line.len() {
                    continue;
                }
            }
            let b = line.as_bytes();
            if b[s] == b'"' || (b[s] == b'R' && at(b, s + 1) == b'"') {
                s = skip_string(b, s) + 1;
            } else if b[s] == b':' {
                if at(b, s + 1) == b':' {
                    lookfor_ctor_init = false;
                    s = skipcomment(b, s + 2, cino.hash_comment);
                } else if lookfor_ctor_init || class_or_struct {
                    cpp_base_class = true;
                    lookfor_ctor_init = false;
                    class_or_struct = false;
                    cached.lpos.col = 0;
                    s = skipcomment(b, s + 1, cino.hash_comment);
                } else {
                    s = skipcomment(b, s + 1, cino.hash_comment);
                }
            } else if (b.get(s..).is_some_and(|r| r.starts_with(b"class"))
                && !self.ci_isword_byte(at(b, s + 5)))
                || (b.get(s..).is_some_and(|r| r.starts_with(b"struct"))
                    && !self.ci_isword_byte(at(b, s + 6)))
            {
                class_or_struct = true;
                lookfor_ctor_init = false;
                s = skipcomment(b, s + if b[s] == b'c' { 5 } else { 6 }, cino.hash_comment);
            } else {
                if matches!(b[s], b'{' | b'}' | b';') {
                    cpp_base_class = false;
                    lookfor_ctor_init = false;
                    class_or_struct = false;
                } else if b[s] == b')' {
                    class_or_struct = false;
                    lookfor_ctor_init = true;
                } else if b[s] == b'?' {
                    return false;
                } else if !is_idc(b[s]) {
                    class_or_struct = false;
                    lookfor_ctor_init = false;
                } else if cached.lpos.col == 0 {
                    lookfor_ctor_init = false;
                    if cpp_base_class {
                        cached.lpos.col = s;
                    }
                }
                if lnum == lnum_cur && b[s] == b',' && nocode(b, s + 1, cino.hash_comment) {
                    cached.lpos.col = 0;
                }
                s = skipcomment(b, s + 1, cino.hash_comment);
            }
        }
        cached.found = cpp_base_class;
        if cpp_base_class {
            cached.lpos.lnum = lnum;
        }
        cpp_base_class
    }

    fn ci_get_baseclass_amount(&self, cur: &mut CPos, col: usize, cino: &CIndent) -> i64 {
        let mut amount;
        if col == 0 {
            amount = self.indent_at(cur.lnum);
            let line = self.cline(cur.lnum);
            if self.ci_find_last_paren(cur, &line, b'(', b')', cino.hash_comment) {
                if let Some(tp) = self.ci_find_match_paren(cur, cino.maxparen, cino) {
                    amount = self.indent_at(tp.lnum);
                }
            }
            let line = self.cline(cur.lnum);
            if !ends_in(&line, ",", cino.hash_comment) {
                amount += cino.cpp_baseclass;
            }
        } else {
            cur.col = col;
            let line = self.cline(cur.lnum);
            amount = self.vcol_at(&line, col);
        }
        if amount < cino.cpp_baseclass {
            amount = cino.cpp_baseclass;
        }
        amount
    }

    fn ci_find_line_comment(&self, cur: CPos, _cino: &CIndent) -> Option<CPos> {
        let mut pos = cur;
        while pos.lnum > 0 {
            pos.lnum -= 1;
            let line = self.cline(pos.lnum);
            let b = line.as_bytes();
            let p = skip_white(b, 0);
            if is_linecomment(b, p) {
                pos.col = p;
                return Some(pos);
            }
            if p < b.len() {
                break;
            }
        }
        None
    }

    /// `vim_iswordp` at byte `p` of `b` (`'iskeyword'`).
    fn ci_iswordp(&self, b: &[u8], p: usize) -> bool {
        if p >= b.len() {
            return false;
        }
        let c0 = b[p];
        if c0 < 0x80 {
            return self.buf.opts.kw.has(u32::from(c0));
        }
        let rest = String::from_utf8_lossy(&b[p..]);
        let c = rest.chars().next().unwrap_or('\0');
        super::wordclass::iswordc(c, &self.buf.opts.kw)
    }

    fn ci_mb_prevptr(&self, b: &[u8], s: usize) -> usize {
        if s == 0 {
            return 0;
        }
        let mut p = s - 1;
        while p > 0 && (b[p] & 0xC0) == 0x80 {
            p -= 1;
        }
        p
    }

    /// `in_cinkeys` of `indent_c.c`: whether `keytyped` is in `'cinkeys'` (`'indentkeys'` when `'indentexpr'` is set),
    /// for the condition `when` (`'*'`, `'!'` or `' '`).
    pub(super) fn in_cinkeys(
        &self,
        keytyped: i32,
        when: u8,
        line_is_empty: bool,
        cino: &CIndent,
    ) -> bool {
        const KEY_OPEN_FORW: i32 = 0x101;
        const KEY_OPEN_BACK: i32 = 0x102;
        const KEY_COMPLETE: i32 = 0x103;
        if keytyped == 0 {
            return false;
        }
        let look = if !self.buf.opts.indentexpr.is_empty() {
            self.buf.opts.indentkeys.clone()
        } else {
            self.buf.opts.cinkeys.clone()
        };
        let b = look.as_bytes();
        let mut i = 0usize;
        while i < b.len() {
            let mut try_match = match when {
                b'*' => b[i] == b'*',
                b'!' => b[i] == b'!',
                _ => b[i] != b'*',
            };
            if matches!(b[i], b'*' | b'!') {
                i += 1;
            }
            let mut try_match_word = false;
            if at(b, i) == b'0' {
                try_match_word = try_match;
                if !line_is_empty {
                    try_match = false;
                }
                i += 1;
            }
            let col = self.line_byte(self.win.line, self.win.col);
            if at(b, i) == b'^' && (b'?'..=b'_').contains(&at(b, i + 1)) {
                if try_match && keytyped == i32::from(at(b, i + 1)) & 0x1f {
                    return true;
                }
                i += 2;
            } else if at(b, i) == b'o' {
                if try_match && keytyped == KEY_OPEN_FORW {
                    return true;
                }
                i += 1;
            } else if at(b, i) == b'O' {
                if try_match && keytyped == KEY_OPEN_BACK {
                    return true;
                }
                i += 1;
            } else if at(b, i) == b'e' {
                if try_match && keytyped == i32::from(b'e') && col >= 4 {
                    let line = self.cline(self.win.line);
                    let lb = line.as_bytes();
                    if skip_white(lb, 0) == col - 4 && lb.get(col - 4..col) == Some(b"else") {
                        return true;
                    }
                }
                i += 1;
            } else if at(b, i) == b':' {
                if try_match && keytyped == i32::from(b':') {
                    let line = self.cline(self.win.line);
                    let mut cp = CPos {
                        lnum: self.win.line,
                        col: 0,
                    };
                    if is_case_s(&line, false, cino.hash_comment)
                        || isscopedecl_s(&line, &self.buf.opts.cinscopedecls, cino.hash_comment)
                        || self.ci_islabel(&mut cp, cino)
                    {
                        return true;
                    }
                    let line = self.cline(self.win.line);
                    let lb = line.as_bytes();
                    if col > 2 && at(lb, col - 1) == b':' && at(lb, col - 2) == b':' {
                        let mut modline = lb.to_vec();
                        modline[col - 1] = b' ';
                        let s2 = String::from_utf8_lossy(&modline).to_string();
                        let mut cp = CPos {
                            lnum: self.win.line,
                            col: 0,
                        };
                        if is_case_s(&s2, false, cino.hash_comment)
                            || isscopedecl_s(&s2, &self.buf.opts.cinscopedecls, cino.hash_comment)
                            || self.ci_islabel_s(&mut cp, cino, &s2)
                        {
                            return true;
                        }
                    }
                }
                i += 1;
            } else if at(b, i) == b'<' {
                if try_match {
                    let c1 = at(b, i + 1);
                    if b"<>!*oOe0:".contains(&c1) && keytyped == i32::from(c1) {
                        return true;
                    }
                    if let Some(name) = std::str::from_utf8(&b[i + 1..]).ok()
                        && let Some(code) = keycodes::get_special_key_code(name)
                        && keytyped == code
                    {
                        return true;
                    }
                }
                while i < b.len() && b[i] != b'>' {
                    i += 1;
                }
                while at(b, i) == b'>' {
                    i += 1;
                }
            } else if at(b, i) == b'=' && !matches!(at(b, i + 1), b',' | 0) {
                i += 1;
                let icase = if at(b, i) == b'~' {
                    i += 1;
                    true
                } else {
                    false
                };
                let word_start = i;
                let end = b[word_start..]
                    .iter()
                    .position(|&c| c == b',')
                    .map_or(b.len(), |p| word_start + p);
                let word = &b[word_start..end];
                if (try_match || try_match_word) && col >= word.len() {
                    let mut matched = false;
                    let line = self.cline(self.win.line);
                    let lb = line.as_bytes();
                    if keytyped == KEY_COMPLETE {
                        let mut s = col;
                        while s > 0 {
                            let p = self.ci_mb_prevptr(lb, s);
                            if !self.ci_iswordp(lb, p) {
                                break;
                            }
                            s = p;
                        }
                        if s + word.len() <= col {
                            let seg = &lb[s..s + word.len()];
                            matched = if icase {
                                seg.eq_ignore_ascii_case(word)
                            } else {
                                seg == word
                            };
                        }
                    } else if keytyped == i32::from(at(b, end - 1))
                        || (icase
                            && (0..256).contains(&keytyped)
                            && at(b, end - 1).eq_ignore_ascii_case(&(keytyped as u8)))
                    {
                        if col >= word.len() {
                            let before_ok =
                                col == word.len() || !self.ci_iswordp(lb, col - word.len() - 1);
                            let seg = &lb[col - word.len()..col];
                            matched = before_ok
                                && (if icase {
                                    seg.eq_ignore_ascii_case(word)
                                } else {
                                    seg == word
                                });
                        }
                    }
                    if matched && try_match_word && !try_match {
                        let white = skip_white(lb, 0);
                        if white != col - word.len() {
                            matched = false;
                        }
                    }
                    if matched {
                        return true;
                    }
                }
                i = end;
            } else {
                if try_match && i32::from(at(b, i)) == keytyped {
                    return true;
                }
                if i < b.len() {
                    i += 1;
                }
            }
            if at(b, i) == b',' {
                i += 1;
            }
            while at(b, i) == b' ' {
                i += 1;
            }
        }
        false
    }

    fn ci_find_match(&self, cur: &mut CPos, lookfor: i32, ourscope: usize, cino: &CIndent) -> bool {
        let (mut elselevel, mut whilelevel) = if lookfor == LOOKFOR_IF {
            (1i64, 0i64)
        } else {
            (0i64, 1i64)
        };
        cur.col = 0;
        while cur.lnum > ourscope + 1 {
            cur.lnum -= 1;
            cur.col = 0;
            let line = self.cline(cur.lnum);
            let look = {
                let b = line.as_bytes();
                &line[skipcomment(b, 0, cino.hash_comment)..]
            };
            if !iselse_s(look, cino.hash_comment)
                && !isif_s(look)
                && !isdo_s(look)
                && !self.ci_iswhileofdo(cur, look, cur.lnum, cino)
            {
                continue;
            }
            let Some(theirscope) = self.ci_find_start_brace(cur, cino) else {
                break;
            };
            if theirscope.lnum < ourscope {
                break;
            }
            if theirscope.lnum > ourscope {
                continue;
            }
            let line = self.cline(cur.lnum);
            let look = {
                let b = line.as_bytes();
                &line[skipcomment(b, 0, cino.hash_comment)..]
            };
            if !(lookfor == LOOKFOR_IF && whilelevel != 0) {
                if iselse_s(look, cino.hash_comment) {
                    let mightbeif = {
                        let b = look.as_bytes();
                        &look[skipcomment(b, 4, cino.hash_comment)..]
                    };
                    if !isif_s(mightbeif) {
                        elselevel += 1;
                    }
                    continue;
                }
                if isif_s(look) {
                    elselevel -= 1;
                    if elselevel == 0 && lookfor == LOOKFOR_IF {
                        whilelevel = 0;
                    }
                }
            }
            if self.ci_iswhileofdo(cur, look, cur.lnum, cino) {
                whilelevel += 1;
                continue;
            }
            if isdo_s(look) {
                whilelevel -= 1;
            }
            if elselevel <= 0 && whilelevel <= 0 {
                return true;
            }
        }
        false
    }

    /// `get_c_indent` of `indent_c.c`.
    pub(super) fn get_c_indent_port(&mut self, cino: &CIndent) -> i64 {
        let target = self.win.line;
        if target == 0 {
            return 0;
        }
        let hash = cino.hash_comment;
        let mut ind_continuation = cino.continuation;
        let mut cache = CppBaseCache {
            found: false,
            lpos: CPos {
                lnum: usize::MAX,
                col: 0,
            },
        };
        let cur_curpos = CPos {
            lnum: target,
            col: 0,
        };
        let mut linecopy = self.cline(target);
        if matches!(self.mode, super::Mode::Insert) {
            let col = self.line_byte(self.win.line, self.win.col);
            if col < linecopy.len() && linecopy.as_bytes()[col] == b')' {
                linecopy.truncate(col);
            }
        }
        let theline = linecopy[skip_white(linecopy.as_bytes(), 0)..].to_string();
        let tb = theline.as_bytes();
        let mut cur = CPos {
            lnum: target,
            col: 0,
        };
        let original_line_islabel = self.ci_islabel(&mut cur, cino);
        let comment_pos = self.ci_find_start_comment(cur_curpos, cino.maxcomment);
        let rs = self.ci_find_start_rawstring(cur_curpos, cino.maxcomment);
        if let Some(r) = rs {
            if comment_pos.is_none_or(|c| r.lnum < c.lnum || (r.lnum == c.lnum && r.col < c.col)) {
                return -1;
            }
        }
        if at(tb, 0) == b'#'
            && (at(linecopy.as_bytes(), 0) == b'#'
                || self.in_cinkeys(i32::from(b'#'), b' ', true, cino))
        {
            let directive = &theline[1..];
            let di = skip_white(directive.as_bytes(), 0);
            if cino.pragma == 0 || !directive[di..].starts_with("pragma") {
                return cino.hash_comment;
            }
        }
        if original_line_islabel && cino.js == 0 && cino.jump_label < 0 {
            return 0;
        }
        if is_linecomment(tb, 0) {
            let mut trypos = self.ci_find_line_comment(cur, cino);
            if trypos.is_none() && target > 0 {
                let c = check_linecomment_str(&self.cline(target - 1));
                if c != usize::MAX {
                    trypos = Some(CPos {
                        lnum: target - 1,
                        col: c,
                    });
                }
            }
            if let Some(tp) = trypos {
                let l = self.cline(tp.lnum);
                return self.vcol_at(&l, tp.col);
            }
        }
        if !is_comment(tb, 0) {
            if let Some(cp) = comment_pos {
                let l = self.cline(cp.lnum);
                let mut amount = self.vcol_at(&l, cp.col);
                let mut lead_start = String::new();
                let mut lead_middle = String::new();
                let mut lead_start_len = 2usize;
                let mut lead_middle_len = 1usize;
                let mut start_align = 0u8;
                let mut start_off = 0i64;
                let mut done = false;
                let com = self.buf.opts.comments.clone();
                let cb = com.as_bytes();
                let mut pi = 0usize;
                while pi < cb.len() {
                    let mut align = 0u8;
                    let mut off = 0i64;
                    let mut what = 0u8;
                    while pi < cb.len() && cb[pi] != b':' {
                        let c = cb[pi];
                        if matches!(c, b's' | b'e' | b'm') {
                            what = c;
                            pi += 1;
                        } else if matches!(c, b'l' | b'r') {
                            align = c;
                            pi += 1;
                        } else if c.is_ascii_digit() || c == b'-' {
                            let neg = c == b'-';
                            if neg {
                                pi += 1;
                            }
                            let mut num = 0i64;
                            while pi < cb.len() && cb[pi].is_ascii_digit() {
                                num = num * 10 + i64::from(cb[pi] - b'0');
                                pi += 1;
                            }
                            off = if neg { -num } else { num };
                        } else {
                            pi += 1;
                        }
                    }
                    if pi < cb.len() && cb[pi] == b':' {
                        pi += 1;
                    }
                    let part = copy_opt_part(cb, &mut pi);
                    let lead_end_len = part.len();
                    match what {
                        b's' => {
                            lead_start = part;
                            lead_start_len = lead_end_len;
                            start_off = off;
                            start_align = align;
                        }
                        b'm' => {
                            lead_middle = part;
                            lead_middle_len = lead_end_len;
                        }
                        b'e' => {
                            if prefix_match(&theline, &lead_middle, lead_middle_len)
                                && !prefix_match(&theline, &part, lead_end_len)
                            {
                                done = true;
                                if target > 0 {
                                    let prev = self.cline(target - 1);
                                    let look = skip_white(prev.as_bytes(), 0);
                                    let look_s = &prev[look.min(prev.len())..];
                                    if prefix_match(look_s, &lead_start, lead_start_len) {
                                        amount = self.indent_at(target - 1);
                                    } else if prefix_match(look_s, &lead_middle, lead_middle_len) {
                                        amount = self.indent_at(target - 1);
                                        break;
                                    } else {
                                        let cpline = self.cline(cp.lnum);
                                        let cps = &cpline[cp.col.min(cpline.len())..];
                                        if !prefix_match(cps, &lead_start, lead_start_len) {
                                            continue;
                                        }
                                    }
                                }
                                if start_off != 0 {
                                    amount += start_off;
                                } else if start_align == b'r' {
                                    amount +=
                                        str_size(self, &lead_start) - str_size(self, &lead_middle);
                                }
                                break;
                            }
                            if !prefix_match(&theline, &lead_middle, lead_middle_len)
                                && prefix_match(&theline, &part, lead_end_len)
                            {
                                amount = self.indent_at(target.saturating_sub(1));
                                if off != 0 {
                                    amount += off;
                                } else if align == b'r' {
                                    amount +=
                                        str_size(self, &lead_start) - str_size(self, &lead_middle);
                                }
                                done = true;
                                break;
                            }
                        }
                        _ => {}
                    }
                }
                if !done {
                    if tb.first() == Some(&b'*') {
                        amount += 1;
                    } else {
                        amount = -1;
                        let mut lnum = target as i64 - 1;
                        while lnum > cp.lnum as i64 {
                            if self.linewhite(lnum) {
                                lnum -= 1;
                                continue;
                            }
                            amount = self.indent_at(lnum as usize);
                            break;
                        }
                        if amount == -1 {
                            let mut cp2 = cp;
                            let start = self.cline(cp2.lnum);
                            let sb = start.as_bytes();
                            let li = cp2.col + 2;
                            let look_nul = li >= sb.len();
                            if cino.in_comment2 == 0 && !look_nul {
                                cp2.col = skip_white(sb, li);
                            }
                            let l2 = self.cline(cp2.lnum);
                            amount = self.vcol_at(&l2, cp2.col);
                            if cino.in_comment2 != 0 || look_nul {
                                amount += cino.in_comment;
                            }
                        }
                    }
                }
                return amount.max(0);
            }
        }
        if at(tb, skip_white(tb, 0)) == b']' {
            if let Some(tp) = self.ci_find_match_char(&mut cur, b'[', cino.maxparen, cino) {
                return self.indent_at(tp.lnum).max(0);
            }
        }
        let mut cur_amount = MAXCOL;
        let mut trypos = self.ci_find_match_paren(&mut cur, cino.maxparen, cino);
        let mut trypos_brace = None;
        let inside = if trypos.is_some() && cino.java == 0 {
            true
        } else {
            trypos_brace = self.ci_find_start_brace(&mut cur, cino);
            trypos_brace.is_some() || trypos.is_some()
        };
        if inside {
            if let (Some(tp), Some(br)) = (trypos, trypos_brace) {
                let closer = if tp.lnum != br.lnum {
                    tp.lnum < br.lnum
                } else {
                    tp.col < br.col
                };
                if closer {
                    trypos = None;
                } else {
                    trypos_brace = None;
                }
            }
            let mut amount: i64;
            if let Some(tp) = trypos {
                let mut our_paren_pos = tp;
                amount = -1;
                if at(tb, 0) == b')' && cino.paren_prev != 0 {
                    amount = self.indent_at(target.saturating_sub(1));
                } else {
                    let mut lnum = target as i64 - 1;
                    while lnum > our_paren_pos.lnum as i64 {
                        cur.lnum = lnum as usize;
                        cur.col = 0;
                        let l = self.cline(cur.lnum);
                        let lb = l.as_bytes();
                        let off = skip_white(lb, 0);
                        if nocode(lb, off, hash) {
                            lnum -= 1;
                            continue;
                        }
                        let mut lline = l.clone();
                        let mut amt = amount;
                        if self.ci_ispreproc_cont(&mut cur, &mut lline, &mut amt, cino) {
                            amount = amt;
                            lnum = cur.lnum as i64;
                            lnum -= 1;
                            continue;
                        }
                        lnum = cur.lnum as i64;
                        cur.lnum = lnum as usize;
                        if let Some(cp) = self.ci_ind_find_start_cors(cur, cino, None) {
                            lnum = cp.lnum as i64 + 1;
                            lnum -= 1;
                            continue;
                        }
                        let maxp = self.ci_corr_ind_maxparen(cur, cur_curpos, cino.maxparen);
                        if let Some(mp) = self.ci_find_match_paren(&mut cur, maxp, cino) {
                            if mp.lnum == our_paren_pos.lnum && mp.col == our_paren_pos.col {
                                amount = self.indent_at(lnum as usize);
                                if at(tb, 0) == b')' {
                                    if our_paren_pos.lnum != lnum as usize && cur_amount > amount {
                                        cur_amount = amount;
                                    }
                                    amount = -1;
                                }
                                break;
                            }
                        }
                        lnum -= 1;
                    }
                }
                if amount == -1 {
                    let mut ignore_paren_col = 0usize;
                    let mut is_if_for_while = 0i64;
                    if cino.if_for_while != 0 {
                        let save = cur;
                        let mut outermost = our_paren_pos;
                        let mut t = Some(our_paren_pos);
                        while let Some(tp2) = t {
                            outermost = tp2;
                            cur.lnum = tp2.lnum;
                            cur.col = tp2.col;
                            t = self.ci_find_match_paren(&mut cur, cino.maxparen, cino);
                            if t.is_none() || t.unwrap().lnum != outermost.lnum {
                                break;
                            }
                        }
                        cur = save;
                        let line = self.cline(outermost.lnum);
                        let mut off = outermost.col;
                        if Self::ci_is_if_for_while_before_offset(&line, &mut off) {
                            is_if_for_while = 1;
                        }
                    }
                    let (a, mut look_line, look_off0) =
                        self.ci_skip_label(&mut cur, our_paren_pos.lnum, cino);
                    amount = a;
                    let mut look_off = skip_white(look_line.as_bytes(), look_off0);
                    if at(look_line.as_bytes(), look_off) == b'(' {
                        let save_lnum = cur.lnum;
                        let full = self.cline(our_paren_pos.lnum);
                        let look_col = look_off;
                        cur.lnum = our_paren_pos.lnum;
                        cur.col = look_col + 1;
                        if let Some(tp2) =
                            self.mlim(cur.lnum, cur.col, ')', 0, cino.maxparen, false, true)
                        {
                            if tp2.lnum == our_paren_pos.lnum && tp2.col < our_paren_pos.col {
                                ignore_paren_col = tp2.col + 1;
                            }
                        }
                        cur.lnum = save_lnum;
                        look_line = full;
                        look_off = look_col;
                    }
                    if at(tb, 0) == b')'
                        || (cino.unclosed == 0 && is_if_for_while == 0)
                        || (cino.unclosed_noignore == 0
                            && at(look_line.as_bytes(), look_off) == b'('
                            && ignore_paren_col == 0)
                    {
                        if at(tb, 0) != b')' {
                            cur_amount = MAXCOL;
                            let l = self.cline(our_paren_pos.lnum);
                            let lb = l.as_bytes();
                            if cino.unclosed_wrapped != 0 && ends_in(&l, "(", hash) {
                                let mut n = 1i64;
                                for col_i in 0..our_paren_pos.col {
                                    match at(lb, col_i) {
                                        b'(' | b'{' => n += 1,
                                        b')' | b'}' => {
                                            if n > 1 {
                                                n -= 1;
                                            }
                                        }
                                        _ => {}
                                    }
                                }
                                our_paren_pos.col = 0;
                                amount += n * cino.unclosed_wrapped;
                            } else if cino.unclosed_whiteok != 0 {
                                our_paren_pos.col += 1;
                            } else {
                                let mut c = our_paren_pos.col + 1;
                                while matches!(at(lb, c), b' ' | b'\t') {
                                    c += 1;
                                }
                                if at(lb, c) != 0 {
                                    our_paren_pos.col = c;
                                } else {
                                    our_paren_pos.col += 1;
                                }
                            }
                        }
                        if our_paren_pos.col > 0 {
                            let l = self.cline(our_paren_pos.lnum);
                            let colv = self.vcol_at(&l, our_paren_pos.col);
                            if cur_amount > colv {
                                cur_amount = colv;
                            }
                        }
                    }
                    if at(tb, 0) == b')' && cino.matching_paren != 0 {
                        // line up with the matching paren line
                    } else if (cino.unclosed == 0 && is_if_for_while == 0)
                        || (cino.unclosed_noignore == 0
                            && at(look_line.as_bytes(), look_off) == b'('
                            && ignore_paren_col == 0)
                    {
                        if cur_amount != MAXCOL {
                            amount = cur_amount;
                        }
                    } else {
                        let l = self.cline(our_paren_pos.lnum);
                        let lb = l.as_bytes();
                        let mut col_i: i64 = our_paren_pos.col as i64;
                        while our_paren_pos.col as i64 > ignore_paren_col as i64 {
                            our_paren_pos.col -= 1;
                            match at(lb, our_paren_pos.col) {
                                b'(' => {
                                    amount += cino.unclosed2;
                                    col_i = our_paren_pos.col as i64;
                                }
                                b')' => {
                                    amount -= cino.unclosed2;
                                    col_i = MAXCOL;
                                }
                                _ => {}
                            }
                        }
                        if col_i == MAXCOL {
                            amount += cino.unclosed;
                        } else {
                            cur.lnum = our_paren_pos.lnum;
                            cur.col = col_i as usize;
                            if self
                                .ci_find_match_paren_after_brace(&mut cur, cino.maxparen, cino)
                                .is_some()
                            {
                                amount += cino.unclosed2;
                            } else if is_if_for_while != 0 {
                                amount += cino.if_for_while;
                            } else {
                                amount += cino.unclosed;
                            }
                        }
                        if cur_amount < amount {
                            amount = cur_amount;
                        }
                    }
                }
                if is_comment(tb, 0) {
                    amount += cino.comment;
                }
            } else {
                let brace_pos = trypos_brace.expect("brace");
                let mut ourscope = brace_pos.lnum;
                let start = self.cline(ourscope);
                let sb = start.as_bytes();
                let look0 = skip_white(sb, 0);
                let start_brace;
                if at(sb, look0) == b'{' {
                    amount = self.vcol_at(&start, brace_pos.col);
                    start_brace = if sb.first() == Some(&b'{') {
                        BRACE_IN_COL0
                    } else {
                        BRACE_AT_START
                    };
                } else {
                    cur.lnum = ourscope;
                    let mut lnum = ourscope;
                    let mut sline = start.clone();
                    if self.ci_find_last_paren(&mut cur, &sline, b'(', b')', hash) {
                        if let Some(tp) = self.ci_find_match_paren(&mut cur, cino.maxparen, cino) {
                            lnum = tp.lnum;
                        }
                    }
                    let curline = self.cline(cur.lnum);
                    if (cino.js != 0 || cino.keep_case_label != 0)
                        && is_case_s(&curline[skip_white(curline.as_bytes(), 0)..], false, hash)
                    {
                        amount = self.indent_at(cur.lnum);
                    } else if cino.js != 0 {
                        amount = self.indent_at(lnum);
                    } else {
                        let (a, _, _) = self.ci_skip_label(&mut cur, lnum, cino);
                        amount = a;
                    }
                    let _ = &mut sline;
                    start_brace = BRACE_AT_END;
                }
                let mut js_cur_has_key = if cino.js != 0 {
                    self.ci_has_js_key(&theline, cino)
                } else {
                    false
                };
                if at(tb, 0) == b'}' {
                    amount += cino.close_extra;
                } else {
                    let mut lookfor = LOOKFOR_INITIAL;
                    if iselse_s(&theline, hash) {
                        lookfor = LOOKFOR_IF;
                    } else if self.ci_iswhileofdo(&mut cur, &theline, target, cino) {
                        lookfor = LOOKFOR_DO;
                    }
                    if lookfor != LOOKFOR_INITIAL {
                        cur.lnum = target;
                        if self.ci_find_match(&mut cur, lookfor, ourscope, cino) {
                            return self.indent_at(cur.lnum).max(0);
                        }
                    }
                    let mut lookfor_cpp_namespace = false;
                    if start_brace == BRACE_IN_COL0 {
                        amount = cino.open_left_imag;
                        lookfor_cpp_namespace = true;
                    } else if start_brace == BRACE_AT_START && lookfor_cpp_namespace {
                        lookfor_cpp_namespace = true;
                    } else if start_brace == BRACE_AT_END {
                        amount += cino.open_imag;
                        let l = self.cline(cur.lnum);
                        let l = &l[skip_white(l.as_bytes(), 0)..];
                        if self.ci_is_cpp_namespace(l, hash) {
                            amount += cino.cpp_namespace;
                        } else if self.ci_is_cpp_extern_c(l, hash) {
                            amount += cino.cpp_extern_c;
                        }
                    } else {
                        amount -= cino.open_extra;
                        if amount < 0 {
                            amount = 0;
                        }
                    }
                    let mut lookfor_break = false;
                    if is_case_s(&theline, false, hash) {
                        lookfor = LOOKFOR_CASE;
                        amount += cino.case;
                    } else if isscopedecl_s(&theline, &self.buf.opts.cinscopedecls, hash) {
                        lookfor = LOOKFOR_SCOPEDECL;
                        amount += cino.scopedecl;
                    } else {
                        if cino.case_break != 0 && isbreak_s(&theline) {
                            lookfor_break = true;
                        }
                        lookfor = LOOKFOR_INITIAL;
                        amount += cino.level;
                    }
                    let mut scope_amount = amount;
                    let mut whilelevel = 0i64;
                    let mut cont_amount = 0i64;
                    let mut added_to_amount = 0i64;
                    let mut raw_string_start: Option<usize> = None;
                    cur = cur_curpos;
                    cur.col = 0;
                    let mut ln = target as i64;
                    'outer: loop {
                        ln -= 1;
                        cur.lnum = ln.max(0) as usize;
                        cur.col = 0;
                        if ln <= ourscope as i64 {
                            if lookfor == LOOKFOR_ENUM_OR_INIT {
                                if ln < 0 || ln < ourscope as i64 - cino.maxparen {
                                    if cont_amount > 0 {
                                        amount = cont_amount;
                                    } else if cino.js == 0 {
                                        amount += ind_continuation;
                                    }
                                    break 'outer;
                                }
                                cur.lnum = ln as usize;
                                cur.col = 0;
                                if let Some(tp) = self.ci_ind_find_start_cors(cur, cino, None) {
                                    ln = tp.lnum as i64 + 1;
                                    continue 'outer;
                                }
                                let mut l = self.cline(cur.lnum);
                                let mut amt = amount;
                                if self.ci_ispreproc_cont(&mut cur, &mut l, &mut amt, cino) {
                                    amount = amt;
                                    ln = cur.lnum as i64;
                                    continue 'outer;
                                }
                                if nocode(l.as_bytes(), 0, hash) {
                                    ln = cur.lnum as i64;
                                    continue 'outer;
                                }
                                let terminated = is_terminated(&l, hash, false, true);
                                let cl = cur.lnum;
                                let is_fd = self.ci_isfuncdecl(&mut cur, Some(&l), cl, 0, cino);
                                if start_brace != BRACE_IN_COL0 || !is_fd {
                                    if terminated == b',' {
                                        break 'outer;
                                    }
                                    if terminated != b';' && isinit_s(&l, hash) {
                                        break 'outer;
                                    }
                                    if terminated == 0 || terminated == b'{' {
                                        ln = cur.lnum as i64;
                                        continue 'outer;
                                    }
                                }
                                if terminated != b';' {
                                    let mut tp = None;
                                    let lcur = l.clone();
                                    if self.ci_find_last_paren(&mut cur, &lcur, b'(', b')', hash) {
                                        tp =
                                            self.ci_find_match_paren(&mut cur, cino.maxparen, cino);
                                    }
                                    if tp.is_none() {
                                        let lcur2 = self.cline(cur.lnum);
                                        if self
                                            .ci_find_last_paren(&mut cur, &lcur2, b'{', b'}', hash)
                                        {
                                            tp = self.ci_find_start_brace(&mut cur, cino);
                                        }
                                    }
                                    if let Some(tp) = tp {
                                        ln = tp.lnum as i64 + 1;
                                        continue 'outer;
                                    }
                                }
                                if cont_amount > 0 {
                                    amount = cont_amount;
                                } else {
                                    amount += ind_continuation;
                                }
                                break 'outer;
                            } else if lookfor == LOOKFOR_UNTERM {
                                if cont_amount > 0 {
                                    amount = cont_amount;
                                } else {
                                    amount += ind_continuation;
                                }
                                break 'outer;
                            } else {
                                if lookfor != LOOKFOR_TERM
                                    && lookfor != LOOKFOR_CPP_BASECLASS
                                    && lookfor != LOOKFOR_COMMA
                                {
                                    amount = scope_amount;
                                    if at(tb, 0) == b'{' {
                                        amount += cino.open_extra;
                                        added_to_amount = cino.open_extra;
                                    }
                                }
                                if lookfor_cpp_namespace {
                                    if ln == ourscope as i64 {
                                        ln = cur.lnum as i64;
                                        continue 'outer;
                                    }
                                    if ln < 0 || ln < ourscope as i64 - FIND_NAMESPACE_LIM as i64 {
                                        break 'outer;
                                    }
                                    cur.lnum = ln as usize;
                                    cur.col = 0;
                                    if let Some(tp) = self.ci_ind_find_start_cors(cur, cino, None) {
                                        ln = tp.lnum as i64 + 1;
                                        continue 'outer;
                                    }
                                    let mut l = self.cline(cur.lnum);
                                    let mut amt = amount;
                                    if self.ci_ispreproc_cont(&mut cur, &mut l, &mut amt, cino) {
                                        amount = amt;
                                        ln = cur.lnum as i64;
                                        continue 'outer;
                                    }
                                    if self.ci_is_cpp_namespace(&l, hash) {
                                        amount += cino.cpp_namespace - added_to_amount;
                                        break 'outer;
                                    } else if self.ci_is_cpp_extern_c(&l, hash) {
                                        amount += cino.cpp_extern_c - added_to_amount;
                                        break 'outer;
                                    }
                                    if nocode(l.as_bytes(), 0, hash) {
                                        ln = cur.lnum as i64;
                                        continue 'outer;
                                    }
                                }
                            }
                            break 'outer;
                        }
                        let mut raw_rs: Option<usize> = None;
                        if let Some(tp) = self.ci_ind_find_start_cors(cur, cino, Some(&mut raw_rs))
                        {
                            if raw_rs.is_some() {
                                raw_string_start = raw_rs;
                            }
                            ln = tp.lnum as i64 + 1;
                            continue 'outer;
                        }
                        let mut l = self.cline(cur.lnum);
                        let iscase = is_case_s(&l, false, hash);
                        if iscase || isscopedecl_s(&l, &self.buf.opts.cinscopedecls, hash) {
                            if lookfor == LOOKFOR_CPP_BASECLASS {
                                break 'outer;
                            }
                            if whilelevel > 0 {
                                ln = cur.lnum as i64;
                                continue 'outer;
                            }
                            if lookfor == LOOKFOR_UNTERM || lookfor == LOOKFOR_ENUM_OR_INIT {
                                if cont_amount > 0 {
                                    amount = cont_amount;
                                } else {
                                    amount += ind_continuation;
                                }
                                break 'outer;
                            }
                            if (iscase && lookfor == LOOKFOR_CASE)
                                || (iscase && lookfor_break)
                                || (!iscase && lookfor == LOOKFOR_SCOPEDECL)
                            {
                                let tp = self.ci_find_start_brace(&mut cur, cino);
                                if tp.is_none() || tp.map(|t| t.lnum) == Some(ourscope) {
                                    amount = self.indent_at(cur.lnum);
                                    break 'outer;
                                }
                                ln = cur.lnum as i64;
                                continue 'outer;
                            }
                            let n = self.ci_get_indent_nolabel(cur.lnum, cino);
                            if lookfor == LOOKFOR_TERM {
                                if n != 0 {
                                    amount = n;
                                }
                                if !lookfor_break {
                                    break 'outer;
                                }
                            }
                            if n != 0 {
                                amount = n;
                                let full = self.cline(cur.lnum);
                                if let Some(off) = after_label(&full, hash) {
                                    let rest = &full[off..];
                                    if self.ci_is_cinword(rest, cino) {
                                        if at(tb, 0) == b'{' {
                                            amount += cino.open_extra;
                                        } else {
                                            amount += cino.level + cino.no_brace;
                                        }
                                    }
                                }
                                break 'outer;
                            }
                            scope_amount = self.indent_at(cur.lnum)
                                + if iscase {
                                    cino.case_code
                                } else {
                                    cino.scopedecl_code
                                };
                            lookfor = if cino.case_break != 0 {
                                LOOKFOR_NOBREAK
                            } else {
                                LOOKFOR_ANY
                            };
                            ln = cur.lnum as i64;
                            continue 'outer;
                        }
                        if lookfor == LOOKFOR_CASE || lookfor == LOOKFOR_SCOPEDECL {
                            let l2 = self.cline(cur.lnum);
                            let mut c2 = cur;
                            if self.ci_find_last_paren(&mut c2, &l2, b'{', b'}', hash) {
                                if let Some(tp) = self.ci_find_start_brace(&mut c2, cino) {
                                    ln = tp.lnum as i64 + 1;
                                    cur = c2;
                                    continue 'outer;
                                }
                            }
                            cur = c2;
                            ln = cur.lnum as i64;
                            continue 'outer;
                        }
                        if cino.js == 0 && self.ci_islabel(&mut cur, cino) {
                            let full = self.cline(cur.lnum);
                            let skip_it = match after_label(&full, hash) {
                                None => true,
                                Some(off) => nocode(full.as_bytes(), off, hash),
                            };
                            if skip_it {
                                ln = cur.lnum as i64;
                                continue 'outer;
                            }
                        }
                        l = self.cline(cur.lnum);
                        let mut amt = amount;
                        if self.ci_ispreproc_cont(&mut cur, &mut l, &mut amt, cino)
                            || nocode(l.as_bytes(), 0, hash)
                        {
                            amount = amt;
                            ln = cur.lnum as i64;
                            continue 'outer;
                        }
                        let mut n = 0i64;
                        if lookfor != LOOKFOR_TERM && cino.cpp_baseclass > 0 {
                            if self.ci_is_cpp_baseclass(cur, &mut cache, cino) {
                                n = 1;
                            }
                            l = self.cline(cur.lnum);
                        }
                        if n != 0 {
                            if lookfor == LOOKFOR_UNTERM {
                                if cont_amount > 0 {
                                    amount = cont_amount;
                                } else {
                                    amount += ind_continuation;
                                }
                            } else if at(tb, 0) == b'{' {
                                lookfor = LOOKFOR_UNTERM;
                                ind_continuation = 0;
                                ln = cur.lnum as i64;
                                continue 'outer;
                            } else {
                                amount =
                                    self.ci_get_baseclass_amount(&mut cur, cache.lpos.col, cino);
                            }
                            break 'outer;
                        } else if lookfor == LOOKFOR_CPP_BASECLASS {
                            if is_terminated(&l, hash, true, false) != 0 {
                                break 'outer;
                            }
                            ln = cur.lnum as i64;
                            continue 'outer;
                        }
                        let terminated = is_terminated(&l, hash, false, true);
                        if js_cur_has_key {
                            js_cur_has_key = false;
                            if cino.js != 0 && terminated == b',' {
                                lookfor = LOOKFOR_JS_KEY;
                            }
                        }
                        if lookfor == LOOKFOR_JS_KEY && self.ci_has_js_key(&l, cino) {
                            amount = self.indent_at(cur.lnum);
                            break 'outer;
                        }
                        if lookfor == LOOKFOR_COMMA {
                            if brace_pos.lnum >= cur.lnum {
                                break 'outer;
                            }
                            if terminated == b',' {
                                break 'outer;
                            }
                            amount = self.indent_at(cur.lnum);
                            if cur.lnum as i64 - 1 == ourscope as i64 {
                                break 'outer;
                            }
                        }
                        if terminated == 0 || (lookfor != LOOKFOR_UNTERM && terminated == b',') {
                            let lb = l.as_bytes();
                            if lookfor != LOOKFOR_ENUM_OR_INIT
                                && (at(lb, skip_white(lb, 0)) == b'[' || lb.last() == Some(&b'['))
                            {
                                amount += ind_continuation;
                            }
                            let lcur = l.clone();
                            self.ci_find_last_paren(&mut cur, &lcur, b'(', b')', hash);
                            let maxp = self.ci_corr_ind_maxparen(cur, cur_curpos, cino.maxparen);
                            let mut tp = self.ci_find_match_paren(&mut cur, maxp, cino);
                            if let Some(t) = tp {
                                if t.lnum < brace_pos.lnum
                                    || (t.lnum == brace_pos.lnum && t.col < brace_pos.col)
                                {
                                    tp = None;
                                }
                            }
                            let mut l = self.cline(cur.lnum);
                            if tp.is_none() && terminated == b',' {
                                let lcur2 = l.clone();
                                if self.ci_find_last_paren(&mut cur, &lcur2, b'{', b'}', hash) {
                                    tp = self.ci_find_start_brace(&mut cur, cino);
                                }
                                l = self.cline(cur.lnum);
                            }
                            if let Some(tp) = tp {
                                cur = tp;
                                l = self.cline(cur.lnum);
                                if is_case_s(&l, false, hash)
                                    || isscopedecl_s(&l, &self.buf.opts.cinscopedecls, hash)
                                {
                                    cur.lnum += 1;
                                    cur.col = 0;
                                    ln = cur.lnum as i64;
                                    continue 'outer;
                                }
                            }
                            if terminated == b',' {
                                while cur.lnum > 0 {
                                    let prev = self.cline(cur.lnum - 1);
                                    if prev.is_empty() || prev.as_bytes().last() != Some(&b'\\') {
                                        break;
                                    }
                                    cur.lnum -= 1;
                                    cur.col = 0;
                                }
                                l = self.cline(cur.lnum);
                            }
                            let (a, full, off0) = if cino.js != 0 {
                                (self.indent_at(cur.lnum), self.cline(cur.lnum), 0usize)
                            } else {
                                let cl = cur.lnum;
                                self.ci_skip_label(&mut cur, cl, cino)
                            };
                            cur_amount = a;
                            let off = skip_white(full.as_bytes(), off0);
                            let lr = &full[off..];
                            if terminated != b',' && lookfor != LOOKFOR_TERM && at(tb, 0) == b'{' {
                                amount = cur_amount;
                                if at(lr.as_bytes(), skip_white(lr.as_bytes(), 0)) != b'{' {
                                    amount += cino.open_extra;
                                }
                                if cino.cpp_baseclass != 0 && cino.js == 0 {
                                    lookfor = LOOKFOR_CPP_BASECLASS;
                                    ln = cur.lnum as i64;
                                    continue 'outer;
                                }
                                break 'outer;
                            }
                            if self.ci_is_cinword(lr, cino)
                                || iselse_s(&lr[skip_white(lr.as_bytes(), 0)..], hash)
                            {
                                if lookfor == LOOKFOR_UNTERM || lookfor == LOOKFOR_ENUM_OR_INIT {
                                    if cont_amount > 0 {
                                        amount = cont_amount;
                                    } else {
                                        amount += ind_continuation;
                                    }
                                    break 'outer;
                                }
                                amount = cur_amount;
                                if at(tb, 0) == b'{' {
                                    amount += cino.open_extra;
                                }
                                if lookfor != LOOKFOR_TERM {
                                    amount += cino.level + cino.no_brace;
                                    break 'outer;
                                }
                                let lw = self.cline(cur.lnum);
                                let lw_off = skip_white(lw.as_bytes(), 0);
                                let lws = &lw[lw_off..];
                                if isdo_s(lws) {
                                    if whilelevel == 0 {
                                        break 'outer;
                                    }
                                    whilelevel -= 1;
                                }
                                if iselse_s(lws, hash) && whilelevel == 0 {
                                    if at(lws.as_bytes(), 0) == b'}' {
                                        cur.col = lw_off + 1;
                                    }
                                    let tp = self.ci_find_start_brace(&mut cur, cino);
                                    let ok = tp.is_some_and(|t| {
                                        self.ci_find_match(&mut cur, LOOKFOR_IF, t.lnum, cino)
                                    });
                                    if tp.is_none() || !ok {
                                        break 'outer;
                                    }
                                }
                                ln = cur.lnum as i64;
                                continue 'outer;
                            } else {
                                if lookfor == LOOKFOR_UNTERM {
                                    if terminated == b',' {
                                        amount += ind_continuation;
                                    }
                                    break 'outer;
                                }
                                if lookfor == LOOKFOR_ENUM_OR_INIT {
                                    if terminated == b',' {
                                        if cino.cpp_baseclass == 0 {
                                            break 'outer;
                                        }
                                        lookfor = LOOKFOR_CPP_BASECLASS;
                                        ln = cur.lnum as i64;
                                        continue 'outer;
                                    }
                                    if amount > cur_amount {
                                        amount = cur_amount;
                                    }
                                } else {
                                    let l = self.cline(cur.lnum);
                                    amount = cur_amount;
                                    let lb = l.as_bytes();
                                    let llen = l.len();
                                    if cino.js != 0
                                        && terminated == b','
                                        && (at(lb, skip_white(lb, 0)) == b']'
                                            || (llen >= 2 && lb[llen - 2] == b']'))
                                    {
                                        break 'outer;
                                    }
                                    if lookfor == LOOKFOR_INITIAL && terminated == b',' {
                                        if cino.js != 0 {
                                            let lw = &l[skip_white(lb, 0)..];
                                            if is_comment(lw.as_bytes(), 0) {
                                                break 'outer;
                                            }
                                            lookfor = LOOKFOR_COMMA;
                                            cur.col = 0;
                                            let tp = self.ci_find_match_char(
                                                &mut cur,
                                                b'[',
                                                cino.maxparen,
                                                cino,
                                            );
                                            if let Some(tp) = tp {
                                                if tp.lnum as i64 == cur.lnum as i64 - 1 {
                                                    break 'outer;
                                                }
                                                ourscope = tp.lnum;
                                            }
                                        } else {
                                            lookfor = LOOKFOR_ENUM_OR_INIT;
                                            cont_amount = self.ci_first_id_amount(cur, cino);
                                        }
                                    } else {
                                        if lookfor == LOOKFOR_INITIAL
                                            && !l.is_empty()
                                            && lb.last() == Some(&b'\\')
                                        {
                                            cont_amount = self.ci_get_equal_amount(cur.lnum, cino);
                                        }
                                        if lookfor != LOOKFOR_TERM
                                            && lookfor != LOOKFOR_JS_KEY
                                            && lookfor != LOOKFOR_COMMA
                                            && raw_string_start != Some(cur.lnum)
                                        {
                                            lookfor = LOOKFOR_UNTERM;
                                        }
                                    }
                                }
                            }
                        } else if self.ci_iswhileofdo_end(&mut cur, terminated, cino) {
                            if lookfor == LOOKFOR_UNTERM || lookfor == LOOKFOR_ENUM_OR_INIT {
                                if cont_amount > 0 {
                                    amount = cont_amount;
                                } else {
                                    amount += ind_continuation;
                                }
                                break 'outer;
                            }
                            if whilelevel == 0 {
                                lookfor = LOOKFOR_TERM;
                                amount = self.indent_at(cur.lnum);
                                if at(tb, 0) == b'{' {
                                    amount += cino.open_extra;
                                }
                            }
                            whilelevel += 1;
                            ln = cur.lnum as i64;
                            continue 'outer;
                        } else {
                            if lookfor == LOOKFOR_NOBREAK {
                                let lw = self.cline(cur.lnum);
                                if isbreak_s(&lw[skip_white(lw.as_bytes(), 0)..]) {
                                    lookfor = LOOKFOR_ANY;
                                    ln = cur.lnum as i64;
                                    continue 'outer;
                                }
                            }
                            if whilelevel > 0 {
                                let lw = self.cline(cur.lnum);
                                let lws = {
                                    let b = lw.as_bytes();
                                    &lw[skipcomment(b, 0, hash)..]
                                };
                                if isdo_s(lws) {
                                    amount = self.indent_at(cur.lnum);
                                    whilelevel -= 1;
                                    ln = cur.lnum as i64;
                                    continue 'outer;
                                }
                            }
                            if lookfor == LOOKFOR_UNTERM || lookfor == LOOKFOR_ENUM_OR_INIT {
                                if cont_amount > 0 {
                                    amount = cont_amount;
                                } else {
                                    amount += ind_continuation;
                                }
                                break 'outer;
                            }
                            if lookfor == LOOKFOR_TERM {
                                if !lookfor_break && whilelevel == 0 {
                                    break 'outer;
                                }
                                ln = cur.lnum as i64;
                                continue 'outer;
                            } else {
                                'term: loop {
                                    let mut l = self.cline(cur.lnum);
                                    let lcur = l.clone();
                                    if self.ci_find_last_paren(&mut cur, &lcur, b'(', b')', hash) {
                                        if let Some(tp) =
                                            self.ci_find_match_paren(&mut cur, cino.maxparen, cino)
                                        {
                                            cur = tp;
                                            l = self.cline(cur.lnum);
                                            if is_case_s(&l, false, hash)
                                                || isscopedecl_s(
                                                    &l,
                                                    &self.buf.opts.cinscopedecls,
                                                    hash,
                                                )
                                            {
                                                cur.lnum += 1;
                                                cur.col = 0;
                                                ln = cur.lnum as i64;
                                                continue 'outer;
                                            }
                                        }
                                    }
                                    let iscase2 =
                                        cino.keep_case_label != 0 && is_case_s(&l, false, hash);
                                    let cl = cur.lnum;
                                    let (a, full, off0) = self.ci_skip_label(&mut cur, cl, cino);
                                    amount = a;
                                    if at(tb, 0) == b'{' {
                                        amount += cino.open_extra;
                                    }
                                    let off = skip_white(full.as_bytes(), off0);
                                    let lr = &full[off..];
                                    if lr.as_bytes().first() == Some(&b'{') {
                                        amount -= cino.open_extra;
                                    }
                                    lookfor = if iscase2 { LOOKFOR_ANY } else { LOOKFOR_TERM };
                                    if lookfor == LOOKFOR_TERM
                                        && lr.as_bytes().first() != Some(&b'}')
                                        && iselse_s(lr, hash)
                                        && whilelevel == 0
                                    {
                                        let tp = self.ci_find_start_brace(&mut cur, cino);
                                        let ok = tp.is_some_and(|t| {
                                            self.ci_find_match(&mut cur, LOOKFOR_IF, t.lnum, cino)
                                        });
                                        if tp.is_none() || !ok {
                                            break 'outer;
                                        }
                                        ln = cur.lnum as i64;
                                        continue 'outer;
                                    }
                                    let l2 = self.cline(cur.lnum);
                                    let lcur2 = l2.clone();
                                    if self.ci_find_last_paren(&mut cur, &lcur2, b'{', b'}', hash) {
                                        if let Some(tp) = self.ci_find_start_brace(&mut cur, cino) {
                                            cur = tp;
                                            let l3 = self.cline(cur.lnum);
                                            let l3s = {
                                                let b = l3.as_bytes();
                                                &l3[skipcomment(b, 0, hash)..]
                                            };
                                            if l3s.as_bytes().first() == Some(&b'}')
                                                || !iselse_s(l3s, hash)
                                            {
                                                continue 'term;
                                            }
                                            cur.lnum += 1;
                                            cur.col = 0;
                                        }
                                    }
                                    ln = cur.lnum as i64;
                                    continue 'outer;
                                }
                            }
                        }
                        ln = cur.lnum as i64;
                    }
                }
            }
            if is_comment(tb, 0) {
                amount += cino.comment;
            }
            if cino.jump_label > 0 && original_line_islabel {
                amount -= cino.jump_label;
            }
            return amount.max(0);
        }
        if at(tb, 0) == b'{' {
            return cino.first_open.max(0);
        }
        if target + 1 < self.line_count()
            && !nocode(tb, 0, hash)
            && !theline.contains('{')
            && !theline.contains('}')
            && !ends_in(&theline, ":", hash)
            && !ends_in(&theline, ",", hash)
            && self.ci_isfuncdecl(&mut cur, None, target + 1, target + 1, cino)
            && is_terminated(&theline, hash, false, true) == 0
        {
            return cino.func_type.max(0);
        }
        let mut amount = 0i64;
        cur = cur_curpos;
        let mut lnum = target as i64;
        while lnum > 0 {
            lnum -= 1;
            cur.lnum = lnum as usize;
            cur.col = 0;
            let mut l = self.cline(cur.lnum);
            if let Some(tp) = self.ci_ind_find_start_cors(cur, cino, None) {
                lnum = tp.lnum as i64 + 1;
                continue;
            }
            let n = if cino.cpp_baseclass != 0 {
                let r = self.ci_is_cpp_baseclass(cur, &mut cache, cino);
                l = self.cline(cur.lnum);
                r
            } else {
                false
            };
            if n {
                amount = self.ci_get_baseclass_amount(&mut cur, cache.lpos.col, cino);
                break;
            }
            let mut amt = amount;
            if self.ci_ispreproc_cont(&mut cur, &mut l, &mut amt, cino) {
                amount = amt;
                lnum = cur.lnum as i64;
                continue;
            }
            if nocode(l.as_bytes(), 0, hash) {
                lnum = cur.lnum as i64;
                continue;
            }
            let lb = l.as_bytes();
            let last_bs = !l.is_empty() && lb.last() == Some(&b'\\');
            if ends_in(&l, ",", hash) || last_bs {
                let n2 = if last_bs { b'\\' as i64 } else { 0 };
                let lcur = l.clone();
                if self.ci_find_last_paren(&mut cur, &lcur, b'(', b')', hash) {
                    if let Some(tp) = self.ci_find_match_paren(&mut cur, cino.maxparen, cino) {
                        cur = tp;
                    }
                }
                while n2 == 0 && cur.lnum > 0 {
                    let prev = self.cline(cur.lnum - 1);
                    if prev.is_empty() || prev.as_bytes().last() != Some(&b'\\') {
                        break;
                    }
                    cur.lnum -= 1;
                    cur.col = 0;
                }
                amount = self.indent_at(cur.lnum);
                if amount == 0 {
                    amount = self.ci_first_id_amount(cur, cino);
                }
                if amount == 0 {
                    amount = ind_continuation;
                }
                break;
            }
            if self.ci_isfuncdecl(&mut cur, None, target, 0, cino) {
                break;
            }
            l = self.cline(cur.lnum);
            let lb = l.as_bytes();
            if at(lb, skip_white(lb, 0)) == b'}' {
                break;
            }
            if ends_in(&l, "};", hash) {
                break;
            }
            if ends_in(&l, "[", hash) {
                amount = self.indent_at(cur.lnum) + ind_continuation;
                break;
            }
            let look_off = skip_white(lb, 0);
            if at(lb, look_off) == b';' && nocode(lb, look_off + 1, hash) {
                let save = cur;
                let mut look = l.clone();
                while cur.lnum > 0 {
                    cur.lnum -= 1;
                    look = self.cline(cur.lnum);
                    let mut amt = amount;
                    if nocode(look.as_bytes(), 0, hash) {
                        continue;
                    }
                    if self.ci_ispreproc_cont(&mut cur, &mut look, &mut amt, cino) {
                        amount = amt;
                        continue;
                    }
                    break;
                }
                if cur.lnum > 0 && ends_in(&look, "}", hash) {
                    break;
                }
                cur = save;
            }
            let cl = cur.lnum;
            if self.ci_isfuncdecl(&mut cur, Some(&l), cl, 0, cino) {
                amount = cino.param;
                break;
            }
            if ends_in(&l, ";", hash) {
                if cur.lnum > 0 {
                    let pl = self.cline(cur.lnum - 1);
                    if ends_in(&pl, ",", hash)
                        || (!pl.is_empty() && pl.as_bytes().last() == Some(&b'\\'))
                    {
                        break;
                    }
                }
                l = self.cline(cur.lnum);
            }
            let lcur = l.clone();
            self.ci_find_last_paren(&mut cur, &lcur, b'(', b')', hash);
            if let Some(tp) = self.ci_find_match_paren(&mut cur, cino.maxparen, cino) {
                cur = tp;
            }
            amount = self.indent_at(cur.lnum);
            break;
        }
        if is_comment(tb, 0) {
            amount += cino.comment;
        }
        if target > 0 {
            let prev = self.cline(target - 1);
            let pb = prev.as_bytes();
            if !prev.is_empty() && pb.last() == Some(&b'\\') {
                let ca = self.ci_get_equal_amount(target - 1, cino);
                if ca > 0 {
                    amount = ca;
                } else if ca == 0 {
                    amount += ind_continuation;
                }
            }
        }
        amount.max(0)
    }
}

fn copy_opt_part(opt: &[u8], pi: &mut usize) -> String {
    let mut out = Vec::new();
    if at(opt, *pi) == b'.' {
        out.push(b'.');
        *pi += 1;
    }
    while *pi < opt.len() && opt[*pi] != b',' {
        if opt[*pi] == b'\\' && at(opt, *pi + 1) == b',' {
            *pi += 1;
        }
        out.push(opt[*pi]);
        *pi += 1;
    }
    if *pi < opt.len() && opt[*pi] != b',' {
        *pi += 1;
    }
    if at(opt, *pi) == b',' {
        *pi += 1;
    }
    while at(opt, *pi) == b' ' {
        *pi += 1;
    }
    String::from_utf8_lossy(&out).to_string()
}

fn prefix_match(line: &str, pat: &str, n: usize) -> bool {
    let lb = line.as_bytes();
    let pb = pat.as_bytes();
    if n == 0 {
        return true;
    }
    if pb.len() >= n {
        lb.len() >= n && lb[..n] == pb[..n]
    } else {
        lb.len() == pb.len() && lb == pb
    }
}

fn str_size(e: &Editor, s: &str) -> i64 {
    e.str_cells(s, 0) as i64
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn c_indent_helpers_match_the_source() {
        assert_eq!(islabel_skip(b"foo: x", 0, 0), Some(4));
        assert_eq!(islabel_skip(b"foo:: x", 0, 0), None);
        assert!(is_case_s("case 1: x", false, 0));
        assert!(!is_case_s("case \"x\": y", true, 0));
        assert!(is_case_s("  default: x", false, 0));
        assert_eq!(after_label("case 1: a = b;", 0), Some(8));
        assert_eq!(after_label("a::b", 0), None);
        assert_eq!(is_terminated("x;", 0, false, true), b';');
        assert_eq!(is_terminated("x,", 0, false, true), b',');
        assert_eq!(is_terminated("x,", 0, false, false), 0);
        assert_eq!(is_terminated("} else", 0, false, false), 0);
        assert!(ends_in("x = 1, // c", ",", 0));
        assert!(!ends_in("x = \",\"", ",", 0));
        assert!(isinit_s("typedef enum { a } E;", 0));
        assert!(isinit_s("static struct S s = {", 0));
        assert!(!isinit_s("int x = 1;", 0));
        assert!(!is_compound_init(b"x = &y", 0, 0));
        assert!(is_compound_init(b"x = (1", 0, 0));
        assert!(is_compound_init(b"x = (1)", 0, 0));
        assert!(is_compound_init(b"x = (a + b) /* c", 0, 0));
        assert_eq!(after_label("case 'a': x", 0), Some(10));
        assert_eq!(after_label("a: case 1: x", 0), Some(11));
        assert_eq!(skip_string(b"\"a\"x", 0), 3);
        assert_eq!(skip_string(b"'a'x", 0), 3);
        assert!(has_js_key("key: 1", 0));
        assert!(has_js_key("'key': 1", 0));
        assert!(!has_js_key("a::b", 0));
        assert!(is_pos_in_string("\"abc\"", 2));
        assert!(!is_pos_in_string("x \"abc\"", 0));
        let mut off = 7;
        assert!(Editor::ci_is_if_for_while_before_offset(
            "x = if (a)",
            &mut off
        ));
        assert_eq!(off, 4);
        let mut off = 10;
        assert!(Editor::ci_is_if_for_while_before_offset(
            "x = while (a)",
            &mut off
        ));
        assert_eq!(off, 4);
        let opt = b"s1:/*,mb:*,ex:*/";
        let mut i = 0;
        assert_eq!(copy_opt_part(opt, &mut i), "s1:/*");
        assert_eq!(copy_opt_part(opt, &mut i), "mb:*");
        let opt = b".a\\,b,  c";
        let mut i = 0;
        assert_eq!(copy_opt_part(opt, &mut i), ".a,b");
        assert_eq!(copy_opt_part(opt, &mut i), "c");
        assert!(prefix_match("/* a", "/*", 2));
        assert!(!prefix_match("// a", "/*", 2));
        assert!(prefix_match("abc", "", 0));
        assert!(prefix_match("x", "x", 5));
        assert!(!prefix_match("xy", "x", 5));
    }
}
