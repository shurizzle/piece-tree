//! 'keymap' (`digraph.c`: `keymap_init`, `ex_loadkeymap`, `keymap_unload`, `get_keymap_str`): the file `keymap/{name}.vim` of the runtime
//! is sourced and its `:loadkeymap` makes the `:lmap` mappings of the buffer; `b:keymap_name` names it on the status line and in the
//! mode message. The keymaps of Neovim's runtime that are UTF-8 are carried (`keymaps.rs`, `tools/keymaps.py`).

use super::mapping::{LANGMAP, MapKind};
use super::script::Value;
use super::{Editor, keymaps};

/// The keymaps rim carries, written once to a directory of the temporary one (`vim_gettempdir`): they are sourced as files.
fn bundled_dir() -> Option<std::path::PathBuf> {
    static DIR: std::sync::OnceLock<Option<std::path::PathBuf>> = std::sync::OnceLock::new();
    DIR.get_or_init(|| {
        let dir = std::path::PathBuf::from(super::script::sysfuncs::vim_gettempdir()?)
            .join("runtime")
            .join("keymap");
        std::fs::create_dir_all(&dir).ok()?;
        for (n, t) in keymaps::KEYMAPS {
            std::fs::write(dir.join(format!("{n}.vim")), t).ok()?;
        }
        Some(dir)
    })
    .clone()
    .filter(|d| d.is_dir())
}

/// Longest `from` and `to` together (`KMAP_LLEN`).
const KMAP_LLEN: usize = 200;

impl Editor {
    /// `keymap_unload`: the `:lmap`s of the keymap go.
    pub(super) fn keymap_unload(&mut self) {
        if !self.buf.kmap_loaded {
            return;
        }
        // ('cpoptions' is "C": a backslash makes the char after it plain.)
        let cpo = std::mem::replace(&mut self.buf.opts.cpoptions, "C".to_string());
        for from in std::mem::take(&mut self.buf.kmap_from) {
            self.do_map_quiet(MapKind::Unmap, &format!("<buffer> {from}"), LANGMAP);
        }
        self.buf.opts.cpoptions = cpo;
        self.buf.kmap_loaded = false;
    }

    /// `:loadkeymap`: the lines that follow, up to the end of the sourced file, are `from to` pairs.
    pub(super) fn ex_loadkeymap(&mut self) {
        if !self.ea_getline_is_source() {
            return self.error("E105: Using :loadkeymap not in a sourced file".to_string());
        }
        self.keymap_unload();
        let mut pairs: Vec<(String, String)> = Vec::new();
        // ('cpoptions' is "C" here: no line continuation.)
        while let Some(line) = self.ea_getline(false) {
            let p = line.trim_start_matches([' ', '\t']);
            if p.is_empty() || p.starts_with('"') {
                continue;
            }
            let white = |c: char| c == ' ' || c == '\t';
            let (from, rest) = p.split_at(p.find(white).unwrap_or(p.len()));
            let rest = rest.trim_start_matches(white);
            let to = &rest[..rest.find(white).unwrap_or(rest.len())];
            if from.len() + to.len() >= KMAP_LLEN || from.is_empty() || to.is_empty() {
                if to.is_empty() {
                    self.error("E791: Empty keymap entry".to_string());
                }
                continue;
            }
            pairs.push((from.to_string(), to.to_string()));
        }
        let cpo = std::mem::replace(&mut self.buf.opts.cpoptions, "C".to_string());
        for (from, to) in &pairs {
            self.do_map(
                MapKind::Map,
                &format!("<buffer> {from} {to}"),
                LANGMAP,
                false,
            );
        }
        self.buf.opts.cpoptions = cpo;
        self.buf.kmap_from = pairs.into_iter().map(|(f, _)| f).collect();
        self.buf.kmap_loaded = true;
    }

    /// `keymap_init`: sources the keymap `'keymap'` names; none clears the mappings.
    pub(super) fn keymap_init(&mut self) -> Result<(), &'static str> {
        let name = self.buf.opts.keymap.clone();
        if name.is_empty() {
            self.keymap_unload();
            self.buf.vars.borrow_mut().remove("keymap_name");
            return Ok(());
        }
        // `keymap/{name}_utf-8.vim` first, then `keymap/{name}.vim`, in 'runtimepath', then in the runtime rim carries.
        let encoded = format!("{name}_utf-8");
        for stem in [encoded.as_str(), name.as_str()] {
            if let Some((file, text)) = self.find_keymap(stem) {
                self.source_string(&file, &text);
                return Ok(());
            }
        }
        Err("E544: Keymap file not found")
    }

    /// The text of `keymap/{stem}.vim` of the first directory of 'runtimepath' (then the directory of the configuration) that has it, else
    /// the one rim carries; a file that only sources another one of the directory is followed.
    fn find_keymap(&self, stem: &str) -> Option<(String, String)> {
        let dirs = self
            .buf
            .opts
            .runtimepath
            .split(',')
            .filter(|d| !d.is_empty())
            .map(std::path::PathBuf::from)
            .chain(self.runtime.clone());
        for d in dirs {
            let path = d.join("keymap").join(format!("{stem}.vim"));
            if let Ok(text) = std::fs::read_to_string(&path) {
                return Some((path.display().to_string(), text));
            }
        }
        // The ones rim carries are files in a directory of its own: they `source <sfile>:p:h/other.vim` one another.
        keymaps::KEYMAPS.iter().find(|(n, _)| *n == stem)?;
        let path = bundled_dir()?.join(format!("{stem}.vim"));
        Some((
            path.display().to_string(),
            std::fs::read_to_string(&path).ok()?,
        ))
    }

    /// `did_set_keymap`: the keymap is loaded, and `'iminsert'` and `'imsearch'` follow it. An error leaves the old value.
    pub(super) fn did_set_keymap(&mut self) {
        // `:setglobal` leaves the buffer as it is: the global value is the one of the buffers to come (`KEYMAP_INIT`).
        if self.set_scope == super::options::Scope::Global {
            return;
        }
        let (old, new) = (self.buf.kmap_name.clone(), self.buf.opts.keymap.clone());
        let valid = new
            .bytes()
            .all(|b| b.is_ascii_alphanumeric() || matches!(b, b'.' | b'-' | b'_'));
        let res = if valid {
            self.keymap_init()
        } else {
            Err("E474: Invalid argument")
        };
        if let Err(e) = res {
            self.buf.opts.keymap = old;
            // The message ends with the argument that failed (`do_set`).
            let word = self
                .set_arg
                .split_whitespace()
                .rev()
                .find(|w| w.starts_with("kmp=") || w.starts_with("keymap="))
                .map(|w| format!(": {w}"))
                .unwrap_or_default();
            return self.error(format!("{e}{word}"));
        }
        self.buf.kmap_name = new.clone();
        let o = &mut self.buf.opts;
        if new.is_empty() {
            // Cleared: may reset 'iminsert' and 'imsearch'.
            if o.iminsert == 1 {
                o.iminsert = 0;
            }
            if o.imsearch == 1 {
                o.imsearch = -1;
            }
        } else {
            o.iminsert = 1;
            if o.imsearch != -1 {
                o.imsearch = 1;
            }
        }
        self.global_opts.iminsert = self.buf.opts.iminsert;
        self.global_opts.imsearch = self.buf.opts.imsearch;
    }

    /// `did_set_arabic`: with 'arabic' on (and 'termbidi' off) the window is 'rightleft' and 'arabicshape' is on; 'delcombine' is set and
    /// the buffer gets the keymap `arabic`. Off, 'rightleft' goes with it and the language mappings are not used.
    pub(super) fn did_set_arabic(&mut self) {
        let (on, tbidi) = (self.win.opts.arabic, self.buf.opts.termbidi);
        if on {
            if !tbidi {
                self.win.opts.rightleft = true;
                self.buf.opts.rightleft = true;
                (self.buf.opts.arabicshape, self.global_opts.arabicshape) = (true, true);
            }
            (self.buf.opts.delcombine, self.global_opts.delcombine) = (true, true);
            // Force-set the keymap for Arabic (`OPT_LOCAL`).
            self.buf.opts.keymap = "arabic".to_string();
            self.did_set_keymap();
        } else {
            if !tbidi {
                self.win.opts.rightleft = false;
                self.buf.opts.rightleft = false;
            }
            // Back to the default keymap.
            self.buf.opts.iminsert = 0;
            self.buf.opts.imsearch = -1;
            (self.global_opts.iminsert, self.global_opts.imsearch) = (0, -1);
        }
        self.changed_window_setting();
    }

    /// `del_bytes` with 'delcombine': deleting the bytes `r` (in one line, at most one cluster) takes only the last of the chars that compose
    /// the cluster; none when the option is off or the cluster has no char that composes.
    pub(super) fn delcombine(&self, r: std::ops::Range<usize>) -> Option<std::ops::Range<usize>> {
        if !self.buf.opts.delcombine || r.is_empty() {
            return None;
        }
        let text = self.buf.doc.text();
        let l = text.offset_to_line(r.start);
        let lo = text.line_to_offset(l);
        let line = text.line(l);
        let a = r.start - lo;
        if a >= line.len() {
            return None;
        }
        let e = super::graphemes::next(&line, a);
        if r.end - lo > e || a >= e {
            return None;
        }
        // The last char of the cluster, when it is not the first.
        let last = line[a..e]
            .char_indices()
            .last()
            .map(|(i, _)| a + i)
            .filter(|&i| i > a)?;
        Some(lo + last..lo + e)
    }

    /// `get_keymap_str`: what the mode message and the status line show for the language mappings: `b:keymap_name`, else the keymap
    /// when it is loaded, else `lang`; nothing unless the buffer uses them.
    pub(super) fn keymap_label(&self) -> Option<String> {
        if self.buf.opts.iminsert != 1 {
            return None;
        }
        let named = self
            .buf
            .vars
            .borrow()
            .get("keymap_name")
            .and_then(|v| {
                if let Value::Str(s) = v {
                    Some(s.to_string())
                } else {
                    None
                }
            })
            .filter(|s| !s.is_empty());
        Some(named.unwrap_or_else(|| {
            if self.buf.kmap_loaded {
                self.buf.opts.keymap.clone()
            } else {
                "lang".to_string()
            }
        }))
    }
}
