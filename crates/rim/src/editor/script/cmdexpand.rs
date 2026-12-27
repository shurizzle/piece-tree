//! The completion of lists of names, ported from Neovim's `cmdexpand.c`: `ExpandGeneric` over the getters of each kind
//! (`ExpandOther`), `addstar`, `ExpandUserDefined`/`ExpandUserList` and `getcompletion()`. The `-complete` of a user command
//! goes through `expand_kind` too.

use super::value::Value;
use crate::editor::Editor;

/// What a kind lists and how (`ExpandOther`'s table): the case is ignored (`ic`), the names are escaped (`escaped`), sorted.
struct Generic {
    items: Vec<String>,
    ic: bool,
    escaped: bool,
    sort: bool,
    funcsort: bool,
}

/// `vim_strsave_escaped(str, " \t\\.")`.
fn escaped(s: &str) -> String {
    let mut out = String::with_capacity(s.len());
    for c in s.chars() {
        if matches!(c, ' ' | '\t' | '\\' | '.') {
            out.push('\\');
        }
        out.push(c);
    }
    out
}

/// `addstar` for a kind that is matched with a regexp (not files): `^` in front, `*` is `.*`, `?` is `.`, `~` is literal; a
/// backslash goes, the char after it stays (kept for `custom` and `customlist`, where it is literal); for `buffers` a `.` is
/// literal, as in a file name.
pub(in crate::editor) fn addstar(pat: &str, custom: bool, buffers: bool) -> String {
    let mut out = String::from("^");
    let mut it = pat.chars();
    while let Some(c) = it.next() {
        match c {
            '\\' if custom => out.push_str("\\\\"),
            '\\' => match it.next() {
                Some(n) => out.push(n),
                None => break,
            },
            '*' => out.push_str(".*"),
            '~' => out.push_str("\\~"),
            '?' => out.push('.'),
            '.' if buffers => out.push_str("\\."),
            c => out.push(c),
        }
    }
    out
}

/// `sort_func_compare`: the `<SNR>` functions last.
fn sort_func(a: &str, b: &str) -> std::cmp::Ordering {
    (a.starts_with('<'), a).cmp(&(b.starts_with('<'), b))
}

impl Editor {
    /// `ignorecase(pat)`: 'ignorecase', unless 'smartcase' and the pattern has an uppercase letter.
    fn ignorecase_pat(&self, pat: &str) -> bool {
        let o = &self.buf.opts;
        o.ignorecase && !(o.smartcase && pat.chars().any(char::is_uppercase))
    }

    /// The getter of `kind` (`get_command_name`, `expand_get_event_name`...), None for a kind that is not a list of names.
    // shortcut: `checkhealth`, `locale`, `syntax`, `mapping`, `help`, `lua` and the runtime directories (`compiler`,
    // `filetype`, `keymap`, `packadd`, `runtime`) list nothing, `sign` only its subcommands, until rim has what they list.
    fn generic(&self, kind: &str, pat: &str) -> Option<Generic> {
        let g = |items: Vec<String>, ic: bool, escaped: bool| Generic {
            items,
            ic,
            escaped,
            sort: true,
            funcsort: false,
        };
        let s = |v: &[&str]| v.iter().map(|s| s.to_string()).collect::<Vec<_>>();
        Some(match kind {
            "command" => {
                let mut v = s(super::exnames::NVIM_COMMANDS);
                v.extend(self.ucmd_names());
                g(v, false, true)
            }
            // `get_filetypecmd_arg` by `filetype_expand_what`.
            "filetypecmd" => g(
                s(match self.filetype_expand_what.get() {
                    1 => &["plugin", "on", "off"],
                    2 => &["indent", "on", "off"],
                    3 => &["on", "off"],
                    _ => &["detect", "indent", "plugin", "on", "off"],
                }),
                true,
                true,
            ),
            "mapclear" => g(s(&["<buffer>"]), true, true),
            "messages" => g(s(&["clear"]), true, true),
            "history" => g(
                s(&[
                    ":", "=", "@", ">", "?", "/", "cmd", "search", "expr", "input", "debug", "all",
                ]),
                true,
                true,
            ),
            "syntime" => g(s(&["on", "off", "clear", "report"]), true, true),
            "retab" => g(s(&["-indentonly"]), true, true),
            "breakpoint" => g(s(&["expr", "file", "func", "here"]), true, true),
            "sign" => g(
                s(&["define", "jump", "list", "place", "undefine", "unplace"]),
                true,
                true,
            ),
            "highlight" => g(self.hl_groups.group_names(), true, false),
            "event" => g(
                super::auevents::EVENT_NAMES
                    .iter()
                    .map(|e| e.0.to_string())
                    .collect(),
                true,
                false,
            ),
            "augroup" => g(self.au.augroup_names(), true, false),
            "environment" => g(
                std::env::vars_os()
                    .map(|(k, _)| k.to_string_lossy().into_owned())
                    .collect(),
                true,
                true,
            ),
            "user" => g(system_users(), true, false),
            "arglist" => g(self.arg_names(), true, false),
            "scriptnames" => {
                let names = self.script_names();
                let mut ids: Vec<_> = names.keys().copied().collect();
                ids.sort_unstable();
                Generic {
                    items: ids.into_iter().map(|i| names[&i].clone()).collect(),
                    ic: true,
                    escaped: false,
                    sort: false,
                    funcsort: false,
                }
            }
            "function" => Generic {
                items: self.function_names(pat),
                ic: false,
                escaped: true,
                sort: true,
                funcsort: true,
            },
            "var" => g(self.var_names(pat), false, true),
            "expression" => {
                let mut v = self.function_names(pat);
                v.extend(self.var_names(pat));
                Generic {
                    items: v,
                    ic: false,
                    escaped: true,
                    sort: true,
                    funcsort: true,
                }
            }
            "checkhealth" | "locale" | "syntax" | "mapping" | "help" | "lua" | "compiler"
            | "filetype" | "keymap" | "packadd" | "runtime" => g(Vec::new(), true, false),
            _ => return None,
        })
    }

    /// `get_function_name`: the user functions (not the dictionary ones and lambdas), then the builtins; `(` after a name, `()`
    /// when it takes no argument. A pattern that starts with `g:` gets the prefix on the user functions.
    fn function_names(&self, pat: &str) -> Vec<String> {
        use super::userfunc::FC_DICT;
        let gp = pat.starts_with("g:");
        let mut v: Vec<String> = Vec::new();
        for f in self.scripts.funcs.values() {
            if f.flags & FC_DICT != 0 || f.name.starts_with("<lambda>") {
                continue;
            }
            let paren = if !f.varargs && f.args.is_empty() {
                "()"
            } else {
                "("
            };
            let g = if gp && !f.name.starts_with('<') {
                "g:"
            } else {
                ""
            };
            v.push(format!("{g}{}{paren}", f.name));
        }
        v.extend(
            super::funcs::builtin_names()
                .map(|(n, max)| format!("{n}({}", if max == 0 { ")" } else { "" })),
        );
        v
    }

    /// `get_user_var_name`: the global variables (with `g:` when the pattern has it), then those of `b:`, `w:`, `t:` and `v:`.
    fn var_names(&self, pat: &str) -> Vec<String> {
        let gp = if pat.starts_with("g:") { "g:" } else { "" };
        let mut v: Vec<String> = self
            .vars
            .borrow()
            .keys()
            .map(|k| format!("{gp}{k}"))
            .collect();
        self.buf.sync_tick();
        v.extend(self.buf.vars.borrow().keys().map(|k| format!("b:{k}")));
        v.extend(self.win.vars.borrow().keys().map(|k| format!("w:{k}")));
        v.extend(self.tab_vars.borrow().keys().map(|k| format!("t:{k}")));
        v.extend(
            super::vimvars::VIMVARS
                .iter()
                .map(|(n, _, _)| format!("v:{n}")),
        );
        v
    }

    /// `ExpandFromContext` + `ExpandGeneric` of a list kind for the word `pat` as typed (`addstar` is done here). None for a
    /// kind that is not a list (files, buffers, options...).
    pub(in crate::editor) fn expand_generic(&self, kind: &str, pat: &str) -> Option<Vec<String>> {
        let g = self.generic(kind, pat)?;
        let mut items: Vec<String> = if self.wild_fuzzy() && !pat.is_empty() {
            super::super::wild::fuzzy_filter(g.items, pat)
        } else {
            let re = if pat.is_empty() {
                None
            } else {
                Some(crate::editor::bufarg::vim_regex_magic(
                    &addstar(pat, false, false),
                    g.ic || self.ignorecase_pat(pat),
                    self.buf.opts.magic,
                )?)
            };
            g.items
                .into_iter()
                .filter(|s| !s.is_empty() && re.as_ref().is_none_or(|r| r.is_match(s)))
                .collect()
        };
        if g.escaped {
            items = items.iter().map(|s| escaped(s)).collect();
        }
        if g.sort && !(self.wild_fuzzy() && !pat.is_empty()) {
            if g.funcsort {
                items.sort_by(|a, b| sort_func(a, b));
            } else {
                items.sort();
            }
        }
        Some(items)
    }

    /// `ExpandUserDefined` (`custom`: the lines the function returns that match `pat`) and `ExpandUserList` (`customlist`: the
    /// Strings of the List it returns). The function gets `pat`, the line and the cursor column.
    pub(in crate::editor) fn expand_user(
        &mut self,
        list: bool,
        func: &str,
        pat: &str,
        line: &str,
        col: usize,
    ) -> Option<Vec<String>> {
        // `call_user_expand_func`: no function, no call.
        if func.is_empty() {
            return None;
        }
        let args = vec![
            Value::Str(pat.into()),
            Value::Str(line.into()),
            Value::Int(col as i64),
        ];
        // `call_user_expand_func`: `call_func` gives the error of a call that fails.
        let r = match self.call(func, args) {
            Ok(r) => r,
            Err(m) => {
                self.error(m);
                return None;
            }
        };
        match r {
            Value::List(l) if list => Some(
                l.borrow()
                    .to_vec()
                    .into_iter()
                    .filter_map(|v| {
                        if let Value::Str(s) = v {
                            Some(s.to_string())
                        } else {
                            None
                        }
                    })
                    .collect(),
            ),
            Value::Str(s) if !list => {
                if self.wild_fuzzy() && !pat.is_empty() {
                    return Some(super::super::wild::fuzzy_filter(
                        s.split('\n')
                            .filter(|l| !l.is_empty())
                            .map(String::from)
                            .collect(),
                        pat,
                    ));
                }
                let re = if pat.is_empty() {
                    None
                } else {
                    Some(crate::editor::bufarg::vim_regex_magic(
                        &addstar(pat, true, false),
                        self.ignorecase_pat(pat),
                        self.buf.opts.magic,
                    )?)
                };
                let body = s.strip_suffix('\n').unwrap_or(&s);
                if body.is_empty() {
                    return Some(Vec::new());
                }
                Some(
                    body.split('\n')
                        .filter(|l| re.as_ref().is_none_or(|r| r.is_match(l)))
                        .map(String::from)
                        .collect(),
                )
            }
            _ => None,
        }
    }
}

/// `get_users`: the names of the users of the system, from `/etc/passwd`.
// shortcut: `/etc/passwd` only (no `getpwent`: NIS, LDAP and macOS's directory services are not asked), when it matters.
fn system_users() -> Vec<String> {
    std::fs::read_to_string("/etc/passwd")
        .unwrap_or_default()
        .lines()
        .filter(|l| !l.starts_with('#'))
        .filter_map(|l| {
            l.split(':')
                .next()
                .filter(|n| !n.is_empty())
                .map(String::from)
        })
        .collect()
}

/// `getcompletion({pat}, {type} [, {filtered}])`.
pub(super) fn f_getcompletion(e: &mut Editor, a: &[Value]) -> Value {
    let fail = Value::Int(0);
    if !e.check_arg(matches!(a[1], Value::Str(_)), "E1174: String", 1) {
        return fail;
    }
    let kind = e.tv_str(&a[1]);
    // For filtered results, 'wildignore' is used.
    let filtered = a.get(2).is_some_and(|f| e.nr(f) != 0);
    let Value::Str(pat) = &a[0] else {
        e.error("E474: Invalid argument");
        return fail;
    };
    let pat = pat.to_string();
    let list =
        |items: Vec<String>| Value::list(items.into_iter().map(|n| Value::Str(n.into())).collect());
    if kind == "cmdline" {
        return list(
            e.path_candidates(&pat, !filtered)
                .or_else(|| e.candidates(&pat))
                .map(|c| c.items)
                .unwrap_or_default(),
        );
    }
    if let Some(c) = e.path_kind_candidates(&kind, &pat, 0, !filtered) {
        return list(c.items);
    }
    let custom = kind
        .strip_prefix("custom,")
        .map(|f| (false, f))
        .or_else(|| kind.strip_prefix("customlist,").map(|f| (true, f)));
    if let Some((is_list, func)) = custom {
        let func = func.to_string();
        return list(
            e.expand_user(is_list, &func, &pat, &pat, 0)
                .unwrap_or_default(),
        );
    }
    if !super::usercmd::COMPLETE.contains(&kind.as_str())
        || matches!(kind.as_str(), "custom" | "customlist")
    {
        e.error(format!("E475: Invalid argument: {kind}"));
        return fail;
    }
    if let Some(items) = e.expand_generic(&kind, &pat) {
        return list(items);
    }
    list(
        e.ucmd_kind_candidates(&kind, &pat, &pat, 0)
            .map(|c| c.items)
            .unwrap_or_default(),
    )
}
