//! `maparg()`, `mapcheck()`, `hasmapto()`, `maplist()` and `mapset()`: ports of `get_maparg`, `f_hasmapto`, `f_maplist`,
//! `f_mapset` and `mapblock_fill_dict` (`mapping.c`), over the tables of `mapping.rs`.

use super::{Value, funcs::int, value::DictMap};
use crate::editor::Editor;
use crate::editor::mapping::{MKey, MapBlock, Remap, Repl, display_keys, mode_chars, mode_of_char};

fn string(s: impl AsRef<str>) -> Value {
    Value::Str(s.as_ref().into())
}

/// The text of keys as `maparg()` gives it: the special keys by name, a `<` as it is.
fn rhs_text(keys: &[MKey]) -> String {
    keys.iter().map(|k| k.display(false, false)).collect()
}

/// The left side as the string a mapping is made from: a char for each key, the private use char of `getchar.rs` for a key that is no char
/// (it prints as `<80>kB`, as Neovim's `K_SPECIAL` bytes do).
pub(in crate::editor) fn raw_text(keys: &[MKey]) -> String {
    keys.iter()
        .filter_map(|&k| {
            if k.code >= 0 && k.mods == 0 {
                char::from_u32(k.code as u32)
            } else {
                crate::editor::getchar::mkey_char(k)
            }
        })
        .collect()
}

/// `mapblock_fill_dict`: `buffer` is the value of "buffer"; not `compatible` (the API) writes the sides by
/// `str2special(.., false, kNone)`, `<script>` as noremap 2 and adds "buf".
pub(in crate::editor) fn fill_dict(mp: &MapBlock, buffer: i64, compatible: bool) -> Value {
    let special =
        |keys: &[MKey]| -> String { keys.iter().map(|k| k.display(false, true)).collect() };
    let lhs = if compatible {
        display_keys(&mp.lhs, true)
    } else {
        special(&mp.lhs)
    };
    let mut d = DictMap::new();
    let mut put = |k: &str, v: Value| {
        d.insert(k.into(), v);
    };
    // The order of `mapblock_fill_dict`: its API Dict becomes the typval in this order.
    // A mapping made by Lua has a "callback" instead of "rhs".
    // shortcut: rim's Lua callbacks are native, no Funcref stands for them: "callback" is missing, when a script needs to call it
    if !matches!(mp.rhs[..], [k] if k.code == crate::editor::mapping::K_LUA) {
        put(
            "rhs",
            if compatible {
                string(&mp.orig_rhs)
            } else {
                string(special(&mp.rhs))
            },
        );
    }
    if let Some(d) = &mp.desc {
        put("desc", string(d));
    }
    put("lhs", string(&lhs));
    put("lhsraw", string(raw_text(&mp.lhs)));
    if let Some(alt) = &mp.alt {
        put("lhsrawalt", string(raw_text(alt)));
    }
    put(
        "noremap",
        int(if !compatible && mp.noremap == Remap::Script {
            2
        } else {
            i64::from(mp.noremap != Remap::Yes)
        }),
    );
    put("script", int(i64::from(mp.noremap == Remap::Script)));
    put("expr", int(i64::from(mp.expr)));
    put("silent", int(i64::from(mp.silent)));
    let lua = mp.sid == crate::editor::mapping::SID_LUA;
    put(
        "sid",
        int(if lua {
            -8
        } else {
            i64::try_from(mp.sid).unwrap_or(0)
        }),
    );
    put("scriptversion", int(1));
    put("lnum", int(i64::try_from(mp.lnum).unwrap_or(0)));
    put("buffer", int(buffer));
    if !compatible {
        put("buf", int(buffer));
    }
    put("nowait", int(i64::from(mp.nowait)));
    // `vim.keymap.set` makes an `<expr>` mapping with `replace_keycodes`; Vimscript's `:map` never does.
    put("replace_keycodes", int(i64::from(lua && mp.expr)));
    put("mode", string(mode_chars(mp.mode)));
    put("abbr", int(i64::from(mp.abbr)));
    put("mode_bits", int(i64::from(mp.mode)));
    Value::dict(d)
}

/// `get_maparg`: the right side of the mapping `keys` is, as text or as a Dictionary.
fn get_maparg(e: &mut Editor, a: &[Value], exact: bool) -> Value {
    let Some(keys) = e.str_chk(&a[0]) else {
        return string("");
    };
    let which = match a.get(1) {
        Some(v) => match e.str_chk(v) {
            Some(s) => s,
            None => return string(""),
        },
        None => String::new(),
    };
    let mut abbr = false;
    let mut dict = false;
    if let Some(v) = a.get(2) {
        let Some(n) = e.nr_chk(v) else {
            return string("");
        };
        abbr = n != 0;
        if let Some(d) = a.get(3) {
            let Some(n) = e.nr_chk(d) else {
                return string("");
            };
            dict = n != 0;
        }
    }
    let mode = mode_of_char(&which);
    let found = e.find_map(mode, &keys, exact, abbr);
    match found {
        Ok(Some((mp, local))) => {
            if dict {
                fill_dict(&mp, i64::from(local), true)
            } else if let [k] = mp.rhs[..]
                && k.code == crate::editor::mapping::K_LUA
            {
                // `rhs_lua`: `nlua_funcref_str`.
                string(Editor::lua_ref_name(k.mods))
            } else if mp.rhs.is_empty() {
                string("<Nop>")
            } else {
                string(rhs_text(&mp.rhs))
            }
        }
        Ok(None) if dict => Value::dict(DictMap::new()),
        Ok(None) => string(""),
        Err(m) => {
            e.error(m);
            string("")
        }
    }
}

pub(super) fn f_maparg(e: &mut Editor, a: &[Value]) -> Value {
    get_maparg(e, a, true)
}

pub(super) fn f_mapcheck(e: &mut Editor, a: &[Value]) -> Value {
    get_maparg(e, a, false)
}

/// `f_hasmapto`: whether a mapping of the modes (`nvo` when none are given) has `what` in its right side.
pub(super) fn f_hasmapto(e: &mut Editor, a: &[Value]) -> Value {
    let Some(what) = e.str_chk(&a[0]) else {
        return int(0);
    };
    let mut modes = String::from("nvo");
    if let Some(v) = a.get(1) {
        match e.str_chk(v) {
            Some(m) => modes = m,
            None => return int(0),
        }
    }
    let mut abbr = false;
    if let Some(v) = a.get(2) {
        let Some(n) = e.nr_chk(v) else { return int(0) };
        abbr = n != 0;
    }
    let mut mode = 0;
    for (c, bits) in [
        ('n', 1),
        ('v', 2 | 0x40),
        ('x', 2),
        ('s', 0x40),
        ('o', 4),
        ('i', 0x10),
        ('l', 0x20),
        ('c', 8),
    ] {
        if modes.contains(c) {
            mode |= bits;
        }
    }
    let Ok((rhs, _)) = e.replace_termcodes(
        &what,
        Repl {
            do_lt: true,
            from_part: false,
            special: false,
            no_simplify: false,
        },
    ) else {
        return int(0);
    };
    let has = |t: &crate::editor::mapping::MapTable| {
        t.iter_all().any(|mp| {
            mp.mode & mode != 0
                && mp
                    .rhs
                    .windows(rhs.len().max(1))
                    .any(|w| w == rhs.as_slice())
                || (rhs.is_empty() && mp.mode & mode != 0)
        })
    };
    let (local, global) = if abbr {
        (&e.buf.abbrs, &e.abbrs)
    } else {
        (&e.buf.maps, &e.maps)
    };
    int(i64::from(has(local) || has(global)))
}

/// `f_maplist`: every mapping as a Dictionary, the global ones first.
pub(super) fn f_maplist(e: &mut Editor, a: &[Value]) -> Value {
    let mut abbr = false;
    if let Some(v) = a.first() {
        let Some(n) = e.nr_chk(v) else {
            return Value::list(Vec::new());
        };
        abbr = n != 0;
    }
    let (global, local) = if abbr {
        (&e.abbrs, &e.buf.abbrs)
    } else {
        (&e.maps, &e.buf.maps)
    };
    let mut out: Vec<Value> = global.visible().map(|mp| fill_dict(mp, 0, true)).collect();
    out.extend(local.visible().map(|mp| fill_dict(mp, 1, true)));
    Value::list(out)
}

/// `f_mapset`: puts back a mapping `maparg()` gave, in place of the one with the same left side.
pub(super) fn f_mapset(e: &mut Editor, a: &[Value]) -> Value {
    let (abbr, which, d) = match (&a[0], a.get(1), a.get(2)) {
        (Value::Dict(d), _, _) => {
            let abbr = d
                .borrow()
                .get("abbr")
                .is_some_and(|v| v.text().parse::<i64>().unwrap_or(0) != 0);
            // The Dictionary alone has to say the mode too.
            let Some(w) = d.borrow().get("mode").map(Value::text) else {
                e.error("E460: Entries missing in mapset() dict argument");
                return int(0);
            };
            (abbr, w, d.clone())
        }
        (m, Some(f), Some(Value::Dict(d))) => {
            let Some(w) = e.str_chk(m) else { return int(0) };
            (e.nr_chk(f).is_some_and(|n| n != 0), w, d.clone())
        }
        (m, Some(_), _) => {
            let _ = e.str_chk(m);
            e.error("E1206: Dictionary required for argument 3");
            return int(0);
        }
        _ => {
            // The old form takes the abbreviation flag next, which there is none of.
            e.error("E685: Internal error: tv_get_number(UNKNOWN)");
            return int(0);
        }
    };
    let get = |k: &str| d.borrow().get(k).cloned();
    let text = |k: &str| get(k).map(|v| v.text());
    let num = |k: &str| get(k).map_or(0, |v| v.text().parse::<i64>().unwrap_or(0));
    let (Some(lhs), Some(_), Some(rhs)) = (text("lhs"), text("lhsraw"), text("rhs")) else {
        e.error("E460: Entries missing in mapset() dict argument");
        return int(0);
    };
    let raw = text("lhsraw").unwrap_or(lhs);
    // Without a script or a line of its own the mapping is the one of the line that sets it.
    let (cur_sid, cur_lnum) = e.current_sctx();
    let sid = if get("sid").is_some() {
        match num("sid") {
            -8 => crate::editor::mapping::SID_LUA,
            n => usize::try_from(n).unwrap_or(0),
        }
    } else {
        cur_sid
    };
    let lnum = if get("lnum").is_some() {
        usize::try_from(num("lnum")).unwrap_or(0)
    } else {
        cur_lnum
    };
    let mode = mode_of_char(&which);
    let local = num("buffer") != 0;
    if let Err(m) = e.mapset(
        abbr,
        mode,
        &raw,
        text("lhsrawalt").as_deref(),
        &rhs,
        local,
        num("noremap") != 0,
        num("script") != 0,
        num("expr") != 0,
        num("silent") != 0,
        num("nowait") != 0,
        sid,
        lnum,
    ) {
        e.error(m);
    }
    int(0)
}
