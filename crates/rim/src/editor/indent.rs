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
                n = n
                    .saturating_mul(10)
                    .saturating_add(i64::from(d - b'0'))
                    .min(i64::from(i32::MAX));
                p += 1;
            }
            let mut fraction: i64 = 0;
            let mut divider: i64 = 0;
            if b.get(p) == Some(&b'.') {
                p += 1;
                while b.get(p).is_some_and(u8::is_ascii_digit) {
                    fraction = fraction
                        .saturating_mul(10)
                        .saturating_add(i64::from(b[p] - b'0'))
                        .min(i64::from(i32::MAX));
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
                        && b.get(j + 1..j + 1 + delim_len)
                            == Some(&b[delim_start..delim_start + delim_len])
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
    if i >= b.len() {
        b.len().saturating_sub(1)
    } else {
        i
    }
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

fn isword_b(b: u8) -> bool {
    b.is_ascii_alphanumeric() || b == b'_'
}

/// `cin_is_cinword`: `line` starts with a word of `'cinwords'`.
#[allow(dead_code)]
fn cin_is_cinword(b: &[u8], cinwords: &str) -> bool {
    let i = skip_white(b, 0);
    for w in cinwords.split(',').filter(|w| !w.is_empty()) {
        let wb = w.as_bytes();
        if b[i..].starts_with(wb)
            && (b.get(i + wb.len()).is_none_or(|&c| !isword_b(c))
                || i == 0
                || !isword_b(b[i.saturating_sub(1)]))
        {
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
        let ep = if self.buf.opts.local_equalprg.is_empty() {
            self.global_opts.equalprg.clone()
        } else {
            self.buf.opts.local_equalprg.clone()
        };
        if !ep.is_empty() {
            let range = LineRange {
                first: Addr {
                    base: Base::Line(a.0 + 1),
                    offset: 0,
                },
                last: Some(Addr {
                    base: Base::Line(end_line + 1),
                    offset: 0,
                }),
                semi: false,
            };
            let _ = self.filter(Some(&range), &ep);
            return;
        }
        let how = if !self.buf.opts.indentexpr.is_empty() {
            How::Expr
        } else {
            How::C
        };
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
        let (sb, eb) = (
            self.line_byte(a.0, a.1.min(self.line_chars(a.0))),
            self.line_byte(b.0, b.1.min(self.line_chars(b.0))),
        );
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
            let blank = self
                .buf
                .doc
                .text()
                .line(l)
                .trim_start_matches([' ', '\t'])
                .is_empty();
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
            self.first_non_blank(start)
                .min(self.line_chars(start).saturating_sub(1))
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

    /// `parse_cino` cached per buffer, recomputed when `'cinoptions'`, `'shiftwidth'` or `'tabstop'` change.
    pub(super) fn cino(&mut self) -> CIndent {
        let key = (
            self.buf.opts.cinoptions.clone(),
            self.buf.opts.shiftwidth,
            self.buf.opts.tabstop,
        );
        if let Some((c, s, t, v)) = &self.buf.cino
            && (c.as_str(), *s, *t) == (key.0.as_str(), key.1, key.2)
        {
            return v.clone();
        }
        let v = self.buf.opts.parse_cino();
        self.buf.cino = Some((key.0, key.1, key.2, v.clone()));
        v
    }

    /// `get_c_indent`: the indent of the cursor line (`indent_c.c`).
    fn get_c_indent(&mut self) -> i64 {
        let cino = self.cino();
        self.get_c_indent_port(&cino)
    }

    /// `cindent_on`: C indenting by `get_c_indent` or `'indentexpr'` is on (never with 'paste').
    pub(super) fn cindent_on(&self) -> bool {
        !self.buf.opts.paste && (self.buf.opts.cindent || !self.buf.opts.indentexpr.is_empty())
    }

    /// `fixthisline`: set the indent of the cursor line to the one `get_the_indent` gives; an empty line keeps `did_ai`.
    fn fixthisline(&mut self, how: How) {
        let amount = self.indent_how(how);
        if amount < 0 {
            return;
        }
        self.change_indent(super::insshift::Indent::Set(amount as usize), false);
        if self.linewhite(self.win.line as i64) {
            self.auto_indent = Some(self.win.line);
        }
    }

    /// `do_c_expr_indent`: reindent the cursor line with `'indentexpr'` or `get_c_indent`.
    pub(super) fn do_c_expr_indent(&mut self) {
        if !self.buf.opts.indentexpr.is_empty() {
            self.fixthisline(How::Expr);
        } else {
            self.fixthisline(How::C);
        }
    }

    /// `cindent(lnum)`: the indent `get_c_indent` gives line `line` (0-based), -1 out of the buffer.
    pub(super) fn cindent_at(&mut self, line: i64) -> i64 {
        if line < 0 || line >= self.line_count() as i64 {
            return -1;
        }
        let save = self.win.line;
        self.win.line = line as usize;
        let amount = self.get_c_indent();
        self.win.line = save;
        amount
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
        // `eval_expr_option_number`: errors are not shown unless 'debug' asks for them.
        self.scripts.emsg_off += 1;
        let indent = match self.eval0(&expr).0 {
            Ok(v) => match self.to_int(&v) {
                Ok(n) => (n as i32) as i64,
                Err(m) => {
                    self.error(m);
                    -1
                }
            },
            Err(m) => {
                self.error(m);
                -1
            }
        };
        self.scripts.emsg_off -= 1;
        // A thrown error is reported here unless 'debug' has `throw` inside a `:try`.
        if self.scripts.did_throw
            && (!self.buf.opts.debug.contains('t') || self.scripts.trylevel == 0)
        {
            self.handle_did_throw();
            self.scripts.did_throw = false;
        }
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
        if indent < 0 {
            self.get_indent_lnum(self.win.line) as i64
        } else {
            indent
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parse_cino_reads_every_letter() {
        let mut o = Options::default();
        o.shiftwidth = 4;
        o.cinoptions = ">2,e1,n1,f2,{1,}2,^1,L3,:2,=3,b1,p5,t6,/7,c8,C2,i9,+1,(3,u2,U1,W1,w1,m1,M1,)9,*2,g2,h2,j1,J1,l1,#1,N1,k1,E1,P1".into();
        let c = o.parse_cino();
        assert_eq!(
            (
                c.level,
                c.open_imag,
                c.no_brace,
                c.first_open,
                c.open_extra,
                c.close_extra,
                c.open_left_imag
            ),
            (2, 1, 1, 2, 1, 2, 1)
        );
        assert_eq!(
            (
                c.jump_label,
                c.case,
                c.case_code,
                c.case_break,
                c.param,
                c.func_type,
                c.comment,
                c.in_comment,
                c.in_comment2
            ),
            (3, 2, 3, 1, 5, 6, 7, 8, 2)
        );
        assert_eq!(
            (
                c.cpp_baseclass,
                c.continuation,
                c.unclosed,
                c.unclosed2,
                c.unclosed_noignore,
                c.unclosed_wrapped,
                c.unclosed_whiteok
            ),
            (9, 1, 3, 2, 1, 1, 1)
        );
        assert_eq!(
            (
                c.matching_paren,
                c.paren_prev,
                c.maxparen,
                c.maxcomment,
                c.scopedecl,
                c.scopedecl_code
            ),
            (1, 1, 9, 2, 2, 2)
        );
        assert_eq!(
            (
                c.java,
                c.js,
                c.keep_case_label,
                c.hash_comment,
                c.cpp_namespace,
                c.if_for_while,
                c.cpp_extern_c,
                c.pragma
            ),
            (1, 1, 1, 1, 1, 1, 1, 1)
        );
        o.cinoptions = ">2s,(1s,u-1s".into();
        let c = o.parse_cino();
        assert_eq!(
            (c.level, c.unclosed, c.unclosed2, c.maxparen),
            (8, 4, -4, 20)
        );
        o.cinoptions = ">2.5s".into();
        let c = o.parse_cino();
        assert_eq!(c.level, 10);
    }
}
