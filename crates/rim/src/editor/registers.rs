//! Vim registers and the OSC 52 clipboard escape.

use std::collections::HashMap;

use base64::{Engine, engine::general_purpose::STANDARD};

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum RegKind {
    Char,
    /// Text ends with `\n`.
    Line,
    /// One string per block line, joined by `\n`; the width (`y_width`) of the block, in cells less one.
    Block(usize),
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct Reg {
    pub text: String,
    pub kind: RegKind,
}

impl Reg {
    /// `regcontents` and `regtype` of `v:event` (`TextYankPost`, `TextPutPre`, `TextPutPost`).
    pub(super) fn event_contents(&self) -> (Vec<String>, String) {
        let mut lines: Vec<String> = self.text.split('\n').map(String::from).collect();
        if self.kind == RegKind::Line && lines.last().is_some_and(String::is_empty) {
            lines.pop();
        }
        let regtype = match self.kind {
            RegKind::Line => "V".to_string(),
            RegKind::Char => "v".to_string(),
            RegKind::Block(w) => format!("\x16{}", w.wrapping_add(1)),
        };
        (lines, regtype)
    }
}

/// The motion type `setreg()` is given (`kMTUnknown` when it is to be found out).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum YType {
    Unknown,
    Char,
    Line,
    /// The width less one, or none when the block is as wide as its widest line.
    Block(Option<usize>),
}

/// What `setreg()` puts in a register: one String, or the lines of a List.
pub(super) enum RegSource {
    Str(String),
    Lines(Vec<String>),
}

/// `"` unnamed, `0` last yank, `1`–`9` delete history, `a`–`z` named (`A`–`Z` append), `+`/`*` clipboard.
#[derive(Default)]
pub(super) struct Registers {
    map: HashMap<char, Reg>,
    /// ShaDa timestamp and additional data of each register (`yankreg_T.timestamp`, `additional_data`).
    meta: HashMap<char, (i64, super::buffers::AdditionalData)>,
    /// `y_previous`: the register the unnamed one stands for, the one last written (none: register 0).
    prev: Option<char>,
    /// Text to send to the system clipboard on the next draw.
    pub clipboard: Option<String>,
    /// `expr_line`: the expression `setreg('=', ..)` set; reading the register evaluates it.
    pub expr_line: Option<String>,
    /// What `:redir @r` wrote and the map does not have yet: `redir_write` appends each piece of a message to the register
    /// (`write_reg_contents(redir_reg, s, len, true)`); the messages push here, every method of the registers takes them first.
    pub redir: RedirQueue,
}

/// The lines of a register as `y_array` has them, and its type.
pub(super) type Lines = (Vec<String>, RegKind);

/// The pieces `:redir @r` wrote, with their register.
pub(super) type RedirQueue = std::rc::Rc<std::cell::RefCell<Vec<(char, String)>>>;

fn key(name: char) -> char {
    // `"*` and `"+` are two registers (`STAR_REGISTER`, `PLUS_REGISTER`) as Neovim keeps them without a clipboard provider.
    name.to_ascii_lowercase()
}

impl Registers {
    fn touch(&mut self, target: char) {
        self.meta
            .insert(target, (super::undo::now(), Default::default()));
    }

    /// Appends `reg` to the register of the uppercase `name`; the register after it.
    fn append(&mut self, name: char, reg: Reg) -> Reg {
        let k = key(name);
        let e = self.map.entry(k).or_insert(Reg {
            text: String::new(),
            kind: reg.kind,
        });
        // Appending lines to characters makes the register linewise, like vim.
        if reg.kind == RegKind::Line && e.kind != RegKind::Line && !e.text.is_empty() {
            e.text.push('\n');
        }
        e.text.push_str(&reg.text);
        if reg.kind == RegKind::Line {
            e.kind = RegKind::Line;
        }
        let out = e.clone();
        self.touch(k);
        out
    }

    /// `write_reg_contents`: the text goes to `name` and nowhere else; the unnamed register and the history stay,
    /// as `finish_write_reg` restores `y_previous`. `"` itself is register 0 (`get_yank_register` with `YREG_YANK` takes
    /// no `y_previous`), and then it is what the unnamed register stands for.
    pub fn write(&mut self, name: char, reg: Reg) {
        self.sync();
        match name {
            'A'..='Z' => {
                self.append(name, reg);
            }
            '"' => {
                self.map.insert('0', reg);
                self.touch('0');
                self.prev = Some('0');
            }
            c => {
                if matches!(c, '+' | '*') {
                    self.clipboard = Some(reg.text.clone());
                }
                let k = key(c);
                self.map.insert(k, reg);
                self.touch(k);
            }
        }
    }

    /// The lines of register `name` as `y_array` has them, and its type.
    fn lines_of(&self, key: char) -> Option<(Vec<String>, RegKind)> {
        let r = self.map.get(&key)?;
        let body = if r.kind == RegKind::Line {
            r.text.strip_suffix('\n').unwrap_or(&r.text)
        } else {
            &r.text
        };
        Some((body.split('\n').map(str::to_string).collect(), r.kind))
    }

    /// The registers `ex_display` goes over (`get_register_name` of -1 to `NUM_REGISTERS`): the name, the key of what it shows (the
    /// unnamed one is `y_previous`, or register 0), and its lines and type when it holds something.
    // shortcut: `*` and `+` show what rim wrote to them, not the system clipboard (rim has no provider, it asks the terminal with OSC 52
    // only to read one), when rim gets a clipboard provider.
    pub fn display_list(&mut self) -> Vec<(char, char, Option<Lines>)> {
        self.sync();
        std::iter::once('"')
            .chain('0'..='9')
            .chain('a'..='z')
            .chain(['-', '*', '+'])
            .map(|name| {
                let k = if name == '"' {
                    self.prev.unwrap_or('0')
                } else {
                    name
                };
                (name, k, self.lines_of(k))
            })
            .collect()
    }

    /// `op_global_reg_iter`: the registers ShaDa keeps (`0`-`9`, `a`-`z`, `-`) that hold something (`reg_empty`), with their lines,
    /// their type and whether the unnamed register stands for them.
    pub fn saved(
        &mut self,
    ) -> Vec<(
        char,
        Vec<String>,
        RegKind,
        bool,
        i64,
        super::buffers::AdditionalData,
    )> {
        self.sync();
        ('0'..='9')
            .chain('a'..='z')
            .chain(['-'])
            .filter_map(|c| {
                let (lines, kind) = self.lines_of(c)?;
                let empty = lines.is_empty()
                    || (lines.len() == 1 && kind == RegKind::Char && lines[0].is_empty());
                (!empty).then(|| {
                    let (ts, ad) = self.meta.get(&c).cloned().unwrap_or_default();
                    (c, lines, kind, self.prev == Some(c), ts, ad)
                })
            })
            .collect()
    }

    /// `free_register` of each register ShaDa keeps (`0`-`9`, `a`-`z`, `-`), as `ctx_load` does before reading them.
    pub fn free_saved(&mut self) {
        self.sync();
        for c in ('0'..='9').chain('a'..='z').chain(['-']) {
            self.map.remove(&c);
            self.meta.remove(&c);
        }
    }

    /// The timestamp of register `name` (`op_reg_get` of ShaDa's read and merge), None when it holds nothing (`reg_empty`).
    pub fn timestamp_of(&mut self, name: char) -> Option<i64> {
        self.sync();
        let k = key(name);
        let empty = match self.map.get(&k) {
            None => true,
            Some(r) => r.text.is_empty() && r.kind == RegKind::Char,
        };
        if empty {
            return Some(self.meta.get(&k).map_or(0, |m| m.0));
        }
        Some(self.meta.get(&k).map_or(0, |m| m.0))
    }

    /// `op_reg_set` from a ShaDa entry: the timestamp and additional data are those of the entry.
    pub fn set_reg_shada(
        &mut self,
        name: char,
        reg: Reg,
        unnamed: bool,
        timestamp: i64,
        additional: super::buffers::AdditionalData,
    ) -> bool {
        if !self.set_reg(name, reg, unnamed) {
            return false;
        }
        let k = key(name);
        self.meta.insert(k, (timestamp, additional));
        true
    }

    /// `op_reg_set`: register `name` becomes `reg` (an uppercase name is the lowercase register, nothing is appended, the clipboard
    /// is not told), and the one the unnamed register stands for with `is_unnamed`; false for a name that is no register.
    pub fn set_reg(&mut self, name: char, reg: Reg, is_unnamed: bool) -> bool {
        self.sync();
        if !(name.is_ascii_alphanumeric() || matches!(name, '-' | '*' | '+')) {
            return false;
        }
        let k = key(name);
        self.map.insert(k, reg);
        self.touch(k);
        if is_unnamed {
            self.prev = Some(k);
        }
        true
    }

    /// `y_previous`: the register the unnamed one stands for, none before anything was written.
    pub fn previous(&mut self) -> Option<char> {
        self.sync();
        self.prev
    }

    /// `y_previous` is register `name`: what the unnamed register stands for (`op_reg_set_previous`).
    pub fn set_previous(&mut self, name: char) {
        self.sync();
        self.prev = Some(if name == '"' { '0' } else { key(name) });
    }

    /// `str_to_reg` with `write_reg_contents_ex`/`write_reg_contents_lst` around it: `src` goes into register `name`, appended
    /// when `append` or when the name is uppercase; `yt` is the motion type.
    pub fn str_to_reg(&mut self, name: char, src: RegSource, yt: YType, append: bool) {
        self.sync();
        self.str_to_reg_now(name, src, yt, append);
    }

    /// The pieces `:redir @r` wrote, appended in their order.
    fn sync(&mut self) {
        if self.redir.borrow().is_empty() {
            return;
        }
        let pieces = std::mem::take(&mut *self.redir.borrow_mut());
        for (name, text) in pieces {
            self.str_to_reg_now(name, RegSource::Str(text), YType::Unknown, true);
        }
    }

    fn str_to_reg_now(&mut self, name: char, src: RegSource, yt: YType, append: bool) {
        let must_append = append || name.is_ascii_uppercase();
        let target = if name == '"' { '0' } else { key(name) };
        // `init_write_reg`: a register that is not appended to is freed first.
        let old = if must_append {
            self.lines_of(target)
        } else {
            None
        };
        let (mut lines, old_kind) = old.unwrap_or((Vec::new(), RegKind::Char));
        let old_size = lines.len();
        let str_list = matches!(src, RegSource::Lines(_));
        let ends_nl = match &src {
            RegSource::Str(t) => t.ends_with(['\n', '\r']),
            RegSource::Lines(_) => false,
        };
        let yt = if yt == YType::Unknown {
            if str_list || ends_nl {
                YType::Line
            } else {
                YType::Char
            }
        } else {
            yt
        };
        // 0.13 `mb_string2cells`: the width of the `strtrans()` text (`^M` is 2 cells).
        let mut maxlen = 0usize;
        match &src {
            RegSource::Lines(l) => {
                for x in l {
                    if matches!(yt, YType::Block(_)) {
                        maxlen = maxlen.max(super::graphemes::count_cells(
                            &super::messages::trans(x, false),
                        ));
                    }
                    lines.push(x.clone());
                }
            }
            RegSource::Str(t) => {
                let mut newlines = t.matches('\n').count();
                let extraline = matches!(yt, YType::Char) || t.is_empty() || !t.ends_with('\n');
                if extraline {
                    newlines += 1;
                }
                let append_first = old_size > 0 && old_kind == RegKind::Char;
                if append_first {
                    newlines -= 1;
                }
                if old_size + newlines == 0 {
                    self.map.remove(&target);
                    self.meta.remove(&target);
                    self.finish(name, target);
                    return;
                }
                let mut start = 0usize;
                let end = t.len();
                let mut first = append_first;
                while start < end + usize::from(extraline) {
                    let line_end = t[start.min(end)..]
                        .find('\n')
                        .map_or(end, |i| start.min(end) + i);
                    let line = &t[start.min(end)..line_end];
                    if matches!(yt, YType::Block(_)) {
                        maxlen = maxlen.max(super::graphemes::count_cells(
                            &super::messages::trans(line, false),
                        ));
                    }
                    if first {
                        if let Some(last) = lines.last_mut() {
                            last.push_str(line);
                        }
                        first = false;
                    } else {
                        lines.push(line.to_string());
                    }
                    start = line_end + 1;
                }
            }
        }
        if lines.is_empty() {
            self.map.remove(&target);
            self.meta.remove(&target);
            self.finish(name, target);
            return;
        }
        let reg = match yt {
            YType::Char | YType::Unknown => Reg {
                text: lines.join("\n"),
                kind: RegKind::Char,
            },
            YType::Line => Reg {
                text: lines.iter().map(|l| format!("{l}\n")).collect(),
                kind: RegKind::Line,
            },
            YType::Block(w) => Reg {
                text: lines.join("\n"),
                kind: RegKind::Block(w.unwrap_or(maxlen.wrapping_sub(1))),
            },
        };
        if matches!(name, '+' | '*') {
            self.clipboard = Some(reg.text.clone());
        }
        self.map.insert(target, reg);
        self.touch(target);
        self.finish(name, target);
    }

    /// `finish_write_reg`: `:let @" = ...` changes what `""` means, any other register leaves it alone.
    fn finish(&mut self, name: char, target: char) {
        if name == '"' {
            self.prev = Some(target);
        }
    }

    /// The register stored under `k` (what `store` returns), the clipboard ones included.
    pub fn get_key(&mut self, k: char) -> Option<&Reg> {
        self.sync();
        self.map.get(&k)
    }

    /// `get_yank_register` for reading: the unnamed register is `y_previous`, or register 0 before anything was written.
    pub fn get(&mut self, name: char) -> Option<&Reg> {
        self.sync();
        self.peek(name)
    }

    /// `get` without the pieces of `:redir @r` that wait.
    pub fn peek(&self, name: char) -> Option<&Reg> {
        match name {
            '"' => self.map.get(&self.prev.unwrap_or('0')),
            // Read back through an OSC 52 query (`Editor::reg`), never from here.
            '+' | '*' => None,
            _ => self.map.get(&key(name)),
        }
    }

    /// `op_yank` into `name` (none or `"`: register 0). Uppercase appends; `_` is the black hole. The register
    /// becomes the unnamed one.
    fn yank_into(&mut self, name: Option<char>, reg: Reg) -> Option<char> {
        let target = match name {
            Some('_') => return None,
            Some(c @ 'A'..='Z') => {
                self.append(c, reg);
                key(c)
            }
            Some(c @ ('+' | '*')) => {
                // Read back through an OSC 52 query (`Editor::reg`), never from here.
                self.clipboard = Some(reg.text.clone());
                let k = key(c);
                self.map.insert(k, reg);
                self.touch(k);
                k
            }
            Some(c) if c.is_ascii_alphanumeric() || c == '-' => {
                let k = key(c);
                self.map.insert(k, reg);
                self.touch(k);
                k
            }
            // `op_reg_index` is -1 for any other register (`"`, `#`): register 0.
            _ => {
                self.map.insert('0', reg);
                self.touch('0');
                '0'
            }
        };
        self.prev = Some(target);
        Some(target)
    }

    /// `op_yank` and `op_delete`'s registers: a yank, or a delete (`yank` false) that goes to `name` and, over a line
    /// break, to the numbered history; a delete inside a line with no register goes to `-`.
    /// `reg_one` is `oap->use_reg_one`: the motion was `n`, `N`, `%`, `(`, `)`, `{` or `}`.
    /// The register written last (the one `TextYankPost` tells of), None for the black hole.
    pub fn store(
        &mut self,
        name: Option<char>,
        reg: Reg,
        yank: bool,
        reg_one: bool,
    ) -> Option<char> {
        self.sync();
        if yank {
            return self.yank_into(name, reg);
        }
        if name == Some('_') {
            return None;
        }
        let multi = reg_one || reg.kind == RegKind::Line || reg.text.contains('\n');
        let mut last = None;
        if name.is_some() {
            last = self.yank_into(name, reg.clone());
        }
        if multi {
            // `shift_delete_registers`: "1 to "2 ... "8 to "9; the unnamed register follows "1 unless the named one appended.
            for i in (1..9).rev() {
                let from = char::from(b'0' + i);
                match self.map.remove(&from) {
                    Some(r) => self.map.insert(char::from(b'1' + i), r),
                    None => self.map.remove(&char::from(b'1' + i)),
                };
            }
            if !matches!(name, Some('A'..='Z')) {
                self.prev = Some('1');
            }
            self.map.insert('1', reg.clone());
            last = Some('1');
        }
        // The small delete register takes a delete inside a line even when the motion sent it to `"1`.
        if name.is_none() && reg.kind != RegKind::Line && !reg.text.contains('\n') {
            self.map.insert('-', reg);
            self.prev = Some('-');
            last = Some('-');
        }
        last
    }
}

impl Registers {
    /// `q`: a recorded macro into `name` as text, appended for `A`–`Z`; `"` and the numbered
    /// registers stay as they are.
    pub fn set_macro(&mut self, name: char, text: String) {
        self.sync();
        let e = self.map.entry(key(name)).or_insert(Reg {
            text: String::new(),
            kind: RegKind::Char,
        });
        if name.is_ascii_lowercase() {
            *e = Reg {
                text,
                kind: RegKind::Char,
            };
        } else {
            e.text.push_str(&text);
        }
        let k = key(name);
        self.touch(k);
    }
}

/// The text of an OSC 52 clipboard reply (`ESC ] 52 ; c ; <base64>` ended by BEL or ST) at the end
/// of `bytes`; None while it is incomplete or when it is not one.
pub fn parse_osc52_reply(bytes: &[u8]) -> Option<String> {
    let start = bytes.windows(5).rposition(|w| w == b"\x1b]52;")?;
    let body = &bytes[start + 5..];
    let end = body
        .iter()
        .position(|&b| b == 0x07)
        .or_else(|| body.windows(2).position(|w| w == b"\x1b\\"))?;
    // `c;` or another selection before the data.
    let data = &body[body[..end].iter().position(|&b| b == b';')? + 1..end];
    String::from_utf8(STANDARD.decode(data).ok()?).ok()
}

/// OSC 52 sequence setting the system clipboard to `text`.
pub(super) fn osc52(text: &str) -> String {
    format!("\x1b]52;c;{}\x07", STANDARD.encode(text))
}

impl super::Editor {
    /// `ex_display`: `:registers` and `:display` list the registers (those named in `arg`, or all), then `.`, `:`, `%`, `#`, `/` and `=`.
    pub(super) fn ex_display(&mut self, arg: &str) {
        let arg = Some(arg).filter(|a| !a.is_empty());
        let asked = |c: char| arg.is_none_or(|a| a.contains(c));
        let cols = self.cols;
        let redir = self.msgs.reg_redir.as_ref().map(|(r, _)| *r);
        let prev = self.regs.previous().unwrap_or('0');
        // `msg_puts_title`: the title in `Title`; `^J` and the chars drawn as `^X` in `SpecialKey` (`HLF_8`).
        let mut rows: Vec<super::messages::MsgBuf> = Vec::new();
        let mut title = super::messages::MsgBuf::default();
        title.puts_hl("Type Name Content", "Title");
        rows.push(title);
        for (name, key, held) in self.regs.display_list() {
            if !asked(name) {
                continue;
            }
            // The register being written to is not listed (`redir_reg`).
            if redir.is_some_and(|r| name == r.to_ascii_lowercase() || (r == '"' && key == prev)) {
                continue;
            }
            let Some((lines, kind)) = held else { continue };
            if !lines.iter().any(|l| !self.message_filtered(l)) {
                continue;
            }
            let ty = match kind {
                RegKind::Line => 'l',
                RegKind::Char => 'c',
                RegKind::Block(_) => 'b',
            };
            let mut row = super::messages::MsgBuf::default();
            row.puts(&format!("  {ty}  \"{name}   "));
            let mut n = cols as i64 - 11;
            for (j, line) in lines.iter().enumerate() {
                if n <= 1 {
                    break;
                }
                if j > 0 {
                    row.puts_hl("^J", "SpecialKey");
                    n -= 2;
                }
                if !put_cells(&mut row, line, &mut n) {
                    continue;
                }
            }
            if n > 1 && kind == RegKind::Line {
                row.puts_hl("^J", "SpecialKey");
            }
            rows.push(row);
        }
        // `dis_msg`: the text of the other registers, cut at the width less 6.
        let dis = |rows: &mut Vec<super::messages::MsgBuf>, head: &str, text: &str| {
            let mut row = super::messages::MsgBuf::default();
            row.puts(head);
            put_cells(&mut row, text, &mut (cols as i64 - 6));
            rows.push(row);
        };
        if let Some(t) = self
            .last_insert
            .clone()
            .filter(|t| asked('.') && !self.message_filtered(t))
        {
            // (`skip_esc`: the Esc that ends it is not shown.)
            dis(
                &mut rows,
                "  c  \".   ",
                t.strip_suffix('\x1b').unwrap_or(&t),
            );
        }
        if let Some(t) = self
            .last_cmdline()
            .map(str::to_string)
            .filter(|t| asked(':') && !self.message_filtered(t))
        {
            dis(&mut rows, "  c  \":   ", &t);
        }
        if let Some(t) = self
            .buf
            .path_name()
            .filter(|t| asked('%') && !self.message_filtered(t))
        {
            dis(&mut rows, "  c  \"%   ", &t);
        }
        if let Some(t) = self
            .win
            .alt
            .and_then(|id| self.buffer(id))
            .and_then(|b| b.path_name())
            .filter(|t| asked('#') && !self.message_filtered(t))
        {
            dis(&mut rows, "  c  \"#   ", &t);
        }
        if let Some(t) = self
            .last_search
            .as_ref()
            .map(|s| s.pat.clone())
            .filter(|t| asked('/') && !self.message_filtered(t))
        {
            dis(&mut rows, "  c  \"/   ", &t);
        }
        if let Some(t) = self
            .regs
            .expr_line
            .clone()
            .filter(|t| asked('=') && !self.message_filtered(t))
        {
            dis(&mut rows, "  c  \"=   ", &t);
        }
        self.info_rows_each_marked(rows);
    }
}

/// The clusters of `text` as `msg_outtrans_len` writes them while `n` (the cells left, less those of each) stays at 0 or more; false when
/// the text did not fit.
fn put_cells(out: &mut super::messages::MsgBuf, text: &str, n: &mut i64) -> bool {
    for g in super::graphemes::iter(text) {
        let c = g.chars().next().unwrap_or(' ');
        // (`transchar` draws a Tab as it is for the text; a message shows it `^I`.)
        let t = if c == '\t' {
            Some("^I".to_string())
        } else {
            super::graphemes::transchar(c)
        };
        let cells = t.as_ref().map_or_else(
            || super::graphemes::count_cells(&c.to_string()),
            String::len,
        );
        *n -= cells as i64;
        if *n < 0 {
            return false;
        }
        match t {
            // `msg_outtrans_len`: a char drawn as `^X` or `<xx>` is in `SpecialKey`.
            Some(t) if g.len() == c.len_utf8() => out.puts_hl(&t, "SpecialKey"),
            _ => out.puts(&super::graphemes::transstr(g)),
        }
    }
    true
}

#[cfg(test)]
mod tests {
    use super::*;

    fn chars(text: &str) -> Reg {
        Reg {
            text: text.into(),
            kind: RegKind::Char,
        }
    }

    fn text(r: &Registers, name: char) -> Option<&str> {
        r.peek(name).map(|r| r.text.as_str())
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn yanks_deletes_and_named_registers() {
        let mut r = Registers::default();
        r.store(None, chars("y1"), true, false);
        assert_eq!(
            (text(&r, '"'), text(&r, '0'), text(&r, '1')),
            (Some("y1"), Some("y1"), None)
        );
        for i in 1..=10 {
            r.store(
                None,
                Reg {
                    text: format!("d{i}\n"),
                    kind: RegKind::Line,
                },
                false,
                false,
            );
        }
        assert_eq!(
            (text(&r, '1'), text(&r, '9'), text(&r, '0')),
            (Some("d10\n"), Some("d2\n"), Some("y1"))
        );
        // A delete inside a line is the small delete register, no history.
        r.store(None, chars("s"), false, false);
        assert_eq!(
            (text(&r, '-'), text(&r, '"'), text(&r, '1')),
            (Some("s"), Some("s"), Some("d10\n"))
        );
        // The black hole changes nothing, a named register takes a delete and the history too over a line break.
        r.store(Some('_'), chars("x"), false, false);
        assert_eq!(text(&r, '"'), Some("s"));
        r.store(Some('a'), chars("n"), true, false);
        assert_eq!(
            (text(&r, 'a'), text(&r, '"'), text(&r, '0')),
            (Some("n"), Some("n"), Some("y1"))
        );
        r.store(Some('A'), chars("m"), false, false);
        assert_eq!(
            (text(&r, 'a'), text(&r, '"'), text(&r, '1')),
            (Some("nm"), Some("nm"), Some("d10\n"))
        );
        // A named register is the unnamed one until the history takes the delete (not when it appended).
        r.store(
            Some('c'),
            Reg {
                text: "l1\n".into(),
                kind: RegKind::Line,
            },
            false,
            false,
        );
        assert_eq!(
            (text(&r, 'c'), text(&r, '1'), text(&r, '"')),
            (Some("l1\n"), Some("l1\n"), Some("l1\n"))
        );
        r.store(
            Some('A'),
            Reg {
                text: "l2\n".into(),
                kind: RegKind::Line,
            },
            false,
            false,
        );
        assert_eq!(
            (text(&r, '1'), text(&r, '"')),
            (Some("l2\n"), text(&r, 'a'))
        );
        r.store(Some('a'), chars("n"), true, false);
        r.store(Some('A'), chars("m"), true, false);
        r.store(
            Some('A'),
            Reg {
                text: "l\n".into(),
                kind: RegKind::Line,
            },
            true,
            false,
        );
        assert_eq!(
            r.get('a'),
            Some(&Reg {
                text: "nm\nl\n".into(),
                kind: RegKind::Line
            })
        );
        r.store(Some('B'), chars("b"), true, false);
        assert_eq!(text(&r, 'b'), Some("b"));
        r.store(Some('"'), chars("q"), true, false);
        assert_eq!(text(&r, '0'), Some("q"));
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn clipboard_register() {
        let mut r = Registers::default();
        r.store(Some('*'), chars("hi"), true, false);
        assert_eq!(
            (r.clipboard.as_deref(), text(&r, '"')),
            (Some("hi"), Some("hi"))
        );
        assert_eq!(osc52("hi"), "\x1b]52;c;aGk=\x07");
        // Writing does not make `"+` readable: reads go to the terminal.
        assert_eq!(r.get('+'), None);
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn osc52_replies() {
        assert_eq!(
            parse_osc52_reply(b"\x1b]52;c;aGk=\x07").as_deref(),
            Some("hi")
        );
        assert_eq!(
            parse_osc52_reply(b"junk\x1b]52;p;aGk=\x1b\\").as_deref(),
            Some("hi")
        );
        assert_eq!(parse_osc52_reply(b"\x1b]52;c;aGk=").as_deref(), None);
        assert_eq!(parse_osc52_reply(b"\x1b]52;c;!!\x07").as_deref(), None);
        assert_eq!(parse_osc52_reply(b"\x1b]52;c;/w==\x07").as_deref(), None);
        assert_eq!(parse_osc52_reply(b"\x1b]11;rgb:0/0/0\x07").as_deref(), None);
        assert_eq!(parse_osc52_reply(b"\x1b]52;c;\x07").as_deref(), Some(""));
    }
}
