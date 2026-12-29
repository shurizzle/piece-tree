//! Builtins about windows and tab pages: ports of `getwinvar()`, `setwinvar()`, `gettabvar()`, `settabvar()`, `gettabwinvar()`,
//! `settabwinvar()` (`eval/vars.c`), `gettabinfo()`, `tabpagenr()`, `tabpagewinnr()`, `win_execute()`, `win_findbuf()`,
//! `win_id2win()`, `win_id2tabwin()`, `win_screenpos()`, `winrestcmd()` (`eval/window.c`) and `tabpagebuflist()` (`eval/funcs.c`).

use super::{
    Value,
    funcs::{f_execute, f_winnr, find_win_by_nr_or_id, find_win_by_nr_tp, int, win_id},
    value::DictMap,
};
use crate::editor::Editor;

/// The window-local options of Neovim and the value a new window has (`tools/probe_winopts.vim`).
static WINOPTS: std::sync::LazyLock<Vec<(&'static str, Result<i64, String>)>> =
    std::sync::LazyLock::new(|| {
        include_str!("winopts.table")
            .lines()
            .filter(|l| !l.starts_with('"'))
            .filter_map(|l| {
                let (k, v) = l.split_once('=')?;
                let v = match v.strip_prefix('\'') {
                    Some(s) => Err(s.strip_suffix('\'')?.replace("''", "'")),
                    None => Ok(v.parse().ok()?),
                };
                Some((k, v))
            })
            .collect()
    });

impl Editor {
    /// `get_winbuf_options(false)`: a Dictionary of every window-local option of the current window. rim has a part of them: those
    /// it has give their value, the others the one a new window has in Neovim.
    fn window_options_dict(&mut self) -> Value {
        self.opts_in();
        let mut m = DictMap::new();
        for (k, v) in WINOPTS.iter() {
            let v = self.buf.opts.lookup(k).unwrap_or_else(|| match v {
                Ok(n) => int(*n),
                Err(s) => Value::Str(s.as_str().into()),
            });
            m.insert((*k).into(), v);
        }
        Value::dict(m)
    }

    /// `get_var_from` for `w:` and `t:`: window `win` of tab page `tp` (none when not found) made current while the variable or
    /// option is read; the default (or an empty String) when there is none.
    fn get_var_from(
        &mut self,
        varname: Option<String>,
        def: Option<&Value>,
        tab: bool,
        tp: Option<usize>,
        win: Option<usize>,
    ) -> Value {
        let found = match (varname, tp, win) {
            (Some(name), Some(tp), Some(id)) => self.with_tab_window(tp, id, |e| {
                if !tab && let Some(opt) = name.strip_prefix('&') {
                    if opt.is_empty() {
                        return Some(e.window_options_dict());
                    }
                    e.opts_in();
                    return e.buf.opts.lookup(opt);
                }
                let vars = if tab {
                    e.tab_vars.clone()
                } else {
                    e.win.vars.clone()
                };
                if name.is_empty() {
                    return Some(Value::Dict(vars));
                }
                vars.borrow().get(name.as_str()).cloned()
            }),
            _ => None,
        };
        found.unwrap_or_else(|| def.cloned().unwrap_or_else(|| Value::Str("".into())))
    }

    /// `getwinvar()` and `gettabwinvar()` (`off` 1).
    fn getwinvar(&mut self, a: &[Value], off: usize) -> Value {
        let tp = if off == 1 {
            let n = self.nr_chk(&a[0]).map_or(-1, |n| i64::from(n as i32));
            self.find_tabpage(n)
        } else {
            Some(self.cur_tab)
        };
        // `find_win_by_nr(vp, NULL)` looks in the current tab page.
        let win = find_win_by_nr_tp(self, &a[off], tp.unwrap_or(self.cur_tab));
        let varname = self.str_chk(&a[off + 1]);
        self.get_var_from(varname, a.get(off + 2), false, tp, win)
    }

    /// `setwinvar()` and `settabwinvar()` (`off` 1): an option (`&name`) or a `w:` variable of the window.
    fn setwinvar(&mut self, a: &[Value], off: usize) {
        if self.check_secure() {
            return;
        }
        let tp = if off == 1 {
            let n = self.nr_chk(&a[0]).map_or(-1, |n| i64::from(n as i32));
            self.find_tabpage(n)
        } else {
            Some(self.cur_tab)
        };
        // `find_win_by_nr` of a tab page that is not there looks in the current one, and `switch_win` without a tab page makes the
        // window current all the same.
        let tp = tp.unwrap_or(self.cur_tab);
        let win = find_win_by_nr_tp(self, &a[off], tp);
        let varname = self.str_chk(&a[off + 1]);
        let value = a[off + 2].clone();
        let (Some(id), Some(name)) = (win, varname) else {
            return;
        };
        let tp = self.tab_of_win(id).unwrap_or(tp);
        self.with_tab_window(tp, id, |e| {
            if let Some(opt) = name.strip_prefix('&') {
                // `set_option_from_tv`: the local value (`OPT_LOCAL`), the errors given as `:let &opt =` gives them.
                match e.with_local_scope(|e| e.let_option(opt, '=', &value)) {
                    Ok(Some(m)) if !m.is_empty() => e.error(m),
                    Err(m) if !m.is_empty() => e.error(m),
                    _ => {}
                }
            } else if let Err(m) = e.set_var(&format!("w:{name}"), value) {
                e.error(m);
            }
        });
    }
}

pub(super) fn f_getwinvar(e: &mut Editor, a: &[Value]) -> Value {
    e.getwinvar(a, 0)
}

pub(super) fn f_gettabwinvar(e: &mut Editor, a: &[Value]) -> Value {
    e.getwinvar(a, 1)
}

pub(super) fn f_setwinvar(e: &mut Editor, a: &[Value]) -> Value {
    e.setwinvar(a, 0);
    int(0)
}

pub(super) fn f_settabwinvar(e: &mut Editor, a: &[Value]) -> Value {
    e.setwinvar(a, 1);
    int(0)
}

/// `gettabvar({tabnr}, {varname} [, {def}])`: read with the first window of the tab page current.
pub(super) fn f_gettabvar(e: &mut Editor, a: &[Value]) -> Value {
    let varname = e.str_chk(&a[1]);
    let n = e.nr_chk(&a[0]).map_or(-1, |n| i64::from(n as i32));
    let tp = e.find_tabpage(n);
    let win = tp.and_then(|i| e.tab_win_list(i).first().copied());
    e.get_var_from(varname, a.get(2), true, tp, win)
}

/// `settabvar({tabnr}, {varname}, {val})`: set with the tab page current (`goto_tabpage_tp` without autocommands); the tab page used
/// before stays.
pub(super) fn f_settabvar(e: &mut Editor, a: &[Value]) -> Value {
    if e.check_secure() {
        return int(0);
    }
    let n = e.nr_chk(&a[0]).map_or(-1, |n| i64::from(n as i32));
    let tp = e.find_tabpage(n);
    let varname = e.str_chk(&a[1]);
    let (Some(name), Some(tp)) = (varname, tp) else {
        return int(0);
    };
    let (save, save_lu) = (e.tabs[e.cur_tab].handle, e.lastused_tab);
    e.goto_tabpage_tp(tp, false, false);
    if let Err(m) = e.set_var(&format!("t:{name}"), a[2].clone()) {
        e.error(m);
    }
    // Restore current tabpage and last accessed tabpage.
    if let Some(i) = e.tab_by_handle(save) {
        e.goto_tabpage_tp(i, false, false);
        if save_lu.is_some_and(|h| e.tab_by_handle(h).is_some()) {
            e.lastused_tab = save_lu;
        }
    }
    int(0)
}

/// `tabpagenr([{arg}])`: `$` is the last tab page, `#` the one used before (0 for none).
pub(super) fn f_tabpagenr(e: &mut Editor, a: &[Value]) -> Value {
    let Some(v) = a.first() else {
        return int(e.cur_tabnr() as i64);
    };
    let Some(arg) = e.str_chk(v) else {
        return int(0);
    };
    match arg.as_str() {
        "$" => int(e.tab_count() as i64),
        "#" => int(e
            .lastused_tab
            .and_then(|h| e.tab_by_handle(h))
            .map_or(0, |i| i as i64 + 1)),
        _ => {
            e.error(format!("E15: Invalid expression: \"{arg}\""));
            int(0)
        }
    }
}

/// `tabpagewinnr({tabnr} [, {arg}])`: `winnr()` in the tab page (`get_winnr(tp, arg)`).
pub(super) fn f_tabpagewinnr(e: &mut Editor, a: &[Value]) -> Value {
    let n = i64::from(e.nr(&a[0]) as i32);
    let Some(tp) = e.find_tabpage(n) else {
        return int(0);
    };
    let cur = e.tab_curwin(tp);
    e.with_tab_window(tp, cur, |e| f_winnr(e, &a[1..]))
}

/// `tabpagebuflist([{arg}])`: the buffer of each window of the tab page; 0 for no such tab page.
pub(super) fn f_tabpagebuflist(e: &mut Editor, a: &[Value]) -> Value {
    let tp = match a.first() {
        Some(v) => {
            let n = i64::from(e.nr(v) as i32);
            match e.find_tabpage(n) {
                Some(i) => i,
                None => return int(0),
            }
        }
        None => e.cur_tab,
    };
    Value::list(
        e.tab_win_list(tp)
            .into_iter()
            .map(|w| int(e.win_buf(w) as i64))
            .collect(),
    )
}

/// `gettabinfo([{tabnr}])`.
pub(super) fn f_gettabinfo(e: &mut Editor, a: &[Value]) -> Value {
    let tparg = match a.first() {
        Some(v) => {
            let n = e.nr_chk(v).map_or(-1, |n| i64::from(n as i32));
            match e.find_tabpage(n) {
                Some(i) => Some(i),
                None => return Value::list(Vec::new()),
            }
        }
        None => None,
    };
    let mut out = Vec::new();
    for i in 0..e.tab_count() {
        if tparg.is_some_and(|t| t != i) {
            continue;
        }
        let mut d = DictMap::new();
        d.insert("tabnr".into(), int(i as i64 + 1));
        d.insert(
            "windows".into(),
            Value::list(
                e.tab_win_list(i)
                    .into_iter()
                    .map(|w| int(w as i64))
                    .collect(),
            ),
        );
        d.insert("variables".into(), Value::Dict(e.tab_vars_of(i)));
        out.push(Value::dict(d));
    }
    Value::list(out)
}

/// `win_id2win({winid})`: its number in the current tab page, 0 for none.
pub(super) fn f_win_id2win(e: &mut Editor, a: &[Value]) -> Value {
    let id = i64::from(e.nr(&a[0]) as i32);
    int(e
        .winnr_list()
        .iter()
        .position(|&w| w as i64 == id)
        .map_or(0, |i| i as i64 + 1))
}

/// `win_id2tabwin({winid})`: `[tabnr, winnr]`, `[0, 0]` for none.
pub(super) fn f_win_id2tabwin(e: &mut Editor, a: &[Value]) -> Value {
    let id = i64::from(e.nr(&a[0]) as i32);
    // `win_get_tabwin`: a window without a number is not found.
    for i in 0..e.tab_count() {
        let mut nr = 0;
        for w in e.tab_win_list(i) {
            let has = e.win_has_winnr_tp(w, i);
            nr += i64::from(has);
            if w as i64 == id {
                return Value::list(if has {
                    vec![int(i as i64 + 1), int(nr)]
                } else {
                    vec![int(0), int(0)]
                });
            }
        }
    }
    Value::list(vec![int(0), int(0)])
}

/// `win_findbuf({bufnr})`: the ids of the windows of every tab page that show the buffer.
pub(super) fn f_win_findbuf(e: &mut Editor, a: &[Value]) -> Value {
    let nr = i64::from(e.nr(&a[0]) as i32);
    let ids: Vec<usize> = (0..e.tab_count()).flat_map(|i| e.tab_win_list(i)).collect();
    Value::list(
        ids.into_iter()
            .filter(|&w| e.win_buf(w) as i64 == nr)
            .map(|w| int(w as i64))
            .collect(),
    )
}

/// `win_execute({id}, {command} [, {silent}])`: `execute()` with the window current; an empty String for no such window.
pub(super) fn f_win_execute(e: &mut Editor, a: &[Value]) -> Value {
    let id = i64::from(e.nr(&a[0]) as i32);
    let Some(id) = win_id(e, id) else {
        return Value::Str("".into());
    };
    // `win_execute_before`: the directory is saved when a local one is involved (the command may `:lcd`), and put back after.
    let local = |e: &Editor, w: usize| {
        if w == e.win.id {
            e.win.localdir.is_some()
        } else {
            e.windows.iter().any(|x| x.id == w && x.localdir.is_some())
        }
    };
    let cwd = (id != e.win.id && (local(e, e.win.id) || local(e, id)))
        .then(crate::editor::buffers::cwd)
        .flatten();
    // `kCtxKeepCwd`: a `:lcd` of the command is undone for the current window (`ctx_localdirs_restore`).
    let entry_cwd = (id != e.win.id).then(crate::editor::buffers::cwd).flatten();
    // `ctx_dirs_save`: with 'autochdir' the directory of the current buffer is the one to come back to (`cs_apply_acd`).
    let acd = entry_cwd.is_some() && e.buf.opts.autochdir && {
        e.do_autochdir();
        crate::editor::buffers::cwd() == entry_cwd
    };
    let tp = e.tab_of_win(id).unwrap_or(e.cur_tab);
    let r = e.with_tab_window(tp, id, |e| {
        // `win_execute_before`: `check_cursor(curwin)` (a 'cursorbind' window may have its cursor past the end of the line).
        e.win.line = e.win.line.min(e.line_count() - 1);
        if !matches!(e.mode, crate::editor::Mode::Insert) {
            e.clamp_normal();
        }
        f_execute(e, &a[1..])
    });
    // `win_execute_after`: "In case the command moved the cursor or changed the Visual area, check it is valid."
    e.win.line = e.win.line.min(e.line_count() - 1);
    if !matches!(e.mode, crate::editor::Mode::Insert) {
        e.clamp_normal();
    }
    // `ctx_dirs_restore`: 'autochdir' applies again, else the directory is put back.
    if !(acd && e.do_autochdir())
        && let Some(cwd) = cwd.or_else(|| entry_cwd.filter(|_| local(e, id)))
    {
        let _ = std::env::set_current_dir(&cwd);
        crate::editor::buffers::forget_cwd();
    }
    r
}

/// `win_screenpos({nr})`: the screen row and column of the window, `[0, 0]` for none.
pub(super) fn f_win_screenpos(e: &mut Editor, a: &[Value]) -> Value {
    let pos = find_win_by_nr_or_id(e, &a[0])
        .and_then(|id| e.win_box(id))
        .map_or((0, 0), |r| (r.0 + 1, r.1 + 1));
    Value::list(vec![int(pos.0), int(pos.1)])
}

/// `win_move_separator({nr}, {offset})` (`vsep`) and `win_move_statusline({nr}, {offset})`: the separator or the status row of the
/// window moves as a drag of the mouse moves it; 0 for no window.
fn win_move(e: &mut Editor, a: &[Value], vsep: bool) -> Value {
    let Some(id) = find_win_by_nr_or_id(e, &a[0]).filter(|&id| e.aucmd_win != Some(id)) else {
        return int(0);
    };
    let offset = e.nr_chk(&a[1]).unwrap_or(0) as i32;
    e.win_drag(id, vsep, offset as isize);
    int(1)
}

pub(super) fn f_win_move_separator(e: &mut Editor, a: &[Value]) -> Value {
    win_move(e, a, true)
}

pub(super) fn f_win_move_statusline(e: &mut Editor, a: &[Value]) -> Value {
    win_move(e, a, false)
}

/// `win_splitmove({nr}, {target} [, {options}])`: the window moves beside `target`, as a split of it would put a new window
/// (`vertical`, `rightbelow`, `size`); 0 when it did, -1 when it did not.
pub(super) fn f_win_splitmove(e: &mut Editor, a: &[Value]) -> Value {
    use crate::editor::script::cmdline::{WSP_ABOVE, WSP_BELOW};
    let wp = find_win_by_nr_or_id(e, &a[0]);
    let target = find_win_by_nr_or_id(e, &a[1]);
    let old = e.win.id;
    // The autocommand window is floating in Neovim: it cannot be a target.
    let (Some(wp), Some(target)) = (wp, target.filter(|&t| e.aucmd_win != Some(t))) else {
        e.error("E957: Invalid window number");
        return int(-1);
    };
    if wp == target {
        e.error("E957: Invalid window number");
        return int(-1);
    }
    let (mut vertical, mut flags, mut size) = (false, 0, 0);
    if let Some(d) = a.get(2) {
        let Value::Dict(d) = d else {
            e.check_arg(false, "E1206: Dictionary", 2);
            return int(-1);
        };
        let (v, rb, sz) = {
            let d = d.borrow();
            (
                d.get("vertical").cloned(),
                d.get("rightbelow").cloned(),
                d.get("size").cloned(),
            )
        };
        vertical = v.is_some_and(|v| e.nr_chk(&v).unwrap_or(0) != 0);
        if let Some(rb) = rb {
            flags = if e.nr_chk(&rb).unwrap_or(0) != 0 {
                WSP_BELOW
            } else {
                WSP_ABOVE
            };
        }
        size = sz.map_or(0, |v| e.nr_chk(&v).unwrap_or(0) as i32).max(0) as usize;
    }
    // `is_aucmd_win(wp) || text_or_buf_locked() || check_split_disallowed(wp)`, before the windows are switched.
    if e.aucmd_win == Some(wp) {
        return int(-1);
    }
    if e.text_or_curbuf_locked() || e.check_split_disallowed() {
        return int(-1);
    }
    if e.win.id != target {
        e.win_enter(target);
    }
    // Autocommands may have gone elsewhere or closed the window.
    let r = if e.win.id == target && e.win_list().contains(&wp) {
        if e.win_splitmove(wp, size, flags, vertical) {
            0
        } else {
            -1
        }
    } else {
        e.error("E855: Autocommands caused command to abort");
        -1
    };
    if old != e.win.id && e.win_list().contains(&old) {
        e.win_enter(old);
    }
    int(r)
}

/// `winrestcmd()`: `Nresize H|vert Nresize W|` for each window, twice.
pub(super) fn f_winrestcmd(e: &mut Editor, _: &[Value]) -> Value {
    let rects = e.win_rects();
    let mut out = String::new();
    for _ in 0..2 {
        for (i, id) in e.winnr_list().into_iter().enumerate() {
            // `w_height` (the window bar is in it, the status row is not) and `w_width`.
            let (h, w) = match e.window_by_id(id).and_then(|x| x.float) {
                Some(g) => (g.height, g.width),
                None => rects
                    .iter()
                    .find(|(w, _)| *w == id)
                    .map_or((0, 0), |(_, r)| (r.h.saturating_sub(1), r.w)),
            };
            out.push_str(&format!(":{}resize {h}|vert :{}resize {w}|", i + 1, i + 1));
        }
    }
    Value::Str(out.as_str().into())
}

/// `getmousepos()`.
pub(super) fn f_getmousepos(e: &mut Editor, _: &[Value]) -> Value {
    Value::dict(
        e.getmousepos()
            .into_iter()
            .map(|(k, v)| (k.into(), int(v)))
            .collect(),
    )
}

/// `screenrow()` and `screencol()`: `ui_current_row()`/`ui_current_col()` of the cursor's grid, from 1: for a float the
/// cell in its own grid (`grid_adjust`: the border and the window bar are added, the row and column of the float are not).
pub(super) fn f_screenrow(e: &mut Editor, _: &[Value]) -> Value {
    let top = e
        .window_by_id(e.win.id)
        .and_then(|w| w.float)
        .map_or(0, |g| g.row.max(0) as usize);
    int(e.cursor_cell.1.saturating_sub(top) as i64 + 1)
}

pub(super) fn f_screencol(e: &mut Editor, _: &[Value]) -> Value {
    let left = e
        .window_by_id(e.win.id)
        .and_then(|w| w.float)
        .map_or(0, |g| g.col.max(0) as usize);
    int(e.cursor_cell.0.saturating_sub(left) as i64 + 1)
}

/// `screenpos({winid}, {lnum}, {col})`: where the char is on the screen (`textpos2screenpos`); `E966` past the last line.
pub(super) fn f_screenpos(e: &mut Editor, a: &[Value]) -> Value {
    let mut d = DictMap::new();
    let Some(id) = find_win_by_nr_or_id(e, &a[0]) else {
        return Value::dict(d);
    };
    let lnum = i64::from(e.nr(&a[1]) as i32);
    let col = (i64::from(e.nr(&a[2]) as i32) - 1).max(0) as usize;
    let count = e.with_window(id, |e| e.line_count()) as i64;
    if lnum > count {
        e.error(format!("E966: Invalid line number: {lnum}"));
        return Value::dict(d);
    }
    let (row, scol, ccol, ecol) = e.textpos2screenpos(id, lnum, col);
    for (k, v) in [
        ("row", row),
        ("col", scol),
        ("curscol", ccol),
        ("endcol", ecol),
    ] {
        d.insert(k.into(), int(v));
    }
    Value::dict(d)
}
