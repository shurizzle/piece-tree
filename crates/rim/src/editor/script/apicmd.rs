//! `nvim_parse_cmd()` and `nvim_cmd()` of `api/command.c`, over `parse_cmdline` of `ex_docmd.c`.

use super::cmdline::{
    self, ARGSPACE, BANG, COUNT, EXTRA, FLAGS, Mods, NEEDARG, NOSPC, RANGE, REGSTR, TRLBAR, XFILE,
    skipwhite,
};
use super::range::AddrType;
use super::usercmd::{Found, api_bool, api_err, api_type, keydict};
use super::value::{DictMap, Value};
use crate::editor::Editor;

/// What `parse_cmdline` leaves in `exarg_T` and `cmdmod_T`.
pub(in crate::editor) struct ApiCmd {
    /// The full name, empty for a range or modifiers alone (`CMD_SIZE`).
    pub name: String,
    /// `uc_def` of a user command.
    pub user_def: Option<i64>,
    pub argt: u32,
    pub addr: AddrType,
    pub line1: i64,
    pub line2: i64,
    pub addr_count: u32,
    pub forceit: bool,
    pub reg: Option<char>,
    pub arg: String,
    pub nextcmd: String,
    pub mods: Mods,
}

/// The commands of `ex_map`, `ex_unmap`, `ex_mapclear`, `ex_abbreviate`, `ex_abclear` (`is_map_cmd`).
const MAP_CMDS: &[&str] = &[
    "abbreviate",
    "abclear",
    "cabbrev",
    "cabclear",
    "cmap",
    "cmapclear",
    "cnoremap",
    "cnoreabbrev",
    "cunmap",
    "cunabbrev",
    "iabbrev",
    "iabclear",
    "imap",
    "imapclear",
    "inoremap",
    "inoreabbrev",
    "iunmap",
    "iunabbrev",
    "lmap",
    "lmapclear",
    "lnoremap",
    "lunmap",
    "map",
    "mapclear",
    "nmap",
    "nmapclear",
    "nnoremap",
    "noremap",
    "noreabbrev",
    "nunmap",
    "omap",
    "omapclear",
    "onoremap",
    "ounmap",
    "smap",
    "smapclear",
    "snoremap",
    "sunmap",
    "tmap",
    "tmapclear",
    "tnoremap",
    "tunmap",
    "unabbreviate",
    "unmap",
    "vmap",
    "vmapclear",
    "vnoremap",
    "vunmap",
    "xmap",
    "xmapclear",
    "xnoremap",
    "xunmap",
];

/// `uc_split_args_iter` until done: the words of `arg`, a backslash before a blank or a backslash taking it literally.
fn split_args(arg: &str) -> Vec<String> {
    let b = arg.as_bytes();
    let white = |c: u8| c == b' ' || c == b'\t';
    let mut out = Vec::new();
    let mut pos = 0;
    while pos < b.len() {
        while pos < b.len() && white(b[pos]) {
            pos += 1;
        }
        let mut w = Vec::new();
        while pos < b.len() && !white(b[pos]) {
            if b[pos] == b'\\' && pos + 1 < b.len() && (b[pos + 1] == b'\\' || white(b[pos + 1])) {
                pos += 1;
            }
            w.push(b[pos]);
            pos += 1;
        }
        if !w.is_empty() {
            out.push(String::from_utf8_lossy(&w).into_owned());
        }
    }
    out
}

fn addr_name(t: AddrType) -> &'static str {
    match t {
        AddrType::Lines => "line",
        AddrType::Arguments => "arg",
        AddrType::Buffers => "buf",
        AddrType::LoadedBuffers => "load",
        AddrType::Windows => "win",
        AddrType::Tabs => "tab",
        AddrType::Quickfix => "qf",
        AddrType::None => "none",
        _ => "?",
    }
}

impl Editor {
    /// `nvim_parse_cmd(line)` as far as `exmode.lua` reads it: the full name of the command and whether `args` has items;
    /// `None` where it fails.
    pub(in crate::editor) fn nvim_parse_cmd(&mut self, line: &str) -> Option<(String, bool)> {
        let c = self.parse_cmdline(line).ok()?;
        let has_args = !api_args(&c).is_empty();
        Some((c.name, has_args))
    }

    /// `parse_cmdline` with `skipmods` false: the error message, if any, where it fails. The range may search or move the
    /// cursor: both are put back.
    pub(in crate::editor) fn parse_cmdline(
        &mut self,
        line: &str,
    ) -> Result<ApiCmd, Option<String>> {
        let save = ((self.win.line, self.win.col), self.last_search.clone());
        let r = self.parse_cmdline_inner(line);
        ((self.win.line, self.win.col), self.last_search) = save;
        r
    }

    fn parse_cmdline_inner(&mut self, line: &str) -> Result<ApiCmd, Option<String>> {
        let mut mods = Mods::default();
        let parsed = cmdline::parse_modifiers_into(line, &mut mods, &self.buf.opts);
        // `parse_command_modifiers` reads `:{N}tab` itself.
        if let Some((a, b)) = mods.tab_at {
            let cur = self.win.line as i64 + 1;
            match self.get_address(&line[a..b], AddrType::Tabs, false, false, cur, false) {
                Ok((None, _)) => mods.tab = Some(self.cur_tabnr() as i64 + 1),
                Ok((Some(n), _)) if (0..=self.tab_count() as i64).contains(&n) => {
                    mods.tab = Some(n + 1);
                }
                Ok(_) => return Err(Some("E16: Invalid range".into())),
                Err(e) => return Err((!e.is_empty()).then_some(e)),
            }
        }
        let mut c = ApiCmd {
            name: String::new(),
            user_def: None,
            argt: 0,
            addr: AddrType::None,
            line1: 1,
            line2: 1,
            addr_count: 0,
            forceit: false,
            reg: None,
            arg: String::new(),
            nextcmd: String::new(),
            mods,
        };
        let rest = match parsed {
            Ok(r) => r,
            // No command: an empty line or a comment fails, blanks, colons or modifiers alone are a command without a name.
            // shortcut: modifiers followed by a comment pass (`parse_modifiers` does not say where it stopped), when a caller cares
            Err(_) => {
                if line.is_empty() || line.trim_start_matches([' ', '\t', ':']).starts_with('"') {
                    return Err(None);
                }
                return Ok(c);
            }
        };
        let name_of = |t: &str| -> usize {
            if cmdline::one_letter_k(t) || cmdline::one_letter_s(t) {
                return 1;
            }
            let n = t.bytes().take_while(u8::is_ascii_alphabetic).count();
            if n == 0 && t.starts_with(['@', '!', '=', '>', '<', '&', '~', '#']) {
                1
            } else {
                n
            }
        };
        // `find_excmd_after_range`: the command, to know what the range counts.
        let peek = cmdline::skip_range(rest);
        let found = cmdline::lookup(&peek[..name_of(peek)]);
        let ufound = if found.is_none() && peek.starts_with(|c: char| c.is_ascii_uppercase()) {
            self.find_ucmd(&peek[..peek.bytes().take_while(u8::is_ascii_alphanumeric).count()])
        } else {
            Found::None
        };
        let addr_t = match (&found, &ufound) {
            (Some(d), _) => cmdline::addr_type(d.long),
            (None, Found::Cmd(uc, _)) => uc.addr,
            (None, Found::Ambiguous) => {
                return Err(Some("E464: Ambiguous use of user-defined command".into()));
            }
            _ => AddrType::Lines,
        };
        let addr_t = match found {
            Some(d) if d.long == "wincmd" => {
                wincmd_addr_type(skipwhite(&peek[name_of(peek)..]), addr_t)
            }
            _ => addr_t,
        };
        let range = self
            .parse_cmd_address(rest, addr_t, false, matches!(ufound, Found::Cmd(..)), false)
            .map_err(|e| (!e.is_empty()).then_some(e))?;
        (c.line1, c.line2, c.addr_count) = (range.line1, range.line2, range.addr_count);
        let cmd = rest[range.end..].trim_start_matches([' ', '\t', ':']);
        if cmd.starts_with('"') {
            return Err(None);
        }
        if cmd.is_empty() {
            if c.addr_count > 0 {
                (c.argt, c.addr) = (RANGE, addr_t);
            }
            return Ok(c);
        }
        let (user, n_full) = match ufound {
            Found::Cmd(uc, len) => (Some(uc), len),
            _ => (None, name_of(peek)),
        };
        let dflag = if user.is_some() {
            None
        } else {
            cmdline::delete_flag(&peek[..n_full])
        };
        let def = cmdline::lookup(&peek[..n_full - usize::from(dflag.is_some())]);
        (c.name, c.argt) = match (def, &user) {
            (Some(d), _) => (d.long.to_string(), d.argt),
            (None, Some(u)) => (u.name.clone(), u.argt),
            (None, None) => return Err(Some(format!("E492: Not an editor command: {rest}"))),
        };
        c.addr = addr_t;
        c.user_def = user.as_ref().map(|u| u.def.max(0));
        let mut p = &peek[n_full..];
        // `parse_bang`
        c.forceit =
            p.starts_with('!') && !matches!(c.name.as_str(), "substitute" | "&" | "&&" | "~");
        if c.forceit {
            p = &p[1..];
        }
        let arg = if c.name == "!" { p } else { skipwhite(p) };
        if c.name == "read" {
            c.forceit = false;
        }
        let (arg, next) = if c.argt & TRLBAR != 0 {
            cmdline::separate_nextcmd(arg, c.argt, &c.name)
        } else if matches!(
            c.name.as_str(),
            "execute" | "echo" | "echon" | "echomsg" | "echoerr"
        ) {
            cmdline::own_end(self, &c.name, arg).unwrap_or_else(|| (arg.to_string(), None))
        } else {
            (arg.to_string(), None)
        };
        if c.argt & BANG == 0 && c.forceit {
            return Err(Some("E477: No ! allowed".into()));
        }
        if c.argt & RANGE == 0 && c.addr_count > 0 {
            return Err(Some("E481: No range allowed".into()));
        }
        // `parse_register` (a user command never takes `=`) and `parse_count`, without the flags.
        let mut pargt = c.argt & !FLAGS;
        if user.is_some() && arg.starts_with('=') {
            pargt &= !REGSTR;
        }
        let (pre, left) = cmdline::parse_prefix(pargt, &arg, c.name == "put" || user.is_some())
            .map_err(|e| Some(e.to_string()))?;
        c.reg = pre.reg;
        if let Some(n) = pre.count {
            set_cmd_count(&mut c, n as i64);
        }
        c.arg = left.to_string();
        c.nextcmd = next.map_or(String::new(), |n| {
            n.trim_start_matches([' ', '\t', ':']).to_string()
        });
        Ok(c)
    }
}

/// `get_wincmd_addr_type`: what the range of `:wincmd` counts depends on its argument.
fn wincmd_addr_type(arg: &str, t: AddrType) -> AddrType {
    match arg.as_bytes().first() {
        Some(b'^' | 30) => AddrType::Buffers,
        Some(b'q' | b'c' | b'o' | b'w' | b'W' | b'x' | 17 | 3 | 15 | 23 | 24) => AddrType::Windows,
        Some(b'z' | b'P' | b't' | b'b' | b'p' | b'=' | 26 | 20 | 2 | 16 | 13) => AddrType::None,
        Some(_) => AddrType::Other,
        None => t,
    }
}

/// `set_cmd_count` without the check against the last line.
fn set_cmd_count(c: &mut ApiCmd, n: i64) {
    if c.addr != AddrType::Lines {
        c.line2 = n;
        c.addr_count = c.addr_count.max(1);
    } else {
        c.line1 = c.line2;
        c.line2 = c.line2.saturating_add(n - 1);
        c.addr_count += 1;
    }
}

/// The `args` of `nvim_parse_cmd()`.
fn api_args(c: &ApiCmd) -> Vec<String> {
    if MAP_CMDS.contains(&c.name.as_str()) && !c.arg.is_empty() {
        // `parse_map_cmd`: the rhs keeps its blanks.
        let l = c.arg.find([' ', '\t']).unwrap_or(c.arg.len());
        let rhs = skipwhite(&c.arg[l..]);
        let mut v = vec![c.arg[..l].to_string()];
        if !rhs.is_empty() {
            v.push(rhs.to_string());
        }
        v
    } else if c.argt & NOSPC != 0 {
        if c.arg.is_empty() {
            Vec::new()
        } else {
            vec![c.arg.clone()]
        }
    } else {
        split_args(&c.arg)
    }
}

/// `nvim_parse_cmd({str}, {opts})`.
pub(in crate::editor) fn f_nvim_parse_cmd(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Str(line) = &a[0] else {
        return api_err(
            e,
            "Wrong type for argument 1 when calling nvim_parse_cmd, expecting String",
        );
    };
    match keydict(&a[1], &[]) {
        Ok(_) => {}
        Err(m) if m.is_empty() => {
            return api_err(
                e,
                "Wrong type for argument 2 when calling nvim_parse_cmd, expecting Dict(empty) *",
            );
        }
        Err(m) => return api_err(e, m),
    }
    let line = line.to_string();
    let c = match e.parse_cmdline(&line) {
        Ok(c) => c,
        Err(Some(m)) => return api_err(e, format!("Parsing command-line: {m}")),
        Err(None) => return api_err(e, "Parsing command-line"),
    };
    let s = |v: &str| Value::Str(v.into());
    let list = |v: Vec<Value>| Value::list(v);
    let mut d = DictMap::new();
    // The order of the generated `cmd_table` (`api_keydict_to_dict`).
    d.insert("cmd".into(), s(&c.name));
    if c.argt & REGSTR != 0 {
        d.insert("reg".into(), s(&c.reg.map_or(String::new(), String::from)));
    }
    d.insert("bang".into(), Value::Bool(c.forceit));
    d.insert("addr".into(), s(addr_name(c.addr)));
    let m = &c.mods;
    let mut mods = DictMap::new();
    let mut filter = DictMap::new();
    filter.insert("pattern".into(), s(&m.filter_src));
    filter.insert("force".into(), Value::Bool(m.filter_force));
    mods.insert("filter".into(), Value::dict(filter));
    let b = Value::Bool;
    let wsp = m.split_all;
    for (k, v) in [
        ("silent", b(m.silent)),
        ("emsg_silent", b(m.errsilent)),
        ("unsilent", b(m.unsilent)),
        ("sandbox", b(m.sandbox)),
        ("noautocmd", b(m.noautocmd)),
        ("tab", Value::Int(m.tab.map_or(-1, |t| t - 1))),
        ("verbose", Value::Int(m.verbose.map_or(-1, |v| v - 1))),
        ("browse", b(m.browse)),
        ("confirm", b(m.confirm)),
        ("hide", b(m.hide)),
        ("keepalt", b(m.keepalt)),
        ("keepjumps", b(m.keepjumps)),
        ("keepmarks", b(m.keepmarks)),
        ("keeppatterns", b(m.keeppatterns)),
        ("lockmarks", b(m.lockmarks)),
        ("noswapfile", b(m.noswapfile)),
        ("vertical", b(m.vertical)),
        ("horizontal", b(m.horizontal)),
    ] {
        mods.insert(k.into(), v);
    }
    let split = if wsp & cmdline::WSP_BOT != 0 {
        "botright"
    } else if wsp & cmdline::WSP_TOP != 0 {
        "topleft"
    } else if wsp & cmdline::WSP_BELOW != 0 {
        "belowright"
    } else if wsp & cmdline::WSP_ABOVE != 0 {
        "aboveleft"
    } else {
        ""
    };
    mods.insert("split".into(), s(split));
    d.insert("mods".into(), Value::dict(mods));
    d.insert(
        "args".into(),
        list(api_args(&c).iter().map(|a| s(a)).collect()),
    );
    if c.argt & COUNT != 0 {
        let count = if c.addr_count > 0 {
            c.line2
        } else {
            c.user_def.unwrap_or(0)
        };
        if c.addr_count > 0 || count != 0 {
            d.insert("count".into(), Value::Int(count));
        }
    }
    let mut magic = DictMap::new();
    magic.insert("file".into(), b(c.argt & XFILE != 0));
    magic.insert("bar".into(), b(c.argt & TRLBAR != 0));
    d.insert("magic".into(), Value::dict(magic));
    let nargs = match (
        c.argt & (EXTRA | XFILE) != 0,
        c.argt & NOSPC != 0,
        c.argt & NEEDARG != 0,
    ) {
        (false, ..) => "0",
        (true, true, true) if c.argt & ARGSPACE != 0 => "_",
        (true, true, true) => "1",
        (true, true, false) => "?",
        (true, false, true) => "+",
        (true, false, false) => "*",
    };
    d.insert("nargs".into(), s(nargs));
    if c.argt & RANGE != 0 && c.addr_count > 0 {
        let mut r = Vec::new();
        if c.addr_count > 1 {
            r.push(Value::Int(c.line1));
        }
        r.push(Value::Int(c.line2));
        d.insert("range".into(), list(r));
    }
    d.insert("nextcmd".into(), s(&c.nextcmd));
    Value::dict(d)
}

const CMD_KEYS: &[&str] = &[
    "cmd", "range", "count", "reg", "bang", "args", "magic", "mods", "nargs", "addr", "nextcmd",
];
const MODS_KEYS: &[&str] = &[
    "silent",
    "emsg_silent",
    "unsilent",
    "filter",
    "sandbox",
    "noautocmd",
    "browse",
    "confirm",
    "hide",
    "horizontal",
    "keepalt",
    "keepjumps",
    "keepmarks",
    "keeppatterns",
    "lockmarks",
    "noswapfile",
    "tab",
    "verbose",
    "vertical",
    "split",
];

fn get<'a>(o: &'a [(String, Value)], k: &str) -> Option<&'a Value> {
    o.iter().find(|(n, _)| n == k).map(|(_, v)| v)
}

/// `nvim_cmd({cmd}, {opts})`: the Dict becomes a command line (modifiers, range, name, bang, register, count, arguments)
/// that runs under `TRY_WRAP`; `ApiCmdExec` makes `do_one_cmd` take the arguments as they are, as `execute_cmd` does
/// (no `|` splits them, `magic.file` alone decides `expand_filename`, the register is the one given).
pub(in crate::editor) fn f_nvim_cmd(e: &mut Editor, a: &[Value]) -> Value {
    match nvim_cmd(e, &a[0], &a[1]) {
        Ok(v) => v,
        Err(m) => api_err(e, m),
    }
}

fn dict_arg(v: &Value, keys: &[&str], n: usize, ty: &str) -> Result<Vec<(String, Value)>, String> {
    keydict(v, keys).map_err(|m| {
        if m.is_empty() {
            format!("Wrong type for argument {n} when calling nvim_cmd, expecting {ty}")
        } else {
            m
        }
    })
}

fn nvim_cmd(e: &mut Editor, cmd: &Value, opts: &Value) -> Result<Value, String> {
    let cmd = dict_arg(cmd, CMD_KEYS, 1, "Dict(cmd) *")?;
    let opts = dict_arg(opts, &["output"], 2, "Dict(cmd_opts) *")?;
    let output = match get(&opts, "output") {
        Some(v) => api_bool("output", v)?,
        None => false,
    };
    let typed = |k: &str, ty: &str| -> Result<Option<&Value>, String> {
        let v = get(&cmd, k);
        let ok = match (v, ty) {
            (None, _) => true,
            (Some(Value::Str(_)), "String") => true,
            (Some(Value::Int(_)), "Integer") => true,
            (Some(Value::List(_)), "Array") => true,
            (Some(Value::Dict(_)), "Dict") => true,
            (Some(Value::List(l)), "Dict") => l.borrow().is_empty(),
            _ => false,
        };
        if ok {
            Ok(v)
        } else {
            Err(format!(
                "Invalid '{k}': expected {ty}, got {}",
                api_type(v.expect("checked"))
            ))
        }
    };
    let Some(Value::Str(name)) = typed("cmd", "String")? else {
        return Err("Required: 'cmd'".into());
    };
    let name = name.to_string();
    let range: Option<Vec<Value>> = typed("range", "Array")?.map(|v| match v {
        Value::List(l) => l.borrow().iter().cloned().collect(),
        _ => Vec::new(),
    });
    let has_mods = get(&cmd, "mods").is_some();
    let range_given = range.as_ref().is_some_and(|r| !r.is_empty());
    if name.is_empty() && !range_given && !has_mods {
        return Err("Invalid 'cmd': expected non-empty String".into());
    }
    // `find_ex_command`
    let n = if name.starts_with(|c: char| c.is_ascii_uppercase()) {
        name.bytes().take_while(u8::is_ascii_alphanumeric).count()
    } else {
        let n = name.bytes().take_while(u8::is_ascii_alphabetic).count();
        if n == 0 && !name.is_empty() { 1 } else { n }
    };
    let head = &name[..n];
    let def = cmdline::lookup(head);
    let mut ufound = e.find_ucmd(head);
    // An undefined user command: the `CmdUndefined` autocommands may define it.
    if def.is_none()
        && matches!(ufound, Found::None)
        && head.starts_with(|c: char| c.is_ascii_uppercase())
        && e.au.has_event(super::auevents::EVENT_CMDUNDEFINED)
    {
        let ok = e.apply_autocmds(
            super::auevents::EVENT_CMDUNDEFINED,
            Some(&name),
            Some(&name),
            true,
            None,
        );
        if ok && !e.aborting() {
            ufound = e.find_ucmd(head);
        }
    }
    let (full, argt, user) = if let Some(d) = def {
        (d.long.to_string(), d.argt, false)
    } else if let Found::Cmd(uc, _) = ufound {
        (uc.name.clone(), uc.argt, true)
    } else if cmdline::is_modifier(head) {
        // `ex_wrongmodifier`
        return Err("Vim:E476: Invalid command".into());
    } else if name.is_empty() {
        if !range_given {
            return Ok(Value::Str("".into()));
        }
        (String::new(), RANGE, false)
    } else {
        return Err(format!("Command not found: {name}"));
    };
    if !full.is_empty() && !full.starts_with(name.as_str()) {
        return Err(format!("Invalid command: \"{name}\""));
    }
    let mut count_first = None;
    let mut args = Vec::new();
    if let Some(v) = get(&cmd, "args") {
        let Value::List(l) = v else {
            return Err(format!(
                "Invalid 'args': expected Array, got {}",
                api_type(v)
            ));
        };
        let l: Vec<Value> = l.borrow().iter().cloned().collect();
        if l.len() == 1 && argt & COUNT != 0 && argt & (EXTRA | XFILE) == 0 {
            let n = match &l[0] {
                Value::Int(n) => Some(*n),
                Value::Str(s) if !s.is_empty() && s.bytes().all(|b| b.is_ascii_digit()) => {
                    s.parse().ok()
                }
                _ => None,
            };
            count_first = n.filter(|&n| n >= 0);
        }
        if count_first.is_none() {
            for v in &l {
                args.push(match v {
                    Value::Bool(b) => if *b { "1" } else { "0" }.to_string(),
                    Value::Int(n) => n.to_string(),
                    Value::Str(s) => {
                        if s.bytes().all(|b| b == b' ' || b == b'\t') {
                            return Err("Invalid command arg: expected non-whitespace".into());
                        }
                        s.to_string()
                    }
                    v => {
                        return Err(format!(
                            "Invalid command arg: expected valid type, got {}",
                            api_type(v)
                        ));
                    }
                });
            }
            let valid = match (
                argt & (EXTRA | XFILE) != 0,
                argt & NOSPC != 0,
                argt & NEEDARG != 0,
            ) {
                (true, true, true) => args.len() == 1,
                (true, true, false) => args.len() <= 1,
                (true, false, true) => !args.is_empty(),
                (true, false, false) => true,
                _ => args.is_empty(),
            };
            if !valid {
                return Err("Wrong number of arguments".into());
            }
        }
    }
    let mut text = String::new();
    let mut range_text = count_first.map(|n| n.to_string());
    if let Some(r) = &range {
        if argt & RANGE == 0 {
            return Err(format!("Command cannot accept range: {name}"));
        }
        if r.len() > 2 {
            return Err("Invalid 'range': expected <=2 elements".into());
        }
        let mut nums = Vec::new();
        for v in r {
            match v {
                Value::Int(n) if *n >= 0 => nums.push(n.to_string()),
                _ => return Err("Invalid range element: expected non-negative Integer".into()),
            }
        }
        range_text = (!nums.is_empty()).then(|| nums.join(","));
    }
    let mut tail = String::new();
    if let Some(v) = typed("count", "Integer")? {
        let Value::Int(n) = *v else { unreachable!() };
        if count_first.is_some() {
            return Err("Cannot specify both 'count' and numeric argument".into());
        }
        if argt & COUNT == 0 {
            return Err(format!("Command cannot accept count: {name}"));
        }
        if n < 0 {
            return Err("Invalid 'count': expected non-negative Integer".into());
        }
        tail = format!(" {n}");
    }
    let mut reg = None;
    if let Some(Value::Str(r)) = typed("reg", "String")? {
        if argt & REGSTR == 0 {
            return Err(format!("Command cannot accept register: {name}"));
        }
        let mut ch = r.chars();
        let (Some(c), None) = (ch.next(), ch.next()) else {
            return Err(format!("Invalid 'reg': expected single character, got {r}"));
        };
        if c == '=' {
            return Err("Cannot use register \"=".into());
        }
        let reading = user || full == "put" || full == "iput";
        if !(c.is_ascii_alphanumeric() || "\"-_*+".contains(c) || (reading && "/#.%:".contains(c)))
        {
            return Err(format!("Invalid register: \"{c}"));
        }
        reg = Some(c);
    }
    let bang = match get(&cmd, "bang") {
        Some(v) => api_bool("bang", v)?,
        None => false,
    };
    if bang && argt & BANG == 0 {
        return Err(format!("Command cannot accept bang: {name}"));
    }
    // `magic.bar` is checked and kept in `exarg_T`, which `execute_cmd` never reads.
    let mut file = argt & XFILE != 0;
    if let Some(v) = typed("magic", "Dict")? {
        let m = dict_arg(v, &["file", "bar"], 1, "Dict(cmd) *")?;
        if let Some(v) = get(&m, "file") {
            file = api_bool("file", v)?;
        }
        if let Some(v) = get(&m, "bar") {
            api_bool("bar", v)?;
        }
    }
    if let Some(v) = typed("mods", "Dict")? {
        let m = dict_arg(v, MODS_KEYS, 1, "Dict(cmd) *")?;
        let flag =
            |k: &str| -> Result<bool, String> { get(&m, k).map_or(Ok(false), |v| api_bool(k, v)) };
        let int = |k: &str| match get(&m, k) {
            Some(Value::Int(n)) => Ok(Some(*n)),
            None => Ok(None),
            Some(v) => Err(format!(
                "Invalid '{k}': expected Integer, got {}",
                api_type(v)
            )),
        };
        if let Some(v) = get(&m, "filter") {
            let f = dict_arg(v, &["pattern", "force"], 1, "Dict(cmd) *")?;
            if let Some(Value::Str(p)) = get(&f, "pattern") {
                let force = get(&f, "force").map_or(Ok(false), |v| api_bool("force", v))?;
                if !p.is_empty() || force {
                    let bang = if force { "!" } else { "" };
                    text += &format!("filter{bang} /{}/ ", p.replace('/', "\\/"));
                }
            }
        }
        if let Some(t) = int("tab")?.filter(|&t| t >= 0) {
            text += &format!("{t}tab ");
        }
        if let Some(t) = int("verbose")?.filter(|&t| t >= 0) {
            text += &format!("{t}verbose ");
        }
        if flag("vertical")? {
            text += "vertical ";
        }
        if flag("horizontal")? {
            text += "horizontal ";
        }
        match get(&m, "split") {
            None => {}
            Some(Value::Str(s)) => match &**s {
                "" => {}
                "aboveleft" | "leftabove" => text += "aboveleft ",
                "belowright" | "rightbelow" => text += "belowright ",
                "topleft" => text += "topleft ",
                "botright" => text += "botright ",
                _ => return Err("Invalid 'mods.split'".into()),
            },
            Some(v) => {
                return Err(format!(
                    "Invalid 'split': expected String, got {}",
                    api_type(v)
                ));
            }
        }
        if flag("emsg_silent")? {
            text += "silent! ";
        } else if flag("silent")? {
            text += "silent ";
        }
        for k in [
            "unsilent",
            "noautocmd",
            "browse",
            "confirm",
            "hide",
            "keepalt",
            "keepjumps",
            "keepmarks",
            "keeppatterns",
            "lockmarks",
            "noswapfile",
        ] {
            if flag(k)? {
                text += k;
                text.push(' ');
            }
        }
        if flag("sandbox")? {
            if !full.is_empty() && !cmdline::sboxok(&full) {
                return Err("Command cannot be run in sandbox".into());
            }
            text += "sandbox ";
        }
    }
    if let Some(r) = range_text {
        text += &r;
    }
    text += &name;
    if bang {
        text.push('!');
    }
    text += &tail;
    for a in &args {
        text.push(' ');
        text += a;
    }
    let out = e
        .exec_capture(output, |e| {
            e.scripts.api_cmd = Some(super::docmd::ApiCmdExec { file, reg });
            e.do_cmdline(Some(text), false, false, false);
            e.scripts.api_cmd = None;
        })
        .map_err(|m| {
            // `execute_cmd` runs no `do_cmdline`: the error stays in `msg_list` (`Vim:`), never becoming a `Vim(cmd):` exception.
            match m
                .find("Vim(")
                .and_then(|i| m[i..].find("):").map(|j| i + j + 2))
            {
                Some(k) => format!("Vim:{}", &m[k..]),
                None => m,
            }
        })?;
    Ok(Value::Str(out.as_str().into()))
}
