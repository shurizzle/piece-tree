//! `menu_get()` and `menu_info()`: ports of `menu_get_recursive`, `menu_get`, `menuitem_getinfo` and `f_menu_info` (`menu.c`).

use super::{Value, funcs::int, value::DictMap};
use crate::editor::{
    Editor,
    mapping::Remap,
    menu::{self, MODE_CHARS, Menu},
};

fn string(s: impl AsRef<str>) -> Value {
    Value::Str(s.as_ref().into())
}

/// `str2special_save` of what an item does.
fn rhs(keys: &[crate::editor::mapping::MKey]) -> String {
    keys.iter().map(|k| k.display(false, false)).collect()
}

/// The character of a mnemonic (a byte, as Neovim keeps it).
fn mnemonic(m: u32) -> String {
    char::from_u32(m)
        .filter(|_| m != 0)
        .map(String::from)
        .unwrap_or_default()
}

/// `menu_get_recursive`: the item as a Dictionary, none when it is not there in the modes.
fn get_recursive(m: &Menu, modes: u32) -> Option<Value> {
    if m.modes & modes == 0 {
        return None;
    }
    let mut d = DictMap::new();
    d.insert("name".into(), string(&m.dname));
    d.insert("priority".into(), int(m.priority));
    d.insert("hidden".into(), int(i64::from(menu::is_hidden(&m.dname))));
    if m.mnemonic != 0 {
        d.insert("shortcut".into(), string(mnemonic(m.mnemonic)));
    }
    if let Some(a) = &m.actext {
        d.insert("actext".into(), string(a));
    }
    if m.modes & menu::TIP != 0
        && let Some(tip) = &m.strings[7]
    {
        d.insert(
            "tooltip".into(),
            string(
                tip.iter()
                    .map(|k| k.display(false, false))
                    .collect::<String>(),
            ),
        );
    }
    if m.children.is_empty() {
        let mut commands = DictMap::new();
        for bit in 0..8 {
            if m.modes & modes & (1 << bit) == 0 {
                continue;
            }
            let mut i = DictMap::new();
            i.insert(
                "rhs".into(),
                string(m.strings[bit].as_deref().map(rhs).unwrap_or_default()),
            );
            i.insert("silent".into(), int(i64::from(m.silent[bit])));
            i.insert(
                "enabled".into(),
                int(i64::from(m.enabled & (1 << bit) != 0)),
            );
            i.insert(
                "noremap".into(),
                int(i64::from(m.noremap[bit] == Remap::None)),
            );
            i.insert(
                "sid".into(),
                int(i64::from(m.noremap[bit] == Remap::Script)),
            );
            // `tv_dict_add_dict(commands, menu_mode_chars[bit], strlen(..), ...)`: the whole name (0.13), `tl` for the terminal, `t` for the tips.
            commands
                .entry(MODE_CHARS[bit].into())
                .or_insert_with(|| Value::dict(i));
        }
        d.insert("mappings".into(), Value::dict(commands));
    } else {
        let children: Vec<Value> = m
            .children
            .iter()
            .filter_map(|c| get_recursive(c, modes))
            .collect();
        d.insert("submenus".into(), Value::list(children));
    }
    Some(Value::dict(d))
}

/// `menu_get({path} [, {modes}])`.
pub(super) fn f_menu_get(e: &mut Editor, a: &[Value]) -> Value {
    let modes = match a.get(1) {
        Some(Value::Str(s)) => menu::cmd_modes(s, false).0,
        _ => menu::ALL_MODES,
    };
    let Some(path) = e.str_chk(&a[0]) else {
        return Value::list(Vec::new());
    };
    let mut list = Vec::new();
    if path.is_empty() {
        list.extend(e.menus.root.iter().filter_map(|m| get_recursive(m, modes)));
    } else {
        match e.menus.find_for_get(&path, modes) {
            Ok(m) => list.extend(get_recursive(m, modes)),
            Err(msg) => e.error(msg),
        }
    }
    Value::list(list)
}

/// `menuitem_getinfo`.
fn getinfo(name: &str, m: &Menu, modes: u32, roots: &[Menu]) -> DictMap {
    let mut d = DictMap::new();
    if name.is_empty() {
        let names = roots
            .iter()
            .filter(|t| !menu::is_hidden(&t.dname))
            .map(|t| string(&t.dname))
            .collect();
        d.insert("submenus".into(), Value::list(names));
        return d;
    }
    d.insert("name".into(), string(&m.name));
    d.insert("display".into(), string(&m.dname));
    if let Some(a) = &m.actext {
        d.insert("accel".into(), string(a));
    }
    d.insert("priority".into(), int(m.priority));
    d.insert("modes".into(), string(menu::mode_str(m.modes)));
    d.insert("shortcut".into(), string(mnemonic(m.mnemonic)));
    if m.children.is_empty() {
        if let Some(bit) = (0..8).find(|b| (1 << b) & modes != 0) {
            if let Some(keys) = &m.strings[bit] {
                d.insert(
                    "rhs".into(),
                    string(if keys.is_empty() {
                        "<Nop>".to_string()
                    } else {
                        rhs(keys)
                    }),
                );
            }
            d.insert(
                "noremenu".into(),
                Value::Bool(m.noremap[bit] == Remap::None),
            );
            d.insert(
                "script".into(),
                Value::Bool(m.noremap[bit] == Remap::Script),
            );
            d.insert("silent".into(), Value::Bool(m.silent[bit]));
            d.insert("enabled".into(), Value::Bool(m.enabled & (1 << bit) != 0));
        }
    } else {
        d.insert(
            "submenus".into(),
            Value::list(m.children.iter().map(|c| string(&c.dname)).collect()),
        );
    }
    d
}

/// `menu_info({name} [, {mode}])`.
pub(super) fn f_menu_info(e: &mut Editor, a: &[Value]) -> Value {
    let empty = || Value::dict(DictMap::new());
    let Some(name) = e.str_chk(&a[0]) else {
        return empty();
    };
    let which = match a.get(1) {
        Some(v) => match e.str_chk(v) {
            Some(s) => s,
            None => return empty(),
        },
        None => String::new(),
    };
    let modes = menu::cmd_modes(&which, which.starts_with('!')).0;
    let Some(m) = e.menus.find_for_info(&name) else {
        return empty();
    };
    if m.modes & modes == 0 {
        return empty();
    }
    Value::dict(getinfo(&name, m, modes, &e.menus.root))
}
