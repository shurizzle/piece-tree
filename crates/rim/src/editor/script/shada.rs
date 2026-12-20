//! The parts of `shada.c` the contexts of `ctxpush()` use: the encoders of the registers, the jump list, the buffer list and the
//! global variables (`shada_encode_*`), and the reader of what they wrote (`shada_read_string`, `shada_read_next_item`).

use std::collections::HashSet;

use super::{
    Value,
    filesearch::copy_option_part,
    mpjson::{decode_string, mp_array, mp_bin, mp_integer, mp_map, mp_str, mp_uint, msgpack_of, unpack_typval},
};
use crate::editor::{
    Editor, LIST_MAX,
    buffers::{Mark, WinInfo, shorten_fname},
    registers::{Reg, RegKind},
    undo,
};

// `ShadaEntryType`.
const SEARCH_PATTERN: u64 = 2;
const SUB_STRING: u64 = 3;
const HISTORY_ENTRY: u64 = 4;
const REGISTER: u64 = 5;
const VARIABLE: u64 = 6;
const GLOBAL_MARK: u64 = 7;
const JUMP: u64 = 8;
const BUFFER_LIST: u64 = 9;
const LOCAL_MARK: u64 = 10;
const CHANGE: u64 = 11;
const LAST_ENTRY: u64 = CHANGE;

/// `VAR_TYPE_BLOB`: the third item of a variable entry whose String is a Blob.
const VAR_TYPE_BLOB: i64 = 10;
/// `HIST_SEARCH`.
const HIST_SEARCH: u8 = 1;
/// `MPACK_MAX_OBJECT_DEPTH`: the parser of `unpack_skip` has room for this many nested items.
const MAX_DEPTH: usize = 32;

/// The status of `mpack_parse` (`MPACK_OK` is `Ok`).
#[derive(Clone, Copy, PartialEq)]
enum Mpack {
    Eof,
    Error,
    NoMem,
}

/// `mpack_token_t`: a type and, for the ones that have one, its length or value.
#[derive(Clone, Copy)]
enum Tok {
    Nil,
    Bool,
    Uint(u64),
    Sint(i64),
    Float,
    Str(usize),
    Bin(usize),
    Array(usize),
    Map(usize),
    Ext(usize),
}

/// The bytes being read and where the reading is.
struct Cur<'a> {
    d: &'a [u8],
    p: usize,
}

impl<'a> Cur<'a> {
    fn rem(&self) -> usize {
        self.d.len() - self.p
    }

    fn be(&mut self, n: usize) -> Result<u64, Mpack> {
        if self.rem() < n {
            return Err(Mpack::Eof);
        }
        let v = self.d[self.p..self.p + n].iter().fold(0u64, |a, &b| (a << 8) | u64::from(b));
        self.p += n;
        Ok(v)
    }

    /// `mpack_rtoken`: the next token; the bytes of a String, a Binary or an Ext stay to be read.
    fn rtoken(&mut self) -> Result<Tok, Mpack> {
        let start = self.p;
        let r = self.rtoken_inner();
        if r.is_err() {
            self.p = start;
        }
        r
    }

    fn rtoken_inner(&mut self) -> Result<Tok, Mpack> {
        let t = self.be(1)? as u8;
        let sext = |v: u64, bits: u32| ((v << (64 - bits)) as i64) >> (64 - bits);
        Ok(match t {
            0x00..=0x7f => Tok::Uint(u64::from(t)),
            0x80..=0x8f => Tok::Map(usize::from(t & 0xf)),
            0x90..=0x9f => Tok::Array(usize::from(t & 0xf)),
            0xa0..=0xbf => Tok::Str(usize::from(t & 0x1f)),
            0xc0 => Tok::Nil,
            0xc1 => return Err(Mpack::Error),
            0xc2 | 0xc3 => Tok::Bool,
            0xc4 => Tok::Bin(self.be(1)? as usize),
            0xc5 => Tok::Bin(self.be(2)? as usize),
            0xc6 => Tok::Bin(self.be(4)? as usize),
            0xc7 => {
                let n = self.be(1)? as usize;
                self.be(1)?;
                Tok::Ext(n)
            }
            0xc8 => {
                let n = self.be(2)? as usize;
                self.be(1)?;
                Tok::Ext(n)
            }
            0xc9 => {
                let n = self.be(4)? as usize;
                self.be(1)?;
                Tok::Ext(n)
            }
            0xca => {
                self.be(4)?;
                Tok::Float
            }
            0xcb => {
                self.be(8)?;
                Tok::Float
            }
            0xcc => Tok::Uint(self.be(1)?),
            0xcd => Tok::Uint(self.be(2)?),
            0xce => Tok::Uint(self.be(4)?),
            0xcf => Tok::Uint(self.be(8)?),
            0xd0 => Tok::Sint(sext(self.be(1)?, 8)),
            0xd1 => Tok::Sint(sext(self.be(2)?, 16)),
            0xd2 => Tok::Sint(sext(self.be(4)?, 32)),
            0xd3 => Tok::Sint(self.be(8)? as i64),
            0xd4..=0xd8 => {
                self.be(1)?;
                Tok::Ext(1 << (t - 0xd4))
            }
            0xd9 => Tok::Str(self.be(1)? as usize),
            0xda => Tok::Str(self.be(2)? as usize),
            0xdb => Tok::Str(self.be(4)? as usize),
            0xdc => Tok::Array(self.be(2)? as usize),
            0xdd => Tok::Array(self.be(4)? as usize),
            0xde => Tok::Map(self.be(2)? as usize),
            0xdf => Tok::Map(self.be(4)? as usize),
            0xe0..=0xff => Tok::Sint(i64::from(t as i8)),
        })
    }

    /// `unpack_skip`: past one whole item.
    fn skip(&mut self, depth: usize) -> Result<(), Mpack> {
        if depth > MAX_DEPTH {
            return Err(Mpack::NoMem);
        }
        match self.rtoken()? {
            Tok::Str(n) | Tok::Bin(n) | Tok::Ext(n) => {
                if self.rem() < n {
                    return Err(Mpack::Eof);
                }
                self.p += n;
            }
            Tok::Array(n) => {
                for _ in 0..n {
                    self.skip(depth + 1)?;
                }
            }
            Tok::Map(n) => {
                for _ in 0..2 * n {
                    self.skip(depth + 1)?;
                }
            }
            Tok::Nil | Tok::Bool | Tok::Uint(_) | Tok::Sint(_) | Tok::Float => {}
        }
        Ok(())
    }

    /// `unpack_string`: the bytes of a String or a Binary; nothing is read when there is none.
    fn string(&mut self) -> Option<&'a [u8]> {
        let start = self.p;
        match self.rtoken() {
            Ok(Tok::Str(n) | Tok::Bin(n)) if self.rem() >= n => {
                let s = &self.d[self.p..self.p + n];
                self.p += n;
                Some(s)
            }
            _ => {
                self.p = start;
                None
            }
        }
    }

    /// `unpack_array`: the length of an Array (its token is read whatever it is).
    fn array(&mut self) -> Option<usize> {
        match self.rtoken() {
            Ok(Tok::Array(n)) => Some(n),
            _ => None,
        }
    }

    /// `unpack_integer`: `unpack_uint_or_sint` of the next token.
    fn integer(&mut self) -> Option<i64> {
        match self.rtoken() {
            Ok(Tok::Uint(n)) => Some(n as i64),
            Ok(Tok::Sint(n)) => Some(n),
            _ => None,
        }
    }
}

#[derive(Clone, Copy, PartialEq)]
enum Field {
    Bool,
    Int,
    Str,
    StrArray,
}

enum FieldVal<'a> {
    Bool(bool),
    Int(i64),
    Str(&'a [u8]),
    StrArray(Vec<&'a [u8]>),
}

/// The keys of the entries that are maps (`Dict(_shada_*)` of `keysets_defs.h`).
const SEARCH_KEYS: &[(&str, Field)] = &[
    ("sm", Field::Bool),
    ("sc", Field::Bool),
    ("sl", Field::Bool),
    ("se", Field::Bool),
    ("su", Field::Bool),
    ("ss", Field::Bool),
    ("sh", Field::Bool),
    ("sb", Field::Bool),
    ("so", Field::Int),
    ("sp", Field::Str),
];
const MARK_KEYS: &[(&str, Field)] = &[("n", Field::Int), ("l", Field::Int), ("c", Field::Int), ("f", Field::Str)];
const REGISTER_KEYS: &[(&str, Field)] = &[("rc", Field::StrArray), ("ru", Field::Bool), ("rt", Field::Int), ("n", Field::Int), ("rw", Field::Int)];
const BUFLIST_KEYS: &[(&str, Field)] = &[("l", Field::Int), ("c", Field::Int), ("f", Field::Str)];

/// What `unpack_keydict` found: the values of the known keys.
struct KeyDict<'a>(Vec<(&'static str, FieldVal<'a>)>);

impl<'a> KeyDict<'a> {
    fn get(&self, k: &str) -> Option<&FieldVal<'a>> {
        self.0.iter().find(|(n, _)| *n == k).map(|(_, v)| v)
    }

    fn int(&self, k: &str) -> Option<i64> {
        match self.get(k) {
            Some(FieldVal::Int(n)) => Some(*n),
            _ => None,
        }
    }

    fn str(&self, k: &str) -> Option<&'a [u8]> {
        match self.get(k) {
            Some(FieldVal::Str(s)) => Some(s),
            _ => None,
        }
    }

    fn bool(&self, k: &str) -> Option<bool> {
        match self.get(k) {
            Some(FieldVal::Bool(b)) => Some(*b),
            _ => None,
        }
    }
}

/// `unpack_keydict`: the map of an entry; the error says what is wrong (none when an unknown key has a value that is no msgpack,
/// which Neovim shows as `(null)`). The unknown keys are skipped.
// shortcut: the unknown keys and items of an entry (`additional_data`) are not kept, upgrade when rim keeps ShaDa data
fn unpack_keydict<'a>(c: &mut Cur<'a>, fields: &[(&'static str, Field)]) -> Result<KeyDict<'a>, Option<String>> {
    let Ok(Tok::Map(n)) = c.rtoken() else { return Err(Some("is not a dict".into())) };
    let mut out = KeyDict(Vec::new());
    for _ in 0..n {
        let Some(key) = c.string() else { return Err(Some("has key value which is not a string".into())) };
        if key.is_empty() {
            return Err(Some("has empty key".into()));
        }
        let Some(&(name, ty)) = fields.iter().find(|(f, _)| f.as_bytes() == key) else {
            c.skip(1).map_err(|_| None)?;
            continue;
        };
        if out.get(name).is_some() {
            return Err(Some("duplicate key".into()));
        }
        let k = String::from_utf8_lossy(key);
        let v = match ty {
            Field::Bool => {
                if c.rem() == 0 || c.d[c.p] & 0xfe != 0xc2 {
                    return Err(Some(format!("has {k} key value which is not a boolean")));
                }
                c.p += 1;
                FieldVal::Bool(c.d[c.p - 1] & 1 != 0)
            }
            Field::Int => FieldVal::Int(c.integer().ok_or_else(|| Some(format!("has {k} key value which is not an integer")))?),
            Field::Str => FieldVal::Str(c.string().ok_or_else(|| Some(format!("has {k} key value which is not a binary")))?),
            Field::StrArray => {
                let len = c.array().ok_or_else(|| Some(format!("has {k} key with non-array value")))?;
                let mut items = Vec::new();
                for _ in 0..len {
                    items.push(c.string().ok_or_else(|| Some(format!("has {k} array with non-binary value")))?);
                }
                FieldVal::StrArray(items)
            }
        };
        out.0.push((name, v));
    }
    Ok(out)
}

/// What an entry that was read does.
enum Entry {
    /// Read and checked, then let go: the search patterns, the replacement string, the history and the file marks.
    // shortcut: rim keeps no time of those and has no merging of histories, upgrade when ShaDa files are read
    Ignored,
    Register { name: u8, ty: u8, width: usize, contents: Vec<Vec<u8>>, unnamed: bool },
    Variable { name: String, value: Value },
    Jump { fname: Vec<u8>, mark: Mark },
    BufferList(Vec<(Vec<u8>, i32, i32)>),
    LocalMark { fname: Vec<u8> },
}

/// `ShaDaReadResult`.
enum Read {
    Finished,
    Success(Entry, i64),
    NotShaDa,
    Malformed,
}

/// `RERR` and `READERR`.
fn readerr(what: &str, pos: usize, desc: &str) -> String {
    format!("E575: Error while reading ShaDa file: {what} entry at position {pos} {desc}")
}

/// `ignore_buf` of the buffers left out of the jump list and the buffer list.
pub(in crate::editor) fn home_replace(p: &str) -> String {
    match std::env::var("HOME") {
        Ok(h) if !h.is_empty() && p.starts_with(&h) && (p.len() == h.len() || p[h.len()..].starts_with('/')) => format!("~{}", &p[h.len()..]),
        _ => p.to_string(),
    }
}

/// `mb_strnicmp(a, b, strlen(a)) == 0`: `b` starts with `a`, case ignored.
fn starts_with_icase(b: &str, a: &str) -> bool {
    let (mut bi, mut ai) = (b.chars(), a.chars());
    loop {
        match (ai.next(), bi.next()) {
            (None, _) => return true,
            (Some(_), None) => return false,
            (Some(x), Some(y)) if x.to_lowercase().eq(y.to_lowercase()) => {}
            _ => return false,
        }
    }
}

impl Editor {
    /// `shada_removable`: the file is on a medium of an `r` part of 'shada'.
    fn shada_removable(&self, name: &str) -> bool {
        let new_name = home_replace(name);
        let mut p = self.global_opts.shada.as_str();
        while !p.is_empty() {
            let part = copy_option_part(&mut p, ", ");
            if let Some(r) = part.strip_prefix('r')
                && starts_with_icase(&new_name, &home_replace(r))
            {
                return true;
            }
        }
        false
    }

    /// `ignore_buf`: a buffer without a file, unlisted, of quickfix or a terminal, or on a removable medium.
    fn shada_ignore_buf(&self, id: usize) -> bool {
        let Some(b) = self.buffer(id) else { return true };
        let Some(path) = &b.path else { return true };
        !b.listed || matches!(&*b.opts.buftype, "quickfix" | "terminal") || self.shada_removable(&path.display().to_string())
    }

    /// `shada_encode_regs`: an entry for each register ShaDa keeps.
    // shortcut: a register has no time it was written, the entries have the time of the call, upgrade when ShaDa files are written
    pub(super) fn shada_encode_regs(&mut self) -> Vec<u8> {
        let now = undo::now();
        let mut out = Vec::new();
        for (name, lines, kind, unnamed) in self.regs.saved() {
            let (ty, width) = match kind {
                RegKind::Char => (0, 0),
                RegKind::Line => (1, 0),
                RegKind::Block(w) => (2, w),
            };
            let mut d = Vec::new();
            mp_map(&mut d, 2 + usize::from(ty != 0) + usize::from(width != 0) + usize::from(unnamed));
            mp_str(&mut d, b"rc");
            mp_array(&mut d, lines.len());
            for l in &lines {
                mp_bin(&mut d, l.as_bytes());
            }
            mp_str(&mut d, b"n");
            mp_uint(&mut d, name as u64);
            if ty != 0 {
                mp_str(&mut d, b"rt");
                mp_uint(&mut d, ty);
            }
            if width != 0 {
                mp_str(&mut d, b"rw");
                mp_uint(&mut d, width as u64);
            }
            if unnamed {
                mp_str(&mut d, b"ru");
                d.push(0xc3);
            }
            pack_entry(&mut out, REGISTER, now, &d);
        }
        out
    }

    /// `shada_encode_jumps`: the cursor goes in the jump list first (`setpcmark`), which is cleaned, then an entry for each jump.
    pub(super) fn shada_encode_jumps(&mut self) -> Vec<u8> {
        self.set_jump();
        self.cleanup_jumplist(false);
        let mut out = Vec::new();
        for (buf, mk, ts) in self.win.jumps.clone() {
            if self.shada_ignore_buf(buf) {
                continue;
            }
            let Some(fname) = self.buffer(buf).and_then(|b| b.path.as_ref()).map(|p| p.display().to_string()) else { continue };
            let (lnum, col) = (mk.line as i64 + 1, mk.col as i64);
            let mut d = Vec::new();
            mp_map(&mut d, 1 + usize::from(lnum != 1) + usize::from(col != 0));
            mp_str(&mut d, b"f");
            mp_bin(&mut d, fname.as_bytes());
            if lnum != 1 {
                mp_str(&mut d, b"l");
                mp_integer(&mut d, lnum);
            }
            if col != 0 {
                mp_str(&mut d, b"c");
                mp_integer(&mut d, col);
            }
            pack_entry(&mut out, JUMP, ts, &d);
        }
        out
    }

    /// `shada_encode_buflist`: one entry with the listed buffers of a file, as many as the `%` of 'shada' says.
    pub(super) fn shada_encode_buflist(&mut self) -> Vec<u8> {
        let max = super::super::options::shada_parameter(&self.global_opts.shada, b'%').unwrap_or(-1);
        let ids: Vec<usize> = self.all_buffers().iter().map(|b| b.id).collect();
        let mut bufs = Vec::new();
        for id in ids {
            if self.shada_ignore_buf(id) {
                continue;
            }
            if max >= 0 && bufs.len() as i64 >= max {
                break;
            }
            let b = self.buffer(id).expect("a buffer of the list");
            // `b_last_cursor`: the `'"` mark, line 0 when it was deleted.
            let pos = b.marks.get(&'"').map_or((0, 0), |m| (m.line as u64 + 1, m.col as u64));
            bufs.push((b.path.as_ref().map(|p| p.display().to_string()).unwrap_or_default(), pos));
        }
        let mut d = Vec::new();
        mp_array(&mut d, bufs.len());
        for (fname, (lnum, col)) in bufs {
            mp_map(&mut d, 1 + usize::from(lnum != 1) + usize::from(col != 0));
            mp_str(&mut d, b"f");
            mp_bin(&mut d, fname.as_bytes());
            if lnum != 1 {
                mp_str(&mut d, b"l");
                mp_uint(&mut d, lnum);
            }
            if col != 0 {
                mp_str(&mut d, b"c");
                mp_uint(&mut d, col);
            }
        }
        let mut out = Vec::new();
        pack_entry(&mut out, BUFFER_LIST, undo::now(), &d);
        out
    }

    /// `shada_encode_gvars`: an entry for each global variable that is not a Funcref; one that has no msgpack form is left out
    /// with `E574`.
    // shortcut: the variables are in the order of their names, not in the order of Neovim's hash table, upgrade with that table
    pub(super) fn shada_encode_gvars(&mut self) -> Vec<u8> {
        let now = undo::now();
        let mut vars: Vec<(String, Value)> = self.vars.borrow().iter().map(|(k, v)| (k.to_string(), v.clone())).collect();
        vars.sort_by(|a, b| a.0.cmp(&b.0));
        let mut out = Vec::new();
        for (name, value) in vars {
            if matches!(value, Value::Func(_) | Value::Partial(_)) {
                continue;
            }
            let is_blob = matches!(value, Value::Blob(_));
            let Some(packed) = msgpack_of(self, &value, &format!("variable g:{name}")) else {
                self.error(format!("E574: Failed to write variable {name}"));
                continue;
            };
            let mut d = Vec::new();
            mp_array(&mut d, 2 + usize::from(is_blob));
            mp_bin(&mut d, name.as_bytes());
            d.extend(packed);
            if is_blob {
                mp_integer(&mut d, VAR_TYPE_BLOB);
            }
            pack_entry(&mut out, VARIABLE, now, &d);
        }
        out
    }

    /// `shada_read_string` with `kShaDaWantInfo | kShaDaForceit` and 'shada' as `ctx_restore` sets it (`!,'100,%`).
    pub(super) fn shada_read_string(&mut self, data: &[u8]) {
        if data.is_empty() {
            return;
        }
        let mut flags = (1 << SEARCH_PATTERN) | (1 << SUB_STRING) | (1 << JUMP) | (1 << REGISTER) | (1 << GLOBAL_MARK) | (1 << VARIABLE) | (1 << LOCAL_MARK);
        if self.global_opts.history > 0 {
            flags |= 1 << HISTORY_ENTRY;
        }
        if self.alist().is_empty() {
            flags |= 1 << BUFFER_LIST;
        }
        // `get_old_files` with `force`: `v:oldfiles` is a new List, the files of the local marks are added to it.
        let oldfiles = Value::list(Vec::new());
        self.vim_vars.borrow_mut().insert("oldfiles".into(), oldfiles.clone());
        let mut seen = HashSet::new();
        let mut c = Cur { d: data, p: 0 };
        loop {
            match self.shada_read_next_item(&mut c, flags) {
                Read::Finished | Read::NotShaDa => break,
                Read::Malformed => continue,
                Read::Success(entry, ts) => self.shada_apply(entry, ts, &oldfiles, &mut seen),
            }
        }
    }

    /// What `shada_read` does with an entry.
    fn shada_apply(&mut self, entry: Entry, ts: i64, oldfiles: &Value, seen: &mut HashSet<Vec<u8>>) {
        match entry {
            Entry::Ignored => {}
            Entry::Register { name, ty, width, contents, unnamed } => {
                let lines: Vec<String> = contents.iter().map(|l| String::from_utf8_lossy(l).into_owned()).collect();
                let (text, kind) = match ty {
                    0 => (lines.join("\n"), RegKind::Char),
                    1 => (lines.iter().map(|l| format!("{l}\n")).collect(), RegKind::Line),
                    2 => (lines.join("\n"), RegKind::Block(width)),
                    _ => return,
                };
                self.regs.set_reg(char::from(name), Reg { text, kind }, unnamed);
            }
            Entry::Variable { name, value } => {
                // `var_set_global`: the variable is set as at the top level (`save_funccal`).
                let calls = std::mem::take(&mut self.scripts.calls);
                let r = self.set_var(&name, value);
                self.scripts.calls = calls;
                if let Err(m) = r
                    && !m.is_empty()
                {
                    self.error(m);
                }
            }
            Entry::Jump { fname, mark } => {
                // `find_buffer`: the buffer of that very name.
                // shortcut: a jump to a file that has no buffer is left out (a jump of rim is in a buffer), upgrade with jumps by name
                let fname = String::from_utf8_lossy(&fname);
                let Some(buf) = self.all_buffers().iter().find(|b| b.path.as_ref().is_some_and(|p| p.display().to_string() == *fname)).map(|b| b.id) else { return };
                let jl = &mut self.win.jumps;
                let len = jl.len();
                let mut i = len as isize;
                while i > 0 {
                    let j = jl[i as usize - 1];
                    if j.2 <= ts {
                        if j.1 == mark && j.0 == buf {
                            i = -1;
                        }
                        break;
                    }
                    i -= 1;
                }
                // `marklist_insert`: when the list is full the oldest jump goes, a jump older than all of them is not added.
                let new = (buf, mark, ts);
                let at = if i > 0 {
                    let mut i = i as usize;
                    if len == LIST_MAX {
                        i -= 1;
                        jl.remove(0);
                    }
                    jl.insert(i, new);
                    Some(i)
                } else if i == 0 && len < LIST_MAX {
                    jl.insert(0, new);
                    Some(0)
                } else {
                    None
                };
                if let Some(i) = at
                    && self.win.jump_idx >= i
                    && self.win.jump_idx < self.win.jumps.len()
                {
                    self.win.jump_idx += 1;
                }
            }
            Entry::BufferList(bufs) => {
                for (fname, lnum, col) in bufs {
                    let fname = String::from_utf8_lossy(&fname).into_owned();
                    // `buflist_new(fname, path_try_shorten_fname(fname), 0, BLN_LISTED)`.
                    let sfname = shorten_fname(std::path::Path::new(&fname));
                    let id = self.buflist_add_listed(&sfname);
                    let win = self.win.id;
                    let Some(b) = self.buffer_mut(id) else { continue };
                    b.marks.insert('"', Mark { line: lnum as usize - 1, col: col as usize, coladd: 0 });
                    // `buflist_setfpos(buf, curwin, lnum, col, false)`.
                    let mut wip = match b.wininfo.iter().position(|w| w.win == Some(win)) {
                        Some(i) => b.wininfo.remove(i),
                        None => WinInfo { win: Some(win), opts: None, lnum: 1, col: 0 },
                    };
                    (wip.lnum, wip.col) = (lnum as usize, col as usize);
                    b.wininfo.insert(0, wip);
                }
            }
            Entry::LocalMark { fname } => {
                if seen.insert(fname.clone())
                    && let Value::List(l) = oldfiles
                {
                    l.borrow_mut().push(Value::Str(crate::rc::Rc::<str>::from_utf8_lossy(&fname)));
                }
            }
        }
    }

    /// `shada_read_next_item` without a size limit: the next entry that `flags` wants, the others are skipped.
    fn shada_read_next_item(&mut self, c: &mut Cur, flags: u32) -> Read {
        loop {
            if c.rem() == 0 {
                return Read::Finished;
            }
            let initial = c.p;
            let ty = match self.read_uint64(c, true) {
                Ok(v) => v,
                Err(r) => return r,
            };
            let ts = match self.read_uint64(c, false) {
                Ok(v) => v,
                Err(r) => return r,
            };
            let length = match self.read_uint64(c, false) {
                Ok(v) => v,
                Err(r) => return r,
            };
            if length > i64::MAX as u64 {
                self.error(format!("E576: Error while reading ShaDa file: there is an item at position {initial} that is stated to be too long"));
                return Read::NotShaDa;
            }
            if ty == 0 {
                self.error(format!("E576: Error while reading ShaDa file: there is an item at position {initial} that must not be there: Missing items are for internal uses only"));
                return Read::NotShaDa;
            }
            let length = usize::try_from(length).unwrap_or(usize::MAX);
            let wanted = ty <= LAST_ENTRY && flags & (1 << ty) != 0;
            let mut verify = false;
            if !wanted {
                // A first item that is unknown or a NL: most likely no ShaDa at all, which its parse tells.
                if initial == 0 && (ty == u64::from(b'\n') || ty > LAST_ENTRY) {
                    verify = true;
                } else {
                    if c.rem() < length {
                        self.error(format!("E576: Reading ShaDa file: last entry specified that it occupies {length} bytes, but file ended earlier"));
                        return Read::NotShaDa;
                    }
                    c.p += length;
                    continue;
                }
            }
            let parse_pos = c.p;
            if c.rem() < length {
                self.error(format!("E576: Error while reading ShaDa file: last entry specified that it occupies {length} bytes, but file ended earlier"));
                return Read::NotShaDa;
            }
            let buf = &c.d[c.p..c.p + length];
            c.p += length;
            let mut r = Cur { d: buf, p: 0 };
            if verify {
                let st = r.skip(1);
                if self.check_status(parse_pos, st, r.rem()) {
                    continue;
                }
                return Read::NotShaDa;
            }
            return match self.parse_entry(&mut r, ty, initial) {
                Some(entry) => Read::Success(entry, ts as i64),
                None => Read::Malformed,
            };
        }
    }

    /// `msgpack_read_uint64`: a positive integer, written as one.
    fn read_uint64(&mut self, c: &mut Cur, allow_eof: bool) -> Result<u64, Read> {
        let fpos = c.p;
        if c.rem() == 0 {
            if allow_eof {
                return Err(Read::Finished);
            }
            self.error(format!("E576: Error while reading ShaDa file: expected positive integer at position {fpos}, but got nothing"));
            return Err(Read::NotShaDa);
        }
        let first = c.d[c.p];
        c.p += 1;
        if first & 0x80 == 0 {
            return Ok(u64::from(first));
        }
        let length = match first {
            0xcc => 1,
            0xcd => 2,
            0xce => 4,
            0xcf => 8,
            _ => {
                self.error(format!("E576: Error while reading ShaDa file: expected positive integer at position {fpos}"));
                return Err(Read::NotShaDa);
            }
        };
        if c.rem() < length {
            // `fread_len` reads what is there.
            c.p = c.d.len();
            self.error(format!("E576: Error while reading ShaDa file: last entry specified that it occupies {length} bytes, but file ended earlier"));
            return Err(Read::NotShaDa);
        }
        Ok(c.be(length).unwrap_or(0))
    }

    /// `shada_check_status`: whether the item parsed whole and nothing came after it.
    fn check_status(&mut self, pos: usize, st: Result<(), Mpack>, remaining: usize) -> bool {
        let msg = match st {
            Ok(()) if remaining == 0 => return true,
            Ok(()) => format!("E576: Failed to parse ShaDa file: extra bytes in msgpack string at position {pos}"),
            Err(Mpack::Eof) => format!("E576: Failed to parse ShaDa file: incomplete msgpack string at position {pos}"),
            Err(Mpack::Error | Mpack::NoMem) => format!("E576: Failed to parse ShaDa file due to a msgpack parser error at position {pos}"),
        };
        self.error(msg);
        false
    }

    /// The body of an entry of type `ty` (2 to 10) and the checks of `shada_read_next_item`; none, after the message, when it is
    /// malformed.
    fn parse_entry(&mut self, r: &mut Cur, ty: u64, pos: usize) -> Option<Entry> {
        let mut additional = 0usize;
        let entry = match ty {
            SEARCH_PATTERN => {
                let kd = unpack_keydict(r, SEARCH_KEYS).map_err(|m| self.error(readerr("search pattern", pos, m.as_deref().unwrap_or("(null)")))).ok()?;
                if kd.str("sp").is_none() {
                    self.error(readerr("search pattern", pos, "has no pattern"));
                    return None;
                }
                Entry::Ignored
            }
            GLOBAL_MARK | JUMP | LOCAL_MARK => {
                let kd = unpack_keydict(r, MARK_KEYS).map_err(|m| self.error(readerr("mark", pos, m.as_deref().unwrap_or("(null)")))).ok()?;
                if kd.int("n").is_some() && ty == JUMP {
                    self.error(readerr("mark", pos, "has n key which is only valid for local and global mark entries"));
                    return None;
                }
                let Some(fname) = kd.str("f") else {
                    self.error(readerr("mark", pos, "is missing file name"));
                    return None;
                };
                // `linenr_T` and `colnr_T` are ints.
                let lnum = kd.int("l").map_or(1, |l| l as i32);
                let col = kd.int("c").map_or(0, |c| c as i32);
                if lnum <= 0 {
                    self.error(readerr("mark", pos, "has invalid line number"));
                    return None;
                }
                if col < 0 {
                    self.error(readerr("mark", pos, "has invalid column number"));
                    return None;
                }
                let mark = Mark { line: lnum as usize - 1, col: col as usize, coladd: 0 };
                match ty {
                    JUMP => Entry::Jump { fname: fname.to_vec(), mark },
                    LOCAL_MARK => Entry::LocalMark { fname: fname.to_vec() },
                    _ => Entry::Ignored,
                }
            }
            REGISTER => {
                let kd = unpack_keydict(r, REGISTER_KEYS).map_err(|m| self.error(readerr("register", pos, m.as_deref().unwrap_or("(null)")))).ok()?;
                let contents = match kd.get("rc") {
                    Some(FieldVal::StrArray(a)) if !a.is_empty() => a.iter().map(|s| s.to_vec()).collect(),
                    _ => {
                        self.error(readerr("register", pos, "has rc key with missing or empty array"));
                        return None;
                    }
                };
                Entry::Register {
                    name: kd.int("n").map_or(0, |n| n as u8),
                    ty: kd.int("rt").map_or(0, |t| t as u8),
                    width: kd.int("rw").map_or(0, |w| w as usize),
                    contents,
                    unnamed: kd.bool("ru").unwrap_or(false),
                }
            }
            HISTORY_ENTRY => {
                let len = r.array().filter(|&n| n >= 2);
                let Some(len) = len else {
                    self.error(readerr("history", pos, "is not an array with enough elements"));
                    return None;
                };
                let Some(hist_type) = r.integer() else {
                    self.error(readerr("history", pos, "has wrong history type type"));
                    return None;
                };
                let Some(item) = r.string() else {
                    self.error(readerr("history", pos, "has wrong history string type"));
                    return None;
                };
                if item.contains(&0) {
                    self.error(readerr("history", pos, "contains string with zero byte inside"));
                    return None;
                }
                let is_search = hist_type as u8 == HIST_SEARCH;
                if is_search {
                    if len < 3 {
                        self.error(readerr("search history", pos, "does not have separator character"));
                        return None;
                    }
                    if r.integer().is_none() {
                        self.error(readerr("search history", pos, "has wrong history separator type"));
                        return None;
                    }
                }
                additional = len - 2 - usize::from(is_search);
                Entry::Ignored
            }
            VARIABLE => {
                let Some(len) = r.array().filter(|&n| n >= 2) else {
                    self.error(readerr("variable", pos, "is not an array with enough elements"));
                    return None;
                };
                let Some(name) = r.string() else {
                    self.error(readerr("variable", pos, "has wrong variable name type"));
                    return None;
                };
                let name = String::from_utf8_lossy(name).into_owned();
                let mut is_blob = false;
                let value = if let Some(bin) = r.string() {
                    if len > 2 {
                        if r.integer() != Some(VAR_TYPE_BLOB) {
                            self.error(readerr("variable", pos, "has wrong variable type"));
                            return None;
                        }
                        is_blob = true;
                    }
                    decode_string(bin, is_blob)
                } else {
                    match unpack_typval(self, &r.d[r.p..]) {
                        Some((v, n)) => {
                            r.p += n;
                            v
                        }
                        None => {
                            self.error(readerr("variable", pos, "has value that cannot be converted to the Vimscript value"));
                            return None;
                        }
                    }
                };
                additional = len - 2 - usize::from(is_blob);
                Entry::Variable { name, value }
            }
            SUB_STRING => {
                let Some(len) = r.array().filter(|&n| n >= 1) else {
                    self.error(readerr("sub string", pos, "is not an array with enough elements"));
                    return None;
                };
                if r.string().is_none() {
                    self.error(readerr("sub string", pos, "has wrong sub string type"));
                    return None;
                }
                additional = len - 1;
                Entry::Ignored
            }
            BUFFER_LIST => {
                let Some(len) = r.array() else {
                    self.error(readerr("buffer list", pos, "is not an array"));
                    return None;
                };
                let mut bufs = Vec::new();
                for _ in 0..len {
                    let head = format!("E575: Error while reading ShaDa file: buffer list at position {pos} contains entry");
                    let kd = match unpack_keydict(r, BUFLIST_KEYS) {
                        Ok(kd) => kd,
                        Err(m) => {
                            self.error(format!("{head} that {}", m.as_deref().unwrap_or("(null)")));
                            return None;
                        }
                    };
                    let lnum = kd.int("l").map_or(1, |l| l as i32);
                    let col = kd.int("c").map_or(0, |c| c as i32);
                    if lnum <= 0 {
                        self.error(format!("{head} with invalid line number"));
                        return None;
                    }
                    if col < 0 {
                        self.error(format!("{head} with invalid column number"));
                        return None;
                    }
                    let Some(fname) = kd.str("f") else {
                        self.error(format!("{head} that does not have a file name"));
                        return None;
                    };
                    bufs.push((fname.to_vec(), lnum, col));
                }
                Entry::BufferList(bufs)
            }
            _ => unreachable!("only the wanted types are parsed"),
        };
        for _ in 0..additional {
            r.skip(1).ok()?;
        }
        if r.rem() > 0 {
            self.error(readerr("item", pos, "additional bytes"));
            return None;
        }
        Some(entry)
    }
}

/// An entry as `shada_pack_entry` writes it: type, time, length and contents.
fn pack_entry(out: &mut Vec<u8>, ty: u64, ts: i64, data: &[u8]) {
    mp_uint(out, ty);
    mp_uint(out, ts as u64);
    mp_uint(out, data.len() as u64);
    out.extend_from_slice(data);
}
