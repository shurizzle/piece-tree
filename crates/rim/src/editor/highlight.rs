//! `:highlight`: highlight groups (Neovim names: `@keyword` for a capture, vim's for the interface), the
//! built-in defaults, and how a group resolves to colors.

use std::collections::HashMap;

use super::hltable::{COLORS, GROUPS, INIT_BOTH, INIT_CMDLINE, INIT_DARK, INIT_LIGHT};

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub enum Color {
    /// xterm 256-color index.
    Ansi(u8),
    Rgb(u8, u8, u8),
}

/// Text attributes (`cterm=`, `gui=`), as a bit set.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Hash)]
pub struct Attrs(u8);

impl Attrs {
    pub const BOLD: Attrs = Attrs(1);
    pub const ITALIC: Attrs = Attrs(2);
    pub const UNDERLINE: Attrs = Attrs(4);
    pub const UNDERCURL: Attrs = Attrs(8);
    pub const STRIKETHROUGH: Attrs = Attrs(16);
    pub const REVERSE: Attrs = Attrs(32);
    /// `nocombine` (`HL_NOCOMBINE`): over another style, these attributes take the place of its own instead of adding to them.
    pub const NOCOMBINE: Attrs = Attrs(64);

    /// The attributes without `a`.
    pub fn without(self, a: Attrs) -> Attrs {
        Attrs(self.0 & !a.0)
    }

    pub fn has(self, a: Attrs) -> bool {
        self.0 & a.0 != 0
    }
}

/// What a group draws: colors and attributes, after links and the `termguicolors` choice.
#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct Style {
    pub fg: Option<Color>,
    pub bg: Option<Color>,
    pub attrs: Attrs,
    /// `blend=`: how much of what is under the cells shows through (0 to 100); -1 when the group does not say.
    pub blend: i16,
}

impl Default for Style {
    fn default() -> Style {
        Style {
            fg: None,
            bg: None,
            attrs: Attrs::default(),
            blend: -1,
        }
    }
}

impl Style {
    /// `hl_combine_attr(self, prim)`: `prim` wins where it sets a color, attributes add up, but an
    /// underline kind of `prim` replaces the one of `self` (`hl_combine_ae`), and all of them with `nocombine` in `prim`.
    pub fn combine(self, prim: Style) -> Style {
        let under = Attrs::UNDERLINE.0 | Attrs::UNDERCURL.0;
        let base = if prim.attrs.has(Attrs::NOCOMBINE) {
            0
        } else if prim.attrs.0 & under != 0 {
            self.attrs.0 & !under
        } else {
            self.attrs.0
        };
        Style {
            fg: prim.fg.or(self.fg),
            bg: prim.bg.or(self.bg),
            attrs: Attrs(base | prim.attrs.0),
            blend: if prim.blend >= 0 {
                prim.blend
            } else {
                self.blend
            },
        }
    }
}

impl Style {
    /// `combine` where a color that is only the `cterm` fallback of a plane drawn with `gui` colors (an `Ansi` one) does not take the place of
    /// a `gui` one (an `Rgb` one) of `self`: `hl_combine_attr` keeps `rgb_fg_color` unless `prim` has an rgb one.
    pub fn combine_gui(self, prim: Style) -> Style {
        let keep = |s: Option<Color>, p: Option<Color>| match (s, p) {
            (Some(Color::Rgb(..)), Some(Color::Ansi(_))) => s,
            _ => p.or(s),
        };
        Style {
            fg: keep(self.fg, prim.fg),
            bg: keep(self.bg, prim.bg),
            ..self.combine(prim)
        }
    }
}

/// How colors are chosen: the default group set (`background`) and `cterm` or `gui` values (`termguicolors`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Env {
    pub light: bool,
    pub gui: bool,
}

impl Env {
    #[cfg(test)]
    pub const DARK: Env = Env {
        light: false,
        gui: false,
    };
    #[cfg(test)]
    pub const LIGHT: Env = Env {
        light: true,
        gui: false,
    };
}

// `SG_SET`: what was given by a `:highlight` command and so is not changed by the defaults.
const SG_CTERM: u8 = 2;
const SG_GUI: u8 = 4;
const SG_LINK: u8 = 8;

// `kColorIdx*`: what `rgb_*` holds is a name (index in `COLORS`), nothing, a `#rrggbb`, or `fg`/`bg`.
const IDX_NONE: i32 = -1;
const IDX_HEX: i32 = -2;
const IDX_FG: i32 = -3;
const IDX_BG: i32 = -4;

// `HlAttrFlags`.
const HL_INVERSE: u32 = 0x01;
const HL_BOLD: u32 = 0x02;
const HL_ITALIC: u32 = 0x04;
const HL_UNDERLINE_MASK: u32 = 0x38;
const HL_UNDERLINE: u32 = 0x08;
const HL_UNDERCURL: u32 = 0x10;
const HL_STANDOUT: u32 = 0x40;
const HL_STRIKETHROUGH: u32 = 0x80;
const HL_NOCOMBINE: u32 = 0x400;
pub(in crate::editor) const HL_FG_INDEXED: u32 = 0x1000;
pub(in crate::editor) const HL_BG_INDEXED: u32 = 0x0800;
pub(in crate::editor) const HL_DEFAULT: u32 = 0x2000;
pub(in crate::editor) const HL_GLOBAL: u32 = 0x4000;

/// `HlAttrs`: what `dict2hlattrs` builds and `syn_attr2entry` gives back. The terminal colors are plus one (0 is none).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(in crate::editor) struct HlAttrs {
    pub rgb_ae: u32,
    pub cterm_ae: u32,
    pub rgb_fg: i32,
    pub rgb_bg: i32,
    pub rgb_sp: i32,
    pub cterm_fg: i32,
    pub cterm_bg: i32,
    pub blend: i32,
}

impl HlAttrs {
    /// `HLATTRS_INIT`.
    pub const INIT: HlAttrs = HlAttrs {
        rgb_ae: 0,
        cterm_ae: 0,
        rgb_fg: -1,
        rgb_bg: -1,
        rgb_sp: -1,
        cterm_fg: 0,
        cterm_bg: 0,
        blend: -1,
    };
}

/// `ColorItem` of `ns_hls`: a group as `nvim_set_hl()` defined it in a namespace other than 0. `attrs` is `None` for a link
/// (`attr_id` -1).
#[derive(Clone, Debug)]
struct NsItem {
    attrs: Option<HlAttrs>,
    link: usize,
    is_default: bool,
    /// `link_global`: the link of 'winhighlight' (`HL_GLOBAL`), whose target is looked up in namespace 0.
    link_global: bool,
}

/// `hl_name_table` and `hl_attr_table`: the names of the `cterm=` and `gui=` values and what they mean.
const ATTR_NAMES: [(&str, u32); 18] = [
    ("bold", HL_BOLD),
    ("standout", HL_STANDOUT),
    ("underline", HL_UNDERLINE),
    ("undercurl", HL_UNDERCURL),
    ("underdouble", 0x18),
    ("underdotted", 0x20),
    ("underdashed", 0x28),
    ("italic", HL_ITALIC),
    ("reverse", HL_INVERSE),
    ("inverse", HL_INVERSE),
    ("strikethrough", HL_STRIKETHROUGH),
    ("altfont", 0x100),
    ("dim", 0x200),
    ("blink", 0x8000),
    ("conceal", 0x10000),
    ("overline", 0x20000),
    ("nocombine", HL_NOCOMBINE),
    ("NONE", 0),
];

/// `color_names` and `color_numbers_256`: the names `ctermfg=` takes and the number of each (a terminal with 256 colors).
const CTERM_COLORS: [(&str, i32); 28] = [
    ("Black", 0),
    ("DarkBlue", 4),
    ("DarkGreen", 2),
    ("DarkCyan", 6),
    ("DarkRed", 1),
    ("DarkMagenta", 5),
    ("Brown", 130),
    ("DarkYellow", 3),
    ("Gray", 248),
    ("Grey", 248),
    ("LightGray", 7),
    ("LightGrey", 7),
    ("DarkGray", 242),
    ("DarkGrey", 242),
    ("Blue", 12),
    ("LightBlue", 81),
    ("Green", 10),
    ("LightGreen", 121),
    ("Cyan", 14),
    ("LightCyan", 159),
    ("Red", 9),
    ("LightRed", 224),
    ("Magenta", 13),
    ("LightMagenta", 225),
    ("Yellow", 11),
    ("LightYellow", 229),
    ("White", 15),
    ("NONE", -1),
];

/// `MAX_SYN_NAME`.
const MAX_SYN_NAME: usize = 200;

/// `HlGroup`: a highlight group.
#[derive(Clone, Debug, PartialEq, Eq)]
struct HlGroup {
    name: String,
    /// `hi clear` was used.
    cleared: bool,
    /// The number of the group this one links to, 0 for none; `deflink` is the one `hi default link` made and `hi clear` restores.
    link: usize,
    deflink: usize,
    /// The script the group was last set in (`sg_script_ctx.sc_sid`), and the one of the default link (`sg_deflink_sctx`).
    script_sid: usize,
    script_lnum: usize,
    deflink_sid: usize,
    deflink_lnum: usize,
    /// `SG_*`.
    set: u8,
    cterm: u32,
    /// The terminal color number plus one: 0 is none.
    cterm_fg: i32,
    cterm_bg: i32,
    cterm_bold: bool,
    gui: u32,
    /// `gui=` was given (rim's own: the `gui` attributes then replace the `cterm` ones under `termguicolors`, even `NONE`).
    gui_given: bool,
    rgb_fg: i32,
    rgb_bg: i32,
    rgb_sp: i32,
    fg_idx: i32,
    bg_idx: i32,
    sp_idx: i32,
    /// 0 to 100, -1 when it is not set.
    blend: i32,
    /// The group `@a.b` is a part of, `@a`.
    parent: usize,
    /// `sg_attr` has `HL_DEFAULT`: `nvim_set_hl()` with `default` gave the attributes, until `:highlight` sets them again.
    api_default: bool,
}

impl HlGroup {
    fn new(name: &str, parent: usize) -> HlGroup {
        HlGroup {
            name: name.to_string(),
            cleared: true,
            link: 0,
            deflink: 0,
            script_sid: 0,
            script_lnum: 0,
            deflink_sid: 0,
            deflink_lnum: 0,
            set: 0,
            cterm: 0,
            cterm_fg: 0,
            cterm_bg: 0,
            cterm_bold: false,
            gui: 0,
            gui_given: false,
            rgb_fg: -1,
            rgb_bg: -1,
            rgb_sp: -1,
            fg_idx: IDX_NONE,
            bg_idx: IDX_NONE,
            sp_idx: IDX_NONE,
            blend: -1,
            parent,
            api_default: false,
        }
    }

    /// `highlight_clear`: the settings go, the link is the default one.
    fn clear(&mut self) {
        let (name, parent, deflink, deflink_sid, deflink_lnum, set) = (
            std::mem::take(&mut self.name),
            self.parent,
            self.deflink,
            self.deflink_sid,
            self.deflink_lnum,
            self.set,
        );
        *self = HlGroup::new(&name, parent);
        self.link = deflink;
        self.deflink = deflink;
        // The default link's script is where the group comes from again.
        self.deflink_sid = deflink_sid;
        self.deflink_lnum = deflink_lnum;
        self.script_sid = deflink_sid;
        self.script_lnum = deflink_lnum;
        // `sg_set` is the caller's to change.
        self.set = set;
    }

    /// `sg_attr != 0`: the group has an attribute of its own.
    fn has_attr(&self) -> bool {
        self.cterm != 0
            || self.cterm_fg != 0
            || self.cterm_bg != 0
            || self.gui != 0
            || self.fg_idx != IDX_NONE
            || self.bg_idx != IDX_NONE
            || self.sp_idx != IDX_NONE
            || self.blend != -1
            || self.api_default
    }

    /// `syn_attr2entry(sg_attr)`.
    fn attrs(&self) -> HlAttrs {
        if !self.has_attr() {
            return HlAttrs::INIT;
        }
        HlAttrs {
            rgb_ae: self.gui | if self.api_default { HL_DEFAULT } else { 0 },
            cterm_ae: self.cterm,
            rgb_fg: self.rgb_fg,
            rgb_bg: self.rgb_bg,
            rgb_sp: self.rgb_sp,
            cterm_fg: self.cterm_fg,
            cterm_bg: self.cterm_bg,
            blend: self.blend,
        }
    }

    /// `hl_has_settings`.
    fn has_settings(&self, check_link: bool) -> bool {
        !self.cleared && (self.has_attr() || (check_link && self.set & SG_LINK != 0))
    }

    /// What the group draws: the `gui` values with `termguicolors` (the `cterm` colors where no `gui` color is given; the attributes are the `gui` ones only), the `cterm` ones without.
    fn style(&self, gui: bool) -> Style {
        let gfg =
            (gui && self.fg_idx != IDX_NONE && self.rgb_fg >= 0).then(|| rgb_color(self.rgb_fg));
        let gbg =
            (gui && self.bg_idx != IDX_NONE && self.rgb_bg >= 0).then(|| rgb_color(self.rgb_bg));
        let cterm_color = |c: i32| {
            (c > 0)
                .then(|| u8::try_from(c - 1).ok().map(Color::Ansi))
                .flatten()
        };
        let flags = if gui { self.gui } else { self.cterm };
        let mut attrs = 0;
        for (flag, a) in [
            (HL_BOLD, 1),
            (HL_ITALIC, 2),
            (HL_STRIKETHROUGH, 16),
            (HL_INVERSE, 32),
            (HL_NOCOMBINE, 64),
        ] {
            if flags & flag != 0 {
                attrs |= a;
            }
        }
        match flags & HL_UNDERLINE_MASK {
            HL_UNDERLINE => attrs |= 4,
            HL_UNDERCURL => attrs |= 8,
            _ => {}
        }
        Style {
            fg: gfg.or_else(|| cterm_color(self.cterm_fg)),
            bg: gbg.or_else(|| cterm_color(self.cterm_bg)),
            attrs: Attrs(attrs),
            blend: self.blend.clamp(-1, 100) as i16,
        }
    }
}

impl HlAttrs {
    /// What the attributes of a group of a namespace draw: a group of namespace 0 with them.
    fn style(&self, gui: bool) -> Style {
        let mut g = HlGroup::new("", 0);
        (g.gui, g.cterm) = (self.rgb_ae & !HL_DEFAULT, self.cterm_ae);
        (g.rgb_fg, g.rgb_bg, g.rgb_sp) = (self.rgb_fg, self.rgb_bg, self.rgb_sp);
        (g.cterm_fg, g.cterm_bg, g.blend) = (self.cterm_fg, self.cterm_bg, self.blend);
        (g.fg_idx, g.bg_idx) = (0, 0);
        g.style(gui)
    }
}

fn rgb_color(c: i32) -> Color {
    Color::Rgb((c >> 16) as u8, (c >> 8) as u8, c as u8)
}

/// `vim_stricmp`.
fn stricmp(a: &str, b: &str) -> std::cmp::Ordering {
    a.bytes()
        .map(|c| c.to_ascii_lowercase())
        .cmp(b.bytes().map(|c| c.to_ascii_lowercase()))
}

/// `name_to_color`'s lookup in `color_name_table`.
fn color_index(name: &str) -> Option<usize> {
    COLORS.binary_search_by(|(n, _)| stricmp(n, name)).ok()
}

fn skipwhite(b: &[u8], mut i: usize) -> usize {
    while matches!(b.get(i), Some(b' ' | b'\t')) {
        i += 1;
    }
    i
}

fn skiptowhite(b: &[u8], mut i: usize) -> usize {
    while i < b.len() && !matches!(b[i], b' ' | b'\t') {
        i += 1;
    }
    i
}

/// `ends_excmd`.
fn ends_excmd(c: u8) -> bool {
    matches!(c, 0 | b'|' | b'"' | b'\n')
}

/// `strncmp(line, word, n) == 0` for the first `n` characters of `line` (the word is at most as long as `full`).
fn is_prefix_of(word: &str, full: &str) -> bool {
    word.len() <= full.len() && full.starts_with(word)
}

/// The text a message row gets: columns used so far, as `msg_col` counts them.
struct Out {
    text: String,
    col: usize,
    columns: usize,
}

impl Out {
    fn puts(&mut self, s: &str) {
        self.text.push_str(s);
        self.col += unicode_width::UnicodeWidthStr::width(s);
    }

    fn newline(&mut self) {
        self.text.push('\n');
        self.col = 0;
    }

    /// `msg_advance`.
    fn advance(&mut self, col: usize) {
        while self.col < col {
            self.puts(" ");
        }
    }

    /// `syn_list_header`.
    fn header(&mut self, did_header: bool, outlen: usize, name: &str, force_newline: bool) {
        let mut endcol = 19;
        let mut name_col = 0;
        if !did_header {
            self.newline();
            self.puts(name);
            name_col = self.col;
            endcol = 15;
        } else if self.col + outlen + 1 >= self.columns || force_newline {
            self.newline();
        }
        if self.col >= endcol {
            // At least one space.
            endcol = self.col + 1;
        }
        self.advance(endcol);
        // "xxx" with the attributes of the group.
        if !did_header {
            if endcol == self.columns - 1 && endcol <= name_col {
                self.puts(" ");
            }
            self.puts("xxx ");
        }
    }
}

/// The highlight groups: Neovim's own (`highlight_group.c`), the ones the user makes, and how a group resolves to colors.
#[derive(Clone)]
pub struct Highlights {
    groups: Vec<HlGroup>,
    /// The upper case name of each group and its number.
    unames: HashMap<String, usize>,
    normal_fg: i32,
    normal_bg: i32,
    normal_sp: i32,
    /// `cterm_normal_fg_color`/`cterm_normal_bg_color`: the terminal colors of `Normal` plus one.
    cterm_normal_fg: i32,
    cterm_normal_bg: i32,
    /// The defaults for a light background are the ones in use.
    light: bool,
    /// `:highlight Normal ctermbg=` says what the background is: `Some(dark)` until the editor has taken it.
    bg_request: Option<bool>,
    /// `:highlight clear` ends the color scheme (`g:colors_name` goes): true until the editor has taken it.
    colors_cleared: bool,
    /// `current_sctx` while a command runs: the script and the line, 0 for a typed one and for the defaults.
    sid: usize,
    lnum: usize,
    /// With 'verbose': the name of each script, for what a listing says about where a group was set.
    verbose: Option<HashMap<usize, String>>,
    /// The pattern of `:filter` while a command runs (`message_filtered` of the listing).
    pub filter: Option<(regex::Regex, bool)>,
    /// The `Last set from` texts a listing has, for the editor to send to 'verbosefile' instead.
    verbose_out: Vec<String>,
    /// Counts the changes, for the caches of what was drawn with them.
    generation: u64,
    /// `ns_hls`: the groups `nvim_set_hl()` defined in namespaces other than 0, by namespace and group number.
    ns_hls: HashMap<(i64, usize), NsItem>,
    /// `ns_hl_active`: the namespace the groups are drawn with now (`hl_check_ns`), 0 for none.
    active: i64,
}

impl Default for Highlights {
    /// Neovim's groups as they are at the start: made once, each editor gets a copy.
    fn default() -> Self {
        static START: std::sync::LazyLock<Highlights> = std::sync::LazyLock::new(Highlights::start);
        START.clone()
    }
}

impl Highlights {
    fn start() -> Self {
        let mut h = Highlights {
            groups: Vec::new(),
            unames: HashMap::new(),
            normal_fg: -1,
            normal_bg: -1,
            normal_sp: -1,
            cterm_normal_fg: 0,
            cterm_normal_bg: 0,
            light: false,
            bg_request: None,
            colors_cleared: false,
            sid: 0,
            lnum: 0,
            verbose: None,
            filter: None,
            verbose_out: Vec::new(),
            generation: 0,
            ns_hls: HashMap::new(),
            active: 0,
        };
        // The numbers Neovim has given at the start: a group with a parent comes after it.
        for name in GROUPS {
            let parent = name
                .strip_prefix('@')
                .and_then(|_| name.rfind('.'))
                .and_then(|d| h.unames.get(&name[..d].to_ascii_uppercase()).copied())
                .unwrap_or(0);
            h.groups.push(HlGroup::new(name, parent));
            h.unames.insert(name.to_ascii_uppercase(), h.groups.len());
        }
        // `init_highlight(true, false)`: the groups where the background does not matter, then the dark ones and the Nvim* ones.
        for cmd in INIT_BOTH {
            let _ = h.do_highlight(cmd, false, true, 80, false);
        }
        for cmd in INIT_DARK {
            let _ = h.do_highlight(cmd, false, true, 80, false);
        }
        h.syn_init_cmdline_highlight(false, false);
        h
    }
}

impl Highlights {
    /// The number of group `name` (from 1; names do not depend on the case), 0 when there is none (`syn_name2id_len`).
    pub fn name2id_pub(&self, name: &str) -> usize {
        self.name2id(name)
    }

    fn name2id(&self, name: &str) -> usize {
        if name.is_empty() || name.len() > MAX_SYN_NAME {
            return 0;
        }
        self.unames
            .get(&name.to_ascii_uppercase())
            .copied()
            .unwrap_or(0)
    }

    /// `syn_check_group`: the number of group `name`, made (cleared) when it is not there; the message when the name is too long or
    /// has a character a name cannot have. `@a.b` makes `@a` first.
    fn syn_check_group(&mut self, name: &str) -> Result<usize, String> {
        if name.len() > MAX_SYN_NAME {
            return Err("E1249: Highlight group name too long".into());
        }
        match self.name2id(name) {
            0 => self.add_group(name),
            id => Ok(id),
        }
    }

    /// `syn_add_group`.
    fn add_group(&mut self, name: &str) -> Result<usize, String> {
        for c in name.chars() {
            if c.is_control() {
                return Err("E669: Unprintable character in group name".into());
            }
            if !c.is_ascii_alphanumeric() && !matches!(c, '_' | '.' | '@' | '-') {
                return Err("E5248: Invalid character in group name".into());
            }
        }
        let mut parent = 0;
        if name.len() > 1
            && name.starts_with('@')
            && let Some(dot) = name.rfind('.')
        {
            parent = self.syn_check_group(&name[..dot])?;
        }
        self.groups.push(HlGroup::new(name, parent));
        let id = self.groups.len();
        self.unames.insert(name.to_ascii_uppercase(), id);
        Ok(id)
    }

    /// `syn_check_group` for a caller that has no use for the message: 0 for a name that is none.
    pub fn syn_check_group_pub(&mut self, name: &str) -> Result<usize, String> {
        self.syn_check_group(name)
    }

    pub fn check_group(&mut self, name: &str) -> usize {
        self.syn_check_group(name).unwrap_or(0)
    }

    /// The name of group number `id` (`1 <= id <= highlight_num_groups()`).
    pub fn group_name(&self, id: i64) -> Option<&str> {
        usize::try_from(id)
            .ok()
            .filter(|&i| i >= 1)
            .and_then(|i| self.groups.get(i - 1))
            .map(|g| g.name.as_str())
    }

    /// Every group name, sorted (for completion).
    pub fn group_names(&self) -> Vec<String> {
        let mut names: Vec<String> = self.groups.iter().map(|g| g.name.clone()).collect();
        names.sort();
        names
    }

    /// The color names `:highlight` takes.
    pub fn color_names() -> impl Iterator<Item = &'static str> {
        COLORS.iter().map(|c| c.0)
    }

    /// The `cterm`/`gui` attribute names.
    pub fn attr_names() -> impl Iterator<Item = &'static str> {
        ATTR_NAMES.iter().map(|a| a.0)
    }

    pub fn generation(&self) -> u64 {
        self.generation
    }

    /// `'background'` was set: the groups that are not set by the user get the defaults of the other background (`init_highlight(false, false)`).
    #[cfg(test)]
    pub fn set_background(&mut self, light: bool) {
        if self.light == light {
            return;
        }
        self.light = light;
        self.init_highlight(false, false);
        self.generation += 1;
    }

    /// The defaults of the light background are the ones in use.
    pub fn is_light(&self) -> bool {
        self.light
    }

    /// Takes the background without loading anything: the editor decides whether a color scheme or the defaults come next.
    pub fn set_light(&mut self, light: bool) {
        self.light = light;
    }

    /// The `Last set from` texts of the last listing.
    pub fn take_verbose_out(&mut self) -> Vec<String> {
        std::mem::take(&mut self.verbose_out)
    }

    /// `:highlight clear` was used: `g:colors_name` has to go. Taken once.
    pub fn take_colors_cleared(&mut self) -> bool {
        std::mem::take(&mut self.colors_cleared)
    }

    /// `init_highlight` with the defaults that are compiled in.
    pub fn init_builtin(&mut self, both: bool, reset: bool) {
        self.init_highlight(both, reset);
        self.generation += 1;
    }

    /// `:highlight Normal ctermbg=` that tells the background: taken once.
    pub fn take_background_request(&mut self) -> Option<bool> {
        self.bg_request.take()
    }

    /// `init_highlight`.
    fn init_highlight(&mut self, both: bool, reset: bool) {
        if both {
            for cmd in INIT_BOTH {
                let _ = self.do_highlight(cmd, reset, true, 80, false);
            }
        }
        for cmd in if self.light {
            INIT_LIGHT.iter()
        } else {
            INIT_DARK.iter()
        } {
            let _ = self.do_highlight(cmd, reset, true, 80, false);
        }
        self.syn_init_cmdline_highlight(false, false);
    }

    /// `syn_init_cmdline_highlight`.
    fn syn_init_cmdline_highlight(&mut self, reset: bool, init: bool) {
        for cmd in INIT_CMDLINE {
            let _ = self.do_highlight(cmd, reset, init, 80, false);
        }
    }

    /// `syn_get_final_id`: the group a group is drawn as (a link, or the parent of a cleared `@a.b`).
    fn final_id(&self, mut id: usize) -> usize {
        if id < 1 || id > self.groups.len() {
            return 0;
        }
        for _ in 0..100 {
            let g = &self.groups[id - 1];
            if g.link > 0 && g.link <= self.groups.len() {
                id = g.link;
            } else if g.cleared && g.parent > 0 {
                id = g.parent;
            } else {
                break;
            }
        }
        id
    }

    /// The names of the groups `syn_ns_get_final_id` passes from group `name` on (itself first), following links and the parents of
    /// cleared groups: a window's namespace ('winhighlight') is looked up at each of them.
    pub fn link_chain(&self, name: &str) -> Vec<String> {
        let mut id = self.name2id(name);
        let mut out = Vec::new();
        for _ in 0..100 {
            if id < 1 || id > self.groups.len() {
                break;
            }
            let g = &self.groups[id - 1];
            out.push(g.name.clone());
            if g.link > 0 && g.link <= self.groups.len() {
                id = g.link;
            } else if g.cleared && g.parent > 0 {
                id = g.parent;
            } else {
                break;
            }
        }
        out
    }

    /// `syn_get_final_id` for `synIDtrans()`.
    /// The number of groups (`highlight_ga.ga_len`).
    pub fn count(&self) -> usize {
        self.groups.len()
    }

    /// `hlgroup2dict`: the definition of group `id` in namespace `ns` as `nvim_get_hl()` gives it, `None` for a group
    /// that was never set there.
    pub(in crate::editor) fn hlgroup2dict(
        &self,
        ns: i64,
        id: usize,
    ) -> Option<super::script::value::DictMap> {
        use super::script::value::Value;
        let g = &self.groups[id - 1];
        let (link, attr) = if ns == 0 {
            if g.cleared && g.set == 0 {
                return None;
            }
            (g.link, g.attrs())
        } else {
            // `ns_get_hl` with `link` and then without: a default definition gives way to the one `:highlight` made.
            let it = self.ns_hls.get(&(ns, id))?;
            if it.is_default && g.set != 0 {
                return None;
            }
            match it.attrs {
                Some(a) => (0, a),
                None => (it.link, HlAttrs::INIT),
            }
        };
        let mut d = super::script::value::DictMap::new();
        if attr.rgb_ae & HL_DEFAULT != 0 {
            d.insert("default".into(), Value::Bool(true));
        }
        if link > 0 {
            d.insert(
                "link".into(),
                Value::Str(self.groups[link - 1].name.as_str().into()),
            );
        }
        let flags = |d: &mut super::script::value::DictMap, mask: u32| {
            let mut put = |k: &str, on: bool| {
                if on {
                    d.insert(k.into(), Value::Bool(true));
                }
            };
            put("reverse", mask & HL_INVERSE != 0);
            put("bold", mask & HL_BOLD != 0);
            put("italic", mask & HL_ITALIC != 0);
            match mask & HL_UNDERLINE_MASK {
                HL_UNDERLINE => put("underline", true),
                HL_UNDERCURL => put("undercurl", true),
                0x18 => put("underdouble", true),
                0x20 => put("underdotted", true),
                0x28 => put("underdashed", true),
                _ => {}
            }
            put("standout", mask & HL_STANDOUT != 0);
            put("strikethrough", mask & HL_STRIKETHROUGH != 0);
            put("altfont", mask & 0x100 != 0);
            put("dim", mask & 0x200 != 0);
            put("blink", mask & 0x8000 != 0);
            put("conceal", mask & 0x10000 != 0);
            put("overline", mask & 0x20000 != 0);
            put("nocombine", mask & HL_NOCOMBINE != 0);
        };
        // `hlattrs2dict` with `use_rgb`, then without.
        flags(&mut d, attr.rgb_ae);
        for (k, c) in [
            ("fg", attr.rgb_fg),
            ("bg", attr.rgb_bg),
            ("sp", attr.rgb_sp),
        ] {
            if c != -1 {
                d.insert(k.into(), Value::Int(c.into()));
            }
        }
        for (k, f) in [("fg_indexed", HL_FG_INDEXED), ("bg_indexed", HL_BG_INDEXED)] {
            if attr.rgb_ae & f != 0 {
                d.insert(k.into(), Value::Bool(true));
            }
        }
        if attr.blend > -1 {
            d.insert("blend".into(), Value::Int(attr.blend.into()));
        }
        let mut cterm = super::script::value::DictMap::new();
        flags(&mut cterm, attr.cterm_ae);
        for (k, c) in [("ctermfg", attr.cterm_fg), ("ctermbg", attr.cterm_bg)] {
            if c != 0 {
                d.insert(k.into(), Value::Int((c - 1).into()));
            }
        }
        if !cterm.is_empty() {
            d.insert("cterm".into(), Value::dict(cterm));
        }
        Some(d)
    }

    /// `ns_get_hl` for drawing: the groups namespace `ns` defines, by name, with what they draw in the plane of `env` and in the other; a
    /// link is followed in the namespace (`syn_ns_get_final_id`), a default definition gives way to the one `:highlight` made.
    pub(in crate::editor) fn ns_styles(&self, ns: i64, env: Env) -> Vec<(String, (Style, Style))> {
        let mut v: Vec<_> = self
            .ns_hls
            .iter()
            .filter(|((n, id), it)| *n == ns && !(it.is_default && self.groups[id - 1].set != 0))
            .map(|(&(_, id), _)| {
                let st = |gui: bool| self.ns_id_style(ns, id, gui);
                (
                    self.groups[id - 1].name.clone(),
                    (st(env.gui), st(!env.gui)),
                )
            })
            .collect();
        v.sort_by(|a, b| a.0.cmp(&b.0));
        v
    }

    /// `hl_ns_get_attrs` (`syn_ns_id2attr`, optional) for the `update` of `nvim_set_hl()`: what group `id` has in namespace
    /// `ns` after its links, each looked up in the namespace; `None` when that is nothing.
    pub(in crate::editor) fn ns_get_attrs(&self, mut ns: i64, id: usize) -> Option<HlAttrs> {
        let (id, used) = self.syn_ns_get_final_id(&mut ns, id);
        if id == 0 {
            return None;
        }
        let g = &self.groups[id - 1];
        match self.ns_get_hl(&mut ns, id, false, g.set != 0) {
            (_, Some(a)) => Some(a),
            // Optional unless a namespace gave or broke a link: no global value then.
            _ if !used && ns > 0 => None,
            _ => Some(g.attrs()).filter(|a| *a != HlAttrs::INIT),
        }
    }

    /// `name_to_ctermcolor`: the terminal color of a name, -1 for none.
    pub(in crate::editor) fn name_to_ctermcolor(name: &str) -> i32 {
        CTERM_COLORS
            .iter()
            .rev()
            .find(|(n, _)| n.eq_ignore_ascii_case(name))
            .map_or(-1, |c| c.1)
    }

    /// `name_to_color`: the RGB color of a name, -1 for none.
    pub(in crate::editor) fn rgb_of_name(&self, name: &str) -> i32 {
        self.name_to_color(name).0
    }

    /// `ns_hl_def`: `nvim_set_hl()` sets group `id` in namespace `ns`. `names` are the `fg`, `bg` and `sp` given: `None` when
    /// not given, `Some("")` when not a name.
    #[allow(clippy::too_many_arguments)]
    pub(in crate::editor) fn ns_hl_def(
        &mut self,
        ns: i64,
        id: usize,
        attrs: HlAttrs,
        link: i32,
        force: bool,
        update: bool,
        names: [Option<&str>; 3],
        sctx: (usize, usize),
    ) {
        let is_default = attrs.rgb_ae & HL_DEFAULT != 0;
        let link = usize::try_from(link).unwrap_or(0);
        if ns != 0 {
            if is_default && self.ns_hls.contains_key(&(ns, id)) {
                return;
            }
            let it = NsItem {
                attrs: (link == 0).then_some(attrs),
                link,
                is_default,
                link_global: attrs.rgb_ae & HL_GLOBAL != 0,
            };
            self.ns_hls.insert((ns, id), it);
            return;
        }
        // `set_hl_group`.
        let idx = id - 1;
        if is_default && self.groups[idx].has_settings(true) && !force {
            return;
        }
        let old_link = self.groups[idx].link;
        let vals = [attrs.rgb_fg, attrs.rgb_bg, attrs.rgb_sp];
        let mut idxs = [None; 3];
        for (j, name) in names.iter().enumerate() {
            idxs[j] = match name {
                Some(_) if vals[j] < 0 => Some(IDX_NONE),
                Some(n) if !n.is_empty() => Some(self.name_to_color(n).1),
                Some(_) => Some(IDX_HEX),
                None if !update => Some(IDX_NONE),
                // The color indices of the group linked to, so that what is inherited still shows in `:highlight`.
                None if old_link > 0 && vals[j] >= 0 => {
                    let l = &self.groups[old_link - 1];
                    let i = [l.fg_idx, l.bg_idx, l.sp_idx][j];
                    Some(if i != IDX_NONE { i } else { IDX_HEX })
                }
                None => None,
            };
        }
        let g = &mut self.groups[idx];
        g.cleared = false;
        if link > 0 {
            g.link = link;
            (g.script_sid, g.script_lnum) = sctx;
            g.set |= SG_LINK;
            if is_default {
                g.deflink = link;
                (g.deflink_sid, g.deflink_lnum) = sctx;
            }
        } else {
            g.link = 0;
        }
        g.gui = attrs.rgb_ae & !HL_DEFAULT;
        g.gui_given = true;
        g.api_default = is_default;
        (g.rgb_fg, g.rgb_bg, g.rgb_sp) = (attrs.rgb_fg, attrs.rgb_bg, attrs.rgb_sp);
        for (dest, i) in [&mut g.fg_idx, &mut g.bg_idx, &mut g.sp_idx]
            .into_iter()
            .zip(idxs)
        {
            if let Some(i) = i {
                *dest = i;
            }
        }
        g.cterm = attrs.cterm_ae & !HL_DEFAULT;
        g.cterm_bg = attrs.cterm_bg;
        g.cterm_fg = attrs.cterm_fg;
        g.cterm_bold = g.cterm & HL_BOLD != 0;
        if attrs.blend != -1 {
            g.blend = attrs.blend;
        } else if !update {
            g.blend = -1;
        }
        (g.script_sid, g.script_lnum) = sctx;
        if g.name.eq_ignore_ascii_case("Normal") {
            (self.cterm_normal_fg, self.cterm_normal_bg) = (g.cterm_fg, g.cterm_bg);
            (self.normal_fg, self.normal_bg, self.normal_sp) = (g.rgb_fg, g.rgb_bg, g.rgb_sp);
        }
        self.generation += 1;
    }

    /// The name of group `id`.
    pub fn name_of(&self, id: usize) -> &str {
        &self.groups[id - 1].name
    }

    pub fn final_id_pub(&self, id: usize) -> usize {
        self.final_id(id)
    }

    /// `synIDattr()`'s switch on `what` (`highlight_has_attr`, `highlight_color`, `get_highlight_name_ext`); `modec` is `c`, `g`
    /// or 0 (the `cterm` attributes, no color); `rgb` is `ui_rgb_attached()`.
    pub fn syn_id_attr(&self, id: i64, what: &str, modec: u8, rgb: bool) -> Option<String> {
        let g = usize::try_from(id)
            .ok()
            .filter(|&i| i >= 1)
            .and_then(|i| self.groups.get(i - 1))?;
        let w: Vec<u8> = what
            .bytes()
            .map(|c| c.to_ascii_lowercase())
            .chain(std::iter::repeat(0))
            .take(what.len().max(8) + 1)
            .collect();
        let has = |flag: u32| {
            let attr = match modec {
                b'g' => g.gui,
                b'c' => g.cterm,
                // `modec` 0: `sg_cterm`, as the C code reads it for anything but `g`.
                _ => g.cterm,
            };
            let on = if flag & HL_UNDERLINE_MASK != 0 {
                attr & HL_UNDERLINE_MASK == flag
            } else {
                attr & flag != 0
            };
            on.then(|| "1".to_string())
        };
        let color = || {
            let (fg, font, sp) = (
                w[0] == b'f' && w[1] == b'g',
                w.starts_with(b"font"),
                w[0] == b's' && w[1] == b'p',
            );
            if !fg && !font && !sp && !(w[0] == b'b' && w[1] == b'g') {
                return None;
            }
            if modec == b'g' {
                let (idx, val) = if fg {
                    (g.fg_idx, g.rgb_fg)
                } else if sp {
                    (g.sp_idx, g.rgb_sp)
                } else {
                    (g.bg_idx, g.rgb_bg)
                };
                if w[2] == b'#' && rgb {
                    return (0..=0xff_ffff)
                        .contains(&val)
                        .then(|| format!("#{val:06x}"));
                }
                // `coloridx_to_name`.
                return match idx {
                    i if i >= 0 => Some(COLORS[i as usize].0.to_string()),
                    IDX_FG => Some("fg".into()),
                    IDX_BG => Some("bg".into()),
                    IDX_HEX => Some(format!("#{val:06x}")),
                    _ => None,
                };
            }
            if font || sp || modec != b'c' {
                return None;
            }
            let n = if fg { g.cterm_fg } else { g.cterm_bg } - 1;
            (n >= 0).then(|| n.to_string())
        };
        match w[0] {
            b'b' if w[1] == b'g' => color(),
            b'b' if w[1] == b'l' => has(0x8000),
            b'b' => has(HL_BOLD),
            b'c' => has(0x10000),
            b'd' => has(0x200),
            b'o' => has(0x20000),
            b'f' => color(),
            b'i' if w[1] == b'n' => has(HL_INVERSE),
            b'i' => has(HL_ITALIC),
            b'n' if w[1] == b'o' => has(0x400),
            b'n' => Some(g.name.clone()),
            b'r' => has(HL_INVERSE),
            b's' if w[1] == b'p' => color(),
            b's' if w[1] == b't' && w[2] == b'r' => has(HL_STRIKETHROUGH),
            b's' => has(HL_STANDOUT),
            b'u' if what.len() >= 9 => match (w[5], w[6], w[7]) {
                (b'l', ..) => has(HL_UNDERLINE),
                (c, ..) if c != b'd' => has(HL_UNDERCURL),
                (_, c, _) if c != b'o' => has(0x28),
                (_, _, b'u') => has(0x18),
                _ => has(0x20),
            },
            b'u' => color(),
            _ => None,
        }
    }

    /// What group number `id` draws.
    pub fn style_of_id(&self, id: usize, env: Env) -> Style {
        self.ns_id_style(-1, id, env.gui)
    }

    /// `ns_hl_active`.
    pub(in crate::editor) fn active_ns(&self) -> i64 {
        self.active
    }

    /// `hl_check_ns`: the namespace the groups are drawn with from now on (`ns_hl_active`).
    pub(in crate::editor) fn set_active_ns(&mut self, ns: i64) {
        self.active = ns;
    }

    /// `ns_get_hl` for namespace `*ns` (-1: the active one, which it becomes) and group `id`: with `link` what it links to (0 when it has
    /// attributes of its own; namespace 0 for a link of 'winhighlight'), -1 for nothing; else whether it has attributes, and them.
    fn ns_get_hl(
        &self,
        ns: &mut i64,
        id: usize,
        link: bool,
        nodefault: bool,
    ) -> (i64, Option<HlAttrs>) {
        if *ns == 0 {
            return (-1, None);
        }
        if *ns < 0 {
            let a = self.active;
            if a <= 0 {
                return (-1, None);
            }
            *ns = a;
        }
        let Some(it) = self.ns_hls.get(&(*ns, id)) else {
            return (-1, None);
        };
        if it.is_default && nodefault {
            return (-1, None);
        }
        if !link {
            return (if it.attrs.is_some() { 0 } else { -1 }, it.attrs);
        }
        if it.attrs.is_some() {
            return (0, None);
        }
        if it.link_global {
            *ns = 0;
        }
        (if it.link > 0 { it.link as i64 } else { -1 }, None)
    }

    /// `dp->hl_valid++` of 'winhighlight': the items of namespace `ns` are no more.
    pub(in crate::editor) fn ns_clear(&mut self, ns: i64) {
        self.ns_hls.retain(|&(n, _), _| n != ns);
    }

    /// `ns_hl_def(ns, from, HL_GLOBAL, to)` of `parse_winhl_opt`: group `from` links to `to` in namespace 0, or draws nothing
    /// (`to` 0: an empty `{hl-to}`).
    pub(in crate::editor) fn winhl_def(&mut self, ns: i64, from: usize, to: usize) {
        let it = NsItem {
            attrs: (to == 0).then_some(HlAttrs {
                rgb_ae: HL_GLOBAL,
                ..HlAttrs::INIT
            }),
            link: to,
            is_default: false,
            link_global: true,
        };
        self.ns_hls.insert((ns, from), it);
    }

    /// `syn_ns_get_final_id`: group `id` after its links, the namespace looked up at each of them, and whether a namespace
    /// gave a link or broke one.
    fn syn_ns_get_final_id(&self, ns: &mut i64, mut id: usize) -> (usize, bool) {
        if id < 1 || id > self.groups.len() {
            return (0, false);
        }
        let mut used = false;
        for _ in 0..100 {
            let g = &self.groups[id - 1];
            let (check, _) = self.ns_get_hl(ns, id, true, g.set != 0);
            if check == 0 {
                return (id, true);
            } else if check > 0 && (check as usize) <= self.groups.len() {
                used = true;
                id = check as usize;
                continue;
            }
            if g.link > 0 && g.link <= self.groups.len() {
                id = g.link;
            } else if g.cleared && g.parent > 0 {
                id = g.parent;
            } else {
                break;
            }
        }
        (id, used)
    }

    /// `syn_ns_id2attr` (not optional): what group `id` draws in namespace `ns` (-1: the active one), its own or the global one.
    fn ns_id_style(&self, mut ns: i64, id: usize, gui: bool) -> Style {
        if ns < 0 && self.active <= 0 {
            let id = self.final_id(id);
            return if id == 0 {
                Style::default()
            } else {
                self.groups[id - 1].style(gui)
            };
        }
        let id = self.syn_ns_get_final_id(&mut ns, id).0;
        if id == 0 {
            return Style::default();
        }
        let g = &self.groups[id - 1];
        match self.ns_get_hl(&mut ns, id, false, g.set != 0) {
            (_, Some(a)) => a.style(gui),
            _ => g.style(gui),
        }
    }

    /// Whether group `id` draws with an attribute of the active namespace (`ns_get_hl` found it there), not a global one.
    pub(in crate::editor) fn ns_own_attr(&self, id: usize) -> bool {
        let mut ns = -1;
        if self.active <= 0 {
            return false;
        }
        let id = self.syn_ns_get_final_id(&mut ns, id).0;
        id > 0 && ns > 0 && {
            let g = &self.groups[id - 1];
            self.ns_get_hl(&mut ns, id, false, g.set != 0).1.is_some() && ns > 0
        }
    }

    /// `syn_name2attr(name) != 0`: group `name` sets something (a group without settings, or `NONE`, draws nothing of its own).
    pub fn has_attr(&self, name: &str) -> bool {
        let id = self.name2id(name);
        id > 0 && self.groups[self.final_id(id) - 1].has_settings(false)
    }

    /// What group `name` draws, `None` when there is no such group.
    pub fn style(&self, name: &str, env: Env) -> Option<Style> {
        let id = self.name2id(name);
        (id > 0).then(|| self.style_of_id(id, env))
    }

    /// What the cursor of a 'guicursor' mode does with group `name` (`tui_set_mode`): the `guibg` as its color, `reverse` for the terminal's
    /// own, `blend=100` for none at all. A group without settings is no group (its `syn_id2attr` is 0).
    pub fn cursor_color(&self, name: &str) -> super::cursor::Color {
        let id = self.name2id(name);
        let g = &self.groups[self.final_id(id).max(1) - 1];
        if id == 0 || !g.has_settings(false) {
            return super::cursor::Color::Default;
        }
        let bg = (g.bg_idx != IDX_NONE && g.rgb_bg >= 0).then_some((
            (g.rgb_bg >> 16) as u8,
            (g.rgb_bg >> 8) as u8,
            g.rgb_bg as u8,
        ));
        super::cursor::Color::Group {
            invisible: g.blend == 100,
            inverse: g.gui & HL_INVERSE != 0,
            bg,
        }
    }

    /// What a capture is drawn with: group `@name`, else the one of the longest prefix that has one
    /// (`@function` for `@function.method`); `None` leaves the text as it is.
    pub fn capture(&self, name: &str, env: Env) -> Option<Style> {
        let mut n = format!("@{name}");
        loop {
            if self.name2id(&n) > 0 {
                return self.style(&n, env);
            }
            n.truncate(n.rfind('.')?);
        }
    }

    /// The group a capture is drawn with: `@name`, else the one of the longest prefix that has one; 0 when there is none.
    pub fn capture_group(&self, name: &str) -> usize {
        let mut n = format!("@{name}");
        loop {
            let id = self.name2id(&n);
            if id > 0 {
                return id;
            }
            match n.rfind('.') {
                Some(i) => n.truncate(i),
                None => return 0,
            }
        }
    }

    /// `:highlight[!] args`: what it shows (rows, each starting with a line break), or its message. `columns` is the width of the screen
    /// and `sourcing` is true while a script, a function or `:execute` runs.
    pub fn command(
        &mut self,
        args: &str,
        forceit: bool,
        columns: usize,
        sourcing: bool,
        sctx: (usize, usize),
        verbose: Option<&HashMap<usize, String>>,
    ) -> Result<String, String> {
        (self.sid, self.lnum) = sctx;
        self.verbose = verbose.cloned();
        let r = self.do_highlight(args, forceit, false, columns, sourcing);
        (self.sid, self.lnum) = (0, 0);
        self.verbose = None;
        r
    }

    /// `highlight_list_one`.
    fn list_one(&self, id: usize, columns: usize) -> (String, Option<String>) {
        let g = &self.groups[id - 1];
        // Not a specialized group if a parent is used instead.
        if g.parent != 0 && g.cleared
            || self
                .filter
                .as_ref()
                .is_some_and(|(re, force)| re.is_match(&g.name) == *force)
        {
            return (String::new(), None);
        }
        let mut o = Out {
            text: String::new(),
            col: 0,
            columns,
        };
        let mut set_here: Option<String> = None;
        let mut didh = false;
        let attr_text = |mut flags: u32| {
            let mut s = String::new();
            for (name, flag) in ATTR_NAMES.iter().take_while(|a| a.1 != 0) {
                let hit = if flag & HL_UNDERLINE_MASK != 0 {
                    flags & HL_UNDERLINE_MASK == *flag
                } else {
                    flags & flag != 0
                };
                if hit {
                    if !s.is_empty() {
                        s.push(',');
                    }
                    s.push_str(name);
                    if flag & HL_UNDERLINE_MASK == 0 {
                        // "inverse" is not shown after "reverse".
                        flags &= !flag;
                    }
                }
            }
            s
        };
        let color_text = |idx: i32, val: i32| -> Option<String> {
            match idx {
                IDX_NONE => None,
                IDX_FG => Some("fg".into()),
                IDX_BG => Some("bg".into()),
                IDX_HEX => Some(format!("#{val:06x}")),
                i => Some(COLORS[i as usize].0.to_string()),
            }
        };
        let items: [(&str, Option<String>); 8] = [
            ("cterm", (g.cterm != 0).then(|| attr_text(g.cterm))),
            (
                "ctermfg",
                (g.cterm_fg != 0).then(|| (g.cterm_fg - 1).to_string()),
            ),
            (
                "ctermbg",
                (g.cterm_bg != 0).then(|| (g.cterm_bg - 1).to_string()),
            ),
            ("gui", (g.gui != 0).then(|| attr_text(g.gui))),
            ("guifg", color_text(g.fg_idx, g.rgb_fg)),
            ("guibg", color_text(g.bg_idx, g.rgb_bg)),
            ("guisp", color_text(g.sp_idx, g.rgb_sp)),
            ("blend", (g.blend + 1 != 0).then(|| g.blend.to_string())),
        ];
        for (name, value) in items {
            if let Some(v) = value {
                // `highlight_list_arg`
                o.header(didh, v.len() + name.len() + 1, &g.name, false);
                didh = true;
                o.puts(name);
                o.puts("=");
                o.puts(&v);
            }
        }
        if g.link > 0 {
            o.header(didh, 0, &g.name, true);
            didh = true;
            o.puts("links to ");
            o.puts(&self.groups[g.link - 1].name);
        }
        if !didh {
            o.header(false, 7, &g.name, false);
            o.puts("cleared");
        }
        // `last_set_msg`: with 'verbose', where the group was last set.
        if let Some(names) = &self.verbose
            && g.script_sid != 0
        {
            let name = names
                .get(&g.script_sid)
                .cloned()
                .unwrap_or_else(|| format!("anonymous :source (script id {})", g.script_sid));
            let mut seg = format!("\n\tLast set from {name}");
            if g.script_lnum > 0 {
                seg.push_str(&format!(" line {}", g.script_lnum));
            }
            o.text.push_str(&seg);
            set_here = Some(seg);
        }
        (o.text, set_here)
    }

    /// `set_gui_color`: true when the color changed.
    fn set_gui_color(&mut self, idx: usize, init: bool, arg: &str, which: char) -> bool {
        if init && self.groups[idx].set & SG_GUI != 0 {
            return false;
        }
        if !init {
            self.groups[idx].set |= SG_GUI;
        }
        let (color, cidx) = if arg != "NONE" {
            self.name_to_color(arg)
        } else {
            (-1, IDX_NONE)
        };
        let g = &mut self.groups[idx];
        let (c, i) = match which {
            'f' => (&mut g.rgb_fg, &mut g.fg_idx),
            'b' => (&mut g.rgb_bg, &mut g.bg_idx),
            _ => (&mut g.rgb_sp, &mut g.sp_idx),
        };
        let changed = *c != color || *i != cidx;
        (*c, *i) = (color, cidx);
        changed
    }

    /// `name_to_color`: the color and what kind of name it was.
    fn name_to_color(&self, name: &str) -> (i32, i32) {
        let b = name.as_bytes();
        if b.len() == 7 && b[0] == b'#' && b[1..].iter().all(u8::is_ascii_hexdigit) {
            return (i32::from_str_radix(&name[1..], 16).unwrap_or(0), IDX_HEX);
        }
        if name.eq_ignore_ascii_case("bg") || name.eq_ignore_ascii_case("background") {
            return (self.normal_bg, IDX_BG);
        }
        if name.eq_ignore_ascii_case("fg") || name.eq_ignore_ascii_case("foreground") {
            return (self.normal_fg, IDX_FG);
        }
        match color_index(name) {
            Some(i) => (COLORS[i].1 as i32, i as i32),
            None => (-1, IDX_NONE),
        }
    }

    /// `do_highlight`: the `:highlight` command. `init` is for the defaults, which never override what was set.
    #[allow(clippy::too_many_lines)]
    fn do_highlight(
        &mut self,
        line: &str,
        forceit: bool,
        init: bool,
        columns: usize,
        sourcing: bool,
    ) -> Result<String, String> {
        let b = line.as_bytes();
        let at = |i: usize| b.get(i).copied().unwrap_or(0);
        // With no argument: every group.
        if !init && ends_excmd(at(0)) {
            let mut all = String::new();
            for id in 1..=self.groups.len() {
                let (rows, set) = self.list_one(id, columns);
                all.push_str(&rows);
                self.verbose_out.extend(set);
            }
            return Ok(all);
        }
        let mut line_i = 0;
        let mut name_end = skiptowhite(b, 0);
        let mut linep = skipwhite(b, name_end);
        let mut dodefault = false;
        if is_prefix_of(&line[line_i..name_end], "default") {
            dodefault = true;
            line_i = linep;
            name_end = skiptowhite(b, line_i);
            linep = skipwhite(b, name_end);
        }
        let word = &line[line_i..name_end];
        let doclear = is_prefix_of(word, "clear");
        let dolink = !doclear && is_prefix_of(word, "link");
        // ":highlight {group-name}": one group.
        if !doclear && !dolink && ends_excmd(at(linep)) {
            let id = self.name2id(word);
            if id == 0 {
                return Err(format!(
                    "E411: Highlight group not found: {}",
                    &line[line_i..]
                ));
            }
            let (rows, set) = self.list_one(id, columns);
            self.verbose_out.extend(set);
            return Ok(rows);
        }
        // ":highlight link {from} {to}".
        if dolink {
            let from_start = linep;
            let from_end = skiptowhite(b, from_start);
            let to_start = skipwhite(b, from_end);
            let to_end = skiptowhite(b, to_start);
            if ends_excmd(at(from_start)) || ends_excmd(at(to_start)) {
                return Err(format!(
                    "E412: Not enough arguments: \":highlight link {}\"",
                    &line[from_start.min(line.len())..]
                ));
            }
            if !ends_excmd(at(skipwhite(b, to_end))) {
                return Err(format!(
                    "E413: Too many arguments: \":highlight link {}\"",
                    &line[from_start..]
                ));
            }
            let from_id = self.syn_check_group(&line[from_start..from_end])?;
            let to_id = if line[to_start..].starts_with("NONE") {
                0
            } else {
                self.syn_check_group(&line[to_start..to_end])?
            };
            if from_id > 0 {
                let g = &mut self.groups[from_id - 1];
                if dodefault && (forceit || g.deflink == 0) {
                    g.deflink = to_id;
                    g.deflink_sid = self.sid;
                    g.deflink_lnum = self.lnum;
                }
            }
            if from_id > 0 && (!init || self.groups[from_id - 1].set == 0) {
                // A group that has settings is not linked, unless there is a `!`.
                if to_id > 0
                    && !forceit
                    && !init
                    && self.groups[from_id - 1].has_settings(dodefault)
                {
                    if !sourcing && !dodefault {
                        return Err("E414: Group has settings, highlight link ignored".into());
                    }
                } else if self.groups[from_id - 1].link != to_id
                    || self.groups[from_id - 1].script_sid != self.sid
                    || self.groups[from_id - 1].cleared
                {
                    let g = &mut self.groups[from_id - 1];
                    if !init {
                        g.set |= SG_LINK;
                    }
                    g.link = to_id;
                    g.script_sid = self.sid;
                    g.script_lnum = self.lnum;
                    g.cleared = false;
                    self.generation += 1;
                }
            }
            return Ok(String::new());
        }
        if doclear {
            // ":highlight clear [group]".
            line_i = linep;
            if ends_excmd(at(line_i)) {
                self.normal_fg = -1;
                self.normal_bg = -1;
                self.normal_sp = -1;
                self.cterm_normal_fg = 0;
                self.cterm_normal_bg = 0;
                self.colors_cleared = true;
                // Every group is cleared and the defaults are loaded.
                for g in &mut self.groups {
                    g.clear();
                }
                self.init_highlight(true, true);
                self.generation += 1;
                return Ok(String::new());
            }
            name_end = skiptowhite(b, line_i);
            linep = skipwhite(b, name_end);
        }
        // The group is looked for, and made when it is new.
        let id = self.syn_check_group(&line[line_i..name_end])?;
        let idx = id - 1;
        // `default` and the group has settings: nothing.
        if dodefault && self.groups[idx].has_settings(true) {
            return Ok(String::new());
        }
        let before = self.groups[idx].clone();
        let is_normal = self.groups[idx].name.eq_ignore_ascii_case("NORMAL");
        if doclear || (forceit && init) {
            self.groups[idx].clear();
            if !doclear {
                self.groups[idx].set = 0;
            }
        }
        let mut did_change = false;
        let mut error: Option<String> = None;
        if !doclear {
            while !ends_excmd(at(linep)) {
                let key_start = linep;
                let rest = |i: usize| line[i.min(line.len())..].to_string();
                if at(linep) == b'=' {
                    error = Some(format!("E415: Unexpected equal sign: {}", rest(key_start)));
                    break;
                }
                // The key: `term`, `ctermfg`, `ctermbg`, `font`, `guifg`, `guibg`, `guisp`, ...
                while linep < b.len() && !matches!(b[linep], b' ' | b'\t' | b'=') {
                    linep += 1;
                }
                if linep - key_start > 63 {
                    error = Some("E423: Illegal argument".into());
                    break;
                }
                let key = line[key_start..linep].to_ascii_uppercase();
                linep = skipwhite(b, linep);
                if key == "NONE" {
                    if !init || self.groups[idx].set == 0 {
                        if !init {
                            self.groups[idx].set |= SG_CTERM | SG_GUI;
                        }
                        self.groups[idx].clear();
                    }
                    continue;
                }
                if at(linep) != b'=' {
                    error = Some(format!("E416: Missing equal sign: {}", rest(key_start)));
                    break;
                }
                linep += 1;
                // The argument, in quotes when it has a blank.
                linep = skipwhite(b, linep);
                let arg_start;
                if at(linep) == b'\'' {
                    linep += 1;
                    arg_start = linep;
                    match line[linep..].find('\'') {
                        Some(q) => linep += q,
                        None => {
                            error = Some(format!("E475: Invalid argument: {}", rest(key_start)));
                            break;
                        }
                    }
                } else {
                    arg_start = linep;
                    linep = skiptowhite(b, linep);
                }
                if linep == arg_start {
                    error = Some(format!("E417: Missing argument: {}", rest(key_start)));
                    break;
                }
                let arg = &line[arg_start..linep];
                if arg.len() > 511 {
                    error = Some("E423: Illegal argument".into());
                    break;
                }
                if at(linep) == b'\'' {
                    linep += 1;
                }
                match key.as_str() {
                    "TERM" | "CTERM" | "GUI" => {
                        let (mut attr, mut off) = (0u32, 0usize);
                        while off < arg.len() {
                            let hit = ATTR_NAMES.iter().rev().find(|(n, _)| {
                                arg.as_bytes()[off..].len() >= n.len()
                                    && arg.as_bytes()[off..off + n.len()]
                                        .eq_ignore_ascii_case(n.as_bytes())
                            });
                            let Some((n, flag)) = hit else {
                                error = Some(format!("E418: Illegal value: {arg}"));
                                break;
                            };
                            if flag & HL_UNDERLINE_MASK != 0 {
                                attr &= !HL_UNDERLINE_MASK;
                            }
                            attr |= flag;
                            off += n.len();
                            if arg.as_bytes().get(off) == Some(&b',') {
                                off += 1;
                            }
                        }
                        if error.is_some() {
                            break;
                        }
                        let g = &mut self.groups[idx];
                        if key.starts_with('C') {
                            if !init || g.set & SG_CTERM == 0 {
                                if !init {
                                    g.set |= SG_CTERM;
                                }
                                g.cterm = attr;
                                g.cterm_bold = false;
                            }
                        } else if key.starts_with('G') && (!init || g.set & SG_GUI == 0) {
                            if !init {
                                g.set |= SG_GUI;
                            }
                            g.gui = attr;
                            g.gui_given = true;
                        }
                    }
                    // Fonts mean nothing in a terminal.
                    "FONT" => {}
                    "CTERMFG" | "CTERMBG" => {
                        if !init || self.groups[idx].set & SG_CTERM == 0 {
                            if !init {
                                self.groups[idx].set |= SG_CTERM;
                            }
                            let foreground = key == "CTERMFG";
                            // A new foreground takes back the bold of a light color.
                            if foreground && self.groups[idx].cterm_bold {
                                self.groups[idx].cterm &= !HL_BOLD;
                                self.groups[idx].cterm_bold = false;
                            }
                            let color: i32;
                            if arg.as_bytes()[0].is_ascii_digit() {
                                color = arg
                                    .bytes()
                                    .take_while(u8::is_ascii_digit)
                                    .fold(0i32, |n, d| {
                                        n.wrapping_mul(10).wrapping_add(i32::from(d - b'0'))
                                    });
                            } else if arg.eq_ignore_ascii_case("fg") {
                                if self.cterm_normal_fg != 0 {
                                    color = self.cterm_normal_fg - 1;
                                } else {
                                    error = Some("E419: FG color unknown".into());
                                    break;
                                }
                            } else if arg.eq_ignore_ascii_case("bg") {
                                if self.cterm_normal_bg > 0 {
                                    color = self.cterm_normal_bg - 1;
                                } else {
                                    error = Some("E420: BG color unknown".into());
                                    break;
                                }
                            } else {
                                match CTERM_COLORS
                                    .iter()
                                    .rev()
                                    .find(|(n, _)| n.eq_ignore_ascii_case(arg))
                                {
                                    Some((_, n)) => color = *n,
                                    None => {
                                        error = Some(format!(
                                            "E421: Color name or number not recognized: {}",
                                            rest(key_start)
                                        ));
                                        break;
                                    }
                                }
                            }
                            // One is added so that zero can be "NONE".
                            if foreground {
                                self.groups[idx].cterm_fg = color + 1;
                                if is_normal {
                                    self.cterm_normal_fg = color + 1;
                                }
                            } else {
                                self.groups[idx].cterm_bg = color + 1;
                                if is_normal {
                                    self.cterm_normal_bg = color + 1;
                                    // Without an RGB terminal the color tells the background (a terminal of 256 colors).
                                    if (0..16).contains(&color) {
                                        self.bg_request = Some(color < 7 || color == 8);
                                    }
                                }
                            }
                        }
                    }
                    "GUIFG" | "GUIBG" | "GUISP" => {
                        let which = match key.as_str() {
                            "GUIFG" => 'f',
                            "GUIBG" => 'b',
                            _ => 's',
                        };
                        did_change = self.set_gui_color(idx, init, arg, which);
                        if is_normal {
                            let g = &self.groups[idx];
                            match which {
                                'f' => self.normal_fg = g.rgb_fg,
                                'b' => self.normal_bg = g.rgb_bg,
                                _ => self.normal_sp = g.rgb_sp,
                            }
                        }
                    }
                    "START" | "STOP" => {}
                    "BLEND" => {
                        self.groups[idx].blend = if arg != "NONE" { c_strtol(arg) } else { -1 };
                    }
                    _ => {
                        error = Some(format!("E423: Illegal argument: {}", rest(key_start)));
                        break;
                    }
                }
                let g = &mut self.groups[idx];
                g.cleared = false;
                // `set_hl_attr` makes `sg_attr` again, without `HL_DEFAULT`.
                g.api_default = false;
                // A group that was given settings is not a link.
                if !init || g.set & SG_LINK == 0 {
                    g.link = 0;
                }
                linep = skipwhite(b, linep);
            }
        }
        // The group was last set by this script, whether something changed or not.
        self.groups[idx].script_sid = self.sid;
        self.groups[idx].script_lnum = self.lnum;
        if did_change || self.groups[idx] != before {
            self.generation += 1;
        }
        match error {
            Some(m) => Err(m),
            None => Ok(String::new()),
        }
    }
}

/// `strtol(s, NULL, 10)` as an `int`.
fn c_strtol(s: &str) -> i32 {
    let t = s.trim_start();
    let (neg, digits) = match t.strip_prefix('-') {
        Some(r) => (true, r),
        None => (false, t.strip_prefix('+').unwrap_or(t)),
    };
    let n = digits
        .bytes()
        .take_while(u8::is_ascii_digit)
        .fold(0i64, |n, d| {
            n.wrapping_mul(10).wrapping_add(i64::from(d - b'0'))
        });
    (if neg { -n } else { n }) as i32
}

/// The interface groups, resolved.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Ui {
    pub normal: Style,
    pub line_nr: Style,
    pub cursor_line_nr: Style,
    pub cursor_line: Style,
    pub folded: Style,
    pub fold_column: Style,
    pub cursor_line_fold: Style,
    pub visual: Style,
    pub search: Style,
    pub inc_search: Style,
    pub cur_search: Style,
    pub substitute: Style,
    pub status: Style,
    pub split: Style,
    pub error_msg: Style,
    pub warning_msg: Style,
    pub mode_msg: Style,
    pub more_msg: Style,
    pub msg_area: Style,
    pub pmenu: Style,
    pub pmenu_sel: Style,
    pub pmenu_sbar: Style,
    pub pmenu_thumb: Style,
    pub pmenu_sel_raw: Style,
    pub pmenu_border: Style,
    pub pmenu_shadow: Style,
    pub pmenu_shadow_through: Style,
    pub pmenu_kind: Style,
    pub pmenu_kind_sel: Style,
    pub pmenu_extra: Style,
    pub pmenu_extra_sel: Style,
    pub pmenu_match: Style,
    pub pmenu_match_sel: Style,
    pub question: Style,
    pub wild_menu: Style,
    pub end_of_buffer: Style,
    pub non_text: Style,
    pub special_key: Style,
    pub whitespace: Style,
}

impl Ui {
    pub fn new(hl: &Highlights, env: Env) -> Self {
        let s = |n: &str| hl.style(n, env).unwrap_or_default();
        Ui {
            normal: s("Normal"),
            line_nr: s("LineNr"),
            cursor_line_nr: s("CursorLineNr"),
            cursor_line: s("CursorLine"),
            folded: s("Folded"),
            fold_column: s("FoldColumn"),
            cursor_line_fold: s("CursorLineFold"),
            visual: s("Visual"),
            search: s("Search"),
            inc_search: s("IncSearch"),
            cur_search: s("CurSearch"),
            substitute: s("Substitute"),
            status: s("StatusLine"),
            split: s("VertSplit"),
            error_msg: s("ErrorMsg"),
            warning_msg: s("WarningMsg"),
            mode_msg: s("ModeMsg"),
            more_msg: s("MoreMsg"),
            msg_area: s("MsgArea"),
            pmenu: s("Pmenu"),
            // `pum_redraw`: every part is over `Pmenu` (`hl_combine_attr(HLF_PNI, ..)`).
            pmenu_sel: s("Pmenu").combine(s("PmenuSel")),
            pmenu_sel_raw: s("PmenuSel"),
            pmenu_border: s("PmenuBorder"),
            pmenu_shadow: s("PmenuShadow"),
            pmenu_shadow_through: s("PmenuShadowThrough"),
            pmenu_kind: s("Pmenu").combine(s("PmenuKind")),
            pmenu_kind_sel: s("Pmenu").combine(s("PmenuKindSel")),
            pmenu_extra: s("Pmenu").combine(s("PmenuExtra")),
            pmenu_extra_sel: s("Pmenu").combine(s("PmenuExtraSel")),
            pmenu_match: s("Pmenu").combine(s("PmenuMatch")),
            pmenu_match_sel: s("Pmenu")
                .combine(s("PmenuSel"))
                .combine(s("PmenuMatch"))
                .combine(s("PmenuMatchSel")),
            question: s("Question"),
            pmenu_sbar: s("PmenuSbar"),
            pmenu_thumb: s("PmenuThumb"),
            wild_menu: s("WildMenu"),
            end_of_buffer: s("EndOfBuffer"),
            non_text: s("NonText"),
            special_key: s("SpecialKey"),
            whitespace: s("Whitespace"),
        }
    }
}

#[cfg(test)]
pub(super) mod test_palette {
    //! The colors rim had before it followed Neovim's, as `:highlight` commands: for the tests of what a group does to the screen.
    use super::Highlights;

    /// Default colors of the capture groups, as xterm 256 indexes (dark, light).
    const CAPTURE_COLORS: &[(&str, (u8, u8))] = &[
        ("keyword", (176, 127)),
        ("function", (75, 25)),
        ("constructor", (179, 94)),
        ("type", (179, 94)),
        ("namespace", (179, 94)),
        ("module", (179, 94)),
        ("string", (114, 28)),
        ("comment", (244, 245)),
        ("constant", (209, 166)),
        ("number", (209, 166)),
        ("variable.builtin", (209, 166)),
        ("property", (110, 31)),
        ("variable.other.member", (110, 31)),
        ("variable.parameter", (216, 130)),
        ("parameter", (216, 130)),
        ("operator", (146, 60)),
        ("repeat", (176, 127)),
        ("keyframes", (176, 127)),
        ("media", (176, 127)),
        ("import", (176, 127)),
        ("charset", (176, 127)),
        ("supports", (176, 127)),
        ("conditional", (176, 127)),
        ("exception", (176, 127)),
        ("include", (176, 127)),
        ("define", (176, 127)),
        ("preproc", (176, 127)),
        ("storageclass", (176, 127)),
        ("boolean", (209, 166)),
        ("float", (209, 166)),
        ("character", (114, 28)),
        ("field", (110, 31)),
        ("method", (75, 25)),
        ("text.title", (75, 25)),
        ("text.strong", (209, 166)),
        ("text.emphasis", (176, 127)),
        ("text.literal", (114, 28)),
        ("text.uri", (110, 31)),
        ("text.reference", (110, 31)),
        ("attribute", (179, 94)),
        ("tag", (168, 125)),
        ("label", (75, 25)),
        ("escape", (73, 30)),
        ("markup.heading", (75, 25)),
        ("markup.bold", (209, 166)),
        ("markup.italic", (176, 127)),
        ("markup.raw", (114, 28)),
        ("markup.link", (110, 31)),
        ("markup.quote", (244, 245)),
    ];

    impl Highlights {
        /// The groups of Neovim with the palette of rim before `light` or not (the user's commands, so a change of `'background'` keeps them).
        pub fn test_palette(light: bool) -> Highlights {
            // Made once for each background: every test editor gets a copy.
            static PALETTES: [std::sync::LazyLock<Highlights>; 2] = [
                std::sync::LazyLock::new(|| Highlights::make_palette(false)),
                std::sync::LazyLock::new(|| Highlights::make_palette(true)),
            ];
            PALETTES[usize::from(light)].clone()
        }

        fn make_palette(light: bool) -> Highlights {
            let mut h = Highlights::default();
            let i = usize::from(light);
            let pick = |c: (u8, u8)| [c.0, c.1][i];
            for (n, c) in CAPTURE_COLORS {
                h.command(
                    &format!("@{n} ctermfg={}", pick(*c)),
                    false,
                    80,
                    false,
                    (0, 0),
                    None,
                )
                .unwrap();
            }
            let ui = [
                format!("LineNr ctermfg={}", [243, 244][i]),
                format!("CursorLineNr ctermfg={} cterm=bold", [214, 166][i]),
                format!("CursorLine ctermbg={}", [236, 254][i]),
                format!("Folded ctermfg={} ctermbg={}", [247, 243][i], [232, 255][i]),
                format!("SignColumn ctermfg={}", [243, 244][i]),
                format!("FoldColumn ctermfg={}", [243, 244][i]),
                format!("Search ctermfg=16 ctermbg={}", [220, 228][i]),
                "Visual cterm=reverse ctermfg=NONE ctermbg=NONE".to_string(),
                "StatusLine cterm=reverse ctermfg=NONE ctermbg=NONE".to_string(),
                format!(
                    "StatusLineNC ctermfg={} cterm=NONE ctermbg=NONE",
                    [243, 244][i]
                ),
                format!("VertSplit ctermfg={}", [243, 244][i]),
                "ErrorMsg ctermfg=15 ctermbg=1".to_string(),
                format!("WarningMsg ctermfg={}", [203, 160][i]),
                "ModeMsg cterm=bold".to_string(),
                format!("MoreMsg ctermfg={} cterm=bold", [114, 28][i]),
                format!("Pmenu ctermfg={} ctermbg={}", [252, 0][i], [238, 250][i]),
                format!("PmenuSel ctermfg=0 ctermbg={} cterm=NONE", [117, 153][i]),
                format!("PmenuSbar ctermbg={}", [240, 247][i]),
                format!("PmenuThumb ctermbg={}", [250, 238][i]),
                format!("WildMenu ctermfg=16 ctermbg={}", [226, 221][i]),
            ];
            for c in ui {
                h.command(&c, false, 80, false, (0, 0), None).unwrap();
            }
            h
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn cmd(h: &mut Highlights, a: &str) -> Result<String, String> {
        h.command(a, false, 80, false, (0, 0), None)
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn group_numbers_are_neovims() {
        let mut h = Highlights::default();
        // `hlID()` of Neovim v0.13.0 started with `-u NONE`.
        assert_eq!(
            [
                h.check_group("Normal"),
                h.check_group("Folded"),
                h.check_group("Search"),
                h.check_group("Comment"),
                h.check_group("@variable"),
                h.check_group("Visual")
            ],
            [97, 28, 8, 125, 162, 24]
        );
        assert_eq!(
            (
                h.group_name(1),
                h.group_name(407),
                h.group_name(0),
                h.group_name(-1)
            ),
            (Some("SpecialKey"), None, None, None)
        );
        // The case does not matter, the first spelling stays.
        assert_eq!(h.check_group("folded"), 28);
        // A new group takes the next number, and is cleared.
        assert_eq!(h.check_group("Mine"), 407);
        assert_eq!(h.check_group("MINE"), 407);
        assert_eq!(h.group_name(407), Some("Mine"));
        assert_eq!(
            cmd(&mut h, "Mine"),
            Ok("\nMine           xxx cleared".into())
        );
        // A name with a character it cannot have, or too long, makes nothing.
        assert_eq!(
            (
                h.check_group("a b"),
                h.check_group("a;b"),
                h.check_group(&"x".repeat(201))
            ),
            (0, 0, 0)
        );
        assert_eq!(h.check_group("x-y.z@"), 408);
        // `@a.b.c` makes `@a.b` and `@a` first.
        assert_eq!(h.check_group("@s.t.u"), 411);
        assert_eq!(
            (h.group_name(409), h.group_name(410)),
            (Some("@s"), Some("@s.t"))
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn groups_resolve_to_what_they_draw() {
        let mut h = Highlights::default();
        let (dark, gui) = (
            Env {
                light: false,
                gui: false,
            },
            Env {
                light: false,
                gui: true,
            },
        );
        // `Folded` has `guifg`/`guibg` only: a terminal without `termguicolors` draws nothing.
        assert_eq!(h.style("Folded", dark), Some(Style::default()));
        let g = h.style("Folded", gui).unwrap();
        assert_eq!(
            (g.fg, g.bg),
            (
                Some(Color::Rgb(0x9b, 0x9e, 0xa4)),
                Some(Color::Rgb(0x07, 0x08, 0x0d))
            )
        );
        // A link is followed, a cleared `@a.b` is its parent.
        assert_eq!(h.style("VertSplit", dark), h.style("Normal", dark));
        cmd(&mut h, "@x ctermfg=1").unwrap();
        assert_eq!(
            h.capture("x.y.z", dark).and_then(|s| s.fg),
            Some(Color::Ansi(1))
        );
        assert_eq!(h.capture("nothing.at.all", dark), None);
        // The `gui` values win under `termguicolors`, the `cterm` colors fill in the ones they do not give.
        cmd(&mut h, "Foo ctermfg=1 ctermbg=2 cterm=bold guifg=#010203").unwrap();
        let (c, g) = (h.style("Foo", dark).unwrap(), h.style("Foo", gui).unwrap());
        assert_eq!(
            (c.fg, c.bg, c.attrs),
            (Some(Color::Ansi(1)), Some(Color::Ansi(2)), Attrs::BOLD)
        );
        // The attributes are the `gui` ones only: `cterm=bold` is not drawn under `termguicolors`.
        assert_eq!(
            (g.fg, g.bg, g.attrs),
            (Some(Color::Rgb(1, 2, 3)), Some(Color::Ansi(2)), Attrs(0))
        );
        cmd(&mut h, "Foo gui=italic").unwrap();
        assert_eq!(h.style("Foo", gui).unwrap().attrs, Attrs::ITALIC);
        assert_eq!(h.style("Foo", dark).unwrap().attrs, Attrs::BOLD);
        assert_eq!(h.style("Nope", dark), None);
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn the_background_picks_the_defaults_the_user_did_not_change() {
        let mut h = Highlights::default();
        let dark = Env {
            light: false,
            gui: false,
        };
        let search = |h: &Highlights| h.style("Search", dark).map(|s| (s.fg, s.bg));
        assert_eq!(
            search(&h),
            Some((Some(Color::Ansi(0)), Some(Color::Ansi(11))))
        );
        cmd(&mut h, "Visual ctermfg=5").unwrap();
        h.set_background(true);
        assert_eq!(
            search(&h),
            Some((Some(Color::Ansi(15)), Some(Color::Ansi(3))))
        );
        assert_eq!(
            h.style("Visual", dark).unwrap().fg,
            Some(Color::Ansi(5)),
            "the user's group stays"
        );
        h.set_background(false);
        assert_eq!(
            search(&h),
            Some((Some(Color::Ansi(0)), Some(Color::Ansi(11))))
        );
        // `Normal ctermbg=` says what the background is.
        cmd(&mut h, "Normal ctermbg=15").unwrap();
        assert_eq!(h.take_background_request(), Some(false));
        assert_eq!(h.take_background_request(), None);
    }
}
