//! The `=` operator (`op_reindent` of `indent.c`), `'equalprg'` and `get_expr_indent` of `indent.c`.

use super::ex::{Addr, Base, LineRange};
use super::options::Options;
use super::{Editor, Kind, Pos};

/// The parsed `'cinoptions'` (`b_ind_*` of Neovim's `buf_T`; `parse_cino` of `indent_c.c`).
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct CIndent {
    pub level: i64,
    pub open_imag: i64,
    pub no_brace: i64,
    pub first_open: i64,
    pub open_extra: i64,
    pub close_extra: i64,
    pub open_left_imag: i64,
    pub jump_label: i64,
    pub case: i64,
    pub case_code: i64,
    pub case_break: i64,
    pub scopedecl: i64,
    pub scopedecl_code: i64,
    pub param: i64,
    pub func_type: i64,
    pub cpp_baseclass: i64,
    pub continuation: i64,
    pub unclosed: i64,
    pub unclosed2: i64,
    pub unclosed_noignore: i64,
    pub unclosed_wrapped: i64,
    pub unclosed_whiteok: i64,
    pub matching_paren: i64,
    pub paren_prev: i64,
    pub comment: i64,
    pub in_comment: i64,
    pub in_comment2: i64,
    pub maxparen: i64,
    pub maxcomment: i64,
    pub java: i64,
    pub js: i64,
    pub keep_case_label: i64,
    pub cpp_namespace: i64,
    pub if_for_while: i64,
    pub hash_comment: i64,
    pub cpp_extern_c: i64,
    pub pragma: i64,
}

impl Options {
    /// `parse_cino`: the values of `'cinoptions'`, the defaults of `sw = get_sw_value(buf)`.
    pub(super) fn parse_cino(&self) -> CIndent {
        let sw = self.sw_value() as i64;
        let mut c = CIndent {
            level: sw,
            open_imag: 0,
            no_brace: 0,
            first_open: 0,
            open_extra: 0,
            close_extra: 0,
            open_left_imag: 0,
            jump_label: -1,
            case: sw,
            case_code: sw,
            case_break: 0,
            scopedecl: sw,
            scopedecl_code: sw,
            param: sw,
            func_type: sw,
            cpp_baseclass: sw,
            continuation: sw,
            unclosed: sw * 2,
            unclosed2: sw,
            unclosed_noignore: 0,
            unclosed_wrapped: 0,
            unclosed_whiteok: 0,
            matching_paren: 0,
            paren_prev: 0,
            comment: 0,
            in_comment: 3,
            in_comment2: 0,
            maxparen: 20,
            maxcomment: 70,
            java: 0,
            js: 0,
            keep_case_label: 0,
            cpp_namespace: 0,
            if_for_while: 0,
            hash_comment: 0,
            cpp_extern_c: 0,
            pragma: 0,
        };
        let b = self.cinoptions.as_bytes();
        let mut p = 0usize;
        while p < b.len() {
            let opt = b[p];
            p += 1;
            let neg = b.get(p) == Some(&b'-');
            if neg {
                p += 1;
            }
            let digits_start = p;
            let mut n: i64 = 0;
            while let Some(&d) = b.get(p) {
                if !d.is_ascii_digit() {
                    break;
                }
                n = n.saturating_mul(10).saturating_add(i64::from(d - b'0')).min(i64::from(i32::MAX));
                p += 1;
            }
            let mut fraction: i64 = 0;
            let mut divider: i64 = 0;
            if b.get(p) == Some(&b'.') {
                p += 1;
                while b.get(p).is_some_and(u8::is_ascii_digit) {
                    fraction = fraction.saturating_mul(10).saturating_add(i64::from(b[p] - b'0')).min(i64::from(i32::MAX));
                    p += 1;
                    divider = if divider != 0 { divider * 10 } else { 10 };
                }
            }
            if b.get(p) == Some(&b's') {
                if p == digits_start {
                    n = sw;
                } else {
                    n *= sw;
                    if divider != 0 {
                        n += (sw * fraction + divider / 2) / divider;
                    }
                }
                p += 1;
            }
            if neg {
                n = -n;
            }
            let n = n.clamp(i64::from(i32::MIN), i64::from(i32::MAX));
            match opt {
                b'>' => c.level = n,
                b'e' => c.open_imag = n,
                b'n' => c.no_brace = n,
                b'f' => c.first_open = n,
                b'{' => c.open_extra = n,
                b'}' => c.close_extra = n,
                b'^' => c.open_left_imag = n,
                b'L' => c.jump_label = n,
                b':' => c.case = n,
                b'=' => c.case_code = n,
                b'b' => c.case_break = n,
                b'p' => c.param = n,
                b't' => c.func_type = n,
                b'/' => c.comment = n,
                b'c' => c.in_comment = n,
                b'C' => c.in_comment2 = n,
                b'i' => c.cpp_baseclass = n,
                b'+' => c.continuation = n,
                b'(' => c.unclosed = n,
                b'u' => c.unclosed2 = n,
                b'U' => c.unclosed_noignore = n,
                b'W' => c.unclosed_wrapped = n,
                b'w' => c.unclosed_whiteok = n,
                b'm' => c.matching_paren = n,
                b'M' => c.paren_prev = n,
                b')' => c.maxparen = n,
                b'*' => c.maxcomment = n,
                b'g' => c.scopedecl = n,
                b'h' => c.scopedecl_code = n,
                b'j' => c.java = n,
                b'J' => c.js = n,
                b'l' => c.keep_case_label = n,
                b'#' => c.hash_comment = n,
                b'N' => c.cpp_namespace = n,
                b'k' => c.if_for_while = n,
                b'E' => c.cpp_extern_c = n,
                b'P' => c.pragma = n,
                _ => {}
            }
            if b.get(p) == Some(&b',') {
                p += 1;
            }
        }
        c
    }
}

/// Skip white space (spaces and tabs) in a byte string from `i`.
fn skip_white(b: &[u8], mut i: usize) -> usize {
    while matches!(b.get(i), Some(b' ' | b'\t')) {
        i += 1;
    }
    i
}

/// `skip_string`: the index of the last byte of a string, character or raw string at `i` (`i` when none); the C pointer
/// convention, so a caller that advances past the result skips the whole literal.
fn skip_string(b: &[u8], mut i: usize) -> usize {
    loop {
        if b.get(i) == Some(&b'\'') {
            if b.get(i + 1).is_none() {
                break;
            }
            let mut j = i + 2;
            if b.get(i + 1) == Some(&b'\\') && b.get(i + 2).is_some() {
                j += 1;
                while b.get(j - 1).is_some_and(u8::is_ascii_digit) {
                    j += 1;
                }
            }
            if b.get(j - 1).is_some() && b.get(j) == Some(&b'\'') {
                i = j;
                i += 1;
                continue;
            }
        } else if b.get(i) == Some(&b'"') {
            i += 1;
            while let Some(&c) = b.get(i) {
                if c == b'\\' && b.get(i + 1).is_some() {
                    i += 2;
                } else if c == b'"' {
                    break;
                } else {
                    i += 1;
                }
            }
            if b.get(i) == Some(&b'"') {
                i += 1;
                continue;
            }
        } else if b.get(i) == Some(&b'R') && b.get(i + 1) == Some(&b'"') {
            let delim_start = i + 2;
            if let Some(rel) = b[delim_start..].iter().position(|&c| c == b'(') {
                let delim_len = rel;
                let mut j = delim_start + rel + 1;
                while j < b.len() {
                    if b[j] == b')'
                        && b.get(j + 1..j + 1 + delim_len) == Some(&b[delim_start..delim_start + delim_len])
                        && b.get(j + delim_len + 1) == Some(&b'"')
                    {
                        i = j + delim_len + 1;
                        break;
                    }
                    j += 1;
                }
            }
            if b.get(i) == Some(&b'"') {
                i += 1;
                continue;
            }
        }
        break;
    }
    if i >= b.len() { b.len().saturating_sub(1) } else { i }
}

/// `is_pos_in_string`: whether byte `col` of `line` is inside a C string.
#[allow(dead_code)]
fn is_pos_in_string(line: &str, col: usize) -> bool {
    let b = line.as_bytes();
    let mut p = 0;
    while p < b.len() && p < col {
        p = skip_string(b, p) + 1;
    }
    p > col
}

/// `cin_skipcomment`: skip white space and C comments from `i` (`hash_comment`: Perl/shell `#` comments).
fn cin_skipcomment(b: &[u8], mut i: usize, hash_comment: i64) -> usize {
    while i < b.len() {
        let prev = i;
        i = skip_white(b, i);
        if hash_comment != 0 && i != prev && b.get(i) == Some(&b'#') {
            return b.len();
        }
        if b.get(i) != Some(&b'/') {
            break;
        }
        i += 1;
        if b.get(i) == Some(&b'/') {
            return b.len();
        }
        if b.get(i) != Some(&b'*') {
            break;
        }
        i += 1;
        while i < b.len() {
            if b.get(i) == Some(&b'*') && b.get(i + 1) == Some(&b'/') {
                i += 2;
                break;
            }
            i += 1;
        }
    }
    i
}

#[allow(dead_code)]
fn cin_nocode(b: &[u8], i: usize, hash_comment: i64) -> bool {
    cin_skipcomment(b, i, hash_comment) >= b.len()
}

fn cin_iscomment(b: &[u8], i: usize) -> bool {
    b.get(i) == Some(&b'/') && matches!(b.get(i + 1), Some(b'*' | b'/'))
}

fn cin_islinecomment(b: &[u8], i: usize) -> bool {
    b.get(i) == Some(&b'/') && b.get(i + 1) == Some(&b'/')
}

fn isword_b(b: u8) -> bool {
    b.is_ascii_alphanumeric() || b == b'_'
}

/// `cin_is_cinword`: `line` starts with a word of `'cinwords'`.
#[allow(dead_code)]
fn cin_is_cinword(b: &[u8], cinwords: &str) -> bool {
    let i = skip_white(b, 0);
    for w in cinwords.split(',').filter(|w| !w.is_empty()) {
        let wb = w.as_bytes();
        if b[i..].starts_with(wb) && (b.get(i + wb.len()).is_none_or(|&c| !isword_b(c)) || i == 0 || !isword_b(b[i.saturating_sub(1)])) {
            return true;
        }
    }
    false
}

/// `cin_islabel_skip`: if a label starts at `i`, the index after its `:`.
#[allow(dead_code)]
fn cin_islabel_skip(b: &[u8], mut i: usize, hash_comment: i64) -> Option<usize> {
    if !b.get(i).is_some_and(|&c| isword_b(c)) {
        return None;
    }
    while b.get(i).is_some_and(|&c| isword_b(c)) {
        i += 1;
    }
    i = cin_skipcomment(b, i, hash_comment);
    if b.get(i) == Some(&b':') && b.get(i + 1) != Some(&b':') {
        Some(i + 1)
    } else {
        None
    }
}

/// `cin_isdefault`: "default:".
#[allow(dead_code)]
fn cin_isdefault(b: &[u8], i: usize, hash_comment: i64) -> bool {
    b[i..].starts_with(b"default") && {
        let j = cin_skipcomment(b, i + 7, hash_comment);
        b.get(j) == Some(&b':') && b.get(j + 1) != Some(&b':')
    }
}

/// `cin_isscopedecl`: a label of `'cinscopedecls'`.
#[allow(dead_code)]
fn cin_isscopedecl(b: &[u8], i: usize, cinscopedecls: &str, hash_comment: i64) -> bool {
    for w in cinscopedecls.split(',').filter(|w| !w.is_empty()) {
        let wb = w.as_bytes();
        if b[i..].starts_with(wb) {
            let j = cin_skipcomment(b, i + wb.len(), hash_comment);
            if b.get(j) == Some(&b':') && b.get(j + 1) != Some(&b':') {
                return true;
            }
        }
    }
    false
}

/// What `op_reindent` asks for the indent of a line.
#[derive(Clone, Copy, PartialEq, Eq)]
enum How {
    Expr,
    C,
}

impl Editor {
    /// `OP_INDENT` of `do_pending_operator`: `'equalprg'` through the filter (`op_colon`), else `op_reindent`.
    pub(super) fn op_indent_operator(&mut self, a: Pos, b: Pos, kind: Kind) {
        // `op_on_lines`: the operator works on the lines of the area.
        let mut end_line = b.0;
        if kind == Kind::Exclusive && b.1 == 0 && b.0 > a.0 {
            end_line = b.0 - 1;
        }
        let ep = if self.buf.opts.local_equalprg.is_empty() { self.global_opts.equalprg.clone() } else { self.buf.opts.local_equalprg.clone() };
        if !ep.is_empty() {
            let range = LineRange {
                first: Addr { base: Base::Line(a.0 + 1), offset: 0 },
                last: Some(Addr { base: Base::Line(end_line + 1), offset: 0 }),
                semi: false,
            };
            let _ = self.filter(Some(&range), &ep);
            return;
        }
        let how = if !self.buf.opts.indentexpr.is_empty() { How::Expr } else { How::C };
        self.op_reindent(a, b, end_line, how);
    }

    /// `op_reindent`: reindents the lines `start..=end` with `how`.
    fn op_reindent(&mut self, a: Pos, b: Pos, end_line: usize, how: How) {
        if !self.buf.opts.modifiable {
            self.error("E21: Cannot make changes, 'modifiable' is off");
            return;
        }
        let start = a.0;
        let count = end_line + 1 - start;
        // `oap->start` and `oap->end` are byte columns of the lines before the reindent.
        let (sb, eb) = (self.line_byte(a.0, a.1.min(self.line_chars(a.0))), self.line_byte(b.0, b.1.min(self.line_chars(b.0))));
        if !self.u_save_lines(start, end_line) {
            return;
        }
        let (mut first_changed, mut last_changed) = (None, None);
        let tick = self.buf.changedtick;
        self.fold_update_off += 1;
        for l in start..=end_line {
            let i = end_line - l;
            if i > 1 && (i.is_multiple_of(50) || i == count - 1) && count > self.buf.opts.report {
                self.info(format!("{i} lines to indent... "));
            }
            self.win.line = l;
            let blank = self.buf.doc.text().line(l).trim_start_matches([' ', '\t']).is_empty();
            let amount = if blank { 0 } else { self.indent_how(how) };
            if amount >= 0 && self.set_indent_at_line(l, amount as usize) {
                if first_changed.is_none() {
                    first_changed = Some(l);
                }
                last_changed = Some(l);
            }
            self.win.col = 0;
        }
        self.win.line = start;
        self.win.col = if !self.global_opts.startofline && self.win.want_col != usize::MAX {
            self.coladvance(start, self.win.want_col)
        } else {
            self.first_non_blank(start).min(self.line_chars(start).saturating_sub(1))
        };
        self.win.want_set = true;
        if let Some(last) = last_changed {
            let first = first_changed.expect("a changed line");
            let off = self.mark_off(first, 0);
            self.set_dot(off);
            self.buf.changedtick = tick + 1;
            self.fold_changed(first as i64 + 1, last as i64 + 1);
        }
        self.fold_update_off -= 1;
        // `b_op_start` and `b_op_end` are `oap->start` and `oap->end`.
        self.set_op_marks_bytes((a.0, sb), (b.0, eb));
        if count > self.buf.opts.report {
            let plural = if count == 1 { "" } else { "s" };
            self.info(format!("{count} line{plural} indented "));
        }
    }

    fn indent_how(&mut self, how: How) -> i64 {
        match how {
            How::Expr => self.get_expr_indent(),
            How::C => self.get_c_indent(),
        }
    }

    /// `get_c_indent`: the indent of the cursor line. The block, statement, comment and `}` cases of `indent_c.c`
    /// (not yet the other contexts of the C engine: see `docs/reference/limitations.md`).
    fn get_c_indent(&mut self) -> i64 {
        let target = self.win.line;
        let cino = self.buf.opts.parse_cino();
        if target == 0 {
            return 0;
        }
        let text = self.buf.doc.text().clone();
        let line_indent = |l: usize| self.buf.opts.indent_width(&self.indent_of(l)) as i64;
        let mut in_comment = false;
        let mut comment_line = 0usize;
        let mut comment_col = 0usize;
        let mut braces: Vec<usize> = Vec::new();
        for l in 0..target {
            let line = text.line(l);
            let b = line.as_bytes();
            let mut i = 0usize;
            while i < b.len() {
                if in_comment {
                    if b[i] == b'*' && b.get(i + 1) == Some(&b'/') {
                        in_comment = false;
                        i += 2;
                    } else {
                        i += 1;
                    }
                    continue;
                }
                if cin_islinecomment(b, i) {
                    break;
                }
                if b[i] == b'/' && b.get(i + 1) == Some(&b'*') {
                    in_comment = true;
                    comment_line = l;
                    comment_col = self.str_cells(&line[..i], 0);
                    i += 2;
                    continue;
                }
                if cino.hash_comment != 0 && b[i] == b'#' && i > 0 && matches!(b[i - 1], b' ' | b'\t') {
                    break;
                }
                if b[i] == b'\'' || b[i] == b'"' || (b[i] == b'R' && b.get(i + 1) == Some(&b'"')) {
                    let j = skip_string(b, i);
                    i = if j <= i { i + 1 } else { j + 1 };
                    continue;
                }
                if b[i] == b'{' {
                    braces.push(l);
                } else if b[i] == b'}' {
                    braces.pop();
                }
                i += 1;
            }
        }
        let line = text.line(target);
        let b = line.as_bytes();
        let first = skip_white(b, 0);
        let mut amount = if in_comment && comment_line < target {
            comment_col as i64 + if b.get(first) == Some(&b'*') { 1 } else { cino.in_comment }
        } else if b.get(first) == Some(&b'}') {
            braces.last().map_or(0, |&l| line_indent(l))
        } else if let Some(&l) = braces.last() {
            line_indent(l) + cino.level
        } else {
            line_indent(target - 1)
        };
        if cin_iscomment(b, first) {
            amount += cino.comment;
        }
        amount.max(0)
    }

    /// `get_expr_indent`: `'indentexpr'` with `v:lnum` set, in the sandbox when it was set insecurely, with text locked; the cursor
    /// is restored and an error keeps the current indent.
    fn get_expr_indent(&mut self) -> i64 {
        let insecure = self.buf.opts.indentexpr_insecure;
        let expr = self.buf.opts.indentexpr.clone();
        let save = (self.win.line, self.win.col, self.win.coladd);
        let (save_want, save_set) = (self.win.want_col, self.win.want_set);
        self.set_vim_var_nr("lnum", self.win.line as i64 + 1);
        let saved_calls = std::mem::take(&mut self.scripts.calls);
        if insecure {
            self.scripts.sandbox += 1;
        }
        self.scripts.textlock += 1;
        // `eval_to_number`: errors are not shown.
        self.scripts.emsg_skip += 1;
        let indent = match self.eval0(&expr).0 {
            Ok(v) => match self.to_int(&v) {
                Ok(n) => (n as i32) as i64,
                Err(_) => -1,
            },
            Err(_) => -1,
        };
        self.scripts.emsg_skip -= 1;
        self.scripts.textlock -= 1;
        if insecure {
            self.scripts.sandbox -= 1;
        }
        self.scripts.calls = saved_calls;
        // Restore the cursor as Insert mode does, which may leave it past the last char.
        (self.win.line, self.win.col, self.win.coladd) = save;
        (self.win.want_col, self.win.want_set) = (save_want, save_set);
        self.win.line = self.win.line.min(self.line_count() - 1);
        self.win.col = self.win.col.min(self.line_chars(self.win.line));
        if indent < 0 { self.get_indent_lnum(self.win.line) as i64 } else { indent }
    }
}
