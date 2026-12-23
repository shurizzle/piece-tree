//! The `assert_*()` builtins: a port of `testing.c`. A failed assert appends to `v:errors` (`assert_error` of `eval/vars.c`).

use super::{
    funcs::int,
    value::{DictMap, Enc, Value},
};
use crate::editor::Editor;

/// `assert_type_T`.
#[derive(Clone, Copy, PartialEq, Eq)]
enum Assert {
    Equal,
    NotEqual,
    Match,
    NotMatch,
    Fails,
    Other,
}

/// `ga_concat_esc`: one char, with the control chars escaped.
fn concat_esc(out: &mut String, c: char) {
    match c {
        '\x08' => out.push_str("\\b"),
        '\x1b' => out.push_str("\\e"),
        '\x0c' => out.push_str("\\f"),
        '\n' => out.push_str("\\n"),
        '\t' => out.push_str("\\t"),
        '\r' => out.push_str("\\r"),
        '\\' => out.push_str("\\\\"),
        c if (c as u32) < 0x20 || c == '\x7f' => out.push_str(&format!("\\x{:02x}", c as u32)),
        c => out.push(c),
    }
}

/// `ga_concat_shorten_esc`: a run of more than 20 of the same char is `\[c occurs N times]`.
fn concat_shorten_esc(out: &mut String, s: &str) {
    let mut chars = s.chars().peekable();
    while let Some(c) = chars.next() {
        let mut same = 1;
        while chars.peek() == Some(&c) {
            chars.next();
            same += 1;
        }
        if same > 20 {
            out.push_str("\\[");
            concat_esc(out, c);
            out.push_str(&format!(" occurs {same} times]"));
        } else {
            for _ in 0..same {
                concat_esc(out, c);
            }
        }
    }
}

/// `encode_tv2echo`: a String as it is, anything else as `:echo` shows it.
fn echo(v: &Value) -> String {
    match v {
        Value::Str(s) => s.to_string(),
        v => v.encode(Enc::Echo).0,
    }
}

fn string(v: &Value) -> String {
    v.encode(Enc::String).0
}

impl Editor {
    /// `prepare_assert_error`: where the assert is, `{stack} line N: `.
    fn prepare_assert_error(&self) -> String {
        let sname = self.estack_sfile();
        let lnum = self.scripts.stack.last().map_or(0, |f| f.lnum);
        let mut out = String::new();
        if let Some(s) = &sname {
            out.push_str(s);
            if lnum > 0 {
                out.push(' ');
            }
        }
        if lnum > 0 {
            out.push_str(&format!("line {lnum}"));
        }
        if sname.is_some() || lnum > 0 {
            out.push_str(": ");
        }
        out
    }

    /// `assert_error`: appends to `v:errors`, which becomes a List again if it is not one.
    fn assert_error(&mut self, msg: String) {
        let mut vars = self.vim_vars.borrow_mut();
        if !matches!(vars.get("errors"), Some(Value::List(_))) {
            vars.insert("errors".into(), Value::list(Vec::new()));
        }
        if let Some(Value::List(l)) = vars.get("errors") {
            l.borrow_mut().push(Value::Str(msg.as_str().into()));
        }
    }

    /// `fill_assert_error`.
    fn fill_assert_error(
        &mut self,
        out: &mut String,
        opt_msg: Option<&Value>,
        exp_str: Option<&str>,
        exp: Option<&Value>,
        got: &Value,
        atype: Assert,
    ) {
        if let Some(m) = opt_msg
            && !matches!(m, Value::Str(s) if s.is_empty())
        {
            out.push_str(&echo(m));
            out.push_str(": ");
        }
        out.push_str(match atype {
            Assert::Match | Assert::NotMatch => "Pattern ",
            Assert::NotEqual => "Expected not equal to ",
            _ => "Expected ",
        });
        let mut omitted = 0;
        let mut got = got.clone();
        match exp_str {
            None => {
                let mut exp = exp.cloned().unwrap_or(Value::None);
                // Two Dictionaries: the items that are equal are dropped, to see what differs.
                if let (true, Value::Dict(ed), Value::Dict(gd)) =
                    (atype != Assert::NotEqual, &exp, &got)
                {
                    let items = |d: &super::value::Dict| {
                        d.borrow()
                            .iter()
                            .map(|(k, v)| (k.clone(), v.clone()))
                            .collect::<Vec<_>>()
                    };
                    let (ed, gd) = (items(ed), items(gd));
                    let (mut new_e, mut new_g) = (DictMap::new(), DictMap::new());
                    for (k, v) in &ed {
                        match gd.iter().find(|(gk, _)| gk == k) {
                            Some((_, gv)) if self.tv_equal(v, gv, false) => omitted += 1,
                            Some((_, gv)) => {
                                new_e.insert(k.clone(), v.clone());
                                new_g.insert(k.clone(), gv.clone());
                            }
                            None => {
                                new_e.insert(k.clone(), v.clone());
                            }
                        }
                    }
                    for (k, v) in &gd {
                        if !ed.iter().any(|(ek, _)| ek == k) {
                            new_g.insert(k.clone(), v.clone());
                        }
                    }
                    (exp, got) = (Value::dict(new_e), Value::dict(new_g));
                }
                concat_shorten_esc(out, &string(&exp));
            }
            Some(s) => {
                if atype == Assert::Fails {
                    out.push('\'');
                }
                concat_shorten_esc(out, s);
                if atype == Assert::Fails {
                    out.push('\'');
                }
            }
        }
        if atype != Assert::NotEqual {
            out.push_str(match atype {
                Assert::Match => " does not match ",
                Assert::NotMatch => " does match ",
                _ => " but got ",
            });
            concat_shorten_esc(out, &string(&got));
            if omitted != 0 {
                out.push_str(&format!(
                    " - {omitted} equal item{} omitted",
                    if omitted == 1 { "" } else { "s" }
                ));
            }
        }
    }

    /// `pattern_match`: `pat` without 'ignorecase'; an invalid one is an error and no match.
    // shortcut: a Rust regex, as for `=~` and `match()`; when rim has Vim's regexp engine, use it here
    fn pattern_match(&mut self, pat: &str, text: &str) -> bool {
        match self.regex_find(text, pat, false) {
            Ok(m) => m.is_some(),
            Err(err) => {
                self.error(err);
                false
            }
        }
    }

    /// `assert_equal_common`.
    fn assert_equal_common(&mut self, a: &[Value], atype: Assert) -> Value {
        if self.tv_equal(&a[0], &a[1], false) != (atype == Assert::Equal) {
            let mut msg = self.prepare_assert_error();
            self.fill_assert_error(&mut msg, a.get(2), None, Some(&a[0]), &a[1], atype);
            self.assert_error(msg);
            return int(1);
        }
        int(0)
    }

    /// `assert_match_common`.
    fn assert_match_common(&mut self, a: &[Value], atype: Assert) -> Value {
        let (Some(pat), Some(text)) = (self.str_chk(&a[0]), self.str_chk(&a[1])) else {
            return int(0);
        };
        if self.pattern_match(&pat, &text) != (atype == Assert::Match) {
            let mut msg = self.prepare_assert_error();
            self.fill_assert_error(&mut msg, a.get(2), None, Some(&a[0]), &a[1], atype);
            self.assert_error(msg);
            return int(1);
        }
        int(0)
    }

    /// `assert_bool`: only the Number or Bool asked for passes.
    fn assert_bool(&mut self, a: &[Value], is_true: bool) -> Value {
        let ok = match &a[0] {
            Value::Int(n) => (*n != 0) == is_true,
            Value::Bool(b) => *b == is_true,
            _ => false,
        };
        if !ok {
            let mut msg = self.prepare_assert_error();
            self.fill_assert_error(
                &mut msg,
                a.get(1),
                Some(if is_true { "True" } else { "False" }),
                None,
                &a[0],
                Assert::Other,
            );
            self.assert_error(msg);
            return int(1);
        }
        int(0)
    }

    /// `assert_append_cmd_or_arg`: the message given (third argument) instead of the command.
    fn assert_append_cmd_or_arg(&self, out: &mut String, a: &[Value], cmd: &str) {
        match a.get(2) {
            Some(m) => out.push_str(&echo(m)),
            None => out.push_str(cmd),
        }
    }

    /// `assert_beeps`.
    fn assert_beeps(&mut self, a: &[Value], no_beep: bool) -> Value {
        let cmd = self.str_chk(&a[0]).unwrap_or_default();
        self.called_vim_beep = false;
        self.scripts.suppress_errthrow = true;
        self.scripts.emsg_silent = 0;
        self.do_cmdline(Some(cmd.clone()), false, false, false);
        let mut ret = 0;
        if self.called_vim_beep == no_beep {
            let mut msg = self.prepare_assert_error();
            msg.push_str(if no_beep {
                "command did beep: "
            } else {
                "command did not beep: "
            });
            msg.push_str(&cmd);
            self.assert_error(msg);
            ret = 1;
        }
        self.scripts.suppress_errthrow = false;
        int(ret)
    }

    /// `assert_equalfile`: the first byte where the files differ, with the line up to it.
    fn assert_equalfile(&mut self, a: &[Value]) -> Value {
        let (Some(f1), Some(f2)) = (self.str_chk(&a[0]), self.str_chk(&a[1])) else {
            return int(0);
        };
        let mut line1: Vec<u8> = Vec::new();
        let mut line2: Vec<u8> = Vec::new();
        let err = match (std::fs::read(&f1), std::fs::read(&f2)) {
            (Err(_), _) => format!("E485: Can't read file {f1}"),
            (_, Err(_)) => format!("E485: Can't read file {f2}"),
            (Ok(b1), Ok(b2)) => {
                let mut err = String::new();
                let mut linecount = 1;
                for count in 0.. {
                    let (c1, c2) = (b1.get(count).copied(), b2.get(count).copied());
                    let (Some(c1), Some(c2)) = (c1, c2) else {
                        if c1.is_none() && c2.is_some() {
                            err = "first file is shorter".into();
                        } else if c1.is_some() {
                            err = "second file is shorter".into();
                        }
                        break;
                    };
                    line1.push(c1);
                    line2.push(c2);
                    if c1 != c2 {
                        err = format!("difference at byte {count}, line {linecount}");
                        break;
                    }
                    if c1 == b'\n' {
                        linecount += 1;
                        line1.clear();
                        line2.clear();
                    } else if line1.len() + 2 == 200 {
                        // Only the last 100 bytes before the difference are kept.
                        line1.drain(..100);
                        line2.drain(..100);
                    }
                }
                err
            }
        };
        if err.is_empty() {
            return int(0);
        }
        let mut msg = self.prepare_assert_error();
        if let Some(m) = a.get(2) {
            msg.push_str(&echo(m));
            msg.push_str(": ");
        }
        msg.push_str(&err);
        if !line1.is_empty() {
            msg.push_str(" after \"");
            msg.push_str(&String::from_utf8_lossy(&line1));
            if line1 != line2 {
                msg.push_str("\" vs \"");
                msg.push_str(&String::from_utf8_lossy(&line2));
            }
            msg.push('"');
        }
        self.assert_error(msg);
        int(1)
    }

    /// `f_assert_exception`.
    fn assert_exception(&mut self, a: &[Value]) -> Value {
        let error = self.str_chk(&a[0]);
        let exception = self
            .vim_vars
            .borrow()
            .get("exception")
            .cloned()
            .unwrap_or(Value::Str("".into()));
        let text = exception.text();
        if text.is_empty() {
            let msg = self.prepare_assert_error() + "v:exception is not set";
            self.assert_error(msg);
            return int(1);
        }
        if let Some(e) = error
            && !text.contains(e.as_str())
        {
            let mut msg = self.prepare_assert_error();
            self.fill_assert_error(
                &mut msg,
                a.get(1),
                None,
                Some(&a[0]),
                &exception,
                Assert::Other,
            );
            self.assert_error(msg);
            return int(1);
        }
        int(0)
    }

    /// `f_assert_fails`: the command must give an error; the first one is checked against the second argument (a String it
    /// holds, or a List of one or two patterns: the first error and `v:errmsg`), its line and where it was given.
    fn assert_fails(&mut self, a: &[Value]) -> Value {
        let str_or_nr = |v: &Value| matches!(v, Value::Str(_) | Value::Int(_));
        if !self.check_arg(str_or_nr(&a[0]), "E1220: String or Number", 0)
            || a.get(1).is_some_and(|v| {
                !self.check_arg(
                    matches!(v, Value::Str(_) | Value::List(_)),
                    "E1222: String or List",
                    1,
                )
            })
            || (a.len() > 2
                && (a.get(3).is_some_and(|v| {
                    !self.check_arg(matches!(v, Value::Int(_)), "E1210: Number", 3)
                }) || a.get(4).is_some_and(|v| {
                    !self.check_arg(matches!(v, Value::Str(_)), "E1174: String", 4)
                })))
        {
            return int(0);
        }
        let save_trylevel = self.scripts.trylevel;
        let called_emsg_before = self.scripts.called_emsg;
        // `trylevel` must be zero for a `:throw` to count as a failure.
        self.scripts.trylevel = 0;
        self.scripts.suppress_errthrow = true;
        self.scripts.in_assert_fails = true;
        let cmd = self.str_chk(&a[0]).unwrap_or_default();
        self.do_cmdline(Some(cmd.clone()), false, false, false);
        self.scripts.trylevel = save_trylevel;
        self.scripts.suppress_errthrow = false;
        let (actual, lnum, context) = self
            .scripts
            .emsg_assert_fails
            .take()
            .unwrap_or_else(|| ("[unknown]".into(), 0, String::new()));
        let mut ret = 0;
        let mut wrong_arg = None;
        if self.scripts.called_emsg == called_emsg_before {
            let mut msg = self.prepare_assert_error() + "command did not fail: ";
            self.assert_append_cmd_or_arg(&mut msg, a, &cmd);
            self.assert_error(msg);
            ret = 1;
        } else if let Some(want) = a.get(1) {
            'check: {
                let mut expected_str = None;
                let mut actual_tv = Value::Str(actual.as_str().into());
                let mut index = 1;
                let mut error_found = match want {
                    Value::Str(s) => !actual.contains(&**s),
                    Value::List(l) => {
                        let items = l.borrow().iter().cloned().collect::<Vec<_>>();
                        if items.is_empty() || items.len() > 2 {
                            wrong_arg = Some(
                                "E856: \"assert_fails()\" second argument must be a string or a list with one or two strings",
                            );
                            break 'check;
                        }
                        let Some(expected) = self.str_chk(&items[0]) else {
                            break 'check;
                        };
                        if !self.pattern_match(&expected, &actual) {
                            expected_str = Some(expected);
                            true
                        } else if items.len() == 2 {
                            let errmsg = self
                                .vim_vars
                                .borrow()
                                .get("errmsg")
                                .map(Value::text)
                                .unwrap_or_default();
                            actual_tv = Value::Str(errmsg.as_str().into());
                            let Some(expected) = self.str_chk(&items[1]) else {
                                break 'check;
                            };
                            let found = !self.pattern_match(&expected, &errmsg);
                            if found {
                                expected_str = Some(expected);
                            }
                            found
                        } else {
                            false
                        }
                    }
                    _ => {
                        wrong_arg = Some(
                            "E856: \"assert_fails()\" second argument must be a string or a list with one or two strings",
                        );
                        break 'check;
                    }
                };
                if !error_found
                    && a.len() > 2
                    && let Some(want_lnum) = a.get(3)
                {
                    let Value::Int(n) = want_lnum else {
                        wrong_arg =
                            Some("E1115: \"assert_fails()\" fourth argument must be a number");
                        break 'check;
                    };
                    if *n >= 0 && *n != lnum as i64 {
                        (error_found, index, actual_tv) = (true, 3, int(lnum as i64));
                    }
                    if !error_found && let Some(want_ctx) = a.get(4) {
                        let Value::Str(p) = want_ctx else {
                            wrong_arg =
                                Some("E1116: \"assert_fails()\" fifth argument must be a string");
                            break 'check;
                        };
                        if !self.pattern_match(p, &context) {
                            (error_found, index, actual_tv) =
                                (true, 4, Value::Str(context.as_str().into()));
                        }
                    }
                }
                if error_found {
                    let mut msg = self.prepare_assert_error();
                    self.fill_assert_error(
                        &mut msg,
                        a.get(2),
                        expected_str.as_deref(),
                        a.get(index),
                        &actual_tv,
                        Assert::Fails,
                    );
                    msg.push_str(": ");
                    self.assert_append_cmd_or_arg(&mut msg, a, &cmd);
                    self.assert_error(msg);
                    ret = 1;
                }
            }
        }
        self.scripts.trylevel = save_trylevel;
        self.scripts.suppress_errthrow = false;
        self.scripts.in_assert_fails = false;
        self.scripts.did_emsg = false;
        self.vim_vars
            .borrow_mut()
            .insert("errmsg".into(), Value::Str("".into()));
        if let Some(m) = wrong_arg {
            self.error(m);
        }
        int(ret)
    }

    /// `assert_inrange`: Floats when one of the three is a Float.
    fn assert_inrange(&mut self, a: &[Value]) -> Value {
        let float_or_nr = |v: &Value| matches!(v, Value::Float(_) | Value::Int(_));
        if !self.check_arg(float_or_nr(&a[0]), "E1219: Float or Number", 0)
            || !self.check_arg(float_or_nr(&a[1]), "E1219: Float or Number", 1)
            || !self.check_arg(float_or_nr(&a[2]), "E1219: Float or Number", 2)
            || a.get(3)
                .is_some_and(|v| !self.check_arg(matches!(v, Value::Str(_)), "E1174: String", 3))
        {
            return int(0);
        }
        let expected = if a[..3].iter().any(|v| matches!(v, Value::Float(_))) {
            let (lo, hi, actual) = (
                self.tv_get_float(&a[0]),
                self.tv_get_float(&a[1]),
                self.tv_get_float(&a[2]),
            );
            if actual >= lo && actual <= hi {
                return int(0);
            }
            let g = |f: f64| super::printf::format_float(f, 'g', None, false, false).0;
            format!("range {} - {},", g(lo), g(hi))
        } else {
            let (Some(lo), Some(hi), Some(actual)) =
                (self.nr_chk(&a[0]), self.nr_chk(&a[1]), self.nr_chk(&a[2]))
            else {
                return int(0);
            };
            if actual >= lo && actual <= hi {
                return int(0);
            }
            format!("range {lo} - {hi},")
        };
        let mut msg = self.prepare_assert_error();
        self.fill_assert_error(
            &mut msg,
            a.get(3),
            Some(&expected),
            None,
            &a[2],
            Assert::Other,
        );
        self.assert_error(msg);
        int(1)
    }

    /// `f_assert_report`.
    fn assert_report(&mut self, a: &[Value]) -> Value {
        let msg = self.prepare_assert_error() + &self.tv_str(&a[0]);
        self.assert_error(msg);
        int(1)
    }
}

pub(super) fn f_assert_beeps(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_beeps(a, false)
}

pub(super) fn f_assert_nobeep(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_beeps(a, true)
}

pub(super) fn f_assert_equal(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_equal_common(a, Assert::Equal)
}

pub(super) fn f_assert_notequal(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_equal_common(a, Assert::NotEqual)
}

pub(super) fn f_assert_equalfile(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_equalfile(a)
}

pub(super) fn f_assert_exception(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_exception(a)
}

pub(super) fn f_assert_fails(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_fails(a)
}

pub(super) fn f_assert_false(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_bool(a, false)
}

pub(super) fn f_assert_true(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_bool(a, true)
}

pub(super) fn f_assert_inrange(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_inrange(a)
}

pub(super) fn f_assert_match(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_match_common(a, Assert::Match)
}

pub(super) fn f_assert_notmatch(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_match_common(a, Assert::NotMatch)
}

pub(super) fn f_assert_report(e: &mut Editor, a: &[Value]) -> Value {
    e.assert_report(a)
}
