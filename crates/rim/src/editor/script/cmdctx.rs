//! `set_cmd_context` of Neovim's `cmdexpand.c` (`set_one_cmd_context`): what a command line is asking for at its end, for
//! `getcompletiontype()`, `getcmdcompltype()` and `getcmdcomplpat()`. The context of the first argument of every Ex command is the
//! generated table of `cmdctx_table.rs`; what depends on more than the command and its argument number is code here.

// shortcut: the pattern of the `:menu` family when nothing completes, `\"` and an escaped blank after some commands, and `:set` options newer than the table differ from Neovim, when someone needs them (limitations.md).
use super::cmdctx_table::{CMD_CONTEXTS, OPTION_VALUES, OPTIONS};
use crate::editor::Editor;

/// What a command line asks for: the kind (as `getcompletion()` names it; empty for none) and where its pattern starts.
#[derive(Debug, PartialEq, Eq)]
pub(in crate::editor) struct Ctx {
    pub kind: &'static str,
    pub start: usize,
}

/// A kind that is made of the name of a function (`custom,Func`), kept for ever: there are as many as the functions users name.
pub(super) fn intern(s: String) -> &'static str {
    thread_local! {
        static NAMES: std::cell::RefCell<std::collections::HashSet<&'static str>> = Default::default();
    }
    NAMES.with(|n| {
        let mut n = n.borrow_mut();
        match n.get(s.as_str()) {
            Some(&k) => k,
            None => {
                let k: &'static str = Box::leak(s.into_boxed_str());
                n.insert(k);
                k
            }
        }
    })
}

/// The commands of Neovim's `ex_cmds.lua` (v0.13.0) that take one file name (`EX_XFILE | EX_NOSPC`), sorted: a blank does not
/// start another argument (`set_context_for_wildcard_arg`).
const FILE1_CMDS: &[&str] = &[
    "badd",
    "balt",
    "bcd",
    "bchdir",
    "caddfile",
    "cd",
    "cfile",
    "cgetfile",
    "chdir",
    "connect",
    "diffpatch",
    "diffsplit",
    "edit",
    "ex",
    "exit",
    "file",
    "find",
    "laddfile",
    "lcd",
    "lchdir",
    "lfile",
    "lgetfile",
    "loadview",
    "luafile",
    "mkexrc",
    "mksession",
    "mkview",
    "mkvimrc",
    "mzfile",
    "new",
    "packadd",
    "pedit",
    "perlfile",
    "py3file",
    "pyfile",
    "pyxfile",
    "read",
    "recover",
    "rshada",
    "rubyfile",
    "rundo",
    "rviminfo",
    "saveas",
    "sfind",
    "source",
    "split",
    "sview",
    "tabedit",
    "tabfind",
    "tabnew",
    "tcd",
    "tchdir",
    "tclfile",
    "trust",
    "update",
    "view",
    "visual",
    "vnew",
    "vsplit",
    "wNext",
    "wnext",
    "wprevious",
    "wq",
    "wqall",
    "write",
    "wshada",
    "wundo",
    "wviminfo",
    "xit",
];

/// `skip_range`: the range at the start of `s`, as far as it goes (patterns and marks included).
fn skip_range(s: &str, mut p: usize) -> Option<usize> {
    let b = s.as_bytes();
    while p < b.len() {
        match b[p] {
            b' ' | b'\t' | b'.' | b'$' | b'%' | b',' | b';' | b'+' | b'-' | b'0'..=b'9' | b'*' => {
                p += 1
            }
            b'\'' if p + 1 < b.len() => p += 2,
            d @ (b'/' | b'?') => {
                p += 1;
                while p < b.len() && b[p] != d {
                    if b[p] == b'\\' && p + 1 < b.len() {
                        p += 1;
                    }
                    p += 1;
                }
                // A pattern that does not end asks for nothing.
                if p >= b.len() {
                    return None;
                }
                p += 1;
            }
            b'\\' if p + 1 < b.len() && matches!(b[p + 1], b'/' | b'?' | b'&') => p += 2,
            _ => break,
        }
    }
    Some(p)
}

fn row(name: &str) -> Option<&'static [&'static str; 10]> {
    CMD_CONTEXTS
        .iter()
        .find(|(n, _)| *n == name)
        .map(|(_, r)| r)
}

/// The command a name stands for in `find_ex_command`, and where the name ends.
fn command_at(s: &str, p: usize) -> (Option<&'static str>, usize) {
    let rest = &s[p..];
    let first = rest.chars().next().unwrap_or(' ');
    // The commands that are not a name: `!`, `#`, `&`, `&&`, `*`, `<`, `=`, `>`, `@`, `~`.
    if matches!(first, '!' | '#' | '&' | '*' | '<' | '=' | '>' | '@' | '~') {
        let len = if rest.starts_with("&&") { 2 } else { 1 };
        return (super::cmdline::find_command(&rest[..len]), p + len);
    }
    // `:k` takes a mark right after it, unless the name is one of `keepmarks`...
    if first == 'k'
        && !rest.starts_with("ke")
        && rest.len() > 1
        && rest.as_bytes()[1].is_ascii_alphabetic()
    {
        return (Some("k"), p + 1);
    }
    let mut q = p;
    // `:py3file` and the other commands of Python have a digit in the name.
    let digits = rest.starts_with("py");
    while q < s.len()
        && (s.as_bytes()[q].is_ascii_alphabetic() || (digits && s.as_bytes()[q].is_ascii_digit()))
    {
        q += 1;
    }
    // `:s` followed by flags (`:sgi`) and the like are the substitute command.
    let name = &s[p..q];
    if name.len() > 1
        && name.starts_with('s')
        && super::cmdline::find_command(name).is_none()
        && name[1..].chars().all(|c| "cgriI".contains(c))
    {
        return (Some("substitute"), q);
    }
    (super::cmdline::find_command(name), q)
}

impl Editor {
    /// `set_cmd_context` for the command line `line` (up to the cursor).
    pub(in crate::editor) fn set_cmd_context(&self, line: &str) -> Ctx {
        self.set_cmd_context_at(line).0
    }

    /// `set_cmd_context` and where the command it is about starts in `line` (after the modifiers and the `|` before it).
    pub(in crate::editor) fn set_cmd_context_at(&self, line: &str) -> (Ctx, usize) {
        let mut base = 0;
        loop {
            match self.one_cmd_context(&line[base..]) {
                Ok(ctx) => {
                    return (
                        Ctx {
                            kind: ctx.kind,
                            start: base + ctx.start,
                        },
                        base,
                    );
                }
                Err(next) => base += next,
            }
        }
    }

    /// One command of the line: its context, or (`Err`) where the next command starts (after `|`, or a command that takes one).
    fn one_cmd_context(&self, s: &str) -> Result<Ctx, usize> {
        let cmd_ctx = |start| {
            Ok(Ctx {
                kind: "command",
                start,
            })
        };
        let nothing = |start| Ok(Ctx { kind: "", start });
        let mut p = s
            .find(|c: char| !matches!(c, ' ' | '\t' | ':'))
            .unwrap_or(s.len());
        let Some(r) = skip_range(s, p) else {
            return nothing(s.len());
        };
        p = r;
        if p >= s.len() {
            return cmd_ctx(p);
        }
        match s.as_bytes()[p] {
            b'"' => return nothing(p),
            b'|' | b'\n' => return Err(p + 1),
            _ => {}
        }
        let (long, q) = command_at(s, p);
        // Still typing the name.
        // `ka` is `:k` with the mark `a`; the names of Python's commands have a digit.
        let kmark = long == Some("k") && q == p + 1 && s[p..].len() > 1;
        let digit_name = s[p..].starts_with("py")
            && s[p..].bytes().all(|c| c.is_ascii_alphanumeric())
            && &s[p..] != "python3";
        if !kmark
            && s.as_bytes()[p].is_ascii_alphabetic()
            && (digit_name || s[p..].bytes().all(|c| c.is_ascii_alphabetic()))
        {
            return cmd_ctx(p);
        }
        let Some(long) = long else {
            // A user command: its `-complete`.
            if s[p..].starts_with(|c: char| c.is_ascii_uppercase()) {
                return self.user_cmd_context(s, p);
            }
            return nothing(p);
        };
        let mut a = q;
        let bang = s[a..].starts_with('!') && !matches!(long, "substitute" | "smagic" | "snomagic");
        if bang {
            a += 1;
        }
        let Some(row) = row(long) else {
            return nothing(p);
        };
        let arg = a + s[a..]
            .find(|c: char| !matches!(c, ' ' | '\t'))
            .unwrap_or(s.len() - a);
        // The command line of a modifier or of `:windo` is a command line of its own.
        if row[0] == "command" {
            let mut c = arg;
            // `:restart ++opt cmd`.
            while long == "restart" && s[c..].starts_with("++") {
                match s[c..].find([' ', '\t']) {
                    Some(i) => {
                        c += i + s[c + i..].len() - s[c + i..].trim_start_matches([' ', '\t']).len()
                    }
                    None => return cmd_ctx(c),
                }
            }
            return Err(c);
        }
        let b = s.as_bytes();
        let mut at = arg;
        // `+cmd` and `++opt` come first, and are skipped once they are complete.
        loop {
            let rest = &s[at..];
            let is_plus = long != "command"
                && rest.starts_with('+')
                && row[3] == "command"
                && (!rest.starts_with("++") || row[5] == "command");
            let is_pp = long != "command"
                && rest.starts_with("++")
                && row[5].is_empty()
                && !row[6].is_empty();
            if !is_plus && !is_pp {
                break;
            }
            match rest.find([' ', '\t']) {
                None => {
                    return if is_plus {
                        cmd_ctx(at + if rest.starts_with("++") { 2 } else { 1 })
                    } else {
                        nothing(at)
                    };
                }
                Some(i) => {
                    at += i + rest[i..]
                        .find(|c: char| !matches!(c, ' ' | '\t'))
                        .unwrap_or(rest.len() - i)
                }
            }
        }
        let filter = matches!(long, "read" | "write" | "update") && s[at..].starts_with('!');
        // `:w >> file` appends: the file name comes after the `>>` (`set_one_cmd_context`).
        if matches!(long, "write" | "update") && s[at..].starts_with('>') {
            at += if s[at..].starts_with(">>") { 2 } else { 1 };
            at = s.len() - s[at..].trim_start_matches([' ', '\t']).len();
        }
        // `|` starts the next command, `"` a comment (not in `:read !cmd`, where they belong to the shell, nor in an expression, which
        // has its own rules).
        if !filter
            && !matches!(row[0], "expression" | "function" | "var")
            && (row[7] == "command" || row[8].is_empty() && !row[0].is_empty())
        {
            let mut i = at;
            while i < b.len() {
                match b[i] {
                    0x16 => i += 2,
                    c @ (b'|' | b'\n' | b'"') if i == 0 || b[i - 1] != b'\\' => {
                        if c == b'"' {
                            if row[8].is_empty() {
                                return nothing(
                                    if crate::editor::menu::is_menu_cmd(long)
                                        || row[0] == "mapping"
                                        || matches!(long, "emenu" | "match" | "menutranslate")
                                    {
                                        at
                                    } else {
                                        p
                                    },
                                );
                            }
                        } else if row[7] == "command" {
                            return Err(i + 1);
                        }
                        i += 1;
                    }
                    _ => i += 1,
                }
            }
        }
        if let Some(r) = self.special_context(long, bang, s, at, p) {
            return r;
        }
        // The blanks that end an argument (not escaped).
        // `set_context_for_wildcard_arg`: a blank is part of the one name of an `EX_NOSPC` command, unless it filters (`:r!` too).
        let nospc = !filter && !(long == "read" && bang) && FILE1_CMDS.binary_search(&long).is_ok();
        let (mut tokens, mut last, mut i) = (0, at, at);
        while i < b.len() {
            match b[i] {
                b'\\' if i + 1 < b.len() => i += 2,
                b' ' | b'\t' if !nospc => {
                    tokens += 1;
                    i += 1;
                    last = i;
                }
                b'|' if nospc || matches!(row[0], "shellcmd" | "file") => {
                    tokens += 1;
                    i += 1;
                    last = i;
                }
                _ => i += 1,
            }
        }
        if row[0] == "menu" {
            return Ok(
                match self.menu_complete(long, bang, &s[at..], false, false) {
                    Some((off, _)) => Ctx {
                        kind: "menu",
                        start: at + off,
                    },
                    None => Ctx {
                        kind: "",
                        start: s.len(),
                    },
                },
            );
        }
        if crate::editor::menu::is_menu_cmd(long) && !matches!(long, "emenu" | "popup") {
            let rest = s[a..].trim_start_matches([' ', '\t']);
            // `:unmenu x` has a name; with more words there is nothing to complete.
            if !rest.contains([' ', '\t']) && !rest.is_empty() {
                return Ok(Ctx {
                    kind: "",
                    start: s.len() - rest.len(),
                });
            }
            if rest.contains([' ', '\t']) {
                return Ok(Ctx {
                    kind: "",
                    start: s.len(),
                });
            }
        }
        let mut kind = match (tokens, bang) {
            (0, false) => row[0],
            (0, true) => row[1],
            (_, true) if row[1].is_empty() => "",
            _ => row[2],
        };
        let mut start = last;
        // `EXPAND_TAGS_LISTFILES` only with `tagfile` in 'wildoptions' (the table was made with the default).
        if kind == "tag_listfiles" && !self.buf.opts.wildoptions.split(',').any(|o| o == "tagfile")
        {
            kind = "tag";
        }
        if matches!(long, "bdelete" | "bunload" | "bwipeout") || kind == "arglist" {
            start = s[at..].rfind([' ', '\t']).map_or(at, |i| at + i + 1);
        }
        if kind == "file" && s[start..].starts_with('"') {
            start += 1;
        }
        if kind == "scriptnames" && tokens > 0 && s[at..].starts_with(|c: char| c.is_ascii_digit())
        {
            kind = "";
        }
        if filter {
            return Ok(Ctx {
                kind: if tokens == 0 { "shellcmd" } else { "file" },
                start: if tokens == 0 { at + 1 } else { start },
            });
        }
        match kind {
            "expression" | "function" => return Ok(self.expression_context(long, s, at)),
            // `set_context_in_filetype_cmd`: `plugin` and `indent` followed by a blank narrow the words that are left.
            "filetypecmd" => {
                let (mut q, mut val) = (
                    at + s[at..].len() - s[at..].trim_start_matches([' ', '\t']).len(),
                    0u8,
                );
                if q < s.len() {
                    loop {
                        let t = &s[q..];
                        let bit = if t.starts_with("plugin") {
                            1
                        } else if t.starts_with("indent") {
                            2
                        } else {
                            0
                        };
                        if bit == 0 || !t[6..].starts_with([' ', '\t']) {
                            break;
                        }
                        val |= bit;
                        q += 6 + t[6..].len() - t[6..].trim_start_matches([' ', '\t']).len();
                    }
                } else {
                    q = at;
                }
                // Both given: `on`/`off`; `plugin`: `indent`; `indent`: `plugin`.
                self.filetype_expand_what.set(match val {
                    3 => 3,
                    1 => 2,
                    2 => 1,
                    _ => 0,
                });
                return Ok(Ctx { kind, start: q });
            }
            "var" if matches!(long, "let" | "const") => {
                return Ok(self.expression_context(long, s, at));
            }
            "var" if long == "unlet" => {
                let from = s[at..].rfind(' ').map_or(at, |i| at + i + 1);
                return Ok(if s[from..].starts_with('$') {
                    Ctx {
                        kind: "environment",
                        start: from + 1,
                    }
                } else {
                    Ctx {
                        kind: "var",
                        start: from,
                    }
                });
            }
            // A name that starts with `$` is an environment variable.
            "file" | "dir" | "dir_in_path" | "file_in_path" | "shellcmd"
                if s[start..].starts_with('$') && !s[start..].contains('/') =>
            {
                kind = "environment";
                start += 1;
            }
            // `:connect` is `EX_XFILE`: the `$` is skipped before `set_context_by_cmdname` sets `EXPAND_CONNECT` (no name).
            "" if long == "connect" && s[start..].starts_with('$') && !s[start..].contains('/') => {
                start += 1
            }
            // `set_context_by_cmdname`: 'findfunc' lists the files of `:find` (`EXPAND_FINDFUNC`, a kind without a name).
            "file_in_path"
                if matches!(long, "find" | "sfind" | "tabfind")
                    && !self.get_findfunc().0.is_empty() =>
            {
                kind = "findfunc"
            }
            _ => {}
        }
        // A command that takes no argument it completes has its whole line as the pattern (an empty one when nothing follows it).
        if kind.is_empty()
            && (row[9].is_empty()
                || !long.starts_with(|c: char| c.is_ascii_alphabetic())
                    && !s[p..].starts_with(|c: char| c.is_ascii_alphabetic())
                    && !s[a..].starts_with([' ', '\t']))
        {
            start = if s[a..].trim_start_matches([' ', '\t']).is_empty() {
                s.len()
            } else {
                p
            };
        } else if matches!(long, "function" | "delfunction" | "delcommand" | "profile") {
            start = at;
        } else if !matches!(
            kind,
            "" | "arglist"
                | "checkhealth"
                | "dir_in_path"
                | "dir"
                | "file"
                | "file_in_path"
                | "findfunc"
                | "lua"
                | "runtime"
                | "shellcmd"
                | "environment"
        ) && !(kind == "buffer" && matches!(long, "bdelete" | "bunload" | "bwipeout"))
        {
            // The other kinds complete the whole argument, not its last word (after the arguments of a mapping).
            start = at;
            // `<buffer>` and the like come before what a mapping is about.
            if matches!(kind, "mapping" | "mapclear") {
                loop {
                    let rest = &s[start..];
                    let Some(m) = [
                        "<buffer>",
                        "<nowait>",
                        "<silent>",
                        "<script>",
                        "<expr>",
                        "<unique>",
                        "<special>",
                    ]
                    .iter()
                    .find(|m| rest.starts_with(**m)) else {
                        break;
                    };
                    let after = &rest[m.len()..];
                    if !after.starts_with([' ', '\t']) {
                        break;
                    }
                    start = s.len() - after.trim_start_matches([' ', '\t']).len();
                }
            }
        }
        Ok(Ctx { kind, start })
    }

    /// `set_context_for_expression`: what the end of the expression in `s[at..]` asks for.
    fn expression_context(&self, cmd: &str, s: &str, at: usize) -> Ctx {
        const OPS: &str = "\"'+-*/%.=!?~|&$([<>,#";
        let mut arg = at;
        let mut ctx = Ctx {
            kind: "expression",
            start: at,
        };
        let is_let = matches!(cmd, "let" | "const");
        let strict_let = cmd == "let";
        if is_let {
            ctx.kind = "var";
            if !s[arg..].contains(|c| OPS.contains(c)) {
                // `:let var1 var2 ...`: the last name.
                ctx.start = s[arg..].rfind([' ', '\t']).map_or(arg, |i| arg + i + 1);
                return ctx;
            }
        } else if cmd == "call" {
            ctx.kind = "function";
        }
        let mut got_eq = false;
        while let Some(i) = s[arg..].find(|c| OPS.contains(c)) {
            let p = arg + i;
            ctx.start = p;
            let c = s.as_bytes()[p];
            let next = s.as_bytes().get(p + 1).copied();
            if c == b'&' {
                match next {
                    Some(b'&') => {
                        ctx.start += 1;
                        ctx.kind = if !strict_let || s.as_bytes().get(arg + 1) == Some(&b'&') {
                            "expression"
                        } else {
                            ""
                        };
                    }
                    Some(c2) if c2 != b' ' => {
                        ctx.kind = "option";
                        if matches!(c2, b'l' | b'g') && s.as_bytes().get(p + 2) == Some(&b':') {
                            ctx.start += 2;
                        }
                    }
                    None => {
                        ctx.kind = "option";
                    }
                    _ => {}
                }
            } else if c == b'$' {
                ctx.kind = "environment";
            } else if c == b'=' {
                got_eq = true;
                ctx.kind = "expression";
            } else if (c == b'#' && ctx.kind == "expression")
                || ((c == b'<' || c == b'#') && ctx.kind == "function" && !s[p..].contains('('))
            {
                // An autoload name (`a#b`) or `<SNR>`.
                break;
            } else if !strict_let || got_eq {
                if c == b'"' {
                    let mut q = p + 1;
                    while q < s.len() && s.as_bytes()[q] != b'"' {
                        if s.as_bytes()[q] == b'\\' && q + 1 < s.len() {
                            q += 1;
                        }
                        q += 1;
                    }
                    ctx.start = q.min(s.len());
                    ctx.kind = "";
                } else if c == b'\'' {
                    let mut q = p + 1;
                    while q < s.len() && s.as_bytes()[q] != b'\'' {
                        q += 1;
                    }
                    ctx.start = q.min(s.len());
                    ctx.kind = "";
                } else if c == b'|' {
                    if next == Some(b'|') {
                        ctx.start += 1;
                        ctx.kind = "expression";
                    } else {
                        ctx.kind = "command";
                    }
                } else {
                    ctx.kind = "expression";
                }
            } else {
                ctx.kind = "expression";
            }
            arg = ctx.start;
            if arg < s.len() {
                arg += 1;
                while arg < s.len() && matches!(s.as_bytes()[arg], b' ' | b'\t') {
                    arg += 1;
                }
            }
            if arg >= s.len() {
                break;
            }
        }
        ctx.start = arg.min(s.len());
        // `:echo one two` completes `two`.
        if matches!(cmd, "execute" | "echo" | "echon" | "echomsg" | "echoerr")
            && ctx.kind == "expression"
        {
            let mut a = arg.min(s.len());
            loop {
                let n = s[a..].find([' ', '\t']).map_or(s.len(), |i| a + i);
                let rest = s[n..].trim_start_matches([' ', '\t']);
                if n == a || rest.is_empty() || rest.starts_with('\n') {
                    break;
                }
                a = s.len() - rest.len();
            }
            ctx.start = a;
        }
        ctx
    }

    /// The commands whose arguments depend on what the ones before them say. `at` is where the arguments start.
    fn special_context(
        &self,
        long: &str,
        bang: bool,
        s: &str,
        at: usize,
        p: usize,
    ) -> Option<Result<Ctx, usize>> {
        let none = |start| Some(Ok(Ctx { kind: "", start }));
        let of = |kind, start| Some(Ok(Ctx { kind, start }));
        let arg = &s[at..];
        // Only `:set` escapes a blank.
        let esc = matches!(long, "set" | "setlocal" | "setglobal");
        // The blank-separated words of `arg`, and the start of the one under the cursor.
        let words = |from: usize| -> Vec<(usize, usize)> {
            let b = s.as_bytes();
            let (mut out, mut i) = (Vec::new(), from);
            while i < b.len() {
                while i < b.len() && matches!(b[i], b' ' | b'\t') {
                    i += 1;
                }
                let start = i;
                while i < b.len() && !matches!(b[i], b' ' | b'\t') {
                    i += if esc && b[i] == b'\\' && i + 1 < b.len() {
                        2
                    } else {
                        1
                    };
                }
                if start < b.len() {
                    out.push((start, i.min(b.len())));
                }
            }
            out
        };
        let ends_blank = s.ends_with([' ', '\t']) && !(esc && s[..s.len() - 1].ends_with('\\'));
        let last_word = |from: usize| -> (usize, usize) {
            // (index of the word under the cursor, its start): one past the last word after a blank.
            let w = words(from);
            if ends_blank || w.is_empty() {
                (w.len(), s.len())
            } else {
                (w.len() - 1, w[w.len() - 1].0)
            }
        };
        match long {
            "set" | "setlocal" | "setglobal" => {
                let (_, start) = last_word(at);
                let t = &s[start..];
                if t.starts_with("no") || t.starts_with("inv") {
                    return none(start);
                }
                if let Some(eq) = t.find(['=', ':']) {
                    let name = t[..eq].trim_end_matches(['+', '-', '^']);
                    if !OPTIONS.iter().any(|(n, sh)| *n == name || *sh == name) {
                        return none(start);
                    }
                    let kind = OPTION_VALUES
                        .iter()
                        .find(|(n, sh, _)| *n == name || *sh == name)
                        .map_or("", |o| o.2);
                    let value = &t[eq + 1..];
                    if value.is_empty() && !matches!(kind, "filetype" | "keymap" | "syntax") {
                        return none(start + eq + 1);
                    }
                    return of(kind, start + eq + 1 + value.rfind(',').map_or(0, |i| i + 1));
                }
                if t.chars()
                    .all(|c| c.is_alphanumeric() || matches!(c, '_' | '<'))
                {
                    return of("option", start);
                }
                none(start)
            }
            "autocmd" | "doautocmd" | "doautoall" => {
                let do_cmd = long != "autocmd";
                let mut w = words(at);
                let (idx, _) = last_word(at);
                // A group name comes first.
                let groups = self.expand_generic("augroup", "").unwrap_or_default();
                let mut first = 0;
                if w.first().is_some_and(|&(a, b)| {
                    (idx > 0 || ends_blank) && groups.iter().any(|g| *g == s[a..b])
                }) {
                    first = 1;
                }
                if !do_cmd
                    && w.first().is_some_and(|&(a, b)| &s[a..b] == "*")
                    && idx == 0
                    && !ends_blank
                {
                    return of("event", w[0].0);
                }
                w.drain(..first.min(w.len()));
                let n = if ends_blank {
                    w.len()
                } else {
                    w.len().saturating_sub(1)
                };
                let n = n.max(if first == 1 && idx == 0 { 0 } else { n });
                let pos = if ends_blank {
                    w.len()
                } else {
                    w.len().saturating_sub(1)
                };
                let _ = n;
                let word_start = if ends_blank || w.is_empty() {
                    s.len()
                } else {
                    w[w.len() - 1].0
                };
                match pos {
                    0 => {
                        let from = word_start.max(w.first().map_or(s.len(), |x| x.0));
                        let start = s[from..].rfind(',').map_or(from, |i| from + i + 1);
                        // `autocmd G ` and a group by itself ask for the event too.
                        of("event", start)
                    }
                    1 => {
                        if do_cmd {
                            of("file", word_start)
                        } else {
                            none(word_start)
                        }
                    }
                    _ if !do_cmd => {
                        // The command of the autocommand, after its flags.
                        let mut c = w.get(2).map_or(s.len(), |x| x.0);
                        let mut flags = false;
                        while let Some(f) = ["++once", "++nested", "nested"].iter().find(|f| {
                            s[c..].starts_with(**f) && s[c + f.len()..].starts_with([' ', '\t'])
                        }) {
                            c += f.len() + s[c + f.len()..].len()
                                - s[c + f.len()..].trim_start_matches([' ', '\t']).len();
                            flags = true;
                        }
                        if flags && c >= s.len() {
                            return none(c);
                        }
                        Some(Err(c))
                    }
                    _ => {
                        let _ = bang;
                        Some(Err(w.get(2).map_or(s.len(), |x| x.0)))
                    }
                }
            }
            "command" => {
                let w = words(at);
                let mut i = 0;
                while i < w.len() && s[w[i].0..].starts_with('-') && (i + 1 < w.len() || ends_blank)
                {
                    i += 1;
                }
                if i < w.len() && s[w[i].0..].starts_with('-') {
                    return none(w[i].0);
                }
                // The name, then the command it stands for.
                if i + 1 < w.len() || (i < w.len() && ends_blank) {
                    return Some(Err(if i + 1 < w.len() { w[i + 1].0 } else { s.len() }));
                }
                none(w.get(i).map_or(s.len(), |x| x.0))
            }
            "highlight" => {
                let w = words(at);
                let (idx, start) = last_word(at);
                let word = |i: usize| -> &str { w.get(i).map_or("", |&(a, b)| &s[a..b]) };
                let mut first = 0;
                while first < idx
                    && !word(first).is_empty()
                    && "default".starts_with(word(first))
                    && word(first).len() >= 3
                {
                    first += 1;
                }
                let rel = idx - first;
                let head = word(first);
                let is_link =
                    first < idx && !head.is_empty() && "link".starts_with(head) && head.len() >= 2;
                let is_clear =
                    first < idx && !head.is_empty() && "clear".starts_with(head) && head.len() >= 2;
                let kind = if rel == 0 || (is_clear && rel >= 1) || (is_link && rel <= 2) {
                    "highlight"
                } else {
                    ""
                };
                let _ = arg;
                of(kind, if kind.is_empty() { at } else { start })
            }
            "sign" => {
                let w = words(at);
                let (idx, start) = last_word(at);
                if idx == 0 {
                    return of("sign", start);
                }
                let sub = &s[w[0].0..w[0].1];
                if ![
                    "define",
                    "undefine",
                    "list",
                    "place",
                    "unplace",
                    "jump",
                    "getplaced",
                ]
                .iter()
                .any(|c| c.starts_with(sub))
                {
                    return none(start);
                }
                if "getplaced".starts_with(sub) && sub.len() >= 2 && sub.starts_with('g') {
                    return none(start);
                }
                let t = &s[start..];
                if let Some(eq) = t.find('=') {
                    let kind = match &t[..eq] {
                        "texthl" | "linehl" | "culhl" | "numhl" => "highlight",
                        "icon" => "file",
                        "file" => "buffer",
                        "name" | "group" => "sign",
                        _ => "",
                    };
                    return of(kind, start + eq + 1);
                }
                of("sign", start)
            }
            "match" => {
                // The group ends at a blank, escaped or not.
                let a = &s[at..];
                let Some(i) = a.find([' ', '\t']) else {
                    return of("highlight", at);
                };
                let rest = a[i..].trim_start_matches([' ', '\t']);
                of(if rest.is_empty() { "highlight" } else { "" }, at)
            }
            "filter" | "global" | "vglobal" => {
                let global = long != "filter";
                let rest = s[at..].strip_prefix('!').map_or(&s[at..], |r| r);
                let from = s.len() - rest.len();
                let from = from + rest.len() - rest.trim_start_matches([' ', '\t']).len();
                let b = s.as_bytes();
                if from >= s.len() {
                    return none(s.len());
                }
                let delim = b[from];
                let bad = {
                    let (mut last, mut i) = (p, p);
                    while i < b.len() {
                        match b[i] {
                            b'\\' if i + 1 < b.len() => i += 2,
                            b' ' | b'\t' => {
                                i += 1;
                                last = i;
                            }
                            _ => i += 1,
                        }
                    }
                    last
                };
                let end = if delim.is_ascii_alphanumeric() || delim == b'_' {
                    if global {
                        return none(bad);
                    }
                    // A word is the pattern.
                    s[from..].find([' ', '\t']).map_or(s.len(), |i| from + i)
                } else if global && matches!(delim, b'\\' | b'"' | b'|') {
                    return none(bad);
                } else {
                    let close = super::cmdline::skip_regexp(s, from + 1, delim);
                    if close >= s.len() {
                        return none(bad);
                    }
                    let mut e = close + 1;
                    while !global && e < s.len() && matches!(b[e], b'g' | b'j' | b'f') {
                        e += 1;
                    }
                    e
                };
                if !global && end >= s.len() {
                    return none(bad);
                }
                Some(Err(
                    end + s[end..].len() - s[end..].trim_start_matches([' ', '\t']).len()
                ))
            }
            _ => None,
        }
    }

    /// `set_context_in_user_cmdarg`: the argument of the user command that starts at `p` of `s`.
    fn user_cmd_context(&self, s: &str, p: usize) -> Result<Ctx, usize> {
        let end = s[p..]
            .find(|c: char| !(c.is_ascii_alphanumeric() || c == '_'))
            .map_or(s.len(), |i| p + i);
        if end >= s.len() {
            return Ok(Ctx {
                kind: "command",
                start: p,
            });
        }
        let super::usercmd::Found::Cmd(uc, _) = self.find_ucmd(&s[p..end]) else {
            return Ok(Ctx { kind: "", start: p });
        };
        let Some(kind) = uc.compl else {
            return Ok(Ctx { kind: "", start: p });
        };
        let bang = s[end..].starts_with('!');
        let arg = end + usize::from(bang);
        let arg = arg + s[arg..].len() - s[arg..].trim_start_matches([' ', '\t']).len();
        if kind == "command" {
            return Err(arg);
        }
        // `EX_ARGSPACE`: the whole argument is the pattern.
        let start = if uc.argt & super::cmdline::ARGSPACE != 0 {
            arg
        } else {
            s[arg..].rfind([' ', '\t']).map_or(arg, |i| arg + i + 1)
        };
        Ok(match (kind, &uc.compl_arg) {
            ("custom" | "customlist", Some(f)) => Ctx {
                kind: intern(format!("{kind},{f}")),
                start: arg,
            },
            _ => Ctx { kind, start },
        })
    }
}

impl Editor {
    /// `set_expand_context` for the command line being typed: what it asks for at the cursor and the pattern (`getcmdcompltype()`,
    /// `getcmdcomplpat()`); none when no command line is typed.
    pub(in crate::editor) fn cmdline_completion(&self) -> Option<(&'static str, String)> {
        use crate::editor::Mode;
        let pos = self.line_pos;
        match &self.mode {
            Mode::Command(s) if self.input_line.is_none() && self.cmdline_type() == Some(':') => {
                let ctx = self.set_cmd_context(&s[..pos.min(s.len())]);
                Some((
                    if ctx.kind == "findfunc" { "" } else { ctx.kind },
                    s[ctx.start.min(s.len())..].to_string(),
                ))
            }
            Mode::Expr(s) => {
                let ctx = self.expression_context("", &s[..pos.min(s.len())], 0);
                Some((ctx.kind, s[ctx.start.min(s.len())..].to_string()))
            }
            Mode::Command(s)
                if self
                    .input_line
                    .as_ref()
                    .is_some_and(|i| i.complete.is_some()) =>
            {
                let (kind, func) = self.input_line.as_ref()?.complete.clone()?;
                let file = matches!(
                    kind,
                    "file" | "dir" | "file_in_path" | "dir_in_path" | "shellcmd" | "shellcmdline"
                );
                let text = &s[..pos.min(s.len())];
                let start = if file {
                    text.rfind([' ', '\t']).map_or(0, |i| i + 1)
                } else {
                    0
                };
                let kind = match func {
                    Some(f) if matches!(kind, "custom" | "customlist") => {
                        intern(format!("{kind},{f}"))
                    }
                    _ => kind,
                };
                Some((kind, s[start..].to_string()))
            }
            Mode::Command(_) | Mode::Search(_) => Some(("", String::new())),
            _ => None,
        }
    }
}
