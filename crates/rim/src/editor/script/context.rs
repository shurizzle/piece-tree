//! The context stack: ports of `context.c` and of `ctxget()`, `ctxpop()`, `ctxpush()`, `ctxset()` and `ctxsize()` (`eval/funcs.c`).
//! A context keeps the registers, the jump list, the buffer list and the global variables as ShaDa (`shada.rs`), and the
//! functions as the commands that define them.

use super::{
    Value,
    funcs::{f_execute, int},
    mpjson::{lines_of, list_to_buf},
    value::DictMap,
};
use crate::editor::Editor;

// `ContextTypeFlags`.
const REGS: u32 = 1;
const JUMPS: u32 = 2;
const BUFS: u32 = 4;
const GVARS: u32 = 8;
const SFUNCS: u32 = 16;
const FUNCS: u32 = 32;
/// `kCtxAll`.
const ALL: u32 = REGS | JUMPS | BUFS | GVARS | SFUNCS | FUNCS;

/// `Context`: the ShaDa of each kind (empty when it was not saved) and the definitions of the functions.
#[derive(Default)]
pub(in crate::editor) struct Context {
    regs: Vec<u8>,
    jumps: Vec<u8>,
    bufs: Vec<u8>,
    gvars: Vec<u8>,
    funcs: Vec<Value>,
}

fn string(s: impl AsRef<str>) -> Value {
    Value::Str(s.as_ref().into())
}

impl Editor {
    /// `ctx_save` of a new context pushed on the stack.
    fn ctx_save(&mut self, flags: u32) {
        let mut ctx = Context::default();
        if flags & REGS != 0 {
            ctx.regs = self.shada_encode_regs();
        }
        if flags & JUMPS != 0 {
            ctx.jumps = self.shada_encode_jumps();
        }
        if flags & BUFS != 0 {
            ctx.bufs = self.shada_encode_buflist();
        }
        if flags & GVARS != 0 {
            ctx.gvars = self.shada_encode_gvars();
        }
        if flags & FUNCS != 0 {
            ctx.funcs = self.ctx_save_funcs(false);
        } else if flags & SFUNCS != 0 {
            ctx.funcs = self.ctx_save_funcs(true);
        }
        self.scripts.ctx_stack.push(ctx);
    }

    /// `ctx_save_funcs`: what `:function! {name}` lists of each function but the lambdas (of the script-local ones only with
    /// `scriptonly`).
    // shortcut: the functions are in the order of their names, not in the order of Neovim's hash table, upgrade with that table
    fn ctx_save_funcs(&mut self, scriptonly: bool) -> Vec<Value> {
        let mut names: Vec<String> = self.scripts.funcs.keys().map(ToString::to_string).collect();
        names.sort();
        let mut out = Vec::new();
        for name in names {
            // A numbered function (of a Dictionary) cannot be named on a command line: `E129`, and `exec_impl` leaves it out.
            if name.starts_with("<lambda>") || (scriptonly && !name.starts_with("<SNR>")) || name.bytes().all(|b| b.is_ascii_digit()) {
                continue;
            }
            let Value::Str(body) = f_execute(self, &[string(format!("func! {name}"))]) else { continue };
            // `exec_impl` takes away the leading line break of the output.
            out.push(string(body.strip_prefix('\n').unwrap_or(&body)));
        }
        out
    }

    /// `ctx_restore` of the context on top of the stack, which goes; false when there is none.
    fn ctx_restore(&mut self) -> bool {
        let Some(ctx) = self.scripts.ctx_stack.pop() else { return false };
        // 'shada' is `!,'100,%` while it is read: variables and the buffer list are read.
        for data in [&ctx.regs, &ctx.jumps, &ctx.bufs, &ctx.gvars] {
            self.shada_read_string(data);
        }
        for f in &ctx.funcs {
            // shortcut: an item that is no String is left out where Neovim reads it as one, upgrade never
            if let Value::Str(s) = f {
                self.do_cmdline(Some(s.to_string()), false, false, false);
            }
        }
        true
    }
}

/// `ctx_get`: the context `index` places from the top of the stack.
fn ctx_index(e: &Editor, index: i64) -> Option<usize> {
    let len = e.scripts.ctx_stack.len();
    (index as u64 as usize).lt(&len).then(|| len - 1 - index as u64 as usize)
}

/// `ctxget([{index}])`: a context as a Dictionary, ShaDa as the lines of `readfile()`.
pub(super) fn f_ctxget(e: &mut Editor, a: &[Value]) -> Value {
    let index = match a.first() {
        None => 0,
        Some(Value::Int(n)) => *n,
        Some(_) => {
            e.error("E475: Invalid argument: expected nothing or a Number as an argument");
            return int(0);
        }
    };
    let Some(i) = ctx_index(e, index) else {
        e.error("E475: Invalid value for argument index: out of bounds");
        return int(0);
    };
    let ctx = &e.scripts.ctx_stack[i];
    let mut d = DictMap::new();
    for (k, data) in [("regs", &ctx.regs), ("jumps", &ctx.jumps), ("bufs", &ctx.bufs), ("gvars", &ctx.gvars)] {
        d.insert(k.into(), lines_of(data));
    }
    d.insert("funcs".into(), Value::list(ctx.funcs.clone()));
    Value::dict(d)
}

/// `ctxpop()`: the context on top of the stack is restored and goes.
pub(super) fn f_ctxpop(e: &mut Editor, _: &[Value]) -> Value {
    if !e.ctx_restore() {
        e.error("Context stack is empty");
    }
    int(0)
}

/// `ctxpush([{types}])`: a context of the kinds named (all of them by default) goes on top of the stack.
pub(super) fn f_ctxpush(e: &mut Editor, a: &[Value]) -> Value {
    let flags = match a.first() {
        None => ALL,
        Some(Value::List(l)) => {
            let mut flags = 0;
            for v in l.borrow().iter() {
                if let Value::Str(s) = v {
                    flags |= match &**s {
                        "regs" => REGS,
                        "jumps" => JUMPS,
                        "bufs" => BUFS,
                        "gvars" => GVARS,
                        "sfuncs" => SFUNCS,
                        "funcs" => FUNCS,
                        _ => 0,
                    };
                }
            }
            flags
        }
        Some(_) => {
            e.error("E475: Invalid argument: expected nothing or a List as an argument");
            return int(0);
        }
    };
    e.ctx_save(flags);
    int(0)
}

/// `ctxset({context} [, {index}])`: the context `index` places from the top becomes the one of the Dictionary (`ctx_from_dict`);
/// unchanged after an error.
pub(super) fn f_ctxset(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Dict(dict) = &a[0] else {
        e.error("E475: Invalid argument: expected dictionary as first argument");
        return int(0);
    };
    let index = match a.get(1) {
        None => 0,
        Some(Value::Int(n)) => *n,
        Some(_) => {
            e.error("E475: Invalid argument: expected nothing or a Number as second argument");
            return int(0);
        }
    };
    let Some(i) = ctx_index(e, index) else {
        e.error("E475: Invalid value for argument index: out of bounds");
        return int(0);
    };
    let items: Vec<(String, Value)> = dict.borrow().iter().map(|(k, v)| (k.to_string(), v.clone())).collect();
    let mut tmp = Context::default();
    for (k, v) in items {
        let Value::List(l) = v else { continue };
        let slot = match k.as_str() {
            "regs" => &mut tmp.regs,
            "jumps" => &mut tmp.jumps,
            "bufs" => &mut tmp.bufs,
            "gvars" => &mut tmp.gvars,
            "funcs" => {
                tmp.funcs = l.borrow().iter().cloned().collect();
                continue;
            }
            _ => continue,
        };
        // `array_to_string`: the lines of a List of Strings.
        let Some(buf) = list_to_buf(&l) else {
            e.error("E474: Failed to convert list to msgpack string buffer");
            return int(0);
        };
        *slot = buf;
    }
    e.scripts.ctx_stack[i] = tmp;
    int(0)
}

/// `ctxsize()`: the number of contexts on the stack.
pub(super) fn f_ctxsize(e: &mut Editor, _: &[Value]) -> Value {
    int(e.scripts.ctx_stack.len() as i64)
}
