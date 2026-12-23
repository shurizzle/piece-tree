//! What the terminal can do: the terminfo entry of `$TERM`, patched and augmented as Neovim's TUI does (`terminfo_start`,
//! `patch_terminfo_bugs`, `augment_terminfo` of `tui/tui.c`), with a built-in `xterm-256color` when the database has none.

use std::env;

use terminfo::{
    Database, Value,
    expand::{Context, Expand, Parameter},
};

use super::expand::Program;

/// The capabilities the TUI uses, in the order of `NAMES`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
#[repr(usize)]
pub enum Cap {
    CursorAddress,
    CursorHome,
    CarriageReturn,
    CursorLeft,
    CursorRight,
    CursorDown,
    CursorUp,
    ParmLeftCursor,
    ParmRightCursor,
    ParmDownCursor,
    ParmUpCursor,
    ClearScreen,
    ClrEos,
    ClrEol,
    EraseChars,
    ChangeScrollRegion,
    SetLrMargin,
    DeleteLine,
    ParmDeleteLine,
    InsertLine,
    ParmInsertLine,
    ExitAttributeMode,
    SetAttributes,
    EnterBoldMode,
    EnterUnderlineMode,
    EnterStandoutMode,
    EnterReverseMode,
    EnterDimMode,
    EnterBlinkMode,
    EnterItalicsMode,
    EnterStrikethroughMode,
    EnterSecureMode,
    SetAForeground,
    SetABackground,
    SetRgbForeground,
    SetRgbBackground,
    SetUnderlineStyle,
    CursorInvisible,
    CursorNormal,
    SetCursorStyle,
    ResetCursorStyle,
    SetCursorColor,
    ResetCursorColor,
    EnterCaMode,
    ExitCaMode,
    KeypadXmit,
    KeypadLocal,
    Bell,
    FlashScreen,
    /// How many there are.
    Count,
}

/// The terminfo names, one for each `Cap`.
const NAMES: [&str; Cap::Count as usize] = [
    "cup", "home", "cr", "cub1", "cuf1", "cud1", "cuu1", "cub", "cuf", "cud", "cuu", "clear", "ed",
    "el", "ech", "csr", "smglr", "dl1", "dl", "il1", "il", "sgr0", "sgr", "bold", "smul", "smso",
    "rev", "dim", "blink", "sitm", "smxx", "invis", "setaf", "setab", "setrgbf", "setrgbb",
    "Smulx", "civis", "cnorm", "Ss", "Se", "Cs", "Cr", "smcup", "rmcup", "smkx", "rmkx", "bel",
    "flash",
];

/// What does not come from terminfo.
#[derive(Clone, Debug, Default)]
pub struct Ext {
    /// `CSI r`: some terminals take it where terminfo has the longer `csr` for the whole screen.
    pub reset_scroll_region: Option<&'static str>,
}

/// The environment the terminal is told apart by (`terminfo_start`).
#[derive(Clone, Debug, Default)]
pub struct Env {
    pub term: String,
    pub colorterm: Option<String>,
    pub term_program: Option<String>,
    pub term_program_version: Option<String>,
    pub vte_version: i32,
    pub konsole_version: i32,
    pub xterm_version: bool,
    pub tmux: bool,
}

impl Env {
    pub fn from_process() -> Env {
        let var = |n: &str| env::var(n).ok().filter(|v| !v.is_empty());
        let num = |n: &str| var(n).and_then(|v| v.parse().ok()).unwrap_or(0);
        let konsole =
            var("KONSOLE_PROFILE_NAME").is_some() || var("KONSOLE_DBUS_SESSION").is_some();
        Env {
            term: var("TERM").unwrap_or_default(),
            colorterm: var("COLORTERM"),
            term_program: var("TERM_PROGRAM"),
            term_program_version: var("TERM_PROGRAM_VERSION"),
            vte_version: num("VTE_VERSION"),
            konsole_version: if num("KONSOLE_VERSION") != 0 {
                num("KONSOLE_VERSION")
            } else {
                i32::from(konsole)
            },
            xterm_version: var("XTERM_VERSION").is_some(),
            tmux: var("TMUX").is_some(),
        }
    }

    /// `terminfo_is_term_family`: `term` is `family` or starts with `family-`.
    fn is(&self, family: &str) -> bool {
        self.term == family
            || self
                .term
                .strip_prefix(family)
                .is_some_and(|r| r.starts_with('-'))
    }

    fn colorterm_has(&self, s: &str) -> bool {
        self.colorterm.as_deref().is_some_and(|c| c.contains(s))
    }
}

/// The terminal's terminfo entry, patched.
#[derive(Clone, Debug)]
pub struct Caps {
    defs: Vec<Option<Vec<u8>>>,
    /// The strings of `defs` compiled, when `Program` can (made once the entry is patched: `compile_all`).
    progs: Vec<Option<Program>>,
    pub bce: bool,
    pub max_colors: i32,
    /// `$TERM` the entry was loaded for (`&term`); empty for the builtin one.
    pub term: String,
    /// The terminal has 24-bit colors (`COLORTERM`, `Tc`/`RGB`, or both `setrgbf` and `setrgbb`).
    pub rgb: bool,
    pub ext: Ext,
    /// Applications may leave the right margin deferred (`immediate_wrap_after_last_column` is the other kind).
    pub immediate_wrap_after_last_column: bool,
}

impl Caps {
    pub fn get(&self, cap: Cap) -> Option<&[u8]> {
        self.defs[cap as usize].as_deref()
    }

    fn set(&mut self, cap: Cap, v: &str) {
        self.defs[cap as usize] = Some(v.as_bytes().to_vec());
    }

    fn set_if_empty(&mut self, cap: Cap, v: &str) {
        if self.defs[cap as usize].is_none() {
            self.set(cap, v);
        }
    }

    /// The terminfo entry of `env.term` from the database (or the built-in one), patched and augmented.
    pub fn load(env: &Env) -> Caps {
        let mut caps = Database::from_name(&env.term)
            .ok()
            .map_or_else(Caps::builtin, |db| Caps::from_db(&db));
        // Truecolor support must be checked before patching and augmenting.
        caps.rgb = env
            .colorterm
            .as_deref()
            .is_some_and(|c| c == "truecolor" || c == "24bit")
            || caps.rgb
            || (caps.get(Cap::SetRgbForeground).is_some()
                && caps.get(Cap::SetRgbBackground).is_some());
        caps.term.clone_from(&env.term);
        caps.patch_bugs(env);
        caps.augment(env);
        caps.compile_all();
        caps.immediate_wrap_after_last_column = ["conemu", "cygwin", "win32con", "interix"]
            .iter()
            .any(|f| env.is(f));
        caps
    }

    fn from_db(db: &Database) -> Caps {
        let defs = NAMES
            .iter()
            .map(|n| match db.raw(n) {
                Some(Value::String(s)) => Some(s.clone()),
                _ => None,
            })
            .collect();
        let max_colors = match db.raw("colors") {
            Some(Value::Number(n)) => *n,
            _ => 0,
        };
        let flag = |n: &str| matches!(db.raw(n), Some(Value::True));
        Caps {
            progs: vec![None; Cap::Count as usize],
            defs,
            bce: flag("bce"),
            max_colors,
            term: String::new(),
            rgb: flag("Tc") || flag("RGB"),
            ext: Ext::default(),
            immediate_wrap_after_last_column: false,
        }
    }

    /// An `xterm-256color` entry, for a `$TERM` the database does not have.
    pub fn builtin() -> Caps {
        let mut caps = Caps {
            defs: vec![None; Cap::Count as usize],
            progs: vec![None; Cap::Count as usize],
            bce: true,
            max_colors: 256,
            term: String::new(),
            rgb: false,
            ext: Ext::default(),
            immediate_wrap_after_last_column: false,
        };
        for (cap, v) in [
            (Cap::CursorAddress, "\x1b[%i%p1%d;%p2%dH"),
            (Cap::CursorHome, "\x1b[H"),
            (Cap::CarriageReturn, "\r"),
            (Cap::CursorLeft, "\x08"),
            (Cap::CursorRight, "\x1b[C"),
            (Cap::CursorDown, "\n"),
            (Cap::CursorUp, "\x1b[A"),
            (Cap::ParmLeftCursor, "\x1b[%p1%dD"),
            (Cap::ParmRightCursor, "\x1b[%p1%dC"),
            (Cap::ParmDownCursor, "\x1b[%p1%dB"),
            (Cap::ParmUpCursor, "\x1b[%p1%dA"),
            (Cap::ClearScreen, "\x1b[H\x1b[2J"),
            (Cap::ClrEos, "\x1b[J"),
            (Cap::ClrEol, "\x1b[K"),
            (Cap::EraseChars, "\x1b[%p1%dX"),
            (Cap::ChangeScrollRegion, "\x1b[%i%p1%d;%p2%dr"),
            (Cap::DeleteLine, "\x1b[M"),
            (Cap::ParmDeleteLine, "\x1b[%p1%dM"),
            (Cap::InsertLine, "\x1b[L"),
            (Cap::ParmInsertLine, "\x1b[%p1%dL"),
            (Cap::KeypadXmit, "\x1b[?1h\x1b="),
            (Cap::KeypadLocal, "\x1b[?1l\x1b>"),
            (Cap::EnterCaMode, "\x1b[?1049h"),
            (Cap::ExitCaMode, "\x1b[?1049l"),
            (Cap::ExitAttributeMode, "\x1b(B\x1b[m"),
            (Cap::EnterBoldMode, "\x1b[1m"),
            (Cap::EnterUnderlineMode, "\x1b[4m"),
            (Cap::EnterStandoutMode, "\x1b[7m"),
            (Cap::EnterReverseMode, "\x1b[7m"),
            (Cap::EnterDimMode, "\x1b[2m"),
            (Cap::EnterBlinkMode, "\x1b[5m"),
            (Cap::EnterItalicsMode, "\x1b[3m"),
            (Cap::EnterStrikethroughMode, "\x1b[9m"),
            (Cap::EnterSecureMode, "\x1b[8m"),
            (Cap::CursorInvisible, "\x1b[?25l"),
            (Cap::CursorNormal, "\x1b[?12l\x1b[?25h"),
            (Cap::Bell, "\x07"),
            (Cap::FlashScreen, "\x1b[?5h\x1b[?5l"),
        ] {
            caps.set(cap, v);
        }
        caps.set(Cap::SetAForeground, XTERM_SETAF_256);
        caps.set(Cap::SetABackground, XTERM_SETAB_256);
        caps
    }

    /// The built-in entry, patched and augmented for `env`: a terminal that does not depend on this machine's database.
    pub fn builtin_for(env: &Env) -> Caps {
        let mut caps = Caps::builtin();
        caps.patch_bugs(env);
        caps.augment(env);
        caps.compile_all();
        caps
    }

    /// What `terminfo_start` and `terminfo_stop` write: the alternate screen, the keypad in application mode and bracketed paste in; and
    /// out, in the reverse order, with the cursor shown and given back its shape (`rmkx`, `cnorm`, `Se`, `rmcup`).
    pub fn enter_leave(&self) -> (Vec<u8>, Vec<u8>) {
        let (mut enter, mut leave) = (Vec::new(), Vec::new());
        self.format(Cap::EnterCaMode, &[], &mut enter);
        self.format(Cap::KeypadXmit, &[], &mut enter);
        // Bracketed paste and focus reporting (`enable_bracketed_paste`, `enable_focus_reporting`), left in the reverse order.
        enter.extend_from_slice(b"\x1b[?2004h\x1b[?1004h");
        leave.extend_from_slice(b"\x1b[?1004l\x1b[?2004l");
        self.format(Cap::CursorNormal, &[], &mut leave);
        self.format(Cap::ResetCursorStyle, &[], &mut leave);
        self.format(Cap::KeypadLocal, &[], &mut leave);
        self.format(Cap::ExitCaMode, &[], &mut leave);
        (enter, leave)
    }

    /// Compiles the strings once the entry is final.
    fn compile_all(&mut self) {
        self.progs = self
            .defs
            .iter()
            .map(|d| d.as_deref().and_then(Program::compile))
            .collect();
    }

    /// `patch_terminfo_bugs`: what the terminfo entries get wrong or lack, and the terminals that claim to be another one.
    fn patch_bugs(&mut self, env: &Env) {
        let nsterm = env
            .term_program
            .as_deref()
            .is_some_and(|p| p.contains("Apple_Terminal"))
            || env.is("nsterm");
        let (xterm, hterm, kitty, linuxvt) = (
            env.is("xterm") || nsterm,
            env.is("hterm"),
            env.is("xterm-kitty"),
            env.is("linux"),
        );
        let (rxvt, teraterm, putty, screen, st) = (
            env.is("rxvt"),
            env.is("teraterm"),
            env.is("putty"),
            env.is("screen"),
            env.is("st"),
        );
        let tmux = env.is("tmux") || env.tmux;
        let gnome = env.is("gnome") || env.is("vte");
        let iterm = ["iterm", "iterm2", "iTerm.app", "iTerm2.app"]
            .iter()
            .any(|f| env.is(f));
        let (alacritty, foot, ghostty) =
            (env.is("alacritty"), env.is("foot"), env.is("xterm-ghostty"));
        let iterm_env = env
            .term_program
            .as_deref()
            .is_some_and(|p| p.contains("iTerm.app"));
        let iterm_pretending_xterm = xterm && iterm_env;
        let gnome_pretending_xterm = xterm && env.colorterm_has("gnome-terminal");
        let mate_pretending_xterm = xterm && env.colorterm_has("mate-terminal");
        let true_xterm = xterm && env.xterm_version;
        let (vte, konsole) = (env.vte_version, env.konsole_version);

        // The terminfo cnorm starts with DECRST 12 (blink off), which takes the cursor style away from the user.
        if let Some(n) = self
            .get(Cap::CursorNormal)
            .and_then(|n| n.strip_prefix(b"\x1b[?12l"))
            .map(<[u8]>::to_vec)
        {
            self.defs[Cap::CursorNormal as usize] = Some(n);
        }
        if tmux || screen || kitty {
            // BCE does not work in some of them (#8806).
            self.bce = false;
        }
        if xterm || hterm {
            self.set_if_empty(Cap::EnterItalicsMode, "\x1b[3m");
            // Used only where DECRQM says the terminal has left and right margins.
            self.set_if_empty(Cap::SetLrMargin, "\x1b[%i%p1%d;%p2%ds");
        } else if rxvt || tmux || iterm {
            self.set_if_empty(Cap::EnterItalicsMode, "\x1b[3m");
        } else if linuxvt {
            self.set_if_empty(Cap::ParmUpCursor, "\x1b[%p1%dA");
            self.set_if_empty(Cap::ParmDownCursor, "\x1b[%p1%dB");
            self.set_if_empty(Cap::ParmRightCursor, "\x1b[%p1%dC");
            self.set_if_empty(Cap::ParmLeftCursor, "\x1b[%p1%dD");
        }
        if self.max_colors < 256 {
            if true_xterm || iterm || iterm_pretending_xterm {
                self.max_colors = 256;
                self.set(Cap::SetAForeground, XTERM_SETAF_256_COLON);
                self.set(Cap::SetABackground, XTERM_SETAB_256_COLON);
            } else if konsole != 0
                || xterm
                || gnome
                || rxvt
                || st
                || putty
                || linuxvt
                || mate_pretending_xterm
                || gnome_pretending_xterm
                || tmux
                || env.colorterm_has("256")
                || env.term.contains("256")
            {
                self.max_colors = 256;
                self.set(Cap::SetAForeground, XTERM_SETAF_256);
                self.set(Cap::SetABackground, XTERM_SETAB_256);
            }
        }
        if self.max_colors < 16 && env.colorterm.is_some() {
            self.max_colors = 16;
            self.set_if_empty(Cap::SetAForeground, XTERM_SETAF_16);
            self.set_if_empty(Cap::SetABackground, XTERM_SETAB_16);
        }
        // Terminals that cannot be trusted to report DECSCUSR support.
        if st || (vte != 0 && vte < 3900) || konsole != 0 {
            self.defs[Cap::ResetCursorStyle as usize] = None;
        }
        // DECSCUSR is widely supported, also by terminals whose terminfo lacks `Ss` and `Se`.
        if xterm
            || putty
            || hterm
            || vte != 0
            || konsole != 0
            || tmux
            || screen
            || st
            || iterm
            || iterm_pretending_xterm
            || teraterm
            || alacritty
            || env.is("cygwin")
            || foot
            || kitty
            || ghostty
            || (linuxvt && (env.xterm_version || env.colorterm.is_some()))
        {
            self.set(Cap::SetCursorStyle, "\x1b[%p1%d q");
            self.set(Cap::ResetCursorStyle, "\x1b[0 q");
        }
    }

    /// `augment_terminfo`: what is not in terminfo at all.
    fn augment(&mut self, env: &Env) {
        let nsterm = env
            .term_program
            .as_deref()
            .is_some_and(|p| p.contains("Apple_Terminal"))
            || env.is("nsterm");
        let xterm = env.is("xterm") || nsterm;
        let (hterm, rxvt, putty) = (env.is("hterm"), env.is("rxvt"), env.is("putty"));
        let tmux = env.is("tmux") || env.tmux;
        let screen = env.is("screen");
        let iterm = ["iterm", "iterm2", "iTerm.app", "iTerm2.app"]
            .iter()
            .any(|f| env.is(f));
        let iterm_env = env
            .term_program
            .as_deref()
            .is_some_and(|p| p.contains("iTerm.app"));
        let true_xterm = xterm && env.xterm_version;
        // The cursor color: `Cs` takes a string (`#rrggbb`) where its format has `%s`, else a number.
        let (alacritty, st) = (env.is("alacritty"), env.is("st"));
        if self.get(Cap::SetCursorColor).is_none() {
            if iterm || (xterm && iterm_env) {
                self.set(
                    Cap::SetCursorColor,
                    if tmux {
                        "\x1bPtmux;\x1b\x1b]Pl%p1%06x\x1b\x1b\\\x1b\\"
                    } else {
                        "\x1b]Pl%p1%06x\x1b\\"
                    },
                );
            } else if (xterm || hterm || rxvt || tmux || alacritty || st)
                && (env.vte_version == 0 || env.vte_version >= 3900)
            {
                self.set(Cap::SetCursorColor, "\x1b]12;%p1%s\x07");
            }
        }
        if self.get(Cap::SetCursorColor).is_some() {
            self.set_if_empty(Cap::ResetCursorColor, "\x1b]112\x07");
        }
        if putty || xterm || hterm || rxvt {
            self.ext.reset_scroll_region = Some("\x1b[r");
        }
        // Colons, as ISO 8613-6 says, where they are known to work.
        let has_colon_rgb = !tmux
            && !screen
            && env.vte_version == 0
            && (iterm || (xterm && iterm_env) || true_xterm);
        let (fg, bg) = if has_colon_rgb {
            (
                "\x1b[38:2:%p1%d:%p2%d:%p3%dm",
                "\x1b[48:2:%p1%d:%p2%d:%p3%dm",
            )
        } else {
            (
                "\x1b[38;2;%p1%d;%p2%d;%p3%dm",
                "\x1b[48;2;%p1%d;%p2%d;%p3%dm",
            )
        };
        self.set_if_empty(Cap::SetRgbForeground, fg);
        self.set_if_empty(Cap::SetRgbBackground, bg);
        // Extended underline: terminfo has `Smulx`, else the terminals that are known to take it.
        let weztermv = (env.term_program.as_deref() == Some("WezTerm"))
            .then_some(env.term_program_version.as_deref())
            .flatten();
        if self.get(Cap::SetUnderlineStyle).is_none()
            && (env.vte_version >= 5102
                || env.konsole_version >= 221_170
                || weztermv.is_some_and(|v| v > "20210203-095643"))
        {
            self.set(Cap::SetUnderlineStyle, "\x1b[4:%p1%dm");
        }
    }

    /// `terminfo_print`: the capability with its parameters filled in (empty when the terminal has none).
    /// `kTerm_reset_cursor_color`.
    pub fn reset_cursor_color(&self) -> Vec<u8> {
        let mut out = Vec::new();
        self.format(Cap::ResetCursorColor, &[], &mut out);
        out
    }

    /// `kTerm_set_cursor_color`: the color as `#rrggbb` when the string takes one (`%s`), else as the number `0xrrggbb`.
    pub fn set_cursor_color(&self, (r, g, b): (u8, u8, u8), out: &mut Vec<u8>) {
        let Some(def) = self.get(Cap::SetCursorColor) else {
            return;
        };
        if def.windows(2).any(|w| w == b"%s") {
            let hex = format!("#{r:02x}{g:02x}{b:02x}");
            let _ = def.expand(
                &mut *out,
                &[Parameter::String(hex.into_bytes())],
                &mut Context::default(),
            );
        } else {
            self.format(
                Cap::SetCursorColor,
                &[i32::from(r) << 16 | i32::from(g) << 8 | i32::from(b)],
                out,
            );
        }
    }

    pub fn format(&self, cap: Cap, params: &[i32], out: &mut Vec<u8>) {
        if let Some(p) = &self.progs[cap as usize] {
            p.run(params, out);
            return;
        }
        let Some(def) = self.get(cap) else { return };
        let params: Vec<Parameter> = params.iter().map(|&n| Parameter::Number(n)).collect();
        // A format that does not parse is left out, as Neovim's does.
        let _ = def.expand(&mut *out, &params, &mut Context::default());
    }
}

// Colons, like ISO 8613-6:1994/ITU T.416:1993 says, and the semicolons that every terminal takes.
const XTERM_SETAF_256_COLON: &str =
    "\x1b[%?%p1%{8}%<%t3%p1%d%e%p1%{16}%<%t9%p1%{8}%-%d%e38:5:%p1%d%;m";
const XTERM_SETAB_256_COLON: &str =
    "\x1b[%?%p1%{8}%<%t4%p1%d%e%p1%{16}%<%t10%p1%{8}%-%d%e48:5:%p1%d%;m";
const XTERM_SETAF_256: &str = "\x1b[%?%p1%{8}%<%t3%p1%d%e%p1%{16}%<%t9%p1%{8}%-%d%e38;5;%p1%d%;m";
const XTERM_SETAB_256: &str = "\x1b[%?%p1%{8}%<%t4%p1%d%e%p1%{16}%<%t10%p1%{8}%-%d%e48;5;%p1%d%;m";
const XTERM_SETAF_16: &str = "\x1b[%?%p1%{8}%<%t3%p1%d%e%p1%{16}%<%t9%p1%{8}%-%d%e39%;m";
const XTERM_SETAB_16: &str = "\x1b[%?%p1%{8}%<%t4%p1%d%e%p1%{16}%<%t10%p1%{8}%-%d%e39%;m";

#[cfg(test)]
mod tests {
    use super::*;

    fn fmt(caps: &Caps, cap: Cap, params: &[i32]) -> String {
        let mut out = Vec::new();
        caps.format(cap, params, &mut out);
        String::from_utf8(out).unwrap()
    }

    #[cfg_attr(
        miri,
        ignore = "reads the terminfo database (the home directory, files); no unsafe of rim"
    )]
    #[test]
    fn builtin_entry_expands_its_parameters() {
        let caps = Caps::builtin();
        assert_eq!(fmt(&caps, Cap::CursorAddress, &[4, 9]), "\x1b[5;10H");
        assert_eq!(fmt(&caps, Cap::ChangeScrollRegion, &[0, 49]), "\x1b[1;50r");
        assert_eq!(fmt(&caps, Cap::ParmDeleteLine, &[3]), "\x1b[3M");
        assert_eq!(fmt(&caps, Cap::SetAForeground, &[214]), "\x1b[38;5;214m");
        assert_eq!(fmt(&caps, Cap::SetAForeground, &[3]), "\x1b[33m");
        assert_eq!(fmt(&caps, Cap::SetLrMargin, &[0, 5]), "");
    }

    #[cfg_attr(
        miri,
        ignore = "reads the terminfo database (the home directory, files); no unsafe of rim"
    )]
    #[test]
    fn term_family_is_the_name_or_a_dash_suffix() {
        let env = Env {
            term: "xterm-256color".into(),
            ..Env::default()
        };
        assert!(env.is("xterm") && !env.is("xter") && !env.is("xterm-256"));
        assert!(
            Env {
                term: "xterm".into(),
                ..Env::default()
            }
            .is("xterm")
        );
    }

    #[cfg_attr(
        miri,
        ignore = "reads the terminfo database (the home directory, files); no unsafe of rim"
    )]
    #[test]
    fn xterm_gets_margins_italics_and_a_cursor_style() {
        let env = Env {
            term: "xterm-256color".into(),
            ..Env::default()
        };
        let mut caps = Caps::builtin();
        caps.patch_bugs(&env);
        caps.augment(&env);
        assert_eq!(fmt(&caps, Cap::SetLrMargin, &[0, 5]), "\x1b[1;6s");
        assert_eq!(fmt(&caps, Cap::SetCursorStyle, &[6]), "\x1b[6 q");
        assert_eq!(caps.ext.reset_scroll_region, Some("\x1b[r"));
        assert_eq!(
            fmt(&caps, Cap::SetRgbForeground, &[1, 2, 3]),
            "\x1b[38;2;1;2;3m"
        );
        // The cursor shape of the user is not reset by cnorm.
        assert_eq!(fmt(&caps, Cap::CursorNormal, &[]), "\x1b[?25h");
    }

    #[cfg_attr(
        miri,
        ignore = "reads the terminfo database (the home directory, files); no unsafe of rim"
    )]
    #[test]
    fn tmux_has_no_bce_and_the_true_xterm_colons() {
        let mut caps = Caps::builtin();
        caps.patch_bugs(&Env {
            term: "tmux-256color".into(),
            ..Env::default()
        });
        assert!(!caps.bce);
        let mut caps = Caps::builtin();
        let env = Env {
            term: "xterm-256color".into(),
            xterm_version: true,
            ..Env::default()
        };
        caps.patch_bugs(&env);
        caps.augment(&env);
        assert_eq!(
            fmt(&caps, Cap::SetRgbBackground, &[1, 2, 3]),
            "\x1b[48:2:1:2:3m"
        );
    }

    #[cfg_attr(
        miri,
        ignore = "reads the terminfo database (the home directory, files); no unsafe of rim"
    )]
    #[test]
    fn colorterm_makes_truecolor() {
        let caps = Caps::load(&Env {
            term: "no-such-terminal".into(),
            colorterm: Some("truecolor".into()),
            ..Env::default()
        });
        assert!(caps.rgb && caps.max_colors == 256);
        assert!(
            !Caps::load(&Env {
                term: "no-such-terminal".into(),
                ..Env::default()
            })
            .rgb
        );
    }
}
