//! Autocommands (`autocmd.c` of Neovim): `:autocmd`, `:augroup`, `:doautocmd`, `:doautoall`, `exists('#...')`, and
//! `apply_autocmds_group`, which runs the commands of an event through `do_cmdline` (`getnextac`).

use std::collections::HashMap;
use std::rc::Rc;

use regex::Regex;

use super::auevents::{EVENT_NAMES, *};
use super::cmdline::skipwhite;
use super::docmd::{Frame, ReaderBase};
use crate::editor::Editor;

/// `AUGROUP_DEFAULT`, `AUGROUP_ERROR`, `AUGROUP_ALL`, `AUGROUP_DELETED`.
pub(in crate::editor) const AUGROUP_DEFAULT: i32 = -1;
pub(in crate::editor) const AUGROUP_ERROR: i32 = -2;
pub(in crate::editor) const AUGROUP_ALL: i32 = -3;
pub(in crate::editor) const AUGROUP_DELETED: i32 = -4;

/// `NUM_EVENTS`: what `event_name2nr` gives for a name that is no event.
pub(in crate::editor) const NUM_EVENTS: usize = EVENT_NAMES.len();

/// The groups Neovim's defaults (`_defaults.lua`) create, in that order.
// shortcut: only the groups are made, not their autocommands (Lua callbacks and one `CmdwinEnter` command), so a listing of
// `:autocmd` lacks them; when rim gets those features, add the autocommands.
const DEFAULT_GROUPS: [&str; 4] = ["nvim.popupmenu", "nvim.terminal", "nvim.cmdwin", "nvim.swapfile"];

/// `AutoPat`: a pattern of one or more autocommands that follow each other.
pub(in crate::editor) struct AutoPat {
    group: i32,
    pat: String,
    /// The buffer of a `<buffer=N>` pattern, 0 for a file pattern.
    buflocal_nr: usize,
    allow_dirs: bool,
    re: Option<Regex>,
}

/// `AutoCmd`: a command of an event; `pat` is None once it is deleted (it goes at `au_cleanup`).
struct AutoCmd {
    pat: Option<Rc<AutoPat>>,
    /// `handler_cmd`; empty when `callback` is the handler.
    cmd: String,
    /// `handler_fn`: the name of the Vim function `nvim_create_autocmd()` was given.
    callback: Option<String>,
    /// The number `nvim_create_autocmd()` gave (0 for `:autocmd`), and its `desc`.
    id: i64,
    desc: Option<String>,
    once: bool,
    nested: bool,
    /// `script_ctx`: the script and the line it was defined at.
    sid: usize,
    lnum: usize,
}

impl AutoCmd {
    /// `aucmd_handler_to_string`: the command, or `callback_to_string` of the function.
    fn handler_str(&self) -> String {
        match &self.callback {
            Some(f) => format!("<vim function: {f}>"),
            None => self.cmd.clone(),
        }
    }
}

/// What `nvim_get_autocmds()` tells of an autocommand.
pub(in crate::editor) struct AuInfo<'a> {
    pub(in crate::editor) group: i32,
    pub(in crate::editor) pat: &'a str,
    pub(in crate::editor) buflocal_nr: usize,
    pub(in crate::editor) id: i64,
    pub(in crate::editor) desc: Option<&'a str>,
    pub(in crate::editor) cmd: &'a str,
    pub(in crate::editor) callback: Option<&'a str>,
    pub(in crate::editor) once: bool,
}

/// `AutoPatCmd`: the autocommands of an event being run.
struct Apc {
    lastpat: Option<Rc<AutoPat>>,
    auidx: usize,
    ausize: usize,
    fname: String,
    sfname: Option<String>,
    tail: String,
    group: i32,
    event: usize,
    arg_bufnr: usize,
    /// The entry of the execution stack it names (`ETYPE_AUCMD`).
    frame: usize,
    /// `script_ctx` of the autocommand that runs.
    sid: usize,
    lnum: usize,
}

/// The state of `autocmd.c`.
pub(in crate::editor) struct Autocmds {
    events: Vec<Vec<AutoCmd>>,
    /// `map_augroup_name_to_id` in the order of its keys (a deleted key takes the place of the last one).
    groups: Vec<(String, i32)>,
    /// `map_augroup_id_to_name`.
    names: HashMap<i32, String>,
    next_id: i32,
    current: i32,
    need_clean: bool,
    /// `autocmd_busy`, `autocmd_nested`, `nesting` of `apply_autocmds_group`, `autocmd_blocked`.
    pub(in crate::editor) busy: bool,
    nested: bool,
    nesting: u32,
    pub(in crate::editor) blocked: u32,
    /// `autocmd_fname` (`<afile>`), `autocmd_fname_full`, `autocmd_bufnr` (`<abuf>`), `autocmd_match` (`<amatch>`).
    fname: Option<String>,
    fname_full: bool,
    bufnr: usize,
    amatch: Option<String>,
    /// `active_apc_list`, the innermost last.
    apcs: Vec<Apc>,
    /// `ft_recursive` of `do_filetype_autocmd`.
    ft_recursive: u32,
    /// `next_autocmd_id` of `api/autocmd.c`.
    pub(in crate::editor) next_autocmd_id: i64,
    /// The buffer that left its last window and whose `BufWinLeave` waits for `close_buffer`.
    pub(in crate::editor) left: Option<usize>,
    /// The buffer just entered was read from its file: `BufReadPre`/`BufReadPost` wait for `enter_events`.
    pub(in crate::editor) read: bool,
}

impl Default for Autocmds {
    fn default() -> Self {
        let mut a = Self {
            events: (0..NUM_EVENTS).map(|_| Vec::new()).collect(),
            groups: Vec::new(),
            names: HashMap::new(),
            next_id: 1,
            current: AUGROUP_DEFAULT,
            need_clean: false,
            busy: false,
            nested: false,
            nesting: 0,
            blocked: 0,
            fname: None,
            fname_full: false,
            bufnr: 0,
            amatch: None,
            apcs: Vec::new(),
            ft_recursive: 0,
            next_autocmd_id: 1,
            left: None,
            read: false,
        };
        for g in DEFAULT_GROUPS {
            a.augroup_add(g);
        }
        a
    }
}

/// What `write_pre` says about a write.
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub(in crate::editor) enum WriteAu {
    /// Write the file.
    Write,
    /// A `Cmd` autocommand wrote it.
    Done,
    /// Do not write: an error was given, or the script aborts.
    Fail,
}

/// The `Cmd`, `Pre` and `Post` events of a write.
fn write_events(append: bool, whole: bool) -> (usize, usize, usize) {
    if append {
        (EVENT_FILEAPPENDCMD, EVENT_FILEAPPENDPRE, EVENT_FILEAPPENDPOST)
    } else if whole {
        (EVENT_BUFWRITECMD, EVENT_BUFWRITEPRE, EVENT_BUFWRITEPOST)
    } else {
        (EVENT_FILEWRITECMD, EVENT_FILEWRITEPRE, EVENT_FILEWRITEPOST)
    }
}

/// `event_name2nr`: the event the name at the start of `s` gives (it ends at a blank, `,` or `|`), and what follows it
/// (after a `,`). `NUM_EVENTS` for no event.
pub(in crate::editor) fn event_name2nr(s: &str) -> (usize, &str) {
    let end = s.find([' ', '\t', ',', '|']).unwrap_or(s.len());
    let name = &s[..end];
    let rest = &s[end..];
    let rest = rest.strip_prefix(',').unwrap_or(rest);
    (EVENT_NAMES.iter().find(|e| e.0.eq_ignore_ascii_case(name)).map_or(NUM_EVENTS, |e| e.1), rest)
}

/// `event_nr2name`.
pub(in crate::editor) fn event_nr2name(event: usize) -> &'static str {
    EVENT_NAMES.get(event).map_or("Unknown", |e| e.0)
}

/// `autocmd_supported`.
pub(in crate::editor) fn autocmd_supported(name: &str) -> bool {
    event_name2nr(name).0 != NUM_EVENTS
}

/// The event allows 'eventignorewin' (`event_names[event].event <= 0`).
fn win_local(event: usize) -> bool {
    EVENT_NAMES[event].2
}

/// `event_ignored`: `ei` ('eventignore' when `global`, else 'eventignorewin') has the event.
fn event_ignored(event: usize, mut ei: &str, global: bool) -> bool {
    let mut ignored = false;
    while !ei.is_empty() {
        let unignore = ei.starts_with('-');
        if unignore {
            ei = &ei[1..];
        }
        if ei.len() >= 3 && ei[..3].eq_ignore_ascii_case("all") && matches!(ei.as_bytes().get(3), None | Some(b',')) {
            ignored = global || win_local(event);
            ei = &ei[(3 + usize::from(ei.len() > 3)).min(ei.len())..];
        } else {
            let (e, rest) = event_name2nr(ei);
            // A blank does not move the name on (`check_ei` keeps them out).
            if rest.len() == ei.len() {
                break;
            }
            ei = rest;
            if e == event {
                if unignore {
                    return false;
                }
                ignored = true;
            }
        }
    }
    ignored
}

/// `check_ei`: every item of 'eventignore' (`win`: 'eventignorewin', which takes only window events) is an event or `all`.
pub(in crate::editor) fn check_ei(mut ei: &str, win: bool) -> bool {
    while !ei.is_empty() {
        if ei.len() >= 3 && ei[..3].eq_ignore_ascii_case("all") && matches!(ei.as_bytes().get(3), None | Some(b',')) {
            ei = &ei[(3 + usize::from(ei.len() > 3)).min(ei.len())..];
        } else {
            ei = ei.strip_prefix('-').unwrap_or(ei);
            let (e, rest) = event_name2nr(ei);
            if e == NUM_EVENTS || (win && !win_local(e)) {
                return false;
            }
            ei = rest;
        }
    }
    true
}

/// `aucmd_span_pattern`: the next pattern of a comma-separated list (a comma in braces or after a backslash is part of it):
/// where it starts and how long it is.
pub(in crate::editor) fn aucmd_span_pattern(pat: &str) -> (usize, usize) {
    let b = pat.as_bytes();
    let mut start = 0;
    while start < b.len() && b[start] == b',' {
        start += 1;
    }
    let mut p = start;
    let mut brace = 0i32;
    while p < b.len() && (b[p] != b',' || brace != 0 || (p > start && b[p - 1] == b'\\')) {
        if b[p] == b'{' {
            brace += 1;
        } else if b[p] == b'}' {
            brace -= 1;
        }
        p += 1;
    }
    (start, p - start)
}

/// `aupat_is_buflocal`.
pub(in crate::editor) fn is_buflocal(pat: &str) -> bool {
    pat.len() >= 8 && pat.starts_with("<buffer") && pat.ends_with('>')
}

/// `path_tail`.
fn path_tail(f: &str) -> &str {
    f.rfind('/').map_or(f, |i| &f[i + 1..])
}

/// `transstr`: control characters shown as `^X`.
fn transstr(s: &str) -> String {
    s.chars().map(|c| crate::editor::graphemes::transchar(c).unwrap_or_else(|| c.to_string())).collect()
}

impl Autocmds {
    /// `augroup_find`.
    pub(in crate::editor) fn augroup_find(&self, name: &str) -> i32 {
        match self.groups.iter().find(|g| g.0 == name).map(|g| g.1) {
            Some(AUGROUP_DELETED) => AUGROUP_DELETED,
            Some(id) if id > 0 => id,
            _ => AUGROUP_ERROR,
        }
    }

    /// `augroup_map_del`.
    fn augroup_map_del(&mut self, id: i32, name: Option<&str>) {
        if let Some(name) = name
            && let Some(i) = self.groups.iter().position(|g| g.0 == name)
        {
            self.groups.swap_remove(i);
        }
        if id > 0 {
            self.names.remove(&id);
        }
    }

    /// `augroup_add`.
    pub(in crate::editor) fn augroup_add(&mut self, name: &str) -> i32 {
        let existing = self.augroup_find(name);
        if existing > 0 {
            return existing;
        }
        if existing == AUGROUP_DELETED {
            self.augroup_map_del(existing, Some(name));
        }
        let id = self.next_id;
        self.next_id += 1;
        self.groups.push((name.to_string(), id));
        self.names.insert(id, name.to_string());
        id
    }

    /// `expand_get_augroup_name`: the names of the groups by number, `END` last.
    pub(in crate::editor) fn augroup_names(&self) -> Vec<String> {
        (1..=self.next_id).filter_map(|g| self.augroup_name(g)).map(String::from).collect()
    }

    /// `augroup_name`.
    pub(in crate::editor) fn augroup_name(&self, mut group: i32) -> Option<&str> {
        if group == AUGROUP_DELETED {
            return Some("--Deleted--");
        }
        if group == AUGROUP_ALL {
            group = self.current;
        }
        if group == self.next_id {
            return Some("END");
        }
        if group > self.next_id {
            return None;
        }
        Some(self.names.get(&group).map_or("--Deleted--", |s| s.as_str()))
    }

    /// `aucmd_del`.
    pub(in crate::editor) fn aucmd_del(&mut self, event: usize, i: usize) {
        self.events[event][i].pat = None;
        self.need_clean = true;
    }

    /// `au_cleanup`: the deleted autocommands go, unless some are running.
    pub(in crate::editor) fn au_cleanup(&mut self) {
        if self.busy || !self.need_clean {
            return;
        }
        for acs in &mut self.events {
            acs.retain(|ac| ac.pat.is_some());
        }
        self.need_clean = false;
    }

    /// `aucmd_del_for_event_and_group`.
    pub(in crate::editor) fn del_for_event_and_group(&mut self, event: usize, group: i32) {
        for i in 0..self.events[event].len() {
            if self.events[event][i].pat.as_ref().is_some_and(|p| p.group == group) {
                self.aucmd_del(event, i);
            }
        }
        self.au_cleanup();
    }

    /// The group named at the start of `arg` (`arg_augroup_get`): the group and the argument after it, or `AUGROUP_ALL` and
    /// `arg` itself.
    fn arg_augroup_get<'a>(&self, arg: &'a str) -> (i32, &'a str) {
        let end = arg.find([' ', '\t', '|']).unwrap_or(arg.len());
        if end == 0 {
            return (AUGROUP_ALL, arg);
        }
        match self.augroup_find(&arg[..end]) {
            AUGROUP_ERROR => (AUGROUP_ALL, arg),
            g => (g, skipwhite(&arg[end..])),
        }
    }

    /// The autocommands of `event` that are not deleted, as `nvim_get_autocmds()` shows them.
    pub(in crate::editor) fn autocmds_of(&self, event: usize) -> impl Iterator<Item = AuInfo<'_>> {
        self.events[event].iter().filter_map(|ac| {
            let ap = ac.pat.as_ref()?;
            Some(AuInfo { group: ap.group, pat: &ap.pat, buflocal_nr: ap.buflocal_nr, id: ac.id, desc: ac.desc.as_deref(), cmd: &ac.cmd, callback: ac.callback.as_deref(), once: ac.once })
        })
    }

    /// `autocmd_delete_id`: every autocommand `nvim_create_autocmd()` made with `id` goes. False when there is none.
    pub(in crate::editor) fn delete_id(&mut self, id: i64) -> bool {
        let mut found = false;
        for event in 0..NUM_EVENTS {
            for i in 0..self.events[event].len() {
                if self.events[event][i].id == id {
                    self.aucmd_del(event, i);
                    found = true;
                }
            }
        }
        self.au_cleanup();
        found
    }

    /// `has_event`.
    pub(in crate::editor) fn has_event(&self, event: usize) -> bool {
        !self.events[event].is_empty()
    }
}

/// `arg_event_skip`: past the events (`*` is all of them); the error when one is not known.
fn arg_event_skip(arg: &str, have_group: bool) -> Result<&str, String> {
    if let Some(rest) = arg.strip_prefix('*') {
        if !rest.is_empty() && !rest.starts_with([' ', '\t']) {
            return Err(format!("E215: Illegal character after *: {arg}"));
        }
        return Ok(rest);
    }
    let mut pat = arg;
    while !pat.is_empty() && !pat.starts_with(['|', ' ', '\t']) {
        let (e, rest) = event_name2nr(pat);
        if e >= NUM_EVENTS {
            return Err(if have_group { format!("E216: No such event: {pat}") } else { format!("E216: No such group or event: {pat}") });
        }
        pat = rest;
    }
    Ok(pat)
}

/// `arg_autocmd_flag_get`: `flag` at the start of `cmd`, followed by white space; `Err` when it was there already.
fn flag_get(set: &mut bool, cmd: &mut &str, flag: &str) -> Result<(), String> {
    if cmd.starts_with(flag) && cmd[flag.len()..].starts_with([' ', '\t']) {
        if *set {
            return Err(format!("E983: Duplicate argument: {flag}"));
        }
        *set = true;
        *cmd = skipwhite(&cmd[flag.len()..]);
    }
    Ok(())
}

impl Editor {
    /// `aupat_get_buflocal_nr`.
    fn buflocal_nr(&self, pat: &str) -> usize {
        if pat.len() == 8 {
            return self.buf.id;
        }
        if pat.len() > 9 && pat.as_bytes()[7] == b'=' {
            if pat.len() == 13 && pat.eq_ignore_ascii_case("<buffer=abuf>") {
                return self.au.bufnr;
            }
            let digits = &pat[8..pat.len() - 1];
            if digits.bytes().all(|b| b.is_ascii_digit()) {
                // `atoi`.
                return digits.parse::<u64>().map_or(usize::MAX, |n| usize::try_from(n.min(i32::MAX as u64)).unwrap_or(0));
            }
        }
        0
    }

    /// `aupat_normalize_buflocal_pat`.
    pub(in crate::editor) fn normalize_buflocal(&self, pat: &str) -> (String, usize) {
        let nr = self.buflocal_nr(pat);
        (format!("<buffer={}>", if nr == 0 { self.buf.id } else { nr }), nr)
    }

    /// `ex_autocmd`: `:autocmd` and `:augroup`.
    pub(super) fn ex_autocmd(&mut self, augroup: bool, arg: &str, forceit: bool) {
        if augroup {
            self.do_augroup(arg, forceit);
        } else {
            self.do_autocmd(arg, forceit);
        }
    }

    /// `do_augroup`.
    fn do_augroup(&mut self, arg: &str, del_group: bool) {
        if del_group {
            if arg.is_empty() {
                self.error("E471: Argument required");
            } else {
                self.augroup_del(arg);
            }
        } else if arg.eq_ignore_ascii_case("end") {
            self.au.current = AUGROUP_DEFAULT;
        } else if !arg.is_empty() {
            self.au.current = self.au.augroup_add(arg);
        } else {
            let mut out = String::new();
            for (name, id) in &self.au.groups {
                out.push_str(if *id > 0 { name } else { self.au.augroup_name(*id).unwrap_or("") });
                out.push_str("  ");
            }
            self.info_puts(out);
        }
    }

    /// `augroup_del` in its legacy mode (`:augroup!`): a group that still has autocommands becomes "--Deleted--".
    fn augroup_del(&mut self, name: &str) {
        if let Err(m) = self.augroup_del_mode(Some(name), true) {
            self.error(m);
        }
    }

    /// `augroup_del`: `legacy` keeps the autocommands of a group still in use (the group becomes "--Deleted--"), else they
    /// go with it. `Err` is the error message.
    pub(in crate::editor) fn augroup_del_mode(&mut self, name: Option<&str>, legacy: bool) -> Result<(), String> {
        let group = name.map_or(AUGROUP_ERROR, |n| self.au.augroup_find(n));
        if group == AUGROUP_ERROR {
            return Err(format!("E367: No such group: \"{}\"", name.unwrap_or("[NULL]")));
        }
        let name = name.unwrap_or_default();
        if group == self.au.current {
            return Err("E936: Cannot delete the current group".into());
        }
        if legacy {
            if self.au.events.iter().flatten().any(|ac| ac.pat.as_ref().is_some_and(|p| p.group == group)) {
                self.warn("W19: Deleting augroup that is still in use");
                if let Some(g) = self.au.groups.iter_mut().find(|g| g.0 == name) {
                    g.1 = AUGROUP_DELETED;
                }
                self.au.augroup_map_del(group, None);
                return Ok(());
            }
        } else {
            for event in 0..NUM_EVENTS {
                for i in 0..self.au.events[event].len() {
                    if self.au.events[event][i].pat.as_ref().is_some_and(|p| p.group == group) {
                        self.au.aucmd_del(event, i);
                    }
                }
            }
        }
        self.au.augroup_map_del(group, Some(name));
        self.au.au_cleanup();
        Ok(())
    }

    /// `do_autocmd`: defines, deletes or lists autocommands.
    fn do_autocmd(&mut self, arg_in: &str, forceit: bool) {
        let mut arg = arg_in;
        let group;
        if let Some(rest) = arg.strip_prefix('|') {
            self.scripts.nextcmd = Some(rest.to_string());
            arg = "";
            group = AUGROUP_ALL;
        } else {
            (group, arg) = self.au.arg_augroup_get(arg);
        }
        let pat = match arg_event_skip(arg, group != AUGROUP_ALL) {
            Ok(p) => skipwhite(p),
            Err(m) => return self.error(m),
        };
        let events = &arg[..arg.len() - pat.len()];
        let (mut once, mut nested) = (false, false);
        let mut pat_s = String::new();
        let mut cmd_s = String::new();
        if let Some(rest) = pat.strip_prefix('|') {
            self.scripts.nextcmd = Some(rest.to_string());
        } else {
            // The pattern ends at white space that is not escaped.
            let b = pat.as_bytes();
            let mut end = 0;
            while end < b.len() && (!matches!(b[end], b' ' | b'\t') || (end > 0 && b[end - 1] == b'\\')) {
                end += 1;
            }
            pat_s = pat[..end].to_string();
            let mut cmd = &pat[(end + 1).min(pat.len())..];
            if pat_s.contains(['$', '~']) {
                pat_s = super::docmd::expand_env(&pat_s);
            }
            cmd = skipwhite(cmd);
            // `invalid_flags`: every flag is still checked, then nothing is defined.
            let mut invalid = false;
            for _ in 0..2 {
                if cmd.is_empty() {
                    continue;
                }
                for f in ["++once", "++nested", "nested"] {
                    let r = if f == "++once" { flag_get(&mut once, &mut cmd, f) } else { flag_get(&mut nested, &mut cmd, f) };
                    if let Err(m) = r {
                        self.error(m);
                        invalid = true;
                    }
                }
            }
            if invalid {
                return;
            }
            if !cmd.is_empty() {
                match self.expand_sfile(cmd) {
                    Some(c) => cmd_s = c,
                    None => return,
                }
            }
        }
        let all = events.is_empty() || events.starts_with(['*', '|']);
        if !forceit && cmd_s.is_empty() {
            let mut rows = String::from("\n--- Autocommands ---");
            if all {
                for event in 0..NUM_EVENTS {
                    self.au_show_for_event(&mut rows, group, event, &pat_s);
                }
            } else {
                let (event, _) = event_name2nr(events);
                self.au_show_for_event(&mut rows, group, event, &pat_s);
            }
            self.info_rows(rows);
        } else if all {
            if !cmd_s.is_empty() {
                self.error("E1155: Cannot define autocommands for ALL events");
            } else {
                for event in 0..NUM_EVENTS {
                    if !self.do_autocmd_event(event, &pat_s, once, nested, &cmd_s, forceit, group) {
                        break;
                    }
                }
            }
        } else {
            let mut ev = events.trim_end_matches([' ', '\t']);
            while !ev.is_empty() && !ev.starts_with(['|', ' ', '\t']) {
                let (event, rest) = event_name2nr(ev);
                ev = rest;
                if !self.do_autocmd_event(event, &pat_s, once, nested, &cmd_s, forceit, group) {
                    break;
                }
            }
        }
    }

    /// `expand_sfile`: `<sfile>` in the command is the file being sourced.
    fn expand_sfile(&mut self, arg: &str) -> Option<String> {
        let mut result = arg.to_string();
        let mut p = 0;
        while p < result.len() {
            if !result[p..].starts_with("<sfile>") {
                p += result[p..].chars().next().map_or(1, char::len_utf8);
                continue;
            }
            match self.eval_vars(&result, p, true) {
                super::evalvars::Vars::Repl { text, used, .. } => {
                    result.replace_range(p..p + used, &text);
                    p += text.len();
                }
                super::evalvars::Vars::Fail(m) | super::evalvars::Vars::Emsg(m) => {
                    if !m.is_empty() {
                        self.error(m);
                    }
                    return None;
                }
                _ => p += 7,
            }
        }
        Some(result)
    }

    /// `au_show_for_event`: the autocommands of `event` (of `group`, with the patterns `pat`) added to `rows`.
    fn au_show_for_event(&self, rows: &mut String, group: i32, event: usize, pat: &str) {
        if self.au.events[event].is_empty() {
            return;
        }
        let mut pats: Vec<String> = Vec::new();
        if pat.is_empty() {
            pats.push(String::new());
        } else {
            let mut rest = pat;
            loop {
                let (s, len) = aucmd_span_pattern(rest);
                if len == 0 {
                    break;
                }
                let p = &rest[s..s + len];
                pats.push(if is_buflocal(p) { self.normalize_buflocal(p).0 } else { p.to_string() });
                rest = &rest[s + len..];
            }
            if pats.is_empty() {
                return;
            }
        }
        let verbose = self.buf.opts.verbose > 0;
        let names = if verbose { self.script_names() } else { Default::default() };
        let mut last_group = AUGROUP_ERROR;
        for p in &pats {
            let mut last_ap: Option<&Rc<AutoPat>> = None;
            for ac in &self.au.events[event] {
                let Some(ap) = &ac.pat else { continue };
                if (group != AUGROUP_ALL && ap.group != group) || (!p.is_empty() && ap.pat != *p) {
                    continue;
                }
                if ap.group != last_group {
                    last_group = ap.group;
                    rows.push('\n');
                    if ap.group != AUGROUP_DEFAULT {
                        rows.push_str(self.au.augroup_name(ap.group).unwrap_or("--Deleted--"));
                        rows.push_str("  ");
                    }
                    rows.push_str(event_nr2name(event));
                }
                let mut col = rows.len() - rows.rfind('\n').map_or(0, |i| i + 1);
                if !last_ap.is_some_and(|l| Rc::ptr_eq(l, ap)) {
                    last_ap = Some(ap);
                    let shown = transstr(&ap.pat);
                    rows.push_str("\n    ");
                    rows.push_str(&shown);
                    col = 4 + crate::editor::messages::cells(&shown);
                }
                // `msg_advance(14)`, after a new line when the pattern reached that column.
                if col >= 14 {
                    rows.push('\n');
                    col = 0;
                }
                rows.push_str(&" ".repeat(14 - col));
                // shortcut: the name of a callback is not in `SpecialKey` (`HLF_8`): the listing is one plain text, until rows
                // carry highlights.
                let handler = ac.handler_str();
                match &ac.desc {
                    // `snprintf` into 100 bytes.
                    Some(d) => {
                        let mut m = if ac.callback.is_some() { format!(" [{d}]") } else { format!("{handler} [{d}]") };
                        if m.len() > 99 {
                            m.truncate(m.floor_char_boundary(99));
                        }
                        if ac.callback.is_some() {
                            rows.push_str(&handler);
                        }
                        rows.push_str(&transstr(&m));
                    }
                    None if ac.callback.is_some() => rows.push_str(&handler),
                    None => rows.push_str(&transstr(&handler)),
                }
                if verbose && ac.sid != 0 {
                    let file = names.get(&ac.sid).cloned().unwrap_or_else(|| format!("anonymous :source (script id {})", ac.sid));
                    rows.push_str(&format!("\n\tLast set from {file}{}", if ac.lnum > 0 { format!(" line {}", ac.lnum) } else { String::new() }));
                }
            }
        }
    }

    /// `do_autocmd_event`: for one event, deletes (`del`) and adds (`cmd` not empty) autocommands. False on failure.
    #[allow(clippy::too_many_arguments)]
    pub(in crate::editor) fn do_autocmd_event(&mut self, event: usize, pat: &str, once: bool, nested: bool, cmd: &str, del: bool, group: i32) -> bool {
        let findgroup = if group == AUGROUP_ALL { self.au.current } else { group };
        if pat.is_empty() && del {
            self.au.del_for_event_and_group(event, findgroup);
            return true;
        }
        let mut rest = pat;
        loop {
            let (s, len) = aucmd_span_pattern(rest);
            if len == 0 {
                break;
            }
            let raw = &rest[s..s + len];
            rest = &rest[s + len..];
            let p = if is_buflocal(raw) { self.normalize_buflocal(raw).0 } else { raw.to_string() };
            if del {
                for i in 0..self.au.events[event].len() {
                    if self.au.events[event][i].pat.as_ref().is_some_and(|ap| ap.group == findgroup && ap.pat == p) {
                        self.au.aucmd_del(event, i);
                    }
                }
            }
            if !cmd.is_empty() && !self.autocmd_register(event, raw, group, once, nested, cmd) {
                // `do_autocmd_event` goes on with the other patterns.
            }
        }
        self.au.au_cleanup();
        true
    }

    /// `autocmd_register`: adds `cmd` for `event` and the pattern `pat`.
    fn autocmd_register(&mut self, event: usize, pat: &str, group: i32, once: bool, nested: bool, cmd: &str) -> bool {
        self.autocmd_register_id(0, event, pat, group, once, nested, None, cmd, None)
    }

    /// `autocmd_register` with the `id`, `desc` and `callback` of `nvim_create_autocmd()`.
    #[allow(clippy::too_many_arguments)]
    pub(in crate::editor) fn autocmd_register_id(&mut self, id: i64, event: usize, pat: &str, group: i32, once: bool, nested: bool, desc: Option<&str>, cmd: &str, callback: Option<&str>) -> bool {
        let findgroup = if group == AUGROUP_ALL { self.au.current } else { group };
        let buflocal = is_buflocal(pat);
        let (pat, buflocal_nr) = if buflocal { self.normalize_buflocal(pat) } else { (pat.to_string(), 0) };
        // The pattern of the last autocommand is used again when it is the same.
        let last = self.au.events[event].iter().rev().find_map(|ac| ac.pat.as_ref().map(Some)).flatten();
        let ap = match last.filter(|ap| ap.group == findgroup && ap.pat == pat) {
            Some(ap) => ap.clone(),
            None => {
                let (allow_dirs, re) = if buflocal {
                    if buflocal_nr == 0 || self.buffer(buflocal_nr).is_none() {
                        self.error(format!("E680: <buffer={buflocal_nr}>: invalid buffer number "));
                        return false;
                    }
                    (false, None)
                } else {
                    match crate::editor::bufarg::file_pat_to_reg_pat_dirs(&pat) {
                        Err(m) => {
                            self.error(m);
                            return false;
                        }
                        // shortcut: a pattern the regex translation cannot take fails without the error of `vim_regcomp`, when
                        // `regexp.c` is ported.
                        Ok((reg, dirs)) => match crate::editor::bufarg::vim_regex(&reg) {
                            Some(re) => (dirs, Some(re)),
                            None => return false,
                        },
                    }
                };
                Rc::new(AutoPat { group: findgroup, pat, buflocal_nr, allow_dirs, re })
            }
        };
        let (sid, lnum) = self.current_sctx();
        self.au.events[event].push(AutoCmd {
            pat: Some(ap),
            cmd: cmd.to_string(),
            callback: callback.map(String::from),
            id,
            desc: desc.map(String::from),
            once,
            nested,
            sid,
            lnum,
        });
        true
    }

    /// `ex_doautocmd`.
    pub(in crate::editor) fn ex_doautocmd(&mut self, arg: &str) {
        let (modelines, arg) = check_nomodeline(arg);
        let (_, did) = self.do_doautocmd(arg, false);
        if modelines && did {
            self.do_modelines();
        }
    }

    /// `ex_doautoall`: `:doautocmd` for every loaded buffer, the current one last.
    pub(in crate::editor) fn ex_doautoall(&mut self, arg: &str) {
        let (modelines, arg) = check_nomodeline(arg);
        let mut ids: Vec<usize> = self.buffers.iter().filter(|b| !b.unloaded).map(|b| b.id).collect();
        ids.sort_unstable();
        let mut ok = true;
        for id in ids {
            if self.buffer(id).is_none_or(|b| b.unloaded) || id == self.buf.id {
                continue;
            }
            // shortcut: the modelines of a buffer no window shows are not applied (`do_modelines(OPT_NOWIN)`: only its
            // buffer-local options), when `do_modelines` takes that flag.
            let shown = self.windows.iter().any(|w| w.buf == id);
            let ok_one = self.with_buffer(id, |e| {
                let (r, did) = e.do_doautocmd(arg, false);
                if modelines && did && shown {
                    e.do_modelines();
                }
                r
            });
            if !ok_one || self.buffer(id).is_none() {
                ok = false;
                break;
            }
        }
        if ok {
            let (_, did) = self.do_doautocmd(arg, false);
            if modelines && did {
                self.do_modelines();
            }
        }
    }

    /// `do_doautocmd`: runs the autocommands of the events in `arg` for the current buffer. Returns whether it did not
    /// fail (`OK`) and whether something ran.
    fn do_doautocmd(&mut self, arg_start: &str, do_msg: bool) -> (bool, bool) {
        let (group, arg) = self.au.arg_augroup_get(arg_start);
        if arg.starts_with('*') {
            self.error("E217: Can't execute autocommands for ALL events");
            return (false, false);
        }
        let fname = match arg_event_skip(arg, group != AUGROUP_ALL) {
            Ok(f) => skipwhite(f).to_string(),
            Err(m) => {
                self.error(m);
                return (false, false);
            }
        };
        let mut nothing_done = true;
        let mut ev = arg;
        while !ev.is_empty() && !ev.starts_with(['|', '"', ' ', '\t']) {
            let (event, rest) = event_name2nr(ev);
            ev = rest;
            let buf = self.buf.id;
            if self.apply_autocmds_group(event, Some(&fname), None, true, group, Some(buf), None) {
                nothing_done = false;
            }
        }
        if nothing_done && do_msg && !self.aborting() {
            self.info(format!("No matching autocommands: {arg_start}"));
        }
        (!self.aborting(), !nothing_done)
    }

    /// `apply_autocmds`.
    pub(in crate::editor) fn apply_autocmds(&mut self, event: usize, fname: Option<&str>, fname_io: Option<&str>, force: bool, buf: Option<usize>) -> bool {
        self.apply_autocmds_group(event, fname, fname_io, force, AUGROUP_ALL, buf, None)
    }

    /// `apply_autocmds_exarg`: `v:cmdarg` and `v:cmdbang` are set from `eap` while the autocommands run.
    pub(in crate::editor) fn apply_autocmds_exarg(&mut self, event: usize, fname: Option<&str>, fname_io: Option<&str>, force: bool, buf: Option<usize>, eap: (String, bool)) -> bool {
        self.apply_autocmds_group(event, fname, fname_io, force, AUGROUP_ALL, buf, Some(eap))
    }

    /// The buffer names `buffer_names` gives (`b_sfname`, `b_ffname`).
    fn buf_names(&self, id: usize) -> (Option<String>, Option<String>) {
        let Some(b) = self.buffer(id) else { return (None, None) };
        match &b.path {
            None => (None, None),
            Some(p) => (Some(b.name()), Some(std::path::absolute(p).unwrap_or_else(|_| p.clone()).display().to_string())),
        }
    }

    /// `apply_autocmds_group`: runs the autocommands of `event` that match `fname` (the name of `buf` when None or empty).
    /// `eap`: the `v:cmdarg` and `v:cmdbang` of the command. True when some ran.
    #[allow(clippy::too_many_arguments)]
    pub(in crate::editor) fn apply_autocmds_group(&mut self, event: usize, fname: Option<&str>, fname_io: Option<&str>, force: bool, group: i32, buf: Option<usize>, eap: Option<(String, bool)>) -> bool {
        let retval = self.apply_inner(event, fname, fname_io, force, group, buf, eap);
        // `BYPASS_AU`: a buffer that is wiped out takes its buffer-local autocommands along.
        if event == EVENT_BUFWIPEOUT
            && let Some(b) = buf
        {
            self.aubuflocal_remove(b);
        }
        retval
    }

    #[allow(clippy::too_many_arguments)]
    fn apply_inner(&mut self, event: usize, fname: Option<&str>, fname_io: Option<&str>, force: bool, group: i32, buf: Option<usize>, eap: Option<(String, bool)>) -> bool {
        if event >= NUM_EVENTS || self.au.events[event].is_empty() || self.au.blocked > 0 {
            return false;
        }
        if self.au.busy && !(force || self.au.nested) {
            return false;
        }
        if self.aborting() {
            return false;
        }
        if event_ignored(event, &self.buf.opts.eventignore, true) {
            return false;
        }
        if win_local(event) {
            let win_ignore = if buf == Some(self.buf.id) {
                event_ignored(event, &self.win.opts.fold.eventignorewin, false)
            } else if let Some(b) = buf {
                let shown: Vec<&String> = self.windows.iter().filter(|w| w.buf == b).map(|w| &w.opts.fold.eventignorewin).collect();
                !shown.is_empty() && shown.iter().all(|ei| event_ignored(event, ei, false))
            } else {
                false
            };
            if win_ignore {
                return false;
            }
        }
        if self.au.nesting == 10 {
            self.error("E218: Autocommand nesting too deep");
            return false;
        }
        let saved = (self.au.fname.take(), self.au.fname_full, self.au.bufnr, self.au.amatch.take(), self.au.busy, self.au.nested);
        // `<afile>`.
        let afile = match fname_io {
            Some(f) => Some(f.to_string()),
            None if matches!(event, EVENT_COLORSCHEME | EVENT_COLORSCHEMEPRE | EVENT_OPTIONSET | EVENT_MODECHANGED | EVENT_MARKSET) => None,
            None => match fname {
                Some(f) if !f.is_empty() && !f.starts_with(['|', '"']) => Some(f.to_string()),
                _ => buf.and_then(|b| self.buf_names(b).1),
            },
        };
        self.au.fname = afile.clone();
        self.au.fname_full = false;
        self.au.bufnr = buf.unwrap_or(0);
        // The name to match: the full name of the file, or the option of `Syntax` and `FileType`.
        let (fname, sfname) = match fname.filter(|f| !f.is_empty()) {
            None => match buf {
                None => (String::new(), None),
                // shortcut: rim has no 'syntax' option, its value is empty; when it gets one, use it.
                Some(_) if event == EVENT_SYNTAX => (String::new(), None),
                Some(b) if event == EVENT_FILETYPE => (self.buffer(b).map_or(String::new(), |b| b.opts.filetype.clone()), None),
                Some(b) => {
                    let (s, f) = self.buf_names(b);
                    (f.unwrap_or_default(), s)
                }
            },
            Some(f) => {
                const NOT_EXPANDED: [usize; 30] = [
                    EVENT_CMDLINECHANGED, EVENT_CMDLINEENTER, EVENT_CMDLINELEAVEPRE, EVENT_CMDLINELEAVE, EVENT_CMDUNDEFINED, EVENT_CURSORMOVEDC,
                    EVENT_CMDWINENTER, EVENT_CMDWINLEAVE, EVENT_COLORSCHEME, EVENT_COLORSCHEMEPRE, EVENT_DIRCHANGED, EVENT_DIRCHANGEDPRE,
                    EVENT_FILETYPE, EVENT_FUNCUNDEFINED, EVENT_MARKSET, EVENT_MENUPOPUP, EVENT_MODECHANGED, EVENT_OPTIONSET, EVENT_PROGRESS,
                    EVENT_QUICKFIXCMDPOST, EVENT_QUICKFIXCMDPRE, EVENT_REMOTEREPLY, EVENT_SIGNAL, EVENT_SPELLFILEMISSING, EVENT_SYNTAX,
                    EVENT_TABCLOSED, EVENT_USER, EVENT_WINCLOSED, EVENT_WINRESIZED, EVENT_WINSCROLLED,
                ];
                if NOT_EXPANDED.contains(&event) {
                    self.au.fname_full = true;
                    (f.to_string(), Some(f.to_string()))
                } else {
                    (std::path::absolute(f).map_or_else(|_| f.to_string(), |p| p.display().to_string()), Some(f.to_string()))
                }
            }
        };
        self.au.amatch = Some(fname.clone());
        let frame = self.scripts.stack.len();
        self.scripts.stack.push(Frame::aucmd());
        let saved_cur = (self.scripts.cur, self.scripts.cur_seq);
        // `save_funccal`: the local variables of a calling function are not seen.
        let saved_calls = std::mem::take(&mut self.scripts.calls);
        let saved_search = if self.au.busy { None } else { Some((self.last_search.clone(), self.last_sub.as_ref().map(|s| s.pat.clone()), self.noh_done)) };
        if !self.au.busy {
            self.buf.did_filetype = false;
        }
        // `:setfiletype` does nothing once a `FileType` autocommand set the filetype.
        if event == EVENT_FILETYPE && !self.buf.opts.filetype.is_empty() {
            self.buf.did_filetype = true;
        }
        self.au.busy = true;
        self.au.nesting += 1;
        let tail = path_tail(&fname).to_string();
        let ausize = self.au.events[event].len();
        self.au.apcs.push(Apc { lastpat: None, auidx: 0, ausize, fname, sfname, tail, group, event, arg_bufnr: self.au.bufnr, frame, sid: 0, lnum: 0 });
        let apc = self.au.apcs.len() - 1;
        self.aucmd_next(apc);
        let mut retval = false;
        if self.au.apcs[apc].lastpat.is_some() {
            retval = true;
            let saved_v = eap.as_ref().map(|(arg, bang)| {
                let old_arg = self.vim_vars.borrow().get("cmdarg").cloned();
                let old_bang = self.vim_var_int("cmdbang");
                self.vim_vars.borrow_mut().insert("cmdarg".into(), super::Value::Str(arg.as_str().into()));
                self.set_vim_var_nr("cmdbang", i64::from(*bang));
                (old_arg, old_bang)
            });
            let save_did_emsg = self.scripts.did_emsg;
            self.scripts.next_base = Some(ReaderBase::Aucmd(apc));
            self.do_cmdline(None, true, true, true);
            self.scripts.did_emsg |= save_did_emsg;
            if let Some((old_arg, old_bang)) = saved_v {
                match old_arg {
                    Some(v) => self.vim_vars.borrow_mut().insert("cmdarg".into(), v),
                    None => self.vim_vars.borrow_mut().remove("cmdarg"),
                };
                self.set_vim_var_nr("cmdbang", old_bang);
            }
        }
        self.au.apcs.pop();
        (self.au.fname, self.au.fname_full, self.au.bufnr, self.au.amatch, self.au.busy, self.au.nested) = saved;
        self.scripts.stack.truncate(frame);
        (self.scripts.cur, self.scripts.cur_seq) = saved_cur;
        self.scripts.calls = saved_calls;
        self.au.nesting -= 1;
        if !self.au.busy {
            self.buf.did_filetype = false;
        }
        if let Some((search, sub, noh)) = saved_search {
            self.last_search = search;
            if let (Some(l), Some(p)) = (self.last_sub.as_mut(), sub) {
                l.pat = p;
            }
            self.noh_done = noh;
        }
        self.au.au_cleanup();
        if retval && event == EVENT_FILETYPE {
            self.buf.au_did_filetype = true;
        }
        retval
    }

    /// `aubuflocal_remove`: the buffer-local autocommands of a buffer that is wiped out go.
    fn aubuflocal_remove(&mut self, buf: usize) {
        for apc in &mut self.au.apcs {
            if apc.arg_bufnr == buf {
                apc.arg_bufnr = 0;
            }
        }
        for event in 0..NUM_EVENTS {
            for i in 0..self.au.events[event].len() {
                if self.au.events[event][i].pat.as_ref().is_none_or(|p| p.buflocal_nr != buf) {
                    continue;
                }
                self.au.aucmd_del(event, i);
                if self.buf.opts.verbose >= 6 {
                    self.verbose_msg(format!("auto-removing autocommand: {} <buffer={buf}>", event_nr2name(event)));
                }
            }
        }
        self.au.au_cleanup();
    }

    /// `match_file_pat` with the names of the autocommands that run.
    fn au_matches(ap: &AutoPat, apc: &Apc) -> bool {
        let Some(re) = &ap.re else { return false };
        if ap.allow_dirs { re.is_match(&apc.fname) || apc.sfname.as_deref().is_some_and(|s| re.is_match(s)) } else { re.is_match(&apc.tail) }
    }

    /// `aucmd_next`: the next autocommand that matches; its pattern names the entry of the execution stack.
    fn aucmd_next(&mut self, apc_i: usize) {
        let (event, start, end) = {
            let a = &self.au.apcs[apc_i];
            (a.event, a.auidx, a.ausize)
        };
        for i in start..end {
            let Some(ap) = self.au.events[event][i].pat.clone() else { continue };
            let apc = &self.au.apcs[apc_i];
            if !apc.lastpat.as_ref().is_some_and(|l| Rc::ptr_eq(l, &ap)) {
                if apc.group != AUGROUP_ALL && apc.group != ap.group {
                    continue;
                }
                if if ap.buflocal_nr == 0 { !Self::au_matches(&ap, apc) } else { ap.buflocal_nr != apc.arg_bufnr } {
                    continue;
                }
                let name = format!("{} Autocommands for \"{}\"", event_nr2name(event), ap.pat);
                if self.buf.opts.verbose >= 8 {
                    self.verbose_msg(format!("Executing {name}"));
                }
                let frame = self.au.apcs[apc_i].frame;
                if let Some(f) = self.scripts.stack.get_mut(frame) {
                    f.name = name.as_str().into();
                }
            }
            let apc = &mut self.au.apcs[apc_i];
            apc.lastpat = Some(ap);
            apc.auidx = i;
            return;
        }
        let frame = self.au.apcs[apc_i].frame;
        if let Some(f) = self.scripts.stack.get_mut(frame) {
            f.name = "".into();
        }
        let apc = &mut self.au.apcs[apc_i];
        apc.lastpat = None;
        apc.auidx = usize::MAX;
    }

    /// `getnextac`: the command of the next autocommand, None at the end.
    pub(super) fn getnextac(&mut self, apc_i: usize) -> Option<String> {
        self.aucmd_next(apc_i);
        self.au.apcs[apc_i].lastpat.as_ref()?;
        let (event, i) = (self.au.apcs[apc_i].event, self.au.apcs[apc_i].auidx);
        let ac = &self.au.events[event][i];
        let (mut cmd, once, nested, sid, lnum, callback) = (ac.cmd.clone(), ac.once, ac.nested, ac.sid, ac.lnum, ac.callback.clone());
        if self.buf.opts.verbose >= 9 {
            let h = ac.handler_str();
            self.verbose_msg(format!("autocommand {h}\n"));
        }
        self.au.nested = nested;
        self.scripts.cur = sid;
        (self.au.apcs[apc_i].sid, self.au.apcs[apc_i].lnum) = (sid, lnum);
        if let Some(f) = callback {
            // `au_callback`: a Vim function gets no argument and what it returns is not looked at. A "once" one is marked
            // removed while it runs, so that a `:doautocmd` in it does not run it again.
            let pat = if once { self.au.events[event][i].pat.take() } else { None };
            if let Err(m) = self.call(&f, Vec::new()) {
                self.error(m);
            }
            if once {
                self.au.events[event][i].pat = pat;
            }
            cmd = String::new();
        }
        if once {
            self.au.aucmd_del(event, i);
        }
        let apc = &mut self.au.apcs[apc_i];
        apc.auidx = if apc.auidx < apc.ausize { apc.auidx + 1 } else { usize::MAX };
        Some(cmd)
    }

    /// `script_ctx` of the autocommand that runs at entry `frame` of the execution stack: its script and line.
    pub(super) fn aucmd_sctx(&self, frame: usize) -> Option<(usize, usize)> {
        self.au.apcs.iter().find(|a| a.frame == frame).map(|a| (a.sid, a.lnum))
    }

    /// `<afile>`: the file name of the autocommands that run, made full the first time it is used.
    pub(super) fn autocmd_fname(&mut self) -> Option<String> {
        if !self.au.fname_full
            && let Some(f) = &self.au.fname
        {
            self.au.fname_full = true;
            self.au.fname = Some(std::path::absolute(f).map_or_else(|_| f.clone(), |p| p.display().to_string()));
        }
        self.au.fname.clone()
    }

    /// `<abuf>`.
    pub(super) fn autocmd_bufnr(&self) -> usize {
        self.au.bufnr
    }

    /// `<amatch>`.
    pub(super) fn autocmd_match(&self) -> Option<String> {
        self.au.amatch.clone()
    }

    /// `au_exists`: `exists('#Group')`, `exists('#Group#Event')`, `exists('#Group#Event#pat')`, `exists('#Event')`,
    /// `exists('#Event#pat')`.
    pub(super) fn au_exists(&self, arg: &str) -> bool {
        let mut parts = arg.splitn(2, '#');
        let first = parts.next().unwrap_or("");
        let mut p = parts.next();
        let mut group = self.au.augroup_find(first);
        let event_name;
        if group == AUGROUP_ERROR {
            group = AUGROUP_ALL;
            event_name = first;
        } else {
            let Some(rest) = p else { return true };
            let mut it = rest.splitn(2, '#');
            event_name = it.next().unwrap_or("");
            p = it.next();
        }
        let pattern = p;
        // `event_name2nr` reads the name up to a blank, a comma or a bar.
        let (event, _) = event_name2nr(event_name);
        if event == NUM_EVENTS || self.au.events[event].is_empty() {
            return false;
        }
        let buflocal = pattern.is_some_and(|p| p.eq_ignore_ascii_case("<buffer>"));
        self.au.events[event].iter().any(|ac| {
            ac.pat.as_ref().is_some_and(|ap| {
                (group == AUGROUP_ALL || ap.group == group)
                    && match pattern {
                        None => true,
                        Some(_) if buflocal => ap.buflocal_nr == self.buf.id,
                        Some(p) => ap.pat == p,
                    }
            })
        })
    }

    /// `apply_autocmds(event, buf->b_fname, buf->b_fname, false, buf)`.
    pub(in crate::editor) fn au_bufname(&mut self, event: usize, id: usize) -> bool {
        let f = self.buffer(id).and_then(crate::editor::buffers::Buffer::path_name);
        self.apply_autocmds(event, f.as_deref(), f.as_deref(), false, Some(id))
    }

    /// `apply_autocmds(event, NULL, NULL, false, buf)`.
    pub(in crate::editor) fn au_buf(&mut self, event: usize, id: usize) -> bool {
        self.apply_autocmds(event, None, None, false, Some(id))
    }

    /// The end of `buflist_new` for a buffer it made: `BufNew`, and `BufAdd` when the buffer is listed.
    pub(in crate::editor) fn au_buf_new(&mut self, id: usize, listed: bool) {
        self.au_buf(EVENT_BUFNEW, id);
        if listed && self.buffer(id).is_some() {
            self.au_buf(EVENT_BUFADD, id);
        }
    }

    /// `buflist_new(.., BLN_LISTED)` of a buffer that is there: an unlisted one is listed, with `BufAdd`.
    pub(in crate::editor) fn list_buffer(&mut self, id: usize) {
        if let Some(b) = self.buffer_mut(id)
            && !b.listed
        {
            b.listed = true;
            self.au_buf(EVENT_BUFADD, id);
        }
    }

    /// The start of `readfile` for the current buffer, just loaded from its file: `BufReadPre`, or `BufNewFile` for a file
    /// that is not there.
    // shortcut: the file is read before `BufReadPre` (it does not see an empty buffer, and cannot make the file first),
    // when reading moves into the events.
    pub(in crate::editor) fn read_pre(&mut self) {
        let Some(sfname) = self.buf.path_name() else { return };
        let id = self.buf.id;
        self.buf.au_did_filetype = false;
        if self.buf.new_file {
            self.apply_autocmds(EVENT_BUFNEWFILE, Some(&sfname), Some(&sfname), false, Some(id));
        } else {
            self.apply_autocmds(EVENT_BUFREADPRE, None, Some(&sfname), false, Some(id));
        }
    }

    /// The end of `readfile`: `BufReadPost`, then `FileType` when no autocommand set the filetype the buffer has.
    pub(in crate::editor) fn read_post(&mut self) {
        let Some(sfname) = self.buf.path_name().filter(|_| !self.buf.new_file) else { return };
        let id = self.buf.id;
        self.apply_autocmds(EVENT_BUFREADPOST, None, Some(&sfname), false, Some(id));
        if self.buf.id == id && !self.buf.au_did_filetype && !self.buf.opts.filetype.is_empty() {
            let ft = self.buf.opts.filetype.clone();
            self.apply_autocmds(EVENT_FILETYPE, Some(&ft), Some(&sfname), true, Some(id));
        }
    }

    /// `buf_write_do_autocmds`: the `Cmd` and `Pre` events of a write of buffer `id` to `sfname` (`FileAppend*` when `append`,
    /// `BufWrite*` for the whole buffer, else `FileWrite*`). `overwriting`: the file is the buffer's own.
    // shortcut: the autocommands run with the current buffer, not the one written (`aucmd_prepbuf`), when `:wall` needs it.
    pub(in crate::editor) fn write_pre(&mut self, id: usize, sfname: &str, append: bool, whole: bool, overwriting: bool, bang: bool) -> WriteAu {
        let (cmd, pre, _) = write_events(append, whole);
        let eap = (String::new(), bang);
        let was_changed = self.buffer(id).is_some_and(crate::editor::buffers::Buffer::is_dirty);
        let was_loaded = self.buffer(id).is_some_and(|b| !b.unloaded);
        let did_cmd = self.apply_autocmds_exarg(cmd, Some(sfname), Some(sfname), false, Some(id), eap.clone());
        if did_cmd {
            let Some(b) = self.buffer_mut(id) else { return WriteAu::Done };
            if !append && whole && was_changed && !b.is_dirty() {
                // The autocommands wrote it and reset 'modified': an undo sets it again.
                b.undo.unchanged();
                b.undo.update_save_nr();
            }
            if overwriting {
                if append {
                    b.new_file = false;
                } else {
                    (b.notedited, b.new_file, b.read_error) = (false, false, false);
                }
            }
            // The buffer is still changed: the autocommands did not work.
            let failed = !append && b.is_dirty() && overwriting;
            return if failed || self.aborting() { WriteAu::Fail } else { WriteAu::Done };
        }
        if overwriting && self.buffer(id).is_some_and(|b| b.opts.bt_nofilename()) {
            let bt = self.buffer(id).map(|b| b.opts.buftype.clone()).unwrap_or_default();
            self.error(format!("E676: No matching autocommands for buftype={bt} buffer"));
            return WriteAu::Fail;
        }
        self.apply_autocmds_exarg(pre, Some(sfname), Some(sfname), false, Some(id), eap);
        if self.aborting() {
            return WriteAu::Fail;
        }
        if self.buffer(id).is_none_or(|b| b.unloaded && was_loaded) {
            self.error("E203: Autocommands deleted or unloaded buffer to be written");
            return WriteAu::Fail;
        }
        WriteAu::Write
    }

    /// The `Post` event of a write `write_pre` let through.
    pub(in crate::editor) fn write_post(&mut self, id: usize, fname: &str, append: bool, whole: bool, bang: bool) {
        let (_, _, post) = write_events(append, whole);
        self.apply_autocmds_exarg(post, Some(fname), Some(fname), false, Some(id), (String::new(), bang));
    }

    /// Whether a `Post` event of a write would run an autocommand (a write on a thread is waited for then).
    pub(in crate::editor) fn has_write_post(&self, fname: &str, append: bool, whole: bool) -> bool {
        let (_, _, post) = write_events(append, whole);
        self.has_autocmd(post, fname, None)
    }

    /// `close_buffer` of a buffer that left its last window: `BufWinLeave`, and `BufHidden` when it stays loaded.
    // shortcut: the events run with the new buffer current (the window switched first), when switching is split in two.
    pub(in crate::editor) fn au_win_leave(&mut self, id: usize, unloading: bool) {
        if self.au.left != Some(id) {
            return;
        }
        self.au.left = None;
        self.au_bufname(EVENT_BUFWINLEAVE, id);
        if !unloading && self.buffer(id).is_some() {
            self.au_bufname(EVENT_BUFHIDDEN, id);
        }
    }

    /// `buf_freeall`: `BufUnload` of a loaded buffer, `BufDelete` of a listed one that goes, `BufWipeout` of a wiped one.
    pub(in crate::editor) fn free_events(&mut self, id: usize, del: bool, wipe: bool) {
        if self.buffer(id).is_some_and(|b| !b.unloaded) {
            self.au_bufname(EVENT_BUFUNLOAD, id);
        }
        if del && self.buffer(id).is_some_and(|b| b.listed) {
            self.au_bufname(EVENT_BUFDELETE, id);
        }
        if wipe && self.buffer(id).is_some() {
            self.au_bufname(EVENT_BUFWIPEOUT, id);
        }
    }

    /// The end of `enter_buffer`: what the buffer left still owes, the read of the buffer entered, `BufEnter`, `BufWinEnter`.
    pub(in crate::editor) fn enter_events(&mut self) {
        if let Some(l) = self.au.left {
            self.au_win_leave(l, false);
        }
        if std::mem::take(&mut self.au.read) {
            self.read_pre();
            self.read_post();
        }
        self.enter_after_read();
    }

    /// `BufEnter` and `BufWinEnter` of the current buffer.
    pub(in crate::editor) fn enter_after_read(&mut self) {
        let id = self.buf.id;
        self.au_buf(EVENT_BUFENTER, id);
        self.au_buf(EVENT_BUFWINENTER, id);
    }

    /// `has_autocmd`: an autocommand of `event` matches the file `sfname` or is local to `buf`.
    pub(in crate::editor) fn has_autocmd(&self, event: usize, sfname: &str, buf: Option<usize>) -> bool {
        let fname = std::path::absolute(sfname).map_or_else(|_| sfname.to_string(), |p| p.display().to_string());
        let apc = Apc { lastpat: None, auidx: 0, ausize: 0, fname, sfname: Some(sfname.to_string()), tail: path_tail(sfname).to_string(), group: AUGROUP_ALL, event, arg_bufnr: 0, frame: 0, sid: 0, lnum: 0 };
        self.au.events[event].iter().any(|ac| ac.pat.as_ref().is_some_and(|ap| if ap.buflocal_nr == 0 { Self::au_matches(ap, &apc) } else { buf == Some(ap.buflocal_nr) }))
    }

    /// `:noautocmd`: 'eventignore' is "all" while the command runs; the old value is returned.
    pub(super) fn au_event_disable_all(&mut self) -> String {
        let old = std::mem::replace(&mut self.buf.opts.eventignore, "all".into());
        self.global_opts.eventignore = "all".into();
        old
    }

    pub(super) fn au_event_restore(&mut self, old: String) {
        self.global_opts.eventignore.clone_from(&old);
        self.buf.opts.eventignore = old;
    }
}

/// The global-local options (`scope = { 'global', 'buf' }` or `{ 'global', 'win' }` in `options.lua`).
const GLOBAL_LOCAL: [&str; 33] = [
    "autocomplete", "autoread", "backupcopy", "completeopt", "define", "dictionary", "diffanchors", "equalprg", "errorformat", "fillchars", "findfunc",
    "formatprg", "fsync", "grepformat", "grepprg", "include", "keywordprg", "lispwords", "listchars", "makeencoding", "makeprg", "path", "scrolloff",
    "showbreak", "sidescrolloff", "statusline", "tagcase", "tags", "thesaurus", "thesaurusfunc", "undolevels", "virtualedit", "winbar",
];

/// The values of an option before a `:set`: the one in use, the global and the local one.
pub(in crate::editor) struct OptOld {
    name: &'static str,
    used: Option<super::Value>,
    global: Option<super::Value>,
    local: Option<super::Value>,
}

impl Editor {
    /// `do_filetype_autocmd` for the current buffer.
    pub(in crate::editor) fn do_filetype_autocmd(&mut self, force: bool) {
        if self.au.ft_recursive > 0 && !force {
            return;
        }
        self.au.ft_recursive += 1;
        self.buf.did_filetype = true;
        let ft = self.buf.opts.filetype.clone();
        let (fname, id) = (self.buf.path_name(), self.buf.id);
        let force = force || self.au.ft_recursive == 1;
        self.apply_autocmds(EVENT_FILETYPE, Some(&ft), fname.as_deref(), force, Some(id));
        self.au.ft_recursive -= 1;
    }

    /// `ex_setfiletype`: `:setfiletype [FALLBACK] {ft}`, unless a `FileType` autocommand already set it.
    pub(in crate::editor) fn ex_setfiletype(&mut self, arg: &str) -> Result<(), String> {
        if self.buf.did_filetype {
            return Ok(());
        }
        let ft = arg.strip_prefix("FALLBACK ").unwrap_or(arg);
        let r = self.set_cmd_in(&format!("filetype={}", ft.replace(' ', "\\ ")), crate::editor::options::Scope::Local);
        if ft.len() != arg.len() {
            self.buf.did_filetype = false;
        }
        r
    }

    /// The options a `:set` names, with their values before it (for `OptionSet` and `FileType`).
    pub(in crate::editor) fn options_before(&mut self, args: &str, global: &crate::editor::options::Options, scope: crate::editor::options::Scope) -> Vec<OptOld> {
        let mut out: Vec<OptOld> = Vec::new();
        for word in args.split([' ', '\t']) {
            let n: String = word.chars().take_while(|c| c.is_ascii_alphanumeric() || *c == '_').collect();
            let long = crate::editor::options::long(&n)
                .or_else(|| n.strip_prefix("no").and_then(crate::editor::options::long))
                .or_else(|| n.strip_prefix("inv").and_then(crate::editor::options::long));
            let Some(name) = long else { continue };
            if out.iter().any(|o| o.name == name) {
                continue;
            }
            // A flag is a Boolean (`optval_as_tv`).
            let flag = self.buf.opts.kind(name) == Some(crate::editor::options::OptKind::Flag);
            let as_tv = |v: Option<super::Value>| v.map(|v| if flag { super::Value::Bool(matches!(v, super::Value::Int(n) if n != 0)) } else { v });
            let local = as_tv(self.buf.opts.lookup(name));
            let g = as_tv(global.lookup(name));
            let used = match scope {
                crate::editor::options::Scope::Global => g.clone(),
                crate::editor::options::Scope::Both if GLOBAL_LOCAL.contains(&name) => g.clone(),
                _ => local.clone(),
            };
            out.push(OptOld { name, used, global: g, local });
        }
        out
    }

    /// After a `:set`: `FileType` for 'filetype' (`did_set_option`), then `OptionSet` for every option set
    /// (`apply_optionset_autocmd`).
    // shortcut: the autocommands run once the whole `:set` is done, not after each of its options; a `:set` of several
    // options whose autocommands look at the others sees all of them set, when `do_set` is ported option by option.
    pub(in crate::editor) fn options_after(&mut self, olds: Vec<OptOld>, touched: &[&'static str], scope: crate::editor::options::Scope, modeline: bool) {
        use crate::editor::options::Scope;
        let mut seen: Vec<&str> = Vec::new();
        for &name in touched {
            if seen.contains(&name) {
                continue;
            }
            seen.push(name);
            let Some(old) = olds.iter().find(|o| o.name == name) else { continue };
            let new = if scope == Scope::Global { self.global_option(name) } else { self.buf.opts.lookup(name) };
            let new = new.map(|v| if matches!(old.used, Some(super::Value::Bool(_))) { super::Value::Bool(matches!(v, super::Value::Int(n) if n != 0)) } else { v });
            if name == "filetype" && scope != Scope::Global {
                let changed = new.as_ref().map(super::Value::text) != old.used.as_ref().map(super::Value::text);
                if !modeline || changed {
                    self.do_filetype_autocmd(changed);
                }
            }
            // `starting`, or an `OptionSet` that runs already.
            let ty = self.vim_vars.borrow().get("option_type").map(super::Value::text).unwrap_or_default();
            if !self.scripts.started || !ty.is_empty() || !self.au.has_event(EVENT_OPTIONSET) {
                continue;
            }
            let v = |x: &Option<super::Value>| x.clone().unwrap_or(super::Value::Str("".into()));
            let local = scope == Scope::Local || modeline;
            let set = |e: &mut Self, k: &str, x: super::Value| {
                e.vim_vars.borrow_mut().insert(k.into(), x);
            };
            set(self, "option_old", v(&old.used));
            set(self, "option_new", v(&new));
            set(self, "option_type", super::Value::Str(if local { "local" } else { "global" }.into()));
            match scope {
                _ if modeline => {
                    set(self, "option_command", super::Value::Str("modeline".into()));
                    set(self, "option_oldlocal", v(&old.used));
                }
                Scope::Local => {
                    set(self, "option_command", super::Value::Str("setlocal".into()));
                    set(self, "option_oldlocal", v(&old.used));
                }
                Scope::Global => {
                    set(self, "option_command", super::Value::Str("setglobal".into()));
                    set(self, "option_oldglobal", v(&old.used));
                }
                Scope::Both => {
                    set(self, "option_command", super::Value::Str("set".into()));
                    set(self, "option_oldlocal", v(&old.local));
                    set(self, "option_oldglobal", v(&old.global));
                }
            }
            self.apply_autocmds(EVENT_OPTIONSET, Some(name), None, false, None);
            // `reset_v_option_vars`.
            for k in ["option_new", "option_old", "option_oldlocal", "option_oldglobal", "option_type", "option_command"] {
                set(self, k, super::Value::Str("".into()));
            }
        }
    }
}

/// `check_nomodeline`: `<nomodeline>` first means the modelines are not applied after the autocommands.
fn check_nomodeline(arg: &str) -> (bool, &str) {
    match arg.strip_prefix("<nomodeline>") {
        Some(r) => (false, skipwhite(r)),
        None => (true, arg),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    #[cfg_attr(miri, ignore = "no unsafe")]
    fn events_and_ei() {
        assert_eq!(event_name2nr("bufread,x"), (EVENT_BUFREADPOST, "x"));
        assert_eq!(event_name2nr("Nope").0, NUM_EVENTS);
        assert!(check_ei("all,-BufEnter", false));
        assert!(!check_ei("User", true));
        assert!(!check_ei("Nope", false));
        assert!(event_ignored(EVENT_USER, "all", true));
        assert!(!event_ignored(EVENT_USER, "all", false));
        assert!(!event_ignored(EVENT_BUFENTER, "all,-BufEnter", true));
        assert_eq!(aucmd_span_pattern(",,*.{c,h},x"), (2, 7));
    }
}
