//! 'smartindent': `may_do_si` and `ins_try_si` of `indent.c`, `cin_is_cinword` of `indent_c.c` and the smart indent part of
//! `open_line` of `change.c` (`open_line_si`). The flags `Ins.did_si`, `Ins.can_si` and `Ins.can_si_back` are [`Si`].

use super::Editor;
use super::insshift::Indent;
use super::replace::Replace;

/// `Ins.did_si`, `Ins.can_si`, `Ins.can_si_back`: what `open_line` (or `cc`) left for the char typed next.
#[derive(Clone, Copy, Default, Debug)]
pub(super) struct Si {
    /// `did_si`: the new line got one 'shiftwidth' more; a `{` typed first keeps it.
    pub did: bool,
    /// `can_si`: a `}` or `#` typed in the indent changes it.
    pub can: bool,
    /// `can_si_back`: a `{` typed first after `O` takes a 'shiftwidth' away.
    pub can_back: bool,
}

fn white(b: u8) -> bool {
    b == b' ' || b == b'\t'
}

impl Editor {
    /// `may_do_si`: 'smartindent' without 'cindent' and 'indentexpr'.
    pub(super) fn may_do_si(&self) -> bool {
        let o = &self.buf.opts;
        o.smartindent && !o.cindent && o.indentexpr.is_empty() && !o.paste
    }

    /// `get_sw_value`: 'shiftwidth', else the tab stop at column 0.
    pub(super) fn sw_value(&self) -> usize {
        let o = &self.buf.opts;
        if o.shiftwidth != 0 {
            o.shiftwidth
        } else {
            o.vts_array.first().copied().unwrap_or(o.tabstop)
        }
    }

    /// `cin_is_cinword`: `line` starts with a word of 'cinwords'.
    pub(super) fn cin_is_cinword(&self, line: &str) -> bool {
        let lead = line.len() - line.trim_start_matches([' ', '\t']).len();
        let b = &line.as_bytes()[lead..];
        let wordc = |c: u8| super::wordclass::iswordc(char::from(c), &self.buf.opts.kw);
        let cinw = self.buf.opts.cinwords.clone();
        let mut rest = cinw.as_str();
        while !rest.is_empty() {
            let w = super::script::filesearch::copy_option_part(&mut rest, ",");
            let len = w.len();
            if b.len() >= len && &b[..len] == w.as_bytes() {
                let after = b.get(len).copied().unwrap_or(0);
                // (An empty word looks at the char before the line: a blank of the indent.)
                let before = if len > 0 {
                    b[len - 1]
                } else if lead > 0 {
                    b' '
                } else {
                    b'a'
                };
                if !wordc(after) || !wordc(before) {
                    return true;
                }
            }
        }
        false
    }

    /// The indent of the line a `findmatch()` of `initc` from byte `col` of `line` finds (`'\0'`: the bracket there).
    fn si_match(&self, line: usize, col: usize, initc: char) -> Option<(usize, usize)> {
        let cpo = &self.buf.opts.cpoptions;
        self.findmatchlimit(
            line,
            col,
            initc,
            0,
            (cpo.contains('%'), cpo.contains('M')),
            &self.buf.opts.matchpairs,
        )
        .map(|(l, c, _)| (l, c))
    }

    /// The `do_si` part of `open_line`: `saved` is the line (up to the cursor when it is split), `first` the first non-blank
    /// that goes to the new line (`None` for `o`, `O` and Virtual Replace mode), `trunc_line` the `did_ai` of `FORWARD`.
    /// Sets `did_si` and `can_si_back`, returns the indent and `no_si`.
    #[allow(clippy::too_many_arguments)]
    pub(super) fn open_line_si(
        &mut self,
        line_no: usize,
        saved: &str,
        forward: bool,
        do_com: bool,
        first: Option<u8>,
        mut newindent: usize,
        trunc_line: bool,
    ) -> (usize, bool) {
        let mut no_si = false;
        if trunc_line || saved.is_empty() || first == Some(b'{') {
            return (newindent, no_si);
        }
        let lead = |e: &Self, s: &str| {
            if do_com {
                e.get_leader_len(s, false, true).len
            } else {
                0
            }
        };
        let mut lnum = line_no;
        let mut ptr = saved.to_string();
        let lead_len = lead(self, &ptr);
        if forward {
            if lead_len == 0 && ptr.starts_with('#') {
                while ptr.starts_with('#') && lnum > 0 {
                    lnum -= 1;
                    ptr = self.cline(lnum);
                }
                newindent = self.get_indent_lnum(lnum);
            }
            if lead(self, &ptr) > 0 {
                let b = ptr.as_bytes();
                let mut p = b.iter().take_while(|&&c| white(c)).count();
                if b.get(p) == Some(&b'/') && b.get(p + 1) == Some(&b'*') {
                    p += 1;
                }
                if b.get(p) == Some(&b'*') {
                    // A comment that ends on this line: line up with the line where it started.
                    let mut line = ptr.clone();
                    p += 1;
                    while p < line.len() {
                        let lb = line.as_bytes();
                        if lb[p] == b'/' && lb[p - 1] == b'*' {
                            if let Some((l, _)) = self.si_match(lnum, p, '\0') {
                                newindent = self.get_indent_lnum(l);
                                break;
                            }
                            line = self.cline(lnum);
                        }
                        p += 1;
                    }
                }
            } else {
                // Not a comment line: the last non-blank.
                let b = ptr.as_bytes();
                let mut p = b.len().saturating_sub(1);
                while p > 0 && white(b[p]) {
                    p -= 1;
                }
                let last_char = b.get(p).copied().unwrap_or(0);
                if last_char == b'{' || last_char == b';' {
                    p = p.saturating_sub(1);
                    while p > 0 && white(b[p]) {
                        p -= 1;
                    }
                }
                if b.get(p) == Some(&b')')
                    && let Some((l, _)) = self.si_match(lnum, p, '(')
                {
                    newindent = self.get_indent_lnum(l);
                    ptr = self.cline(l);
                }
                if last_char == b'{' {
                    self.si.did = true;
                    no_si = true;
                } else if last_char != b';' && last_char != b'}' && self.cin_is_cinword(&ptr) {
                    self.si.did = true;
                }
            }
        } else {
            if lead_len == 0 && ptr.starts_with('#') {
                let mut was_backslashed = false;
                while (ptr.starts_with('#') || was_backslashed) && lnum + 1 < self.line_count() {
                    was_backslashed = ptr.ends_with('\\');
                    lnum += 1;
                    ptr = self.cline(lnum);
                }
                newindent = if was_backslashed {
                    0
                } else {
                    self.get_indent_lnum(lnum)
                };
            }
            if ptr.trim_start_matches([' ', '\t']).starts_with('}') {
                self.si.did = true;
            } else {
                self.si.can_back = true;
            }
        }
        (newindent, no_si)
    }

    /// `open_line` with 'copyindent' and an indent: 'preserveindent' is on until `open_line` ends, so that the C indenting
    /// after it keeps the copied indent (change.c). Returns the value to put back.
    pub(super) fn copyindent_pi(&mut self, indent_len: usize) -> bool {
        let saved = self.buf.opts.preserveindent;
        if self.buf.opts.copyindent && indent_len > 0 {
            self.buf.opts.preserveindent = true;
        }
        saved
    }

    /// The start of `open_line`: `Ins.did_si` goes; with 'autoindent' or 'smartindent' the indent of `saved` (the line, up to the
    /// cursor when it is split), `second` when it has none (not with `OPENLINE_COM_LIST`), then the smart indent of `do_si`.
    /// Returns the indent, `do_si` and `no_si` (what `open_line` checks at its end: `did_si` goes then).
    #[allow(clippy::too_many_arguments)]
    pub(super) fn open_line_indent(
        &mut self,
        line_no: usize,
        saved: &str,
        forward: bool,
        do_com: bool,
        first: Option<u8>,
        trunc_line: bool,
        second: usize,
        com_list: bool,
    ) -> (usize, bool, bool) {
        let do_si = self.may_do_si();
        self.si.did = false;
        let (mut newindent, mut no_si) = (0, false);
        if self.buf.opts.autoindent || do_si {
            let blanks = saved.len() - saved.trim_start_matches([' ', '\t']).len();
            newindent = self.buf.opts.indent_width(&saved[..blanks]);
            if newindent == 0 && !com_list {
                newindent = second;
            }
            if do_si {
                (newindent, no_si) = self.open_line_si(
                    line_no, saved, forward, do_com, first, newindent, trunc_line,
                );
                self.si.can = true;
            }
        }
        (newindent, do_si, no_si)
    }

    /// `ins_try_si`: a `{`, `}` or `#` typed after `open_line` changes the indent (`si`: the flags before the key).
    pub(super) fn ins_try_si(&mut self, c: char, si: Si) {
        let (line, col) = (self.win.line, self.win.col);
        if ((si.did || si.can_back) && c == '{') || (si.can && c == '}' && self.inindent()) {
            let byte = self.line_byte(line, col);
            if c == '}'
                && let Some((l, mcol)) = self.si_match(line, byte, '{')
            {
                // Line up with the line of the `{`, or of the `(` of a `)` just before it.
                let ptr = self.cline(l);
                let b = ptr.as_bytes();
                let mut i = mcol;
                if i > 0 {
                    loop {
                        i -= 1;
                        if i == 0 || !white(b[i]) {
                            break;
                        }
                    }
                }
                let mut at = l;
                if b.get(i) == Some(&b')')
                    && let Some((l2, _)) = self.si_match(l, i, '(')
                {
                    at = l2;
                }
                let ind = self.get_indent_lnum(at);
                if self.replacing == Some(Replace::Virtual) {
                    self.change_indent(Indent::Set(ind), false);
                } else {
                    self.set_indent_changed(ind);
                }
            } else if col > 0 {
                // A `{` after `O` takes the indent back, not below the line above.
                let mut temp = true;
                if c == '{' && si.can_back && line > 0 {
                    let i = self.get_indent_lnum(line);
                    let mut l = line;
                    while l > 0 {
                        l -= 1;
                        let t = self.cline(l);
                        let p = t.trim_start_matches([' ', '\t']);
                        if !p.starts_with('#') && !p.is_empty() {
                            break;
                        }
                    }
                    if self.get_indent_lnum(l) >= i {
                        temp = false;
                    }
                }
                if temp {
                    let count = self.get_indent_lnum(line);
                    let w = self.buf.opts.shift_indent(count, false, 1, false);
                    self.set_indent_changed(w);
                }
            }
        }
        // set indent of '#' always to 0
        if self.win.col > 0 && si.can && c == '#' && self.inindent() {
            self.old_indent = Some(self.get_indent_lnum(self.win.line));
            self.set_indent_changed(0);
        }
    }

    /// `set_indent(size, SIN_CHANGED)`: the cursor goes to the end of the new indent.
    fn set_indent_changed(&mut self, width: usize) {
        let l = self.win.line;
        let old = self.indent_of(l);
        let new = self.buf.opts.indent_from(&old, width);
        if old == new {
            return;
        }
        let start = self.buf.doc.text().line_to_offset(l);
        self.edit_replace(start..start + old.len(), &new);
        self.adjust_saved_cursor_indent(l, old.len(), new.len());
        self.win.col = new.chars().count();
    }
}
