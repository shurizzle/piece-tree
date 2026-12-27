//! `findfile()`, `finddir()` and `globpath()`: a port of Neovim's `file_search.c` (`vim_findfile_init`, `vim_findfile`,
//! `find_file_in_path_option`) and of `globpath` in `cmdexpand.c`.

use std::os::unix::fs::MetadataExt;

use super::{
    Value,
    docmd::expand_env_opt,
    evalvars::{full_name, path_tail, path_with_url},
    expand::{EW_ADDSLASH, EW_ALLLINKS, EW_DIR, EW_FILE, EW_KEEPALL, EW_NOTWILD, EW_SILENT},
    strfuncs::simplify_filename,
};
use crate::editor::{Editor, buffers::cwd};

/// `FF_MAX_STAR_STAR_EXPAND`: how deep a `**` without a number goes.
const MAX_STAR_STAR: u8 = 30;

#[derive(Clone, Copy, PartialEq)]
pub(in crate::editor) enum What {
    File,
    Dir,
    /// `FINDFILE_BOTH`: a file or a directory.
    Both,
}

impl What {
    /// What a name that exists must be to be found.
    fn takes(self, m: &std::fs::Metadata) -> bool {
        match self {
            What::Both => true,
            What::Dir => m.is_dir(),
            What::File => !m.is_dir(),
        }
    }
}

/// `FNAME_MESS`: an error when the file is not found.
pub(in crate::editor) const FNAME_MESS: u8 = 1;
/// `FNAME_UNESC`: `\ ` is a blank.
pub(in crate::editor) const FNAME_UNESC: u8 = 2;
/// `FNAME_REL`: `./name` and `../name` are first looked for next to the current file.
pub(in crate::editor) const FNAME_REL: u8 = 4;
/// `FNAME_EXP`: the name is looked for in 'path'.
pub(in crate::editor) const FNAME_EXP: u8 = 8;
/// `FNAME_HYP`: a hypertext link (`file:/`, `scheme://`).
pub(in crate::editor) const FNAME_HYP: u8 = 16;
/// `FNAME_INCL`: 'includeexpr' first.
pub(in crate::editor) const FNAME_INCL: u8 = 32;

/// `ff_stack_T`: a directory to search.
struct Dir {
    fix: String,
    /// The wildcards still to expand; the byte after a `**` counts the levels it may still go down.
    wc: Vec<u8>,
    files: Option<Vec<String>>,
    cur: usize,
    stage: u8,
    level: i32,
    star_star_empty: bool,
}

impl Dir {
    fn new(fix: &str, wc: &[u8], level: i32, star_star_empty: bool) -> Self {
        Self {
            fix: fix.to_string(),
            wc: wc.to_vec(),
            files: None,
            cur: 0,
            stage: 0,
            level,
            star_star_empty,
        }
    }
}

/// What tells a visited file: its device and inode, or for a URL its name.
#[derive(PartialEq)]
enum FileKey {
    Id(u64, u64),
    Url(String),
}

/// `ff_visited_T`: a file or directory already searched, with the wildcards it was searched with.
type Visited = Vec<(FileKey, Vec<u8>)>;

/// `ff_search_ctx_T`.
struct Ctx {
    stack: Vec<Dir>,
    file_to_search: String,
    start_dir: String,
    fix_path: String,
    wc_path: Vec<u8>,
    level: i32,
    stopdirs: Option<Vec<String>>,
    what: What,
    /// `ffsc_tagfile`: a tags file is looked for, without 'suffixesadd'.
    tagfile: bool,
}

/// The state `find_file_in_path_option` keeps between calls: the rest of the option, the search, the visited lists.
pub(in crate::editor) struct Find {
    file_to_find: String,
    dir: String,
    ctx: Option<Ctx>,
    visited: Visited,
    dir_visited: Visited,
}

/// `vim_isAbsName`: a URL is absolute too.
fn is_abs(s: &str) -> bool {
    s.starts_with(['/', '~']) || path_with_url(s)
}

fn is_dir(p: &str) -> bool {
    std::fs::metadata(p).is_ok_and(|m| m.is_dir())
}

/// `p` with a `/` added unless it is empty or ends in one (`after_pathsep`).
fn with_sep(p: &str) -> String {
    if p.is_empty() || p.ends_with('/') {
        p.to_string()
    } else {
        format!("{p}/")
    }
}

/// `copy_option_part`: the next part of `s` up to one of `seps` (a backslash before one takes it as is), then `s` goes past
/// it, one comma and the blanks after it.
pub(in crate::editor) fn copy_option_part(s: &mut &str, seps: &str) -> String {
    let b = s.as_bytes();
    let is_sep = |c: u8| seps.as_bytes().contains(&c);
    let (mut out, mut i) = (Vec::new(), 0);
    while i < b.len() && !is_sep(b[i]) {
        if b[i] == b'\\' && b.get(i + 1).is_some_and(|&c| is_sep(c)) {
            i += 1;
        }
        out.push(b[i]);
        i += 1;
    }
    if i < b.len() && b[i] != b',' {
        i += 1;
    }
    // `skip_to_option_part`.
    if b.get(i) == Some(&b',') {
        i += 1;
    }
    while b.get(i) == Some(&b' ') {
        i += 1;
    }
    *s = &s[i..];
    String::from_utf8_lossy(&out).into_owned()
}

/// `vim_findfile_stopdir`: the entry of 'path' up to its first `;` (a `\;` is a `;`), and what follows it, if there is one.
fn split_stopdir(buf: &str) -> (String, Option<String>) {
    let b = buf.as_bytes();
    let mut i = 0;
    while i < b.len() && b[i] != b';' && !(b[i] == b'\\' && b.get(i + 1) == Some(&b';')) {
        i += 1;
    }
    let mut head = b[..i].to_vec();
    while i < b.len() && b[i] != b';' {
        if b[i] == b'\\' && b.get(i + 1) == Some(&b';') {
            head.push(b';');
            i += 2;
        } else {
            head.push(b[i]);
            i += 1;
        }
    }
    let head = String::from_utf8_lossy(&head).into_owned();
    if i < b.len() {
        (head, Some(buf[i + 1..].to_string()))
    } else {
        (head, None)
    }
}

/// `ff_wc_equal`: the same wildcards but for the counters after a `**`; case is ignored with 'fileignorecase'.
fn wc_equal(a: &[u8], b: &[u8]) -> bool {
    let fic = super::expand::fic();
    let (a, b) = (String::from_utf8_lossy(a), String::from_utf8_lossy(b));
    let (mut ai, mut bi) = (a.chars(), b.chars());
    let (mut prev1, mut prev2) = ('\0', '\0');
    loop {
        let (c1, c2) = match (ai.next(), bi.next()) {
            (Some(c1), Some(c2)) => (c1, c2),
            (end1, end2) => return end1.is_none() && end2.is_none(),
        };
        let differ = if fic {
            !c1.to_lowercase().eq(c2.to_lowercase())
        } else {
            c1 != c2
        };
        if differ && (prev1 != '*' || prev2 != '*') {
            return false;
        }
        prev2 = prev1;
        prev1 = c1;
    }
}

/// `ff_check_visited`: false when the file is gone or was searched with the same wildcards, else it is added.
fn check_visited(list: &mut Visited, fname: &str, wc: &[u8]) -> bool {
    let id = if path_with_url(fname) {
        FileKey::Url(fname.to_string())
    } else {
        let Ok(m) = std::fs::metadata(fname) else {
            return false;
        };
        FileKey::Id(m.dev(), m.ino())
    };
    // `path_equal` of URLs: 'fileignorecase'.
    let same = |v: &FileKey| match (v, &id) {
        (FileKey::Url(a), FileKey::Url(b)) => super::expand::fname_eq(a, b),
        _ => *v == id,
    };
    if list.iter().any(|(v, w)| same(v) && wc_equal(w, wc)) {
        return false;
    }
    list.push((id, wc.to_vec()));
    true
}

/// `ff_path_in_stoplist`.
fn in_stoplist(path: &str, mut len: usize, stops: &[String]) -> bool {
    let b = path.as_bytes();
    while len > 1 && b[len - 1] == b'/' {
        len -= 1;
    }
    if len == 0 {
        return true;
    }
    stops.iter().any(|s| {
        // `path_cmp(p_fic, ...)`.
        s.len() >= len
            && path.is_char_boundary(len)
            && super::expand::fname_prefix(s, &path[..len])
                .is_some_and(|r| r.is_empty() || r.starts_with('/'))
    })
}

/// `path_shorten_fname` of `full` against the current directory.
fn shorten(full: String) -> String {
    let Some(dir) = cwd() else { return full };
    if dir == "/" {
        return full.strip_prefix('/').map_or(full.clone(), str::to_string);
    }
    match super::expand::fname_prefix(&full, &dir) {
        Some(rest) if rest.starts_with('/') => rest[1..].to_string(),
        _ => full,
    }
}

impl Editor {
    /// `vim_findfile_init`: the search of `filename` in the entry `path` of 'path', None after an error.
    fn findfile_init(
        &mut self,
        path: &str,
        filename: &str,
        stopdirs: Option<&str>,
        what: What,
        rel_fname: Option<&str>,
    ) -> Option<Ctx> {
        let mut path = path;
        let pb = path.as_bytes();
        let mut start_dir = None;
        if pb.first() == Some(&b'.')
            && matches!(pb.get(1), None | Some(b'/'))
            && let Some(rel) = rel_fname
        {
            let len = path_tail(rel);
            start_dir = Some(if is_abs(rel) {
                rel[..len].to_string()
            } else {
                full_name(&rel[..len], false)
            });
            path = &path[1..];
            if !path.is_empty() {
                path = &path[1..];
            }
        } else if path.is_empty() || !is_abs(path) {
            start_dir = Some(cwd()?);
        }
        let stopdirs = stopdirs.map(|s| {
            let mut walker = s.trim_start_matches(';');
            let mut v = Vec::new();
            loop {
                let (part, rest) = match walker.find(';') {
                    Some(i) => (&walker[..i], Some(&walker[i + 1..])),
                    None => (walker, None),
                };
                // `FullName_save(helper, len)`: the name of all that is left, `;` and what follows it included.
                v.push(if !part.is_empty() && !is_abs(part) {
                    full_name(walker, true)
                } else {
                    part.to_string()
                });
                match rest {
                    Some(r) => walker = r,
                    None => break,
                }
            }
            v
        });
        let (mut fix_path, mut wc_path);
        let has_wc = path.contains('*');
        match path.find('*') {
            Some(w) => {
                fix_path = path[..w].to_string();
                wc_path = Vec::new();
                let b = path.as_bytes();
                let mut i = w;
                while i < b.len() {
                    if b[i..].starts_with(b"**") {
                        wc_path.extend_from_slice(b"**");
                        i += 2;
                        let digits = b[i..].iter().take_while(|c| c.is_ascii_digit()).count();
                        let n: u64 = path[i..i + digits].parse().unwrap_or(u64::MAX);
                        if digits > 0 && n > 0 && n < 255 {
                            wc_path.push(n as u8);
                        } else if digits > 0 && n == 0 {
                            wc_path.truncate(wc_path.len() - 2);
                        } else {
                            wc_path.push(MAX_STAR_STAR);
                        }
                        i += digits;
                        if i < b.len() && b[i] != b'/' {
                            self.error("E343: Invalid path: '**[number]' must be at the end of the path or be followed by '/'.");
                            return None;
                        }
                    } else {
                        wc_path.push(b[i]);
                        i += 1;
                    }
                }
            }
            None => {
                fix_path = path.to_string();
                wc_path = Vec::new();
            }
        }
        let start_dir = match start_dir {
            Some(d) => d,
            None => std::mem::take(&mut fix_path),
        };
        let mut expand = with_sep(&start_dir);
        if is_dir(&format!("{expand}{fix_path}")) {
            if !fix_path.is_empty() {
                expand.push_str(&with_sep(&fix_path));
            }
        } else {
            let tail = path_tail(&fix_path);
            let mut len = fix_path.len();
            if tail > 0 {
                // No `..` going up: that is what the stop directories are for.
                len = tail - 1;
                if fix_path.starts_with("..")
                    && (len == 2 || fix_path.as_bytes().get(2) == Some(&b'/'))
                {
                    return None;
                }
                expand.push_str(&fix_path[..len]);
                if !fix_path.ends_with('/') {
                    expand.push('/');
                }
            }
            if has_wc {
                let mut w = fix_path.as_bytes()[len..].to_vec();
                w.extend_from_slice(&wc_path);
                wc_path = w;
            }
        }
        let stack = vec![Dir::new(&expand, &wc_path, 100, false)];
        Some(Ctx {
            stack,
            file_to_search: filename.to_string(),
            start_dir,
            fix_path,
            wc_path,
            level: 100,
            stopdirs,
            what,
            tagfile: false,
        })
    }

    /// `vim_findfile`: the next file of the search, depth first, then in the directories above the start one.
    fn findfile_next(
        &mut self,
        ctx: &mut Ctx,
        visited: &mut Visited,
        dir_visited: &mut Visited,
    ) -> Option<String> {
        let mut path_end = ctx.start_dir.len() as isize;
        loop {
            while let Some(mut sp) = ctx.stack.pop() {
                if sp.files.is_none() && !check_visited(dir_visited, &sp.fix, &sp.wc) {
                    continue;
                }
                if sp.level <= 0 {
                    continue;
                }
                let rest: Vec<u8>;
                if sp.files.is_none() {
                    let mut fp = String::new();
                    if !is_abs(&sp.fix) {
                        fp = with_sep(&ctx.start_dir);
                    }
                    fp.push_str(&with_sep(&sp.fix));
                    let mut second = None;
                    let mut r: &[u8] = &[];
                    let mut wc = sp.wc.clone();
                    if !wc.is_empty() {
                        let mut at = 0;
                        if wc.starts_with(b"**") {
                            if wc[2] > 0 {
                                wc[2] -= 1;
                                fp.push('*');
                            }
                            if wc[2] == 0 {
                                wc.drain(..3);
                            } else {
                                at = 3;
                            }
                            if !sp.star_star_empty {
                                sp.star_star_empty = true;
                                second = Some(sp.fix.clone());
                            }
                        }
                        sp.wc = wc.clone();
                        let seg = wc[at..].iter().take_while(|&&c| c != b'/').count();
                        fp.push_str(&String::from_utf8_lossy(&wc[at..at + seg]));
                        at += seg;
                        if wc.get(at) == Some(&b'/') {
                            at += 1;
                        }
                        r = &wc[at..];
                    }
                    rest = r.to_vec();
                    let pats: Vec<&str> = std::iter::once(fp.as_str())
                        .chain(second.as_deref())
                        .collect();
                    // A URL is not expanded; `EW_NOTWILD` because an expanded name may hold wildcard chars to take literally.
                    sp.files = Some(if path_with_url(&fp) {
                        vec![fp.clone()]
                    } else {
                        self.expand_wildcards(&pats, EW_DIR | EW_ADDSLASH | EW_SILENT | EW_NOTWILD)
                            .unwrap_or_default()
                    });
                    sp.cur = 0;
                    sp.stage = 0;
                } else {
                    rest = Vec::new();
                }
                let files = sp.files.clone().unwrap_or_default();
                if sp.stage == 0 {
                    if rest.is_empty() {
                        for (i, f) in files.iter().enumerate().skip(sp.cur) {
                            if !path_with_url(f) && !is_dir(f) {
                                continue;
                            }
                            let base = format!("{}{}", with_sep(f), ctx.file_to_search);
                            let mut fp = base.clone();
                            let sua = if ctx.tagfile {
                                String::new()
                            } else {
                                self.buf.opts.suffixesadd.clone()
                            };
                            let mut suf = sua.as_str();
                            loop {
                                let url = path_with_url(&fp);
                                let found =
                                    url || std::fs::metadata(&fp).is_ok_and(|m| ctx.what.takes(&m));
                                if found && check_visited(visited, &fp, b"") {
                                    sp.cur = i + 1;
                                    ctx.stack.push(sp);
                                    if url {
                                        return Some(shorten(fp));
                                    }
                                    let mut v = fp.into_bytes();
                                    simplify_filename(&mut v);
                                    return Some(shorten(String::from_utf8_lossy(&v).into_owned()));
                                }
                                if suf.is_empty() {
                                    break;
                                }
                                fp = format!("{base}{}", copy_option_part(&mut suf, ","));
                            }
                        }
                    } else {
                        for f in &files[sp.cur..] {
                            if is_dir(f) {
                                ctx.stack.push(Dir::new(f, &rest, sp.level - 1, false));
                            }
                        }
                    }
                    sp.cur = 0;
                    sp.stage = 1;
                }
                // A `**` goes down to the leaves.
                if sp.wc.starts_with(b"**") {
                    for f in &files[sp.cur..] {
                        if !super::expand::fname_eq(f, &sp.fix) && is_dir(f) {
                            ctx.stack.push(Dir::new(f, &sp.wc, sp.level - 1, true));
                        }
                    }
                }
            }
            // Nothing below: the directory above, unless it is a stop directory.
            let Some(stops) = &ctx.stopdirs else {
                return None;
            };
            let plen = path_end + isize::from((path_end as usize) < ctx.start_dir.len());
            if in_stoplist(&ctx.start_dir, plen as usize, stops) {
                return None;
            }
            let b = ctx.start_dir.as_bytes();
            while path_end > 0 && b.get(path_end as usize) == Some(&b'/') {
                path_end -= 1;
            }
            while path_end > 0 && b[path_end as usize - 1] != b'/' {
                path_end -= 1;
            }
            ctx.start_dir.truncate(path_end as usize);
            path_end -= 1;
            if ctx.start_dir.is_empty() {
                return None;
            }
            let fix = format!("{}{}", with_sep(&ctx.start_dir), ctx.fix_path);
            ctx.stack
                .push(Dir::new(&fix, &ctx.wc_path, ctx.level, false));
        }
    }

    /// `find_file_in_path_option` with no options: the first (`first`) or next match of the name in `path_option`.
    fn find_in_path(
        &mut self,
        st: &mut Find,
        first: bool,
        what: What,
        suffixes: &str,
        rel_fname: Option<&str>,
    ) -> Option<String> {
        self.find_in_path_opt(st, first, what, suffixes, rel_fname, 0)
    }

    /// `find_file_in_path_option` with `FNAME_REL` in `options`.
    fn find_in_path_opt(
        &mut self,
        st: &mut Find,
        first: bool,
        what: What,
        suffixes: &str,
        rel_fname: Option<&str>,
        options: u8,
    ) -> Option<String> {
        let f = st.file_to_find.clone();
        let fb = f.as_bytes();
        let rel_to_curdir = fb.first() == Some(&b'.')
            && (matches!(fb.get(1), None | Some(b'/'))
                || (fb.get(1) == Some(&b'.') && matches!(fb.get(2), None | Some(b'/'))));
        if is_abs(&f) || rel_to_curdir {
            // A name that does not use the option: found on the first call only.
            if !first {
                return None;
            }
            if path_with_url(&f) {
                return Some(f);
            }
            // With `FNAME_REL` a name of the current directory is first looked for in the directory of the file.
            let rel = rel_fname
                .filter(|_| rel_to_curdir && options & FNAME_REL != 0)
                .map(|r| format!("{}{f}", &r[..path_tail(r)]));
            for base in rel.into_iter().chain([f.clone()]) {
                let mut name = base.clone();
                let mut suf = suffixes;
                loop {
                    if std::fs::metadata(&name).is_ok_and(|m| what.takes(&m)) {
                        return Some(name);
                    }
                    if suf.is_empty() {
                        break;
                    }
                    name = format!("{base}{}", copy_option_part(&mut suf, ","));
                }
            }
            return None;
        }
        loop {
            if let Some(mut ctx) = st.ctx.take() {
                let (mut v, mut dv) = (
                    std::mem::take(&mut st.visited),
                    std::mem::take(&mut st.dir_visited),
                );
                let r = self.findfile_next(&mut ctx, &mut v, &mut dv);
                (st.visited, st.dir_visited) = (v, dv);
                if r.is_some() {
                    st.ctx = Some(ctx);
                    return r;
                }
            } else {
                if st.dir.is_empty() {
                    return None;
                }
                let mut rest = st.dir.as_str();
                let buf = copy_option_part(&mut rest, " ,");
                st.dir = rest.to_string();
                let (entry, stop) = split_stopdir(&buf);
                st.ctx = self.findfile_init(&entry, &f, stop.as_deref(), what, rel_fname);
                if st.ctx.is_none() {
                    // A context that fails to start again is freed with its visited lists.
                    st.visited.clear();
                    st.dir_visited.clear();
                    if st.dir.is_empty() {
                        return None;
                    }
                }
            }
        }
    }
}

/// `findfilendir`.
fn findfilendir(e: &mut Editor, a: &[Value], what: What) -> Value {
    let mut path = e.effective_path();
    let (mut count, mut error) = (1i64, false);
    let fname = e.tv_str(&a[0]);
    if let Some(p) = a.get(1) {
        match e.str_chk(p) {
            None => error = true,
            Some(p) => {
                if !p.is_empty() {
                    path = p;
                }
                if let Some(c) = a.get(2) {
                    match e.nr_chk(c) {
                        Some(n) => count = i64::from(n as i32),
                        None => {
                            (count, error) = (0, true);
                        }
                    }
                }
            }
        }
    }
    let list = count < 0;
    let mut out = Vec::new();
    let mut result = None;
    if !fname.is_empty() && !error {
        // A name is not looked for relative to a URL.
        let rel = e
            .buf
            .path
            .as_ref()
            .map(|p| {
                std::path::absolute(p)
                    .unwrap_or_else(|_| p.clone())
                    .display()
                    .to_string()
            })
            .filter(|r| !path_with_url(r));
        let suffixes = if what == What::Dir {
            String::new()
        } else {
            e.buf.opts.suffixesadd.clone()
        };
        let mut st = Find {
            file_to_find: expand_env_opt(&fname, true, false, true),
            dir: path,
            ctx: None,
            visited: Vec::new(),
            dir_visited: Vec::new(),
        };
        let mut first = true;
        loop {
            result = e.find_in_path(&mut st, first, what, &suffixes, rel.as_deref());
            first = false;
            if let Some(r) = &result
                && list
            {
                out.push(Value::Str(r.as_str().into()));
            }
            if !(list || {
                count -= 1;
                count > 0
            }) || result.is_none()
            {
                break;
            }
        }
    }
    if list {
        Value::list(out)
    } else {
        Value::Str(result.unwrap_or_default().into())
    }
}

impl Editor {
    /// `find_file_in_path`: the first (`first`, `name` set) or the next match (`name` None, `st` of the first call) of a file in
    /// 'path' (relative to the current file for a `./` entry), with 'suffixesadd'; `FNAME_MESS` gives `E345` or `E347` when there is
    /// none.
    pub(in crate::editor) fn find_file_in_path(
        &mut self,
        st: &mut Find,
        name: Option<&str>,
        options: u8,
    ) -> Option<String> {
        let first = name.is_some();
        if let Some(name) = name {
            if name.is_empty() {
                return None;
            }
            let mut f = expand_env_opt(name, true, false, true);
            if options & FNAME_UNESC != 0 {
                f = f.replace("\\ ", " ");
            }
            *st = Find {
                file_to_find: f,
                dir: self.effective_path(),
                ctx: None,
                visited: Vec::new(),
                dir_visited: Vec::new(),
            };
        }
        let rel = self
            .buf
            .path
            .as_ref()
            .map(|p| {
                std::path::absolute(p)
                    .unwrap_or_else(|_| p.clone())
                    .display()
                    .to_string()
            })
            .filter(|r| !path_with_url(r));
        let suffixes = self.buf.opts.suffixesadd.clone();
        let found =
            self.find_in_path_opt(st, first, What::Both, &suffixes, rel.as_deref(), options);
        if found.is_none() && options & FNAME_MESS != 0 {
            let f = &st.file_to_find;
            self.error(if first {
                format!("E345: Can't find file \"{f}\" in path")
            } else {
                format!("E347: No more file \"{f}\" found in path")
            });
        }
        found
    }
}

/// `tagname_T`: where `get_tagfname` is in 'tags': the rest of the option, the search of the entry, and the visited lists, which the
/// entries share (`vim_findfile_init` is not asked to free them).
pub(in crate::editor) struct TagNames {
    np: String,
    ctx: Option<Ctx>,
    /// `ff_get_visited_list`: the visited files and directories of each file name looked for, the current one first.
    lists: Vec<(String, Visited, Visited)>,
}

impl TagNames {
    /// The state before the first call: the value of 'tags' (`tn_tags`).
    pub(in crate::editor) fn new(tags: &str) -> Self {
        TagNames {
            np: tags.to_string(),
            ctx: None,
            lists: Vec::new(),
        }
    }
}

impl Editor {
    /// `get_tagfname` for a buffer that is not help: the next tags file of 'tags', each entry looked for as `findfile()` does
    /// (`;` goes up, `**` down, `./` is the directory of the current file); none when all are done.
    pub(in crate::editor) fn next_tagfname(&mut self, tn: &mut TagNames) -> Option<String> {
        loop {
            if let Some(mut ctx) = tn.ctx.take() {
                let (_, v, dv) = &mut tn.lists[0];
                let r = self.findfile_next(&mut ctx, v, dv);
                if r.is_some() {
                    tn.ctx = Some(ctx);
                    return r;
                }
            } else {
                // Stop when used all parts of 'tags'.
                if tn.np.is_empty() {
                    return None;
                }
                let mut rest = tn.np.as_str();
                let buf = copy_option_part(&mut rest, " ,");
                tn.np = rest.to_string();
                let (entry, stop) = split_stopdir(&buf);
                let tail = path_tail(&entry);
                let rel = self.buf.path.as_ref().map(|p| {
                    std::path::absolute(p)
                        .unwrap_or_else(|_| p.clone())
                        .display()
                        .to_string()
                });
                let name = &entry[tail..];
                match tn.lists.iter().position(|l| l.0 == name) {
                    Some(i) => {
                        let l = tn.lists.remove(i);
                        tn.lists.insert(0, l);
                    }
                    None => tn
                        .lists
                        .insert(0, (name.to_string(), Vec::new(), Vec::new())),
                }
                match self.findfile_init(
                    &entry[..tail],
                    name,
                    stop.as_deref(),
                    What::File,
                    rel.as_deref(),
                ) {
                    Some(mut c) => {
                        c.tagfile = true;
                        tn.ctx = Some(c);
                    }
                    // `vim_findfile_init` frees the context, and its visited lists, when it fails.
                    None => tn.lists.clear(),
                }
            }
        }
    }
}

impl Find {
    /// The state before the first call of [`Editor::find_file_in_path`].
    pub(in crate::editor) fn empty() -> Self {
        Find {
            file_to_find: String::new(),
            dir: String::new(),
            ctx: None,
            visited: Vec::new(),
            dir_visited: Vec::new(),
        }
    }
}

/// `find_directory_in_path` with `FNAME_MESS`: the directory `name` names, looked for in 'cdpath' (relative to the current file for a
/// `./` entry); `E344` when there is none. (An empty name is none, without a message.)
pub(in crate::editor) fn find_directory_in_path(e: &mut Editor, name: &str) -> Option<String> {
    if name.is_empty() {
        return None;
    }
    let rel = e
        .buf
        .path
        .as_ref()
        .map(|p| {
            std::path::absolute(p)
                .unwrap_or_else(|_| p.clone())
                .display()
                .to_string()
        })
        .filter(|r| !path_with_url(r));
    let mut st = Find {
        file_to_find: expand_env_opt(name, true, false, true),
        dir: e.global_opts.cdpath.clone(),
        ctx: None,
        visited: Vec::new(),
        dir_visited: Vec::new(),
    };
    let found = e.find_in_path(&mut st, true, What::Dir, "", rel.as_deref());
    if found.is_none() {
        e.error(format!(
            "E344: Can't find directory \"{}\" in cdpath",
            st.file_to_find
        ));
    }
    found
}

/// `findfile({name} [, {path} [, {count}]])`.
pub(super) fn f_findfile(e: &mut Editor, a: &[Value]) -> Value {
    findfilendir(e, a, What::File)
}

/// `finddir({name} [, {path} [, {count}]])`.
pub(super) fn f_finddir(e: &mut Editor, a: &[Value]) -> Value {
    findfilendir(e, a, What::Dir)
}

/// `globpath({path}, {expr} [, {nosuf} [, {list} [, {alllinks}]]])`: `glob()` of `{expr}` in each directory of `{path}`.
pub(super) fn f_globpath(e: &mut Editor, a: &[Value]) -> Value {
    let mut error = false;
    let mut flag = |e: &mut Editor, i: usize| match a.get(i).map(|v| e.nr_chk(v)) {
        Some(Some(n)) => n != 0,
        Some(None) => {
            error = true;
            false
        }
        None => false,
    };
    let (keep_all, list, alllinks) = (flag(e, 2), flag(e, 3), flag(e, 4));
    let file = e.str_chk(&a[1]);
    let empty = || {
        if list {
            Value::list(Vec::new())
        } else {
            Value::Str("".into())
        }
    };
    let Some(file) = file.filter(|_| !error) else {
        return empty();
    };
    let path = e.tv_str(&a[0]);
    let mut rest = path.as_str();
    let mut found = Vec::new();
    while !rest.is_empty() {
        let dir = copy_option_part(&mut rest, ",");
        // `ExpandFromContext` of `EXPAND_FILES` (no `WILD_ICASE`, unlike `glob()`).
        let flags = EW_FILE
            | EW_DIR
            | EW_SILENT
            | if keep_all { EW_KEEPALL } else { 0 }
            | if alllinks { EW_ALLLINKS } else { 0 };
        found.extend(
            e.expand_wildcards_eval(&format!("{}{file}", with_sep(&dir)), flags)
                .unwrap_or_default(),
        );
    }
    if list {
        Value::list(found.into_iter().map(|f| Value::Str(f.into())).collect())
    } else {
        Value::Str(found.join("\n").into())
    }
}

/// `expand_path_option`: the entries of 'path' or 'cdpath' as full names: `.` and `./dir` relative to the directory of the current
/// file, an empty one the current directory, the others relative to it; backticks and URLs go.
// shortcut: as in Neovim, `;` and `**N` are kept as they are written (its TODO), until Neovim expands them
fn expand_path_option(e: &Editor, curdir: &str, path_option: &str) -> Vec<String> {
    let mut out = Vec::new();
    let mut rest = path_option;
    while !rest.is_empty() {
        let buf = copy_option_part(&mut rest, " ,");
        // do not expand backticks, could have been set via a modeline
        if buf.contains('`') {
            continue;
        }
        let b = buf.as_bytes();
        let full = if b.first() == Some(&b'.') && matches!(b.get(1), None | Some(b'/')) {
            // Relative to current buffer: "/path/file" + "." -> "/path/", "/path/file" + "./subdir" -> "/path/subdir".
            let Some(ffname) = e
                .buf
                .path
                .as_ref()
                .map(|p| full_name(&p.display().to_string(), false))
            else {
                continue;
            };
            let head = &ffname[..path_tail(&ffname)];
            let mut v = format!("{head}{}", &buf[if b.len() == 1 { 1 } else { 2 }..]).into_bytes();
            simplify_filename(&mut v);
            String::from_utf8_lossy(&v).into_owned()
        } else if buf.is_empty() {
            curdir.to_string()
        } else if path_with_url(&buf) {
            continue;
        } else if !buf.starts_with('/') {
            let mut v = format!("{curdir}/{buf}").into_bytes();
            simplify_filename(&mut v);
            String::from_utf8_lossy(&v).into_owned()
        } else {
            buf
        };
        out.push(full);
    }
    out
}

/// `path_shorten_fname`: what is left of `full` after the directory `dir` and a separator; none when it is not under it.
fn path_shorten_fname<'a>(full: &'a str, dir: &str) -> Option<&'a str> {
    if dir == "/" {
        return Some(&full[1.min(full.len())..]);
    }
    super::expand::fname_prefix(full, dir).and_then(|r| r.strip_prefix('/'))
}

/// `is_unique`: no other name of `names` ends in `maybe` at a path separator.
fn is_unique(maybe: &str, names: &[String], i: usize) -> bool {
    !names.iter().enumerate().any(|(j, other)| {
        j != i && other.len() >= maybe.len() && {
            let at = other.len() - maybe.len();
            other.is_char_boundary(at)
                && super::expand::fname_eq(&other[at..], maybe)
                && (at == 0 || other.as_bytes()[at - 1] == b'/')
        }
    })
}

/// `gettail_dir`: where the directory part of a name ends (its last separator).
fn gettail_dir(f: &str) -> usize {
    let (mut dir_end, mut next_dir_end, mut look_for_sep) = (0, 0, true);
    for (i, c) in f.bytes().enumerate() {
        if c == b'/' {
            if look_for_sep {
                next_dir_end = i;
                look_for_sep = false;
            }
        } else {
            if !look_for_sep {
                dir_end = next_dir_end;
            }
            look_for_sep = true;
        }
    }
    dir_end
}

impl Editor {
    /// `expand_in_path`: `globpath()` of `pattern` in the entries of 'path' (of 'cdpath' with `cdpath`, directories only), made full.
    pub(in crate::editor) fn expand_in_path(
        &mut self,
        pattern: &str,
        flags: u32,
        cdpath: bool,
    ) -> Vec<String> {
        let Some(curdir) = cwd() else {
            return Vec::new();
        };
        let path_option = if cdpath {
            self.global_opts.cdpath.clone()
        } else {
            self.effective_path()
        };
        let dirs = expand_path_option(self, &curdir, &path_option);
        let mut found = Vec::new();
        for dir in dirs {
            // `globpath`: `ExpandFromContext` of `EXPAND_FILES` (`EXPAND_DIRECTORIES` for 'cdpath').
            let what = if cdpath { EW_DIR } else { EW_FILE | EW_DIR };
            let f = what | EW_SILENT | (flags & (super::expand::EW_ICASE | EW_ADDSLASH));
            found.extend(
                self.expand_wildcards_eval(&format!("{}{pattern}", with_sep(&dir)), f)
                    .unwrap_or_default(),
            );
        }
        found
    }

    /// `uniquefy_paths`: the full names `expand_in_path` gave, sorted without duplicates, each cut to the shortest end that still
    /// matches `pattern` and no other name ends with (or relative to the current directory).
    pub(in crate::editor) fn uniquefy_paths(
        &self,
        names: &mut Vec<String>,
        pattern: &str,
        cdpath: bool,
    ) {
        // `ga_remove_duplicate_strings`.
        names.sort();
        names.dedup_by(|b, a| super::expand::fname_eq(a, b));
        let Ok(pat) = crate::editor::bufarg::file_pat_to_reg_pat(&format!("*{pattern}")) else {
            return;
        };
        // always ignore case
        let Some(re) = crate::editor::bufarg::vim_regex_ic(&pat, true) else {
            return;
        };
        let Some(curdir) = cwd() else { return };
        let path_option = if cdpath {
            self.global_opts.cdpath.clone()
        } else {
            self.effective_path()
        };
        let path_ga = expand_path_option(self, &curdir, &path_option);
        let mut sort_again = false;
        let mut in_curdir: Vec<Option<String>> = vec![None; names.len()];
        for i in 0..names.len() {
            let path = names[i].clone();
            let dir_end = gettail_dir(&path);
            if super::expand::fname_eq(&path[..dir_end], &curdir) {
                in_curdir[i] = Some(path.clone());
            }
            // `get_path_cutoff`: the name after the longest entry of the path it starts with.
            let mut cutoff = None;
            let mut maxlen = 0;
            for part in &path_ga {
                let j = path
                    .bytes()
                    .zip(part.bytes())
                    .take_while(|(a, b)| a == b)
                    .count();
                if j > maxlen {
                    maxlen = j;
                    cutoff = Some(j);
                }
            }
            let cutoff = cutoff.map(|mut c| {
                while path.as_bytes().get(c) == Some(&b'/') {
                    c += 1;
                }
                while !path.is_char_boundary(c) {
                    c += 1;
                }
                c
            });
            let mut new = path.clone();
            // Don't assume all files can be reached without path when search pattern starts with **/, so only remove path_cutoff
            // when possible.
            if pattern.starts_with("**/")
                && let Some(c) = cutoff
                && re.is_match(&path[c..])
                && is_unique(&path[c..], names, i)
            {
                sort_again = true;
                new = path[c..].to_string();
            } else {
                // Here all files can be reached without path, so get shortest unique path. We start at the end of the path.
                // (`find_previous_pathsep`: a separator at the end is skipped, one at the start is none.)
                let mut end = path.len().saturating_sub(1);
                while let Some(s) = path[..end].rfind('/').filter(|&s| s > 0) {
                    end = s;
                    if re.is_match(&path[s + 1..])
                        && is_unique(&path[s + 1..], names, i)
                        && cutoff.is_some_and(|c| s + 1 >= c)
                    {
                        sort_again = true;
                        new = path[s + 1..].to_string();
                        break;
                    }
                }
            }
            // Last resort: shorten relative to curdir if possible.
            if new.starts_with('/')
                && let Some(short) = path_shorten_fname(&new, &curdir)
                && new.len() - short.len() > 1
            {
                new = format!("./{short}");
            }
            names[i] = new;
        }
        // Shorten filenames in /in/current/directory/{filename}: `./{filename}` when it is not unique.
        for i in 0..names.len() {
            let Some(path) = in_curdir[i].take() else {
                continue;
            };
            let short = path_shorten_fname(&path, &curdir)
                .unwrap_or(&path)
                .to_string();
            if is_unique(&short, names, i) {
                names[i] = short;
                continue;
            }
            names[i] = format!("./{short}");
            sort_again = true;
        }
        if sort_again {
            names.sort();
            names.dedup_by(|b, a| super::expand::fname_eq(a, b));
        }
    }
}
