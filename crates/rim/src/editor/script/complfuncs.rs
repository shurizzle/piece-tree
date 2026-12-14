//! `complete()`, `complete_add()`, `complete_check()`, `complete_info()`, `pumvisible()` and `pum_getpos()` (`insexpand.c`,
//! `popupmenu.c`): what a script asks of Insert mode completion and of its pop-up menu.

use super::{
    Value,
    funcs::int,
    value::DictMap,
};
use crate::editor::Editor;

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
