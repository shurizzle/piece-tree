//! Builtins about the state of the editor: ports of `eventhandler()`, `expandcmd()`, `getreginfo()`, `reg_executing()`,
//! `state()`, `submatch()` (`eval/funcs.c`), `getscriptinfo()` and `getstacktrace()` (`runtime.c`).

use super::{
    Value,
    docmd::FrameKind,
    funcs::{f_deepcopy, f_getreg, f_getregtype, int},
    value::DictMap,
};
use crate::editor::Editor;

fn string(s: impl AsRef<str>) -> Value {
    Value::Str(s.as_ref().into())
}

/// `eventhandler()`: whether a callback runs while a key is being got (`vgetc_busy`). rim runs none there, and the expression of
/// an `<expr>` mapping runs with `vgetc_busy` 0.
pub(super) fn f_eventhandler(_: &mut Editor, _: &[Value]) -> Value {
    int(0)
}

/// `reg_executing()`: the register a macro is run from, empty when none is.
pub(super) fn f_reg_executing(e: &mut Editor, _: &[Value]) -> Value {
    string(e.reg_executing.map(String::from).unwrap_or_default())
}

/// `state([what])`: the chars of what is busy, those of `what` only when given.
// shortcut: no 'c' (callbacks of timers and jobs): rim has none, upgrade when it has
pub(super) fn f_state(e: &mut Editor, a: &[Value]) -> Value {
    // `tv_get_string`: after a type error the include is empty.
    let include = a.first().map(|v| e.str_chk(v).unwrap_or_default());
    let mut out = String::new();
    let mut add = |c: char, on: bool| {
        if on && include.as_ref().is_none_or(|i| i.contains(c)) {
            out.push(c);
        }
    };
    // `stuff_empty() && typebuf.tb_len == 0`: the keys of a macro, of `:normal` or of a mapping wait.
    add('m', !e.tb.is_empty() || !e.rest.is_empty());
    // `op_pending()`: before the main loop there is no `current_oap`.
    add('o', !e.scripts.started || !e.pending.is_empty());
    add('x', e.au.busy);
    add('a', e.ins_compl_active());
    add('S', !e.was_safe);
    add('s', e.msgs.scrolled);
    string(out)
}

/// `getreginfo([regname])`: the text (`regcontents`), the type (`regtype`) and whether the unnamed register is this one
/// (`isunnamed`) or which one it is (`points_to`); an empty Dictionary for a register that holds nothing.
pub(super) fn f_getreginfo(e: &mut Editor, a: &[Value]) -> Value {
    let name = match a.first() {
        Some(v) => match e.str_chk(v) {
            Some(s) => s,
            None => return int(0),
        },
        // `v:register`.
        None => e.vim_vars.borrow().get("register").map(|v| v.echo()).unwrap_or_default(),
    };
    let regname = match name.chars().next() {
        None | Some('@') => '"',
        Some(c) => c,
    };
    let mut d = DictMap::new();
    // `get_reg_contents(regname, kGRegExprSrc | kGRegList)`: the expression register gives its expression, the black hole an
    // empty line, a register that is not one or holds nothing no List.
    let contents = match regname {
        '=' => Some(Value::list(vec![string(e.regs.expr_line.clone().unwrap_or_default())])),
        '_' => Some(Value::list(vec![string("")])),
        c if !(c.is_ascii_alphanumeric() || "\"-.:%#/*+".contains(c)) => None,
        c => e.reg(c).map(|_| f_getreg(e, &[string(c.to_string()), int(1), int(1)])),
    };
    let Some(contents) = contents else { return Value::dict(d) };
    d.insert("regcontents".into(), contents);
    d.insert("regtype".into(), f_getregtype(e, &[string(regname.to_string())]));
    // `get_register_name(get_unname_register())`: `"` when nothing was written yet.
    let unnamed = e.regs.previous().unwrap_or('"');
    if regname == '"' {
        d.insert("points_to".into(), string(unnamed.to_string()));
    } else {
        d.insert("isunnamed".into(), Value::Bool(regname == unnamed));
    }
    Value::dict(d)
}

/// `expandcmd({string} [, {options}])`: the special strings of a command line expanded as `expand_filename` does for a file
/// name, the errors given only with `errmsg`.
pub(super) fn f_expandcmd(e: &mut Editor, a: &[Value]) -> Value {
    let errmsg = match a.get(1) {
        Some(Value::Dict(d)) => {
            let v = d.borrow().get("errmsg").cloned();
            v.is_some_and(|v| e.tv_bool(&v))
        }
        _ => false,
    };
    let cmd = e.str_chk(&a[0]).unwrap_or_default();
    if !errmsg {
        e.scripts.emsg_skip += 1;
    }
    let r = e.expand_filename(&cmd, true, false);
    if !errmsg {
        e.scripts.emsg_skip -= 1;
    }
    match r {
        Ok(s) => string(s),
        Err(m) => {
            if errmsg && !m.is_empty() {
                e.error(m);
            }
            string(cmd)
        }
    }
}

/// `submatch({nr} [, {list}])`: a match of the `\=` of a substitution; rim has no `\=`, so this is what Neovim gives outside
/// one, after the checks of the arguments.
// shortcut: `:s` and `substitute()` have no `\=`, upgrade together with it
pub(super) fn f_submatch(e: &mut Editor, a: &[Value]) -> Value {
    let Some(no) = e.nr_chk(&a[0]) else { return int(0) };
    let no = no as i32;
    if !(0..10).contains(&no) {
        e.error(format!("E935: Invalid submatch number: {no}"));
        return int(0);
    }
    if let Some(v) = a.get(1) {
        let Some(list) = e.nr_chk(v) else { return int(0) };
        if list != 0 {
            return Value::list(Vec::new());
        }
    }
    string("")
}

impl Editor {
    /// `get_scriptname` without the home directory made `~`: the file of script `sid`.
    fn script_path(&self, sid: usize) -> Option<String> {
        self.scripts.ids.iter().find(|(_, id)| **id == sid).map(|(p, _)| p.display().to_string())
    }
}

/// `getstacktrace()`: a Dictionary for each script, function and autocommand being run, the outermost first.
pub(super) fn f_getstacktrace(e: &mut Editor, _: &[Value]) -> Value {
    let mut items = Vec::new();
    for (i, f) in e.scripts.stack.iter().enumerate() {
        let mut d = DictMap::new();
        let (lnum, filepath) = match f.kind {
            FrameKind::Script => (f.lnum, f.name.to_string()),
            FrameKind::Func => {
                let fp = e.find_func(&f.name);
                let (sid, sc_lnum) = fp.as_ref().map_or((0, 0), |fp| (fp.sid, fp.sc_lnum));
                d.insert("funcref".into(), Value::Func(f.name.clone()));
                (f.lnum + sc_lnum, if sid > 0 { e.script_path(sid).unwrap_or_default() } else { String::new() })
            }
            FrameKind::Aucmd => {
                let (sid, sc_lnum) = e.aucmd_sctx(i).unwrap_or((0, 0));
                if !f.name.is_empty() {
                    d.insert("event".into(), Value::Str(f.name.clone()));
                }
                (f.lnum + sc_lnum, if sid > 0 { e.script_path(sid).unwrap_or_default() } else { String::new() })
            }
            FrameKind::Except | FrameKind::Modeline => continue,
        };
        d.insert("lnum".into(), int(lnum as i64));
        d.insert("filepath".into(), string(filepath));
        items.push(Value::dict(d));
    }
    Value::list(items)
}

/// `getscriptinfo([{opts}])`: the scripts that were sourced, those whose name matches `name`, or the one of `sid` with its
/// variables and functions.
pub(super) fn f_getscriptinfo(e: &mut Editor, a: &[Value]) -> Value {
    let mut sid = -1;
    let mut pat = None;
    match a.first() {
        None => {}
        Some(Value::Dict(d)) => {
            let (sid_v, name_v) = {
                let d = d.borrow();
                (d.get("sid").cloned(), d.get("name").cloned())
            };
            if let Some(v) = sid_v {
                let Some(n) = e.nr_chk(&v) else { return Value::list(Vec::new()) };
                if n <= 0 {
                    let s = e.tv_str(&v);
                    e.error(format!("E475: Invalid value for argument sid: {s}"));
                    return Value::list(Vec::new());
                }
                sid = n;
            } else if let Some(v) = name_v {
                pat = Some(e.tv_str(&v));
            }
        }
        Some(_) => {
            e.check_arg(false, "E1206: Dictionary", 0);
            return Value::list(Vec::new());
        }
    }
    let mut scripts: Vec<(usize, String)> = e.scripts.ids.iter().map(|(p, &id)| (id, p.display().to_string())).collect();
    scripts.sort();
    let ic = e.buf.opts.ignorecase;
    let mut out = Vec::new();
    for (id, name) in scripts {
        if sid > 0 && id as i64 != sid {
            continue;
        }
        // `vim_regcomp` of a bad pattern gives its error and no filter.
        if let Some(p) = &pat
            && let Ok(false) = e.regex_find(&name, p, ic).map(|m| m.is_some())
        {
            continue;
        }
        let mut d = DictMap::new();
        d.insert("name".into(), string(&name));
        d.insert("sid".into(), int(id as i64));
        d.insert("version".into(), int(1));
        d.insert("autoload".into(), Value::Bool(false));
        if sid > 0 {
            let vars = e.scripts.vars.get(id).cloned().unwrap_or_default();
            d.insert("variables".into(), f_deepcopy(e, &[Value::Dict(vars)]));
            let funcs = e.scripts.funcs.values().filter(|f| f.sid == id).map(|f| Value::Str(f.name.clone())).collect();
            d.insert("functions".into(), Value::list(funcs));
        }
        out.push(Value::dict(d));
    }
    Value::list(out)
}
