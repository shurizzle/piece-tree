//! `:mkview` and `:loadview` (`ex_mkrc`, `ex_loadview`, `put_view`, `get_view_file`, `ses_arglist`, `ses_escape_fname` of
//! `ex_session.c`, `put_folds` of `fold.c`, `makefoldset`, `put_set` of `option.c`, `put_escstr` of `mapping.c`).
//!
//! `:mksession` (`makeopens`, `ses_win_rec`, `ses_winsizes`, `store_session_globals`) and 'sessionoptions' are here too; `:mkexrc` and
//! `:mkvimrc` (`makemap`, `makeset` with `OPT_GLOBAL`) too.

use std::fs;
use std::path::Path;

use super::Editor;
use super::fold::{FD_CLOSED, FD_LEVEL, Fold};
use super::mapping::Remap;
use super::mapping::{
    CMDLINE, INSERT, K_SNR, LANGMAP, MKey, MapTable, NORMAL, OP_PENDING, SELECT, TERMINAL, VISUAL,
};
use super::options::{is_window_local, long, meta};
use super::script::Value;
use super::script::funcs::os_strerror;
use super::script::special_key_name_mods;
use super::short_name;
use super::viewopts::VIEW_OPTIONS;
use super::windows::Split;

type Res<T> = Result<T, String>;

/// The flags `put_view` and `makeopens` take: the list ('viewoptions' for `:mkview`, 'sessionoptions' for `:mksession`) and `did_lcd`
/// (`:lcd` or `:tcd` was written, the short names are not right after it).
pub(super) struct Ses {
    session: bool,
    flags: String,
    did_lcd: bool,
}

impl Ses {
    fn has(&self, w: &str) -> bool {
        self.flags.split(',').any(|f| f == w)
    }
}

/// What `ex_mkrc` writes.
#[derive(Clone, Copy, PartialEq)]
enum Mk {
    View,
    Session,
    Exrc,
    Vimrc,
}

/// What `makeopens` keeps from one tab page to the next.
struct Opens {
    edited_win: Option<usize>,
    cur_arg_idx: i64,
    next_arg_idx: i64,
    restore_size: bool,
    restore_height_width: bool,
}

/// `bt_nofilename`: 'buftype' `nofile`, `acwrite`, `terminal`, `prompt`.
fn nofilename(b: &super::buffers::Buffer) -> bool {
    matches!(
        b.opts.buftype.as_str(),
        "nofile" | "acwrite" | "terminal" | "prompt"
    )
}

/// `put_escstr(fd, s, 2)`: a value written for `:set`; a blank, `"` and `\` get a backslash, a control char, a byte over `~` (also
/// each byte of a multibyte char, `mb_unescape` only knows the escaped `K_SPECIAL` bytes) and `|` get `Ctrl-V`.
fn put_escstr(out: &mut Vec<u8>, s: &str) {
    for ch in s.chars() {
        // `mb_unescape` gives back a whole multibyte char, unless one of its bytes is `K_SPECIAL` (0x80): then every byte is escaped.
        let mut b = [0; 4];
        let bytes = ch.encode_utf8(&mut b).as_bytes();
        if bytes.len() > 1 && !bytes.contains(&0x80) {
            out.extend_from_slice(bytes);
            continue;
        }
        for &c in bytes {
            put_escstr_byte(out, c);
        }
    }
}

fn put_escstr_byte(out: &mut Vec<u8>, c: u8) {
    if c == b'\n' {
        out.extend_from_slice(b"\\\x16\n");
        return;
    }
    if c == b' ' || c == b'\t' || c == b'"' || c == b'\\' {
        out.push(b'\\');
    } else if !(b' '..=b'~').contains(&c) || c == b'|' {
        out.push(0x16);
    }
    out.push(c);
}

/// `put_escstr(fd, s, what)` for the keys of a mapping (`what` 0: left side, 1: right side): a key of its own or with modifiers by
/// its name, `<NL>` for a line break, `Ctrl-V` before a control char, `|`, `<`, a blank that would be lost. A multibyte char is
/// written as it is (its `K_SPECIAL` byte is escaped in a mapping, so `mb_unescape` always finds it whole).
fn put_map_escstr(out: &mut Vec<u8>, keys: &[MKey], what: u8) {
    if keys.is_empty() && what == 1 {
        out.extend_from_slice(b"<Nop>");
        return;
    }
    for (i, k) in keys.iter().enumerate() {
        if k.code < 0 || k.mods != 0 {
            out.extend_from_slice(special_key_name_mods(k.code, k.mods).as_bytes());
            continue;
        }
        let c = char::from_u32(k.code as u32).unwrap_or('\u{fffd}');
        if c == '\n' {
            out.extend_from_slice(b"<NL>");
        } else if !c.is_ascii() {
            out.extend_from_slice(c.to_string().as_bytes());
        } else {
            let b = c as u8;
            if !(b' '..=b'~').contains(&b)
                || b == b'|'
                || (what == 0 && b == b' ')
                || (what == 1 && i == 0 && b == b' ')
                || b == b'<'
            {
                out.push(0x16);
            }
            out.push(b);
        }
    }
}

/// The modes of `makemap` for a mapping: the commands letters (`n`, `x`...) it takes, and whether it is `:map!`. `None`: `E228`.
fn map_mode_chars(mode: u16) -> Option<(&'static str, bool)> {
    const N: u16 = NORMAL;
    const V: u16 = VISUAL;
    const S: u16 = SELECT;
    const O: u16 = OP_PENDING;
    Some(match mode {
        m if m == N | V | S | O => ("", false),
        N => ("n", false),
        V => ("x", false),
        S => ("s", false),
        O => ("o", false),
        m if m == N | V => ("nx", false),
        m if m == N | S => ("ns", false),
        m if m == N | O => ("no", false),
        m if m == V | S => ("v", false),
        m if m == V | O => ("xo", false),
        m if m == S | O => ("so", false),
        m if m == N | V | S => ("nv", false),
        m if m == N | V | O => ("nxo", false),
        m if m == N | S | O => ("nso", false),
        m if m == V | S | O => ("vo", false),
        m if m == CMDLINE | INSERT => ("", true),
        CMDLINE => ("c", false),
        INSERT => ("i", false),
        LANGMAP => ("l", false),
        TERMINAL => ("t", false),
        _ => return None,
    })
}

/// `home_replace` of a list: `~` for the home directory at the start of each name of a comma or blank separated list.
fn home_replace_list(src: &str, home: &str) -> String {
    let mut out = String::new();
    let mut rest = src.trim_start_matches([' ', '\t']);
    while !rest.is_empty() {
        if !home.is_empty()
            && let Some(r) = rest.strip_prefix(home)
            && (r.is_empty() || r.starts_with(['/', ',', ' ']))
        {
            out.push('~');
            rest = r;
        }
        let end = rest.find([',', ' ']).unwrap_or(rest.len());
        out.push_str(&rest[..end]);
        rest = &rest[end..];
        let sep = rest.len() - rest.trim_start_matches([',', ' ']).len();
        out.push_str(&rest[..sep]);
        rest = &rest[sep..];
    }
    out
}

/// `put_set` of a string option.
fn put_set_str(out: &mut Vec<u8>, name: &str, value: &str) {
    out.extend_from_slice(format!("setlocal {name}=").as_bytes());
    put_escstr(out, value);
    out.push(b'\n');
}

/// `put_folds_recurse`: the commands that create the manual folds, the nested ones first (they are made closed).
fn put_folds_recurse(out: &mut String, gap: &[Fold], off: i64) {
    for fp in gap {
        put_folds_recurse(out, &fp.nested, off + fp.top);
        out.push_str(&format!(
            "sil! {},{}fold\n",
            fp.top + off,
            fp.top + off + fp.len - 1
        ));
    }
}

/// `put_fold_open_close`.
fn put_fold_open_close(out: &mut String, fp: &Fold, off: i64) {
    out.push_str(&format!(
        "{}\nsil! normal! z{}\n",
        fp.top + off,
        if fp.flags == FD_CLOSED { 'c' } else { 'o' }
    ));
}

impl Editor {
    /// `put_foldopen_recurse`: the commands that open and close the folds that were opened or closed by hand.
    fn put_foldopen_recurse(&self, out: &mut String, gap: &[Fold], off: i64) {
        for fp in gap {
            if fp.flags == FD_LEVEL {
                continue;
            }
            if !fp.nested.is_empty() {
                // Open the nested folds while this fold is open, ignoring errors.
                out.push_str(&format!("{}\nsil! normal! zo\n", fp.top + off));
                self.put_foldopen_recurse(out, &fp.nested, off + fp.top);
                // Close the parent when needed.
                if fp.flags == FD_CLOSED {
                    put_fold_open_close(out, fp, off);
                }
            } else {
                // Open or close the leaf according to the window 'foldlevel'; a leaf already closed is not closed again, as that
                // would close the parent.
                let level = self.win.fold.level_at(off + fp.top);
                let fdl = self.win.opts.fold.level;
                if (fp.flags == FD_CLOSED && fdl >= level) || (fp.flags != FD_CLOSED && fdl < level)
                {
                    put_fold_open_close(out, fp, off);
                }
            }
        }
    }

    /// `put_folds`: the commands that restore the manual folds of the current window.
    fn put_folds(&self) -> String {
        let mut out = String::new();
        if self.win.opts.fold.is_manual() {
            out.push_str("silent! normal! zE\n");
            put_folds_recurse(&mut out, &self.win.fold.folds, 0);
            out.push_str("let &fdl = &fdl\n");
        }
        // Some folds were opened or closed by hand: restore that.
        if self.win.fold.manual {
            self.put_foldopen_recurse(&mut out, &self.win.fold.folds, 0);
        }
        out
    }

    /// `put_set`: the `:set` command that gives an option the value `shown` (`name=value`, `name` or `noname`, as `show` gives it).
    /// A value that expands names has `~` for the home directory, and a long list is written one `+=` part at a time.
    fn put_set(&self, out: &mut Vec<u8>, cmd: &str, shown: &str) {
        let Some((name, value)) = shown.split_once('=') else {
            out.extend_from_slice(format!("{cmd} {shown}\n").as_bytes());
            return;
        };
        out.extend_from_slice(format!("{cmd} {name}=").as_bytes());
        let m = meta(name);
        // `wc_use_keyname`: 'wildchar' and 'wildcharm' are keys, written by name when they have one.
        if matches!(name, "wildchar" | "wildcharm")
            && !super::script::key_has_name(self.global_opts.num_value(name))
        {
            out.extend_from_slice(self.global_opts.num_value(name).to_string().as_bytes());
            out.push(b'\n');
            return;
        }
        if !m.expand {
            put_escstr(out, value);
            out.push(b'\n');
            return;
        }
        let value = home_replace_list(value, &std::env::var("HOME").unwrap_or_default());
        // `MAXPATHL`: a longer list is built part by part, so each one can be expanded when it is read back.
        if value.len() + 1 >= 4096 && m.comma && value.contains(',') {
            out.push(b'\n');
            let mut rest = value.as_str();
            while !rest.is_empty() {
                // `copy_option_part`: up to a comma, `\,` is a comma in the part.
                let (mut part, mut i) = (String::new(), 0);
                let b = rest.as_bytes();
                while i < b.len() && b[i] != b',' {
                    if b[i] == b'\\' && b.get(i + 1) == Some(&b',') {
                        i += 1;
                    }
                    let ch = rest[i..].chars().next().unwrap_or(' ');
                    part.push(ch);
                    i += ch.len_utf8();
                }
                if i < b.len() {
                    i += 1;
                }
                while b.get(i) == Some(&b' ') {
                    i += 1;
                }
                rest = &rest[i..];
                out.extend_from_slice(format!("{cmd} {name}+=").as_bytes());
                put_escstr(out, &part);
                out.push(b'\n');
            }
            return;
        }
        put_escstr(out, &value);
        out.push(b'\n');
    }

    /// `makeset` with `OPT_GLOBAL`: the global value of every option that is not at its default, and the fresh value of the
    /// buffer-local ones, in Neovim's order (`keymap` and `paste` first, then by name). The window-local options are not here.
    fn make_set_global(&self, skiprtp: bool) -> Vec<u8> {
        // `kOptFlagNoMkrc` and `kOptFlagNoGlob`: never written, or never in a vimrc (they belong to the buffer).
        const NEVER: &[&str] = &[
            "bomb",
            "channel",
            "columns",
            "endoffile",
            "endofline",
            "fileencoding",
            "fileformat",
            "lines",
            "modified",
            "scroll",
            "titleold",
            "ttyfast",
            "bufhidden",
            "buflisted",
            "buftype",
            "busy",
            "diff",
            "filetype",
            "modifiable",
            "previewwindow",
            "readonly",
            "syntax",
        ];
        let default = super::options::Options::default();
        let mut names: Vec<&str> = super::options::NAMES.iter().map(|n| n.0).collect();
        names.sort_unstable();
        let mut out = Vec::new();
        for pri in [true, false] {
            for &n in &names {
                if NEVER.contains(&n)
                    || is_window_local(n)
                    || pri != matches!(n, "keymap" | "paste")
                    || (skiprtp && matches!(n, "runtimepath" | "packpath"))
                {
                    continue;
                }
                let shown = self.global_opts.show(n);
                if shown != default.show(n) {
                    self.put_set(&mut out, "set", &shown);
                }
            }
        }
        out
    }

    /// `makemap`: the commands that make the mappings and abbreviations of the editor or of the current buffer (`local`), the ones
    /// that are `<script>` or have a `<SID>` left out. `None` is `E228`.
    fn make_map(&self, local: bool) -> Option<Vec<u8>> {
        let (maps, abbrs): (&MapTable, &MapTable) = if local {
            (&self.buf.maps, &self.buf.abbrs)
        } else {
            (&self.maps, &self.abbrs)
        };
        let mut out = Vec::new();
        let mut did_cpo = false;
        // `K_SPECIAL`, a line break or nothing at all make `<>` forms, which need 'cpo' at its Vim default.
        let special = |keys: &[MKey]| {
            keys.iter().any(|k| {
                k.code < 0
                    || k.mods != 0
                    || k.code == 10
                    || char::from_u32(k.code as u32).is_some_and(|c| {
                        c.len_utf8() > 1 && c.to_string().as_bytes().contains(&0x80)
                    })
            })
        };
        for (abbr, table) in [(false, maps), (true, abbrs)] {
            for mp in table.iter_all() {
                // (A Lua mapping, `K_LUA`, is skipped as one with `<SNR>`.)
                if mp.noremap == Remap::Script
                    || mp
                        .rhs
                        .iter()
                        .any(|k| matches!(k.code, K_SNR | super::mapping::K_LUA))
                {
                    continue;
                }
                // simplified map blocks are not created explicitly
                if mp.simplified {
                    continue;
                }
                let (letters, bang) = map_mode_chars(mp.mode)?;
                let cmd = if abbr {
                    "abbr"
                } else if bang {
                    "map!"
                } else {
                    "map"
                };
                for c1 in if letters.is_empty() {
                    vec![None]
                } else {
                    letters.chars().map(Some).collect()
                } {
                    if !did_cpo && (mp.rhs.is_empty() || special(&mp.rhs) || special(&mp.lhs)) {
                        did_cpo = true;
                        out.extend_from_slice(b"let s:cpo_save=&cpo\nset cpo&vim\n");
                    }
                    if let Some(c) = c1 {
                        out.push(c as u8);
                    }
                    if mp.noremap != Remap::Yes {
                        out.extend_from_slice(b"nore");
                    }
                    out.extend_from_slice(cmd.as_bytes());
                    if local {
                        out.extend_from_slice(b" <buffer>");
                    }
                    for (on, flag) in [
                        (mp.nowait, " <nowait>"),
                        (mp.silent, " <silent>"),
                        (mp.expr, " <expr>"),
                    ] {
                        if on {
                            out.extend_from_slice(flag.as_bytes());
                        }
                    }
                    out.push(b' ');
                    put_map_escstr(&mut out, &mp.lhs, 0);
                    out.push(b' ');
                    put_map_escstr(&mut out, &mp.rhs, 1);
                    out.push(b'\n');
                }
            }
        }
        if did_cpo {
            out.extend_from_slice(b"let &cpo=s:cpo_save\nunlet s:cpo_save\n");
        }
        Some(out)
    }

    /// `makeset` with `OPT_LOCAL`: the local value of every buffer-local and window-local option, in Neovim's order. With `local_only`
    /// (`:mkview`, or a session without "options") nothing else is written; otherwise a window-local option whose fresh value is
    /// not the default is set to it first. The options rim has are written from their values; the others as Neovim writes them for
    /// a fresh buffer (`viewopts.rs`).
    // shortcut: an option rim does not have is written with its default, and global-local options only for 'scrolloff', 'sidescrolloff'
    // and 'fillchars' (the others have no local value here), when rim has those options
    fn make_set(&mut self, local_only: bool) -> Vec<u8> {
        self.opts_in();
        let mut fresh = self.global_opts.clone();
        self.win.all_opts.store(&mut fresh, &self.global_opts);
        let default = super::options::Options::default();
        let mut out = Vec::new();
        for &(name, dflt) in VIEW_OPTIONS {
            if !local_only
                && is_window_local(name)
                && let Some(l) = long(name)
            {
                let shown = fresh.show(l);
                if shown != default.show(l) {
                    self.put_set(&mut out, "set", &shown);
                }
            }
            // A global-local option is written only when its local value is set.
            let local = match name {
                "scrolloff" => Some(self.win.opts.scrolloff.map(|n| n.to_string())),
                "sidescrolloff" => Some(self.win.opts.sidescrolloff.map(|n| n.to_string())),
                "scrolloffpad" => Some(self.win.opts.scrolloffpad.map(|n| n.to_string())),
                "fillchars" => {
                    Some(Some(self.win.opts.fillchars.clone()).filter(|f| !f.is_empty()))
                }
                "listchars" => {
                    Some(Some(self.win.opts.listchars.clone()).filter(|f| !f.is_empty()))
                }
                "statusline" => {
                    Some(Some(self.win.opts.statusline.clone()).filter(|f| !f.is_empty()))
                }
                "winbar" => Some(Some(self.win.opts.winbar.clone()).filter(|f| !f.is_empty())),
                n if super::options::GLOBAL_LOCAL.contains(&n) => Some(
                    self.buf
                        .opts
                        .gl_local(n)
                        .filter(|p| !p.is_empty())
                        .map(str::to_string),
                ),
                _ => None,
            };
            if dflt.is_empty() {
                if let Some(Some(v)) = local {
                    self.put_set(&mut out, "setlocal", &format!("{name}={v}"));
                }
                continue;
            }
            let Some(long) = long(name) else {
                out.extend_from_slice(dflt);
                continue;
            };
            let shown = self.buf.opts.show(long);
            match shown.split_once('=') {
                None => self.put_set(&mut out, "setlocal", &shown),
                Some((_, v)) => {
                    // 'filetype' and 'syntax' are set again only when the value is not right already (that reloads the files).
                    let wrap = matches!(name, "filetype" | "syntax");
                    if wrap {
                        out.extend_from_slice(format!("if &{name} != '{v}'\n").as_bytes());
                    }
                    self.put_set(&mut out, "setlocal", &shown);
                    if wrap {
                        out.extend_from_slice(b"endif\n");
                    }
                }
            }
        }
        out
    }

    /// `makefoldset`: the local fold options.
    fn make_fold_set(&self) -> Vec<u8> {
        let o = &self.win.opts.fold;
        let mut out = Vec::new();
        put_set_str(&mut out, "foldmethod", &o.method);
        put_set_str(&mut out, "foldexpr", &o.expr);
        put_set_str(&mut out, "foldmarker", &o.marker);
        put_set_str(&mut out, "foldignore", &o.ignore);
        out.extend_from_slice(
            format!(
                "setlocal foldlevel={}\nsetlocal foldminlines={}\nsetlocal foldnestmax={}\n",
                o.level, o.minlines, o.nestmax
            )
            .as_bytes(),
        );
        out.extend_from_slice(if o.enable {
            b"setlocal foldenable\n"
        } else {
            b"setlocal nofoldenable\n"
        });
        out
    }

    /// `ses_escape_fname`: `~` for the home directory, `/` for `\`, and what `:edit` would take for a pattern escaped.
    fn ses_escape_fname(&self, name: &str) -> String {
        let short = short_name(name, &std::env::var("HOME").unwrap_or_default()).replace('\\', "/");
        self.fname_escape(&short)
    }

    /// `ses_get_fname`: the short name when the directory is known at the time the session is sourced, else the full one.
    fn ses_get_fname(&self, ses: &Ses, b: &super::buffers::Buffer) -> String {
        let Some(path) = b.path.as_ref().map(|p| p.display().to_string()) else {
            return String::new();
        };
        // Don't do this for ":mkview", nor after ":lcd" (the current directory is not known then), nor with 'autochdir'.
        if ses.session
            && (ses.has("curdir") || ses.has("sesdir"))
            && !self.buf.opts.autochdir
            && !ses.did_lcd
        {
            b.path_name().unwrap_or(path)
        } else {
            path
        }
    }

    /// `ses_arglist`: the commands that restore an argument list.
    fn ses_arglist(&self, out: &mut Vec<u8>, cmd: &str, names: &[String], full: bool) {
        out.extend_from_slice(format!("{cmd}\n%argdel\n").as_bytes());
        for n in names {
            let n = if full {
                super::script::full_name(n, false)
            } else {
                n.clone()
            };
            out.extend_from_slice(format!("$argadd {}\n", self.ses_escape_fname(&n)).as_bytes());
        }
    }

    /// `put_view`: the commands that restore the view of the current window (`:mkview`, and each window of `:mksession`). `ses` has
    /// the flags ('viewoptions' or 'sessionoptions'), `tab_localdir`: the tab page has a local directory, `current_arg_idx`: the
    /// argument index of the window before (-1: unknown).
    fn put_view(
        &mut self,
        ses: &mut Ses,
        add_edit: bool,
        tab_localdir: bool,
        current_arg_idx: i64,
    ) -> Res<Vec<u8>> {
        let mut out: Vec<u8> = Vec::new();
        // Always restore the cursor position for ":mksession", for ":mkview" only when 'viewoptions' has "cursor".
        let mut do_cursor = ses.session || ses.has("cursor");

        // The argument list: the global one, or a local one written out.
        if self.win.alist == 0 {
            out.extend_from_slice(b"argglobal\n");
        } else {
            let names: Vec<String> = self.alist().iter().map(|a| self.alist_name(a)).collect();
            let full =
                !ses.session || !ses.has("curdir") || tab_localdir || self.win.localdir.is_some();
            self.ses_arglist(&mut out, "arglocal", &names, full);
        }

        // Only when part of a session: restore the argument index. Some arguments may have been deleted, check it is valid.
        let did_next = ses.session
            && self.win.arg_idx as i64 != current_arg_idx
            && self.win.arg_idx < self.alist().len();
        if did_next {
            out.extend_from_slice(format!("{}argu\n", self.win.arg_idx + 1).as_bytes());
        }

        // Edit the file. Skip this when ":next" already did it.
        if add_edit && (!did_next || self.win.arg_idx_invalid) {
            let has_path = self.buf.path.is_some();
            let fname_esc = self.ses_escape_fname(&self.ses_get_fname(ses, &self.buf));
            if self.buf.opts.buftype == "help" {
                // A help buffer needs some options: a new empty buffer with 'buftype' help, then `:help` reuses it.
                let t = self.win.tagstackidx;
                let curtag = if 0 < t && t <= self.win.tagstack.len() {
                    self.win.tagstack[t - 1].tagname.clone()
                } else {
                    String::new()
                };
                out.extend_from_slice(format!("enew | setl bt=help\nhelp {curtag}\n").as_bytes());
            } else if has_path && (!self.buf_nofilename() || self.buf.opts.buftype == "terminal") {
                out.extend_from_slice(
                    format!(
                        "if bufexists(fnamemodify(\"{fname_esc}\", \":p\")) | buffer {fname_esc} | else | edit {fname_esc} | endif\nif &buftype ==# 'terminal'\n  silent file {fname_esc}\nendif\n"
                    )
                    .as_bytes(),
                );
            } else {
                // No file in this buffer, just make it empty.
                out.extend_from_slice(b"enew\n");
                if has_path {
                    out.extend_from_slice(format!("file {fname_esc}\n").as_bytes());
                }
                do_cursor = false;
            }
        }

        // The alternate file, when the buffer is listed.
        if ses.session
            && let Some(alt) = self.win.alt.and_then(|a| self.buffer(a))
            && alt.path.is_some()
            && alt.listed
            && !(alt.opts.buftype == "terminal" && !ses.has("terminal"))
        {
            out.extend_from_slice(
                format!(
                    "balt {}\n",
                    self.ses_escape_fname(&self.ses_get_fname(ses, alt))
                )
                .as_bytes(),
            );
        }

        // Local options. Some folding options are always stored when "folds" is included, otherwise the folds would not be restored.
        if ses.has("options") || ses.has("localoptions") {
            // The local mappings and abbreviations.
            out.extend(self.make_map(true).ok_or("E228: makemap: Illegal mode")?);
            out.extend(self.make_set(!ses.session || !ses.has("options")));
        } else if ses.has("folds") {
            out.extend(self.make_fold_set());
        }

        // Save the folds when 'buftype' is empty and for help files.
        if ses.has("folds")
            && self.buf.path.is_some()
            && (self.buf.opts.buftype.is_empty() || self.buf.opts.buftype == "help")
        {
            out.extend_from_slice(self.put_folds().as_bytes());
        }

        // Set the cursor after creating folds, since that moves the cursor.
        if do_cursor {
            self.put_cursor(&mut out);
        }

        // The local directory, when the flags are not the view ones or "curdir" is in them.
        if let Some(dir) = self.win.localdir.clone()
            && (ses.session || ses.has("curdir"))
        {
            out.extend_from_slice(format!("lcd {}\n", self.ses_escape_fname(&dir)).as_bytes());
            ses.did_lcd = true;
        }
        Ok(out)
    }

    /// The `do_cursor` part of `put_view`: the cursor line in the file and relatively in the window, and its column.
    fn put_cursor(&mut self, out: &mut Vec<u8>) {
        // `w_virtcol` as it is, valid or not (`check_cursor_moved` does not run for `:mkview`).
        let virtcol = self.win.view.virtcol;
        let (lnum, top) = (self.win.line as i64 + 1, self.win.top as i64 + 1);
        let height = self.win.rows as i64;
        if height <= 0 {
            out.extend_from_slice(format!("let s:l = {lnum}\n").as_bytes());
        } else {
            out.extend_from_slice(
                format!(
                    "let s:l = {lnum} - (({} * winheight(0) + {}) / {height})\n",
                    lnum - top,
                    height / 2
                )
                .as_bytes(),
            );
        }
        out.extend_from_slice(format!("if s:l < 1 | let s:l = 1 | endif\nkeepjumps exe s:l\nnormal! zt\nkeepjumps {lnum}\n").as_bytes());
        // Restore the cursor column and the left offset when not wrapping.
        let curpos = |indent: &str, e: &Self| -> String {
            if e.win.want_col == usize::MAX {
                format!("{indent}normal! $\n")
            } else {
                format!("{indent}normal! 0{}|\n", virtcol + 1)
            }
        };
        if self.win.col == 0 {
            out.extend_from_slice(b"normal! 0\n");
        } else {
            let width = (self.win.text_w + self.gutter()) as i64;
            let (virtcol, leftcol) = (virtcol as i64, self.win.left as i64);
            if !self.win.opts.wrap && leftcol > 0 && width > 0 {
                out.extend_from_slice(
                    format!(
                        "let s:c = {} - (({} * winwidth(0) + {}) / {width})\nif s:c > 0\n  exe 'normal! ' . s:c . '|zs' . {} . '|'\nelse\n",
                        virtcol + 1,
                        virtcol - leftcol,
                        width / 2,
                        virtcol + 1
                    )
                    .as_bytes(),
                );
                out.extend_from_slice(curpos("  ", self).as_bytes());
                out.extend_from_slice(b"endif\n");
            } else {
                out.extend_from_slice(curpos("", self).as_bytes());
            }
        }
    }

    /// `bt_nofilename`.
    fn buf_nofilename(&self) -> bool {
        nofilename(&self.buf)
    }

    /// `get_view_file`: the view file of the current buffer, in 'viewdir'. `c` is the first char of the argument (none: the name ends at
    /// the `=`, as the NUL of `*s++ = c` ends the C string).
    fn view_file(&mut self, c: Option<char>) -> Res<String> {
        let Some(path) = self.buf.path.as_ref().map(|p| p.display().to_string()) else {
            return Err("E32: No file name".into());
        };
        let sname = short_name(&path, &std::env::var("HOME").unwrap_or_default());
        let mut out = self.global_opts.viewdir.clone();
        if !out.ends_with('/') {
            out.push('/');
        }
        for ch in sname.chars() {
            match ch {
                '=' => out.push_str("=="),
                '/' => out.push_str("=+"),
                _ => out.push(ch),
            }
        }
        out.push('=');
        if let Some(c) = c {
            out.push(c);
            out.push_str(".vim");
        }
        Ok(out)
    }

    /// `:loadview [nr]`.
    pub(super) fn loadview_cmd(&mut self, arg: &str) -> Res<()> {
        let name = self.view_file(arg.chars().next())?;
        self.source_name(&name).map(|_| ())
    }

    /// `:mkview [nr | file]` (`ex_mkrc`).
    pub(super) fn mkview_cmd(&mut self, bang: bool, arg: &str) -> Res<()> {
        self.mkrc(Mk::View, bang, arg)
    }

    /// `:mksession[!] [file]` (`ex_mkrc`).
    pub(super) fn mksession_cmd(&mut self, bang: bool, arg: &str) -> Res<()> {
        self.mkrc(Mk::Session, bang, arg)
    }

    /// `:mkexrc[!] [file]`.
    pub(super) fn mkexrc_cmd(&mut self, bang: bool, arg: &str) -> Res<()> {
        self.mkrc(Mk::Exrc, bang, arg)
    }

    /// `:mkvimrc[!] [file]`.
    pub(super) fn mkvimrc_cmd(&mut self, bang: bool, arg: &str) -> Res<()> {
        self.mkrc(Mk::Vimrc, bang, arg)
    }

    /// `ex_mkrc`.
    fn mkrc(&mut self, kind: Mk, bang: bool, arg: &str) -> Res<()> {
        let session = kind == Mk::Session;
        let view_session = session || kind == Mk::View;
        let mut using_vdir = false;
        let mut bang = bang;
        let fname = if kind == Mk::View
            && (arg.is_empty() || (arg.len() == 1 && arg.as_bytes()[0].is_ascii_digit()))
        {
            // ":mkview" or ":mkview 9": the file name is made with 'viewdir'.
            bang = true;
            using_vdir = true;
            self.view_file(arg.chars().next())?
        } else if !arg.is_empty() {
            arg.to_string()
        } else {
            match kind {
                Mk::Vimrc => ".nvimrc",
                Mk::Exrc => ".exrc",
                _ => "Session.vim",
            }
            .to_string()
        };

        // When using 'viewdir' the directory may have to be created.
        if using_vdir {
            let dir = self.global_opts.viewdir.clone();
            if let (false, Err(e)) = (Path::new(&dir).is_dir(), fs::create_dir(&dir)) {
                self.error(format!(
                    "E739: Cannot create directory {dir}: {}",
                    os_strerror(&e)
                ));
            }
        }

        // `open_exfile`
        let path = Path::new(&fname);
        if path.is_dir() {
            return Err(format!("E17: \"{fname}\" is a directory"));
        }
        if !bang && path.exists() {
            return Err(format!("E189: \"{fname}\" exists (add ! to override)"));
        }

        if session {
            let buf = self.buf.id;
            self.apply_autocmds(
                super::script::auevents::EVENT_SESSIONWRITEPRE,
                None,
                None,
                false,
                Some(buf),
            );
        }
        let mut ses = Ses {
            session,
            flags: if !view_session {
                String::new()
            } else if session {
                self.global_opts.sessionoptions.clone()
            } else {
                self.global_opts.viewoptions.clone()
            },
            did_lcd: false,
        };
        let mut out: Vec<u8> = Vec::new();
        let mut failed = false;
        if kind == Mk::Vimrc {
            out.extend_from_slice(b"version 6.0\n");
        }
        if session {
            out.extend_from_slice(b"let SessionLoad = 1\n");
        }
        // The global mappings and options, in a vimrc and at the start of a session with "options".
        if !view_session || (session && ses.has("options")) {
            match self.make_map(false) {
                Some(m) => {
                    out.extend(m);
                    out.extend(self.make_set_global(session && ses.has("skiprtp")));
                }
                None => failed = true,
            }
        }
        if !failed && view_session {
            out.extend_from_slice(b"let s:so_save = &g:so | let s:siso_save = &g:siso | setg so=0 siso=0 | setl so=-1 siso=-1\n");
            if session {
                // Change to the directory the names are made for: the session file's one or the global one.
                let dirnow = super::buffers::cwd().unwrap_or_default();
                let globaldir = self.globaldir.clone();
                let target = if dirnow.is_empty() {
                    None
                } else if ses.has("sesdir") {
                    // `vim_chdirfile`: the directory of the file (none for a name without one).
                    let dir = &fname[..fname.rfind('/').map_or(0, |i| i + 1)];
                    (!dir.is_empty()).then(|| dir.to_string())
                } else if ses.has("curdir") {
                    globaldir
                } else {
                    None
                };
                let moved = target.is_some_and(|t| std::env::set_current_dir(t).is_ok());
                if moved {
                    super::buffers::forget_cwd();
                    self.shorten_fnames();
                }
                match self.make_opens(&mut ses, &dirnow) {
                    Ok(o) => out.extend(o),
                    Err(_) => failed = true,
                }
                if moved {
                    if std::env::set_current_dir(&dirnow).is_err() {
                        self.error("E459: Cannot go back to previous directory");
                    }
                    super::buffers::forget_cwd();
                    self.shorten_fnames();
                }
            } else {
                out.extend(self.put_view(&mut ses, !using_vdir, false, -1)?);
            }
            out.extend_from_slice(b"let &g:so = s:so_save | let &g:siso = s:siso_save\n");
            if self.global_opts.hlsearch {
                out.extend_from_slice(b"set hlsearch\n");
            }
            if self.no_hlsearch() {
                out.extend_from_slice(b"nohlsearch\n");
            }
            // (Since Neovim 0.13 only `:mksession` fires `SessionLoadPost`.)
            if session {
                out.extend_from_slice(b"doautoall SessionLoadPost\nunlet SessionLoad\n");
            }
        }
        out.extend_from_slice(b"\" vim: set ft=vim :\n");

        let written = !failed && fs::write(path, out).is_ok();
        if written && session {
            // A successful session write: `v:this_session`.
            let full = super::script::full_name(&fname, false);
            self.set_vv("this_session", &full);
        }
        // `ex_mkrc` of `:mksession` ends with `SessionWritePost`, also after a write that failed.
        if session {
            let buf = self.buf.id;
            self.apply_autocmds(
                super::script::auevents::EVENT_SESSIONWRITEPOST,
                None,
                None,
                false,
                Some(buf),
            );
        }
        if !written {
            return Err(format!("E190: Cannot open \"{fname}\" for writing"));
        }
        Ok(())
    }

    /// `ses_do_win`: window `id` is stored in the session.
    fn ses_do_win(&self, ses: &Ses, id: usize) -> bool {
        let Some(w) = self.window_by_id(id) else {
            return false;
        };
        // Skip floating windows to avoid issues when restoring the session.
        if w.float.is_some() {
            return false;
        }
        let Some(b) = self.buffer(w.buf) else {
            return false;
        };
        let bt = b.opts.buftype.as_str();
        if b.path.is_none() || (bt != "terminal" && matches!(bt, "nofile" | "acwrite" | "prompt")) {
            return ses.has("blank");
        }
        if bt == "help" {
            return ses.has("help");
        }
        if bt == "terminal" {
            return ses.has("terminal");
        }
        true
    }

    /// `ses_do_frame`: the frame has a window stored in the session.
    fn ses_do_frame(&self, ses: &Ses, fr: &Split) -> bool {
        match fr {
            Split::Win(id) => self.ses_do_win(ses, *id),
            Split::Row(v) | Split::Col(v) => v.iter().any(|c| self.ses_do_frame(ses, &c.node)),
        }
    }

    /// `ses_win_rec`: the commands that create the windows of frame `fr`, split horizontally and vertically. After them the last
    /// window of the frame is the current one.
    fn ses_win_rec(&self, ses: &Ses, out: &mut Vec<u8>, fr: &Split) {
        let (kids, col) = match fr {
            Split::Win(_) => return,
            Split::Row(v) => (v, false),
            Split::Col(v) => (v, true),
        };
        let live: Vec<&Split> = kids
            .iter()
            .map(|c| &c.node)
            .filter(|n| self.ses_do_frame(ses, n))
            .collect();
        let count = live.len().saturating_sub(1);
        for _ in 0..count {
            // Make the window as big as possible so that there is lots of room to split.
            out.extend_from_slice(
                format!(
                    "wincmd _ | wincmd |\n{}",
                    if col { "split\n" } else { "vsplit\n" }
                )
                .as_bytes(),
            );
        }
        if count > 0 {
            out.extend_from_slice(
                format!("{count}wincmd {}\n", if col { 'k' } else { 'h' }).as_bytes(),
            );
        }
        for (i, n) in live.iter().enumerate() {
            self.ses_win_rec(ses, out, n);
            if i + 1 < live.len() {
                out.extend_from_slice(b"wincmd w\n");
            }
        }
    }

    /// `ses_winsizes`: the commands that restore the sizes of the windows, or just make them equal.
    fn ses_winsizes(&self, ses: &Ses, out: &mut Vec<u8>, restore_size: bool, wins: &[usize]) {
        if restore_size && ses.has("winsize") {
            let (rows, cols) = (self.term_rows as i64, self.cols as i64);
            let top = self.win_area(self.screen).h as i64;
            let mut n = 0;
            for &wp in wins {
                if !self.ses_do_win(ses, wp) {
                    continue;
                }
                n += 1;
                let Some((_, _, width, height)) = self.win_box(wp) else {
                    continue;
                };
                // `w_height` has the window bar.
                let height = height + self.above_of(wp).max(0) as usize;
                // Restore the height when not full height.
                if (height as i64 + self.below_of(wp) as i64) < top {
                    out.extend_from_slice(
                        format!(
                            "exe '{n}resize ' . ((&lines * {height} + {}) / {rows})\n",
                            rows / 2
                        )
                        .as_bytes(),
                    );
                }
                // Restore the width when not full width.
                if (width as i64) < cols {
                    out.extend_from_slice(
                        format!(
                            "exe 'vert {n}resize ' . ((&columns * {width} + {}) / {cols})\n",
                            cols / 2
                        )
                        .as_bytes(),
                    );
                }
            }
        } else {
            // Just equalize the window sizes.
            out.extend_from_slice(b"wincmd =\n");
        }
    }

    /// `makeopens`: the commands that restore the buffers, windows and tab pages of the session.
    fn make_opens(&mut self, ses: &mut Ses, dirnow: &str) -> Res<Vec<u8>> {
        let mut out: Vec<u8> = Vec::new();
        let only_save_windows = !ses.has("buffers");
        let tabpages = ses.has("tabpages");

        // Begin by setting v:this_session, and then the other variables a session keeps.
        out.extend_from_slice(
            b"let v:this_session=expand(\"<sfile>:p\")\ndoautoall SessionLoadPre\n",
        );
        if ses.has("globals") {
            out.extend(self.store_session_globals());
        }

        // Close all windows and tabs but one.
        out.extend_from_slice(b"silent only\n");
        if tabpages {
            out.extend_from_slice(b"silent tabonly\n");
        }

        // Now a :cd command to the session directory or the current directory.
        if ses.has("sesdir") {
            out.extend_from_slice(b"exe \"cd \" . escape(expand(\"<sfile>:p:h\"), ' ')\n");
        } else if ses.has("curdir") {
            let dir = self.globaldir.clone().unwrap_or_else(|| dirnow.to_string());
            out.extend_from_slice(format!("cd {}\n", self.ses_escape_fname(&dir)).as_bytes());
        }

        // If there is an empty, unnamed buffer it is wiped out later: remember the buffer number.
        out.extend_from_slice(b"if expand('%') == '' && !&modified && line('$') <= 1 && getline(1) == ''\n  let s:wipebuf = bufnr('%')\nendif\n");
        // Save 'shortmess' if not storing options.
        if !ses.has("options") {
            out.extend_from_slice(b"let s:shortmess_save = &shortmess\n");
        }
        out.extend_from_slice(b"set shortmess+=aoO\n");

        // Now save the current files, the current buffer first. Put all buffers into the buffer list, very early to keep their order.
        for b in self.all_buffers() {
            let help = b.opts.buftype == "help";
            let terminal = b.opts.buftype == "terminal";
            if !(only_save_windows && self.win_list_all_tabs_showing(b.id) == 0)
                && !(help && !ses.has("help"))
                && !(terminal && !ses.has("terminal"))
                && b.path.is_some()
                && b.listed
            {
                let lnum = b.wininfo.first().map_or(1, |w| w.lnum);
                out.extend_from_slice(
                    format!(
                        "badd +{lnum} {}\n",
                        self.ses_escape_fname(&self.ses_get_fname(ses, b))
                    )
                    .as_bytes(),
                );
            }
        }

        // The global argument list.
        let names: Vec<String> = self.arglist.iter().map(|a| self.alist_name(a)).collect();
        self.ses_arglist(&mut out, "argglobal", &names, !ses.has("curdir"));

        // Restore the buffer-local directories (`:bcd`) by one-shot `BufEnter` handlers: each is applied when its buffer is first
        // entered. Written as Neovim writes them, in Lua: `:lua` runs exactly this statement natively (`ex_lua_session`).
        if ses.has("curdir") {
            for b in self.all_buffers() {
                let Some(dir) = b.localdir.as_ref() else {
                    continue;
                };
                if b.path.is_none()
                    || !b.listed
                    || (only_save_windows && self.win_list_all_tabs_showing(b.id) == 0)
                    || (b.opts.buftype == "help" && !ses.has("help"))
                    || (b.opts.buftype == "terminal" && !ses.has("terminal"))
                {
                    continue;
                }
                out.extend_from_slice(
                    format!("lua vim.api.nvim_create_autocmd('BufEnter', {{ once = true, buffer = vim.fn.bufadd([==[{}]==]), callback = function() vim.cmd.bcd({{ [==[{dir}]==], magic = {{ file = false, bar = false }} }}) end }})\n", self.ses_get_fname(ses, b)).as_bytes(),
                );
                // The directory may change when a handler fires: file names are written whole from here on.
                ses.did_lcd = true;
            }
        }

        if ses.has("resize") {
            // Note: after the restore it is still checked that it worked.
            out.extend_from_slice(
                format!("set lines={} columns={}\n", self.term_rows, self.cols).as_bytes(),
            );
        }

        // With two or more tab pages and 'showtabline' 1 the tab pages line shows when the next tab is made, which resizes the windows
        // of the first tab: set 'showtabline' to 2 meanwhile.
        let restore_stal = self.global_opts.showtabline == 1 && self.tabs.len() > 1;
        if restore_stal {
            out.extend_from_slice(b"set stal=2\n");
        }

        if tabpages {
            // Make the tab pages first so later local options are not copied to the new tabs. `bufhidden=wipe` removes the empty
            // placeholder buffers once they are not needed.
            for i in 0..self.tabs.len() {
                if i + 1 < self.tabs.len() {
                    out.extend_from_slice(b"tabnew +setlocal\\ bufhidden=wipe\n");
                }
            }
            if self.tabs.len() > 1 {
                out.extend_from_slice(b"tabrewind\n");
            }
        }

        // Assume "tabpages" is in 'sessionoptions': if not only the current tab page is done.
        let orig = (self.cur_tab, self.win.id);
        let mut st = Opens {
            edited_win: None,
            cur_arg_idx: 0,
            next_arg_idx: 0,
            restore_size: true,
            restore_height_width: false,
        };
        let tabs: Vec<usize> = if tabpages {
            (0..self.tabs.len()).collect()
        } else {
            vec![self.cur_tab]
        };
        for i in tabs {
            let first = *self.tab_leaves(i).first().expect("a window");
            let mut body = |e: &mut Self| e.ses_tab(ses, i, tabpages && i != 0, orig, &mut st);
            let part = if i == self.cur_tab {
                body(self)
            } else {
                self.with_tab_window(i, first, body)
            }?;
            out.extend(part);
        }

        if tabpages {
            out.extend_from_slice(format!("tabnext {}\n", orig.0 + 1).as_bytes());
        }
        if restore_stal {
            out.extend_from_slice(b"set stal=1\n");
        }

        // Wipe out an empty unnamed buffer the session started in.
        out.extend_from_slice(
            b"if exists('s:wipebuf') && len(win_findbuf(s:wipebuf)) == 0 && getbufvar(s:wipebuf, '&buftype') isnot# 'terminal'\n  silent exe 'bwipe ' . s:wipebuf\nendif\nunlet! s:wipebuf\n",
        );
        // Re-apply 'winheight' and 'winwidth'.
        out.extend_from_slice(
            format!(
                "set winheight={} winwidth={}\n",
                self.global_opts.winheight, self.global_opts.winwidth
            )
            .as_bytes(),
        );
        // Restore 'shortmess'.
        if ses.has("options") {
            out.extend_from_slice(
                format!("set shortmess={}\n", self.global_opts.shortmess).as_bytes(),
            );
        } else {
            out.extend_from_slice(b"let &shortmess = s:shortmess_save\n");
        }
        if st.restore_height_width {
            out.extend_from_slice(
                b"let &winminheight = s:save_winminheight\nlet &winminwidth = s:save_winminwidth\n",
            );
        }
        // Lastly, execute the x.vim file if it exists.
        out.extend_from_slice(b"let s:sx = expand(\"<sfile>:p:r\").\"x.vim\"\nif filereadable(s:sx)\n  exe \"source \" . fnameescape(s:sx)\nendif\n");
        Ok(out)
    }

    /// The windows of the layout of tab page `i`.
    fn tab_leaves(&self, i: usize) -> Vec<usize> {
        let mut ids = Vec::new();
        if i == self.cur_tab {
            self.split.leaves(&mut ids)
        } else {
            self.tabs[i].split.leaves(&mut ids)
        }
        ids
    }

    /// The body of the loop over the tab pages of `makeopens`, with tab page `i` current. `need_tabnext`: a `:tabnext` goes before
    /// the first command that needs the tab page; `orig` is the current tab page and window of the editor.
    fn ses_tab(
        &mut self,
        ses: &mut Ses,
        i: usize,
        mut need_tabnext: bool,
        orig: (usize, usize),
        st: &mut Opens,
    ) -> Res<Vec<u8>> {
        let mut out: Vec<u8> = Vec::new();
        let _ = i;
        let wins = self.win_list();

        // Restore the tab-local working directory before the windows and buffers, so that the win-local / buf-local dir can override
        // the tab-local dir.
        if ses.has("curdir")
            && let Some(dir) = self.tp_localdir.clone()
        {
            if need_tabnext {
                out.extend_from_slice(b"tabnext\n");
            }
            need_tabnext = false;
            out.extend_from_slice(format!("tcd {}\n", self.ses_escape_fname(&dir)).as_bytes());
            ses.did_lcd = true;
        }

        // Before creating the window layout, try loading one file. If this is aborted there is no number of useless windows.
        for &wp in &wins {
            let b = self.buffer(self.win_buf(wp)).expect("a buffer");
            if self.ses_do_win(ses, wp)
                && b.path.is_some()
                && b.opts.buftype != "help"
                && !nofilename(b)
            {
                if need_tabnext {
                    out.extend_from_slice(b"tabnext\n");
                }
                need_tabnext = false;
                out.extend_from_slice(
                    format!(
                        "edit {}\n",
                        self.ses_escape_fname(&self.ses_get_fname(ses, b))
                    )
                    .as_bytes(),
                );
                if !self.window_by_id(wp).is_some_and(|w| w.arg_idx_invalid) {
                    st.edited_win = Some(wp);
                }
                break;
            }
        }
        // If no file got edited create an empty tab page.
        if need_tabnext {
            out.extend_from_slice(b"tabnext\n");
        }

        if !matches!(self.split, Split::Win(_)) {
            // Save the current window layout.
            out.extend_from_slice(b"let s:save_splitbelow = &splitbelow\nlet s:save_splitright = &splitright\nset splitbelow splitright\n");
            let split = self.split.clone();
            self.ses_win_rec(ses, &mut out, &split);
            out.extend_from_slice(
                b"let &splitbelow = s:save_splitbelow\nlet &splitright = s:save_splitright\n",
            );
        }

        // Check if the window sizes can be restored (no windows omitted). Remember the number of the current window after restoring.
        // (Since Neovim 0.13 this is per tab page.)
        st.restore_size = true;
        let (mut nr, mut cnr) = (0, 1);
        for &wp in &wins {
            if self.ses_do_win(ses, wp) {
                nr += 1;
            } else if !self.is_float(wp) {
                st.restore_size = false;
            }
            if orig.0 == self.cur_tab && orig.1 == wp {
                cnr = nr;
            }
        }

        if wins.len() > 1 {
            // Go to the first window.
            out.extend_from_slice(b"wincmd t\n");
            // If more than one window, see if the sizes can be restored: first set 'winheight' and 'winwidth' to 1 to avoid the windows
            // being resized when moving between windows. 'winminheight' and 'winminwidth' too, or it fails with a big 'winheight'.
            if !st.restore_height_width {
                out.extend_from_slice(b"let s:save_winminheight = &winminheight\nlet s:save_winminwidth = &winminwidth\n");
            }
            out.extend_from_slice(
                b"set winminheight=0\nset winheight=1\nset winminwidth=0\nset winwidth=1\n",
            );
            st.restore_height_width = true;
        }
        if nr > 1 {
            self.ses_winsizes(ses, &mut out, st.restore_size, &wins);
        }

        // Restore the view of the windows (options, file, cursor, etc.).
        let tab_localdir = self.tp_localdir.is_some();
        for &wp in &wins {
            if !self.ses_do_win(ses, wp) {
                continue;
            }
            let (add_edit, cur_arg_idx) = (Some(wp) != st.edited_win, st.cur_arg_idx);
            out.extend(
                self.with_window(wp, |e| e.put_view(ses, add_edit, tab_localdir, cur_arg_idx))?,
            );
            if nr > 1 {
                out.extend_from_slice(b"wincmd w\n");
            }
            st.next_arg_idx = self.window_by_id(wp).map_or(0, |w| w.arg_idx as i64);
        }

        // The argument index in the first tab page is zero, it has to be set in each window. For further tab pages it is the window
        // where `:tabedit` is done.
        st.cur_arg_idx = st.next_arg_idx;

        // Restore the cursor to the current window if it is not the first one.
        if cnr > 1 {
            out.extend_from_slice(format!("{cnr}wincmd w\n").as_bytes());
        }
        // Restore the window sizes again after jumping around, because the current window has a minimum size while others may not.
        if nr > 1 {
            self.ses_winsizes(ses, &mut out, st.restore_size, &wins);
        }
        Ok(out)
    }

    /// `store_session_globals`: `let` commands for the global variables with an upper case first letter and a lower case one later.
    fn store_session_globals(&mut self) -> Vec<u8> {
        let mut out = Vec::new();
        let names: Vec<String> = self.vars.borrow().keys().map(|s| s.to_string()).collect();
        for name in names {
            let b = name.as_bytes();
            if !(b[0].is_ascii_uppercase() && b[1..].iter().any(u8::is_ascii_lowercase)) {
                continue;
            }
            let Some(v) = self.vars.borrow().get(&name).cloned() else {
                continue;
            };
            match v {
                Value::Int(_) | Value::Str(_) => {
                    // Escape special characters with a backslash, a LF and a CR become `\n` and `\r`.
                    let s = self.tv_str(&v);
                    let mut p = String::new();
                    for c in s.chars() {
                        match c {
                            '\\' | '"' => p.extend(['\\', c]),
                            '\n' => p.push_str("\\n"),
                            '\r' => p.push_str("\\r"),
                            _ => p.push(c),
                        }
                    }
                    let q = if matches!(v, Value::Str(_)) { '"' } else { ' ' };
                    out.extend_from_slice(format!("let {name} = {q}{p}{q}\n").as_bytes());
                }
                Value::Float(f) => {
                    let (sign, f) = if f < 0.0 { ('-', -f) } else { (' ', f) };
                    out.extend_from_slice(format!("let {name} = {sign}{f:.6}\n").as_bytes());
                }
                _ => {}
            }
        }
        out
    }

    /// `no_hlsearch`: `:nohlsearch` ran and no pattern was stored since (`save_re_pat`) nor 'hlsearch' set.
    fn no_hlsearch(&self) -> bool {
        self.noh_done
    }

    /// A search pattern is stored: `save_re_pat` turns the highlighting on again.
    pub(super) fn set_last_search(&mut self, s: Option<super::search::Search>) {
        self.last_search = s.clone();
        if let Some(mut s) = s {
            // `save_re_pat`: the timestamp, the magic and the smartcase state as the pattern was saved.
            s.timestamp = super::undo::now();
            s.magic = true;
            s.additional = Default::default();
            self.search_pat = Some(s);
        }
        self.last_sub_used = false;
        // `save_re_pat`.
        self.set_no_hlsearch(false);
    }

    /// `save_re_pat(RE_SUBST)`: the last substitute pattern, also the last used one (`last_idx` 1).
    pub(super) fn set_sub_search(&mut self, s: super::search::Search) {
        let mut p = s.clone();
        p.timestamp = super::undo::now();
        p.magic = true;
        p.additional = Default::default();
        self.last_search = Some(p.clone());
        self.sub_pat = Some(p);
        self.last_sub_used = true;
        self.set_no_hlsearch(false);
    }

    /// `do_autocmd_focusgained`: the terminal window got or lost the focus.
    pub fn focus(&mut self, gained: bool) {
        let buf = self.buf.id;
        let event = if gained {
            super::script::auevents::EVENT_FOCUSGAINED
        } else {
            super::script::auevents::EVENT_FOCUSLOST
        };
        self.apply_autocmds(event, None, None, false, Some(buf));
        // When activated: Check if any file was modified outside of Vim. Only do this when not done within the last two seconds as:
        // 1. Some filesystems have modification time granularity in seconds. Fat32 has a granularity of 2 seconds.
        // 2. We could get multiple notifications in a row.
        if gained
            && self
                .ts
                .focus_checked
                .is_none_or(|t| t.elapsed() > std::time::Duration::from_secs(2))
        {
            self.check_timestamps(true);
            self.ts.focus_checked = Some(std::time::Instant::now());
        }
    }
}
