//! Port of Neovim's `shada.c`: reading and writing the ShaDa file, merging it with what is in memory.

use std::{
    collections::{HashMap, HashSet},
    fs::{self, OpenOptions},
    io::{self, Write},
    os::unix::fs::{MetadataExt, OpenOptionsExt, PermissionsExt},
    rc::Rc,
};

use piece_tree::Regex;

use super::{
    Value,
    docmd::expand_env,
    filesearch::copy_option_part,
    mpjson::{
        decode_string, mp_array, mp_bin, mp_integer, mp_map, mp_str, mp_uint, msgpack_of,
        unpack_typval,
    },
};
use crate::editor::substitute::{self, LastSub};
use crate::editor::{
    Editor, LIST_MAX,
    buffers::{AdditionalData, Mark, WinInfo, shorten_fname},
    registers::{Reg, RegKind},
    search::{Offset, Search},
    undo,
};

// `ShadaEntryType`.
const HEADER: u64 = 1;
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

/// `SRNIFlags`.
const READ_UNDISABLEABLE: u32 = (1 << SEARCH_PATTERN) | (1 << SUB_STRING) | (1 << JUMP);
const READ_REGISTERS: u32 = 1 << REGISTER;
const READ_HISTORY: u32 = 1 << HISTORY_ENTRY;
const READ_VARIABLES: u32 = 1 << VARIABLE;
const READ_BUFFERLIST: u32 = 1 << BUFFER_LIST;
const READ_UNKNOWN: u32 = 1 << (LAST_ENTRY + 1);
const READ_GLOBALMARKS: u32 = 1 << GLOBAL_MARK;
const READ_LOCALMARKS: u32 = 1 << LOCAL_MARK;
const READ_CHANGES: u32 = 1 << CHANGE;

/// `ShaDaReadFileFlags`.
const WANT_INFO: u32 = 1;
const WANT_MARKS: u32 = 2;
const FORCEIT: u32 = 4;
const GET_OLDFILES: u32 = 8;
const MISSING_ERROR: u32 = 16;
/// `kShaDaNoHistory`: no merge of the histories (Context).
const NO_HISTORY: u32 = 64;
/// `kShaDaNoOpt`: 'shada' does not decide what is read (Context).
const NO_OPT: u32 = 128;

/// `VAR_TYPE_BLOB`: the third item of a variable entry whose String is a Blob.
const VAR_TYPE_BLOB: i64 = 10;
/// `HIST_SEARCH`.
const HIST_SEARCH: u8 = 1;
/// `MPACK_MAX_OBJECT_DEPTH`: the parser of `unpack_skip` has room for this many nested items.
const MAX_DEPTH: usize = 32;
/// `NMARKS` / `NLOCALMARKS`.
const NMARKS: usize = 26;
const NLOCALMARKS: usize = 29;
const EXTRA_MARKS: usize = 10;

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
        let v = self.d[self.p..self.p + n]
            .iter()
            .fold(0u64, |a, &b| (a << 8) | u64::from(b));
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
const MARK_KEYS: &[(&str, Field)] = &[
    ("n", Field::Int),
    ("l", Field::Int),
    ("c", Field::Int),
    ("f", Field::Str),
];
const REGISTER_KEYS: &[(&str, Field)] = &[
    ("rc", Field::StrArray),
    ("ru", Field::Bool),
    ("rt", Field::Int),
    ("n", Field::Int),
    ("rw", Field::Int),
];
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

/// `unpack_keydict`: the map of an entry; unknown keys are kept raw in `ad`.
fn unpack_keydict<'a>(
    c: &mut Cur<'a>,
    fields: &[(&'static str, Field)],
    ad: &mut AdditionalData,
) -> Result<KeyDict<'a>, Option<String>> {
    let Ok(Tok::Map(n)) = c.rtoken() else {
        return Err(Some("is not a dict".into()));
    };
    let mut out = KeyDict(Vec::new());
    for _ in 0..n {
        let item_start = c.p;
        let Some(key) = c.string() else {
            return Err(Some("has key value which is not a string".into()));
        };
        if key.is_empty() {
            return Err(Some("has empty key".into()));
        }
        let Some(&(name, ty)) = fields.iter().find(|(f, _)| f.as_bytes() == key) else {
            c.skip(1).map_err(|_| None)?;
            ad.push(c.d[item_start..c.p].to_vec());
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
            Field::Int => FieldVal::Int(
                c.integer()
                    .ok_or_else(|| Some(format!("has {k} key value which is not an integer")))?,
            ),
            Field::Str => FieldVal::Str(
                c.string()
                    .ok_or_else(|| Some(format!("has {k} key value which is not a binary")))?,
            ),
            Field::StrArray => {
                let len = c
                    .array()
                    .ok_or_else(|| Some(format!("has {k} key with non-array value")))?;
                let mut items = Vec::new();
                for _ in 0..len {
                    items.push(
                        c.string()
                            .ok_or_else(|| Some(format!("has {k} array with non-binary value")))?,
                    );
                }
                FieldVal::StrArray(items)
            }
        };
        out.0.push((name, v));
    }
    Ok(out)
}

/// `Dict(_shada_search_pat)`.
#[derive(Clone)]
struct SearchPat {
    magic: bool,
    smartcase: bool,
    has_line_offset: bool,
    place_cursor_at_end: bool,
    offset: i64,
    is_last_used: bool,
    is_substitute_pattern: bool,
    highlighted: bool,
    search_backward: bool,
    pat: Vec<u8>,
}

impl Default for SearchPat {
    fn default() -> Self {
        SearchPat {
            magic: true,
            smartcase: false,
            has_line_offset: false,
            place_cursor_at_end: false,
            offset: 0,
            is_last_used: true,
            is_substitute_pattern: false,
            highlighted: false,
            search_backward: false,
            pat: Vec::new(),
        }
    }
}

/// One buffer of a buffer list entry.
#[derive(Clone)]
struct BufItem {
    pos: Mark,
    fname: Vec<u8>,
    additional: AdditionalData,
}

/// A ShaDa entry that was read (or one to write).
#[derive(Clone)]
enum Entry {
    Unknown {
        ty: u64,
        contents: Vec<u8>,
    },
    Search(SearchPat),
    SubString(Vec<u8>),
    History {
        histtype: u8,
        string: Vec<u8>,
        sep: u8,
    },
    Register {
        name: u8,
        ty: i64,
        width: i64,
        contents: Vec<Vec<u8>>,
        unnamed: bool,
    },
    Variable {
        name: Vec<u8>,
        value: Value,
    },
    Mark {
        ty: u64,
        name: u8,
        mark: Mark,
        fname: Vec<u8>,
    },
    BufferList(Vec<BufItem>),
}

/// A ShaDa item: type, timestamp, entry and additional data.
#[derive(Clone)]
struct Item {
    ty: u64,
    ts: i64,
    entry: Entry,
    additional: AdditionalData,
}

struct HeaderItem {
    ts: i64,
    map: Vec<(&'static str, HeaderVal)>,
}

enum HeaderVal {
    Str(Vec<u8>),
    Int(i64),
}

/// `ShaDaReadResult`.
enum Read {
    Finished,
    Success(Item),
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
        Ok(h)
            if !h.is_empty()
                && crate::editor::script::expand::fname_prefix(p, &h)
                    .is_some_and(|r| r.is_empty() || r.starts_with('/')) =>
        {
            format!(
                "~{}",
                crate::editor::script::expand::fname_prefix(p, &h).unwrap_or_default()
            )
        }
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

/// `uv_strerror` of libuv's errno table (`include/uv.h`, `UV_ERRNO_MAP`).
fn uv_strerror(errno: i32) -> String {
    let s = match errno {
        libc::E2BIG => "argument list too long",
        libc::EACCES => "permission denied",
        libc::EADDRINUSE => "address already in use",
        libc::EADDRNOTAVAIL => "address not available",
        libc::EAFNOSUPPORT => "address family not supported",
        libc::EAGAIN => "resource temporarily unavailable",
        libc::EALREADY => "connection already in progress",
        libc::EBADF => "bad file descriptor",
        libc::EBUSY => "resource busy or locked",
        libc::ECANCELED => "operation canceled",
        libc::ECONNABORTED => "software caused connection abort",
        libc::ECONNREFUSED => "connection refused",
        libc::ECONNRESET => "connection reset by peer",
        libc::EDESTADDRREQ => "destination address required",
        libc::EEXIST => "file already exists",
        libc::EFAULT => "bad address in system call argument",
        libc::EFBIG => "file too large",
        libc::EHOSTUNREACH => "host is unreachable",
        libc::EINTR => "interrupted system call",
        libc::EINVAL => "invalid argument",
        libc::EIO => "i/o error",
        libc::EISCONN => "socket is already connected",
        libc::EISDIR => "illegal operation on a directory",
        libc::ELOOP => "too many symbolic links encountered",
        libc::EMFILE => "too many open files",
        libc::EMSGSIZE => "message too long",
        libc::ENAMETOOLONG => "name too long",
        libc::ENETDOWN => "network is down",
        libc::ENETUNREACH => "network is unreachable",
        libc::ENFILE => "file table overflow",
        libc::ENOBUFS => "no buffer space available",
        libc::ENODEV => "no such device",
        libc::ENOENT => "no such file or directory",
        libc::ENOMEM => "not enough memory",
        libc::ENOPROTOOPT => "protocol not available",
        libc::ENOSPC => "no space left on device",
        libc::ENOSYS => "function not implemented",
        libc::ENOTCONN => "socket is not connected",
        libc::ENOTDIR => "not a directory",
        libc::ENOTEMPTY => "directory not empty",
        libc::ENOTSOCK => "socket operation on non-socket",
        libc::ENOTSUP => "operation not supported on socket",
        libc::EOVERFLOW => "value too large for defined data type",
        libc::EPERM => "operation not permitted",
        libc::EPIPE => "broken pipe",
        libc::EPROTO => "protocol error",
        libc::EPROTONOSUPPORT => "protocol not supported",
        libc::EPROTOTYPE => "protocol wrong type for socket",
        libc::ERANGE => "result too large",
        libc::EROFS => "read-only file system",
        libc::ESHUTDOWN => "cannot send after transport endpoint shutdown",
        libc::ESPIPE => "invalid seek",
        libc::ESRCH => "no such process",
        libc::ETIMEDOUT => "connection timed out",
        libc::ETXTBSY => "text file is busy",
        libc::EXDEV => "cross-device link not permitted",
        libc::ENXIO => "no such device or address",
        libc::EMLINK => "too many links",
        libc::ENOTTY => "inappropriate ioctl for device",
        libc::EILSEQ => "illegal byte sequence",
        libc::ENOEXEC => "exec format error",
        _ => return format!("Unknown system error {errno}"),
    };
    s.to_string()
}

fn os_err(e: &io::Error) -> String {
    match e.raw_os_error() {
        Some(n) => uv_strerror(n),
        None => e.to_string(),
    }
}

fn mp_bool(out: &mut Vec<u8>, b: bool) {
    out.push(if b { 0xc3 } else { 0xc2 });
}

fn push_additional(out: &mut Vec<u8>, ad: &AdditionalData) {
    for item in &ad.items {
        out.extend_from_slice(item);
    }
}

fn mark_global_index(name: u8) -> Option<usize> {
    match name {
        b'A'..=b'Z' => Some(usize::from(name - b'A')),
        b'0'..=b'9' => Some(NMARKS + usize::from(name - b'0')),
        _ => None,
    }
}

fn mark_local_index(name: u8) -> Option<usize> {
    match name {
        b'a'..=b'z' => Some(usize::from(name - b'a')),
        b'"' => Some(NMARKS),
        b'^' => Some(NMARKS + 1),
        b'.' => Some(NMARKS + 2),
        _ => None,
    }
}

fn reg_index(name: u8) -> Option<usize> {
    match name {
        b'0'..=b'9' => Some(usize::from(name - b'0')),
        b'a'..=b'z' => Some(10 + usize::from(name - b'a')),
        b'A'..=b'Z' => Some(10 + usize::from(name - b'A')),
        b'-' => Some(36),
        _ => None,
    }
}

fn sep_char(c: u8) -> char {
    c as char
}

impl Editor {
    /// `shada_filename`: the file name to use, none when disabled (`NONE`).
    fn shada_filename(&self, file: Option<&str>) -> Option<String> {
        if let Some(f) = file.filter(|f| !f.is_empty()) {
            return Some(f.to_string());
        }
        let sf = &self.global_opts.shadafile;
        if !sf.is_empty() {
            return if sf == "NONE" {
                None
            } else {
                Some(expand_env(sf))
            };
        }
        let shada = &self.global_opts.shada;
        let from_n =
            super::super::options::find_shada_parameter(shada, b'n').filter(|s| !s.is_empty());
        let f = match from_n {
            Some(f) => f.to_string(),
            None => {
                let state = std::env::var("XDG_STATE_HOME")
                    .ok()
                    .filter(|d| !d.is_empty())
                    .or_else(|| {
                        std::env::var("HOME")
                            .ok()
                            .map(|h| format!("{h}/.local/state"))
                    })
                    .unwrap_or_default();
                format!("{state}/rim/shada/main.shada")
            }
        };
        Some(expand_env(&f))
    }

    /// `shada_read_file`: false on failure.
    fn shada_read_file(&mut self, file: Option<&str>, flags: u32) -> bool {
        let Some(fname) = self.shada_filename(file) else {
            return false;
        };
        match fs::read(&fname) {
            Ok(data) => {
                self.shada_read_bytes(&data, flags);
                true
            }
            Err(e) => {
                if e.kind() != io::ErrorKind::NotFound || flags & MISSING_ERROR != 0 {
                    self.error(format!(
                        "E886: System error while opening ShaDa file {fname} for reading: {}",
                        os_err(&e)
                    ));
                }
                false
            }
        }
    }

    /// Startup read (`main.c`): missing file is fine.
    pub fn shada_read_startup(&mut self) {
        if self.global_opts.shada.is_empty() {
            return;
        }
        self.shada_read_file(None, WANT_INFO | WANT_MARKS | GET_OLDFILES);
    }

    /// `ex_shada`: `:rshada`/`:rviminfo` (`read`) and `:wshada`/`:wviminfo`.
    pub(in crate::editor) fn ex_shada(&mut self, read: bool, bang: bool, file: &str) {
        let save = self.global_opts.shada.clone();
        if self.global_opts.shada.is_empty() {
            self.global_opts.shada = "'100".into();
        }
        if read {
            let flags = WANT_INFO
                | WANT_MARKS
                | GET_OLDFILES
                | if bang { FORCEIT } else { 0 }
                | MISSING_ERROR;
            self.shada_read_file(Some(file), flags);
        } else {
            self.shada_write_file(Some(file), bang);
        }
        self.global_opts.shada = save;
    }

    /// `check_marks_read`: reads the local marks and changes of the ShaDa file for the current buffer, once.
    pub(in crate::editor) fn check_marks_read(&mut self) {
        let wanted = super::super::options::shada_parameter(&self.global_opts.shada, b'\'')
            .unwrap_or(-1)
            > 0;
        if self.shada_auto
            && !self.buf.marks_read
            && wanted
            && self.buf.path.is_some()
            && !self.global_opts.shada.is_empty()
        {
            let flags = WANT_MARKS;
            self.shada_read_file(None, flags);
        }
        self.buf.marks_read = true;
    }

    // ---- reading -------------------------------------------------------------------------------------------------------------

    /// `shada_read`: reads the entries of `data` and applies them.
    fn shada_read_bytes(&mut self, data: &[u8], flags: u32) {
        let force = flags & FORCEIT != 0;
        let current_len = match self.vim_vars.borrow().get("oldfiles") {
            Some(Value::List(l)) => l.borrow().len(),
            _ => 0,
        };
        let get_old_files = flags & (GET_OLDFILES | FORCEIT) != 0 && (force || current_len == 0);
        let want_marks = flags & WANT_MARKS != 0;
        let mut srni_flags = 0u32;
        let shada = self.global_opts.shada.clone();
        if flags & WANT_INFO != 0 {
            srni_flags |= READ_UNDISABLEABLE | READ_REGISTERS | READ_GLOBALMARKS;
            let no_opt = flags & NO_OPT != 0;
            if self.buf.opts.history > 0 && flags & NO_HISTORY == 0 {
                srni_flags |= READ_HISTORY;
            }
            if no_opt || super::super::options::find_shada_parameter(&shada, b'!').is_some() {
                srni_flags |= READ_VARIABLES;
            }
            if (no_opt || super::super::options::find_shada_parameter(&shada, b'%').is_some())
                && self.alist().is_empty()
            {
                srni_flags |= READ_BUFFERLIST;
            }
        }
        if want_marks && super::super::options::shada_parameter(&shada, b'\'').unwrap_or(-1) > 0 {
            srni_flags |= READ_LOCALMARKS | READ_CHANGES;
        }
        if get_old_files {
            srni_flags |= READ_LOCALMARKS;
        }
        if srni_flags == 0 {
            return;
        }
        let existing = self.vim_vars.borrow().get("oldfiles").cloned();
        let oldfiles: Value = if force || !matches!(existing, Some(Value::List(_))) {
            let v = Value::list(Vec::new());
            self.vim_vars
                .borrow_mut()
                .insert("oldfiles".into(), v.clone());
            v
        } else {
            existing.expect("checked a list")
        };
        // History merger state, one per history.
        let mut hms: Vec<HistoryMerger> = (0..crate::editor::cmdhist::History::count())
            .map(|t| HistoryMerger::new(t, self.buf.opts.history, self.history.entries(t)))
            .collect();
        let mut oldfiles_set: HashSet<Vec<u8>> = HashSet::new();
        let mut seen_bufs: HashMap<Vec<u8>, Option<usize>> = HashMap::new();
        let mut c = Cur { d: data, p: 0 };
        loop {
            match self.read_next_item(&mut c, srni_flags, 0) {
                Read::Finished | Read::NotShaDa => break,
                Read::Malformed => continue,
                Read::Success(item) => self.apply_item(
                    item,
                    force,
                    get_old_files,
                    want_marks,
                    &oldfiles,
                    &mut oldfiles_set,
                    &mut hms,
                    &mut seen_bufs,
                ),
            }
        }
        if flags & NO_HISTORY != 0 {
            return;
        }
        for m in &mut hms {
            m.finish();
            self.history.init(self.buf.opts.history);
            self.history.install(m.ty, m.list.clone());
        }
    }

    fn shada_find_buffer(
        &mut self,
        seen: &mut HashMap<Vec<u8>, Option<usize>>,
        fname: &[u8],
    ) -> Option<usize> {
        if let Some(v) = seen.get(fname) {
            return *v;
        }
        let name = String::from_utf8_lossy(fname);
        let full = super::full_name(&name, false);
        let p = std::path::Path::new(&full);
        let found = self
            .all_buffers()
            .iter()
            .find(|b| {
                b.path
                    .as_deref()
                    .is_some_and(|bp| bp == p || crate::editor::buffers::same_file(bp, p))
            })
            .map(|b| b.id);
        seen.insert(fname.to_vec(), found);
        found
    }

    #[allow(clippy::too_many_arguments)]
    fn apply_item(
        &mut self,
        item: Item,
        force: bool,
        get_old_files: bool,
        want_marks: bool,
        oldfiles: &Value,
        oldfiles_set: &mut HashSet<Vec<u8>>,
        hms: &mut [HistoryMerger],
        seen: &mut HashMap<Vec<u8>, Option<usize>>,
    ) {
        let ts = item.ts;
        let add = item.additional;
        match item.entry {
            Entry::Unknown { .. } => {}
            Entry::Search(mut sp) => {
                let is_sub = sp.is_substitute_pattern;
                if !force {
                    let existing = if is_sub {
                        self.sub_pat.as_ref()
                    } else {
                        self.search_pat.as_ref()
                    };
                    if existing.is_some_and(|p| p.timestamp >= ts) {
                        return;
                    }
                }
                if is_sub {
                    sp.has_line_offset = false;
                    sp.place_cursor_at_end = false;
                    sp.offset = 0;
                    sp.search_backward = false;
                }
                let s = self.search_from_pat(&sp, ts, add);
                if is_sub {
                    self.sub_pat = Some(s.clone());
                    if let Some(l) = self.last_sub.as_mut() {
                        l.pat = s.pat.clone();
                    }
                    if self.last_sub_used {
                        self.last_search = Some(s.clone());
                    }
                } else {
                    self.search_pat = Some(s.clone());
                    if !self.last_sub_used {
                        self.last_search = Some(s.clone());
                    }
                }
                if sp.is_last_used {
                    self.last_sub_used = is_sub;
                    self.last_search = Some(s);
                    self.set_no_hlsearch(!sp.highlighted);
                }
            }
            Entry::SubString(sub) => {
                if !force && self.sub_raw.as_ref().is_some_and(|(_, t, _)| *t >= ts) {
                    return;
                }
                let raw = String::from_utf8_lossy(&sub).into_owned();
                self.sub_raw = Some((raw.clone(), ts, add));
                // `regtilde(sub, p_magic, false)`: only `reg_prev_sub` changes; `old_sub` is the text read.
                let prev = std::mem::take(&mut self.sub_prev);
                self.sub_prev = substitute::raw_tilde(&raw, &prev, self.buf.opts.magic);
                let internal = substitute::raw_to_internal(&raw);
                let pat = self
                    .sub_pat
                    .as_ref()
                    .map(|p| p.pat.clone())
                    .or_else(|| self.last_sub.as_ref().map(|l| l.pat.clone()))
                    .unwrap_or_default();
                self.last_sub = Some(LastSub { pat, rep: internal });
            }
            Entry::History {
                histtype,
                string,
                sep,
            } => {
                let t = usize::from(histtype);
                if t >= hms.len() {
                    return;
                }
                let text = String::from_utf8_lossy(&string).into_owned();
                hms[t].insert_file(text, sep_char(sep), ts, add);
            }
            Entry::Register {
                name,
                ty,
                width,
                contents,
                unnamed,
            } => {
                let Some(idx) = reg_index(name) else { return };
                let _ = idx;
                let (rtype, kind) = match ty {
                    0 => (0, RegKind::Char),
                    1 => (1, RegKind::Line),
                    2 => (2, RegKind::Block(width.max(0) as usize)),
                    _ => return,
                };
                if !force && self.regs.timestamp_of(char::from(name)).unwrap_or(0) >= ts {
                    return;
                }
                let lines: Vec<String> = contents
                    .iter()
                    .map(|l| super::bytestr::encode(l).into_owned())
                    .collect();
                let (text, kind) = match rtype {
                    0 => (lines.join("\n"), kind),
                    1 => (
                        lines.iter().map(|l| format!("{l}\n")).collect(),
                        RegKind::Line,
                    ),
                    _ => (lines.join("\n"), kind),
                };
                self.regs
                    .set_reg_shada(char::from(name), Reg { text, kind }, unnamed, ts, add);
            }
            Entry::Variable { name, value } => {
                let name_str = String::from_utf8_lossy(&name).into_owned();
                let calls = std::mem::take(&mut self.scripts.calls);
                let r = self.set_var(&name_str, value);
                self.scripts.calls = calls;
                if let Err(m) = r
                    && !m.is_empty()
                {
                    self.error(m);
                }
            }
            Entry::Mark {
                ty,
                name,
                mark,
                fname,
            } => match ty {
                GLOBAL_MARK => {
                    let c = char::from(name);
                    if mark_global_index(name).is_none() {
                        return;
                    }
                    if !force && self.file_mark_timestamp(c) >= ts {
                        return;
                    }
                    let buf = self.shada_find_buffer(seen, &fname);
                    self.pending_marks.remove(&c);
                    if let Some(prev) = self.file_mark_owner.remove(&c)
                        && let Some(b) = self.buffer_mut(prev)
                    {
                        b.marks.remove(&c);
                    }
                    if let Some(buf) = buf {
                        self.file_mark_owner.insert(c, buf);
                        if let Some(b) = self.buffer_mut(buf) {
                            b.marks.insert(c, mark);
                        }
                        self.file_mark_meta.insert(c, (ts, add));
                    } else {
                        self.file_mark_meta.remove(&c);
                        let fname_s = String::from_utf8_lossy(&fname).into_owned();
                        self.pending_marks.insert(
                            c,
                            crate::editor::buffers::PendingMark {
                                fname: fname_s,
                                mark,
                                timestamp: ts,
                                additional: add,
                            },
                        );
                    }
                }
                JUMP => {
                    let fname_s = String::from_utf8_lossy(&fname).into_owned();
                    let buf = self.shada_find_buffer(seen, &fname);
                    let jl = &mut self.win.jumps;
                    let len = jl.len();
                    let mut i = len as isize;
                    while i > 0 {
                        let j = &jl[i as usize - 1];
                        if j.2 <= ts {
                            let same = j.1.line == mark.line
                                && j.1.col == mark.col
                                && match buf {
                                    Some(b) => j.0 == b,
                                    None => j.0 == 0 && j.3.as_deref() == Some(fname_s.as_str()),
                                };
                            if same {
                                i = -1;
                            }
                            break;
                        }
                        i -= 1;
                    }
                    let new = (
                        buf.unwrap_or(0),
                        mark,
                        ts,
                        if buf.is_some() { None } else { Some(fname_s) },
                    );
                    if i < 0 {
                        return;
                    }
                    let final_i;
                    if i > 0 {
                        if len == LIST_MAX {
                            final_i = i - 1;
                            jl.remove(0);
                            self.win.jump_add.remove(0);
                            jl.insert(final_i as usize, new);
                            self.win.jump_add.insert(final_i as usize, add);
                        } else if i as usize == len {
                            final_i = i;
                            jl.push(new);
                            self.win.jump_add.push(add);
                        } else {
                            final_i = i;
                            jl.insert(i as usize, new);
                            self.win.jump_add.insert(i as usize, add);
                        }
                    } else {
                        if len == LIST_MAX {
                            return;
                        }
                        final_i = 0;
                        jl.insert(0, new);
                        self.win.jump_add.insert(0, add);
                    }
                    if self.win.jump_idx >= final_i as usize && self.win.jump_idx < jl.len() {
                        self.win.jump_idx += 1;
                    }
                }
                LOCAL_MARK | CHANGE => {
                    if get_old_files
                        && oldfiles_set.insert(fname.clone())
                        && let Value::List(l) = oldfiles
                    {
                        l.borrow_mut()
                            .push(Value::Str(crate::rc::Rc::<str>::from_utf8_lossy(&fname)));
                    }
                    if !want_marks {
                        return;
                    }
                    let Some(buf) = self.shada_find_buffer(seen, &fname) else {
                        return;
                    };
                    if ty == LOCAL_MARK {
                        if !matches!(name, b'a'..=b'z' | b'"' | b'^' | b'.') {
                            return;
                        }
                        let c = char::from(name);
                        if !force {
                            let old = self
                                .buffer(buf)
                                .and_then(|b| b.mark_meta.get(&c))
                                .map_or(0, |m| m.0);
                            if old >= ts {
                                return;
                            }
                        }
                        if let Some(b) = self.buffer_mut(buf) {
                            b.marks.insert(c, mark);
                            b.mark_meta.insert(c, (ts, add));
                        }
                    } else if let Some(b) = self.buffer_mut(buf) {
                        let len = b.changes.len();
                        let mut i = len as isize;
                        while i > 0 {
                            let m = b.changes[i as usize - 1];
                            if b.changes_meta.get(i as usize - 1).map_or(0, |x| x.0) <= ts {
                                if m.line == mark.line && m.col == mark.col {
                                    i = -1;
                                }
                                break;
                            }
                            i -= 1;
                        }
                        if i < 0 {
                            return;
                        }
                        let final_i;
                        if i > 0 {
                            if len == LIST_MAX {
                                final_i = i - 1;
                                b.changes.remove(0);
                                b.changes_meta.remove(0);
                                b.changes.insert(final_i as usize, mark);
                                b.changes_meta.insert(final_i as usize, (ts, add));
                            } else if i as usize == len {
                                final_i = i;
                                b.changes.push(mark);
                                b.changes_meta.push((ts, add));
                            } else {
                                final_i = i;
                                b.changes.insert(i as usize, mark);
                                b.changes_meta.insert(i as usize, (ts, add));
                            }
                        } else {
                            if len == LIST_MAX {
                                return;
                            }
                            final_i = 0;
                            b.changes.insert(0, mark);
                            b.changes_meta.insert(0, (ts, add));
                        }
                        let _ = final_i;
                    }
                }
                _ => {}
            },
            Entry::BufferList(bufs) => {
                for (fname, lnum, col, bad) in bufs
                    .into_iter()
                    .map(|b| (b.fname, b.pos.line, b.pos.col, b.additional))
                {
                    let fname_s = String::from_utf8_lossy(&fname).into_owned();
                    let sfname = shorten_fname(std::path::Path::new(&fname_s));
                    let id = self.buflist_add_listed(&sfname);
                    let win = self.win.id;
                    let Some(b) = self.buffer_mut(id) else {
                        continue;
                    };
                    b.marks.insert(
                        '"',
                        Mark {
                            line: lnum,
                            col,
                            coladd: 0,
                        },
                    );
                    b.mark_meta.insert('"', (ts, Default::default()));
                    b.additional = bad;
                    let mut wip = match b.wininfo.iter().position(|w| w.win == Some(win)) {
                        Some(i) => b.wininfo.remove(i),
                        None => WinInfo {
                            win: Some(win),
                            opts: None,
                            lnum: 1,
                            col: 0,
                        },
                    };
                    (wip.lnum, wip.col) = (lnum + 1, col);
                    b.wininfo.insert(0, wip);
                }
            }
        }
    }

    /// Builds a compiled `Search` from a ShaDa search pattern entry.
    fn search_from_pat(&self, sp: &SearchPat, ts: i64, add: AdditionalData) -> Search {
        let pat = String::from_utf8_lossy(&sp.pat).into_owned();
        let pat_src = pat.clone();
        let no_scs = !sp.smartcase;
        let opts = &self.buf.opts;
        let ic =
            opts.ignorecase && (no_scs || !(opts.smartcase && pat.chars().any(char::is_uppercase)));
        let src = if ic {
            format!("(?m)(?i){pat}")
        } else {
            format!("(?m){pat}")
        };
        let re =
            Regex::new(&src).unwrap_or_else(|_| Regex::new("(?m)(?!)").expect("literal regex"));
        let offset = if sp.has_line_offset {
            Offset::Lines(sp.offset as isize)
        } else if sp.place_cursor_at_end {
            Offset::End(sp.offset as isize)
        } else if sp.offset != 0 {
            Offset::Start(sp.offset as isize)
        } else {
            Offset::None
        };
        Search {
            pat,
            re: Rc::new(re),
            back: sp.search_backward,
            offset,
            magic: sp.magic,
            no_scs,
            timestamp: ts,
            additional: add,
            src: None,
            cache: None.into(),
        }
        .with_src(super::super::search::Src::Pat(pat_src), Some(opts))
    }
}

/// The history merger of `shada.c` (`HistoryMergerState`), over the oldest-first list rim keeps.
struct HistoryMerger {
    ty: usize,
    list: Vec<crate::editor::cmdhist::HistEntry>,
    capacity: usize,
    current: Vec<crate::editor::cmdhist::HistEntry>,
    cur_at: usize,
    last: Option<crate::editor::cmdhist::HistEntry>,
}

impl HistoryMerger {
    fn new(ty: usize, capacity: usize, current: Vec<crate::editor::cmdhist::HistEntry>) -> Self {
        let mut m = HistoryMerger {
            ty,
            list: Vec::new(),
            capacity,
            current,
            cur_at: 0,
            last: None,
        };
        m.last = m.next_current();
        m
    }

    fn next_current(&mut self) -> Option<crate::editor::cmdhist::HistEntry> {
        let e = self.current.get(self.cur_at).cloned();
        self.cur_at += 1;
        e
    }

    fn remove_by_text(&mut self, text: &str) -> Option<usize> {
        self.list.iter().position(|e| e.text == text)
    }

    fn insert(&mut self, entry: crate::editor::cmdhist::HistEntry, do_iter: bool) {
        if do_iter {
            while let Some(last) = self.last.clone() {
                if last.timestamp < entry.timestamp {
                    self.insert(last, false);
                    self.last = self.next_current();
                } else {
                    break;
                }
            }
        }
        if let Some(i) = self.remove_by_text(&entry.text) {
            let existing = &self.list[i];
            if entry.timestamp > existing.timestamp {
                self.list.remove(i);
            } else if !do_iter && entry.timestamp == existing.timestamp {
                // Prefer the entry from the current Neovim instance.
                self.list[i] = entry;
                return;
            } else {
                return;
            }
        }
        let mut pos = self.list.len();
        while pos > 0 && self.list[pos - 1].timestamp > entry.timestamp {
            pos -= 1;
        }
        let max = self.capacity;
        if max == 0 {
            return;
        }
        if self.list.len() == max {
            self.list.remove(0);
            pos = pos.saturating_sub(1);
        }
        self.list.insert(pos, entry);
    }

    fn insert_file(&mut self, text: String, sep: char, ts: i64, add: AdditionalData) {
        if self.capacity == 0 {
            return;
        }
        let entry = crate::editor::cmdhist::HistEntry {
            num: 0,
            text,
            sep,
            timestamp: ts,
            additional: add,
        };
        self.insert(entry, true);
    }

    fn finish(&mut self) {
        while let Some(last) = self.last.clone() {
            self.insert(last, false);
            self.last = self.next_current();
        }
    }
}

impl Editor {
    // ---- read_next_item ------------------------------------------------------------------------------------------------------

    /// `shada_read_next_item`: the next entry that `flags` wants; the others are skipped.
    fn read_next_item(&mut self, c: &mut Cur, flags: u32, max_kbyte: usize) -> Read {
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
            let length = length as usize;
            let wanted = if ty > LAST_ENTRY {
                flags & READ_UNKNOWN != 0
            } else {
                flags & (1 << ty) != 0
            };
            let mut verify = false;
            if !wanted || (max_kbyte > 0 && length > max_kbyte * 1024) {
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
            if ty > LAST_ENTRY {
                if initial == 0 {
                    let st = r.skip(1);
                    if !self.check_status(parse_pos, st, r.rem()) {
                        return Read::NotShaDa;
                    }
                }
                return Read::Success(Item {
                    ty,
                    ts: ts as i64,
                    entry: Entry::Unknown {
                        ty,
                        contents: buf.to_vec(),
                    },
                    additional: AdditionalData::default(),
                });
            }
            let mut ad = AdditionalData::default();
            return match self.parse_entry(&mut r, ty, initial, &mut ad) {
                Some(entry) => {
                    if r.rem() > 0 {
                        self.error(readerr("item", initial, "additional bytes"));
                        return Read::Malformed;
                    }
                    Read::Success(Item {
                        ty,
                        ts: ts as i64,
                        entry,
                        additional: ad,
                    })
                }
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
            Ok(()) => format!(
                "E576: Failed to parse ShaDa file: extra bytes in msgpack string at position {pos}"
            ),
            Err(Mpack::Eof) => format!(
                "E576: Failed to parse ShaDa file: incomplete msgpack string at position {pos}"
            ),
            Err(Mpack::Error | Mpack::NoMem) => format!(
                "E576: Failed to parse ShaDa file due to a msgpack parser error at position {pos}"
            ),
        };
        self.error(msg);
        false
    }

    /// The body of an entry of type `ty` (2 to 11); none, after the message, when it is malformed.
    fn parse_entry(
        &mut self,
        r: &mut Cur,
        ty: u64,
        pos: usize,
        ad: &mut AdditionalData,
    ) -> Option<Entry> {
        let mut additional_elems = 0usize;
        let entry = match ty {
            SEARCH_PATTERN => {
                let kd = unpack_keydict(r, SEARCH_KEYS, ad)
                    .map_err(|m| {
                        self.error(readerr(
                            "search pattern",
                            pos,
                            m.as_deref().unwrap_or("(null)"),
                        ))
                    })
                    .ok()?;
                let Some(pat) = kd.str("sp") else {
                    self.error(readerr("search pattern", pos, "has no pattern"));
                    return None;
                };
                let pat = pat.to_vec();
                let mut sp = SearchPat {
                    pat,
                    ..Default::default()
                };
                if let Some(v) = kd.bool("sm") {
                    sp.magic = v;
                }
                if let Some(v) = kd.bool("sc") {
                    sp.smartcase = v;
                }
                if let Some(v) = kd.bool("sl") {
                    sp.has_line_offset = v;
                }
                if let Some(v) = kd.bool("se") {
                    sp.place_cursor_at_end = v;
                }
                if let Some(v) = kd.bool("su") {
                    sp.is_last_used = v;
                }
                if let Some(v) = kd.bool("ss") {
                    sp.is_substitute_pattern = v;
                }
                if let Some(v) = kd.bool("sh") {
                    sp.highlighted = v;
                }
                if let Some(v) = kd.bool("sb") {
                    sp.search_backward = v;
                }
                if let Some(v) = kd.int("so") {
                    sp.offset = v;
                }
                Entry::Search(sp)
            }
            GLOBAL_MARK | JUMP | LOCAL_MARK | CHANGE => {
                let kd = unpack_keydict(r, MARK_KEYS, ad)
                    .map_err(|m| self.error(readerr("mark", pos, m.as_deref().unwrap_or("(null)"))))
                    .ok()?;
                let default_name = if matches!(ty, GLOBAL_MARK | LOCAL_MARK) {
                    b'"'
                } else {
                    0
                };
                let name = if kd.int("n").is_some() {
                    if matches!(ty, JUMP | CHANGE) {
                        self.error(readerr(
                            "mark",
                            pos,
                            "has n key which is only valid for local and global mark entries",
                        ));
                        return None;
                    }
                    kd.int("n").unwrap() as u8
                } else {
                    default_name
                };
                let lnum = kd.int("l").map_or(1, |l| l as i32);
                let col = kd.int("c").map_or(0, |c| c as i32);
                let Some(fname) = kd.str("f") else {
                    self.error(readerr("mark", pos, "is missing file name"));
                    return None;
                };
                if lnum <= 0 {
                    self.error(readerr("mark", pos, "has invalid line number"));
                    return None;
                }
                if col < 0 {
                    self.error(readerr("mark", pos, "has invalid column number"));
                    return None;
                }
                Entry::Mark {
                    ty,
                    name,
                    mark: Mark {
                        line: lnum as usize - 1,
                        col: col as usize,
                        coladd: 0,
                    },
                    fname: fname.to_vec(),
                }
            }
            REGISTER => {
                let kd = unpack_keydict(r, REGISTER_KEYS, ad)
                    .map_err(|m| {
                        self.error(readerr("register", pos, m.as_deref().unwrap_or("(null)")))
                    })
                    .ok()?;
                let contents = match kd.get("rc") {
                    Some(FieldVal::StrArray(a)) if !a.is_empty() => {
                        a.iter().map(|s| s.to_vec()).collect()
                    }
                    _ => {
                        self.error(readerr(
                            "register",
                            pos,
                            "has rc key with missing or empty array",
                        ));
                        return None;
                    }
                };
                Entry::Register {
                    name: kd.int("n").map_or(0, |n| n as u8),
                    ty: kd.int("rt").unwrap_or(0),
                    width: kd.int("rw").unwrap_or(0),
                    contents,
                    unnamed: kd.bool("ru").unwrap_or(false),
                }
            }
            HISTORY_ENTRY => {
                let len = r.array().filter(|&n| n >= 2);
                let Some(len) = len else {
                    self.error(readerr(
                        "history",
                        pos,
                        "is not an array with enough elements",
                    ));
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
                    self.error(readerr(
                        "history",
                        pos,
                        "contains string with zero byte inside",
                    ));
                    return None;
                }
                let histtype = hist_type as u8;
                let is_search = histtype == HIST_SEARCH;
                let sep = if is_search {
                    if len < 3 {
                        self.error(readerr(
                            "search history",
                            pos,
                            "does not have separator character",
                        ));
                        return None;
                    }
                    let Some(s) = r.integer() else {
                        self.error(readerr(
                            "search history",
                            pos,
                            "has wrong history separator type",
                        ));
                        return None;
                    };
                    s as u8
                } else {
                    0
                };
                additional_elems = len - 2 - usize::from(is_search);
                Entry::History {
                    histtype,
                    string: item.to_vec(),
                    sep,
                }
            }
            VARIABLE => {
                let Some(len) = r.array().filter(|&n| n >= 2) else {
                    self.error(readerr(
                        "variable",
                        pos,
                        "is not an array with enough elements",
                    ));
                    return None;
                };
                let Some(name) = r.string() else {
                    self.error(readerr("variable", pos, "has wrong variable name type"));
                    return None;
                };
                let name = name.to_vec();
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
                            self.error(readerr(
                                "variable",
                                pos,
                                "has value that cannot be converted to the Vimscript value",
                            ));
                            return None;
                        }
                    }
                };
                additional_elems = len - 2 - usize::from(is_blob);
                Entry::Variable { name, value }
            }
            SUB_STRING => {
                let Some(len) = r.array().filter(|&n| n >= 1) else {
                    self.error(readerr(
                        "sub string",
                        pos,
                        "is not an array with enough elements",
                    ));
                    return None;
                };
                let Some(sub) = r.string() else {
                    self.error(readerr("sub string", pos, "has wrong sub string type"));
                    return None;
                };
                additional_elems = len - 1;
                Entry::SubString(sub.to_vec())
            }
            BUFFER_LIST => {
                let Some(len) = r.array() else {
                    self.error(readerr("buffer list", pos, "is not an array"));
                    return None;
                };
                let mut bufs = Vec::new();
                for _ in 0..len {
                    let head = format!(
                        "E575: Error while reading ShaDa file: buffer list at position {pos} contains entry"
                    );
                    let mut item_ad = AdditionalData::default();
                    let kd = match unpack_keydict(r, BUFLIST_KEYS, &mut item_ad) {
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
                    bufs.push(BufItem {
                        pos: Mark {
                            line: lnum as usize - 1,
                            col: col as usize,
                            coladd: 0,
                        },
                        fname: fname.to_vec(),
                        additional: item_ad,
                    });
                }
                Entry::BufferList(bufs)
            }
            HEADER => {
                // Never parsed: the header is not requested by any reader.
                return None;
            }
            _ => unreachable!("only the wanted types are parsed"),
        };
        for _ in 0..additional_elems {
            let start = r.p;
            if r.skip(1).is_err() {
                return None;
            }
            ad.push(r.d[start..r.p].to_vec());
        }
        Some(entry)
    }
}

/// `ShaDaWriteResult`.
#[derive(Clone, Copy, PartialEq, Eq)]
enum WriteResult {
    Successful,
    ReadNotShaDa,
    Failed,
    IgnError,
}

struct FileMarks {
    marks: Vec<Option<Item>>,
    changes: Vec<Item>,
    additional_marks: Vec<Item>,
    greatest_timestamp: i64,
}

impl Default for FileMarks {
    fn default() -> Self {
        FileMarks {
            marks: vec![None; NLOCALMARKS],
            changes: Vec::new(),
            additional_marks: Vec::new(),
            greatest_timestamp: 0,
        }
    }
}

struct WriteState {
    global_marks: Vec<Option<Item>>,
    numbered_marks: Vec<Option<Item>>,
    registers: Vec<Option<Item>>,
    jumps: Vec<Item>,
    search_pattern: Option<Item>,
    sub_search_pattern: Option<Item>,
    replacement: Option<Item>,
    dumped_variables: HashSet<Vec<u8>>,
    file_marks: std::collections::BTreeMap<Vec<u8>, FileMarks>,
    hms: Vec<Option<HistoryMerger>>,
    dump_history: [bool; 5],
}

impl WriteState {
    fn new() -> Self {
        WriteState {
            global_marks: vec![None; NMARKS],
            numbered_marks: vec![None; EXTRA_MARKS],
            registers: vec![None; 37],
            jumps: Vec::new(),
            search_pattern: None,
            sub_search_pattern: None,
            replacement: None,
            dumped_variables: HashSet::new(),
            file_marks: std::collections::BTreeMap::new(),
            hms: (0..5).map(|_| None).collect(),
            dump_history: [false; 5],
        }
    }
}

fn replace_numbered_mark(wms: &mut WriteState, idx: usize, entry: Item) {
    wms.numbered_marks[EXTRA_MARKS - 1] = None;
    for (i, m) in wms
        .numbered_marks
        .iter_mut()
        .enumerate()
        .take(EXTRA_MARKS - 1)
        .skip(idx)
    {
        if let Some(Item {
            entry: Entry::Mark { name, .. },
            ..
        }) = m
        {
            *name = b'0' + i as u8 + 1;
        }
    }
    for i in (idx..EXTRA_MARKS - 1).rev() {
        wms.numbered_marks[i + 1] = wms.numbered_marks[i].take();
    }
    let mut e = entry;
    if let Entry::Mark { name, .. } = &mut e.entry {
        *name = b'0' + idx as u8;
    }
    wms.numbered_marks[idx] = Some(e);
}

fn same_mark(a: &Mark, b: &Mark) -> bool {
    a.line == b.line && a.col == b.col
}

fn var_flavour_shada(name: &str) -> bool {
    let b = name.as_bytes();
    let Some(&first) = b.first() else {
        return false;
    };
    if !first.is_ascii_uppercase() {
        return false;
    }
    !b[1..].iter().any(u8::is_ascii_lowercase)
}

fn var_name_bytes(name: &str) -> Vec<u8> {
    name.as_bytes().to_vec()
}

impl Editor {
    /// full file name of a buffer (`b_ffname`).
    fn buf_fname(&self, id: usize) -> Option<String> {
        let b = self.buffer(id)?;
        let p = b.path.as_ref()?;
        Some(super::full_name(&p.display().to_string(), false))
    }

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
    fn shada_ignore_buf(&self, id: usize, removable: &HashSet<usize>) -> bool {
        let Some(b) = self.buffer(id) else {
            return true;
        };
        if b.path.is_none() || !b.listed || matches!(&*b.opts.buftype, "quickfix" | "terminal") {
            return true;
        }
        removable.contains(&id)
    }

    fn find_removable_bufs(&self) -> HashSet<usize> {
        let mut out = HashSet::new();
        for b in self.all_buffers() {
            if let Some(p) = &b.path {
                let full = super::full_name(&p.display().to_string(), false);
                if self.shada_removable(&full) {
                    out.insert(b.id);
                }
            }
        }
        out
    }

    /// `shada_get_buflist`: the listed buffers (up to `%`), with their `'"` mark.
    fn shada_get_buflist(&mut self, removable: &HashSet<usize>) -> Item {
        let max =
            super::super::options::shada_parameter(&self.global_opts.shada, b'%').unwrap_or(-1);
        let ids: Vec<usize> = self.all_buffers().iter().map(|b| b.id).collect();
        let mut bufs = Vec::new();
        for id in ids {
            if self.shada_ignore_buf(id, removable) {
                continue;
            }
            if max >= 0 && bufs.len() as i64 >= max {
                break;
            }
            let Some(fname) = self.buf_fname(id) else {
                continue;
            };
            let b = self.buffer(id).expect("a buffer of the list");
            let pos = b.marks.get(&'"').copied().unwrap_or(Mark {
                line: 0,
                col: 0,
                coladd: 0,
            });
            bufs.push(BufItem {
                pos,
                fname: fname.into_bytes(),
                additional: b.additional.clone(),
            });
        }
        Item {
            ty: BUFFER_LIST,
            ts: undo::now(),
            entry: Entry::BufferList(bufs),
            additional: AdditionalData::default(),
        }
    }

    /// `shada_init_jumps`: the jump list as entries (after `setpcmark` and cleanup).
    fn shada_init_jumps(&mut self, removable: &HashSet<usize>) -> Vec<Item> {
        self.set_jump();
        self.cleanup_jumplist(false);
        let jumps = self.win.jumps.clone();
        let adds = self.win.jump_add.clone();
        let mut out = Vec::new();
        for (i, (buf, mk, ts, fname)) in jumps.iter().cloned().enumerate() {
            if mk.line == usize::MAX {
                continue;
            }
            let fname = if buf == 0 {
                let Some(f) = fname else { continue };
                f
            } else {
                if self.shada_ignore_buf(buf, removable) {
                    continue;
                }
                let Some(f) = self.buf_fname(buf) else {
                    continue;
                };
                f
            };
            out.push(Item {
                ty: JUMP,
                ts,
                entry: Entry::Mark {
                    ty: JUMP,
                    name: 0,
                    mark: mk,
                    fname: fname.into_bytes(),
                },
                additional: adds.get(i).cloned().unwrap_or_default(),
            });
        }
        out
    }

    /// `shada_initialize_registers`: the registers ShaDa keeps.
    fn shada_initialize_registers(&mut self, max_reg_lines: i64) -> Vec<Option<Item>> {
        let mut regs: Vec<Option<Item>> = vec![None; 37];
        for (name, lines, kind, unnamed, ts, add) in self.regs.saved() {
            if max_reg_lines >= 0 && lines.len() as i64 > max_reg_lines {
                continue;
            }
            let (ty, width) = match kind {
                RegKind::Char => (0i64, 0i64),
                RegKind::Line => (1, 0),
                RegKind::Block(w) => (2, w as i64),
            };
            if let Some(idx) = reg_index(name as u8) {
                regs[idx] = Some(Item {
                    ty: REGISTER,
                    ts,
                    entry: Entry::Register {
                        name: name as u8,
                        ty,
                        width,
                        contents: lines
                            .into_iter()
                            .map(|l| super::bytestr::decode(&l).into_owned())
                            .collect(),
                        unnamed,
                    },
                    additional: add,
                });
            }
        }
        regs
    }

    /// `add_search_pattern`: the current search or substitute pattern as an entry.
    fn cur_search_item(&self, sub: bool) -> Option<Item> {
        let pat_state = if sub {
            self.sub_pat.as_ref()
        } else {
            self.search_pat.as_ref()
        }?;
        let shada = &self.global_opts.shada;
        let search_highlighted =
            !(self.noh_done || super::super::options::find_shada_parameter(shada, b'h').is_some());
        let search_last_used = !self.last_sub_used;
        let is_last_used = sub ^ search_last_used;
        let defaults = SearchPat::default();
        let sp = SearchPat {
            magic: pat_state.magic,
            smartcase: !pat_state.no_scs,
            has_line_offset: if sub {
                defaults.has_line_offset
            } else {
                matches!(pat_state.offset, Offset::Lines(_))
            },
            place_cursor_at_end: if sub {
                defaults.place_cursor_at_end
            } else {
                matches!(pat_state.offset, Offset::End(_))
            },
            offset: if sub {
                defaults.offset
            } else {
                match pat_state.offset {
                    Offset::None => 0,
                    Offset::Lines(n) | Offset::Start(n) | Offset::End(n) => n as i64,
                }
            },
            is_last_used,
            is_substitute_pattern: sub,
            highlighted: is_last_used && search_highlighted,
            search_backward: !sub && pat_state.back,
            pat: pat_state.pat.as_bytes().to_vec(),
        };
        Some(Item {
            ty: SEARCH_PATTERN,
            ts: pat_state.timestamp,
            entry: Entry::Search(sp),
            additional: pat_state.additional.clone(),
        })
    }

    // ---- writing -------------------------------------------------------------------------------------------------------------

    pub fn shada_write_exit(&mut self) {
        if self.global_opts.shada.is_empty() {
            return;
        }
        self.shada_write_file(None, false);
    }

    /// `shada_write_file`: writes (or merges into) the file; false on failure.
    fn shada_write_file(&mut self, file: Option<&str>, nomerge: bool) -> bool {
        let Some(fname) = self.shada_filename(file) else {
            return false;
        };
        let mut nomerge = nomerge;
        let mut reader: Option<Vec<u8>> = None;
        let mut tempname: Option<String> = None;
        let mut writer: Option<fs::File> = None;
        let perm: u32;
        if !nomerge {
            match fs::read(&fname) {
                Ok(data) => reader = Some(data),
                Err(e) => {
                    if e.kind() != io::ErrorKind::NotFound {
                        self.error(format!("E886: System error while opening ShaDa file {fname} for reading to merge before writing it: {}", os_err(&e)));
                    }
                    nomerge = true;
                }
            }
        }
        if !nomerge {
            perm = {
                let existing_perm = fs::metadata(&fname)
                    .map(|m| m.permissions().mode())
                    .unwrap_or(0o600);
                (existing_perm & 0o777) | 0o600
            };
            let open = |t: &str| {
                OpenOptions::new()
                    .write(true)
                    .create_new(true)
                    .custom_flags(libc::O_NOFOLLOW)
                    .mode(perm)
                    .open(t)
            };
            // `shada_open_tmp`: the first free `.tmp.X`; when all exist, the oldest one (by mtime seconds) is removed and taken (0.13).
            let mut oldest: Option<(String, i64)> = None;
            for c in b'a'..=b'z' {
                let t = format!("{fname}.tmp.{}", c as char);
                match open(&t) {
                    Ok(f) => {
                        (writer, tempname) = (Some(f), Some(t));
                        break;
                    }
                    Err(e)
                        if matches!(e.raw_os_error(), Some(libc::EEXIST) | Some(libc::ELOOP)) =>
                    {
                        if let Ok(m) = fs::symlink_metadata(&t)
                            && oldest.as_ref().is_none_or(|(_, o)| m.mtime() < *o)
                        {
                            oldest = Some((t, m.mtime()));
                        }
                    }
                    Err(e) => {
                        self.error(format!("E886: System error while opening temporary ShaDa file {t} for writing: {}", os_err(&e)));
                        return false;
                    }
                }
            }
            if writer.is_none() {
                match oldest
                    .filter(|(t, _)| fs::remove_file(t).is_ok())
                    .and_then(|(t, _)| open(&t).ok().map(|f| (f, t)))
                {
                    Some((f, t)) => (writer, tempname) = (Some(f), Some(t)),
                    None => {
                        self.error(format!(
                            "E138: All {fname}.tmp.X files exist, cannot write ShaDa file!"
                        ));
                        return false;
                    }
                }
            }
        }
        if nomerge {
            if let Some(parent) = std::path::Path::new(&fname)
                .parent()
                .filter(|p| !p.as_os_str().is_empty())
                && !parent.is_dir()
                && let Err(e) = fs::create_dir_all(parent)
            {
                self.error(format!(
                    "E886: Failed to create directory {} for writing ShaDa file: {}",
                    parent.display(),
                    os_err(&e)
                ));
                return false;
            }
            match OpenOptions::new()
                .write(true)
                .create(true)
                .truncate(true)
                .mode(0o600)
                .open(&fname)
            {
                Ok(f) => writer = Some(f),
                Err(e) => {
                    self.error(format!(
                        "E886: System error while opening ShaDa file {fname} for writing: {}",
                        os_err(&e)
                    ));
                    return false;
                }
            }
        }
        let Some(mut w) = writer else { return false };
        let mut body = Vec::new();
        let res = self.shada_write_body(reader.as_deref(), &mut body);
        let write_ok = w.write_all(&body).and_then(|_| w.flush());
        if let Err(e) = write_ok {
            self.error(format!(
                "E886: System error while writing ShaDa file: {}",
                os_err(&e)
            ));
            if let Some(t) = &tempname {
                let _ = fs::remove_file(t);
            }
            return false;
        }
        drop(w);
        if nomerge {
            return true;
        }
        let temp = tempname.expect("temp name");
        let mut did_remove = false;
        if res == WriteResult::Successful {
            let meta = fs::metadata(&fname);
            let writable = match &meta {
                Ok(m) => {
                    if m.is_dir() {
                        false
                    } else {
                        // SAFETY: `getuid`/`getgid` only read the ids of the process.
                        let (uid, gid) = unsafe { (libc::getuid(), libc::getgid()) };
                        if uid == 0 {
                            true
                        } else if m.uid() == uid {
                            m.mode() & 0o200 != 0
                        } else if m.gid() == gid {
                            m.mode() & 0o020 != 0
                        } else {
                            m.mode() & 0o002 != 0
                        }
                    }
                }
                Err(_) => true,
            };
            if !writable {
                self.error(format!("E137: ShaDa file is not writable: {fname}"));
            } else if let Err(e) = fs::rename(&temp, &fname) {
                self.error(format!(
                    "E136: Can't rename ShaDa file from {temp} to {fname}!"
                ));
                let _ = e;
            } else {
                did_remove = true;
                let _ = fs::remove_file(&temp);
            }
        } else if res == WriteResult::ReadNotShaDa {
            self.error(format!(
                "E136: Did not rename {temp} because {fname} does not look like a ShaDa file"
            ));
        } else {
            self.error(format!(
                "E136: Did not rename {temp} to {fname} because there were errors during writing it"
            ));
        }
        if !did_remove {
            self.error(format!(
                "E136: Do not forget to remove {temp} or rename it manually to {fname}."
            ));
        }
        true
    }

    /// `shada_write`: the file bytes, merging `reader` when present.
    fn shada_write_body(&mut self, reader: Option<&[u8]>, out: &mut Vec<u8>) -> WriteResult {
        let max_kbyte_i =
            super::super::options::shada_parameter(&self.global_opts.shada, b's').unwrap_or(-1);
        let max_kbyte_i = if max_kbyte_i < 0 { 10 } else { max_kbyte_i };
        if max_kbyte_i == 0 {
            return WriteResult::Successful;
        }
        let max_kbyte = max_kbyte_i as usize;
        let shada = self.global_opts.shada.clone();
        let dump_global_vars = super::super::options::find_shada_parameter(&shada, b'!').is_some();
        let mut max_reg_lines = super::super::options::shada_parameter(&shada, b'<').unwrap_or(-1);
        if max_reg_lines < 0 {
            max_reg_lines = super::super::options::shada_parameter(&shada, b'"').unwrap_or(-1);
        }
        let dump_registers = max_reg_lines != 0;
        let removable = self.find_removable_bufs();
        let num_marked_files = super::super::options::shada_parameter(&shada, b'\'')
            .unwrap_or(-1)
            .max(0) as usize;
        let dump_global_marks =
            super::super::options::shada_parameter(&shada, b'f').unwrap_or(-1) != 0;
        let mut wms = WriteState::new();
        let mut dump_history = false;
        for i in 0..5 {
            let c = match i {
                0 => b':',
                1 => b'/',
                2 => b'=',
                3 => b'@',
                _ => b'>',
            };
            let mut num_saved = super::super::options::shada_parameter(&shada, c).unwrap_or(-1);
            if num_saved == -1 {
                num_saved = i64::try_from(self.buf.opts.history).unwrap_or(0);
            }
            if num_saved > 0 {
                dump_history = true;
                wms.dump_history[i] = true;
                wms.hms[i] = Some(HistoryMerger::new(
                    i,
                    num_saved as usize,
                    self.history.entries(i),
                ));
            }
        }
        let mut ret = WriteResult::Successful;
        // Set b_last_cursor for all windows, so `'"` is the cursor position.
        let (cur_id, cur_pos) = (self.buf.id, self.mark_at(self.offset()));
        if let Some(b) = self.buffer_mut(cur_id) {
            b.marks.insert('"', cur_pos);
            b.mark_meta.insert('"', (undo::now(), Default::default()));
        }
        let wins: Vec<(usize, usize, usize)> = self
            .windows
            .iter()
            .map(|w| (w.buf, w.line, w.col))
            .collect();
        for (buf, line, col) in wins {
            let col_byte = self.buffer(buf).map_or(col, |b| {
                let text = b.doc.text();
                let l = text.line(line.min(text.line_count().saturating_sub(1)));
                l.char_indices().nth(col).map_or(l.len(), |(i, _)| i)
            });
            if let Some(b) = self.buffer_mut(buf) {
                b.marks.insert(
                    '"',
                    Mark {
                        line,
                        col: col_byte,
                        coladd: 0,
                    },
                );
                b.mark_meta.insert('"', (undo::now(), Default::default()));
            }
        }
        // Header.
        let header = HeaderItem {
            ts: undo::now(),
            map: vec![
                ("generator", HeaderVal::Str(b"rim".to_vec())),
                (
                    "version",
                    HeaderVal::Str(format!("RIM v{}", env!("CARGO_PKG_VERSION")).into_bytes()),
                ),
                ("max_kbyte", HeaderVal::Int(max_kbyte_i)),
                ("pid", HeaderVal::Int(i64::from(std::process::id()))),
                ("encoding", HeaderVal::Str(b"utf-8".to_vec())),
            ],
        };
        self.pack_header(out, &header);
        // Buffer list.
        if super::super::options::find_shada_parameter(&shada, b'%').is_some() {
            let item = self.shada_get_buflist(&removable);
            if self.pack_item(out, item, 0) == WriteResult::Failed {
                return WriteResult::Failed;
            }
        }
        // Global variables.
        if dump_global_vars {
            let cur_ts = undo::now();
            let names: Vec<String> = self.vars.borrow().keys().map(|s| s.to_string()).collect();
            for name in names {
                if !var_flavour_shada(&name) {
                    continue;
                }
                let Some(value) = self.vars.borrow().get(&name).cloned() else {
                    continue;
                };
                if matches!(value, Value::Func(_) | Value::Partial(_)) {
                    continue;
                }
                let item = Item {
                    ty: VARIABLE,
                    ts: cur_ts,
                    entry: Entry::Variable {
                        name: var_name_bytes(&name),
                        value,
                    },
                    additional: AdditionalData::default(),
                };
                match self.pack_item(out, item, max_kbyte) {
                    WriteResult::Failed => return WriteResult::Failed,
                    WriteResult::Successful => {
                        wms.dumped_variables.insert(name.into_bytes());
                    }
                    _ => {}
                }
            }
        }
        if num_marked_files > 0 {
            wms.jumps = self.shada_init_jumps(&removable);
        }
        if wms.dump_history[1] {
            // Search pattern, substitute pattern and replacement.
            wms.search_pattern = self.cur_search_item(false);
            wms.sub_search_pattern = self.cur_search_item(true);
            if let Some((raw, ts, add)) = &self.sub_raw {
                wms.replacement = Some(Item {
                    ty: SUB_STRING,
                    ts: *ts,
                    entry: Entry::SubString(raw.as_bytes().to_vec()),
                    additional: add.clone(),
                });
            }
        }
        if dump_global_marks {
            let mut digit_mark_idx = 0usize;
            for name in (b'A'..=b'Z').chain(b'0'..=b'9') {
                let c = char::from(name);
                let data: Option<(Mark, String, i64, AdditionalData)> =
                    if let Some(&id) = self.file_mark_owner.get(&c) {
                        if self.buffer(id).is_none() || removable.contains(&id) {
                            None
                        } else if let Some(mk) = self
                            .buffer(id)
                            .and_then(|b| b.marks.get(&c).copied())
                            .filter(|m| m.line != usize::MAX)
                            && let Some(fname) = self.buf_fname(id)
                        {
                            let (ts, add) = self
                                .file_mark_meta
                                .get(&c)
                                .cloned()
                                .unwrap_or((0, Default::default()));
                            Some((mk, fname, ts, add))
                        } else {
                            None
                        }
                    } else if let Some(p) = self.pending_marks.get(&c) {
                        if self.shada_removable(&p.fname) {
                            None
                        } else {
                            Some((p.mark, p.fname.clone(), p.timestamp, p.additional.clone()))
                        }
                    } else {
                        None
                    };
                let Some((mk, fname, ts, add)) = data else {
                    continue;
                };
                let item = Item {
                    ty: GLOBAL_MARK,
                    ts,
                    entry: Entry::Mark {
                        ty: GLOBAL_MARK,
                        name,
                        mark: mk,
                        fname: fname.into_bytes(),
                    },
                    additional: add,
                };
                if name.is_ascii_digit() {
                    replace_numbered_mark(&mut wms, digit_mark_idx, item);
                    digit_mark_idx += 1;
                } else if let Some(idx) = mark_global_index(name) {
                    wms.global_marks[idx] = Some(item);
                }
            }
        }
        if dump_registers {
            wms.registers = self.shada_initialize_registers(max_reg_lines);
        }
        if num_marked_files > 0 {
            for b in self.all_buffers() {
                if self.shada_ignore_buf(b.id, &removable) {
                    continue;
                }
                let Some(fname) = self.buf_fname(b.id) else {
                    continue;
                };
                let fname_bytes = fname.into_bytes();
                let fm = wms.file_marks.entry(fname_bytes.clone()).or_default();
                let mut names: Vec<u8> = (b'a'..=b'z').collect();
                names.extend(*b"\"^.");
                for name in names {
                    let c = char::from(name);
                    let Some(mk) = b.marks.get(&c).copied().filter(|m| m.line != usize::MAX) else {
                        continue;
                    };
                    let (ts, add) = b
                        .mark_meta
                        .get(&c)
                        .cloned()
                        .unwrap_or((0, Default::default()));
                    if ts > fm.greatest_timestamp {
                        fm.greatest_timestamp = ts;
                    }
                    let ty = if name == b'"' { b'"' } else { name };
                    let idx = mark_local_index(name).expect("known local mark");
                    let _ = ty;
                    fm.marks[idx] = Some(Item {
                        ty: LOCAL_MARK,
                        ts,
                        entry: Entry::Mark {
                            ty: LOCAL_MARK,
                            name,
                            mark: mk,
                            fname: fname_bytes.clone(),
                        },
                        additional: add,
                    });
                }
                for (i, mk) in b.changes.iter().copied().enumerate() {
                    let (ts, add) = b
                        .changes_meta
                        .get(i)
                        .cloned()
                        .unwrap_or((0, Default::default()));
                    if ts > fm.greatest_timestamp {
                        fm.greatest_timestamp = ts;
                    }
                    fm.changes.push(Item {
                        ty: CHANGE,
                        ts,
                        entry: Entry::Mark {
                            ty: CHANGE,
                            name: 0,
                            mark: mk,
                            fname: fname_bytes.clone(),
                        },
                        additional: add,
                    });
                }
            }
        }
        if let Some(data) = reader {
            let flags = READ_UNDISABLEABLE
                | READ_UNKNOWN
                | if dump_history { READ_HISTORY } else { 0 }
                | if dump_registers { READ_REGISTERS } else { 0 }
                | if dump_global_vars { READ_VARIABLES } else { 0 }
                | if dump_global_marks {
                    READ_GLOBALMARKS
                } else {
                    0
                }
                | if num_marked_files > 0 {
                    READ_LOCALMARKS | READ_CHANGES
                } else {
                    0
                };
            let r = self.shada_read_when_writing(data, flags, max_kbyte, &mut wms, out);
            if r != WriteResult::Successful {
                ret = r;
                if r == WriteResult::Failed || r == WriteResult::ReadNotShaDa {
                    return ret;
                }
            }
        }
        // '0 mark is the current cursor position.
        if dump_global_marks
            && !self.shada_ignore_buf(cur_id, &removable)
            && let Some(fname) = self.buf_fname(cur_id)
        {
            let item = Item {
                ty: GLOBAL_MARK,
                ts: undo::now(),
                entry: Entry::Mark {
                    ty: GLOBAL_MARK,
                    name: b'0',
                    mark: cur_pos,
                    fname: fname.into_bytes(),
                },
                additional: AdditionalData::default(),
            };
            replace_numbered_mark(&mut wms, 0, item);
        }
        macro_rules! pack_opt {
            ($e:expr) => {
                if let Some(item) = $e {
                    if self.pack_item(out, item, max_kbyte) == WriteResult::Failed {
                        return WriteResult::Failed;
                    }
                }
            };
        }
        for e in &mut wms.global_marks {
            pack_opt!(e.take());
        }
        for e in &mut wms.numbered_marks {
            pack_opt!(e.take());
        }
        for e in &mut wms.registers {
            pack_opt!(e.take());
        }
        for e in std::mem::take(&mut wms.jumps) {
            if self.pack_item(out, e, max_kbyte) == WriteResult::Failed {
                return WriteResult::Failed;
            }
        }
        pack_opt!(wms.search_pattern.take());
        pack_opt!(wms.sub_search_pattern.take());
        pack_opt!(wms.replacement.take());
        let mut files: Vec<(Vec<u8>, FileMarks)> =
            std::mem::take(&mut wms.file_marks).into_iter().collect();
        files.sort_by(|a, b| {
            b.1.greatest_timestamp
                .cmp(&a.1.greatest_timestamp)
                .then_with(|| a.0.cmp(&b.0))
        });
        let to_dump = num_marked_files.min(files.len());
        for (_, mut f) in files.into_iter().take(to_dump) {
            for m in &mut f.marks {
                pack_opt!(m.take());
            }
            for c in std::mem::take(&mut f.changes) {
                if self.pack_item(out, c, max_kbyte) == WriteResult::Failed {
                    return WriteResult::Failed;
                }
            }
            for c in std::mem::take(&mut f.additional_marks) {
                if self.pack_item(out, c, 0) == WriteResult::Failed {
                    return WriteResult::Failed;
                }
            }
        }
        if dump_history {
            for i in 0..5 {
                if !wms.dump_history[i] {
                    continue;
                }
                let Some(m) = wms.hms[i].as_mut() else {
                    continue;
                };
                m.finish();
                for e in &m.list {
                    let item = Item {
                        ty: HISTORY_ENTRY,
                        ts: e.timestamp,
                        entry: Entry::History {
                            histtype: i as u8,
                            string: e.text.as_bytes().to_vec(),
                            sep: e.sep as u8,
                        },
                        additional: e.additional.clone(),
                    };
                    if self.pack_item(out, item, max_kbyte) == WriteResult::Failed {
                        return WriteResult::Failed;
                    }
                }
            }
        }
        ret
    }

    /// `shada_read_when_writing`: merges the old file into `wms`, packing unmergeable entries to `out`.
    fn shada_read_when_writing(
        &mut self,
        data: &[u8],
        flags: u32,
        max_kbyte: usize,
        wms: &mut WriteState,
        out: &mut Vec<u8>,
    ) -> WriteResult {
        let mut c = Cur { d: data, p: 0 };
        loop {
            let item = match self.read_next_item(&mut c, flags, max_kbyte) {
                Read::Finished => return WriteResult::Successful,
                Read::NotShaDa => return WriteResult::ReadNotShaDa,
                Read::Malformed => continue,
                Read::Success(item) => item,
            };
            let ts = item.ts;
            let add = item.additional.clone();
            match item.entry.clone() {
                Entry::Unknown { .. } => {
                    if self.pack_item(out, item, 0) == WriteResult::Failed {
                        return WriteResult::Failed;
                    }
                }
                Entry::Search(sp) => {
                    let is_sub = sp.is_substitute_pattern;
                    let cur = if is_sub {
                        self.sub_pat.as_ref()
                    } else {
                        self.search_pat.as_ref()
                    };
                    if cur.is_none() {
                        let cur_ts = if is_sub {
                            self.sub_pat.as_ref()
                        } else {
                            self.search_pat.as_ref()
                        }
                        .map_or(0, |p| p.timestamp);
                        if cur_ts >= ts {
                            continue;
                        }
                    }
                    let slot = if is_sub {
                        &mut wms.sub_search_pattern
                    } else {
                        &mut wms.search_pattern
                    };
                    if let Some(old) = slot {
                        if old.ts >= ts {
                            continue;
                        }
                        *old = item;
                    } else {
                        *slot = Some(item);
                    }
                }
                Entry::SubString(_) => {
                    if let Some(old) = &wms.replacement {
                        if old.ts >= ts {
                            continue;
                        }
                        wms.replacement = Some(item);
                    } else {
                        wms.replacement = Some(item);
                    }
                }
                Entry::History {
                    histtype,
                    string,
                    sep,
                } => {
                    let t = usize::from(histtype);
                    if t >= 5 {
                        if self.pack_item(out, item, 0) == WriteResult::Failed {
                            return WriteResult::Failed;
                        }
                        continue;
                    }
                    let Some(m) = wms.hms[t].as_mut() else {
                        continue;
                    };
                    if m.capacity == 0 {
                        continue;
                    }
                    let text = String::from_utf8_lossy(&string).into_owned();
                    m.insert(
                        crate::editor::cmdhist::HistEntry {
                            num: 0,
                            text,
                            sep: sep_char(sep),
                            timestamp: ts,
                            additional: add,
                        },
                        true,
                    );
                }
                Entry::Register { name, .. } => {
                    let Some(idx) = reg_index(name) else {
                        if self.pack_item(out, item, 0) == WriteResult::Failed {
                            return WriteResult::Failed;
                        }
                        continue;
                    };
                    if idx >= 37 {
                        if self.pack_item(out, item, 0) == WriteResult::Failed {
                            return WriteResult::Failed;
                        }
                        continue;
                    }
                    if wms.registers[idx].is_none() {
                        let lower = char::from(name).to_ascii_lowercase();
                        let empty = self
                            .regs
                            .get_key(lower)
                            .is_some_and(|r| r.text.is_empty() && r.kind == RegKind::Char);
                        let cur_ts = self.regs.timestamp_of(lower).unwrap_or(0);
                        if empty && cur_ts >= ts {
                            continue;
                        }
                    }
                    if let Some(old) = &wms.registers[idx] {
                        if old.ts >= ts {
                            continue;
                        }
                        wms.registers[idx] = Some(item);
                    } else {
                        wms.registers[idx] = Some(item);
                    }
                }
                Entry::Variable { name, .. } => {
                    if wms.dumped_variables.contains(&name) {
                        continue;
                    }
                    if self.pack_item(out, item, 0) == WriteResult::Failed {
                        return WriteResult::Failed;
                    }
                }
                Entry::Mark {
                    ty,
                    name,
                    mark,
                    fname,
                } if ty == GLOBAL_MARK => {
                    if name.is_ascii_digit() {
                        let mut processed = false;
                        for i in (1..=EXTRA_MARKS).rev() {
                            let Some(existing) = wms.numbered_marks[i - 1].clone() else {
                                continue;
                            };
                            if existing.ts == ts
                                && existing.additional.len() == 0
                                && item.additional.len() == 0
                                && let Entry::Mark {
                                    mark: em,
                                    fname: ef,
                                    ..
                                } = &existing.entry
                                && same_mark(em, &mark)
                                && *ef == fname
                            {
                                processed = true;
                                break;
                            }
                            if existing.ts >= ts {
                                processed = true;
                                if i < EXTRA_MARKS {
                                    replace_numbered_mark(wms, i, item.clone());
                                }
                                break;
                            }
                        }
                        if !processed {
                            replace_numbered_mark(wms, 0, item);
                        }
                    } else {
                        let Some(idx) = mark_global_index(name) else {
                            if self.pack_item(out, item, 0) == WriteResult::Failed {
                                return WriteResult::Failed;
                            }
                            continue;
                        };
                        let cur_ts = self.file_mark_timestamp(char::from(name));
                        let slot = if idx < NMARKS {
                            &mut wms.global_marks[idx]
                        } else {
                            &mut wms.numbered_marks[idx - NMARKS]
                        };
                        if let Some(old) = slot {
                            if old.ts >= ts {
                                continue;
                            }
                            *slot = Some(item);
                        } else if cur_ts >= ts {
                            continue;
                        } else {
                            *slot = Some(item);
                        }
                    }
                }
                Entry::Mark {
                    ty: JUMP,
                    name: _,
                    mark,
                    fname,
                } => {
                    let mut i = wms.jumps.len() as isize;
                    while i > 0 {
                        let jl = &wms.jumps[i as usize - 1];
                        if jl.ts <= ts {
                            if let Entry::Mark {
                                mark: em,
                                fname: ef,
                                ..
                            } = &jl.entry
                                && same_mark(em, &mark)
                                && *ef == fname
                            {
                                i = -1;
                            }
                            break;
                        }
                        i -= 1;
                    }
                    if i < 0 {
                        continue;
                    }
                    let new = Item {
                        ty: JUMP,
                        ts,
                        entry: Entry::Mark {
                            ty: JUMP,
                            name: 0,
                            mark,
                            fname,
                        },
                        additional: add,
                    };
                    if i > 0 {
                        if wms.jumps.len() == LIST_MAX {
                            let pos = i - 1;
                            wms.jumps.remove(0);
                            wms.jumps.insert(pos as usize, new);
                        } else if i as usize == wms.jumps.len() {
                            wms.jumps.push(new);
                        } else {
                            wms.jumps.insert(i as usize, new);
                        }
                    } else {
                        if wms.jumps.len() == LIST_MAX {
                            continue;
                        }
                        wms.jumps.insert(0, new);
                    }
                }
                Entry::Mark {
                    ty,
                    name,
                    mark,
                    fname,
                } if ty == LOCAL_MARK || ty == CHANGE => {
                    let fname_str = String::from_utf8_lossy(&fname).into_owned();
                    if self.shada_removable(&fname_str) {
                        continue;
                    }
                    let fm = wms.file_marks.entry(fname.clone()).or_default();
                    if ts > fm.greatest_timestamp {
                        fm.greatest_timestamp = ts;
                    }
                    if ty == LOCAL_MARK {
                        let Some(idx) = mark_local_index(name) else {
                            fm.additional_marks.push(item);
                            continue;
                        };
                        if let Some(old) = &fm.marks[idx] {
                            if old.ts >= ts {
                                continue;
                            }
                            fm.marks[idx] = Some(item);
                        } else {
                            // A mark of a buffer in memory that is newer stays.
                            let cur_ts = self
                                .all_buffers()
                                .iter()
                                .find(|b| {
                                    b.path
                                        .as_deref()
                                        .map(|p| {
                                            super::expand::fname_eq(
                                                &super::full_name(&p.display().to_string(), false),
                                                &fname_str,
                                            )
                                        })
                                        .unwrap_or(false)
                                })
                                .and_then(|b| b.mark_meta.get(&char::from(name)).map(|m| m.0));
                            if cur_ts.is_some_and(|t| t >= ts) {
                                continue;
                            }
                            fm.marks[idx] = Some(item);
                        }
                    } else {
                        let mut i = fm.changes.len() as isize;
                        while i > 0 {
                            let jl = &fm.changes[i as usize - 1];
                            if jl.ts <= ts {
                                if let Entry::Mark { mark: m, .. } = &jl.entry
                                    && same_mark(m, &mark)
                                {
                                    i = -1;
                                }
                                break;
                            }
                            i -= 1;
                        }
                        if i < 0 {
                            continue;
                        }
                        if i > 0 && fm.changes.len() == LIST_MAX {
                            // Neovim frees the oldest before marklist_insert; it is dropped below.
                        }
                        let pos;
                        if i > 0 {
                            if fm.changes.len() == LIST_MAX {
                                pos = i - 1;
                                fm.changes.remove(0);
                                fm.changes.insert(pos as usize, item);
                            } else if i as usize == fm.changes.len() {
                                pos = i;
                                fm.changes.push(item);
                            } else {
                                pos = i;
                                fm.changes.insert(i as usize, item);
                            }
                        } else {
                            if fm.changes.len() == LIST_MAX {
                                continue;
                            }
                            pos = 0;
                            fm.changes.insert(0, item);
                        }
                        let _ = pos;
                    }
                }
                Entry::Mark { .. } => {}
                Entry::BufferList(_) => {}
            }
        }
    }

    /// `shada_pack_entry`: writes one item, or nothing when its body is too big.
    fn pack_item(&mut self, out: &mut Vec<u8>, item: Item, max_kbyte: usize) -> WriteResult {
        let mut ret = WriteResult::Successful;
        let body = match self.pack_body(&item) {
            Some(b) => b,
            None => {
                ret = WriteResult::IgnError;
                Vec::new()
            }
        };
        if !max_kbyte_ok(&body, max_kbyte) {
            return ret;
        }
        if ret == WriteResult::IgnError && matches!(item.entry, Entry::Variable { .. }) {
            return ret;
        }
        let ty = if let Entry::Unknown { ty, .. } = &item.entry {
            *ty
        } else {
            item.ty
        };
        mp_uint(out, ty);
        mp_uint(out, item.ts as u64);
        if !body.is_empty() {
            mp_uint(out, body.len() as u64);
            out.extend_from_slice(&body);
        }
        ret
    }

    fn pack_header(&self, out: &mut Vec<u8>, h: &HeaderItem) {
        let mut d = Vec::new();
        mp_map(&mut d, h.map.len());
        for (k, v) in &h.map {
            mp_str(&mut d, k.as_bytes());
            match v {
                HeaderVal::Str(s) => mp_bin(&mut d, s),
                HeaderVal::Int(n) => mp_integer(&mut d, *n),
            }
        }
        mp_uint(out, HEADER);
        mp_uint(out, h.ts as u64);
        mp_uint(out, d.len() as u64);
        out.extend_from_slice(&d);
    }

    fn pack_body(&mut self, item: &Item) -> Option<Vec<u8>> {
        let mut d = Vec::new();
        let ad = &item.additional;
        match &item.entry {
            Entry::Unknown { contents, .. } => return Some(contents.clone()),
            Entry::Search(sp) => {
                let def = SearchPat::default();
                let n = 1
                    + usize::from(sp.magic != def.magic)
                    + usize::from(sp.is_last_used != def.is_last_used)
                    + usize::from(sp.smartcase != def.smartcase)
                    + usize::from(sp.has_line_offset != def.has_line_offset)
                    + usize::from(sp.place_cursor_at_end != def.place_cursor_at_end)
                    + usize::from(sp.is_substitute_pattern != def.is_substitute_pattern)
                    + usize::from(sp.highlighted != def.highlighted)
                    + usize::from(sp.offset != def.offset)
                    + usize::from(sp.search_backward != def.search_backward)
                    + ad.len();
                mp_map(&mut d, n);
                mp_str(&mut d, b"sp");
                mp_bin(&mut d, &sp.pat);
                if sp.magic != def.magic {
                    mp_str(&mut d, b"sm");
                    mp_bool(&mut d, sp.magic);
                }
                if sp.is_last_used != def.is_last_used {
                    mp_str(&mut d, b"su");
                    mp_bool(&mut d, sp.is_last_used);
                }
                if sp.smartcase != def.smartcase {
                    mp_str(&mut d, b"sc");
                    mp_bool(&mut d, sp.smartcase);
                }
                if sp.has_line_offset != def.has_line_offset {
                    mp_str(&mut d, b"sl");
                    mp_bool(&mut d, sp.has_line_offset);
                }
                if sp.place_cursor_at_end != def.place_cursor_at_end {
                    mp_str(&mut d, b"se");
                    mp_bool(&mut d, sp.place_cursor_at_end);
                }
                if sp.is_substitute_pattern != def.is_substitute_pattern {
                    mp_str(&mut d, b"ss");
                    mp_bool(&mut d, sp.is_substitute_pattern);
                }
                if sp.highlighted != def.highlighted {
                    mp_str(&mut d, b"sh");
                    mp_bool(&mut d, sp.highlighted);
                }
                if sp.search_backward != def.search_backward {
                    mp_str(&mut d, b"sb");
                    mp_bool(&mut d, sp.search_backward);
                }
                if sp.offset != def.offset {
                    mp_str(&mut d, b"so");
                    mp_integer(&mut d, sp.offset);
                }
                push_additional(&mut d, ad);
            }
            Entry::SubString(sub) => {
                mp_array(&mut d, 1 + ad.len());
                mp_bin(&mut d, sub);
                push_additional(&mut d, ad);
            }
            Entry::History {
                histtype,
                string,
                sep,
            } => {
                let is_search = *histtype == HIST_SEARCH;
                mp_array(&mut d, 2 + usize::from(is_search) + ad.len());
                mp_uint(&mut d, u64::from(*histtype));
                mp_bin(&mut d, string);
                if is_search {
                    mp_uint(&mut d, u64::from(*sep));
                }
                push_additional(&mut d, ad);
            }
            Entry::Register {
                name,
                ty,
                width,
                contents,
                unnamed,
            } => {
                let n = 2
                    + usize::from(*ty != 0)
                    + usize::from(*width != 0)
                    + usize::from(*unnamed)
                    + ad.len();
                mp_map(&mut d, n);
                mp_str(&mut d, b"rc");
                mp_array(&mut d, contents.len());
                for l in contents {
                    mp_bin(&mut d, l);
                }
                mp_str(&mut d, b"n");
                mp_uint(&mut d, u64::from(*name));
                if *ty != 0 {
                    mp_str(&mut d, b"rt");
                    mp_uint(&mut d, *ty as u64);
                }
                if *width != 0 {
                    mp_str(&mut d, b"rw");
                    mp_uint(&mut d, *width as u64);
                }
                if *unnamed {
                    mp_str(&mut d, b"ru");
                    mp_bool(&mut d, true);
                }
                push_additional(&mut d, ad);
            }
            Entry::Variable { name, value } => {
                let is_blob = matches!(value, Value::Blob(_));
                mp_array(&mut d, 2 + usize::from(is_blob) + ad.len());
                mp_bin(&mut d, name);
                let desc = format!("variable g:{}", String::from_utf8_lossy(name));
                let Some(packed) = msgpack_of(self, value, &desc) else {
                    self.error(format!(
                        "E574: Failed to write variable {}",
                        String::from_utf8_lossy(name)
                    ));
                    return None;
                };
                d.extend_from_slice(&packed);
                if is_blob {
                    mp_integer(&mut d, VAR_TYPE_BLOB);
                }
                push_additional(&mut d, ad);
            }
            Entry::Mark {
                ty,
                name,
                mark,
                fname,
            } => {
                let def_name = if matches!(*ty, GLOBAL_MARK | LOCAL_MARK) {
                    b'"'
                } else {
                    0
                };
                let lnum = mark.line as i64 + 1;
                let col = mark.col as i64;
                let n = 1
                    + usize::from(lnum != 1)
                    + usize::from(col != 0)
                    + usize::from(*name != def_name)
                    + ad.len();
                mp_map(&mut d, n);
                mp_str(&mut d, b"f");
                mp_bin(&mut d, fname);
                if lnum != 1 {
                    mp_str(&mut d, b"l");
                    mp_integer(&mut d, lnum);
                }
                if col != 0 {
                    mp_str(&mut d, b"c");
                    mp_integer(&mut d, col);
                }
                if *name != def_name {
                    mp_str(&mut d, b"n");
                    mp_uint(&mut d, u64::from(*name));
                }
                push_additional(&mut d, ad);
            }
            Entry::BufferList(bufs) => {
                mp_array(&mut d, bufs.len());
                for b in bufs {
                    let lnum = b.pos.line as i64 + 1;
                    let col = b.pos.col as i64;
                    let n = 1 + usize::from(lnum != 1) + usize::from(col != 0) + b.additional.len();
                    mp_map(&mut d, n);
                    mp_str(&mut d, b"f");
                    mp_bin(&mut d, &b.fname);
                    if lnum != 1 {
                        mp_str(&mut d, b"l");
                        mp_uint(&mut d, lnum as u64);
                    }
                    if col != 0 {
                        mp_str(&mut d, b"c");
                        mp_uint(&mut d, col as u64);
                    }
                    push_additional(&mut d, &b.additional);
                }
            }
        }
        Some(d)
    }
}

/// `string_to_array`: the bytes as the lines of a List, readfile-style (a NUL in one is a NL, a final NL adds an empty line).
fn ctx_lines(b: &[u8]) -> Value {
    if b.is_empty() {
        return Value::list(Vec::new());
    }
    let line = |l: &[u8]| {
        super::bytestr::str_value(
            &l.iter()
                .map(|&c| if c == 0 { b'\n' } else { c })
                .collect::<Vec<u8>>(),
        )
    };
    Value::list(b.split(|&c| c == b'\n').map(line).collect())
}

const CTX_REGS: u32 = 1;
const CTX_JUMPS: u32 = 2;
const CTX_BUFS: u32 = 4;
const CTX_GVARS: u32 = 8;
const CTX_SFUNCS: u32 = 16;
const CTX_FUNCS: u32 = 32;
const CTX_ALL: u32 = 63;

impl Editor {
    /// `ctx_save` + `ctx_to_dict` (`context.c`) for the types of `flags`.
    fn ctx_to_dict(&mut self, flags: u32) -> Value {
        let mut parts: [Vec<u8>; 4] = Default::default();
        if flags & CTX_REGS != 0 {
            // `shada_encode_regs`
            for item in self.shada_initialize_registers(-1).into_iter().flatten() {
                self.pack_item(&mut parts[0], item, 0);
            }
        }
        if flags & CTX_JUMPS != 0 {
            let removable = self.find_removable_bufs();
            for item in self.shada_init_jumps(&removable) {
                self.pack_item(&mut parts[1], item, 0);
            }
        }
        if flags & CTX_BUFS != 0 {
            let removable = self.find_removable_bufs();
            let item = self.shada_get_buflist(&removable);
            self.pack_item(&mut parts[2], item, 0);
        }
        if flags & CTX_GVARS != 0 {
            // `shada_encode_gvars`: every global variable but Funcrefs, whatever 'shada' says.
            let cur_ts = undo::now();
            let names: Vec<String> = self.vars.borrow().keys().map(|s| s.to_string()).collect();
            for name in names {
                let Some(value) = self.vars.borrow().get(&name).cloned() else {
                    continue;
                };
                if matches!(value, Value::Func(_) | Value::Partial(_)) {
                    continue;
                }
                let item = Item {
                    ty: VARIABLE,
                    ts: cur_ts,
                    entry: Entry::Variable {
                        name: var_name_bytes(&name),
                        value,
                    },
                    additional: AdditionalData::default(),
                };
                self.pack_item(&mut parts[3], item, 0);
            }
        }
        let mut funcs = Vec::new();
        if flags & (CTX_FUNCS | CTX_SFUNCS) != 0 {
            let scriptonly = flags & CTX_FUNCS == 0;
            for name in self.scripts.funcs.in_order() {
                let isscript = name.starts_with("<SNR>");
                if name.starts_with("<lambda>") || (scriptonly && !isscript) {
                    continue;
                }
                if let Ok(body) = self.exec_impl("nvim_exec2()", &format!("func! {name}"), true) {
                    funcs.push(Value::Str(body.as_str().into()));
                }
            }
        }
        let mut d = super::value::DictMap::new();
        for (k, b) in ["regs", "jumps", "bufs", "gvars"].into_iter().zip(&parts) {
            d.insert(k.into(), ctx_lines(b));
        }
        d.insert("funcs".into(), Value::list(funcs));
        Value::dict(d)
    }
}

/// `nvim_get_context({opts})`.
pub(in crate::editor) fn f_nvim_get_context(e: &mut Editor, a: &[Value]) -> Value {
    let o = match super::usercmd::keydict(&a[0], &["types"]) {
        Ok(o) => o,
        Err(m) if m.is_empty() => {
            return super::usercmd::api_err(
                e,
                "Wrong type for argument 1 when calling nvim_get_context, expecting Dict(context) *",
            );
        }
        Err(m) => return super::usercmd::api_err(e, m),
    };
    let mut flags = CTX_ALL;
    if let Some((_, v)) = o.iter().find(|(k, _)| k == "types") {
        let Value::List(l) = v else {
            let m = format!(
                "Invalid 'types': expected Array, got {}",
                super::usercmd::api_type(v)
            );
            return super::usercmd::api_err(e, m);
        };
        let items: Vec<Value> = l.borrow().iter().cloned().collect();
        if !items.is_empty() {
            flags = 0;
        }
        for it in &items {
            let Value::Str(s) = it else { continue };
            flags |= match &**s {
                "regs" => CTX_REGS,
                "jumps" => CTX_JUMPS,
                "bufs" => CTX_BUFS,
                "gvars" => CTX_GVARS,
                "sfuncs" => CTX_SFUNCS,
                "funcs" => CTX_FUNCS,
                _ => return super::usercmd::api_err(e, format!("Invalid 'type': '{s}'")),
            };
        }
    }
    e.ctx_to_dict(flags)
}

/// `nvim_load_context({dict})`: `ctx_from_dict` and `ctx_load` of every type.
pub(in crate::editor) fn f_nvim_load_context(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Dict(d) = &a[0] else {
        return super::usercmd::api_err(
            e,
            "Wrong type for argument 1 when calling nvim_load_context, expecting Dict",
        );
    };
    let items: Vec<(String, Value)> = d
        .borrow()
        .iter()
        .map(|(k, v)| (k.to_string(), v.clone()))
        .collect();
    let mut parts: [Vec<u8>; 4] = Default::default();
    let mut funcs = Vec::new();
    for (k, v) in &items {
        let Value::List(l) = v else { continue };
        let slot = match k.as_str() {
            "regs" => 0,
            "jumps" => 1,
            "bufs" => 2,
            "gvars" => 3,
            "funcs" => {
                funcs = l.borrow().iter().cloned().collect();
                continue;
            }
            _ => continue,
        };
        match super::mpjson::list_to_buf(l) {
            Some(b) => parts[slot] = b,
            None => {
                return super::usercmd::api_err(
                    e,
                    "E474: Failed to convert list to msgpack string buffer",
                );
            }
        }
    }
    let save_did_emsg = std::mem::take(&mut e.scripts.did_emsg);
    e.regs.free_saved();
    let base = WANT_INFO | FORCEIT | NO_HISTORY;
    for (i, p) in parts.iter().enumerate() {
        if !p.is_empty() {
            e.shada_read_bytes(p, if i >= 2 { base | NO_OPT } else { base });
        }
    }
    for f in funcs {
        if let Value::Str(s) = f {
            e.do_cmdline(Some(s.to_string()), false, false, false);
        }
    }
    e.scripts.did_emsg = save_did_emsg;
    Value::None
}

fn max_kbyte_ok(body: &[u8], max_kbyte: usize) -> bool {
    max_kbyte == 0 || body.len() <= max_kbyte * 1024
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::editor::cmdhist::{HIST_CMD, HIST_DEBUG, HIST_EXPR, HIST_INPUT, HIST_SEARCH};

    fn temp_dir(name: &str) -> std::path::PathBuf {
        let d = std::env::temp_dir().join(format!("rim-shada-{}-{name}", std::process::id()));
        let _ = fs::remove_dir_all(&d);
        fs::create_dir_all(&d).unwrap();
        d
    }

    fn fixture() -> &'static str {
        concat!(
            env!("CARGO_MANIFEST_DIR"),
            "/src/editor/script/cases/shada_neovim.shada"
        )
    }

    #[test]
    fn neovim_shada_fixture_is_read_and_round_trips() {
        let mut e = Editor::with_path(piece_tree::Document::new(""), None);
        e.global_opts.shada = "'10,<50,s10,!,%,f1".into();
        assert!(e.shada_read_file(
            Some(fixture()),
            WANT_INFO | WANT_MARKS | GET_OLDFILES | FORCEIT | MISSING_ERROR
        ));
        assert!(
            matches!(e.vars.borrow().get("FOO"), Some(Value::Str(s)) if &**s == "nvim-example")
        );
        assert!(
            matches!(e.vars.borrow().get("BLOB"), Some(Value::Blob(b)) if b.borrow().bytes == [1, 2])
        );
        assert!(e.vars.borrow().get("low").is_none());
        let a = e.regs.peek('a').expect("register a");
        assert_eq!(
            (a.text.as_str(), a.kind),
            ("hello", crate::editor::registers::RegKind::Char)
        );
        let b = e.regs.peek('b').expect("register b");
        assert_eq!(
            (b.text.as_str(), b.kind),
            ("one\ntwo\n", crate::editor::registers::RegKind::Line)
        );
        let c = e.regs.peek('c').expect("register c");
        assert_eq!(c.text, "ab\ncd");
        assert!(matches!(
            c.kind,
            crate::editor::registers::RegKind::Block(_)
        ));
        assert_eq!(
            e.history
                .entries(HIST_CMD)
                .iter()
                .map(|h| h.text.as_str())
                .collect::<Vec<_>>(),
            ["echo hi"]
        );
        assert_eq!(
            e.history
                .entries(HIST_SEARCH)
                .iter()
                .map(|h| h.text.as_str())
                .collect::<Vec<_>>(),
            ["pat", "x"]
        );
        assert_eq!(
            e.history
                .entries(HIST_EXPR)
                .iter()
                .map(|h| h.text.as_str())
                .collect::<Vec<_>>(),
            ["1+1"]
        );
        assert_eq!(
            e.history
                .entries(HIST_INPUT)
                .iter()
                .map(|h| h.text.as_str())
                .collect::<Vec<_>>(),
            ["ins"]
        );
        assert_eq!(
            e.history
                .entries(HIST_DEBUG)
                .iter()
                .map(|h| h.text.as_str())
                .collect::<Vec<_>>(),
            ["dbg"]
        );
        assert_eq!(
            e.search_pat.as_ref().map(|p| p.pat.as_str()),
            Some("searchpat")
        );
        assert_eq!(e.sub_pat.as_ref().map(|p| p.pat.as_str()), Some("x"));
        assert!(matches!(e.sub_raw.as_ref(), Some((raw, _, _)) if raw == "y"));
        assert!(matches!(e.last_sub.as_ref(), Some(l) if l.rep == "y"));

        // Merge the fixture with the current state and read it back.
        let dir = temp_dir("roundtrip");
        let path = dir.join("merged.shada");
        fs::copy(fixture(), &path).unwrap();
        assert!(e.shada_write_file(Some(path.to_str().unwrap()), false));
        let bytes = fs::read(&path).unwrap();
        assert!(bytes.windows(3).any(|w| w == b"rim"));
        assert!(
            bytes
                .windows(format!("RIM v{}", env!("CARGO_PKG_VERSION")).len())
                .any(|w| w == format!("RIM v{}", env!("CARGO_PKG_VERSION")).as_bytes())
        );
        let mut r = Editor::with_path(piece_tree::Document::new(""), None);
        r.global_opts.shada = "'10,<50,s10,!,%,f1".into();
        assert!(r.shada_read_file(
            Some(path.to_str().unwrap()),
            WANT_INFO | WANT_MARKS | GET_OLDFILES | FORCEIT | MISSING_ERROR
        ));
        assert!(
            matches!(r.vars.borrow().get("FOO"), Some(Value::Str(s)) if &**s == "nvim-example")
        );
        assert_eq!(r.regs.peek('a').map(|x| x.text.as_str()), Some("hello"));
        assert_eq!(
            r.history
                .entries(HIST_CMD)
                .iter()
                .map(|h| h.text.as_str())
                .collect::<Vec<_>>(),
            ["echo hi"]
        );
        assert_eq!(
            r.search_pat.as_ref().map(|p| p.pat.as_str()),
            Some("searchpat")
        );
        assert_eq!(r.sub_pat.as_ref().map(|p| p.pat.as_str()), Some("x"));
        assert!(matches!(r.sub_raw.as_ref(), Some((raw, _, _)) if raw == "y"));
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn exit_writes_shada_between_vimleavepre_and_vimleave() {
        let dir = temp_dir("exit");
        let shada = dir.join("main.shada");
        let mark = dir.join("mark.txt");
        let mut e = Editor::with_path(piece_tree::Document::new(""), None);
        e.global_opts.shada = "'10,<50,s10,!,%,f1".into();
        e.global_opts.shadafile = shada.to_string_lossy().into_owned();
        e.shada_auto = true;
        e.do_cmdline(Some("let g:FOO = 'at-exit'".into()), false, false, false);
        for ev in ["VimLeavePre", "VimLeave"] {
            let cmd = format!(
                "autocmd {ev} * call writefile(['{ev}:' . filereadable('{}')], '{}', 'a')",
                shada.display(),
                mark.display()
            );
            e.do_cmdline(Some(cmd), false, false, false);
        }
        e.getout();
        assert!(shada.exists());
        let rows: Vec<String> = fs::read_to_string(&mark)
            .unwrap()
            .lines()
            .map(str::to_string)
            .collect();
        assert_eq!(rows, ["VimLeavePre:0", "VimLeave:1"]);
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn shadafile_and_n_name_the_file() {
        let mut e = Editor::with_path(piece_tree::Document::new(""), None);
        e.global_opts.shada = "'10,<50,s10,nfoo.shada".into();
        assert_eq!(e.shada_filename(None), Some(expand_env("foo.shada")));
        e.global_opts.shadafile = "NONE".into();
        assert_eq!(e.shada_filename(None), None);
        e.global_opts.shadafile = "bar.shada".into();
        assert_eq!(e.shada_filename(None), Some("bar.shada".into()));
        assert_eq!(
            e.shada_filename(Some("explicit.shada")),
            Some("explicit.shada".into())
        );
    }
}
