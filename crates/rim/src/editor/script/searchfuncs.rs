//! The search builtins: `search()`, `searchpos()`, `searchpair()`, `searchpairpos()`, `searchcount()` and `searchdecl()`, ports of
//! `search_cmn`, `get_search_arg`, `do_searchpair`, `f_searchcount` (`update_search_stat`) and `find_decl` over a port of
//! `searchit` (`search.c`). Positions are a 1-based line and a 0-based byte column, as Neovim's `pos_T`.

use std::time::{Duration, Instant};

use piece_tree::{Regex, Text};

use super::{Value, funcs::int, value::DictMap};
use crate::editor::{Editor, graphemes};

/// `pos_T` without `coladd`: a 1-based line (0 is none) and a byte column.
type Pos = (usize, usize);

const MAXCOL: usize = 0x7fff_ffff;

/// The `SP_*` flags of the flags argument.
#[derive(Clone, Copy, Default)]
struct Sp {
    start: bool,
    end: bool,
    retcount: bool,
    nomove: bool,
    subpat: bool,
    repeat: bool,
    setpcmark: bool,
    column: bool,
}

/// The `SEARCH_*` options of `searchit` that the builtins use.
#[derive(Clone, Copy, Default)]
struct Opts {
    start: bool,
    end: bool,
    col: bool,
}

/// A pattern made ready for `searchit`: the text regex, and the one that tells which group matched (`first_submatch`).
struct Pat {
    re: Regex,
    groups: regex::Regex,
}

impl Pat {
    /// `search_regcomp`: 'ignorecase' and 'smartcase' apply, `^` and `$` are the ends of a line.
    // shortcut: the pattern is a Rust regex, not Vim's syntax (as `match()`), until rim has a Vim regex engine
    fn new(e: &Editor, pat: &str, smartcase: bool) -> Result<Pat, String> {
        let o = &e.buf.opts;
        let (bare, _) = crate::editor::search::case_flags(pat);
        let ic =
            o.ignorecase && !(smartcase && o.smartcase && bare.chars().any(char::is_uppercase));
        let full = format!(
            "(?m){}",
            crate::editor::search::with_case_in(pat, ic, true, o)
        );
        let bad = || crate::editor::search::bad_pattern(pat, o);
        Ok(Pat {
            re: Regex::new(&full).map_err(|_| bad())?,
            groups: regex::Regex::new(&full).map_err(|_| bad())?,
        })
    }
}

/// `search_regcomp` of a pattern `do_search` takes (`qf_jump_goto_line`): None for one that does not compile.
pub(in crate::editor) fn search_regex(e: &Editor, pat: &str) -> Option<Regex> {
    Pat::new(e, pat, true).ok().map(|p| p.re)
}

/// What `vim_regexec_multi` found for a line: the start and end, relative to that line (`regmatch.startpos[0]`,
/// `endpos[0]`), and the number of lines the match touches (`nmatched`).
#[derive(Clone, Copy)]
struct Found {
    start: Pos,
    end: Pos,
    nmatched: usize,
    /// The match in the text, for `first_submatch`.
    abs: (usize, usize),
}

/// The text searched and the limits of one `searchit` call (`searchit_arg_T`).
struct Search<'a> {
    /// The buffer text with the line break of its last line (`search::eol_hay`).
    text: &'a Text,
    re: &'a Regex,
    /// The pattern again, to tell which group matched (`first_submatch`); none when no caller asks.
    groups: Option<&'a regex::Regex>,
    /// `p_ws`.
    wrap: bool,
    /// `sa_stop_lnum`: 0 for none.
    stop_lnum: usize,
    deadline: Option<Instant>,
    timed_out: bool,
    /// 'cpoptions' has `c`: a search goes on from the end of a match.
    from_match_end: bool,
    /// `end_pos` of the last match found: its end, or its start with `SEARCH_END`.
    end_pos: Pos,
    /// `sa_wrapped`: the search went on at the other end of the text.
    wrapped: bool,
    /// The bytes of the last match found in `text`.
    abs: (usize, usize),
}

impl Search<'_> {
    fn line_count(&self) -> usize {
        self.text.line_count() - 1
    }

    /// The text of line `lnum` (1-based); empty past the last line.
    fn line(&self, lnum: usize) -> std::borrow::Cow<'_, str> {
        if lnum == 0 || lnum > self.line_count() {
            "".into()
        } else {
            self.text.line(lnum - 1)
        }
    }

    fn passed(&self) -> bool {
        self.deadline.is_some_and(|d| Instant::now() >= d)
    }

    /// The line (1-based) and byte column of an offset of the text.
    fn pos(&self, off: usize) -> Pos {
        let l = self.text.offset_to_line(off);
        (l + 1, off - self.text.line_to_offset(l))
    }

    /// `vim_regexec_multi` at line `lnum` from byte `col`: the first match that starts in that line at or after `col` (its line
    /// break included); else the line where the next match starts, if any, so a caller can go there at once.
    fn exec(&self, lnum: usize, col: usize) -> Result<Found, Option<usize>> {
        let start = self.text.line_to_offset(lnum - 1);
        let end = self.text.line_end(lnum - 1);
        let from = (start + col).min(end);
        let Some(m) = self.text.find_from(self.re, from) else {
            return Err(None);
        };
        // A match from the next line on is not this line's; one on the line break is (`$`, `\n`).
        if m.start > end {
            let l = self.pos(m.start).0;
            return Err((l <= self.line_count()).then_some(l));
        }
        let (el, ec) = self.pos(m.end);
        Ok(Found {
            start: (0, m.start - start),
            end: (el - lnum, ec),
            nmatched: el - lnum + 1,
            abs: (m.start, m.end),
        })
    }

    /// The last line at or above `lnum` (1-based) where a match starts, for a backward walk to go there at once.
    fn last_line_with_match(&self, lnum: usize) -> Option<usize> {
        // (The last line has its line break too.)
        let end = self.text.line_end(lnum - 1);
        let m = self.text.rfind_before(self.re, end + 1)?;
        Some(self.pos(m.start).0)
    }

    /// `first_submatch`: the number of the first group that took part in the match, 0 for none.
    fn first_submatch(&self, f: &Found) -> usize {
        let l0 = self.text.offset_to_line(f.abs.0);
        let (a, b) = (
            self.text.line_to_offset(l0),
            self.text.line_end(self.text.offset_to_line(f.abs.1)),
        );
        let hay = self.text.slice(a..b);
        let Some(c) = self.groups.and_then(|g| g.captures_at(&hay, f.abs.0 - a)) else {
            return 0;
        };
        (1..c.len()).find(|&i| c.get(i).is_some()).unwrap_or(0)
    }

    /// The bytes of the cluster at `col` of `line` (`utfc_ptr2len`), 0 at the end.
    fn clen(line: &str, col: usize) -> usize {
        if col >= line.len() {
            0
        } else {
            graphemes::next(line, col) - col
        }
    }

    /// `searchit` with a count of 1: the match after (or before) `pos`, which it moves there; the number of the first group that
    /// matched plus one, None when there is none.
    fn searchit(&mut self, pos: &mut Pos, forward: bool, options: Opts) -> Option<usize> {
        self.searchit_first(pos, forward, options, &mut true)
    }

    /// [`Search::searchit`] for one round of the count of a single call: `first_match` is cleared once a match is found (with
    /// `SEARCH_END` only the first round compares the end of a match).
    fn searchit_first(
        &mut self,
        pos: &mut Pos,
        forward: bool,
        options: Opts,
        first_match: &mut bool,
    ) -> Option<usize> {
        let count = self.line_count();
        let start_char_len = if pos.1 == MAXCOL {
            0
        } else if pos.0 >= 1 && pos.0 <= count && pos.1 < MAXCOL - 2 {
            let line = self.line(pos.0);
            if line.len() <= pos.1 {
                1
            } else {
                Self::clen(&line, pos.1)
            }
        } else {
            1
        };
        let extra_col = if forward == options.start {
            0
        } else {
            start_char_len
        };
        let start_pos = *pos;
        let mut at_first_line = true;
        if pos.0 == 0 {
            *pos = (1, 0);
            at_first_line = false;
        }
        let mut lnum: isize;
        if !forward && start_pos.1 == 0 && !options.start {
            lnum = pos.0 as isize - 1;
            at_first_line = false;
        } else {
            lnum = pos.0 as isize;
        }
        let dir: isize = if forward { 1 } else { -1 };
        for wrapped in [false, true] {
            while lnum > 0 && lnum as usize <= count {
                let l = lnum as usize;
                if self.stop_lnum != 0
                    && (if forward {
                        l > self.stop_lnum
                    } else {
                        l < self.stop_lnum
                    })
                {
                    break;
                }
                if self.passed() {
                    self.timed_out = true;
                    break;
                }
                let col = if at_first_line && options.col {
                    pos.1
                } else {
                    0
                };
                let mut next = lnum + dir;
                match self.exec(l, col) {
                    Ok(m) => {
                        if let Some(r) = self.take_match(
                            pos,
                            l,
                            m,
                            forward,
                            at_first_line,
                            wrapped,
                            start_pos,
                            extra_col,
                            options,
                            first_match,
                        ) {
                            return Some(r);
                        }
                    }
                    Err(skip) => {
                        // No match starts in this line: go on to the next line that has one (`vim_regexec_multi` on each line between
                        // finds none), stopping where the second round started.
                        let target = if forward {
                            skip.map_or(count as isize + 1, |s| s as isize)
                        } else {
                            self.last_line_with_match(l).map_or(0, |s| s as isize)
                        };
                        if wrapped
                            && (if forward {
                                (lnum..target).contains(&(start_pos.0 as isize))
                            } else {
                                (target + 1..=lnum).contains(&(start_pos.0 as isize))
                            })
                        {
                            break;
                        }
                        if (forward && target > lnum + 1) || (!forward && target < lnum - 1) {
                            next = target;
                        }
                    }
                }
                if wrapped && l == start_pos.0 {
                    break;
                }
                lnum = next;
                at_first_line = false;
            }
            at_first_line = false;
            if !self.wrap || self.stop_lnum != 0 || self.timed_out || wrapped {
                break;
            }
            lnum = if forward { 1 } else { count as isize };
            self.wrapped = true;
        }
        None
    }

    /// The match of line `l` as `searchit` checks it: in the first line a forward search wants one after the cursor and a backward
    /// one the last before it. Sets `pos` and gives the result when it is good.
    #[allow(clippy::too_many_arguments)]
    fn take_match(
        &mut self,
        pos: &mut Pos,
        l: usize,
        mut m: Found,
        forward: bool,
        at_first_line: bool,
        wrapped: bool,
        start_pos: Pos,
        extra_col: usize,
        options: Opts,
        first_match: &mut bool,
    ) -> Option<usize> {
        let count = self.line_count();
        let mut submatch_of = m;
        if forward && at_first_line {
            let mut ptr = if l + m.start.0 > count {
                String::new()
            } else {
                self.line(l + m.start.0).into_owned()
            };
            loop {
                if m.start.0 != 0 {
                    break;
                }
                let before = if options.end && *first_match {
                    m.nmatched == 1 && (m.end.1 as isize - 1) < (start_pos.1 + extra_col) as isize
                } else {
                    (m.start.1 as isize - isize::from(m.start.1 >= ptr.len()))
                        < (start_pos.1 + extra_col) as isize
                };
                if !before {
                    break;
                }
                let mut matchcol;
                if self.from_match_end {
                    if m.nmatched > 1 {
                        return None;
                    }
                    matchcol = m.end.1;
                    if matchcol == m.start.1 && matchcol < ptr.len() {
                        matchcol += Self::clen(&ptr, matchcol);
                    }
                } else {
                    matchcol = m.start.1;
                    if matchcol < ptr.len() {
                        matchcol += Self::clen(&ptr, matchcol);
                    }
                }
                if matchcol == 0 && options.start {
                    break;
                }
                if matchcol >= ptr.len() {
                    return None;
                }
                match self.exec(l, matchcol) {
                    Ok(n) => m = n,
                    Err(_) => return None,
                }
                submatch_of = m;
                if m.start.0 != 0 {
                    break;
                }
                ptr = self.line(l).into_owned();
            }
        }
        if !forward {
            let mut ok = false;
            let mut cur = m;
            let mut ptr = self.line(l).into_owned();
            loop {
                let earlier = if options.end {
                    l + cur.end.0 < start_pos.0
                        || (l + cur.end.0 == start_pos.0
                            && (cur.end.1 as isize - 1) < (start_pos.1 + extra_col) as isize)
                } else {
                    l + cur.start.0 < start_pos.0
                        || (l + cur.start.0 == start_pos.0 && cur.start.1 < start_pos.1 + extra_col)
                };
                if wrapped || earlier {
                    ok = true;
                    m = cur;
                    submatch_of = cur;
                } else {
                    break;
                }
                let matchcol = if self.from_match_end {
                    if cur.nmatched > 1 {
                        break;
                    }
                    let c = cur.end.1;
                    if c == cur.start.1 && c < ptr.len() {
                        c + Self::clen(&ptr, c)
                    } else {
                        c
                    }
                } else {
                    if cur.start.0 > 0 {
                        break;
                    }
                    let c = cur.start.1;
                    if c < ptr.len() {
                        c + Self::clen(&ptr, c)
                    } else {
                        c
                    }
                };
                if matchcol >= ptr.len() {
                    if self.passed() {
                        ok = false;
                    }
                    break;
                }
                match self.exec(l + cur.start.0, matchcol) {
                    Ok(n) => {
                        cur = Found {
                            start: (n.start.0 + cur.start.0, n.start.1),
                            end: (n.end.0 + cur.start.0, n.end.1),
                            ..n
                        }
                    }
                    Err(_) => {
                        if self.passed() {
                            ok = false;
                        }
                        break;
                    }
                }
                ptr = self.line(l + cur.start.0).into_owned();
            }
            if !ok {
                return None;
            }
        }
        self.end_pos = if options.end && m.start != m.end {
            (l + m.start.0, m.start.1)
        } else {
            (l + m.end.0, m.end.1)
        };
        if options.end && !(m.start.0 == m.end.0 && m.start.1 == m.end.1) {
            *pos = (l + m.end.0, m.end.1);
            if m.end.1 == 0 {
                if pos.0 > 1 {
                    pos.0 -= 1;
                    pos.1 = self.line(pos.0).len();
                }
            } else {
                pos.1 -= 1;
                if pos.0 <= count {
                    let line = self.line(pos.0);
                    pos.1 = graphemes::byte_of(&line, graphemes::col_of(&line, pos.1));
                }
            }
        } else {
            *pos = (l + m.start.0, m.start.1);
        }
        *first_match = false;
        self.abs = m.abs;
        if pos.0 > count {
            pos.0 = count;
            pos.1 = self.line(count).len().saturating_sub(1);
        }
        Some(self.first_submatch(&submatch_of) + 1)
    }
}

impl Editor {
    /// The cursor as a `pos_T`.
    fn cursor_pos(&self) -> Pos {
        let l = self.win.line;
        (
            l + 1,
            graphemes::byte_of(&self.buf.doc.text().line(l), self.win.col),
        )
    }

    /// Puts the cursor at a `pos_T`, on the cluster that holds the byte (`check_cursor` follows).
    fn set_cursor_pos(&mut self, (l, c): Pos) {
        let l = l.clamp(1, self.line_count()) - 1;
        let line = self.buf.doc.text().line(l);
        (self.win.line, self.win.col) = (l, graphemes::col_of(&line, c.min(line.len())));
    }

    /// `eval_expr_to_bool`: the value of a skip expression (a String, a Funcref or a partial) as a bool; None after an error.
    fn eval_skip(&mut self, skip: &Value) -> Option<bool> {
        let v = if matches!(skip, Value::Func(_) | Value::Partial(_)) {
            match self.call_value(skip, Vec::new(), None) {
                Ok(v) => v,
                Err(m) => {
                    self.error(m);
                    return None;
                }
            }
        } else {
            super::funcs::eval_expr_typval(self, skip)?
        };
        self.nr_chk(&v).map(|n| n != 0)
    }
}

/// `eval_expr_valid_arg`: an argument that is there and is not an empty String.
fn valid_skip(v: Option<&Value>) -> bool {
    v.is_some_and(|v| !matches!(v, Value::Str(s) if s.is_empty()))
}

/// `get_search_arg`: the direction (true forward) and the flags; None after an error (given). `w` and `W` set `wrap`.
fn get_search_arg(
    e: &mut Editor,
    v: Option<&Value>,
    flags: Option<&mut Sp>,
    wrap: &mut bool,
) -> Option<bool> {
    let Some(v) = v else { return Some(true) };
    let s = e.str_chk(v)?;
    let mut forward = true;
    let mut fl = flags;
    for (i, c) in s.char_indices() {
        match c {
            'b' => forward = false,
            'w' => *wrap = true,
            'W' => *wrap = false,
            _ => {
                let Some(f) = fl.as_deref_mut() else { continue };
                let slot = match c {
                    'c' => &mut f.start,
                    'e' => &mut f.end,
                    'm' => &mut f.retcount,
                    'n' => &mut f.nomove,
                    'p' => &mut f.subpat,
                    'r' => &mut f.repeat,
                    's' => &mut f.setpcmark,
                    'z' => &mut f.column,
                    _ => {
                        e.error(format!("E475: Invalid argument: {}", &s[i..]));
                        return None;
                    }
                };
                *slot = true;
            }
        }
    }
    Some(forward)
}

/// `profile_setlimit`: a deadline `ms` milliseconds away, none for 0 and below.
fn deadline(ms: i64) -> Option<Instant> {
    (ms > 0).then(|| crate::editor::undo::limit_after(Duration::from_millis(ms as u64)))
}

/// `search_cmn`: the line of the match (or the number of the group with `p`), 0 when there is none; `match_pos` gets the line and
/// the byte column (from 1) of the match.
fn search_cmn(e: &mut Editor, a: &[Value], match_pos: &mut Pos, flags: &mut Sp) -> i64 {
    let pat = e.tv_str(&a[0]);
    // (`p_ws`, unless the flags say otherwise.)
    let mut wrap = e.buf.opts.wrapscan;
    let Some(forward) = get_search_arg(e, a.get(1), Some(flags), &mut wrap) else {
        return 0;
    };
    let options = Opts {
        start: flags.start,
        end: flags.end,
        col: flags.column,
    };
    let (mut lnum_stop, mut time_limit, mut use_skip) = (0, 0, false);
    if a.len() > 2 {
        lnum_stop = i64::from(e.nr_chk(&a[2]).unwrap_or(-1) as i32);
        if lnum_stop < 0 {
            return 0;
        }
        if a.len() > 3 {
            time_limit = e.nr_chk(&a[3]).unwrap_or(-1);
            if time_limit < 0 {
                return 0;
            }
            use_skip = valid_skip(a.get(4));
        }
    }
    if flags.repeat || flags.retcount || (flags.nomove && flags.setpcmark) {
        let f = e.tv_str(&a[1]);
        e.error(format!("E475: Invalid argument: {f}"));
        return 0;
    }
    let Some(p) = compile(e, &pat) else { return 0 };
    let text = e.buf.doc.text().clone();
    let from_match_end = e.buf.opts.cpoptions.contains('c');
    let mut s = Search {
        text: &crate::editor::search::eol_hay(&text),
        re: &p.re,
        groups: Some(&p.groups),
        wrap,
        stop_lnum: lnum_stop as usize,
        deadline: deadline(time_limit),
        timed_out: false,
        from_match_end,
        end_pos: (0, 0),
        wrapped: false,
        abs: (0, 0),
    };
    let save_cursor = e.cursor_pos();
    let mut pos = save_cursor;
    let mut firstpos: Pos = (0, 0);
    let mut options = options;
    let mut found;
    loop {
        found = s.searchit(&mut pos, forward, options);
        if firstpos.0 != 0 && pos == firstpos {
            found = None;
        }
        if found.is_none() || !use_skip {
            break;
        }
        if firstpos.0 == 0 {
            firstpos = pos;
        }
        let save = (e.win.line, e.win.col);
        e.set_cursor_pos(pos);
        let r = e.eval_skip(&a[4]);
        (e.win.line, e.win.col) = save;
        match r {
            None => {
                found = None;
                break;
            }
            Some(false) => break,
            Some(true) => {}
        }
        options.start = false;
    }
    let mut retval = 0;
    if let Some(sub) = found {
        retval = if flags.subpat {
            sub as i64
        } else {
            pos.0 as i64
        };
        if flags.setpcmark {
            e.set_jump();
        }
        e.set_cursor_pos(pos);
        *match_pos = (pos.0, pos.1 + 1);
        e.clamp_normal();
    }
    if flags.nomove {
        e.set_cursor_pos(save_cursor);
    } else {
        e.win.want_set = true;
    }
    retval
}

/// The pattern of a search builtin; an empty one is the last search pattern (`E35` without one).
fn compile(e: &mut Editor, pat: &str) -> Option<Pat> {
    let pat = if pat.is_empty() {
        match &e.last_search {
            Some(s) => s.pat.clone(),
            None => {
                e.error("E35: No previous regular expression");
                return None;
            }
        }
    } else {
        pat.to_string()
    };
    match Pat::new(e, &pat, true) {
        Ok(p) => Some(p),
        Err(m) => {
            e.error(m);
            None
        }
    }
}

/// `search({pattern} [, {flags} [, {stopline} [, {timeout} [, {skip}]]]])`.
pub(super) fn f_search(e: &mut Editor, a: &[Value]) -> Value {
    int(search_cmn(e, a, &mut (0, 0), &mut Sp::default()))
}

/// `searchpos(...)`: `[lnum, col]`, with the group number after them for the `p` flag.
pub(super) fn f_searchpos(e: &mut Editor, a: &[Value]) -> Value {
    let (mut mp, mut flags) = ((0, 0), Sp::default());
    let n = search_cmn(e, a, &mut mp, &mut flags);
    let (l, c) = if n > 0 {
        (mp.0 as i64, mp.1 as i64)
    } else {
        (0, 0)
    };
    let mut v = vec![int(l), int(c)];
    if flags.subpat {
        v.push(int(n));
    }
    Value::list(v)
}

/// `searchpair_cmn`: the arguments of `searchpair()` and `searchpairpos()` checked, then `do_searchpair`.
fn searchpair_cmn(e: &mut Editor, a: &[Value], match_pos: &mut Pos) -> i64 {
    let (Some(spat), Some(mpat), Some(epat)) =
        (e.str_chk(&a[0]), e.str_chk(&a[1]), e.str_chk(&a[2]))
    else {
        return 0;
    };
    let mut flags = Sp::default();
    // (`p_ws`, unless the flags say otherwise.)
    let mut wrap = e.buf.opts.wrapscan;
    let Some(forward) = get_search_arg(e, a.get(3), Some(&mut flags), &mut wrap) else {
        return 0;
    };
    if flags.end || flags.subpat || (flags.nomove && flags.setpcmark) {
        let f = e.tv_str(&a[3]);
        e.error(format!("E475: Invalid argument: {f}"));
        return 0;
    }
    if flags.repeat {
        wrap = false;
    }
    let (mut lnum_stop, mut time_limit) = (0, 0);
    let skip = if a.len() > 4 {
        Some(a[4].clone())
    } else {
        None
    };
    if a.len() > 5 {
        lnum_stop = i64::from(e.nr_chk(&a[5]).unwrap_or(-1) as i32);
        if lnum_stop < 0 {
            let s = e.tv_str(&a[5]);
            e.error(format!("E475: Invalid argument: {s}"));
            return 0;
        }
        if a.len() > 6 {
            time_limit = e.nr_chk(&a[6]).unwrap_or(-1);
            if time_limit < 0 {
                let s = e.tv_str(&a[6]);
                e.error(format!("E475: Invalid argument: {s}"));
                return 0;
            }
        }
    }
    do_searchpair(
        e,
        (&spat, &mpat, &epat),
        forward,
        wrap,
        skip.as_ref(),
        flags,
        match_pos,
        lnum_stop as usize,
        time_limit,
    )
}

/// `do_searchpair`: the match of the pair around the cursor, skipping nested pairs; the line (or with `m` the count), 0 for none
/// and -1 when the skip expression failed.
#[allow(clippy::too_many_arguments)]
fn do_searchpair(
    e: &mut Editor,
    (spat, mpat, epat): (&str, &str, &str),
    forward: bool,
    wrap: bool,
    skip: Option<&Value>,
    flags: Sp,
    match_pos: &mut Pos,
    lnum_stop: usize,
    time_limit: i64,
) -> i64 {
    // pat2 finds the start and the end (in nested pairs), pat3 the middle too (in the top pair). 'cpoptions' is empty here.
    let pat2 = format!("({spat})|({epat})");
    let pat3 = if mpat.is_empty() {
        pat2.clone()
    } else {
        format!("({spat})|({epat})|({mpat})")
    };
    let compile = |e: &mut Editor, p: &str| match Pat::new(e, p, true) {
        Ok(p) => Some(p),
        Err(_) => {
            e.error(crate::editor::search::bad_pattern(p, &e.buf.opts));
            None
        }
    };
    let (Some(p2), Some(p3)) = (compile(e, &pat2), compile(e, &pat3)) else {
        return 0;
    };
    let use_skip = valid_skip(skip);
    let text = e.buf.doc.text().clone();
    let dl = deadline(time_limit);
    let save_cursor = e.cursor_pos();
    let mut pos = save_cursor;
    let (mut firstpos, mut foundpos): (Pos, Pos) = ((0, 0), (0, 0));
    let mut options = Opts {
        start: flags.start,
        ..Opts::default()
    };
    let mut inner = false;
    let (mut nest, mut retval) = (1i64, 0i64);
    loop {
        let pat = if inner { &p2 } else { &p3 };
        let mut s = Search {
            text: &crate::editor::search::eol_hay(&text),
            re: &pat.re,
            groups: Some(&pat.groups),
            wrap,
            stop_lnum: lnum_stop,
            deadline: dl,
            timed_out: false,
            from_match_end: false,
            end_pos: (0, 0),
            wrapped: false,
            abs: (0, 0),
        };
        let n = s.searchit(&mut pos, forward, options);
        let Some(n) = n.filter(|_| !(firstpos.0 != 0 && pos == firstpos)) else {
            break;
        };
        if firstpos.0 == 0 {
            firstpos = pos;
        }
        if pos == foundpos {
            // The same match again (a `\zs` at the end of a pattern searching backward): one char on.
            pos = if forward {
                incl(&text, pos)
            } else {
                decl(&text, pos)
            };
        }
        foundpos = pos;
        options.start = false;
        if use_skip {
            let save = (e.win.line, e.win.col);
            e.set_cursor_pos(pos);
            let r = e.eval_skip(skip.expect("valid_skip"));
            (e.win.line, e.win.col) = save;
            match r {
                None => {
                    e.set_cursor_pos(save_cursor);
                    retval = -1;
                    break;
                }
                Some(true) => continue,
                Some(false) => {}
            }
        }
        if (!forward && n == 3) || (forward && n == 2) {
            nest += 1;
            inner = true;
        } else {
            nest -= 1;
            if nest == 1 {
                inner = false;
            }
        }
        if nest == 0 {
            if flags.retcount {
                retval += 1;
            } else {
                retval = pos.0 as i64;
            }
            if flags.setpcmark {
                e.set_jump();
            }
            e.set_cursor_pos(pos);
            if !flags.repeat {
                break;
            }
            nest = 1;
        }
    }
    let cur = e.cursor_pos();
    *match_pos = (cur.0, cur.1 + 1);
    if flags.nomove || retval == 0 {
        e.set_cursor_pos(save_cursor);
    }
    retval
}

/// `incl`: one char on, to the next line at the end of one.
fn incl(text: &Text, (l, c): Pos) -> Pos {
    let line = text.line(l - 1);
    if c < line.len() {
        let n = graphemes::next(&line, c);
        if n < line.len() || l >= text.line_count() {
            return (l, n);
        }
    }
    if l < text.line_count() {
        (l + 1, 0)
    } else {
        (l, c)
    }
}

/// `decl`: one char back, to the end of the line above at the start of one.
fn decl(text: &Text, (l, c): Pos) -> Pos {
    if c > 0 {
        let line = text.line(l - 1);
        return (l, graphemes::prev(&line, c.min(line.len())));
    }
    if l > 1 {
        (l - 1, text.line(l - 2).len())
    } else {
        (l, c)
    }
}

/// `current_search` of `gn` and `gN` (and `dgn`...): the next (previous) match of the last search pattern, or the one under the cursor,
/// becomes a Visual area; in Visual mode the area is extended to it. False when there is none (the caller beeps), the cursor left as
/// it was. 'wrapscan' applies only to the second search, the first one starts again from the other end of the text.
pub(in crate::editor) fn current_search(e: &mut Editor, count: usize, forward: bool) -> bool {
    let visual = matches!(e.mode, crate::editor::Mode::Visual(_));
    // ('selection' exclusive: the cursor one char past the end of the area is the caller's to correct first.)
    let Some(p) = compile(e, "") else {
        return false;
    };
    let text = e.buf.doc.text().clone();
    let cursor = e.cursor_pos();
    let to_pos_t = |(l, c): crate::editor::Pos| (l + 1, graphemes::byte_of(&text.line(l), c));
    let anchor = to_pos_t(e.anchor);
    let skip_first_backward = forward && visual && cursor < anchor;
    let mut pos = cursor;
    if visual {
        pos = if forward {
            inc_vim(&text, pos, true)
        } else {
            dec_vim(&text, pos, true)
        };
    }
    let wrap = e.buf.opts.wrapscan;
    let mut s = Search {
        text: &crate::editor::search::eol_hay(&text),
        re: &p.re,
        groups: Some(&p.groups),
        wrap,
        stop_lnum: 0,
        deadline: None,
        timed_out: false,
        from_match_end: e.buf.opts.cpoptions.contains('c'),
        end_pos: (0, 0),
        wrapped: false,
        abs: (0, 0),
    };
    // `is_zero_width`: the first match of the text, from its start.
    let mut z = (0, 0);
    if s.searchit(&mut z, true, Opts::default()).is_none() {
        return false;
    }
    let zero_width = match s.exec(z.0, z.1) {
        Ok(f) => f.start == (0, z.1) && f.end == (0, z.1),
        Err(_) => false,
    };
    let mut end_pos = pos;
    for i in 0..2 {
        if forward && i == 0 && skip_first_backward {
            continue;
        }
        // The trick is to search backward first and then forward, so that a match under the cursor is found (`gN` the other way).
        let dir = if forward { i == 1 } else { i == 0 };
        let opts = Opts {
            end: !dir && !zero_width,
            ..Opts::default()
        };
        end_pos = pos;
        // (No wrapping in the first round.)
        s.wrap = i == 1 && wrap;
        let mut found = true;
        for _ in 0..if i == 1 { count } else { 1 } {
            if s.searchit(&mut pos, dir, opts).is_none() {
                found = false;
                break;
            }
        }
        if found {
            end_pos = s.end_pos;
        } else if i == 1 {
            return false;
        } else {
            // From the other end of the text.
            pos = if forward {
                (0, 0)
            } else {
                (text.line_count(), text.line(text.line_count() - 1).len())
            };
        }
    }
    let from_pos_t = |(l, c): Pos| {
        let l = l.clamp(1, text.line_count()) - 1;
        let line = text.line(l);
        (l, graphemes::col_of(&line, c.min(line.len())))
    };
    let start_pos = pos;
    let mut va = if visual { anchor } else { start_pos };
    let mut cur = end_pos;
    if va < end_pos && forward {
        cur = if skip_first_backward {
            pos
        } else {
            dec_vim(&text, cur, false)
        };
    } else if visual && cur < va && forward {
        cur = pos;
    }
    // ('selection' exclusive: the correction depends on the direction.)
    if e.sel_exclusive() {
        if forward && va <= cur {
            cur = inc_vim(&text, cur, false);
        } else if !forward && cur <= va {
            va = inc_vim(&text, va, false);
        }
    }
    e.anchor = from_pos_t(va);
    (e.win.line, e.win.col) = from_pos_t(cur);
    e.mode = crate::editor::Mode::Visual(crate::editor::VKind::Char);
    e.win.want_set = true;
    true
}

/// `inc`, or `incl` (`skip_nul`: past the end of a line to the next one).
fn inc_vim(text: &Text, (l, c): Pos, skip_nul: bool) -> Pos {
    let line = text.line(l - 1);
    if c < line.len() {
        let n = graphemes::next(&line, c);
        if n < line.len() || !skip_nul {
            return (l, n);
        }
        // (`incl`: on from the NUL too.)
        return if l < text.line_count() {
            (l + 1, 0)
        } else {
            (l, n)
        };
    }
    if l < text.line_count() {
        (l + 1, 0)
    } else {
        (l, c)
    }
}

/// `dec`, or `decl` (`skip_nul`: to the last char of the line above, not its end).
fn dec_vim(text: &Text, (l, c): Pos, skip_nul: bool) -> Pos {
    if c > 0 {
        let line = text.line(l - 1);
        return (l, graphemes::prev(&line, c.min(line.len())));
    }
    if l > 1 {
        let line = text.line(l - 2);
        let n = line.len();
        if skip_nul && n > 0 {
            return (l - 1, graphemes::prev(&line, n));
        }
        return (l - 1, n);
    }
    (l, c)
}

/// `searchpair({start}, {middle}, {end} [, {flags} [, {skip} [, {stopline} [, {timeout}]]]])`.
pub(super) fn f_searchpair(e: &mut Editor, a: &[Value]) -> Value {
    int(searchpair_cmn(e, a, &mut (0, 0)))
}

/// `searchpairpos(...)`: `[lnum, col]` of the match, `[0, 0]` for none.
pub(super) fn f_searchpairpos(e: &mut Editor, a: &[Value]) -> Value {
    let mut mp = (0, 0);
    let (l, c) = if searchpair_cmn(e, a, &mut mp) > 0 {
        (mp.0 as i64, mp.1 as i64)
    } else {
        (0, 0)
    };
    Value::list(vec![int(l), int(c)])
}

/// The state `update_search_stat` keeps between calls (its `static` variables).
#[derive(Default)]
pub(in crate::editor) struct SearchStat {
    lastpos: Pos,
    cur: i64,
    cnt: i64,
    exact_match: bool,
    incomplete: i64,
    last_maxcount: i64,
    chgtick: u64,
    lastpat: Option<String>,
    lbuf: usize,
}

/// `searchcount([{options}])` (`f_searchcount`, `update_search_stat` with `dirc` 0): where the cursor is among the matches of the
/// last search pattern (or `pattern`).
pub(super) fn f_searchcount(e: &mut Editor, a: &[Value]) -> Value {
    let mut pos = e.cursor_pos();
    let (mut pattern, mut maxcount, mut timeout, mut recompute) =
        (None, e.buf.opts.maxsearchcount as i64, 40i64, true);
    let out = DictMap::new();
    if let Some(v) = a.first() {
        // `tv_check_for_nonnull_dict_arg`.
        let Value::Dict(d) = v else {
            e.error("E1206: Dictionary required for argument 1");
            return Value::dict(out);
        };
        let get = |k: &str| d.borrow().get(k).cloned();
        if let Some(v) = get("timeout") {
            let Some(n) = e.nr_chk(&v) else {
                return Value::dict(out);
            };
            timeout = i64::from(n as i32);
        }
        if let Some(v) = get("maxcount") {
            let Some(n) = e.nr_chk(&v) else {
                return Value::dict(out);
            };
            maxcount = i64::from(n as i32);
        }
        if let Some(v) = get("recompute") {
            let Some(n) = e.nr_chk(&v) else {
                return Value::dict(out);
            };
            recompute = n != 0;
        }
        if let Some(v) = get("pattern") {
            let Some(s) = e.str_chk(&v) else {
                return Value::dict(out);
            };
            pattern = Some(s);
        }
        if let Some(v) = get("pos") {
            let Value::List(l) = &v else {
                e.error("E475: Invalid argument: pos");
                return Value::dict(out);
            };
            let items = l.borrow().to_vec();
            if items.len() != 3 {
                e.error("E475: Invalid argument: List format should be [lnum, col, off]");
                return Value::dict(out);
            }
            let Some(lnum) = e.nr_chk(&items[0]) else {
                return Value::dict(out);
            };
            let Some(col) = e.nr_chk(&items[1]) else {
                return Value::dict(out);
            };
            if e.nr_chk(&items[2]).is_none() {
                return Value::dict(out);
            }
            pos = (lnum.max(0) as usize, (col - 1).max(0) as usize);
        }
    }
    let pat = match pattern {
        Some(p) if p.is_empty() => return Value::dict(out),
        Some(p) => p,
        None => match &e.last_search {
            Some(s) if !s.pat.is_empty() => s.pat.clone(),
            _ => return Value::dict(out),
        },
    };
    let Some(st) = e.update_search_stat(0, pos, pos, &pat, recompute, maxcount, timeout) else {
        e.error(crate::editor::search::bad_pattern(&pat, &e.buf.opts));
        return Value::dict(out);
    };
    let mut out = out;
    for (k, v) in [
        ("current", st.cur),
        ("total", st.cnt),
        ("exact_match", i64::from(st.exact_match)),
        ("incomplete", st.incomplete),
        ("maxcount", st.last_maxcount),
    ] {
        out.insert(k.into(), int(v));
    }
    Value::dict(out)
}

/// What `update_search_stat` gives (`searchstat_T`).
#[derive(Clone, Copy)]
pub(in crate::editor) struct Stat {
    pub cur: i64,
    pub cnt: i64,
    pub exact_match: bool,
    pub incomplete: i64,
    pub last_maxcount: i64,
}

impl Editor {
    /// `update_search_stat`: where `p` is among the matches of `pat`, `dirc` (`b'/'`, `b'?'`, 0 for `searchcount()`) the direction of the
    /// search that went there from `cursor`; a search on from the last place goes one up or down without counting again. None when the
    /// pattern does not compile.
    #[allow(clippy::too_many_arguments)]
    pub(in crate::editor) fn update_search_stat(
        &mut self,
        dirc: u8,
        p: Pos,
        cursor: Pos,
        pat: &str,
        recompute: bool,
        maxcount: i64,
        timeout: i64,
    ) -> Option<Stat> {
        // (`searchit` with `RE_LAST`: `search_regcomp` takes `no_smartcase` from the last pattern, `*` and `#` set it.)
        let scs = !self.last_search.as_ref().is_some_and(|s| s.no_scs);
        let re = Pat::new(self, pat, scs).ok()?;
        let tick = self.buf.changedtick;
        let cpo_c = self.buf.opts.cpoptions.contains('c');
        let buf = self.buf.id;
        let text = self.buf.doc.text().clone();
        let st = &mut self.search_stat;
        let stat = |st: &SearchStat| Stat {
            cur: st.cur,
            cnt: st.cnt,
            exact_match: st.exact_match,
            incomplete: st.incomplete,
            last_maxcount: st.last_maxcount,
        };
        if dirc == 0 && !recompute && st.lastpos.0 != 0 {
            return Some(stat(st));
        }
        st.last_maxcount = maxcount;
        let wraparound = (dirc == b'?' && st.lastpos < p) || (dirc == b'/' && p < st.lastpos);
        let same = st.chgtick == tick
            && st.lastpat.as_deref() == Some(pat)
            && st.lastpos == cursor
            && st.lbuf == buf;
        if !same || wraparound || st.cur < 0 || (maxcount > 0 && st.cur > maxcount) || recompute {
            (
                st.cur,
                st.cnt,
                st.exact_match,
                st.incomplete,
                st.lastpos,
                st.lbuf,
            ) = (0, 0, false, 0, (0, 0), buf);
        }
        // Searching backwards and having jumped to the first match, `cur` stays over 1.
        if st.lastpos == cursor
            && !wraparound
            && (if dirc == 0 || dirc == b'/' {
                st.cur < st.cnt
            } else {
                st.cur > 1
            })
        {
            st.cur += match dirc {
                0 => 0,
                b'/' => 1,
                _ => -1,
            };
        } else {
            let mut s = Search {
                text: &crate::editor::search::eol_hay(&text),
                re: &re.re,
                groups: Some(&re.groups),
                wrap: false,
                stop_lnum: 0,
                deadline: None,
                timed_out: false,
                from_match_end: cpo_c,
                end_pos: (0, 0),
                wrapped: false,
                abs: (0, 0),
            };
            let limit = deadline(timeout);
            let mut done_search = false;
            let mut lastpos = st.lastpos;
            while s.searchit(&mut lastpos, true, Opts::default()).is_some() {
                done_search = true;
                if limit.is_some_and(|d| Instant::now() >= d) {
                    st.incomplete = 1;
                    break;
                }
                st.cnt += 1;
                // `endpos` of `searchit`: the end of the match just found.
                let endpos = match_end(&s, lastpos);
                if lastpos <= p {
                    st.cur = st.cnt;
                    if p < endpos {
                        st.exact_match = true;
                    }
                }
                if maxcount > 0 && st.cnt > maxcount {
                    st.incomplete = 2;
                    break;
                }
            }
            if done_search {
                (st.lastpat, st.chgtick, st.lbuf, st.lastpos) =
                    (Some(pat.to_string()), tick, buf, p);
            }
        }
        Some(stat(st))
    }
}

/// The end of the match that starts at `pos` (`end_pos` of `searchit`), as a line and a byte column.
fn match_end(s: &Search, pos: Pos) -> Pos {
    match s.exec(pos.0, pos.1) {
        Ok(f) if f.start == (0, pos.1) => (pos.0 + f.end.0, f.end.1),
        _ => pos,
    }
}

/// `searchdecl({name} [, {global} [, {thisblock}]])`: `find_decl` of `gd`/`gD`; 0 when the declaration was found (the cursor is on
/// it), 1 when not.
pub(super) fn f_searchdecl(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.str_chk(&a[0]);
    let (mut locally, mut thisblock, mut error) = (true, false, false);
    if let Some(v) = a.get(1) {
        match e.nr_chk(v) {
            Some(n) => locally = n == 0,
            None => error = true,
        }
        if !error && let Some(v) = a.get(2) {
            match e.nr_chk(v) {
                Some(n) => thisblock = n != 0,
                None => error = true,
            }
        }
    }
    match name {
        Some(name) if !error => int(i64::from(!find_decl(e, &name, locally, thisblock))),
        _ => int(1),
    }
}

/// `is_ident`: whether byte `offset` of `line` is outside a C string and comment.
fn is_ident(line: &[u8], offset: usize) -> bool {
    let (mut incomment, mut instring, mut prev) = (false, 0u8, 0u8);
    for &c in line.iter().take(offset) {
        if instring != 0 {
            if prev != b'\\' && c == instring {
                instring = 0;
            }
        } else if (c == b'"' || c == b'\'') && !incomment {
            instring = c;
        } else if incomment {
            if prev == b'*' && c == b'/' {
                incomment = false;
            }
        } else if prev == b'/' && c == b'*' {
            incomment = true;
        } else if prev == b'/' && c == b'/' {
            return false;
        }
        prev = c;
    }
    !incomment && instring == 0
}

/// `find_decl`: the first use of `name` in the function the cursor is in (`locally`, from the blank line above its `{`) or in the
/// file, outside comments, before the cursor line; the cursor goes there. False (the cursor stays) when there is none.
fn find_decl(e: &mut Editor, name: &str, locally: bool, thisblock: bool) -> bool {
    // `\V\<name\>` for a keyword, `\Vname` else; 'smartcase' is off.
    let word = name
        .chars()
        .next()
        .is_some_and(|c| super::super::wordclass::iswordc(c, &e.buf.opts.kw));
    let esc = regex::escape(name);
    let pat = if word { format!(r"\<{esc}\>") } else { esc };
    let Ok(p) = Pat::new(e, &pat, false) else {
        return false;
    };
    let text = e.buf.doc.text().clone();
    let old_pos = e.cursor_pos();
    let par_line = if locally && let Some((p, _)) = e.findpar(false, 1, e.win.line, b'{', false) {
        e.set_jump();
        let mut l = p.l;
        let par = l + 1;
        while l > 0 && !text.line(l).trim_start_matches([' ', '\t']).is_empty() {
            l -= 1;
        }
        e.set_cursor_pos((l + 1, 0));
        par
    } else {
        e.set_jump();
        e.set_cursor_pos((1, 0));
        1
    };
    let mut cursor = (e.win.line + 1, 0);
    let mut found_pos: Pos = (0, 0);
    let mut options = Opts::default();
    let mut s = Search {
        text: &crate::editor::search::eol_hay(&text),
        re: &p.re,
        groups: Some(&p.groups),
        wrap: false,
        stop_lnum: 0,
        deadline: None,
        timed_out: false,
        from_match_end: e.buf.opts.cpoptions.contains('c'),
        end_pos: (0, 0),
        wrapped: false,
        abs: (0, 0),
    };
    let mut t;
    loop {
        t = s.searchit(&mut cursor, true, options).is_some();
        if cursor.0 >= old_pos.0 {
            t = false;
        }
        if thisblock && t {
            // `findmatchlimit(NULL, '}', FM_FORWARD, maxtravel)`: a `}` past `maxtravel` (to the start line) is after the start
            // line, which the check below leaves alone, so the limit needs no port.
            let cpo = &e.buf.opts.cpoptions;
            if let Some((l, c, _)) = e.findmatchlimit(
                cursor.0 - 1,
                cursor.1,
                '}',
                1,
                (cpo.contains('%'), cpo.contains('M')),
                &e.buf.opts.matchpairs,
            ) && l + 1 < old_pos.0
            {
                cursor = (l + 1, c);
                continue;
            }
        }
        if !t {
            if found_pos.0 != 0 {
                cursor = found_pos;
                t = true;
            }
            break;
        }
        let line = text.line(cursor.0 - 1);
        if e.get_leader_len(&line, false, true).len > 0 {
            cursor = (cursor.0 + 1, 0);
            continue;
        }
        let valid = is_ident(line.as_bytes(), cursor.1);
        if !valid && found_pos.0 != 0 {
            cursor = found_pos;
            break;
        }
        if valid && !locally {
            break;
        }
        if valid && cursor.0 >= par_line {
            if found_pos.0 != 0 {
                cursor = found_pos;
            }
            break;
        }
        found_pos = if valid { cursor } else { (0, 0) };
        options.start = false;
    }
    if t {
        e.set_cursor_pos(cursor);
        e.win.want_set = true;
        // `reset_search_dir`: `n` searches forward now.
        if let Some(s) = e.last_search.as_mut() {
            s.back = false;
        }
    } else {
        e.set_cursor_pos(old_pos);
    }
    t
}

/// `searchit` of the search commands (`do_search`: `n`, `N`, `/`, `?`, 'incsearch'): the match of `re` after (before) byte `cur` (none: from
/// before the first line forward, past the last one backward, as `do_search` puts a char offset that leaves the text),
/// with `SEARCH_END` for `end`, 'wrapscan' and 'cpoptions' `c`; `first_match` is kept over the rounds of a count. Whether it
/// wrapped; `TimedOut` past `deadline` (`sa_tm`).
pub(in crate::editor) fn search_from(
    e: &Editor,
    re: &Regex,
    cur: Option<usize>,
    forward: bool,
    end: bool,
    first_match: &mut bool,
    deadline: Option<Instant>,
) -> Result<Option<(std::ops::Range<usize>, bool)>, piece_tree::TimedOut> {
    let text = e.buf.doc.text();
    let hay = crate::editor::search::eol_hay(text);
    let mut s = Search {
        text: &hay,
        re,
        groups: None,
        wrap: e.buf.opts.wrapscan,
        stop_lnum: 0,
        deadline,
        timed_out: false,
        from_match_end: e.buf.opts.cpoptions.contains('c'),
        end_pos: (0, 0),
        wrapped: false,
        abs: (0, 0),
    };
    let mut pos = match cur {
        Some(c) => s.pos(c),
        None if forward => (0, MAXCOL),
        None => (s.line_count() + 1, 0),
    };
    let options = Opts {
        end,
        ..Opts::default()
    };
    let found = s.searchit_first(&mut pos, forward, options, first_match);
    if s.timed_out {
        return Err(piece_tree::TimedOut);
    }
    Ok(found.map(|_| (s.abs.0..s.abs.1.min(text.len()), s.wrapped)))
}
