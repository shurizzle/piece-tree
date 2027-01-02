//! Autocommands (`autocmd.c` of Neovim): `:autocmd`, `:augroup`, `:doautocmd`, `:doautoall`, `exists('#...')`, and
//! `apply_autocmds_group`, which runs the commands of an event through `do_cmdline` (`getnextac`).

use std::collections::HashMap;
use std::rc::Rc;

use regex::Regex;

use super::auevents::{EVENT_NAMES, *};
use super::cmdline::skipwhite;
use super::docmd::{Frame, ReaderBase};
use super::value::Value;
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
const DEFAULT_GROUPS: [&str; 6] = [
    "nvim.popupmenu",
    "nvim.terminal",
    "nvim.cmdwin",
    "nvim.swapfile",
    "nvim.tty",
    // Only without a terminal at startup: `Editor::tty_startup` drops it.
    "nvim.tty.attach",
];

/// `AutoPat`: a pattern of one or more autocommands that follow each other.
pub(in crate::editor) struct AutoPat {
    group: i32,
    pat: String,
    /// The buffer of a `<buffer=N>` pattern, 0 for a file pattern.
    buflocal_nr: usize,
    allow_dirs: bool,
    /// The regex of a file pattern, matching case and ignoring it: `match_file_pat` compiles it with `rm_ic = p_fic` each time.
    re: Option<[Regex; 2]>,
}

/// `AutoCmd`: a command of an event; `pat` is None once it is deleted (it goes at `au_cleanup`).
struct AutoCmd {
    pat: Option<Rc<AutoPat>>,
    /// `handler_cmd`; empty when `callback` is the handler.
    cmd: String,
    /// `handler_fn`: the name of the Vim function `nvim_create_autocmd()` was given.
    callback: Option<String>,
    /// A Lua callback of Neovim's runtime, ported (`handler_fn` of a Lua function).
    native: Option<NativeAu>,
    /// The number `nvim_create_autocmd()` gave (0 for `:autocmd`), and its `desc`.
    id: i64,
    desc: Option<String>,
    once: bool,
    nested: bool,
    /// `script_ctx`: the script and the line it was defined at.
    sid: usize,
    lnum: usize,
}

/// The Lua callbacks of Neovim's runtime that rim runs natively: the buffer-local autocommands of `cmdwin.lua`.
#[derive(Clone, Copy)]
pub(in crate::editor) enum NativeAu {
    CmdwinWinClosed,
    CmdwinBufWinLeave,
    /// The `TermResponse` handler of `detect_background` (`_core/defaults.lua`, over `vim.tty.request`): `sync` at startup.
    TtyBackground {
        sync: bool,
        lua: u32,
    },
    /// The `TermResponse` handlers of `detect_termguicolors`: the XTGETTCAP answer (`vim.tty.query`) and the DECRQSS one after an SGR.
    TtyTgcQuery(u32),
    TtyTgcSgr(u32),
    /// The `VimEnter` handler of `setoption` that sets 'termguicolors' once Neovim has started.
    TtySetTgc(u32),
    /// The `Progress` handler of `nvim.progress` that writes OSC 9;4 progress bars to the terminal.
    TtyProgress(u32),
}

impl AutoCmd {
    /// `aucmd_handler_to_string`: the command, or `callback_to_string` of the function.
    fn handler_str(&self) -> String {
        match (&self.callback, self.native) {
            // shortcut: `N` of `<Lua N: ...>` is the number `nvim --clean --headless` 0.13 gives the first command-line window (a Lua
            // function reference counts every function Lua made before and reuses the freed ones: in a terminal it depends on which
            // queries were answered and when) and `nvim_get_autocmds()` gives no `callback` (Neovim: `function('<lambda>N')`), port if
            // rim ever counts them.
            (_, Some(NativeAu::CmdwinWinClosed)) => "<Lua 197: vim/_core/cmdwin:119>".into(),
            (_, Some(NativeAu::CmdwinBufWinLeave)) => "<Lua 198: vim/_core/cmdwin:138>".into(),
            // The number `nvim --clean` 0.13 in a terminal gives it: `TtyDetect::lua_ref` counts the functions the startup detection makes.
            (
                _,
                Some(
                    NativeAu::TtyBackground { lua, .. }
                    | NativeAu::TtyTgcQuery(lua)
                    | NativeAu::TtyTgcSgr(lua),
                ),
            ) => {
                format!("<Lua {lua}: vim/tty:37>")
            }
            (_, Some(NativeAu::TtySetTgc(lua))) => format!("<Lua {lua}: vim/_core/defaults:832>"),
            (_, Some(NativeAu::TtyProgress(lua))) => {
                format!("<Lua {lua}: vim/_core/defaults:1108>")
            }
            (Some(f), None) => format!("<vim function: {f}>"),
            (None, None) => self.cmd.clone(),
        }
    }

    /// A function is the handler (shown in `SpecialKey`).
    fn has_fn(&self) -> bool {
        self.callback.is_some() || self.native.is_some()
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
    /// `last_mode` of `state.c`: the mode `ModeChanged` last told of.
    pub(in crate::editor) last_mode: String,
    /// `last_cursormoved_win` and `last_cursormoved`: the window and the cursor `CursorMoved` and `CursorMovedI` last saw; a line
    /// of `usize::MAX` (`lnum = 0`) when an edit touched the cursor line.
    pub(in crate::editor) last_cursormoved: Option<(usize, usize, usize)>,
    /// `getout` ran: the events of leaving are given once.
    did_getout: bool,
    /// `pending_vimresume`: `VimSuspend` fired, `VimResume` is next.
    pending_vimresume: bool,
    /// `deferred_events`: the events `aucmd_defer` queued (`MarkSet`), with their buffer and `v:event`.
    deferred: Vec<Deferred>,
    /// The size of the terminal `VimResized` last saw (`Rows`, `Columns`).
    pub(in crate::editor) term_size: Option<(usize, usize)>,
    /// `did_initial_scroll_size_snapshot`.
    did_scroll_snapshot: bool,
    /// `recursive` of `may_trigger_win_scrolled_resized`.
    scrolled_recursive: bool,
    /// `did_cursorhold`: `CursorHold` fired, or the key read is not the first of a command; a key typed clears it.
    pub(in crate::editor) did_cursorhold: bool,
    /// `recursive` of `do_autocmd_dirchanged`.
    dir_recursive: bool,
    /// `recursive` of `do_autocmd_textyankpost`.
    yank_recursive: bool,
    /// `recursive` of `put_do_autocmd`.
    put_recursive: bool,
    /// `next_autocmd_id` of `api/autocmd.c`.
    pub(in crate::editor) next_autocmd_id: i64,
    /// The buffer that left its last window and whose `BufWinLeave` waits for `close_buffer`.
    pub(in crate::editor) left: Option<usize>,
    /// The buffer whose `BufUnload`, `BufDelete` and `BufWipeout` ran while it was still current (`buf_win_leave`): the
    /// `close_buffer_action` after the switch frees it without them.
    pub(in crate::editor) freed: Option<usize>,
    /// The buffer just entered was read from its file: `BufReadPre`/`BufReadPost` wait for `enter_events`.
    pub(in crate::editor) read: bool,
    /// The file of the buffer entered could not be opened (`readfile` failed): `open_buffer` gives only `BufEnter`.
    pub(in crate::editor) read_failed: bool,
}

/// A deferred event: its number, its pattern, its buffer and its `v:event`.
type Deferred = (usize, String, usize, Vec<(&'static str, Value)>);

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
            last_mode: "n".into(),
            last_cursormoved: None,
            did_cursorhold: false,
            did_scroll_snapshot: false,
            did_getout: false,
            pending_vimresume: false,
            deferred: Vec::new(),
            term_size: None,
            scrolled_recursive: false,
            dir_recursive: false,
            yank_recursive: false,
            put_recursive: false,
            next_autocmd_id: 1,
            left: None,
            freed: None,
            read: false,
            read_failed: false,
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
        (
            EVENT_FILEAPPENDCMD,
            EVENT_FILEAPPENDPRE,
            EVENT_FILEAPPENDPOST,
        )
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
    (
        EVENT_NAMES
            .iter()
            .find(|e| e.0.eq_ignore_ascii_case(name))
            .map_or(NUM_EVENTS, |e| e.1),
        rest,
    )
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
        if ei.len() >= 3
            && ei[..3].eq_ignore_ascii_case("all")
            && matches!(ei.as_bytes().get(3), None | Some(b','))
        {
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
        if ei.len() >= 3
            && ei[..3].eq_ignore_ascii_case("all")
            && matches!(ei.as_bytes().get(3), None | Some(b','))
        {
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
    s.chars()
        .map(|c| crate::editor::graphemes::transchar(c).unwrap_or_else(|| c.to_string()))
        .collect()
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

    /// Undoes the `augroup_add` of `name` when it is the last group made and nothing refers to it yet.
    pub(in crate::editor) fn augroup_drop_last(&mut self, name: &str) {
        if let Some((n, id)) = self.groups.last()
            && n == name
            && *id == self.next_id - 1
        {
            let id = *id;
            self.groups.pop();
            self.names.remove(&id);
            self.next_id -= 1;
        }
    }

    /// `expand_get_augroup_name`: the names of the groups by number, `END` last.
    pub(in crate::editor) fn augroup_names(&self) -> Vec<String> {
        (1..=self.next_id)
            .filter_map(|g| self.augroup_name(g))
            .map(String::from)
            .collect()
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
            if self.events[event][i]
                .pat
                .as_ref()
                .is_some_and(|p| p.group == group)
            {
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
            Some(AuInfo {
                group: ap.group,
                pat: &ap.pat,
                buflocal_nr: ap.buflocal_nr,
                id: ac.id,
                desc: ac.desc.as_deref(),
                cmd: &ac.cmd,
                callback: ac.callback.as_deref(),
                once: ac.once,
            })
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
            return Err(if have_group {
                format!("E216: No such event: {pat}")
            } else {
                format!("E216: No such group or event: {pat}")
            });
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
                return digits.parse::<u64>().map_or(usize::MAX, |n| {
                    usize::try_from(n.min(i32::MAX as u64)).unwrap_or(0)
                });
            }
        }
        0
    }

    /// `aupat_normalize_buflocal_pat`.
    pub(in crate::editor) fn normalize_buflocal(&self, pat: &str) -> (String, usize) {
        let nr = self.buflocal_nr(pat);
        (
            format!("<buffer={}>", if nr == 0 { self.buf.id } else { nr }),
            nr,
        )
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
                out.push_str(if *id > 0 {
                    name
                } else {
                    self.au.augroup_name(*id).unwrap_or("")
                });
                out.push_str("  ");
            }
            self.info_puts(out);
        }
    }

    /// `augroup_del` in its legacy mode (`:augroup!`): a group that still has autocommands becomes "--Deleted--".
    fn augroup_del(&mut self, name: &str) {
        if let Err(m) = self.augroup_del_mode(Some(name), -1, true) {
            self.error(m);
        }
    }

    /// `augroup_del`: `legacy` keeps the autocommands of a group still in use (the group becomes "--Deleted--"), else they
    /// go with it. `id_for_error` > 0 is the id the group was looked up by, for the error. `Err` is the error message.
    pub(in crate::editor) fn augroup_del_mode(
        &mut self,
        name: Option<&str>,
        id_for_error: i32,
        legacy: bool,
    ) -> Result<(), String> {
        let group = name.map_or(AUGROUP_ERROR, |n| self.au.augroup_find(n));
        if group == AUGROUP_ERROR {
            let name = name.unwrap_or("[NULL]");
            return Err(if id_for_error > 0 {
                format!("E367: No such group id: {id_for_error} \"{name}\"")
            } else {
                format!("E367: No such group: \"{name}\"")
            });
        }
        let name = name.unwrap_or_default();
        if group == self.au.current {
            return Err("E936: Cannot delete the current group".into());
        }
        if legacy {
            if self
                .au
                .events
                .iter()
                .flatten()
                .any(|ac| ac.pat.as_ref().is_some_and(|p| p.group == group))
            {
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
                    if self.au.events[event][i]
                        .pat
                        .as_ref()
                        .is_some_and(|p| p.group == group)
                    {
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
            while end < b.len()
                && (!matches!(b[end], b' ' | b'\t') || (end > 0 && b[end - 1] == b'\\'))
            {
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
                    let r = if f == "++once" {
                        flag_get(&mut once, &mut cmd, f)
                    } else {
                        flag_get(&mut nested, &mut cmd, f)
                    };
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
            // `msg_puts_title`.
            let mut title = crate::editor::messages::MsgBuf::default();
            title.puts_hl("--- Autocommands ---", "Title");
            let mut rows = vec![title];
            if all {
                for event in 0..NUM_EVENTS {
                    self.au_show_for_event(&mut rows, group, event, &pat_s);
                }
            } else {
                let (event, _) = event_name2nr(events);
                self.au_show_for_event(&mut rows, group, event, &pat_s);
            }
            self.info_rows_each_marked_after_nl(rows);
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
    /// The names of the group and the event are in `Title` (a deleted group in `ErrorMsg`), a callback in `SpecialKey`.
    fn au_show_for_event(
        &self,
        rows: &mut Vec<crate::editor::messages::MsgBuf>,
        group: i32,
        event: usize,
        pat: &str,
    ) {
        use crate::editor::messages::MsgBuf;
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
                pats.push(if is_buflocal(p) {
                    self.normalize_buflocal(p).0
                } else {
                    p.to_string()
                });
                rest = &rest[s + len..];
            }
            if pats.is_empty() {
                return;
            }
        }
        let verbose = self.buf.opts.verbose > 0;
        let names = if verbose {
            self.script_names()
        } else {
            Default::default()
        };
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
                    rows.push(MsgBuf::default());
                    let row = rows.last_mut().unwrap();
                    if ap.group != AUGROUP_DEFAULT {
                        match self
                            .au
                            .augroup_name(ap.group)
                            .filter(|_| ap.group != AUGROUP_DELETED)
                        {
                            Some(n) => row.puts_hl(n, "Title"),
                            None => row.puts_hl("--Deleted--", "ErrorMsg"),
                        }
                        row.puts("  ");
                    }
                    row.puts_hl(event_nr2name(event), "Title");
                }
                let mut col = rows.last().map_or(0, |r| r.at_end().1);
                if !last_ap.is_some_and(|l| Rc::ptr_eq(l, ap)) {
                    last_ap = Some(ap);
                    rows.push(MsgBuf::default());
                    let row = rows.last_mut().unwrap();
                    row.puts("    ");
                    row.outtrans(&ap.pat);
                    col = 4 + crate::editor::messages::cells(&transstr(&ap.pat));
                }
                // `msg_advance(14)`, after a new line when the pattern reached that column.
                if col >= 14 {
                    rows.push(MsgBuf::default());
                    col = 0;
                }
                let row = rows.last_mut().unwrap();
                row.puts(&" ".repeat(14 - col));
                let handler = ac.handler_str();
                match &ac.desc {
                    // `snprintf` into 100 bytes.
                    Some(d) => {
                        let mut m = if ac.has_fn() {
                            format!(" [{d}]")
                        } else {
                            format!("{handler} [{d}]")
                        };
                        if m.len() > 99 {
                            m.truncate(m.floor_char_boundary(99));
                        }
                        if ac.has_fn() {
                            row.puts_hl(&handler, "SpecialKey");
                        }
                        row.outtrans(&m);
                    }
                    None if ac.has_fn() => row.puts_hl(&handler, "SpecialKey"),
                    None => row.outtrans(&handler),
                }
                if verbose && ac.sid != 0 {
                    let file = names
                        .get(&ac.sid)
                        .cloned()
                        .unwrap_or_else(|| format!("anonymous :source (script id {})", ac.sid));
                    rows.push(MsgBuf::default());
                    let row = rows.last_mut().unwrap();
                    row.puts(&format!(
                        "\tLast set from {file}{}",
                        if ac.lnum > 0 {
                            format!(" line {}", ac.lnum)
                        } else {
                            String::new()
                        }
                    ));
                }
            }
        }
    }

    /// `do_autocmd_event`: for one event, deletes (`del`) and adds (`cmd` not empty) autocommands. False on failure.
    #[allow(clippy::too_many_arguments)]
    pub(in crate::editor) fn do_autocmd_event(
        &mut self,
        event: usize,
        pat: &str,
        once: bool,
        nested: bool,
        cmd: &str,
        del: bool,
        group: i32,
    ) -> bool {
        let findgroup = if group == AUGROUP_ALL {
            self.au.current
        } else {
            group
        };
        if del
            && cmd.is_empty()
            && event == EVENT_SWAPEXISTS
            && findgroup == self.au.augroup_find("nvim.swapfile")
        {
            self.swap_state.default_swapfile = false;
        }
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
            let p = if is_buflocal(raw) {
                self.normalize_buflocal(raw).0
            } else {
                raw.to_string()
            };
            if del {
                for i in 0..self.au.events[event].len() {
                    if self.au.events[event][i]
                        .pat
                        .as_ref()
                        .is_some_and(|ap| ap.group == findgroup && ap.pat == p)
                    {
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
    fn autocmd_register(
        &mut self,
        event: usize,
        pat: &str,
        group: i32,
        once: bool,
        nested: bool,
        cmd: &str,
    ) -> bool {
        self.autocmd_register_id(0, event, pat, group, once, nested, None, cmd, None)
    }

    /// `autocmd_register` with the `id`, `desc` and `callback` of `nvim_create_autocmd()`.
    #[allow(clippy::too_many_arguments)]
    pub(in crate::editor) fn autocmd_register_id(
        &mut self,
        id: i64,
        event: usize,
        pat: &str,
        group: i32,
        once: bool,
        nested: bool,
        desc: Option<&str>,
        cmd: &str,
        callback: Option<&str>,
    ) -> bool {
        // The turns of 'modified' before the first `OptionSet` autocommand were not queued (`has_event`).
        self.queue_modified_turns(true);
        let findgroup = if group == AUGROUP_ALL {
            self.au.current
        } else {
            group
        };
        let buflocal = is_buflocal(pat);
        let (pat, buflocal_nr) = if buflocal {
            self.normalize_buflocal(pat)
        } else {
            (pat.to_string(), 0)
        };
        // The pattern of the last autocommand is used again when it is the same.
        let last = self.au.events[event]
            .iter()
            .rev()
            .find_map(|ac| ac.pat.as_ref().map(Some))
            .flatten();
        let ap = match last.filter(|ap| ap.group == findgroup && ap.pat == pat) {
            Some(ap) => ap.clone(),
            None => {
                let (allow_dirs, re) = if buflocal {
                    if buflocal_nr == 0 || self.buffer(buflocal_nr).is_none() {
                        self.error(format!(
                            "E680: <buffer={buflocal_nr}>: invalid buffer number"
                        ));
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
                        Ok((reg, dirs)) => match (
                            crate::editor::bufarg::vim_regex_ic(&reg, false),
                            crate::editor::bufarg::vim_regex_ic(&reg, true),
                        ) {
                            (Some(re), Some(re_ic)) => (dirs, Some([re, re_ic])),
                            _ => return false,
                        },
                    }
                };
                // The state `ModeChanged`, `CursorMoved` and `CursorMovedI` compare with starts with the first autocommand.
                if event == EVENT_MODECHANGED && !self.au.has_event(EVENT_MODECHANGED) {
                    self.au.last_mode = self.get_mode();
                }
                if matches!(event, EVENT_CURSORMOVED | EVENT_CURSORMOVEDI)
                    && !self.au.has_event(event)
                {
                    self.au.last_cursormoved = Some(self.cursor_au());
                }
                if matches!(event, EVENT_WINSCROLLED | EVENT_WINRESIZED)
                    && !self.au.has_event(EVENT_WINSCROLLED)
                    && !self.au.has_event(EVENT_WINRESIZED)
                {
                    self.snapshot_windows_scroll_size();
                }
                Rc::new(AutoPat {
                    group: findgroup,
                    pat,
                    buflocal_nr,
                    allow_dirs,
                    re,
                })
            }
        };
        let (sid, lnum) = self.current_sctx();
        self.au.events[event].push(AutoCmd {
            pat: Some(ap),
            cmd: cmd.to_string(),
            callback: callback.map(String::from),
            native: None,
            id,
            desc: desc.map(String::from),
            once,
            nested,
            sid,
            lnum,
        });
        true
    }

    /// `nvim_create_autocmd(event, {buffer = buf, nested = true, callback = ...})` of a Lua callback of the runtime that rim runs
    /// natively.
    pub(in crate::editor) fn autocmd_register_native(
        &mut self,
        event: usize,
        buf: usize,
        native: NativeAu,
    ) {
        let id = self.au.next_autocmd_id;
        self.au.next_autocmd_id += 1;
        if self.autocmd_register_id(
            id,
            event,
            &format!("<buffer={buf}>"),
            AUGROUP_DEFAULT,
            false,
            true,
            None,
            "",
            None,
        ) && let Some(ac) = self.au.events[event].last_mut()
        {
            // The script context of a Lua callback is Lua, not the script that opened the window.
            (ac.native, ac.sid, ac.lnum) = (Some(native), 0, 0);
        }
    }

    /// `nvim_create_autocmd(event, {group = group, nested = true, callback = ...})` of a Lua callback of the runtime that rim runs
    /// natively, for every file (`*`).
    pub(in crate::editor) fn autocmd_register_native_group(
        &mut self,
        event: usize,
        group: i32,
        once: bool,
        native: NativeAu,
    ) -> i64 {
        let id = self.au.next_autocmd_id;
        self.au.next_autocmd_id += 1;
        if self.autocmd_register_id(id, event, "*", group, once, true, None, "", None)
            && let Some(ac) = self.au.events[event].last_mut()
        {
            (ac.native, ac.sid, ac.lnum) = (Some(native), 0, 0);
        }
        id
    }

    /// `nvim_create_autocmd()` of a Lua callback for `*` in `group`, not nested, with a description.
    pub(in crate::editor) fn autocmd_register_native_desc(
        &mut self,
        event: usize,
        group: i32,
        desc: Option<&str>,
        native: NativeAu,
    ) -> i64 {
        let id = self.au.next_autocmd_id;
        self.au.next_autocmd_id += 1;
        if self.autocmd_register_id(id, event, "*", group, false, false, desc, "", None)
            && let Some(ac) = self.au.events[event].last_mut()
        {
            (ac.native, ac.sid, ac.lnum) = (Some(native), 0, 0);
        }
        id
    }

    /// `get_v_event` + `restore_v_event` around `run`: `v:event` (the same Dictionary) holds `items`, read-only, while it runs,
    /// then its old items again; a reference kept to it sees them go.
    pub(in crate::editor) fn with_v_event<R>(
        &mut self,
        items: Vec<(&str, Value)>,
        run: impl FnOnce(&mut Self) -> R,
    ) -> R {
        use super::value::{DI_FIX, DI_RO, DictItem, Lock};
        let d = match self.vim_vars.borrow().get("event") {
            Some(Value::Dict(d)) => d.clone(),
            _ => {
                let Value::Dict(d) = Value::dict(Default::default()) else {
                    unreachable!()
                };
                d
            }
        };
        self.vim_vars
            .borrow_mut()
            .insert("event".into(), Value::Dict(d.clone()));
        let saved = std::mem::take(&mut d.borrow_mut().map);
        for (k, v) in items {
            d.borrow_mut().map.insert(
                k.into(),
                DictItem {
                    tv: v,
                    lock: Lock::Unlocked,
                    flags: DI_RO | DI_FIX,
                },
            );
        }
        let r = run(self);
        d.borrow_mut().map = saved;
        r
    }

    /// `do_autocmd_dirchanged` of a command (`kCdCauseManual`): `DirChangedPre` (`pre`, `v:event.directory`) or `DirChanged`
    /// (`v:event.cwd`), the pattern is the scope, `<afile>` the directory.
    pub(in crate::editor) fn do_autocmd_dirchanged(
        &mut self,
        dir: &str,
        scope: &str,
        changed_window: bool,
        pre: bool,
    ) {
        self.do_autocmd_dirchanged_pat(dir, scope, scope, changed_window, pre);
    }

    /// `do_autocmd_dirchanged` with the pattern apart from the scope (`auto` for `kCdCauseAuto`).
    pub(in crate::editor) fn do_autocmd_dirchanged_pat(
        &mut self,
        dir: &str,
        scope: &str,
        pattern: &str,
        changed_window: bool,
        pre: bool,
    ) {
        let event = if pre {
            EVENT_DIRCHANGEDPRE
        } else {
            EVENT_DIRCHANGED
        };
        if self.au.dir_recursive || !self.au.has_event(event) {
            return;
        }
        self.au.dir_recursive = true;
        let items = vec![
            (
                if pre { "directory" } else { "cwd" },
                Value::Str(dir.into()),
            ),
            ("scope", Value::Str(scope.into())),
            ("changed_window", Value::Bool(changed_window)),
        ];
        self.with_v_event(items, |e| {
            let id = e.buf.id;
            e.apply_autocmds(event, Some(pattern), Some(dir), false, Some(id));
        });
        self.au.dir_recursive = false;
    }

    /// `get_mode` of `state.c`: what `mode(1)` gives and `ModeChanged` compares.
    // shortcut: no Ex mode, terminal and `gR` (`Rv`, `niV`) in rim, so their letters are never given; when rim gets them, add
    // them here.
    pub(in crate::editor) fn get_mode(&self) -> String {
        use crate::editor::{Mode, VKind};
        // `MODE_ASKMORE`: `-- More --` waits before the last page.
        if self.msgs.more_busy
            || self
                .msgs
                .pager
                .is_some_and(|top| top + self.msgs.page < self.msgs.total)
        {
            return "rm".into();
        }
        if self.msgs.waiting {
            return "r".into();
        }
        match &self.mode {
            Mode::Confirm => "r?".into(),
            Mode::Insert => format!(
                "{}{}",
                match self.replacing {
                    Some(crate::editor::replace::Replace::Virtual) => "Rv",
                    Some(_) => "R",
                    None => "i",
                },
                if self.ins_compl_active() {
                    "c"
                } else if self.compl.mode == crate::editor::insexpand::Cx::NotDefinedYet {
                    "x"
                } else {
                    ""
                }
            ),
            Mode::Command(_) | Mode::Search(_) | Mode::Expr(_) => {
                if self.line_over { "cr" } else { "c" }.into()
            }
            // `CTRL-O` in Select mode: Visual mode for one command, then Select mode again (`restart_VIsual_select`): `vs`.
            Mode::Visual(kind) => format!(
                "{}{}",
                match (kind, self.select) {
                    (VKind::Char, false) => "v",
                    (VKind::Line, false) => "V",
                    (VKind::Block, false) => "\x16",
                    (VKind::Char, true) => "s",
                    (VKind::Line, true) => "S",
                    (VKind::Block, true) => "\x13",
                },
                if !self.select && self.restart_select != 0 {
                    "s"
                } else {
                    ""
                }
            ),
            Mode::Normal => {
                let mut m = String::from("n");
                if self.finish_op {
                    m.push('o');
                    // `motion_force`: `v`, `V` or `Ctrl-V` typed after the operator.
                    if let Some(c @ ('v' | 'V' | '\x16')) = self.pending.chars().last()
                        && self.pending.len() > 1
                    {
                        m.push(c);
                    }
                } else if self.insert_one.is_some() {
                    m.push('i');
                    m.push(match self.replacing {
                        Some(crate::editor::replace::Replace::Virtual) => 'V',
                        Some(_) => 'R',
                        None => 'I',
                    });
                }
                m
            }
        }
    }

    /// `may_trigger_modechanged`: `ModeChanged` when the mode is not the one it last told of; the pattern is `old:new`.
    pub(in crate::editor) fn may_trigger_modechanged(&mut self) {
        // `wait_return` never gets here: the main loop is not back until its key.
        if !self.au.has_event(EVENT_MODECHANGED) || self.interrupted || self.msgs.waiting {
            return;
        }
        let cur = self.get_mode();
        if cur == self.au.last_mode {
            return;
        }
        let last = self.au.last_mode.clone();
        let pat = format!("{last}:{cur}");
        let items = vec![
            ("new_mode", Value::Str(cur.as_str().into())),
            ("old_mode", Value::Str(last.as_str().into())),
        ];
        self.with_v_event(items, |e| {
            let id = e.buf.id;
            e.apply_autocmds(EVENT_MODECHANGED, Some(&pat), None, false, Some(id));
        });
        self.au.last_mode = cur;
    }

    /// `ins_apply_autocmds`: an autocommand that changed the text leaves Insert mode ready for the next change (`u_save`).
    pub(in crate::editor) fn ins_apply_autocmds(&mut self, event: usize) -> bool {
        let (id, tick) = (self.buf.id, self.buf.changedtick);
        let r = self.apply_autocmds(event, None, None, false, Some(id));
        if tick != self.buf.changedtick {
            self.u_save(self.win.line + 1, self.win.line + 2);
        }
        r
    }

    /// `changed_common`: an edit of the lines `lnum` to `lnume` (excluded, from 0) that adds `xtra` lines always gives `CursorMoved`
    /// when it touches the cursor line.
    pub(in crate::editor) fn cursormoved_changed(
        &mut self,
        lnum: usize,
        lnume: usize,
        xtra: isize,
    ) {
        let line = self.win.line;
        if let Some(last) = &mut self.au.last_cursormoved
            && last.0 == self.win.id
            && lnum <= line
            && lnume as isize + xtra.abs() > line as isize
        {
            last.1 = usize::MAX;
        }
    }

    fn cursor_au(&self) -> (usize, usize, usize) {
        (self.win.id, self.win.line, self.win.col)
    }

    /// `normal_check`: the events Normal and Visual mode fire before they read the first key of a command; not inside `:normal`, a
    /// `.` (the stuff buffer) or a command. `waiting`: the loop is about to wait for a key (`SafeState`).
    pub(in crate::editor) fn normal_check_au(&mut self, waiting: bool) {
        use crate::editor::Mode;
        if self.exec_normal > 0
            || self.replaying
            || !self.pending.is_empty()
            || !matches!(self.mode, Mode::Normal | Mode::Visual(_))
        {
            return;
        }
        // `normal_check_stuff_buffer`.
        self.may_check_timestamps();
        let id = self.buf.id;
        if !self.finish_op
            && self.au.has_event(EVENT_CURSORMOVED)
            && self.au.last_cursormoved != Some(self.cursor_au())
        {
            self.apply_autocmds(EVENT_CURSORMOVED, None, None, false, Some(id));
            self.au.last_cursormoved = Some(self.cursor_au());
        }
        if !self.finish_op
            && self.au.has_event(EVENT_TEXTCHANGED)
            && self.buf.last_changedtick != self.buf.changedtick
        {
            self.apply_autocmds(EVENT_TEXTCHANGED, None, None, false, Some(id));
            self.buf.last_changedtick = self.buf.changedtick;
        }
        self.may_trigger_win_scrolled_resized();
        if waiting {
            self.may_trigger_safestate(!self.finish_op && self.insert_one.is_none());
        }
        self.diff_normal_check();
    }

    /// `ins_redraw(true)`: the events Insert mode fires before it waits for a key (none while keys wait: `char_avail()`).
    pub(in crate::editor) fn ins_redraw_au(&mut self) {
        // `insert_check`: if there is no typeahead may check for timestamps (e.g., for when a menu invoked a shell command).
        if self.mode == crate::editor::Mode::Insert {
            self.may_check_timestamps();
        }
        if self.char_avail() || self.mode != crate::editor::Mode::Insert {
            return;
        }
        if self.au.has_event(EVENT_CURSORMOVEDI)
            && self.au.last_cursormoved != Some(self.cursor_au())
        {
            // An autocommand may call `getcurpos()`.
            self.update_curswant();
            self.ins_apply_autocmds(EVENT_CURSORMOVEDI);
            self.au.last_cursormoved = Some(self.cursor_au());
        }
        let pum = self.pum_visible();
        if self.au.has_event(EVENT_TEXTCHANGEDI)
            && self.buf.last_changedtick_i != self.buf.changedtick
            && !pum
        {
            let (id, tick) = (self.buf.id, self.buf.changedtick);
            self.apply_autocmds(EVENT_TEXTCHANGEDI, None, None, false, Some(id));
            self.buf.last_changedtick_i = self.buf.changedtick;
            if tick != self.buf.changedtick {
                self.u_save(self.win.line + 1, self.win.line + 2);
            }
        }
        // `TextChangedP` while the pop-up menu is displayed: `TextChangedI` will be triggered when it closes.
        if self.au.has_event(EVENT_TEXTCHANGEDP)
            && self.buf.last_changedtick_pum != self.buf.changedtick
            && pum
        {
            let (id, tick) = (self.buf.id, self.buf.changedtick);
            self.apply_autocmds(EVENT_TEXTCHANGEDP, None, None, false, Some(id));
            self.buf.last_changedtick_pum = self.buf.changedtick;
            if tick != self.buf.changedtick {
                self.u_save(self.win.line + 1, self.win.line + 2);
            }
        }
        self.may_trigger_win_scrolled_resized();
        self.may_trigger_safestate(!self.ins_compl_active() && !pum);
    }

    /// What `WinScrolled` and `WinResized` look at in each window, in layout order: its id, 'eventignorewin', and its width, height,
    /// top line, `w_topfill`, `w_leftcol` and `w_skipcol` (as `winsaveview()` gives them).
    fn scroll_sizes(&self) -> Vec<(usize, String, [i64; 6])> {
        let rects = self.win_rects();
        rects
            .iter()
            .map(|&(id, r)| {
                let w = if id == self.win.id {
                    &self.win
                } else {
                    self.windows
                        .iter()
                        .find(|w| w.id == id)
                        .expect("a window of the layout")
                };
                let skipcol = if w.opts.wrap { w.top_sub as i64 } else { 0 };
                (
                    id,
                    w.opts.fold.eventignorewin.clone(),
                    [
                        r.w as i64,
                        r.h.saturating_sub(1) as i64,
                        w.top as i64 + 1,
                        w.topfill,
                        w.left as i64,
                        skipcol,
                    ],
                )
            })
            .collect()
    }

    fn set_last_scroll(&mut self, id: usize, v: [i64; 6]) {
        if id == self.win.id {
            self.win.last_scroll = v;
        } else if let Some(w) = self.windows.iter_mut().find(|w| w.id == id) {
            w.last_scroll = v;
        }
    }

    fn last_scroll(&self, id: usize) -> [i64; 6] {
        if id == self.win.id {
            self.win.last_scroll
        } else {
            self.windows
                .iter()
                .find(|w| w.id == id)
                .map_or([0; 6], |w| w.last_scroll)
        }
    }

    /// `snapshot_windows_scroll_size`.
    pub(in crate::editor) fn snapshot_windows_scroll_size(&mut self) {
        for (id, _, v) in self.scroll_sizes() {
            self.set_last_scroll(id, v);
        }
    }

    /// `may_make_initial_scroll_size_snapshot`: after the first screen; `WinScrolled` waits for it.
    pub(in crate::editor) fn may_make_initial_scroll_size_snapshot(&mut self) {
        if !self.au.did_scroll_snapshot {
            self.au.did_scroll_snapshot = true;
            self.snapshot_windows_scroll_size();
        }
    }

    /// `may_trigger_win_scrolled_resized`: `WinResized` with the windows whose size changed, then `WinScrolled` with what changed in
    /// each window and in all of them, once for all the windows; the pattern is the first window that changed.
    pub(in crate::editor) fn may_trigger_win_scrolled_resized(&mut self) {
        let (do_resize, do_scroll) = (
            self.au.has_event(EVENT_WINRESIZED),
            self.au.has_event(EVENT_WINSCROLLED),
        );
        if self.au.scrolled_recursive || !(do_scroll || do_resize) || !self.au.did_scroll_snapshot {
            return;
        }
        let (mut sized, mut first_scroll, mut first_size) = (Vec::new(), None, None);
        let mut scroll_dict: Vec<(String, Value)> = Vec::new();
        let mut tot = [0i64; 6];
        let info = |v: [i64; 6]| {
            let keys = [
                "width", "height", "topline", "topfill", "leftcol", "skipcol",
            ];
            Value::dict(
                keys.iter()
                    .zip(v)
                    .map(|(k, n)| ((*k).into(), Value::Int(n)))
                    .collect(),
            )
        };
        for (id, eiw, now) in self.scroll_sizes() {
            let last = self.last_scroll(id);
            let ignore_scroll = event_ignored(EVENT_WINSCROLLED, &eiw, false);
            let size_changed =
                !event_ignored(EVENT_WINRESIZED, &eiw, false) && last[..2] != now[..2];
            if size_changed {
                sized.push(id);
                first_size.get_or_insert(id);
                // For `WinScrolled` the first window with a size change is used even when it did not scroll.
                if !ignore_scroll {
                    first_scroll.get_or_insert(id);
                }
            }
            let scroll_changed = !ignore_scroll && last[2..] != now[2..];
            if scroll_changed {
                first_scroll.get_or_insert(id);
            }
            if size_changed || scroll_changed {
                let d: [i64; 6] = std::array::from_fn(|i| now[i] - last[i]);
                for (t, x) in tot.iter_mut().zip(d) {
                    *t += x.abs();
                }
                scroll_dict.push((id.to_string(), info(d)));
            }
        }
        let trigger_resize = do_resize && !sized.is_empty();
        let trigger_scroll = do_scroll && first_scroll.is_some();
        if !trigger_resize && !trigger_scroll {
            return;
        }
        scroll_dict.push(("all".into(), info(tot)));
        // A scroll or a resize the autocommands make is told of later.
        self.snapshot_windows_scroll_size();
        self.au.scrolled_recursive = true;
        let buf_of = |e: &Self, id: usize| {
            if id == e.win.id {
                Some(e.win.buf)
            } else {
                e.windows.iter().find(|w| w.id == id).map(|w| w.buf)
            }
        };
        if trigger_resize && let Some(id) = first_size {
            let pat = id.to_string();
            let buf = buf_of(self, id)
                .filter(|&b| self.buffer(b).is_some())
                .unwrap_or(self.buf.id);
            let windows = Value::list(sized.iter().map(|&w| Value::Int(w as i64)).collect());
            self.with_v_event(vec![("windows", windows)], |e| {
                e.apply_autocmds(EVENT_WINRESIZED, Some(&pat), Some(&pat), false, Some(buf));
            });
        }
        if trigger_scroll && let Some(id) = first_scroll {
            let pat = id.to_string();
            let buf = buf_of(self, id)
                .filter(|&b| self.buffer(b).is_some())
                .unwrap_or(self.buf.id);
            // `tv_dict_extend(v_event, scroll_dict, "move")` walks `scroll_dict` in its table order (locked: no shrink while
            // items leave it).
            let mut ht = super::hashtab::HashTab::<Value>::default();
            for (k, v) in &scroll_dict {
                ht.insert(k.as_str().into(), v.clone());
            }
            let items: Vec<(&str, Value)> = ht.iter().map(|(k, v)| (&**k, v.clone())).collect();
            self.with_v_event(items, |e| {
                e.apply_autocmds(EVENT_WINSCROLLED, Some(&pat), Some(&pat), false, Some(buf));
            });
        }
        self.au.scrolled_recursive = false;
    }

    /// `main`: `v:vim_did_enter`, then `VimEnter`, once the files of the command line are open and their commands ran.
    pub fn vim_enter(&mut self) {
        self.set_vim_var_nr("vim_did_enter", 1);
        let id = self.buf.id;
        self.apply_autocmds(EVENT_VIMENTER, None, None, false, Some(id));
    }

    /// `do_autocmd_uienter`: the terminal is attached (`UIEnter`) or let go (`UILeave`), `v:event.chan` 1 as for Neovim's own TUI.
    pub fn ui_enter(&mut self, attached: bool) {
        let id = self.buf.id;
        self.with_v_event(vec![("chan", Value::Int(1))], |e| {
            e.apply_autocmds(
                if attached {
                    EVENT_UIENTER
                } else {
                    EVENT_UILEAVE
                },
                None,
                None,
                false,
                Some(id),
            );
        });
    }

    /// The start of `getout`: `v:exiting` is the exit value, `v:exitreason` `quit` unless set. Set when a command quits, so the
    /// functions of `:defer` that run as the quit unwinds them see it.
    pub(in crate::editor) fn exiting_vars(&mut self) {
        self.set_vim_var_nr("exiting", self.exit_value);
        let empty = self
            .vim_vars
            .borrow()
            .get("exitreason")
            .is_none_or(|v| matches!(v, Value::Str(s) if s.is_empty()));
        if empty {
            self.vim_vars
                .borrow_mut()
                .insert("exitreason".into(), Value::Str("quit".into()));
        }
    }

    /// `getout`, once: `v:exiting`, `v:exitreason`, `BufWinLeave` once for each buffer shown, `BufUnload` for the loaded buffers,
    /// `VimLeavePre` and `VimLeave`; then the terminal goes (`UILeave`). The functions of `:defer` of the functions that were
    /// running ran already, as the quit unwound them (`invoke_all_defer`, `v:exiting` set by `exiting`).
    pub fn getout(&mut self) {
        if std::mem::replace(&mut self.au.did_getout, true) {
            return;
        }
        // The commands of the autocommands run to their end: the quit that got here is not one of theirs.
        let quit = (
            std::mem::take(&mut self.quit),
            std::mem::take(&mut self.scripts.quitting),
        );
        self.exiting_vars();
        let mut done = Vec::new();
        for w in self.window_ids() {
            let b = if w == self.win.id {
                Some(self.win.buf)
            } else {
                self.windows.iter().find(|x| x.id == w).map(|x| x.buf)
            };
            if let Some(b) = b.filter(|b| !done.contains(b) && self.buffer(*b).is_some()) {
                done.push(b);
                self.au_bufname(EVENT_BUFWINLEAVE, b);
            }
        }
        let mut ids: Vec<usize> = self
            .all_buffers()
            .iter()
            .filter(|b| !b.unloaded)
            .map(|b| b.id)
            .collect();
        ids.sort_unstable();
        for b in ids {
            if self.buffer(b).is_none_or(|x| x.unloaded) {
                continue;
            }
            self.au_bufname(EVENT_BUFUNLOAD, b);
            // An autocommand deleted the buffer.
            if self.buffer(b).is_none() {
                break;
            }
        }
        let id = self.buf.id;
        self.apply_autocmds(EVENT_VIMLEAVEPRE, None, None, false, Some(id));
        // `getout`: the ShaDa file is written between VimLeavePre and VimLeave.
        if self.shada_auto {
            self.shada_write_exit();
        }
        let id = self.buf.id;
        self.apply_autocmds(EVENT_VIMLEAVE, None, None, false, Some(id));
        // `os_exit`: `ml_close_all(true)` deletes the swap files at a normal exit.
        if self.swap_enabled {
            self.swap_close_all();
        }
        self.ui_enter(false);
        self.quit |= quit.0;
        self.scripts.quitting |= quit.1;
    }

    /// `screen_resize`: the terminal has a new size; `VimResized` once the windows fit it.
    pub fn check_resized(&mut self, w: usize, h: usize) {
        match self.au.term_size.replace((w, h)) {
            Some(old) if old != (w, h) => {
                self.set_size(w, h);
                let id = self.buf.id;
                self.apply_autocmds(EVENT_VIMRESIZED, None, None, false, Some(id));
            }
            _ => {}
        }
    }

    /// `may_trigger_vim_suspend_resume`: `VimSuspend` before the process stops (`suspend`), `VimResume` with the first input after.
    pub fn vim_suspend_resume(&mut self, suspend: bool) {
        if suspend != self.au.pending_vimresume {
            self.au.pending_vimresume = suspend;
            self.apply_autocmds(
                if suspend {
                    EVENT_VIMSUSPEND
                } else {
                    EVENT_VIMRESUME
                },
                None,
                None,
                false,
                None,
            );
        }
    }

    /// `may_trigger_safestate`: `SafeState` when nothing is pending and no key waits (`is_safe_now`).
    pub(in crate::editor) fn may_trigger_safestate(&mut self, safe: bool) {
        self.was_safe = safe
            && !self.char_avail()
            && !self.replaying
            && !self.ex_normal_busy()
            && !self.scripts.global_busy;
        if self.was_safe {
            let id = self.buf.id;
            self.apply_autocmds(EVENT_SAFESTATE, None, None, false, Some(id));
        }
    }

    /// `trigger_cursorhold`: `CursorHold` in Normal mode at the start of a command, `CursorHoldI` in Insert mode, once until a key
    /// is typed; not while a register is recorded or keys wait.
    pub(in crate::editor) fn cursorhold_event(&self) -> Option<usize> {
        use crate::editor::Mode;
        if self.au.did_cursorhold
            || self.recording.is_some()
            || self.char_avail()
            || self.exec_normal > 0
        {
            return None;
        }
        let ev = match self.mode {
            Mode::Normal if self.pending.is_empty() => EVENT_CURSORHOLD,
            Mode::Insert => EVENT_CURSORHOLDI,
            _ => return None,
        };
        self.au.has_event(ev).then_some(ev)
    }

    /// `nv_cursorhold` and the `K_CURSORHOLD` of `insert_handle_key`: the event, after `'updatetime'` without a key.
    pub(in crate::editor) fn cursorhold_au(&mut self) {
        let Some(ev) = self.cursorhold_event() else {
            return;
        };
        self.au.did_cursorhold = true;
        let id = self.buf.id;
        if ev == EVENT_CURSORHOLDI {
            self.ins_apply_autocmds(ev);
        } else {
            self.apply_autocmds(ev, None, None, false, Some(id));
        }
    }

    /// `do_autocmd_textyankpost`: `op` is the operator (`y`, `d`, `c`), `regname` the register asked for, `reg` the one written.
    pub(in crate::editor) fn textyankpost(
        &mut self,
        op: char,
        regname: Option<char>,
        reg: char,
        inclusive: bool,
        visual: bool,
    ) {
        if self.au.yank_recursive || !self.au.has_event(EVENT_TEXTYANKPOST) {
            return;
        }
        let Some(r) = self.regs.get_key(reg).cloned() else {
            return;
        };
        self.au.yank_recursive = true;
        let (lines, regtype) = r.event_contents();
        let list = Value::list(lines.into_iter().map(|l| Value::Str(l.into())).collect());
        if let Value::List(l) = &list {
            l.borrow_mut().lock = super::value::Lock::Fixed;
        }
        let s = |t: &str| Value::Str(t.into());
        let items = vec![
            ("regcontents", list),
            ("regtype", s(&regtype)),
            ("regname", s(&regname.map(String::from).unwrap_or_default())),
            ("inclusive", Value::Bool(inclusive)),
            ("operator", s(&op.to_string())),
            ("visual", Value::Bool(visual)),
        ];
        self.with_v_event(items, |e| {
            e.scripts.textlock += 1;
            let id = e.buf.id;
            e.apply_autocmds(EVENT_TEXTYANKPOST, None, None, false, Some(id));
            e.scripts.textlock -= 1;
        });
        self.au.yank_recursive = false;
    }

    /// `put_do_autocmd`: `TextPutPre` (`post` false) or `TextPutPost`. `regname` is the register asked for (None for the unnamed
    /// one), `contents` the lines and type of what is put (None: a register that holds nothing). The caller skips the black hole.
    pub(in crate::editor) fn textput(
        &mut self,
        post: bool,
        regname: Option<char>,
        contents: Option<(Vec<String>, String)>,
        after: bool,
        visual: bool,
    ) {
        let ev = if post {
            EVENT_TEXTPUTPOST
        } else {
            EVENT_TEXTPUTPRE
        };
        if self.au.put_recursive || !self.au.has_event(ev) {
            return;
        }
        let (lines, regtype) = contents.unwrap_or_else(|| (Vec::new(), "v".into()));
        let list = Value::list(lines.into_iter().map(|l| Value::Str(l.into())).collect());
        if let Value::List(l) = &list {
            l.borrow_mut().lock = super::value::Lock::Fixed;
        }
        let s = |t: &str| Value::Str(t.into());
        let items = vec![
            ("regcontents", list),
            ("regname", s(&regname.map(String::from).unwrap_or_default())),
            ("operator", s(if after { "p" } else { "P" })),
            ("regtype", s(&regtype)),
            ("visual", Value::Bool(visual)),
        ];
        self.au.put_recursive = true;
        self.with_v_event(items, |e| {
            e.scripts.textlock += 1;
            let id = e.buf.id;
            e.apply_autocmds(ev, None, None, false, Some(id));
            e.scripts.textlock -= 1;
        });
        self.au.put_recursive = false;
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
        let mut ids: Vec<usize> = self
            .buffers
            .iter()
            .filter(|b| !b.unloaded)
            .map(|b| b.id)
            .collect();
        ids.sort_unstable();
        let mut ok = true;
        for id in ids {
            if self.buffer(id).is_none_or(|b| b.unloaded) || id == self.buf.id {
                continue;
            }
            // A buffer no window shows gets the autocommand window: its modelines leave the window-local options alone
            // (`do_modelines(OPT_NOWIN)`).
            let shown = self.win_list().into_iter().any(|w| self.win_buf(w) == id);
            let ok_one = self.with_buffer(id, |e| {
                let (r, did) = e.do_doautocmd(arg, false);
                if modelines && did {
                    e.opt_nowin = !shown;
                    e.do_modelines();
                    e.opt_nowin = false;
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
    pub(in crate::editor) fn apply_autocmds(
        &mut self,
        event: usize,
        fname: Option<&str>,
        fname_io: Option<&str>,
        force: bool,
        buf: Option<usize>,
    ) -> bool {
        self.apply_autocmds_group(event, fname, fname_io, force, AUGROUP_ALL, buf, None)
    }

    /// `apply_autocmds_exarg`: `v:cmdarg` and `v:cmdbang` are set from `eap` while the autocommands run.
    pub(in crate::editor) fn apply_autocmds_exarg(
        &mut self,
        event: usize,
        fname: Option<&str>,
        fname_io: Option<&str>,
        force: bool,
        buf: Option<usize>,
        eap: (String, bool),
    ) -> bool {
        self.apply_autocmds_group(event, fname, fname_io, force, AUGROUP_ALL, buf, Some(eap))
    }

    /// The buffer names `buffer_names` gives (`b_sfname`, `b_ffname`).
    /// `do_markset_autocmd`: `MarkSet` of mark `c` set at `(line, col)` (from 1 and 0; line 0 when deleted) in buffer `buf`, for
    /// when the main loop runs again (`aucmd_defer`).
    pub(in crate::editor) fn markset_au(&mut self, c: char, line: usize, col: usize, buf: usize) {
        if !self.au.has_event(EVENT_MARKSET) {
            return;
        }
        let name = c.to_string();
        // In the order Neovim's hash table lists them.
        let data = vec![
            ("col", Value::Int(col as i64)),
            ("name", Value::Str(name.as_str().into())),
            ("line", Value::Int(line as i64)),
        ];
        self.queue_modified_turns(true);
        self.au.deferred.push((EVENT_MARKSET, name, buf, data));
    }

    /// `tabpage_move`: `TabMoved` for when the main loop runs again (`aucmd_defer`), the old number as `<amatch>`, `v:event`
    /// `tabnr_old` and `tabnr_new`.
    pub(in crate::editor) fn tabmoved_au(&mut self, old: usize, new: usize) {
        if !self.au.has_event(EVENT_TABMOVED) {
            return;
        }
        let data = vec![
            ("tabnr_old", Value::Int(old as i64)),
            ("tabnr_new", Value::Int(new as i64)),
        ];
        self.queue_modified_turns(true);
        let buf = self.buf.id;
        self.au
            .deferred
            .push((EVENT_TABMOVED, old.to_string(), buf, data));
    }

    /// `aucmd_defer_modified`: `OptionSet modified` for the turns `changed_internal()` and `unchanged()` made (`Buffer::set_modified`),
    /// in their order, queued with the other deferred events. Not without an `OptionSet` autocommand, for a `nofile` buffer that
    /// is not listed, nor inside an `OptionSet` (`v:option_type`); without `queue` the turns are dropped (they came while one ran).
    pub(in crate::editor) fn queue_modified_turns(&mut self, queue: bool) {
        let mut turns: Vec<(u64, usize, bool)> = Vec::new();
        for b in self.buffers.iter_mut().chain([&mut self.buf]) {
            if b.modified_turns.is_empty() {
                continue;
            }
            let skip = !queue || (b.opts.bt_nofile() && !b.listed);
            for (seq, on) in std::mem::take(&mut b.modified_turns) {
                if !skip {
                    turns.push((seq, b.id, on));
                }
            }
        }
        if turns.is_empty() || !self.au.has_event(EVENT_OPTIONSET) {
            return;
        }
        turns.sort_unstable();
        for (_, buf, on) in turns {
            self.au.deferred.push((
                EVENT_OPTIONSET,
                "modified".into(),
                buf,
                vec![("modified", Value::Bool(on))],
            ));
        }
    }

    /// `deferred_optionset_modified`: `OptionSet modified` with `buf` current, as `:setlocal` would give it.
    fn optionset_modified_now(&mut self, buf: usize, on: bool) {
        let ty = self
            .vim_vars
            .borrow()
            .get("option_type")
            .map(Value::text)
            .unwrap_or_default();
        if !self.scripts.started || !ty.is_empty() {
            return;
        }
        self.with_buffer(buf, |e| {
            let set = |e: &mut Self, k: &str, x: Value| {
                e.vim_vars.borrow_mut().insert(k.into(), x);
            };
            set(e, "option_old", Value::Bool(!on));
            set(e, "option_new", Value::Bool(on));
            set(e, "option_type", Value::Str("local".into()));
            set(e, "option_command", Value::Str("setlocal".into()));
            set(e, "option_oldlocal", Value::Bool(!on));
            e.apply_autocmds(EVENT_OPTIONSET, Some("modified"), None, false, None);
            e.queue_modified_turns(false);
            for k in [
                "option_new",
                "option_old",
                "option_oldlocal",
                "option_oldglobal",
                "option_type",
                "option_command",
            ] {
                set(e, k, Value::Str("".into()));
            }
        });
    }

    /// `deferred_event`: the queued events run, each with its buffer current and its `v:event`. True when one ran.
    pub(in crate::editor) fn run_deferred_au(&mut self) -> bool {
        self.queue_modified_turns(true);
        let queued = std::mem::take(&mut self.au.deferred);
        let ran = !queued.is_empty();
        for (event, name, buf, data) in queued {
            if self.buffer(buf).is_none() {
                continue;
            }
            if event == EVENT_OPTIONSET {
                self.optionset_modified_now(
                    buf,
                    matches!(data.first(), Some((_, Value::Bool(true)))),
                );
                continue;
            }
            self.with_v_event(data, |e| {
                e.with_buffer(buf, |e| {
                    e.apply_autocmds(event, Some(&name), None, false, Some(buf));
                })
            });
        }
        ran
    }

    /// `on_signal` of `os/signal.c`: `Signal` with the name of the signal as pattern and the name of the buffer as `<afile>`.
    pub fn signal_au(&mut self, name: &str) {
        let id = self.buf.id;
        let fname = self.buf_names(id).0;
        self.apply_autocmds(EVENT_SIGNAL, Some(name), fname.as_deref(), true, Some(id));
    }

    fn buf_names(&self, id: usize) -> (Option<String>, Option<String>) {
        let Some(b) = self.buffer(id) else {
            return (None, None);
        };
        match &b.path {
            None => (None, None),
            Some(p) => (
                Some(b.name()),
                Some(
                    std::path::absolute(p)
                        .unwrap_or_else(|_| p.clone())
                        .display()
                        .to_string(),
                ),
            ),
        }
    }

    /// `apply_autocmds_group`: runs the autocommands of `event` that match `fname` (the name of `buf` when None or empty).
    /// `eap`: the `v:cmdarg` and `v:cmdbang` of the command. True when some ran.
    #[allow(clippy::too_many_arguments)]
    pub(in crate::editor) fn apply_autocmds_group(
        &mut self,
        event: usize,
        fname: Option<&str>,
        fname_io: Option<&str>,
        force: bool,
        group: i32,
        buf: Option<usize>,
        eap: Option<(String, bool)>,
    ) -> bool {
        // `autocmd_no_enter`, `autocmd_no_leave`: checked where these events are given.
        if (self.au_no_enter > 0 && matches!(event, EVENT_WINENTER | EVENT_BUFENTER))
            || (self.au_no_leave > 0 && matches!(event, EVENT_WINLEAVE | EVENT_BUFLEAVE))
        {
            return false;
        }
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
    fn apply_inner(
        &mut self,
        event: usize,
        fname: Option<&str>,
        fname_io: Option<&str>,
        force: bool,
        group: i32,
        buf: Option<usize>,
        eap: Option<(String, bool)>,
    ) -> bool {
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
                let shown: Vec<&String> = self
                    .windows
                    .iter()
                    .filter(|w| w.buf == b)
                    .map(|w| &w.opts.fold.eventignorewin)
                    .collect();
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
        let saved = (
            self.au.fname.take(),
            self.au.fname_full,
            self.au.bufnr,
            self.au.amatch.take(),
            self.au.busy,
            self.au.nested,
        );
        // `<afile>`.
        let afile = match fname_io {
            Some(f) => Some(f.to_string()),
            None if matches!(
                event,
                EVENT_COLORSCHEME
                    | EVENT_COLORSCHEMEPRE
                    | EVENT_OPTIONSET
                    | EVENT_MODECHANGED
                    | EVENT_MARKSET
            ) =>
            {
                None
            }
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
                Some(b) if event == EVENT_FILETYPE => (
                    self.buffer(b)
                        .map_or(String::new(), |b| b.opts.filetype.clone()),
                    None,
                ),
                Some(b) => {
                    let (s, f) = self.buf_names(b);
                    (f.unwrap_or_default(), s)
                }
            },
            Some(f) => {
                const NOT_EXPANDED: [usize; 32] = [
                    EVENT_CMDATOM,
                    EVENT_CMDLINECHANGED,
                    EVENT_CMDLINEENTER,
                    EVENT_CMDLINELEAVEPRE,
                    EVENT_CMDLINELEAVE,
                    EVENT_CMDUNDEFINED,
                    EVENT_CURSORMOVEDC,
                    EVENT_CMDWINENTER,
                    EVENT_CMDWINLEAVE,
                    EVENT_COLORSCHEME,
                    EVENT_COLORSCHEMEPRE,
                    EVENT_DIRCHANGED,
                    EVENT_DIRCHANGEDPRE,
                    EVENT_FILETYPE,
                    EVENT_FUNCUNDEFINED,
                    EVENT_MARKSET,
                    EVENT_MENUPOPUP,
                    EVENT_MODECHANGED,
                    EVENT_OPTIONSET,
                    EVENT_PROGRESS,
                    EVENT_QUICKFIXCMDPOST,
                    EVENT_QUICKFIXCMDPRE,
                    EVENT_REMOTEREPLY,
                    EVENT_SIGNAL,
                    EVENT_SPELLFILEMISSING,
                    EVENT_SYNTAX,
                    EVENT_TABCLOSED,
                    EVENT_TABMOVED,
                    EVENT_USER,
                    EVENT_WINCLOSED,
                    EVENT_WINRESIZED,
                    EVENT_WINSCROLLED,
                ];
                if NOT_EXPANDED.contains(&event) {
                    self.au.fname_full = true;
                    (f.to_string(), Some(f.to_string()))
                } else {
                    (
                        std::path::absolute(f)
                            .map_or_else(|_| f.to_string(), |p| p.display().to_string()),
                        Some(f.to_string()),
                    )
                }
            }
        };
        self.au.amatch = Some(fname.clone());
        let frame = self.scripts.stack.len();
        self.scripts.stack.push(Frame::aucmd());
        let saved_cur = (self.scripts.cur, self.scripts.cur_seq);
        // `save_funccal`: the local variables of a calling function are not seen.
        let saved_calls = std::mem::take(&mut self.scripts.calls);
        let saved_search = if self.au.busy {
            None
        } else {
            Some((
                self.last_search.clone(),
                self.search_pat.clone(),
                self.sub_pat.clone(),
                self.last_sub_used,
                self.last_sub.as_ref().map(|s| s.pat.clone()),
                self.noh_done,
            ))
        };
        if !self.au.busy {
            self.buf.did_filetype = false;
        }
        let (save_changed, old_curbuf) = (self.buf.modified, self.buf.id);
        // `:setfiletype` does nothing once a `FileType` autocommand set the filetype.
        if event == EVENT_FILETYPE && !self.buf.opts.filetype.is_empty() {
            self.buf.did_filetype = true;
        }
        self.au.busy = true;
        self.au.nesting += 1;
        let tail = path_tail(&fname).to_string();
        let ausize = self.au.events[event].len();
        self.au.apcs.push(Apc {
            lastpat: None,
            auidx: 0,
            ausize,
            fname,
            sfname,
            tail,
            group,
            event,
            arg_bufnr: self.au.bufnr,
            frame,
            sid: 0,
            lnum: 0,
        });
        let apc = self.au.apcs.len() - 1;
        self.aucmd_next(apc);
        let mut retval = false;
        if self.au.apcs[apc].lastpat.is_some() {
            retval = true;
            let saved_v = eap.as_ref().map(|(arg, bang)| {
                let old_arg = self.vim_vars.borrow().get("cmdarg").cloned();
                let old_bang = self.vim_var_int("cmdbang");
                self.vim_vars
                    .borrow_mut()
                    .insert("cmdarg".into(), super::Value::Str(arg.as_str().into()));
                self.set_vim_var_nr("cmdbang", i64::from(*bang));
                (old_arg, old_bang)
            });
            let save_did_emsg = self.scripts.did_emsg;
            self.scripts.next_base = Some(ReaderBase::Aucmd(apc));
            // `DOCMD_NOWAIT`: the commands of an event neither put their messages below each other (`msg_scroll`) nor hold the
            // hit-enter prompt back.
            let nowait = std::mem::replace(&mut self.scripts.nowait, true);
            self.do_cmdline(None, true, true, true);
            self.scripts.nowait = nowait;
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
        (
            self.au.fname,
            self.au.fname_full,
            self.au.bufnr,
            self.au.amatch,
            self.au.busy,
            self.au.nested,
        ) = saved;
        self.scripts.stack.truncate(frame);
        (self.scripts.cur, self.scripts.cur_seq) = saved_cur;
        self.scripts.calls = saved_calls;
        self.au.nesting -= 1;
        if !self.au.busy {
            self.buf.did_filetype = false;
        }
        if let Some((search, search_pat, sub_pat, last_sub_used, sub, noh)) = saved_search {
            self.last_search = search;
            self.search_pat = search_pat;
            self.sub_pat = sub_pat;
            self.last_sub_used = last_sub_used;
            if let (Some(l), Some(p)) = (self.last_sub.as_mut(), sub) {
                l.pat = p;
            }
            // `restore_search_patterns`: `set_no_hlsearch(saved_spats_no_hlsearch)`.
            self.set_no_hlsearch(noh);
        }
        // Some events don't set or reset the Changed flag. Check if still in the same buffer!
        if self.buf.id == old_curbuf
            && matches!(
                event,
                EVENT_BUFREADPOST
                    | EVENT_BUFWRITEPOST
                    | EVENT_FILEAPPENDPOST
                    | EVENT_VIMLEAVE
                    | EVENT_VIMLEAVEPRE
            )
        {
            self.buf.modified = save_changed;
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
                if self.au.events[event][i]
                    .pat
                    .as_ref()
                    .is_none_or(|p| p.buflocal_nr != buf)
                {
                    continue;
                }
                self.au.aucmd_del(event, i);
                if self.buf.opts.verbose >= 6 {
                    self.verbose_msg(format!(
                        "auto-removing autocommand: {} <buffer={buf}>",
                        event_nr2name(event)
                    ));
                }
            }
        }
        self.au.au_cleanup();
    }

    /// `match_file_pat` with the names of the autocommands that run.
    fn au_matches(ap: &AutoPat, apc: &Apc) -> bool {
        let Some(re) = ap
            .re
            .as_ref()
            .map(|r| &r[usize::from(super::expand::fic())])
        else {
            return false;
        };
        if ap.allow_dirs {
            re.is_match(&apc.fname) || apc.sfname.as_deref().is_some_and(|s| re.is_match(s))
        } else {
            re.is_match(&apc.tail)
        }
    }

    /// `aucmd_next`: the next autocommand that matches; its pattern names the entry of the execution stack.
    fn aucmd_next(&mut self, apc_i: usize) {
        let (event, start, end) = {
            let a = &self.au.apcs[apc_i];
            (a.event, a.auidx, a.ausize)
        };
        for i in start..end {
            let Some(ap) = self.au.events[event][i].pat.clone() else {
                continue;
            };
            let apc = &self.au.apcs[apc_i];
            if !apc.lastpat.as_ref().is_some_and(|l| Rc::ptr_eq(l, &ap)) {
                if apc.group != AUGROUP_ALL && apc.group != ap.group {
                    continue;
                }
                if if ap.buflocal_nr == 0 {
                    !Self::au_matches(&ap, apc)
                } else {
                    ap.buflocal_nr != apc.arg_bufnr
                } {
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
        let (mut cmd, once, nested, sid, lnum, callback, native) = (
            ac.cmd.clone(),
            ac.once,
            ac.nested,
            ac.sid,
            ac.lnum,
            ac.callback.clone(),
            ac.native,
        );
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
            let pat = if once {
                self.au.events[event][i].pat.take()
            } else {
                None
            };
            if let Err(m) = self.call(&f, Vec::new()) {
                self.error(m);
            }
            if once {
                self.au.events[event][i].pat = pat;
            }
            cmd = String::new();
        }
        // `au_callback`: a Lua callback that returns true deletes its autocommand.
        let delete = native.is_some_and(|n| match n {
            NativeAu::CmdwinWinClosed => {
                let w = self.au.amatch.as_deref().and_then(|m| m.parse().ok());
                w.is_some_and(|w| self.cmdwin_win_closed(w))
            }
            NativeAu::CmdwinBufWinLeave => self.cmdwin_buf_win_leave(),
            NativeAu::TtyBackground { sync, .. } => self.tty_background_au(sync),
            NativeAu::TtyTgcQuery(_) => self.tty_tgc_query_au(),
            NativeAu::TtyTgcSgr(_) => self.tty_tgc_sgr_au(),
            NativeAu::TtySetTgc(_) => {
                self.tty_setoption_tgc();
                false
            }
            NativeAu::TtyProgress(_) => self.tty_progress_au(),
        });
        if once
            || (delete
                && self.au.events[event]
                    .get(i)
                    .is_some_and(|ac| ac.pat.is_some()))
        {
            self.au.aucmd_del(event, i);
        }
        let apc = &mut self.au.apcs[apc_i];
        apc.auidx = if apc.auidx < apc.ausize {
            apc.auidx + 1
        } else {
            usize::MAX
        };
        Some(cmd)
    }

    /// `script_ctx` of the autocommand that runs at entry `frame` of the execution stack: its script and line.
    pub(super) fn aucmd_sctx(&self, frame: usize) -> Option<(usize, usize)> {
        self.au
            .apcs
            .iter()
            .find(|a| a.frame == frame)
            .map(|a| (a.sid, a.lnum))
    }

    /// `<afile>`: the file name of the autocommands that run, made full the first time it is used.
    pub(super) fn autocmd_fname(&mut self) -> Option<String> {
        if !self.au.fname_full
            && let Some(f) = &self.au.fname
        {
            self.au.fname_full = true;
            // `FullName_save("")` is the current directory.
            self.au.fname = Some(if f.is_empty() {
                crate::editor::buffers::cwd().unwrap_or_default()
            } else {
                std::path::absolute(f).map_or_else(|_| f.clone(), |p| p.display().to_string())
            });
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
                        // `mb_strcmp_ic(p_fic, ...)`.
                        Some(p) if super::expand::fic() => ap
                            .pat
                            .chars()
                            .map(crate::editor::diff::utf_fold)
                            .eq(p.chars().map(crate::editor::diff::utf_fold)),
                        Some(p) => ap.pat == p,
                    }
            })
        })
    }

    /// `apply_autocmds(event, buf->b_fname, buf->b_fname, false, buf)`.
    pub(in crate::editor) fn au_bufname(&mut self, event: usize, id: usize) -> bool {
        let f = self
            .buffer(id)
            .and_then(crate::editor::buffers::Buffer::path_name);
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

    /// `readfile` gives the read to `BufReadCmd` when one matches the file `sfname` (or is local to `buf`): the reader leaves the text
    /// out and sets `read_cmd`.
    // shortcut: an autocommand that matches but does not run (`aborting()`, a `<nomodeline>`...) leaves the buffer empty instead of
    // read, when it matters.
    pub(in crate::editor) fn bufreadcmd_wanted(&self, sfname: &str, buf: Option<usize>) -> bool {
        !event_ignored(EVENT_BUFREADCMD, &self.buf.opts.eventignore, true)
            && !(self.au.busy && !self.au.nested)
            && self.has_autocmd(EVENT_BUFREADCMD, sfname, buf)
    }

    /// The start of `readfile` for the current buffer: `BufReadCmd` instead of the read (true: the caller reads nothing and gives no
    /// `BufReadPost`), else `BufNewFile` for a file that does not exist or `BufReadPre`. The caller read the file already: when a
    /// `BufReadPre` autocommand is there, it sees the buffer empty and the file is read again after it (`readfile` closes the file
    /// and opens it again), so that it may change the file.
    pub(in crate::editor) fn read_pre(&mut self) -> bool {
        let Some(sfname) = self.buf.path_name() else {
            return false;
        };
        let id = self.buf.id;
        self.buf.au_did_filetype = false;
        if std::mem::take(&mut self.buf.read_cmd) {
            // `'[` is line 1 while it runs; `:write` then writes the file again (`BF_NOTEDITED` goes).
            self.buf.marks.insert(
                '[',
                crate::editor::buffers::Mark {
                    line: 0,
                    col: 0,
                    coladd: 0,
                },
            );
            self.buf.new_file = false;
            self.apply_autocmds(EVENT_BUFREADCMD, None, Some(&sfname), false, Some(id));
            if let Some(b) = self.buffer_mut(id) {
                b.notedited = false;
            }
            return true;
        }
        if self.buf.new_file {
            self.apply_autocmds(
                EVENT_BUFNEWFILE,
                Some(&sfname),
                Some(&sfname),
                false,
                Some(id),
            );
            return false;
        }
        let reread = self.buf.path.clone().filter(|_| {
            !self.buf.opts.bt_nofileread() && self.has_autocmd(EVENT_BUFREADPRE, &sfname, Some(id))
        });
        let Some(path) = reread else {
            self.apply_autocmds(EVENT_BUFREADPRE, None, Some(&sfname), false, Some(id));
            return false;
        };
        // The read counts in `b:changedtick` once it is done.
        self.buf.doc = piece_tree::Document::new("");
        self.buf.changedtick -= 1;
        self.apply_autocmds(EVENT_BUFREADPRE, None, Some(&sfname), false, Some(id));
        // `readfile` gives up when the autocommands abort or leave another buffer: it stays empty, and the current buffer
        // 'readonly'.
        let fail = |e: &mut Self, m: Option<&str>| {
            e.buf.opts.readonly = true;
            if let Some(m) = m {
                e.error(m);
            }
            true
        };
        if self.aborting() {
            return fail(self, None);
        }
        if self.buf.id != id {
            return fail(
                self,
                Some("E201: *ReadPre autocommands must not change current buffer"),
            );
        }
        // Lines the autocommands put in the empty buffer stay below the ones read (`readfile` appends after line 0); the buffer is
        // modified then.
        let pre = self.buf.doc.text().to_string();
        match std::fs::File::open(&path).and_then(|_| crate::editor::read_doc(&path)) {
            Ok((doc, endofline, had_bytes)) => {
                self.buf.install(doc, endofline, had_bytes);
                self.buf.read_stamp();
                if !pre.is_empty() {
                    let len = self.buf.doc.text().len();
                    let text = if had_bytes { format!("\n{pre}") } else { pre };
                    self.buf.doc.insert(len, &text);
                    self.buf.modified = true;
                }
            }
            Err(_) => {
                return fail(
                    self,
                    Some("E200: *ReadPre autocommands made the file unreadable"),
                );
            }
        }
        self.buf.changedtick += 1;
        self.buf.read_ticks();
        false
    }

    /// The end of `readfile`: `BufReadPost`, then `FileType` when no autocommand set the filetype the buffer has.
    pub(in crate::editor) fn read_post(&mut self) {
        let Some(sfname) = self.buf.path_name().filter(|_| !self.buf.new_file) else {
            return;
        };
        let id = self.buf.id;
        self.apply_autocmds(EVENT_BUFREADPOST, None, Some(&sfname), false, Some(id));
        if self.buf.id == id && !self.buf.au_did_filetype && !self.buf.opts.filetype.is_empty() {
            let ft = self.buf.opts.filetype.clone();
            self.apply_autocmds(EVENT_FILETYPE, Some(&ft), Some(&sfname), true, Some(id));
        }
    }

    /// `buf_write_do_autocmds`: the `Cmd` and `Pre` events of a write of buffer `id` to `sfname` (`FileAppend*` when `append`,
    /// `BufWrite*` for the whole buffer, else `FileWrite*`). `overwriting`: the file is the buffer's own.
    /// The autocommands run with that buffer current (`aucmd_prepbuf`).
    /// `range`: the 0-based lines written, `'[` and `']` during the autocommands (`buf_write`; put back under `:lockmarks`).
    #[allow(clippy::too_many_arguments)]
    pub(in crate::editor) fn write_pre(
        &mut self,
        id: usize,
        sfname: &str,
        append: bool,
        whole: bool,
        overwriting: bool,
        bang: bool,
        range: (usize, usize),
    ) -> WriteAu {
        use crate::editor::buffers::Mark;
        let mark = |line| Mark {
            line,
            col: 0,
            coladd: 0,
        };
        let orig = self.buffer_mut(id).map(|b| {
            let orig = (b.marks.get(&'[').copied(), b.marks.get(&']').copied());
            b.marks.insert('[', mark(range.0));
            b.marks.insert(']', mark(range.1));
            orig
        });
        let r = self.write_pre_au(id, sfname, append, whole, overwriting, bang);
        if self.scripts.cmod_lockmarks
            && let Some(orig) = orig
            && let Some(b) = self.buffer_mut(id)
        {
            for (m, mk) in [('[', orig.0), (']', orig.1)] {
                match mk {
                    Some(mk) => b.marks.insert(m, mk),
                    None => b.marks.remove(&m),
                };
            }
        }
        r
    }

    fn write_pre_au(
        &mut self,
        id: usize,
        sfname: &str,
        append: bool,
        whole: bool,
        overwriting: bool,
        bang: bool,
    ) -> WriteAu {
        let (cmd, pre, _) = write_events(append, whole);
        let eap = (String::new(), bang);
        let was_changed = self
            .buffer(id)
            .is_some_and(crate::editor::buffers::Buffer::is_dirty);
        let was_loaded = self.buffer(id).is_some_and(|b| !b.unloaded);
        let did_cmd = self.au_in_buffer(id, |e| {
            e.apply_autocmds_exarg(
                cmd,
                Some(sfname),
                Some(sfname),
                false,
                Some(id),
                eap.clone(),
            )
        });
        if did_cmd {
            let Some(b) = self.buffer_mut(id) else {
                return WriteAu::Done;
            };
            if !append && whole && was_changed && !b.is_dirty() {
                // The autocommands wrote it and reset 'modified': an undo sets it again.
                b.undo.unchanged();
                b.undo.update_save_nr();
            }
            if overwriting {
                if append {
                    b.new_file = false;
                } else {
                    (b.notedited, b.new_file) = (false, false);
                }
            }
            // The buffer is still changed: the autocommands did not work.
            let failed = !append && b.is_dirty() && overwriting;
            // Assume the buffer was written, update the timestamp.
            if overwriting {
                self.ml_timestamp(id);
            }
            return if failed || self.aborting() {
                WriteAu::Fail
            } else {
                WriteAu::Done
            };
        }
        if overwriting && self.buffer(id).is_some_and(|b| b.opts.bt_nofilename()) {
            let bt = self
                .buffer(id)
                .map(|b| b.opts.buftype.clone())
                .unwrap_or_default();
            self.error(format!(
                "E676: No matching autocommands for buftype={bt} buffer"
            ));
            return WriteAu::Fail;
        }
        self.au_in_buffer(id, |e| {
            e.apply_autocmds_exarg(pre, Some(sfname), Some(sfname), false, Some(id), eap)
        });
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
    pub(in crate::editor) fn write_post(
        &mut self,
        id: usize,
        fname: &str,
        append: bool,
        whole: bool,
        bang: bool,
    ) {
        let (_, _, post) = write_events(append, whole);
        self.au_in_buffer(id, |e| {
            e.apply_autocmds_exarg(
                post,
                Some(fname),
                Some(fname),
                false,
                Some(id),
                (String::new(), bang),
            )
        });
    }

    /// `aucmd_prepbuf` / `aucmd_restbuf` around `f`: buffer `id` is current while it runs, when it is still there.
    fn au_in_buffer<R>(&mut self, id: usize, f: impl FnOnce(&mut Self) -> R) -> R {
        if self.buffer(id).is_some() {
            self.with_buffer(id, f)
        } else {
            f(self)
        }
    }

    /// `close_buffer` of buffer `id`, current, as it leaves its last window: `BufWinLeave`, then `BufHidden` when it stays loaded,
    /// or the events of `buf_freeall` when `action` (or 'bufhidden') frees it; the caller frees it after the switch.
    pub(in crate::editor) fn buf_win_leave(
        &mut self,
        id: usize,
        action: Option<crate::editor::bufdel::BufAction>,
    ) {
        self.au_bufname(EVENT_BUFWINLEAVE, id);
        if self.buffer(id).is_none() {
            return;
        }
        match self.leave_action(id, action) {
            None => {
                self.au_bufname(EVENT_BUFHIDDEN, id);
                self.hiddenoff(id);
            }
            Some(a) => {
                self.free_buffer_events(id, a);
                self.au.freed = Some(id);
            }
        }
    }

    /// `close_buffer` of a buffer that left its last window in a window that was not current: `BufWinLeave`, and `BufHidden`
    /// when it stays loaded.
    pub(in crate::editor) fn au_win_leave(&mut self, id: usize, unloading: bool) {
        if self.au.left != Some(id) {
            return;
        }
        self.au.left = None;
        self.au_bufname(EVENT_BUFWINLEAVE, id);
        if !unloading && self.buffer(id).is_some() {
            self.au_bufname(EVENT_BUFHIDDEN, id);
            self.hiddenoff(id);
        }
    }

    /// `close_buffer`: remove the buffer from the diff list when it becomes hidden and 'diffopt' has `hiddenoff`.
    fn hiddenoff(&mut self, id: usize) {
        if self.diffopt_hiddenoff() && self.buffer(id).is_some() {
            self.diff_buf_delete(id);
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
        // Can't use 'diff' for unloaded buffer.
        if self.buffer(id).is_some() {
            self.diff_buf_delete(id);
        }
    }

    /// The end of `enter_buffer`: what the buffer left still owes, the read of the buffer entered, `BufEnter`, `BufWinEnter`.
    pub(in crate::editor) fn enter_events(&mut self) {
        self.enter_events_nocwd();
        // `set_curbuf`: maybe cd to the buffer-local directory (`update_cwd(kCdCauseBuffer)`).
        self.update_cwd(false);
    }

    /// `enter_events` without `update_cwd`: `do_ecmd` gives the file message first.
    pub(in crate::editor) fn enter_events_nocwd(&mut self) {
        if let Some(l) = self.au.left {
            self.au_win_leave(l, false);
        }
        if std::mem::take(&mut self.au.read_failed) {
            self.au.read = false;
            if std::mem::take(&mut self.buf.kmap_init) {
                let _ = self.keymap_init();
            }
            let id = self.buf.id;
            self.au_buf(EVENT_BUFENTER, id);
            return;
        }
        if std::mem::take(&mut self.au.read) {
            if !self.read_pre() {
                self.read_post();
            }
        } else {
            // `enter_buffer` of a loaded buffer: check if file changed.
            let id = self.buf.id;
            self.buf_check_timestamp(id);
        }
        self.enter_after_read();
    }

    /// `BufEnter` and `BufWinEnter` of the current buffer.
    pub(in crate::editor) fn enter_after_read(&mut self) {
        // `enter_buffer`: `keymap_init` comes before the events.
        if std::mem::take(&mut self.buf.kmap_init) {
            let _ = self.keymap_init();
        }
        let id = self.buf.id;
        self.au_buf(EVENT_BUFENTER, id);
        self.au_buf(EVENT_BUFWINENTER, id);
    }

    /// `has_autocmd`: an autocommand of `event` matches the file `sfname` or is local to `buf`.
    pub(in crate::editor) fn has_autocmd(
        &self,
        event: usize,
        sfname: &str,
        buf: Option<usize>,
    ) -> bool {
        let fname = std::path::absolute(sfname)
            .map_or_else(|_| sfname.to_string(), |p| p.display().to_string());
        let apc = Apc {
            lastpat: None,
            auidx: 0,
            ausize: 0,
            fname,
            sfname: Some(sfname.to_string()),
            tail: path_tail(sfname).to_string(),
            group: AUGROUP_ALL,
            event,
            arg_bufnr: 0,
            frame: 0,
            sid: 0,
            lnum: 0,
        };
        self.au.events[event].iter().any(|ac| {
            ac.pat.as_ref().is_some_and(|ap| {
                if ap.buflocal_nr == 0 {
                    Self::au_matches(ap, &apc)
                } else {
                    buf == Some(ap.buflocal_nr)
                }
            })
        })
    }

    /// `:noautocmd`: 'eventignore' is "all" while the command runs; the old value is returned.
    pub(in crate::editor) fn au_event_disable_all(&mut self) -> String {
        let old = std::mem::replace(&mut self.buf.opts.eventignore, "all".into());
        // A global option: every buffer has the value.
        self.share_global();
        old
    }

    /// `au_event_disable(what)`: `what` (`",Syntax"`) is added to 'eventignore' (without its comma when that is empty); the old value
    /// is returned.
    pub(in crate::editor) fn au_event_disable(&mut self, what: &str) -> String {
        let old = self.global_opts.eventignore.clone();
        self.buf.opts.eventignore = if old.is_empty() {
            what.strip_prefix(',').unwrap_or(what).to_string()
        } else {
            format!("{old}{what}")
        };
        self.share_global();
        old
    }

    pub(in crate::editor) fn au_event_restore(&mut self, old: String) {
        self.buf.opts.eventignore = old;
        self.share_global();
    }
}

/// The global-local options (`scope = { 'global', 'buf' }` or `{ 'global', 'win' }` in `options.lua`).
const GLOBAL_LOCAL: [&str; 34] = [
    "autocomplete",
    "autoread",
    "backupcopy",
    "completeopt",
    "define",
    "dictionary",
    "diffanchors",
    "equalprg",
    "errorformat",
    "fillchars",
    "findfunc",
    "formatprg",
    "fsync",
    "grepformat",
    "grepprg",
    "include",
    "keywordprg",
    "lispwords",
    "listchars",
    "makeencoding",
    "makeprg",
    "path",
    "scrolloff",
    "scrolloffpad",
    "showbreak",
    "sidescrolloff",
    "statusline",
    "tagcase",
    "tags",
    "thesaurus",
    "thesaurusfunc",
    "undolevels",
    "virtualedit",
    "winbar",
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
        let r = self.set_cmd_in(
            &format!("filetype={}", ft.replace(' ', "\\ ")),
            crate::editor::options::Scope::Local,
        );
        if ft.len() != arg.len() {
            self.buf.did_filetype = false;
        }
        r
    }

    /// The options a `:set` names, with their values before it (for `OptionSet` and `FileType`).
    pub(in crate::editor) fn options_before(
        &mut self,
        args: &str,
        global: &crate::editor::options::Options,
        scope: crate::editor::options::Scope,
    ) -> Vec<OptOld> {
        let mut out: Vec<OptOld> = Vec::new();
        for word in args.split([' ', '\t']) {
            let n: String = word
                .chars()
                .take_while(|c| c.is_ascii_alphanumeric() || *c == '_')
                .collect();
            let long = crate::editor::options::long(&n)
                .or_else(|| n.strip_prefix("no").and_then(crate::editor::options::long))
                .or_else(|| n.strip_prefix("inv").and_then(crate::editor::options::long));
            let Some(name) = long else { continue };
            if out.iter().any(|o| o.name == name) {
                continue;
            }
            // A flag is a Boolean (`optval_as_tv`).
            let flag = self.buf.opts.kind(name) == Some(crate::editor::options::OptKind::Flag);
            let as_tv = |v: Option<super::Value>| {
                v.map(|v| {
                    if flag {
                        super::Value::Bool(matches!(v, super::Value::Int(n) if n != 0))
                    } else {
                        v
                    }
                })
            };
            let local = as_tv(self.buf.opts.lookup(name));
            let g = as_tv(global.lookup(name));
            let used = match scope {
                crate::editor::options::Scope::Global => g.clone(),
                crate::editor::options::Scope::Both if GLOBAL_LOCAL.contains(&name) => g.clone(),
                _ => local.clone(),
            };
            out.push(OptOld {
                name,
                used,
                global: g,
                local,
            });
        }
        out
    }

    /// After a `:set`: `FileType` for 'filetype' (`did_set_option`), then `OptionSet` for every option set
    /// (`apply_optionset_autocmd`). `:set` calls it after each of its arguments (`set_words`).
    pub(in crate::editor) fn options_after(
        &mut self,
        olds: Vec<OptOld>,
        touched: &[&'static str],
        scope: crate::editor::options::Scope,
        modeline: bool,
    ) {
        use crate::editor::options::Scope;
        if touched.contains(&"winbar") {
            self.set_winbar_all();
        }
        // `did_set_statusline` of a float: its status line shows or goes.
        if touched.contains(&"statusline") {
            self.update_float_statuslines();
        }
        let mut seen: Vec<&str> = Vec::new();
        for &name in touched {
            if seen.contains(&name) {
                continue;
            }
            seen.push(name);
            let Some(old) = olds.iter().find(|o| o.name == name) else {
                continue;
            };
            let new = if scope == Scope::Global {
                self.global_option(name)
            } else {
                self.buf.opts.lookup(name)
            };
            let new = new.map(|v| {
                if matches!(old.used, Some(super::Value::Bool(_))) {
                    super::Value::Bool(matches!(v, super::Value::Int(n) if n != 0))
                } else {
                    v
                }
            });
            if name == "filetype" && scope != Scope::Global {
                let changed = new.as_ref().map(super::Value::text)
                    != old.used.as_ref().map(super::Value::text);
                if !modeline || changed {
                    self.do_filetype_autocmd(changed);
                }
            }
            // `starting`, or an `OptionSet` that runs already.
            let ty = self
                .vim_vars
                .borrow()
                .get("option_type")
                .map(super::Value::text)
                .unwrap_or_default();
            if !self.scripts.started || !ty.is_empty() || !self.au.has_event(EVENT_OPTIONSET) {
                continue;
            }
            // `apply_optionset_autocmd`: 'modified' is deferred (`aucmd_defer_modified` of the current buffer).
            if name == "modified" {
                if !(self.buf.opts.bt_nofile() && !self.buf.listed) {
                    // (The value set: `lookup` gives `bufIsChanged()`.)
                    let on = self.buf.opts.modified;
                    self.queue_modified_turns(true);
                    self.au.deferred.push((
                        EVENT_OPTIONSET,
                        "modified".into(),
                        self.buf.id,
                        vec![("modified", super::Value::Bool(on))],
                    ));
                }
                continue;
            }
            let v = |x: &Option<super::Value>| x.clone().unwrap_or(super::Value::Str("".into()));
            let local = scope == Scope::Local || modeline;
            let set = |e: &mut Self, k: &str, x: super::Value| {
                e.vim_vars.borrow_mut().insert(k.into(), x);
            };
            set(self, "option_old", v(&old.used));
            set(self, "option_new", v(&new));
            set(
                self,
                "option_type",
                super::Value::Str(if local { "local" } else { "global" }.into()),
            );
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
                    set(
                        self,
                        "option_command",
                        super::Value::Str("setglobal".into()),
                    );
                    set(self, "option_oldglobal", v(&old.used));
                }
                Scope::Both => {
                    set(self, "option_command", super::Value::Str("set".into()));
                    set(self, "option_oldlocal", v(&old.local));
                    set(self, "option_oldglobal", v(&old.global));
                }
            }
            self.apply_autocmds(EVENT_OPTIONSET, Some(name), None, false, None);
            // A turn of 'modified' inside `OptionSet` is not queued (`aucmd_defer_modified`).
            self.queue_modified_turns(false);
            // `reset_v_option_vars`.
            for k in [
                "option_new",
                "option_old",
                "option_oldlocal",
                "option_oldglobal",
                "option_type",
                "option_command",
            ] {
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
