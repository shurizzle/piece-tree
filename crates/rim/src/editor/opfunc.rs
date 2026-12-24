//! `g@` and 'operatorfunc' (`op_function` of ops.c, `set_op_var` of normal.c).

use std::mem;

use super::{Editor, Pos, parse, script::value::Value};

/// `get_op_char` and `get_extra_op_char` of an operator: what `v:operator` holds.
pub(super) fn op_chars(op: char) -> Option<&'static str> {
    Some(match op {
        'd' => "d",
        'c' => "c",
        'y' => "y",
        '<' => "<",
        '>' => ">",
        '!' => "!",
        '=' => "=",
        parse::OP_LOWER => "gu",
        parse::OP_UPPER => "gU",
        parse::OP_TOGGLE => "g~",
        parse::OP_ROT13 => "g?",
        parse::OP_FORMAT => "gq",
        parse::OP_FORMAT2 => "gw",
        parse::OP_FUNCTION => "g@",
        parse::OP_FOLD => "zf",
        _ => return None,
    })
}

impl Editor {
    /// `set_op_var`: `v:operator` is the operator just typed (`nv_operator`).
    pub(super) fn set_op_var(&mut self, op: char) {
        if let Some(s) = op_chars(op) {
            self.set_vv("operator", s);
        }
    }

    /// `op_function`: `g@` sets `'[` and `']` to the area (an exclusive charwise end one char back, `decl`) and calls 'operatorfunc'
    /// with "char", "line" or "block". `a` and `b` carry their `coladd`.
    pub(super) fn op_function(
        &mut self,
        a: (Pos, usize),
        b: (Pos, usize),
        kind: &str,
        inclusive: bool,
    ) {
        let Some(cb) = self.opfunc_cb.clone() else {
            return self.error("E774: 'operatorfunc' is empty".to_string());
        };
        let ((l, c), _) = b;
        // `dec`: the column goes one char back, from column 0 to the end of the line before; `coladd` is dropped.
        let end = if kind == "char" && !inclusive {
            if c > 0 {
                ((l, c - 1), 0)
            } else if l > 0 {
                // `decl`: past the line break to the last char of the line before.
                ((l - 1, self.line_chars(l - 1).saturating_sub(1)), 0)
            } else {
                ((l, c), 0)
            }
        } else {
            b
        };
        // `op_function` sets the marks under `:lockmarks` too, and puts the old ones back after the call.
        let lock = mem::take(&mut self.scripts.cmod_lockmarks);
        let orig = (
            self.buf.marks.get(&'[').copied(),
            self.buf.marks.get(&']').copied(),
        );
        for (m, ((l, c), add)) in [('[', a), (']', end)] {
            self.put_mark(m, l, c);
            // `do_pending_operator`: an inclusive end takes the trailing bytes of its char (`end.col += utfc_ptr2len - 1`).
            let extra = if m == ']' && inclusive && l < self.line_count() && c < self.line_chars(l)
            {
                self.offset_of((l, c + 1)) - self.offset_of((l, c)) - 1
            } else {
                0
            };
            if let Some(mk) = self.buf.marks.get_mut(&m) {
                mk.coladd = add;
                mk.col += extra;
            }
        }
        // `do_pending_operator`: the cursor is at the start of the area.
        (self.win.line, self.win.col, self.win.coladd) = (a.0.0, a.0.1, a.1);
        self.win.want_set = true;
        // `virtual_op = kNone` so that the function can change 'virtualedit'; `finish_op = false` for `mode()`.
        let save_virtual = self.op_virtual.take();
        let save_finish = mem::replace(&mut self.finish_op, false);
        // `save_redobuff`: the commands of the function do not become what `.` repeats.
        let save_redo = (
            self.last_change.clone(),
            self.rec.clone(),
            self.rec_cmd.clone(),
        );
        self.scripts.cmod_lockmarks = lock;
        let r = self.call_value(&cb, vec![Value::Str(kind.into())], None);
        (self.last_change, self.rec, self.rec_cmd) = save_redo;
        if lock {
            for (m, mk) in [('[', orig.0), (']', orig.1)] {
                match mk {
                    Some(mk) => self.buf.marks.insert(m, mk),
                    None => self.buf.marks.remove(&m),
                };
            }
        }
        self.redo_force = true;
        self.op_virtual = save_virtual;
        self.finish_op = save_finish;
        if let Err(m) = r {
            self.error(m);
        }
    }
}
