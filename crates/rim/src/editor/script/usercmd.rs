//! User commands: `:command`, `:delcommand`, `:comclear`, finding a user command by its name and running it.
//!
//! Ported from Neovim's `usercmd.c` (`find_ucmd`, `uc_scan_attr`, `parse_compl_arg`, `uc_add_command`,
//! `ex_command`, `uc_list`, `ex_delcommand`, `uc_check_code`, `uc_split_args`, `uc_mods`, `do_ucmd`) and the
//! parts of `ex_docmd.c` that are only for them (`set_cmd_count`, `set_cmd_dflall_range`). The commands
//! with a Lua callback, `-preview` and `nvim_create_user_command()` are not there (no Lua, no API).

use super::cmdline::{
    self, ARGSPACE, BANG, BUFNAME, COUNT, DFLALL, EXTRA, KEEPSCRIPT, Mods, NEEDARG, NOSPC, RANGE,
    REGSTR, TRLBAR, XFILE, ZEROR,
};
use super::range::AddrType;
use crate::editor::Editor;
use crate::editor::mapping::{K_SNR, MKey, Repl};

/// `command_complete`: the values of `-complete`, in Neovim's order (`EXPAND_*`).
// shortcut: Tab completes the arguments of every kind through `cmdexpand.rs`, except those rim has nothing to list for (`help`, `tag`,
// `lua`, `checkhealth`, `locale`, `syntax`, `mapping`, the runtime directories; see its `generic`), until rim has them
pub(in crate::editor) const COMPLETE: &[&str] = &[
    "arglist",
    "augroup",
    "buffer",
    "checkhealth",
    "color",
    "command",
    "compiler",
    "custom",
    "customlist",
    "diff_buffer",
    "dir",
    "environment",
    "event",
    "expression",
    "file",
    "file_in_path",
    "filetype",
    "filetypecmd",
    "function",
    "help",
    "highlight",
    "history",
    "keymap",
    "locale",
    "lua",
    "mapclear",
    "mapping",
    "menu",
    "messages",
    "syntax",
    "syntime",
    "option",
    "packadd",
    "retab",
    "runtime",
    "shellcmd",
    "shellcmdline",
    "sign",
    "tag",
    "tag_listfiles",
    "user",
    "var",
    "breakpoint",
    "scriptnames",
    "dir_in_path",
];

/// `addr_type_complete`: the values of `-addr`, their short names in the listing.
const ADDR_TYPES: &[(AddrType, &str, &str)] = &[
    (AddrType::Arguments, "arguments", "arg"),
    (AddrType::Lines, "lines", "line"),
    (AddrType::LoadedBuffers, "loaded_buffers", "load"),
    (AddrType::Tabs, "tabs", "tab"),
    (AddrType::Buffers, "buffers", "buf"),
    (AddrType::Windows, "windows", "win"),
    (AddrType::Quickfix, "quickfix", "qf"),
    (AddrType::Other, "other", "?"),
];

/// The values of `-addr`, as Tab completes them.
pub(in crate::editor) const ADDR_NAMES: &[&str] = &[
    "arguments",
    "lines",
    "loaded_buffers",
    "tabs",
    "buffers",
    "windows",
    "quickfix",
    "other",
];

/// The attributes of `:command`, as Tab completes them (`get_user_cmd_flags`).
pub(in crate::editor) const ATTRIBUTES: &[&str] = &[
    "addr",
    "bang",
    "bar",
    "buffer",
    "complete",
    "count",
    "nargs",
    "range",
    "register",
    "keepscript",
];

/// `ucmd_T`.
#[derive(Clone, Debug)]
pub(in crate::editor) struct Ucmd {
    pub name: String,
    /// What the command runs, its key names already replaced (`uc_rep`).
    rep: String,
    pub argt: u32,
    /// The default count or line of `-count=N` and `-range=N` (`uc_def`), -1 without one.
    pub def: i64,
    /// The value of `-complete` (`uc_compl`), and the function of `custom` and `customlist` (`uc_compl_arg`).
    pub compl: Option<&'static str>,
    pub compl_arg: Option<String>,
    pub addr: AddrType,
    /// `uc_desc`: the description of an API command, none when empty.
    desc: Option<String>,
    /// `uc_script_ctx`: the script, which run of it, and the line it was defined on.
    sid: usize,
    seq: usize,
    lnum: usize,
}

/// What `find_ucmd` found for a name.
pub(in crate::editor) enum Found {
    None,
    /// Two commands start with the name (`E464`).
    Ambiguous,
    /// The command, and how many bytes of the name it took (the digits after a full name are its count).
    Cmd(Box<Ucmd>, usize),
}

/// What the command line gave a user command (`exarg_T` as `do_ucmd` reads it).
pub(super) struct UcArgs<'a> {
    pub arg: &'a str,
    pub forceit: bool,
    pub line1: i64,
    pub line2: i64,
    pub addr_count: u32,
    pub reg: Option<char>,
    pub mods: &'a Mods,
    /// `tabpage_index(curtab)`: the number of the current tab page.
    pub tabnr: i64,
}

/// `strtoimax` on the start of `s`: the number and how many bytes it took (0: no digits).
fn strtoimax(s: &str) -> (i64, usize) {
    let b = s.as_bytes();
    let sign = usize::from(matches!(b.first(), Some(b'+' | b'-')));
    let digits = b[sign..].iter().take_while(|c| c.is_ascii_digit()).count();
    if digits == 0 {
        return (0, 0);
    }
    let n = s[sign..sign + digits].parse::<i64>().unwrap_or(i64::MAX);
    (if b[0] == b'-' { -n } else { n }, sign + digits)
}

/// `STRNICMP(attr, name, len) == 0`: `attr` is a prefix of `name`, ignoring case.
pub(in crate::editor) fn is_prefix_of(attr: &str, name: &str) -> bool {
    attr.len() <= name.len() && name.as_bytes()[..attr.len()].eq_ignore_ascii_case(attr.as_bytes())
}

/// `parse_compl_arg`: the kind of `-complete` in `value` (`full`: the rest of the line, as the message shows it), the
/// flags it adds, and the function of `custom` and `customlist`.
pub(in crate::editor) fn parse_compl_arg(
    value: &str,
    full: &str,
    argt: &mut u32,
) -> Result<(&'static str, Option<String>), String> {
    let (kind, arg) = match value.split_once(',') {
        Some((k, a)) => (k, Some(a)),
        None => (value, None),
    };
    let Some(&k) = COMPLETE.iter().find(|&&c| c == kind) else {
        return Err(format!("E180: Invalid complete value: {full}"));
    };
    match k {
        "buffer" => *argt |= BUFNAME,
        "dir" | "file" | "shellcmdline" => *argt |= XFILE,
        _ => {}
    }
    let custom = matches!(k, "custom" | "customlist");
    if !custom && arg.is_some() {
        return Err("E468: Completion argument only allowed for custom completion".into());
    }
    if custom && arg.is_none() {
        return Err("E467: Custom completion requires a function argument".into());
    }
    Ok((k, arg.map(str::to_string)))
}

/// The attributes of `:command` read so far (the locals of `ex_command`).
struct Attrs {
    argt: u32,
    def: i64,
    buffer: bool,
    compl: Option<&'static str>,
    compl_arg: Option<String>,
    addr: AddrType,
    /// The `desc` of `nvim_create_user_command()` (`uc_desc`), none when empty.
    desc: Option<String>,
}

/// `uc_scan_attr`: one attribute, `attr` without its `-`; `full` is the attribute and the rest of the line.
fn uc_scan_attr(attr: &str, full: &str, a: &mut Attrs) -> Result<(), String> {
    if attr.is_empty() {
        return Err("E175: No attribute specified".into());
    }
    if is_prefix_of(attr, "bang") {
        a.argt |= BANG;
    } else if is_prefix_of(attr, "buffer") {
        a.buffer = true;
    } else if is_prefix_of(attr, "register") {
        a.argt |= REGSTR;
    } else if is_prefix_of(attr, "keepscript") {
        a.argt |= KEEPSCRIPT;
    } else if is_prefix_of(attr, "bar") {
        a.argt |= TRLBAR;
    } else {
        let (name, val) = match attr.split_once('=') {
            Some((n, v)) => (n, Some(v)),
            None => (attr, None),
        };
        // The value as C sees it: up to the end of the line.
        let val_full = val.map(|_| &full[name.len() + 1..]);
        let count = |val: &str, a: &mut Attrs| -> Result<bool, String> {
            if a.def >= 0 {
                return Err("E177: Count cannot be specified twice".into());
            }
            let (n, used) = strtoimax(val);
            a.def = n;
            Ok(used == val.len())
        };
        if is_prefix_of(name, "nargs") {
            a.argt |= match val {
                Some("0") => 0,
                Some("1") => EXTRA | NOSPC | NEEDARG,
                Some("*") => EXTRA,
                Some("?") => EXTRA | NOSPC,
                Some("+") => EXTRA | NEEDARG,
                Some("_") => EXTRA | NOSPC | NEEDARG | ARGSPACE,
                _ => return Err("E176: Invalid number of arguments".into()),
            };
        } else if is_prefix_of(name, "range") {
            a.argt |= RANGE;
            if val == Some("%") {
                a.argt |= DFLALL;
            } else if let Some(v) = val {
                let whole = count(v, a)?;
                a.argt |= ZEROR;
                if !whole || v.is_empty() {
                    return Err("E178: Invalid default value for count".into());
                }
            }
            // `-range` counts lines unless `-addr` said otherwise.
            if a.addr == AddrType::None {
                a.addr = AddrType::Lines;
            }
        } else if is_prefix_of(name, "count") {
            a.argt |= COUNT | ZEROR | RANGE;
            if a.addr == AddrType::None {
                a.addr = AddrType::Other;
            }
            if let Some(v) = val
                && !count(v, a)?
            {
                return Err("E178: Invalid default value for count".into());
            }
            a.def = a.def.max(0);
        } else if is_prefix_of(name, "complete") {
            let (Some(v), Some(f)) = (val, val_full) else {
                return Err("E179: Argument required for -complete".into());
            };
            let (k, arg) = parse_compl_arg(v, f, &mut a.argt)?;
            (a.compl, a.compl_arg) = (Some(k), arg);
        } else if is_prefix_of(name, "addr") {
            a.argt |= RANGE;
            let Some(v) = val else {
                return Err("E179: Argument required for -addr".into());
            };
            let Some(&(t, ..)) = ADDR_TYPES.iter().find(|(_, n, _)| *n == v) else {
                return Err(format!("E180: Invalid address type value: {v}"));
            };
            a.addr = t;
            if t != AddrType::Lines {
                a.argt |= ZEROR;
            }
        } else {
            return Err(format!("E181: Invalid attribute: {attr}"));
        }
    }
    Ok(())
}

/// `skiptowhite`.
fn white_at(s: &str) -> usize {
    s.find([' ', '\t']).unwrap_or(s.len())
}

/// `uc_mods`: the command modifiers as text, in Neovim's order, in double quotes when `quote`.
pub(super) fn uc_mods(m: &Mods, tabnr: i64, quote: bool) -> String {
    let mut v: Vec<String> = Vec::new();
    let flags = [
        (m.browse, "browse"),
        (m.confirm, "confirm"),
        (m.hide, "hide"),
        (m.keepalt, "keepalt"),
        (m.keepjumps, "keepjumps"),
        (m.keepmarks, "keepmarks"),
        (m.keeppatterns, "keeppatterns"),
        (m.lockmarks, "lockmarks"),
        (m.noswapfile, "noswapfile"),
        (m.unsilent, "unsilent"),
        (m.noautocmd, "noautocmd"),
        (m.sandbox, "sandbox"),
    ];
    v.extend(
        flags
            .iter()
            .filter(|(on, _)| *on)
            .map(|(_, n)| n.to_string()),
    );
    if m.silent {
        v.push(if m.errsilent { "silent!" } else { "silent" }.into());
    }
    if let Some(n) = m.verbose.filter(|&n| n > 0) {
        v.push(if n - 1 == 1 {
            "verbose".into()
        } else {
            format!("{}verbose", n - 1)
        });
    }
    // `add_win_cmd_modifiers`
    if m.split_all & cmdline::WSP_ABOVE != 0 {
        v.push("aboveleft".into());
    }
    if m.split_all & cmdline::WSP_BELOW != 0 {
        v.push("belowright".into());
    }
    if m.split_all & cmdline::WSP_BOT != 0 {
        v.push("botright".into());
    }
    if let Some(t) = m.tab.filter(|&t| t > 0) {
        // For compatibility, don't add a tabpage number if it is the same as the default number for :tab.
        v.push(if t - 1 == tabnr {
            "tab".into()
        } else {
            format!("{}tab", t - 1)
        });
    }
    if m.split_all & cmdline::WSP_TOP != 0 {
        v.push("topleft".into());
    }
    if m.vertical {
        v.push("vertical".into());
    }
    if m.horizontal {
        v.push("horizontal".into());
    }
    let s = v.join(" ");
    if quote { format!("\"{s}\"") } else { s }
}

/// `uc_split_args` for `<f-args>`: the words of `arg` as String constants separated by commas; a backslash before a
/// blank or a backslash takes it literally.
fn uc_split_args(arg: &str) -> String {
    let b = arg.as_bytes();
    let white = |c: Option<&u8>| matches!(c, Some(b' ' | b'\t'));
    let mut out = String::from("\"");
    let mut p = 0;
    while p < b.len() {
        if b[p] == b'\\' && b.get(p + 1) == Some(&b'\\') {
            out.push_str("\\\\");
            p += 2;
        } else if b[p] == b'\\' && white(b.get(p + 1)) {
            out.push(b[p + 1] as char);
            p += 2;
        } else if b[p] == b'\\' || b[p] == b'"' {
            out.push('\\');
            out.push(b[p] as char);
            p += 1;
        } else if white(b.get(p)) {
            while white(b.get(p)) {
                p += 1;
            }
            if p >= b.len() {
                break;
            }
            out.push_str("\", \"");
        } else {
            let c = arg[p..].chars().next().unwrap_or(' ');
            out.push(c);
            p += c.len_utf8();
        }
    }
    out.push('"');
    out
}

/// `uc_check_code`: what the `<...>` `code` (with its brackets) of a user command becomes, none when it is no code.
fn uc_check_code(code: &str, uc: &Ucmd, ea: &UcArgs, split: &mut Option<String>) -> Option<String> {
    let mut inner = &code[1..code.len() - 1];
    let mut quote = 0;
    let b = inner.as_bytes();
    if b.len() >= 2 && matches!(b[0], b'q' | b'Q' | b'f' | b'F') && b[1] == b'-' {
        quote = if matches!(b[0], b'q' | b'Q') { 1 } else { 2 };
        inner = &inner[2..];
    }
    let is = |n: &str| !inner.is_empty() && inner.eq_ignore_ascii_case(n);
    let quoted = |s: String, q: char| if quote != 0 { format!("{q}{s}{q}") } else { s };
    if is("args") {
        if ea.arg.is_empty() {
            return Some(if quote == 1 {
                "''".into()
            } else {
                String::new()
            });
        }
        // A command with a single argument does not split it (`:Cmd %` with `%` holding blanks).
        if uc.argt & NOSPC != 0 && quote == 2 {
            quote = 1;
        }
        return Some(match quote {
            0 => ea.arg.to_string(),
            1 => {
                let mut s = String::from("\"");
                for c in ea.arg.chars() {
                    if c == '\\' || c == '"' {
                        s.push('\\');
                    }
                    s.push(c);
                }
                s.push('"');
                s
            }
            _ => split.get_or_insert_with(|| uc_split_args(ea.arg)).clone(),
        });
    }
    if is("bang") {
        return Some(quoted(
            if ea.forceit {
                "!".into()
            } else {
                String::new()
            },
            '"',
        ));
    }
    let num = if is("line1") {
        Some(ea.line1)
    } else if is("line2") {
        Some(ea.line2)
    } else if is("range") {
        Some(i64::from(ea.addr_count))
    } else if is("count") {
        Some(if ea.addr_count > 0 { ea.line2 } else { uc.def })
    } else {
        None
    };
    if let Some(n) = num {
        return Some(quoted(n.to_string(), '"'));
    }
    if is("lt") {
        return Some("<".into());
    }
    if is("reg") || is("register") {
        return Some(quoted(ea.reg.map(String::from).unwrap_or_default(), '\''));
    }
    if is("mods") {
        return Some(uc_mods(ea.mods, ea.tabnr, quote != 0));
    }
    None
}

/// `do_ucmd`: the text of `uc` with its `<...>` codes replaced by what the command line gave.
fn uc_expand(uc: &Ucmd, ea: &UcArgs) -> String {
    let mut out = String::new();
    let mut split = None;
    let mut p = uc.rep.as_str();
    while let Some(start) = p.find('<')
        && let Some(close) = p[start + 1..].find('>')
    {
        let end = start + 1 + close + 1;
        out.push_str(&p[..start]);
        match uc_check_code(&p[start..end], uc, ea, &mut split) {
            Some(s) => {
                out.push_str(&s);
                p = &p[end..];
            }
            // No code: the `<` is copied and the search goes on after it.
            None => {
                out.push('<');
                p = &p[start + 1..];
            }
        }
    }
    out.push_str(p);
    out
}

impl Editor {
    /// `find_ucmd`: the user command `name` (a run of letters and digits) names; the ones of the buffer come first.
    pub(in crate::editor) fn find_ucmd(&self, name: &str) -> Found {
        let cmd = name.as_bytes();
        let len = cmd.len();
        let (mut found, mut possible, mut amb_local) = (false, false, false);
        let mut hit: Option<(&Ucmd, usize)> = None;
        for (global, gap) in [(false, self.ucmd_table()), (true, &self.ucmds)] {
            let mut full = false;
            for uc in gap {
                let np = uc.name.as_bytes();
                // The C loop also steps past the first char that differs.
                let (mut k, mut ni) = (0, 0);
                while k < len && ni < np.len() {
                    let same = cmd[k] == np[ni];
                    ni += 1;
                    if !same {
                        break;
                    }
                    k += 1;
                }
                let np_end = ni >= np.len();
                if !(k == len || (np_end && cmd[k].is_ascii_digit())) {
                    continue;
                }
                // A second match is ambiguous, unless the first was a buffer command and this a full global one.
                if k == len && found && !np_end {
                    if global {
                        return Found::Ambiguous;
                    }
                    amb_local = true;
                }
                if !found || (k == len && np_end) {
                    // A match up to a digit: a command with the digit in its name would be taken instead.
                    if k == len {
                        found = true;
                    } else {
                        possible = true;
                    }
                    hit = Some((uc, k));
                    if k == len && np_end {
                        amb_local = false;
                        full = true;
                        break;
                    }
                }
            }
            if full {
                break;
            }
        }
        if amb_local {
            return Found::Ambiguous;
        }
        match hit {
            Some((uc, k)) if found || possible => Found::Cmd(Box::new(uc.clone()), k),
            _ => Found::None,
        }
    }

    /// The commands of the buffer the user commands are looked up in (`prevwin_curwin()->w_buffer`): in the
    /// command-line window the one of the window it was opened from.
    fn ucmd_table(&self) -> &Vec<Ucmd> {
        // `is_in_cmdwin`: no command line is being typed.
        let prev = self
            .prevwin
            .filter(|_| self.in_cmdwin_buf() && self.cmdline_type().is_none());
        let buf = prev
            .and_then(|w| self.windows.iter().find(|x| x.id == w))
            .map(|w| w.buf);
        buf.and_then(|b| self.buffer(b))
            .map_or(&self.buf.ucmds, |b| &b.ucmds)
    }

    /// `cmd_exists` for a name that is no command of Neovim's table: 2 for a user command written in full, 1 for an
    /// abbreviation, 3 when ambiguous, 0 otherwise.
    pub(super) fn ucmd_exists(&self, name: &str) -> i64 {
        if !name.starts_with(|c: char| c.is_ascii_uppercase()) {
            return 0;
        }
        let run = name.bytes().take_while(u8::is_ascii_alphanumeric).count();
        match self.find_ucmd(&name[..run]) {
            Found::Ambiguous => 3,
            Found::Cmd(uc, k) if name[k..].trim_start_matches([' ', '\t']).is_empty() => {
                if uc.name.len() == k { 2 } else { 1 }
            }
            _ => 0,
        }
    }

    /// The names of the user commands, the ones of the buffer first, a global one hidden by one of the buffer left out
    /// (`get_user_commands`).
    pub(in crate::editor) fn ucmd_names(&self) -> Vec<String> {
        let local = self.ucmd_table();
        local
            .iter()
            .map(|u| u.name.clone())
            .chain(
                self.ucmds
                    .iter()
                    .filter(|u| !local.iter().any(|l| l.name == u.name))
                    .map(|u| u.name.clone()),
            )
            .collect()
    }

    /// `ex_command`: `:command[!] [{attr}...] {name} {rep}` defines a command, `:command [{prefix}]` lists them.
    pub(super) fn ex_command(&mut self, arg: &str, forceit: bool) {
        if let Err(e) = self.ex_command_inner(arg, forceit) {
            self.error(e);
        }
    }

    fn ex_command_inner(&mut self, arg: &str, forceit: bool) -> Result<(), String> {
        let mut a = Attrs {
            argt: 0,
            def: -1,
            buffer: false,
            compl: None,
            compl_arg: None,
            addr: AddrType::None,
            desc: None,
        };
        let has_attr = arg.starts_with('-');
        let mut p = arg;
        while let Some(rest) = p.strip_prefix('-') {
            let end = white_at(rest);
            uc_scan_attr(&rest[..end], rest, &mut a)?;
            p = cmdline::skipwhite(&rest[end..]);
        }
        // `uc_validate_name`
        let name_len = if p.starts_with(|c: char| c.is_ascii_alphabetic()) {
            p.bytes().take_while(u8::is_ascii_alphanumeric).count()
        } else {
            0
        };
        let after = p.as_bytes().get(name_len).copied();
        if !cmdline::ends_excmd(after) && !matches!(after, Some(b' ' | b'\t')) {
            return Err("E182: Invalid command name".into());
        }
        let name = &p[..name_len];
        let rep = cmdline::skipwhite(&p[name_len..]);
        if !has_attr && cmdline::ends_excmd(rep.as_bytes().first().copied()) {
            self.uc_list(name);
            return Ok(());
        }
        if !name.starts_with(|c: char| c.is_ascii_uppercase()) {
            return Err("E183: User defined commands must start with an uppercase letter".into());
        }
        if name_len <= 4 && "Next".starts_with(name) {
            return Err("E841: Reserved name, cannot be used for user defined command".into());
        }
        if a.compl.is_some() && a.argt & EXTRA == 0 {
            return Err("E1208: -complete used without allowing arguments".into());
        }
        // The name of `E174` is the C string that starts at it: the rest of the line comes with it.
        self.uc_add_command(name, rep, p, a, forceit, None)
    }

    /// `uc_add_command`: puts the command in the table of the buffer (`buf`, the current one by default) or the global
    /// one, in the order of the names.
    fn uc_add_command(
        &mut self,
        name: &str,
        rep: &str,
        name_line: &str,
        a: Attrs,
        force: bool,
        buf: Option<usize>,
    ) -> Result<(), String> {
        let (keys, _) = self.replace_termcodes(
            rep,
            Repl {
                do_lt: false,
                from_part: false,
                special: true,
                no_simplify: false,
            },
        )?;
        // The text runs as a command line: a key that is a char is that char, `<SNR>` stays the text that names a script.
        let rep: String = keys
            .iter()
            .map(|&k| {
                if k.code == K_SNR {
                    "<SNR>".to_string()
                } else {
                    crate::editor::getchar::mkey_char(k)
                        .map_or_else(|| k.display(false, false), String::from)
                }
            })
            .collect();
        let (sid, lnum) = self.current_sctx();
        let seq = self.scripts.cur_seq;
        let uc = Ucmd {
            name: name.to_string(),
            rep,
            argt: a.argt,
            def: a.def,
            compl: a.compl,
            compl_arg: a.compl_arg,
            addr: a.addr,
            desc: a.desc,
            sid,
            seq,
            lnum,
        };
        let id = buf.unwrap_or(self.buf.id);
        let gap = if a.buffer {
            &mut self
                .buffer_mut(id)
                .expect("the caller found the buffer")
                .ucmds
        } else {
            &mut self.ucmds
        };
        match gap.binary_search_by(|u| u.name.as_str().cmp(name)) {
            Ok(i) => {
                // Replaced with `!`, or by sourcing the same script again, but only once.
                if !force && (gap[i].sid != sid || gap[i].seq == seq) {
                    return Err(format!(
                        "E174: Command already exists: add ! to replace it: {name_line}"
                    ));
                }
                gap[i] = uc;
            }
            Err(i) => gap.insert(i, uc),
        }
        Ok(())
    }

    /// `uc_list`: the commands that start with `name`, the ones of the buffer first.
    fn uc_list(&mut self, name: &str) {
        let verbose = self.buf.opts.verbose > 0;
        let names = if verbose {
            self.script_names()
        } else {
            Default::default()
        };
        let columns = self.cols;
        let mut rows: Vec<String> = Vec::new();
        for (local, gap) in [(true, self.ucmd_table()), (false, &self.ucmds)] {
            for uc in gap
                .iter()
                .filter(|u| u.name.starts_with(name) && !self.message_filtered(&u.name))
            {
                if rows.is_empty() {
                    rows.push("    Name              Args Address Complete    Definition".into());
                }
                let a = uc.argt;
                let mut flags = String::new();
                for (on, c) in [
                    (a & BANG != 0, '!'),
                    (a & REGSTR != 0, '"'),
                    (local, 'b'),
                    (a & TRLBAR != 0, '|'),
                ] {
                    if on {
                        flags.push(c);
                    }
                }
                let mut row = format!("{flags:4}{}", uc.name);
                let mut len = uc.name.len() + 4;
                if len < 21 {
                    row.push_str(&" ".repeat(21 - len));
                    len = 21;
                }
                row.push(' ');
                len += 1;
                let over = len as i64 - 22;
                let mut buf = String::new();
                let pad = |buf: &mut String, to: i64| loop {
                    buf.push(' ');
                    if buf.len() as i64 >= to - over {
                        break;
                    }
                };
                buf.push(match a & (EXTRA | NOSPC | NEEDARG | ARGSPACE) {
                    0 => '0',
                    EXTRA => '*',
                    x if x == EXTRA | NOSPC => '?',
                    x if x == EXTRA | NEEDARG => '+',
                    x if x & ARGSPACE != 0 => '_',
                    _ => '1',
                });
                pad(&mut buf, 5);
                if a & (RANGE | COUNT) != 0 {
                    if a & COUNT != 0 {
                        buf.push_str(&format!("{}c", uc.def));
                    } else if a & DFLALL != 0 {
                        buf.push('%');
                    } else if uc.def >= 0 {
                        buf.push_str(&uc.def.to_string());
                    } else {
                        buf.push('.');
                    }
                }
                pad(&mut buf, 8);
                if let Some((.., short)) = ADDR_TYPES
                    .iter()
                    .find(|(t, ..)| *t != AddrType::Lines && *t == uc.addr)
                {
                    buf.push_str(short);
                }
                pad(&mut buf, 13);
                if let Some(c) = uc.compl {
                    buf.push_str(c);
                }
                pad(&mut buf, 25);
                row.push_str(&buf);
                row.push_str(&outtrans_special(
                    &uc.rep,
                    if name.is_empty() {
                        columns as i64 - 47
                    } else {
                        0
                    },
                ));
                if verbose && uc.sid != 0 {
                    let file = names
                        .get(&uc.sid)
                        .cloned()
                        .unwrap_or_else(|| format!("anonymous :source (script id {})", uc.sid));
                    row.push_str(&format!(
                        "\n\tLast set from {file}{}",
                        if uc.lnum > 0 {
                            format!(" line {}", uc.lnum)
                        } else {
                            String::new()
                        }
                    ));
                }
                rows.push(row);
            }
        }
        if rows.is_empty() {
            self.info("No user-defined commands found");
        } else {
            self.info_rows_each_after_nl(rows);
        }
    }

    /// `ex_delcommand`: `:delcommand [-buffer] {name}`.
    pub(super) fn ex_delcommand(&mut self, arg: &str) {
        let (buffer_only, name) = match arg.strip_prefix("-buffer") {
            Some(r) if r.starts_with([' ', '\t']) => (true, cmdline::skipwhite(r)),
            _ => (false, arg),
        };
        if let Ok(i) = self
            .buf
            .ucmds
            .binary_search_by(|u| u.name.as_str().cmp(name))
        {
            self.buf.ucmds.remove(i);
        } else if let Some(i) = self
            .ucmds
            .binary_search_by(|u| u.name.as_str().cmp(name))
            .ok()
            .filter(|_| !buffer_only)
        {
            self.ucmds.remove(i);
        } else if buffer_only {
            self.error(format!(
                "E1237: No such user-defined command in current buffer: {name}"
            ));
        } else {
            self.error(format!("E184: No such user-defined command: {name}"));
        }
    }

    /// `ex_comclear`: the global commands and the ones of the current buffer go.
    pub(super) fn ex_comclear(&mut self) {
        self.ucmds.clear();
        self.buf.ucmds.clear();
    }

    /// `do_ucmd`: runs the user command with what the command line gave, in the script that defined it unless it has
    /// `-keepscript`.
    pub(super) fn do_ucmd(&mut self, uc: &Ucmd, ea: &UcArgs) {
        let text = uc_expand(uc, ea);
        let saved =
            (uc.argt & KEEPSCRIPT == 0).then(|| std::mem::replace(&mut self.scripts.cur, uc.sid));
        // The lines that follow (a block the command opens) come from where the command line did: a file or a function.
        let sourcing = self
            .scripts
            .readers
            .last()
            .is_some_and(|r| !matches!(r.base, super::docmd::ReaderBase::None));
        if !self.do_cmdline(Some(text), sourcing, false, true) {
            self.scripts.quitting = true;
        }
        if let Some(cur) = saved {
            self.scripts.cur = cur;
        }
    }

    /// `set_cmd_dflall_range`: the range of a `-range=%` command given none.
    pub(super) fn dflall_range(&self, t: AddrType) -> (i64, i64) {
        match t {
            AddrType::Lines | AddrType::Other => (1, self.line_count() as i64),
            AddrType::Buffers | AddrType::LoadedBuffers => self.buffer_bounds(t),
            AddrType::Arguments if self.alist().is_empty() => (0, 0),
            AddrType::QuickfixValid => (1, self.addr_context(t).1.max(1)),
            _ => (1, self.addr_context(t).1),
        }
    }
}

/// `msg_outtrans_special` of the text of a command: keys in their `<>` form, a blank at either end as `<Space>`;
/// with a `maxlen` above zero, what fits in fewer cells.
fn outtrans_special(rep: &str, maxlen: i64) -> String {
    let keys: Vec<MKey> = rep
        .chars()
        .map(|c| crate::editor::getchar::char_mkey(c).unwrap_or(MKey::ch(c)))
        .collect();
    let space = MKey::ch(' ');
    let mut out = String::new();
    let mut width = 0i64;
    for (i, k) in keys.iter().enumerate() {
        let text = if *k == space && (i == 0 || i + 1 == keys.len()) {
            "<Space>".to_string()
        } else {
            k.display(false, false)
        };
        let w = unicode_width::UnicodeWidthStr::width(text.as_str()) as i64;
        if maxlen > 0 && width + w >= maxlen {
            break;
        }
        out.push_str(&text);
        width += w;
    }
    out
}

// ---- the API: `nvim_create_user_command()` and its relatives (`api/command.c`) -----------------

use super::value::{DictMap, Value};

/// `api_typename` of a value, as `Invalid 'key': expected X, got Y` names it.
pub(in crate::editor) fn api_type(v: &Value) -> &'static str {
    match v {
        Value::Int(_) => "Integer",
        Value::Float(_) => "Float",
        Value::Str(_) => "String",
        Value::List(_) => "Array",
        Value::Dict(_) => "Dict",
        Value::Bool(_) => "Boolean",
        Value::None => "nil",
        _ => "Object",
    }
}

/// An error of an API function called from Vimscript (`E5555`); the function returns nothing.
pub(in crate::editor) fn api_err(e: &mut Editor, m: impl std::fmt::Display) -> Value {
    e.error(format!("E5555: API call: {m}"));
    // `api_wrapper` leaves the Number 0 the call returns.
    Value::Int(0)
}

/// The keys of a `Dict(...)` argument (`api_dict_to_keydict`): an unknown key is an error.
pub(in crate::editor) fn keydict(d: &Value, keys: &[&str]) -> Result<Vec<(String, Value)>, String> {
    // `vim_to_object`: an empty List is an empty Dict (`api_dict_to_keydict` takes an empty Array).
    let Value::Dict(d) = d else {
        return match d {
            Value::List(l) if l.borrow().is_empty() => Ok(Vec::new()),
            _ => Err(String::new()),
        };
    };
    let items: Vec<(String, Value)> = d
        .borrow()
        .iter()
        .map(|(k, v)| (k.to_string(), v.clone()))
        .collect();
    if let Some((k, _)) = items.iter().find(|(k, _)| !keys.contains(&k.as_str())) {
        return Err(format!("Invalid key: '{k}'"));
    }
    Ok(items)
}

/// A `Boolean` key of a keydict: a Boolean, or a Number taken as true when not zero.
pub(in crate::editor) fn api_bool(k: &str, v: &Value) -> Result<bool, String> {
    match v {
        Value::Bool(b) => Ok(*b),
        Value::Int(n) => Ok(*n != 0),
        Value::None => Ok(false),
        _ => Err(format!("Invalid '{k}': expected boolean")),
    }
}

/// The `Buffer` argument, checked as the API checks its arguments, before the call.
fn api_handle(v: &Value, fname: &str) -> Result<i64, String> {
    match v {
        Value::Int(n) => Ok(*n),
        _ => Err(format!(
            "Wrong type for argument 1 when calling {fname}, expecting Buffer"
        )),
    }
}

/// `find_buffer_by_handle`: 0 is the current buffer.
pub(in crate::editor) fn find_buffer(e: &Editor, n: i64) -> Result<usize, String> {
    let id = if n == 0 {
        e.buf.id
    } else {
        usize::try_from(n).unwrap_or(0)
    };
    e.buffer(id)
        .map(|b| b.id)
        .ok_or_else(|| format!("Invalid buffer id: {n}"))
}

/// `VALIDATE_S`: the name, and the text after it when there is one.
pub(in crate::editor) fn invalid(what: &str, s: &str) -> String {
    if s.is_empty() {
        format!("Invalid {what}")
    } else {
        format!("Invalid {what}: '{s}'")
    }
}

impl Editor {
    /// `create_user_command`: what `nvim_create_user_command()` and `nvim_buf_create_user_command()` share; `Err` is the
    /// text of the API error (empty: the message was given).
    fn create_user_command(
        &mut self,
        name: &Value,
        cmd: &Value,
        opts: &Value,
        handle: Option<i64>,
        fname: &str,
        first: usize,
    ) -> Result<(), String> {
        let Value::Str(name) = name else {
            return Err(format!(
                "Wrong type for argument {first} when calling {fname}, expecting String"
            ));
        };
        let opts = keydict(opts, &["addr", "bang", "bar", "complete", "count", "desc", "force", "keepscript", "nargs", "preview", "range", "register"]).map_err(|m| {
            if m.is_empty() { format!("Wrong type for argument {} when calling {fname}, expecting Dict(user_command) *", first + 2) } else { m }
        })?;
        let buf = handle.map(|n| find_buffer(self, n)).transpose()?;
        let get = |k: &str| opts.iter().find(|(n, _)| n == k).map(|(_, v)| v.clone());
        let name = name.to_string();
        let valid_len = if name.starts_with(|c: char| c.is_ascii_alphabetic()) {
            name.bytes().take_while(u8::is_ascii_alphanumeric).count()
        } else {
            0
        };
        if valid_len != name.len() {
            return Err(invalid("command name", &name));
        }
        if name.starts_with(|c: char| c.is_lowercase()) {
            return Err(invalid("command name (must start with uppercase)", &name));
        }
        if get("range").is_some() && get("count").is_some() {
            return Err("Cannot use both 'range' and 'count'".into());
        }
        let mut a = Attrs {
            argt: 0,
            def: -1,
            buffer: buf.is_some(),
            compl: None,
            compl_arg: None,
            addr: AddrType::None,
            desc: None,
        };
        match get("nargs") {
            Some(Value::Int(0)) | None => {}
            Some(Value::Int(1)) => a.argt |= EXTRA | NOSPC | NEEDARG,
            Some(Value::Int(n)) => return Err(format!("Invalid 'nargs': {n}")),
            Some(Value::Str(s)) => {
                a.argt |= match s.as_ref() {
                    "*" => EXTRA,
                    "?" => EXTRA | NOSPC,
                    "+" => EXTRA | NEEDARG,
                    "_" => EXTRA | NOSPC | NEEDARG | ARGSPACE,
                    _ => return Err(invalid("'nargs'", &s)),
                }
            }
            Some(_) => return Err(invalid("'nargs'", "")),
        }
        if get("complete").is_some() && a.argt == 0 {
            return Err("'complete' used without 'nargs'".into());
        }
        match get("range") {
            None | Some(Value::Bool(false)) => {}
            Some(Value::Bool(true)) => (a.argt, a.addr) = (a.argt | RANGE, AddrType::Lines),
            Some(Value::Str(s)) if s.as_ref() == "%" => {
                (a.argt, a.addr) = (a.argt | RANGE | DFLALL, AddrType::Lines)
            }
            Some(Value::Int(n)) => {
                (a.argt, a.def, a.addr) = (a.argt | RANGE | ZEROR, n, AddrType::Lines)
            }
            Some(_) => return Err(invalid("'range'", "")),
        }
        match get("count") {
            None | Some(Value::Bool(false)) => {}
            Some(Value::Bool(true)) => {
                (a.argt, a.addr, a.def) = (a.argt | COUNT | ZEROR | RANGE, AddrType::Other, 0)
            }
            Some(Value::Int(n)) => {
                (a.argt, a.addr, a.def) = (a.argt | COUNT | ZEROR | RANGE, AddrType::Other, n)
            }
            Some(_) => return Err(invalid("'count'", "")),
        }
        if let Some(v) = get("addr") {
            let Value::Str(s) = &v else {
                return Err(format!(
                    "Invalid 'addr': expected String, got {}",
                    api_type(&v)
                ));
            };
            let Some(&(t, ..)) = ADDR_TYPES.iter().find(|(_, n, _)| *n == s.as_ref()) else {
                self.error(format!("E180: Invalid address type value: {s}"));
                return Err(invalid("'addr'", s));
            };
            a.argt |= RANGE;
            a.addr = t;
            if t != AddrType::Lines {
                a.argt |= ZEROR;
            }
        }
        for (k, flag) in [
            ("bang", BANG),
            ("bar", TRLBAR),
            ("register", REGSTR),
            ("keepscript", KEEPSCRIPT),
        ] {
            if let Some(v) = get(k)
                && api_bool(k, &v)?
            {
                a.argt |= flag;
            }
        }
        let force = get("force").map_or(Ok(true), |v| api_bool("force", &v))?;
        match get("desc") {
            None => {}
            Some(Value::Str(s)) => a.desc = (!s.is_empty()).then(|| s.to_string()),
            Some(v) => {
                return Err(format!(
                    "Invalid 'desc': expected String, got {}",
                    api_type(&v)
                ));
            }
        }
        match get("complete") {
            None => {}
            Some(Value::Str(s)) => match parse_compl_arg(&s, &s, &mut a.argt) {
                Ok((k, arg)) => (a.compl, a.compl_arg) = (Some(k), arg),
                Err(m) => {
                    self.error(m);
                    return Err(invalid("'complete'", &s));
                }
            },
            // A Lua function is the other kind it takes.
            Some(_) => return Err("Invalid 'complete': expected Function or String".into()),
        }
        if let Some(v) = get("preview") {
            return Err(format!(
                "Invalid 'preview': expected Function, got {}",
                api_type(&v)
            ));
        }
        let Value::Str(rep) = cmd else {
            return Err("Invalid 'command': expected Function or String".into());
        };
        if let Err(m) = self.uc_add_command(&name, rep, &name, a, force, buf) {
            self.error(m);
            return Err("Failed to create user command".into());
        }
        Ok(())
    }

    /// `commands_array`: the commands of a table as `nvim_get_commands()` gives them.
    fn commands_array(gap: &[Ucmd]) -> Value {
        let s = |t: &str| Value::Str(t.into());
        let opt = |t: Option<String>| t.map_or(Value::None, |t| Value::Str(t.as_str().into()));
        let mut rv = DictMap::new();
        for uc in gap {
            let a = uc.argt;
            let mut d = DictMap::new();
            let nargs = match a & (EXTRA | NOSPC | NEEDARG | ARGSPACE) {
                0 => "0",
                EXTRA => "*",
                x if x == EXTRA | NOSPC => "?",
                x if x == EXTRA | NEEDARG => "+",
                x if x & ARGSPACE != 0 => "_",
                _ => "1",
            };
            let count = (a & COUNT != 0).then(|| {
                if uc.def >= 0 {
                    uc.def.to_string()
                } else {
                    "0".into()
                }
            });
            let range = (a & RANGE != 0).then(|| {
                if a & DFLALL != 0 {
                    "%".to_string()
                } else if uc.def >= 0 {
                    uc.def.to_string()
                } else {
                    ".".into()
                }
            });
            let addr = ADDR_TYPES
                .iter()
                .find(|(t, ..)| *t != AddrType::Lines && *t == uc.addr)
                .map(|(_, n, _)| n.to_string());
            let items = [
                ("name", s(&uc.name)),
                ("definition", s(&uc.rep)),
                ("desc", s(uc.desc.as_deref().unwrap_or(""))),
                ("script_id", Value::Int(uc.sid as i64)),
                ("bang", Value::Bool(a & BANG != 0)),
                ("bar", Value::Bool(a & TRLBAR != 0)),
                ("register", Value::Bool(a & REGSTR != 0)),
                ("keepscript", Value::Bool(a & KEEPSCRIPT != 0)),
                ("nargs", s(nargs)),
                ("complete", opt(uc.compl.map(String::from))),
                ("complete_arg", opt(uc.compl_arg.clone())),
                ("count", opt(count)),
                ("range", opt(range)),
                ("addr", opt(addr)),
            ];
            for (k, v) in items {
                d.insert(k.into(), v);
            }
            rv.insert(uc.name.as_str().into(), Value::dict(d));
        }
        Value::dict(rv)
    }
}

/// `nvim_create_user_command({name}, {command}, {opts})`.
pub(in crate::editor) fn f_nvim_create_user_command(e: &mut Editor, a: &[Value]) -> Value {
    match e.create_user_command(&a[0], &a[1], &a[2], None, "nvim_create_user_command", 1) {
        Err(m) if !m.is_empty() => api_err(e, m),
        _ => Value::None,
    }
}

/// `nvim_buf_create_user_command({buffer}, {name}, {command}, {opts})`.
pub(in crate::editor) fn f_nvim_buf_create_user_command(e: &mut Editor, a: &[Value]) -> Value {
    let n = match api_handle(&a[0], "nvim_buf_create_user_command") {
        Ok(n) => n,
        Err(m) => return api_err(e, m),
    };
    match e.create_user_command(
        &a[1],
        &a[2],
        &a[3],
        Some(n),
        "nvim_buf_create_user_command",
        2,
    ) {
        Err(m) if !m.is_empty() => api_err(e, m),
        _ => Value::None,
    }
}

/// `nvim_buf_del_user_command` for a table: the command named exactly `name` goes.
fn del_user_command(
    e: &mut Editor,
    buf: Option<usize>,
    name: &Value,
    fname: &str,
    argn: usize,
) -> Value {
    let Value::Str(name) = name else {
        return api_err(
            e,
            format!("Wrong type for argument {argn} when calling {fname}, expecting String"),
        );
    };
    let gap = match buf {
        Some(id) => &mut e.buffer_mut(id).expect("found by find_buffer").ucmds,
        None => &mut e.ucmds,
    };
    match gap.iter().position(|u| u.name == name.as_ref()) {
        Some(i) => {
            gap.remove(i);
            Value::None
        }
        None => api_err(e, format!("Invalid command (not found): {name}")),
    }
}

/// `nvim_del_user_command({name})`: a global command.
pub(in crate::editor) fn f_nvim_del_user_command(e: &mut Editor, a: &[Value]) -> Value {
    del_user_command(e, None, &a[0], "nvim_del_user_command", 1)
}

/// `nvim_buf_del_user_command({buffer}, {name})`.
pub(in crate::editor) fn f_nvim_buf_del_user_command(e: &mut Editor, a: &[Value]) -> Value {
    let n = match api_handle(&a[0], "nvim_buf_del_user_command") {
        Ok(n) => n,
        Err(m) => return api_err(e, m),
    };
    if !matches!(a[1], Value::Str(_)) {
        return api_err(
            e,
            "Wrong type for argument 2 when calling nvim_buf_del_user_command, expecting String",
        );
    }
    match find_buffer(e, n) {
        Ok(id) => del_user_command(e, Some(id), &a[1], "nvim_buf_del_user_command", 2),
        Err(m) => api_err(e, m),
    }
}

/// The `builtin` key of `Dict(get_commands)`.
fn get_commands_builtin(opts: &Value, fname: &str, argn: usize) -> Result<bool, String> {
    let items = keydict(opts, &["builtin"]).map_err(|m| if m.is_empty() { format!("Wrong type for argument {argn} when calling {fname}, expecting Dict(get_commands) *") } else { m })?;
    items.first().map_or(Ok(false), |(k, v)| api_bool(k, v))
}

/// `nvim_get_commands({opts})`: the global user commands.
pub(in crate::editor) fn f_nvim_get_commands(e: &mut Editor, a: &[Value]) -> Value {
    match get_commands_builtin(&a[0], "nvim_get_commands", 1) {
        Ok(true) => api_err(e, "builtin=true not implemented"),
        Ok(false) => Editor::commands_array(&e.ucmds),
        Err(m) => api_err(e, m),
    }
}

/// `nvim_buf_get_commands({buffer}, {opts})`: the commands of the buffer; nothing with `builtin`.
pub(in crate::editor) fn f_nvim_buf_get_commands(e: &mut Editor, a: &[Value]) -> Value {
    let n = match api_handle(&a[0], "nvim_buf_get_commands") {
        Ok(n) => n,
        Err(m) => return api_err(e, m),
    };
    let builtin = match get_commands_builtin(&a[1], "nvim_buf_get_commands", 2) {
        Ok(b) => b,
        Err(m) => return api_err(e, m),
    };
    let id = match find_buffer(e, n) {
        Ok(id) => id,
        Err(m) => return api_err(e, m),
    };
    if builtin {
        return Value::dict(DictMap::new());
    }
    Editor::commands_array(&e.buffer(id).expect("found by find_buffer").ucmds)
}

/// `fullcommand({name})`: the full name of the command `find_ex_command` finds, user commands included.
pub(in crate::editor) fn f_fullcommand(e: &mut Editor, a: &[Value]) -> Value {
    let s = e.tv_str(&a[0]);
    let name = super::cmdline::skip_range(s.trim_start_matches(':'));
    let cmd = if name.starts_with(['2', '3']) {
        &name[1..]
    } else {
        name
    };
    let found = if super::cmdline::one_letter_k(cmd) {
        Some("k".to_string())
    } else if super::cmdline::one_letter_s(cmd) {
        Some("substitute".to_string())
    } else {
        let mut end = cmd
            .find(|c: char| !c.is_ascii_alphabetic())
            .unwrap_or(cmd.len());
        if cmd.starts_with("py") {
            end += cmd[end..]
                .find(|c: char| !c.is_ascii_alphanumeric())
                .unwrap_or(cmd.len() - end);
        }
        if end == 0 && cmd.starts_with(['@', '!', '=', '>', '<', '&', '~', '#']) {
            end = 1;
        }
        let word = &cmd[..end];
        let word = if super::cmdline::delete_flag(word).is_some() {
            &word[..end - 1]
        } else {
            word
        };
        match super::cmdline::find_command(word) {
            Some(n) => Some(n.to_string()),
            None if cmd.starts_with(|c: char| c.is_ascii_uppercase()) => match e.find_ucmd(
                &cmd[..cmd
                    .find(|c: char| !c.is_ascii_alphanumeric())
                    .unwrap_or(cmd.len())],
            ) {
                Found::Cmd(uc, _) => Some(uc.name),
                _ => None,
            },
            None => None,
        }
    };
    found.map_or(Value::Str("".into()), |n| Value::Str(n.as_str().into()))
}
