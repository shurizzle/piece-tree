//! API functions of `api/vim.c` and `api/vimscript.c` called from Vimscript: `nvim_get_keymap()`, `nvim_buf_get_keymap()`
//! (`keymap_array` of `mapping.c`), `nvim_get_mode()` and `nvim_exec2()` (`exec_impl`).

use super::mapfuncs::fill_dict;
use super::usercmd::{api_bool, api_err, find_buffer, keydict};
use super::value::{DictMap, Value};
use crate::editor::Editor;
use crate::editor::mapping::{
    CMDLINE, INSERT, LANGMAP, MODE_MAP, MODE_MAP_BANG, MapTable, NORMAL, OP_PENDING, SELECT,
    TERMINAL, VISUAL,
};

/// `get_map_mode`: the mode bits of the first char of `p` and the rest of it.
fn get_map_mode(p: &str, forceit: bool) -> (u16, &str) {
    let rest = p.get(1..).unwrap_or("");
    let mode = match p.as_bytes().first() {
        Some(b'i') => INSERT,
        Some(b'l') => LANGMAP,
        Some(b'c') => CMDLINE,
        Some(b'n') if !rest.starts_with('o') => NORMAL,
        Some(b'v') => VISUAL | SELECT,
        Some(b'x') => VISUAL,
        Some(b's') => SELECT,
        Some(b'o') => OP_PENDING,
        Some(b't') => TERMINAL,
        _ => return (if forceit { MODE_MAP_BANG } else { MODE_MAP }, p),
    };
    (mode, rest)
}

/// `keymap_array`: the mappings (or abbreviations, "ia", "ca", "!a") of `mode` in `maps`/`abbrs`, in the order of the table.
fn keymap_array(mode: &str, maps: &MapTable, abbrs: &MapTable, buffer: i64) -> Value {
    let p = if mode.is_empty() { "m" } else { mode };
    let forceit = p.starts_with('!');
    let (int_mode, mut p) = get_map_mode(p, forceit);
    if forceit {
        p = &p[1..];
    }
    let is_abbrev = int_mode & (INSERT | CMDLINE) != 0 && p.starts_with('a');
    let table = if is_abbrev { abbrs } else { maps };
    Value::list(
        table
            .visible()
            .filter(|mp| int_mode & mp.mode != 0)
            .map(|mp| fill_dict(mp, buffer, false))
            .collect(),
    )
}

fn wrong(n: usize, fname: &str, ty: &str) -> String {
    format!("Wrong type for argument {n} when calling {fname}, expecting {ty}")
}

/// `nvim_get_keymap({mode})`.
pub(in crate::editor) fn f_nvim_get_keymap(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Str(mode) = &a[0] else {
        return api_err(e, wrong(1, "nvim_get_keymap", "String"));
    };
    keymap_array(mode, &e.maps, &e.abbrs, 0)
}

/// `nvim_buf_get_keymap({buffer}, {mode})`.
pub(in crate::editor) fn f_nvim_buf_get_keymap(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Int(n) = a[0] else {
        return api_err(e, wrong(1, "nvim_buf_get_keymap", "Buffer"));
    };
    let Value::Str(mode) = &a[1] else {
        return api_err(e, wrong(2, "nvim_buf_get_keymap", "String"));
    };
    let id = match find_buffer(e, n) {
        Ok(id) => id,
        Err(m) => return api_err(e, m),
    };
    let b = e.buffer(id).expect("found by find_buffer");
    keymap_array(mode, &b.maps, &b.abbrs, i64::try_from(id).unwrap_or(0))
}

/// `nvim_get_mode()`: a script that calls it is running, so Neovim is not waiting for input.
pub(in crate::editor) fn f_nvim_get_mode(e: &mut Editor, _: &[Value]) -> Value {
    let mut d = DictMap::new();
    d.insert("mode".into(), Value::Str(e.get_mode().as_str().into()));
    d.insert("blocking".into(), Value::Bool(false));
    Value::dict(d)
}

/// `nvim_exec2({src}, {opts})`.
pub(in crate::editor) fn f_nvim_exec2(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Str(src) = &a[0] else {
        return api_err(e, wrong(1, "nvim_exec2", "String"));
    };
    let o = match keydict(&a[1], &["output"]) {
        Ok(o) => o,
        Err(m) if m.is_empty() => {
            return api_err(e, wrong(2, "nvim_exec2", "Dict(exec_opts) *"));
        }
        Err(m) => return api_err(e, m),
    };
    let mut output = false;
    for (k, v) in &o {
        match api_bool(k, v) {
            Ok(b) => output = b,
            Err(_) => {
                let m = format!(
                    "Invalid '{k}': expected Boolean, got {}",
                    super::usercmd::api_type(v)
                );
                return api_err(e, m);
            }
        }
    }
    let src = src.to_string();
    // `do_source_str`: the name tells where it was called from.
    let name = match e.scripts.stack.last() {
        Some(f) => format!(
            "nvim_exec2() called at {}:{}",
            f.sourcing_name(),
            e.sourcing_lnum()
        ),
        None => "nvim_exec2()".into(),
    };
    let mut d = DictMap::new();
    match e.exec_impl(&name, &src, output) {
        Ok(out) if output => {
            d.insert("output".into(), Value::Str(out.as_str().into()));
        }
        Ok(_) => {}
        Err(m) => return api_err(e, m),
    }
    Value::dict(d)
}

/// `nvim_get_hl({ns_id}, {opts})`: `ns_get_hl_defs`. rim has no `nvim_set_hl()`, so a namespace other than 0 defines nothing.
pub(in crate::editor) fn f_nvim_get_hl(e: &mut Editor, a: &[Value]) -> Value {
    use super::autocmdapi::{get, opts};
    let Value::Int(ns) = a[0] else {
        return api_err(e, wrong(1, "nvim_get_hl", "Integer"));
    };
    let o = match opts(
        &a[1],
        &[
            ("id", "Integer"),
            ("name", "String"),
            ("link", "Boolean"),
            ("create", "Boolean"),
        ],
        "nvim_get_hl",
        2,
        "get_highlight",
    ) {
        Ok(o) => o,
        Err(m) => return api_err(e, m),
    };
    let flag = |k: &str| get(&o, k).is_none_or(|v| api_bool(k, v).unwrap_or(false));
    let link = flag("link");
    let mut id: i64 = -1;
    if let Some(Value::Str(name)) = get(&o, "name") {
        let name = name.to_string();
        if flag("create") {
            id = match e.hl_groups.syn_check_group_pub(&name) {
                Ok(n) => i64::try_from(n).unwrap_or(0),
                Err(m) => {
                    // `syn_add_group`: `msg_source(HLF_W)` before its error.
                    if m.starts_with("E5248") {
                        e.msg_source();
                    }
                    e.error(m);
                    0
                }
            };
        } else {
            id = i64::try_from(e.hl_groups.name2id_pub(&name)).unwrap_or(0);
            if id == 0 {
                return Value::dict(DictMap::new());
            }
        }
    } else if let Some(Value::Int(n)) = get(&o, "id") {
        id = *n;
    }
    let hl = &e.hl_groups;
    if id != -1 {
        if id < 1 || id > i64::try_from(hl.count()).unwrap_or(0) {
            return api_err(e, "Highlight id out of bounds");
        }
        let id = usize::try_from(id).unwrap_or(0);
        let id = if link { id } else { hl.final_id_pub(id) };
        let d = if ns == 0 { hl.hlgroup2dict(id) } else { None };
        return Value::dict(d.unwrap_or_default());
    }
    let mut rv = DictMap::new();
    let mut dups = Vec::new();
    if ns == 0 {
        for i in 1..=hl.count() {
            if let Some(d) = hl.hlgroup2dict(i) {
                let name = hl.name_of(if link { i } else { hl.final_id_pub(i) });
                // Without `link` two groups can have one name: the API Dict keeps both, `object_to_vim` adds the first.
                if rv.contains_key(name) {
                    dups.push(format!(
                        "E685: Internal error: hash_add(): duplicate key \"{name}\""
                    ));
                } else {
                    rv.insert(name.into(), Value::dict(d));
                }
            }
        }
    }
    for m in dups {
        e.error(m);
    }
    Value::dict(rv)
}
