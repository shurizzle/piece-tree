//! Normal-mode key grammar.

use std::{iter::Peekable, str::Chars};

use crate::keys::{KeyCode, KeyEvent, KeyModifiers};

/// Caps counts so a typo like `99999999999p` cannot exhaust memory.
pub(super) const MAX_COUNT: usize = 1_000_000;

/// Normal-mode keys after `normal_char` mapping: Ctrl+<letter> is its control char (Ctrl+D `\x04`,
/// Ctrl+U `\x15`, ...; Tab is Ctrl+I `\x09`), Ctrl+^ is `\x1e`.
pub(super) const MOTIONS: &str =
    "hjklwbeWBE0^$gGnNfFtT;,%*#HML`'|(){} +-_\r\x08\u{E0F2}\u{E0F3}\u{E0F4}/?";
/// Ctrl+R redo, Ctrl+V block, Ctrl+A/X numbers, Ctrl+G file info, Ctrl+W windows, Ctrl+^ alternate
/// buffer, Ctrl+O/Ctrl+I jumps, Ctrl+E/Ctrl+Y lines and Ctrl+F/Ctrl+B pages of scroll.
pub(super) const COMMANDS: &str = "iaIAoOxXsDCYJpPRuU\x12:/?vV\x16~r.\x01\x18mqz@S\x07\x0c\x1a&\x17\x1e\x0f\x09\x05\x19\x06\x02\x04\x15\x1d\x14K][\u{E0F5}\u{E0F6}";
/// Keys followed by a char argument.
pub(super) const ARG_KEYS: &str = "fFtTr`'mqz@\x17][";
/// Keys acting on the selection in Visual mode; any other key is parsed as a motion.
pub(super) const VISUAL_KEYS: &str = "dxcsyJ<>~uUoOIAvV\x16:!=pPSRCXDY";
/// `g<c>` motions and commands, as keys `g_key(c)`.
pub(super) const G_MOTIONS: &str = "onNjkeE0^mM$_\x7f";
/// `<End>` typed after `g` (`g<End>` is `g$` that goes back over blanks); any other `<End>` is `$`.
pub(super) const G_END_MARK: char = '\u{E0F0}';
/// `<Home>` in Normal mode: `|` with no count (`nv_home`), not `0`.
pub(super) const HOME_KEY: char = '\u{E0F2}';
/// `<C-Home>` and `<C-End>` in Normal mode: `gg` and `G` then `$` (`nv_home`, `nv_end` with `CTRL`).
pub(super) const CTRL_HOME_KEY: char = '\u{E0F3}';
pub(super) const CTRL_END_KEY: char = '\u{E0F4}';
/// `<C-PageDown>` and `<C-PageUp>` in Normal mode: the next and the previous tab page (`nv_page` with `CTRL`).
pub(super) const CTRL_PAGEDOWN_KEY: char = '\u{E0F5}';
pub(super) const CTRL_PAGEUP_KEY: char = '\u{E0F6}';
/// The same keys as register text.
const CTRL_HOME_CHAR: char = '\u{E320}';
const CTRL_END_CHAR: char = '\u{E321}';
const CTRL_PAGEDOWN_CHAR: char = '\u{E322}';
const CTRL_PAGEUP_CHAR: char = '\u{E323}';
pub(super) const G_COMMANDS: &str = "-+\x07a8&viJpP;,<hH\x08RrfF]\x1dtT\x09";

/// Internal key for `g<c>`: a private-use char, so it never collides with a typed key.
pub(super) const fn g_key(c: char) -> char {
    match char::from_u32(0xE100 + c as u32) {
        Some(k) => k,
        None => panic!("g keys are ASCII"),
    }
}

/// The `c` of a `g<c>` key.
fn g_of(k: char) -> Option<char> {
    (0xE100..0xE180)
        .contains(&(k as u32))
        .then(|| char::from_u32(k as u32 - 0xE100).expect("ASCII"))
}

/// Whether `k` (a parsed key) is a motion.
/// `[` and `]` with an argument that makes them a motion: `[{`, `[(`, `]}`, `])`, `[#`, `]#`, `[*`, `[/`, `]*`, `]/`, `[m`, `]m`, `[M`, `]M`, `[[`,
/// `[]`, `]]`, `][`, `[c`, `]c` (`nv_brackets`); `[z`, `]p` and the rest are commands.
pub(super) fn is_bracket_motion(key: char, arg: Option<char>) -> bool {
    matches!(
        (key, arg),
        (
            '[',
            Some('{' | '(' | '*' | '/' | '#' | 'm' | 'M' | '[' | ']' | 'c')
        ) | (
            ']',
            Some('}' | ')' | '*' | '/' | '#' | 'm' | 'M' | '[' | ']' | 'c')
        )
    )
}

/// `nv_down` and `nv_up` of the command table: `Ctrl+N` and `Ctrl+J` are `j`, `Ctrl+P` is `k`.
fn nv_alias(c: char) -> char {
    match c {
        '\x0e' | '\n' => 'j',
        '\x10' => 'k',
        c => c,
    }
}

pub(super) fn is_motion(k: char) -> bool {
    MOTIONS.contains(k) || g_of(k).is_some_and(|c| G_MOTIONS.contains(c))
}

/// Internal operator chars for `gu`, `gU`, `g~`.
pub(super) const OP_LOWER: char = '\u{E000}';
pub(super) const OP_UPPER: char = '\u{E001}';
pub(super) const OP_TOGGLE: char = '\u{E002}';
/// Internal operator char for `g?` (rot13).
pub(super) const OP_ROT13: char = '\u{E004}';
/// Internal operator char for `zf` (create a fold).
pub(super) const OP_FOLD: char = '\u{E003}';
/// Internal operator char for `gq` (format).
pub(super) const OP_FORMAT: char = '\u{E005}';
/// Internal operator char for `gw` (format, keep cursor).
pub(super) const OP_FORMAT2: char = '\u{E006}';
/// Internal operator char for `g@` (call 'operatorfunc').
pub(super) const OP_FUNCTION: char = '\u{E007}';

/// One parsed Normal-mode command.
/// The composing chars after the char of `r`, `f`, `F`, `t` and `T`: a few, which is all a cluster of text has here.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(super) struct Tail {
    chars: [char; 4],
    n: u8,
}

impl Tail {
    pub fn push(&mut self, c: char) -> bool {
        if usize::from(self.n) == self.chars.len() {
            return false;
        }
        self.chars[usize::from(self.n)] = c;
        self.n += 1;
        true
    }

    pub fn chars(&self) -> &[char] {
        &self.chars[..usize::from(self.n)]
    }
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Cmd {
    /// Register from a `"x` prefix.
    pub reg: Option<char>,
    pub count: Option<usize>,
    pub op: Option<char>,
    /// A motion or command; `op == Some(key)` means a doubled operator (`dd`, `guu`); `gg` is `'g'`;
    /// with an operator, `i`/`a` is a text object named by `arg`.
    pub key: char,
    pub arg: Option<char>,
    /// The chars that make one cluster with `arg` after `r`, `f`, `F`, `t` and `T` (`nchar_composing`: a lam and the alef that follows it).
    pub tail: Tail,
    /// `v`, `V` or `CTRL-V` typed after the operator: the motion is charwise (exclusive and inclusive swap), linewise or blockwise.
    pub force: Option<char>,
    /// `cap->opcount` of `dp` and `do`: the count typed before the operator (the one after it is not their argument).
    pub opcount: Option<usize>,
}

#[derive(Debug, PartialEq, Eq)]
pub(super) enum Parse {
    Incomplete,
    Invalid,
    Cmd(Cmd),
}

pub(super) fn valid_reg(c: char) -> bool {
    // `valid_yank_reg(regname, false)`: the read-only `.`, `%`, `:` too (an operator that writes beeps on them).
    c.is_ascii_alphanumeric()
        || matches!(
            c,
            '"' | '+' | '*' | '=' | '/' | '_' | '-' | '.' | '%' | ':' | '#'
        )
}

/// Parses pending keys: `["x] [count] cmd [arg]` or `["x] [count] op [count] (motion [arg] | (i|a) obj | op)`.
/// The register may also follow the count (`3"ap`).
/// An operator was typed and waits for its motion (`finish_op`): `d`, `c`, `y`, `<`, `>`, `gu`, `gU`, `g~`, `zf`, after a register and counts.
pub(super) fn op_pending(s: &str) -> bool {
    let mut it = s.chars().peekable();
    if prefix(&mut it, &mut None).is_err() {
        return false;
    }
    matches!(
        (it.next(), it.peek()),
        (Some('d' | 'c' | 'y' | '<' | '>' | '!' | '='), _)
            | (Some('g'), Some('u' | 'U' | '~' | '?' | 'q' | 'w' | '@'))
            | (Some('z'), Some('f'))
    )
}

pub(super) fn parse(s: &str) -> Parse {
    let mut it = s.chars().peekable();
    let mut reg = None;
    let c1 = match prefix(&mut it, &mut reg) {
        Ok(c) => c,
        Err(p) => return p,
    };
    let Some(c) = it.next().map(nv_alias) else {
        return Parse::Incomplete;
    };
    let op = match c {
        'd' | 'c' | 'y' | '<' | '>' | '!' | '=' => Some(c),
        'g' => match it.peek() {
            None => return Parse::Incomplete,
            Some('u') => Some(OP_LOWER),
            Some('U') => Some(OP_UPPER),
            Some('~') => Some(OP_TOGGLE),
            Some('?') => Some(OP_ROT13),
            Some('q') => Some(OP_FORMAT),
            Some('w') => Some(OP_FORMAT2),
            Some('@') => Some(OP_FUNCTION),
            Some(_) => None,
        },
        'z' => match it.peek() {
            None => return Parse::Incomplete,
            Some('f') => Some(OP_FOLD),
            Some(_) => None,
        },
        _ => None,
    };
    let mut force = None;
    let (op, c2, key) = if let Some(op) = op {
        if c == 'g' || c == 'z' {
            it.next();
        }
        let suffix = match op {
            OP_LOWER => Some('u'),
            OP_UPPER => Some('U'),
            OP_TOGGLE => Some('~'),
            OP_ROT13 => Some('?'),
            OP_FORMAT => Some('q'),
            OP_FORMAT2 => Some('w'),
            _ => None,
        };
        // `g@g@` is doubled, `g@@` is not (`@` is `nv_at`, which clears the operator).
        let gsuffix = if op == OP_FUNCTION { Some('@') } else { suffix };
        let mut c2 = count(&mut it);
        // `nv_visual` while an operator is pending: the last of `v`, `V` and `CTRL-V` forces the motion type; a count may follow it.
        while let Some(&f) = it.peek() {
            if !matches!(f, 'v' | 'V' | '\x16') {
                break;
            }
            force = Some(f);
            it.next();
            if let Some(n) = count(&mut it) {
                c2 = Some(c2.unwrap_or(1) * n);
            }
        }
        let Some(m) = it.next().map(nv_alias) else {
            return Parse::Incomplete;
        };
        let key = if force.is_some() && (m == op || Some(m) == suffix || m == '_') {
            // `dv_`, `dvd`: `nv_lineop` as a motion; the type is forced afterwards.
            '_'
        } else if m == op || Some(m) == suffix || m == '_' {
            op
        } else if m == 'z' && op == OP_FOLD {
            // `zfzf` is doubled (`nv_lineop`).
            match it.peek() {
                None => return Parse::Incomplete,
                Some('f') => {
                    it.next();
                    op
                }
                Some(_) => return Parse::Invalid,
            }
        } else if m == 'g' && gsuffix.is_some() {
            // `gugu` is doubled, `gugg` lowercases to the first line.
            match it.peek() {
                None => return Parse::Incomplete,
                Some(&n) if Some(n) == gsuffix => {
                    it.next();
                    op
                }
                Some(_) => 'g',
            }
        } else if MOTIONS.contains(m)
            || matches!(m, 'i' | 'a' | '[' | ']')
            || (op == 'd' && matches!(m, 'p' | 'o'))
        {
            // `dp` and `do` are `:diffput` and `:diffget`.
            m
        } else {
            return Parse::Invalid;
        };
        (Some(op), c2, key)
    } else if MOTIONS.contains(c) || COMMANDS.contains(c) {
        (None, None, c)
    } else {
        return Parse::Invalid;
    };
    let mut key = key;
    if key == 'g' {
        match it.next() {
            None => return Parse::Incomplete,
            Some('g') => {}
            Some(G_END_MARK) => key = g_key('\x7f'),
            // `g<Home>` is `g0`.
            Some(HOME_KEY) => key = g_key('0'),
            Some(c) if G_MOTIONS.contains(c) || (op.is_none() && G_COMMANDS.contains(c)) => {
                key = g_key(c)
            }
            Some(_) => return Parse::Invalid,
        }
    }
    let arg = if ARG_KEYS.contains(key)
        || key == g_key('r')
        || (op.is_some() && matches!(key, 'i' | 'a'))
    {
        let Some(a) = it.next() else {
            return Parse::Incomplete;
        };
        // `nv_replace`, `nv_vreplace`: after `Ctrl+V` or `Ctrl+Q` the char is read literally (`get_literal`); `force` says so
        // (`had_ctrl_v`).
        if matches!(key, 'r') || key == g_key('r') {
            if matches!(a, '\x16' | '\x11') {
                let Some(n) = it.next() else {
                    return Parse::Incomplete;
                };
                let c = match super::literal::Lit::begin(n) {
                    None => n,
                    Some(mut lit) => loop {
                        // (A char that ends the code without being part of it is left out.)
                        let Some(d) = it.next() else {
                            return Parse::Incomplete;
                        };
                        match lit.push(d) {
                            super::literal::Push::More => {}
                            _ => break lit.finish().unwrap_or(n),
                        }
                    },
                };
                force = Some('\x16');
                Some(c)
            } else {
                Some(a)
            }
        } else {
            Some(a)
        }
    } else {
        None
    };
    let count = match (c1, c2) {
        (None, None) => None,
        (a, b) => Some((a.unwrap_or(1) * b.unwrap_or(1)).min(MAX_COUNT)),
    };
    // `normal_get_additional_char`: the char of a command that takes text takes the composing chars that follow it.
    let mut tail = Tail::default();
    // `CTRL-W g` reads one more char (`plain_vgetc`): `CTRL-W g]`, `CTRL-W g}`...
    if key == '\x17' && matches!(arg, Some('g' | '\x07')) {
        let Some(x) = it.next() else {
            return Parse::Incomplete;
        };
        tail.push(x);
    }
    if let (Some(a), true) = (
        arg,
        matches!(key, 'f' | 'F' | 't' | 'T' | 'r') || key == g_key('r'),
    ) {
        while let Some(&n) = it.peek() {
            let all: String = std::iter::once(a)
                .chain(tail.chars().iter().copied())
                .chain(std::iter::once(n))
                .collect();
            if super::graphemes::iter(&all).count() != 1 || !tail.push(n) {
                break;
            }
            it.next();
        }
    }
    let opcount = if op == Some('d') && matches!(key, 'p' | 'o') {
        c1
    } else {
        None
    };
    Parse::Cmd(Cmd {
        reg,
        count,
        op,
        key,
        arg,
        tail,
        force,
        opcount,
    })
}

/// `normal_cmd` before the command char: counts and `"x` in any order. A register keeps the count typed before it
/// (`nv_regname`: `opcount`), a count after it multiplies that one (`normal_get_command_count`), the last register wins.
pub(super) fn prefix(
    it: &mut Peekable<Chars>,
    reg: &mut Option<char>,
) -> Result<Option<usize>, Parse> {
    let mut total = None;
    loop {
        if let Some(n) = count(it) {
            total = Some((total.unwrap_or(1) * n).min(MAX_COUNT));
        } else if it.peek() == Some(&'"') {
            register(it, reg)?;
        } else {
            return Ok(total);
        }
    }
}

/// `nv_tilde` with 'tildeop': a `~` after the counts and the register is the operator `g~` (`nv_operator`).
pub(super) fn tilde_op(s: &str) -> std::borrow::Cow<'_, str> {
    let mut it = s.chars().peekable();
    if prefix(&mut it, &mut None).is_ok() && it.peek() == Some(&'~') {
        let at = s.len() - it.collect::<String>().len();
        return format!("{}g{}", &s[..at], &s[at..]).into();
    }
    s.into()
}

/// The keys are only counts and registers, the last register complete (`2"a3`, not `2"`).
pub(super) fn only_prefix(s: &str) -> bool {
    let mut it = s.chars().peekable();
    prefix(&mut it, &mut None).is_ok() && it.next().is_none()
}

/// The keys end with a `"` that waits for the name of its register.
pub(super) fn reg_pending(s: &str) -> bool {
    prefix(&mut s.chars().peekable(), &mut None) == Err(Parse::Incomplete)
}

fn register(it: &mut Peekable<Chars>, reg: &mut Option<char>) -> Result<(), Parse> {
    if it.peek() == Some(&'"') {
        it.next();
        match it.next() {
            None => return Err(Parse::Incomplete),
            Some(r) if valid_reg(r) => *reg = Some(r),
            Some(_) => return Err(Parse::Invalid),
        }
    }
    Ok(())
}

/// A leading `0` is the motion, not a count.
pub(super) fn count(it: &mut Peekable<Chars>) -> Option<usize> {
    if !matches!(it.peek(), Some('1'..='9')) {
        return None;
    }
    let mut n = 0;
    while let Some(d) = it.peek().and_then(|c| c.to_digit(10)) {
        it.next();
        n = (n * 10 + d as usize).min(MAX_COUNT);
    }
    Some(n)
}

/// Pending keys without their counts, so `.` can apply a new one (`2dd` then `3.` is `3dd`).
pub(super) fn strip_counts(s: &str) -> String {
    let mut it = s.chars().peekable();
    let mut out = String::new();
    // (Only the last register counts, as in the redo buffer of `prep_redo_cmd`.)
    let mut reg = None;
    if prefix(&mut it, &mut reg) == Err(Parse::Incomplete) {
        out.push('"');
    }
    if let Some(r) = reg {
        out.insert(0, r);
        out.insert(0, '"');
    }
    let Some(c) = it.next() else { return out };
    out.push(c);
    let case_op = (c == 'g' && matches!(it.peek(), Some('u' | 'U' | '~')))
        || (c == 'z' && it.peek() == Some(&'f'));
    if case_op {
        out.extend(it.next());
    }
    if case_op || matches!(c, 'd' | 'c' | 'y' | '<' | '>' | '!') {
        count(&mut it);
    }
    out.extend(it);
    out
}

pub(super) fn normal_char(key: KeyEvent) -> Option<char> {
    Some(match key.code {
        KeyCode::Char(c) if key.modifiers.contains(KeyModifiers::CONTROL) => match c {
            'a'..='z' => char::from(c as u8 - b'a' + 1),
            // Terminals send Ctrl+^ as 0x1e, which `termina` reports as Ctrl+6.
            '6' | '^' => '\x1e',
            ']' | '5' => '\x1d',
            '\\' => '\x1c',
            _ => return None,
        },
        KeyCode::Char(c) => c,
        // Terminals send Ctrl+I as Tab.
        KeyCode::Tab => '\x09',
        KeyCode::Enter => '\r',
        // Ctrl+H and Backspace are the same key in Normal mode (`nv_ctrlh`).
        KeyCode::Backspace => '\x08',
        // `K_S_LEFT` is `b`, `K_C_LEFT` is `B`, `K_S_RIGHT` is `w`, `K_C_RIGHT` is `W` (`nv_bck_word`, `nv_wordcmd`).
        KeyCode::Left if key.modifiers.contains(KeyModifiers::SHIFT) => 'b',
        KeyCode::Left if key.modifiers.contains(KeyModifiers::CONTROL) => 'B',
        KeyCode::Right if key.modifiers.contains(KeyModifiers::SHIFT) => 'w',
        KeyCode::Right if key.modifiers.contains(KeyModifiers::CONTROL) => 'W',
        // `K_S_UP` and `K_S_DOWN` are `nv_page` (`CTRL-B`, `CTRL-F`).
        KeyCode::Up if key.modifiers.contains(KeyModifiers::SHIFT) => '\x02',
        KeyCode::Down if key.modifiers.contains(KeyModifiers::SHIFT) => '\x06',
        KeyCode::Left => 'h',
        KeyCode::Down => 'j',
        KeyCode::Up => 'k',
        KeyCode::Right => 'l',
        KeyCode::Home if key.modifiers.contains(KeyModifiers::CONTROL) => CTRL_HOME_KEY,
        KeyCode::End if key.modifiers.contains(KeyModifiers::CONTROL) => CTRL_END_KEY,
        KeyCode::Home => HOME_KEY,
        KeyCode::End => '$',
        KeyCode::PageDown if key.modifiers.contains(KeyModifiers::CONTROL) => CTRL_PAGEDOWN_KEY,
        KeyCode::PageUp if key.modifiers.contains(KeyModifiers::CONTROL) => CTRL_PAGEUP_KEY,
        KeyCode::PageDown => '\x06',
        KeyCode::PageUp => '\x02',
        // `nv_edit`: `K_INS` is `i`.
        KeyCode::Insert => 'i',
        _ => return None,
    })
}

/// Special keys kept in register text (a macro), as private-use chars from U+E200.
const SPECIAL: [KeyCode; 9] = [
    KeyCode::Left,
    KeyCode::Right,
    KeyCode::Up,
    KeyCode::Down,
    KeyCode::Home,
    KeyCode::End,
    KeyCode::PageUp,
    KeyCode::PageDown,
    KeyCode::Delete,
];

/// `K_PASTE_START` and `K_PASTE_END`: the keys that fence the text of a paste in a redo or a recording, as `paste_store` does.
pub(super) const PASTE_START_KEY: u8 = 252;
pub(super) const PASTE_END_KEY: u8 = 253;
/// A big paste is kept in a redo or a recording as `[START, REF, Char(id), END]`, the text in a table (`PasteState::refs`) and not as one key
/// per char (12 bytes each: a megabyte of text is 12 MB of keys). `Editor::expand_pastes` makes the keys again when they are used.
pub(super) const PASTE_REF_KEY: u8 = 254;
const PASTE_REF_BASE: u32 = 0xF0000;
/// The number of pastes the table can hold: the ids are chars of a private-use plane.
pub(super) const PASTE_REF_MAX: usize = 4096;
const PASTE_START_CHAR: char = '\u{E3F0}';
const PASTE_END_CHAR: char = '\u{E3F1}';
const PASTE_ESC_CHAR: char = '\u{E3F2}';

/// The mouse wheel keys (`<ScrollWheelUp>`, `<S-ScrollWheelDown>`, `<C-ScrollWheelLeft>`...) are `F(WHEEL_KEY + n)` keys and the private-use
/// chars from U+E300: `n % 4` is the direction (up, down, left, right), `n / 4` the modifier (none, Shift, Ctrl).
pub(super) const WHEEL_KEY: u8 = 240;
const WHEEL_CHAR: u32 = 0xE300;

/// The wheel key `<name>` is: its number, or none for another name.
fn wheel_index(name: &str) -> Option<u32> {
    let inner = name.strip_prefix('<')?.strip_suffix('>')?;
    let (mods, base) = match inner.split_once('-') {
        Some(("s", b)) => (1, b),
        Some(("c", b)) => (2, b),
        _ => (0, inner),
    };
    // `MouseDown` and `MouseUp` are the old names of `ScrollWheelUp` and `ScrollWheelDown`.
    let dir = match base {
        "scrollwheelup" | "mousedown" => 0,
        "scrollwheeldown" | "mouseup" => 1,
        "scrollwheelleft" => 2,
        "scrollwheelright" => 3,
        _ => return None,
    };
    Some(mods * 4 + dir)
}

/// The private-use char a string holds for the key `<Left>` and the like (`"\<Left>"`), the one `text_keys` turns back into
/// the key; none for any other name.
pub(super) fn special_key_char(name: &str) -> Option<char> {
    let lower = name.to_ascii_lowercase();
    if let Some(n) = wheel_index(&lower) {
        return char::from_u32(WHEEL_CHAR + n);
    }
    match lower.as_str() {
        "<c-home>" => return Some(CTRL_HOME_CHAR),
        "<c-end>" => return Some(CTRL_END_CHAR),
        "<c-pagedown>" => return Some(CTRL_PAGEDOWN_CHAR),
        "<c-pageup>" => return Some(CTRL_PAGEUP_CHAR),
        _ => {}
    }
    let code = match lower.as_str() {
        "<left>" => KeyCode::Left,
        "<right>" => KeyCode::Right,
        "<up>" => KeyCode::Up,
        "<down>" => KeyCode::Down,
        "<home>" => KeyCode::Home,
        "<end>" => KeyCode::End,
        "<bs>" | "<backspace>" => KeyCode::Backspace,
        "<pageup>" => KeyCode::PageUp,
        "<pagedown>" => KeyCode::PageDown,
        "<del>" | "<delete>" => KeyCode::Delete,
        // Any other key: the char of `getchar.rs`.
        _ => {
            return match super::script::parse_key_name(name, true) {
                Ok(Some((code, mods, len))) if len == name.len() => {
                    super::getchar::mkey_char(super::mapping::MKey { code, mods })
                }
                _ => None,
            };
        }
    };
    key_char(code.into())
}

pub(super) fn is_ctrl_home_end_char(c: char) -> bool {
    matches!(
        c,
        CTRL_HOME_CHAR | CTRL_END_CHAR | CTRL_PAGEDOWN_CHAR | CTRL_PAGEUP_CHAR
    )
}

/// A key as register text: chars as themselves, Ctrl+<letter> as its control char, Esc `\x1b`,
/// Enter `\r`, Backspace `\x7f`, Tab `\t`, other special keys as private-use chars. None for a
/// key that has no text (F keys).
pub(super) fn key_char(key: KeyEvent) -> Option<char> {
    Some(match key.code {
        KeyCode::Char(_) if key.modifiers.contains(KeyModifiers::CONTROL) => normal_char(key)?,
        KeyCode::Char(c) => c,
        KeyCode::Escape => '\x1b',
        KeyCode::Enter => '\r',
        KeyCode::Backspace => '\x7f',
        KeyCode::Tab => '\t',
        KeyCode::Home if key.modifiers.contains(KeyModifiers::CONTROL) => CTRL_HOME_CHAR,
        KeyCode::End if key.modifiers.contains(KeyModifiers::CONTROL) => CTRL_END_CHAR,
        KeyCode::PageDown if key.modifiers.contains(KeyModifiers::CONTROL) => CTRL_PAGEDOWN_CHAR,
        KeyCode::PageUp if key.modifiers.contains(KeyModifiers::CONTROL) => CTRL_PAGEUP_CHAR,
        KeyCode::Function(PASTE_START_KEY) => PASTE_START_CHAR,
        KeyCode::Function(PASTE_END_KEY) => PASTE_END_CHAR,
        KeyCode::Function(n) if (WHEEL_KEY..WHEEL_KEY + 12).contains(&n) => {
            char::from_u32(WHEEL_CHAR + u32::from(n - WHEEL_KEY)).expect("private-use char")
        }
        code => char::from_u32(0xE200 + SPECIAL.iter().position(|&k| k == code)? as u32)
            .expect("private-use char"),
    })
}

/// Keys of register text (a macro, `:normal`): the inverse of `key_char`; `\n` is Enter too. The text between the paste markers is
/// literal, each char one key, and `PASTE_ESC_CHAR` takes the next one as it is (`macro_text` writes it).
pub(super) fn text_keys(s: &str) -> Vec<KeyEvent> {
    let one = |c: char| -> Option<KeyEvent> {
        Some(match c {
            '\x1b' => KeyCode::Escape.into(),
            '\r' | '\n' => KeyCode::Enter.into(),
            '\x7f' => KeyCode::Backspace.into(),
            c if (0xE200..0xE200 + SPECIAL.len() as u32).contains(&(c as u32)) => {
                SPECIAL[c as usize - 0xE200].into()
            }
            PASTE_END_CHAR => KeyCode::Function(PASTE_END_KEY).into(),
            CTRL_HOME_CHAR => KeyEvent::new(KeyCode::Home, KeyModifiers::CONTROL),
            CTRL_END_CHAR => KeyEvent::new(KeyCode::End, KeyModifiers::CONTROL),
            CTRL_PAGEDOWN_CHAR => KeyEvent::new(KeyCode::PageDown, KeyModifiers::CONTROL),
            CTRL_PAGEUP_CHAR => KeyEvent::new(KeyCode::PageUp, KeyModifiers::CONTROL),
            c if (WHEEL_CHAR..WHEEL_CHAR + 12).contains(&(c as u32)) => {
                KeyCode::Function(WHEEL_KEY + (c as u32 - WHEEL_CHAR) as u8).into()
            }
            c => match super::getchar::char_mkey(c) {
                Some(k) => return super::getchar::event_of(k),
                None => char_key(c),
            },
        })
    };
    let mut out = Vec::new();
    let mut chars = s.chars();
    while let Some(c) = chars.next() {
        if c != PASTE_START_CHAR {
            out.extend(one(c));
            continue;
        }
        out.push(KeyCode::Function(PASTE_START_KEY).into());
        let mut literal = false;
        for c in chars.by_ref() {
            if !literal && c == PASTE_ESC_CHAR {
                literal = true;
            } else if !literal && c == PASTE_END_CHAR {
                break;
            } else {
                literal = false;
                out.push(KeyCode::Char(c).into());
            }
        }
        out.push(KeyCode::Function(PASTE_END_KEY).into());
    }
    out
}

/// The keys of a big paste: the markers around a reference to its text (`id` below `PASTE_REF_MAX`).
pub(super) fn paste_ref_keys(id: usize) -> Vec<KeyEvent> {
    let id = char::from_u32(PASTE_REF_BASE + id as u32).expect("private-use char");
    vec![
        KeyCode::Function(PASTE_START_KEY).into(),
        KeyCode::Function(PASTE_REF_KEY).into(),
        KeyCode::Char(id).into(),
        KeyCode::Function(PASTE_END_KEY).into(),
    ]
}

/// The id a reference key `Char(c)` has.
pub(super) fn paste_ref_id(c: char) -> Option<usize> {
    (c as u32)
        .checked_sub(PASTE_REF_BASE)
        .map(|n| n as usize)
        .filter(|&n| n < PASTE_REF_MAX)
}

/// The keys of a paste for a redo or a recording: the markers around one plain key per char.
pub(super) fn paste_keys(text: &str) -> Vec<KeyEvent> {
    // A char is at least a byte: the keys are made in one allocation (a paste of 1 MiB is 12 MB of keys, and doubling copied it ~20 times).
    let mut keys = Vec::with_capacity(text.len() + 2);
    keys.push(KeyCode::Function(PASTE_START_KEY).into());
    keys.extend(text.chars().map(|c| KeyEvent::from(KeyCode::Char(c))));
    keys.push(KeyCode::Function(PASTE_END_KEY).into());
    keys
}

/// What a recording stores in the register: `key_char` of each key, the text of a paste as it is, escaping the three chars that
/// would end or start one.
pub(super) fn macro_text(keys: Vec<KeyEvent>) -> String {
    let mut out = String::new();
    let mut in_paste = false;
    for k in keys {
        match k.code {
            KeyCode::Function(PASTE_START_KEY) => in_paste = true,
            KeyCode::Function(PASTE_END_KEY) => in_paste = false,
            KeyCode::Char(c) if in_paste => {
                if matches!(c, PASTE_START_CHAR | PASTE_END_CHAR | PASTE_ESC_CHAR) {
                    out.push(PASTE_ESC_CHAR);
                }
                out.push(c);
                continue;
            }
            _ => {}
        }
        // A mouse key has no char of its own here: the one of its `K_SPECIAL` form.
        out.extend(key_char(k).or_else(|| super::getchar::mkey_char(super::getchar::mkey_of(k))));
    }
    out
}

/// Inverse of `normal_char`, for replaying stored commands.
pub(super) fn char_key(c: char) -> KeyEvent {
    let ctrl = |c| KeyEvent::new(KeyCode::Char(c), KeyModifiers::CONTROL);
    match c {
        '\x09' => KeyCode::Tab.into(),
        '\x01'..='\x1a' => ctrl(char::from(c as u8 - 1 + b'a')),
        '\x1e' => ctrl('6'),
        c => KeyCode::Char(c).into(),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn cmd(count: Option<usize>, op: Option<char>, key: char, arg: Option<char>) -> Parse {
        Parse::Cmd(Cmd {
            reg: None,
            count,
            op,
            key,
            arg,
            tail: Tail::default(),
            force: None,
            opcount: None,
        })
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn tildeop_makes_tilde_an_operator() {
        assert_eq!(tilde_op("~"), "g~");
        assert_eq!(tilde_op("3\"a2~w"), "3\"a2g~w");
        assert_eq!(tilde_op("g~"), "g~");
        assert_eq!(tilde_op("d~"), "d~");
        assert_eq!(tilde_op("\""), "\"");
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn counts_operators_and_prefixes() {
        assert_eq!(parse("3dd"), cmd(Some(3), Some('d'), 'd', None));
        assert_eq!(parse("d2w"), cmd(Some(2), Some('d'), 'w', None));
        assert_eq!(parse("2d3w"), cmd(Some(6), Some('d'), 'w', None));
        assert_eq!(parse("10j"), cmd(Some(10), None, 'j', None));
        assert_eq!(parse("0"), cmd(None, None, '0', None));
        assert_eq!(parse("d0"), cmd(None, Some('d'), '0', None));
        assert_eq!(parse("gg"), cmd(None, None, 'g', None));
        assert_eq!(parse("dgg"), cmd(None, Some('d'), 'g', None));
        assert_eq!(
            parse("99999999999999999999x"),
            cmd(Some(MAX_COUNT), None, 'x', None)
        );
        assert_eq!(parse("fx"), cmd(None, None, 'f', Some('x')));
        assert_eq!(parse("d2tx"), cmd(Some(2), Some('d'), 't', Some('x')));
        assert_eq!(parse("3r "), cmd(Some(3), None, 'r', Some(' ')));
        assert_eq!(parse("3>>"), cmd(Some(3), Some('>'), '>', None));
        assert_eq!(parse("<j"), cmd(None, Some('<'), 'j', None));
        assert_eq!(parse("diw"), cmd(None, Some('d'), 'i', Some('w')));
        assert_eq!(parse("2ca("), cmd(Some(2), Some('c'), 'a', Some('(')));
        assert_eq!(parse("i"), cmd(None, None, 'i', None));
        assert_eq!(parse("zz"), cmd(None, None, 'z', Some('z')));
        assert_eq!(parse("ma"), cmd(None, None, 'm', Some('a')));
        assert_eq!(parse("d'a"), cmd(None, Some('d'), '\'', Some('a')));
        assert_eq!(parse("3@@"), cmd(Some(3), None, '@', Some('@')));
        assert_eq!(parse("\x16"), cmd(None, None, '\x16', None));
        assert_eq!(parse("3g-"), cmd(Some(3), None, g_key('-'), None));
        assert_eq!(parse("g+"), cmd(None, None, g_key('+'), None));
        assert_eq!(parse("dg-"), Parse::Invalid);
        let with_reg = |r, p: Parse| match p {
            Parse::Cmd(c) => Parse::Cmd(Cmd { reg: Some(r), ..c }),
            p => p,
        };
        assert_eq!(
            parse("2\"a3x"),
            with_reg('a', cmd(Some(6), None, 'x', None))
        );
        assert_eq!(
            parse("2\"a\"a3x"),
            with_reg('a', cmd(Some(6), None, 'x', None))
        );
        assert_eq!(
            parse("\"a2\"b3x"),
            with_reg('b', cmd(Some(6), None, 'x', None))
        );
        assert_eq!(
            parse("2\"a3d4w"),
            with_reg('a', cmd(Some(24), Some('d'), 'w', None))
        );
        assert!(
            op_pending("2\"a3d")
                && only_prefix("2\"a3")
                && !only_prefix("2\"")
                && reg_pending("2\"a\"")
        );
        assert!(!is_motion(g_key('-')) && is_motion('w') && !is_motion('x'));
        for s in [
            "", "3", "d", "d2", "g", "dg", "f", "dt", "r", "di", "z", "\"", "\"a", "gu", "gug",
        ] {
            assert_eq!(parse(s), Parse::Incomplete, "{s:?}");
        }
        for s in ["Z", "dz", "dx", "gx", "dy", "dr", "\"!", "gux"] {
            assert_eq!(parse(s), Parse::Invalid, "{s:?}");
        }
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn case_operators() {
        assert_eq!(parse("guw"), cmd(None, Some(OP_LOWER), 'w', None));
        assert_eq!(parse("gUiw"), cmd(None, Some(OP_UPPER), 'i', Some('w')));
        assert_eq!(
            parse("2g~~"),
            cmd(Some(2), Some(OP_TOGGLE), OP_TOGGLE, None)
        );
        assert_eq!(parse("guu"), cmd(None, Some(OP_LOWER), OP_LOWER, None));
        assert_eq!(parse("gugu"), cmd(None, Some(OP_LOWER), OP_LOWER, None));
        assert_eq!(parse("gUgU"), cmd(None, Some(OP_UPPER), OP_UPPER, None));
        assert_eq!(parse("g??"), cmd(None, Some(OP_ROT13), OP_ROT13, None));
        assert_eq!(parse("g?g?"), cmd(None, Some(OP_ROT13), OP_ROT13, None));
        assert_eq!(parse("g?iw"), cmd(None, Some(OP_ROT13), 'i', Some('w')));
        assert_eq!(
            parse("g@g@"),
            cmd(None, Some(OP_FUNCTION), OP_FUNCTION, None)
        );
        assert_eq!(parse("g@iw"), cmd(None, Some(OP_FUNCTION), 'i', Some('w')));
        assert_eq!(parse("g@@"), Parse::Invalid);
        assert!(op_pending("2g@"));
        assert_eq!(parse("gugg"), cmd(None, Some(OP_LOWER), 'g', None));
        assert_eq!(parse("gu3j"), cmd(Some(3), Some(OP_LOWER), 'j', None));
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn registers() {
        let reg = |r, count, op, key| {
            Parse::Cmd(Cmd {
                reg: Some(r),
                count,
                op,
                key,
                arg: None,
                tail: Tail::default(),
                force: None,
                opcount: None,
            })
        };
        assert_eq!(parse("\"ayy"), reg('a', None, Some('y'), 'y'));
        assert_eq!(parse("\"a3p"), reg('a', Some(3), None, 'p'));
        assert_eq!(parse("3\"+p"), reg('+', Some(3), None, 'p'));
        assert_eq!(parse("\"Add"), reg('A', None, Some('d'), 'd'));
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn strips_counts() {
        assert_eq!(strip_counts("2dd"), "dd");
        assert_eq!(strip_counts("2d3w"), "dw");
        assert_eq!(strip_counts("\"a3p"), "\"ap");
        assert_eq!(strip_counts("3\"ap"), "\"ap");
        assert_eq!(strip_counts("2gu3w"), "guw");
        assert_eq!(strip_counts("d0"), "d0");
        assert_eq!(strip_counts("3x"), "x");
        assert_eq!(strip_counts("2f3"), "f3");
        assert_eq!(strip_counts(""), "");
        assert_eq!(strip_counts("2\"a\"b3x"), "\"bx");
        assert_eq!(strip_counts("2\"a\""), "\"a\"");
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn keys_round_trip() {
        for c in ['a', '\x1e'].into_iter().chain('\x01'..='\x1a') {
            assert_eq!(normal_char(char_key(c)), Some(c));
        }
        assert_eq!(char_key('\x09'), KeyCode::Tab.into());
        // Register text round trip, special keys included.
        let keys: Vec<KeyEvent> = [
            KeyCode::Char('a'),
            KeyCode::Escape,
            KeyCode::Enter,
            KeyCode::Backspace,
            KeyCode::Tab,
            KeyCode::Left,
            KeyCode::Delete,
        ]
        .into_iter()
        .map(KeyEvent::from)
        .chain([KeyEvent::new(KeyCode::Char('w'), KeyModifiers::CONTROL)])
        .collect();
        let text: String = keys.iter().map(|&k| key_char(k).unwrap()).collect();
        assert_eq!(text, "a\x1b\r\x7f\t\u{e200}\u{e208}\x17");
        assert_eq!(text_keys(&text), keys);
        assert_eq!(text_keys("\n"), [KeyEvent::from(KeyCode::Enter)]);
        assert_eq!(key_char(KeyCode::Function(1).into()), None);
        assert_eq!(
            normal_char(KeyEvent::new(KeyCode::Char('1'), KeyModifiers::CONTROL)),
            None
        );
        assert_eq!(normal_char(KeyCode::Function(1).into()), None);
    }
}
