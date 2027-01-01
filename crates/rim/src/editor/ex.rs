//! Ex command lines: the range (`%`, `.`, `$`, `N`, `'x`, `/pat/`, `?pat?`, `\/`, `\?`, `\&`,
//! `+N`/`-N`, `,`/`;`), the command name and its argument, and the commands that work on lines.

use super::parse::char_key;
use std::{
    fs,
    io::{self, BufWriter, Write},
    mem,
    path::{Path, PathBuf},
};

use crate::keys::{KeyCode, KeyEvent};
use piece_tree::{Edit, LineEnding, Text};

use super::{
    Editor, Kind, Mode, graphemes,
    graphemes::Tabs,
    options::{Scope, SetCtx, WinOpts, tabstop_set},
    parse::{self},
    registers::{Reg, RegKind},
    script,
    script::{AddrType, EXFLAG_LIST, EXFLAG_NR},
    search::{self, Search},
    substitute,
    windows::Resize,
};

/// Start of a line address.
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) enum Base {
    /// `.`
    Current,
    /// `$`
    Last,
    /// 1-based line number; 0 is "before the first line" (`:0r`, `:m0`).
    Line(usize),
    /// `'x`
    Mark(char),
    /// `/pat/`, or `?pat?` when `back`; an empty pattern is the last search. `off` is the offset `do_search` reads after it (a line
    /// offset only: `get_address` gives no `SEARCH_OPT`), which becomes the one of the last search.
    Search {
        pat: String,
        back: bool,
        off: search::Offset,
    },
    /// `\/` and `\?`: the last search pattern; `\&` (`sub`): the last substitute pattern.
    Again { back: bool, sub: bool },
}

/// A line address: a base plus a `+N`/`-N` offset.
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct Addr {
    pub base: Base,
    pub offset: isize,
}

/// One or two addresses; with `semi` (`;`) the second one counts from the first.
#[derive(Clone, Debug, PartialEq, Eq)]
pub(in crate::editor) struct LineRange {
    pub first: Addr,
    pub last: Option<Addr>,
    pub semi: bool,
}

impl LineRange {
    /// `%`
    pub fn whole() -> LineRange {
        LineRange {
            first: Addr {
                base: Base::Line(1),
                offset: 0,
            },
            last: Some(Addr {
                base: Base::Last,
                offset: 0,
            }),
            semi: false,
        }
    }
}

/// A parsed command line: range, name (letters, or one of `& < > =`) and the rest.
#[derive(Debug, PartialEq, Eq)]
pub(super) struct ExCmd<'a> {
    pub range: Option<LineRange>,
    pub name: &'a str,
    pub arg: &'a str,
}

fn number(s: &mut &str) -> Option<usize> {
    let end = s.find(|c: char| !c.is_ascii_digit()).unwrap_or(s.len());
    let (digits, rest) = s.split_at(end);
    *s = rest;
    digits.parse().ok()
}

/// Keeps `\x` pairs other than the delimiter: they belong to the regex (`\d`, `\b`).
pub(super) fn keep_escape(c: char, out: &mut String) {
    out.push('\\');
    out.push(c);
}

/// Text up to the next unescaped `d`; `\d` stands for `d`, `unescape` maps other `\x` pairs.
/// Returns the text and whether the delimiter was found.
pub(super) fn field(s: &mut &str, d: char, unescape: impl Fn(char, &mut String)) -> (String, bool) {
    let mut out = String::new();
    let mut it = s.char_indices();
    while let Some((i, c)) = it.next() {
        if c == d {
            *s = &s[i + c.len_utf8()..];
            return (out, true);
        }
        if c == '\\' {
            match it.next() {
                Some((_, n)) if n == d => out.push(d),
                Some((_, n)) => unescape(n, &mut out),
                None => out.push('\\'),
            }
        } else {
            out.push(c);
        }
    }
    *s = "";
    (out, false)
}

/// `skip_regexp_ex` with 'magic' of a pattern delimited by `d` (a collection may hold it); `\d` stands for `d`, other `\x`
/// pairs are kept. Returns the pattern and whether the delimiter was found.
pub(super) fn pattern_field(s: &mut &str, d: char, magic: bool) -> (String, bool) {
    if !d.is_ascii() {
        return field(s, d, keep_escape);
    }
    let end = super::script::cmdline::skip_regexp_magic(s, 0, d as u8, magic);
    let mut out = String::new();
    let mut it = s[..end].chars();
    while let Some(c) = it.next() {
        if c == '\\' {
            match it.next() {
                Some(n) if n == d => out.push(d),
                Some(n) => keep_escape(n, &mut out),
                None => out.push('\\'),
            }
        } else {
            out.push(c);
        }
    }
    let found = end < s.len();
    *s = if found { &s[end + 1..] } else { "" };
    (out, found)
}

fn addr(s: &mut &str) -> Result<Option<Addr>, String> {
    let base = if let Some(rest) = s.strip_prefix('.') {
        *s = rest;
        Some(Base::Current)
    } else if let Some(rest) = s.strip_prefix('$') {
        *s = rest;
        Some(Base::Last)
    } else if let Some(rest) = s.strip_prefix('\'') {
        let mut it = rest.chars();
        let m = it.next().ok_or("E16: Invalid range")?;
        *s = it.as_str();
        Some(Base::Mark(m))
    } else if let Some(d) = s.chars().next().filter(|c| matches!(c, '/' | '?')) {
        *s = &s[1..];
        let (pat, _) = field(s, d, keep_escape);
        let off = if s.starts_with(['+', '-']) || s.starts_with(|c: char| c.is_ascii_digit()) {
            search::Offset::parse(s)
        } else {
            search::Offset::None
        };
        Some(Base::Search {
            pat,
            back: d == '?',
            off,
        })
    } else if let Some(c) = s
        .strip_prefix('\\')
        .and_then(|r| r.chars().next())
        .filter(|c| matches!(c, '/' | '?' | '&'))
    {
        *s = &s[2..];
        Some(Base::Again {
            back: c == '?',
            sub: c == '&',
        })
    } else if s.starts_with(|c: char| c.is_ascii_digit()) {
        Some(Base::Line(number(s).ok_or("E16: Invalid range")?))
    } else {
        None
    };
    let mut offset = 0isize;
    let mut any = false;
    while let Some(sign) = s.chars().next().filter(|c| matches!(c, '+' | '-')) {
        *s = &s[1..];
        let n = number(s).unwrap_or(1).min(isize::MAX as usize) as isize;
        offset = offset.saturating_add(if sign == '+' { n } else { -n });
        any = true;
    }
    Ok(match base {
        Some(base) => Some(Addr { base, offset }),
        // `+2` alone counts from the cursor line.
        None if any => Some(Addr {
            base: Base::Current,
            offset,
        }),
        None => None,
    })
}

pub(super) fn parse(cmd: &str) -> Result<ExCmd<'_>, String> {
    let mut s = cmd.trim_start_matches([' ', ':']);
    let range = if let Some(rest) = s.strip_prefix('%') {
        s = rest;
        Some(LineRange::whole())
    } else {
        match addr(&mut s)? {
            None => None,
            Some(first) => match s.chars().next().filter(|c| matches!(c, ',' | ';')) {
                Some(sep) => {
                    s = &s[1..];
                    let last = addr(&mut s)?.ok_or("E16: Invalid range")?;
                    Some(LineRange {
                        first,
                        last: Some(last),
                        semi: sep == ';',
                    })
                }
                None => Some(LineRange {
                    first,
                    last: None,
                    semi: false,
                }),
            },
        }
    };
    let s = s.trim_start();
    let n = if script::one_letter_k(s) || script::one_letter_s(s) {
        1
    } else if s.starts_with(|c: char| c.is_ascii_alphabetic()) {
        s.find(|c: char| !c.is_ascii_alphabetic())
            .unwrap_or(s.len())
    } else {
        usize::from(s.starts_with(['&', '<', '>', '=', '#', '~', '!']))
    };
    // `:dl` and `:delp` are `:delete`; docmd has read the flag already.
    let n = n - usize::from(script::delete_flag(&s[..n]).is_some());
    Ok(ExCmd {
        range,
        name: &s[..n],
        arg: &s[n..],
    })
}

/// `name` is `long` or an abbreviation of it at least as long as `short` (vim's `:d[elete]`).
pub(super) const DIRTY: &str = "E37: No write since last change (add ! to override)";
/// `e_winfixbuf_cannot_go_to_buffer`.
pub(super) const WINFIXBUF: &str = "E1513: Cannot switch buffer. 'winfixbuf' is enabled";

pub(super) fn abbr(name: &str, short: &str, long: &str) -> bool {
    name.len() >= short.len() && long.starts_with(name)
}

/// Ex command names, as `Tab` completes them (`Editor::command` takes their vim abbreviations).
pub(super) const NAMES: &[&str] = &[
    "bNext",
    "bdelete",
    "bnext",
    "bprevious",
    "break",
    "buffer",
    "buffers",
    "call",
    "changes",
    "clearjumps",
    "close",
    "compact",
    "const",
    "continue",
    "copy",
    "cquit",
    "defer",
    "delete",
    "delmarks",
    "digraphs",
    "earlier",
    "echo",
    "echoerr",
    "echomsg",
    "echon",
    "edit",
    "else",
    "elseif",
    "endfor",
    "endif",
    "endwhile",
    "enew",
    "execute",
    "files",
    "finish",
    "for",
    "global",
    "colorscheme",
    "goto",
    "highlight",
    "if",
    "join",
    "jumps",
    "later",
    "let",
    "lockvar",
    "ls",
    "marks",
    "messages",
    "move",
    "new",
    "nohlsearch",
    "normal",
    "only",
    "print",
    "qall",
    "quit",
    "quitall",
    "read",
    "redo",
    "retab",
    "saveas",
    "set",
    "sort",
    "source",
    "split",
    "stats",
    "substitute",
    "syntax",
    "undo",
    "undojoin",
    "undolist",
    "unlet",
    "unlockvar",
    "version",
    "vglobal",
    "vnew",
    "vsplit",
    "wall",
    "while",
    "wq",
    "wqall",
    "write",
    "xall",
    "xit",
    "yank",
];

/// Commands whose argument is a file name, as (shortest abbreviation, name).
pub(super) const FILE_COMMANDS: &[(&str, &str)] = &[
    ("e", "edit"),
    ("sp", "split"),
    ("vs", "vsplit"),
    ("r", "read"),
    ("w", "write"),
    ("sav", "saveas"),
    ("wq", "wq"),
    ("x", "xit"),
];

impl Editor {
    /// `ex_splitview`: when `:split file` worked, the window it came from has the new buffer as its alternate file.
    /// `get_findfunc`: the buffer's 'findfunc', else the global one.
    pub(super) fn get_findfunc(&self) -> (String, Option<script::Value>) {
        let o = &self.buf.opts;
        if o.local_findfunc.is_empty() {
            (
                self.global_opts.findfunc.clone(),
                self.global_opts.ffu_cb.0.clone(),
            )
        } else {
            (o.local_findfunc.clone(), o.ffu_cb.0.clone())
        }
    }

    /// `call_findfunc`: the List 'findfunc' gives for `pat` (`cmdcomplete`: for the completion of the command line); `E1514` when it
    /// gives something else, None when it failed.
    pub(super) fn call_findfunc(
        &mut self,
        pat: &str,
        cmdcomplete: bool,
    ) -> Option<Vec<script::Value>> {
        let cb = self.get_findfunc().1?;
        // Lock the text to prevent weird things from happening.
        self.scripts.textlock += 1;
        let r = self.call_value(
            &cb,
            vec![
                script::Value::Str(pat.into()),
                script::Value::Bool(cmdcomplete),
            ],
            None,
        );
        self.scripts.textlock -= 1;
        match r {
            Ok(script::Value::List(l)) => Some(l.borrow().to_vec()),
            Ok(_) => {
                self.error("E1514: 'findfunc' did not return a List type");
                None
            }
            Err(m) => {
                if !m.is_empty() {
                    self.error(m);
                }
                None
            }
        }
    }

    /// `findfunc_find_file`: the `count`th name 'findfunc' gives for `arg`; `E345` when it gives none, `E347` when it gives less.
    pub(super) fn findfunc_find_file(&mut self, arg: &str, count: i64) -> Option<String> {
        // (A call that failed is an empty List.)
        let list = self.call_findfunc(arg, false).unwrap_or_default();
        if list.is_empty() {
            self.error(format!("E345: Can't find file \"{arg}\" in path"));
        } else if count > list.len() as i64 {
            self.error(format!("E347: No more file \"{arg}\" found in path"));
        } else if let Some(script::Value::Str(s)) = list.get((count - 1).max(0) as usize) {
            return Some(s.to_string());
        }
        None
    }

    /// `ex_find` (`:find`, `:sfind`): the file `arg` in 'path' (the `count`th one: `line2` with a range), or what 'findfunc' gives,
    /// edited; `:sfind` splits first (the range is the size of the new window).
    pub(super) fn ex_find(
        &mut self,
        split: bool,
        forceit: bool,
        addr_count: u32,
        line2: i64,
        arg: &str,
    ) -> Result<(), String> {
        if !split && !self.check_can_set_curbuf(forceit) {
            return Ok(());
        }
        let count = if addr_count > 0 { line2 } else { 1 };
        let fname = if !self.get_findfunc().0.is_empty() {
            self.findfunc_find_file(arg, count)
        } else {
            let mut st = script::filesearch::Find::empty();
            let mut f = self.find_file_in_path(&mut st, Some(arg), script::filesearch::FNAME_MESS);
            // Repeat finding the file "count" times (`:sfind` finds the first one).
            let mut count = if split { 1 } else { count };
            while f.is_some() && count > 1 {
                count -= 1;
                f = self.find_file_in_path(&mut st, None, script::filesearch::FNAME_MESS);
            }
            f
        };
        let Some(fname) = fname else { return Ok(()) };
        if !split {
            return self.edit_file(&fname, forceit, true);
        }
        let old = self.win.id;
        if !self.split_window(
            false,
            if addr_count > 0 {
                line2.max(0) as usize
            } else {
                0
            },
        ) {
            return Ok(());
        }
        self.splitview_binding(arg);
        let r = self.edit_file(&fname, forceit, false);
        self.old_window_alt(old, &fname);
        r
    }

    /// `ex_splitview` after the split: 'scrollbind' and 'cursorbind' go when another file is edited, `:split` alone keeps them.
    fn splitview_binding(&mut self, arg: &str) {
        if arg.is_empty() {
            self.do_check_scrollbind(false);
        } else {
            self.reset_binding();
        }
    }

    fn old_window_alt(&mut self, old: usize, arg: &str) {
        let cur = self.buf.id;
        if !arg.is_empty() && old != self.win.id && self.win_list().contains(&old) {
            self.with_window(old, |e| {
                if e.buf.id != cur {
                    e.win.alt = Some(cur);
                }
            });
        }
    }

    /// Runs `f` on the global options, which `filetype` and `buftype` never reach (`noglob` in Neovim).
    pub(super) fn on_global(&mut self, f: impl FnOnce(&mut super::options::Options)) {
        let (ft, bt, ro, bh, busy) = (
            self.global_opts.filetype.clone(),
            self.global_opts.buftype.clone(),
            self.global_opts.readonly,
            self.global_opts.bufhidden.clone(),
            self.global_opts.busy,
        );
        f(&mut self.global_opts);
        // `did_set_statustabline_rulerformat`: an empty global 'statusline' is the default.
        if self.global_opts.statusline.is_empty() {
            self.global_opts.statusline = super::options::DEFAULT_STATUSLINE.into();
        }
        self.global_opts.touched.clear();
        // (`parse_winhl_opt` without a window: the global value has no namespace to spoil.)
        self.global_opts.winhl_dead = false;
        (
            self.global_opts.filetype,
            self.global_opts.buftype,
            self.global_opts.readonly,
            self.global_opts.bufhidden,
            self.global_opts.busy,
        ) = (ft, bt, ro, bh, busy);
    }

    /// The options of global scope are one value for every buffer, and for the buffers to come (`copy_global`).
    /// `set_no_hlsearch`: 'hlsearch' highlights again (`false`), or not until a search or `:set hlsearch` (`true`, `:nohlsearch`);
    /// `v:hlsearch` tells which, with the option.
    pub(super) fn set_no_hlsearch(&mut self, flag: bool) {
        (self.hl, self.noh_done) = (!flag, flag);
        self.set_vim_var_nr("hlsearch", i64::from(!flag && self.buf.opts.hlsearch));
    }

    pub(super) fn share_global(&mut self) {
        // Every option set (`:set`, `:let &opt`, `setbufvar()`...) ends here: what was worked out from the options is stale.
        self.opt_tick += 1;
        // `did_set_ambiwidth`, `did_set_emoji`: the cells of the chars change.
        super::graphemes::set_widths(self.buf.opts.ambiwidth == "double", self.buf.opts.emoji);
        self.msg_geom();
        // `syn_check_group` of `parse_winhl_opt` and `parse_shape_opt`: the groups the value names exist now (`hlexists()`), a bad name
        // of 'guicursor' gives its error and the value stays. (The global copy checked the same value: its list goes.)
        let mut groups = std::mem::take(&mut self.buf.opts.new_groups);
        let global = std::mem::take(&mut self.global_opts.new_groups);
        if groups.is_empty() {
            groups = global;
        }
        // (An empty name is a new group each time, as `syn_name2id_len` finds none.)
        for g in &groups {
            if let Err(m) = self.hl_groups.syn_check_group_pub(g) {
                if m.starts_with("E5248") {
                    self.msg_source();
                }
                self.error(m);
            }
        }
        if self.buf.opts.touched.contains(&"winhighlight") {
            self.win_ns_sync(self.win.id, true);
        }
        // `did_set_autochdir`.
        if self.buf.opts.touched.contains(&"autochdir") {
            self.do_autochdir();
        }
        if self.buf.opts.paste_set || self.global_opts.paste_set {
            self.buf.opts.paste_set = false;
            self.global_opts.paste_set = false;
            self.did_set_paste();
        }
        // (`p_fic` and `cmp_flags` are read by functions that get no options.)
        super::script::expand::set_fic(self.buf.opts.fileignorecase);
        super::script::fuzzy::set_casemap(&self.buf.opts.casemap);
        self.buf.opts.copy_global(&mut self.global_opts);
        for b in &mut self.buffers {
            self.buf.opts.copy_global(&mut b.opts);
        }
    }

    /// `did_set_paste`: 'paste' on saves and turns off the options that change typed text, of every buffer and the global
    /// values; off gives them back. Set again while on, they are turned off again.
    fn did_set_paste(&mut self) {
        let (old, ..) = self.paste_old;
        let o = &mut self.buf.opts;
        if o.paste {
            if !old {
                o.paste_save();
                self.buffers.iter_mut().for_each(|b| b.opts.paste_save());
                self.paste_old = (old, o.showmatch, o.smarttab, o.ruler);
                self.global_opts.paste_save();
            }
            o.paste_zero();
            self.buffers.iter_mut().for_each(|b| b.opts.paste_zero());
            (o.showmatch, o.smarttab, o.ruler) = (false, false, false);
            self.global_opts.paste_zero();
        } else if old {
            o.paste_restore();
            self.buffers.iter_mut().for_each(|b| b.opts.paste_restore());
            let (_, sm, sta, ru) = self.paste_old;
            (o.showmatch, o.smarttab, o.ruler) = (sm, sta, ru);
            self.global_opts.paste_restore();
        }
        self.paste_old.0 = self.buf.opts.paste;
    }

    /// Before an option is read or set: the scratch fields of `buf.opts` that stand for the document and window.
    pub(super) fn opts_in(&mut self) {
        self.buf.opts.touched.clear();
        let lines = (self.win.line as i64 + 1, self.line_count() as i64);
        (self.buf.opts.addr_lines, self.global_opts.addr_lines) = (lines, lines);
        self.buf.opts.autocomplete = self
            .buf
            .opts
            .local_autocomplete
            .unwrap_or(self.global_opts.autocomplete);
        self.buf.opts.autoread = self
            .buf
            .opts
            .local_autoread
            .unwrap_or(self.global_opts.autoread);
        for n in super::options::GLOBAL_LOCAL {
            let g = self
                .global_opts
                .clone()
                .gl_pair(n)
                .map(|(v, _)| v.clone())
                .unwrap_or_default();
            if let Some((v, l)) = self.buf.opts.gl_pair(n) {
                *v = if l.is_empty() { g } else { l.clone() };
            }
        }
        self.ff_in();
        self.win_in();
        // There can be only one window with 'previewwindow' set (in the tab page).
        self.buf.opts.pvw_elsewhere = self.win_list().into_iter().any(|w| {
            w != self.win.id && self.window_by_id(w).is_some_and(|w| w.opts.previewwindow)
        });
        // `check_chars_options`: the global 'listchars'/'fillchars' and the local ones of the other windows.
        let others = self
            .all_tab_windows()
            .into_iter()
            .filter(|&w| w != self.win.id);
        let others = others
            .filter_map(|w| self.window_by_id(w))
            .filter(|w| !w.opts.listchars.is_empty() || !w.opts.fillchars.is_empty());
        let others: Vec<_> = others
            .map(|w| (w.opts.listchars.clone(), w.opts.fillchars.clone()))
            .collect();
        self.buf.opts.other_chars.clear();
        self.buf.opts.other_chars.push((
            self.global_opts.listchars.clone(),
            self.global_opts.fillchars.clone(),
        ));
        self.buf.opts.other_chars.extend(others);
        // `min_rows_for_all_tabpages`: the windows and the command line need these rows.
        let mut min = 0;
        let _ = self.run_frames_pub(|fr, cx| min = fr.total_min_height(cx));
        self.buf.opts.min_rows = (min + isize::from(self.buf.opts.cmdheight > 0)).max(2) as usize;
    }

    /// The window-local options of the window are in `buf.opts` (`scrolloff`: the local value, else the global one).
    pub(super) fn win_in(&mut self) {
        self.win.opts.store(&mut self.buf.opts, &self.global_opts);
        self.buf.opts.win_height = self.win.rows;
        self.buf.opts.term_rows = self.term_rows;
    }

    /// After an option was set: the window takes the scratch fields back. `:set` (not `local`, a modeline) writes the
    /// window's global values too, and a `scrolloff` it names clears the local one (the global value is set by
    /// `on_global`); a modeline gives the window its own `scrolloff` and leaves the global one.
    pub(super) fn win_out(
        &mut self,
        local: bool,
        scrolloff: bool,
        sidescrolloff: bool,
        scrolloffpad: bool,
    ) {
        let named = self.buf.opts.touched.clone();
        // `did_set_hlsearch`: setting or resetting 'hlsearch' turns the highlighting on again.
        if named.contains(&"hlsearch") {
            self.set_no_hlsearch(false);
        }
        if named.contains(&"splitkeep") {
            self.did_set_splitkeep();
        }
        // `option_was_set(kOptBackground)`, and the groups get the colors of the background (`did_set_background`).
        if named.contains(&"background") {
            self.bg_was_set = true;
        }
        // `did_set_verbosefile`: the file is closed and opened again; one that cannot be opened is `E484` and the option is given up.
        if named.contains(&"verbosefile") {
            self.msgs.verbose_stop();
            let name = self.buf.opts.verbosefile.clone();
            self.msgs.vfile_set = !name.is_empty();
            if !name.is_empty() {
                // `verbose_open`.
                self.msgs.vfile_did_open = true;
                match std::fs::OpenOptions::new()
                    .create(true)
                    .append(true)
                    .open(&name)
                {
                    Ok(f) => self.msgs.vfile = Some(f),
                    Err(_) => {
                        self.error(format!("E484: Can't open file {name}"));
                        // The word of the argument that names the option.
                        let word = self
                            .set_arg
                            .split_whitespace()
                            .find(|w| w.starts_with("vfile=") || w.starts_with("verbosefile="))
                            .unwrap_or("verbosefile");
                        self.error(format!("E474: Invalid argument: {word}"));
                        self.buf.opts.verbosefile.clear();
                        self.global_opts.verbosefile.clear();
                        self.msgs.vfile_set = false;
                    }
                }
            }
        }
        // `set_option_sctx`: where each option was last set.
        let ctx = self.current_sctx();
        for n in &named {
            // `:setlocal` is the local value's, `:setglobal` the global one's, `:set` both.
            if self.set_scope != Scope::Local {
                self.opt_last_set.insert(((*n).to_string(), false), ctx);
            }
            if self.set_scope != Scope::Global {
                self.opt_last_set.insert(((*n).to_string(), true), ctx);
            }
        }
        self.did_set_background();
        let mut new = WinOpts::load(
            &self.buf.opts,
            self.win.opts.scrolloff,
            self.win.opts.sidescrolloff,
        );
        new.scrolloffpad = self.win.opts.scrolloffpad;
        new.diff_save = self.win.opts.diff_save.clone();
        if scrolloff {
            new.scrolloff = local.then_some(self.buf.opts.scrolloff);
        }
        if sidescrolloff {
            new.sidescrolloff = local.then_some(self.buf.opts.sidescrolloff);
        }
        if scrolloffpad {
            new.scrolloffpad = local.then_some(self.buf.opts.scrolloffpad);
        }
        // 'showbreak' is global-local as well.
        new.showbreak = self.win.opts.showbreak.clone();
        if named.contains(&"showbreak") {
            new.showbreak = if local {
                self.buf.opts.showbreak.clone()
            } else {
                String::new()
            };
        }
        // 'virtualedit' too: `:set` leaves the window on the global value, `:setlocal` gives it its own.
        new.ve = self.win.opts.ve.clone();
        if named.contains(&"virtualedit") {
            new.ve = if local {
                self.buf.opts.ve.clone()
            } else {
                String::new()
            };
        }
        // 'statusline' is global-local like 'fillchars': `:set` clears the window's own value, `:setlocal` gives it one.
        new.statusline = self.win.opts.statusline.clone();
        if named.contains(&"statusline") {
            new.statusline = if local {
                self.buf.opts.statusline.clone()
            } else {
                String::new()
            };
        }
        new.winbar = self.win.opts.winbar.clone();
        if named.contains(&"winbar") {
            new.winbar = if local {
                self.buf.opts.winbar.clone()
            } else {
                String::new()
            };
        }
        // `did_set_global_chars_option`: `:set` leaves the window on the global value, `:setlocal` gives it its own.
        new.fillchars = self.win.opts.fillchars.clone();
        if named.contains(&"fillchars") {
            new.fillchars = if local {
                self.buf.opts.fillchars.clone()
            } else {
                String::new()
            };
        }
        new.listchars = self.win.opts.listchars.clone();
        if named.contains(&"listchars") {
            new.listchars = if local {
                self.buf.opts.listchars.clone()
            } else {
                String::new()
            };
        }
        if !local {
            // The global value of a window option is written for the options the command named.
            let touched = std::mem::take(&mut self.buf.opts.touched);
            self.win.all_opts.take_named(&new, &touched);
        }
        self.buf.opts.touched.clear();
        // The width of the number column goes into the text width at once (`win_col_off` is worked out when it is used).
        let full = self.win.text_w.saturating_add(self.gutter());
        let old = std::mem::replace(&mut self.win.opts, new);
        // `did_set_signcolumn`, `did_set_number_relativenumber`: `check_signcolumn(NULL, win)`.
        if named
            .iter()
            .any(|n| matches!(*n, "signcolumn" | "number" | "relativenumber"))
        {
            self.check_signcolumn();
        }
        // `w_nrwidth_line_count = 0`: the width of the number column of a 'statuscolumn' is made again.
        if named.iter().any(|n| {
            matches!(
                *n,
                "statuscolumn" | "number" | "relativenumber" | "numberwidth" | "signcolumn"
            )
        }) {
            self.reset_nrwidth();
        }
        if self.screen_drawn && self.win.text_w != usize::MAX {
            self.win.text_w = full.saturating_sub(self.gutter()).max(1);
        }
        self.win.fdc_seen = self.lead_cols();
        let o = &self.win.opts;
        // `did_set_smoothscroll`: no part of the top line is skipped without it.
        if old.smoothscroll && !o.smoothscroll {
            self.win.top_sub = 0;
        }
        if named.contains(&"scrollbind") {
            self.did_set_scrollbind();
        }
        // `did_set_virtualedit`: the cursor is worked out again at the column it had (`validate_virtcol`, `coladvance`).
        if named.contains(&"virtualedit") {
            if !local {
                self.global_opts.ve = self.buf.opts.ve.clone();
            }
            if old.ve != self.win.opts.ve || !local {
                let v = self.validate_virtcol();
                let (c, add, _) = self.getvpos(self.win.line, v);
                self.win.col = c;
                self.win.coladd = add;
            }
        }
        // `did_set_diff`: the buffer may join or leave the diff buffers.
        if named.contains(&"diff") {
            self.diff_buf_adjust(self.win.id);
        }
        // `did_set_diffopt`.
        if named.contains(&"diffopt") {
            self.diffopt_changed();
        }
        // `did_set_diffanchors` (`OPT_LOCAL`: `:setlocal`).
        if named.contains(&"diffanchors") {
            self.diffanchors_changed(local);
        }
        // `check_redraw` of the options that redraw the window (`kOptFlagRedrWin`): the cursor, the bottom line and the top line are
        // worked out again.
        // `did_set_option` calls `check_redraw` for any option it sets, changed or not.
        let redraws = [
            "number",
            "relativenumber",
            "numberwidth",
            "wrap",
            "list",
            "listchars",
            "fillchars",
            "linebreak",
            "breakindent",
            "breakindentopt",
            "breakat",
            "smoothscroll",
            "cpoptions",
            "foldenable",
            "foldlevel",
            "foldmethod",
            "foldminlines",
            "foldnestmax",
            "foldmarker",
            "foldignore",
            "foldexpr",
            "foldtext",
            "foldcolumn",
            "foldclose",
            // (`all_windows`: `changed_window_setting(curwin)` too.)
            "ambiwidth",
            "arabicshape",
            "cmdheight",
            "display",
            "emoji",
            "laststatus",
            "showbreak",
            "showtabline",
        ];
        // `did_set_option`: an option that redraws the windows or has `curswant` makes the wanted column be worked out again from the
        // cursor (not after `$`).
        const CURSWANT: [&str; 55] = [
            "ambiwidth",
            "arabic",
            "arabicshape",
            "breakat",
            "breakindent",
            "breakindentopt",
            "cmdheight",
            "concealcursor",
            "conceallevel",
            "cpoptions",
            "diff",
            "diffexpr",
            "diffopt",
            "display",
            "emoji",
            "fileencoding",
            "fileformat",
            "fillchars",
            "foldclose",
            "foldcolumn",
            "foldenable",
            "foldexpr",
            "foldignore",
            "foldlevel",
            "foldlevelstart",
            "foldmarker",
            "foldmethod",
            "foldminlines",
            "foldnestmax",
            "foldopen",
            "foldtext",
            "guitablabel",
            "guitabtooltip",
            "isprint",
            "keymap",
            "laststatus",
            "linebreak",
            "list",
            "listchars",
            "number",
            "numberwidth",
            "relativenumber",
            "rightleft",
            "rightleftcmd",
            "scrollback",
            "showbreak",
            "showtabline",
            "signcolumn",
            "smoothscroll",
            "statuscolumn",
            "synmaxcol",
            "tabstop",
            "vartabstop",
            "virtualedit",
            "wrap",
        ];
        if self.win.want_col != usize::MAX && named.iter().any(|n| CURSWANT.contains(n)) {
            self.win.want_set = true;
        }
        // The `did_set_*` callbacks of the fold options run for every option an assignment named, changed or not.
        let o = &self.win.opts.fold;
        let fold_all = (named.contains(&"foldmethod"))
            || ((named.contains(&"shiftwidth") || named.contains(&"tabstop")) && o.is_indent())
            || (named.contains(&"foldminlines"))
            || (named.contains(&"foldexpr") && o.is_expr())
            || (named.contains(&"foldignore") && o.is_indent())
            || (named.contains(&"foldmarker") && o.is_marker())
            || (named.contains(&"foldnestmax") && (o.is_syntax() || o.is_indent()));
        let new_level =
            named.contains(&"foldlevel") || (named.contains(&"foldmethod") && o.is_diff());
        if named.contains(&"foldmethod") && o.is_syntax() {
            self.syntax_fold_touch();
        }
        if fold_all {
            self.fold_update_all();
        }
        if new_level {
            self.new_fold_level();
        }
        // `OptionSet` of `_fold.lua`: the levels are made again (the event is not given while starting up).
        if self.scripts.started
            && (old.fold.minlines, old.fold.nestmax)
                != (self.win.opts.fold.minlines, self.win.opts.fold.nestmax)
        {
            self.syntax_fold_reset();
        }
        let o = &self.win.opts;
        if named.iter().any(|n| redraws.contains(n))
            || (
                old.number,
                old.relativenumber,
                old.numberwidth,
                old.wrap,
                old.list,
                old.smoothscroll,
            ) != (
                o.number,
                o.relativenumber,
                o.numberwidth,
                o.wrap,
                o.list,
                o.smoothscroll,
            )
        {
            self.changed_window_setting();
        }
    }

    /// Before an option is read or set: `opts.fileformat` takes the line ending of the document.
    pub(super) fn ff_in(&mut self) {
        self.buf.opts.fileformat = ff_name(self.buf.doc.eol()).into();
        let (modified, differs, dirty) = (
            self.buf.modified,
            self.buf.ff_differs(),
            self.buf.is_dirty(),
        );
        let o = &mut self.buf.opts;
        (o.modified, o.ff_changed, o.modified_set, o.dirty) = (modified, differs, false, dirty);
        self.buf.opts.buflisted = self.buf.listed;
    }

    /// After an option was set: the document takes `opts.fileformat` (`did_set_fileformat`).
    pub(super) fn ff_out(&mut self) {
        let eol = match self.buf.opts.fileformat.as_str() {
            "dos" => LineEnding::CrLf,
            "mac" => LineEnding::Cr,
            _ => LineEnding::Lf,
        };
        if eol != self.buf.doc.eol() {
            self.buf.doc.set_eol(eol);
        }
        // `:set buflisted` and `:set nobuflisted`.
        self.buf.listed = self.buf.opts.buflisted;
        // `:set modified` and `:set nomodified` (`did_set_modified`): `nomodified` is `save_file_ff()` too.
        if mem::take(&mut self.buf.opts.modified_set) {
            self.buf.modified = self.buf.opts.modified;
            self.buf.modified_was_set = self.buf.opts.modified;
            if !self.buf.modified {
                self.buf.save_file_ff();
            }
        }
    }
}

/// `bt_dontwrite_msg`.
pub(super) const BT_DONTWRITE: &str = "E382: Cannot write, 'buftype' option is set";

fn ff_name(eol: LineEnding) -> &'static str {
    match eol {
        LineEnding::Lf => "unix",
        LineEnding::CrLf => "dos",
        LineEnding::Cr => "mac",
    }
}

/// The number a `:sort n|x|b|o` line sorts on: the first digit of the kind (a `-` before it is part of it), `None` when
/// there is none (such a line sorts first). Saturates like `vim_str2nr`.
fn sort_number(key: &str, what: u8) -> Option<i64> {
    let b = key.as_bytes();
    let found = match what {
        b'x' => b.iter().position(u8::is_ascii_hexdigit),
        b'b' => b.iter().position(|&c| c == b'0' || c == b'1'),
        _ => b.iter().position(u8::is_ascii_digit),
    }?;
    let neg = found > 0 && b[found - 1] == b'-';
    let mut rest = &key[found..];
    let (radix, pre) = match what {
        b'x' => (16, ["0x", "0X"]),
        b'b' => (2, ["0b", "0B"]),
        b'o' => (8, ["0o", "0O"]),
        _ => (10, ["", ""]),
    };
    // A prefix of the radix is skipped when digits follow it.
    for p in pre {
        if !p.is_empty()
            && rest.starts_with(p)
            && rest[2..].chars().next().is_some_and(|c| c.is_digit(radix))
        {
            rest = &rest[2..];
        }
    }
    let mut v: i64 = 0;
    for c in rest.chars() {
        let Some(d) = c.to_digit(radix) else { break };
        v = v
            .saturating_mul(i64::from(radix))
            .saturating_add(i64::from(d));
    }
    Some(if neg { -v } else { v })
}

/// The float `:sort f` sorts on: `strtod` of the key after blanks and a `+`; an empty key sorts first.
fn sort_float(key: &str) -> f64 {
    let s = key.trim_start_matches([' ', '\t']);
    let s = match s.strip_prefix('+') {
        Some(r) => r.trim_start_matches([' ', '\t']),
        None => s,
    };
    if s.is_empty() {
        return -f64::MAX;
    }
    // The longest prefix that is a number.
    let b = s.as_bytes();
    let mut i = 0;
    if b[0] == b'-' || b[0] == b'+' {
        i += 1;
    }
    let lower = s[i..].to_ascii_lowercase();
    if lower.starts_with("inf") {
        return if b[0] == b'-' {
            f64::NEG_INFINITY
        } else {
            f64::INFINITY
        };
    }
    if lower.starts_with("nan") {
        return f64::NAN;
    }
    // A hexadecimal float: `0x1F`, `0x1.8p3`.
    if lower.starts_with("0x")
        && lower[2..]
            .chars()
            .next()
            .is_some_and(|c| c.is_ascii_hexdigit() || c == '.')
    {
        let neg = b[0] == b'-';
        let mut v = 0.0f64;
        let mut chars = lower[2..].chars().peekable();
        while let Some(d) = chars.peek().and_then(|c| c.to_digit(16)) {
            v = v * 16.0 + f64::from(d);
            chars.next();
        }
        let mut scale = 1.0 / 16.0;
        if chars.peek() == Some(&'.') {
            chars.next();
            while let Some(d) = chars.peek().and_then(|c| c.to_digit(16)) {
                v += f64::from(d) * scale;
                scale /= 16.0;
                chars.next();
            }
        }
        if chars.peek() == Some(&'p') {
            chars.next();
            let rest: String = chars.collect();
            let digits: String = rest
                .chars()
                .enumerate()
                .take_while(|(i, c)| c.is_ascii_digit() || (*i == 0 && (*c == '-' || *c == '+')))
                .map(|(_, c)| c)
                .collect();
            if let Ok(x) = digits.parse::<i32>() {
                v *= 2f64.powi(x);
            }
        }
        return if neg { -v } else { v };
    }
    let start_digits = i;
    while i < b.len() && b[i].is_ascii_digit() {
        i += 1;
    }
    if i < b.len() && b[i] == b'.' {
        i += 1;
        while i < b.len() && b[i].is_ascii_digit() {
            i += 1;
        }
    }
    if i == start_digits {
        return 0.0;
    }
    if i < b.len() && (b[i] == b'e' || b[i] == b'E') {
        let mut j = i + 1;
        if j < b.len() && (b[j] == b'-' || b[j] == b'+') {
            j += 1;
        }
        if j < b.len() && b[j].is_ascii_digit() {
            while j < b.len() && b[j].is_ascii_digit() {
                j += 1;
            }
            i = j;
        }
    }
    s[..i].parse().unwrap_or(0.0)
}

/// `ex_retab` of one line: each run of blanks holding a tab (with `all`, also runs of two or more spaces) is rewritten
/// for the stops `new`, keeping its width under the stops `old`. Columns are screen cells of the
/// clusters before the run (a wide char counts 2). `indent_only` stops after the first run.
fn retab_line(
    s: &str,
    old: Tabs,
    new: Tabs,
    all: bool,
    et: bool,
    indent_only: bool,
) -> (String, bool) {
    let mut out = String::with_capacity(s.len());
    let (mut col, mut run, mut run_col, mut tab) = (0, String::new(), 0, false);
    // `ml_replace` runs for a run that is rewritten (also into the same text): that is a changed line.
    let mut touched = false;
    let mut flush = |out: &mut String, run: &mut String, start: usize, end: usize, tab: bool| {
        let entered = tab || (all && run.chars().filter(|&c| c == ' ').count() > 1);
        if entered && et {
            out.extend(std::iter::repeat_n(' ', end - start));
            touched = true;
        } else if entered {
            // The run is only rewritten when it held a Tab or the new one is shorter.
            let (tabs, spaces) = new.fromto(start, end);
            if tab || tabs + spaces < end - start {
                out.extend(std::iter::repeat_n('\t', tabs));
                out.extend(std::iter::repeat_n(' ', spaces));
                touched = true;
            } else {
                out.push_str(run);
            }
        } else {
            out.push_str(run);
        }
        run.clear();
    };
    let mut rest = s;
    for g in graphemes::iter(s) {
        rest = &rest[g.len()..];
        match g {
            " " | "\t" => {
                let ch = if g == " " { ' ' } else { '\t' };
                if run.is_empty() {
                    (run_col, tab) = (col, false);
                }
                run.push(ch);
                tab |= ch == '\t';
                col += if ch == '\t' { old.pad(col) } else { 1 };
            }
            _ => {
                if !run.is_empty() {
                    flush(&mut out, &mut run, run_col, col, tab);
                }
                // `-indentonly`: the first char that is not a blank ends the line, whether blanks came before it or not.
                if indent_only {
                    out.push_str(g);
                    out.push_str(rest);
                    return (out, touched);
                }
                out.push_str(g);
                // Screen cells, so a tab after wide chars keeps its place on screen.
                col += graphemes::width(g, old.ts);
            }
        }
    }
    if !run.is_empty() {
        flush(&mut out, &mut run, run_col, col, tab);
    }
    (out, touched)
}

/// Writes through a temp file renamed over the target, so a failed write never truncates it (as 'writebackup' restoring the
/// original: no "Original file may be lost" warning). Symlinks are followed so the link survives and the temp file sits on the
/// target's filesystem. The error is the message of `buf_write` (`E212`, `E514`, `E667`).
pub(super) fn write_atomic(
    path: &Path,
    text: &Text,
    eol: LineEnding,
    final_eol: bool,
    empty: bool,
) -> Result<u64, String> {
    let target = fs::canonicalize(path).unwrap_or_else(|_| path.to_path_buf());
    let mut tmp = target.clone().into_os_string();
    tmp.push(".rim.tmp");
    let tmp = PathBuf::from(tmp);
    let file = fs::File::create(&tmp).map_err(|e| e212(&e))?;
    if let Ok(meta) = fs::metadata(&target) {
        file.set_permissions(meta.permissions())
            .map_err(|e| e212(&e))?;
        #[cfg(unix)]
        {
            use std::os::unix::fs::{MetadataExt, fchown};
            // Best effort: only root can give a file away; group members can keep the group.
            let _ = fchown(&file, Some(meta.uid()), Some(meta.gid()));
        }
    }
    let r = write_body(file, text, eol, final_eol, empty)
        .and_then(|n| fs::rename(&tmp, &target).map(|()| n).map_err(|e| e212(&e)));
    if r.is_err() {
        let _ = fs::remove_file(&tmp);
    }
    r
}

/// `E212: Can't open file for writing: %s` of `buf_write`.
fn e212(e: &io::Error) -> String {
    format!(
        "E212: Can't open file for writing: {}",
        super::script::funcs::os_strerror(e)
    )
}

/// The lines into `file`, then `os_fsync`: `E514` when a write fails, `E667` when the sync does.
fn write_body(
    file: fs::File,
    text: &Text,
    eol: LineEnding,
    final_eol: bool,
    empty: bool,
) -> Result<u64, String> {
    const E514: &str = "E514: Write error (file system full?)";
    let mut w = Counting(BufWriter::new(file), 0);
    // `ML_EMPTY`: a buffer created empty or emptied by an edit writes nothing.
    if !empty {
        text.write_to(&mut w, eol).map_err(|_| E514.to_string())?;
        if final_eol {
            w.write_all(eol.as_str().as_bytes())
                .map_err(|_| E514.to_string())?;
        }
    }
    let n = w.1;
    w.0.into_inner()
        .map_err(|_| E514.to_string())?
        .sync_all()
        .map_err(|e| {
            format!(
                "E667: Fsync failed: {}",
                super::script::funcs::os_strerror(&e)
            )
        })?;
    Ok(n)
}

/// Counts the bytes written: the `NB` of the message of `:w`.
struct Counting<W>(W, u64);

impl<W: Write> Write for Counting<W> {
    fn write(&mut self, b: &[u8]) -> io::Result<usize> {
        let n = self.0.write(b)?;
        self.1 += n as u64;
        Ok(n)
    }
    fn flush(&mut self) -> io::Result<()> {
        self.0.flush()
    }
}

/// `msg_add_fileformat`, `msg_add_lines` of `bufwrite.c`: what follows the name in the message of a write.
pub(super) fn written_msg(
    name: &str,
    new: bool,
    eol: LineEnding,
    noeol: bool,
    lines: usize,
    bytes: u64,
) -> String {
    let ff = match eol {
        LineEnding::Lf => "",
        LineEnding::CrLf => "[dos]",
        LineEnding::Cr => "[mac]",
    };
    let new = if new { "[New]" } else { "" };
    let noeol = if noeol { "[noeol]" } else { "" };
    let sp = if new.is_empty() && ff.is_empty() && noeol.is_empty() {
        ""
    } else {
        " "
    };
    format!("\"{name}\" {new}{noeol}{ff}{sp}{lines}L, {bytes}B written")
}

fn append_to(
    path: &Path,
    text: &Text,
    eol: LineEnding,
    final_eol: bool,
    empty: bool,
) -> Result<u64, String> {
    let file = fs::OpenOptions::new()
        .append(true)
        .create(true)
        .open(path)
        .map_err(|e| e212(&e))?;
    write_body(file, text, eol, final_eol, empty)
}

/// Lines `:g` and `:normal` still have to visit, as `(start, end, alive)` (end: the next line's
/// start, or the text length), moved by every edit like vim's line marks. A line an edit removes
/// whole is no longer alive; one joined into the previous line no longer starts a line, which
/// the visit checks. Entries from `next` on are stored without `shift`: an edit that ends before
/// the next line to visit (the usual case: the command edited the line it ran on, or the text
/// above) only adds to `shift`, so a whole `:g` costs O(lines) instead of O(lines²).
#[derive(Default)]
pub(super) struct LineMarks {
    lines: Vec<(usize, usize, bool)>,
    next: usize,
    shift: isize,
}

impl LineMarks {
    fn new(text: &Text, lines: impl Iterator<Item = usize>) -> LineMarks {
        let last = text.line_count() - 1;
        let end = |l: usize| {
            if l < last {
                text.line_to_offset(l + 1)
            } else {
                text.len()
            }
        };
        LineMarks {
            lines: lines
                .map(|l| (text.line_to_offset(l), end(l), true))
                .collect(),
            next: 0,
            shift: 0,
        }
    }

    fn at(&self, off: usize) -> usize {
        off.wrapping_add_signed(self.shift)
    }

    /// `text` is the text after `edits`: an insertion at the very start of the next line that does not end with a line break
    /// is typed into that line (Neovim's mark is a flag of the line, `ml_replace` keeps it), so the line starts where it did.
    pub fn map(&mut self, edits: &[Edit], text: &Text) {
        for ed in edits {
            let Some(&(s, _, _)) = self.lines.get(self.next) else {
                return;
            };
            let delta = ed.new_len as isize - ed.old_len as isize;
            let typed_in = edits.len() == 1
                && ed.old_len == 0
                && ed.start == self.at(s)
                && ed.start + ed.new_len <= text.len()
                && !text.slice(ed.start..ed.start + ed.new_len).ends_with('\n');
            if !typed_in && ed.start + ed.old_len <= self.at(s) {
                self.shift += delta;
                continue;
            }
            let shift = mem::take(&mut self.shift);
            for (s, e, alive) in &mut self.lines[self.next..] {
                let (a, b) = (s.wrapping_add_signed(shift), e.wrapping_add_signed(shift));
                *alive &= !(ed.old_len > 0 && ed.start <= a && b <= ed.start + ed.old_len);
                (*s, *e) = (ed.map(a), ed.map(b));
            }
            if typed_in {
                // The shift was flushed above, so the stored start is the real one.
                self.lines[self.next].0 = ed.start;
            }
        }
    }

    /// Start of the next line to visit that is still alive and still starts a line.
    fn pop(&mut self, text: &Text) -> Option<usize> {
        while let Some(&(s, _, alive)) = self.lines.get(self.next) {
            let s = self.at(s);
            self.next += 1;
            if alive && s <= text.len() && text.line_to_offset(text.offset_to_line(s)) == s {
                return Some(s);
            }
        }
        None
    }
}

/// Which of `:print`, `:number` and `:list` runs.
#[derive(Clone, Copy, PartialEq)]
enum Print {
    Plain,
    Number,
    List,
}

/// `msg_prt_line`: a line as `:print` shows it, by the 'listchars' of the window (`lcs`) when `list` (or 'list') is set. A Tab is
/// blanks up to the next 'tabstop', or the `tab:` chars; a control character is `^X`; an empty line is one blank, else the next
/// message would overwrite it.
pub(super) fn msg_prt_line(
    s: &str,
    list: bool,
    tabs: Tabs,
    lcs: &super::options::ListChars,
) -> String {
    let b = s.as_bytes();
    let white = |c: u8| c == b' ' || c == b'\t';
    let mut trail = None;
    let mut lead = None;
    if list {
        if lcs.trail.is_some() {
            let mut t = b.len();
            while t > 0 && white(b[t - 1]) {
                t -= 1;
            }
            trail = Some(t);
        }
        if lcs.lead.is_some() || !lcs.leadmultispace.is_empty() || lcs.leadtab.is_some() {
            let l = b.iter().take_while(|&&c| white(c)).count();
            // In a line full of blanks all of them are treated as trailing.
            lead = (l < b.len()).then_some(l);
        }
    }
    let mut out = String::new();
    if s.is_empty() && !(list && lcs.eol.is_some()) {
        out.push(' ');
    }
    let (mut i, mut col, mut multispace_pos) = (0usize, 0usize, 0usize);
    // What a Tab or a control char still has to put: `n_extra` chars, the middle ones `sc_extra` (or the rest of `p_extra`), the last `sc_final`.
    let (mut n_extra, mut sc_extra, mut sc_final, mut p_extra): (
        usize,
        Option<char>,
        Option<char>,
        Vec<char>,
    ) = (0, None, None, Vec::new());
    loop {
        let sc;
        if n_extra > 0 {
            n_extra -= 1;
            sc = if n_extra == 0 && sc_final.is_some() {
                sc_final
            } else if sc_extra.is_some() {
                sc_extra
            } else {
                (!p_extra.is_empty()).then(|| p_extra.remove(0))
            };
        } else if let Some(g) = graphemes::iter(&s[i.min(s.len())..])
            .next()
            .filter(|g| g.len() > 1)
        {
            let c = g.chars().next().unwrap_or(' ');
            col += graphemes::width(c.encode_utf8(&mut [0; 4]), tabs.ts);
            match lcs.nbsp {
                Some(n) if list && (c == '\u{a0}' || c == '\u{202f}') => out.push(n),
                _ => out.push_str(g),
            }
            i += g.len();
            continue;
        } else {
            let c = if i < b.len() { b[i] } else { 0 };
            i += 1;
            sc_extra = None;
            sc_final = None;
            let in_multispace = list
                && c == b' '
                && (b.get(i) == Some(&b' ') || (col > 0 && i >= 2 && b[i - 2] == b' '));
            if !in_multispace {
                multispace_pos = 0;
            }
            let lead_here = lead.is_some_and(|l| i <= l);
            let mut cur = if c == 0 { None } else { Some(c as char) };
            if c == b'\t' && (!list || lcs.tab.is_some()) {
                // Tab amount depends on the current column.
                n_extra = tabs.pad(col) - 1;
                if !list {
                    cur = Some(' ');
                    sc_extra = Some(' ');
                } else {
                    let (c1, c2, c3) = if lead_here {
                        lcs.leadtab.or(lcs.tab)
                    } else {
                        lcs.tab
                    }
                    .unwrap_or((' ', ' ', None));
                    cur = Some(if n_extra == 0 && c3.is_some() {
                        c3.unwrap_or(c1)
                    } else {
                        c1
                    });
                    sc_extra = Some(c2);
                    sc_final = c3;
                }
            } else if c == 0 && list && lcs.eol.is_some() {
                p_extra = Vec::new();
                n_extra = 1;
                cur = lcs.eol;
                i -= 1;
            } else if c != 0 && (c < 0x20 || c == 0x7f) {
                n_extra = 1;
                p_extra = vec![(c ^ 0x40) as char];
                cur = Some('^');
            } else if c == b' ' {
                let mut rep = None;
                if lead_here && in_multispace && !lcs.leadmultispace.is_empty() {
                    rep = Some(lcs.leadmultispace[multispace_pos]);
                    multispace_pos = (multispace_pos + 1) % lcs.leadmultispace.len();
                } else if lead_here && lcs.lead.is_some() {
                    rep = lcs.lead;
                } else if trail.is_some_and(|t| i > t) {
                    rep = lcs.trail;
                } else if in_multispace && !lcs.multispace.is_empty() {
                    rep = Some(lcs.multispace[multispace_pos]);
                    multispace_pos = (multispace_pos + 1) % lcs.multispace.len();
                } else if list && lcs.space.is_some() {
                    rep = lcs.space;
                }
                cur = Some(rep.unwrap_or(' '));
            }
            sc = cur;
        }
        let Some(sc) = sc else { break };
        out.push(sc);
        col += 1;
    }
    out
}

impl Editor {
    /// Runs one command; returns false to quit. `Editor::command` splits a line first.
    pub(in crate::editor) fn command_one(&mut self, line: &str) -> bool {
        let c = match parse(line) {
            Ok(c) => c,
            Err(e) => {
                self.error(e);
                return true;
            }
        };
        if let Some(s) = substitute::parse(c.range.clone(), c.name, c.arg, self.buf.opts.magic) {
            match s {
                Ok(s) => self.substitute(s),
                Err(e) => self.error(e),
            }
            return true;
        }
        let (bang, arg) = match c.arg.strip_prefix('!') {
            Some(a) => (true, a.trim_start_matches([' ', '\t'])),
            None => (false, c.arg.trim_start_matches([' ', '\t'])),
        };
        // Most arguments ignore trailing blanks; `:normal` keeps them.
        // Only blanks and tabs: a carriage return is not white space to Neovim (`:let x = 1^M` is `E488`).
        let a = arg.trim_end_matches([' ', '\t']);
        let (n, r) = (c.name, c.range.as_ref());
        // `do_exedit` of `:view` and `:sview`: `:edit` and `:split` with `readonlymode` set.
        let view = abbr(n, "vie", "view") || abbr(n, "sv", "sview");
        let n = if abbr(n, "vi", "visual") {
            // `:visual` is `ex_edit` (`do_exedit`), as `:edit`.
            "edit"
        } else if !view {
            n
        } else if n.starts_with('s') {
            "split"
        } else {
            "edit"
        };
        // `:view` of the buffer it has reads it again: `readfile` with `readonlymode` sets 'readonly'.
        let view_reload = view
            && n == "edit"
            && (a.is_empty()
                || self
                    .buf
                    .path
                    .as_deref()
                    .is_some_and(|p| super::buffers::same_file(p, &super::fname(a))));
        let before = self.buf.id;
        self.scripts.view_cmd = view;
        let res = match n {
            "" if a.is_empty() && r.is_some() => self.goto_line(r),
            "" if a.is_empty() => Ok(()),
            "wq" | "x" | "xi" | "xit" => {
                // `ex_exit`: `:wq` always writes, `:x` only when the buffer was changed; a file name goes
                // with the write, as `:w file`. A write that failed leaves the buffer modified, and `:q` then refuses.
                let write = n == "wq" || self.is_dirty();
                // We plan to exit if there is only one relevant window.
                let save_exiting = self.exiting;
                if self.check_more(false, bang) && self.only_one_window() {
                    self.exiting = true;
                }
                let mut ok = true;
                if write {
                    match self.write_cmd(None, bang, a) {
                        Ok(()) => {
                            ok = !self.is_dirty() || !a.is_empty();
                        }
                        Err(e) => {
                            self.error(e);
                            ok = false;
                        }
                    }
                }
                // `not_exiting`.
                if !ok {
                    self.exiting = save_exiting;
                    return true;
                }
                let running = self.quit(bang, false, None);
                if running {
                    self.exiting = save_exiting;
                }
                return running;
            }
            "wqa" | "wqal" | "wqall" | "xa" | "xal" | "xall" => {
                let save_exiting = std::mem::replace(&mut self.exiting, true);
                let running = !self.write_all(bang) || self.quit(false, true, None);
                if running {
                    self.exiting = save_exiting;
                }
                return running;
            }
            // `ex_cquit`: no question, no `QuitPre`: `getout` with the count, else 1.
            _ if abbr(n, "cq", "cquit") => {
                self.exit_value = self.window_arg(r).map_or(1, |n| n as i64);
                self.exiting_vars();
                return false;
            }
            _ if abbr(n, "wa", "wall") => {
                self.write_all(bang);
                Ok(())
            }
            _ if abbr(n, "w", "write") => self.write_cmd(r, bang, a),
            // `ex_update`: the same as `:w` when the buffer is changed.
            _ if abbr(n, "up", "update") => {
                // `ex_update`: a file that is gone is written again too.
                if self.buf.is_dirty()
                    || (!self.buf.opts.bt_nofilename()
                        && self.buf.path.as_ref().is_some_and(|p| !p.exists()))
                {
                    self.write_cmd(r, bang, a)
                } else {
                    Ok(())
                }
            }
            _ if abbr(n, "q", "quit") => {
                let wnr = self.window_arg(r);
                return self.quit(bang, false, wnr);
            }
            _ if abbr(n, "qa", "qall") || abbr(n, "quita", "quitall") => {
                return self.quit(bang, true, None);
            }
            _ if abbr(n, "clo", "close") => {
                let wnr = self.window_arg(r);
                self.ex_close(bang, wnr)
            }
            _ if abbr(n, "cd", "cd")
                || abbr(n, "chd", "chdir")
                || abbr(n, "lc", "lcd")
                || abbr(n, "lch", "lchdir")
                || abbr(n, "tcd", "tcd")
                || abbr(n, "tch", "tchdir")
                || abbr(n, "bc", "bcd")
                || abbr(n, "bch", "bchdir") =>
            {
                let scope = match n.as_bytes()[0] {
                    b'l' => "window",
                    b't' => "tabpage",
                    b'b' => "buffer",
                    _ => "global",
                };
                self.cd_cmd(a, scope, bang)
            }
            _ if abbr(n, "pw", "pwd") => match std::env::current_dir() {
                Ok(cwd) => {
                    self.pwd_msg(cwd.display().to_string());
                    Ok(())
                }
                Err(e) => Err(format!("E187: Unknown: {e}")),
            },
            _ if abbr(n, "winc", "wincmd") => {
                // `ex_wincmd`: one char; the range or count is the count of the window command.
                let count = self.window_arg(r);
                // `CTRL-W g` and `CTRL-W CTRL-G` have an extra command character (a blank too: `arg` is not trimmed).
                let mut cs = arg.chars();
                match (cs.next(), cs.next()) {
                    (Some('g' | '\x07'), x) => match x {
                        Some(x) if cs.as_str().trim_start_matches([' ', '\t']).is_empty() => {
                            self.window_g_cmd(Some(x), count);
                            Ok(())
                        }
                        _ => Err("E474: Invalid argument".into()),
                    },
                    (Some(c), None) => {
                        self.window_cmd(c, count);
                        Ok(())
                    }
                    (Some(_), Some(x)) if a.chars().count() == 1 && matches!(x, ' ' | '\t') => {
                        self.window_cmd(a.chars().next().expect("one char"), count);
                        Ok(())
                    }
                    (Some(_), Some(_)) => Err("E474: Invalid argument".into()),
                    (None, _) => Err("E471: Argument required".into()),
                }
            }
            _ if abbr(n, "fc", "fclose") => {
                // `ex_fclose`: the count is `line1`, the cursor line without a range (`ADDR_OTHER` defaults only `line2`).
                let count = match r.map(|r| &r.first.base) {
                    Some(Base::Line(n)) => *n,
                    _ => self.win.line + 1,
                };
                self.win_float_remove(bang, count)
            }
            _ if abbr(n, "hid", "hide") => {
                let wnr = self.window_arg(r);
                self.ex_hide(wnr);
                Ok(())
            }
            _ if abbr(n, "on", "only") => {
                if self.window_layout_locked() {
                    return true;
                }
                // `win_goto` the window named, then close the others.
                if let Some(n) = self.window_arg(r) {
                    let id = self.window_by_number(Some(n));
                    if id != self.win.id {
                        self.win_enter(id);
                    }
                }
                self.only_window(bang, true, false);
                Ok(())
            }
            "let" => self.let_cmd(a, false),
            _ if abbr(n, "cons", "const") => self.let_cmd(a, true),
            _ if abbr(n, "so", "source") => match self.source_cmd(r, bang, a) {
                Ok(go) => return go,
                Err(e) => Err(e),
            },
            _ if abbr(n, "unl", "unlet") => self.unlet_cmd(bang, a),
            _ if abbr(n, "lockv", "lockvar") => self.lockvar_cmd(true, bang, a),
            _ if abbr(n, "unlo", "unlockvar") => self.lockvar_cmd(false, bang, a),
            _ if abbr(n, "ec", "echo") => self.echo_cmd(script::Echo::Plain, a),
            "echon" => self.echo_cmd(script::Echo::NoNewline, a),
            _ if abbr(n, "echom", "echomsg") => self.echo_cmd(script::Echo::Msg, a),
            _ if abbr(n, "echoe", "echoerr") => self.echo_cmd(script::Echo::Err, a),
            // `ex_echohl`: the number of the group (`syn_name2id`), 0 for none (`None` too, unless such a group was made).
            _ if abbr(n, "echoh", "echohl") => {
                self.scripts.echo_hl = self.hl_groups.name2id_pub(a);
                Ok(())
            }
            _ if abbr(n, "exe", "execute") => match self.execute_cmd(a) {
                Ok(go) => return go,
                Err(e) => Err(e),
            },
            _ if abbr(n, "cal", "call") => self.call_cmd(r, a, false),
            _ if abbr(n, "defe", "defer") => self.call_cmd(r, a, true),
            _ if abbr(n, "redi", "redir") => self.redir_cmd(bang, a),
            _ if abbr(n, "dig", "digraphs") => self.digraphs_cmd(a, bang),
            _ if abbr(n, "res", "resize") => self.resize_cmd(
                self.scripts.cmod_split & script::cmdline::WSP_VERT != 0,
                a,
                r,
            ),
            // `ex_edit`: `:enew` is always another buffer.
            _ if abbr(n, "ene", "enew") && !self.check_can_set_curbuf(bang) => Ok(()),
            _ if abbr(n, "ene", "enew") => {
                let hide = self.buf_hide();
                self.enew(bang, hide, false)
            }
            _ if abbr(n, "new", "new") || abbr(n, "vne", "vnew") => {
                let old = self.win.id;
                let size = std::mem::take(&mut self.scripts.ea_size);
                if self.split_window(n.starts_with('v'), size) {
                    self.splitview_binding(a);
                    let r = if a.is_empty() {
                        self.enew(bang, true, true)
                    } else {
                        self.edit_file(a, bang, false)
                    };
                    if r.is_err() {
                        self.exedit_close_split();
                    }
                    self.old_window_alt(old, a);
                    r
                } else {
                    Ok(())
                }
            }
            _ if abbr(n, "sp", "split") || abbr(n, "vs", "vsplit") => {
                let old = self.win.id;
                let size = std::mem::take(&mut self.scripts.ea_size);
                if self.split_window(n.starts_with('v'), size) {
                    self.splitview_binding(a);
                    let r = if a.is_empty() {
                        // `do_exedit` without a file: `check_arg_idx(curwin)` for the new window.
                        self.check_arg_idx();
                        Ok(())
                    } else {
                        let r = self.edit_file(a, bang, false);
                        if r.is_err() {
                            self.exedit_close_split();
                        }
                        r
                    };
                    self.old_window_alt(old, a);
                    r
                } else {
                    Ok(())
                }
            }
            // `ex_edit`: `is_other_file(0, ffname)`.
            _ if abbr(n, "e", "edit")
                && !a.is_empty()
                && !self
                    .buf
                    .path
                    .as_deref()
                    .is_some_and(|p| super::buffers::same_file(p, &super::fname(a)))
                && !self.check_can_set_curbuf(bang) =>
            {
                Ok(())
            }
            _ if abbr(n, "e", "edit") && !a.is_empty() => self.edit_file(a, bang, true),
            _ if abbr(n, "ls", "ls")
                || abbr(n, "buffers", "buffers")
                || abbr(n, "files", "files") =>
            {
                let rows = self.list_buffers(bang, a);
                self.info_rows_each(rows);
                Ok(())
            }
            _ if abbr(n, "e", "edit") && a.is_empty() && self.buf.opts.buftype.starts_with('p') => {
                Err("cannot :edit a prompt buffer".into())
            }
            _ if abbr(n, "e", "edit") && a.is_empty() => {
                self.set_jump();
                if self.ecmd_check_changed(false, false, bang) {
                    Err(String::new())
                } else {
                    self.reload();
                    Ok(())
                }
            }
            _ if abbr(n, "syn", "syntax") => self.syntax_cmd(a),
            _ if abbr(n, "hi", "highlight") => self.highlight_cmd(a, bang),
            _ if abbr(n, "mks", "mksession") => self.mksession_cmd(bang, a),
            _ if abbr(n, "mk", "mkexrc") => self.mkexrc_cmd(bang, a),
            _ if abbr(n, "mkv", "mkvimrc") => self.mkvimrc_cmd(bang, a),
            _ if abbr(n, "mkvie", "mkview") => self.mkview_cmd(bang, a),
            _ if abbr(n, "sig", "sign") => self.sign_cmd(arg),
            _ if abbr(n, "lo", "loadview") => self.loadview_cmd(a),
            _ if abbr(n, "do", "doautocmd") => {
                self.ex_doautocmd(a);
                Ok(())
            }
            _ if abbr(n, "doautoa", "doautoall") => {
                self.ex_doautoall(a);
                Ok(())
            }
            _ if abbr(n, "colo", "colorscheme") => self.colorscheme_cmd(a),
            _ if abbr(n, "dif", "diffupdate") => {
                self.ex_diffupdate(bang);
                Ok(())
            }
            _ if abbr(n, "difft", "diffthis") => {
                self.ex_diffthis();
                Ok(())
            }
            _ if abbr(n, "diffo", "diffoff") => {
                self.ex_diffoff(bang);
                Ok(())
            }
            _ if abbr(n, "diffs", "diffsplit") => self.ex_diffsplit(a, bang),
            _ if abbr(n, "diffp", "diffpatch") => self.ex_diffpatch(a),
            _ if abbr(n, "mat", "match") => {
                let id = self.window_arg(r).unwrap_or(1);
                self.ex_match(id, a)
            }
            _ if abbr(n, "sync", "syncbind") => {
                self.ex_syncbind();
                Ok(())
            }
            _ if abbr(n, "swapn", "swapname") || n == "swapname" => {
                let s = self.swap_name(self.buf.id);
                if s.is_empty() {
                    self.info("No swap file");
                } else {
                    self.info(s);
                }
                Ok(())
            }
            _ if abbr(n, "pres", "preserve") => {
                self.swap_preserve();
                Ok(())
            }
            _ if abbr(n, "rec", "recover") => {
                if self.buf.is_dirty() && !bang {
                    Err(DIRTY.into())
                } else {
                    if !a.is_empty() {
                        self.buf.path = Some(super::fname(a));
                        self.buf.sfname = Some(a.to_string());
                    }
                    let _ = self.swap_recover(true);
                    Ok(())
                }
            }
            _ if abbr(n, "noh", "nohlsearch") => {
                self.set_no_hlsearch(true);
                Ok(())
            }
            _ if abbr(n, "his", "history") => self.history_cmd(a),
            _ if abbr(n, "mes", "messages") => self.messages_cmd(a),
            _ if abbr(n, "di", "display") || abbr(n, "reg", "registers") => {
                self.ex_display(a);
                Ok(())
            }
            _ if abbr(n, "undol", "undolist") => {
                self.ex_undolist();
                Ok(())
            }
            _ if abbr(n, "undoj", "undojoin") => {
                self.ex_undojoin();
                Ok(())
            }
            "go" | "got" | "goto" => self.goto_byte(a),
            _ if let Some(&(_, long)) = [
                ("ea", "earlier"),
                ("lat", "later"),
                ("u", "undo"),
                ("red", "redo"),
            ]
            .iter()
            .find(|(short, long)| abbr(n, short, long)) =>
            {
                self.time_travel(long, bang, a);
                Ok(())
            }
            // `ex_sleep`: the count is seconds, or milliseconds with `m`; the default is 1.
            _ if abbr(n, "sl", "sleep") => {
                let len = self.window_arg(r).unwrap_or(1) as i64;
                // The count was parsed off the front already.
                let a = if self.scripts.ea.count.is_some() {
                    a.trim_start_matches(|c: char| c.is_ascii_digit())
                        .trim_start()
                } else {
                    a
                };
                match a {
                    "m" | "" => {
                        self.do_sleep(if a.is_empty() {
                            len.saturating_mul(1000)
                        } else {
                            len
                        });
                        Ok(())
                    }
                    _ => Err(format!("E475: Invalid argument: {a}")),
                }
            }
            // `ex_intro`: no screen, no intro and no key to wait for.
            _ if abbr(n, "int", "intro") => {
                self.intro_colon = !self.headless;
                Ok(())
            }
            _ if abbr(n, "redr", "redraw") => {
                // `:redraw!` clears the screen, the command line with it.
                if bang {
                    self.cmdline_left = None;
                    self.ns_hl_fast = -1;
                }
                self.redraw_cmd();
                // `ex_redraw`: `msg_col = 0`.
                (self.msgs.silent_col, self.msgs.start_col) = (0, 0);
                Ok(())
            }
            // `:redrawstatus` (`ex_redrawstatus`): the status lines of the windows of the current buffer, or all with a `!`, are made again.
            _ if abbr(n, "redraws", "redrawstatus") => {
                self.redraw_status(bang);
                Ok(())
            }
            _ if abbr(n, "se", "set") => self.set_cmd(arg),
            _ if abbr(n, "setl", "setlocal") => self.set_cmd_in(arg, Scope::Local),
            _ if abbr(n, "setg", "setglobal") => self.setglobal_cmd(arg),
            _ if abbr(n, "setf", "setfiletype") => self.ex_setfiletype(arg.trim()),
            _ if abbr(n, "d", "delete") => self.delete_yank(r, false),
            _ if abbr(n, "y", "yank") => self.delete_yank(r, true),
            _ if abbr(n, "m", "move") => self.move_lines(r, a),
            "t" => self.copy_lines(r, a),
            _ if abbr(n, "co", "copy") => self.copy_lines(r, a),
            ">" | "<" => self.shift_cmd(r, n == ">", a),
            _ if abbr(n, "fo", "fold") => self.fold_cmd(r),
            _ if abbr(n, "foldo", "foldopen") || abbr(n, "foldc", "foldclose") => {
                self.foldopen_cmd(r, bang, abbr(n, "foldo", "foldopen"))
            }
            _ if abbr(n, "foldd", "folddoopen") || abbr(n, "folddoc", "folddoclosed") => {
                self.folddo_cmd(r, a, abbr(n, "folddoc", "folddoclosed"))
            }
            _ if abbr(n, "j", "join") => self.join_cmd(r, bang),
            _ if abbr(n, "p", "print") => self.print_cmd(r, Print::Plain),
            "#" => self.print_cmd(r, Print::Number),
            _ if abbr(n, "nu", "number") => self.print_cmd(r, Print::Number),
            _ if abbr(n, "l", "list") => self.print_cmd(r, Print::List),
            "k" => self.mark_cmd(r, a),
            _ if abbr(n, "pu", "put") => self.put_cmd(r, bang),
            _ if abbr(n, "ma", "mark") => self.mark_cmd(r, a),
            _ if abbr(n, "delm", "delmarks") => self.delmarks(bang, a.trim_start()),
            "marks" => self.ex_marks(a),
            _ if abbr(n, "ju", "jumps") => {
                self.ex_jumps();
                Ok(())
            }
            "changes" => {
                self.ex_changes();
                Ok(())
            }
            _ if abbr(n, "exm", "exmode") => {
                self.ex_exmode();
                Ok(())
            }
            // `ex_stopinsert`: Insert mode ends after the key that runs it, as with Esc (`insert_check`).
            _ if abbr(n, "stopi", "stopinsert") => {
                self.insert_one = None;
                self.stop_insert_mode = true;
                Ok(())
            }
            _ if n == "lua" && self.ex_lua_session(arg.trim_start()) => Ok(()),
            _ if abbr(n, "upt", "uptime") => {
                self.ex_uptime();
                Ok(())
            }
            _ if abbr(n, "oldf", "oldfiles") => {
                self.ex_oldfiles();
                Ok(())
            }
            _ if abbr(n, "rshad", "rshada") || abbr(n, "rvim", "rviminfo") => {
                self.ex_shada(true, bang, a);
                Ok(())
            }
            _ if abbr(n, "wshad", "wshada") || abbr(n, "wvim", "wviminfo") => {
                self.ex_shada(false, bang, a);
                Ok(())
            }
            // `ex_clearjumps`.
            _ if abbr(n, "cle", "clearjumps") => {
                (self.win.jumps, self.win.jump_add, self.win.jump_idx) =
                    (Vec::new(), Vec::new(), 0);
                Ok(())
            }
            "=" => self
                .lines(r, (self.line_count(), self.line_count()))
                .map(|(_, b)| self.info(b.to_string())),
            _ if abbr(n, "norm", "normal") => {
                self.keys_noremap = bang;
                let res = self.normal_cmd(r, arg);
                self.keys_noremap = false;
                res
            }
            _ if abbr(n, "sor", "sort") => self.sort(r, bang, a),
            _ if abbr(n, "g", "global") => self.global(r, bang, a),
            _ if abbr(n, "v", "vglobal") => self.global(r, true, a),
            _ if abbr(n, "r", "read") => self.read(r, bang, a),
            "!" => match r {
                None => self.bang(c.arg),
                Some(_) => self.filter(r, c.arg),
            },
            _ if abbr(n, "st", "stop") || abbr(n, "sus", "suspend") => {
                self.ex_stop(bang);
                Ok(())
            }
            _ if abbr(n, "sav", "saveas") => self.save_as(bang, a),
            _ if abbr(n, "ret", "retab") => self.retab(r, bang, a),
            // Ignore a ":version 9.99".
            _ if abbr(n, "ve", "version") && !a.is_empty() => Ok(()),
            _ if abbr(n, "ve", "version") => {
                self.info(format!("rim {}", env!("CARGO_PKG_VERSION")));
                Ok(())
            }
            "stats" => {
                self.info(self.stats());
                Ok(())
            }
            "compact" => {
                let (before, after) = self.compact();
                self.info(format!("{before} pieces -> {after}"));
                Ok(())
            }
            _ => Err(format!("E492: Not an editor command: {}", line.trim())),
        };
        self.scripts.view_cmd = false;
        // A buffer visited before does not get 'readonly' from the reading: `:view` wants it, unless another window shows it.
        if view
            && res.is_ok()
            && ((view_reload && self.buf.id == before)
                || self.win_list_all_tabs_showing(self.buf.id) == 1)
        {
            self.buf.opts.readonly = true;
        }
        // An empty message: the error was reported already (a search that found nothing).
        if let Err(e) = res
            && !e.is_empty()
        {
            self.error(e);
        }
        !self.quit
    }

    /// 1-based line of `a` (0: before the first line), with `.` standing for 1-based `cur`;
    /// `clamp` turns a line past the end into the last one (`:99`).
    fn resolve(&mut self, a: &Addr, cur: usize, clamp: bool) -> Result<usize, String> {
        let count = self.line_count();
        let base = match &a.base {
            Base::Current => cur,
            Base::Last => count,
            Base::Line(n) => *n,
            Base::Mark(m) => self.pos_of(self.mark(*m).ok_or("E20: Mark not set")?).0 + 1,
            Base::Search { pat, back, off } => {
                // `SEARCH_HIS` of the address: a pattern given goes into the search history.
                if !pat.is_empty() {
                    self.history
                        .add(super::cmdhist::HIST_SEARCH, pat, '\0', Some(self.maptick));
                }
                let r = self.address_search(pat, *back, cur);
                self.address_search_dir(*back, *off);
                r?
            }
            Base::Again { back, sub } => self.address_again(*back, *sub, cur)?,
        };
        let l = base
            .checked_add_signed(a.offset)
            .ok_or("E16: Invalid range")?;
        if l <= count {
            Ok(l)
        } else if clamp {
            Ok(count)
        } else {
            Err("E16: Invalid range".into())
        }
    }

    /// A pattern of an ex command: `^`/`$` match at line breaks (vim), an empty one is the last
    /// search. It becomes the last search, as in vim.
    pub(super) fn ex_regex(&mut self, pat: &str) -> Result<Search, String> {
        let pat = if pat.is_empty() {
            self.last_search
                .as_ref()
                .map(|s| s.pat.clone())
                .ok_or("E35: No previous regular expression")?
        } else {
            pat.to_string()
        };
        let mut s = Search::new(&format!("(?m){}", self.buf.opts.case_pattern(&pat)))?
            .with_src(search::Src::Pat(pat.clone()), Some(&self.buf.opts));
        s.pat = pat;
        // (`save_re_pat` keeps the pattern only: the direction and the offset of the last search stay.)
        if let Some(old) = &self.last_search {
            (s.back, s.offset) = (old.back, old.offset);
        }
        self.set_last_search(Some(s.clone()));
        Ok(s)
    }

    /// `do_search` of a `/pat/` or `?pat?` address: its direction is the one `n` goes in (`v:searchforward`), with the offset after the
    /// pattern.
    pub(super) fn address_search_dir(&mut self, back: bool, off: search::Offset) {
        self.set_vim_var_nr("searchforward", i64::from(!back));
        if let Some(s) = &mut self.last_search {
            (s.back, s.offset) = (back, off);
        }
    }

    /// `/pat/`: the next line (after 1-based `cur`) with a match, wrapping; `?pat?`: the previous.
    /// `\/`, `\?` and `\&`: the line of the next (or previous) match of the last search (`sub`: the
    /// last substitute) pattern after (before) line `cur`.
    pub(super) fn address_again(
        &mut self,
        back: bool,
        sub: bool,
        cur: usize,
    ) -> Result<usize, String> {
        let pat = if sub {
            self.last_sub.as_ref().map(|s| s.pat.clone())
        } else {
            self.last_search.as_ref().map(|s| s.pat.clone())
        };
        let pat = pat.ok_or(if sub {
            "E33: No previous substitute regular expression"
        } else {
            "E35: No previous regular expression"
        })?;
        self.address_search(&pat, back, cur)
    }

    pub(super) fn address_search(
        &mut self,
        pat: &str,
        back: bool,
        cur: usize,
    ) -> Result<usize, String> {
        let s = self.ex_regex(pat)?;
        let text = self.buf.doc.text();
        let found = if back {
            search::find_backward(text, &s.re, text.line_to_offset(cur.saturating_sub(1)))
        } else {
            let from = if cur < text.line_count() {
                text.line_to_offset(cur)
            } else {
                text.len()
            };
            search::find_forward(text, &s.re, from, from)
        };
        let (m, wrapped) = found.ok_or_else(|| {
            if self.buf.opts.wrapscan {
                format!("E486: Pattern not found: {}", s.pat)
            } else {
                search::no_wrap_error(back, &s.pat)
            }
        })?;
        if wrapped && !self.buf.opts.wrapscan {
            return Err(search::no_wrap_error(back, &s.pat));
        }
        Ok(text.offset_to_line(m.start) + 1)
    }

    /// First and last 1-based lines of `r` (in order), or `default` without a range.
    pub(super) fn lines(
        &mut self,
        r: Option<&LineRange>,
        default: (usize, usize),
    ) -> Result<(usize, usize), String> {
        self.lines_clamped(r, default, false)
    }

    fn lines_clamped(
        &mut self,
        r: Option<&LineRange>,
        default: (usize, usize),
        clamp: bool,
    ) -> Result<(usize, usize), String> {
        let Some(r) = r else { return Ok(default) };
        let cur = self.win.line + 1;
        let a = self.resolve(&r.first, cur, clamp)?;
        let b = match &r.last {
            None => a,
            Some(l) => self.resolve(l, if r.semi { a } else { cur }, clamp)?,
        };
        Ok((a.min(b), a.max(b)))
    }

    /// 0-based first and last lines; the default is the cursor line, or every line with `whole`.
    /// Line 0 counts as line 1.
    pub(super) fn range0(
        &mut self,
        r: Option<&LineRange>,
        whole: bool,
    ) -> Result<(usize, usize), String> {
        let default = if whole {
            (1, self.line_count())
        } else {
            (self.win.line + 1, self.win.line + 1)
        };
        let (a, b) = self.lines(r, default)?;
        Ok((a.max(1) - 1, b.max(1) - 1))
    }

    /// `count` lines starting at the range's last line (`:d 3`), clipped to the text.
    pub(super) fn counted(&self, (a, b): (usize, usize), count: Option<usize>) -> (usize, usize) {
        match count {
            None => (a, b),
            Some(n) => (b, (b + n - 1).min(self.line_count() - 1)),
        }
    }

    /// The column `beginline(BL_SOL | BL_FIX)` gives line `l`: with 'nostartofline' (Neovim's default) the one the cursor wanted, else the first
    /// non-blank (not on the NUL of a line of blanks).
    pub(in crate::editor) fn sol_col(&self, l: usize) -> usize {
        if self.global_opts.startofline {
            self.first_non_blank(l)
                .min(self.line_chars(l).saturating_sub(1))
        } else {
            self.col_wanted(l)
        }
    }

    /// `beginline(BL_SOL | BL_FIX)`: line `l`; with 'nostartofline' `w_curswant` stays as it is, else it is the new column.
    pub(in crate::editor) fn line_wanted_col(&mut self, l: usize) {
        self.win.line = l;
        self.win.col = self.sol_col(l);
        self.win.want_set |= self.global_opts.startofline;
        // `coladvance(w_curswant)` also works out `w_virtcol`.
        if !self.global_opts.startofline && self.win.want_col != usize::MAX {
            self.coladvance_cached(l, self.win.col, self.win.want_col);
        }
    }

    /// `beginline(BL_WHITE | BL_FIX)`: the first non-blank, or the last char of a line that is all blanks.
    pub(in crate::editor) fn first_line(&mut self, l: usize) {
        self.win.line = l;
        let col = self
            .first_non_blank(l)
            .min(self.line_chars(l).saturating_sub(1));
        self.set_col(col);
    }

    /// `:N`, `:/pat/`, `:'a`: the cursor goes to the last address; past the end, the last line.
    pub(in crate::editor) fn goto_line(&mut self, r: Option<&LineRange>) -> Result<(), String> {
        // `ex_range_without_command` does not `setpcmark()`.
        let (_, b) = self.lines_clamped(r, (0, 0), true)?;
        self.line_wanted_col(b.max(1) - 1);
        self.clamp_normal();
        Ok(())
    }

    /// `:go N`: byte N (1-based), the first one without N.
    fn goto_byte(&mut self, n: &str) -> Result<(), String> {
        match n.parse::<usize>() {
            Ok(n) => {
                self.set_jump();
                (self.win.line, self.win.col) = self.pos_of(self.byte_pos(n.saturating_sub(1)));
                self.win.want_set = true;
                self.clamp_normal();
            }
            Err(_) if n.is_empty() => {
                self.set_jump();
                (self.win.line, self.win.col) = (0, 0);
            }
            Err(_) => return Err(format!("E488: Trailing characters: {n}")),
        }
        Ok(())
    }

    /// `:dig[raphs][!]` lists the digraphs (`listdigraphs`, with headers when `!`), `:dig {a}{b} {number} ...` defines them
    /// (`putdigraph`).
    fn digraphs_cmd(&mut self, arg: &str, bang: bool) -> Result<(), String> {
        if !arg.is_empty() {
            return super::digraphs::putdigraph(&mut self.user_digraphs, arg);
        }
        let (text, tails) = super::digraphs::listdigraphs(&self.user_digraphs, bang, self.cols);
        self.info_rows_paged(text, true, super::messages::AfterQ::Lines(tails));
        Ok(())
    }

    /// `:res[ize] [+-]N`: rows of the current window; none: as many as possible.
    fn resize_cmd(&mut self, width: bool, arg: &str, r: Option<&LineRange>) -> Result<(), String> {
        // `ex_resize` reads the size with `atol`: a sign, the digits after it, the rest ignored (`:res x` is 0).
        let s = arg.trim_start();
        let digits = s.strip_prefix(['+', '-']).unwrap_or(s);
        let n = digits
            .bytes()
            .take_while(u8::is_ascii_digit)
            .fold(0isize, |n, d| {
                n.saturating_mul(10).saturating_add(isize::from(d - b'0'))
            });
        let how = match s.as_bytes().first() {
            None => Resize::Max,
            Some(b'+') => Resize::By(n),
            Some(b'-') => Resize::By(-n),
            _ => Resize::To(n as usize),
        };
        // With a number the window is that one of the list (`firstwin` on: the last when there are fewer).
        let id = self.window_arg(r).map(|n| {
            let ids = self.win_list();
            ids[n.saturating_sub(1).min(ids.len() - 1)]
        });
        self.resize_window_of(id.unwrap_or(self.win.id), width, how);
        Ok(())
    }

    /// `:set`: the options of the buffer and the global values new buffers start from.
    pub(super) fn set_cmd(&mut self, arg: &str) -> Result<(), String> {
        self.set_cmd_in(arg, Scope::Both)
    }

    /// With 'verbose', each option a `:set` shows says where it was last set (`last_set_msg`).
    fn annotate_last_set(&self, text: String, scope: Scope) -> String {
        if self.buf.opts.verbose <= 0 || text.starts_with('\n') {
            return text;
        }
        let names = self.script_names();
        let mut out = Vec::new();
        for line in text.split('\n') {
            out.push(line.to_string());
            // An option that is off starts the line (`nonumber`), the others have two blanks before them.
            let rest = line.strip_prefix("  ").unwrap_or(line);
            let word = rest.split(['=', ' ']).next().unwrap_or("");
            let known = |n: &str| super::options::NAMES.iter().any(|o| o.0 == n);
            let name = [
                word,
                word.strip_prefix("no").unwrap_or(word),
                word.strip_prefix("inv").unwrap_or(word),
            ]
            .into_iter()
            .find(|n| known(n));
            let found = name.and_then(|n| {
                let local = (n.to_string(), true);
                let global = (n.to_string(), false);
                if scope == Scope::Global {
                    self.opt_last_set.get(&global)
                } else {
                    self.opt_last_set
                        .get(&local)
                        .or_else(|| self.opt_last_set.get(&global))
                }
            });
            if let Some(&(sid, lnum)) = found
                && sid != 0
            {
                let lua = sid == super::mapping::SID_LUA;
                let file = if lua {
                    "Lua".into()
                } else {
                    names
                        .get(&sid)
                        .cloned()
                        .unwrap_or_else(|| format!("anonymous :source (script id {sid})"))
                };
                // `last_set_msg`: Lua with no line says how to learn more (`script_is_lua`).
                out.push(format!(
                    "\tLast set from {file}{}",
                    if lnum > 0 {
                        format!(" line {lnum}")
                    } else if lua {
                        " (run Nvim with -V1 for more details)".into()
                    } else {
                        String::new()
                    }
                ));
            }
        }
        out.join("\n")
    }

    /// `:setglobal`: the global value only (`OPT_GLOBAL`): what a new buffer or window gets, the values of this buffer and window stay.
    pub(super) fn setglobal_cmd(&mut self, arg: &str) -> Result<(), String> {
        let words = super::options::set_words(arg, false);
        if words.len() <= 1 {
            return self.setglobal_one(arg);
        }
        words.into_iter().try_for_each(|w| self.setglobal_one(w))
    }

    fn setglobal_one(&mut self, arg: &str) -> Result<(), String> {
        let r = self.with_global_scope(|e| e.set_cmd_one(arg, Scope::Global));
        // `opt<` of a global-local option drops the local value, also with `:setglobal` (the buffer's options came back).
        if let Some(n) = arg
            .strip_suffix('<')
            .and_then(|n| super::options::long(n.trim()))
            .filter(|n| *n != "path")
            && let Some((_, l)) = self.buf.opts.gl_pair(n)
        {
            l.clear();
        }
        if let Some((olds, names)) = self.optset_pending.take() {
            self.options_after(olds, &names, Scope::Global, false);
        }
        r
    }

    /// Runs `f` and keeps only the global values it set: the options of global scope are one value for everybody, a local-scope
    /// option goes back to its local value (the buffer's and the window's).
    pub(super) fn with_global_scope<R>(&mut self, f: impl FnOnce(&mut Self) -> R) -> R {
        let (buf_opts, win_opts) = (self.buf.opts.clone(), self.win.opts.clone());
        let r = f(self);
        let changed = std::mem::replace(&mut self.buf.opts, buf_opts);
        changed.copy_global(&mut self.buf.opts);
        self.win.opts = win_opts;
        r
    }

    /// Runs `f` and keeps only the local values it set (`OPT_LOCAL`): what a new buffer or window gets stays, but for the options
    /// of global scope.
    pub(super) fn with_local_scope<R>(&mut self, f: impl FnOnce(&mut Self) -> R) -> R {
        let (global, all) = (self.global_opts.clone(), self.win.all_opts.clone());
        self.opt_local = true;
        let r = f(self);
        self.opt_local = false;
        let changed = std::mem::replace(&mut self.global_opts, global);
        changed.copy_global(&mut self.global_opts);
        self.win.all_opts = all;
        r
    }

    /// 'completeopt' as the buffer sees it: its own value, else the global one.
    pub(super) fn effective_completeopt(&self) -> String {
        let local = &self.buf.opts.local_completeopt;
        if local.is_empty() {
            self.global_opts.completeopt.clone()
        } else {
            local.clone()
        }
    }

    /// 'path' as the buffer sees it: its own value, else the global one.
    pub(super) fn effective_path(&self) -> String {
        let local = &self.buf.opts.local_path;
        if local.is_empty() {
            self.global_opts.path.clone()
        } else {
            local.clone()
        }
    }

    /// 0.13 `opt_to_callback` of an "expr" option (`did_set_optexpr` before it): a value that starts with `s:` or `<SID>` is
    /// stored with the `<SNR>` of the script that sets it (`get_scriptlocal_funcname`).
    pub(super) fn optexpr_sid(&mut self, v: &str) -> Option<String> {
        let rest = v.strip_prefix("s:").or_else(|| v.strip_prefix("<SID>"))?;
        if self.scripts.cur == 0 {
            self.error("E81: Using <SID> not in a script context".to_string());
            return None;
        }
        Some(format!("<SNR>{}_{rest}", self.scripts.cur))
    }

    /// `optexpr_sid` of the "expr" options among the ones `:set` just set.
    fn did_set_optexpr(&mut self, names: &[&'static str]) {
        for n in [
            "charconvert",
            "diffexpr",
            "foldexpr",
            "foldtext",
            "formatexpr",
            "includeexpr",
            "indentexpr",
            "patchexpr",
        ] {
            if names.contains(&n)
                && let Some(script::Value::Str(v)) = self.buf.opts.lookup(n)
                && let Some(new) = self.optexpr_sid(&v)
            {
                let _ = self.buf.opts.set_text(n, &new);
            }
        }
    }

    /// The global value of an option (`&g:name`).
    pub(super) fn global_option(&mut self, name: &str) -> Option<script::Value> {
        let mut g = self.global_opts.clone();
        self.win.all_opts.store(&mut g, &self.global_opts);
        g.lookup(name)
    }

    /// `do_set` with `OPT_LOCAL` when `local` (a modeline): only the buffer's value changes, except for the options
    /// of global scope (`share_global`).
    pub(super) fn set_cmd_in(&mut self, arg: &str, scope: Scope) -> Result<(), String> {
        let mut words = super::options::set_words(arg, self.opt_modeline);
        if self.opt_nowin {
            // `validate_opt_idx` skips them without a word.
            words.retain(|w| {
                !super::options::set_word_option(w).is_some_and(super::options::is_window_local)
            });
        } else if words.len() <= 1 {
            return self.set_cmd_one(arg, scope);
        }
        words
            .into_iter()
            .try_for_each(|w| self.set_cmd_one(w, scope))
    }

    /// One argument of `:set` (or the whole line when it has one): set, then its autocommands.
    fn set_cmd_one(&mut self, arg: &str, scope: Scope) -> Result<(), String> {
        let local = scope == Scope::Local;
        self.set_scope = scope;
        self.set_arg = arg.to_string();
        let mut shown = Vec::new();
        self.opts_in();
        // `validate_option_value`: the unset value (-1) of a global-local option is always allowed for the local value; it drops the
        // local one. A word that is exactly that is taken out of the arguments.
        let (mut unset_so, mut unset_siso, mut unset_sop) = (false, false, false);
        let args = if local {
            let words: Vec<&str> = arg
                .split(' ')
                .filter(|w| match *w {
                    "so=-1" | "scrolloff=-1" => {
                        unset_so = true;
                        false
                    }
                    "siso=-1" | "sidescrolloff=-1" => {
                        unset_siso = true;
                        false
                    }
                    "sop=-1" | "scrolloffpad=-1" => {
                        unset_sop = true;
                        false
                    }
                    _ => true,
                })
                .collect();
            words.join(" ")
        } else {
            arg.to_string()
        };
        // The global values, window options included, for `opt<` and for `:setglobal` to list.
        let mut global = self.global_opts.clone();
        self.win.all_opts.store(&mut global, &self.global_opts);
        let ctx = SetCtx {
            modeline: self.opt_modeline,
            cols: self.cols,
            scope,
            filter: self.scripts.cmod_filter.clone(),
            sandbox: self.scripts.sandbox > 0,
        };
        let old_ch = self.buf.opts.cmdheight;
        let old_ea = self.buf.opts.equalalways;
        let (old_rects, old_ls) = (self.win_rects(), self.buf.opts.laststatus);
        let old_below: Vec<(usize, isize)> = self
            .window_ids()
            .into_iter()
            .map(|id| (id, self.below_of(id)))
            .collect();
        let olds = self.options_before(&args, &global, scope);
        let old_ul = self.buf.opts.undolevels;
        let old_uc = self.global_opts.updatecount;
        let old_funcs = self.compl_funcs_save();
        let (text, mut err) = if args.is_empty() && !arg.is_empty() {
            (String::new(), None)
        } else {
            self.buf.opts.set_all_from(&args, Some(&global), ctx)
        };
        // The options that were set: the last one named failed when there is an error.
        // (An option that was refused is not in it: `Options::set_value`.)
        let mut set_names = self.buf.opts.touched.clone();
        self.did_set_optexpr(&set_names);
        // `tabstop_set` gives its message before the one of the option.
        if let Some(m) = self.buf.opts.first_error.take() {
            // `syn_add_group`: `msg_source(HLF_W)` before its error, also when the error is thrown.
            if m.starts_with("E5248") {
                self.msg_source();
            }
            self.error(m);
        }
        self.ff_out();
        // 'autocomplete' is global-local too: unset, the buffer has none (`b_p_ac = -1`).
        if set_names.contains(&"autocomplete") {
            match scope {
                Scope::Local => self.buf.opts.local_autocomplete = Some(self.buf.opts.autocomplete),
                Scope::Both => self.buf.opts.local_autocomplete = None,
                Scope::Global => {}
            }
        }
        // 'autoread' too (`b_p_ar = -1`).
        if set_names.contains(&"autoread") {
            match scope {
                Scope::Local => self.buf.opts.local_autoread = Some(self.buf.opts.autoread),
                Scope::Both => self.buf.opts.local_autoread = None,
                Scope::Global => {}
            }
        }
        // The global-local options: `:setlocal` gives the buffer its own value, `:set` clears it (`did_set_option`).
        for n in super::options::GLOBAL_LOCAL
            .into_iter()
            .filter(|n| set_names.contains(n))
        {
            if let Some((v, l)) = self.buf.opts.gl_pair(n) {
                match scope {
                    Scope::Local => *l = v.clone(),
                    Scope::Both => l.clear(),
                    Scope::Global => {}
                }
            }
        }
        self.win_out(
            local,
            super::options::Options::names_scrolloff(&args),
            super::options::Options::names(&args, "sidescrolloff"),
            super::options::Options::names(&args, "scrolloffpad"),
        );
        if unset_so {
            self.win.opts.scrolloff = None;
        }
        if unset_siso {
            self.win.opts.sidescrolloff = None;
        }
        if unset_sop {
            self.win.opts.scrolloffpad = None;
        }
        // `changed_window_setting`: the virtual column worked out for the cursor is not right when what a Tab or a char takes changed.
        if [
            "tabstop",
            "vartabstop",
            "list",
            "wrap",
            "listchars",
            "showbreak",
        ]
        .iter()
        .any(|n| super::options::Options::names(&args, n))
        {
            self.win.view.valid &= !super::topline::VALID_VIRTCOL;
        }
        // `did_set_laststatus`: the bottom windows get or lose their status row, and so do the floats.
        if old_ls != self.buf.opts.laststatus {
            if self.screen_drawn {
                self.laststatus_changed(&old_rects, &old_below, old_ls);
            }
            self.update_float_statuslines();
        }
        // `did_set_lines_or_columns`: the screen gets the size.
        // `did_set_keymap`: the keymap is loaded; `E544` when there is none.

        // `did_set_keymap`: the keymap is loaded; `E544` when there is none. `did_set_arabic` sets the keymap and the other options.
        if err.is_none() && super::options::Options::names(&args, "arabic") {
            self.did_set_arabic();
        }
        if err.is_none() && super::options::Options::names(&args, "keymap") {
            self.did_set_keymap();
        }
        if super::options::Options::names(&args, "arabicshape")
            || super::options::Options::names(&args, "termbidi")
            || super::options::Options::names(&args, "all")
        {
            super::graphemes::set_arshape(self.buf.opts.arabicshape && !self.buf.opts.termbidi);
        }
        // `did_set_display`: the chars that are not printable are `<xx>` with `uhex`.
        if super::options::Options::names(&args, "display")
            || super::options::Options::names(&args, "all")
        {
            // (`did_set_display` validates the message grid too.)
            self.msgs.grid = true;
            super::graphemes::set_uhex(self.buf.opts.dy("uhex"));
        }
        if err.is_none()
            && (super::options::Options::names(&args, "lines")
                || super::options::Options::names(&args, "columns"))
        {
            let (w, h) = (self.buf.opts.columns, self.buf.opts.lines);
            self.screen_resize(w, h);
        }
        // `did_set_showtabline`: `shell_new_rows`, the windows get the rows the tab pages line leaves.
        if super::options::Options::names(&args, "showtabline")
            || super::options::Options::names(&args, "all")
        {
            self.tab_refit();
        }
        // `did_set_cmdheight`: the windows give their rows to the command line.
        if super::options::Options::names(&args, "cmdheight") && self.buf.opts.cmdheight != old_ch {
            // The rows the windows need, and one for the command line, are kept: a taller command line is cut.
            let new = self.buf.opts.cmdheight;
            let mut min = 0;
            let _ = self.run_frames_pub(|fr, cx| min = fr.total_min_height(cx));
            let most = self.term_rows as isize - (min + isize::from(new > 0)) + 1;
            if self.screen_drawn && new as isize > most {
                let most = most.max(0) as usize;
                self.buf.opts.cmdheight = most;
                self.on_global(|g| g.cmdheight = most);
            }
            if self.buf.opts.cmdheight != old_ch {
                // `command_height`: `msg_grid_validate()` clears the rows of 'cmdheight'.
                self.msgs.grid = true;
                self.command_height(old_ch, self.buf.opts.cmdheight);
                self.msgs.area_plain = true;
            }
        }
        // `did_set_winminheight`: 'winminheight' is reduced until the windows and the command line fit; `E36` once.
        if self.screen_drawn
            && err.is_none()
            && super::options::Options::names(&args, "winminheight")
        {
            let mut first = true;
            while self.buf.opts.winminheight > 0 {
                let mut min = 0;
                let _ = self.run_frames_pub(|fr, cx| min = fr.total_min_height(cx));
                let needed = min
                    + isize::from(self.buf.opts.laststatus == 3)
                    + isize::from(self.buf.opts.cmdheight > 0);
                if self.term_rows as isize - self.buf.opts.cmdheight as isize >= needed {
                    break;
                }
                let less = self.buf.opts.winminheight - 1;
                self.buf.opts.winminheight = less;
                self.on_global(|g| g.winminheight = less);
                if first {
                    self.error("E36: Not enough room");
                    first = false;
                }
            }
        }
        // `did_set_equalalways`: the windows are made equal when it is turned on.
        if self.buf.opts.equalalways && !old_ea && self.screen_drawn {
            let dir = match self.buf.opts.eadirection.as_str() {
                "ver" => 'v',
                "hor" => 'h',
                _ => 'b',
            };
            let (before, before_status) = (self.win_rects(), true);
            self.win_equal(self.win.id, false, dir, &before);
            self.layout_cur = Some(self.win.id);
            self.layout_changed(&before, before_status);
            self.layout_cur = None;
            self.win_fix_scroll(true);
        }
        // `did_set_winheight` and `did_set_winwidth`: the current window is made as big as they say, now.
        if super::options::Options::names(&args, "winheight")
            || super::options::Options::names(&args, "winwidth")
        {
            self.enforce_win_size();
        }
        if !local {
            // `:set` of an option with a local value computes the new value from the local one and gives it to both: the global
            // value is the result, not what the same `+=` makes of the global one (`:setglobal` works on the global one).
            let from = (scope == Scope::Both).then(|| self.buf.opts.clone());
            let names = set_names.clone();
            self.on_global(|g| {
                // `opt<` copies the global value to the local one: for the global options it changes nothing.
                let same = g.clone();
                let _ = g.set_all_from(&args, Some(&same), SetCtx::default());
                g.first_error = None;
                if let Some(from) = from {
                    for n in names.iter().filter(|n| {
                        super::options::GLOBAL_LOCAL.contains(n)
                            || matches!(**n, "iskeyword" | "complete")
                    }) {
                        from.copy_text(n, g);
                    }
                }
            });
        }
        self.share_global();
        if self.swap_enabled {
            if set_names.contains(&"updatecount") {
                self.swap_did_set_updatecount(old_uc);
            }
            if set_names.contains(&"swapfile") {
                self.swap_did_set_swapfile();
            }
        }
        if set_names.contains(&"undolevels") {
            self.did_set_undolevels(old_ul);
        }
        // `did_set_completefunc`, `did_set_omnifunc`: the value is made a Funcref; one that cannot be keeps the old value.
        // `set_cpt_callbacks`: the functions of the items `F{func}` of 'complete'.
        if err.is_none() && set_names.contains(&"complete") {
            self.set_cpt_callbacks(scope);
        }
        if err.is_none() {
            for n in ["chistory", "lhistory", "quickfixtextfunc", "operatorfunc"] {
                if set_names.contains(&n) && !self.qf_did_set(n) {
                    err = Some(format!("E474: Invalid argument: {arg}"));
                }
            }
        }
        if err.is_none() && !self.did_set_compl_funcs(&set_names, scope) {
            self.compl_funcs_restore(old_funcs);
            set_names.retain(|n| {
                !matches!(
                    *n,
                    "completefunc" | "omnifunc" | "thesaurusfunc" | "findfunc" | "tagfunc"
                )
            });
            err = Some(format!("E474: Invalid argument: {arg}"));
        }
        // `:setglobal` runs its autocommands once the local values are back (`setglobal_cmd`).
        let modeline = self.opt_modeline;
        if scope == Scope::Global {
            self.optset_pending = Some((olds, set_names));
        } else {
            self.options_after(olds, &set_names, scope, modeline);
        }
        let text = self.annotate_last_set(text, scope);
        shown.push(text);
        shown.retain(|s| !s.is_empty());
        // What was shown before the error stays.
        if !shown.is_empty() || err.is_none() {
            self.show_set(shown);
        }
        err.map_or(Ok(()), Err)
    }

    /// What `:set` shows: a list (`showoptions`, whose text starts with the line break before its title) takes rows as `:ls` does.
    fn show_set(&mut self, shown: Vec<String>) {
        let text = shown.join("\n");
        // An option that is set says nothing: a typed line stays on the message row.
        if text.is_empty() {
            return;
        }
        if text.starts_with('\n') {
            self.info_rows_options(text);
        } else {
            self.info(text);
        }
    }

    /// `ex_operators` for `:d` and `:y`: the register and the count come from `do_one_cmd` (`Prefix`).
    fn delete_yank(&mut self, r: Option<&LineRange>, yank: bool) -> Result<(), String> {
        let ea = self.scripts.ea.clone();
        let (a, b) = self.range0(r, false)?;
        let (a, b) = self.counted((a, b), ea.count);
        let keep = (self.win.line, self.win.col);
        self.cur_reg = ea.reg;
        // `ex_operators`: but for `:yank` the cursor starts on the first line at the column it wanted (`beginline(BL_SOL | BL_FIX)`).
        if !yank {
            // `ex_operators`: `setpcmark()` first, but for `:yank`.
            self.set_jump();
            self.line_wanted_col(a);
        }
        self.end_visual_mode();
        self.operate(if yank { 'y' } else { 'd' }, (a, 0), (b, 0), Kind::Linewise);
        if yank {
            (self.win.line, self.win.col) = keep;
        }
        self.may_print(ea.flags);
        Ok(())
    }

    /// `ex_may_print`: the flags `l`, `p` and `#` show the cursor line.
    fn may_print(&mut self, flags: u8) {
        if flags != 0 && !self.message_filtered(&self.buf.doc.text().line(self.win.line)) {
            let l = self.win.line;
            self.print_out(l, flags & EXFLAG_NR != 0, flags & EXFLAG_LIST != 0);
        }
    }

    /// `print_line`: line `l` shown as a message, its number in `LineNr` (`msg_puts_hl(numbuf, HLF_N + 1)`).
    fn print_out(&mut self, l: usize, number: bool, list: bool) {
        let text = self.print_line(l, number, list);
        if self.buf.opts.number || number {
            // (`number_width` digits and a space, as `print_line` writes them.)
            let n = self.line_count().to_string().len().max(3) + 1;
            if self.scripts.msg_silent == 0 {
                self.msgs.pending = vec![(0, 0..n, super::messages::MsgHl::Name("LineNr"))];
            }
        }
        self.info_puts(text);
    }

    /// `print_line`: the text of 0-based line `l` as `:print` shows it, with its number when `number`.
    pub(super) fn print_line(&self, l: usize, number: bool, list: bool) -> String {
        let mut out = String::new();
        if self.buf.opts.number || number {
            // `number_width`: the digits of the last line, at least 'numberwidth' (4) minus one.
            let width = self.line_count().to_string().len().max(3);
            out = format!("{:>width$} ", l + 1);
        }
        let line = self.buf.doc.text().line(l);
        let lcs = super::options::parse_listchars(&self.buf.opts.listchars).unwrap_or_default();
        out.push_str(&msg_prt_line(
            &line,
            list || self.buf.opts.list,
            self.buf.opts.tabs(),
            &lcs,
        ));
        out
    }

    /// Lines `a..=b` without the line break after `b`.
    fn lines_text(&self, a: usize, b: usize) -> String {
        let text = self.buf.doc.text();
        text.slice(text.line_to_offset(a)..self.line_end_offset(b))
            .into_owned()
    }

    /// Inserts `block` (lines without a final line break) below 1-based line `after` (0: on top).
    #[track_caller]
    pub(in crate::editor) fn insert_lines(&mut self, after: usize, block: &str) {
        if after == 0 {
            self.edit_insert(0, &format!("{block}\n"));
        } else {
            let off = self.line_end_offset(after - 1);
            self.marks_below = true;
            self.edit_insert(off, &format!("\n{block}"));
            self.marks_below = false;
        }
    }

    /// Removes lines `a..=b` with one line break (the one before, on the last line).
    #[track_caller]
    pub(in crate::editor) fn delete_lines(&mut self, a: usize, b: usize) {
        let text = self.buf.doc.text();
        let range = if b + 1 < text.line_count() {
            text.line_to_offset(a)..text.line_to_offset(b + 1)
        } else if a > 0 {
            self.line_end_offset(a - 1)..text.len()
        } else {
            0..text.len()
        };
        let emptied = range.is_empty() && a == 0 && text.is_empty();
        let all = a == 0 && b + 1 >= text.line_count();
        self.edit_delete(range);
        if emptied {
            self.sign_empty_line_deleted();
        }
        // `ml_delete` of the last line leaves the buffer `ML_EMPTY`.
        if all {
            self.buf.undo.empty = true;
        }
    }

    /// Destination of `:m`/`:t`: a 1-based line, 0 for the top.
    fn dest(&mut self, arg: &str) -> Result<(usize, u8), String> {
        // `ex_copymove`: `get_address` on the argument, then `get_flags`; anything after them is `E488` (0.13); the address must
        // name a line of the text (or 0).
        let cur = self.win.line as i64 + 1;
        let (n, used) = self.get_address(arg, AddrType::Lines, false, false, cur, false)?;
        let mut rest = arg[used..].trim_start_matches([' ', '\t']);
        let mut flags = 0;
        while let Some(c) = rest.chars().next().filter(|c| "lp#".contains(*c)) {
            flags |= match c {
                'l' => EXFLAG_LIST,
                '#' => EXFLAG_NR,
                _ => script::cmdline::EXFLAG_PRINT,
            };
            rest = rest[1..].trim_start_matches([' ', '\t']);
        }
        if !rest.is_empty() {
            return Err(format!("E488: Trailing characters: {rest}"));
        }
        match n {
            Some(n) if n >= 0 && n <= self.line_count() as i64 => Ok((n as usize, flags)),
            _ => Err("E16: Invalid range".into()),
        }
    }

    /// `:m {address}`: the lines go below the address; the cursor ends on the last one.
    fn move_lines(&mut self, r: Option<&LineRange>, arg: &str) -> Result<(), String> {
        let (a, b) = self.range0(r, false)?;
        let (dest, flags) = self.dest(arg)?;
        if dest > a && dest <= b {
            return Err("E134: Cannot move a range of lines into itself".into());
        }
        let n = b - a + 1;
        // `do_move`: nothing moves when the lines go where they are: no message.
        let moves = dest != a && dest != b + 1;
        let old_count = self.line_count();
        let last = if !moves {
            b
        } else {
            let block = self.lines_text(a, b);
            let src_byte = self.buf.doc.text().line_to_offset(a);
            // `do_move` copies the lines to their place, then deletes the old ones (`extra` lines were added before them).
            self.marks_manual = true;
            // `disable_fold_update`: the folds are worked out once, when the lines are in their place (the last `changed_lines`).
            self.fold_update_off += 1;
            self.u_save(dest, dest + 1);
            self.insert_lines(dest, &block);
            let extra = if dest > b { 0 } else { n };
            self.u_save(a + 1 + extra - 1, b + 1 + extra + 1);
            self.delete_lines(a + extra, b + extra);
            self.marks_manual = false;
            // `extmark_move_region`: the signs of the lines go with them.
            let new_row = if dest > b { dest - n } else { dest };
            let by = super::sign::By::new(
                src_byte,
                block.len() + 1,
                self.buf.doc.text().line_to_offset(new_row),
            );
            self.sign_op(super::sign::SignOp::Move {
                start: a,
                n,
                new_row,
                by,
            });
            // `do_move`: the marks of the moved lines go to the end of the text, the lines between the old and the new place
            // move over, then the marks at the end come back to the new place (1-based `line1`, `line2`, `dest` as in C).
            let (l1, l2, last_line) = (a + 1, b + 1, old_count + n);
            // `mark_adjust_nofold`: the folds are moved by `foldMoveRange`.
            self.mark_adjust_ex(a, n, Some((last_line - l2) as isize), 0, true, false);
            if dest >= l2 {
                self.mark_adjust_ex(l2, dest - l2, Some(-(n as isize)), 0, true, false);
                self.fold_move_range(l1 as i64, l2 as i64, dest as i64);
            } else {
                self.mark_adjust_ex(dest, l1 - 1 - dest, Some(n as isize), 0, true, false);
                self.fold_move_range(dest as i64 + 1, l1 as i64 - 1, l2 as i64);
            }
            let extra_c = if dest < l1 { n } else { 0 };
            self.mark_adjust_ex(
                last_line - n,
                n,
                Some(-((last_line - dest - extra_c) as isize)),
                0,
                true,
                false,
            );
            // The last `changed_lines`, with the lines where they went (after `extmark_move_region`: the syntax folds know of the move).
            self.fold_update_off -= 1;
            if l1 < dest {
                let end = (dest + n + 1).min(old_count + 1);
                self.fold_changed(l1 as i64, end as i64 - 1);
            } else {
                self.fold_changed(dest as i64 + 1, (l1 + n - 1) as i64);
            }
            if dest > b { dest - 1 } else { dest + n - 1 }
        };
        // `ex_copymove`: no `U` after `:m` or `:t`.
        self.u_clearline();
        self.line_wanted_col(last);
        if moves {
            // `do_move`: `'[` and `']` are the first and last line moved, `'.` the first line the move touched.
            let (s, en, dot) = if dest > b {
                (dest - n, dest - 1, a)
            } else {
                (dest, dest + n - 1, dest)
            };
            let (so, eo, dof) = (
                self.mark_off(s, 0),
                self.mark_off(en, 0),
                self.mark_off(dot, 0),
            );
            self.set_op_marks(so, eo);
            self.set_dot(dof);
            // `do_move`: `appended_lines_mark`, `deleted_lines_mark` and the `changed_lines` of the range: one tick beyond the two edits.
            self.buf.changedtick += 1;
        }
        // `do_move`: a message over 'report' lines (a `:global` stays quiet).
        if moves && n > self.buf.opts.report && !self.scripts.global_busy {
            self.info(format!("{n} line{} moved", if n == 1 { "" } else { "s" }));
        }
        self.may_print(flags);
        Ok(())
    }

    /// `:t {address}`/`:co`: a copy of the lines below the address; the cursor on its last line.
    fn copy_lines(&mut self, r: Option<&LineRange>, arg: &str) -> Result<(), String> {
        let (a, b) = self.range0(r, false)?;
        let (dest, flags) = self.dest(arg)?;
        let block = self.lines_text(a, b);
        self.u_save(dest, dest + 1);
        self.insert_lines(dest, &block);
        // `ex_copy`: `'[` and `']` are the first and last line of the copy, `'.` the first.
        let (so, eo) = (self.mark_off(dest, 0), self.mark_off(dest + b - a, 0));
        self.set_op_marks(so, eo);
        self.set_dot(so);
        self.u_clearline();
        self.line_wanted_col(dest + b - a);
        self.msgmore((b - a + 1) as i64);
        self.may_print(flags);
        Ok(())
    }

    /// `:>`/`:<`, `:>>> 3`: each extra `>` shifts once more.
    fn shift_cmd(&mut self, r: Option<&LineRange>, right: bool, arg: &str) -> Result<(), String> {
        let ch = if right { '>' } else { '<' };
        let extra = arg.chars().take_while(|&c| c == ch).count();
        let ea = self.scripts.ea.clone();
        let (a, b) = self.range0(r, false)?;
        let (a, b) = self.counted((a, b), ea.count);
        // `ex_operators`: the cursor starts on the first line at the column it wanted (`beginline(BL_SOL | BL_FIX)`).
        self.set_jump();
        self.line_wanted_col(a);
        self.end_visual_mode();
        let col = self.shift(a, b, right, extra + 1, 0, false);
        // `op_shift`: the cursor stays on the last line, at the end of the new indent of the last line that changed, which may be past the end of this one (nothing clamps it).
        self.win.line = b;
        self.win.col = col;
        self.may_print(ea.flags);
        Ok(())
    }

    /// `:j`: one address joins with the next line; `:j!` keeps blanks and adds no space.
    fn join_cmd(&mut self, r: Option<&LineRange>, bang: bool) -> Result<(), String> {
        let ea = self.scripts.ea.clone();
        let (a, b) = self.range0(r, false)?;
        let (a, b) = self.counted((a, b), ea.count);
        // `ex_join`: the cursor goes to the first line, and one line alone (no two addresses) joins with the next.
        self.win.line = a;
        let b = if a == b {
            // `:2,2join` does nothing: `eap->addr_count` counts the count too.
            let addr_count = r.map_or(0, |r| 1 + usize::from(r.last.is_some()))
                + usize::from(ea.count.is_some());
            if addr_count >= 2 {
                return Ok(());
            }
            if b + 1 >= self.line_count() {
                return Ok(());
            }
            b + 1
        } else {
            b
        };
        self.join(b - a, !bang);
        // `ex_join`: `beginline(BL_WHITE | BL_FIX)`.
        let l = self.win.line;
        self.first_line(l);
        self.may_print(ea.flags);
        Ok(())
    }

    /// `:p`: the cursor goes to the last line, which is shown.
    pub(in crate::editor) fn print(&mut self, r: Option<&LineRange>) -> Result<(), String> {
        self.scripts.ea = Default::default();
        self.print_cmd(r, Print::Plain)
    }

    /// `ex_print`: `:p`, `:#`/`:nu`, `:l`; the cursor goes to the last line.
    fn print_cmd(&mut self, r: Option<&LineRange>, how: Print) -> Result<(), String> {
        let ea = self.scripts.ea.clone();
        let (a, b) = self.range0(r, false)?;
        let (a, b) = self.counted((a, b), ea.count);
        // `ex_print`: an empty buffer is an error, else every line of the range is shown.
        if self.buf.ml_empty() {
            self.error("E749: Empty buffer");
            return Ok(());
        }
        for l in a..=b {
            // `ex_print`: `got_int` (a `:g` command interrupted at `-- More --`) stops the range here.
            if self.got_int {
                break;
            }
            // `print_line`: a line `:filter` does not match is left out.
            if self.message_filtered(&self.buf.doc.text().line(l)) {
                continue;
            }
            self.print_out(
                l,
                how == Print::Number || ea.flags & EXFLAG_NR != 0,
                how == Print::List || ea.flags & EXFLAG_LIST != 0,
            );
        }
        self.set_jump();
        self.line_wanted_col(b);
        Ok(())
    }

    /// `ex_put` and the linewise branch of `do_put`: the lines of the register go below the last line of the range
    /// (above it with `!`; `:0put` is `:1put!`), whatever the kind of the register; the cursor goes to the first
    /// non-blank of the last one, `'[` and `']` to the first and last.
    fn put_cmd(&mut self, r: Option<&LineRange>, bang: bool) -> Result<(), String> {
        let ea = self.scripts.ea.clone();
        let cur = self.win.line + 1;
        let (_, l2) = self.lines(r, (cur, cur))?;
        let (l2, bang) = if l2 == 0 { (1, true) } else { (l2, bang) };
        self.win.line = l2 - 1;
        self.win.col = self.win.col.min(self.line_chars(l2 - 1).saturating_sub(1));
        let name = ea.reg.unwrap_or('"');
        // `do_put` starts with `'[` and `']` on the cursor, whatever follows.
        let marks = self.put_marks_start();
        let none = self.spec_reg_error(name);
        if let Some(e) = none {
            return Err(e.into());
        }
        let after = !bang;
        let reg = match name {
            // Nothing is kept in the black hole: one empty line.
            '_' => Some(Reg {
                text: String::new(),
                kind: RegKind::Char,
            }),
            '.' => {
                // 0.13 stuffs `<Cmd>put _<CR>` for the empty line, then `i`, the text inserted last and Esc (`stuff_inserted`), then
                // `g'[`, and runs them before the command ends (`exec_stuffed`); none inserted yet is `E29`, whose `emsg` flushes
                // what was stuffed before it, the line too, but not the `g'[` after it.
                let Some(keys) = self.last_insert_keys.clone() else {
                    self.error("E29: No inserted text yet");
                    let l = self
                        .mark('[')
                        .map_or(self.win.line, |off| self.pos_of(off).0);
                    self.first_line(l);
                    return Ok(());
                };
                self.put_dot_events(after, 1, false);
                let mut stuffed = vec![KeyEvent::from(KeyCode::Char('i'))];
                stuffed.extend(keys);
                stuffed.push(KeyCode::Escape.into());
                self.scripts
                    .stuffed
                    .push((Some(if bang { "put! _" } else { "put _" }), stuffed));
                self.run_stuffed();
                return Ok(());
            }
            '=' => {
                // `set_expr_line` of `do_one_cmd` (an empty one keeps the last); `do_put` evaluates it (`get_spec_reg`).
                if let Some(expr) = ea.expr.as_ref().filter(|e| !e.is_empty()) {
                    self.regs.expr_line = Some(expr.clone());
                }
                self.reg('=')
            }
            _ => {
                // `get_yank_register` once more for `TextPutPre` only when there is one (a clipboard register is a fetch).
                if self.au.has_event(super::script::auevents::EVENT_TEXTPUTPRE) {
                    let c = Self::put_contents(ea.reg, self.reg(name).as_ref());
                    self.textput(false, ea.reg, c, after, false);
                }
                self.reg(name)
            }
        };
        // An expression that gave nothing puts nothing (`insert_string.data` is NULL).
        if name == '=' && reg.is_none() {
            return Ok(());
        }
        if name == '=' {
            let c = Self::put_contents(ea.reg, reg.as_ref());
            self.textput(false, ea.reg, c, after, false);
        }
        // A register that was set to an empty string holds one empty line; one never set holds none.
        let Some(Reg { text, kind }) = reg else {
            let shown = if ea.reg.is_none() || name == '"' {
                "\"".to_string()
            } else {
                super::messages::trans(&name.to_string(), false)
            };
            self.error(format!("E353: Nothing in register {shown}"));
            self.put_marks_end(marks);
            self.put_post(ea.reg, after, false, None);
            return Ok(());
        };
        let mut lines: Vec<&str> = text.split('\n').collect();
        // A trailing line break ends the last line (a linewise register, or an expression with one).
        if lines.len() > 1 && lines.last() == Some(&"") {
            lines.pop();
        }
        let first = if bang { l2 - 1 } else { l2 };
        // `do_put`: the line it works from, then the lines the text goes between (the empty line of an empty buffer too).
        self.u_save(l2, l2 + 1);
        if self.buf.doc.text().is_empty() {
            self.u_save(0, 2);
        } else {
            self.u_save(first, first + 1);
        }
        self.insert_lines(first, &lines.join("\n"));
        let last = first + lines.len() - 1;
        let last_text = lines[lines.len() - 1];
        // `'[` is the first inserted line, `']` the first byte of the last character of the last one.
        let start = self.offset_of((first, 0));
        let at = if last_text.len() > 1 {
            last_text.floor_char_boundary(last_text.len() - 1)
        } else {
            0
        };
        let end = self.offset_of((last, 0)) + at;
        self.put_off('[', start);
        self.put_off(']', end);
        self.set_dot(start);
        self.first_line(last);
        self.msgmore(lines.len() as i64);
        self.put_marks_end(marks);
        if name != '_' {
            let c = Self::put_contents(ea.reg, Some(&Reg { text, kind }));
            self.textput(true, ea.reg, c, after, false);
        }
        Ok(())
    }

    /// `get_spec_reg` with `errmsg`: what a register that has no value says.
    pub(super) fn spec_reg_error(&self, name: char) -> Option<&'static str> {
        match name {
            '%' if self.buf.path.is_none() => Some("E32: No file name"),
            '#' if self
                .win
                .alt
                .and_then(|id| self.buffer(id))
                .and_then(|b| b.path.as_ref())
                .is_none() =>
            {
                Some("E23: No alternate file")
            }
            '/' if self.last_search.is_none() => Some("E35: No previous regular expression"),
            ':' if self.last_cmdline().is_none() => Some("E30: No previous command line"),
            _ => None,
        }
    }

    /// `ex_mark` (`:k`, `:mark`): a mark on the last line of the range, at its first non-blank; the cursor stays.
    fn mark_cmd(&mut self, r: Option<&LineRange>, arg: &str) -> Result<(), String> {
        if arg.is_empty() {
            return Err("E471: Argument required".into());
        }
        if arg.chars().nth(1).is_some() {
            return Err(format!("E488: Trailing characters: {arg}"));
        }
        let (_, b) = self.range0(r, false)?;
        let off = self.offset_of((b, self.first_non_blank(b)));
        match arg.chars().next() {
            Some(m) if self.set_mark(m, off) => Ok(()),
            _ => Err("E191: Argument must be a letter or forward/backward quote".into()),
        }
    }

    /// Runs `keys` as typed in Normal mode; an unfinished command or insert ends as with Esc.
    /// What commands stuffed into the typeahead (`:put .`), typed when the command line is done, each followed by `g'[`.
    pub(super) fn run_stuffed(&mut self) {
        for (cmd, keys) in std::mem::take(&mut self.scripts.stuffed) {
            if let Some(cmd) = cmd {
                self.command(cmd);
            }
            self.run_keys(&keys);
            if let Some(off) = self.mark('[') {
                // `g'[`: the first non-blank of the line of `'[`.
                let l = self.pos_of(off).0;
                self.first_line(l);
            }
        }
    }

    pub(super) fn run_keys(&mut self, keys: &[KeyEvent]) {
        self.run_keys_as(keys, false, true);
    }

    /// `feedkeys(.., 'x')` without 't': `exec_normal(false)`, which has no `update_topline_cursor` at its end.
    pub(super) fn run_keys_untyped(&mut self, keys: &[KeyEvent]) {
        self.run_keys_as(keys, false, false);
    }

    /// `run_keys` for `feedkeys(.., 'xt')`: the keys are typed (not replayed by a macro: `macro_depth` stays 0, so `Ctrl+C`
    /// interrupts and `q` records them).
    pub(super) fn run_typed_keys(&mut self, keys: &[KeyEvent]) {
        self.run_keys_as(keys, true, false);
    }

    fn run_keys_as(&mut self, keys: &[KeyEvent], typed: bool, end_topline: bool) {
        // Counted as a macro: the keys are not recorded by `q`.
        if !typed {
            self.macro_depth += 1;
            self.ex_normal += 1;
        }
        self.exec_normal += 1;
        // `ex_normal` does not end Visual mode: a Visual selection started by the keys (or before them) stays.
        let visual = matches!(self.mode, Mode::Visual(_));
        if !visual {
            self.mode = Mode::Normal;
        }
        // The typeahead waits while the keys run; `:normal!` and `feedkeys(.., 'n')` give keys that no mapping takes.
        let saved = self.tb_save(if self.keys_noremap {
            super::mapping::Remap::None
        } else {
            super::mapping::Remap::Yes
        });
        // The keys `feedkeys()` queued before wait for the end of the command; the ones the keys queue run with them.
        let queued = mem::take(&mut self.scripts.feedq);
        if self.has_maps() {
            // The keys are all there is: a mapping that was only started is not waited for.
            self.feed_keys(keys, typed, true);
        } else {
            let outer_rest = mem::replace(&mut self.rest, keys.iter().copied().collect());
            let outer_mapped = mem::replace(&mut self.rest_mapped, !typed);
            while let Some(k) = self.rest.pop_front() {
                self.peek_key = self.rest.front().copied();
                self.flush_typeahead = false;
                // `normal_prepare` and `set_vcount_ca` as for keys from the typeahead (`drain`).
                self.vcount_prepare();
                let go = self.key(k);
                self.vcount_after_key();
                // `flush_buffers(FLUSH_MINIMAL)` drops the mapped part of the typeahead only: keys `feedkeys(.., 't')` typed stay.
                if !go || (mem::take(&mut self.flush_typeahead) && !typed) {
                    if !typed && !self.rest.is_empty() {
                        self.atom_abort();
                    }
                    break;
                }
            }
            self.rest = outer_rest;
            self.rest_mapped = outer_mapped;
        }
        self.tb_flush();
        self.run_feedq();
        self.tb_flush();
        self.scripts.feedq = queued;
        self.peek_key = None;
        if self.mode != Mode::Normal && !matches!(self.mode, Mode::Visual(_)) {
            // No key is left: Insert mode gets an `<Esc>`, a command line a `Ctrl-C` (`vgetorpeek` with `ex_normal_busy`).
            let cmdline = matches!(
                self.mode,
                Mode::Command(_) | Mode::Search(_) | Mode::Expr(_)
            );
            self.key_exec(if cmdline {
                KeyEvent::new(KeyCode::Char('c'), crate::keys::KeyModifiers::CONTROL)
            } else {
                KeyCode::Escape.into()
            });
        }
        self.tb_restore(saved, false);
        self.pending.clear();
        // (The command of `normal_cmd` ends with the keys: the next one starts with `normal_prepare`.)
        self.vcount_prepared = false;
        if !typed {
            self.macro_depth -= 1;
            self.ex_normal -= 1;
        }
        self.exec_normal -= 1;
        // `ex_normal` ends with `update_topline_cursor`: the window shows the cursor and the column wanted is the cursor's again
        // (keys of `feedkeys()` are no `:normal`).
        if end_topline {
            self.update_topline_cursor();
        }
    }

    /// `:normal {keys}`: once at the cursor, or on each line of the range (column 0). One undo step.
    fn normal_cmd(&mut self, r: Option<&LineRange>, keys: &str) -> Result<(), String> {
        if keys.is_empty() {
            return Err("E471: Argument required".into());
        }
        let keys = parse::text_keys(keys);
        // `save_current_state`: "no msg scrolling in Normal mode", the messages of the keys overwrite each other.
        // `msg_check` ran when the message on the row was written: once it ran into the shown command a prompt waits, whatever the keys
        // write over it (`need_wait_return`).
        self.msgs.need_wait |= !self.msgs.text().is_empty() && self.msg_runs_into();
        let (scroll, seq, didout) = (
            std::mem::replace(&mut self.msgs.scroll, false),
            self.msgs.seq,
            self.msgs.didout,
        );
        let result = self.normal_cmd_keys(r, &keys);
        // `restore_current_state`: `msg_didout |= save_msg_didout`. rim's `didout` follows `msg_scroll`, which the keys run without:
        // the `msg_didout` the keys left is a message they wrote last, unless a `give_warning` turned it off.
        self.msgs.scroll = scroll;
        self.msgs.didout |= didout
            || (self.msgs.warned != Some(self.msgs.seq)
                && self.msgs.seq != seq
                && !self.msgs.text().is_empty());
        result
    }

    fn normal_cmd_keys(&mut self, r: Option<&LineRange>, keys: &[KeyEvent]) -> Result<(), String> {
        if r.is_none() {
            self.buf.doc.begin_group();
            self.run_keys(keys);
            self.buf.doc.end_group();
            return Ok(());
        }
        let (a, b) = self.range0(r, false)?;
        // `ex_normal`: the cursor goes to each line number of the range (not to the line it was on: lines that go shift the
        // numbers), column 0, and a number past the end is the last line.
        self.buf.doc.begin_group();
        for l in a..=b {
            self.win.line = l.min(self.line_count() - 1);
            self.set_col(0);
            self.run_keys(keys);
            if self.quit {
                break;
            }
        }
        self.buf.doc.end_group();
        Ok(())
    }

    /// Runs `f` with the cursor at the start of each of `lines` still there, in one undo step.
    fn for_lines(&mut self, lines: impl Iterator<Item = usize>, mut f: impl FnMut(&mut Self)) {
        let marks = LineMarks::new(self.buf.doc.text(), lines);
        self.line_marks.push(marks);
        self.buf.doc.begin_group();
        while let Some(s) = self
            .line_marks
            .last_mut()
            .expect("pushed above")
            .pop(self.buf.doc.text())
        {
            (self.win.line, self.win.col) = self.pos_of(s);
            f(self);
            if self.quit || self.got_int {
                break;
            }
        }
        self.buf.doc.end_group();
        self.line_marks.pop();
    }

    /// `:g/pat/cmd` (`:g!`, `:v`: lines without a match): marks the lines, then runs `cmd`
    /// (default `:p`) on each one still there. A match belongs to the line it starts on.
    fn global(&mut self, r: Option<&LineRange>, invert: bool, arg: &str) -> Result<(), String> {
        let (a, b) = self.range0(r, true)?;
        // `ex_global`: a nested `:global` works on the cursor line, and takes no range.
        if self.scripts.global_busy && (a != 0 || b + 1 != self.line_count()) {
            return Err("E147: Cannot do :global recursive with a range".into());
        }
        let mut s = arg;
        // `\/`, `\?` and `\&` instead of a pattern: the last search or substitute pattern.
        let (pat, cmd_text) = if let Some(rest) = s.strip_prefix('\\') {
            let Some(k) = rest.chars().next().filter(|k| "/?&".contains(*k)) else {
                return Err("E10: \\ should be followed by /, ? or &".into());
            };
            let from = if k == '&' {
                self.last_sub.as_ref().map(|l| l.pat.clone())
            } else {
                self.last_search.as_ref().map(|l| l.pat.clone())
            };
            let Some(p) = from else {
                self.error(if k == '&' {
                    "E33: No previous substitute regular expression"
                } else {
                    "E35: No previous regular expression"
                });
                return Err("E476: Invalid command".into());
            };
            (p, &rest[1..])
        } else {
            let Some(d) = s.chars().next() else {
                return Err("E148: Regular expression missing from global".into());
            };
            if d.is_alphabetic() {
                return Err("E146: Regular expressions can't be delimited by letters".into());
            }
            s = &s[d.len_utf8()..];
            let (pat, _) = pattern_field(&mut s, d, self.buf.opts.magic);
            (pat, s)
        };
        let cmd = if cmd_text.is_empty() || cmd_text.starts_with('\n') {
            "p"
        } else {
            cmd_text
        };
        // `search_regcomp(.., SEARCH_HIS)`: a pattern given goes into the search history.
        if !pat.is_empty() {
            self.history
                .add(super::cmdhist::HIST_SEARCH, &pat, '\0', Some(self.maptick));
        }
        // An empty pattern is the last one used.
        let pat = if pat.is_empty() {
            match &self.last_search {
                Some(l) => l.pat.clone(),
                None => {
                    self.error("E35: No previous regular expression");
                    return Err("E476: Invalid command".into());
                }
            }
        } else {
            pat
        };
        let search = self.ex_regex(&pat)?;
        self.last_sub = Some(super::substitute::LastSub {
            pat: pat.clone(),
            rep: self
                .last_sub
                .as_ref()
                .map_or_else(String::new, |l| l.rep.clone()),
        });
        // `search_regcomp(.., RE_BOTH, ..)`: the pattern is saved as both search and substitute patterns.
        self.set_sub_search(search.clone());
        if self.scripts.global_busy {
            // The cursor line only.
            let l = self.win.line;
            let text = self.buf.doc.text().clone();
            let (s0, e0) = (text.line_to_offset(l), self.line_end_offset(l));
            let hit = text
                .find_iter_in(&search.re, s0..e0)
                .take_while(|m| m.start <= e0)
                .next()
                .is_some();
            if hit != invert && !self.command(cmd) {
                self.quit = true;
            }
            return Ok(());
        }
        let text = self.buf.doc.text().clone();
        let (start, end) = (text.line_to_offset(a), self.line_end_offset(b));
        let mut hit = vec![invert; b - a + 1];
        // The line break after the last line belongs to it (`\\n`).
        for m in text
            .find_iter_in(&search.re, start..(end + 1).min(text.len()))
            .take_while(|m| m.start <= end)
        {
            hit[text.offset_to_line(m.start) - a] = !invert;
        }
        // The last line of the text has a line break for a pattern too (`\n`).
        if b + 1 == self.line_count()
            && hit[b - a] == invert
            && piece_tree::Text::from(format!("{}\n", text.line(b)))
                .find_iter_in(&search.re, 0..text.line(b).len() + 1)
                .next()
                .is_some()
        {
            hit[b - a] = !invert;
        }
        if !hit.contains(&true) {
            // `smsg`, not an error.
            self.info(if invert {
                format!("Pattern found in every line: {}", search.pat)
            } else {
                format!("Pattern not found: {}", search.pat)
            });
            return Ok(());
        }
        self.global_exe((a..=b).filter(|l| hit[l - a]), cmd);
        Ok(())
    }

    /// `global_exe`: runs `cmd` on the marked lines, as `:g` does.
    pub(super) fn global_exe(&mut self, lines: impl Iterator<Item = usize>, cmd: &str) {
        self.set_jump();
        // `global_exe`: "When the command writes a message, don't overwrite the command" (`msg_didout = true`): the typed line stays
        // above the messages of the commands.
        if self.screen_drawn && !self.headless {
            let keep = self.buf.opts.msg_history;
            if let Some((_, _, text)) = self
                .cmdline_left
                .take()
                .filter(|(seq, cl, _)| *seq == self.msgs.seq && *cl == self.msgs.cleared)
            {
                self.msgs
                    .show_with(super::messages::Level::Info, text, keep, false);
            } else if !self.msgs.text().is_empty() {
                self.msgs.didout = true;
            }
        }
        // `global_exe`: the reports of what the commands do wait for the end.
        (self.scripts.sub_nsubs, self.scripts.sub_nlines) = (0, 0);
        self.scripts.global_busy = true;
        self.scripts.global_need_beginline = false;
        self.scripts.global_error = false;
        self.ml_empty = false;
        let old_lines = self.line_count() as i64;
        self.for_lines(lines, |e| {
            if e.scripts.global_error {
                return;
            }
            if !e.command(cmd) {
                e.quit = true;
            }
        });
        self.scripts.global_busy = false;
        // `global_exe`: after a `:s` the cursor goes to the first non-blank, whatever the commands that followed did with it.
        if mem::take(&mut self.scripts.global_need_beginline) {
            self.first_line(self.win.line);
        }
        // Substitutions are reported, else the lines that were added or taken away.
        if !self.do_sub_msg(false) {
            // Taking every line leaves "--No lines in buffer--" to be shown, which keeps the report back.
            // (`set_keep_msg` keeps nothing under `:silent`: then the report is given.)
            if self.ml_empty && old_lines > 1 && self.scripts.msg_silent == 0 {
                let keep = self.buf.opts.msg_history;
                self.msgs.show_with(
                    super::messages::Level::Info,
                    "--No lines in buffer--".into(),
                    keep,
                    false,
                );
            } else {
                self.msgmore(self.line_count() as i64 - old_lines);
            }
        }
    }

    /// `ex_sort`: `:sort [i] [l] [r] [n|f|b|o|x] [u] [/pat/]`, `!` reversed. The key of a line is what follows the match of
    /// the pattern (`r`: the match; none: the line, a line without a match has an empty key); `n`, `x`, `b`, `o` sort
    /// on the first number in the key, `f` on a float, a line without one first. The sort is stable; `u` keeps the first
    /// of lines that are equal as text (also with a number sort), as `string_compare` says.
    fn sort(&mut self, r: Option<&LineRange>, reverse: bool, arg: &str) -> Result<(), String> {
        // `ex_sort` returns before it reads its arguments when there are fewer than two lines.
        let (first, last) = self.range0(r, true)?;
        if last <= first {
            return Ok(());
        }
        // `ex_sort` saves the lines before it reads the arguments, so a bad one still makes an undo step.
        self.u_save_lines(first, last);
        let (mut ic, mut lc, mut rx, mut uniq, mut flt, mut format_found) =
            (false, false, false, false, false, 0);
        let (mut nr, mut what, mut pat): (bool, u8, Option<String>) = (false, 0, None);
        let mut p = arg;
        while let Some(c) = p.chars().next() {
            let next = &p[c.len_utf8()..];
            match c {
                ' ' | '\t' => {}
                'i' => ic = true,
                'l' => lc = true,
                'r' => rx = true,
                'n' => (nr, format_found) = (true, format_found + 1),
                'f' => (flt, format_found) = (true, format_found + 1),
                'b' | 'o' | 'x' => (what, format_found) = (c as u8, format_found + 1),
                'u' => uniq = true,
                '"' => break,
                _ if script::check_nextcmd(p).is_some() => {
                    self.scripts.nextcmd = script::check_nextcmd(p).map(str::to_string);
                    break;
                }
                c if !c.is_ascii_alphabetic() && pat.is_none() => {
                    // A pattern: up to the closing delimiter, `\` takes the next char.
                    let mut it = next.char_indices();
                    let mut end = None;
                    while let Some((i, d)) = it.next() {
                        if d == '\\' {
                            it.next();
                        } else if d == c {
                            end = Some(i);
                            break;
                        }
                    }
                    let Some(end) = end else {
                        return Err(format!(
                            "E654: Missing delimiter after search pattern: {next}"
                        ));
                    };
                    let text = &next[..end];
                    pat = Some(if text.is_empty() {
                        match &self.last_search {
                            Some(l) => l.pat.clone(),
                            None => return Err("E35: No previous regular expression".into()),
                        }
                    } else {
                        let mut s = text;
                        field(&mut s, '\0', keep_escape).0
                    });
                    // Past the closing delimiter.
                    p = &next[end + c.len_utf8()..];
                    continue;
                }
                _ => return Err(format!("E475: Invalid argument: {p}")),
            }
            p = next;
        }
        if format_found > 1 {
            return Err("E474: Invalid argument".into());
        }
        let (a, b) = self.range0(r, true)?;
        let text = self.buf.doc.text().clone();
        let (start, end) = (text.line_to_offset(a), self.line_end_offset(b));
        let lines: Vec<std::borrow::Cow<str>> = text.lines_in(start..end).collect();
        let re = match &pat {
            Some(p) => Some(Search::new(&format!(
                "(?m){}",
                self.buf.opts.case_pattern(p)
            ))?),
            None => None,
        };
        // The key of every line: a byte range, or a number.
        enum Key {
            Str(usize, usize),
            Num(bool, i64),
            Flt(f64),
        }
        let numeric = nr || what != 0;
        let keys: Vec<Key> = lines
            .iter()
            .map(|l| {
                let (mut s, mut e) = (0, l.len());
                if let Some(re) = &re {
                    let t = piece_tree::Text::from(l.to_string());
                    match t.find_iter_in(&re.re, 0..l.len()).next() {
                        Some(m) if rx => (s, e) = (m.start, m.end),
                        Some(m) => s = m.end,
                        None => e = 0,
                    }
                }
                let key = &l[s.min(e)..e];
                if numeric {
                    match sort_number(key, what) {
                        Some(v) => Key::Num(true, v),
                        None => Key::Num(false, 0),
                    }
                } else if flt {
                    Key::Flt(sort_float(key))
                } else {
                    Key::Str(s.min(e), e)
                }
            })
            .collect();
        let str_cmp = |x: &str, y: &str| {
            if lc {
                super::collate::strcoll(x, y)
            } else if ic {
                x.bytes()
                    .map(|b| b.to_ascii_lowercase())
                    .cmp(y.bytes().map(|b| b.to_ascii_lowercase()))
            } else {
                x.as_bytes().cmp(y.as_bytes())
            }
        };
        let mut order: Vec<usize> = (0..lines.len()).collect();
        order.sort_by(|&x, &y| {
            let r = match (&keys[x], &keys[y]) {
                (Key::Num(px, vx), Key::Num(py, vy)) => px.cmp(py).then(vx.cmp(vy)),
                (Key::Flt(vx), Key::Flt(vy)) => {
                    vx.partial_cmp(vy).unwrap_or(std::cmp::Ordering::Equal)
                }
                (Key::Str(sx, ex), Key::Str(sy, ey)) => {
                    str_cmp(&lines[x][*sx..*ex], &lines[y][*sy..*ey])
                }
                _ => std::cmp::Ordering::Equal,
            };
            // Equal keys keep the order of the lines.
            r.then(x.cmp(&y))
        });
        // `!` takes them from the end; `u` drops a line equal as text to the one put before.
        let mut out: Vec<&str> = Vec::with_capacity(lines.len());
        // `change_occurred`: a line is put where another one was, even when both hold the same text.
        let mut moved = false;
        for i in 0..order.len() {
            let from = order[if reverse { order.len() - i - 1 } else { i }];
            let l: &str = &lines[from];
            if !uniq || out.last().is_none_or(|prev| str_cmp(l, prev).is_ne()) {
                moved |= from != out.len();
                out.push(l);
            }
        }
        let deleted = lines.len() - out.len();
        // Lines hold no `\n`, so equal line lists are equal texts.
        let same = deleted == 0 && out.iter().zip(&lines).all(|(o, l)| *o == &**l);
        if !same {
            let new = out.join("\n");
            // `do_sort` replaces the lines one by one: a mark stays on its line and column; `mark_adjust` only deletes the marks of
            // the lines `u` takes (the last ones of the range) and moves the lines below them.
            self.marks_manual = true;
            self.edit_replace(start..end, &new);
            self.marks_manual = false;
            if deleted > 0 {
                self.mark_adjust(b - deleted, deleted + 1, None, -(deleted as isize));
            }
        }
        if moved || deleted > 0 {
            // `extmark_splice` of the lines: the count of rows before and after.
            let by = super::sign::By::new(
                start,
                lines.iter().map(|l| l.len() + 1).sum(),
                out.iter().map(|l| l.len() + 1).sum(),
            );
            self.sign_op(super::sign::SignOp::Splice {
                start: (a, 0),
                old: (lines.len(), 0),
                new: (lines.len() - deleted, 0),
                by,
            });
        }
        if !same {
            // `changed_lines(line1, 0, line2 + 1, -deleted)`: `'.` is the first line sorted.
            let off = self.mark_off(a, 0);
            self.set_dot(off);
        }
        if deleted > 0 {
            self.msgmore(-(deleted as i64));
        }
        self.first_line(a);
        Ok(())
    }

    /// `do_wqall`: every changed buffer is written, in buffer order (`:wall`, then `:wqall` exits); false after an error.
    fn write_all(&mut self, bang: bool) -> bool {
        let mut ids: Vec<usize> = std::iter::once(&self.buf)
            .chain(&self.buffers)
            .map(|b| b.id)
            .collect();
        ids.sort_unstable();
        let (mut ok, mut forceit) = (true, bang);
        for id in ids {
            let Some(b) = self.buffer(id) else { continue };
            if !b.is_dirty() || b.opts.bt_dontwrite() {
                continue;
            }
            let (path, name) = (b.path.clone(), b.path_name().unwrap_or_default());
            // Check if there is a reason the buffer cannot be written: 'write', no file name, 'readonly' (even after a dialog),
            // overwriting (even after a dialog).
            if self.not_writing() {
                return false;
            }
            let Some(path) = path else {
                self.error(format!("E141: No file name for buffer {id}"));
                ok = false;
                continue;
            };
            if self.check_readonly(&mut forceit, id)
                || !self.check_overwrite(id, &path, &name, false, &mut forceit, false)
                || !self.save_buffer_in(id, true, forceit)
            {
                ok = false;
            }
        }
        ok
    }

    /// `:r [file]`: the file's lines below the last address (0: on top); the current file without
    /// a name. Line endings are converted like on load.
    // shortcut: the file is copied into the text (no structural sharing), when `Text::append_text` exists
    fn read(&mut self, r: Option<&LineRange>, bang: bool, file: &str) -> Result<(), String> {
        let (_, after) = self.lines(r, (self.win.line + 1, self.win.line + 1))?;
        // `:r !cmd` and `:r! cmd`: the output of a shell command (`do_bang`, `do_filter`).
        if bang || file.starts_with('!') {
            return self.read_command(after, file.strip_prefix('!').unwrap_or(file));
        }
        // `ex_read` saves the line the text goes below before it looks at the file.
        self.u_save(after, after + 1);
        let path = if file.is_empty() {
            self.buf.path.clone().ok_or("E32: No file name")?
        } else {
            super::fname(file)
        };
        // `ex_read`: with 'cpoptions' `a` the file read becomes the alternate one.
        if !file.is_empty() && self.buf.opts.cpoptions.contains('a') {
            self.setaltfname(&path, file);
        }
        use super::script::auevents::{EVENT_FILEREADCMD, EVENT_FILEREADPOST, EVENT_FILEREADPRE};
        let sfname = if file.is_empty() {
            self.buf.path_name().unwrap_or_default()
        } else {
            file.to_string()
        };
        let eap = (String::new(), bang);
        // `readfile`: `FileReadCmd` reads instead, with `'[` on the line the text goes below (line 1 when it is 0); the file is not opened.
        let orig_start = self.buf.marks.get(&'[').copied();
        self.buf.marks.insert(
            '[',
            super::buffers::Mark {
                line: after.saturating_sub(1),
                col: 0,
                coladd: 0,
            },
        );
        if self.apply_autocmds_exarg(
            EVENT_FILEREADCMD,
            Some(&sfname),
            Some(&sfname),
            false,
            None,
            eap.clone(),
        ) {
            return Ok(());
        }
        let restore = |e: &mut Self| match orig_start {
            Some(m) => e.buf.marks.insert('[', m),
            None => e.buf.marks.remove(&'['),
        };
        if fs::File::open(&path).is_err() {
            restore(self);
            return Err(format!("E484: Can't open file {sfname}"));
        }
        // `readfile` closes the file for `FileReadPre`, which may change it, and opens it again; `'[` is still where the text
        // goes.
        let id = self.buf.id;
        self.apply_autocmds_exarg(
            EVENT_FILEREADPRE,
            Some(&sfname),
            Some(&sfname),
            false,
            None,
            eap.clone(),
        );
        restore(self);
        if self.aborting() {
            self.buf.opts.readonly = true;
            return Ok(());
        }
        if self.buf.id != id {
            self.buf.opts.readonly = true;
            return Err("E201: *ReadPre autocommands must not change current buffer".into());
        }
        let Ok(content) = fs::read_to_string(&path) else {
            self.buf.opts.readonly = true;
            return Err("E200: *ReadPre autocommands made the file unreadable".into());
        };
        // `ex_read` calls `readfile` with `silent` false: the file messages do not look at 'shortmess'.
        let name = super::short_name(&sfname, &std::env::var("HOME").unwrap_or_default());
        self.filemess_busy(&name, format!("\"{name}\""), true);
        if content.is_empty() {
            self.apply_autocmds_exarg(
                EVENT_FILEREADPOST,
                Some(&sfname),
                Some(&sfname),
                false,
                None,
                eap,
            );
            return Ok(());
        }
        let (bytes, noeol) = (content.len(), !content.ends_with('\n'));
        let doc = super::doc_without_final_eol(content);
        let t = doc.text();
        let s = t.slice(0..t.len()).into_owned();
        let lines = t.line_count();
        self.insert_lines(after, &s);
        // `appended_lines_mark(from, linecnt)`: `'.` is the start of the first line read.
        let off = self.buf.doc.text().line_to_offset(after);
        self.set_dot(off);
        // `readfile`: no `U` after adding lines, and the lines read are `'[` to `']`.
        self.u_clearline();
        self.set_op_marks_bytes((after, 0), (after + lines - 1, 0));
        self.first_line(after);
        // `filemess` again: `msg_putchar('\r')` on the line of the first one, then the message.
        if self.scripts.msg_silent == 0 {
            self.capture_msg("\r", true);
            // `readfile`: `msg_scroll = false`, the message overwrites the file message.
            self.msgs.overwrite_row();
        }
        // `msg_add_fileformat`
        let ff = match doc.eol() {
            piece_tree::LineEnding::CrLf => "[dos]",
            piece_tree::LineEnding::Cr => "[mac]",
            piece_tree::LineEnding::Lf => "",
        };
        let sp = if noeol || !ff.is_empty() { " " } else { "" };
        self.info(format!(
            "\"{name}\" {}{ff}{sp}{lines}L, {bytes}B",
            if noeol { "[noeol]" } else { "" }
        ));
        self.apply_autocmds_exarg(
            EVENT_FILEREADPOST,
            Some(&sfname),
            Some(&sfname),
            false,
            None,
            eap,
        );
        Ok(())
    }

    /// `setaltfname(.., 1)`: the file `path` (typed as `file`) becomes the alternate one, in a buffer made for it (line 1 in its window
    /// info) when it has none.
    fn setaltfname(&mut self, path: &std::path::Path, file: &str) {
        let found = self
            .buffers
            .iter()
            .find(|b| {
                b.path
                    .as_deref()
                    .is_some_and(|p| super::buffers::same_file(p, path))
            })
            .map(|b| b.id);
        let id = found.unwrap_or_else(|| {
            let id = self.buflist_add_path(path.to_path_buf());
            self.set_sfname(id, file);
            self.au_buf_new(id, false);
            if let Some(w) = self
                .buffers
                .iter_mut()
                .find(|b| b.id == id)
                .and_then(|b| b.wininfo.first_mut())
            {
                w.lnum = 1;
            }
            id
        });
        self.win.alt = Some(id);
    }

    /// `do_bang` for `:r !cmd`: a `!` in the command is the previous one (`\\!` is a `!`), which is kept for the next. Then `do_filter`: the
    /// lines the command writes (with its standard error) go below line `after`, the cursor to the last of them.
    fn read_command(&mut self, after: usize, arg: &str) -> Result<(), String> {
        let cmd = self.bang_command(arg)?;
        self.run_read_command(cmd, after)
    }

    /// The first half of `do_bang`: a `!` in the command is the previous one (`\\!` is a `!`).
    fn bang_command(&mut self, arg: &str) -> Result<String, String> {
        let mut new: Vec<u8> = Vec::new();
        let mut trail: Vec<u8> = arg.trim_start_matches([' ', '\t']).bytes().collect();
        let mut ins_prev = false;
        loop {
            if ins_prev {
                new.extend_from_slice(
                    self.prevcmd
                        .as_deref()
                        .ok_or("E34: No previous command")?
                        .as_bytes(),
                );
            }
            let mut p = new.len();
            new.extend_from_slice(&trail);
            let mut next = None;
            while p < new.len() {
                if new[p] == b'!' {
                    if p > 0 && new[p - 1] == b'\\' {
                        // `STRMOVE` and the `p++` of the loop: the char after the `!` is not looked at.
                        new.remove(p - 1);
                        p += 1;
                        continue;
                    }
                    let t = new.split_off(p + 1);
                    new.pop();
                    next = Some(t);
                    ins_prev = true;
                    break;
                }
                p += 1;
            }
            match next {
                Some(t) => trail = t,
                None => break,
            }
        }
        let cmd = String::from_utf8_lossy(&new).into_owned();
        // Only a command to run is kept (`prevcmd`).
        if !cmd.is_empty() {
            self.prevcmd = Some(cmd.clone());
        }
        // `bangredo`: a command line opened by the `!` operator puts its command in the redo buffer, with `%` and `#` escaped (the
        // replay does not take the file name), and a line break; any other `:!` after an aborted one does the same (Neovim's too).
        if self.bangredo {
            let Some(prev) = self.prevcmd.clone() else {
                return Ok(cmd);
            };
            if !self.replaying
                && let Some(lc) = &mut self.last_change
            {
                for c in prev.chars() {
                    if matches!(c, '%' | '#') {
                        lc.tail.push(char_key('\\'));
                    } else if c < ' ' || c == '\x7f' {
                        lc.tail.push(char_key('\x16'));
                    }
                    lc.tail.push(char_key(c));
                }
                lc.tail.push(char_key('\r'));
            }
            self.bangredo = false;
        }
        Ok(cmd)
    }

    /// `ex_stop`: `:stop`, `:suspend`, `Ctrl+Z` (`nv_suspend` runs `:stop`): the changed buffers are written by 'autowrite' unless
    /// `!`, then the process stops.
    pub(super) fn ex_stop(&mut self, forceit: bool) {
        if !forceit {
            self.autowrite_all();
        }
        self.host_request = Some(super::HostRequest::Suspend);
    }

    /// `:!cmd` (`do_bang` without a range): runs the command in `'shell'` on a pipe, not a terminal, and shows what it wrote (standard
    /// output and error) under the command, then `shell returned N` if it failed.
    fn bang(&mut self, arg: &str) -> Result<(), String> {
        self.autowrite_all();
        let cmd = self.bang_command(arg)?;
        if cmd.is_empty() {
            return Ok(());
        }
        self.prevcmd = Some(cmd.clone());
        let argv = self.shell_argv(&cmd);
        let (status, out) = super::script::run_command(&argv, None);
        // `do_shell`, `do_filter`: the command may have changed files.
        (self.ts.did, self.ts.need) = (false, true);
        self.vim_vars
            .borrow_mut()
            .insert("shell_error".into(), super::script::funcs::int(status));
        let mut text = format!(":!{cmd}\n");
        if let Some(o) = out {
            text.push_str(&String::from_utf8_lossy(&o));
        }
        text.push('\n');
        // `os_call_shell` only looks at `:silent!`: `:silent` hides neither the output nor the status.
        if status != 0 && self.scripts.emsg_silent == 0 {
            text.push_str(&format!("shell returned {status}"));
        }
        // `msg_puts_display`: a BEL char of the output is a beep, not text.
        let bells = text.matches('\x07').count();
        let text = text.replace('\x07', "");
        for _ in 0..bells {
            self.vim_beep("shell");
        }
        // `do_shell` puts `\r` before the line break: a redirection gets it.
        let at = ":!".len() + cmd.len();
        let text = text.trim_end_matches('\n').to_string();
        self.info_whole_redir(text, at);
        // `do_shell`.
        let id = self.buf.id;
        self.apply_autocmds(
            super::script::auevents::EVENT_SHELLCMDPOST,
            None,
            None,
            false,
            Some(id),
        );
        Ok(())
    }

    /// `'shell'` with `-c` and the command.
    pub(super) fn shell_argv(&self, cmd: &str) -> Vec<String> {
        let mut argv: Vec<String> = self
            .buf
            .opts
            .shell
            .split_whitespace()
            .map(str::to_string)
            .collect();
        if argv.is_empty() {
            argv.push("sh".into());
        }
        argv.extend(["-c".into(), cmd.to_string()]);
        argv
    }

    /// `:{range}!cmd` (`do_bang`, `do_filter` with input and output): the lines go through the command (standard input; its standard
    /// output and error replace them). The new lines are put below the old ones, the marks of the old lines move to them, then the old
    /// lines go, so undo is one step and the cursor ends on the first new line.
    pub(super) fn filter(&mut self, r: Option<&LineRange>, arg: &str) -> Result<(), String> {
        // `do_filter` turns `:lockmarks` off while it runs (the marks follow the lines), then puts `'[`/`']` back.
        let lock = self.scripts.cmod_lockmarks;
        let orig = (
            self.buf.marks.get(&'[').copied(),
            self.buf.marks.get(&']').copied(),
        );
        let res = self.unlocked(|e| e.filter_lines(r, arg));
        if lock {
            for (m, mk) in [('[', orig.0), (']', orig.1)] {
                match mk {
                    Some(mk) => self.buf.marks.insert(m, mk),
                    None => self.buf.marks.remove(&m),
                };
            }
        }
        res
    }

    fn filter_lines(&mut self, r: Option<&LineRange>, arg: &str) -> Result<(), String> {
        let (a, b) = self.range0(r, false)?;
        let cmd = self.bang_command(arg)?;
        if cmd.is_empty() {
            return Ok(());
        }
        self.prevcmd = Some(cmd.clone());
        let n = b - a + 1;
        // `do_filter` reads and writes through pipes (`'shelltemp'` is off): the cursor is on the last line when undo saves it.
        (self.win.line, self.win.col) = (b, 0);
        let mut input = self.lines_text(a, b).into_bytes();
        input.push(b'\n');
        self.u_save(b + 1, b + 2);
        let (status, out) = super::script::run_command(&self.shell_argv(&cmd), Some(input));
        // `do_filter`: the command may have changed files.
        (self.ts.did, self.ts.need) = (false, true);
        self.vim_vars
            .borrow_mut()
            .insert("shell_error".into(), super::script::funcs::int(status));
        // `os_call_shell` only looks at `:silent!` here, not `:silent`.
        if status != 0 && self.scripts.emsg_silent == 0 {
            self.info(format!("shell returned {status}"));
        }
        let mut read = 0;
        if let Some(out) = out.filter(|o| !o.is_empty()) {
            let doc = super::doc_without_final_eol(String::from_utf8_lossy(&out).into_owned());
            let t = doc.text();
            read = t.line_count();
            let s = t.slice(0..t.len()).into_owned();
            self.insert_lines(b + 1, &s);
        }
        // `mark_adjust`: the marks of the old lines go where the new ones will be once the old ones are gone; those with no new line go.
        if read >= n {
            self.mark_adjust(a, n, Some(n as isize), 0);
        } else {
            self.mark_adjust(a, read, Some(n as isize), 0);
            self.mark_adjust(a + read, n - read, None, 0);
        }
        self.u_savedel(a + 1, n);
        self.delete_lines(a, b);
        // `deleted_lines_mark(line1, linecount)`: `'.` is the start of the first filtered line.
        let off = self
            .buf
            .doc
            .text()
            .line_to_offset(a.min(self.line_count() - 1));
        self.set_dot(off);
        self.u_clearline();
        // `'[` is the first new line and `']` the last; with no output both are clamped to a valid line (0.13).
        // The pipes of `do_filter` set only the lines of `'[`/`']`: their columns stay.
        let col = |e: &Self, m| {
            e.buf
                .marks
                .get(&m)
                .map_or(0, |mk: &super::buffers::Mark| mk.col)
        };
        let (first, last) = if read == 0 {
            let l = a.min(self.line_count() - 1);
            ((l, 0), (l, 0))
        } else {
            ((a, col(self, '[')), (a + read - 1, col(self, ']')))
        };
        self.set_op_marks_bytes(first, last);
        self.first_line(a);
        if n > self.buf.opts.report {
            self.info(format!("{n} lines filtered"));
        }
        self.filter_au(super::script::auevents::EVENT_SHELLFILTERPOST);
        Ok(())
    }

    /// `do_filter` with `do_in` alone: the lines of the range go to the stdin of `arg` through a pipe; its output is shown.
    fn write_filter(&mut self, r: Option<&LineRange>, arg: &str) -> Result<(), String> {
        let (a, b) = self.range0(r, true)?;
        let cmd = self.bang_command(arg)?;
        if cmd.is_empty() {
            return Ok(());
        }
        self.prevcmd = Some(cmd.clone());
        let orig = (
            self.buf.marks.get(&'[').copied(),
            self.buf.marks.get(&']').copied(),
        );
        // `kShellOptWrite`: only the lines of `'[`/`']` are set, their columns stay.
        for (m, line) in [('[', a), (']', b)] {
            let col = self.buf.marks.get(&m).map_or(0, |mk| mk.col);
            self.buf.marks.insert(
                m,
                super::buffers::Mark {
                    line,
                    col,
                    coladd: 0,
                },
            );
        }
        let mut input = self.lines_text(a, b).into_bytes();
        input.push(b'\n');
        let (status, out) = super::script::run_command(&self.shell_argv(&cmd), Some(input));
        (self.ts.did, self.ts.need) = (false, true);
        self.vim_vars
            .borrow_mut()
            .insert("shell_error".into(), super::script::funcs::int(status));
        // `msg_putchar('\n')` before the output of the command.
        let mut text = format!("\n{}", String::from_utf8_lossy(&out.unwrap_or_default()));
        if status != 0 && self.scripts.emsg_silent == 0 {
            text.push_str(&format!("\nshell returned {status}"));
        }
        self.info(text);
        // `filterend`: `:lockmarks` puts `'[`/`']` back.
        if self.scripts.cmod_lockmarks {
            for (m, mk) in [('[', orig.0), (']', orig.1)] {
                match mk {
                    Some(mk) => self.buf.marks.insert(m, mk),
                    None => self.buf.marks.remove(&m),
                };
            }
        }
        self.filter_au(super::script::auevents::EVENT_SHELLFILTERPOST);
        Ok(())
    }

    /// `ShellFilterPost` of `do_bang`, after a filter or `:r !`. (`FilterReadPre` and the like only fire with 'shelltemp', which
    /// rim does not have: it is off by default in Neovim, and rim filters through pipes.)
    fn filter_au(&mut self, event: usize) {
        let id = self.buf.id;
        self.apply_autocmds(event, None, None, false, Some(id));
    }

    fn run_read_command(&mut self, cmd: String, after: usize) -> Result<(), String> {
        let r = self.run_read_command_inner(cmd, after);
        self.filter_au(super::script::auevents::EVENT_SHELLFILTERPOST);
        r
    }

    fn run_read_command_inner(&mut self, cmd: String, after: usize) -> Result<(), String> {
        // Only a command to run is kept (`prevcmd`); and with none there is nothing to do (`do_filter`).
        if cmd.is_empty() {
            return Ok(());
        }
        self.prevcmd = Some(cmd.clone());
        // `do_filter` puts the cursor on the line the text goes below before it saves the line: that is where undo brings it back to.
        (self.win.line, self.win.col) = (after.saturating_sub(1), 0);
        self.u_save(after, after + 1);
        let argv = self.shell_argv(&cmd);
        let (status, out) = super::script::run_command(&argv, None);
        // `do_shell`, `do_filter`: the command may have changed files.
        (self.ts.did, self.ts.need) = (false, true);
        self.vim_vars
            .borrow_mut()
            .insert("shell_error".into(), super::script::funcs::int(status));
        // `os_call_shell`: a command that failed says so, unless `:silent!` (`:silent` does not hide it).
        if status != 0 && self.scripts.emsg_silent == 0 {
            self.info(format!("shell returned {status}"));
        }
        let Some(out) = out.filter(|o| !o.is_empty()) else {
            // Nothing read: `'[` is below the line, `']` on it, and the cursor is there, at its first non-blank.
            self.set_op_marks_bytes((after, 0), (after.saturating_sub(1), 0));
            self.first_line(after.saturating_sub(1));
            // `appended_lines_mark` changes the buffer even when no line was added.
            self.buf.set_modified(true);
            self.buf.changedtick += 1;
            return Ok(());
        };
        let content = String::from_utf8_lossy(&out).into_owned();
        let doc = super::doc_without_final_eol(content);
        let t = doc.text();
        let s = t.slice(0..t.len()).into_owned();
        let lines = t.line_count();
        self.insert_lines(after, &s);
        self.u_clearline();
        self.set_op_marks_bytes((after, 0), (after + lines - 1, 0));
        // The cursor is on the last new line, at its first non-blank.
        self.first_line(after + lines - 1);
        if lines as i64 > self.buf.opts.report as i64 {
            self.msgmore(lines as i64);
        }
        Ok(())
    }

    /// The window number a `:close`, `:hide`, `:only` or `:quit` has: the count, or the range.
    fn window_arg(&self, r: Option<&LineRange>) -> Option<usize> {
        self.scripts.ea.count.or_else(|| {
            match r.map(|r| &r.last.as_ref().unwrap_or(&r.first).base) {
                Some(Base::Line(n)) => Some(*n),
                _ => None,
            }
        })
    }

    /// `:cd`, `:chdir`, `:lcd`, `:lchdir`, `:tcd`, `:tchdir`, `:bcd`, `:bchdir` (`ex_cd`): none is the home directory; `:lcd!`,
    /// `:tcd!`, `:bcd!` without a name clear that scope.
    fn cd_cmd(&mut self, arg: &str, scope: &str, bang: bool) -> Result<(), String> {
        if bang && arg.is_empty() && scope != "global" {
            self.chdir_clear(scope);
            if self.key_typed || self.buf.opts.verbose >= 5 {
                let cwd = super::buffers::cwd().unwrap_or_default();
                self.pwd_msg(cwd);
            }
            return Ok(());
        }
        // Without an argument and 'nocdhome' only the directory is shown (`ex_pwd(NULL)`).
        if arg.is_empty() && !self.buf.opts.cdhome {
            let cwd = super::buffers::cwd().unwrap_or_default();
            self.pwd_msg(cwd);
            return Ok(());
        }
        // A command typed shows the directory.
        if self.do_chdir(arg, scope) && (self.key_typed || self.buf.opts.verbose >= 5) {
            let cwd = super::buffers::cwd().unwrap_or_default();
            self.pwd_msg(cwd);
        }
        Ok(())
    }

    /// 0.13 `ex_uptime` of `vim._core.ex_cmd`: `nvim_echo` of the seconds since `v:starttime`, kept in the history (`time.fmt_rtime`).
    fn ex_uptime(&mut self) {
        let start = match self.vim_vars.borrow().get("starttime") {
            Some(super::script::Value::Int(n)) => *n as i128,
            _ => 0,
        };
        let now = std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .map_or(0, |d| d.as_nanos() as i128);
        let secs = (now - start).div_euclid(1_000_000_000);
        let (unit, one, many) = match secs {
            86400.. => (86400, "1 day", "days"),
            3600.. => (3600, "1 hour", "hours"),
            60.. => (60, "1 minute", "minutes"),
            _ => (1, "1 second", "seconds"),
        };
        let count = secs.div_euclid(unit);
        let text = if count == 1 {
            one.to_string()
        } else {
            format!("{count} {many}")
        };
        // `nvim_echo` is not `msg()`: `:filter` does not drop it.
        let filter = self.scripts.cmod_filter.take();
        // `msg_multihl` takes an id.
        self.msg_id_next += 1;
        self.info_whole(format!("Up {text}"));
        self.scripts.cmod_filter = filter;
    }

    /// 0.13 `ex_log` of `vim._core.ex_cmd`: edits `stdpath('log')` or the log file `{name}.log` in it (`$NVIM_LOG_FILE` for `nvim`)
    /// at its last line; `split` is the modifiers of `:log` when they open a window (`util.wrapped_edit`).
    // shortcut: the log directory is read at each call, Neovim reads it once when `vim._core.ex_cmd` is loaded; when that matters.
    pub(super) fn ex_log(&mut self, name: &str, split: Option<String>) {
        let log_dir = super::script::sysfuncs::stdpath_log();
        let path = if name.is_empty() {
            log_dir
        } else {
            let env = std::env::var("NVIM_LOG_FILE").unwrap_or_default();
            let path = if name == "nvim" && !env.is_empty() {
                env
            } else {
                format!("{}/{name}.log", log_dir.trim_end_matches('/'))
            };
            if std::fs::metadata(&path).is_err() {
                // `util.echo_err`: `nvim_echo(.., true, {err = true})` keeps the error in the history, thrown or not.
                let text = format!("E5200: No such log file: {path}");
                let keep = self.buf.opts.msg_history;
                if self.scripts.trylevel > 0 {
                    // (`msg_start` of the message has begun a line of the redirection before `:try` takes it.)
                    self.capture_msg("", false);
                    self.msgs.hist_add_error(text.clone(), keep);
                }
                self.error(text);
                return;
            }
            path
        };
        if let Some(m) = split {
            // `get_buf_by_name` or `nvim_create_buf(true, false)`, then `:sbuffer` with the modifiers.
            let found = self
                .all_buffers()
                .iter()
                .find(|b| b.ffname().as_deref() == Some(path.as_str()))
                .map(|b| b.id);
            let nr = found.unwrap_or_else(|| self.new_scratch());
            if !self.command(&format!("{m} sbuffer {nr}")) {
                return;
            }
        }
        let esc = self.fname_escape(&path);
        if !self.command(&format!("edit {esc}")) || name.is_empty() {
            return;
        }
        self.command("normal! G");
    }

    /// `get_prevdir`: the directory before the last change of `scope`.
    fn get_prevdir(&self, scope: &str) -> Option<String> {
        match scope {
            "tabpage" => self.tp_prevdir.clone(),
            "window" => self.win.prevdir.clone(),
            "buffer" => self.buf.prevdir.clone(),
            _ => self.prev_dir.clone(),
        }
    }

    /// `do_chdir`: `-` is the directory before of the scope; false when it did not change. `scope` is `global`, `tabpage`,
    /// `window` or `buffer`. With a `:bcd` of the current buffer and another scope, the scope gets the directory but the process
    /// stays in the one of the buffer, without events.
    pub(super) fn do_chdir(&mut self, arg: &str, scope: &str) -> bool {
        if self.allbuf_locked() {
            return false;
        }
        let target = if arg == "-" {
            match self.get_prevdir(scope) {
                Some(p) => p,
                None => {
                    self.error("E186: No previous directory");
                    return false;
                }
            }
        } else if arg.is_empty() && self.buf.opts.cdhome {
            // 'cdhome': no name is the home directory, for `DirChangedPre` too.
            std::env::var("HOME").unwrap_or_default()
        } else {
            arg.to_string()
        };
        let old = super::buffers::cwd().unwrap_or_default();
        // The buffer-local directory is never cleared by `:lcd`, `:tcd` or `:cd`: it stays in effect.
        let bcd_active = scope != "buffer" && self.buf.localdir.is_some();
        // `pathcmp` of the names as they are: `:cd .` is a change for the events.
        let differs = !super::script::expand::fname_eq(&old, &target);
        if differs {
            if !bcd_active {
                self.do_autocmd_dirchanged(&target, scope, false, true);
            }
            // `vim_chdir`: a relative name is looked for in 'cdpath' (`find_directory_in_path` gives `E344`), then `do_chdir` fails.
            let Some(target) = super::script::filesearch::find_directory_in_path(self, &target)
            else {
                self.error("E472: Command failed");
                return false;
            };
            if self.buf.opts.verbose >= 5 {
                self.verbose_msg(format!("chdir({target})"));
            }
            let changed = std::env::set_current_dir(&target);
            super::buffers::forget_cwd();
            if changed.is_err() {
                self.error("E472: Command failed");
                return false;
            }
        }
        // The directory before is remembered also when it did not change.
        match scope {
            "tabpage" => self.tp_prevdir = Some(old),
            "window" => self.win.prevdir = Some(old),
            "buffer" => self.buf.prevdir = Some(old),
            _ => self.prev_dir = Some(old),
        }
        self.post_chdir(scope, differs && !bcd_active);
        if bcd_active && let Some(d) = self.buf.localdir.clone() {
            let _ = std::env::set_current_dir(&d);
            super::buffers::forget_cwd();
            self.shorten_fnames();
        }
        self.ctx_did_chdir = true;
        true
    }

    /// `chdir_clear` (`:lcd!`, `:tcd!`, `:bcd!`): the local directory of the scope is gone, the process goes where the others say.
    fn chdir_clear(&mut self, scope: &str) {
        let had = match scope {
            "buffer" => self.buf.localdir.take(),
            "window" => self.win.localdir.take(),
            _ => self.tp_localdir.take(),
        };
        if had.is_some() {
            self.update_cwd(false);
            self.ctx_did_chdir = true;
        }
    }

    /// `post_chdir`: the local directory of the scope is the new one, the narrower ones but the buffer's are gone; the global one is
    /// remembered while a local one is in use.
    fn post_chdir(&mut self, scope: &str, trigger_dirchanged: bool) {
        self.acd_reason = false;
        // Only `:bcd` overwrites the buffer-local directory.
        if scope == "buffer" {
            self.buf.localdir = None;
        } else {
            self.win.localdir = None;
            if scope != "window" {
                self.tp_localdir = None;
            }
        }
        if scope != "global"
            && self.globaldir.is_none()
            && let Some(p) = self.get_prevdir(scope)
        {
            self.globaldir = Some(p);
        }
        let Some(cwd) = super::buffers::cwd() else {
            return;
        };
        match scope {
            "tabpage" => self.tp_localdir = Some(cwd.clone()),
            "window" => self.win.localdir = Some(cwd.clone()),
            "buffer" => self.buf.localdir = Some(cwd.clone()),
            // In the global directory there is no need to remember its name, unless a buffer-local one is in effect.
            _ => self.globaldir = self.buf.localdir.is_some().then(|| cwd.clone()),
        }
        self.shorten_fnames();
        if trigger_dirchanged {
            self.do_autocmd_dirchanged(&cwd, scope, false, false);
        }
    }

    /// `shorten_fnames(true)`: every name is the full one under the new directory from now on.
    pub(super) fn shorten_fnames(&mut self) {
        self.buf.sfname = None;
        for b in &mut self.buffers {
            b.sfname = None;
        }
    }

    /// `update_cwd`: after another window or buffer became the current one, the process goes to the local directory of the buffer,
    /// the window or the tab page, or back to the global one. `window`: `kCdCauseWindow` (`v:event.changed_window`), else
    /// `kCdCauseBuffer` or `kCdCauseManual`.
    pub(super) fn update_cwd(&mut self, window: bool) {
        let (new_dir, scope) = match (&self.buf.localdir, &self.win.localdir, &self.tp_localdir) {
            (Some(d), _, _) => (Some(d.clone()), "buffer"),
            (None, Some(d), _) => (Some(d.clone()), "window"),
            (None, None, Some(d)) => (Some(d.clone()), "tabpage"),
            _ => (None, "global"),
        };
        let cwd = super::buffers::cwd();
        let target = match new_dir {
            Some(d) => {
                if self.globaldir.is_none() {
                    self.globaldir = cwd.clone();
                }
                d
            }
            None => match self.globaldir.take() {
                Some(g) => g,
                None => return,
            },
        };
        // With 'autochdir' the change is not told (it is undone by `do_autochdir`).
        let acd = self.buf.opts.autochdir;
        let differs = !cwd.is_some_and(|c| super::script::expand::fname_eq(&c, &target));
        if differs && !acd {
            self.do_autocmd_dirchanged(&target, scope, window, true);
        }
        let ok = std::env::set_current_dir(&target).is_ok();
        super::buffers::forget_cwd();
        self.acd_reason = false;
        if ok && differs && !acd {
            self.do_autocmd_dirchanged(&target, scope, window, false);
        }
        self.shorten_fnames();
    }

    /// `do_autochdir`: with 'autochdir' (not while starting up) the directory of the current buffer's file becomes the current one
    /// (`vim_chdirfile` with `kCdCauseAuto`: `DirChangedPre`/`DirChanged` of scope `window` and pattern `auto`). True when it applies.
    pub(super) fn do_autochdir(&mut self) -> bool {
        if !self.buf.opts.autochdir || self.acd_off || !self.scripts.started {
            return false;
        }
        let Some(full) = self.buf.ffname() else {
            return false;
        };
        // `path_tail_with_sep`: the directory keeps its separator only at the root.
        let dir = match full.rfind('/') {
            Some(0) => "/".to_string(),
            Some(i) => full[..i].to_string(),
            None => return false,
        };
        let cwd = super::buffers::cwd();
        if !cwd.is_some_and(|c| c == dir) {
            self.do_autocmd_dirchanged_pat(&dir, "window", "auto", false, true);
            if std::env::set_current_dir(&dir).is_err() {
                return false;
            }
            super::buffers::forget_cwd();
            self.do_autocmd_dirchanged_pat(&dir, "window", "auto", false, false);
        }
        self.acd_reason = true;
        self.shorten_fnames();
        true
    }

    /// `ex_pwd`: the directory, with 'verbose' what kind of directory it is.
    fn pwd_msg(&mut self, cwd: String) {
        if self.buf.opts.verbose > 0 {
            let context = if self.acd_reason {
                "autochdir"
            } else if self.buf.localdir.is_some() {
                "buffer"
            } else if self.win.localdir.is_some() {
                "window"
            } else if self.tp_localdir.is_some() {
                "tabpage"
            } else {
                "global"
            };
            self.info(format!("[{context}] {cwd}"));
        } else {
            self.info(cwd);
        }
    }

    /// `:q` (`all`: `:qa`): closes the window, or quits on the last one (every one with `all`)
    /// unless a buffer is modified and not `bang`. Returns false to quit.
    fn quit(&mut self, bang: bool, all: bool, wnr: Option<usize>) -> bool {
        // `ex_quit`, `ex_quit_all`: refused while `FileChangedRO` runs, or while the buffer is being closed.
        if self.curbuf_locked() || (all && self.buf_nwindows() == 1 && self.buf.locked > 0) {
            return true;
        }
        let wp = if all {
            self.win.id
        } else {
            self.window_by_number(wnr)
        };
        let stay = self.before_quit_autocmds(wp, all, bang) || self.quit_inner(bang, all, wnr);
        // `not_exiting`.
        if stay {
            self.vim_vars
                .borrow_mut()
                .insert("exitreason".into(), super::script::Value::Str("".into()));
        } else {
            self.exiting_vars();
        }
        stay
    }

    /// `before_quit_autocmds`: `QuitPre` with the buffer of the window, then `ExitPre` when Vim is going to exit. True when the
    /// autocommands closed the window: no quitting.
    fn before_quit_autocmds(&mut self, wp: usize, all: bool, forceit: bool) -> bool {
        use super::script::auevents::{EVENT_EXITPRE, EVENT_QUITPRE};
        let empty = self
            .vim_vars
            .borrow()
            .get("exitreason")
            .is_none_or(|v| matches!(v, super::script::Value::Str(s) if s.is_empty()));
        if empty {
            self.vim_vars.borrow_mut().insert(
                "exitreason".into(),
                super::script::Value::Str("quit".into()),
            );
        }
        let buf = if wp == self.win.id {
            self.buf.id
        } else {
            self.windows
                .iter()
                .find(|w| w.id == wp)
                .map_or(self.buf.id, |w| w.buf)
        };
        self.apply_autocmds(EVENT_QUITPRE, None, None, false, Some(buf));
        // Refused when the autocommands closed the window, or when the buffer of the last window is being closed.
        let refused = |e: &mut Self, b: usize| {
            let nwindows =
                usize::from(e.win.buf == b) + e.windows.iter().filter(|w| w.buf == b).count();
            !e.win_list().contains(&wp)
                || e.curbuf_locked()
                || (nwindows == 1 && e.buffer(b).is_some_and(|x| x.locked > 0))
        };
        if refused(self, buf) {
            return true;
        }
        if all || (self.check_more(false, forceit) && self.only_one_window()) {
            let id = self.buf.id;
            self.apply_autocmds(EVENT_EXITPRE, None, None, false, Some(id));
            if refused(self, self.buf.id) {
                return true;
            }
        }
        false
    }

    fn quit_inner(&mut self, bang: bool, all: bool, wnr: Option<usize>) -> bool {
        // Note: only_one_window() returns true, even so a help window is still open. In that case only quit, if no address has been
        // specified.
        let last = self.only_one_window();
        if !all && !(last && (self.window_ids().len() == 1 || wnr.is_none())) {
            // `ex_quit`: a changed buffer that is not hidden and in no other window refuses (`check_changed`); `!` unloads it.
            let id = self.window_by_number(wnr);
            let buf = if id == self.win.id {
                self.buf.id
            } else {
                self.windows
                    .iter()
                    .find(|w| w.id == id)
                    .map_or(self.buf.id, |w| w.buf)
            };
            let hide = self.buffer(buf).is_some_and(|b| self.buf_hide_of(b));
            let flags = self.ccgd_awa()
                | if bang {
                    super::autowrite::CCGD_FORCEIT
                } else {
                    0
                }
                | super::autowrite::CCGD_EXCMD;
            if !hide && self.check_changed(buf, flags) {
                return true;
            }
            if !self.check_more(true, bang) || (last && self.check_changed_any(bang, true)) {
                return true;
            }
            let free = !self.buf_hide() || bang;
            if let Err(m) = self.win_close(id, free) {
                self.error(m);
            }
            return true;
        }
        if all {
            // `ex_quitall`: `!` quits, else every changed buffer has to be written.
            return !bang && self.check_changed_any(false, false);
        }
        // `ex_quit` on the last window: the buffer shown refuses when it is not hidden, then more files to edit, then any buffer
        // that is changed.
        let flags = self.ccgd_awa()
            | if bang {
                super::autowrite::CCGD_FORCEIT
            } else {
                0
            }
            | super::autowrite::CCGD_EXCMD;
        if !self.buf_hide() && self.check_changed(self.buf.id, flags) {
            return true;
        }
        if !self.check_more(true, bang) {
            return true;
        }
        self.check_changed_any(bang, true)
    }

    /// `check_more`: when the only window is not at the last file of an argument list of several and that file was not edited,
    /// the first `:q` fails (with `E173` when `message`); false then.
    fn check_more(&mut self, message: bool, forceit: bool) -> bool {
        let count = self.alist().len();
        let n = count as isize - self.win.arg_idx as isize - 1;
        if !forceit
            && self.only_one_window()
            && count > 1
            && !self.arg_had_last
            && n > 0
            && self.quitmore == 0
        {
            if message {
                if self.confirm_on() && self.buf.path.is_some() {
                    let msg = if n == 1 {
                        "1 more file to edit.  Quit anyway?".to_string()
                    } else {
                        format!("{n} more files to edit.  Quit anyway?")
                    };
                    return super::script::inputfuncs::do_dialog(self, &msg, "&Yes\n&No", 1) == 1;
                }
                self.error(if n == 1 {
                    "E173: 1 more file to edit".to_string()
                } else {
                    format!("E173: {n} more files to edit")
                });
                self.quitmore = 2;
            }
            return false;
        }
        true
    }

    /// `check_changed_any(hidden, unload)`: the first changed buffer (the current one, those in the windows of the current tab page, of
    /// the other tab pages, the rest by number; with `hidden` only the ones no window shows) is named by `E37` and `E162`, and shown in
    /// the current window. True then.
    fn check_changed_any(&mut self, hidden: bool, unload: bool) -> bool {
        let mut order: Vec<usize> = vec![self.buf.id];
        order.extend(self.win_list().into_iter().map(|w| self.win_buf(w)));
        for i in (0..self.tabs.len()).filter(|&i| i != self.cur_tab) {
            order.extend(self.tab_win_list(i).into_iter().map(|w| self.win_buf(w)));
        }
        order.extend(self.all_buffers().iter().map(|b| b.id));
        let mut seen = Vec::new();
        order.retain(|id| {
            !seen.contains(id) && {
                seen.push(*id);
                true
            }
        });
        let mut found = None;
        for id in order {
            if (!hidden || self.nwindows_of(id) == 0) && self.buf_changed(id) {
                // Try auto-writing the buffer. If this fails but the buffer no longer exists it's not changed, that's OK.
                let flags = self.ccgd_awa()
                    | super::autowrite::CCGD_MULTWIN
                    | super::autowrite::CCGD_ALLBUF;
                if self.check_changed(id, flags) && self.buffer(id).is_some() {
                    found = Some(id);
                    break;
                }
            }
        }
        let Some(id) = found else { return false };
        // When ":confirm" used, don't give an error message.
        if !self.confirm_on() {
            let name = self.buffer(id).map_or_else(String::new, |b| b.name());
            self.error(format!(
                "E162: No write since last change for buffer \"{name}\""
            ));
        }
        // The buffer is opened in the current window (a window that shows it gets the cursor first).
        if id != self.buf.id {
            // Try to find a window that contains the buffer (`FOR_ALL_TAB_WINDOWS`).
            let found = (0..self.tabs.len()).find_map(|i| {
                self.tab_win_list(i)
                    .into_iter()
                    .find(|&w| self.win_buf(w) == id)
                    .map(|w| (i, w))
            });
            if let Some((i, w)) = found {
                self.goto_tabpage_win(i, w);
            } else {
                let prev = self.buf.id;
                self.set_jump();
                self.switch_buffer(id, unload);
                self.unload_if_unused(prev, unload);
                self.enter_events();
            }
        }
        true
    }

    /// `:w`, `:w!`, `:[range]w[!] file`, `:w >> file`. Writing to another file leaves the buffer's
    /// file and modified state alone; an existing other file needs `!`.
    fn write_cmd(&mut self, r: Option<&LineRange>, bang: bool, arg: &str) -> Result<(), String> {
        self.write_cmd_ex(r, &mut bang.clone(), arg)
    }

    /// `do_write`: `write_cmd`, `bang` set when a dialog said yes. A failure that gave its message is an empty error.
    pub(super) fn write_cmd_ex(
        &mut self,
        r: Option<&LineRange>,
        bang: &mut bool,
        arg: &str,
    ) -> Result<(), String> {
        // `ex_write`: `:w !cmd` is `do_bang(1, eap, false, true, false)`.
        if let Some(cmd) = arg.strip_prefix('!') {
            return self.write_filter(r, cmd);
        }
        if self.not_writing() {
            return Err(String::new());
        }
        let (append, file) = match arg.strip_prefix(">>") {
            Some(f) => (true, f.trim()),
            None => (false, arg),
        };
        // `do_write`: writing the current file (no name, or the name of the buffer) is not allowed for `nofile`, `nowrite` and
        // `prompt` buffers.
        if (file.is_empty() || self.buf.path.as_ref() == Some(&super::fname(file)))
            && self.buf.opts.bt_dontwrite()
        {
            return Err(BT_DONTWRITE.into());
        }
        if file.is_empty() && self.buf.path.is_none() {
            return Err("E32: No file name".into());
        }
        let path = if file.is_empty() {
            self.buf.path.clone().expect("checked above")
        } else {
            super::fname(file)
        };
        // A buffer without a name takes the one it is written to, like vim.
        // `buf_write`: an unnamed buffer takes the name it is written to ('cpoptions' `F`), but not one whose name is no file name.
        if self.buf.path.is_none() && r.is_none() && !append && !self.buf.opts.bt_nofilename() {
            if !self.check_overwrite(self.buf.id, &path, file, true, bang, false) {
                return Err(String::new());
            }
            self.buf.path = Some(path);
            self.buf.opts.filetype = self
                .buf
                .path
                .as_deref()
                .map_or("", |p| super::filetype::detect_text(p, self.buf.doc.text()))
                .into();
            // `do_write`: 'autochdir' once the name was set (`name_was_missing`), whether the write worked or not.
            self.save_other(*bang);
            self.do_autochdir();
            return Ok(());
        }
        // `buf_write`: `overwriting` is `path_equal` of the names ('fileignorecase').
        let own = self.buf.path.as_ref().is_some_and(|p| {
            p == &path
                || p.to_str()
                    .zip(path.to_str())
                    .is_some_and(|(a, b)| super::script::expand::fname_eq(a, b))
        });
        // `do_write`: another name becomes the alternate file (`setaltfname`) before anything can fail.
        if !own && !file.is_empty() {
            self.setaltfname(&path, file);
        }
        // `check_readonly`: the file of a 'readonly' buffer is not written without `!`.
        if own && self.check_readonly(bang, self.buf.id) {
            return Err(String::new());
        }
        // Not writing the whole file is only allowed with '!' ('writeany', or 'confirm' asks).
        if r.is_some() && own && !append && !*bang && !self.buf.opts.writeany {
            if !self.confirm_on() {
                return Err("E140: Use ! to write partial buffer".into());
            }
            if super::script::inputfuncs::do_dialog(self, "Write partial file?", "&Yes\n&No", 2)
                != 1
            {
                return Err(String::new());
            }
            *bang = true;
        }
        let name = if own {
            self.buf.path_name().unwrap_or_default()
        } else {
            file.to_string()
        };
        if !self.check_overwrite(self.buf.id, &path, &name, !own, bang, append) {
            return Err(String::new());
        }
        if r.is_none() && own && !append {
            self.save(*bang);
            return Ok(());
        }
        // `buf_write`: appending needs the file, `!` creates it.
        if append && !*bang && !path.exists() {
            return Err("E212: Can't open file for writing: no such file or directory".into());
        }
        let (a, b) = self.range0(r, true)?;
        let whole = a == 0 && b + 1 >= self.line_count();
        let id = self.buf.id;
        let sfname = if own {
            self.buf.path_name().unwrap_or_default()
        } else {
            file.to_string()
        };
        match self.write_pre(id, &sfname, append, whole, own, *bang, (a, b)) {
            super::script::autocmd::WriteAu::Write => {}
            super::script::autocmd::WriteAu::Done => return Ok(()),
            super::script::autocmd::WriteAu::Fail => return Err(String::new()),
        }
        // `get_fileinfo`: without `!`, the file must not have changed since it was read (`check_mtime`).
        if own && !*bang && !self.check_mtime(id, &path) {
            return Err(String::new());
        }
        let (a, b) = (a.min(self.line_count() - 1), b.min(self.line_count() - 1));
        let text = self.buf.doc.text();
        // The lines of the range without their last break: `write_atomic` ends the file with one.
        let mut part = text.clone();
        part.delete(text.line_end(b)..text.len());
        part.delete(0..text.line_to_offset(a));
        let eol = self.buf.doc.eol();
        let o = &self.buf.opts;
        // The last line of the buffer keeps its break on `'endofline'` alone (`bufwrite.c`).
        let final_eol =
            b + 1 < text.line_count() || !((o.binary || !o.fixendofline) && !o.endofline);
        let empty = self.buf.ml_empty();
        let new = !path.exists();
        let name = if own {
            self.buf.path_name().unwrap_or_default()
        } else {
            super::buffers::shorten_fname(&path)
        };
        self.filemess_busy(&name, format!("\"{name}\""), false);
        let res = if append {
            append_to(&path, &part, eol, final_eol, empty)
        } else {
            write_atomic(&path, &part, eol, final_eol, empty)
        };
        let bytes = res?;
        // If written to the current file, update the timestamp (`ml_timestamp`); an append clears `BF_NEW` only.
        if own {
            self.ml_timestamp(id);
            if append {
                self.buf.new_file = false;
            }
        }
        let lines = if empty { 0 } else { b - a + 1 };
        let msg = written_msg(&name, new, eol, !final_eol, lines, bytes);
        // `msg_scroll = false` after `filemess`: the outcome is written over the file message.
        if self.scripts.msg_silent == 0 {
            self.msgs.overwrite_from_cmdline_row();
        }
        // `buf_write`: `_(" appended")` in place of `_(" written")`.
        self.info(if append {
            format!("{} appended", msg.trim_end_matches(" written"))
        } else {
            msg
        });
        self.write_post(id, &sfname, append, whole, *bang);
        Ok(())
    }

    /// `e_no_matching_autocommands_for_buftype_str_buffer`.
    fn no_autocmds(&self) -> String {
        format!(
            "E676: No matching autocommands for buftype={} buffer",
            self.buf.opts.buftype
        )
    }

    /// `:sav[!] file`: writes the buffer there and edits that file from now on.
    fn save_as(&mut self, bang: bool, file: &str) -> Result<(), String> {
        if file.is_empty() {
            return Err("E471: Argument required".into());
        }
        let path = super::fname(file);
        if !bang && self.buf.path.as_ref() != Some(&path) && path.exists() {
            return Err("E13: File exists (add ! to override)".into());
        }
        let old = (
            self.buf.path.replace(path),
            self.buf.sfname.replace(file.to_string()),
        );
        // The names are exchanged before `buf_write`: the buffer now writes its own file.
        if self.buf.opts.bt_nofilename() {
            let m = self.no_autocmds();
            let old_path = old.0.clone();
            if let Some(p) = old_path {
                let id = self.buflist_add_path(p);
                if let Some(b) = self.buffer_mut(id) {
                    b.sfname = old.1.clone();
                }
                self.au_buf_new(id, false);
                self.win.alt = Some(id);
            }
            return Err(m);
        }
        let ok = self.save_other(bang);
        if !ok {
            (self.buf.path, self.buf.sfname) = old;
        } else if let (Some(old_path), old_sfname) = old {
            // `do_write` of `:saveas` exchanges the names of the current and the alternate buffer: the old name is the alternate
            // file now (an unlisted buffer that is not loaded).
            let id = self.buflist_add_path(old_path);
            if let Some(b) = self.buffer_mut(id) {
                b.sfname = old_sfname;
            }
            self.au_buf_new(id, false);
            self.win.alt = Some(id);
        }
        // `do_write` of `:saveas`: 'autochdir'.
        self.do_autochdir();
        Ok(())
    }

    /// `:ret[ab][!] [N]`: blank runs holding tabs are redone for tab stop N (then the new
    /// `tabstop`): as spaces with `expandtab`, else as tabs plus spaces, and then `!` also turns
    /// runs of spaces into tabs.
    fn retab(&mut self, r: Option<&LineRange>, all: bool, arg: &str) -> Result<(), String> {
        let (indent_only, arg) = match arg.strip_prefix("-indentonly") {
            Some(rest) if rest.is_empty() || rest.starts_with([' ', '\t']) => {
                (true, rest.trim_start_matches([' ', '\t']))
            }
            _ => (false, arg),
        };
        let given = tabstop_set(arg)?;
        let (a, b) = self.range0(r, true)?;
        // The cursor goes back to the column it wanted on its line (`coladvance(curwin, curwin->w_curswant)`).
        let want = self.win.want_col;
        // The widths are those of the stops now; the new text is made for the stops asked for, or those now when none were.
        let (ts, old_vts) = (self.buf.opts.tabstop, self.buf.opts.vts_array.clone());
        let new_vts = if given.is_empty() {
            old_vts.clone()
        } else {
            given.clone()
        };
        let (old, new) = (
            Tabs {
                ts,
                vts: &old_vts,
                ctrl: false,
                eol: false,
                inl: &[],
                conc: &[],
            },
            Tabs {
                ts,
                vts: &new_vts,
                ctrl: false,
                eol: false,
                inl: &[],
                conc: &[],
            },
        );
        let mut first = None;
        let snap = self.buf.doc.text().clone();
        for (l, line) in super::lines_between(&snap, a, b) {
            let (s, touched) =
                retab_line(&line, old, new, all, self.buf.opts.expandtab, indent_only);
            if s != line {
                let start = self.buf.doc.text().line_to_offset(l);
                self.u_save_line(l);
                self.edit_replace(start..start + line.len(), &s);
            }
            if touched {
                first.get_or_insert(l);
            }
        }
        // `changed_lines(first_line, 0, ..)`.
        if let Some(l) = first {
            let off = self.mark_off(l, 0);
            self.set_dot(off);
        }
        // `ex_retab`.
        self.u_clearline();
        // A new value was given: with a list in use or more than one stop it is the new 'vartabstop' (`set_option_direct`),
        // else it is the new 'tabstop'.
        if !given.is_empty() {
            if !old_vts.is_empty() || given.len() > 1 {
                let text = arg.trim_end_matches(|c: char| !(c.is_ascii_digit() || c == ','));
                (self.buf.opts.vartabstop, self.buf.opts.vts_array) = (text.to_string(), given);
            } else {
                self.buf.opts.tabstop = given[0];
            }
        }
        let l = self.win.line;
        self.win.col = self.coladvance(l, want);
        Ok(())
    }
}

impl Editor {
    /// `append_redir`: the redirection `opt` ('shellpipe', 'shellredir') to `fname` after `cmd`. An `opt` with `%s` is a format
    /// (`vim_snprintf`, here the one of `printf()`), else it is followed by the name.
    pub(super) fn append_redir(&mut self, cmd: &mut String, opt: &str, fname: &str) {
        // find "%s"
        let (b, mut p) = (opt.as_bytes(), 0);
        let found = loop {
            let Some(i) = memchr::memchr(b'%', &b[p..]) else {
                break false;
            };
            let at = p + i;
            match b.get(at + 1) {
                // found %s
                Some(b's') => break true,
                // skip %%
                Some(b'%') => p = at + 2,
                _ => p = at + 1,
            }
        };
        if found {
            // not really needed? Not with sh, ksh or bash
            cmd.push(' ');
            let text = self.f_printf_impl(
                &super::script::Value::Str(opt.into()),
                &[super::script::Value::Str(fname.into())],
            );
            cmd.push_str(&text);
        } else {
            cmd.push_str(&format!(" {opt} {fname}"));
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn at(base: Base, offset: isize) -> Addr {
        Addr { base, offset }
    }

    fn range(cmd: &str) -> Result<Option<LineRange>, String> {
        parse(cmd).map(|c| c.range)
    }

    fn two(a: Addr, b: Addr) -> Result<Option<LineRange>, String> {
        Ok(Some(LineRange {
            first: a,
            last: Some(b),
            semi: false,
        }))
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn ranges() {
        let (one, last, cur) = (
            at(Base::Line(1), 0),
            at(Base::Last, 0),
            at(Base::Current, 0),
        );
        assert_eq!(range("%d"), two(one, last.clone()));
        assert_eq!(
            range("3d"),
            Ok(Some(LineRange {
                first: at(Base::Line(3), 0),
                last: None,
                semi: false
            }))
        );
        assert_eq!(range(".,$d"), two(cur, last.clone()));
        assert_eq!(
            range("'<,'>d"),
            two(at(Base::Mark('<'), 0), at(Base::Mark('>'), 0))
        );
        assert_eq!(
            range(".+1,$-2d"),
            two(at(Base::Current, 1), at(Base::Last, -2))
        );
        assert_eq!(
            range("+,++d"),
            two(at(Base::Current, 1), at(Base::Current, 2))
        );
        assert_eq!(
            range(" :2,3d"),
            two(at(Base::Line(2), 0), at(Base::Line(3), 0))
        );
        assert_eq!(range("d"), Ok(None));
        let search = |pat: &str, back| {
            at(
                Base::Search {
                    pat: pat.into(),
                    back,
                    off: search::Offset::None,
                },
                0,
            )
        };
        assert_eq!(
            range("/a\\/b/+1;?c?d"),
            Ok(Some(LineRange {
                first: at(
                    Base::Search {
                        pat: "a/b".into(),
                        back: false,
                        off: search::Offset::Lines(1)
                    },
                    1
                ),
                last: Some(search("c", true)),
                semi: true
            }))
        );
        assert_eq!(
            range("/x"),
            Ok(Some(LineRange {
                first: search("x", false),
                last: None,
                semi: false
            }))
        );
        assert_eq!(
            range(r"\/,\?"),
            two(
                at(
                    Base::Again {
                        back: false,
                        sub: false
                    },
                    0
                ),
                at(
                    Base::Again {
                        back: true,
                        sub: false
                    },
                    0
                )
            )
        );
        assert_eq!(
            range(r"\/;\&p"),
            Ok(Some(LineRange {
                first: at(
                    Base::Again {
                        back: false,
                        sub: false
                    },
                    0
                ),
                last: Some(at(
                    Base::Again {
                        back: false,
                        sub: true
                    },
                    0
                )),
                semi: true
            }))
        );
        assert_eq!(
            range(r"\?"),
            Ok(Some(LineRange {
                first: at(
                    Base::Again {
                        back: true,
                        sub: false
                    },
                    0
                ),
                last: None,
                semi: false
            }))
        );
        for bad in ["2,d", "'", "99999999999999999999999d", "1,'"] {
            assert_eq!(range(bad), Err("E16: Invalid range".into()), "{bad}");
        }
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn names_and_arguments() {
        let name_arg = |cmd| parse(cmd).map(|c| (c.name, c.arg));
        assert_eq!(name_arg("s/a/b/"), Ok(("s", "/a/b/")));
        assert_eq!(name_arg("2,3 sort! u"), Ok(("sort", "! u")));
        assert_eq!(name_arg(">>2"), Ok((">", ">2")));
        assert_eq!(name_arg("&&"), Ok(("&", "&")));
        assert_eq!(name_arg("t."), Ok(("t", ".")));
        assert_eq!(name_arg("|"), Ok(("", "|")));
        assert!(
            abbr("del", "d", "delete")
                && !abbr("dx", "d", "delete")
                && !abbr("n", "norm", "normal")
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn registers_and_counts() {
        use super::script::{EXFLAG_LIST, EXFLAG_NR};
        // `:d` takes a register and a count (`_` and `-` are registers), `:p` a count and flags.
        let prefix = |name, a| {
            crate::editor::script::parse_prefix(crate::editor::script::cmdline_argt(name), a, false)
                .map(|(p, rest)| (p.reg, p.count, p.flags, rest))
        };
        assert_eq!(prefix("delete", ""), Ok((None, None, 0, "")));
        assert_eq!(prefix("delete", "a 3"), Ok((Some('a'), Some(3), 0, "")));
        assert_eq!(prefix("delete", "12"), Ok((None, Some(12), 0, "")));
        assert_eq!(prefix("delete", "_"), Ok((Some('_'), None, 0, "")));
        assert_eq!(
            prefix("print", "2 # l"),
            Ok((None, Some(2), EXFLAG_NR | EXFLAG_LIST, ""))
        );
        assert_eq!(prefix("delete", "%"), Ok((None, None, 0, "%")));
        assert_eq!(prefix("delete", "0"), Err("E939: Positive count required"));
        assert_eq!(prefix("delete", "a b"), Ok((Some('a'), None, 0, "b")));
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn print_line_text() {
        let def = || {
            super::super::options::parse_listchars(super::super::options::DEFAULT_LISTCHARS)
                .unwrap()
        };
        // The Tab is blanks up to 'tabstop', or `>` and blanks with `list`; the empty line is a blank.
        assert_eq!(
            msg_prt_line("a\tb", false, Tabs::every(8), &def()),
            "a       b"
        );
        assert_eq!(
            msg_prt_line("\tb", true, Tabs::every(8), &def()),
            ">       b"
        );
        assert_eq!(msg_prt_line("", false, Tabs::every(8), &def()), " ");
        assert_eq!(msg_prt_line("x  \t", true, Tabs::every(4), &def()), "x-->");
        assert_eq!(
            msg_prt_line("a\u{a0}b\x01", true, Tabs::every(4), &def()),
            "a+b^A"
        );
        assert_eq!(
            msg_prt_line("日\tx", false, Tabs::every(4), &def()),
            "日  x"
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn retab_lines() {
        assert_eq!(
            retab_line(
                "\tx",
                Tabs::every(4),
                Tabs {
                    ts: 8,
                    vts: &[8],
                    ctrl: false,
                    eol: false,
                    inl: &[],
                    conc: &[]
                },
                false,
                false,
                false
            )
            .0,
            "    x"
        );
        assert_eq!(
            retab_line(
                "\t\tx",
                Tabs::every(4),
                Tabs {
                    ts: 8,
                    vts: &[8],
                    ctrl: false,
                    eol: false,
                    inl: &[],
                    conc: &[]
                },
                false,
                false,
                false
            )
            .0,
            "\tx"
        );
        assert_eq!(
            retab_line(
                "ab\t x\t",
                Tabs::every(2),
                Tabs {
                    ts: 4,
                    vts: &[4],
                    ctrl: false,
                    eol: false,
                    inl: &[],
                    conc: &[]
                },
                false,
                false,
                false
            )
            .0,
            "ab\t x\t"
        );
        assert_eq!(
            retab_line(
                "\t\tx",
                Tabs::every(2),
                Tabs {
                    ts: 4,
                    vts: &[4],
                    ctrl: false,
                    eol: false,
                    inl: &[],
                    conc: &[]
                },
                false,
                false,
                false
            )
            .0,
            "\tx"
        );
        assert_eq!(
            retab_line(
                "        x  y",
                Tabs::every(4),
                Tabs {
                    ts: 4,
                    vts: &[4],
                    ctrl: false,
                    eol: false,
                    inl: &[],
                    conc: &[]
                },
                false,
                false,
                false
            )
            .0,
            "        x  y"
        );
        assert_eq!(
            retab_line(
                "        x  y",
                Tabs::every(4),
                Tabs {
                    ts: 4,
                    vts: &[4],
                    ctrl: false,
                    eol: false,
                    inl: &[],
                    conc: &[]
                },
                true,
                false,
                false
            )
            .0,
            "\t\tx  y"
        );
        assert_eq!(
            retab_line(
                "x ",
                Tabs::every(4),
                Tabs {
                    ts: 4,
                    vts: &[4],
                    ctrl: false,
                    eol: false,
                    inl: &[],
                    conc: &[]
                },
                true,
                false,
                false
            )
            .0,
            "x "
        );
        // Wide chars and clusters count their screen cells: `日` takes 2, `e` + U+0301 one.
        assert_eq!(
            retab_line(
                "日\tx",
                Tabs::every(4),
                Tabs {
                    ts: 8,
                    vts: &[8],
                    ctrl: false,
                    eol: false,
                    inl: &[],
                    conc: &[]
                },
                false,
                false,
                false
            )
            .0,
            "日  x"
        );
        assert_eq!(
            retab_line(
                "日\tx",
                Tabs::every(4),
                Tabs {
                    ts: 4,
                    vts: &[4],
                    ctrl: false,
                    eol: false,
                    inl: &[],
                    conc: &[]
                },
                false,
                true,
                false
            )
            .0,
            "日  x"
        );
        assert_eq!(
            retab_line(
                "e\u{301}\tx",
                Tabs::every(4),
                Tabs {
                    ts: 8,
                    vts: &[8],
                    ctrl: false,
                    eol: false,
                    inl: &[],
                    conc: &[]
                },
                false,
                true,
                false
            )
            .0,
            "e\u{301}   x"
        );
        assert_eq!(
            retab_line(
                "日本語  x",
                Tabs::every(4),
                Tabs {
                    ts: 4,
                    vts: &[4],
                    ctrl: false,
                    eol: false,
                    inl: &[],
                    conc: &[]
                },
                true,
                false,
                false
            )
            .0,
            "日本語\tx"
        );
    }

    /// `LineMarks::map` against mapping every line through every edit.
    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn line_marks_match_the_plain_mapping() {
        let text = Text::from("aa\nbb\ncc\ndd\nee");
        let edits = [
            Edit {
                start: 0,
                old_len: 3,
                new_len: 0,
            }, // deletes line 0: before the next line
            Edit {
                start: 2,
                old_len: 1,
                new_len: 1,
            }, // inside line 1 ("cc" is now at 3)
            Edit {
                start: 5,
                old_len: 4,
                new_len: 1,
            }, // removes "\ndd\n": joins and drops "dd"
            Edit {
                start: 0,
                old_len: 0,
                new_len: 2,
            }, // insertion on top
        ];
        let mut marks = LineMarks::new(&text, 1..5);
        marks.pop(&text);
        let mut plain = marks.lines.clone();
        for ed in &edits {
            marks.map(std::slice::from_ref(ed), &text);
            for (s, e, alive) in &mut plain[1..] {
                *alive &= !(ed.old_len > 0 && ed.start <= *s && *e <= ed.start + ed.old_len);
                (*s, *e) = (ed.map(*s), ed.map(*e));
            }
        }
        let got: Vec<_> = marks.lines[1..]
            .iter()
            .map(|&(s, e, a)| (marks.at(s), marks.at(e), a))
            .collect();
        assert_eq!(got, plain[1..]);
        let mut marks = LineMarks::new(&text, 0..0);
        marks.map(&edits, &text);
        assert_eq!(marks.pop(&text), None);
    }
}
