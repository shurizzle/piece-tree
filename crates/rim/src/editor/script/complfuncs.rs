//! `complete()`, `complete_add()`, `complete_check()`, `complete_info()`, `pumvisible()`, `pum_getpos()` and `nvim__complete_set()`
//! (`insexpand.c`, `popupmenu.c`, `api/vim.c`): what a script asks of Insert mode completion and of its pop-up menu.

use super::{Value, funcs::int, value::DictMap};
use crate::editor::Editor;

/// `nvim__complete_set({index}, {opts})`: the `info` of the item at `index` in the float of `popup`; the float and its buffer when it
/// was shown.
pub(super) fn f_nvim_complete_set(e: &mut Editor, a: &[Value]) -> Value {
    use super::usercmd::{api_err, api_type, keydict};
    let Value::Int(index) = a[0] else {
        return api_err(
            e,
            "Wrong type for argument 1 when calling nvim__complete_set, expecting Integer",
        );
    };
    let opts = match keydict(&a[1], &["info"]) {
        Ok(o) => o,
        Err(m) if m.is_empty() => {
            return api_err(
                e,
                "Wrong type for argument 2 when calling nvim__complete_set, expecting Dict(complete_set) *",
            );
        }
        Err(m) => return api_err(e, m),
    };
    let mut info = None;
    for (_, v) in &opts {
        match v {
            Value::Str(s) => info = Some(s.to_string()),
            _ => {
                return api_err(
                    e,
                    format!("Invalid 'info': expected String, got {}", api_type(v)),
                );
            }
        }
    }
    let mut d = DictMap::new();
    if e.cot() & crate::editor::insexpand::COT_POPUP == 0 {
        api_err(e, "completeopt option does not include popup");
        return Value::dict(d);
    }
    if let Some(info) = info
        && let Some(wp) = e.pum_set_info(index, &info)
    {
        d.insert("winid".into(), int(wp as i64));
        d.insert(
            "bufnr".into(),
            int(e.window_by_id(wp).map_or(0, |w| w.buf) as i64),
        );
    }
    Value::dict(d)
}

/// `pumvisible()`: 1 while the pop-up menu is displayed.
pub(super) fn f_pumvisible(e: &mut Editor, _: &[Value]) -> Value {
    int(i64::from(e.pum_visible()))
}

/// `pum_getpos()`: the size and the place of the pop-up menu (`pum_set_event_info`), an empty Dictionary when it is not displayed.
pub(super) fn f_pum_getpos(e: &mut Editor, _: &[Value]) -> Value {
    let mut d = DictMap::new();
    for (k, v) in e.pum_event_info() {
        d.insert(k.into(), v);
    }
    Value::dict(d)
}

/// `complete(startcol, matches)`: the matches for the text from `startcol` to the cursor (Insert mode only).
pub(super) fn f_complete(e: &mut Editor, a: &[Value]) -> Value {
    if !e.in_insert_state() {
        e.error("E785: complete() can only be used in Insert mode");
        return int(0);
    }
    let Value::List(l) = &a[1] else {
        e.error("E474: Invalid argument");
        return int(0);
    };
    let items: Vec<Value> = l.borrow().items.iter().map(|i| i.tv.clone()).collect();
    if let Some(startcol) = e.nr_chk(&a[0]).filter(|&n| n > 0) {
        e.set_completion(usize::try_from(startcol - 1).unwrap_or(0), &items);
    }
    int(0)
}

/// `complete_add(expr)`: one more match; 1 added, 2 it is there already, 0 it is no match.
pub(super) fn f_complete_add(e: &mut Editor, a: &[Value]) -> Value {
    int(e.ins_compl_add_tv(&a[0], None) as i64)
}

/// `complete_check()`: 1 when the completion was interrupted by a typed key.
pub(super) fn f_complete_check(e: &mut Editor, _: &[Value]) -> Value {
    int(i64::from(e.ins_compl_check_keys_func()))
}

/// `complete_info([what])`: the state of the completion as a Dictionary.
pub(super) fn f_complete_info(e: &mut Editor, a: &[Value]) -> Value {
    let what = match a.first() {
        None => None,
        Some(Value::List(l)) => {
            let items: Vec<Value> = l.borrow().items.iter().map(|i| i.tv.clone()).collect();
            Some(items.iter().map(|v| e.tv_str(v)).collect())
        }
        Some(_) => {
            e.error("E714: List required");
            return Value::dict(DictMap::new());
        }
    };
    e.get_complete_info(what)
}

/// `preinserted()`: 1 when text of 'completeopt' `preinsert` is after the cursor.
pub(super) fn f_preinserted(e: &mut Editor, _: &[Value]) -> Value {
    int(i64::from(e.ins_compl_preinsert_effect()))
}
