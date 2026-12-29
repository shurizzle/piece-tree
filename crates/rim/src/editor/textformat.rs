//! `textformat.c`: automatic formatting of typed text (`internal_format`, `comp_textwidth`, `get_number_indent`) and
//! the part of `change.c` `open_line` they use to break a line with its comment leader.

use super::comments::{option_parts, split_part};
use super::ex::{Addr, Base, LineRange};
use super::replace::Replace;
use super::script::Value;
use super::{Editor, Kind, Mode, Pos, flp, graphemes, render::str_width};

const FMT_FORMAT: u8 = 1;
/// `INSCHAR_DO_COM`.
const FMT_DO_COM: u8 = 2;
/// `INSCHAR_COM_LIST`.
const FMT_COM_LIST: u8 = 4;

fn is_white(c: char) -> bool {
    c == ' ' || c == '\t'
}

fn cell_w(c: char) -> usize {
    let mut b = [0; 4];
    str_width(c.encode_utf8(&mut b))
}

fn char_at(line: &str, col: usize) -> Option<char> {
    let b = graphemes::byte_of(line, col);
    line[b..].chars().next()
}

/// `WHITECHAR`: a blank that is not followed by a composing char (one that joins its cluster).
fn white_char_at(line: &str, col: usize) -> bool {
    let Some(c) = char_at(line, col) else {
        return false;
    };
    if !is_white(c) {
        return false;
    }
    let b = graphemes::byte_of(line, col);
    graphemes::next(line, b) == b + c.len_utf8()
}

impl Editor {
    /// `comp_textwidth`: the width formatted text uses: `'textwidth'`, else the window width less `'wrapmargin'`, the
    /// columns of the gutters and 8 for numbers; `gq` falls back to 79.
    pub(super) fn comp_textwidth(&self, force: bool) -> usize {
        let mut tw = self.buf.opts.textwidth.max(0) as usize;
        let wm = self.buf.opts.wrapmargin;
        if self.buf.opts.textwidth == 0 && wm != 0 {
            let w = if self.win.width == usize::MAX {
                80
            } else {
                self.win.width
            } as i64;
            let mut t = w - wm - self.fdc_count() as i64 - self.win.scwidth as i64;
            if self.win.opts.number || self.win.opts.relativenumber {
                t -= 8;
            }
            tw = t.max(0) as usize;
        }
        if force && tw == 0 {
            // `w_view_width`: the window without its gutters; 80 when no frame was laid out.
            let w = if self.win.width == usize::MAX {
                80
            } else {
                self.win.width
            };
            tw = (w.saturating_sub(1)).min(79);
        }
        tw
    }

    fn nolist_virtcol_at(&self, line: usize, col: usize) -> usize {
        let l = self.buf.doc.text().line(line);
        let b = graphemes::byte_of(&l, col);
        self.str_cells(&l[..b], 0)
    }

    pub(super) fn nolist_virtcol(&self) -> usize {
        self.nolist_virtcol_at(self.win.line, self.win.col)
    }

    /// `insertchar` of the typed char path: formats the line when `'textwidth'` asks for it.
    pub(super) fn format_typed_char(&mut self, c: char) {
        let tw = self.comp_textwidth(false);
        if tw == 0 {
            return;
        }
        let fo_ins_blank = self.has_format_option('b');
        let on_insstart = self.ins_start.is_some_and(|(l, _)| l == self.win.line);
        let ok = !is_white(c)
            && (self.replacing != Some(Replace::Normal) || self.gchar_cursor().is_none())
            && (!on_insstart
                || ((!self.has_format_option('l') || self.ins_start_textlen <= tw)
                    && (!fo_ins_blank
                        || (self.ins_start_blank_vcol != usize::MAX
                            && self.ins_start_blank_vcol <= tw))));
        if !ok {
            return;
        }
        let virtcol = self.nolist_virtcol() + cell_w(c);
        if virtcol > tw {
            self.internal_format(tw, -1, 0, false, c);
        }
    }

    /// `internal_format`: break the line at the cursor while it is wider than `textwidth`.
    ///
    /// `flags` has `INSCHAR_FORMAT`, `INSCHAR_DO_COM`, `INSCHAR_COM_LIST`; `c` is the char about to be inserted (`'\0'` for
    /// formatting only). `second_indent` is -1 when it is not given (numbered list).
    pub(super) fn internal_format(
        &mut self,
        textwidth: usize,
        mut second_indent: i64,
        flags: u8,
        format_only: bool,
        c: char,
    ) {
        let fo_ins_blank = self.has_format_option('b');
        let fo_multibyte = self.has_format_option('m');
        let fo_rigor_tw = self.has_format_option(']');
        let fo_white_par = self.has_format_option('w');
        let mut first_line = true;
        let mut no_leader = false;
        let mut do_comments = flags & FMT_DO_COM != 0;
        let mut old_indent = self.old_indent.unwrap_or(0) as i64;
        let mut redraw = false;
        // Without 'autoindent' a blank under the cursor must not be deleted: Neovim swaps it for an 'x' while it breaks the line.
        let x_cursor = !self.buf.opts.autoindent
            && self.replacing != Some(Replace::Virtual)
            && char_at(&self.buf.doc.text().line(self.win.line), self.win.col)
                .is_some_and(is_white);

        while !self.interrupted {
            let line = self.buf.doc.text().line(self.win.line).into_owned();
            let cur = if x_cursor {
                Some('x')
            } else {
                char_at(&line, self.win.col)
            };
            let ch = if c != '\0' { c } else { cur.unwrap_or('\0') };
            let virtcol = self.nolist_virtcol() + if ch == '\0' { 0 } else { cell_w(ch) };
            if virtcol <= textwidth {
                break;
            }

            if no_leader {
                do_comments = false;
            } else if flags & FMT_FORMAT == 0 && self.has_format_option('c') {
                do_comments = true;
            }

            // Don't break until after the comment leader.
            let leader = if do_comments {
                self.get_leader_len(&line, false, true)
            } else {
                super::comments::Leader {
                    len: 0,
                    flags: None,
                }
            };
            let leader_bytes = leader.len;
            let leader_cols = graphemes::count(&line[..leader_bytes]);
            if leader_bytes == 0 {
                no_leader = true;
            }
            if flags & FMT_FORMAT == 0 && leader_bytes == 0 && !self.has_format_option('t') {
                break;
            }
            let startcol = self.win.col;
            if startcol == 0 {
                break;
            }

            // Column of the 'textwidth' border.
            let wantcol = self.coladvance_ins(self.win.line, textwidth);

            self.win.col = startcol;
            let mut foundcol = 0usize;
            let mut end_foundcol = 0usize;
            let mut skip_pos = 0usize;
            let whitepar = || fo_white_par;
            loop {
                let cond = (!fo_ins_blank && !self.has_format_option('v'))
                    || flags & FMT_FORMAT != 0
                    || self.ins_start.is_none_or(|(l, _)| l != self.win.line)
                    || self.win.col >= self.ins_start.unwrap_or((0, 0)).1;
                if !cond {
                    break;
                }
                let line = self.buf.doc.text().line(self.win.line).into_owned();
                let cc = if self.win.col == startcol && c != '\0' {
                    c
                } else if x_cursor && self.win.col == startcol {
                    'x'
                } else {
                    char_at(&line, self.win.col).unwrap_or('\0')
                };
                if is_white(cc) {
                    let end_col = self.win.col;
                    let mut wcc = 0;
                    let mut cc = cc;
                    while self.win.col > 0 && is_white(cc) {
                        self.win.col -= 1;
                        cc = char_at(&line, self.win.col).unwrap_or('\0');
                        if wcc < 2 {
                            wcc += 1;
                        }
                    }
                    if self.win.col == 0 && is_white(cc) {
                        break;
                    }
                    // Don't break after a period when 'formatoptions' has 'p' and there are less than two spaces.
                    if self.has_format_option('p') && cc == '.' && wcc < 2 {
                        continue;
                    }
                    if self.win.col < leader_cols {
                        break;
                    }
                    if self.has_format_option('1') {
                        if self.win.col == 0 {
                            break;
                        }
                        if self.win.col <= leader_cols {
                            break;
                        }
                        let col = self.win.col;
                        self.win.col -= 1;
                        let prev = char_at(&line, self.win.col).unwrap_or('\0');
                        if is_white(prev) {
                            continue;
                        }
                        self.win.col = col;
                    }
                    self.win.col += 1;
                    end_foundcol = end_col + 1;
                    foundcol = self.win.col;
                    if self.win.col <= wantcol {
                        break;
                    }
                } else if (cc as u32 >= 0x100 || !utf_allow_break_before(cc as u32)) && fo_multibyte
                {
                    // Break after or before a multi-byte character.
                    if self.win.col != startcol {
                        if self.win.col < leader_cols {
                            break;
                        }
                        let col = self.win.col;
                        self.win.col += 1;
                        let ncc = char_at(&line, self.win.col).unwrap_or('\0');
                        let allow_break = utf_allow_break(cc as u32, ncc as u32);
                        if self.win.col != skip_pos && allow_break {
                            foundcol = self.win.col;
                            end_foundcol = foundcol;
                            if self.win.col <= wantcol {
                                break;
                            }
                        }
                        self.win.col = col;
                    }
                    if self.win.col == 0 {
                        break;
                    }
                    let ncc = cc;
                    let col = self.win.col;
                    self.win.col -= 1;
                    let cc = char_at(&line, self.win.col).unwrap_or('\0');
                    if is_white(cc) {
                        continue;
                    }
                    if self.win.col < leader_cols {
                        break;
                    }
                    self.win.col = col;
                    skip_pos = self.win.col;
                    let allow_break = utf_allow_break(cc as u32, ncc as u32);
                    if allow_break {
                        foundcol = self.win.col;
                        end_foundcol = foundcol;
                    }
                    if self.win.col <= wantcol {
                        let ncc_allow_break = utf_allow_break_before(ncc as u32);
                        if allow_break {
                            break;
                        }
                        if !ncc_allow_break && !fo_rigor_tw {
                            // Enable at most 1 punct hang outside of textwidth.
                            if self.win.col == startcol {
                                end_foundcol = 0;
                                foundcol = 0;
                                break;
                            }
                            let col = self.win.col;
                            self.win.col += 1;
                            let cc = ncc;
                            let ncc = char_at(&line, self.win.col).unwrap_or('\0');
                            let ncc = if ncc != '\0' { ncc } else { c };
                            let allow_break = utf_allow_break(cc as u32, ncc as u32);
                            if allow_break {
                                end_foundcol = if ncc == '\0' { 0 } else { self.win.col };
                                foundcol = end_foundcol;
                                break;
                            }
                            self.win.col = col;
                        }
                    }
                }
                if self.win.col == 0 {
                    break;
                }
                self.win.col -= 1;
            }
            let _ = whitepar;

            let foundcol = foundcol;
            if foundcol == 0 {
                self.win.col = startcol;
                break;
            }
            let vreplace = self.replacing == Some(Replace::Virtual) && !self.formatting;
            if !vreplace {
                // `replace_offset`: how many chars after the break sit on the replace stack above the blanks it removes.
                let lb = self.buf.doc.text().line(self.win.line).into_owned();
                let nchars = self.line_chars(self.win.line);
                let end_byte =
                    graphemes::byte_of(&lb, end_foundcol.saturating_sub(1).min(nchars)) + 1;
                let entry_byte = graphemes::byte_of(&lb, startcol.min(nchars));
                self.replace_offset = entry_byte.saturating_sub(end_byte);
            }
            let _ = (&mut skip_pos, end_foundcol);
            let entry_col = startcol;
            let mut startcol = startcol;

            // Move over the blanks that the break removes, and keep how much text stays on top.
            self.win.col = foundcol;
            loop {
                let line = self.buf.doc.text().line(self.win.line).into_owned();
                match char_at(&line, self.win.col) {
                    Some(cc) if is_white(cc) && (!fo_white_par || self.win.col < startcol) => {
                        self.win.col += 1
                    }
                    _ => break,
                }
            }
            startcol = startcol.saturating_sub(self.win.col);
            let mut saved_text = String::new();
            if vreplace {
                // In Virtual Replace mode the text moving to the next line is saved and the cursor goes back to the
                // insertion point, backspacing over what the break removes.
                let ln = self.buf.doc.text().line(self.win.line).into_owned();
                let nchars = self.line_chars(self.win.line);
                let b_after = graphemes::byte_of(&ln, self.win.col.min(nchars));
                let b_entry = graphemes::byte_of(&ln, entry_col.min(nchars));
                let n = b_entry
                    .saturating_sub(b_after)
                    .min(ln.len().saturating_sub(b_after));
                saved_text = ln[b_after..b_after + n].to_string();
                self.win.col = entry_col;
                if !fo_white_par {
                    while self.win.col > foundcol {
                        self.win.col -= 1;
                        self.replace_do_bs();
                    }
                }
            } else if !fo_white_par {
                self.win.col = foundcol;
            }

            // Split the line, with the comment leader of the top line on the new one.
            let com_list = flags & FMT_COM_LIST != 0;
            let second_open = if com_list { second_indent } else { old_indent };
            let (new_line, _, did_comment) = if vreplace {
                self.vreplace_open_line(do_comments, second_open, com_list)
            } else {
                self.format_open_line(do_comments, fo_white_par, com_list, second_open, foundcol)
            };
            if did_comment {
                no_leader = false;
            }
            if !vreplace {
                self.replace_offset = 0;
            }
            if !com_list {
                old_indent = 0;
                self.old_indent = None;
            }

            if first_line {
                if !com_list {
                    if second_indent < 0 && self.has_format_option('n') {
                        second_indent =
                            self.get_number_indent_ctx(self.win.line.wrapping_sub(1), true);
                    }
                    if second_indent >= 0 {
                        let si = second_indent as usize;
                        if vreplace {
                            self.change_indent(super::insshift::Indent::Set(si), false);
                        } else if leader_bytes > 0 && si > leader_bytes {
                            let padding = si - leader_bytes;
                            let off = self.offset();
                            self.edit_insert(off, &" ".repeat(padding));
                            self.win.col += padding;
                        } else {
                            self.set_indent_at_line(self.win.line, si);
                            self.win.col = graphemes::count(&self.buf.opts.indent(si));
                        }
                    }
                }
                first_line = false;
            }

            if vreplace {
                // In Virtual Replace mode the saved text is typed over the new line after the indent is set.
                for c in saved_text.chars() {
                    self.replace_char(c);
                }
            } else {
                self.win.col = (self.win.col + startcol).min(self.line_chars(self.win.line));
            }
            self.auto_indent = None;
            let _ = new_line;
            redraw = true;
            if !vreplace {
                self.replace_offset = 0;
            }
        }

        if !format_only && redraw {
            // The caller redraws the frame after the key.
        }
    }

    /// `open_line(FORWARD, ...)` in Virtual Replace mode for a wrap: the rest of the line goes on the replace stack, the
    /// new line's indent replaces the next line (or an appended empty one), and the wrapped text is typed over it.
    fn vreplace_open_line(
        &mut self,
        do_comments: bool,
        second_line_indent: i64,
        com_list: bool,
    ) -> (String, usize, bool) {
        let line_no = self.win.line;
        let line = self.buf.doc.text().line(line_no).into_owned();
        let split = graphemes::byte_of(&line, self.win.col);
        let rest = line[split..].to_string();
        let did_ai = self.auto_indent.is_some();
        let (newindent, do_si, no_si) = self.open_line_indent(
            line_no,
            &line[..split],
            true,
            do_comments,
            None,
            did_ai,
            second_line_indent.max(0) as usize,
            com_list,
        );
        let cino = self.cino();
        let line_white = self.linewhite(line_no as i64);
        let do_cindent = self.cindent_on() && self.in_cinkeys(0x101, b' ', line_white, &cino);
        let after_code = self.buf.opts.cindent && do_cindent;
        let (prefix, leader_len, indent_len) = self.comment_prefix(
            line_no,
            &line[..split],
            split,
            newindent,
            do_comments,
            false,
            true,
            after_code,
        );
        let saved_pi = self.copyindent_pi(indent_len);
        // A line break replaces the rest of the line: push it twice (BS over NL expects that) and the rest of the line.
        self.replace_push_nul();
        self.replace_push_nul();
        if !rest.is_empty() {
            self.replace_push(rest.as_bytes());
        }
        let start = self.buf.doc.text().line_to_offset(line_no);
        if !rest.is_empty() {
            self.edit_delete(start + split..start + line.len());
        }
        let has_next = line_no + 1 < self.orig_line_count;
        if has_next {
            if self
                .ins_start
                .is_none_or(|(il, _)| line_no + 1 >= il + self.vr_lines_changed)
            {
                self.u_save_lines(line_no + 1, line_no + 1);
                self.vr_lines_changed += 1;
            }
            (self.win.line, self.win.col) = (line_no + 1, 0);
        } else {
            let at = self.buf.doc.text().line_end(line_no);
            self.marks_split = true;
            self.edit_insert(at, "\n");
            self.marks_split = false;
            (self.win.line, self.win.col) = (line_no + 1, 0);
        }
        // `open_line` starts the next line with just the prefix while cindent picks its indent, then types the prefix over the
        // line that was there.
        let at = self.buf.doc.text().line_to_offset(line_no + 1);
        let old_next = self.buf.doc.text().line(line_no + 1).into_owned();
        self.edit_replace(at..at + old_next.len(), &prefix);
        self.win.col = graphemes::count(&prefix);
        if do_cindent {
            // (`open_line` does the indenting as Insert mode, not Virtual Replace: the replace stack is done after.)
            let saved = self.replacing.take();
            self.do_c_expr_indent();
            self.replacing = saved;
        }
        self.buf.opts.preserveindent = saved_pi;
        let prefix = self.buf.doc.text().line(line_no + 1).into_owned();
        self.edit_replace(at..at + prefix.len(), &old_next);
        self.win.col = 0;
        for c in prefix.chars() {
            self.replace_char(c);
        }
        self.u_clearline();
        // `did_ai` also when a comment leader came ("so truncating blanks works with comments").
        self.auto_indent =
            (self.buf.opts.autoindent || do_si || leader_len > 0).then_some(self.win.line);
        if no_si {
            self.si.did = false;
        }
        (prefix, self.win.col, false)
    }

    /// The comment leader and indent `open_line` puts on a new line: `saved` is the line up to the cursor (`line` for `o`/`O`),
    /// `split` the cursor byte, `newindent` the indent to start with. Returns the prefix, the leader's bytes (without the
    /// indent it lost) and whether a leader was put.
    #[allow(clippy::too_many_arguments)]
    pub(super) fn comment_prefix(
        &mut self,
        line_no: usize,
        saved: &str,
        split: usize,
        mut newindent: usize,
        do_comments: bool,
        backward: bool,
        p_extra: bool,
        after_code: bool,
    ) -> (String, usize, usize) {
        let mut leader_text = String::new();
        let mut extra_space = false;
        let mut newindent_override: Option<usize> = None;
        let mut comment_end: Option<usize> = None;
        let saved0 = saved;
        let mut adjusted: Option<String> = None;
        if do_comments {
            let mut lead = self.get_leader_len(saved0, backward, true);
            if lead.len == 0 && after_code {
                let full = self.cline(line_no);
                let cs = super::findmatch::check_linecomment_str(&full);
                if cs != usize::MAX {
                    let l2 = self.get_leader_len(&full[cs..], false, true);
                    if l2.len != 0 {
                        let before = &full[..cs];
                        let spaces: String = before
                            .chars()
                            .map(|c| if c == ' ' || c == '\t' { c } else { ' ' })
                            .collect();
                        adjusted = Some(format!("{spaces}{}", &full[cs..]));
                        lead.len = l2.len + cs;
                        lead.flags = l2.flags;
                    }
                }
            }
            let saved = adjusted.as_deref().unwrap_or(saved0);
            if lead.len > 0 {
                let com = self.buf.opts.comments.clone();
                let parts = option_parts(&com);
                if let Some(idx) = lead
                    .flags
                    .and_then(|f| parts.iter().position(|(s, _)| *s == f))
                {
                    let flags_part = split_part(&parts[idx].1).0;
                    let mut require_blank = false;
                    let mut lead_repl: Option<String> = None;
                    let mut lead_len = lead.len;
                    let mut off = 0i64;
                    let mut align_right = false;
                    // `off` and the replacement side come from the flags of the part.
                    let mut k = 0;
                    while k < flags_part.len() {
                        let b = flags_part[k];
                        if b == b'r' {
                            align_right = true;
                        } else if b.is_ascii_digit() || b == b'-' {
                            let mut neg = false;
                            if b == b'-' {
                                neg = true;
                                k += 1;
                            }
                            let start = k;
                            while k < flags_part.len() && flags_part[k].is_ascii_digit() {
                                k += 1;
                            }
                            let v: i64 = std::str::from_utf8(&flags_part[start..k])
                                .ok()
                                .and_then(|s| s.parse().ok())
                                .unwrap_or(0);
                            off = if neg { -v } else { v };
                            continue;
                        }
                        k += 1;
                    }
                    let mut f = 0;
                    while f < flags_part.len() {
                        let b = flags_part[f];
                        match b {
                            b'b' => require_blank = true,
                            b's' | b'm' => {
                                if b == b's' && backward {
                                    // `O` above the start of a comment puts no leader.
                                    lead_len = 0;
                                    break;
                                }
                                let middle_idx = if b == b's' { idx + 1 } else { idx };
                                let end_idx = middle_idx + 1;
                                let middle = parts
                                    .get(middle_idx)
                                    .and_then(|(_, p)| split_part(p).1)
                                    .unwrap_or_default();
                                let end = parts
                                    .get(end_idx)
                                    .and_then(|(_, p)| split_part(p).1)
                                    .unwrap_or_default();
                                if b == b's' {
                                    require_blank = false;
                                }
                                let end_s = String::from_utf8_lossy(&end).into_owned();
                                if !end_s.is_empty()
                                    && let Some(p) = saved[lead_len.min(saved.len())..].find(&end_s)
                                {
                                    comment_end = Some(lead_len.min(saved.len()) + p);
                                    lead_len = 0;
                                }
                                if lead_len > 0 {
                                    if b == b's' {
                                        lead_repl =
                                            Some(String::from_utf8_lossy(&middle).into_owned());
                                    }
                                    let last =
                                        saved.as_bytes().get(lead_len - 1).copied().unwrap_or(0);
                                    let last_white = matches!(last, b' ' | b'\t');
                                    if !last_white
                                        && ((if p_extra {
                                            split == lead_len
                                        } else {
                                            saved.len() == lead_len
                                        }) || require_blank)
                                    {
                                        extra_space = true;
                                    }
                                }
                                break;
                            }
                            b'e' => {
                                if backward {
                                    // `O` on the end of a comment inserts the middle leader and a space.
                                    lead_repl = parts
                                        .get(idx.wrapping_sub(1))
                                        .and_then(|(_, p)| split_part(p).1)
                                        .map(|v| String::from_utf8_lossy(&v).into_owned());
                                    extra_space = true;
                                } else {
                                    comment_end = Some(skip_white_byte(saved));
                                    lead_len = 0;
                                }
                                break;
                            }
                            b'f' => {
                                if backward {
                                    lead_len = 0;
                                } else {
                                    lead_repl = Some(String::new());
                                }
                                break;
                            }
                            _ => {}
                        }
                        f += 1;
                    }
                    if lead_len > 0 {
                        let mut lc: Vec<char> = saved[..lead_len].chars().collect();
                        if let Some(repl) = lead_repl {
                            let repl_chars: Vec<char> = repl.chars().collect();
                            let repl_cells: usize = repl_chars.iter().map(|&c| cell_w(c)).sum();
                            if align_right {
                                let mut p = lc.len();
                                while p > 0 && is_white(lc[p - 1]) {
                                    p -= 1;
                                }
                                p += 1;
                                let endp = p;
                                let mut old_size = 0;
                                while old_size < repl_cells && p > 0 {
                                    p -= 1;
                                    old_size += cell_w(lc[p]);
                                }
                                lc.splice(p..endp, repl_chars.iter().copied());
                                for q in (0..p).rev() {
                                    if !is_white(lc[q]) {
                                        lc[q] = ' ';
                                    }
                                }
                            } else {
                                let mut p = 0;
                                while p < lc.len() && is_white(lc[p]) {
                                    p += 1;
                                }
                                let mut i = 0;
                                let mut cum = 0;
                                while p + i < lc.len() {
                                    let w = cell_w(lc[p + i]);
                                    if cum + w > repl_cells {
                                        break;
                                    }
                                    cum += w;
                                    i += 1;
                                }
                                lc.splice(p..p + i, repl_chars.iter().copied());
                                let mut q = p + repl_chars.len();
                                while q < lc.len() {
                                    if !is_white(lc[q]) {
                                        if q + 1 < lc.len() && lc[q + 1] == '\t' {
                                            lc.remove(q);
                                            continue;
                                        }
                                        lc[q] = ' ';
                                    }
                                    q += 1;
                                }
                            }
                            let leader_s: String = lc.iter().collect();
                            let leading: String =
                                leader_s.chars().take_while(|c| is_white(*c)).collect();
                            // Recompute the indent, it may have changed (only with 'autoindent' or 'smartindent').
                            if self.buf.opts.autoindent || self.may_do_si() {
                                newindent_override = Some(self.buf.opts.indent_width(&leading));
                            }
                        }
                        leader_text = lc.iter().collect();
                        // Add the indent offset, then trim trailing spaces for it.
                        if let Some(n) = newindent_override {
                            if n as i64 + off < 0 {
                                off = -(n as i64);
                                newindent = 0;
                            } else {
                                newindent = (n as i64 + off) as usize;
                            }
                        } else if off > 0 {
                            newindent += off as usize;
                        }
                        while off > 0 && leader_text.ends_with(' ') {
                            let trimmed = leader_text.trim_start();
                            if trimmed.contains('\t') {
                                break;
                            }
                            leader_text.pop();
                            off -= 1;
                        }
                        if leader_text.ends_with([' ', '\t']) {
                            extra_space = false;
                        }
                    }
                }
            }
        }
        // (The blanks of a leader go when a smart indent was to come, then a leader stops it: `Ins.did_si = Ins.can_si = false`.)
        let strip_si = self.si.did;
        if !leader_text.is_empty() {
            self.si.did = false;
            self.si.can = false;
        }
        let saved = adjusted.as_deref().unwrap_or(saved0);
        if (self.buf.opts.autoindent || self.may_do_si())
            && comment_end.is_some_and(|p| saved.as_bytes().get(p..p + 2) == Some(b"*/"))
        {
            // We finished a C comment: line up with the line that started it.
            let text = self.buf.doc.text();
            let end_off = text.line_to_offset(line_no) + comment_end.unwrap_or(0);
            let start_off = text.line_to_offset(line_no);
            if end_off > start_off {
                let before = text.slice(0..end_off).into_owned();
                if let Some(p) = before.rfind("/*") {
                    let l = text.offset_to_line(p);
                    let ind: String = text.line(l).chars().take_while(|c| is_white(*c)).collect();
                    newindent = self.buf.opts.indent_width(&ind);
                }
            }
        }
        if extra_space {
            leader_text.push(' ');
        }
        let mut leader_chars: Vec<char> = leader_text.chars().collect();
        let did_si = self.si.did;
        if newindent > 0 || strip_si {
            while leader_chars.first().is_some_and(|&c| is_white(c)) {
                leader_chars.remove(0);
            }
        }
        let stripped: String = leader_chars.into_iter().collect();
        let indent_str = if newindent > 0 || did_si {
            if did_si {
                let sw = self.sw_value();
                if self.buf.opts.shiftround {
                    newindent -= newindent % sw;
                }
                newindent += sw;
            }
            // 'copyindent': the blanks of the line it came from, as far as they fit.
            if self.buf.opts.copyindent {
                self.buf.opts.copy_indent(newindent, saved0)
            } else {
                self.buf.opts.indent(newindent)
            }
        } else {
            String::new()
        };
        let prefix = format!("{indent_str}{stripped}");

        (prefix, stripped.len(), indent_str.len())
    }

    /// The `open_line(FORWARD, ...)` of a wrap: split the current line at the cursor, with the comment leader and indent
    /// of the top line on the new one. Returns the new line text, its cursor column and whether a comment leader was put.
    fn format_open_line(
        &mut self,
        do_comments: bool,
        keep_trail: bool,
        com_list: bool,
        second_line_indent: i64,
        _split_col: usize,
    ) -> (String, usize, bool) {
        let line_no = self.win.line;
        let line = self.buf.doc.text().line(line_no).into_owned();
        let split = graphemes::byte_of(&line, self.win.col);
        let mut rest_start = split;
        while matches!(line.as_bytes().get(rest_start), Some(b' ' | b'\t')) {
            rest_start += 1;
        }
        let skipped = rest_start - split;
        let p_extra = &line[rest_start..];
        let saved = &line[..split.min(line.len())];
        let did_ai = self.auto_indent.is_some();
        let (newindent, _, no_si) = self.open_line_indent(
            line_no,
            saved,
            true,
            do_comments,
            Some(p_extra.bytes().next().unwrap_or(0)),
            did_ai,
            second_line_indent.max(0) as usize,
            com_list,
        );
        let cino = self.cino();
        let line_white = self.linewhite(line_no as i64);
        let do_cindent = self.cindent_on() && self.in_cinkeys(0x101, b' ', line_white, &cino);
        let after_code = self.buf.opts.cindent && do_cindent;
        let (prefix, stripped_len, indent_len) = self.comment_prefix(
            line_no,
            saved,
            split,
            newindent,
            do_comments,
            false,
            true,
            after_code,
        );
        let saved_pi = self.copyindent_pi(indent_len);
        let newcol = graphemes::count(&prefix);
        if no_si {
            self.si.did = false;
        }

        // Replace the skipped blanks by the line break and the prefix of the new line; the rest of the line follows.
        let line_start = self.buf.doc.text().line_to_offset(line_no);
        let replace_normal = self.replacing == Some(Replace::Normal) && !self.formatting;
        if replace_normal {
            // The blanks the break removes and the chars typed on the new line go on the replace stack (`open_line`).
            self.replace_push_nul();
            for &b in &line.as_bytes()[split..rest_start] {
                self.replace_push(&[b]);
            }
        }
        self.marks_split = true;
        self.edit_replace(
            line_start + split..line_start + rest_start,
            &format!("\n{prefix}"),
        );
        self.marks_split = false;
        // `open_line`: `changed_lines(lnum, col, ..)` of the break puts `'.` where the line was cut.
        if self.formatting {
            self.set_dot(line_start + split);
        }
        if replace_normal {
            for _ in 0..prefix.len() {
                self.replace_push_nul();
            }
        }
        // `OPENLINE_MARKFIX`: marks on the top line after the break go to the new line.
        let less_cols = (split + skipped) as isize - stripped_len as isize - indent_len as isize;
        if split + skipped > 0 {
            self.mark_col_adjust(line_no, split + skipped, 1, -less_cols.max(0), 0);
        }
        self.win.line = line_no + 1;
        self.win.col = newcol.min(self.line_chars(self.win.line));
        if do_cindent {
            self.do_c_expr_indent();
        }
        self.buf.opts.preserveindent = saved_pi;
        let _ = keep_trail;
        let _ = p_extra;
        (prefix, newcol, stripped_len > 0)
    }

    /// `set_indent`'s correction of `saved_cursor` in `indent.c`: the cursor on the line keeps its place after the indent.
    pub(super) fn adjust_saved_cursor_indent(
        &mut self,
        line: usize,
        old_len: usize,
        new_len: usize,
    ) {
        if let Some(mut mk) = self.saved_cursor
            && mk.line == line
        {
            if mk.col >= old_len {
                mk.col = mk
                    .col
                    .saturating_add_signed(new_len as isize - old_len as isize);
            } else if mk.col >= new_len {
                mk.col = new_len;
            }
            self.saved_cursor = Some(mk);
        }
    }

    /// `set_indent` on `line` to `width` cells: the leading blanks become `opts.indent_from(old, width)`.
    pub(super) fn set_indent_at_line(&mut self, line: usize, width: usize) -> bool {
        let old = self.indent_of(line);
        let new = self.buf.opts.indent_from(&old, width);
        if old == new {
            return false;
        }
        let start = self.buf.doc.text().line_to_offset(line);
        self.edit_replace(start..start + old.len(), &new);
        self.adjust_saved_cursor_indent(line, old.len(), new.len());
        true
    }

    /// `paragraph_start`: whether a paragraph starts in `line` (0-based): after a blank or non-paragraph line, a missing
    /// trailing blank with `'formatoptions'` `w`, a numbered item with `n`, or a change of comment leader.
    fn paragraph_start(&self, line: usize) -> bool {
        if line == 0 {
            return true;
        }
        if self.buf.doc.text().line(line - 1).is_empty() {
            return true;
        }
        let do_comments = self.has_format_option('q');
        let (np, leader_len, leader_flags) = self.fmt_check_par(line - 1, do_comments);
        if np {
            return true;
        }
        let (np, next_leader_len, next_leader_flags) = self.fmt_check_par(line, do_comments);
        if np {
            return true;
        }
        if self.has_format_option('w') && !self.ends_in_white_line(line - 1) {
            return true;
        }
        if self.has_format_option('n') && self.get_number_indent(line) > 0 {
            return true;
        }
        !self.same_leader(
            line - 1,
            leader_len,
            leader_flags,
            next_leader_len,
            next_leader_flags,
        )
    }

    /// `auto_format`: when `'formatoptions'` has `a`, format from the cursor line to the end of the paragraph, keeping the
    /// cursor on the same text. `trailblank` allows formatting while the line ends in a blank; `prev_line` may start in the
    /// previous line (`x` moving a word back up).
    pub(super) fn auto_format(&mut self, trailblank: bool, prev_line: bool) {
        if !self.has_format_option('a') {
            return;
        }
        let pos = (self.win.line, self.win.col);
        let old = self.buf.doc.text().line(pos.0).into_owned();
        // May remove an added space (and leave the cursor where it was).
        self.check_auto_format(false);
        // Don't format in Insert mode when the cursor is on a trailing blank, nor when `1` is set and there is a single
        // character before the cursor (with another non-blank next they would not be joined back).
        let wasatend = pos.1 == self.line_chars(pos.0);
        if !old.is_empty() && !trailblank && wasatend {
            let (mut l, mut c) = pos;
            if c > 0 {
                c -= 1;
            } else if l > 0 {
                l -= 1;
                c = self.line_chars(l);
            }
            let line = self.buf.doc.text().line(l).into_owned();
            if !white_char_at(&line, c) && c > 0 && self.has_format_option('1') {
                c -= 1;
                let _ = l;
            }
            let line = self.buf.doc.text().line(l).into_owned();
            if white_char_at(&line, c) {
                return;
            }
        }
        // Skip when the user just typed whitespace in the middle of the line; the next non-blank formats then.
        if !old.is_empty()
            && !trailblank
            && !wasatend
            && pos.1 > 0
            && (matches!(self.mode, Mode::Insert) || self.formatting)
        {
            let line = self.buf.doc.text().line(pos.0).into_owned();
            if white_char_at(&line, pos.1 - 1) {
                return;
            }
        }
        // With `c` in 'formatoptions' and `t` missing: only format comments.
        if self.has_format_option('c')
            && !self.has_format_option('t')
            && self.get_leader_len(&old, false, true).len == 0
        {
            return;
        }
        // May start formatting in the previous line, so that after `x` a word moves back up if it fits now.
        if prev_line && !self.paragraph_start(self.win.line) {
            self.win.line -= 1;
            if !self.u_save_cursor() {
                return;
            }
        }
        // Format and restore the cursor, which the edits move along (`saved_cursor`).
        let byte_col = self.line_byte(pos.0, pos.1.min(self.line_chars(pos.0)));
        self.saved_cursor = Some(crate::editor::buffers::Mark {
            line: pos.0,
            col: byte_col,
            coladd: 0,
        });
        self.format_lines(-1, false);
        if let Some(mk) = self.saved_cursor.take() {
            let ins = matches!(self.mode, Mode::Insert) || self.formatting;
            if mk.line >= self.line_count() {
                self.win.line = self.line_count() - 1;
                let n = self.line_chars(self.win.line);
                self.win.col = if ins { n } else { n.saturating_sub(1) };
            } else {
                self.win.line = mk.line;
                let line = self.buf.doc.text().line(mk.line).into_owned();
                let b = line.floor_char_boundary(mk.col.min(line.len()));
                let c = graphemes::col_of(&line, b);
                let n = self.line_chars(mk.line);
                self.win.col = if ins {
                    c.min(n)
                } else {
                    c.min(n.saturating_sub(1))
                };
            }
        }
        // Insert mode: a space after the cursor keeps the paragraph going when `w` is set and the line was broken there.
        if !wasatend && self.has_format_option('w') {
            let line = self.buf.doc.text().line(self.win.line).into_owned();
            let len = line.len();
            let cur_byte = self.line_byte(self.win.line, self.win.col);
            if cur_byte == len {
                let off = self.buf.doc.text().line_end(self.win.line);
                self.edit_insert(off, " ");
                self.did_add_space = true;
            } else {
                self.check_auto_format(false);
            }
        }
        // `check_cursor`.
        self.win.line = self.win.line.min(self.line_count() - 1);
        let n = self.line_chars(self.win.line);
        let ins = matches!(self.mode, Mode::Insert) || self.formatting;
        self.win.col = self.win.col.min(if ins { n } else { n.saturating_sub(1) });
    }

    /// `check_auto_format`: delete the space `auto_format` added once text follows it (at the end of Insert mode or before the
    /// next format).
    pub(super) fn check_auto_format(&mut self, end_insert: bool) {
        if !self.did_add_space {
            return;
        }
        let line = self.buf.doc.text().line(self.win.line).into_owned();
        if !white_char_at(&line, self.win.col) {
            self.did_add_space = false;
            return;
        }
        let c = if end_insert {
            ' '
        } else {
            char_at(&line, self.win.col + 1).unwrap_or('\0')
        };
        if c != '\0' {
            let off = self.offset();
            let len = self.cluster_len((self.win.line, self.win.col));
            if len > 0 {
                self.edit_delete(off..off + len);
            }
            let n = self.line_chars(self.win.line);
            self.win.col = self.win.col.min(n);
            self.did_add_space = false;
        }
    }

    /// The `auto_format` and `check_auto_format` of `stop_insert`, called when Insert mode stops (Esc, a cursor key).
    pub(super) fn stop_insert_format(&mut self) {
        if !self.ins_need_undo && self.has_format_option('a') {
            let tpos = (self.win.line, self.win.col);
            let mut cc = 'x';
            if self.win.col > 0 && self.gchar_cursor().is_none() {
                self.win.col -= 1;
                let line = self.buf.doc.text().line(self.win.line).into_owned();
                cc = char_at(&line, self.win.col).unwrap_or('\0');
                if !is_white(cc) {
                    (self.win.line, self.win.col) = tpos;
                }
            }
            self.auto_format(true, false);
            if is_white(cc) && self.gchar_cursor().is_some() {
                self.win.col += 1;
            }
        }
        self.check_auto_format(true);
    }

    /// `get_number_indent`: the screen column after a number/list header of `line` (`'formatlistpat'`), or -1.
    pub(super) fn get_number_indent(&self, line: usize) -> i64 {
        let insert_like = matches!(self.mode, super::Mode::Insert) || self.has_format_option('q');
        self.get_number_indent_ctx(line, insert_like)
    }

    fn get_number_indent_ctx(&self, line: usize, insert_like: bool) -> i64 {
        if line >= self.line_count() {
            return -1;
        }
        let l = self.buf.doc.text().line(line);
        let lead = if insert_like || self.has_format_option('q') {
            self.get_leader_len(&l, false, true).len
        } else {
            0
        };
        let id = flp::id(&self.buf.opts.formatlistpat);
        let rest = &l[lead.min(l.len())..];
        let Some((_, end)) = flp::find(id, rest) else {
            return -1;
        };
        if end >= rest.len() {
            return -1;
        }
        let b = lead + end;
        let col = graphemes::col_of(&l, b);
        self.nolist_virtcol_at(line, col) as i64
    }
}

/// `skipwhite` of a byte string: the offset of its first non-blank.
fn skip_white_byte(s: &str) -> usize {
    s.bytes().take_while(|&b| b == b' ' || b == b'\t').count()
}

impl Editor {
    /// `coladvance` with `State = MODE_INSERT`: the cursor may go one past the last char.
    fn coladvance_ins(&self, line: usize, wcol: usize) -> usize {
        let s = self.buf.doc.text().line(line);
        if wcol == usize::MAX {
            return graphemes::count(&s);
        }
        let (mut col, mut idx): (usize, usize) = (0, 0);
        let inl = self.inline_of(line);
        for c in graphemes::cells(
            &s,
            0,
            0,
            graphemes::Tabs {
                inl: &inl,
                ..self.buf.opts.tabs()
            },
            self.wrap_w(),
            usize::MAX,
        ) {
            if col > wcol {
                break;
            }
            (col, idx) = (c.end(), idx + 1);
        }
        if col > wcol {
            idx.saturating_sub(1)
        } else {
            idx
        }
    }

    /// `op_format` for `gq`/`gw`/Visual `gq`, before the operator runs. `keep_cursor` is `gw`.
    pub(super) fn op_format_operator(&mut self, a: Pos, b: Pos, keep_cursor: bool, kind: Kind) {
        // `op_on_lines`: the operator works on the lines of the area.
        let mut end_line = b.0;
        if kind == Kind::Exclusive && b.1 == 0 && b.0 > a.0 {
            end_line = b.0 - 1;
        }
        if !keep_cursor {
            let fex = self.buf.opts.formatexpr.clone();
            if !fex.is_empty() && self.op_formatexpr(a, end_line) {
                return;
            }
            let fp = self.buf.opts.formatprg.clone();
            if self.buf.opts.formatexpr.is_empty() && !fp.is_empty() {
                self.op_formatprg(a, end_line, &fp);
                return;
            }
        }
        self.op_format(a, end_line, keep_cursor);
    }

    fn fex_format(&mut self, lnum0: usize, count: i64, c: char) -> i64 {
        let insecure = self.buf.opts.formatexpr_insecure;
        let fex = self.buf.opts.formatexpr.clone();
        self.set_vim_var_nr("lnum", lnum0 as i64 + 1);
        self.set_vim_var_nr("count", count);
        let ch = if c == '\0' {
            String::new()
        } else {
            c.to_string()
        };
        self.vim_vars
            .borrow_mut()
            .insert("char".into(), Value::Str(ch.as_str().into()));
        let saved_calls = std::mem::take(&mut self.scripts.calls);
        if insecure {
            self.scripts.sandbox += 1;
        }
        // `eval_expr_option_number`: `emsg_off`, errors are given only as 'debug' asks.
        self.scripts.emsg_off += 1;
        let r = self.eval0(&fex).0;
        // A failure is -1 (`callback_call` fails, `tv_get_number_chk` without an error flag): internal formatting follows.
        let n = match r {
            Ok(v) => self.to_int(&v).unwrap_or_else(|m| {
                self.error(m);
                -1
            }),
            Err(m) => {
                self.error(m);
                -1
            }
        };
        self.scripts.emsg_off -= 1;
        if insecure {
            self.scripts.sandbox -= 1;
        }
        self.scripts.calls = saved_calls;
        self.vim_vars
            .borrow_mut()
            .insert("char".into(), Value::Str("".into()));
        n
    }

    fn op_formatexpr(&mut self, a: Pos, end_line: usize) -> bool {
        let count = (end_line - a.0 + 1) as i64;
        let r = self.fex_format(a.0, count, '\0');
        r == 0
    }

    fn op_formatprg(&mut self, a: Pos, end_line: usize, cmd: &str) {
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
        let _ = self.filter(Some(&range), cmd);
        // `op_colon` runs `']`: the line of the end of the new text, its first non-blank.
        if let Some(mk) = self.mark_get(']') {
            let l = mk.line.min(self.line_count().saturating_sub(1));
            self.first_line(l);
        }
    }

    /// `op_format`: format the lines `a.0..=end_line`.
    pub(super) fn op_format(&mut self, a: Pos, end_line: usize, keep_cursor: bool) {
        let old_count = self.line_count() as i64;
        let cursor_start = self.op_start_cursor;
        (self.win.line, self.win.col) = cursor_start;
        if !self.u_save_lines(a.0, end_line) {
            return;
        }
        (self.win.line, self.win.col) = a;
        self.put_mark('[', a.0, a.1);
        let saved_cursor = cursor_start;
        let count = (end_line - a.0 + 1) as i64;
        self.format_lines(count, keep_cursor);
        if self.end_adjusted && self.win.line + 1 < self.line_count() {
            self.win.line += 1;
        }
        // `beginline(BL_WHITE | BL_FIX)`.
        let line = self.win.line.min(self.line_count() - 1);
        let col = self
            .first_non_blank(line)
            .min(self.line_chars(line).saturating_sub(1));
        (self.win.line, self.win.col) = (line, col);
        self.win.want_set = true;
        let delta = self.line_count() as i64 - old_count;
        self.msgmore(delta);
        self.put_mark('[', a.0, a.1);
        self.put_mark(']', self.win.line, self.win.col);
        if keep_cursor {
            let l = saved_cursor.0.min(self.line_count() - 1);
            self.win.line = l;
            self.win.col = saved_cursor.1.min(self.line_chars(l));
            self.win.want_set = true;
        }
    }

    fn fmt_check_par(&self, line: usize, do_comments: bool) -> (bool, usize, Option<usize>) {
        let ptr = self.buf.doc.text().line(line);
        let lead = if do_comments {
            self.get_leader_len(&ptr, false, true)
        } else {
            super::comments::Leader {
                len: 0,
                flags: None,
            }
        };
        let mut end_flag = false;
        if let Some(f) = lead.flags {
            let com = self.buf.opts.comments.as_bytes();
            let mut p = f;
            while p < com.len() && com[p] != b':' {
                if com[p] == b'e' {
                    end_flag = true;
                    break;
                }
                p += 1;
            }
        }
        let rest = ptr.get(lead.len..).unwrap_or("");
        let not_par = rest.trim_start_matches([' ', '\t']).is_empty()
            || (lead.len > 0 && end_flag)
            || ptr.as_bytes().first() == Some(&b'\x0c');
        (not_par, lead.len, lead.flags)
    }

    fn ends_in_white_line(&self, line: usize) -> bool {
        let l = self.buf.doc.text().line(line);
        l.as_bytes()
            .last()
            .is_some_and(|&b| b == b' ' || b == b'\t')
    }

    fn same_leader(
        &self,
        lnum: usize,
        l1: usize,
        f1: Option<usize>,
        l2: usize,
        f2: Option<usize>,
    ) -> bool {
        if l1 == 0 {
            return l2 == 0;
        }
        if let Some(f) = f1 {
            let com = self.buf.opts.comments.as_bytes();
            let mut p = f;
            while p < com.len() && com[p] != b':' {
                match com[p] {
                    b'f' => return l2 == 0,
                    b'e' => return false,
                    b's' => {
                        let ll = self.buf.doc.text().line(lnum).len();
                        if ll <= l1 {
                            return false;
                        }
                        if f2.is_none() || l2 == 0 {
                            return false;
                        }
                        if let Some(f2) = f2 {
                            let mut q = f2;
                            while q < com.len() && com[q] != b':' {
                                if com[q] == b'm' {
                                    return true;
                                }
                                q += 1;
                            }
                        }
                        return false;
                    }
                    _ => {}
                }
                p += 1;
            }
        }
        let line1 = self.buf.doc.text().line(lnum);
        let b1 = line1.as_bytes();
        let line2 = self.buf.doc.text().line(lnum + 1);
        let b2 = line2.as_bytes();
        let mut idx1 = 0usize;
        let mut idx2 = 0usize;
        while idx1 < b1.len() && (b1[idx1] == b' ' || b1[idx1] == b'\t') {
            idx1 += 1;
        }
        while idx2 < l2 && idx2 < b2.len() {
            if b2[idx2] != b' ' && b2[idx2] != b'\t' {
                if idx1 >= b1.len() || b1[idx1] != b2[idx2] {
                    break;
                }
                idx1 += 1;
            } else {
                while idx1 < b1.len() && (b1[idx1] == b' ' || b1[idx1] == b'\t') {
                    idx1 += 1;
                }
            }
            idx2 += 1;
        }
        idx2 == l2 && idx1 == l1
    }

    pub(super) fn get_indent_lnum(&self, line: usize) -> usize {
        self.buf.opts.indent_width(&self.indent_of(line))
    }

    /// `format_lines`: format `line_count` lines from the cursor (negative: until the end of the paragraph).
    pub(super) fn format_lines(&mut self, line_count: i64, avoid_fex: bool) {
        let _ = avoid_fex;
        let mut is_not_par;
        let mut next_is_not_par;
        let mut is_end_par;
        let mut prev_is_end_par = false;
        let mut next_is_start_par = false;
        let mut leader_len = 0usize;
        let mut leader_flags: Option<usize> = None;
        let mut advance = true;
        let mut second_indent: i64 = -1;
        let mut first_par_line = true;
        let mut need_set_indent = true;
        let first_line = self.win.line;
        let mut force_format = false;
        let max_len = self.comp_textwidth(true) * 3;
        let do_comments = self.has_format_option('q');
        let mut do_comments_list = false;
        let do_second_indent = self.has_format_option('2');
        let do_number_indent = self.has_format_option('n');
        let do_trail_white = self.has_format_option('w');
        let mut lnum = first_line as i64 - 1;
        if first_line > 0 {
            let (np, ll, lf) = self.fmt_check_par(first_line - 1, do_comments);
            is_not_par = np;
            leader_len = ll;
            leader_flags = lf;
        } else {
            is_not_par = true;
        }
        let (np, nll, nlf) = self.fmt_check_par(first_line, do_comments);
        next_is_not_par = np;
        let mut next_leader_len = nll;
        let mut next_leader_flags = nlf;
        is_end_par = is_not_par || next_is_not_par;
        if !is_end_par && do_trail_white {
            is_end_par = !self.ends_in_white_line(first_line - 1);
        }
        let old_formatting = self.formatting;
        self.formatting = true;
        let mut count = line_count;
        while count != 0 && !self.interrupted {
            if advance {
                lnum += 1;
                self.win.line = lnum as usize;
                prev_is_end_par = is_end_par;
                is_not_par = next_is_not_par;
                leader_len = next_leader_len;
                leader_flags = next_leader_flags;
            }
            if count == 1 || lnum as usize == self.line_count().saturating_sub(1) {
                next_is_not_par = true;
                next_leader_len = 0;
                next_leader_flags = None;
            } else {
                let (np, nll, nlf) = self.fmt_check_par(lnum as usize + 1, do_comments);
                next_is_not_par = np;
                next_leader_len = nll;
                next_leader_flags = nlf;
                if do_number_indent {
                    next_is_start_par = self.get_number_indent(lnum as usize + 1) > 0;
                }
            }
            advance = true;
            is_end_par = is_not_par || next_is_not_par || next_is_start_par;
            if !is_end_par && do_trail_white {
                is_end_par = !self.ends_in_white_line(lnum as usize);
            }
            if is_not_par {
                if line_count < 0 {
                    break;
                }
            } else {
                if first_par_line
                    && (do_second_indent || do_number_indent)
                    && prev_is_end_par
                    && (lnum as usize) + 1 < self.line_count()
                {
                    let next_empty = self.buf.doc.text().line(lnum as usize + 1).is_empty();
                    if do_second_indent && !next_empty {
                        if leader_len == 0 && next_leader_len == 0 {
                            second_indent = self.get_indent_lnum(lnum as usize + 1) as i64;
                        } else {
                            second_indent = next_leader_len as i64;
                            do_comments_list = true;
                        }
                    } else if do_number_indent {
                        second_indent = self.get_number_indent(lnum as usize);
                        if leader_len != 0 || next_leader_len != 0 {
                            do_comments_list = true;
                        }
                    }
                }
                if lnum as usize >= self.line_count().saturating_sub(1)
                    || !self.same_leader(
                        lnum as usize,
                        leader_len,
                        leader_flags,
                        next_leader_len,
                        next_leader_flags,
                    )
                {
                    let next_is_line_comment = next_leader_flags.is_some_and(|f| {
                        let com = self.buf.opts.comments.as_bytes();
                        f + 3 <= com.len() && &com[f..f + 3] == b"://"
                    });
                    if !next_is_line_comment {
                        is_end_par = true;
                    }
                }
                if is_end_par || force_format {
                    if need_set_indent {
                        let indent = self.get_indent_lnum(lnum as usize);
                        let _ = self.set_indent_at_line(lnum as usize, indent);
                    }
                    // Put the cursor on the last non-space and format (`State = MODE_INSERT`).
                    let line = self.buf.doc.text().line(lnum as usize).into_owned();
                    // `State = MODE_NORMAL; coladvance(MAXCOL)`: the last char, then back over trailing blanks to the last
                    // non-blank (column 0 on a blank line).
                    let chars = graphemes::count(&line);
                    let mut col = chars.saturating_sub(1);
                    while col > 0 {
                        let b = graphemes::byte_of(&line, col);
                        if matches!(line[b..].chars().next(), Some(' ' | '\t')) {
                            col -= 1;
                        } else {
                            break;
                        }
                    }
                    (self.win.line, self.win.col) = (lnum as usize, col);
                    let mut fl = FMT_FORMAT;
                    if do_comments {
                        fl |= FMT_DO_COM;
                    }
                    if do_comments && do_comments_list {
                        fl |= FMT_COM_LIST;
                    }
                    let tw = self.comp_textwidth(true);
                    let mut do_internal = true;
                    if !avoid_fex && !self.buf.opts.formatexpr.is_empty() {
                        do_internal = self.fex_format(lnum as usize, 1, '\0') != 0;
                        self.ins_need_undo = true;
                        (self.win.line, self.win.col) = (lnum as usize, col);
                    }
                    if do_internal {
                        self.internal_format(tw, second_indent, fl, true, '\0');
                    }
                    lnum = self.win.line as i64;
                    second_indent = -1;
                    do_comments_list = false;
                    need_set_indent = is_end_par;
                    if is_end_par {
                        if line_count < 0 {
                            break;
                        }
                        first_par_line = true;
                    }
                    force_format = false;
                }
                if !is_end_par {
                    advance = false;
                    lnum += 1;
                    self.win.line = lnum as usize;
                    self.win.col = 0;
                    if line_count < 0 {
                        self.u_save_cursor();
                    }
                    if next_leader_len > 0 {
                        let start = self.buf.doc.text().line_to_offset(lnum as usize);
                        let has = self.buf.doc.text().line(lnum as usize).len();
                        let n = next_leader_len.min(has);
                        self.edit_delete(start..start + n);
                        self.mark_col_adjust(lnum as usize, 0, 0, -(n as isize), 0);
                    } else if second_indent > 0 {
                        let ind = self.indent_of(lnum as usize).len();
                        if ind > 0 {
                            let start = self.buf.doc.text().line_to_offset(lnum as usize);
                            self.edit_delete(start..start + ind);
                            self.mark_col_adjust(lnum as usize, 0, 0, -(ind as isize), 0);
                        }
                    }
                    lnum -= 1;
                    self.win.line = lnum as usize;
                    // `do_join(..., setmark = false)`: `'[` and `']` stay.
                    let marks = (
                        self.buf.marks.get(&'[').copied(),
                        self.buf.marks.get(&']').copied(),
                    );
                    self.join(1, true);
                    for (k, m) in [('[', marks.0), (']', marks.1)] {
                        match m {
                            Some(m) => self.buf.marks.insert(k, m),
                            None => self.buf.marks.remove(&k),
                        };
                    }
                    first_par_line = false;
                    force_format =
                        self.str_cells(&self.buf.doc.text().line(self.win.line), 0) > max_len;
                }
            }
            count -= 1;
        }
        self.formatting = old_formatting;
    }
}

/// `utf_allow_break_before`: punctuation that cannot start a line.
fn utf_allow_break_before(cc: u32) -> bool {
    const PUNCT: &[u32] = &[
        '!' as u32, '%' as u32, ')' as u32, ',' as u32, ':' as u32, ';' as u32, '>' as u32,
        '?' as u32, ']' as u32, '}' as u32, 0x2019, 0x201d, 0x2020, 0x2021, 0x2026, 0x2030, 0x2031,
        0x203c, 0x2047, 0x2048, 0x2049, 0x2103, 0x2109, 0x3001, 0x3002, 0x3009, 0x300b, 0x300d,
        0x300f, 0x3011, 0x3015, 0x3017, 0x3019, 0x301b, 0xff01, 0xff09, 0xff0c, 0xff0e, 0xff1a,
        0xff1b, 0xff1f, 0xff3d, 0xff5d,
    ];
    !PUNCT.contains(&cc)
}

/// `utf_allow_break_after`: punctuation that cannot end a line.
fn utf_allow_break_after(cc: u32) -> bool {
    const PUNCT: &[u32] = &[
        '(' as u32, '<' as u32, '[' as u32, '`' as u32, '{' as u32, 0x2018, 0x201c, 0x3008, 0x300a,
        0x300c, 0x300e, 0x3010, 0x3014, 0x3016, 0x3018, 0x301a, 0xff08, 0xff3b, 0xff5b,
    ];
    !PUNCT.contains(&cc)
}

/// `utf_allow_break`: whether a line may break between `cc` and `ncc`.
fn utf_allow_break(cc: u32, ncc: u32) -> bool {
    if cc == ncc && (cc == 0x2014 || cc == 0x2026) {
        return false;
    }
    utf_allow_break_after(cc) && utf_allow_break_before(ncc)
}
