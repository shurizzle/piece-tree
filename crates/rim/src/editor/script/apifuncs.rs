//! API functions of `api/vim.c` and `api/vimscript.c` called from Vimscript: `nvim_get_keymap()`, `nvim_buf_get_keymap()`
//! (`keymap_array` of `mapping.c`), `nvim_get_mode()` and `nvim_exec2()` (`exec_impl`).

use super::mapfuncs::fill_dict;
use super::usercmd::{api_bool, api_err, find_buffer, keydict};
use super::value::{DictMap, Value};
use crate::editor::Editor;
use crate::editor::highlight::HlAttrs;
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

/// `nvim_echo({chunks}, {history}, {opts})`: `parse_hl_msg`, the checks of the options, `msg_multihl`; the message-id, -1 on error.
pub(in crate::editor) fn f_nvim_echo(e: &mut Editor, a: &[Value]) -> Value {
    use super::autocmdapi::{get, opts};
    use super::usercmd::api_type;
    const F: &str = "nvim_echo";
    let Value::List(list) = &a[0] else {
        return api_err(e, wrong(1, F, "ArrayOf(Tuple(String, *HLGroupID))"));
    };
    let history = match a[1] {
        Value::Bool(b) => b,
        Value::Int(n) => n != 0,
        _ => return api_err(e, wrong(2, F, "Boolean")),
    };
    let keys = [
        ("data", "Dict"),
        ("err", "Boolean"),
        ("id", ""),
        ("kind", "String"),
        ("percent", "Integer"),
        ("source", "String"),
        ("status", "String"),
        ("title", "String"),
        ("verbose", "Boolean"),
        ("_truncate", "Boolean"),
    ];
    let o = match opts(&a[2], &keys, F, 3, "echo_opts") {
        Ok(o) => o,
        Err(m) => return api_err(e, m),
    };
    let data = match get(&o, "data") {
        None => None,
        Some(Value::Dict(d)) => Some(d.borrow().len()),
        Some(Value::List(l)) if l.borrow().is_empty() => Some(0),
        Some(v) => {
            let m = format!("Invalid 'data': expected Dict, got {}", api_type(v));
            return api_err(e, m);
        }
    };
    let flag = |k: &str| get(&o, k).is_some_and(|v| api_bool(k, v).unwrap_or(false));
    let text = |k: &str| match get(&o, k) {
        Some(Value::Str(s)) => Some(s.to_string()),
        _ => None,
    };
    let (err, verbose, truncate) = (flag("err"), flag("verbose"), flag("_truncate"));
    // `parse_hl_msg`: a group made for a chunk stays made after an error in a later chunk.
    let mut chunks = Vec::new();
    let mut error = None;
    for c in list.borrow().iter() {
        let Value::List(c) = c else {
            let m = format!("Invalid 'chunk': expected Array, got {}", api_type(c));
            return api_err(e, error.unwrap_or(m));
        };
        let c: Vec<Value> = c.borrow().iter().cloned().collect();
        let text = match c.first() {
            Some(Value::Str(s)) if c.len() <= 2 => s.to_string(),
            _ => {
                let m = "Invalid chunk: expected Array with 1 or 2 Strings".to_string();
                return api_err(e, error.unwrap_or(m));
            }
        };
        let hl = if c.len() == 2 {
            match object_to_hl_id(e, &c[1], "text highlight") {
                Ok(n) => usize::try_from(n).unwrap_or(0),
                Err(m) => {
                    error.get_or_insert(m);
                    0
                }
            }
        } else if err {
            // `HLF_E`.
            e.hl_groups.syn_check_group_pub("ErrorMsg").unwrap_or(0)
        } else {
            0
        };
        chunks.push((text, hl));
    }
    if let Some(m) = error {
        return api_err(e, m);
    }
    // `verbose_enter`: with 'verbosefile' the message only goes to the file. A later error returns without
    // `verbose_leave`, as Neovim's `goto error` does.
    let vfile = verbose && !e.buf.opts.verbosefile.is_empty();
    if vfile {
        e.scripts.msg_silent += 1;
    }
    let kind = match text("kind") {
        Some(k) => Some(k),
        None if verbose => None,
        None => Some(
            if err {
                "echoerr"
            } else if history {
                "echomsg"
            } else {
                "echo"
            }
            .to_string(),
        ),
    };
    let progress = kind.as_deref() == Some("progress");
    let (status, title, source) = (text("status"), text("title"), text("source"));
    let percent = match get(&o, "percent") {
        Some(Value::Int(n)) => Some(*n),
        _ => None,
    };
    let nonempty = |s: &Option<String>| s.as_ref().is_some_and(|s| !s.is_empty());
    if !progress
        && (nonempty(&status)
            || nonempty(&title)
            || percent.is_some()
            || data.is_some_and(|n| n > 0)
            || nonempty(&source))
    {
        let k = kind.as_deref().unwrap_or("(null)");
        let m = format!("Conflict: title/source/status/percent/data not allowed with kind='{k}'");
        return api_err(e, m);
    }
    if progress {
        const STATUS: [&str; 4] = ["success", "failed", "running", "cancel"];
        match status.as_deref() {
            Some(s) if STATUS.contains(&s) => {}
            Some(s) => {
                let m =
                    format!("Invalid 'status': expected success|failed|running|cancel, got {s}");
                return api_err(e, m);
            }
            None => {
                return api_err(
                    e,
                    "Invalid 'status': expected success|failed|running|cancel",
                );
            }
        }
        if percent.is_some_and(|p| !(0..=100).contains(&p)) {
            return api_err(e, "Invalid 'percent': out of range");
        }
        if !nonempty(&source) {
            return api_err(e, "Required: 'opts.source'");
        }
        if source.as_deref() == Some("nvim") {
            return api_err(e, "Invalid 'source': 'nvim'");
        }
    }
    // Message-id may be user-defined only if String, not Integer (`msg_id_exists`).
    let id = match get(&o, "id") {
        Some(&Value::Int(n)) if n <= 0 || n >= e.msg_id_next => {
            return api_err(e, format!("Invalid 'id': {n}"));
        }
        None | Some(Value::None) => {
            e.msg_id_next += 1;
            Value::Int(e.msg_id_next - 1)
        }
        Some(v) => v.clone(),
    };
    // `msg_multihl`: a progress message goes to the `Progress` event, and to the command line with 'messagesopt' `progress:c`.
    if progress {
        let source = source.unwrap_or_default();
        if e.au
            .has_event(crate::editor::script::auevents::EVENT_PROGRESS)
        {
            let ev = crate::editor::script::auevents::EVENT_PROGRESS;
            e.apply_autocmds(ev, Some(&source), None, true, None);
        }
        if !e.progress_to_cmd() {
            return id;
        }
        // `format_progress_message`: "title: percent% text".
        let mut head = Vec::new();
        if let Some(t) = title.filter(|t| !t.is_empty()) {
            let group = match status.as_deref() {
                Some("success") => "OkMsg",
                Some("failed") => "ErrorMsg",
                Some("running") => "MoreMsg",
                _ => "WarningMsg",
            };
            head.push((t, e.hl_groups.syn_check_group_pub(group).unwrap_or(0)));
            head.push((": ".to_string(), 0));
        }
        if let Some(p) = percent {
            let hl = e.hl_groups.syn_check_group_pub("WarningMsg").unwrap_or(0);
            head.push((format!("{p:3}% "), hl));
        }
        chunks.splice(0..0, head);
    }
    let save = (e.msgs.hit_enter, e.msgs.scrolled);
    if err {
        e.echo_err_multihl(chunks, history);
    } else {
        e.echo_multihl(chunks, history, progress);
    }
    // `_truncate` (as `showmode()`): no hit-enter prompt.
    if truncate {
        (e.msgs.hit_enter, e.msgs.scrolled) = save;
    }
    if vfile {
        e.scripts.msg_silent = e.scripts.msg_silent.saturating_sub(1);
    }
    if verbose {
        // `verbose_stop`: the file is closed, the next message opens it again (`verbose_open`).
        e.msgs.verbose_stop();
    }
    id
}

/// `nvim_get_hl_ns({opts})`.
pub(in crate::editor) fn f_nvim_get_hl_ns(e: &mut Editor, a: &[Value]) -> Value {
    use super::autocmdapi::{get, opts};
    let o = match opts(&a[0], &[("winid", "Window")], "nvim_get_hl_ns", 1, "get_ns") {
        Ok(o) => o,
        Err(m) => return api_err(e, m),
    };
    let Some(&Value::Int(n)) = get(&o, "winid") else {
        return Value::Int(e.ns_hl_global);
    };
    match e.find_window_by_handle(n) {
        Ok(id) => {
            e.win_ns_sync(id, false);
            Value::Int(e.window_by_id(id).map_or(-1, |w| w.ns_hl))
        }
        Err(m) => api_err(e, m),
    }
}

/// `nvim_set_hl_ns({ns_id})`.
pub(in crate::editor) fn f_nvim_set_hl_ns(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Int(ns) = a[0] else {
        return api_err(e, wrong(1, "nvim_set_hl_ns", "Integer"));
    };
    if ns < 0 {
        return api_err(e, format!("Invalid 'namespace': {ns}"));
    }
    e.ns_hl_global = ns;
    // `redraw_all_later`: what was worked out from the highlights is stale.
    e.opt_tick += 1;
    Value::Int(0)
}

/// `nvim_set_hl_ns_fast({ns_id})`: no check of the number and no redraw in Neovim; rim's cached rows are made again.
pub(in crate::editor) fn f_nvim_set_hl_ns_fast(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Int(ns) = a[0] else {
        return api_err(e, wrong(1, "nvim_set_hl_ns_fast", "Integer"));
    };
    e.ns_hl_fast = ns;
    e.opt_tick += 1;
    Value::Int(0)
}

/// `nvim_win_set_hl_ns({window}, {ns_id})`.
pub(in crate::editor) fn f_nvim_win_set_hl_ns(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Int(w) = a[0] else {
        return api_err(e, wrong(1, "nvim_win_set_hl_ns", "Window"));
    };
    let Value::Int(ns) = a[1] else {
        return api_err(e, wrong(2, "nvim_win_set_hl_ns", "Integer"));
    };
    let id = match e.find_window_by_handle(w) {
        Ok(id) => id,
        Err(m) => return api_err(e, m),
    };
    if ns < -1 {
        return api_err(e, "Invalid 'namespace'");
    }
    e.win_ns_sync(id, false);
    let w = if id == e.win.id {
        Some(&mut e.win)
    } else {
        e.window_mut_any(id)
    };
    if let Some(w) = w {
        w.ns_hl = ns;
    }
    e.opt_tick += 1;
    Value::Int(0)
}

/// `nvim_get_hl({ns_id}, {opts})`: `ns_get_hl_defs`.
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
        let d = hl.hlgroup2dict(ns, id);
        return Value::dict(d.unwrap_or_default());
    }
    let mut rv = DictMap::new();
    let mut dups = Vec::new();
    {
        for i in 1..=hl.count() {
            if let Some(d) = hl.hlgroup2dict(ns, i) {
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

/// The keys of `Dict(highlight)`, in the order of `keysets_defs.h`.
const HIGHLIGHT_KEYS: [(&str, &str); 37] = [
    ("altfont", "Boolean"),
    ("blink", "Boolean"),
    ("bold", "Boolean"),
    ("conceal", "Boolean"),
    ("dim", "Boolean"),
    ("italic", "Boolean"),
    ("nocombine", "Boolean"),
    ("overline", "Boolean"),
    ("reverse", "Boolean"),
    ("standout", "Boolean"),
    ("strikethrough", "Boolean"),
    ("undercurl", "Boolean"),
    ("underdashed", "Boolean"),
    ("underdotted", "Boolean"),
    ("underdouble", "Boolean"),
    ("underline", "Boolean"),
    ("default", "Boolean"),
    ("cterm", "Dict"),
    ("foreground", ""),
    ("fg", ""),
    ("background", ""),
    ("bg", ""),
    ("ctermfg", ""),
    ("ctermbg", ""),
    ("special", ""),
    ("sp", ""),
    ("link", "HLGroupID"),
    ("link_global", "HLGroupID"),
    ("fallback", "Boolean"),
    ("blend", "Integer"),
    ("fg_indexed", "Boolean"),
    ("bg_indexed", "Boolean"),
    ("force", "Boolean"),
    ("update", "Boolean"),
    ("url", "String"),
    ("font", "String"),
    ("", ""),
];

/// The attributes of `Dict(highlight)` and `Dict(highlight_cterm)` with their flags, in the order `dict2hlattrs` checks them.
const HL_FLAGS: [(&str, u32); 16] = [
    ("reverse", 0x01),
    ("bold", 0x02),
    ("italic", 0x04),
    ("underline", 0x08),
    ("undercurl", 0x10),
    ("underdouble", 0x18),
    ("underdotted", 0x20),
    ("underdashed", 0x28),
    ("standout", 0x40),
    ("strikethrough", 0x80),
    ("altfont", 0x100),
    ("dim", 0x200),
    ("blink", 0x8000),
    ("conceal", 0x10000),
    ("overline", 0x20000),
    ("nocombine", 0x400),
];

/// `object_to_color`.
fn object_to_color(e: &Editor, v: &Value, key: &str, rgb: bool) -> Result<i32, String> {
    match v {
        Value::Int(n) => Ok(*n as i32),
        Value::Str(s) => {
            if s.is_empty() || s.eq_ignore_ascii_case("NONE") {
                return Ok(-1);
            }
            let c = if rgb {
                e.hl_groups.rgb_of_name(s)
            } else {
                crate::editor::highlight::Highlights::name_to_ctermcolor(s)
            };
            if c < 0 {
                return Err(format!("Invalid highlight color: '{s}'"));
            }
            Ok(c)
        }
        _ => Err(format!("Invalid '{key}': expected String or Integer")),
    }
}

/// `object_to_hl_id`: the group a `link` names, made when it does not exist.
fn object_to_hl_id(e: &mut Editor, v: &Value, what: &str) -> Result<i32, String> {
    match v {
        Value::Str(s) if s.is_empty() => Ok(0),
        Value::Str(s) => {
            let s = s.to_string();
            e.hl_groups
                .syn_check_group_pub(&s)
                .map(|n| i32::try_from(n).unwrap_or(0))
        }
        Value::Int(n) => {
            let ok = *n >= 1 && *n <= i64::try_from(e.hl_groups.count()).unwrap_or(0);
            Ok(if ok { *n as i32 } else { 0 })
        }
        _ => Err(format!("Invalid 'hl_group': '{what}'")),
    }
}

/// `dict2hlattrs` with `use_rgb`.
fn dict2hlattrs(
    e: &Editor,
    o: &super::autocmdapi::Opts,
    link_id: &mut i32,
    links: (Option<i32>, Option<i32>),
    base: Option<HlAttrs>,
) -> Result<HlAttrs, String> {
    use super::autocmdapi::{get, opts};
    use crate::editor::highlight::{HL_BG_INDEXED, HL_DEFAULT, HL_FG_INDEXED, HL_GLOBAL};
    let b = base.unwrap_or(HlAttrs::INIT);
    let (mut fg, mut bg, mut sp) = (b.rgb_fg, b.rgb_bg, b.rgb_sp);
    let mut ctermfg = if b.cterm_fg == 0 { -1 } else { b.cterm_fg - 1 };
    let mut ctermbg = if b.cterm_bg == 0 { -1 } else { b.cterm_bg - 1 };
    let mut blend = b.blend;
    let mut mask = b.rgb_ae;
    let mut cterm_mask = b.cterm_ae;
    let mut cterm_given = false;
    let flag = |k: &str| get(o, k).map(|v| api_bool(k, v).unwrap_or(false));
    let indexed = [("fg_indexed", HL_FG_INDEXED), ("bg_indexed", HL_BG_INDEXED)];
    let others = [("nocombine", 0x400), ("default", HL_DEFAULT)];
    for (k, f) in HL_FLAGS[..15].iter().chain(&indexed).chain(&others) {
        if let Some(on) = flag(k) {
            let cmask = if f & 0x38 != 0 { 0x38 } else { *f };
            if on {
                mask = (mask & !cmask) | f;
            } else if mask & cmask == *f {
                mask &= !cmask;
            }
        }
    }
    let color = |pair: [&str; 2], rgb: bool, cur: i32| -> Result<i32, String> {
        match pair.iter().find_map(|k| get(o, k).map(|v| (k, v))) {
            Some((k, v)) => object_to_color(e, v, k, rgb),
            None => Ok(cur),
        }
    };
    fg = color(["fg", "foreground"], true, fg)?;
    bg = color(["bg", "background"], true, bg)?;
    sp = color(["sp", "special"], true, sp)?;
    if let Some(Value::Int(n)) = get(o, "blend") {
        if !(0..=100).contains(n) {
            return Err("Invalid 'blend': out of range".into());
        }
        blend = *n as i32;
    }
    if let Some(l) = links.1 {
        *link_id = l;
        mask |= HL_GLOBAL;
    } else if let Some(l) = links.0 {
        *link_id = l;
    }
    if let Some(v) = get(o, "cterm") {
        let c = if matches!(v, Value::List(_)) {
            Vec::new()
        } else {
            let keys: Vec<(&str, &str)> = HL_FLAGS.iter().map(|f| (f.0, "Boolean")).collect();
            opts(v, &keys, "nvim_set_hl", 3, "highlight_cterm")?
        };
        cterm_given = true;
        cterm_mask = 0;
        for (k, f) in HL_FLAGS {
            if get(&c, k).is_some_and(|v| api_bool(k, v).unwrap_or(false)) {
                if f & 0x38 != 0 {
                    cterm_mask &= !0x38;
                }
                cterm_mask |= f;
            }
        }
    }
    if let Some(v) = get(o, "ctermfg") {
        ctermfg = object_to_color(e, v, "ctermfg", false)?;
    }
    if let Some(v) = get(o, "ctermbg") {
        ctermbg = object_to_color(e, v, "ctermbg", false)?;
    }
    if !cterm_given {
        cterm_mask = mask;
    }
    let plus_one = |c: i32| {
        if c == -1 {
            0
        } else {
            i32::from((c + 1) as i16)
        }
    };
    Ok(HlAttrs {
        rgb_ae: mask,
        cterm_ae: cterm_mask,
        rgb_fg: fg,
        rgb_bg: bg,
        rgb_sp: sp,
        cterm_fg: plus_one(ctermfg),
        cterm_bg: plus_one(ctermbg),
        blend,
    })
}

/// `nvim_set_hl({ns_id}, {name}, {val})`.
// shortcut: `font` is taken and dropped (rim draws no fonts), when a UI with fonts exists
pub(in crate::editor) fn f_nvim_set_hl(e: &mut Editor, a: &[Value]) -> Value {
    use super::autocmdapi::{get, opts};
    let Value::Int(ns) = a[0] else {
        return api_err(e, wrong(1, "nvim_set_hl", "Integer"));
    };
    let Value::Str(name) = &a[1] else {
        return api_err(e, wrong(2, "nvim_set_hl", "String"));
    };
    let name = name.to_string();
    let o = match opts(&a[2], &HIGHLIGHT_KEYS[..36], "nvim_set_hl", 3, "highlight") {
        Ok(o) => o,
        Err(m) => return api_err(e, m),
    };
    if let Some(v) = get(&o, "cterm")
        && !matches!(v, Value::Dict(_))
        && !matches!(v, Value::List(l) if l.borrow().is_empty())
    {
        let m = format!(
            "Invalid 'cterm': expected Dict, got {}",
            super::usercmd::api_type(v)
        );
        return api_err(e, m);
    }
    // The handler makes the groups of the links while it converts the Dict, before the call.
    let mut links = (None, None);
    for (k, v) in &o {
        let slot = match k.as_str() {
            "link" => &mut links.0,
            "link_global" => &mut links.1,
            _ => continue,
        };
        if matches!(v, Value::None) {
            *slot = Some(0);
            continue;
        }
        match object_to_hl_id(e, v, k) {
            Ok(id) => *slot = Some(id),
            Err(m) => return api_err(e, m),
        }
    }
    // `syn_check_group` under `TRY_WRAP`: the error is the API's, `msg_source` comes before it all the same.
    let hl_id = if name.is_empty() {
        0
    } else {
        match e.hl_groups.syn_check_group_pub(&name) {
            Ok(n) => n,
            Err(m) => {
                if m.starts_with("E5248") {
                    e.msg_source();
                }
                return api_err(e, format!("Vim:{m}"));
            }
        }
    };
    if hl_id == 0 {
        return Value::None;
    }
    if get(&o, "url").is_some() {
        return api_err(e, "Invalid key: 'url'");
    }
    let flag = |k: &str| get(&o, k).is_some_and(|v| api_bool(k, v).unwrap_or(false));
    let update = flag("update");
    let base = if update {
        e.hl_groups.ns_get_attrs(ns, hl_id)
    } else {
        None
    };
    let mut link_id = -1;
    let attrs = match dict2hlattrs(e, &o, &mut link_id, links, base) {
        Ok(a) => a,
        Err(m) => return api_err(e, m),
    };
    let names = [
        ["fg", "foreground"],
        ["bg", "background"],
        ["sp", "special"],
    ]
    .map(|p| {
        p.iter().find_map(|k| get(&o, k)).map(|v| match v {
            Value::Str(s) => s.to_string(),
            _ => String::new(),
        })
    });
    let sctx = e.current_sctx();
    let force = flag("force");
    e.hl_groups.ns_hl_def(
        ns,
        hl_id,
        attrs,
        link_id,
        force,
        update,
        [0, 1, 2].map(|j| names[j].as_deref()),
        sctx,
    );
    Value::None
}

/// `option_info_dict`. `flags` is `OPT_GLOBAL` (1), `OPT_LOCAL` (2) or 0 (the local value, else the global one).
// shortcut: where an option was last set is kept per editor, not per buffer and window, when `:verbose set` needs it
fn option_info_dict(e: &Editor, o: &crate::editor::options::OptInfo, flags: u8) -> Value {
    use crate::editor::options::OptDef;
    let mut d = DictMap::new();
    let s = |v: &str| Value::Str(v.into());
    d.insert("name".into(), s(o.name));
    d.insert("shortname".into(), s(o.short));
    d.insert("scope".into(), s(o.scope));
    d.insert("global_local".into(), Value::Bool(o.global_local));
    d.insert("commalist".into(), Value::Bool(o.commalist));
    d.insert("flaglist".into(), Value::Bool(o.flaglist));
    let int = |n: usize| i64::try_from(n).unwrap_or(0);
    // `SID_LUA` (-8): what `_defaults.lua` set at startup.
    let lua =
        matches!(o.name, "grepprg" | "grepformat") && crate::editor::options::grep_set_by_lua();
    let last = |local: bool| {
        let c = e.opt_last_set.get(&(o.name.to_string(), local));
        // A script id is signed: `SID_LUA` is -8.
        c.map(|&(s, l)| (s as i64, int(l)))
            .or_else(|| lua.then_some((-8, 0)))
    };
    let (global, local) = (last(false), last(true));
    d.insert(
        "was_set".into(),
        Value::Bool(global.is_some() || local.is_some()),
    );
    let mut ctx = (0, 0);
    if flags == 1 {
        ctx = global.unwrap_or_default();
    } else {
        if o.scope == "buf" || o.scope == "win" {
            ctx = local.unwrap_or_default();
        }
        if flags != 2 && ctx.0 == 0 {
            ctx = global.unwrap_or_default();
        }
    }
    d.insert("last_set_sid".into(), Value::Int(ctx.0));
    d.insert("last_set_linenr".into(), Value::Int(ctx.1));
    d.insert("last_set_chan".into(), Value::Int(0));
    d.insert("type".into(), s(o.ty));
    let def = match o.default {
        OptDef::Bool(b) => Value::Bool(b),
        OptDef::Num(n) => Value::Int(n),
        OptDef::Str(v) => s(v),
        // shortcut: the environment's defaults rim has no option for are empty, when rim has those options
        OptDef::Dyn => match crate::editor::options::Options::default().lookup(o.name) {
            Some(Value::Int(n)) if o.ty == "string" => Value::Str(n.to_string().into()),
            Some(v) => v,
            None => s(""),
        },
    };
    d.insert("default".into(), def);
    d.insert("allows_duplicates".into(), Value::Bool(o.allows_duplicates));
    Value::dict(d)
}

/// `nvim_get_all_options_info()`.
pub(in crate::editor) fn f_nvim_get_all_options_info(e: &mut Editor, _: &[Value]) -> Value {
    let mut d = DictMap::new();
    for o in crate::editor::optinfo::OPTINFO {
        d.insert(o.name.into(), option_info_dict(e, o, 1));
    }
    Value::dict(d)
}

/// `nvim_get_option_info({name})` (deprecated): `get_option_info` with `OPT_GLOBAL`.
pub(in crate::editor) fn f_nvim_get_option_info(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Str(name) = &a[0] else {
        return api_err(e, wrong(1, "nvim_get_option_info", "String"));
    };
    match crate::editor::options::find_info(name) {
        Some(o) => option_info_dict(e, o, 1),
        None => api_err(e, format!("Invalid option (not found): '{name}'")),
    }
}

/// `nvim_get_option_info2({name}, {opts})`: `validate_option_value_args` without `tab`, then `get_option_info`.
pub(in crate::editor) fn f_nvim_get_option_info2(e: &mut Editor, a: &[Value]) -> Value {
    use super::autocmdapi::{get, opts};
    let Value::Str(name) = &a[0] else {
        return api_err(e, wrong(1, "nvim_get_option_info2", "String"));
    };
    let o = match opts(
        &a[1],
        &[
            ("scope", "String"),
            ("win", "Window"),
            ("buf", "Buffer"),
            ("tab", "Tabpage"),
            ("filetype", "String"),
            ("operation", "String"),
            ("dry_run", "Boolean"),
        ],
        "nvim_get_option_info2",
        2,
        "option",
    ) {
        Ok(o) => o,
        Err(m) => return api_err(e, m),
    };
    let has = |k: &str| get(&o, k).is_some();
    let con = |a: &str, b: &str| {
        let b = if b.contains(' ') {
            b.to_string()
        } else {
            format!("'{b}'")
        };
        format!("Conflict: '{a}' not allowed with {b}")
    };
    if has("filetype") && (has("scope") || has("buf") || has("win") || has("tab")) {
        return api_err(e, con("filetype", "'scope', 'buf', 'win' or 'tab'"));
    }
    if has("tab") {
        return api_err(e, con("tab", "this function"));
    }
    if has("win") && has("buf") {
        return api_err(e, con("buf", "win"));
    }
    let mut flags = 0u8;
    if let Some(Value::Str(sc)) = get(&o, "scope") {
        match sc.as_ref() {
            "local" => flags = 2,
            "global" => flags = 1,
            _ => return api_err(e, "Invalid 'scope': expected 'local' or 'global'"),
        }
    }
    let mut scope = "global";
    if let Some(Value::Int(w)) = get(&o, "win") {
        scope = "win";
        if let Err(m) = e.find_window_by_handle(*w) {
            return api_err(e, m);
        }
    }
    if let Some(Value::Int(b)) = get(&o, "buf") {
        if has("scope") && flags == 1 {
            return api_err(e, con("buf", "global scope"));
        }
        flags = 2;
        scope = "buf";
        if let Err(m) = find_buffer(e, *b) {
            return api_err(e, m);
        }
    }
    let Some(info) = crate::editor::options::find_info(name) else {
        return api_err(e, format!("Unknown option '{name}'"));
    };
    if scope != "global" && info.scope != scope {
        let global = if info.scope == "global" || info.global_local {
            "global "
        } else {
            ""
        };
        let req = match info.scope {
            "buf" => "buffer-local ",
            "win" => "window-local ",
            _ => "",
        };
        return api_err(
            e,
            format!("'{scope}' cannot be passed for {global}{req}option '{name}'"),
        );
    }
    option_info_dict(e, info, flags)
}
