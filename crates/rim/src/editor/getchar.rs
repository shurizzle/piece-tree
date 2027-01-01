//! The typeahead and the mappings it goes through: the mapping part of `getchar.c` (`handle_mapping`, the timeout of
//! `vgetorpeek`, `flush_buffers(FLUSH_MINIMAL)`, `save_typeahead`).
//!
//! Neovim pulls keys from one buffer, `typebuf`. The editor here is pushed its keys one by one (`Editor::key`), so `tb`
//! holds only what has not been given to a command yet: a typed key that starts a mapping and waits for the rest of
//! it, and the right side a mapping has just put in front of the keys still to come. A macro, `:normal` and `.` run their
//! keys one by one through `key` as before; they put the typeahead aside while they run (`tb_save`), so what is waiting
//! comes after their keys, as Neovim inserts them at the head of the buffer.

use std::collections::VecDeque;
use std::mem;
use std::time::{Duration, Instant};

use crate::keys::{KeyCode, KeyEvent, KeyModifiers};

use super::Editor;
use super::Mode;
use super::mapping::{
    CMDLINE, INSERT, K_COMMAND, K_IGNORE, K_PLUG, K_SNR, LANGMAP, MKey, MapBlock, MapTable, NORMAL,
    OP_PENDING, Remap, VISUAL,
};
use super::parse;
use super::script::{
    ALT, CTRL, K_S_TAB, SHIFT, key_number, simplify_key, special_codes, table_name, unsimplify_key,
};
use super::script::{Value, value::Enc};

/// `K_BS`.
const K_BS: i32 = -25195;

/// The keys that are no keys of the terminal travel as `F` keys of numbers no terminal has (the wheel ones are 240 and up).
const PSEUDO_F: [(u8, i32); 4] = [
    (230, K_PLUG),
    (231, K_SNR),
    (232, K_IGNORE),
    (233, K_COMMAND),
];

/// The mouse keys of `mouse_key` travel as `F` keys too: `MOUSE_KEY + 16 * (clicks - 1) + ` the place of the name here.
pub(super) const MOUSE_KEY: u8 = 160;
pub(super) const MOUSE_NAMES: [&str; 16] = [
    "LeftMouse",
    "LeftDrag",
    "LeftRelease",
    "MiddleMouse",
    "MiddleDrag",
    "MiddleRelease",
    "RightMouse",
    "RightDrag",
    "RightRelease",
    "X1Mouse",
    "X1Drag",
    "X1Release",
    "X2Mouse",
    "X2Drag",
    "X2Release",
    "MouseMove",
];

/// Whether a key is one of those.
pub(super) fn is_pseudo(ev: KeyEvent) -> bool {
    matches!(ev.code, KeyCode::Function(230..=233))
}

/// The place of the keys that are not a char in a string (Neovim has them as the bytes `K_SPECIAL` and two more): a char of the
/// private use planes, from the number of the key and its modifiers.
const SPECIAL_BASE: u32 = 0xF0000;
const MODCHAR_BASE: u32 = 0x10_0000;

/// The modifiers of a key in four bits (Shift, Ctrl, Alt, Command), and back.
fn mods4(mods: u32) -> u32 {
    u32::from(mods & SHIFT != 0)
        | u32::from(mods & CTRL != 0) << 1
        | u32::from(mods & ALT != 0) << 2
        | u32::from(mods & 0x80 != 0) << 3
}

fn unmods4(n: u32) -> u32 {
    [SHIFT, CTRL, ALT, 0x80]
        .iter()
        .enumerate()
        .filter(|(i, _)| n >> i & 1 != 0)
        .fold(0, |a, (_, m)| a | m)
}

static CODES: std::sync::LazyLock<Vec<i32>> = std::sync::LazyLock::new(special_codes);

/// The char a key is in a string, when it is not a char with no modifier (`"\<F5>"`, `"\<M-a>"`).
pub(super) fn mkey_char(k: MKey) -> Option<char> {
    // The cursor keys and the wheel have chars of their own, the ones of registers.
    if let Some(c) = event_of(k)
        .filter(|ev| ev.modifiers.is_empty())
        .and_then(parse::key_char)
        .filter(|&c| is_old_key_char(c))
    {
        return Some(c);
    }
    if k.code >= 0 {
        let c = u32::try_from(k.code).ok().filter(|&c| c < 256)?;
        let m = mods4(k.mods);
        return if m == 0 {
            char::from_u32(c)
        } else {
            char::from_u32(MODCHAR_BASE + m * 256 + c)
        };
    }
    let i = CODES.binary_search(&k.code).ok()?;
    // The clicks of a mouse key (`MOD_MASK_2CLICK`...) go above the four modifiers.
    char::from_u32(
        SPECIAL_BASE + u32::try_from(i).ok()? * 64 + mods4(k.mods) + (k.mods >> 5 & 3) * 16,
    )
}

/// The chars `parse.rs` has had for keys from the start: the cursor keys of a register, the wheel, `Ctrl+Home` and `Ctrl+End`.
fn is_old_key_char(c: char) -> bool {
    matches!(c as u32, 0xE200..=0xE208 | 0xE300..=0xE30B) || parse::is_ctrl_home_end_char(c)
}

/// The key a char of `mkey_char` is.
pub(super) fn char_mkey(c: char) -> Option<MKey> {
    let u = c as u32;
    if is_old_key_char(c) {
        return parse::text_keys(&c.to_string())
            .first()
            .map(|&ev| mkey_of(ev));
    }
    if (MODCHAR_BASE..MODCHAR_BASE + 16 * 256).contains(&u) {
        let n = u - MODCHAR_BASE;
        return Some(MKey {
            code: i32::try_from(n % 256).ok()?,
            mods: unmods4(n / 256),
        });
    }
    if (SPECIAL_BASE..SPECIAL_BASE + 64 * CODES.len() as u32).contains(&u) {
        let n = u - SPECIAL_BASE;
        return Some(MKey {
            code: *CODES.get(usize::try_from(n / 64).ok()?)?,
            mods: unmods4(n % 16) | (n % 64 / 16) << 5,
        });
    }
    None
}

/// What Neovim's string has for a key that is no char: `K_SPECIAL` and two bytes, behind `K_SPECIAL`, `KS_MODIFIER` and the modifiers when
/// there are some.
pub(super) fn key_bytes(k: MKey) -> Vec<u8> {
    let mut v = Vec::new();
    let m = [
        (SHIFT, 0x02u8),
        (CTRL, 0x04),
        (ALT, 0x08),
        (0x20, 0x20),
        (0x40, 0x40),
        (0x80, 0x80),
    ]
    .iter()
    .filter(|(b, _)| k.mods & b != 0)
    .fold(0, |a, (_, x)| a | x);
    if m != 0 {
        v.extend([0x80, 0xfc, m]);
    }
    match k.code {
        c if c < 0 => v.extend([0x80, (-c & 0xff) as u8, ((-c >> 8) & 0xff) as u8]),
        c => v.extend(
            char::from_u32(c as u32)
                .map(|c| c.to_string())
                .unwrap_or_default()
                .bytes(),
        ),
    }
    v
}

/// Reads a key of the terminal for `getchar()`: it draws the screen if it waits, takes what the loop gets, and gives `None` when `wait` ends.
pub type KeyReader = Box<dyn FnMut(&mut Editor, Option<Duration>, bool) -> Option<KeyEvent>>;

/// Runs the loop for a while (`:sleep`): it draws the screen first, runs what is scheduled, and ends early on `CTRL-C`, which it takes; the
/// other keys stay where they are, for after.
pub type Sleeper = Box<dyn FnMut(&mut Editor, Duration)>;
/// Draws, then waits at most the time for input: true when input came (`char_avail()` in a loop with `os_delay`).
pub type Waiter = Box<dyn FnMut(&mut Editor, Duration) -> bool>;
/// What `Editor::poll_input` asks the terminal, `true` to take the event.
pub type Poller = Box<dyn FnMut(&mut Editor, bool) -> Option<Option<KeyEvent>>>;
/// `ui_flush` before a search that may take long: the screen as it is (the command line typed) is drawn.
pub type Flusher = Box<dyn FnMut(&mut Editor)>;

/// A key waiting to be given to a command.
#[derive(Clone, Copy, Debug)]
pub(super) struct TKey {
    /// What the command gets; none for a key that is no key of the terminal (`<Plug>`, `<Cmd>`, `<SNR>`).
    pub ev: Option<KeyEvent>,
    pub key: MKey,
    /// `tb_noremap`: whether a mapping may take this key.
    pub remap: Remap,
    /// Typed by the user, not made by a mapping or taken from a register: what `q` records.
    pub typed: bool,
    /// Put there by a mapping (`tb_maplen`): an error takes it away, the keys typed stay.
    pub mapped: bool,
    /// Inside a paste a register or a redo puts again: no mapping and no abbreviation takes it (`paste_repeat` has `no_mapping`).
    pub paste: bool,
    /// Put there by a `<silent>` mapping (`tb_silent`): a command line it types is not drawn (`cmd_silent`).
    pub silent: bool,
}

/// The key a terminal gave, as a mapping sees it (`<C-A>` is the char 1, `<S-Left>` is `K_S_LEFT`).
pub(super) fn mkey_of(ev: KeyEvent) -> MKey {
    let m = ev.modifiers;
    let mut mods = if m.contains(KeyModifiers::ALT) {
        ALT
    } else {
        0
    };
    let plain = |code: i32, mods: u32| MKey { code, mods };
    let special = |name: &str, mut mods: u32| {
        if m.contains(KeyModifiers::SHIFT) {
            mods |= SHIFT;
        }
        if m.contains(KeyModifiers::CONTROL) {
            mods |= CTRL;
        }
        let code = simplify_key(key_number(name).unwrap_or(0), &mut mods);
        plain(code, mods)
    };
    match ev.code {
        KeyCode::Char(c) if m.contains(KeyModifiers::CONTROL) => match parse::normal_char(ev) {
            // `extract_modifiers` keeps the Shift of `<C-S-a>`, `merge_modifiers` only takes the Ctrl into the char.
            Some(n) if c.is_ascii_alphabetic() && m.contains(KeyModifiers::SHIFT) => {
                plain(n as i32, mods | SHIFT)
            }
            Some(n) => plain(n as i32, mods),
            None => {
                mods |= CTRL;
                plain(c as i32, mods)
            }
        },
        KeyCode::Char(c) => plain(c as i32, mods),
        KeyCode::Enter => plain(13, mods),
        KeyCode::Escape => plain(27, mods),
        KeyCode::Tab if m.contains(KeyModifiers::SHIFT) => plain(K_S_TAB, mods),
        KeyCode::Tab => plain(9, mods),
        KeyCode::BackTab => plain(K_S_TAB, mods),
        KeyCode::Backspace => plain(K_BS, mods),
        KeyCode::Up => special("Up", mods),
        KeyCode::Down => special("Down", mods),
        KeyCode::Left => special("Left", mods),
        KeyCode::Right => special("Right", mods),
        KeyCode::Home => special("Home", mods),
        KeyCode::End => special("End", mods),
        KeyCode::PageUp => special("PageUp", mods),
        KeyCode::PageDown => special("PageDown", mods),
        KeyCode::Insert => special("Insert", mods),
        KeyCode::Delete => special("Del", mods),
        // The wheel keys of `parse.rs`: the direction, and no modifier, Shift or Ctrl.
        KeyCode::Function(n) if n >= parse::WHEEL_KEY => {
            let i = n - parse::WHEEL_KEY;
            let name = [
                "ScrollWheelUp",
                "ScrollWheelDown",
                "ScrollWheelLeft",
                "ScrollWheelRight",
            ][usize::from(i % 4)];
            let mut mods = mods;
            mods |= [0, SHIFT, CTRL][usize::from(i / 4).min(2)];
            let code = simplify_key(key_number(name).unwrap_or(0), &mut mods);
            plain(code, mods)
        }
        KeyCode::Function(n) if (MOUSE_KEY..MOUSE_KEY + 64).contains(&n) => {
            let i = usize::from(n - MOUSE_KEY);
            // The clicks are the modifiers `MOD_MASK_2CLICK`... (`<2-LeftMouse>`).
            special(MOUSE_NAMES[i % 16], mods | (i as u32 / 16) << 5)
        }
        KeyCode::Function(n) if PSEUDO_F.iter().any(|&(f, _)| f == n) => plain(
            PSEUDO_F
                .iter()
                .find(|&&(f, _)| f == n)
                .map_or(0, |&(_, c)| c),
            0,
        ),
        KeyCode::Function(n) => special(&format!("F{n}"), mods),
        _ => plain(0, mods),
    }
}

/// What a command gets for a key of a mapping; none for the keys that are not keys of the terminal.
pub(super) fn event_of(k: MKey) -> Option<KeyEvent> {
    let alt = if k.mods & ALT != 0 {
        KeyModifiers::ALT
    } else {
        KeyModifiers::NONE
    };
    if k.code >= 0 {
        let c = char::from_u32(k.code as u32)?;
        let mut m = alt;
        if k.mods & CTRL != 0 {
            m |= KeyModifiers::CONTROL;
        }
        if k.mods & SHIFT != 0 {
            m |= KeyModifiers::SHIFT;
        }
        if k.mods & CTRL != 0 && c.is_ascii_alphabetic() {
            return Some(KeyEvent::new(KeyCode::Char(c.to_ascii_lowercase()), m));
        }
        let mut ev = parse::text_keys(&c.to_string()).into_iter().next()?;
        ev.modifiers |= m;
        return Some(ev);
    }
    match k.code {
        K_BS => return Some(KeyEvent::new(KeyCode::Backspace, alt)),
        K_S_TAB => return Some(KeyEvent::new(KeyCode::BackTab, KeyModifiers::SHIFT | alt)),
        K_SNR | K_PLUG | K_IGNORE | K_COMMAND => {
            return PSEUDO_F
                .iter()
                .find(|&&(_, c)| c == k.code)
                .map(|&(f, _)| KeyEvent::new(KeyCode::Function(f), KeyModifiers::NONE));
        }
        _ => {}
    }
    let mut mods = k.mods;
    let base = unsimplify_key(k.code, &mut mods);
    let name = table_name(base)?;
    let shift_ctrl = [(SHIFT, KeyModifiers::SHIFT), (CTRL, KeyModifiers::CONTROL)]
        .iter()
        .filter(|(m, _)| mods & m != 0)
        .fold(alt, |a, (_, m)| a | *m);
    if let Some(i) = MOUSE_NAMES.iter().position(|&x| x == name) {
        let clicks = (mods >> 5 & 3) as u8;
        return Some(KeyEvent::new(
            KeyCode::Function(MOUSE_KEY + 16 * clicks + i as u8),
            shift_ctrl,
        ));
    }
    if let Some(dir) = name.strip_prefix("ScrollWheel") {
        let d = ["Up", "Down", "Left", "Right"]
            .iter()
            .position(|&x| x == dir)? as u8;
        let m = if mods & SHIFT != 0 {
            1
        } else if mods & CTRL != 0 {
            2
        } else {
            0
        };
        return Some(KeyEvent::new(
            KeyCode::Function(parse::WHEEL_KEY + 4 * m + d),
            alt,
        ));
    }
    let code = match name.to_ascii_lowercase().as_str() {
        "up" | "xup" | "kup" => KeyCode::Up,
        "down" | "xdown" | "kdown" => KeyCode::Down,
        "left" | "xleft" | "kleft" => KeyCode::Left,
        "right" | "xright" | "kright" => KeyCode::Right,
        "home" | "xhome" | "zhome" | "khome" => KeyCode::Home,
        "end" | "xend" | "zend" | "kend" => KeyCode::End,
        "pageup" | "kpageup" => KeyCode::PageUp,
        "pagedown" | "kpagedown" => KeyCode::PageDown,
        "insert" | "kinsert" => KeyCode::Insert,
        "del" | "kdel" => KeyCode::Delete,
        "bs" => KeyCode::Backspace,
        "tab" => KeyCode::Tab,
        "kenter" => KeyCode::Enter,
        f => KeyCode::Function(
            f.strip_prefix('f')
                .or_else(|| f.strip_prefix("xf"))?
                .parse()
                .ok()?,
        ),
    };
    Some(KeyEvent::new(code, shift_ctrl))
}

/// The text of keys in an expression (`<expr>`): chars as they are, the others as `mkey_char` gives them.
fn keys_text(keys: &[MKey]) -> String {
    keys.iter()
        .map(|&k| {
            if k.code >= 0 && k.mods == 0 {
                char::from_u32(k.code as u32).unwrap_or('\u{fffd}')
            } else {
                mkey_char(k).unwrap_or('\u{fffd}')
            }
        })
        .collect()
}

/// The keys of a string: the ones `text_keys` knows, and the chars as they are.
fn text_mkeys(s: &str) -> Vec<TKey> {
    parse::text_keys(s)
        .into_iter()
        .map(|ev| TKey {
            ev: Some(ev),
            key: mkey_of(ev),
            remap: Remap::Yes,
            typed: false,
            mapped: true,
            paste: false,
            silent: false,
        })
        .collect()
}

/// A command in Normal or Visual mode that waits for one more char (`f`, `r`, `"`, `g`, `z`, `di`...): the char is not mapped
/// (`++no_mapping` of `normal_cmd`).
fn wants_char(pending: &str) -> bool {
    let mut it = pending.chars().peekable();
    // Registers and counts in front.
    loop {
        match it.peek() {
            Some('"') => {
                it.next();
                if it.next().is_none() {
                    return true;
                }
            }
            Some(c) if c.is_ascii_digit() => {
                it.next();
            }
            _ => break,
        }
    }
    let Some(c) = it.next() else { return false };
    let rest: String = it.collect();
    // The char of a motion or an object: after an operator, or in Visual mode.
    let motion = |m: &str| {
        let m = m.trim_start_matches(|c: char| c.is_ascii_digit());
        let mut it = m.chars();
        matches!(
            (it.next(), it.next()),
            (
                Some('f' | 'F' | 't' | 'T' | '\'' | '`' | 'g' | 'z' | '[' | ']' | 'i' | 'a' | '"'),
                None
            )
        )
    };
    match c {
        'f' | 'F' | 't' | 'T' | 'r' | 'm' | '\'' | '`' | '@' | 'q' | '[' | ']' | 'Z' | 'g'
        | 'z'
            if rest.is_empty() =>
        {
            true
        }
        'd' | 'c' | 'y' | '<' | '>' | '!' => motion(&rest),
        'g' if matches!(rest.chars().next(), Some('u' | 'U' | '~')) => motion(&rest[1..]),
        'z' if rest.starts_with('f') => motion(&rest[1..]),
        _ => false,
    }
}

impl Editor {
    /// A key typed, replayed or given by a command: it goes through the mappings, then it is run (`key_exec`).
    pub fn key(&mut self, key: KeyEvent) -> bool {
        // `normal_check`: `msg_scroll = false` before the main loop reads a key (an error of the last command set it).
        if self.key_depth == 0 && self.scripts.depth == 0 {
            self.msgs.scroll = false;
        }
        // `state_no_longer_safe("key typed")`.
        self.was_safe = false;
        self.key_depth += 1;
        let go = self.key_in(key);
        self.key_depth -= 1;
        if go && self.key_depth == 0 {
            self.tb_run_pushed();
        }
        let go = if go
            && self.key_depth == 0
            && !self.scripts.feedq.is_empty()
            && self.scripts.depth == 0
        {
            self.run_feedq()
        } else {
            go
        };
        // `open_cmdwin_event`: deferred until the typeahead is done.
        if go
            && self.key_depth == 0
            && self.cmdwin_pending.is_some()
            && self.tb.is_empty()
            && self.scripts.feedq.is_empty()
        {
            self.run_cmdwin_pending();
            if !self.scripts.feedq.is_empty() && self.scripts.depth == 0 {
                return self.run_feedq();
            }
        }
        // Back in the main loop: `normal_check_stuff_buffer`.
        if self.key_depth == 0 {
            self.check_wait_return();
        }
        go
    }

    /// The keys `feedkeys()` queued, run now that the command that queued them is done (they are in the typeahead after the
    /// keys that were typed).
    pub(super) fn run_feedq(&mut self) -> bool {
        let mut go = true;
        while go && !self.scripts.feedq.is_empty() {
            let q = mem::take(&mut self.scripts.feedq);
            let mut i = 0;
            while i < q.len() && go {
                // The keys of a call go together, so a mapping sees them all.
                let (noremap, typed) = (q[i].1, q[i].2);
                let n = q[i..]
                    .iter()
                    .take_while(|k| (k.1, k.2) == (noremap, typed))
                    .count();
                let keys: Vec<KeyEvent> = q[i..i + n].iter().map(|k| k.0).collect();
                let outer = mem::replace(
                    &mut self.input_remap,
                    if noremap { Remap::None } else { Remap::Yes },
                );
                go = self.feed_keys(&keys, typed, false);
                self.input_remap = outer;
                i += n;
            }
        }
        go
    }

    fn key_in(&mut self, key: KeyEvent) -> bool {
        if self.tb.is_empty()
            && self.maps.is_empty()
            && self.buf.maps.is_empty()
            && self.abbrs.is_empty()
            && self.buf.abbrs.is_empty()
            && !is_pseudo(key)
        {
            return self.key_exec(key);
        }
        let typed = !self.replaying && self.macro_depth == 0 && !self.mapped_exec;
        self.tb.push_back(TKey {
            ev: Some(key),
            key: mkey_of(key),
            remap: self.input_remap,
            typed,
            mapped: false,
            paste: false,
            silent: false,
        });
        self.drain(false, false)
    }

    /// The mode the mappings of the next key are looked up for (`get_real_state`); none when it is not mapped: a command waits
    /// for a char, Insert mode for a char after `Ctrl-V`.
    fn map_state(&self) -> Option<u16> {
        // `:lmap` mappings are used while the input of the buffer says so (`Ctrl+^`).
        let o = &self.buf.opts;
        let lang_insert = o.iminsert == 1;
        let lang_search = (if o.imsearch == -1 {
            o.iminsert
        } else {
            o.imsearch
        }) == 1;
        if self.insert_pending.is_some() || self.line_pending.is_some() {
            return None;
        }
        match &self.mode {
            // The char a command waits for is not mapped, but language mappings are used for it.
            Mode::Normal if wants_char(&self.pending) => lang_insert.then_some(LANGMAP),
            Mode::Normal if parse::op_pending(&self.npending()) => Some(OP_PENDING),
            Mode::Normal => Some(NORMAL),
            Mode::Visual(_) if wants_char(&self.pending) || self.pending.ends_with(['i', 'a']) => {
                lang_insert.then_some(LANGMAP)
            }
            Mode::Visual(_) => Some(if self.select {
                super::mapping::SELECT
            } else {
                VISUAL
            }),
            Mode::Insert => Some(INSERT | if lang_insert { LANGMAP } else { 0 }),
            Mode::Search(_) => Some(CMDLINE | if lang_search { LANGMAP } else { 0 }),
            Mode::Command(_) if self.input_line.as_ref().is_some_and(|i| i.no_mapping) => None,
            Mode::Command(_) => Some(CMDLINE | if self.cmd_lang { LANGMAP } else { 0 }),
            Mode::Expr(_) => Some(CMDLINE),
            Mode::Confirm => None,
        }
    }

    /// `handle_mapping`: what the keys at the head of the typeahead are. `timed_out`: a mapping that is only started is not
    /// waited for.
    pub(super) fn match_front(&self, timed_out: bool) -> Front {
        let Some(first) = self.tb.front().copied() else {
            return Front::Pass;
        };
        // A key that no mapping may take, except a `<Plug>` one: that is what `<Plug>` is for.
        if first.remap == Remap::None && first.key.code != K_PLUG {
            return Front::Pass;
        }
        let Some(mode) = self.map_state() else {
            return Front::Pass;
        };
        // No mappings in Insert mode or on a command line with 'paste'.
        if self.buf.opts.paste && mode & (INSERT | CMDLINE) != 0 {
            return Front::Pass;
        }
        // `at_ins_compl_key`: a key of the mode of Ctrl+X is not mapped.
        if first.ev.is_some_and(|ev| self.at_ins_compl_key(ev)) {
            return Front::Pass;
        }
        // `no_zero_mapping`: a `0` that goes on a count is not a key to map.
        let no_zero = matches!(self.mode, Mode::Normal | Mode::Visual(_)) && {
            let run: String = self
                .pending
                .chars()
                .rev()
                .take_while(char::is_ascii_digit)
                .collect();
            !run.is_empty() && !run.ends_with('0')
        };
        // Language mappings come first when they are in use; the others are looked at when none of them takes the keys.
        if mode & LANGMAP != 0 && mode != LANGMAP {
            match self.scan_maps(LANGMAP, first, no_zero, timed_out) {
                Front::Pass => {}
                f => return f,
            }
            return self.scan_maps(mode & !LANGMAP, first, no_zero, timed_out);
        }
        self.scan_maps(mode, first, no_zero, timed_out)
    }

    /// The mappings of `mode` for the keys at the head of the typeahead: the part of `handle_mapping` that walks the lists.
    fn scan_maps(&self, mode: u16, first: TKey, no_zero: bool, timed_out: bool) -> Front {
        let tb_len = self.tb.len();
        let mut found: Option<(&MapBlock, usize)> = None;
        for table in [&self.buf.maps, &self.maps] {
            for mp in table.bucket(mode, first.key) {
                // `:lmap` mappings are for what is typed.
                if mp.lhs[0] != first.key
                    || mp.mode & mode == 0
                    || (no_zero && mp.lhs[0] == MKey::ch('0'))
                    || (mp.mode & mode == LANGMAP && first.mapped)
                {
                    continue;
                }
                let keylen = mp.lhs.len();
                let mut mlen = 1;
                while mlen < tb_len && mlen < keylen && mp.lhs[mlen] == self.tb[mlen].key {
                    mlen += 1;
                }
                if !(mlen == keylen || (mlen == tb_len && tb_len < keylen)) {
                    continue;
                }
                // A key that no mapping may take, or that only the mappings of a script may.
                if self.tb.iter().take(mlen).any(|t| {
                    (t.remap == Remap::None && mp.lhs[0].code != K_PLUG)
                        || (t.remap == Remap::Script && mp.lhs[0].code != K_SNR)
                }) {
                    continue;
                }
                if keylen > tb_len {
                    // Only the start of it is typed: wait for the rest, unless a `<nowait>` one was found.
                    if !timed_out && !found.is_some_and(|(m, _)| m.nowait) {
                        return Front::Wait;
                    }
                } else if keylen > found.map_or(0, |(_, l)| l) {
                    found = Some((mp, keylen));
                }
            }
        }
        match found {
            Some((mp, len)) => Front::Expand(mp.clone(), len),
            None => Front::Pass,
        }
    }

    /// Runs the keys that are ready. `timed_out`: the first decision does not wait for a mapping; `always`: none does (the
    /// keys of a `:normal` are all there is).
    fn drain(&mut self, timed_out: bool, always: bool) -> bool {
        self.map_deadline = None;
        let mut timed_out = timed_out || always;
        // The line of `input()` that has its answer leaves the keys after it to the command that called it.
        while !self.tb.is_empty() && !self.input_line.as_ref().is_some_and(|i| i.result.is_some()) {
            // `may_sync_undo`: a typed key syncs undo; in Insert mode only after a cursor key.
            if self.tb.front().is_some_and(|t| t.typed)
                && self.mode == Mode::Insert
                && self.arrow_used
            {
                self.u_sync(false);
            }
            self.vcount_prepare();
            let front = self.match_front(timed_out);
            timed_out = always;
            match front {
                Front::Wait => {
                    let o = &self.buf.opts;
                    self.map_deadline = o.timeout.then(|| {
                        Instant::now() + Duration::from_millis(o.timeoutlen.max(0) as u64)
                    });
                    break;
                }
                Front::Expand(mp, len) => self.expand(&mp, len),
                Front::Pass => {
                    let t = self.tb.pop_front().expect("not empty");
                    self.mapdepth = 0;
                    // The keys an abbreviation put there are not abbreviated (`tb_no_abbr_cnt`).
                    if self.no_abbr > 0 {
                        self.no_abbr -= 1;
                    } else if !t.paste {
                        match self.abbreviate(&t) {
                            Abbr::Done => continue,
                            // `Ctrl+]` is for the abbreviation only.
                            Abbr::Swallow => continue,
                            Abbr::No => {}
                        }
                    }
                    if !self.run_tkey(t) {
                        return false;
                    }
                    if self.macro_abort {
                        // A register that calls itself: what is left of it goes.
                        self.flush_mapped();
                        break;
                    }
                }
            }
        }
        // `insert_check` before the first key of Insert mode: 'autocomplete' from the char before the cursor.
        if self.tb.is_empty() && mem::take(&mut self.ins_just_started) && self.mode == Mode::Insert
        {
            self.ins_compl_init_get_longest();
            self.may_trigger_autocomplete(None);
        }
        true
    }

    /// `check_abbr`: a key that ends a word in Insert mode or on a command line, with an abbreviation before it: the abbreviation is taken
    /// back with `<BS>` and its right side is typed in its place, then the key. True when it was so (the key is back in the typeahead).
    fn abbreviate(&mut self, t: &TKey) -> Abbr {
        if self.insert_pending.is_some() || self.line_pending.is_some() {
            return Abbr::No;
        }
        let Some(ev) = t.ev else { return Abbr::No };
        let ctrl_rsb = (matches!(ev.code, KeyCode::Char(']' | '5'))
            && ev.modifiers.contains(KeyModifiers::CONTROL))
            || ev.code == KeyCode::Char('\x1d');
        // `Ctrl+]` after `Ctrl+X` is the completion of tags (`ins_compl_prep`, then `docomplete` of `insert_handle_key`).
        if ctrl_rsb
            && self.mode == Mode::Insert
            && matches!(
                self.compl.mode,
                super::insexpand::Cx::NotDefinedYet | super::insexpand::Cx::Tags
            )
        {
            return Abbr::No;
        }
        // `echeck_abbr`, `ccheck_abbr`: no abbreviations with 'paste'.
        if self.buf.opts.paste {
            return Abbr::No;
        }
        let (state, before, mincol) = match &self.mode {
            Mode::Insert => {
                let text = self.buf.doc.text();
                let start = text.line_to_offset(self.win.line);
                let before = text.slice(start..self.offset()).into_owned();
                // The word has to be typed in this insert, on the line it began.
                let min = self
                    .abbr_min
                    .or(self.ins_start)
                    .filter(|p| p.0 == self.win.line)
                    .map_or(0, |p| self.line_byte(p.0, p.1));
                (INSERT, before, min)
            }
            Mode::Command(_) | Mode::Search(_) => {
                let pos = self.line_pos;
                (CMDLINE, self.line_buf()[..pos].to_string(), 0)
            }
            _ => return Abbr::No,
        };
        let plain = !ev
            .modifiers
            .intersects(KeyModifiers::CONTROL | KeyModifiers::ALT);
        let kw = self.buf.opts.kw;
        let keyword = |c: char| super::wordclass::iswordc(c, &kw);
        // What ends a word: a char that is not a keyword one; in Insert mode also `<Esc>`, `<CR>`, `<Tab>` and `Ctrl+O`; `Ctrl+]` always.
        let printable = match ev.code {
            KeyCode::Char(c) if plain && c >= ' ' => !keyword(c),
            _ => false,
        };
        let control = ctrl_rsb
            || (state == INSERT
                && (matches!(ev.code, KeyCode::Escape | KeyCode::Tab)
                    || (ev.code == KeyCode::Char('o')
                        && ev.modifiers.contains(KeyModifiers::CONTROL))))
            || ev.code == KeyCode::Enter;
        if !printable && !control {
            return Abbr::No;
        }
        // The word before the cursor: with a keyword char last, the chars of its kind; with another one last, anything but a blank.
        let chars: Vec<(usize, char)> = before.char_indices().collect();
        let Some(&(_, last)) = chars.last() else {
            return Abbr::No;
        };
        let non_id = !keyword(last);
        // An abbreviation that ends in a char that is no keyword one only waits for a key that is no char to type.
        if non_id && printable {
            return Abbr::No;
        }
        let is_id = chars.len() < 2 || keyword(chars[chars.len() - 2].1);
        let mut i = chars.len() - 1;
        let mut start = chars[i].0;
        while chars[i].0 > mincol && i > 0 {
            i -= 1;
            let c = chars[i].1;
            if c == ' ' || c == '\t' || (!non_id && is_id != keyword(c)) {
                start = chars[i + 1].0;
                break;
            }
            start = chars[i].0;
        }
        let start = start.max(mincol);
        if start >= before.len() {
            return Abbr::No;
        }
        let word: Vec<char> = before[start..].chars().collect();
        let found = [&self.buf.abbrs, &self.abbrs]
            .into_iter()
            .flat_map(MapTable::iter_all)
            .find(|mp| {
                mp.mode & state != 0
                    && mp.lhs.len() == word.len()
                    && mp
                        .lhs
                        .iter()
                        .zip(&word)
                        .all(|(k, &c)| k.mods == 0 && k.code == c as i32)
            })
            .cloned();
        let Some(mp) = found else {
            return if ctrl_rsb { Abbr::Swallow } else { Abbr::No };
        };
        let rhs: Vec<TKey> = if mp.expr {
            self.vim_vars.borrow_mut().insert(
                "char".into(),
                Value::Str(
                    match ev.code {
                        KeyCode::Char(c) => c.to_string(),
                        _ => String::new(),
                    }
                    .as_str()
                    .into(),
                ),
            );
            self.scripts.textlock += 1;
            self.scripts.expr_map_lock += 1;
            let res = self
                .eval(&keys_text(&mp.rhs))
                .and_then(|v| self.str_chk(&v).ok_or_else(String::new));
            self.scripts.textlock -= 1;
            self.scripts.expr_map_lock -= 1;
            match res {
                Ok(s) => text_mkeys(&s)
                    .into_iter()
                    .map(|t| TKey {
                        silent: mp.silent,
                        ..t
                    })
                    .collect(),
                Err(e) => {
                    if !e.is_empty() {
                        self.error(e);
                    }
                    Vec::new()
                }
            }
        } else {
            mp.rhs
                .iter()
                .map(|&k| TKey {
                    ev: event_of(k),
                    key: k,
                    remap: mp.noremap,
                    typed: false,
                    mapped: true,
                    paste: false,
                    silent: mp.silent,
                })
                .collect()
        };
        let bs = TKey {
            ev: Some(KeyCode::Backspace.into()),
            key: MKey {
                code: K_BS,
                mods: 0,
            },
            remap: Remap::None,
            typed: false,
            mapped: true,
            paste: false,
            silent: false,
        };
        let mut put: Vec<TKey> = vec![bs; word.len()];
        put.extend(rhs.into_iter().map(|k| TKey {
            remap: if mp.noremap == Remap::None {
                Remap::None
            } else {
                k.remap
            },
            ..k
        }));
        let trigger_kept = !ctrl_rsb;
        if trigger_kept {
            put.push(*t);
        }
        self.no_abbr = put.len();
        for (i, k) in put.into_iter().enumerate() {
            self.tb.insert(i, k);
        }
        Abbr::Done
    }

    /// Puts the right side of a mapping where the left one was.
    fn expand(&mut self, mp: &MapBlock, len: usize) {
        self.mapdepth += 1;
        let consumed: Vec<TKey> = self.tb.drain(..len).collect();
        // The keys a mapping takes were typed and are not run: `q` has to record them here.
        if self.recording.is_some() {
            for t in consumed.iter().filter(|t| t.typed) {
                if let Some(ev) = t.ev {
                    self.macro_keys.push(ev);
                }
            }
        }
        if i64::try_from(self.mapdepth).is_ok_and(|d| d >= self.buf.opts.maxmapdepth) {
            self.error("E223: Recursive mapping");
            self.flush_mapped();
            self.mapdepth = 0;
            return;
        }
        let remap = mp.noremap;
        let keys: Vec<TKey> = if mp.expr {
            // The text and the windows may not change while the expression runs (`textlock`), and the cursor stays.
            self.scripts.textlock += 1;
            self.scripts.expr_map_lock += 1;
            let cursor = (self.win.line, self.win.col);
            let res = if let [k] = mp.rhs[..]
                && k.code == super::mapping::K_LUA
            {
                // A Lua callback of `<expr>` (`replace_keycodes`): the keys it gives.
                Ok(self.visual_search(k.mods == super::mapping::LUA_VISUAL_STAR))
            } else {
                self.eval(&keys_text(&mp.rhs)).and_then(|v| match v {
                    // A List or Dictionary is the text `string()` gives; a Funcref or a Blob is an error.
                    Value::List(_) | Value::Dict(_) => Ok(v.encode(Enc::String).0),
                    v => self.str_chk(&v).ok_or_else(String::new),
                })
            };
            (self.win.line, self.win.col) = cursor;
            self.scripts.textlock -= 1;
            self.scripts.expr_map_lock -= 1;
            match res {
                Ok(s) => text_mkeys(&s)
                    .into_iter()
                    .map(|t| TKey {
                        silent: mp.silent,
                        ..t
                    })
                    .collect(),
                Err(e) => {
                    if !e.is_empty() {
                        self.error(e);
                    }
                    Vec::new()
                }
            }
        } else {
            mp.rhs
                .iter()
                .map(|&k| TKey {
                    ev: event_of(k),
                    key: k,
                    remap,
                    typed: false,
                    mapped: true,
                    paste: false,
                    silent: mp.silent,
                })
                .collect()
        };
        // A right side that starts with the left one (`:map a ax`) does not map that start again.
        let same = !mp.expr && mp.rhs.len() >= len && mp.rhs[..len] == mp.lhs[..];
        for (i, t) in keys.into_iter().enumerate() {
            self.tb.insert(
                i,
                TKey {
                    remap: if same && i < len { Remap::None } else { remap },
                    ..t
                },
            );
        }
    }

    /// `ins_char_typebuf`: a char goes in front of the typeahead, as typed when the key that made it was.
    pub(super) fn ins_char_typebuf(&mut self, ev: KeyEvent) {
        self.tb.push_front(TKey {
            ev: Some(ev),
            key: mkey_of(ev),
            remap: Remap::Yes,
            typed: self.key_typed,
            mapped: false,
            paste: false,
            silent: false,
        });
    }

    /// `typeahead_noflush`: a key kept for the next command though the command was interrupted (`:` at `-- More --`): no mapping
    /// takes it, and it runs as soon as the command is done.
    pub(super) fn typeahead_noflush(&mut self, ev: KeyEvent) {
        self.tb.push_front(TKey {
            ev: Some(ev),
            key: mkey_of(ev),
            remap: Remap::None,
            typed: true,
            mapped: false,
            paste: false,
            silent: false,
        });
        self.tb_pushed = true;
    }

    /// `ins_typebuf` with `nottyped`: keys a menu item gives go in front of the typeahead, run when the command that is running is done.
    pub(super) fn ins_typebuf(&mut self, keys: &[MKey], remap: Remap) {
        for (i, &k) in keys.iter().enumerate() {
            self.tb.insert(
                i,
                TKey {
                    ev: event_of(k),
                    key: k,
                    remap,
                    typed: false,
                    mapped: true,
                    paste: false,
                    silent: false,
                },
            );
        }
        self.tb_pushed = true;
    }

    /// `inchar` of `vpeekc_any` while a command runs: the keys the terminal sent go to the end of the typeahead, typed, where the
    /// mappings see them; they run when the command is done. An event that is no key stops it and stays where it is.
    pub(super) fn typeahead_from_terminal(&mut self) {
        while let Some(Some(ev)) = self.poll_input(false) {
            self.poll_input(true);
            self.tb.push_back(TKey {
                ev: Some(ev),
                key: mkey_of(ev),
                remap: self.input_remap,
                typed: true,
                mapped: false,
                paste: false,
                silent: false,
            });
            self.tb_pushed = true;
        }
    }

    /// `vpeekc_any`: the first key of the typeahead once the mappings at its front are applied (a mapped key was not typed); none
    /// while a mapping waits for more keys.
    pub(super) fn peek_mapped(&mut self) -> Option<TKey> {
        loop {
            match self.match_front(false) {
                Front::Expand(mp, len) => self.expand(&mp, len),
                Front::Pass => return self.tb.front().copied(),
                Front::Wait => return None,
            }
        }
    }

    /// Runs what `ins_typebuf` put in front of the typeahead when no key is being handled to do it (a mouse event ends the command).
    pub(super) fn tb_run_pushed(&mut self) {
        if mem::take(&mut self.tb_pushed) {
            self.drain(false, false);
        }
    }

    /// `exec_normal_cmd` of a menu item: the keys run now, as `:normal` runs them.
    pub(super) fn run_mkeys(&mut self, keys: &[MKey], remap: Remap) {
        self.macro_depth += 1;
        self.ex_normal += 1;
        self.exec_normal += 1;
        if !matches!(self.mode, Mode::Visual(_)) {
            self.mode = Mode::Normal;
        }
        let saved = self.tb_save(remap);
        self.tb.extend(keys.iter().map(|&k| TKey {
            ev: event_of(k),
            key: k,
            remap,
            typed: false,
            mapped: true,
            paste: false,
            silent: false,
        }));
        self.drain(true, true);
        self.tb_flush();
        if self.mode != Mode::Normal && !matches!(self.mode, Mode::Visual(_)) {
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
        self.macro_depth -= 1;
        self.ex_normal -= 1;
        self.exec_normal -= 1;
    }

    /// `flush_buffers(FLUSH_MINIMAL)`: what a mapping put in front goes, the keys that were typed stay.
    fn flush_mapped(&mut self) {
        // (`flush_buffers` with `tb_maplen`: the mapping never completes, `atom_composite_abort`.)
        if self.tb.front().is_some_and(|t| t.mapped) {
            self.atom_abort();
        }
        while self.tb.front().is_some_and(|t| t.mapped) {
            self.tb.pop_front();
        }
    }

    /// Gives a key to the editor.
    fn run_tkey(&mut self, t: TKey) -> bool {
        let ev =
            t.ev.filter(|_| !matches!(t.key.code, K_PLUG | K_SNR | K_IGNORE | K_COMMAND));
        let Some(ev) = ev else {
            // `pum_show_popupmenu` gets the keys with `vgetc()` and ignores a `K_COMMAND` or `K_LUA`: the keys of the command go to the menu.
            if self.popup.is_some() && matches!(t.key.code, K_COMMAND | super::mapping::K_LUA) {
                return !self.quit;
            }
            // The callback of a mapping made by Lua, native in rim.
            if t.key.code == super::mapping::K_LUA {
                self.exmode_lua();
                self.may_stop_insert();
                return !self.quit;
            }
            // `<Cmd>`: the keys up to the `<CR>` are an Ex command, run in the mode there is.
            if t.key.code == K_COMMAND {
                let mut text = String::new();
                while let Some(n) = self.tb.pop_front() {
                    if n.key.code == 13 {
                        break;
                    }
                    // `getcmdkeycmd`: a special key stays in the text as its `K_SPECIAL` bytes (the char a string has for it).
                    if n.key.code == K_SNR {
                        text.push_str("<SNR>");
                    } else {
                        text.push_str(&super::script::mapfuncs::raw_text(&[n.key]));
                    }
                }
                // `nv_colon`: after a count or a register `<Cmd>` is the command, which takes them (it uses neither).
                if self.mode == Mode::Normal
                    && !self.pending.is_empty()
                    && matches!(
                        parse::parse(&format!("{}:", self.npending())),
                        parse::Parse::Cmd(c) if c.op.is_none() && c.key == ':'
                    )
                {
                    self.pending.clear();
                }
                // `normal_cmd` sets `finish_op` before it gets the key: `mode()` is `no` while an operator waits.
                if self.mode == Mode::Normal {
                    self.finish_op = parse::op_pending(&self.npending());
                }
                let outer = mem::replace(&mut self.mapped_exec, true);
                let one = self.insert_one.is_some();
                // `insert_execute` gets the key of the command: `ins_compl_init_get_longest()` comes before `ins_compl_prep()` ignores it.
                self.ins_compl_init_get_longest();
                let go = self.command(&text);
                self.mapped_exec = outer;
                // The K_COMMAND caused undo to be synced: need to save the line for undo before inserting the next char.
                if self.mode == Mode::Insert && self.buf.undo.synced {
                    self.ins_need_undo = true;
                }
                // A command of `CTRL-O` that is a `<Cmd>` ends it too.
                if one {
                    self.insert_one_done();
                }
                self.may_stop_insert();
                self.vcount_after_key();
                return go && !self.quit;
            }
            // `<Ignore>` is nothing. A `<Plug>` or `<SNR>` that no mapping took is typed as its name where text is typed (a command line, Insert
            // mode: `insert_special`, `put_on_cmdline`; `:call <SID>F()<CR>` is how a mapping calls a function of its script), and an error key
            // (`nv_error`) in the other modes.
            if t.key.code == K_PLUG || t.key.code == K_SNR {
                if matches!(
                    self.mode,
                    Mode::Insert | Mode::Command(_) | Mode::Search(_) | Mode::Expr(_)
                ) {
                    let name = if t.key.code == K_PLUG {
                        "<Plug>"
                    } else {
                        "<SNR>"
                    };
                    for c in name.chars() {
                        let typed = TKey {
                            ev: Some(KeyCode::Char(c).into()),
                            key: MKey::ch(c),
                            remap: Remap::None,
                            typed: false,
                            mapped: true,
                            paste: false,
                            silent: false,
                        };
                        if !self.run_tkey(typed) {
                            return false;
                        }
                    }
                } else {
                    self.beep_flush();
                    self.flush_mapped();
                }
            }
            return true;
        };
        let flag = mem::replace(&mut self.flush_typeahead, false);
        let peek = self.peek_key;
        if t.mapped {
            self.peek_key = self.tb.front().and_then(|n| n.ev);
        }
        let now = t.mapped || self.mapped_exec;
        let outer = mem::replace(&mut self.mapped_exec, now);
        // `vgetorpeek`: `cmd_silent = (typebuf.tb_silent > 0)` for the key taken.
        self.cmd_silent = t.silent;
        let at = (self.win.line, self.win.col);
        let go = self.key_exec(ev);
        self.vcount_after_key();
        self.mapped_exec = outer;
        // A key that moves the cursor in Insert mode starts the text anew (`start_arrow`): an abbreviation cannot begin before it.
        if self.mode == Mode::Insert
            && at != (self.win.line, self.win.col)
            && matches!(
                ev.code,
                KeyCode::Left
                    | KeyCode::Right
                    | KeyCode::Up
                    | KeyCode::Down
                    | KeyCode::Home
                    | KeyCode::End
                    | KeyCode::PageUp
                    | KeyCode::PageDown
            )
        {
            self.abbr_min = Some((self.win.line, self.win.col));
        } else if self.mode != Mode::Insert {
            self.abbr_min = None;
        }
        self.peek_key = peek;
        // An error takes the rest of what the mapping made with it.
        let flushed = mem::replace(&mut self.flush_typeahead, flag);
        if flushed {
            self.flush_mapped();
            self.flush_typeahead = true;
        }
        go
    }

    /// Puts the typeahead aside while keys of a macro, `:normal` or `.` run: they are the first ones, what waited comes after them.
    pub(super) fn tb_save(&mut self, remap: Remap) -> (VecDeque<TKey>, Remap, Option<Instant>) {
        (
            mem::take(&mut self.tb),
            mem::replace(&mut self.input_remap, remap),
            self.map_deadline.take(),
        )
    }

    /// Keys of `:normal`, `feedkeys()` and a register, all at once: a mapping sees the keys after its first one as Neovim does,
    /// where `key` gives them one by one. `typed`: the keys stay when an error flushes the typeahead (`feedkeys(.., 't')`).
    /// `flush`: the keys are all there is.
    pub(super) fn feed_keys(&mut self, keys: &[KeyEvent], typed: bool, flush: bool) -> bool {
        let remap = self.input_remap;
        let mut in_paste = false;
        self.tb.extend(keys.iter().map(|&ev| {
            in_paste |= ev == KeyCode::Function(parse::PASTE_START_KEY).into();
            let paste = in_paste;
            in_paste &= ev != KeyCode::Function(parse::PASTE_END_KEY).into();
            TKey {
                ev: Some(ev),
                key: mkey_of(ev),
                remap: if paste { Remap::None } else { remap },
                typed,
                mapped: !typed,
                paste,
                silent: false,
            }
        }));
        self.drain(flush, flush)
    }

    /// Whether any mapping is defined: the keys of a command are fed to `key` one by one when none is.
    pub(super) fn has_maps(&self) -> bool {
        !self.maps.is_empty()
            || !self.buf.maps.is_empty()
            || !self.abbrs.is_empty()
            || !self.buf.abbrs.is_empty()
    }

    /// The keys given so far are all there is: a mapping that was only started is not waited for.
    pub(super) fn tb_flush(&mut self) {
        self.drain(true, true);
    }

    /// The end of `tb_save`. `flush`: the keys that were given are all there will be (`:normal`): a mapping that was only started
    /// is not waited for. Else the start of a mapping stays in front of the typeahead that was put aside.
    pub(super) fn tb_restore(
        &mut self,
        saved: (VecDeque<TKey>, Remap, Option<Instant>),
        flush: bool,
    ) {
        if flush {
            self.drain(true, true);
        }
        let mut rest = mem::replace(&mut self.tb, saved.0);
        self.input_remap = saved.1;
        self.map_deadline = saved.2;
        if !flush {
            while let Some(t) = rest.pop_back() {
                self.tb.push_front(t);
            }
        }
    }

    /// What 'showcmd' shows: the keys of the command that waits, and the typed ones that wait for the rest of a mapping.
    pub(super) fn showcmd_text(&self) -> String {
        // Visual mode with nothing typed or waiting: the size of the area.
        if matches!(self.mode, Mode::Visual(_))
            && self.pending.is_empty()
            && self.tb.iter().all(|t| t.mapped)
            && self.rest.is_empty()
        {
            return self.visual_size();
        }
        let mut s = self.pending.clone();
        for t in self.tb.iter().filter(|t| !t.mapped) {
            match t.key.code {
                c @ 0..0x20 if t.key.mods == 0 => {
                    s.push('^');
                    s.push((c as u8 ^ 0x40) as char);
                }
                _ => s.push_str(&t.key.display(false, false)),
            }
        }
        s
    }

    /// The next key a script asks for (`getchar()`), with no mapping: the typeahead, then what `feedkeys()` queued, then the terminal.
    /// `wait` is how long to wait for one (none: for ever, zero: not at all), `peek` leaves the key where it is. Inside `:normal` and a macro
    /// nothing is waited for: when the keys are out the command ends (`vgetorpeek` with `ex_normal_busy` gives `<Esc>`).
    pub(super) fn get_key(&mut self, wait: Option<Duration>, peek: bool) -> Option<KeyEvent> {
        self.next_key(wait, peek, true)
    }

    /// `get_key` without the typeahead: the key the engine of the mappings has not seen yet (`input()` feeds it to `feed_keys`).
    fn get_raw_key(&mut self, wait: Option<Duration>) -> Option<KeyEvent> {
        self.next_key(wait, false, false)
    }

    /// One step of a command line that reads its keys itself (`input()`): the typeahead is run, else a key is read and goes through
    /// the mappings, or a mapping that was only started is given up when `'timeoutlen'` is over. False when no key will ever come.
    pub(super) fn input_step(&mut self) -> bool {
        let done = |e: &Self| e.input_line.as_ref().is_some_and(|i| i.result.is_some());
        if !self.tb.is_empty() {
            self.drain(false, false);
            if done(self) {
                return true;
            }
        }
        let wait = self.map_wait();
        match self.get_raw_key(wait) {
            Some(ev) => {
                let typed = self.got_typed;
                self.feed_keys(&[ev], typed, false);
                true
            }
            None if wait.is_some() => {
                self.map_timed_out();
                true
            }
            None => false,
        }
    }

    fn next_key(&mut self, wait: Option<Duration>, peek: bool, use_tb: bool) -> Option<KeyEvent> {
        // The keys of the `:normal` or macro that is running come first.
        if let Some(&ev) = self.rest.front() {
            if !peek {
                self.rest.pop_front();
            }
            self.got_typed = false;
            return Some(ev);
        }
        // `<Ignore>` is nothing, for `getchar()` too.
        while use_tb && self.tb.front().is_some_and(|t| t.key.code == K_IGNORE) {
            self.tb.pop_front();
        }
        while self
            .scripts
            .feedq
            .first()
            .is_some_and(|&(ev, _, _)| mkey_of(ev).code == K_IGNORE)
        {
            self.scripts.feedq.remove(0);
        }
        if let Some(t) = self.tb.front().copied().filter(|_| use_tb)
            && let Some(ev) = t.ev
        {
            if !peek {
                self.tb.pop_front();
            }
            self.got_typed = t.typed;
            return Some(ev);
        }
        if let Some(&(ev, _, typed)) = self.scripts.feedq.first() {
            if !peek {
                self.scripts.feedq.remove(0);
            }
            self.got_typed = typed;
            return Some(ev);
        }
        // Inside `:normal` the keys that are out end the command: whatever is asked, a key is `<Esc>` (`vgetorpeek` with `ex_normal_busy`).
        if self.exec_normal > 0 {
            return Some(KeyEvent::from(KeyCode::Escape));
        }
        // The input buffer: what `nvim_input()` and `nvim_input_mouse()` queued, read as typed.
        while let Some(ev) = self.pending_input.front() {
            let ev = match *ev {
                crate::input::InEvent::Key(k) => Some(Ok(k)),
                crate::input::InEvent::Mouse(m) => Some(Err(m)),
                _ => None,
            };
            if !peek || ev.is_none() {
                self.pending_input.pop_front();
            }
            self.got_typed = true;
            match ev {
                Some(Ok(k)) => return Some(k),
                Some(Err(m)) => {
                    if let Some(k) = self.mouse_input_key(m, peek) {
                        return Some(k);
                    }
                }
                None => {}
            }
        }
        let mut read = self.key_reader.take()?;
        let ev = read(self, wait, peek);
        self.got_typed = true;
        self.key_reader = Some(read);
        ev
    }

    /// How `:sleep` waits (the loop of `main`).
    pub fn set_sleeper(&mut self, sleep: Sleeper) {
        self.sleeper = Some(sleep);
    }

    pub fn set_waiter(&mut self, wait: Waiter) {
        self.waiter = Some(wait);
    }

    pub fn set_poller(&mut self, poll: Poller) {
        self.poller = Some(poll);
    }

    /// `vpeekc_any` of a command that runs (the search of Insert completion): what the terminal sent, read without waiting. `None`: no
    /// input; `Some(None)`: an event that is no key (a click, a paste) waits. `take` removes it.
    pub(super) fn poll_input(&mut self, take: bool) -> Option<Option<KeyEvent>> {
        let mut p = self.poller.take()?;
        let got = p(self, take);
        self.poller = Some(p);
        got
    }

    /// Waits `dur` for input after the screen is drawn; true when input came first. Without a terminal (tests, scripts) no input comes.
    pub(super) fn wait_for_input(&mut self, dur: Duration) -> bool {
        if self.input_waiting {
            return true;
        }
        let Some(mut w) = self.waiter.take() else {
            return false;
        };
        let got = w(self, dur);
        self.waiter = Some(w);
        got
    }

    /// How the screen is drawn before a search (the loop of `main`).
    pub fn set_flusher(&mut self, flush: Flusher) {
        self.flusher = Some(flush);
    }

    /// Where the terminal's keys come from for `get_key` (the loop of `main`).
    pub fn set_key_reader(&mut self, read: KeyReader) {
        self.key_reader = Some(read);
    }

    /// How long the start of a key code (a lone `ESC`) waits for the rest: `'ttimeoutlen'` with `'ttimeout'` (`'timeoutlen'` when it is
    /// negative), else `'timeoutlen'` with `'timeout'`; none: it waits for ever.
    pub fn keycode_wait(&self) -> Option<Duration> {
        let o = &self.buf.opts;
        let ms = if o.ttimeout {
            if o.ttimeoutlen >= 0 {
                o.ttimeoutlen
            } else {
                o.timeoutlen
            }
        } else if o.timeout {
            o.timeoutlen
        } else {
            return None;
        };
        Some(Duration::from_millis(ms.max(0) as u64))
    }

    /// The time left before a mapping that is only started is given up.
    pub fn map_wait(&self) -> Option<Duration> {
        self.map_deadline
            .map(|d| d.saturating_duration_since(Instant::now()))
    }

    /// `'timeoutlen'` is over: the keys that were waiting for the rest of a mapping are run as they are. True when it was so.
    pub fn map_timed_out(&mut self) -> bool {
        if self.map_deadline.is_some_and(|d| Instant::now() >= d) {
            self.drain(true, false);
            return true;
        }
        false
    }
}

/// What `abbreviate` did with a key.
enum Abbr {
    No,
    /// The abbreviation is in the typeahead.
    Done,
    /// `Ctrl+]` with nothing to expand: it goes.
    Swallow,
}

/// What the head of the typeahead is.
pub(super) enum Front {
    /// A key for a command.
    Pass,
    /// The start of a mapping: more keys are wanted.
    Wait,
    /// A mapping and the number of keys it takes.
    Expand(MapBlock, usize),
}

#[cfg(test)]
mod tests {
    use std::time::{Duration, Instant};

    use crate::keys::{KeyCode, KeyEvent, KeyModifiers};

    use super::*;
    use crate::editor::tests::ed;

    fn key(e: &mut Editor, c: char) {
        assert!(e.key(KeyCode::Char(c).into()));
    }

    fn text(e: &Editor) -> String {
        let t = e.buf.doc.text();
        t.slice(0..t.len()).into_owned()
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn a_key_goes_through_a_mapping_that_is_defined() {
        let mut e = ed("abc\n");
        e.command("nnoremap x ~");
        key(&mut e, 'x');
        assert_eq!(text(&e), "Abc\n");
        // Typed after the mapping was removed, it is the key it is.
        e.command("nunmap x");
        key(&mut e, 'x');
        assert_eq!(text(&e), "Ac\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn the_start_of_a_mapping_waits_for_the_rest_then_for_the_timeout() {
        let mut e = ed("abc\n");
        e.command("nnoremap ab x");
        key(&mut e, 'a');
        // `a` alone would append: it waits.
        assert_eq!(e.mode, Mode::Normal);
        assert!(e.map_deadline.is_some() && e.map_wait().is_some());
        assert!(!e.map_timed_out());
        key(&mut e, 'b');
        assert_eq!((text(&e), e.map_deadline), ("bc\n".into(), None));
        // Given up after 'timeoutlen': the key is the key it is.
        key(&mut e, 'a');
        e.map_deadline = Some(Instant::now() - Duration::from_millis(1));
        assert_eq!(e.poll_timeout(None), Some(Duration::ZERO));
        assert!(!e.timed_out());
        assert_eq!(e.mode, Mode::Insert);
        assert!(e.tb.is_empty() && e.map_deadline.is_none());
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn notimeout_waits_for_the_next_key() {
        let mut e = ed("abc\n");
        e.command("set notimeout");
        e.command("nnoremap ab x");
        key(&mut e, 'a');
        assert_eq!((e.map_deadline, e.map_wait()), (None, None));
        assert_eq!(e.tb.len(), 1);
        // A key that is not the next of the mapping: the two go as they are.
        key(&mut e, 'x');
        assert_eq!((&e.mode, text(&e)), (&Mode::Insert, "axbc\n".to_string()));
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn a_nowait_mapping_does_not_wait_for_a_longer_one() {
        let mut e = ed("abc\n");
        // The newest mapping is looked at first: `<nowait>` after the longer one is no use to it...
        e.command("nnoremap ab ~");
        e.command("nnoremap <nowait> a x");
        key(&mut e, 'a');
        assert_eq!(text(&e), "bc\n");
        // ...and before it the longer one makes the key wait.
        let mut e = ed("abc\n");
        e.command("nnoremap <nowait> a x");
        e.command("nnoremap ab ~");
        key(&mut e, 'a');
        assert_eq!(text(&e), "abc\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn recursive_mappings_are_an_error_that_drops_what_they_made() {
        let mut e = ed("abc\n");
        e.command("nmap a b");
        e.command("nmap b a");
        key(&mut e, 'a');
        assert!(e.msg().contains("E223: Recursive mapping"), "{}", e.msg());
        assert!(e.tb.is_empty() && text(&e) == "abc\n");
        // `'maxmapdepth'` is the limit.
        e.command("set mmd=3");
        e.command("nmap c d");
        e.command("nmap d e");
        e.command("nmap e x");
        key(&mut e, 'c');
        assert!(e.msg().contains("E223"), "{}", e.msg());
        e.command("set mmd=4");
        key(&mut e, 'c');
        assert_eq!(text(&e), "bc\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn recording_keeps_the_keys_that_were_typed() {
        let mut e = ed("abc def\n");
        e.command("nnoremap x dw");
        for c in "qaxq".chars() {
            key(&mut e, c);
        }
        assert_eq!(
            (text(&e), e.regs.get('a').map(|r| r.text.clone())),
            ("def\n".into(), Some("x".into()))
        );
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn dot_repeats_what_a_mapping_ran() {
        let mut e = ed("abcdef\n");
        e.command("nnoremap X xx");
        key(&mut e, 'X');
        key(&mut e, '.');
        // `.` is the last change, one `x`.
        assert_eq!(text(&e), "def\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn keys_of_a_buffer_mapping_go_before_the_global_ones() {
        let mut e = ed("abc\n");
        e.command("nnoremap a x");
        e.command("nnoremap <buffer> a ~");
        key(&mut e, 'a');
        assert_eq!(text(&e), "Abc\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn insert_mode_mappings_see_the_typed_keys() {
        let mut e = ed("\n");
        e.command("inoremap jk <Esc>");
        key(&mut e, 'i');
        key(&mut e, 'j');
        key(&mut e, 'k');
        assert_eq!(e.mode, Mode::Normal);
        key(&mut e, 'i');
        key(&mut e, 'j');
        key(&mut e, 'x');
        assert_eq!(text(&e), "jx\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn the_char_a_command_waits_for_is_not_mapped() {
        let mut e = ed("abc\n");
        e.command("nnoremap x dd");
        key(&mut e, 'r');
        key(&mut e, 'x');
        assert_eq!(text(&e), "xbc\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn a_mapping_runs_a_command_with_cmd() {
        let mut e = ed("abc\n");
        e.command("nnoremap q <Cmd>let g:n = 3<CR>");
        key(&mut e, 'q');
        assert!(e.command("echo g:n"));
        assert_eq!(e.msg(), "3");
        assert_eq!(e.mode, Mode::Normal);
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn keys_of_a_terminal_are_the_keys_of_a_mapping_and_back() {
        let none = KeyModifiers::NONE;
        for ev in [
            KeyEvent::new(KeyCode::Char('a'), none),
            KeyEvent::new(KeyCode::Char('é'), none),
            KeyEvent::new(KeyCode::Char('a'), KeyModifiers::CONTROL),
            KeyEvent::new(KeyCode::Char('a'), KeyModifiers::ALT),
            KeyEvent::new(KeyCode::Enter, none),
            KeyEvent::new(KeyCode::Escape, none),
            KeyEvent::new(KeyCode::Tab, none),
            KeyEvent::new(KeyCode::BackTab, KeyModifiers::SHIFT),
            KeyEvent::new(KeyCode::Backspace, none),
            KeyEvent::new(KeyCode::Left, none),
            KeyEvent::new(KeyCode::Left, KeyModifiers::SHIFT),
            KeyEvent::new(KeyCode::Right, KeyModifiers::CONTROL),
            KeyEvent::new(KeyCode::Home, none),
            KeyEvent::new(KeyCode::PageDown, none),
            KeyEvent::new(KeyCode::Delete, none),
            KeyEvent::new(KeyCode::Insert, none),
            KeyEvent::new(KeyCode::Function(5), none),
            KeyEvent::new(KeyCode::Function(parse::WHEEL_KEY + 5), none),
        ] {
            let k = mkey_of(ev);
            let back = event_of(k).unwrap_or_else(|| panic!("{ev:?} is {k:?}"));
            assert_eq!(mkey_of(back), k, "{ev:?}");
        }
        // A key that is no key of a terminal travels as an `F` key of a number no terminal has.
        assert!(
            event_of(MKey {
                code: K_PLUG,
                mods: 0
            })
            .is_some_and(is_pseudo)
        );
        assert!(wants_char("g"));
        assert_eq!(
            [wants_char("d"), wants_char("df"), wants_char("3\"")],
            [false, true, true]
        );
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn the_keys_of_a_normal_command_do_not_wait_for_a_mapping_that_never_comes() {
        let mut e = ed("abc\n");
        e.command("nnoremap ab x");
        e.command("normal a");
        // The `a` of `:normal` was given up: Insert mode was left again by the end of the keys.
        assert_eq!(e.mode, Mode::Normal);
        assert!(e.tb.is_empty());
        e.command("normal ab");
        assert_eq!(text(&e), "bc\n");
        // `:normal!` takes no mapping: `a` appends and `b` is the text.
        let mut e = ed("abc\n");
        e.command("nnoremap ab x");
        e.command("normal! ab");
        assert_eq!(text(&e), "abbc\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn a_key_that_is_no_char_is_a_char_of_a_string_and_back() {
        for k in [
            MKey {
                code: -12651,
                mods: 0,
            },
            MKey {
                code: 'a' as i32,
                mods: ALT,
            },
            MKey {
                code: K_S_TAB,
                mods: 0,
            },
            MKey {
                code: 'é' as i32,
                mods: 0,
            },
            MKey {
                code: -27755,
                mods: CTRL | SHIFT,
            },
            MKey {
                code: 'x' as i32,
                mods: CTRL | ALT,
            },
        ] {
            let c = mkey_char(k).unwrap_or_else(|| panic!("{k:?}"));
            if k.code < 0 || k.mods != 0 {
                assert_eq!(char_mkey(c), Some(k), "{k:?}");
            }
        }
        // The bytes Neovim has for `<M-a>` and `<F5>`.
        assert_eq!(
            key_bytes(MKey {
                code: 'a' as i32,
                mods: ALT
            }),
            [0x80, 0xfc, 0x08, b'a']
        );
        assert_eq!(
            key_bytes(MKey {
                code: -(i32::from(b'k') + (i32::from(b'5') << 8)),
                mods: 0
            }),
            [0x80, b'k', b'5']
        );
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn an_abbreviation_is_taken_back_and_its_text_typed() {
        let mut e = ed("\n");
        e.command("iabbrev ab XYZ");
        for c in "iab cd ab".chars() {
            key(&mut e, c);
        }
        key(&mut e, ']');
        assert_eq!(text(&e), "XYZ cd XYZ]\n");
        e.key(KeyEvent::new(KeyCode::Escape, KeyModifiers::NONE));
        // `Ctrl+]` expands and is not typed.
        let mut e = ed("\n");
        e.command("iabbrev ab XYZ");
        for c in "iab".chars() {
            key(&mut e, c);
        }
        e.key(KeyEvent::new(KeyCode::Char('\x1d'), KeyModifiers::NONE));
        assert_eq!(text(&e), "XYZ\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn the_keys_feedkeys_queued_run_when_the_command_is_done() {
        let mut e = ed("abc\n");
        // Run from a typed `:` line, they are in the typeahead after it.
        for c in ":call feedkeys('x')".chars() {
            key(&mut e, c);
        }
        assert_eq!(text(&e), "abc\n");
        e.key(KeyCode::Enter.into());
        assert_eq!(text(&e), "bc\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn a_key_code_waits_as_vim_says() {
        let mut e = ed("\n");
        let w = |e: &Editor| e.keycode_wait().map(|d| d.as_millis());
        assert_eq!(w(&e), Some(50));
        e.command("set ttimeoutlen=120");
        assert_eq!(w(&e), Some(120));
        // A negative 'ttimeoutlen' is 'timeoutlen'; with 'ttimeout' off 'timeout' decides, and with neither it waits for ever.
        e.command("set ttimeoutlen=-1 timeoutlen=300");
        assert_eq!(w(&e), Some(300));
        e.command("set nottimeout");
        assert_eq!(w(&e), Some(300));
        e.command("set notimeout");
        assert_eq!(w(&e), None);
        e.command("set ttimeout ttimeoutlen=0");
        assert_eq!(w(&e), Some(0));
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn plug_and_snr_are_text_where_text_is_typed() {
        // A mapping that calls a function of its script has `<SNR>` in its keys (`:call <SID>F()<CR>`): it is typed on the command line.
        let mut e = ed("abc\n");
        e.command("nnoremap q :echo \"<SNR>\"<CR>");
        key(&mut e, 'q');
        assert_eq!((e.msg(), &e.mode), ("<SNR>", &Mode::Normal));
        // In Insert mode too, and on the command line with `<Plug>`.
        e.command("inoremap X <Plug>q");
        for c in "iaX".chars() {
            key(&mut e, c);
        }
        assert_eq!(text(&e), "a<Plug>qabc\n");
        e.key(KeyEvent::new(KeyCode::Escape, KeyModifiers::NONE));
        e.command("cnoremap Y <Plug>z");
        for c in ":echoY".chars() {
            key(&mut e, c);
        }
        assert!(matches!(&e.mode, Mode::Command(s) if s == "echo<Plug>z"));
        // In Normal mode it is an error key: the rest of the mapping goes.
        e.key(KeyEvent::new(KeyCode::Escape, KeyModifiers::NONE));
        e.command("nnoremap Z <Plug>xx");
        key(&mut e, 'Z');
        assert_eq!(text(&e), "a<Plug>qabc\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn getchar_takes_the_keys_that_wait() {
        let mut e = ed("abc\n");
        // What `feedkeys()` queued, a key at a time, and `getchar(0)` when there is none.
        e.command("call feedkeys('xyz')");
        e.command("let g:c = [getchar(1), getchar(), getcharstr(), getchar(0), getchar(0)]");
        e.command("echo string(g:c)");
        assert_eq!(e.msg(), "[120, 120, 'y', 122, 0]");
        // The keys of a `:normal` after the command that asks, and `<Esc>` when they are out.
        e.command("execute \"normal :let g:d = [getchar(), getchar(), getchar()]\\<CR>ab\"");
        e.command("echo string(g:d)");
        assert_eq!(e.msg(), "[97, 98, 27]");
        // A recording ends with `q` wherever the key comes from, and `reg_recorded()` says which.
        e.command("execute 'normal qwxq'");
        e.command("echo reg_recorded()");
        assert_eq!(e.msg(), "w");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn a_key_reader_gives_the_keys_of_the_terminal() {
        let mut e = ed("abc\n");
        e.set_key_reader(Box::new(|_, wait, peek| {
            // A terminal with one key typed ahead: `getchar(0)` finds it, a wait too.
            (!peek || wait == Some(Duration::ZERO)).then(|| KeyEvent::from(KeyCode::Char('k')))
        }));
        e.command("let g:c = [getchar(0), getcharstr(), getcharmod()]");
        e.command("echo string(g:c)");
        assert_eq!(e.msg(), "[107, 'k', 0]");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn the_default_mappings_are_there_and_say_nothing() {
        let mut e = ed("abc\n");
        // Made at the start, with no message of their own.
        assert_eq!(e.msgs.list().0, "");
        for (lhs, mode, rhs) in [
            ("Y", "n", "y$"),
            ("&", "n", ":&&<CR>"),
            ("<C-W>", "i", "<C-G>u<C-W>"),
            ("<C-U>", "i", "<C-G>u<C-U>"),
            (
                "@",
                "x",
                "mode() ==# 'V' ? ':normal! @'.getcharstr().'<CR>' : '@'",
            ),
        ] {
            e.command(&format!("let g:r = maparg('{lhs}', '{mode}')"));
            e.command("echo g:r");
            assert_eq!(e.msg(), rhs, "{lhs}");
        }
        // `Y` does what it says.
        for c in "Yp".chars() {
            key(&mut e, c);
        }
        assert_eq!(text(&e), "aabcbc\n");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn sleep_gives_its_time_to_the_loop() {
        let mut e = ed("abc\n");
        let asked = std::rc::Rc::new(std::cell::RefCell::new(Vec::new()));
        let a = std::rc::Rc::clone(&asked);
        e.set_sleeper(Box::new(move |_, d| a.borrow_mut().push(d.as_millis())));
        for c in ["sleep", "sleep 2", "sleep 300m", "sleep 1500m"] {
            e.command(c);
        }
        assert_eq!(*asked.borrow(), [1000, 2000, 300, 1500]);
    }
}
