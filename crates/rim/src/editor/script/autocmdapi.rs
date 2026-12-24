//! The autocommand functions of the API, ported from Neovim's `api/autocmd.c`: `nvim_create_autocmd()`,
//! `nvim_get_autocmds()`, `nvim_del_autocmd()`, `nvim_clear_autocmds()`, `nvim_create_augroup()`, `nvim_del_augroup_by_id()`,
//! `nvim_del_augroup_by_name()` and `nvim_exec_autocmds()`. The callback of an autocommand is the name of a Vim function (no
//! Lua); a Funcref reaches the API as nil, as in Neovim.

use super::auevents::EVENT_NAMES;
use super::autocmd::{
    AUGROUP_ALL, AUGROUP_DEFAULT, AUGROUP_ERROR, NUM_EVENTS, aucmd_span_pattern, event_nr2name,
    is_buflocal,
};
use super::usercmd::{api_bool, api_err, api_type, find_buffer, keydict};
use super::value::{DictMap, Value};
use crate::editor::Editor;

/// `AUCMD_MAX_PATTERNS`.
const MAX_PATTERNS: usize = 256;

pub(in crate::editor) type Opts = Vec<(String, Value)>;

pub(in crate::editor) fn get<'a>(o: &'a Opts, k: &str) -> Option<&'a Value> {
    o.iter().find(|(n, _)| n == k).map(|(_, v)| v)
}

/// The type a Funcref has once it is an API object: nil.
fn obj_type(v: &Value) -> &'static str {
    if matches!(v, Value::Func(_) | Value::Partial(_)) {
        "nil"
    } else {
        api_type(v)
    }
}

/// The keys of a `Dict(...)` argument, with the typed ones checked (`api_dict_to_keydict`).
pub(in crate::editor) fn opts(
    a: &Value,
    keys: &[(&str, &str)],
    fname: &str,
    argn: usize,
    set: &str,
) -> Result<Opts, String> {
    let names: Vec<&str> = keys.iter().map(|k| k.0).collect();
    let o = keydict(a, &names).map_err(|m| {
        if m.is_empty() {
            format!("Wrong type for argument {argn} when calling {fname}, expecting Dict({set}) *")
        } else {
            m
        }
    })?;
    for (k, v) in &o {
        let ty = keys.iter().find(|n| n.0 == k).map_or("", |n| n.1);
        let ok = match ty {
            "Boolean" => {
                api_bool(k, v)?;
                true
            }
            "Integer" | "Buffer" | "Window" | "Tabpage" => matches!(v, Value::Int(_)),
            "String" => matches!(v, Value::Str(_)),
            _ => true,
        };
        if !ok {
            return Err(format!("Invalid '{k}': expected {ty}, got {}", obj_type(v)));
        }
    }
    Ok(o)
}

fn flag(o: &Opts, k: &str) -> bool {
    get(o, k).is_some_and(|v| api_bool(k, v).unwrap_or(false))
}

/// `GET_ONE_EVENT`: `event_name2nr_str`, the whole string is the name.
fn one_event(s: &str) -> Result<usize, String> {
    EVENT_NAMES
        .iter()
        .find(|e| e.0.eq_ignore_ascii_case(s))
        .map(|e| e.1)
        .ok_or_else(|| format!("Invalid 'event': '{s}'"))
}

/// `check_string_array`.
fn string_array(v: &Value, name: &str) -> Result<Vec<String>, String> {
    let Value::List(l) = v else {
        unreachable!("an Array")
    };
    l.borrow()
        .iter()
        .map(|i| match i {
            Value::Str(s) if s.contains('\n') => Err(format!("'{name}' item contains newlines")),
            Value::Str(s) => Ok(s.to_string()),
            _ => Err(format!(
                "Invalid '{name}' item: expected String, got {}",
                obj_type(i)
            )),
        })
        .collect()
}

/// `unpack_string_or_array`.
fn string_or_array(v: Option<&Value>, k: &str, required: bool) -> Result<Vec<String>, String> {
    match v {
        Some(Value::Str(s)) => Ok(vec![s.to_string()]),
        Some(l @ Value::List(_)) => string_array(l, k),
        None if !required => Ok(Vec::new()),
        v => Err(format!(
            "Invalid '{k}': expected Array or String, got {}",
            v.map_or("nil", obj_type)
        )),
    }
}

/// The patterns of a comma-separated list (`aucmd_span_pattern`).
fn span_patterns(mut pat: &str, out: &mut Vec<String>) {
    loop {
        let (s, len) = aucmd_span_pattern(pat);
        if len == 0 {
            break;
        }
        out.push(pat[s..s + len].to_string());
        pat = &pat[s + len..];
    }
}

/// `has_buf` and the handle of `buf` or `buffer`, and the conflicts of these keys with each other and with `pattern`.
fn buf_key(o: &Opts) -> Result<(bool, Option<Value>), String> {
    let (buf, buffer) = (get(o, "buf"), get(o, "buffer"));
    if buf.is_some() && buffer.is_some() {
        return Err("Conflict: 'buf' not allowed with 'buffer'".into());
    }
    let has = buf.is_some() || buffer.is_some();
    if has && get(o, "pattern").is_some() {
        return Err("Conflict: 'pattern' not allowed with 'buf'".into());
    }
    Ok((has, buf.or(buffer).cloned()))
}

fn handle(v: &Option<Value>) -> i64 {
    match v {
        Some(Value::Int(n)) => *n,
        _ => 0,
    }
}

impl Editor {
    /// `augroup_exists(augroup_name(n))`.
    fn group_by_nr(&self, n: i64) -> bool {
        let Ok(g) = i32::try_from(n) else {
            return false;
        };
        g != 0
            && self
                .au
                .augroup_name(g)
                .is_some_and(|name| self.au.augroup_find(name) > 0)
    }

    /// `get_augroup_from_object`.
    fn augroup_from_object(&self, g: Option<&Value>) -> Result<i32, String> {
        match g {
            None => Ok(AUGROUP_DEFAULT),
            Some(Value::Str(s)) => match self.au.augroup_find(s) {
                AUGROUP_ERROR => Err(format!("Invalid 'group': '{s}'")),
                g => Ok(g),
            },
            Some(Value::Int(n)) if self.group_by_nr(*n) => Ok(*n as i32),
            Some(Value::Int(n)) => Err(format!("Invalid 'group': {n}")),
            Some(v) => Err(format!(
                "Invalid 'group': expected String or Integer, got {}",
                obj_type(v)
            )),
        }
    }

    /// `get_patterns_from_pattern_or_buf`.
    fn patterns_or_buf(
        &self,
        pattern: Option<&Value>,
        has_buf: bool,
        buf: i64,
        fallback: &str,
    ) -> Result<Vec<String>, String> {
        let mut out = Vec::new();
        match pattern {
            None if has_buf => out.push(format!("<buffer={}>", find_buffer(self, buf)?)),
            None => {}
            Some(Value::Str(s)) => span_patterns(s, &mut out),
            Some(l @ Value::List(_)) => {
                for s in string_array(l, "pattern")? {
                    span_patterns(&s, &mut out);
                }
            }
            Some(v) => {
                return Err(format!(
                    "Invalid 'pattern': expected String or Table, got {}",
                    obj_type(v)
                ));
            }
        }
        if out.is_empty() {
            out.push(fallback.to_string());
        }
        Ok(out)
    }

    fn create_autocmd(&mut self, a: &[Value]) -> Result<i64, String> {
        let keys = [
            ("buffer", "Buffer"),
            ("buf", "Buffer"),
            ("callback", ""),
            ("command", "String"),
            ("desc", "String"),
            ("group", ""),
            ("nested", "Boolean"),
            ("once", "Boolean"),
            ("pattern", ""),
        ];
        let o = opts(&a[1], &keys, "nvim_create_autocmd", 2, "create_autocmd")?;
        let events = string_or_array(Some(&a[0]), "event", true)?;
        let (callback, command) = (get(&o, "callback"), get(&o, "command"));
        if callback.is_some() && command.is_some() {
            return Err("Conflict: 'callback' not allowed with 'command'".into());
        }
        let (cmd, func) = match (callback, command) {
            (Some(Value::Str(f)), _) => (String::new(), Some(f.to_string())),
            (Some(v), _) => {
                return Err(format!(
                    "Invalid 'callback': expected Lua function or Vim function name, got {}",
                    obj_type(v)
                ));
            }
            (None, Some(Value::Str(c))) => (c.to_string(), None),
            _ => return Err("Required: 'command' or 'callback'".into()),
        };
        let group = self.augroup_from_object(get(&o, "group"))?;
        let (has_buf, buf) = buf_key(&o)?;
        let patterns = self.patterns_or_buf(get(&o, "pattern"), has_buf, handle(&buf), "*")?;
        let desc = match get(&o, "desc") {
            Some(Value::Str(d)) => Some(d.to_string()),
            _ => None,
        };
        if events.is_empty() {
            return Err("Required: 'event'".into());
        }
        let id = self.au.next_autocmd_id;
        self.au.next_autocmd_id += 1;
        let (once, nested) = (flag(&o, "once"), flag(&o, "nested"));
        for ev in &events {
            let event = one_event(ev)?;
            for p in &patterns {
                if !self.autocmd_register_id(
                    id,
                    event,
                    p,
                    group,
                    once,
                    nested,
                    desc.as_deref(),
                    &cmd,
                    func.as_deref(),
                ) {
                    return Err("Failed to set autocmd".into());
                }
            }
        }
        Ok(id)
    }

    fn get_autocmds(&mut self, a: &[Value]) -> Result<Value, String> {
        let keys = [
            ("event", ""),
            ("group", ""),
            ("pattern", ""),
            ("buffer", ""),
            ("buf", ""),
            ("id", "Integer"),
        ];
        let o = opts(&a[0], &keys, "nvim_get_autocmds", 1, "get_autocmds")?;
        let group = match get(&o, "group") {
            None => 0,
            Some(Value::Str(s)) => match self.au.augroup_find(s) {
                g if g >= 0 => g,
                _ => return Err(format!("Invalid 'group': '{s}'")),
            },
            Some(Value::Int(n)) if self.group_by_nr(*n) => *n as i32,
            Some(Value::Int(n)) => return Err(format!("Invalid 'group': {n}")),
            Some(v) => {
                return Err(format!(
                    "Invalid 'group': expected String or Integer, got {}",
                    obj_type(v)
                ));
            }
        };
        let id = match get(&o, "id") {
            Some(Value::Int(n)) => *n,
            _ => -1,
        };
        let events: Option<Vec<usize>> = match get(&o, "event") {
            None => None,
            Some(Value::Str(s)) => Some(vec![one_event(s)?]),
            Some(Value::List(l)) => Some(
                l.borrow()
                    .iter()
                    .map(|v| match v {
                        Value::Str(s) => one_event(s),
                        v => Err(format!(
                            "Invalid 'event item': expected String, got {}",
                            obj_type(v)
                        )),
                    })
                    .collect::<Result<_, _>>()?,
            ),
            Some(_) => return Err("Invalid 'event': expected String or Array".into()),
        };
        let (has_buf, buf) = buf_key(&o)?;
        let mut filters: Vec<String> = Vec::new();
        match get(&o, "pattern") {
            None => {}
            Some(Value::Str(s)) => filters.push(s.to_string()),
            Some(Value::List(l)) => {
                let l = l.borrow();
                if l.len() > MAX_PATTERNS {
                    return Err(format!("Too many patterns (maximum of {MAX_PATTERNS})"));
                }
                for v in l.iter() {
                    match v {
                        Value::Str(s) => filters.push(s.to_string()),
                        v => {
                            return Err(format!(
                                "Invalid 'pattern': expected String, got {}",
                                obj_type(v)
                            ));
                        }
                    }
                }
            }
            Some(v) => {
                return Err(format!(
                    "Invalid 'pattern': expected String or Array, got {}",
                    obj_type(v)
                ));
            }
        }
        match &buf {
            Some(Value::Int(n)) => filters.push(format!("<buffer={}>", find_buffer(self, *n)?)),
            Some(Value::List(l)) => {
                let l = l.borrow();
                if l.len() > MAX_PATTERNS {
                    return Err(format!("Too many buffers (maximum of {MAX_PATTERNS})"));
                }
                for v in l.iter() {
                    match v {
                        Value::Int(n) => {
                            filters.push(format!("<buffer={}>", find_buffer(self, *n)?))
                        }
                        v => {
                            return Err(format!(
                                "Invalid 'buffer': expected Integer, got {}",
                                obj_type(v)
                            ));
                        }
                    }
                }
            }
            Some(v) if has_buf => {
                return Err(format!(
                    "Invalid 'buffer': expected Integer or Array, got {}",
                    obj_type(v)
                ));
            }
            _ => {}
        }
        let filters: Vec<String> = filters
            .into_iter()
            .map(|p| {
                if is_buflocal(&p) {
                    self.normalize_buflocal(&p).0
                } else {
                    p
                }
            })
            .collect();
        let s = |t: &str| Value::Str(t.into());
        let mut out = Vec::new();
        for event in 0..NUM_EVENTS {
            if events.as_ref().is_some_and(|e| !e.contains(&event)) {
                continue;
            }
            for ac in self.au.autocmds_of(event) {
                if (id != -1 && ac.id != id) || (group != 0 && ac.group != group) {
                    continue;
                }
                if !filters.is_empty() && !filters.iter().any(|f| *f == ac.pat) {
                    continue;
                }
                let mut d = DictMap::new();
                if ac.group != AUGROUP_DEFAULT {
                    d.insert("group".into(), Value::Int(ac.group.into()));
                    d.insert(
                        "group_name".into(),
                        s(self.au.augroup_name(ac.group).unwrap_or_default()),
                    );
                }
                if ac.id > 0 {
                    d.insert("id".into(), Value::Int(ac.id));
                }
                if let Some(desc) = &ac.desc {
                    d.insert("desc".into(), s(desc));
                }
                d.insert("command".into(), s(ac.cmd));
                if let Some(f) = &ac.callback {
                    d.insert("callback".into(), s(&format!("<vim function: {f}>")));
                }
                d.insert("pattern".into(), s(ac.pat));
                d.insert("event".into(), s(event_nr2name(event)));
                d.insert("once".into(), Value::Bool(ac.once));
                d.insert("buflocal".into(), Value::Bool(ac.buflocal_nr != 0));
                if ac.buflocal_nr != 0 {
                    d.insert("buf".into(), Value::Int(ac.buflocal_nr as i64));
                    d.insert("buffer".into(), Value::Int(ac.buflocal_nr as i64));
                }
                out.push(Value::dict(d));
            }
        }
        Ok(Value::list(out))
    }

    fn clear_autocmds(&mut self, a: &[Value]) -> Result<(), String> {
        let keys = [
            ("buffer", "Buffer"),
            ("buf", "Buffer"),
            ("event", ""),
            ("group", ""),
            ("pattern", ""),
        ];
        let o = opts(&a[0], &keys, "nvim_clear_autocmds", 1, "clear_autocmds")?;
        let events = string_or_array(get(&o, "event"), "event", false)?;
        let (has_buf, buf) = buf_key(&o)?;
        let group = self.augroup_from_object(get(&o, "group"))?;
        // Clearing without a pattern clears every pattern: the fallback is empty.
        let patterns = self.patterns_or_buf(get(&o, "pattern"), has_buf, handle(&buf), "")?;
        let events: Vec<usize> = if events.is_empty() {
            (0..NUM_EVENTS).collect()
        } else {
            events
                .iter()
                .map(|e| one_event(e))
                .collect::<Result<_, _>>()?
        };
        for event in events {
            for p in &patterns {
                if !self.do_autocmd_event(event, p, false, false, "", true, group) {
                    return Err("Failed to clear autocmd".into());
                }
            }
        }
        Ok(())
    }

    fn exec_autocmds(&mut self, a: &[Value]) -> Result<(), String> {
        let keys = [
            ("buffer", "Buffer"),
            ("buf", "Buffer"),
            ("group", ""),
            ("modeline", "Boolean"),
            ("pattern", ""),
            ("data", ""),
        ];
        let o = opts(&a[1], &keys, "nvim_exec_autocmds", 2, "exec_autocmds")?;
        let events = string_or_array(Some(&a[0]), "event", true)?;
        let group = match get(&o, "group") {
            None => AUGROUP_ALL,
            g => self.augroup_from_object(g)?,
        };
        let (has_buf, buf) = buf_key(&o)?;
        let mut b = self.buf.id;
        if has_buf {
            b = find_buffer(self, handle(&buf))?;
        }
        let patterns = self.patterns_or_buf(get(&o, "pattern"), has_buf, handle(&buf), "")?;
        // shortcut: `data` is accepted and not passed on: only a Lua callback gets it, and rim has no Lua.
        let modeline = get(&o, "modeline").is_none_or(|v| api_bool("modeline", v).unwrap_or(true));
        let mut did = false;
        for ev in &events {
            let event = one_event(ev)?;
            for p in &patterns {
                let fname = (!has_buf).then_some(p.as_str());
                did |= self.apply_autocmds_group(event, fname, None, true, group, Some(b), None);
            }
        }
        if did && modeline {
            self.do_modelines();
        }
        Ok(())
    }
}

impl Editor {
    /// `:lua` of the one statement 0.13's `:mksession` writes for a buffer-local directory (`ex_session.c`, `:bcd`): a one-shot
    /// `BufEnter` autocommand of `bufadd(name)` that runs `:bcd {dir}` literally (`magic = { file = false, bar = false }`), run
    /// natively. False for any other input.
    // shortcut: rim has no Lua (permanent), any other `:lua` is `E492`; never.
    pub(in crate::editor) fn ex_lua_session(&mut self, arg: &str) -> bool {
        const HEAD: &str =
            "vim.api.nvim_create_autocmd('BufEnter', { once = true, buffer = vim.fn.bufadd([==[";
        const MID: &str = "]==]), callback = function() vim.cmd.bcd({ [==[";
        const TAIL: &str = "]==], magic = { file = false, bar = false } }) end })";
        let Some((name, dir)) = arg
            .strip_prefix(HEAD)
            .and_then(|r| r.strip_suffix(TAIL))
            .and_then(|r| r.split_once(MID))
        else {
            return false;
        };
        let Value::Int(buf) = super::bufinfo::f_bufadd(self, &[Value::Str(name.into())]) else {
            return false;
        };
        let Ok(group) = self.augroup_from_object(None) else {
            return false;
        };
        let id = self.au.next_autocmd_id;
        self.au.next_autocmd_id += 1;
        // `fnameescape()` makes the expansion of `:bcd` give the name back as it is.
        let cmd = format!("bcd {}", self.fname_escape(dir));
        self.autocmd_register_id(
            id,
            super::auevents::EVENT_BUFENTER,
            &format!("<buffer={buf}>"),
            group,
            true,
            false,
            None,
            &cmd,
            None,
        );
        true
    }
}

/// `nvim_create_autocmd({event}, {opts})`.
pub(in crate::editor) fn f_nvim_create_autocmd(e: &mut Editor, a: &[Value]) -> Value {
    match e.create_autocmd(a) {
        Ok(id) => Value::Int(id),
        Err(m) => api_err(e, m),
    }
}

/// `nvim_get_autocmds({opts})`.
pub(in crate::editor) fn f_nvim_get_autocmds(e: &mut Editor, a: &[Value]) -> Value {
    e.get_autocmds(a).unwrap_or_else(|m| api_err(e, m))
}

/// `nvim_del_autocmd({id})`: `autocmd_delete_id`.
pub(in crate::editor) fn f_nvim_del_autocmd(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Int(id) = a[0] else {
        return api_err(
            e,
            "Wrong type for argument 1 when calling nvim_del_autocmd, expecting Integer",
        );
    };
    if id <= 0 {
        return api_err(e, format!("Invalid autocmd id: {id}"));
    }
    if !e.au.delete_id(id) {
        return api_err(e, "Failed to delete autocmd");
    }
    Value::None
}

/// `nvim_clear_autocmds({opts})`.
pub(in crate::editor) fn f_nvim_clear_autocmds(e: &mut Editor, a: &[Value]) -> Value {
    match e.clear_autocmds(a) {
        Ok(()) => Value::None,
        Err(m) => api_err(e, m),
    }
}

/// `nvim_create_augroup({name}, {opts})`: the group, emptied unless `clear` is false.
pub(in crate::editor) fn f_nvim_create_augroup(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Str(name) = &a[0] else {
        return api_err(
            e,
            "Wrong type for argument 1 when calling nvim_create_augroup, expecting String",
        );
    };
    let o = match opts(
        &a[1],
        &[("clear", "Boolean")],
        "nvim_create_augroup",
        2,
        "create_augroup",
    ) {
        Ok(o) => o,
        Err(m) => return api_err(e, m),
    };
    let group = e.au.augroup_add(name);
    if get(&o, "clear").is_none_or(|v| api_bool("clear", v).unwrap_or(true)) {
        for event in 0..NUM_EVENTS {
            e.au.del_for_event_and_group(event, group);
        }
    }
    Value::Int(group.into())
}

/// `TRY_WRAP` of `augroup_del`: its error becomes the error of the call.
fn del_augroup(e: &mut Editor, name: Option<String>, id_for_error: i32) -> Value {
    match e.augroup_del_mode(name.as_deref(), id_for_error, false) {
        Ok(()) => Value::None,
        Err(m) => api_err(e, format!("Vim:{m}")),
    }
}

/// `nvim_del_augroup_by_id({id})`.
pub(in crate::editor) fn f_nvim_del_augroup_by_id(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Int(id) = a[0] else {
        return api_err(
            e,
            "Wrong type for argument 1 when calling nvim_del_augroup_by_id, expecting Integer",
        );
    };
    // `augroup_del_by_id`: the id is an `int`.
    let id = id as i32;
    let Some(name) = (id > 0)
        .then(|| e.au.augroup_name(id))
        .flatten()
        .map(String::from)
    else {
        return api_err(e, format!("Vim:E367: No such group id: {id}"));
    };
    del_augroup(e, Some(name), id)
}

/// `nvim_del_augroup_by_name({name})`.
pub(in crate::editor) fn f_nvim_del_augroup_by_name(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Str(name) = &a[0] else {
        return api_err(
            e,
            "Wrong type for argument 1 when calling nvim_del_augroup_by_name, expecting String",
        );
    };
    del_augroup(e, Some(name.to_string()), -1)
}

/// `nvim_exec_autocmds({event}, {opts})`.
pub(in crate::editor) fn f_nvim_exec_autocmds(e: &mut Editor, a: &[Value]) -> Value {
    match e.exec_autocmds(a) {
        Ok(()) => Value::None,
        Err(m) => api_err(e, m),
    }
}
