//! Key mappings: the table and the `:map` family, a port of `mapping.c` (`do_map`, `showmap`, `map_clear_mode`,
//! `replace_termcodes`). A mapping is kept as Neovim keeps it, in 256 lists by the first byte of its left side
//! (`MAP_HASH`), a new one at the head of its list, so a listing comes out in the same order. What differs: a key is
//! a `MKey` (a number of Neovim's key table plus the modifiers that stay), not the bytes of a string.
//! Where the keys are taken from the typeahead is `getchar.rs`.

use super::script::{parse_key_name, special_key_name_mods};
use super::{Editor, Mode};

// The bits of `MODE_*` (`mode_bits` of `maparg()`).
pub(super) const NORMAL: u16 = 0x01;
pub(super) const VISUAL: u16 = 0x02;
pub(super) const OP_PENDING: u16 = 0x04;
pub(super) const CMDLINE: u16 = 0x08;
pub(super) const INSERT: u16 = 0x10;
pub(super) const LANGMAP: u16 = 0x20;
pub(super) const SELECT: u16 = 0x40;
pub(super) const TERMINAL: u16 = 0x80;

/// The modes of `:map` (`nvo`, with Select), `:map!` and `:vmap`.
pub(super) const MODE_MAP: u16 = NORMAL | VISUAL | SELECT | OP_PENDING;
pub(super) const MODE_MAP_BANG: u16 = INSERT | CMDLINE;

/// `MAXMAPLEN`: the longest left side, in bytes.
const MAXMAPLEN: usize = 50;

/// Keys that are no key of the terminal: `K_SNR`, `K_PLUG`, `K_IGNORE`, `K_COMMAND`.
pub(super) const K_SNR: i32 = -21245;
pub(super) const K_PLUG: i32 = -21501;
pub(super) const K_IGNORE: i32 = -13821;
pub(super) const K_COMMAND: i32 = -26877;
/// `K_LUA`: the callback of a mapping made by Lua (`<Lua N>`); rim's are native, `mods` says which.
pub(super) const K_LUA: i32 = -26621;
/// The `mods` of `K_LUA` for the `*` and `#` of `defaults.lua` (`_visual_search`); 0 to 3 are Ex mode's.
pub(super) const LUA_VISUAL_STAR: u32 = 4;
const LUA_VISUAL_HASH: u32 = 5;
/// `SID_LUA` (-8) in `m_script_ctx`: a mapping made by Lua (`vim.keymap.set` of `defaults.lua`).
pub(super) const SID_LUA: usize = usize::MAX - 7;

/// A key: a char, or the negative number of a key of its own (`K_UP`), and the modifiers in front of it that are not
/// part of it (`<M-a>`, `<C-A>` before it is simplified).
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub(super) struct MKey {
    pub code: i32,
    pub mods: u32,
}

/// `get_map_mode` with no `!`: the first char of a mode string (`maparg()`, `mapset()`); anything else is `nvo`.
pub(super) fn mode_of_char(which: &str) -> u16 {
    match which.chars().next() {
        Some('i') => INSERT,
        Some('l') => LANGMAP,
        Some('c') => CMDLINE,
        Some('n') if !which.starts_with("no") => NORMAL,
        Some('v') => VISUAL | SELECT,
        Some('x') => VISUAL,
        Some('s') => SELECT,
        Some('o') => OP_PENDING,
        Some('t') => TERMINAL,
        _ => MODE_MAP,
    }
}

impl MKey {
    pub(super) fn ch(c: char) -> Self {
        Self {
            code: c as i32,
            mods: 0,
        }
    }

    /// The first byte of the key as Neovim stores it: what `MAP_HASH` takes.
    fn first_byte(self) -> u8 {
        if self.code < 0 || self.mods != 0 {
            return 0x80;
        }
        let mut b = [0; 4];
        char::from_u32(self.code as u32).map_or(0x80, |c| c.encode_utf8(&mut b).as_bytes()[0])
    }

    /// Bytes in Neovim's string: three for a key of its own and for the modifiers.
    pub(super) fn byte_len(self) -> usize {
        let base = if self.code < 0 {
            3
        } else {
            char::from_u32(self.code as u32).map_or(1, char::len_utf8)
        };
        base + if self.mods != 0 { 3 } else { 0 }
    }

    /// `str2special` of one key.
    pub(super) fn display(self, replace_spaces: bool, replace_lt: bool) -> String {
        if self.code >= 0 && self.mods == 0 {
            let c = char::from_u32(self.code as u32).unwrap_or('\u{fffd}');
            return match c {
                ' ' if replace_spaces => "<Space>".into(),
                '<' if replace_lt => "<lt>".into(),
                '\x7f' => "^?".into(),
                c if (c as u32) < 0x20 => special_key_name_mods(self.code, 0),
                c => c.to_string(),
            };
        }
        special_key_name_mods(self.code, self.mods)
    }
}

pub(super) type Keys = Vec<MKey>;

/// `msg_outtrans_special`: a space at the start or the end is `<Space>` (`from`: every one is).
pub(super) fn display_keys(keys: &[MKey], from: bool) -> String {
    let space = MKey::ch(' ');
    keys.iter()
        .enumerate()
        .map(|(i, k)| {
            if *k == space && (i == 0 || i + 1 == keys.len()) {
                "<Space>".into()
            } else {
                k.display(from, false)
            }
        })
        .collect()
}

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub(super) enum Remap {
    Yes,
    None,
    Script,
}

/// `mapblock_T`.
#[derive(Clone, Debug)]
pub(super) struct MapBlock {
    pub lhs: Keys,
    pub rhs: Keys,
    pub mode: u16,
    pub noremap: Remap,
    pub nowait: bool,
    pub expr: bool,
    /// `<silent>`: the command line a mapping types is not drawn (`TKey::silent`, `cmd_silent`).
    pub silent: bool,
    /// The right side as it was typed (`m_orig_str`), what `maparg()` gives as `rhs`.
    pub orig_rhs: String,
    /// The left side of the hidden twin (`lhsrawalt`).
    pub alt: Option<Keys>,
    /// The abbreviation table (`:abbreviate`), not the one of mappings.
    pub abbr: bool,
    /// The text a mapping made by a plugin or by the defaults gives for itself (`desc`).
    pub desc: Option<String>,
    /// `m_simplified`: the twin of an unsimplified left side, which a listing leaves out.
    pub simplified: bool,
    /// `m_script_ctx`: the script and line it was defined in.
    pub sid: usize,
    pub lnum: usize,
}

/// The mappings of the editor or of one buffer: `maphash[256]`.
#[derive(Default, Debug)]
pub(super) struct MapTable {
    /// Each list has its head last, so a push is `mp->m_next = *head`.
    lists: Vec<Vec<MapBlock>>,
    /// How many mappings there are: every key asks whether there is any.
    n: usize,
    /// One list for all, as `first_abbr` of Neovim: the table of abbreviations.
    flat: bool,
}

/// `MAP_HASH`: Insert, Command-line and language modes hash on the other half.
fn hash(mode: u16, c1: u8) -> usize {
    usize::from(
        if mode & (NORMAL | VISUAL | SELECT | OP_PENDING | TERMINAL) != 0 {
            c1
        } else {
            c1 ^ 0x80
        },
    )
}

impl MapTable {
    /// The table of abbreviations: one list.
    pub(super) fn flat() -> Self {
        Self {
            flat: true,
            ..Self::default()
        }
    }

    /// The list a left side that starts with `first` goes in.
    fn slot(&self, mode: u16, first: MKey) -> usize {
        if self.flat {
            0
        } else {
            hash(mode, first.first_byte())
        }
    }

    pub(super) fn is_empty(&self) -> bool {
        self.n == 0
    }

    fn recount(&mut self) {
        self.n = self.lists.iter().map(Vec::len).sum();
    }

    /// The list a left side starting with `c1` belongs to, made when it is first needed.
    fn list_mut(&mut self, h: usize) -> &mut Vec<MapBlock> {
        if self.lists.is_empty() {
            self.lists.resize_with(256, Vec::new);
        }
        &mut self.lists[h]
    }

    /// The mappings in the order of a listing: list by list, the newest first.
    fn iter(&self) -> impl Iterator<Item = &MapBlock> {
        self.lists.iter().flat_map(|l| l.iter().rev())
    }

    /// Every block, the twins too, in the order of a listing.
    pub(super) fn iter_all(&self) -> impl Iterator<Item = &MapBlock> {
        self.iter()
    }

    /// The mappings in the order of a listing, the twins of simplified keys left out (what `maplist()` gives).
    pub(super) fn visible(&self) -> impl Iterator<Item = &MapBlock> {
        self.iter().filter(|mp| !mp.simplified)
    }

    /// `check_map`: the first mapping of these modes whose left side is `keys` (`exact`) or starts the way it does, the other
    /// way round too (`mapcheck()`).
    pub(super) fn check(&self, mode: u16, keys: &[MKey], exact: bool) -> Option<&MapBlock> {
        self.visible().find(|mp| {
            mp.mode & mode != 0
                && if exact {
                    mp.lhs == keys
                } else {
                    mp.lhs.starts_with(keys) || keys.starts_with(&mp.lhs)
                }
        })
    }

    /// The mappings that can take a key at the start of the keys: the list its first byte makes, the newest first.
    pub(super) fn bucket(&self, mode: u16, first: MKey) -> impl Iterator<Item = &MapBlock> {
        self.lists
            .get(self.slot(mode, first))
            .into_iter()
            .flat_map(|l| l.iter().rev())
    }

    /// `map_clear_mode`: the mode is taken from every mapping, and the ones left with none go.
    fn clear_mode(&mut self, mode: u16) {
        for l in &mut self.lists {
            for mp in l.iter_mut() {
                mp.mode &= !mode;
            }
            l.retain(|mp| mp.mode != 0);
        }
        self.recount();
    }

    /// The part of `do_map` that adds a mapping: the same left side in these modes loses them, and one left with
    /// none is the place of the new one. `Err` is `<unique>` finding one.
    pub(super) fn define(&mut self, mode: u16, new: MapBlock, unique: bool) -> Result<(), ()> {
        let h = self.slot(mode, new.lhs[0]);
        let list = self.list_mut(h);
        // The twin of a simplified left side never replaces a mapping that was made by hand, nor is it refused for it.
        if new.simplified
            && list
                .iter()
                .any(|mp| mp.mode & mode != 0 && mp.lhs == new.lhs && !mp.simplified)
        {
            return Ok(());
        }
        let mut did_it = false;
        let mut i = list.len();
        while i > 0 {
            i -= 1;
            if list[i].mode & mode == 0 {
                continue;
            }
            let n = list[i].lhs.len().min(new.lhs.len());
            // A longer or shorter left side that starts the same is another mapping.
            if list[i].lhs[..n] != new.lhs[..n] || list[i].lhs.len() != new.lhs.len() {
                continue;
            }
            if unique {
                return Err(());
            }
            list[i].mode &= !mode;
            if list[i].mode == 0 && !did_it {
                list[i] = MapBlock {
                    mode,
                    ..new.clone()
                };
                did_it = true;
            } else if list[i].mode == 0 {
                list.remove(i);
            }
        }
        if !did_it {
            list.push(MapBlock { mode, ..new });
        }
        self.recount();
        Ok(())
    }

    /// The part of `do_map` for `:unmap`: the keys are a left side, or else a right side (`:unmap b` takes away `:map a b`);
    /// false when nothing had them.
    fn remove(&mut self, mode: u16, keys: &[MKey], by_rhs: bool) -> bool {
        self.remove_kind(mode, keys, by_rhs, false)
    }

    /// `remove`; `twin` takes away only a simplified one (the round of `do_map` for the simplified keys does not unmap the others).
    fn remove_kind(&mut self, mode: u16, keys: &[MKey], by_rhs: bool, twin: bool) -> bool {
        let mut did_it = false;
        let h = self.slot(mode, keys[0]);
        if let Some(list) = self.lists.get_mut(h) {
            for mp in list.iter_mut() {
                if mp.mode & mode != 0 && mp.lhs == keys && (!twin || mp.simplified) {
                    mp.mode &= !mode;
                    did_it = true;
                }
            }
            list.retain(|mp| mp.mode != 0);
        }
        if !did_it && by_rhs {
            for list in &mut self.lists {
                for mp in list.iter_mut() {
                    if mp.mode & mode != 0 && mp.rhs == keys {
                        mp.mode &= !mode;
                        did_it = true;
                    }
                }
                list.retain(|mp| mp.mode != 0);
            }
        }
        self.recount();
        did_it
    }

    /// Whether a left side is there for this mode.
    fn has(&self, mode: u16, lhs: &[MKey]) -> bool {
        let h = self.slot(mode, lhs[0]);
        self.lists
            .get(h)
            .is_some_and(|l| l.iter().any(|mp| mp.mode & mode != 0 && mp.lhs == lhs))
    }
}

/// `map_mode_to_chars`: how a listing names the modes of a mapping.
pub(super) fn mode_chars(mode: u16) -> String {
    let mut s = String::new();
    if mode & (INSERT | CMDLINE) == INSERT | CMDLINE {
        s.push('!');
    } else if mode & INSERT != 0 {
        s.push('i');
    } else if mode & LANGMAP != 0 {
        s.push('l');
    } else if mode & CMDLINE != 0 {
        s.push('c');
    } else if mode & MODE_MAP == MODE_MAP {
        s.push(' ');
    } else {
        for (bit, c) in [(NORMAL, 'n'), (OP_PENDING, 'o'), (TERMINAL, 't')] {
            if mode & bit != 0 {
                s.push(c);
            }
        }
        if mode & (VISUAL | SELECT) == VISUAL | SELECT {
            s.push('v');
        } else {
            if mode & VISUAL != 0 {
                s.push('x');
            }
            if mode & SELECT != 0 {
                s.push('s');
            }
        }
    }
    s
}

/// What a `:map` command is.
#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum MapKind {
    Map,
    Noremap,
    Unmap,
}

/// `get_map_mode`: the modes of a command by its name, with the kind of command and whether it takes a `!`.
/// `name` is the full name (`nnoremap`, `xunmap`, `mapclear`).
pub(super) fn map_command(name: &str) -> Option<(MapKind, u16, bool)> {
    let (kind, rest) = if let Some(p) = name.strip_suffix("noremap") {
        (MapKind::Noremap, p)
    } else if let Some(p) = name.strip_suffix("unmap") {
        (MapKind::Unmap, p)
    } else {
        (MapKind::Map, name.strip_suffix("map")?)
    };
    let mode = match rest {
        "" => MODE_MAP,
        "n" => NORMAL,
        "v" => VISUAL | SELECT,
        "x" => VISUAL,
        "s" => SELECT,
        "o" => OP_PENDING,
        "i" => INSERT,
        "c" => CMDLINE,
        "l" => LANGMAP,
        "t" => TERMINAL,
        _ => return None,
    };
    Some((kind, mode, rest.is_empty()))
}

/// The mode of `:mapclear` family commands (`nmapclear`).
pub(super) fn mapclear_mode(name: &str) -> Option<(u16, bool)> {
    let rest = name.strip_suffix("mapclear")?;
    map_command(&format!("{rest}map")).map(|(_, m, bang)| (m, bang))
}

/// The flags of `replace_termcodes` that `do_map` sets.
#[derive(Clone, Copy)]
pub(super) struct Repl {
    /// `REPTERM_DO_LT`: `<lt>` is `<` too (not for the text of a user command).
    pub do_lt: bool,
    /// The left side: a Ctrl-V at the end stays.
    pub from_part: bool,
    pub special: bool,
    pub no_simplify: bool,
}

impl Editor {
    /// `replace_termcodes` with `REPTERM_DO_LT`: `<C-A>`, `<Leader>`, `<SID>` and `Ctrl-V` in a mapping, as keys, and whether
    /// a key was simplified (`<C-a>` is `^A`).
    pub(super) fn replace_termcodes(
        &mut self,
        from: &str,
        f: Repl,
    ) -> Result<(Keys, bool), String> {
        let cpo = self.buf.opts.cpoptions.clone();
        let do_backslash = !cpo.contains('B');
        let do_special = !cpo.contains('<') || f.special;
        let mut out: Keys = Vec::new();
        let mut did_simplify = false;
        let mut rest = from;
        while let Some(c) = rest.chars().next() {
            // Without `REPTERM_DO_LT` a `<lt>` is plain text.
            if do_special && (f.do_lt || !rest.starts_with("<lt>")) {
                // `<SID>` is `<SNR>` and the number of the script.
                if rest.len() >= 5
                    && rest.is_char_boundary(5)
                    && rest[..5].eq_ignore_ascii_case("<SID>")
                {
                    let sid = self.current_sctx().0;
                    // Without a script the `<SID>` stays as it is written.
                    if sid == 0 {
                        self.error("E81: Using <SID> not in a script context");
                    } else {
                        out.push(MKey {
                            code: K_SNR,
                            mods: 0,
                        });
                        out.extend(format!("{sid}_").chars().map(MKey::ch));
                        rest = &rest[5..];
                        continue;
                    }
                }
                match parse_key_name(rest, !f.no_simplify) {
                    Ok(Some((code, mods, len))) => {
                        if f.no_simplify
                            && matches!(parse_key_name(&rest[..len], true), Ok(Some(s)) if (s.0, s.1) != (code, mods))
                        {
                            did_simplify = true;
                        }
                        out.push(MKey { code, mods });
                        rest = &rest[len..];
                        continue;
                    }
                    Ok(None) => {}
                    Err(m) => self.error(m),
                }
                // `<Leader>` and `<LocalLeader>` are the value of `g:mapleader` and `g:maplocalleader`, a backslash if there is none.
                let leader = [
                    ("<Leader>", "g:mapleader"),
                    ("<LocalLeader>", "g:maplocalleader"),
                ]
                .into_iter()
                .find(|(n, _)| {
                    rest.len() >= n.len()
                        && rest.is_char_boundary(n.len())
                        && rest[..n.len()].eq_ignore_ascii_case(n)
                });
                if let Some((name, var)) = leader {
                    let text = match self.lookup_var(var) {
                        Some(super::script::Value::Str(s)) if !s.is_empty() => s.to_string(),
                        Some(super::script::Value::Int(n)) => n.to_string(),
                        _ => "\\".into(),
                    };
                    out.extend(text.chars().map(MKey::ch));
                    rest = &rest[name.len()..];
                    continue;
                }
            }
            // A Ctrl-V, or a backslash with no 'B' in 'cpoptions', makes the char after it plain; the one that ends a left side stays.
            if c == '\x16' || (do_backslash && c == '\\') {
                rest = &rest[1..];
                if rest.is_empty() {
                    if f.from_part {
                        out.push(MKey::ch(c));
                    }
                    break;
                }
            }
            let c = rest.chars().next().unwrap_or(c);
            // A key that a string holds as a char (`"\<F5>"`, `lhsraw` of `maparg()`) is that key.
            out.push(super::getchar::char_mkey(c).unwrap_or(MKey::ch(c)));
            rest = &rest[c.len_utf8()..];
        }
        Ok((out, did_simplify))
    }

    /// `:map`, `:noremap`, `:unmap` and their mode variants (`do_map`).
    pub(super) fn do_map(&mut self, kind: MapKind, arg: &str, mode: u16, bang: bool) {
        if let Err(e) = self.do_map_inner(kind, arg, mode, bang, false) {
            self.error(e);
        }
    }

    /// `do_map` of a caller that does not report what failed (`keymap_unload` ignores the result).
    pub(super) fn do_map_quiet(&mut self, kind: MapKind, arg: &str, mode: u16) {
        let _ = self.do_map_inner(kind, arg, mode, false, false);
    }

    /// `:abbreviate`, `:noreabbrev`, `:unabbreviate` and their mode variants: `do_map` with `is_abbrev`.
    pub(super) fn do_abbrev(&mut self, kind: MapKind, arg: &str, mode: u16) {
        if let Err(e) = self.do_map_inner(kind, arg, mode, false, true) {
            self.error(e);
        }
    }

    fn do_map_inner(
        &mut self,
        kind: MapKind,
        arg: &str,
        mode: u16,
        bang: bool,
        abbr: bool,
    ) -> Result<(), String> {
        let mode = if bang { MODE_MAP_BANG } else { mode };
        let (mut buffer, mut nowait, mut silent, mut special, mut script, mut expr, mut unique) =
            (false, false, false, false, false, false, false);
        let do_backslash = !self.buf.opts.cpoptions.contains('B');
        // The arguments `<buffer>`... come in front, in any order.
        let mut p = arg;
        loop {
            let flag = [
                ("<buffer>", &mut buffer),
                ("<nowait>", &mut nowait),
                ("<silent>", &mut silent),
                ("<special>", &mut special),
                ("<script>", &mut script),
                ("<expr>", &mut expr),
                ("<unique>", &mut unique),
            ]
            .into_iter()
            .find(|(n, _)| p.starts_with(n));
            let Some((n, f)) = flag else { break };
            *f = true;
            p = p[n.len()..].trim_start_matches([' ', '\t']);
        }
        // The left side ends at a blank, unless the command is `:unmap`, which has no right side.
        let mut end = 0;
        let b = p.as_bytes();
        while end < b.len() && (kind == MapKind::Unmap || !matches!(b[end], b' ' | b'\t')) {
            if (b[end] == 0x16 || (do_backslash && b[end] == b'\\')) && end + 1 < b.len() {
                end += 1;
            }
            end += p[end..].chars().next().map_or(1, char::len_utf8);
        }
        let lhs_text = &p[..end];
        let rhs_text = p[end..].trim_start_matches([' ', '\t']);
        let has_arg = !rhs_text.is_empty();
        if kind == MapKind::Unmap && lhs_text.is_empty() {
            return Err("E474: Invalid argument".into());
        }
        let rflags = Repl {
            do_lt: true,
            from_part: true,
            special,
            no_simplify: true,
        };
        let (lhs, did_simplify) = self.replace_termcodes(lhs_text, rflags)?;
        let alt = if did_simplify {
            Some(
                self.replace_termcodes(
                    lhs_text,
                    Repl {
                        no_simplify: false,
                        ..rflags
                    },
                )?
                .0,
            )
            .filter(|a| *a != lhs)
        } else {
            None
        };
        if lhs.iter().map(|k| k.byte_len()).sum::<usize>() > MAXMAPLEN {
            return Err("E474: Invalid argument".into());
        }
        // A list.
        if lhs.is_empty() || (kind != MapKind::Unmap && !has_arg) {
            self.list_maps(mode, &lhs, buffer, abbr);
            return Ok(());
        }
        // An abbreviation has no blank in it, and when it ends in a keyword char all the others are of one kind (full-id, end-id).
        if abbr && kind != MapKind::Unmap && !abbr_lhs_ok(&lhs, &self.buf.opts.kw) {
            return Err("E474: Invalid argument".into());
        }
        let local_table = |e: &mut Self| match (abbr, buffer) {
            (false, true) => std::mem::take(&mut e.buf.maps),
            (false, false) => std::mem::take(&mut e.maps),
            (true, true) => std::mem::take(&mut e.buf.abbrs),
            (true, false) => std::mem::take(&mut e.abbrs),
        };
        let put_back = |e: &mut Self, t: MapTable| match (abbr, buffer) {
            (false, true) => e.buf.maps = t,
            (false, false) => e.maps = t,
            (true, true) => e.buf.abbrs = t,
            (true, false) => e.abbrs = t,
        };
        if kind == MapKind::Unmap {
            let mut table = local_table(self);
            let mut did_it = table.remove(mode, &lhs, true);
            if let Some(alt) = &alt {
                did_it |= table.remove_kind(mode, alt, false, true);
            }
            put_back(self, table);
            return if did_it {
                Ok(())
            } else {
                Err(if abbr {
                    "E24: No such abbreviation"
                } else {
                    "E31: No such mapping"
                }
                .into())
            };
        }
        // The right side: `<Nop>` is none.
        let (rhs, _) = if rhs_text.eq_ignore_ascii_case("<Nop>") {
            (Vec::new(), false)
        } else {
            self.replace_termcodes(
                rhs_text,
                Repl {
                    do_lt: true,
                    from_part: false,
                    special,
                    no_simplify: false,
                },
            )?
        };
        let (sid, lnum) = self.current_sctx();
        let noremap = if script {
            Remap::Script
        } else if kind == MapKind::Noremap {
            Remap::None
        } else {
            Remap::Yes
        };
        let new = MapBlock {
            lhs: lhs.clone(),
            rhs,
            mode,
            noremap,
            nowait,
            expr,
            silent,
            orig_rhs: rhs_text.to_string(),
            alt: alt.clone(),
            abbr,
            desc: None,
            simplified: false,
            sid,
            lnum,
        };
        // `<unique>` for a mapping of the buffer also looks at the global ones.
        let (what, global) = if abbr {
            ("abbreviation", &self.abbrs)
        } else {
            ("mapping", &self.maps)
        };
        if unique && buffer && global.has(mode, &lhs) {
            return Err(format!(
                "E22{}: Global {what} already exists for {}",
                if abbr { 5 } else { 4 },
                display_keys(&lhs, false)
            )
            .replace("E224: Global mapping", "E225: Global mapping")
            .replace("E225: Global abbreviation", "E224: Global abbreviation"));
        }
        let mut table = local_table(self);
        // The simplified twin first (the first round of `do_map`), so the left side as typed is the newer.
        let mut res = Ok(());
        if let Some(alt) = alt {
            res = table.define(
                mode,
                MapBlock {
                    lhs: alt,
                    simplified: true,
                    alt: None,
                    ..new.clone()
                },
                unique,
            );
        }
        if res.is_ok() {
            res = table.define(mode, new, unique);
        }
        put_back(self, table);
        res.map_err(|()| {
            if abbr {
                format!(
                    "E226: Abbreviation already exists for {}",
                    display_keys(&lhs, false)
                )
            } else {
                format!(
                    "E227: Mapping already exists for {}",
                    display_keys(&lhs, false)
                )
            }
        })
    }

    /// `:mapclear` and its mode variants (`mapclear`, `nmapclear`, `mapclear!`, `mapclear <buffer>`).
    pub(super) fn do_mapclear(&mut self, mode: u16, bang: bool, arg: &str, abbr: bool) {
        if let Err(e) = self.do_mapclear_inner(mode, bang, arg, abbr) {
            self.error(e);
        }
    }

    fn do_mapclear_inner(
        &mut self,
        mode: u16,
        bang: bool,
        arg: &str,
        abbr: bool,
    ) -> Result<(), String> {
        let mode = if bang { MODE_MAP_BANG } else { mode };
        match (arg, abbr) {
            ("", false) => self.maps.clear_mode(mode),
            ("<buffer>", false) => self.buf.maps.clear_mode(mode),
            ("", true) => self.abbrs.clear_mode(mode),
            ("<buffer>", true) => self.buf.abbrs.clear_mode(mode),
            _ => return Err("E474: Invalid argument".into()),
        }
        Ok(())
    }

    /// The listing of `do_map`: the mappings of the modes that start with `lhs` (all of them with no `lhs`), the ones of the
    /// buffer first, a message when none.
    fn list_maps(&mut self, mode: u16, lhs: &[MKey], local_only: bool, abbr: bool) {
        let verbose = self.buf.opts.verbose > 0;
        let names = if verbose {
            self.script_names()
        } else {
            Default::default()
        };
        let mut rows = String::new();
        let mut found = false;
        let tables = if abbr {
            [(&self.buf.abbrs, true), (&self.abbrs, false)]
        } else {
            [(&self.buf.maps, true), (&self.maps, false)]
        };
        for (table, local) in tables {
            if local_only && !local {
                continue;
            }
            for mp in table.iter().filter(|mp| {
                !mp.simplified
                    && mp.mode & mode != 0
                    && (mp.lhs.starts_with(lhs) || lhs.starts_with(&mp.lhs))
            }) {
                found = true;
                // `showmap`: left out when none of the left side, the right side and the description match `:filter`.
                if self.message_filtered(&super::script::mapfuncs::raw_text(&mp.lhs))
                    && self.message_filtered(&super::script::mapfuncs::raw_text(&mp.rhs))
                    && mp.desc.as_ref().is_none_or(|d| self.message_filtered(d))
                {
                    continue;
                }
                rows.push('\n');
                rows.push_str(&show_map(mp, local));
                if let Some(d) = &mp.desc {
                    rows.push_str(&format!("\n{:17}{d}", ""));
                }
                if verbose && mp.sid != 0 {
                    let file = if mp.sid == SID_LUA {
                        "Lua".into()
                    } else {
                        names
                            .get(&mp.sid)
                            .cloned()
                            .unwrap_or_else(|| format!("anonymous :source (script id {})", mp.sid))
                    };
                    // `last_set_msg`: Lua with no line says how to learn more (`script_is_lua`).
                    rows.push_str(&format!(
                        "\n\tLast set from {file}{}",
                        if mp.lnum > 0 {
                            format!(" line {}", mp.lnum)
                        } else if mp.sid == SID_LUA {
                            " (run Nvim with -V1 for more details)".into()
                        } else {
                            String::new()
                        }
                    ));
                }
            }
        }
        let msg = if abbr {
            "No abbreviation found"
        } else {
            "No mapping found"
        };
        if found && !rows.is_empty() {
            // `showmap` starts each row with a line break when `msg_col > 0 || msg_silent != 0`: after `msg_start` a silent
            // listing (`execute()`, `:silent`) has the one of the first row too.
            if self.scripts.msg_silent != 0 {
                self.info_rows_split(format!("\n{rows}"), rows);
            } else {
                self.info_rows_paged(rows[1..].to_string(), false, super::messages::AfterQ::Stop);
            }
        } else if found || self.message_filtered(msg) {
            // `msg_start` of `do_map` alone: every mapping, or the message, was left out by `:filter`.
            self.capture_msg("", false);
        } else {
            // A message of `msg()` that Neovim puts after a line break of its own.
            self.info_rows_split(format!("\n\n{msg}"), format!("\n{msg}"));
        }
    }
}

/// `showmap`: the modes, the left side padded to 12 cells, `*` or `&` for a mapping that does not remap, `@` for one of
/// the buffer, and the right side (`<Nop>` when it is empty).
fn show_map(mp: &MapBlock, local: bool) -> String {
    let mut s = mode_chars(mp.mode);
    while s.chars().count() < 3 {
        s.push(' ');
    }
    let lhs = display_keys(&mp.lhs, true);
    let mut len = unicode_width::UnicodeWidthStr::width(lhs.as_str());
    s.push_str(&lhs);
    loop {
        s.push(' ');
        len += 1;
        if len >= 12 {
            break;
        }
    }
    s.push(match mp.noremap {
        Remap::None => '*',
        Remap::Script => '&',
        Remap::Yes => ' ',
    });
    s.push(if local { '@' } else { ' ' });
    if let [k] = mp.rhs[..]
        && k.code == K_LUA
    {
        s.push_str(Editor::lua_ref_name(k.mods));
    } else if mp.rhs.is_empty() {
        s.push_str("<Nop>");
    } else {
        s.push_str(&display_keys(&mp.rhs, false));
    }
    s
}

impl Editor {
    /// The first mapping `check_map` finds for `keys` (as typed) in the modes: the ones of the buffer, then the others.
    pub(super) fn find_map(
        &mut self,
        mode: u16,
        keys: &str,
        exact: bool,
        abbr: bool,
    ) -> Result<Option<(MapBlock, bool)>, String> {
        let (keys, _) = self.replace_termcodes(
            keys,
            Repl {
                do_lt: true,
                from_part: true,
                special: false,
                no_simplify: true,
            },
        )?;
        if keys.is_empty() {
            return Ok(None);
        }
        let (local, global) = if abbr {
            (&self.buf.abbrs, &self.abbrs)
        } else {
            (&self.buf.maps, &self.maps)
        };
        if let Some(mp) = local.check(mode, &keys, exact) {
            return Ok(Some((mp.clone(), true)));
        }
        Ok(global
            .check(mode, &keys, exact)
            .map(|mp| (mp.clone(), false)))
    }
}

impl Editor {
    /// `mapset()`: the mapping with this left side in these modes is taken away and the one of the arguments put in its place.
    #[allow(clippy::too_many_arguments)]
    pub(super) fn mapset(
        &mut self,
        abbr: bool,
        mode: u16,
        lhs: &str,
        alt: Option<&str>,
        orig_rhs: &str,
        local: bool,
        noremap: bool,
        script: bool,
        expr: bool,
        silent: bool,
        nowait: bool,
        sid: usize,
        lnum: usize,
    ) -> Result<(), String> {
        let (keys, _) = self.replace_termcodes(
            lhs,
            Repl {
                do_lt: true,
                from_part: true,
                special: true,
                no_simplify: true,
            },
        )?;
        if keys.is_empty() {
            return Err("E474: Invalid argument".into());
        }
        let alt_keys = match alt {
            Some(a) => Some(
                self.replace_termcodes(
                    a,
                    Repl {
                        do_lt: true,
                        from_part: true,
                        special: true,
                        no_simplify: false,
                    },
                )?
                .0,
            ),
            None => None,
        };
        let rhs = if orig_rhs.eq_ignore_ascii_case("<Nop>") {
            Vec::new()
        } else {
            self.replace_termcodes(
                orig_rhs,
                Repl {
                    do_lt: true,
                    from_part: false,
                    special: true,
                    no_simplify: false,
                },
            )?
            .0
        };
        let remap = if script {
            Remap::Script
        } else if noremap {
            Remap::None
        } else {
            Remap::Yes
        };
        let new = MapBlock {
            lhs: keys.clone(),
            rhs,
            mode,
            noremap: remap,
            nowait,
            expr,
            silent,
            orig_rhs: orig_rhs.to_string(),
            alt: alt_keys.clone(),
            abbr,
            desc: None,
            simplified: false,
            sid,
            lnum,
        };
        let mut table = match (abbr, local) {
            (false, true) => std::mem::take(&mut self.buf.maps),
            (false, false) => std::mem::take(&mut self.maps),
            (true, true) => std::mem::take(&mut self.buf.abbrs),
            (true, false) => std::mem::take(&mut self.abbrs),
        };
        table.remove(mode, &keys, false);
        if let Some(a) = &alt_keys {
            table.remove_kind(mode, a, false, true);
        }
        let mut res = Ok(());
        if let Some(a) = alt_keys {
            res = table.define(
                mode,
                MapBlock {
                    lhs: a,
                    simplified: true,
                    alt: None,
                    ..new.clone()
                },
                false,
            );
        }
        if res.is_ok() {
            res = table.define(mode, new, false);
        }
        match (abbr, local) {
            (false, true) => self.buf.maps = table,
            (false, false) => self.maps = table,
            (true, true) => self.buf.abbrs = table,
            (true, false) => self.abbrs = table,
        }
        res.map_err(|()| "E227: Mapping already exists".into())
    }
}

/// The mappings of `:help default-mappings` that are no Lua: the ones that make a command out of keys rim has. (Mode, flags, left side,
/// right side, where they are told of.)
const DEFAULT_MAPS: &[(u16, &str, &str, &str, &str)] = &[
    (NORMAL, "", "Y", "y$", ":help Y-default"),
    (
        NORMAL,
        "",
        "<C-L>",
        "<Cmd>nohlsearch|diffupdate|call nvim_buf_clear_namespace(0, nvim_create_namespace(\"nvim.multicursor\"), 0, -1)|normal! <C-L><CR>",
        ":help CTRL-L-default",
    ),
    (INSERT, "", "<C-U>", "<C-G>u<C-U>", ":help i_CTRL-U-default"),
    (INSERT, "", "<C-W>", "<C-G>u<C-W>", ":help i_CTRL-W-default"),
    (NORMAL, "", "&", ":&&<CR>", ":help &-default"),
    (
        VISUAL,
        "<silent> <expr>",
        "@",
        "mode() ==# 'V' ? ':normal! @'.getcharstr().'<CR>' : '@'",
        ":help v_@-default",
    ),
    // `<C-W>d` (the diagnostic float) is Lua, which rim has not; this one maps to it with `remap`.
    (NORMAL, "", "<C-W><C-D>", "<C-W>d", ":help CTRL-W_d-default"),
];

impl Editor {
    /// Makes the default mappings: noremap, made by Lua (`SID_LUA`), the text that says where they are told of.
    pub(super) fn install_default_maps(&mut self) {
        for &(mode, flags, lhs, rhs, desc) in DEFAULT_MAPS {
            let kind = if lhs == "<C-W><C-D>" {
                MapKind::Map
            } else {
                MapKind::Noremap
            };
            self.do_map(
                kind,
                format!("{flags} {lhs} {rhs}").trim_start(),
                mode,
                false,
            );
            for list in &mut self.maps.lists {
                for mp in list
                    .iter_mut()
                    .filter(|mp| mp.mode == mode && mp.orig_rhs == rhs)
                {
                    mp.desc = Some(desc.into());
                    (mp.sid, mp.lnum) = (SID_LUA, 0);
                }
            }
        }
        // `vim.keymap.set('x', '*', function() return _visual_search(1) end, {expr = true})` and `#` with 0.
        for (lhs, mods, desc) in [
            ('*', LUA_VISUAL_STAR, ":help v_star-default"),
            ('#', LUA_VISUAL_HASH, ":help v_#-default"),
        ] {
            let mp = MapBlock {
                lhs: vec![MKey::ch(lhs)],
                rhs: vec![MKey { code: K_LUA, mods }],
                mode: VISUAL,
                noremap: Remap::None,
                nowait: false,
                expr: true,
                silent: false,
                orig_rhs: String::new(),
                alt: None,
                abbr: false,
                desc: Some(desc.into()),
                simplified: false,
                sid: SID_LUA,
                lnum: 0,
            };
            let _ = self.maps.define(VISUAL, mp, false);
        }
    }

    /// `_visual_search` of `defaults.lua`: the selected text, `\V` and escaped, becomes the last search pattern and goes in the
    /// history, and the keys it gives end Visual mode and run `n` (one more for `#` when the cursor is not at the start).
    pub(super) fn visual_search(&mut self, forward: bool) -> String {
        let num = |e: &mut Self, src: &str| e.eval(src).map_or(0, |v| e.nr_chk(&v).unwrap_or(0));
        let (line, col) = (num(self, "line('.')"), num(self, "col('.')"));
        let (vline, vcol) = (num(self, "getpos('v')[1]"), num(self, "getpos('v')[2]"));
        let mode = self.eval("mode()").map(|v| v.text()).unwrap_or_default();
        let chunks = match self.eval("getregion(getpos('.'), getpos('v'), #{type: mode()})") {
            Ok(super::script::Value::List(l)) => {
                l.borrow().iter().map(|v| v.text()).collect::<Vec<_>>()
            }
            _ => Vec::new(),
        };
        let esc_pat = chunks
            .iter()
            .map(|c| c.replace('\\', "\\\\"))
            .collect::<Vec<_>>()
            .join("\\n");
        if esc_pat.is_empty() {
            let _ =
                self.eval("nvim_echo([['E348: No string under cursor']], v:true, #{err: v:true})");
            return "\x1b".into();
        }
        let search = format!("\\V{esc_pat}");
        // `setreg('/', search)`: `write_reg_contents` keeps the offset and the direction of the last search pattern; the regex is the
        // text as it is (rim's patterns are Rust regexes, `\V` is what Neovim stores and shows).
        let lit = regex::escape(&chunks.join("\n"));
        let mut s =
            super::search::Search::new(&format!("(?m){}", self.buf.opts.case_pattern(&lit)))
                .expect("an escaped text is a valid pattern")
                .with_src(super::search::Src::Pat(lit), Some(&self.buf.opts));
        s.pat = search.clone();
        if let Some(old) = &self.search_pat {
            s.offset = old.offset;
        }
        // `vim.v.searchforward = forward`.
        s.back = !forward;
        self.set_last_search(Some(s));
        let _ = self.eval(&format!("histadd('/', '{}')", search.replace('\'', "''")));
        self.set_vim_var_nr("searchforward", i64::from(forward));
        let mut count = num(self, "v:count1");
        if !forward
            && (line > vline
                || mode == "v" && line == vline && col > vcol
                || mode == "V" && col != 1
                || mode == "\x16" && col > vcol)
        {
            count += 1;
        }
        format!("\x1b{count}n")
    }
}

/// `get_map_mode` for the abbreviation commands: its kind and modes (`:ab` is Insert and Command-line).
pub(super) fn abbrev_command(name: &str) -> Option<(MapKind, u16)> {
    let (kind, rest) = if let Some(p) = name.strip_suffix("noreabbrev") {
        (MapKind::Noremap, p)
    } else if let Some(p) = name
        .strip_suffix("unabbreviate")
        .or_else(|| name.strip_suffix("unabbrev"))
    {
        (MapKind::Unmap, p)
    } else {
        (
            MapKind::Map,
            name.strip_suffix("abbreviate")
                .or_else(|| name.strip_suffix("abbrev"))?,
        )
    };
    let mode = match rest {
        "" => INSERT | CMDLINE,
        "i" => INSERT,
        "c" => CMDLINE,
        _ => return None,
    };
    Some((kind, mode))
}

/// The modes of `:abclear`, `:iabclear` and `:cabclear`.
pub(super) fn abclear_mode(name: &str) -> Option<u16> {
    match name {
        "abclear" => Some(INSERT | CMDLINE),
        "iabclear" => Some(INSERT),
        "cabclear" => Some(CMDLINE),
        _ => None,
    }
}

/// Whether a char is one of a word (`vim_iswordc`).
pub(super) fn is_word_key(k: MKey, kw: &super::wordclass::Chartab) -> bool {
    k.mods == 0
        && u32::try_from(k.code)
            .ok()
            .and_then(char::from_u32)
            .is_some_and(|c| super::wordclass::iswordc(c, kw))
}

/// The rule of `do_map` for the left side of an abbreviation: no blank; when it ends in a keyword char, all the others are the
/// same kind as the first.
fn abbr_lhs_ok(keys: &[MKey], kw: &super::wordclass::Chartab) -> bool {
    // No blank, no control char and no key that is no char.
    if keys
        .iter()
        .any(|k| k.code <= i32::from(b' ') || k.mods != 0)
    {
        return false;
    }
    let Some((last, rest)) = keys.split_last() else {
        return true;
    };
    if !is_word_key(*last, kw) {
        return true;
    }
    rest.first().is_none_or(|f| {
        rest.iter()
            .all(|k| is_word_key(*k, kw) == is_word_key(*f, kw))
    })
}

impl Editor {
    /// `Ctrl+^` in Insert mode or on the command line: when there are `:lmap` mappings they are used or not (`'iminsert'`, or `'imsearch'`
    /// for a search that has its own).
    pub(super) fn toggle_lmap(&mut self, searching: bool) {
        let any = |t: &MapTable| t.iter_all().any(|mp| mp.mode & LANGMAP != 0);
        if !any(&self.maps) && !any(&self.buf.maps) {
            return;
        }
        // A `:` line starts without them and keeps what Ctrl+^ says for that line only.
        if matches!(self.mode, Mode::Command(_)) {
            self.cmd_lang = !self.cmd_lang;
            return;
        }
        let o = &mut self.buf.opts;
        let field = if searching && o.imsearch != -1 {
            &mut o.imsearch
        } else {
            &mut o.iminsert
        };
        *field = i64::from(*field != 1);
    }
}
