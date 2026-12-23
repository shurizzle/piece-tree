//! `findmatchlimit(oap, initc, flags, 0)` of `search.c`: the match of the bracket under or after the cursor (`%`, `showmatch()`), the
//! `[(`, `])`, `[#`, `[/` family and the block objects, with the quotes, the backslashes, the `'cpoptions'` flags `%` and `M`,
//! `#if`/`#else`/`#endif` and C comments of Neovim. Columns here are bytes.
// shortcut: no `lisp` (`b_p_lisp`), no raw strings (`initc` `R`), no `FM_BLOCKSTOP` or `maxtravel`; add them with a corpus

use super::{Editor, Pos};

/// `find_mps_values`: for the char `c` the char to find and the direction; `switchit` (when `c` is given, not found under the cursor)
/// makes `c` the one to find and its mate the one to count.
fn mps_values(mps: &str, c: char, switchit: bool) -> Option<(char, char, bool)> {
    for pair in mps.split(',') {
        let mut it = pair.chars();
        let (Some(open), Some(_), Some(close)) = (it.next(), it.next(), it.next()) else {
            continue;
        };
        if open == c {
            return Some(if switchit {
                (close, c, true)
            } else {
                (c, close, false)
            });
        }
        if close == c {
            return Some(if switchit {
                (open, c, false)
            } else {
                (c, open, true)
            });
        }
    }
    None
}

fn white(b: u8) -> bool {
    b == b' ' || b == b'\t'
}

fn skipwhite(s: &[u8], mut i: usize) -> usize {
    while i < s.len() && white(s[i]) {
        i += 1;
    }
    i
}

/// `check_prevcol`: the char before `col` is `ch`; true moves `col` back.
fn prev_is(s: &[u8], col: &mut usize, ch: u8) -> bool {
    if *col > 0 && s.get(*col - 1) == Some(&ch) {
        *col -= 1;
        true
    } else {
        false
    }
}

/// `check_linecomment`: the column of a `//` comment in the line, else `MAXCOL`.
pub(super) fn check_linecomment_str(line: &str) -> usize {
    linecomment(line.as_bytes())
}

fn linecomment(line: &[u8]) -> usize {
    // One scan that skips strings, char constants and raw strings (9.2.0689).
    let mut p = 0;
    while p < line.len() {
        p = super::indent_c::skip_string(line, p);
        if p >= line.len() {
            break;
        }
        // A double `/`, unless `*//*`: the end and the start of a C comment.
        if line[p] == b'/'
            && line.get(p + 1) == Some(&b'/')
            && (p == 0 || line[p - 1] != b'*' || line.get(p + 2) != Some(&b'*'))
        {
            return p;
        }
        p += 1;
    }
    usize::MAX
}

fn find_rawstring_end_b(
    start_line: &str,
    get_line: &dyn Fn(usize) -> String,
    start_lnum: usize,
    start_col: usize,
    end_lnum: usize,
    end_col: usize,
) -> bool {
    let b = start_line.as_bytes();
    let Some(rel) = b[start_col + 1..].iter().position(|&c| c == b'(') else {
        return false;
    };
    let delim = &b[start_col + 1..start_col + 1 + rel];
    let mut lnum = start_lnum;
    while lnum <= end_lnum {
        let line = get_line(lnum);
        let lb = line.as_bytes();
        let from = if lnum == start_lnum { start_col + 1 } else { 0 };
        let mut p = from;
        while p < lb.len() {
            if lnum == end_lnum && p >= end_col {
                break;
            }
            if lb[p] == b')'
                && lb.get(p + 1..p + 1 + delim.len()) == Some(delim)
                && lb.get(p + delim.len() + 1) == Some(&b'"')
            {
                return true;
            }
            p += 1;
        }
        lnum += 1;
    }
    false
}

impl Editor {
    fn text_line_s(&self, l: usize) -> String {
        self.buf.doc.text().line(l).to_string()
    }

    /// The match of the bracket at or after byte column `col` of line `line` (`findmatch(NULL, NUL)`); the position (line, byte column)
    /// and whether the motion is linewise (`#if`).
    pub(super) fn findmatch_at(&self, line: usize, col: usize) -> Option<(usize, usize, bool)> {
        self.findmatch_flags(line, col, false)
    }

    /// `findmatchlimit(oap, NUL, flags, 0)`; `skipcomm` is `FM_SKIPCOMM`.
    fn findmatch_flags(
        &self,
        line: usize,
        col: usize,
        skipcomm: bool,
    ) -> Option<(usize, usize, bool)> {
        let cpo = &self.buf.opts.cpoptions;
        self.findmatchlimit_mt(
            line,
            col,
            '\0',
            0,
            0,
            false,
            skipcomm,
            (cpo.contains('%'), cpo.contains('M')),
            &self.buf.opts.matchpairs,
        )
    }

    /// `buf_has_cstyle_comments`: 'comments' has a `//` or `/*` leader.
    fn buf_has_cstyle_comments(&self) -> bool {
        super::comments::option_parts(&self.buf.opts.comments)
            .iter()
            .any(|(_, part)| {
                super::comments::split_part(part)
                    .1
                    .is_some_and(|l| l.starts_with(b"//") || l.starts_with(b"/*"))
            })
    }

    /// `findmatchlimit(NULL, initc, flags, 0)`: `dir` is 1 for `FM_FORWARD`, -1 for `FM_BACKWARD`, 0 for neither; `cpo` is whether
    /// `'cpoptions'` has `%` and `M`; `mps` is the 'matchpairs' to use.
    pub(super) fn findmatchlimit(
        &self,
        line: usize,
        col: usize,
        initc: char,
        dir: i32,
        cpo: (bool, bool),
        mps: &str,
    ) -> Option<(usize, usize, bool)> {
        self.findmatchlimit_mt(line, col, initc, dir, 0, false, false, cpo, mps)
    }

    /// `findmatchlimit(NULL, initc, flags, maxtravel)`: `maxtravel` limits the lines traveled (0: no limit), `blockstop` is
    /// `FM_BLOCKSTOP` (stop at a `{` or `}` in column 0), `skipcomm` is `FM_SKIPCOMM` (skip over comments; the cursor must start
    /// outside a block comment).
    #[allow(clippy::too_many_arguments)]
    pub(super) fn findmatchlimit_mt(
        &self,
        line: usize,
        col: usize,
        initc: char,
        dir: i32,
        maxtravel: i64,
        blockstop: bool,
        skipcomm: bool,
        cpo: (bool, bool),
        mps: &str,
    ) -> Option<(usize, usize, bool)> {
        let (cpo_match, cpo_bsl) = cpo;
        let (mut lnum, mut col) = (line, col);
        let mut linep = self.text_line_s(lnum);
        let ch_at = |s: &str, i: usize| s.get(i..).and_then(|r| r.chars().next()).unwrap_or('\0');
        let (mut initc, mut findc, mut backwards) = (initc, '\0', false);
        let mut ignore_cend = false;
        let (mut hash_dir, mut comment_dir) = (0i32, 0i32);
        let mut match_escaped = false;
        let mut raw_string = false;
        let mut traveled: i64 = 0;
        let (orig_lnum, orig_col) = (lnum, col);
        if initc == '/' || initc == '*' || initc == 'R' {
            // Look for the start or the end of a C comment (or a raw string for `R`); `/` ignores the end of a comment when going back.
            comment_dir = dir;
            ignore_cend = initc == '/';
            raw_string = initc == 'R';
            backwards = dir != 1;
            initc = '\0';
        } else if initc != '#' && initc != '\0' {
            // `initc` given: look in 'matchpairs' for the char to find; the direction may be forced.
            let (i, f, b) = mps_values(mps, initc, true)?;
            (initc, findc, backwards) = (i, f, b);
            if dir != 0 {
                backwards = dir != 1;
            }
        } else {
            if initc == '#' {
                hash_dir = dir;
            }
            if initc == '\0' {
                {
                    let b = linep.as_bytes();
                    if !cpo_match {
                        // Are we before or at #if, #else etc.?
                        let w = skipwhite(b, 0);
                        if b.get(w) == Some(&b'#') && col <= w {
                            let p = skipwhite(b, w + 1);
                            if b[p..].starts_with(b"if")
                                || b[p..].starts_with(b"endif")
                                || b[p..].starts_with(b"el")
                            {
                                hash_dir = 1;
                            }
                        } else if b.get(col) == Some(&b'/') {
                            if b.get(col + 1) == Some(&b'*') {
                                (comment_dir, backwards) = (1, false);
                                col += 1;
                            } else if col > 0 && b[col - 1] == b'*' {
                                (comment_dir, backwards) = (-1, true);
                                col -= 1;
                            }
                        } else if b.get(col) == Some(&b'*') {
                            if b.get(col + 1) == Some(&b'/') {
                                (comment_dir, backwards) = (-1, true);
                            } else if col > 0 && b[col - 1] == b'/' {
                                (comment_dir, backwards) = (1, false);
                            }
                        }
                    }
                }
                if hash_dir == 0 && comment_dir == 0 {
                    // The brace under or after the cursor; beyond the end of the line the last char of it.
                    if col >= linep.len() && col > 0 {
                        col = linep[..col]
                            .char_indices()
                            .next_back()
                            .map_or(0, |(i, _)| i);
                    }
                    while col < linep.len() {
                        initc = ch_at(&linep, col);
                        if let Some((_, f, back)) = mps_values(mps, initc, false) {
                            (findc, backwards) = (f, back);
                            break;
                        }
                        col += initc.len_utf8();
                    }
                    if findc == '\0' {
                        initc = '\0';
                        // No brace in the line, maybe use "  #if" then.
                        if !cpo_match
                            && linep.as_bytes().get(skipwhite(linep.as_bytes(), 0)) == Some(&b'#')
                        {
                            hash_dir = 1;
                        } else {
                            return None;
                        }
                    } else if !cpo_bsl {
                        // An odd number of backslashes before it: an escaped brace matches an escaped one.
                        let (mut bslcnt, mut c) = (0, col);
                        while prev_is(linep.as_bytes(), &mut c, b'\\') {
                            bslcnt += 1;
                        }
                        match_escaped = bslcnt & 1 == 1;
                    }
                }
            }
            if hash_dir != 0 {
                // Look for the matching #if, #else, #elif or #endif.
                if initc != '#' {
                    let b = linep.as_bytes();
                    let p = skipwhite(b, skipwhite(b, 0) + 1);
                    if b[p.min(b.len())..].starts_with(b"if")
                        || b[p.min(b.len())..].starts_with(b"el")
                    {
                        hash_dir = 1;
                    } else if b[p.min(b.len())..].starts_with(b"endif") {
                        hash_dir = -1;
                    } else {
                        return None;
                    }
                }
                let mut count = 0;
                loop {
                    if hash_dir > 0 {
                        if lnum + 1 == self.line_count() {
                            break;
                        }
                        lnum += 1;
                    } else if lnum == 0 {
                        break;
                    } else {
                        lnum -= 1;
                    }
                    linep = self.text_line_s(lnum);
                    let b = linep.as_bytes();
                    let w = skipwhite(b, 0);
                    if b.get(w) != Some(&b'#') {
                        continue;
                    }
                    let p = skipwhite(b, w + 1);
                    let rest = &b[p.min(b.len())..];
                    if hash_dir > 0 {
                        if rest.starts_with(b"if") {
                            count += 1;
                        } else if rest.starts_with(b"el") {
                            if count == 0 {
                                return Some((lnum, w, true));
                            }
                        } else if rest.starts_with(b"endif") {
                            if count == 0 {
                                return Some((lnum, w, true));
                            }
                            count -= 1;
                        }
                    } else if rest.starts_with(b"if") {
                        if count == 0 {
                            return Some((lnum, w, true));
                        }
                        count -= 1;
                    } else if initc == '#' && rest.starts_with(b"el") {
                        if count == 0 {
                            return Some((lnum, w, true));
                        }
                    } else if rest.starts_with(b"endif") {
                        count += 1;
                    }
                }
                return None;
            }
        }

        // This is just guessing: with 'rightleft' the match is looked for in the other direction.
        if self.win.opts.rightleft && "()[]{}<>".contains(initc) && initc != '\0' {
            backwards = !backwards;
        }
        let mut count = 0i32;
        let mut do_quotes = -1i32;
        let mut inquote = false;
        let mut start_in_quotes: Option<bool> = None;
        let mut match_pos: Option<(usize, usize)> = None;
        let mut comment_col = usize::MAX;
        let mut in_block_comment = false;
        if (backwards && comment_dir != 0) || skipcomm {
            comment_col = linecomment(linep.as_bytes());
        }
        // The `//` comment part at the start position is skipped.
        if skipcomm
            && !in_block_comment
            && comment_col != usize::MAX
            && backwards
            && col > comment_col
        {
            col = comment_col;
        }
        loop {
            // Go to the next position, forward or backward.
            if backwards {
                if col == 0 {
                    if lnum == 0 {
                        break;
                    }
                    lnum -= 1;
                    if maxtravel > 0 {
                        traveled += 1;
                        if traveled > maxtravel {
                            break;
                        }
                    }
                    linep = self.text_line_s(lnum);
                    col = linep.len();
                    do_quotes = -1;
                    if comment_dir != 0 || skipcomm {
                        comment_col = linecomment(linep.as_bytes());
                    }
                    if skipcomm
                        && !in_block_comment
                        && comment_col != usize::MAX
                        && col > comment_col
                    {
                        col = comment_col;
                    }
                } else {
                    col = linep[..col]
                        .char_indices()
                        .next_back()
                        .map_or(0, |(i, _)| i);
                }
            } else if col >= linep.len() {
                if lnum + 1 == self.line_count() {
                    break;
                }
                lnum += 1;
                if maxtravel != 0 {
                    let old = traveled;
                    traveled += 1;
                    if old > maxtravel {
                        break;
                    }
                }
                linep = self.text_line_s(lnum);
                col = 0;
                do_quotes = -1;
                if skipcomm {
                    comment_col = linecomment(linep.as_bytes());
                }
            } else {
                col += ch_at(&linep, col).len_utf8();
            }
            let b = linep.as_bytes();
            let at = |i: usize| b.get(i).copied().unwrap_or(0);
            // The block comment state with `FM_SKIPCOMM`; markers inside a string are no comments. Backward: the `/` of an end
            // marker enters a comment, the `*` of a start marker leaves it; forward: the `/` of a start marker enters, the `/` of
            // an end marker leaves. A marker inside a `//` comment does not count.
            if skipcomm && comment_dir == 0 && !inquote {
                let before_lc = comment_col == usize::MAX || col < comment_col;
                if backwards {
                    if !in_block_comment
                        && col > 0
                        && at(col - 1) == b'*'
                        && at(col) == b'/'
                        && before_lc
                    {
                        in_block_comment = true;
                    } else if in_block_comment && col > 0 && at(col - 1) == b'/' && at(col) == b'*'
                    {
                        in_block_comment = false;
                    }
                } else if !in_block_comment && at(col) == b'/' && at(col + 1) == b'*' && before_lc {
                    in_block_comment = true;
                } else if in_block_comment && col > 0 && at(col - 1) == b'*' && at(col) == b'/' {
                    in_block_comment = false;
                }
            }
            if blockstop && col == 0 && matches!(b.first(), Some(b'{' | b'}')) {
                if b[0] as char == findc {
                    return Some((lnum, 0, false));
                }
                break;
            }
            if comment_dir != 0 {
                // Comments do not nest, and quotes in them are ignored.
                if comment_dir > 0 {
                    if at(col) == b'*' && at(col + 1) == b'/' {
                        return Some((lnum, col + 1, false));
                    }
                } else if col == 0 {
                    continue;
                } else if raw_string {
                    if at(col - 1) == b'R' && at(col) == b'"' && b[col + 1..].contains(&b'(') {
                        let endpos = if count > 0 {
                            match_pos.unwrap_or((orig_lnum, orig_col))
                        } else {
                            (orig_lnum, orig_col)
                        };
                        if !find_rawstring_end_b(
                            &linep,
                            &|l| self.text_line_s(l),
                            lnum,
                            col,
                            endpos.0,
                            endpos.1,
                        ) {
                            count += 1;
                            match_pos = Some((lnum, col - 1));
                        }
                    }
                } else if at(col - 1) == b'/'
                    && at(col) == b'*'
                    && (col == 1 || at(col - 2) != b'*')
                    && col < comment_col
                {
                    count += 1;
                    match_pos = Some((lnum, col - 1));
                } else if at(col - 1) == b'*' && at(col) == b'/' {
                    if count > 0 {
                        return match_pos.map(|(l, c)| (l, c, false));
                    } else if col > 1 && at(col - 2) == b'/' && col <= comment_col {
                        return Some((lnum, col - 2, false));
                    } else if ignore_cend {
                        continue;
                    } else {
                        return None;
                    }
                }
                continue;
            }
            // 'cpoptions' without `%`: braces inside quotes are ignored, but only if there is an even number of quotes in the line.
            if cpo_match {
                do_quotes = 0;
            } else if do_quotes == -1 {
                // Count the quotes in the line, skipping \" and '"'.
                let mut at_start = do_quotes;
                let mut p = 0;
                while p < b.len() {
                    if p == col + usize::from(backwards) {
                        at_start = do_quotes & 1;
                    }
                    if b[p] == b'"' && (p == 0 || b[p - 1] != b'\'' || at(p + 1) != b'\'') {
                        do_quotes += 1;
                    }
                    if b[p] == b'\\' && at(p + 1) != 0 {
                        p += 1;
                    }
                    p += 1;
                }
                do_quotes &= 1;
                // With an uneven count, a '\' at the end of this line or the one before it says the quote goes on.
                if do_quotes == 0 {
                    inquote = false;
                    if b.last() == Some(&b'\\') {
                        do_quotes = 1;
                        if start_in_quotes.is_none() {
                            inquote = at_start != 0;
                            if inquote {
                                start_in_quotes = Some(true);
                            }
                        } else if backwards {
                            inquote = true;
                        }
                    }
                    if lnum > 0 {
                        let prev = self.text_line_s(lnum - 1);
                        if prev.as_bytes().last() == Some(&b'\\') {
                            do_quotes = 1;
                            if start_in_quotes.is_none() {
                                inquote = at_start != 0;
                                if inquote {
                                    start_in_quotes = Some(true);
                                }
                            } else if !backwards {
                                inquote = true;
                            }
                        }
                    }
                }
            }
            if start_in_quotes.is_none() {
                start_in_quotes = Some(false);
            }
            let c = ch_at(&linep, col);
            match c {
                '\0' => {
                    // At the end of a line without a trailing backslash `inquote` is reset.
                    if col == 0 || at(col - 1) != b'\\' {
                        inquote = false;
                        start_in_quotes = Some(false);
                    }
                }
                '"' => {
                    // A quote preceded by an odd number of backslashes is ignored.
                    if do_quotes != 0 {
                        let mut i = col;
                        while i > 0 && at(i - 1) == b'\\' {
                            i -= 1;
                        }
                        if (col - i) & 1 == 0 {
                            inquote = !inquote;
                            start_in_quotes = Some(false);
                        }
                    }
                }
                _ => {
                    if c == '\'' && !cpo_match && initc != '\'' && findc != '\'' {
                        // Skip things in single quotes: 'x' or '\x'.
                        if backwards {
                            if col > 1 {
                                if at(col - 2) == b'\'' {
                                    col -= 2;
                                    continue;
                                } else if at(col - 2) == b'\\' && col > 2 && at(col - 3) == b'\'' {
                                    col -= 3;
                                    continue;
                                }
                            }
                        } else if at(col + 1) != 0 {
                            if at(col + 1) == b'\\' && at(col + 2) != 0 && at(col + 3) == b'\'' {
                                col += 3;
                                continue;
                            } else if at(col + 2) == b'\'' {
                                col += 2;
                                continue;
                            }
                        }
                    }
                    // Matches inside comments are skipped with `FM_SKIPCOMM`.
                    let in_comment = skipcomm
                        && (in_block_comment || (comment_col != usize::MAX && col >= comment_col));
                    // A match outside of quotes, and inside of quotes when the start is also inside of quotes.
                    if !in_comment
                        && (!inquote || start_in_quotes == Some(true))
                        && (c == initc || c == findc)
                    {
                        let mut bslcnt = 0;
                        if !cpo_bsl {
                            let mut cc = col;
                            while prev_is(b, &mut cc, b'\\') {
                                bslcnt += 1;
                            }
                        }
                        // Only accept a match when 'M' is in 'cpo' or when escaping is what we expect.
                        if cpo_bsl || (bslcnt & 1 == 1) == match_escaped {
                            if c == initc {
                                count += 1;
                            } else {
                                if count == 0 {
                                    return Some((lnum, col, false));
                                }
                                count -= 1;
                            }
                        }
                    }
                }
            }
        }
        if comment_dir < 0 && count > 0 {
            return match_pos.map(|(l, c)| (l, c, false));
        }
        None
    }

    /// `findmatch(oap, NUL)` from the cursor: the position in the grid of columns and whether the motion is linewise.
    pub(super) fn findmatch_cursor(&self) -> Option<(Pos, bool)> {
        self.findmatch_cursor_flags(false)
    }

    /// `nv_percent`: `%` skips parens inside C-style comments as `=` does, but not with `%` in 'cpoptions' or from inside a line
    /// comment (a match there can still be found).
    pub(super) fn findmatch_percent(&self) -> Option<(Pos, bool)> {
        let mut skipcomm = false;
        if !self.buf.opts.cpoptions.contains('%') && self.buf_has_cstyle_comments() {
            let comment_col = linecomment(
                self.buf
                    .doc
                    .text()
                    .line(self.win.line)
                    .to_string()
                    .as_bytes(),
            );
            skipcomm = comment_col == usize::MAX
                || self.line_byte(self.win.line, self.win.col) < comment_col;
        }
        self.findmatch_cursor_flags(skipcomm)
    }

    fn findmatch_cursor_flags(&self, skipcomm: bool) -> Option<(Pos, bool)> {
        let byte = self.line_byte(self.win.line, self.win.col);
        let (l, c, linewise) = self.findmatch_flags(self.win.line, byte, skipcomm)?;
        Some(((l, self.line_col(l, c)), linewise))
    }

    /// `nv_bracket_block`: `[{`, `[(`, `]}`, `])`, `[#`, `]#`, `[*`, `[/`, `]*`, `]/`, `[m`, `]m`, `[M`, `]M` with `count`; the position
    /// the cursor goes to. `nchar` must be one of those for the key (`back` is `[`).
    pub(super) fn bracket_block(&self, back: bool, nchar: char, count: usize) -> Option<Pos> {
        let nchar = if nchar == '*' { '/' } else { nchar };
        let method = matches!(nchar, 'm' | 'M');
        let cpo = &self.buf.opts.cpoptions;
        let flags = (cpo.contains('%'), cpo.contains('M'));
        let dir = if back { -1 } else { 1 };
        let find = |p: Pos, c: char| {
            let (l, col, _) = self.findmatchlimit(
                p.0,
                self.line_byte(p.0, p.1),
                c,
                dir,
                flags,
                &self.buf.opts.matchpairs,
            )?;
            Some((l, self.line_col(l, col)))
        };
        let old = (self.win.line, self.win.col);
        let (findc, mut n) = if method {
            (if back { '{' } else { '}' }, 9999)
        } else {
            (nchar, count)
        };
        let (mut cursor, mut pos, mut new_pos, mut prev_pos): (
            Pos,
            Option<Pos>,
            Option<Pos>,
            Option<Pos>,
        ) = (old, None, None, None);
        while n > 0 {
            n -= 1;
            match find(cursor, findc) {
                None => {
                    if new_pos.is_none() {
                        if !method {
                            return None;
                        }
                        pos = None;
                    } else {
                        pos = new_pos;
                    }
                    break;
                }
                Some(p) => {
                    prev_pos = new_pos;
                    cursor = p;
                    new_pos = Some(p);
                    pos = Some(p);
                }
            }
        }
        if method {
            // The search only brought us to the match for `[m` and `]M` when inside a method: try to find the `{` or `}` wanted, and
            // repeat for the count.
            let norm = (findc == '{') == (nchar == 'm');
            let mut n = count as isize;
            cursor = old;
            if let Some(p) = prev_pos {
                pos = Some(p);
                cursor = p;
                if norm {
                    n -= 1;
                }
            } else {
                pos = None;
            }
            let mut failed = false;
            while n > 0 {
                loop {
                    let r = if findc == '{' {
                        self.dec_cur(&mut cursor)
                    } else {
                        self.inc_cur(&mut cursor)
                    };
                    if r < 0 {
                        // If nothing was found, that is an error.
                        if pos.is_none() {
                            failed = true;
                        }
                        n = 0;
                        break;
                    }
                    let c = if cursor.1 < self.line_chars(cursor.0) {
                        self.char_at(cursor)
                    } else {
                        '\0'
                    };
                    if c == '{' || c == '}' {
                        if (c == findc && norm) || (n == 1 && !norm) {
                            // The end or the start of the class: use it, or the place to be at.
                            new_pos = Some(cursor);
                            pos = new_pos;
                            n = 0;
                        } else if new_pos.is_none() {
                            // No match at all: we started outside of the class and we are inside now. Go on.
                            new_pos = Some(cursor);
                            pos = new_pos;
                        } else {
                            // The start or the end of another method: go to its match.
                            pos = find(cursor, findc);
                            match pos {
                                None => n = 0,
                                Some(p) => cursor = p,
                            }
                        }
                        break;
                    }
                }
                n -= 1;
            }
            if failed || (pos.is_none() && new_pos.is_some()) {
                return None;
            }
        }
        pos
    }
}
