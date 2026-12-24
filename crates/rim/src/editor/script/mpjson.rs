//! `json_encode()`, `json_decode()`, `msgpackdump()` and `msgpackparse()`: ports of `eval/encode.c` (with `typval_encode.c.h`) and
//! `eval/decode.c`. What has no JSON or msgpack form is written as a special dictionary (`{'_TYPE': v:msgpack_types.map, '_VAL': ...}`).

use super::{
    Value,
    funcs::int,
    value::{Dict, DictMap, Gc, List, Lock},
};
use crate::editor::{Editor, graphemes};

/// `MessagePackType`: the index in `v:msgpack_types`.
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
enum Mp {
    Nil,
    Boolean,
    Integer,
    Float,
    String,
    Array,
    Map,
    Ext,
}

const MP_NAMES: [&str; 8] = [
    "nil", "boolean", "integer", "float", "string", "array", "map", "ext",
];
const MP_KINDS: [Mp; 8] = [
    Mp::Nil,
    Mp::Boolean,
    Mp::Integer,
    Mp::Float,
    Mp::String,
    Mp::Array,
    Mp::Map,
    Mp::Ext,
];

/// `v:msgpack_types`: a Dictionary of empty Lists that stand for the types, so that a special dictionary says what it is by holding one.
pub(super) fn msgpack_types() -> Value {
    let mut m = DictMap::new();
    for name in MP_NAMES {
        let list = Value::list(Vec::new());
        if let Value::List(l) = &list {
            l.borrow_mut().lock = Lock::Fixed;
        }
        m.insert(name.into(), list);
    }
    let d = Value::dict(m);
    if let Value::Dict(x) = &d {
        let mut x = x.borrow_mut();
        x.lock = Lock::Fixed;
        // Each item is read-only and cannot go (`DI_FLAGS_RO | DI_FLAGS_FIX`).
        for item in x.map.values_mut() {
            item.flags = super::value::DI_RO | super::value::DI_FIX;
        }
    }
    d
}

/// The List `v:msgpack_types` has for `kind`.
fn type_list(e: &Editor, kind: Mp) -> Option<List> {
    let v = e.vim_vars.borrow();
    let Some(Value::Dict(d)) = v.get("msgpack_types") else {
        return None;
    };
    match d.borrow().get(MP_NAMES[kind as usize]) {
        Some(Value::List(l)) => Some(l.clone()),
        _ => None,
    }
}

/// Which type a List of `v:msgpack_types` is.
fn which_type(e: &Editor, l: &List) -> Option<Mp> {
    MP_KINDS
        .into_iter()
        .find(|&k| type_list(e, k).is_some_and(|t| Gc::ptr_eq(&t, l)))
}

/// `create_special_dict`.
fn special_dict(e: &Editor, kind: Mp, val: Value) -> Value {
    let mut m = DictMap::new();
    m.insert(
        "_TYPE".into(),
        type_list(e, kind).map_or_else(|| Value::list(Vec::new()), Value::List),
    );
    m.insert("_VAL".into(), val);
    Value::dict(m)
}

/// `encode_list_write` on nothing: the bytes as the lines of a List (a NL ends a line, a NUL in one is a NL).
pub(super) fn lines_of(data: &[u8]) -> Value {
    let line = |b: &[u8]| {
        super::bytestr::str_value(
            &b.iter()
                .map(|&c| if c == 0 { b'\n' } else { c })
                .collect::<Vec<u8>>(),
        )
    };
    if data.is_empty() {
        return Value::list(Vec::new());
    }
    Value::list(data.split(|&c| c == b'\n').map(line).collect())
}

/// `encode_vim_list_to_buf`: the lines of a List of Strings as bytes (`None` when an item is not a String).
pub(super) fn list_to_buf(l: &List) -> Option<Vec<u8>> {
    let items = l.borrow().to_vec();
    let mut out = Vec::new();
    for (i, x) in items.iter().enumerate() {
        let Value::Str(s) = x else { return None };
        if i > 0 {
            out.push(b'\n');
        }
        // A NL in a line is a NUL.
        out.extend(
            super::bytestr::decode(s)
                .iter()
                .map(|&c| if c == b'\n' { 0 } else { c }),
        );
    }
    Some(out)
}

// ---- encoding --------------------------------------------------------------------------------------------------------------------

// The msgpack forms of `msgpack_rpc/packer.c`, with their thresholds as they are.
fn mp_small_uint(out: &mut Vec<u8>, n: u32) {
    if n > 0xffff {
        out.push(0xce);
        out.extend(n.to_be_bytes());
    } else if n > 0xff {
        out.push(0xcd);
        out.extend((n as u16).to_be_bytes());
    } else if n > 0x7f {
        out.extend([0xcc, n as u8]);
    } else {
        out.push(n as u8);
    }
}

/// `mpack_uint64`.
pub(super) fn mp_uint(out: &mut Vec<u8>, n: u64) {
    if n > 0xfff_ffff {
        out.push(0xcf);
        out.extend(n.to_be_bytes());
    } else {
        mp_small_uint(out, n as u32);
    }
}

pub(super) fn mp_integer(out: &mut Vec<u8>, n: i64) {
    if n >= 0 {
        mp_uint(out, n as u64);
    } else if n < -0x8000_0000 {
        out.push(0xd3);
        out.extend(n.to_be_bytes());
    } else if n < -0x8000 {
        out.push(0xd2);
        out.extend((n as i32).to_be_bytes());
    } else if n < -0x80 {
        out.push(0xd1);
        out.extend((n as i16).to_be_bytes());
    } else if n < -0x20 {
        out.extend([0xd0, n as u8]);
    } else {
        out.push(n as u8);
    }
}

pub(super) fn mp_str(out: &mut Vec<u8>, b: &[u8]) {
    let len = b.len();
    if len < 32 {
        out.push(0xa0 | len as u8);
    } else if len < 0xff {
        out.extend([0xd9, len as u8]);
    } else if len < 0xffff {
        out.push(0xda);
        out.extend((len as u16).to_be_bytes());
    } else {
        out.push(0xdb);
        out.extend((len as u32).to_be_bytes());
    }
    out.extend_from_slice(b);
}

pub(super) fn mp_bin(out: &mut Vec<u8>, b: &[u8]) {
    let len = b.len();
    if len < 0xff {
        out.extend([0xc4, len as u8]);
    } else if len < 0xffff {
        out.push(0xc5);
        out.extend((len as u16).to_be_bytes());
    } else {
        out.push(0xc6);
        out.extend((len as u32).to_be_bytes());
    }
    out.extend_from_slice(b);
}

pub(super) fn mp_array(out: &mut Vec<u8>, n: usize) {
    if n < 0x10 {
        out.push(0x90 | n as u8);
    } else if n < 0x10000 {
        out.push(0xdc);
        out.extend((n as u16).to_be_bytes());
    } else {
        out.push(0xdd);
        out.extend((n as u32).to_be_bytes());
    }
}

pub(super) fn mp_map(out: &mut Vec<u8>, n: usize) {
    if n < 0x10 {
        out.push(0x80 | n as u8);
    } else if n < 0x10000 {
        out.push(0xde);
        out.extend((n as u16).to_be_bytes());
    } else {
        out.push(0xdf);
        out.extend((n as u32).to_be_bytes());
    }
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum Target {
    Json,
    Msgpack,
}

/// Where the value being written is (`MPConvStack`), for the message of an error.
enum Seg {
    Index(i64),
    Key(String),
    PairKey(String, i64),
}

struct Enc<'a> {
    e: &'a mut Editor,
    target: Target,
    out: Vec<u8>,
    objname: String,
    path: Vec<Seg>,
    /// The containers being written: one that comes again holds itself.
    open: Vec<usize>,
    /// `did_echo_string_emsg`: the message about a container that holds itself is given once.
    recursed: bool,
}

/// `utf_printable` of a character that is no control character.
fn printable(c: char) -> bool {
    graphemes::utf_printable(c as u32)
}

impl Enc<'_> {
    fn push(&mut self, s: &str) {
        self.out.extend_from_slice(s.as_bytes());
    }

    /// `conv_error`.
    fn conv_error(&mut self, msg: &str) -> Result<(), ()> {
        let path = if self.path.is_empty() {
            "itself".to_string()
        } else {
            self.path
                .iter()
                .map(|s| match s {
                    Seg::Index(i) => format!("index {i}"),
                    Seg::Key(k) => format!("key '{}'", k.replace('\'', "''")),
                    Seg::PairKey(k, i) => format!("key {k} at index {i} from special map"),
                })
                .collect::<Vec<_>>()
                .join(", ")
        };
        let text = msg
            .replacen("%s", &self.objname, 1)
            .replacen("%s", &path, 1);
        self.e.error(text);
        Err(())
    }

    fn mp_uint(&mut self, n: u64) {
        mp_uint(&mut self.out, n);
    }

    fn mp_integer(&mut self, n: i64) {
        mp_integer(&mut self.out, n);
    }

    fn mp_str(&mut self, b: &[u8]) {
        mp_str(&mut self.out, b);
    }

    fn mp_bin(&mut self, b: &[u8]) {
        mp_bin(&mut self.out, b);
    }

    fn mp_array(&mut self, n: usize) {
        mp_array(&mut self.out, n);
    }

    fn mp_map(&mut self, n: usize) {
        mp_map(&mut self.out, n);
    }

    /// `mpack_ext`: as written there, a length from 3 to 255 has no length byte.
    fn mp_ext(&mut self, data: &[u8], ty: i8) {
        let len = data.len();
        if len == 1 {
            self.out.push(0xd4);
        } else if len == 2 {
            self.out.push(0xd5);
        } else if len <= 0xff {
            self.out.push(0xc7);
        } else if len < 0xffff {
            self.out.push(0xc8);
            self.out.extend((len as u16).to_be_bytes());
        } else {
            self.out.push(0xc9);
            self.out.extend((len as u32).to_be_bytes());
        }
        self.out.push(ty as u8);
        self.out.extend_from_slice(data);
    }

    /// `convert_to_json_string`.
    fn json_string(&mut self, s: &[u8]) -> Result<(), ()> {
        let text = String::from_utf8_lossy(s);
        self.out.push(b'"');
        for ch in text.chars() {
            match ch {
                '\u{8}' => self.push("\\b"),
                '\t' => self.push("\\t"),
                '\n' => self.push("\\n"),
                '\u{c}' => self.push("\\f"),
                '\r' => self.push("\\r"),
                '"' => self.push("\\\""),
                '\\' => self.push("\\\\"),
                // A NUL is a NL in a Vimscript String: `\n`.
                c if (c as u32) >= 0x20 && printable(c) => {
                    let mut b = [0u8; 4];
                    self.out.extend_from_slice(c.encode_utf8(&mut b).as_bytes());
                }
                c => {
                    let mut units = [0u16; 2];
                    for u in c.encode_utf16(&mut units) {
                        self.push(&format!("\\u{u:04X}"));
                    }
                }
            }
        }
        self.out.push(b'"');
        Ok(())
    }

    /// A String of a value: `STR_STRING` for a key and a special string, `STRING` for the others.
    fn string(&mut self, s: &[u8], str_type: bool) -> Result<(), ()> {
        match self.target {
            Target::Json => self.json_string(s),
            Target::Msgpack => {
                if str_type {
                    self.mp_str(s)
                } else {
                    self.mp_bin(s)
                }
                Ok(())
            }
        }
    }

    fn float(&mut self, f: f64) -> Result<(), ()> {
        match self.target {
            Target::Json => {
                if f.is_nan() {
                    self.e.error("E474: Unable to represent NaN value in JSON");
                    return Err(());
                }
                if f.is_infinite() {
                    self.e.error("E474: Unable to represent infinity in JSON");
                    return Err(());
                }
                self.push(&super::value::fmt_g(f, None, false));
            }
            Target::Msgpack => {
                self.out.push(0xcb);
                self.out.extend(f.to_be_bytes());
            }
        }
        Ok(())
    }

    fn nil(&mut self) {
        match self.target {
            Target::Json => self.push("null"),
            Target::Msgpack => self.out.push(0xc0),
        }
    }

    fn boolean(&mut self, b: bool) {
        match self.target {
            Target::Json => self.push(if b { "true" } else { "false" }),
            Target::Msgpack => self.out.push(if b { 0xc3 } else { 0xc2 }),
        }
    }

    fn number(&mut self, n: i64) {
        match self.target {
            Target::Json => self.push(&n.to_string()),
            Target::Msgpack => self.mp_integer(n),
        }
    }

    fn unsigned(&mut self, n: u64) {
        match self.target {
            Target::Json => self.push(&n.to_string()),
            Target::Msgpack => self.mp_uint(n),
        }
    }

    /// A container that comes again while it is being written. JSON gives the message once and goes on with nothing for it, msgpack fails.
    fn recurse(&mut self) -> Result<bool, ()> {
        match self.target {
            Target::Json => {
                if !self.recursed {
                    self.recursed = true;
                    self.e.error(
                        "E724: unable to correctly dump variable with self-referencing container",
                    );
                }
                Ok(true)
            }
            Target::Msgpack => {
                self.conv_error("E5005: Unable to dump %s: container references itself in %s")?;
                Ok(true)
            }
        }
    }

    fn list_items(&mut self, ptr: usize, items: &[Value], pairs: bool) -> Result<(), ()> {
        if self.open.contains(&ptr) {
            self.recurse()?;
            return Ok(());
        }
        self.open.push(ptr);
        let r = (|| {
            if self.target == Target::Json {
                self.out.push(if pairs { b'{' } else { b'[' });
            } else if pairs {
                self.mp_map(items.len());
            } else {
                self.mp_array(items.len());
            }
            for (i, x) in items.iter().enumerate() {
                if i > 0 && self.target == Target::Json {
                    self.push(", ");
                }
                if pairs {
                    let Value::List(pair) = x else { return Err(()) };
                    let (k, v) = {
                        let p = pair.borrow();
                        (p[0].clone(), p[1].clone())
                    };
                    let key_text = k.literal();
                    self.path.push(Seg::PairKey(key_text, i as i64));
                    if self.target == Target::Json && !self.json_key_ok(&k) {
                        self.e.error("E474: Invalid key in special dictionary");
                        return Err(());
                    }
                    self.conv(&k)?;
                    if self.target == Target::Json {
                        self.push(": ");
                    }
                    self.conv(&v)?;
                    self.path.pop();
                } else {
                    self.path.push(Seg::Index(i as i64));
                    self.conv(x)?;
                    self.path.pop();
                }
            }
            if self.target == Target::Json {
                self.out.push(if pairs { b'}' } else { b']' });
            }
            Ok(())
        })();
        self.open.pop();
        r
    }

    /// `encode_check_json_key`.
    fn json_key_ok(&self, k: &Value) -> bool {
        match k {
            Value::Str(_) => true,
            Value::Dict(d) => {
                let d = d.borrow();
                if d.len() != 2 {
                    return false;
                }
                let (Some(Value::List(t)), Some(Value::List(v))) = (d.get("_TYPE"), d.get("_VAL"))
                else {
                    return false;
                };
                which_type(self.e, t) == Some(Mp::String)
                    && v.borrow().iter().all(|x| matches!(x, Value::Str(_)))
            }
            _ => false,
        }
    }

    /// `typval_encode_convert_one_value`.
    fn conv(&mut self, v: &Value) -> Result<(), ()> {
        match v {
            Value::Int(n) => self.number(*n),
            Value::Float(f) => self.float(*f)?,
            Value::Str(s) => self.string(&super::bytestr::decode(s), false)?,
            Value::Bool(b) => self.boolean(*b),
            Value::None => self.nil(),
            Value::Blob(b) => {
                let bytes = b.borrow().bytes.clone();
                match self.target {
                    Target::Json => {
                        self.out.push(b'[');
                        for (i, x) in bytes.iter().enumerate() {
                            if i > 0 {
                                self.push(", ");
                            }
                            self.push(&x.to_string());
                        }
                        self.out.push(b']');
                    }
                    Target::Msgpack => self.mp_bin(&bytes),
                }
            }
            Value::Func(_) | Value::Partial(_) => {
                let msg = if self.target == Target::Json {
                    "E474: Error while dumping %s, %s: attempt to dump function reference"
                } else {
                    "E5004: Error while dumping %s, %s: attempt to dump function reference"
                };
                return self.conv_error(msg);
            }
            Value::List(l) => {
                let items = l.borrow().to_vec();
                if items.is_empty() {
                    match self.target {
                        Target::Json => self.push("[]"),
                        Target::Msgpack => self.mp_array(0),
                    }
                } else {
                    self.list_items(Gc::as_ptr(l) as usize, &items, false)?;
                }
            }
            Value::Dict(d) => self.dict(d)?,
        }
        Ok(())
    }

    fn dict(&mut self, d: &Dict) -> Result<(), ()> {
        let (len, special) = {
            let b = d.borrow();
            (
                b.len(),
                if b.len() == 2 {
                    b.get("_TYPE").cloned().zip(b.get("_VAL").cloned())
                } else {
                    None
                },
            )
        };
        if len == 0 {
            match self.target {
                Target::Json => self.push("{}"),
                Target::Msgpack => self.mp_map(0),
            }
            return Ok(());
        }
        if let Some((Value::List(t), val)) = special
            && let Some(kind) = which_type(self.e, &t)
            && self.special(kind, &val)?
        {
            return Ok(());
        }
        // A regular Dictionary.
        let ptr = Gc::as_ptr(d) as usize;
        if self.open.contains(&ptr) {
            self.recurse()?;
            return Ok(());
        }
        let keys: Vec<super::value::RcStr> = d.borrow().keys().cloned().collect();
        self.open.push(ptr);
        let r = (|| {
            if self.target == Target::Json {
                self.out.push(b'{');
            } else {
                self.mp_map(keys.len());
            }
            for (i, k) in keys.iter().enumerate() {
                if i > 0 && self.target == Target::Json {
                    self.push(", ");
                }
                self.path.push(Seg::Key(k.to_string()));
                self.string(k.as_bytes(), true)?;
                if self.target == Target::Json {
                    self.push(": ");
                }
                let val = d.borrow().get(k).cloned().unwrap_or(Value::None);
                self.conv(&val)?;
                self.path.pop();
            }
            if self.target == Target::Json {
                self.out.push(b'}');
            }
            Ok(())
        })();
        self.open.pop();
        r
    }

    /// A special dictionary: `Ok(true)` when it was written as what it stands for, `Ok(false)` when it has to be written as a regular one.
    fn special(&mut self, kind: Mp, val: &Value) -> Result<bool, ()> {
        match kind {
            Mp::Nil => self.nil(),
            Mp::Boolean => {
                let Value::Int(n) = val else { return Ok(false) };
                self.boolean(*n != 0);
            }
            Mp::Integer => {
                let Value::List(l) = val else {
                    return Ok(false);
                };
                let items = l.borrow().to_vec();
                let [
                    Value::Int(sign),
                    Value::Int(highest),
                    Value::Int(high),
                    Value::Int(low),
                ] = items.as_slice()
                else {
                    return Ok(false);
                };
                if *sign == 0 || *highest < 0 || *high < 0 || *low < 0 {
                    return Ok(false);
                }
                let number = ((*highest as u64) << 62) | ((*high as u64) << 31) | (*low as u64);
                if *sign > 0 {
                    self.unsigned(number)
                } else {
                    self.number((number as i64).wrapping_neg())
                }
            }
            Mp::Float => {
                let Value::Float(f) = val else {
                    return Ok(false);
                };
                self.float(*f)?;
            }
            Mp::String => {
                let Value::List(l) = val else {
                    return Ok(false);
                };
                let Some(buf) = list_to_buf(l) else {
                    return Ok(false);
                };
                self.string(&buf, true)?;
            }
            Mp::Array => {
                let Value::List(l) = val else {
                    return Ok(false);
                };
                let items = l.borrow().to_vec();
                if items.is_empty() {
                    match self.target {
                        Target::Json => self.push("[]"),
                        Target::Msgpack => self.mp_array(0),
                    }
                } else {
                    self.list_items(Gc::as_ptr(l) as usize, &items, false)?;
                }
            }
            Mp::Map => {
                let Value::List(l) = val else {
                    return Ok(false);
                };
                let items = l.borrow().to_vec();
                if items.is_empty() {
                    match self.target {
                        Target::Json => self.push("{}"),
                        Target::Msgpack => self.mp_map(0),
                    }
                    return Ok(true);
                }
                if !items
                    .iter()
                    .all(|x| matches!(x, Value::List(p) if p.borrow().len() == 2))
                {
                    return Ok(false);
                }
                self.list_items(Gc::as_ptr(l) as usize, &items, true)?;
            }
            Mp::Ext => {
                let Value::List(l) = val else {
                    return Ok(false);
                };
                let items = l.borrow().to_vec();
                let [Value::Int(ty), Value::List(data)] = items.as_slice() else {
                    return Ok(false);
                };
                if *ty > i64::from(i8::MAX) || *ty < i64::from(i8::MIN) {
                    return Ok(false);
                }
                let Some(buf) = list_to_buf(data) else {
                    return Ok(false);
                };
                match self.target {
                    Target::Json => {
                        self.e.error("E474: Unable to convert EXT string to JSON");
                        return Err(());
                    }
                    Target::Msgpack => self.mp_ext(&buf, *ty as i8),
                }
            }
        }
        Ok(true)
    }
}

/// `json_encode({expr})`.
pub(super) fn f_json_encode(e: &mut Editor, a: &[Value]) -> Value {
    let mut enc = Enc {
        e,
        target: Target::Json,
        out: Vec::new(),
        objname: "encode_tv2json() argument".into(),
        path: Vec::new(),
        open: Vec::new(),
        recursed: false,
    };
    let ok = enc.conv(&a[0]).is_ok();
    let out = if ok { enc.out } else { Vec::new() };
    Value::Str(crate::rc::Rc::<str>::from_utf8_lossy(&out))
}

/// `encode_vim_to_msgpack`: the msgpack of one value, `objname` naming it in the message of an error (none then).
pub(super) fn msgpack_of(e: &mut Editor, v: &Value, objname: &str) -> Option<Vec<u8>> {
    let mut enc = Enc {
        e,
        target: Target::Msgpack,
        out: Vec::new(),
        objname: objname.into(),
        path: Vec::new(),
        open: Vec::new(),
        recursed: false,
    };
    enc.conv(v).is_ok().then_some(enc.out)
}

/// `msgpackdump({list} [, {type}])`: the msgpack of each item, as the lines of a List or, with `B`, a Blob.
pub(super) fn f_msgpackdump(e: &mut Editor, a: &[Value]) -> Value {
    let Value::List(l) = &a[0] else {
        e.error("E686: Argument of msgpackdump() must be a List");
        return int(0);
    };
    let items = l.borrow().to_vec();
    let mut out = Vec::new();
    for (idx, x) in items.iter().enumerate() {
        let mut enc = Enc {
            e,
            target: Target::Msgpack,
            out: Vec::new(),
            objname: format!("msgpackdump() argument, index {idx}"),
            path: Vec::new(),
            open: Vec::new(),
            recursed: false,
        };
        let ok = enc.conv(x).is_ok();
        out.extend(enc.out);
        if !ok {
            break;
        }
    }
    if a.get(1).is_some_and(|t| e.tv_str(t) == "B") {
        Value::blob(out)
    } else {
        lines_of(&out)
    }
}

// ---- decoding --------------------------------------------------------------------------------------------------------------------

/// `decode_string`: a String, or a Blob when it has a NUL.
pub(super) fn decode_string(b: &[u8], force_blob: bool) -> Value {
    if force_blob || b.contains(&0) {
        Value::blob(b.to_vec())
    } else {
        super::bytestr::str_value(b)
    }
}

struct Item {
    is_special_string: bool,
    val: Value,
    didcomma: bool,
    didcolon: bool,
}

struct Cont {
    stack_index: usize,
    s: usize,
    container: Value,
    special: Option<List>,
}

struct Dec<'a> {
    e: &'a Editor,
    buf: &'a str,
    stack: Vec<Item>,
    containers: Vec<Cont>,
    next_map_special: bool,
    didcomma: bool,
    didcolon: bool,
    p: usize,
}

impl Dec<'_> {
    fn rest(&self, at: usize) -> String {
        self.buf[at.min(self.buf.len())..].to_string()
    }

    /// `json_decoder_pop`.
    fn pop(&mut self, obj: Item) -> Result<(), String> {
        let Some(last) = self.containers.last() else {
            self.stack.push(obj);
            return Ok(());
        };
        let mut val_location = self.p;
        let mut last_idx = self.containers.len() - 1;
        let same = match (&obj.val, &last.container) {
            (Value::List(x), Value::List(y)) => Gc::ptr_eq(x, y),
            (Value::Dict(x), Value::Dict(y)) => Gc::ptr_eq(x, y),
            _ => false,
        };
        if same {
            val_location = last.s;
            self.containers.pop();
            last_idx = self.containers.len() - 1;
        }
        let last_container_stack_index = self.containers[last_idx].stack_index;
        let last_container_value = self.containers[last_idx].container.clone();
        let last_special = self.containers[last_idx].special.clone();
        if let Value::List(list) = &last_container_value {
            if !list.borrow().is_empty() && !obj.didcomma {
                return Err(format!(
                    "E474: Expected comma before list item: {}",
                    self.rest(val_location)
                ));
            }
            list.borrow_mut().push(obj.val);
        } else if last_container_stack_index + 2 == self.stack.len() {
            if !obj.didcolon {
                return Err(format!(
                    "E474: Expected colon before dictionary value: {}",
                    self.rest(val_location)
                ));
            }
            let key = self.stack.pop().expect("a key");
            match last_special {
                None => {
                    if let (Value::Dict(d), Value::Str(k)) = (&last_container_value, &key.val) {
                        d.borrow_mut().insert(k.clone(), obj.val);
                    }
                }
                Some(sp) => sp.borrow_mut().push(Value::list(vec![key.val, obj.val])),
            }
        } else {
            // An object with a key only.
            if !obj.is_special_string && !matches!(obj.val, Value::Str(_)) {
                return Err(format!("E474: Expected string key: {}", self.rest(self.p)));
            } else if !obj.didcomma
                && last_special.is_none()
                && let Value::Dict(d) = &last_container_value
                && !d.borrow().is_empty()
            {
                return Err(format!(
                    "E474: Expected comma before dictionary key: {}",
                    self.rest(val_location)
                ));
            }
            // A special dictionary is needed: a key that is no String (a Blob), or one that is there already.
            if last_special.is_none()
                && let Value::Dict(d) = &last_container_value
                && (obj.is_special_string
                    || matches!(&obj.val, Value::Str(k) if d.borrow().get(k).is_some()))
            {
                // Restart.
                let cont = self.containers.pop().expect("a container");
                let at = &self.stack[cont.stack_index];
                (self.didcomma, self.didcolon) = (at.didcomma, at.didcolon);
                self.stack.truncate(cont.stack_index);
                self.p = cont.s;
                self.next_map_special = true;
                return Ok(());
            }
            self.stack.push(obj);
        }
        Ok(())
    }

    /// `parse_json_string`; `Ok` also when it went back to make a special dictionary.
    fn parse_string(&mut self) -> Result<(), String> {
        let b = self.buf.as_bytes();
        let e = b.len();
        let mut p = self.p + 1;
        let s = p;
        while p < e && b[p] != b'"' {
            if b[p] == b'\\' {
                p += 1;
                if p == e {
                    return Err(format!("E474: Unfinished escape sequence: {}", self.buf));
                }
                match b[p] {
                    b'u' => {
                        if p + 4 >= e {
                            return Err(format!(
                                "E474: Unfinished unicode escape sequence: {}",
                                self.buf
                            ));
                        }
                        if !(1..=4).all(|i| b[p + i].is_ascii_hexdigit()) {
                            return Err(format!(
                                "E474: Expected four hex digits after \\u: {}",
                                self.rest(p - 1)
                            ));
                        }
                        p += 5;
                    }
                    b'\\' | b'/' | b'"' | b't' | b'b' | b'n' | b'r' | b'f' => p += 1,
                    _ => {
                        return Err(format!(
                            "E474: Unknown escape sequence: {}",
                            self.rest(p - 1)
                        ));
                    }
                }
            } else {
                // An unescaped character: no control character.
                if b[p] < 0x20 {
                    return Err(format!(
                        "E474: ASCII control characters cannot be present inside string: {}",
                        self.rest(p)
                    ));
                }
                p += self.buf[p..].chars().next().map_or(1, char::len_utf8);
            }
        }
        if p == e || b[p] != b'"' {
            return Err(format!("E474: Expected string end: {}", self.buf));
        }
        // The text: the escapes become what they stand for (a pair of surrogates one character).
        let mut out: Vec<u8> = Vec::new();
        let mut fst: Option<u32> = None;
        let put = |out: &mut Vec<u8>, c: u32| {
            // shortcut: a lone surrogate becomes U+FFFD, strings being valid UTF-8; when they may hold any bytes
            let ch = char::from_u32(c).unwrap_or('\u{fffd}');
            let mut tmp = [0u8; 4];
            out.extend_from_slice(ch.encode_utf8(&mut tmp).as_bytes());
        };
        let mut t = s;
        while t < p {
            let is_u = b[t] == b'\\' && b.get(t + 1) == Some(&b'u');
            if !is_u && let Some(f) = fst.take() {
                put(&mut out, f);
            }
            if b[t] == b'\\' {
                t += 1;
                if b[t] == b'u' {
                    let ch = u32::from_str_radix(&self.buf[t + 1..t + 5], 16).unwrap_or(0);
                    t += 4;
                    if (0xD800..=0xDBFF).contains(&ch) {
                        if let Some(f) = fst.take() {
                            put(&mut out, f);
                        }
                        fst = Some(ch);
                    } else if (0xDC00..=0xDFFF).contains(&ch) && fst.is_some() {
                        let hi = fst.take().unwrap_or(0);
                        put(&mut out, (ch - 0xDC00) + ((hi - 0xD800) << 10) + 0x10000);
                    } else {
                        if let Some(f) = fst.take() {
                            put(&mut out, f);
                        }
                        put(&mut out, ch);
                    }
                } else {
                    out.push(match b[t] {
                        b't' => b'\t',
                        b'b' => 8,
                        b'n' => b'\n',
                        b'r' => b'\r',
                        b'f' => 12,
                        c => c,
                    });
                }
            } else {
                out.push(b[t]);
            }
            t += 1;
        }
        if let Some(f) = fst.take() {
            put(&mut out, f);
        }
        let obj = decode_string(&out, false);
        let special = !matches!(obj, Value::Str(_));
        self.p = p;
        let item = Item {
            is_special_string: special,
            val: obj,
            didcomma: self.didcomma,
            didcolon: self.didcolon,
        };
        self.pop(item)
    }

    /// `parse_json_number`.
    fn parse_number(&mut self) -> Result<(), String> {
        let b = self.buf.as_bytes();
        let e = b.len();
        let mut p = self.p;
        let s = p;
        let (mut fracs, mut exps, mut exps_s): (Option<usize>, Option<usize>, Option<usize>) =
            (None, None, None);
        if b[p] == b'-' {
            p += 1;
        }
        let ints = p;
        // The checks of `parse_json_number_check` come after the scan, which can stop in several places.
        let mut scan = || -> Result<(), String> {
            if p >= e {
                return Ok(());
            }
            while p < e && b[p].is_ascii_digit() {
                p += 1;
            }
            if p != ints + 1 && b[ints] == b'0' {
                return Err(format!(
                    "E474: Leading zeroes are not allowed: {}",
                    self.rest(s)
                ));
            }
            if p >= e || p == ints {
                return Ok(());
            }
            if b[p] == b'.' {
                p += 1;
                fracs = Some(p);
                while p < e && b[p].is_ascii_digit() {
                    p += 1;
                }
                if p >= e || p == p.min(fracs.unwrap_or(p)) && Some(p) == fracs {
                    return Ok(());
                }
            }
            if b[p] == b'e' || b[p] == b'E' {
                p += 1;
                exps_s = Some(p);
                if p < e && (b[p] == b'-' || b[p] == b'+') {
                    p += 1;
                }
                exps = Some(p);
                while p < e && b[p].is_ascii_digit() {
                    p += 1;
                }
            }
            Ok(())
        };
        scan()?;
        if p == ints {
            return Err(format!(
                "E474: Missing number after minus sign: {}",
                self.rest(s)
            ));
        } else if Some(p) == fracs || (fracs.is_some() && exps_s == fracs.map(|f| f + 1)) {
            return Err(format!(
                "E474: Missing number after decimal dot: {}",
                self.rest(s)
            ));
        } else if Some(p) == exps {
            return Err(format!("E474: Missing exponent: {}", self.rest(s)));
        }
        let text = &self.buf[s..p];
        let val = if fracs.is_some() || exps.is_some() {
            Value::Float(text.parse::<f64>().unwrap_or(0.0))
        } else {
            // `vim_str2nr`: a number too big stays at the largest.
            let (neg, digits) = match text.strip_prefix('-') {
                Some(r) => (true, r),
                None => (false, text),
            };
            let n = digits.bytes().fold(0u64, |n, d| {
                n.saturating_mul(10).saturating_add(u64::from(d - b'0'))
            });
            Value::Int(if neg {
                i64::try_from(n).map_or(i64::MIN, |n| -n)
            } else {
                i64::try_from(n).unwrap_or(i64::MAX)
            })
        };
        self.p = p;
        let item = Item {
            is_special_string: false,
            val,
            didcomma: self.didcomma,
            didcolon: self.didcolon,
        };
        self.pop(item)?;
        if self.next_map_special {
            return Ok(());
        }
        self.p -= 1;
        Ok(())
    }
}

/// `json_decode_string`.
fn decode_json(e: &Editor, buf: &str) -> Result<Value, String> {
    let b = buf.as_bytes();
    let end = b.len();
    let mut p = 0;
    while p < end && matches!(b[p], b' ' | b'\t' | b'\n' | b'\r') {
        p += 1;
    }
    if p == end {
        return Err("E474: Attempt to decode a blank string".into());
    }
    let mut d = Dec {
        e,
        buf,
        stack: Vec::new(),
        containers: Vec::new(),
        next_map_special: false,
        didcomma: false,
        didcolon: false,
        p,
    };
    let rest = |d: &Dec, at: usize| d.rest(at);
    'main: while d.p < end {
        // `json_decode_string_cycle_start`
        let p = d.p;
        match b[p] {
            b'}' | b']' => {
                let Some(last) = d.containers.last() else {
                    return Err(format!("E474: No container to close: {}", rest(&d, p)));
                };
                let is_dict = matches!(last.container, Value::Dict(_));
                let last_index = last.stack_index;
                if b[p] == b'}' && !is_dict {
                    return Err(format!(
                        "E474: Closing list with curly bracket: {}",
                        rest(&d, p)
                    ));
                } else if b[p] == b']' && is_dict {
                    return Err(format!(
                        "E474: Closing dictionary with square bracket: {}",
                        rest(&d, p)
                    ));
                } else if d.didcomma {
                    return Err(format!("E474: Trailing comma: {}", rest(&d, p)));
                } else if d.didcolon {
                    return Err(format!("E474: Expected value after colon: {}", rest(&d, p)));
                } else if last_index + 1 != d.stack.len() {
                    return Err(format!("E474: Expected value: {}", rest(&d, p)));
                }
                if d.stack.len() == 1 {
                    d.p += 1;
                    d.containers.pop();
                    break 'main;
                }
                let top = d.stack.pop().expect("a value");
                d.pop(top)?;
            }
            b',' => {
                let Some(last) = d.containers.last() else {
                    return Err(format!("E474: Comma not inside container: {}", rest(&d, p)));
                };
                let (is_dict, idx) = (matches!(last.container, Value::Dict(_)), last.stack_index);
                let empty = match (&last.special, &last.container) {
                    (None, Value::Dict(x)) => x.borrow().is_empty(),
                    (None, Value::List(x)) => x.borrow().is_empty(),
                    (Some(s), _) => s.borrow().is_empty(),
                    _ => true,
                };
                if d.didcomma {
                    return Err(format!("E474: Duplicate comma: {}", rest(&d, p)));
                } else if d.didcolon {
                    return Err(format!("E474: Comma after colon: {}", rest(&d, p)));
                } else if is_dict && idx + 1 != d.stack.len() {
                    return Err(format!(
                        "E474: Using comma in place of colon: {}",
                        rest(&d, p)
                    ));
                } else if empty {
                    return Err(format!("E474: Leading comma: {}", rest(&d, p)));
                }
                d.didcomma = true;
                d.p += 1;
                continue;
            }
            b':' => {
                let Some(last) = d.containers.last() else {
                    return Err(format!("E474: Colon not inside container: {}", rest(&d, p)));
                };
                let (is_dict, idx) = (matches!(last.container, Value::Dict(_)), last.stack_index);
                if !is_dict {
                    return Err(format!(
                        "E474: Using colon not in dictionary: {}",
                        rest(&d, p)
                    ));
                } else if idx + 2 != d.stack.len() {
                    return Err(format!("E474: Unexpected colon: {}", rest(&d, p)));
                } else if d.didcomma {
                    return Err(format!("E474: Colon after comma: {}", rest(&d, p)));
                } else if d.didcolon {
                    return Err(format!("E474: Duplicate colon: {}", rest(&d, p)));
                }
                d.didcolon = true;
                d.p += 1;
                continue;
            }
            b' ' | b'\t' | b'\n' | b'\r' => {
                d.p += 1;
                continue;
            }
            b'n' | b't' | b'f' => {
                let (word, name, val) = match b[p] {
                    b'n' => ("null", "null", Value::None),
                    b't' => ("true", "true", Value::Bool(true)),
                    _ => ("false", "false", Value::Bool(false)),
                };
                if !buf[p..].starts_with(word)
                    || p + word.len() > end
                    || (p + word.len() - 1) >= end
                {
                    return Err(format!("E474: Expected {name}: {}", rest(&d, p)));
                }
                // The C check is `(p + 3) >= e`: the word must fit with its last letter inside the buffer.
                d.p = p + word.len() - 1;
                let item = Item {
                    is_special_string: false,
                    val,
                    didcomma: d.didcomma,
                    didcolon: d.didcolon,
                };
                d.pop(item)?;
                if d.next_map_special {
                    // `goto json_decode_string_cycle_start`
                    continue;
                }
            }
            b'"' => {
                d.parse_string()?;
                if d.next_map_special {
                    continue;
                }
            }
            b'-' | b'0'..=b'9' => {
                d.parse_number()?;
                if d.next_map_special {
                    continue;
                }
            }
            b'[' => {
                let list = Value::list(Vec::new());
                d.containers.push(Cont {
                    stack_index: d.stack.len(),
                    s: p,
                    container: list.clone(),
                    special: None,
                });
                d.stack.push(Item {
                    is_special_string: false,
                    val: list,
                    didcomma: d.didcomma,
                    didcolon: d.didcolon,
                });
            }
            b'{' => {
                let (tv, sp) = if d.next_map_special {
                    d.next_map_special = false;
                    let val_list = Value::list(Vec::new());
                    let Value::List(vl) = &val_list else {
                        unreachable!("a List")
                    };
                    (
                        special_dict(d.e, Mp::Map, val_list.clone()),
                        Some(vl.clone()),
                    )
                } else {
                    (Value::dict(DictMap::new()), None)
                };
                d.containers.push(Cont {
                    stack_index: d.stack.len(),
                    s: p,
                    container: tv.clone(),
                    special: sp,
                });
                d.stack.push(Item {
                    is_special_string: false,
                    val: tv,
                    didcomma: d.didcomma,
                    didcolon: d.didcolon,
                });
            }
            _ => return Err(format!("E474: Unidentified byte: {}", rest(&d, p))),
        }
        if d.next_map_special {
            continue;
        }
        d.didcomma = false;
        d.didcolon = false;
        if d.containers.is_empty() {
            d.p += 1;
            break;
        }
        d.p += 1;
    }
    while d.p < end {
        match b[d.p] {
            b'\n' | b' ' | b'\t' | b'\r' => d.p += 1,
            _ => return Err(format!("E474: Trailing characters: {}", d.rest(d.p))),
        }
    }
    if d.stack.len() == 1 && d.containers.is_empty() {
        return Ok(d.stack.pop().expect("a value").val);
    }
    Err(format!("E474: Unexpected end of input: {buf}"))
}

/// `json_decode({string})`.
pub(super) fn f_json_decode(e: &mut Editor, a: &[Value]) -> Value {
    let text = match &a[0] {
        Value::List(l) => match list_to_buf(l) {
            Some(b) => String::from_utf8_lossy(&b).into_owned(),
            None => {
                e.error("E474: Failed to convert list to string");
                return int(0);
            }
        },
        v => match e.str_chk(v) {
            Some(s) => s,
            None => return int(0),
        },
    };
    match decode_json(e, &text) {
        Ok(v) => v,
        Err(m) => {
            e.error(m);
            e.error(format!("E474: Failed to parse {text}"));
            int(0)
        }
    }
}

// ---- msgpack decoding --------------------------------------------------------------------------------------------------------------

enum MpError {
    Error,
    Eof,
}

struct Reader<'a> {
    data: &'a [u8],
    pos: usize,
}

impl Reader<'_> {
    fn take(&mut self, n: usize) -> Result<&[u8], MpError> {
        if self.pos + n > self.data.len() {
            return Err(MpError::Eof);
        }
        let s = &self.data[self.pos..self.pos + n];
        self.pos += n;
        Ok(s)
    }

    fn be(&mut self, n: usize) -> Result<u64, MpError> {
        Ok(self
            .take(n)?
            .iter()
            .fold(0u64, |a, &b| (a << 8) | u64::from(b)))
    }
}

/// `unpack_typval`: one value.
fn unpack(e: &mut Editor, r: &mut Reader, depth: usize) -> Result<Value, MpError> {
    if depth > 200 {
        return Err(MpError::Error);
    }
    let t = r.take(1)?[0];
    let uint = |n: u64| {
        if n <= i64::MAX as u64 {
            Value::Int(n as i64)
        } else {
            // `positive_integer_to_special_typval`
            special_dict(
                e,
                Mp::Integer,
                Value::list(vec![
                    int(1),
                    int(((n >> 62) & 0x3) as i64),
                    int(((n >> 31) & 0x7FFF_FFFF) as i64),
                    int((n & 0x7FFF_FFFF) as i64),
                ]),
            )
        }
    };
    Ok(match t {
        0x00..=0x7f => Value::Int(i64::from(t)),
        0xe0..=0xff => Value::Int(i64::from(t as i8)),
        0xc0 => Value::None,
        0xc2 => Value::Bool(false),
        0xc3 => Value::Bool(true),
        0xcc => uint(r.be(1)?),
        0xcd => uint(r.be(2)?),
        0xce => uint(r.be(4)?),
        0xcf => uint(r.be(8)?),
        0xd0 => Value::Int(i64::from(r.be(1)? as u8 as i8)),
        0xd1 => Value::Int(i64::from(r.be(2)? as u16 as i16)),
        0xd2 => Value::Int(i64::from(r.be(4)? as u32 as i32)),
        0xd3 => Value::Int(r.be(8)? as i64),
        0xca => Value::Float(f64::from(f32::from_bits(r.be(4)? as u32))),
        0xcb => Value::Float(f64::from_bits(r.be(8)?)),
        0xa0..=0xbf => str_of(r, (t & 0x1f) as usize)?,
        0xd9 | 0xc4 => {
            let n = r.be(1)? as usize;
            str_of(r, n)?
        }
        0xda | 0xc5 => {
            let n = r.be(2)? as usize;
            str_of(r, n)?
        }
        0xdb | 0xc6 => {
            let n = r.be(4)? as usize;
            str_of(r, n)?
        }
        0x90..=0x9f => array_of(e, r, (t & 0xf) as usize, depth)?,
        0xdc => {
            let n = r.be(2)? as usize;
            array_of(e, r, n, depth)?
        }
        0xdd => {
            let n = r.be(4)? as usize;
            array_of(e, r, n, depth)?
        }
        0x80..=0x8f => map_of(e, r, (t & 0xf) as usize, depth)?,
        0xde => {
            let n = r.be(2)? as usize;
            map_of(e, r, n, depth)?
        }
        0xdf => {
            let n = r.be(4)? as usize;
            map_of(e, r, n, depth)?
        }
        0xd4 | 0xd5 | 0xd6 | 0xd7 | 0xd8 | 0xc7 | 0xc8 | 0xc9 => {
            let n = match t {
                0xd4 => 1,
                0xd5 => 2,
                0xd6 => 4,
                0xd7 => 8,
                0xd8 => 16,
                0xc7 => r.be(1)? as usize,
                0xc8 => r.be(2)? as usize,
                _ => r.be(4)? as usize,
            };
            let ty = r.take(1)?[0] as i8;
            let data = r.take(n)?.to_vec();
            special_dict(
                e,
                Mp::Ext,
                Value::list(vec![int(i64::from(ty)), lines_of(&data)]),
            )
        }
        _ => return Err(MpError::Error),
    })
}

fn str_of(r: &mut Reader, n: usize) -> Result<Value, MpError> {
    Ok(decode_string(r.take(n)?, false))
}

fn array_of(e: &mut Editor, r: &mut Reader, n: usize, depth: usize) -> Result<Value, MpError> {
    let mut items = Vec::new();
    for _ in 0..n {
        items.push(unpack(e, r, depth + 1)?);
    }
    Ok(Value::list(items))
}

fn map_of(e: &mut Editor, r: &mut Reader, n: usize, depth: usize) -> Result<Value, MpError> {
    let mut pairs = Vec::new();
    for _ in 0..n {
        let k = unpack(e, r, depth + 1)?;
        let v = unpack(e, r, depth + 1)?;
        pairs.push((k, v));
    }
    // A Dictionary when every key is a String that is not empty and none is there twice.
    let keys_ok = pairs
        .iter()
        .all(|(k, _)| matches!(k, Value::Str(s) if !s.is_empty()));
    if keys_ok {
        let mut m = DictMap::new();
        let mut dup = false;
        for (k, v) in &pairs {
            let Value::Str(s) = k else { continue };
            if m.insert(s.clone(), v.clone()).is_some() {
                // `tv_dict_add` fails (`hash_add`) and the pairs are used as they are.
                e.error(format!(
                    "E685: Internal error: hash_add(): duplicate key \"{s}\""
                ));
                dup = true;
                break;
            }
        }
        if !dup {
            return Ok(Value::dict(m));
        }
    }
    Ok(special_dict(
        e,
        Mp::Map,
        Value::list(
            pairs
                .into_iter()
                .map(|(k, v)| Value::list(vec![k, v]))
                .collect(),
        ),
    ))
}

/// `unpack_typval`: the value at the start of `data` and the bytes it took; none when it is cut short or is no msgpack.
pub(super) fn unpack_typval(e: &mut Editor, data: &[u8]) -> Option<(Value, usize)> {
    let mut r = Reader { data, pos: 0 };
    unpack(e, &mut r, 0).ok().map(|v| (v, r.pos))
}

/// `msgpackparse({list} | {blob})`.
pub(super) fn f_msgpackparse(e: &mut Editor, a: &[Value]) -> Value {
    let data: Vec<u8> = match &a[0] {
        Value::Blob(b) => b.borrow().bytes.clone(),
        Value::List(l) => {
            let items = l.borrow().to_vec();
            if items.is_empty() {
                return Value::list(Vec::new());
            }
            // The lines are joined by NL, a NL in one is a NUL, and a line break ends the last one too.
            if !matches!(items[0], Value::Str(_)) {
                e.error("E475: Invalid argument: List item is not a string");
                return Value::list(Vec::new());
            }
            let mut out = Vec::new();
            for (i, x) in items.iter().enumerate() {
                let Value::Str(s) = x else {
                    e.error("E475: Invalid argument: List item is not a string");
                    return Value::list(Vec::new());
                };
                out.extend(
                    super::bytestr::decode(s)
                        .iter()
                        .map(|&c| if c == b'\n' { 0 } else { c }),
                );
                if i + 1 < items.len() {
                    out.push(b'\n');
                }
            }
            out
        }
        _ => {
            e.error("E899: Argument of msgpackparse() must be a List or Blob");
            return int(0);
        }
    };
    let mut r = Reader {
        data: &data,
        pos: 0,
    };
    let mut out = Vec::new();
    while r.pos < data.len() {
        match unpack(e, &mut r, 0) {
            Ok(v) => out.push(v),
            Err(MpError::Eof) => {
                e.error("E475: Invalid argument: Incomplete msgpack string");
                break;
            }
            Err(MpError::Error) => {
                e.error("E475: Invalid argument: Failed to parse msgpack string");
                break;
            }
        }
    }
    Value::list(out)
}
