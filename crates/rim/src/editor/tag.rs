//! Tags (`tag.c`): the tags files of 'tags' and what 'tagfunc' gives (`find_tags`), the tag stack of a window (`do_tag`, `:tags`,
//! `gettagstack()`, `settagstack()`), the commands that jump to a tag (`:tag`, `:tselect`, `:tjump`, `:stag`, `:ptag`... `jumpto_tag`),
//! `taglist()`, `tagfiles()`, and the tag names of the completions (`expand_tags`).

use std::collections::HashSet;

use super::script::Value;
use super::script::filesearch::TagNames;
use super::script::value::DictMap;
use super::{Editor, Mode};

/// `TAGSTACKSIZE`.
pub(super) const TAGSTACKSIZE: usize = 20;
/// `LSIZE`: the size of the line buffer a tags file is first read with.
const LSIZE: usize = 512;
/// `FGETS_SIZE` of `vim_fgets`: the rest of a line too long is read and dropped in pieces of this size.
const FGETS_SIZE: usize = 200;
pub(super) const MAXCOL: i64 = 0x7fff_ffff;

pub(super) const TAG_NAMES: u32 = 2;
pub(super) const TAG_REGEXP: u32 = 4;
pub(super) const TAG_NOIC: u32 = 8;
pub(super) const TAG_VERBOSE: u32 = 32;
pub(super) const TAG_INS_COMP: u32 = 64;
pub(super) const TAG_NO_TAGFUNC: u32 = 256;
/// `TAG_MANY`: completion stops when it found this many tags.
pub(super) const TAG_MANY: i64 = 300;

const MT_ST_CUR: u8 = 0;
const MT_GL_CUR: u8 = 1;
const MT_GL_OTH: u8 = 2;
const MT_ST_OTH: u8 = 3;
const MT_IC_OFF: u8 = 4;
const MT_RE_OFF: u8 = 8;
const MT_MASK: u8 = 7;
const MT_COUNT: usize = 16;
const MT_NAMES: [&str; 8] = ["FSC", "F C", "F  ", "FS ", " SC", "  C", "   ", " S "];

const E_TAG_STACK_EMPTY: &str = "E73: Tag stack empty";
const E_AT_BOTTOM: &str = "E555: At bottom of tag stack";
const E_AT_TOP: &str = "E556: At top of tag stack";
const E_TFU_STACK: &str = "E986: Cannot modify the tag stack within tagfunc";
const E_TFU_RET: &str = "E987: Invalid return value from tagfunc";

/// The kinds of `do_tag` (`DT_*`).
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub(super) enum Dt {
    Tag,
    Help,
    Pop,
    Next,
    Prev,
    First,
    Last,
    Select,
    Jump,
    LTag,
}

/// `fmark_T` of a tag stack entry: the buffer, the 1-based line (0: none), the byte column and `coladd`, and the view
/// (`fmarkv_T`: the lines between the top line and the mark, and `w_skipcol`; none for `MAXLNUM`).
#[derive(Clone, Copy, Default, Debug, PartialEq)]
pub(super) struct TagMark {
    pub fnum: usize,
    pub lnum: i64,
    pub col: i64,
    pub coladd: i64,
    pub view: Option<(i64, i64)>,
}

/// `taggy_T`: an entry of the tag stack.
#[derive(Clone, Default, Debug, PartialEq)]
pub(super) struct Taggy {
    pub tagname: String,
    pub fmark: TagMark,
    pub cur_match: i64,
    pub cur_fnum: usize,
    pub user_data: Option<String>,
}

/// A match `find_tags` found: its priority (`mtt`), the tags file it is from, and the line of it (with its line break). For
/// `TAG_NAMES` only the line is set: the name, or the pattern of 'showfulltag'.
#[derive(Clone, Debug, PartialEq, Eq, Hash)]
pub(super) struct TagMatch {
    pub mtt: u8,
    pub tag_fname: String,
    pub line: String,
}

/// What `do_tag` keeps between its calls (its `static` variables and those of `tag.c`).
#[derive(Default)]
pub(super) struct TagState {
    /// The matches of the last tag used, and the limit they were looked for with.
    matches: Vec<TagMatch>,
    max_num_matches: i64,
    /// `tagmatchname`: the name of the last tag used.
    tagmatchname: Option<String>,
    /// `nofile_fname`: the file of a tag that does not exist (`NOTAGFILE`).
    nofile_fname: Option<String>,
    /// `ptag_entry`: the tag of the preview window, kept apart from the tag stack.
    ptag: Option<Taggy>,
    /// `tfu_in_use`: 'tagfunc' is running (no recursion, the tag stack may not change).
    pub tfu_in_use: bool,
    /// `g_do_tagpreview`: the height of the preview window a tag goes to, 0 when it does not.
    pub do_tagpreview: i64,
    /// `postponed_split`: `Ctrl+W ]` and `:stag` split the window before the jump (-1: half), 0 when they do not.
    pub postponed_split: i64,
    /// `g_tag_at_cursor`: the tag is the one under the cursor (the `c` flag of 'tagfunc').
    pub at_cursor: bool,
    /// The kind and the file of each tag the last completion of `tag_listfiles` found, for its list.
    pub listfiles: Option<Vec<(String, String)>>,
    /// The full name of the tag command that runs and its modifiers (`eap.name`, `eap.mods` of `nlua_call_excmd`).
    pub excmd: (String, String),
}

/// `tagptrs_T`: where the parts of a tag line are (byte offsets in it).
#[derive(Clone, Copy, Default, Debug)]
struct TagP {
    tagname_end: usize,
    fname: usize,
    fname_end: usize,
    command: usize,
    command_end: Option<usize>,
    tagkind: Option<(usize, usize)>,
    user_data: Option<(usize, usize)>,
    tagline: i64,
}

/// `parse_tag_line`: the name up to the first Tab, the file name up to the second, the command after it; false (with what was found)
/// when a part is missing.
fn parse_tag_line(l: &[u8]) -> (TagP, bool) {
    let mut t = TagP::default();
    let Some(p) = memchr::memchr(b'\t', l) else {
        t.tagname_end = l.len();
        return (t, false);
    };
    t.tagname_end = p;
    t.fname = p + 1;
    let Some(q) = memchr::memchr(b'\t', &l[p + 1..]).map(|q| q + p + 1) else {
        t.fname_end = l.len();
        return (t, false);
    };
    t.fname_end = q;
    if q + 1 >= l.len() {
        return (t, false);
    }
    t.command = q + 1;
    (t, true)
}

/// `test_for_static`: a `file:` field after a Tab makes the tag static.
fn test_for_static(l: &[u8], t: &TagP) -> bool {
    let mut p = t.command;
    while let Some(i) = memchr::memchr(b'\t', &l[p.min(l.len())..]) {
        p += i + 1;
        if l[p..].starts_with(b"file:") {
            return true;
        }
    }
    false
}

/// `skip_regexp(p, delim, false)` over bytes: the end of a pattern without 'magic' (`\[` starts a collection).
fn skip_nomagic(l: &[u8], start: usize, delim: u8) -> usize {
    let s = String::from_utf8_lossy(l);
    // (The lossy text has the same length for valid UTF-8; a tags line with invalid bytes ends where it would.)
    super::script::cmdline::skip_regexp_magic(&s, start, delim, false).min(l.len())
}

/// `tagfunc_cmd_kind` (9.2.0848): the "cmd" of a 'tagfunc' result as a tags file address: `Some(false)` for a line number or a
/// `/pat/`/`?pat?`, `Some(true)` for any other Ex command (it needs a "|" terminator), none when it cannot be stored in a tag line.
fn tagfunc_cmd_kind(cmd: &str) -> Option<bool> {
    let b = cmd.as_bytes();
    match b.first() {
        Some(c) if c.is_ascii_digit() => b.iter().all(u8::is_ascii_digit).then_some(false),
        Some(&d @ (b'/' | b'?')) => {
            let end = super::script::cmdline::skip_regexp_magic(cmd, 1, d, false);
            (b.get(end) == Some(&d) && end + 1 == b.len()).then_some(false)
        }
        _ => (!cmd.contains(['\t', '\r', '\n'])).then_some(true),
    }
}

/// `find_extra`: the end of the address (line numbers and patterns separated by `;`), where `;"` follows it; none when it does not.
fn find_extra(l: &[u8], start: usize) -> Option<usize> {
    let at = |i: usize| l.get(i).copied().unwrap_or(0);
    let mut str = Some(start);
    let mut first_char = at(start);
    while let Some(s) = str {
        if at(s).is_ascii_digit() {
            let mut e = s + 1;
            while at(e).is_ascii_digit() {
                e += 1;
            }
            str = Some(e);
        } else if at(s) == b'/' || at(s) == b'?' {
            let e = skip_nomagic(l, s + 1, at(s));
            str = if at(e) != first_char {
                None
            } else {
                Some(e + 1)
            };
        } else {
            // not a line number or search string, look for terminator.
            str = memchr::memmem::find(&l[s.min(l.len())..], b"|;\"").map(|i| s + i + 1);
            break;
        }
        let Some(s) = str else { break };
        if at(s) != b';' || !(at(s + 1).is_ascii_digit() || at(s + 1) == b'/' || at(s + 1) == b'?')
        {
            break;
        }
        str = Some(s + 1);
        first_char = at(s + 1);
    }
    str.filter(|&s| l[s.min(l.len())..].starts_with(b";\""))
}

/// `parse_match`: the parts of the line of a match, its kind, `user_data` and `line:` fields.
fn parse_match(m: &TagMatch) -> (TagP, bool) {
    let l = m.line.as_bytes();
    let (mut t, ok) = parse_tag_line(l);
    if !ok {
        return (t, false);
    }
    // Try to find a kind field: "kind:<kind>" or just "<kind>"
    if let Some(p) = find_extra(l, t.command) {
        t.command_end = Some(if p > t.command && l[p - 1] == b'|' {
            p - 1
        } else {
            p
        });
        let mut p = p + 2;
        if l.get(p) == Some(&b'\t') {
            p += 1;
            // Accept ASCII alphabetic kind characters and any multi-byte character.
            while p < l.len() && (l[p].is_ascii_alphabetic() || l[p] >= 0x80) {
                if l[p..].starts_with(b"kind:") {
                    t.tagkind = Some((p + 5, 0));
                } else if l[p..].starts_with(b"user_data:") {
                    t.user_data = Some((p + 10, 0));
                } else if l[p..].starts_with(b"line:") {
                    t.tagline = atoi(&l[p + 5..]);
                }
                if t.tagkind.is_some() && t.user_data.is_some() {
                    break;
                }
                let pc = memchr::memchr(b':', &l[p..]).map(|i| p + i);
                let pt = memchr::memchr(b'\t', &l[p..]).map(|i| p + i);
                if pc.is_none() || pt.is_some_and(|pt| pc.is_some_and(|pc| pc > pt)) {
                    t.tagkind = Some((p, 0));
                }
                let Some(pt) = pt else { break };
                p = pt + 1;
            }
        } else {
            p += 1;
        }
        let _ = p;
    }
    let end_of = |s: usize| {
        s + l[s..]
            .iter()
            .position(|&c| matches!(c, b'\t' | b'\r' | b'\n'))
            .unwrap_or(l.len() - s)
    };
    t.tagkind = t.tagkind.map(|(s, _)| (s, end_of(s)));
    t.user_data = t.user_data.map(|(s, _)| (s, end_of(s)));
    (t, true)
}

/// `atoi`.
fn atoi(b: &[u8]) -> i64 {
    let mut i = 0;
    while b
        .get(i)
        .is_some_and(|c| matches!(c, b' ' | b'\t' | b'\n' | b'\r' | 0x0b | 0x0c))
    {
        i += 1;
    }
    let neg = b.get(i) == Some(&b'-');
    if matches!(b.get(i), Some(b'-' | b'+')) {
        i += 1;
    }
    let mut n: i64 = 0;
    while let Some(c) = b.get(i).filter(|c| c.is_ascii_digit()) {
        n = n.wrapping_mul(10).wrapping_add(i64::from(c - b'0'));
        i += 1;
    }
    i64::from(if neg { n.wrapping_neg() } else { n } as i32)
}

/// `utf_fold` of a char (simple case folding).
pub(super) fn fold(c: char) -> char {
    let mut l = c.to_lowercase();
    match (l.next(), l.next()) {
        (Some(x), None) => x,
        _ => c,
    }
}

/// `mb_strnicmp(a, b, n) == 0`: the first `n` bytes of `a` and `b` are the same but for the case (a string ends early at its end).
fn mb_strnieq(a: &[u8], b: &[u8], n: usize) -> bool {
    let (a, b) = (&a[..n.min(a.len())], &b[..n.min(b.len())]);
    match (std::str::from_utf8(a), std::str::from_utf8(b)) {
        (Ok(x), Ok(y)) => {
            let (mut i, mut j) = (x.chars(), y.chars());
            loop {
                match (i.next(), j.next()) {
                    (None, None) => return true,
                    (Some(p), Some(q)) if p == q || fold(p) == fold(q) => {}
                    _ => return false,
                }
            }
        }
        _ => a.eq_ignore_ascii_case(b),
    }
}

/// `tag_strnicmp`: compares `n` bytes the ASCII way with the case folded to upper case (as `sort -f`).
fn tag_strnicmp(a: &[u8], b: &[u8], n: usize) -> std::cmp::Ordering {
    for k in 0..n {
        let (x, y) = (
            a.get(k).copied().unwrap_or(0),
            b.get(k).copied().unwrap_or(0),
        );
        let d = x.to_ascii_uppercase().cmp(&y.to_ascii_uppercase());
        if d.is_ne() {
            return d;
        }
        if x == 0 {
            break;
        }
    }
    std::cmp::Ordering::Equal
}

/// `strncmp`.
fn strncmp(a: &[u8], b: &[u8], n: usize) -> std::cmp::Ordering {
    for k in 0..n {
        let (x, y) = (
            a.get(k).copied().unwrap_or(0),
            b.get(k).copied().unwrap_or(0),
        );
        let d = x.cmp(&y);
        if d.is_ne() || x == 0 {
            return d;
        }
    }
    std::cmp::Ordering::Equal
}

/// `vim_isblankline`.
fn is_blank_line(l: &[u8]) -> bool {
    let i = l
        .iter()
        .position(|&c| c != b' ' && c != b'\t')
        .unwrap_or(l.len());
    matches!(l.get(i), None | Some(b'\r' | b'\n'))
}

/// `pat_has_uppercase` with 'magic'.
pub(super) fn pat_has_uppercase(pat: &str) -> bool {
    let b = pat.as_bytes();
    let mut p = 0;
    while p < b.len() {
        if b[p] >= 0x80 {
            let c = pat[p..].chars().next().unwrap_or(' ');
            if c.is_uppercase() {
                return true;
            }
            p += c.len_utf8();
        } else if b[p] == b'\\' {
            p += if matches!(b.get(p + 1), Some(b'_' | b'%')) && p + 2 < b.len() {
                3
            } else if p + 1 < b.len() {
                2
            } else {
                1
            };
        } else if b[p].is_ascii_uppercase() {
            return true;
        } else {
            p += 1;
        }
    }
    false
}

/// The Rust regex of a tag pattern (`:tag /pat`, `taglist()`, completion): `\<` and `\>` are the ends of a word.
// shortcut: the pattern is a Rust regex (as `match()`), with `\<`, `\>`, `\k` and `\i` of Vim's syntax, as rim's other patterns
fn tag_regex(pat: &str, ic: bool) -> Option<regex::Regex> {
    let mut out = String::new();
    let mut it = pat.chars().peekable();
    while let Some(c) = it.next() {
        if c == '\\' {
            match it.next() {
                Some('<') => out.push_str("\\b{start}"),
                Some('>') => out.push_str("\\b{end}"),
                // A keyword or identifier char (`\k`, `\i`): a word char here.
                Some('k' | 'i') => out.push_str("\\w"),
                Some(n) => {
                    out.push('\\');
                    out.push(n);
                }
                None => out.push_str("\\\\"),
            }
        } else {
            out.push(c);
        }
    }
    regex::RegexBuilder::new(&out)
        .case_insensitive(ic)
        .build()
        .ok()
}

/// A search command of a tags file (always without 'magic': only `^`, `$`, `\.`, `\*`, `\[`, `\~`, `\s`, `\<` and the like are special)
/// as a Rust regex over the text (`^` and `$` at line breaks).
fn nomagic_regex(pat: &str, ic: bool) -> Option<piece_tree::Regex> {
    let c: Vec<char> = pat.chars().collect();
    let mut out = String::from("(?m)");
    if ic {
        out.push_str("(?i)");
    }
    let mut i = 0;
    while i < c.len() {
        match c[i] {
            '^' if i == 0 => out.push('^'),
            '$' if i + 1 == c.len() => out.push('$'),
            '\\' if i + 1 < c.len() => {
                i += 1;
                match c[i] {
                    '.' => out.push_str("[^\\n]"),
                    '*' => out.push('*'),
                    '<' => out.push_str("\\b{start}"),
                    '>' => out.push_str("\\b{end}"),
                    's' => out.push_str("[ \\t]"),
                    'S' => out.push_str("[^ \\t\\n]"),
                    'd' => out.push_str("[0-9]"),
                    'w' => out.push_str("[0-9A-Za-z_]"),
                    'n' => out.push('\n'),
                    't' => out.push('\t'),
                    '[' => {
                        // A collection: up to its `]`, else the `[` itself.
                        let mut j = i + 1;
                        if c.get(j) == Some(&'^') {
                            j += 1;
                        }
                        if c.get(j) == Some(&']') {
                            j += 1;
                        }
                        while j < c.len() && c[j] != ']' {
                            j += 1;
                        }
                        if j < c.len() {
                            let body: String = c[i + 1..j].iter().collect();
                            let (neg, body) = body
                                .strip_prefix('^')
                                .map_or((false, body.as_str()), |b| (true, b));
                            let esc: String = body
                                .chars()
                                .map(|ch| {
                                    if matches!(ch, '[' | '\\' | '&' | '~') {
                                        format!("\\{ch}")
                                    } else {
                                        ch.to_string()
                                    }
                                })
                                .collect();
                            out.push_str(&format!("[{}{esc}]", if neg { "^" } else { "" }));
                            i = j;
                        } else {
                            out.push_str("\\[");
                        }
                    }
                    x => out.push_str(&regex::escape(&x.to_string())),
                }
            }
            x => out.push_str(&regex::escape(&x.to_string())),
        }
        i += 1;
    }
    piece_tree::Regex::new(&out).ok()
}

/// A tags file read as `fgets` does (`fseek`/`ftell` are the position).
struct TagFile {
    data: Vec<u8>,
    pos: usize,
}

impl TagFile {
    /// `fgets(buf, size)`: up to `size - 1` bytes, up to and with a line break; none at the end of the file.
    fn fgets(&mut self, size: usize) -> Option<Vec<u8>> {
        if self.pos >= self.data.len() {
            return None;
        }
        let rest = &self.data[self.pos..];
        let max = size - 1;
        let n = memchr::memchr(b'\n', &rest[..max.min(rest.len())])
            .map_or(max.min(rest.len()), |i| i + 1);
        self.pos += n;
        Some(rest[..n].to_vec())
    }

    /// `vim_fgets` with a buffer of `size`: the line (cut at `size - 1` bytes, the rest of it read and dropped), whether it filled the
    /// buffer (`lbuf[size - 2] != NUL`), and true at the end of the file.
    fn vim_fgets(&mut self, size: usize) -> (Vec<u8>, bool, bool) {
        let Some(mut line) = self.fgets(size) else {
            return (Vec::new(), false, true);
        };
        let full = line.len() >= size - 1;
        let mut eof = false;
        if full && line[size - 2] != b'\n' {
            // Get the rest of the line, ignoring it.
            loop {
                match self.fgets(FGETS_SIZE) {
                    None => {
                        eof = true;
                        break;
                    }
                    Some(t) => {
                        if !(t.len() >= FGETS_SIZE - 1 && t[FGETS_SIZE - 2] != b'\n') {
                            break;
                        }
                    }
                }
            }
        }
        // A NUL ends the C string of the line.
        if let Some(z) = memchr::memchr(0, &line) {
            line.truncate(z);
        }
        (line, full, eof)
    }
}

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
enum Ts {
    Start,
    Linear,
    Binary,
    SkipBack,
    StepForward,
}

/// `tagsearch_info_T`.
#[derive(Default)]
struct SearchInfo {
    low_offset: i64,
    high_offset: i64,
    curr_offset: i64,
    curr_offset_used: i64,
    match_offset: i64,
    low_char: i32,
    high_char: i32,
}

/// `pat_T`: the pattern, its head (the fixed text a binary search can use) and its regex.
struct Pat {
    pat: String,
    len: usize,
    head: usize,
    headlen: usize,
    re: Option<String>,
    /// `regmatch.rm_ic`.
    ic: bool,
}

impl Pat {
    fn head(&self) -> &[u8] {
        &self.pat.as_bytes()[self.head..]
    }
}

/// `findtags_match_args_T`.
#[derive(Default)]
struct MatchArgs {
    matchoff: usize,
    match_re: bool,
    match_no_ic: bool,
    sortic: bool,
    sort_error: bool,
}

/// `findtags_state_T`.
struct St {
    state: Ts,
    stop_searching: bool,
    orgpat: Pat,
    lbuf: Vec<u8>,
    lbuf_size: usize,
    /// The last read filled `lbuf` (`lbuf[lbuf_size - 2] != NUL`): the line is read again with a bigger one.
    lbuf_full: bool,
    tag_fname: String,
    fp: Option<TagFile>,
    flags: u32,
    tag_file_sorted: u8,
    get_searchpat: bool,
    did_open: bool,
    mincount: i64,
    linear: bool,
    /// `vimconv`: the lines are Latin-1 (`!_TAG_FILE_ENCODING`).
    latin1: bool,
    match_count: i64,
    ga_match: Vec<Vec<TagMatch>>,
    ht_match: Vec<HashSet<TagMatch>>,
    /// The regexes of the pattern, with and without the case.
    re_cache: [Option<Option<regex::Regex>>; 2],
}

enum Read {
    Success,
    Eof,
    Ignore,
}

enum MatchStatus {
    Success,
    Fail,
    Stop,
    Next,
}

impl St {
    fn regex(&mut self, ic: bool) -> Option<&regex::Regex> {
        let src = self.orgpat.re.as_ref()?;
        let slot = &mut self.re_cache[usize::from(ic)];
        if slot.is_none() {
            *slot = Some(tag_regex(src, ic));
        }
        slot.as_ref().and_then(Option::as_ref)
    }

    fn ftell(&self) -> i64 {
        self.fp.as_ref().map_or(0, |f| f.pos as i64)
    }

    fn fseek(&mut self, off: i64) {
        if let Some(f) = self.fp.as_mut() {
            f.pos = usize::try_from(off).unwrap_or(0);
        }
    }

    /// `vim_fgets` into `lbuf`: true at the end of the file.
    fn fgets(&mut self) -> bool {
        let size = self.lbuf_size;
        let Some(f) = self.fp.as_mut() else {
            return true;
        };
        let (line, full, eof) = f.vim_fgets(size);
        if !eof || !line.is_empty() {
            self.lbuf = line;
        }
        // (`lbuf[lbuf_size - 2] != NUL` is looked at by the caller: kept as the length.)
        self.lbuf_full = full;
        eof
    }
}

impl St {
    fn new(pat: &str, flags: u32, mincount: i64) -> St {
        St {
            state: Ts::Start,
            stop_searching: false,
            orgpat: Pat {
                pat: pat.to_string(),
                len: pat.len(),
                head: 0,
                headlen: 0,
                re: None,
                ic: false,
            },
            lbuf: Vec::new(),
            lbuf_size: LSIZE,
            tag_fname: String::new(),
            fp: None,
            flags,
            tag_file_sorted: 0,
            get_searchpat: false,
            did_open: false,
            mincount,
            linear: false,
            latin1: false,
            match_count: 0,
            ga_match: vec![Vec::new(); MT_COUNT],
            ht_match: vec![HashSet::new(); MT_COUNT],
            re_cache: [None, None],
            lbuf_full: false,
        }
    }
}

/// `find_tags` result: OK (with the matches), or FAIL.
pub(super) struct Found {
    pub ok: bool,
    pub matches: Vec<TagMatch>,
}

impl Editor {
    /// 'tagcase' as the buffer sees it.
    fn tagcase(&self) -> String {
        self.gl_value("tagcase")
    }

    /// `ignorecase_opt(pat, ic, scs)`: with 'smartcase' an uppercase letter in the pattern makes the case matter.
    pub(super) fn ignorecase_of(&self, pat: &str, ic: bool, scs: bool) -> bool {
        let inf = self.ctrl_x_mode_not_default() && self.buf.opts.infercase;
        if ic && scs && !inf {
            !pat_has_uppercase(pat)
        } else {
            ic
        }
    }

    /// `find_tags`: the tags `pat` names (`TAG_REGEXP`: matches), from 'tagfunc' or the tags files of 'tags', those of the current
    /// file and those that match with case first; `mincount` stops the search once there are so many (`MAXCOL`: all).
    pub(super) fn find_tags(
        &mut self,
        pat: &str,
        flags: u32,
        mincount: i64,
        buf_ffname: Option<&str>,
    ) -> Found {
        let findall = mincount == MAXCOL || mincount == TAG_MANY;
        let has_re = flags & TAG_REGEXP != 0;
        let noic = flags & TAG_NOIC != 0;
        let verbose = flags & TAG_VERBOSE != 0;
        let save_p_ic = self.buf.opts.ignorecase;
        // Change the value of 'ignorecase' according to 'tagcase' for the duration of this function.
        let p_ic = match self.tagcase().as_str() {
            "ignore" => true,
            "match" => false,
            "followscs" => self.ignorecase_of(pat, save_p_ic, self.buf.opts.smartcase),
            "smart" => self.ignorecase_of(pat, true, true),
            _ => save_p_ic,
        };
        self.buf.opts.ignorecase = p_ic;
        let mut st = St::new(pat, flags, mincount);
        let tl = usize::try_from(self.buf.opts.taglength).unwrap_or(0);
        if tl != 0 && st.orgpat.len > tl {
            st.orgpat.len = tl;
        }
        // shortcut: no help tags ('helplang', `doc/tags` of 'runtimepath', `@ab`): rim has no `:help`, when it gets one
        self.prepare_pats(&mut st.orgpat, has_re, tl);
        let mut retval;
        'end: {
            if has_re && st.regex(false).is_none() {
                retval = false;
                break 'end;
            }
            if let Some(r) = self.findtags_apply_tfu(&mut st, pat, buf_ffname) {
                retval = r;
                break 'end;
            }
            retval = false;
            // When finding a specified number of matches, first try with matching case, so binary search can be used, and try
            // ignore-case matches in a second loop.
            st.orgpat.ic =
                (p_ic || !noic) && (findall || st.orgpat.headlen == 0 || !self.buf.opts.tagbsearch);
            let tags = self.gl_value("tags");
            for round in 1..=2 {
                st.linear = st.orgpat.headlen == 0 || !self.buf.opts.tagbsearch || round == 2;
                let mut tn = TagNames::new(&tags);
                while let Some(f) = self.next_tagfname(&mut tn) {
                    st.tag_fname = f;
                    self.findtags_in_file(&mut st, buf_ffname);
                    if st.stop_searching {
                        retval = true;
                        break;
                    }
                }
                // stop searching when already did a linear search, or when TAG_NOIC used, and 'ignorecase' not set or already did
                // case-ignore search
                if st.stop_searching || st.linear || (!p_ic && noic) || st.orgpat.ic {
                    break;
                }
                // try another time while ignoring case
                st.orgpat.ic = true;
            }
            if !st.stop_searching {
                if !st.did_open && verbose {
                    self.error("E433: No tags file");
                }
                retval = true;
            }
        }
        self.buf.opts.ignorecase = save_p_ic;
        let matches = if retval {
            st.ga_match.into_iter().flatten().collect()
        } else {
            Vec::new()
        };
        Found {
            ok: retval,
            matches,
        }
    }

    /// `prepare_pats`: the head of a regexp that a binary search can use (after `^` or `\<`, up to a char that is special).
    fn prepare_pats(&self, p: &mut Pat, has_re: bool, tl: usize) {
        p.head = 0;
        p.headlen = p.len;
        if has_re {
            let b = p.pat.as_bytes();
            // When the pattern starts with '^' or "\\<", binary searching can be used (much faster).
            if b.first() == Some(&b'^') {
                p.head = 1;
            } else if b.starts_with(b"\\<") {
                p.head = 2;
            }
            if p.head == 0 {
                p.headlen = 0;
            } else {
                // (The chars that are special in a Rust regex, beside those of a Vim one with 'magic'.)
                p.headlen = b[p.head..]
                    .iter()
                    .position(|c| b".[~*\\$+?(){}|".contains(c))
                    .unwrap_or(b.len() - p.head);
            }
            if tl != 0 && p.headlen > tl {
                p.headlen = tl;
            }
            p.re = Some(p.pat.clone());
        }
    }

    /// `findtags_apply_tfu`: the tags of 'tagfunc'; none when it is not used (`NOTDONE`), else whether it went well.
    fn findtags_apply_tfu(
        &mut self,
        st: &mut St,
        pat: &str,
        buf_ffname: Option<&str>,
    ) -> Option<bool> {
        let use_tfu = st.flags & TAG_NO_TAGFUNC == 0;
        if !use_tfu || self.tags.tfu_in_use || self.buf.opts.tagfunc.is_empty() {
            return None;
        }
        self.tags.tfu_in_use = true;
        let r = self.find_tagfunc_tags(pat, st, buf_ffname);
        self.tags.tfu_in_use = false;
        r
    }

    /// `find_tagfunc_tags`: calls 'tagfunc' with the pattern, its flags and the info dict; each dict of the list it gives is a tag.
    fn find_tagfunc_tags(
        &mut self,
        pat: &str,
        st: &mut St,
        buf_ffname: Option<&str>,
    ) -> Option<bool> {
        let flags = st.flags;
        let tag = if self.win.tagstack.is_empty() {
            None
        } else if self.win.tagstackidx == self.win.tagstack.len() {
            self.win.tagstack.last()
        } else {
            self.win.tagstack.get(self.win.tagstackidx)
        };
        let user_data = tag.and_then(|t| t.user_data.clone());
        let Some(cb) = self.buf.opts.tfu_cb.0.clone() else {
            return Some(false);
        };
        let mut d = DictMap::new();
        if flags & TAG_INS_COMP == 0
            && let Some(u) = user_data
        {
            d.insert("user_data".into(), Value::Str(u.as_str().into()));
        }
        if let Some(f) = buf_ffname {
            d.insert("buf_ffname".into(), Value::Str(f.into()));
        }
        let info = Value::dict(d);
        if let Value::Dict(dd) = &info {
            dd.borrow_mut().lock = super::script::value::Lock::Fixed;
        }
        let fl = format!(
            "{}{}{}",
            if self.tags.at_cursor { "c" } else { "" },
            if flags & TAG_INS_COMP != 0 { "i" } else { "" },
            if flags & TAG_REGEXP != 0 { "r" } else { "" }
        );
        let save_pos = (self.win.line, self.win.col);
        let r = self.call_value(
            &cb,
            vec![Value::Str(pat.into()), Value::Str(fl.as_str().into()), info],
            None,
        );
        // restore the cursor position
        (self.win.line, self.win.col) = save_pos;
        self.clamp_cursor_tag();
        let rettv = match r {
            Err(e) => {
                if !e.is_empty() {
                    self.error(e);
                }
                return Some(false);
            }
            Ok(v) => v,
        };
        if matches!(rettv, Value::None) {
            return None;
        }
        let Value::List(l) = rettv else {
            self.error(E_TFU_RET);
            return Some(false);
        };
        let items: Vec<Value> = l.borrow().items.iter().map(|i| i.tv.clone()).collect();
        let name_only = flags & TAG_NAMES != 0;
        let mut ntags = 0;
        for item in items {
            let Value::Dict(d) = item else {
                self.error(E_TFU_RET);
                break;
            };
            let mut fields: Vec<(String, String)> = d
                .borrow()
                .map
                .iter()
                .filter_map(|(k, v)| match &v.tv {
                    Value::Str(s) => Some((k.to_string(), s.to_string())),
                    _ => None,
                })
                .collect();
            // shortcut: the extra fields are in the order of their names, Neovim's is the one of its hash table, when it matters
            fields.sort();
            let get = |k: &str| fields.iter().find(|f| f.0 == k).map(|f| f.1.clone());
            let (Some(name), Some(fname), Some(cmd)) = (get("name"), get("filename"), get("cmd"))
            else {
                self.error(E_TFU_RET);
                break;
            };
            let has_extra = fields
                .iter()
                .any(|f| !matches!(f.0.as_str(), "name" | "filename" | "cmd"));
            let Some(generic) = tagfunc_cmd_kind(&cmd) else {
                self.error(E_TFU_RET);
                break;
            };
            let line = if name_only {
                name
            } else {
                let mut p = format!("{name}\t{fname}\t{cmd}");
                if generic {
                    // Terminate the command.
                    p.push('|');
                }
                if generic || has_extra {
                    p.push_str(";\"");
                    if let Some(k) = get("kind") {
                        p.push('\t');
                        p.push_str(&k);
                    }
                    for (k, v) in fields
                        .iter()
                        .filter(|f| !matches!(f.0.as_str(), "name" | "filename" | "cmd" | "kind"))
                    {
                        p.push_str(&format!("\t{k}:{v}"));
                    }
                }
                p
            };
            // Add all matches because tagfunc should do filtering.
            st.ga_match[0].push(TagMatch {
                mtt: MT_GL_OTH,
                tag_fname: String::new(),
                line,
            });
            ntags += 1;
        }
        st.match_count = ntags;
        Some(true)
    }

    /// `check_cursor`.
    fn clamp_cursor_tag(&mut self) {
        let last = self.line_count().saturating_sub(1);
        self.win.line = self.win.line.min(last);
        self.clamp_normal();
    }

    /// `findtags_in_file`.
    fn findtags_in_file(&mut self, st: &mut St, buf_ffname: Option<&str>) {
        st.latin1 = false;
        st.tag_file_sorted = 0;
        st.fp = None;
        let mut margs = MatchArgs::default();
        // A file that doesn't exist is silently ignored.  Only when not a single file is found, an error message is given (further on).
        let Ok(data) = std::fs::read(&st.tag_fname) else {
            return;
        };
        if std::fs::metadata(&st.tag_fname).is_ok_and(|m| m.is_dir()) {
            return;
        }
        st.fp = Some(TagFile { data, pos: 0 });
        if self.buf.opts.verbose >= 5 {
            self.verbose_msg(format!("Searching tags file {}", st.tag_fname));
        }
        // remember that we found at least one file
        st.did_open = true;
        st.state = Ts::Start;
        self.findtags_get_all_tags(st, &mut margs, buf_ffname);
        st.fp = None;
        if margs.sort_error {
            self.error(format!("E432: Tags file not sorted: {}", st.tag_fname));
        }
        // Stop searching if sufficient tags have been found.
        if st.match_count >= st.mincount {
            st.stop_searching = true;
        }
    }

    /// `findtags_get_all_tags`: reads the lines of the file one by one.
    fn findtags_get_all_tags(
        &mut self,
        st: &mut St,
        margs: &mut MatchArgs,
        buf_ffname: Option<&str>,
    ) {
        let mut si = SearchInfo::default();
        loop {
            if st.flags & TAG_INS_COMP != 0 {
                self.ins_compl_check_keys(30, false);
            }
            if self.interrupted || self.ins_compl_interrupted() {
                st.stop_searching = true;
                break;
            }
            // When mincount is TAG_MANY, stop when enough matches have been found (for completion).
            if st.mincount == TAG_MANY && st.match_count >= TAG_MANY {
                st.stop_searching = true;
                break;
            }
            if !st.get_searchpat {
                match findtags_get_next_line(st, &mut si) {
                    Read::Ignore => continue,
                    Read::Eof => break,
                    Read::Success => {}
                }
            }
            if st.latin1 {
                st.lbuf = st
                    .lbuf
                    .iter()
                    .flat_map(|&c| char::from(c).to_string().into_bytes())
                    .collect();
            }
            // When still at the start of the file, check for Emacs tags file format, and for "not sorted" flag.
            if st.state == Ts::Start
                && !findtags_start_state_handler(st, margs, &mut si, self.buf.opts.ignorecase)
            {
                continue;
            }
            // When the line is too long the NUL will not be in the last-but-one byte (see vim_fgets()).
            if st.lbuf_full {
                st.lbuf_size *= 2;
                if matches!(st.state, Ts::StepForward | Ts::Linear) {
                    // Seek to the same position to read the same line again
                    st.fseek(si.curr_offset);
                }
                // this will try the same thing again, make sure the offset is different
                si.curr_offset = 0;
                st.lbuf_full = false;
                continue;
            }
            let tl = usize::try_from(self.buf.opts.taglength).unwrap_or(0);
            let (tagp, status) = findtags_parse_line(st, margs, &mut si, tl);
            match status {
                MatchStatus::Next => continue,
                MatchStatus::Stop => break,
                MatchStatus::Fail => {
                    self.error(format!(
                        "E431: Format error in tags file \"{}\"",
                        st.tag_fname
                    ));
                    self.error(format!("Before byte {}", st.ftell()));
                    st.stop_searching = true;
                    return;
                }
                MatchStatus::Success => {}
            }
            // If a match is found, add it to ht_match[] and ga_match[].
            if findtags_match_tag(st, &tagp, margs, tl) {
                self.findtags_add_match(st, &tagp, margs, buf_ffname);
            }
        }
    }

    /// `findtags_add_match`.
    fn findtags_add_match(
        &mut self,
        st: &mut St,
        tagp: &TagP,
        margs: &MatchArgs,
        buf_ffname: Option<&str>,
    ) {
        let name_only = st.flags & TAG_NAMES != 0;
        let l = st.lbuf.clone();
        let is_current = self.test_for_current(
            &String::from_utf8_lossy(&l[tagp.fname..tagp.fname_end]),
            &st.tag_fname,
            buf_ffname,
        );
        let is_static = test_for_static(&l, tagp);
        let mut mtt = match (is_static, is_current) {
            (true, true) => MT_ST_CUR,
            (true, false) => MT_ST_OTH,
            (false, true) => MT_GL_CUR,
            (false, false) => MT_GL_OTH,
        };
        if st.orgpat.ic && !margs.match_no_ic {
            mtt += MT_IC_OFF;
        }
        if margs.match_re {
            mtt += MT_RE_OFF;
        }
        let m = if name_only {
            if st.get_searchpat {
                let c = tagp.command;
                let mut e = c;
                if l.get(c) == Some(&b'/') {
                    while e < l.len() && !matches!(l[e], b'\r' | b'\n' | b'$') {
                        e += 1;
                    }
                }
                st.get_searchpat = false;
                (c + 2 < e).then(|| String::from_utf8_lossy(&l[c + 2..e]).into_owned())
            } else {
                let name = String::from_utf8_lossy(&l[..tagp.tagname_end]).into_owned();
                // if wanted, re-read line to get long form too
                if self.mode == Mode::Insert {
                    st.get_searchpat = self.buf.opts.showfulltag;
                }
                Some(name)
            }
        } else {
            Some(String::from_utf8_lossy(&l).into_owned())
        };
        if let Some(line) = m {
            let tm = TagMatch {
                mtt,
                tag_fname: if name_only {
                    String::new()
                } else {
                    st.tag_fname.clone()
                },
                line,
            };
            // Don't add identical matches.
            if st.ht_match[usize::from(mtt)].insert(tm.clone()) {
                st.ga_match[usize::from(mtt)].push(tm);
                st.match_count += 1;
            }
        }
    }

    /// `expand_tag_fname`: the file of a tag, relative to the tags file with 'tagrelative'; `expand` expands wildcards (no backticks).
    pub(super) fn expand_tag_fname(
        &mut self,
        fname: &str,
        tag_fname: &str,
        expand: bool,
    ) -> String {
        let mut fname = fname.to_string();
        if expand && super::script::expand::path_has_wildcard(&fname) && !fname.contains('`') {
            use super::script::expand::{EW_DIR, EW_FILE, EW_NOTFOUND, EW_SILENT};
            if let Some(f) = self
                .expand_wildcards_eval(&fname, EW_FILE | EW_DIR | EW_NOTFOUND | EW_SILENT)
                .filter(|f| f.len() == 1)
            {
                fname = f[0].clone();
            }
        }
        let tail = super::script::path_tail(tag_fname);
        if self.buf.opts.tagrelative && !fname.starts_with('/') && tail != 0 {
            let mut r = format!("{}{fname}", &tag_fname[..tail]).into_bytes();
            super::script::simplify_filename(&mut r);
            String::from_utf8_lossy(&r).into_owned()
        } else {
            fname
        }
    }

    /// `test_for_current`: the tag is in the file of the buffer.
    fn test_for_current(&mut self, fname: &str, tag_fname: &str, buf_ffname: Option<&str>) -> bool {
        let Some(b) = buf_ffname else { return false };
        let full = self.expand_tag_fname(fname, tag_fname, true);
        super::buffers::same_file(std::path::Path::new(&full), std::path::Path::new(b))
    }
}

/// `findtags_get_next_line`.
fn findtags_get_next_line(st: &mut St, si: &mut SearchInfo) -> Read {
    // For binary search: compute the next offset to use.
    if st.state == Ts::Binary {
        let offset = si.low_offset + (si.high_offset - si.low_offset) / 2;
        if offset == si.curr_offset {
            return Read::Eof;
        }
        si.curr_offset = offset;
    } else if st.state == Ts::SkipBack {
        // Skipping back (after a match during binary search).
        si.curr_offset -= st.lbuf_size as i64 * 2;
        if si.curr_offset < 0 {
            si.curr_offset = 0;
            st.fseek(0);
            st.state = Ts::StepForward;
        }
    }
    // When jumping around in the file, first read a line to find the start of the next line.
    if matches!(st.state, Ts::Binary | Ts::SkipBack) {
        // Adjust the search file offset to the correct position
        si.curr_offset_used = si.curr_offset;
        st.fseek(si.curr_offset);
        let mut eof = st.fgets();
        if !eof && si.curr_offset != 0 {
            si.curr_offset = st.ftell();
            if si.curr_offset == si.high_offset {
                // oops, gone a bit too far; try from low offset
                st.fseek(si.low_offset);
                si.curr_offset = si.low_offset;
            }
            eof = st.fgets();
        }
        // skip empty and blank lines
        while !eof && is_blank_line(&st.lbuf) {
            si.curr_offset = st.ftell();
            eof = st.fgets();
        }
        if eof {
            // Hit end of file.  Skip backwards.
            st.state = Ts::SkipBack;
            si.match_offset = st.ftell();
            si.curr_offset = si.curr_offset_used;
            return Read::Ignore;
        }
    } else {
        // Not jumping around in the file: Read the next line, skip empty and blank lines.
        loop {
            let eof = st.fgets();
            if eof {
                return Read::Eof;
            }
            if !is_blank_line(&st.lbuf) {
                break;
            }
        }
    }
    Read::Success
}

/// `findtags_hdr_parse`: false when the line is a header line (the next one is read).
fn findtags_hdr_parse(st: &mut St) -> bool {
    // Header lines in a tags file start with "!_TAG_"
    if !st.lbuf.starts_with(b"!_TAG_") {
        // Non-header item before the header, e.g. "!" itself.
        return true;
    }
    if st.lbuf.starts_with(b"!_TAG_FILE_SORTED\t") {
        st.tag_file_sorted = st.lbuf.get(18).copied().unwrap_or(0);
    }
    if st.lbuf.starts_with(b"!_TAG_FILE_ENCODING\t") {
        // Prepare to convert every line from the specified encoding to 'encoding'.
        let e = st.lbuf[20..]
            .iter()
            .position(|&c| !(c > b' ' && c < 127))
            .map_or(st.lbuf.len(), |i| i + 20);
        let enc = String::from_utf8_lossy(&st.lbuf[20..e]).to_ascii_lowercase();
        // shortcut: only Latin-1 is converted (`convert_setup`), other encodings are read as they are, until rim has iconv
        st.latin1 = matches!(
            enc.as_str(),
            "latin1" | "latin-1" | "iso-8859-1" | "iso8859-1" | "iso_8859-1" | "8859-1" | "l1"
        );
    }
    // Read the next line.  Unrecognized flags are ignored.
    false
}

/// `findtags_start_state_handler`: false when the line read is not a tag (a header, or a binary search starts).
fn findtags_start_state_handler(
    st: &mut St,
    margs: &mut MatchArgs,
    si: &mut SearchInfo,
    p_ic: bool,
) -> bool {
    let noic = st.flags & TAG_NOIC != 0;
    // The header ends when the line sorts below "!_TAG_".  When case is folded lower case letters sort before "_".
    if strncmp(&st.lbuf, b"!_TAG_", 6).is_le()
        || (st.lbuf.first() == Some(&b'!') && st.lbuf.get(1).is_some_and(u8::is_ascii_lowercase))
    {
        return findtags_hdr_parse(st);
    }
    // When there is no tag head, or ignoring case, need to do a linear search.  When no "!_TAG_" is found, default to binary search.
    st.state = if st.linear {
        Ts::Linear
    } else {
        match st.tag_file_sorted {
            0 | b'1' => Ts::Binary,
            b'2' => {
                margs.sortic = true;
                st.orgpat.ic = p_ic || !noic;
                Ts::Binary
            }
            _ => Ts::Linear,
        }
    };
    if st.state == Ts::Binary && st.orgpat.ic && !margs.sortic {
        // Binary search won't work for ignoring case, use linear search.
        st.linear = true;
        st.state = Ts::Linear;
    }
    // When starting a binary search, get the size of the file and compute the first offset.
    if st.state == Ts::Binary {
        let filesize = st.fp.as_ref().map_or(0, |f| f.data.len() as i64);
        st.fseek(0);
        si.low_offset = 0;
        si.low_char = 0;
        si.high_offset = filesize;
        si.curr_offset = 0;
        si.high_char = 0xff;
        return false;
    }
    true
}

/// `findtags_parse_line`: the parts of the line, and a quick check of its name against the head of the pattern.
fn findtags_parse_line(
    st: &mut St,
    margs: &mut MatchArgs,
    si: &mut SearchInfo,
    tl: usize,
) -> (TagP, MatchStatus) {
    let l = &st.lbuf;
    if st.orgpat.headlen == 0 {
        let (t, ok) = parse_tag_line(l);
        return (
            t,
            if ok {
                MatchStatus::Success
            } else {
                MatchStatus::Fail
            },
        );
    }
    let mut t = TagP::default();
    let Some(te) = memchr::memchr(b'\t', l) else {
        return (t, MatchStatus::Fail);
    };
    t.tagname_end = te;
    // Skip this line if the length of the tag is different and there is no regexp, or the tag is too short.
    let mut cmplen = te;
    if tl != 0 && cmplen > tl {
        cmplen = tl;
    }
    let head = st.orgpat.head().to_vec();
    let headlen = st.orgpat.headlen;
    if st.flags & TAG_REGEXP != 0 && headlen < cmplen {
        cmplen = headlen;
    } else if st.state == Ts::Linear && headlen != cmplen {
        return (t, MatchStatus::Next);
    }
    let first = i32::from(l[0]);
    match st.state {
        Ts::Binary => {
            // Simplistic check for unsorted tags file.
            let i = if margs.sortic {
                i32::from(l[0].to_ascii_uppercase())
            } else {
                first
            };
            if i < si.low_char || i > si.high_char {
                margs.sort_error = true;
            }
            // Compare the current tag with the searched tag.
            let mut tagcmp = if margs.sortic {
                tag_strnicmp(l, &head, cmplen)
            } else {
                strncmp(l, &head, cmplen)
            };
            // A match with a shorter tag means to search forward.  A match with a longer tag means to search backward.
            if tagcmp.is_eq() {
                tagcmp = cmplen.cmp(&headlen);
            }
            if tagcmp.is_eq() {
                // We've located the tag, now skip back and search forward until the first matching tag is found.
                st.state = Ts::SkipBack;
                si.match_offset = si.curr_offset;
                return (t, MatchStatus::Next);
            }
            let ch = if margs.sortic {
                i32::from(l[0].to_ascii_uppercase())
            } else {
                first
            };
            if tagcmp.is_lt() {
                si.curr_offset = st.ftell();
                if si.curr_offset < si.high_offset {
                    si.low_offset = si.curr_offset;
                    si.low_char = ch;
                    return (t, MatchStatus::Next);
                }
            }
            if tagcmp.is_gt() && si.curr_offset != si.high_offset {
                si.high_offset = si.curr_offset;
                si.high_char = ch;
                return (t, MatchStatus::Next);
            }
            // No match yet and are at the end of the binary search.
            return (t, MatchStatus::Stop);
        }
        Ts::SkipBack => {
            if !mb_strnieq(l, &head, cmplen) {
                st.state = Ts::StepForward;
            } else {
                // Have to skip back more.  Restore the curr_offset used, otherwise we get stuck at a long line.
                si.curr_offset = si.curr_offset_used;
            }
            return (t, MatchStatus::Next);
        }
        Ts::StepForward => {
            if !mb_strnieq(l, &head, cmplen) {
                return (
                    t,
                    if st.ftell() > si.match_offset {
                        MatchStatus::Stop
                    } else {
                        MatchStatus::Next
                    },
                );
            }
        }
        _ => {
            // skip this match if it can't match
            if !mb_strnieq(l, &head, cmplen) {
                return (t, MatchStatus::Next);
            }
        }
    }
    // Can be a matching tag, isolate the file name and command.
    t.fname = te + 1;
    match memchr::memchr(b'\t', &l[t.fname..]) {
        None => (t, MatchStatus::Fail),
        Some(i) => {
            t.fname_end = t.fname + i;
            t.command = t.fname_end + 1;
            (t, MatchStatus::Success)
        }
    }
}

/// `findtags_match_tag`: the name of the tag is the pattern (with or without case), or matches it.
fn findtags_match_tag(st: &mut St, t: &TagP, margs: &mut MatchArgs, tl: usize) -> bool {
    let name = st.lbuf[..t.tagname_end].to_vec();
    // First try matching with the pattern literally (also when it is a regexp).
    let mut cmplen = t.tagname_end;
    if tl != 0 && cmplen > tl {
        cmplen = tl;
    }
    let pat = st.orgpat.pat.as_bytes().to_vec();
    let mut matched = false;
    if st.orgpat.len == cmplen {
        if st.orgpat.ic {
            matched = mb_strnieq(&name, &pat, cmplen);
            if matched {
                margs.match_no_ic = strncmp(&name, &pat, cmplen).is_eq();
            }
        } else {
            matched = strncmp(&name, &pat, cmplen).is_eq();
        }
    }
    // Has a regexp: Also find tags matching regexp.
    margs.match_re = false;
    if !matched && st.orgpat.re.is_some() {
        let ic = st.orgpat.ic;
        let s = String::from_utf8_lossy(&name).into_owned();
        if let Some(m) = st.regex(ic).and_then(|re| re.find(&s)) {
            matched = true;
            margs.matchoff = m.start();
            if ic {
                margs.match_no_ic = st.regex(false).is_some_and(|re| re.is_match(&s));
            }
        }
        margs.match_re = true;
    }
    matched
}

/// What `jumpto_tag` gives.
#[derive(PartialEq, Eq)]
enum Jt {
    Ok,
    Fail,
    /// `NOTAGFILE`: the file of the tag does not exist.
    NoFile,
}

/// `getfile` results.
#[derive(PartialEq, Eq, Clone, Copy)]
enum Getf {
    Unused,
    OpenOther,
    SameFile,
    Error,
}

impl Getf {
    /// `GETFILE_SUCCESS`.
    fn success(self) -> bool {
        matches!(self, Getf::OpenOther | Getf::SameFile)
    }
}

impl Editor {
    /// The cursor as a 1-based line and a byte column.
    fn tag_cursor_pos(&self) -> (i64, i64) {
        (
            self.win.line as i64 + 1,
            self.line_byte(self.win.line, self.win.col) as i64,
        )
    }

    /// `ex_tag_cmd`: `:tag`, `:tselect`... (`name` without the `s` of `:stag` or the `p` of `:ptag`).
    pub(super) fn ex_tag_cmd(
        &mut self,
        long: &str,
        mods: String,
        forceit: bool,
        count: i64,
        arg: &str,
    ) {
        self.tags.excmd = (long.to_string(), mods);
        let (name, split, preview) = match long {
            "ltag" => ("ltag", false, false),
            n if n.starts_with("st") => (&n[1..], true, false),
            n if n.starts_with("pt") || n == "ppop" => (&n[1..], false, true),
            n => (n, false, false),
        };
        let b = name.as_bytes();
        let mut cmd = match b.get(1) {
            Some(b'j') => Dt::Jump,
            Some(b's') => Dt::Select,
            Some(b'p' | b'N') => Dt::Prev,
            Some(b'n') => Dt::Next,
            Some(b'o') => Dt::Pop,
            Some(b'f' | b'r') => Dt::First,
            Some(b'l') => Dt::Last,
            _ => Dt::Tag,
        };
        if b[0] == b'l' {
            cmd = Dt::LTag;
        }
        if preview {
            // will be reset to 0 in ex_tag_cmd()
            self.tags.do_tagpreview = self.global_opts.previewheight;
        }
        if split {
            self.tags.postponed_split = -1;
        }
        self.do_tag(arg, cmd, count, forceit, true);
        if split {
            self.tags.postponed_split = 0;
        }
    }

    /// `do_tag`: jumps to a tag, or moves in the tag stack, or in the list of matches of the last tag (`type`).
    pub(super) fn do_tag(&mut self, tag: &str, ty: Dt, count: i64, forceit: bool, verbose: bool) {
        let mut ty = ty;
        let win_id = self.win.id;
        let mut tagstackidx = self.win.tagstackidx as i64;
        let tagstacklen = self.win.tagstack.len() as i64;
        let mut cur_match: i64 = 0;
        let mut cur_fnum = self.buf.id;
        let oldtagstackidx = tagstackidx;
        let mut prevtagstackidx = tagstackidx;
        let mut new_tag = false;
        let mut no_regexp = false;
        let mut error_cur_match: i64 = 0;
        let mut save_pos = false;
        let mut saved_fmark = TagMark::default();
        let mut skip_msg = false;
        let mut buf_ffname = self
            .buf
            .path
            .as_ref()
            .map(|p| p.to_string_lossy().into_owned());
        let mut use_tfu = true;
        let use_tagstack;
        if self.tags.tfu_in_use {
            self.error(E_TFU_STACK);
            return;
        }
        if self.tags.postponed_split == 0 && !self.check_can_set_curbuf(forceit) {
            return;
        }
        if ty == Dt::Help {
            ty = Dt::Tag;
            no_regexp = true;
            use_tfu = false;
        }
        let prev_num_matches = self.tags.matches.len() as i64;
        self.tags.nofile_fname = None;
        let preview = self.tags.do_tagpreview != 0;
        'end: {
            // Don't add a tag to the tagstack if 'tagstack' has been reset.
            if !self.buf.opts.tagstack && !tag.is_empty() {
                use_tagstack = false;
                new_tag = true;
                if preview {
                    self.tags.ptag = Some(Taggy {
                        tagname: tag.to_string(),
                        ..Taggy::default()
                    });
                }
            } else {
                use_tagstack = !preview;
                // new pattern, add to the tag stack
                if !tag.is_empty() && matches!(ty, Dt::Tag | Dt::Select | Dt::Jump | Dt::LTag) {
                    if preview {
                        match &self.tags.ptag {
                            Some(p) if p.tagname == tag => {
                                // Jumping to same tag: keep the current match, so that the CursorHold autocommand example works.
                                (cur_match, cur_fnum) = (p.cur_match, p.cur_fnum);
                            }
                            _ => {
                                self.tags.ptag = Some(Taggy {
                                    tagname: tag.to_string(),
                                    ..Taggy::default()
                                })
                            }
                        }
                    } else {
                        // If the last used entry is not at the top, delete all tag stack entries above it.
                        self.win.tagstack.truncate(tagstackidx as usize);
                        // if the tagstack is full: remove oldest entry
                        if self.win.tagstack.len() >= TAGSTACKSIZE {
                            self.win.tagstack.remove(0);
                            tagstackidx -= 1;
                            // (`tagstack[--tagstackidx].user_data = NULL`: the slot is the new one.)
                        }
                        // put the tag name in the tag stack
                        self.win.tagstack.push(Taggy {
                            tagname: tag.to_string(),
                            ..Taggy::default()
                        });
                        // save the cursor position below
                        save_pos = true;
                    }
                    new_tag = true;
                } else {
                    if if preview {
                        self.tags.ptag.is_none()
                    } else {
                        tagstacklen == 0
                    } {
                        // empty stack
                        self.error(E_TAG_STACK_EMPTY);
                        break 'end;
                    }
                    if ty == Dt::Pop {
                        // go to older position
                        let old_key_typed = self.key_typed;
                        tagstackidx -= count;
                        if tagstackidx < 0 {
                            self.error(E_AT_BOTTOM);
                            if tagstackidx + count == 0 {
                                // We did [num]^T from the bottom of the stack
                                tagstackidx = 0;
                                break 'end;
                            }
                            // We weren't at the bottom of the stack, so jump all the way to the bottom now.
                            tagstackidx = 0;
                        } else if tagstackidx >= tagstacklen {
                            // count == 0?
                            self.error(E_AT_TOP);
                            break 'end;
                        }
                        // Make a copy of the fmark, autocommands may invalidate the tagstack before it's used.
                        saved_fmark = self.win.tagstack[tagstackidx as usize].fmark;
                        if saved_fmark.fnum != self.buf.id {
                            // Jump to other file. If this fails (e.g. because the file was changed) keep original position in tag stack.
                            if !self.buflist_getfile_tag(
                                saved_fmark.fnum,
                                saved_fmark.lnum,
                                forceit,
                            ) {
                                // back to old posn
                                tagstackidx = oldtagstackidx;
                                break 'end;
                            }
                        } else {
                            self.set_jump();
                        }
                        // A BufReadPost autocommand may jump to the '" mark, but we don't what that here.
                        let last = self.line_count() as i64;
                        self.win.line = (saved_fmark.lnum.clamp(1, last.max(1)) - 1) as usize;
                        let line = self.buf.doc.text().line(self.win.line).to_string();
                        let b = (saved_fmark.col.max(0) as usize).min(line.len());
                        self.win.col = super::graphemes::col_of(&line, b);
                        self.win.want_set = true;
                        if self.global_opts.jumpoptions.split(',').any(|f| f == "view") {
                            self.mark_view_restore(&saved_fmark);
                        }
                        self.clamp_cursor_tag();
                        if old_key_typed && self.global_opts.foldopen.split(',').any(|f| f == "tag")
                        {
                            self.fold_open_cursor();
                        }
                        // remove the old list of matches
                        self.tags.matches.clear();
                        self.tags.tagmatchname = None;
                        break 'end;
                    }
                    if matches!(ty, Dt::Tag | Dt::LTag) {
                        if preview {
                            let p = self.tags.ptag.as_ref().expect("checked above");
                            (cur_match, cur_fnum) = (p.cur_match, p.cur_fnum);
                        } else {
                            // ":tag" (no argument): go to newer pattern
                            save_pos = true;
                            tagstackidx += count - 1;
                            if tagstackidx >= tagstacklen {
                                // Beyond the last one, just give an error message and go to the last one.  Don't store the cursor position.
                                tagstackidx = tagstacklen - 1;
                                self.error(E_AT_TOP);
                                save_pos = false;
                            } else if tagstackidx < 0 {
                                // must have been count == 0
                                self.error(E_AT_BOTTOM);
                                tagstackidx = 0;
                                break 'end;
                            }
                            let t = &self.win.tagstack[tagstackidx as usize];
                            (cur_match, cur_fnum) = (t.cur_match, t.cur_fnum);
                        }
                        new_tag = true;
                    } else {
                        // go to other matching tag; save index for when selection is cancelled.
                        prevtagstackidx = tagstackidx;
                        if preview {
                            let p = self.tags.ptag.as_ref().expect("checked above");
                            (cur_match, cur_fnum) = (p.cur_match, p.cur_fnum);
                        } else {
                            tagstackidx = (tagstackidx - 1).max(0);
                            let t = &self.win.tagstack[tagstackidx as usize];
                            (cur_match, cur_fnum) = (t.cur_match, t.cur_fnum);
                        }
                        match ty {
                            Dt::First => cur_match = count - 1,
                            Dt::Select | Dt::Jump | Dt::Last => cur_match = MAXCOL - 1,
                            Dt::Next => cur_match += count,
                            Dt::Prev => cur_match -= count,
                            _ => {}
                        }
                        if cur_match >= MAXCOL {
                            cur_match = MAXCOL - 1;
                        } else if cur_match < 0 {
                            self.error("E425: Cannot go before first matching tag");
                            skip_msg = true;
                            cur_match = 0;
                            cur_fnum = self.buf.id;
                        }
                    }
                }
                if preview {
                    if !matches!(ty, Dt::Select | Dt::Jump)
                        && let Some(p) = self.tags.ptag.as_mut()
                    {
                        (p.cur_match, p.cur_fnum) = (cur_match, cur_fnum);
                    }
                } else {
                    // For ":tag [arg]" or ":tselect" remember position before the jump.
                    let i = tagstackidx as usize;
                    saved_fmark = self.win.tagstack[i].fmark;
                    if save_pos {
                        let (lnum, col) = self.tag_cursor_pos();
                        let view = Some((
                            lnum - (self.win.top as i64 + 1),
                            if self.win.opts.wrap {
                                self.win.top_sub as i64
                            } else {
                                0
                            },
                        ));
                        self.win.tagstack[i].fmark = TagMark {
                            fnum: self.buf.id,
                            lnum,
                            col,
                            coladd: 0,
                            view,
                        };
                    }
                    // Curwin will change in the call to jumpto_tag() if ":stag" was used or an autocommand jumps to another window; store
                    // value of tagstackidx now.
                    self.win.tagstackidx = i;
                    if !matches!(ty, Dt::Select | Dt::Jump) {
                        (
                            self.win.tagstack[i].cur_match,
                            self.win.tagstack[i].cur_fnum,
                        ) = (cur_match, cur_fnum);
                    }
                }
            }
            // When not using the current buffer get the name of buffer "cur_fnum".  Makes sure that the tag order doesn't change when
            // using a remembered position for "cur_match".
            if cur_fnum != self.buf.id
                && let Some(b) = self.buffer(cur_fnum)
            {
                buf_ffname = b.path.as_ref().map(|p| p.to_string_lossy().into_owned());
            }
            // Repeat searching for tags, when a file has not been found.
            loop {
                // When desired match not found yet, try to find it (and others).
                let mut name = if use_tagstack {
                    self.win.tagstack[tagstackidx as usize].tagname.clone()
                } else if self.tags.do_tagpreview != 0 {
                    self.tags
                        .ptag
                        .as_ref()
                        .map(|p| p.tagname.clone())
                        .unwrap_or_default()
                } else {
                    tag.to_string()
                };
                let other_name = self.tags.tagmatchname.as_deref() != Some(name.as_str());
                let num_matches = self.tags.matches.len() as i64;
                if new_tag
                    || (cur_match >= num_matches && self.tags.max_num_matches != MAXCOL)
                    || other_name
                {
                    if other_name {
                        self.tags.tagmatchname = Some(name.clone());
                    }
                    if matches!(ty, Dt::Select | Dt::Jump | Dt::LTag) {
                        cur_match = MAXCOL - 1;
                    }
                    self.tags.max_num_matches = if ty == Dt::Tag { MAXCOL } else { cur_match + 1 };
                    // when the argument starts with '/', use it as a regexp
                    let mut flags = TAG_NOIC;
                    if !no_regexp && name.starts_with('/') {
                        flags = TAG_REGEXP;
                        name.remove(0);
                    }
                    let pat = name.as_str();
                    if verbose {
                        flags |= TAG_VERBOSE;
                    }
                    if !use_tfu {
                        flags |= TAG_NO_TAGFUNC;
                    }
                    let max = self.tags.max_num_matches;
                    let found = self.find_tags(pat, flags, max, buf_ffname.as_deref());
                    let mut new_matches = found.matches;
                    if found.ok && (new_matches.len() as i64) < max {
                        // If less than max_num_matches found: all matches found.
                        self.tags.max_num_matches = MAXCOL;
                    }
                    // A tag function may do anything, which may cause various information to become invalid.  At least check for the
                    // tagstack to still be the same.
                    if self.win.id != win_id {
                        self.error("E1299: Window unexpectedly closed while searching for tags");
                        break;
                    }
                    // If there already were some matches for the same name, move them to the start.  Avoids that the order changes when
                    // using ":tnext" and jumping to another file.
                    if !new_tag && !other_name {
                        let mut idx = 0;
                        for old in &self.tags.matches {
                            let on = match_tagname(old);
                            if let Some(i) = (idx..new_matches.len())
                                .find(|&i| match_tagname(&new_matches[i]) == on)
                            {
                                let p = new_matches.remove(i);
                                new_matches.insert(idx, p);
                                idx += 1;
                            }
                        }
                    }
                    self.tags.matches = new_matches;
                }
                let num_matches = self.tags.matches.len() as i64;
                if num_matches <= 0 {
                    if verbose {
                        self.error(format!("E426: Tag not found: {name}"));
                    }
                    self.tags.do_tagpreview = 0;
                } else {
                    if ty == Dt::Tag && !tag.is_empty() {
                        // If a count is supplied to the ":tag <name>" command, then jump to count'th matching tag.
                        cur_match = if count > 0 { count - 1 } else { 0 };
                    } else if ty == Dt::Select || (ty == Dt::Jump && num_matches > 1) {
                        // Hand off to `vim.ui.select()`. Roll back any pending tagstack changes.
                        self.select_tag_match(new_tag, use_tagstack, &name);
                        if use_tagstack {
                            self.win.tagstack[tagstackidx as usize].fmark = saved_fmark;
                            tagstackidx = prevtagstackidx;
                        }
                        break;
                    } else if ty == Dt::LTag {
                        self.add_llist_tags(tag);
                        // Jump to the first tag
                        cur_match = 0;
                    }
                    if cur_match >= num_matches {
                        // Avoid giving this error when a file wasn't found and we're looking for a match in another file, which wasn't found.
                        if matches!(ty, Dt::Next | Dt::First) && self.tags.nofile_fname.is_none() {
                            self.error(if num_matches == 1 {
                                "E427: There is only one matching tag"
                            } else {
                                "E428: Cannot go beyond last matching tag"
                            });
                            skip_msg = true;
                        }
                        cur_match = num_matches - 1;
                    }
                    let m = self.tags.matches[cur_match as usize].clone();
                    if use_tagstack {
                        let i = tagstackidx as usize;
                        (
                            self.win.tagstack[i].cur_match,
                            self.win.tagstack[i].cur_fnum,
                        ) = (cur_match, cur_fnum);
                        // store user-provided data originating from tagfunc
                        let (tp, ok) = parse_match(&m);
                        if use_tfu
                            && ok
                            && let Some((s, e)) = tp.user_data
                        {
                            self.win.tagstack[i].user_data = Some(m.line[s..e].to_string());
                        }
                        tagstackidx += 1;
                    } else if self.tags.do_tagpreview != 0
                        && let Some(p) = self.tags.ptag.as_mut()
                    {
                        (p.cur_match, p.cur_fnum) = (cur_match, cur_fnum);
                    }
                    // Only when going to try the next match, report that the previous file didn't exist.  Otherwise an emsg() is given below.
                    if let Some(f) = self.tags.nofile_fname.clone()
                        && error_cur_match != cur_match
                    {
                        self.info(format!("File \"{f}\" does not exist"));
                    }
                    let ic = m.mtt & MT_IC_OFF != 0;
                    if !matches!(ty, Dt::Tag | Dt::Select | Dt::Jump)
                        && (num_matches > 1 || ic)
                        && !skip_msg
                    {
                        // Give an indication of the number of matching tags
                        let mut text = format!(
                            "tag {} of {}{}",
                            cur_match + 1,
                            num_matches,
                            if self.tags.max_num_matches != MAXCOL {
                                " or more"
                            } else {
                                ""
                            }
                        );
                        if ic {
                            text.push_str("  Using tag with different case!");
                        }
                        if (num_matches > prev_num_matches || new_tag) && num_matches > 1 {
                            self.info(text);
                            // Don't overwrite this message.
                            self.msgs.scroll = true;
                        } else {
                            self.warn(text);
                        }
                        if ic && !self.msgs.scrolled && self.scripts.msg_silent == 0 {
                            self.do_sleep(1007);
                        }
                    }
                    // Let the SwapExists event know what tag we are jumping to.
                    self.vim_vars.borrow_mut().insert(
                        "swapcommand".into(),
                        Value::Str(format!(":ta {name}\r").as_str().into()),
                    );
                    // Jump to the desired match.
                    let i = self.jumpto_tag(&m, forceit, true);
                    self.vim_vars
                        .borrow_mut()
                        .insert("swapcommand".into(), Value::Str("".into()));
                    if i == Jt::NoFile {
                        // File not found: try again with another matching tag
                        if (ty == Dt::Prev && cur_match > 0)
                            || (matches!(ty, Dt::Tag | Dt::Next | Dt::First)
                                && (self.tags.max_num_matches != MAXCOL
                                    || cur_match < num_matches - 1))
                        {
                            error_cur_match = cur_match;
                            if use_tagstack {
                                tagstackidx -= 1;
                            }
                            if ty == Dt::Prev {
                                cur_match -= 1;
                            } else {
                                ty = Dt::Next;
                                cur_match += 1;
                            }
                            continue;
                        }
                        self.error(format!(
                            "E429: File \"{}\" does not exist",
                            self.tags.nofile_fname.clone().unwrap_or_default()
                        ));
                    } else {
                        // We may have jumped to another window, check that tagstackidx is still valid.
                        if use_tagstack && tagstackidx > self.win.tagstack.len() as i64 {
                            tagstackidx = self.win.tagstackidx as i64;
                        }
                    }
                }
                break;
            }
        }
        // Only store the new index when using the tagstack and it's valid.
        if use_tagstack && tagstackidx <= self.win.tagstack.len() as i64 && tagstackidx >= 0 {
            self.win.tagstackidx = tagstackidx as usize;
        }
        // don't split next time
        self.tags.postponed_split = 0;
        // don't do tag preview next time
        self.tags.do_tagpreview = 0;
    }
}

/// The name of the tag of a match.
fn match_tagname(m: &TagMatch) -> &str {
    let (t, _) = parse_match(m);
    &m.line[..t.tagname_end.min(m.line.len())]
}

/// The next char boundary after `p`.
fn next_char(s: &str, p: usize) -> usize {
    p + s[p..].chars().next().map_or(1, char::len_utf8)
}

impl Editor {
    /// `select_tag_match` and `select_tag` of `vim._core.tag`: the user picks a match with `vim.ui.select()`, then
    /// `:[mods] {N}tag {name}` (`stag` for `:stselect`/`:stjump`) waits in the typeahead.
    fn select_tag_match(&mut self, new_tag: bool, use_tagstack: bool, name: &str) {
        let cur = if self.tags.do_tagpreview != 0 {
            self.tags.ptag.as_ref().map(|p| p.cur_match)
        } else if use_tagstack {
            self.win
                .tagstack
                .get(self.win.tagstackidx)
                .map(|t| t.cur_match)
        } else {
            None
        };
        let matches = self.tags.matches.clone();
        let mut items = Vec::with_capacity(matches.len());
        for (i, m) in matches.iter().enumerate() {
            let (t, _) = parse_match(m);
            let l = m.line.as_str();
            let kind = t.tagkind.map_or("", |(s, e)| &l[s..e]);
            let file = self.expand_tag_fname(&l[t.fname..t.fname_end], &m.tag_fname, false);
            items.push((
                !new_tag && cur == Some(i as i64),
                MT_NAMES[usize::from(m.mtt & MT_MASK)],
                kind,
                &l[..t.tagname_end],
                file,
            ));
        }
        let cells = super::messages::cells;
        let taglen = items.iter().map(|it| cells(it.3) + 2).fold(18, usize::max);
        let lines: Vec<String> = items
            .iter()
            .map(|&(cur, pri, kind, tag, ref file)| {
                let kpad = " ".repeat(4usize.saturating_sub(cells(kind)));
                let tpad = " ".repeat(taglen.saturating_sub(cells(tag)));
                format!(
                    "{} {pri} {kind}{kpad} {tag}{tpad} {file}",
                    if cur { '>' } else { ' ' }
                )
            })
            .collect();
        let Some(idx) = super::script::ui_select(self, "Select a tag:", &lines) else {
            return;
        };
        let (cmd, mods) = &self.tags.excmd;
        let cmd = if cmd.starts_with('s') { "stag" } else { "tag" };
        let mods = if mods.is_empty() {
            String::new()
        } else {
            format!("{mods} ")
        };
        // `feedkeys(…, 'in')`: the recursive `do_tag` runs from the typeahead.
        let k_command = super::mapping::MKey {
            code: super::mapping::K_COMMAND,
            mods: 0,
        };
        let keys = super::getchar::event_of(k_command)
            .into_iter()
            .chain(super::parse::text_keys(&format!(
                "{mods}{}{cmd} {name}\r",
                idx + 1
            )))
            .map(|k| (k, true, false));
        self.scripts.feedq.splice(0..0, keys);
    }

    /// `mark_view_restore`.
    fn mark_view_restore(&mut self, fm: &TagMark) {
        if let Some((off, skipcol)) = fm.view {
            let topline = fm.lnum - off;
            if topline >= 1 {
                self.set_topline(topline as isize);
                let ok = skipcol > 0
                    && self.has_folding(topline).is_none()
                    && (skipcol as usize) < self.linetabsize((topline - 1) as usize) + 1;
                self.win.top_sub = if ok { skipcol as isize } else { 0 };
            }
        }
    }

    /// `buflist_getfile(fnum, lnum, GETF_SETMARK, forceit)`.
    pub(super) fn buflist_getfile_tag(&mut self, fnum: usize, lnum: i64, forceit: bool) -> bool {
        if fnum == self.buf.id {
            return true;
        }
        if self.text_or_curbuf_locked() {
            return false;
        }
        if self.buffer(fnum).is_none() {
            self.error(format!("E92: Buffer {fnum} not found"));
            return false;
        }
        if !self.check_can_set_curbuf(forceit) {
            return false;
        }
        // `getfile`: another buffer may not leave a changed one behind.
        if !self.getfile_abandon(forceit) {
            return false;
        }
        self.set_jump();
        let (prev, unload) = (self.buf.id, !self.buf_hide() && !self.buf.is_dirty());
        if !self.enter_buffer_msg(fnum, unload) {
            return false;
        }
        self.unload_if_unused(prev, unload);
        let last = self.line_count();
        let l = usize::try_from(lnum.max(1) - 1)
            .unwrap_or(0)
            .min(last.saturating_sub(1));
        self.line_wanted_col(l);
        true
    }

    /// `getfile(0, fname, NULL, true, 0, forceit)`.
    fn getfile_tag(&mut self, fname: &str, forceit: bool) -> Getf {
        if !self.check_can_set_curbuf(forceit) {
            return Getf::Error;
        }
        let path = super::fname(fname);
        let other = !self
            .buf
            .path
            .as_deref()
            .is_some_and(|p| super::buffers::same_file(p, &path));
        if other && !self.getfile_abandon(forceit) {
            return Getf::Error;
        }
        if !other {
            self.set_jump();
            let l = self.win.line;
            self.line_wanted_col(l);
            return Getf::SameFile;
        }
        // (`edit_file_ex` does `setpcmark` itself.)
        let saved = std::mem::replace(&mut self.ecmd_no_eap, true);
        let r = self.edit_file_ex(fname, forceit, false, true);
        self.ecmd_no_eap = saved;
        match r {
            Ok(()) => Getf::OpenOther,
            Err(e) => {
                self.error(e);
                Getf::Error
            }
        }
    }

    /// `jumpto_tag`: goes to the file of the tag (in a new window, the preview window), and runs its command there.
    fn jumpto_tag(&mut self, m: &TagMatch, forceit: bool, _keep_help: bool) -> Jt {
        if self.tags.postponed_split == 0 && !self.check_can_set_curbuf(forceit) {
            return Jt::Fail;
        }
        let old_key_typed = self.key_typed;
        let l_preview = self.tags.do_tagpreview;
        let mut retval = Jt::Fail;
        let mut getfile_result = Getf::Unused;
        let mut curwin_save = None;
        'erret: {
            let (t, ok) = parse_match(m);
            if !ok {
                break 'erret;
            }
            let l = m.line.as_str();
            let fname = &l[t.fname..t.fname_end];
            // copy command to pbuf[], remove trailing CR/NL
            let cmd_full = &l[t.command..];
            let mut pend = cmd_full.find(['\r', '\n']).unwrap_or(cmd_full.len());
            if pend + 1 >= LSIZE {
                pend = LSIZE - 2;
                while !cmd_full.is_char_boundary(pend) {
                    pend -= 1;
                }
            }
            let mut pbuf = cmd_full[..pend].to_string();
            // Remove "<Tab>fieldname:value" stuff; we don't need here.
            if let Some(e) = find_extra(pbuf.as_bytes(), 0) {
                // Drop a trailing "|" that terminates a generic Ex command, so it is not run as an empty command separator.
                pbuf.truncate(if e > 0 && pbuf.as_bytes()[e - 1] == b'|' {
                    e - 1
                } else {
                    e
                });
            }
            // Expand file name, when needed (for environment variables).  If 'tagrelative' option set, change file name.
            let mut fname = self.expand_tag_fname(fname, &m.tag_fname, true);
            // Check file tag exists before abandoning current file.  Also accept file name matching BufReadCmd autocommand event.
            if !std::path::Path::new(&fname).exists()
                && !self.has_autocmd(super::script::auevents::EVENT_BUFREADCMD, &fname, None)
            {
                retval = Jt::NoFile;
                self.tags.nofile_fname = Some(fname);
                break 'erret;
            }
            if l_preview != 0 {
                // don't split below
                self.tags.postponed_split = 0;
                // Save current window
                curwin_save = Some(self.win.id);
                // If we are reusing a window, we may change dir when entering it (autocommands) so turn the tag filename into a fullpath
                if !self.win.opts.previewwindow {
                    fname = super::script::full_name(&fname, false);
                    // Make the preview window the current window.  Open a preview window when needed.
                    self.prepare_tagpreview(l_preview);
                }
            }
            let swb = self.global_opts.switchbuf.clone();
            let has = |f: &str| swb.split(',').any(|x| x == f);
            // If it was a CTRL-W CTRL-] command split window now.
            if self.tags.postponed_split != 0 && (has("useopen") || has("usetab")) {
                let existing = self.buflist_findname_exp(&fname);
                // If 'switchbuf' is set jump to the window containing "buf".
                if existing.is_some() && self.swbuf_goto_win_with_buf(existing).is_some() {
                    // We've switched to the buffer, the usual loading of the file must be skipped.
                    getfile_result = Getf::SameFile;
                }
            }
            if getfile_result == Getf::Unused
                && (self.tags.postponed_split != 0 || self.scripts.cmod_tab != 0)
            {
                let save_split = self.scripts.cmod_split;
                if has("vsplit") {
                    // If 'switchbuf' contains 'vsplit', then use a new vertically split window.
                    self.scripts.cmod_split |= super::script::cmdline::WSP_VERT;
                }
                if has("newtab") && self.scripts.cmod_tab == 0 {
                    // If 'switchbuf' contains 'newtab', then use a new tabpage
                    self.scripts.cmod_tab = self.cur_tabnr() as i64 + 1;
                }
                let size = if self.tags.postponed_split > 0 {
                    self.tags.postponed_split as usize
                } else {
                    0
                };
                let ok = self.split_window(false, size);
                self.scripts.cmod_split = save_split;
                if !ok {
                    break 'erret;
                }
                self.reset_binding();
            }
            if getfile_result == Getf::Unused {
                getfile_result = self.getfile_tag(&fname, forceit);
            }
            if getfile_result.success() {
                // got to the right file
                self.win.want_set = true;
                self.tags.postponed_split = 0;
                let save_no_hlsearch = self.noh_done;
                // If 'cpoptions' contains 't', store the search pattern for the "n" command.
                let keep = !self.buf.opts.cpoptions.contains('t');
                // If the command is a search, try here.  Only use do_search() when there is a full search command, without anything
                // following.
                let pb = pbuf.as_bytes();
                let str_end = if matches!(pb.first(), Some(b'/' | b'?')) {
                    skip_nomagic(pb, 1, pb[0]) + 1
                } else {
                    0
                };
                if !pbuf.is_empty() && str_end > pbuf.len() - 1 {
                    let dirc = pb[0];
                    let save_lnum = self.win.line;
                    let body = &pbuf[1..];
                    // (The pattern ends at its delimiter.)
                    let pat = &body[..skip_nomagic(body.as_bytes(), 0, dirc).min(body.len())];
                    // (The cursor goes to line "line:" - 1, else before the first line.)
                    let start = if t.tagline > 1 {
                        Some((t.tagline - 2) as usize)
                    } else {
                        None
                    };
                    let mut found;
                    if self.tag_search(pat, dirc == b'?', start, false, keep) {
                        retval = Jt::Ok;
                    } else {
                        found = 1;
                        // try again, ignore case now
                        if !self.tag_search(pat, dirc == b'?', start, true, keep) {
                            // Failed to find pattern, take a guess: "^func  ("
                            found = 2;
                            let name = &l[..t.tagname_end];
                            let g1 = format!("^{name}\\s\\*(");
                            if !self.tag_search(&g1, false, start, false, keep) {
                                // Guess again: "^char * \<func  ("
                                let g2 = format!("^\\[#a-zA-Z_]\\.\\*\\<{name}\\s\\*(");
                                if !self.tag_search(&g2, false, start, false, keep) {
                                    found = 0;
                                }
                            }
                        }
                        if found == 0 {
                            self.error("E434: Can't find tag pattern");
                            self.win.line = save_lnum;
                        } else {
                            // Only give a message when really guessed, not when 'ic' is set and match found while ignoring case.
                            if found == 2 || !self.buf.opts.ignorecase {
                                self.info("E435: Couldn't find tag, just guessing!");
                                if !self.msgs.scrolled && self.scripts.msg_silent == 0 {
                                    self.do_sleep(1010);
                                }
                            }
                            retval = Jt::Ok;
                        }
                    }
                    // A search command may have positioned the cursor beyond the end of the line.
                    self.clamp_cursor_tag();
                } else {
                    let save_secure = self.scripts.secure;
                    // Setup the sandbox for executing the command from the tags file.
                    self.scripts.secure = 1;
                    self.scripts.sandbox += 1;
                    // start command in line 1
                    (self.win.line, self.win.col) = (0, 0);
                    self.command(&pbuf);
                    retval = Jt::Ok;
                    // When the command has done something that is not allowed make sure the error message can be seen.
                    if self.scripts.secure == 2 {
                        self.wait_return_tag();
                    }
                    self.scripts.secure = save_secure;
                    self.scripts.sandbox -= 1;
                }
                // restore no_hlsearch when keeping the old search pattern
                if keep {
                    self.set_no_hlsearch(save_no_hlsearch);
                }
                // Return OK if jumped to another file (at least we found the file!).
                if getfile_result == Getf::OpenOther {
                    retval = Jt::Ok;
                }
                if retval == Jt::Ok
                    && old_key_typed
                    && self.global_opts.foldopen.split(',').any(|f| f == "tag")
                {
                    self.fold_open_cursor();
                }
                if l_preview != 0
                    && let Some(save) = curwin_save
                {
                    self.back_to_current_window(save);
                }
            } else if self.tags.postponed_split != 0 {
                // close window
                let id = self.win.id;
                let _ = self.win_close(id, false);
                self.tags.postponed_split = 0;
            }
        }
        // For next time
        self.tags.do_tagpreview = 0;
        retval
    }

    /// `wait_return(true)` after a command of a tags file did what secure mode refuses.
    fn wait_return_tag(&mut self) {
        // The message waits even when it fits its row (`check_wait_return` reads `wait`).
        (self.msgs.hit_enter, self.msgs.wait) = (true, Some(self.msgs.seq));
    }

    /// `do_search(NULL, dirc, dirc, pat, 1, search_options)` of a tag: a search without 'magic', 'wrapscan' on, 'smartcase' off; from
    /// line `start` (before the first line when none). `keep`: the last search pattern is not changed (`SEARCH_KEEP`).
    fn tag_search(
        &mut self,
        pat: &str,
        back: bool,
        start: Option<usize>,
        ic: bool,
        keep: bool,
    ) -> bool {
        let Some(re) = nomagic_regex(pat, ic) else {
            return false;
        };
        let text = self.buf.doc.text();
        let found = match start {
            // start search before first line
            None if !back => text.find_from(&re, 0),
            None => super::search::find_backward(text, &re, text.len()).map(|m| m.0),
            Some(l) => {
                let l = l.min(self.line_count().saturating_sub(1));
                // (The column of the cursor stays: a byte of the line it was on.)
                let col = self
                    .line_byte(self.win.line, self.win.col)
                    .min(text.line(l).len());
                let cur = text.line_to_offset(l) + col;
                if back {
                    super::search::find_backward(text, &re, cur)
                } else {
                    super::search::find_forward(text, &re, cur, next_off(text, cur))
                }
                .map(|m| m.0)
            }
        };
        let Some(m) = found else { return false };
        if !keep {
            let s = super::search::Search {
                pat: pat.to_string(),
                re: std::rc::Rc::new(re),
                back,
                offset: super::search::Offset::None,
                magic: false,
                no_scs: false,
                timestamp: 0,
                additional: Default::default(),
                src: None,
                cache: None.into(),
            };
            self.set_last_search(Some(s));
        }
        let (line, b) = self.pos_of(m.start);
        self.win.line = line;
        let s = self.buf.doc.text().line(line).to_string();
        self.win.col = super::graphemes::col_of(&s, b);
        true
    }
}

/// The byte after the char at `cur` (a search forward does not take a match at the cursor).
fn next_off(text: &piece_tree::Text, cur: usize) -> usize {
    if cur >= text.len() {
        cur
    } else {
        cur + text
            .slice(cur..text.len())
            .chars()
            .next()
            .map_or(1, char::len_utf8)
    }
}

impl Editor {
    /// `fm_getname`: the text of the line of a mark in the current buffer (cut to fit `Columns - lead_len`), the name of the file of
    /// one in another buffer; none when that buffer is gone.
    fn fm_getname(&self, fm: &TagMark, lead_len: usize) -> Option<String> {
        self.mark_name(fm.fnum, fm.lnum, lead_len)
    }

    /// `do_tags`: `:tags`, the tag stack.
    pub(super) fn do_tags(&mut self) {
        let mut rows = vec!["  # TO tag         FROM line  in file/text".to_string()];
        let idx = self.win.tagstackidx;
        let stack = self.win.tagstack.clone();
        for (i, t) in stack.iter().enumerate() {
            // file name not available
            let Some(name) = self.fm_getname(&t.fmark, 30) else {
                continue;
            };
            let row = format!(
                "{}{:2} {:2} {:<15} {:5}  ",
                if i == idx { '>' } else { ' ' },
                i + 1,
                t.cur_match + 1,
                t.tagname,
                t.fmark.lnum
            );
            rows.push(format!(
                "{}{}",
                super::messages::trans(&row, false),
                super::messages::trans(&name, false)
            ));
        }
        // idx at top of stack
        if idx == stack.len() {
            rows.push(">".to_string());
        }
        self.info_rows_paged(rows.join("\n"), true, super::messages::AfterQ::Continue);
    }
}

impl Editor {
    /// `nv_ident` for the tag commands: `CTRL-]` (`:tag`, `:{count}tag`), `g]` (`:tselect`), `g CTRL-]` (`:tjump`) with the identifier
    /// under the cursor, or the text of the Visual area.
    pub(super) fn nv_tag_ident(&mut self, cmdchar: char, g_cmd: bool, count0: usize) {
        let ident = if matches!(self.mode, Mode::Visual(_)) {
            match self.get_visual_text() {
                Some((line, s, e)) => line[s..e].to_string(),
                None => {
                    // `clearopbeep`.
                    self.beep_flush();
                    return;
                }
            }
        } else {
            let line = self.buf.doc.text().line(self.win.line).to_string();
            let b = self.line_byte(self.win.line, self.win.col);
            match super::motion::find_ident_at(
                &line,
                b,
                super::motion::FIND_IDENT,
                &self.buf.opts.kw,
            ) {
                Some((s, e, _)) => line[s..e].to_string(),
                None => {
                    self.error("E349: No identifier under cursor");
                    self.beep_flush();
                    return;
                }
            }
        };
        // shortcut: no `:help!` for a tag in a help buffer, rim has no `:help`, when it gets one
        let mut buf = if cmdchar == ']' {
            "ts ".to_string()
        } else if g_cmd {
            "tj ".to_string()
        } else if count0 == 0 {
            "ta ".to_string()
        } else {
            format!(":{count0}ta ")
        };
        // put a backslash before \ and some others
        for c in ident.chars() {
            if matches!(c, '\\' | '|' | '"' | '\n' | '[') {
                buf.push('\\');
            }
            buf.push(c);
        }
        self.tags.at_cursor = true;
        // `do_cmdline_cmd`: `DOCMD_VERBOSE`, an error names the whole command line.
        self.do_cmdline(Some(buf), false, false, true);
        if self.scripts.depth == 0 {
            self.run_stuffed();
        }
        self.tags.at_cursor = false;
    }

    /// `nv_ident` for `K` (`nv_K_getcmd`): 'keywordprg' with the identifier under the cursor, or the text of the Visual area.
    pub(super) fn nv_k_ident(&mut self, count0: usize) {
        let visual = matches!(self.mode, Mode::Visual(_));
        // `ptr`: the line from the start of the text (the white space check of `:help` looks past the end of the text).
        let (ident, rest_blank) = if visual {
            match self.get_visual_text() {
                Some((line, s, e)) => (
                    line[s..e].to_string(),
                    matches!(line[s..].trim_start_matches([' ', '\t']), "" | "\n"),
                ),
                None => {
                    self.beep_flush();
                    return;
                }
            }
        } else {
            let line = self.buf.doc.text().line(self.win.line).to_string();
            let b = self.line_byte(self.win.line, self.win.col);
            match super::motion::find_ident_at(
                &line,
                b,
                super::motion::FIND_IDENT,
                &self.buf.opts.kw,
            ) {
                Some((s, e, _)) => (
                    line[s..e].to_string(),
                    matches!(line[s..].trim_start_matches([' ', '\t']), "" | "\n"),
                ),
                None => {
                    self.error("E349: No identifier under cursor");
                    self.beep_flush();
                    return;
                }
            }
        };
        let kp = if self.buf.opts.local_keywordprg.is_empty() {
            self.global_opts.keywordprg.clone()
        } else {
            self.buf.opts.local_keywordprg.clone()
        };
        let helpbang = kp == ":help!";
        let help = helpbang || kp.is_empty() || kp == ":he" || kp == ":help";
        if help && !helpbang && rest_blank {
            // White space only.
            self.error("E349: No identifier under cursor");
            return;
        }
        let ex = kp.starts_with(':');
        let mut ident = ident.as_str();
        let mut buf = if help {
            "help! ".to_string()
        } else if ex {
            // The count goes to the Ex command.
            if count0 != 0 {
                format!("{kp} {count0} ")
            } else {
                format!("{kp} ")
            }
        } else {
            // An external command would take a leading "-" as an option.
            ident = ident.trim_start_matches('-');
            if ident.is_empty() {
                self.error("E349: No identifier under cursor");
                return;
            }
            let isman = kp == "man";
            let isman_s = kp == "man -s";
            // shortcut: Neovim runs the program in a `:terminal` of a new tab page (`tabnew`, `.,.+N terminal {kp} {word}`, a count that is
            // no man section is a range); rim has no terminal, so it is `:!{kp} {word}` and such a count is dropped (`:{range}!` would
            // filter lines), give it the terminal when rim has one.
            let mut b = if count0 == 0 && isman_s {
                "!man ".to_string()
            } else {
                format!("!{kp} ")
            };
            if count0 != 0 && (isman || isman_s) {
                b.push_str(&format!("{count0} "));
            }
            b
        };
        if helpbang && !visual {
            // `:help!` takes the WORD under the cursor itself.
            buf = "help!".into();
        } else if !help {
            buf.push_str(&if ex {
                self.fname_escape(ident)
            } else {
                self.shell_escape(ident, true, true)
            });
        } else {
            for c in ident.chars() {
                if "\\|\"\n*?[".contains(c) {
                    buf.push('\\');
                }
                buf.push(c);
            }
        }
        self.tags.at_cursor = true;
        // `do_cmdline_cmd`: `DOCMD_VERBOSE`, an error names the whole command line.
        self.do_cmdline(Some(buf), false, false, true);
        if self.scripts.depth == 0 {
            self.run_stuffed();
        }
        self.tags.at_cursor = false;
    }

    /// `CTRL-W ]`, `CTRL-W CTRL-]`, `CTRL-W }` (`do_window`): the tag under the cursor in a new window (`}`: the preview window).
    pub(super) fn window_tag(&mut self, nchar: char, prenum: Option<usize>) {
        if nchar == '}' {
            self.tags.do_tagpreview = prenum.map_or(self.global_opts.previewheight, |n| n as i64);
        }
        // Keep visual mode, can select words to use as a tag.
        self.tags.postponed_split = prenum.map_or(-1, |n| n as i64);
        if nchar != '}' {
            self.tags.do_tagpreview = 0;
        }
        // Execute the command right here, required when "wincmd ]" was used in a function.
        self.nv_tag_ident('\x1d', false, 0);
        self.tags.postponed_split = 0;
    }

    /// `CTRL-W g` followed by `xchar` (`do_window`): `]`, `CTRL-]` and `}` are `g]`, `g CTRL-]` and the preview form of `g CTRL-]` in a
    /// new window.
    pub(super) fn window_g_cmd(&mut self, xchar: Option<char>, prenum: Option<usize>) {
        let Some(mut x) = xchar else { return };
        match x {
            '}' | ']' | '\x1d' => {
                if x == '}' {
                    x = '\x1d';
                    self.tags.do_tagpreview =
                        prenum.map_or(self.global_opts.previewheight, |n| n as i64);
                }
                // Keep visual mode, can select words to use as a tag.
                self.tags.postponed_split = prenum.map_or(-1, |n| n as i64);
                // Execute the command right here, required when "wincmd g}" was used in a function.
                self.nv_tag_ident(x, true, 0);
                self.tags.postponed_split = 0;
            }
            // CTRL-W gf: "gf" in a new tab page; CTRL-W gF: "gF" in a new tab page.
            'f' | 'F' => {
                let tab = self.cur_tabnr() as i64 + 1;
                let save = std::mem::replace(&mut self.scripts.cmod_tab, tab);
                self.win_gotofile(prenum.unwrap_or(1), x == 'F');
                self.scripts.cmod_tab = save;
            }
            // CTRL-W gt: go to next tab page
            't' => self.goto_tabpage(prenum.unwrap_or(0) as i64),
            // CTRL-W gT: go to previous tab page
            'T' => self.goto_tabpage(-(prenum.unwrap_or(1) as i64)),
            // CTRL-W g<Tab>: go to last used tab page
            '\x09' => {
                if !self.goto_tabpage_lastused() {
                    self.beep_flush();
                }
            }
            _ => self.beep_flush(),
        }
    }
}

fn string(s: &str) -> Value {
    Value::Str(s.into())
}

fn int(n: i64) -> Value {
    Value::Int(n)
}

/// `add_tag_field`: false when the field is there already (with a message when 'verbose' is set).
fn add_tag_field(e: &mut Editor, d: &mut DictMap, name: &str, value: &str) -> bool {
    if d.contains_key(name) {
        if e.buf.opts.verbose > 0 {
            e.verbose_msg(format!("Duplicate field name: {name}"));
        }
        return false;
    }
    let v = value.trim_end_matches(['\r', '\n']);
    let mut end = v.len().min(4095);
    while !v.is_char_boundary(end) {
        end -= 1;
    }
    d.insert(name.into(), string(&v[..end]));
    true
}

/// `taglist({expr} [, {filename}])`: the tags that match, as `get_tags` lists them.
pub(super) fn f_taglist(e: &mut Editor, a: &[Value]) -> Value {
    let pat = e.tv_str(&a[0]);
    if pat.is_empty() {
        return int(0);
    }
    let fname = a.get(1).map(|v| e.tv_str(v));
    let found = e.find_tags(&pat, TAG_REGEXP | TAG_NOIC, MAXCOL, fname.as_deref());
    let mut out = Vec::new();
    if found.ok {
        for m in &found.matches {
            let (t, ok) = parse_match(m);
            if !ok {
                continue;
            }
            let l = m.line.as_str();
            let is_static = test_for_static(l.as_bytes(), &t);
            // Skip pseudo-tag lines.
            if l.starts_with("!_TAG_") {
                continue;
            }
            let mut d = DictMap::new();
            let full = e.expand_tag_fname(&l[t.fname..t.fname_end], &m.tag_fname, false);
            let cmd_end = t.command_end.unwrap_or(l.len());
            let _ = add_tag_field(e, &mut d, "name", &l[..t.tagname_end])
                && add_tag_field(e, &mut d, "filename", &full)
                && add_tag_field(e, &mut d, "cmd", &l[t.command..cmd_end])
                && add_tag_field(e, &mut d, "kind", t.tagkind.map_or("", |(s, x)| &l[s..x]))
                && {
                    d.insert("static".into(), int(i64::from(is_static)));
                    true
                };
            if let Some(ce) = t.command_end {
                let b = l.as_bytes();
                let at = |i: usize| b.get(i).copied().unwrap_or(0);
                let mut p = ce + 3;
                while p < b.len() && !matches!(at(p), b'\n' | b'\r') {
                    if let Some((ks, ke)) = t.tagkind
                        && (p == ks || (p + 5 == ks && l[p..].starts_with("kind:")))
                    {
                        // skip "kind:<kind>" and "<kind>"
                        p = ke - 1;
                    } else if l[p..].starts_with("file:") {
                        // skip "file:" (static tag)
                        p += 4;
                    } else if !matches!(at(p), b' ' | b'\t') {
                        // Add extra field as a dict entry.  Fields are separated by Tabs.
                        let n = p;
                        while p < b.len() && at(p) >= b' ' && at(p) < 127 && at(p) != b':' {
                            p += 1;
                        }
                        let len = p - n;
                        if at(p) == b':' && len > 0 {
                            p += 1;
                            let s = p;
                            while p < b.len() && at(p) >= b' ' {
                                p += 1;
                            }
                            add_tag_field(e, &mut d, &l[n..n + len], &l[s..p]);
                        } else {
                            // Skip field without colon.
                            while p < b.len() && at(p) >= b' ' {
                                p += 1;
                            }
                        }
                        if p >= b.len() {
                            break;
                        }
                    }
                    p = next_char(l, p.min(b.len() - 1));
                }
            }
            out.push(Value::dict(d));
        }
    }
    Value::list(out)
}

/// `tagfiles()`: the tags files 'tags' names now.
pub(super) fn f_tagfiles(e: &mut Editor, _: &[Value]) -> Value {
    let mut tn = TagNames::new(&e.gl_value("tags"));
    let mut out = Vec::new();
    while let Some(f) = e.next_tagfname(&mut tn) {
        out.push(string(&f));
    }
    Value::list(out)
}

/// `get_tagstack`: the tag stack of window `id`.
fn get_tagstack(e: &Editor, id: usize) -> Value {
    let Some(w) = e.window_by_id(id) else {
        return Value::dict(DictMap::new());
    };
    let mut d = DictMap::new();
    d.insert("length".into(), int(w.tagstack.len() as i64));
    d.insert("curidx".into(), int(w.tagstackidx as i64 + 1));
    let items = w
        .tagstack
        .iter()
        .map(|t| {
            let mut i = DictMap::new();
            i.insert("tagname".into(), string(&t.tagname));
            i.insert("matchnr".into(), int(t.cur_match + 1));
            i.insert("bufnr".into(), int(t.cur_fnum as i64));
            if let Some(u) = &t.user_data {
                i.insert("user_data".into(), string(u));
            }
            let f = &t.fmark;
            let col = if f.col == MAXCOL { MAXCOL } else { f.col + 1 };
            i.insert(
                "from".into(),
                Value::list(vec![
                    int(f.fnum as i64),
                    int(f.lnum),
                    int(col),
                    int(f.coladd),
                ]),
            );
            Value::dict(i)
        })
        .collect();
    d.insert("items".into(), Value::list(items));
    Value::dict(d)
}

/// `gettagstack([{winnr}])`.
pub(super) fn f_gettagstack(e: &mut Editor, a: &[Value]) -> Value {
    let id = match a.first() {
        None => e.win.id,
        Some(v) => match super::script::funcs::find_win_by_nr_or_id(e, v) {
            Some(id) => id,
            None => return Value::dict(DictMap::new()),
        },
    };
    get_tagstack(e, id)
}

/// `list2fpos` with a buffer number: `[fnum, lnum, col, off]`, none when it is not one (`tv_list_find_nr` gives -1 for a missing
/// item or after an error).
fn list2fpos(e: &mut Editor, v: &Value) -> Option<(usize, i64, i64, i64)> {
    let Value::List(l) = v else { return None };
    let items: Vec<Value> = l.borrow().items.iter().map(|i| i.tv.clone()).collect();
    if !(3..=5).contains(&items.len()) {
        return None;
    }
    let mut nr = |i: usize| items.get(i).map_or(-1, |v| e.nr_chk(v).unwrap_or(-1));
    let fnum = nr(0);
    if fnum < 0 {
        return None;
    }
    let lnum = nr(1);
    if lnum < 0 {
        return None;
    }
    let col = nr(2);
    if col < 0 {
        return None;
    }
    let off = nr(3).max(0);
    let fnum = if fnum == 0 { e.buf.id } else { fnum as usize };
    Some((fnum, lnum, col, off))
}

/// `settagstack({nr}, {dict} [, {action}])`.
pub(super) fn f_settagstack(e: &mut Editor, a: &[Value]) -> Value {
    // first argument: window number or id
    let Some(id) = super::script::funcs::find_win_by_nr_or_id(e, &a[0]) else {
        return int(-1);
    };
    // second argument: dict with items to set in the tag stack
    if !e.check_arg(matches!(a[1], Value::Dict(_)), "E1206: Dictionary", 1) {
        return int(-1);
    }
    let Value::Dict(d) = &a[1] else {
        return int(-1);
    };
    // third argument: action - 'a' for append and 'r' for replace.  default is to replace the stack.
    let mut action = 'r';
    if let Some(v) = a.get(2) {
        if !e.check_arg(matches!(v, Value::Str(_)), "E1174: String", 2) {
            return int(-1);
        }
        let Some(s) = e.str_chk(v) else {
            return int(-1);
        };
        if matches!(s.as_str(), "r" | "a" | "t") {
            action = s.as_bytes()[0] as char;
        } else {
            e.error(format!("E962: Invalid action: '{s}'"));
            return int(-1);
        }
    }
    // not allowed to alter the tag stack entries from inside tagfunc
    if e.tags.tfu_in_use {
        e.error(E_TFU_STACK);
        return int(-1);
    }
    let map = d.borrow().to_map();
    let mut list = None;
    if let Some(v) = map.get("items") {
        let Value::List(l) = v else {
            e.error("E714: List required");
            return int(-1);
        };
        list = Some(
            l.borrow()
                .items
                .iter()
                .map(|i| i.tv.clone())
                .collect::<Vec<Value>>(),
        );
    }
    if let Some(v) = map.get("curidx") {
        let n = e.nr(v) - 1;
        let w = e.window_mut_any(id).expect("found above");
        w.tagstackidx = n.clamp(0, w.tagstack.len() as i64) as usize;
    }
    if action == 't' {
        // delete all the tag stack entries above the current entry
        let w = e.window_mut_any(id).expect("found above");
        let idx = w.tagstackidx;
        w.tagstack.truncate(idx);
    }
    if let Some(items) = list {
        if action == 'r' {
            let w = e.window_mut_any(id).expect("found above");
            (w.tagstack, w.tagstackidx) = (Vec::new(), 0);
        }
        // Add one entry at a time to the tag stack
        for it in items {
            let Value::Dict(item) = it else { continue };
            let m = item.borrow().to_map();
            // parse 'from' for the cursor position before the tag jump
            let Some(from) = m.get("from") else { continue };
            let Some((fnum, lnum, col, coladd)) = list2fpos(e, from) else {
                continue;
            };
            let Some(tagname) = m.get("tagname").map(|v| e.tv_str(v)) else {
                continue;
            };
            let col = if col > 0 { col - 1 } else { col };
            let bufnr = m.get("bufnr").map_or(0, |v| e.nr(v));
            let matchnr = m.get("matchnr").map_or(0, |v| e.nr(v));
            let user_data = m.get("user_data").map(|v| e.tv_str(v));
            let w = e.window_mut_any(id).expect("found above");
            // if the tagstack is full: remove the oldest entry
            if w.tagstack.len() >= TAGSTACKSIZE {
                w.tagstack.remove(0);
            }
            w.tagstack.push(Taggy {
                tagname,
                fmark: TagMark {
                    fnum,
                    lnum,
                    col,
                    coladd,
                    view: None,
                },
                cur_match: (matchnr - 1).max(0),
                cur_fnum: bufnr.max(0) as usize,
                user_data,
            });
        }
        // set the current index after the last entry
        let w = e.window_mut_any(id).expect("found above");
        w.tagstackidx = w.tagstack.len();
    }
    int(0)
}

impl Editor {
    /// `expand_tags`: the tags whose names match `pat` (completion: `TAG_MANY` at most, no 'tagfunc'); with `tagnames` only the names,
    /// else the name, the first char of the kind (`f` without one) and the file.
    pub(super) fn expand_tags(
        &mut self,
        tagnames: bool,
        pat: &str,
    ) -> Vec<(String, String, String)> {
        let extra = if tagnames { TAG_NAMES } else { 0 };
        let ffname = self
            .buf
            .path
            .as_ref()
            .map(|p| p.to_string_lossy().into_owned());
        let found = match pat.strip_prefix('/') {
            Some(p) => self.find_tags(
                p,
                TAG_REGEXP | extra | TAG_VERBOSE | TAG_NO_TAGFUNC,
                TAG_MANY,
                ffname.as_deref(),
            ),
            None => self.find_tags(
                pat,
                TAG_REGEXP | extra | TAG_VERBOSE | TAG_NO_TAGFUNC | TAG_NOIC,
                TAG_MANY,
                ffname.as_deref(),
            ),
        };
        if !found.ok {
            return Vec::new();
        }
        found
            .matches
            .iter()
            .map(|m| {
                if tagnames {
                    return (m.line.clone(), String::new(), String::new());
                }
                // Reorganize the tags for display and matching as strings of: "<tagname>\0<kind>\0<filename>\0"
                let (t, _) = parse_match(m);
                let l = &m.line;
                let kind = t
                    .tagkind
                    .and_then(|(s, e)| l[s..e].chars().next())
                    .unwrap_or('f');
                (
                    l[..t.tagname_end].to_string(),
                    kind.to_string(),
                    l[t.fname..t.fname_end.max(t.fname)].to_string(),
                )
            })
            .collect()
    }
}

impl Editor {
    /// `add_llist_tags`: the matches of `:ltag` become the location list of the window, as `setloclist()` entries.
    fn add_llist_tags(&mut self, tag: &str) {
        let mut list = Vec::new();
        for m in self.tags.matches.clone() {
            let (t, _) = parse_match(&m);
            let l = m.line.as_str();
            // Save the tag name
            let tag_name: String = l[..t.tagname_end]
                .chars()
                .scan(0, |n, c| {
                    *n += c.len_utf8();
                    (*n <= 128).then_some(c)
                })
                .collect();
            // Save the tag file name
            let fname = self.expand_tag_fname(&l[t.fname..t.fname_end], &m.tag_fname, false);
            // Get the line number or the search pattern used to locate the tag.
            let cmd = &l[t.command..];
            let mut lnum = 0;
            let mut pat = String::new();
            if cmd.starts_with(|c: char| c.is_ascii_digit()) {
                // Line number is used to locate the tag
                lnum = cmd
                    .bytes()
                    .take_while(u8::is_ascii_digit)
                    .fold(0i64, |n, d| {
                        n.saturating_mul(10).saturating_add(i64::from(d - b'0'))
                    });
            } else {
                // Search pattern is used to locate the tag: the end of the command, without the '/' and '?' around it.
                let end = t.command_end.map_or_else(
                    || cmd.find(['\r', '\n']).unwrap_or(cmd.len()),
                    |e| e - t.command,
                );
                let mut c = &cmd[..end];
                if let Some(r) = c.strip_prefix(['/', '?']) {
                    c = r;
                }
                if let Some(r) = c.strip_suffix(['/', '?']) {
                    c = r;
                }
                // If "^" is present in the tag search pattern, then copy it first.
                if let Some(r) = c.strip_prefix('^') {
                    pat.push('^');
                    c = r;
                }
                // Precede the tag pattern with \V to make it very nomagic.
                pat.push_str("\\V");
                let mut cut = c.len().min(super::quickfix::CMDBUFFSIZE - 5);
                while !c.is_char_boundary(cut) {
                    cut -= 1;
                }
                pat.push_str(&c[..cut]);
                // Replace '$' at the end of the search pattern with '\$'
                if pat.ends_with('$') {
                    pat.pop();
                    pat.push_str("\\$");
                }
            }
            let mut d = DictMap::new();
            d.insert("text".into(), Value::Str(tag_name.into()));
            d.insert("filename".into(), Value::Str(fname.into()));
            d.insert("lnum".into(), int(lnum));
            if lnum == 0 {
                d.insert("pattern".into(), Value::Str(pat.into()));
            }
            list.push(Value::dict(d));
        }
        let w = self.win.id;
        self.set_errorlist_pub(Some(w), &list, ' ', &format!("ltag {tag}"));
    }
}
