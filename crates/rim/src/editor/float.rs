//! Floating windows, ported from Neovim's `winfloat.c` and the float half of `api/win_config.c`: `nvim_open_win()`,
//! `nvim_win_set_config()`, `nvim_win_get_config()`, `nvim_win_close()`, `nvim_win_hide()`, the place of a float
//! (`win_config_float`, `ui_ext_win_position`) and its border (`grid_draw_border`).
//!
//! A float is a window outside the layout (`Editor::split`): it is in `Editor::windows` like any other, listed after the windows of the
//! layout in `Editor::floats` (`win_new_float` puts a new one right after `lastwin_nofloating`), and drawn over them by `render.rs`.
//!
//! shortcut: `split`/`vertical` (a window of the layout opened or moved by the API), `relative` `mouse` (taken as `editor`), `external`,
//! 'winborder', 'winblend', the status line of a float, the mouse over a float and `bufpos` are not there; a float is one layer of the
//! screen drawn in the order the floats were made, upgrade when something needs them.

use super::Editor;
use super::script::extmarkapi::VChunk;
use super::script::usercmd::{api_bool, api_err, api_type, find_buffer, invalid, keydict};
use super::script::value::{DictMap, Value};

/// The layout and screen size the floats were placed for: window places, rows, columns, 'cmdheight'.
pub(super) type LayoutKey = (Vec<(usize, super::windows::Rect)>, usize, usize, usize);

/// `kZIndexFloatDefault`, `kZIndexMessages`.
pub(super) const ZINDEX_DEFAULT: i64 = 50;
const ZINDEX_MESSAGES: i64 = 200;

/// `FloatRelative`, in the order of `float_relative_str`.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub(super) enum Rel {
    #[default]
    Editor,
    Win,
    Cursor,
    Mouse,
    Tabline,
    Laststatus,
}

const REL_NAMES: [&str; 6] = ["editor", "win", "cursor", "mouse", "tabline", "laststatus"];

/// `kFloatAnchorEast`, `kFloatAnchorSouth`; `float_anchor_str`.
const ANCHOR_EAST: u8 = 1;
const ANCHOR_SOUTH: u8 = 2;
const ANCHOR_NAMES: [&str; 4] = ["NW", "NE", "SW", "SE"];

/// `AlignTextPos`.
const ALIGN_NAMES: [&str; 3] = ["left", "center", "right"];

/// `WinConfig` (`w_config`): what the API set; also the window of the layout has one (`focusable`, `hide`...).
#[derive(Clone, Debug)]
pub(super) struct WinConfig {
    pub relative: Rel,
    pub anchor: u8,
    pub row: f64,
    pub col: f64,
    pub width: i64,
    pub height: i64,
    /// The window `relative` `win` is relative to.
    pub window: usize,
    /// `bufpos`, `-1` for none.
    pub bufpos: (i64, i64),
    pub external: bool,
    pub focusable: bool,
    pub mouse: bool,
    pub zindex: i64,
    /// `style` `minimal`.
    pub minimal: bool,
    pub noautocmd: bool,
    pub fixed: bool,
    pub hide: bool,
    pub border: bool,
    pub border_chars: [String; 8],
    /// The group of each border char, 0 for `FloatBorder`.
    pub border_hl: [usize; 8],
    /// `title_chunks` (when `title`), `title_pos`, `title_width`; the same for the footer.
    pub title: Option<Vec<VChunk>>,
    pub title_pos: u8,
    pub title_width: usize,
    pub footer: Option<Vec<VChunk>>,
    pub footer_pos: u8,
    pub footer_width: usize,
    pub cmdline_offset: Option<i64>,
}

impl Default for WinConfig {
    /// `WIN_CONFIG_INIT`.
    fn default() -> Self {
        WinConfig {
            relative: Rel::Editor,
            anchor: 0,
            row: 0.0,
            col: 0.0,
            width: 0,
            height: 0,
            window: 0,
            bufpos: (-1, 0),
            external: false,
            focusable: true,
            mouse: true,
            zindex: ZINDEX_DEFAULT,
            minimal: false,
            noautocmd: false,
            fixed: false,
            hide: false,
            border: false,
            border_chars: Default::default(),
            border_hl: [0; 8],
            title: None,
            title_pos: 0,
            title_width: 0,
            footer: None,
            footer_pos: 0,
            footer_width: 0,
            cmdline_offset: None,
        }
    }
}

/// `w_floating` and what `win_config_float` and `ui_ext_win_position` work out: where the float is (`w_winrow`, `w_wincol`, the cell of
/// its top left corner, border included), the size of its text (`w_width`, `w_height`), its border (`w_border_adj`), and when it was
/// put on the screen (the layers of the compositor).
#[derive(Clone, Copy, Debug, Default)]
pub(super) struct Geom {
    pub row: i64,
    pub col: i64,
    pub width: usize,
    pub height: usize,
    pub adj: [usize; 4],
    pub layer: u64,
    /// `w_pos_changed`: the place is worked out again at the next redraw (`ui_ext_win_position`).
    pub pos_changed: bool,
    /// `comp_row`, `comp_col` of the float's grid: where it was put on the screen last (0 before that).
    pub comp: (i64, i64),
}

impl Geom {
    /// `w_height_outer`, `w_width_outer`: the float with its border, and its own status line (`float_status`).
    pub(super) fn outer(&self, status: usize) -> (usize, usize) {
        (
            self.height + self.adj[0] + self.adj[2] + status,
            self.width + self.adj[1] + self.adj[3],
        )
    }
}

/// The keys of `Dict(win_config)`.
const KEYS: &[&str] = &[
    "external",
    "fixed",
    "focusable",
    "footer",
    "footer_pos",
    "hide",
    "height",
    "mouse",
    "relative",
    "row",
    "style",
    "noautocmd",
    "vertical",
    "win",
    "width",
    "zindex",
    "anchor",
    "border",
    "bufpos",
    "col",
    "split",
    "title",
    "title_pos",
    "_cmdline_offset",
];

/// `api_dict_to_keydict` of `Dict(win_config)`: each key has the type its field has.
fn typed(o: &[(String, Value)]) -> Result<(), String> {
    for (k, v) in o {
        let (ok, want) = match k.as_str() {
            "external" | "fixed" | "focusable" | "hide" | "mouse" | "noautocmd" | "vertical" => {
                api_bool(k, v)?;
                (true, "")
            }
            "footer_pos" | "relative" | "style" | "anchor" | "split" | "title_pos" => {
                (matches!(v, Value::Str(_)), "String")
            }
            "height" | "width" | "zindex" | "_cmdline_offset" => {
                (matches!(v, Value::Int(_)), "Integer")
            }
            "row" | "col" => (matches!(v, Value::Int(_) | Value::Float(_)), "Float"),
            "win" => (matches!(v, Value::Int(_)), "Window"),
            "bufpos" => (matches!(v, Value::List(_)), "Array"),
            _ => (true, ""),
        };
        if !ok {
            return Err(format!(
                "Invalid '{k}': expected {want}, got {}",
                api_type(v)
            ));
        }
    }
    Ok(())
}

/// The keys given, with what `typed` let through.
struct Keys(Vec<(String, Value)>);

impl Keys {
    fn has(&self, k: &str) -> bool {
        self.0.iter().any(|(n, _)| n == k)
    }
    fn get(&self, k: &str) -> Option<&Value> {
        self.0.iter().find(|(n, _)| n == k).map(|(_, v)| v)
    }
    fn str(&self, k: &str) -> String {
        match self.get(k) {
            Some(Value::Str(s)) => s.to_string(),
            _ => String::new(),
        }
    }
    fn int(&self, k: &str) -> i64 {
        match self.get(k) {
            Some(Value::Int(n)) => *n,
            _ => 0,
        }
    }
    fn float(&self, k: &str) -> f64 {
        match self.get(k) {
            Some(Value::Int(n)) => *n as f64,
            Some(Value::Float(f)) => *f,
            _ => 0.0,
        }
    }
    fn bool(&self, k: &str) -> bool {
        self.get(k).is_some_and(|v| api_bool(k, v).unwrap_or(false))
    }
}

/// `api_err_conflict`.
fn conflict(name: &str, name2: &str) -> String {
    if name2.contains(' ') {
        format!("Conflict: '{name}' not allowed with {name2}")
    } else {
        format!("Conflict: '{name}' not allowed with '{name2}'")
    }
}

/// `api_err_required`.
fn required(name: &str) -> String {
    if name.contains(' ') {
        format!("Required: {name}")
    } else {
        format!("Required: '{name}'")
    }
}

/// `parse_float_relative`.
fn parse_relative(s: &str) -> Option<Rel> {
    const ALL: [Rel; 6] = [
        Rel::Editor,
        Rel::Win,
        Rel::Cursor,
        Rel::Mouse,
        Rel::Tabline,
        Rel::Laststatus,
    ];
    REL_NAMES
        .iter()
        .position(|n| n.eq_ignore_ascii_case(s))
        .map(|i| ALL[i])
}

/// `parse_border_style`: a style name or 1, 2, 4 or 8 chars (each a String or `[char, group]`), repeated to eight.
fn parse_border_style(e: &mut Editor, style: &Value, fc: &mut WinConfig) -> Result<(), String> {
    const NAMED: [(&str, [&str; 8]); 6] = [
        ("double", ["╔", "═", "╗", "║", "╝", "═", "╚", "║"]),
        ("single", ["┌", "─", "┐", "│", "┘", "─", "└", "│"]),
        ("shadow", ["", "", " ", " ", " ", " ", " ", ""]),
        ("rounded", ["╭", "─", "╮", "│", "╯", "─", "╰", "│"]),
        ("solid", [" "; 8]),
        ("bold", ["┏", "━", "┓", "┃", "┛", "━", "┗", "┃"]),
    ];
    fc.border = true;
    match style {
        Value::List(l) => {
            let items: Vec<Value> = l.borrow().iter().cloned().collect();
            let size = items.len();
            if size == 0 || size > 8 || size & (size - 1) != 0 {
                return Err("Invalid 'border': expected 1, 2, 4, or 8 chars".into());
            }
            for (i, item) in items.iter().enumerate() {
                let (s, hl) = match item {
                    Value::List(il) => {
                        let parts: Vec<Value> = il.borrow().iter().cloned().collect();
                        if parts.is_empty() || parts.len() > 2 {
                            return Err("Invalid 'border': expected 1 or 2-item Array".into());
                        }
                        let Value::Str(s) = &parts[0] else {
                            return Err("Invalid 'border': expected Array of Strings".into());
                        };
                        let hl = match parts.get(1) {
                            Some(h) => e.hl_id_of(h, "border char highlight")?,
                            None => 0,
                        };
                        (s.to_string(), hl)
                    }
                    Value::Str(s) => (s.to_string(), 0),
                    v => {
                        return Err(format!(
                            "Invalid 'border': expected String or Array, got {}",
                            api_type(v)
                        ));
                    }
                };
                if !s.is_empty() && super::render::str_width(&s) > 1 {
                    return Err("Invalid 'border': expected only one-cell chars".into());
                }
                fc.border_chars[i] = s;
                fc.border_hl[i] = hl;
            }
            let mut size = size;
            while size < 8 {
                for i in 0..size {
                    fc.border_chars[size + i] = fc.border_chars[i].clone();
                    fc.border_hl[size + i] = fc.border_hl[i];
                }
                size <<= 1;
            }
            let c = |i: usize| !fc.border_chars[i].is_empty();
            if (c(7) && c(1) && !c(0))
                || (c(1) && c(3) && !c(2))
                || (c(3) && c(5) && !c(4))
                || (c(5) && c(7) && !c(6))
            {
                return Err("Invalid 'border': expected corner char between edge chars".into());
            }
            Ok(())
        }
        Value::Str(s) => {
            if s.is_empty() || &**s == "none" {
                // border text does not work with border equal none
                (fc.border, fc.title, fc.footer) = (false, None, None);
                return Ok(());
            }
            let Some((_, chars)) = NAMED.iter().find(|(n, _)| *n == &**s) else {
                return Err(invalid("'border'", s));
            };
            fc.border_chars = chars.map(String::from);
            fc.border_hl = [0; 8];
            if &**s == "shadow" {
                let (blend, through) = (
                    e.hl_groups.syn_check_group_pub("FloatShadow").unwrap_or(0),
                    e.hl_groups
                        .syn_check_group_pub("FloatShadowThrough")
                        .unwrap_or(0),
                );
                fc.border_hl[2] = through;
                fc.border_hl[3..6].fill(blend);
                fc.border_hl[6] = through;
            }
            Ok(())
        }
        // (A border that is neither: what `Union(Array, Enum)` lets through stays as it was.)
        _ => Ok(()),
    }
}

/// `parse_bordertext`: the title or footer, a String or an Array of chunks.
fn parse_bordertext(
    e: &mut Editor,
    v: &Value,
    footer: bool,
    fc: &mut WinConfig,
) -> Result<(), String> {
    let (chunks, width) = match v {
        Value::Str(s) if s.is_empty() => (None, 0),
        Value::Str(s) => (
            Some(vec![VChunk {
                text: Some(s.to_string()),
                hl: -1,
            }]),
            super::render::str_width(s),
        ),
        Value::List(l) if l.borrow().is_empty() => {
            return Err("Invalid 'title/footer': expected non-empty Array".into());
        }
        Value::List(_) => {
            let chunks = e.parse_extmark_virt_text(v)?;
            let width = chunks
                .iter()
                .filter_map(|c| c.text.as_deref())
                .map(super::render::str_width)
                .sum();
            (Some(chunks), width)
        }
        v => {
            return Err(format!(
                "Invalid 'title/footer': expected String or Array, got {}",
                api_type(v)
            ));
        }
    };
    if footer {
        (fc.footer, fc.footer_width) = (chunks, width);
    } else {
        (fc.title, fc.title_width) = (chunks, width);
    }
    Ok(())
}

/// `parse_bordertext_pos`: no position is `left` for a new window and the one it had for an existing window.
fn parse_bordertext_pos(
    new: bool,
    pos: &str,
    footer: bool,
    fc: &mut WinConfig,
) -> Result<(), String> {
    let align = if footer {
        &mut fc.footer_pos
    } else {
        &mut fc.title_pos
    };
    if pos.is_empty() {
        if new {
            *align = 0;
        }
        return Ok(());
    }
    match ALIGN_NAMES.iter().position(|n| *n == pos) {
        Some(i) => *align = i as u8,
        None => {
            return Err(invalid(
                if footer {
                    "'footer_pos'"
                } else {
                    "'title_pos'"
                },
                pos,
            ));
        }
    }
    Ok(())
}

impl Editor {
    /// Whether window `id` is a float.
    pub(super) fn is_float(&self, id: usize) -> bool {
        self.window_by_id(id).is_some_and(|w| w.float.is_some())
    }

    pub(super) fn window_mut_any(&mut self, id: usize) -> Option<&mut super::windows::Window> {
        if self.win.id == id {
            Some(&mut self.win)
        } else {
            self.windows.iter_mut().find(|w| w.id == id)
        }
    }

    /// `win_has_winnr`: whether window `id` has a number for the functions of Vimscript (`winnr()`, `win_getid()`...): a hidden window, or one
    /// that cannot be focused, has none unless it is the current one.
    pub(super) fn win_has_winnr(&self, id: usize) -> bool {
        id == self.win.id
            || self
                .window_by_id(id)
                .is_some_and(|w| !w.config.hide && w.config.focusable)
    }

    /// `win_has_winnr(wp, tp)` for a window of tab page `tab`: its current window, or a window that is not hidden and is focusable.
    pub(super) fn win_has_winnr_tp(&self, id: usize, tab: usize) -> bool {
        id == self.tab_curwin(tab)
            || self
                .window_by_id(id)
                .is_some_and(|w| !w.config.hide && w.config.focusable)
    }

    /// The windows `win_has_winnr` numbers, in order.
    pub(super) fn winnr_list(&self) -> Vec<usize> {
        self.win_list()
            .into_iter()
            .filter(|&id| self.win_has_winnr(id))
            .collect()
    }

    /// `find_window_by_handle`: 0 is the current window.
    pub(super) fn find_window_by_handle(&self, n: i64) -> Result<usize, String> {
        if n == 0 {
            return Ok(self.win.id);
        }
        usize::try_from(n)
            .ok()
            .filter(|&id| self.window_by_id(id).is_some())
            .ok_or_else(|| format!("Invalid window id: {n}"))
    }

    /// `parse_win_config`: the keys `o` over `fc`; `wp` is the window being reconfigured, `reconf` that the size may be left out,
    /// `will_float` that the window is a float afterwards (the float-only keys are refused otherwise).
    fn parse_win_config(
        &mut self,
        wp: Option<usize>,
        o: &Keys,
        fc: &mut WinConfig,
        reconf: bool,
        will_float: bool,
    ) -> Result<(), String> {
        let wp_float = wp.is_some_and(|id| self.is_float(id));
        let (mut has_relative, mut relative_is_win, mut is_split) = (false, false, false);
        let rel = o.str("relative");
        if !rel.is_empty() {
            fc.relative = parse_relative(&rel).ok_or_else(|| invalid("'relative'", &rel))?;
            if !(o.has("row") && o.has("col")) && !o.has("bufpos") {
                return Err(required("'relative' requires 'row'/'col' or 'bufpos'"));
            }
            has_relative = true;
            fc.external = false;
            if fc.relative == Rel::Win {
                relative_is_win = true;
                fc.bufpos.0 = -1;
            }
        } else if !o.bool("external") {
            if o.has("vertical") || o.has("split") {
                is_split = true;
                fc.external = false;
            } else if wp.is_none() {
                return Err(required("'relative' or 'external' when creating a float"));
            }
        }
        if o.has("vertical") && !is_split {
            return Err(conflict("vertical", "floating windows"));
        }
        if o.has("split") && !is_split {
            return Err(conflict("split", "floating windows"));
        }
        if o.has("split") {
            let s = o.str("split");
            if !["left", "right", "above", "below"]
                .iter()
                .any(|n| n.eq_ignore_ascii_case(&s))
            {
                return Err(invalid("'split'", &s));
            }
        }
        if o.has("anchor") {
            let s = o.str("anchor");
            if !s.is_empty() {
                fc.anchor = ANCHOR_NAMES
                    .iter()
                    .position(|n| n.eq_ignore_ascii_case(&s))
                    .ok_or_else(|| invalid("'anchor'", &s))? as u8;
            } else {
                fc.anchor = 0;
                return Err(invalid("'anchor'", &s));
            }
        }
        let not_float = |e: &Self, attr: &str| match wp {
            Some(id) if wp_float => {
                let _ = e;
                format!("Required: 'relative' when reconfiguring floating window {id}")
            }
            _ => conflict(attr, "non-float window"),
        };
        if o.has("row") {
            if !has_relative || is_split {
                return Err(not_float(self, "row"));
            }
            fc.row = o.float("row");
        }
        if o.has("col") {
            if !has_relative || is_split {
                return Err(not_float(self, "col"));
            }
            fc.col = o.float("col");
        }
        if o.has("bufpos") {
            if !has_relative || is_split {
                return Err(not_float(self, "bufpos"));
            }
            let pos = match o.get("bufpos") {
                Some(Value::List(l)) => {
                    let l: Vec<Value> = l.borrow().iter().cloned().collect();
                    match l.as_slice() {
                        [Value::Int(a), Value::Int(b)] => Some((*a, *b)),
                        _ => None,
                    }
                }
                _ => None,
            };
            fc.bufpos = pos.ok_or("Invalid 'bufpos': expected [row, col] array")?;
            if !o.has("row") {
                fc.row = if fc.anchor & ANCHOR_SOUTH != 0 {
                    0.0
                } else {
                    1.0
                };
            }
            if !o.has("col") {
                fc.col = 0.0;
            }
        }
        for (k, field) in [("width", 0), ("height", 1)] {
            if o.has(k) {
                let n = o.int(k);
                if n <= 0 {
                    return Err(format!("Invalid '{k}': expected positive Integer"));
                }
                if field == 0 {
                    fc.width = n;
                } else {
                    fc.height = n;
                }
            } else if !reconf && !is_split {
                return Err(required(k));
            }
        }
        if o.has("external") {
            fc.external = o.bool("external");
            if has_relative && fc.external {
                return Err(conflict("relative", "external"));
            }
            if fc.external {
                return Err("UI doesn't support external windows".into());
            }
        }
        if o.has("win") && fc.external {
            return Err(conflict("win", "external window"));
        }
        if relative_is_win || (o.has("win") && !is_split && wp_float && fc.relative == Rel::Win) {
            // When relative=win is given, missing win field means win=0.
            let target = self.find_window_by_handle(o.int("win"))?;
            if Some(target) == wp {
                return Err("floating window cannot be relative to itself".into());
            }
            fc.window = target;
        } else {
            if o.has("win") {
                if !is_split && !has_relative && !wp_float {
                    return Err(required(
                        "non-float with 'win' requires 'split' or 'vertical'",
                    ));
                }
                fc.window = o.int("win").max(0) as usize;
            }
            if fc.window == 0 {
                fc.window = self.win.id;
            }
        }
        if o.has("focusable") {
            fc.focusable = o.bool("focusable");
            fc.mouse = fc.focusable;
        }
        if o.has("mouse") {
            fc.mouse = o.bool("mouse");
        }
        if o.has("zindex") {
            if !will_float {
                return Err(conflict("zindex", "non-float window"));
            }
            let z = o.int("zindex");
            if z <= 0 {
                return Err("Invalid 'zindex': expected positive Integer".into());
            }
            fc.zindex = z;
        }
        for (k, footer) in [("title", false), ("footer", true)] {
            let pos_key = if footer { "footer_pos" } else { "title_pos" };
            if let Some(v) = o.get(k) {
                if !will_float {
                    return Err(conflict(k, "non-float window"));
                }
                let v = v.clone();
                parse_bordertext(self, &v, footer, fc)?;
                parse_bordertext_pos(wp.is_none(), &o.str(pos_key), footer, fc)?;
            } else if o.has(pos_key) {
                return Err(required(&format!("'{k}' requires '{pos_key}'")));
            }
        }
        if let Some(b) = o.get("border") {
            if !will_float {
                return Err(conflict("border", "non-float window"));
            }
            if !matches!(b, Value::None) {
                let b = b.clone();
                parse_border_style(self, &b, fc)?;
            }
        }
        if o.has("style") {
            let s = o.str("style");
            if s.is_empty() {
                fc.minimal = false;
            } else if s.eq_ignore_ascii_case("minimal") {
                fc.minimal = true;
            } else {
                return Err(invalid("'style'", &s));
            }
        }
        if o.has("noautocmd") {
            let n = o.bool("noautocmd");
            if wp.is_some() && n != fc.noautocmd {
                return Err("'noautocmd' cannot be changed on existing window".into());
            }
            fc.noautocmd = n;
        }
        if o.has("fixed") {
            fc.fixed = o.bool("fixed");
        }
        if o.has("hide") {
            if !will_float && o.bool("hide") {
                return Err(conflict("hide", "non-float window"));
            }
            fc.hide = o.bool("hide");
        }
        if o.has("_cmdline_offset") {
            fc.cmdline_offset = Some(o.int("_cmdline_offset"));
        }
        Ok(())
    }

    /// Where window `id` is on the screen (`w_winrow`, `w_wincol`: a float's border included), and the cell of the top left corner of its
    /// text (`grid_adjust` of `w_grid`).
    pub(super) fn win_pos(&self, id: usize) -> ((i64, i64), (i64, i64)) {
        match self.window_by_id(id).and_then(|w| w.float) {
            Some(g) => (
                (g.row, g.col),
                (
                    g.row + g.adj[0] as i64 + self.above_of(id) as i64,
                    g.col + g.adj[3] as i64,
                ),
            ),
            None => {
                let p = self
                    .win_rects()
                    .into_iter()
                    .find(|(w, _)| *w == id)
                    .map_or((0, 0), |(_, r)| (r.y as i64, r.x as i64));
                (p, (p.0 + self.above_of(id) as i64, p.1))
            }
        }
    }

    /// Where window `id` is (`w_winrow`, `w_wincol`, a float's border included; not yet inside the screen before a redraw places it) and the
    /// size of its text (`w_view_width`, `w_view_height`); None when it is not on the screen.
    pub(super) fn win_box(&self, id: usize) -> Option<(i64, i64, usize, usize)> {
        if let Some(g) = self.window_by_id(id).and_then(|w| w.float) {
            return Some((
                g.row,
                g.col,
                g.width,
                g.height.saturating_sub(self.above_of(id) as usize),
            ));
        }
        self.win_rects()
            .into_iter()
            .find(|(w, _)| *w == id)
            .map(|(_, r)| {
                (
                    r.y as i64,
                    r.x as i64,
                    r.w,
                    r.h.saturating_sub(1 + self.above_of(id) as usize),
                )
            })
    }

    /// `win_config_float`'s status line of float `id`: one row when its own 'statusline' is set and 'laststatus' is 1 or 2.
    pub(super) fn sync_float_status(&mut self, id: usize) {
        let ls = self.buf.opts.laststatus;
        let want = match self.window_by_id(id) {
            Some(w)
                if w.float.is_some() && !w.opts.statusline.is_empty() && (ls == 1 || ls == 2) =>
            {
                1
            }
            _ => 0,
        };
        let Some(w) = self.window_mut_any(id) else {
            return;
        };
        if w.float.is_none() || w.status_height == want {
            return;
        }
        w.status_height = want;
        if want == 0 {
            w.stl_click_defs.clear();
        } else {
            w.stl_cache = None;
        }
        if let Some(g) = w.float.as_mut() {
            g.pos_changed = true;
        }
    }

    /// The floats on the screen as the compositor has them, lowest first (`ui_comp_mouse_focus` walks them from the top).
    pub(super) fn floats_on_screen(&self) -> Vec<usize> {
        let mut v: Vec<(i64, u64, usize)> = self
            .floats
            .iter()
            .filter_map(|&id| {
                let w = self.window_by_id(id)?;
                let g = w.float?;
                (!w.config.hide && g.layer != 0).then_some((w.config.zindex, g.layer, id))
            })
            .collect();
        v.sort_unstable();
        v.into_iter().map(|(_, _, id)| id).collect()
    }

    /// `win_float_update_statusline`: the floats whose status line shows or goes for the current 'laststatus'.
    pub(super) fn update_float_statuslines(&mut self) {
        for id in self.floats.clone() {
            self.sync_float_status(id);
        }
    }

    /// `win_config_float`: window `id` takes `fc`, and its size and its first place are worked out.
    pub(super) fn win_config_float(&mut self, id: usize, mut fc: WinConfig) {
        if fc.relative == Rel::Cursor {
            // `validate_cursor(curwin)`.
            self.validate_cursor();
            fc.relative = Rel::Win;
            fc.row += self.win.wrow as f64;
            fc.col += self.win.wcol as f64;
            fc.window = self.win.id;
        }
        let (rows, cols, ch) = (
            self.term_rows as i64,
            self.cols as i64,
            self.buf.opts.cmdheight as i64,
        );
        // `row += parent->w_winrow` and then `grid_adjust(&parent->w_grid)`: the border of a float, or the place of a window of the layout
        // once more (the place is right after the next redraw, `ui_ext_win_position`).
        let parent = self
            .window_by_id(fc.window)
            .filter(|_| fc.relative == Rel::Win)
            .map(|p| {
                let ((r, c), _) = self.win_pos(fc.window);
                (r + p.grid_off.0, c + p.grid_off.1)
            });
        let Some(w) = self.window_mut_any(id) else {
            return;
        };
        let mut g = w.float.unwrap_or_default();
        let old = (g.width, g.height);
        let has_border = fc.border;
        for i in 0..4 {
            g.adj[i] = usize::from(has_border && !fc.border_chars[2 * i + 1].is_empty());
        }
        let above_ch = if fc.zindex < ZINDEX_MESSAGES { ch } else { 0 };
        let bh = (g.adj[0] + g.adj[2]) as i64;
        let bw = (g.adj[1] + g.adj[3]) as i64;
        g.height = fc.height.max(1).min(rows - bh - above_ch).max(1) as usize;
        g.width = fc.width.max(1).min(cols - bw).max(1) as usize;
        let (row, col) = match parent {
            Some((pr, pc)) => (fc.row as i64 + pr, fc.col as i64 + pc),
            None => (fc.row as i64, fc.col as i64),
        };
        (g.row, g.col) = (row, col);
        g.pos_changed = true;
        w.float = Some(g);
        w.config = fc;
        if old != (g.width, g.height) {
            self.float_inner_size(id, old, (g.width, g.height));
        }
        self.sync_float_status(id);
    }

    /// `ui_ext_win_position` of a float whose place changed (`w_pos_changed`): its place on the screen, from where it is anchored, kept
    /// inside the screen. A float anchored to a float whose place changed too is placed after it.
    pub(super) fn float_place(&mut self, id: usize) {
        let Some(w) = self.window_by_id(id) else {
            return;
        };
        let (Some(g), c) = (w.float, w.config.clone()) else {
            return;
        };
        if !g.pos_changed {
            return;
        }
        if let Some(w) = self.window_mut_any(id)
            && let Some(g) = w.float.as_mut()
        {
            g.pos_changed = false;
        }
        if c.relative == Rel::Win
            && c.window != id
            && self
                .window_by_id(c.window)
                .and_then(|p| p.float)
                .is_some_and(|p| p.pos_changed)
        {
            self.float_place(c.window);
        }
        let (mut row, mut col) = (c.row, c.col);
        match c.relative {
            // `grid_adjust(&win->w_grid)` after `win_grid_alloc(win)`: a window of the layout where it is, a float where its grid was put
            // last, inside its border.
            Rel::Win => match self.window_by_id(c.window) {
                Some(p) if p.float.is_some() => {
                    let pg = p.float.expect("a float");
                    row += (pg.comp.0 + pg.adj[0] as i64) as f64;
                    col += (pg.comp.1 + pg.adj[3] as i64) as f64;
                }
                Some(_) => {
                    let (_, (pr, pc)) = self.win_pos(c.window);
                    row += pr as f64;
                    col += pc as f64;
                }
                None => {}
            },
            // `row += Rows - p_ch - last_stl_height(false)`.
            Rel::Laststatus => {
                row += (self.term_rows - self.buf.opts.cmdheight) as f64
                    - f64::from(u8::from(
                        self.buf.opts.laststatus >= 2
                            || self.buf.opts.laststatus == 1 && self.window_ids().len() > 1,
                    ))
            }
            _ => {}
        }
        let (oh, ow) = g.outer(self.status_height(id));
        let east = c.anchor & ANCHOR_EAST != 0;
        let south = c.anchor & ANCHOR_SOUTH != 0;
        let mut r = row as i64 - if south { oh as i64 } else { 0 };
        let mut cc = col as i64 - if east { ow as i64 } else { 0 };
        let above_ch = if c.zindex < ZINDEX_MESSAGES {
            self.buf.opts.cmdheight as i64
        } else {
            0
        };
        r = r.min(self.term_rows as i64 - oh as i64 - above_ch).max(0);
        if !c.fixed || east {
            cc = cc.min(self.cols as i64 - ow as i64).max(0);
        }
        if let Some(w) = self.window_mut_any(id)
            && let Some(g) = w.float.as_mut()
        {
            (g.row, g.col) = (r, cc);
            // `ui_comp_put_grid`: a hidden float is not put.
            if !c.hide {
                g.comp = (r, cc);
            }
        }
    }

    /// `win_check_anchored_floats` and the like: the floats anchored to the layout are placed again when the layout changed since the last
    /// frame (a split, a close, a resize, 'laststatus').
    pub(super) fn floats_check_anchored(&mut self) {
        let rects = self.win_rects();
        let key = (rects, self.term_rows, self.cols, self.buf.opts.cmdheight);
        if self.float_layout.as_ref() == Some(&key) {
            return;
        }
        self.float_layout = Some(key);
        for id in self.floats.clone() {
            let anchored = self
                .window_by_id(id)
                .is_some_and(|w| match w.config.relative {
                    Rel::Win => !self.is_float(w.config.window),
                    _ => true,
                });
            if anchored
                && let Some(w) = self.window_mut_any(id)
                && let Some(g) = w.float.as_mut()
            {
                g.pos_changed = true;
            }
        }
    }

    /// The floats as the screen shows them, lowest first: by `zindex`, then in the order they were put on the screen (`ui_comp_put_grid`:
    /// a float not on it yet goes on top, the ones a redraw puts there in the order of the window list). A hidden float leaves the screen.
    pub(super) fn float_layers(&mut self) -> Vec<usize> {
        for id in self.floats.clone() {
            let seq = self.float_seq + 1;
            if let Some(w) = self.window_mut_any(id)
                && let Some(g) = w.float.as_mut()
            {
                if w.config.hide {
                    g.layer = 0;
                } else if g.layer == 0 {
                    g.layer = seq;
                    self.float_seq = seq;
                }
            }
        }
        // `ui_comp_grid_cursor_goto`: the grid the cursor is in goes on top of the ones of its `zindex`, and stays there.
        if let Some(g) = self.win.float.as_mut()
            && !self.win.config.hide
            && g.layer != self.float_seq
        {
            self.float_seq += 1;
            g.layer = self.float_seq;
        }
        let mut v: Vec<(i64, u64, usize)> = self
            .floats
            .iter()
            .filter_map(|&id| {
                self.window_by_id(id).and_then(|w| {
                    w.float
                        .filter(|_| !w.config.hide)
                        .map(|g| (w.config.zindex, g.layer, id))
                })
            })
            .collect();
        v.sort_unstable();
        v.into_iter().map(|(_, _, id)| id).collect()
    }

    /// `win_new_float(NULL, false, fconfig)`: a new window made like the current one (`win_init`), first of the floats.
    fn win_new_float(&mut self, fc: WinConfig) -> usize {
        let mut w = self.new_split_window();
        self.copy_loclist_stack(self.win.id, &mut w);
        let id = w.id;
        self.windows.push(w);
        self.floats.insert(0, id);
        if let Some(w) = self.window_mut_any(id) {
            w.float = Some(Geom::default());
            // `win_new_float`: a float has no status line ('statusline' is cleared); a one-row float has no winbar either.
            w.opts.statusline.clear();
            w.status_height = 0;
            if fc.height == 1 {
                w.opts.winbar.clear();
            }
            w.winbar_height = 0;
        }
        self.win_config_float(id, fc);
        id
    }

    /// `win_float_find_preview`: the float of `popup`, the first one from the end of the window list.
    pub(super) fn win_float_find_preview(&self) -> Option<usize> {
        self.floats
            .iter()
            .rev()
            .copied()
            .find(|&id| self.window_by_id(id).is_some_and(|w| w.float_is_info))
    }

    /// `win_float_create_preview`: a hidden float of `style` `minimal` that cannot be focused, at the cursor, with a scratch buffer of its own
    /// (`new_buf`) that is wiped when it is left; entered when `enter`. No autocommands run while it is made.
    pub(super) fn win_float_create_preview(&mut self, enter: bool, new_buf: bool) -> Option<usize> {
        let fc = WinConfig {
            col: self.win.wcol as f64,
            row: self.win.wrow as f64,
            focusable: false,
            noautocmd: true,
            hide: true,
            minimal: true,
            ..WinConfig::default()
        };
        let saved = self.au_event_disable_all();
        let wp = self.win_new_float(fc);
        if new_buf {
            // `nvim_create_buf(false, true)`: not listed, a scratch buffer ('buftype' "nofile"); then 'bufhidden' "wipe".
            let b = self.new_scratch();
            if let Some(buf) = self.buffer_mut(b) {
                buf.listed = false;
                // (rim has no swap file.)
                (buf.opts.buftype, buf.opts.bufhidden) = ("nofile".into(), "wipe".into());
            }
            if self.win_set_buf(wp, b).is_err() {
                self.au_event_restore(saved);
                let _ = self.float_close(wp, false);
                return None;
            }
        }
        self.au_event_restore(saved);
        if let Some(w) = self.window_mut_any(wp) {
            w.float_is_info = true;
            // 'wrap' is default on, 'scrolloff' zero
            (w.opts.wrap, w.opts.scrolloff) = (true, Some(0));
        }
        if enter {
            self.win_enter(wp);
        }
        Some(wp)
    }

    /// `win_set_minimal_style`.
    pub(super) fn win_set_minimal_style(&mut self, id: usize) {
        let Some(w) = self.window_mut_any(id) else {
            return;
        };
        let o = &mut w.opts;
        // (No 'cursorcolumn', 'spell', 'colorcolumn' in rim.)
        (o.number, o.relativenumber, o.cursorline, o.list) = (false, false, false, false);
        // Hide EOB region: use " " fillchar and cleared highlighting
        if super::options::fillchar(&o.fillchars, "eob", '~') != ' ' {
            o.fillchars = if o.fillchars.is_empty() {
                "eob: ".into()
            } else {
                format!("{},eob: ", o.fillchars)
            };
        }
        // signcolumn: use 'auto'
        if !o.fold.signcolumn.starts_with('a') || o.fold.signcolumn.len() >= 8 {
            o.fold.signcolumn = "auto".into();
        }
        // foldcolumn: use '0'
        if !o.fold.column.starts_with('0') {
            o.fold.column = "0".into();
        }
        // Hide EOB region: cleared highlighting
        o.winhighlight = if o.winhighlight.is_empty() {
            "EndOfBuffer:".into()
        } else {
            format!("{},EndOfBuffer:", o.winhighlight)
        };
        // statuscolumn, statusline: cleared
        o.fold.statuscolumn.clear();
        o.statusline.clear();
        self.sync_float_status(id);
    }

    /// `nvim_open_win(buf, enter, config)`.
    fn open_win(&mut self, a: &[Value]) -> Result<i64, String> {
        let Value::Int(bn) = &a[0] else {
            return Err(
                "Wrong type for argument 1 when calling nvim_open_win, expecting Buffer".into(),
            );
        };
        let enter = super::tabpage::api_arg_bool(&a[1], 2, "nvim_open_win")?;
        let o = keydict(&a[2], KEYS).map_err(|m| {
            if m.is_empty() {
                "Wrong type for argument 3 when calling nvim_open_win, expecting Dict(win_config) *"
                    .into()
            } else {
                m
            }
        })?;
        typed(&o)?;
        let o = Keys(o);
        let b = find_buffer(self, *bn)?;
        let mut fc = WinConfig::default();
        self.parse_win_config(
            None,
            &o,
            &mut fc,
            false,
            !(o.has("split") || o.has("vertical")),
        )?;
        if o.has("split") || o.has("vertical") {
            // shortcut: no window of the layout from the API, upgrade when a script needs one.
            return Err("Failed to create window".into());
        }
        if o.has("win") && o.int("win") > 0 {
            self.find_window_by_handle(o.int("win"))?;
        }
        // `block_autocmds()`.
        let saved = fc.noautocmd.then(|| self.au_event_disable_all());
        let r = self.open_float(b, enter, fc);
        if let Some(old) = saved {
            self.au_event_restore(old);
        }
        r
    }

    /// The part of `nvim_open_win` after the config is checked.
    fn open_float(&mut self, b: usize, enter: bool, fc: WinConfig) -> Result<i64, String> {
        if self.buf.locked > 0 {
            return Err("E1159: Cannot open a float when closing the buffer".into());
        }
        let minimal = fc.minimal;
        let noautocmd = fc.noautocmd;
        let wp = self.win_new_float(fc);
        if !noautocmd {
            // `switch_win_noblock`, `WinNew`, `restore_win_noblock`.
            self.with_window(wp, |e| {
                e.au_buf(super::script::auevents::EVENT_WINNEW, e.buf.id)
            });
        }
        let mut alive = self.window_by_id(wp).is_some();
        if alive && enter {
            self.win_enter(wp);
            alive = self.window_by_id(wp).is_some();
        }
        if alive && self.buffer(b).is_some() && self.window_by_id(wp).is_some_and(|w| w.buf != b) {
            // `win_set_buf`: without entering the window, no `WinEnter`/`WinLeave` (`autocmd_no_enter`).
            let noenter = self.win.id != wp && !noautocmd;
            if noenter {
                (self.au_no_enter, self.au_no_leave) = (self.au_no_enter + 1, self.au_no_leave + 1);
            }
            let r = self.win_set_buf(wp, b);
            if noenter {
                (self.au_no_enter, self.au_no_leave) = (self.au_no_enter - 1, self.au_no_leave - 1);
            }
            alive = self.window_by_id(wp).is_some();
            if let Err(m) = r
                && alive
            {
                return Err(m);
            }
        }
        if !alive {
            return Err("Window was closed immediately".into());
        }
        if minimal {
            self.win_set_minimal_style(wp);
        }
        Ok(wp as i64)
    }

    /// `nvim_win_set_config(win, config)` of a float.
    fn win_set_config(&mut self, a: &[Value]) -> Result<(), String> {
        let Value::Int(n) = &a[0] else {
            return Err(
                "Wrong type for argument 1 when calling nvim_win_set_config, expecting Window"
                    .into(),
            );
        };
        let o = keydict(&a[1], KEYS).map_err(|m| if m.is_empty() { "Wrong type for argument 2 when calling nvim_win_set_config, expecting Dict(win_config) *".into() } else { m })?;
        typed(&o)?;
        let o = Keys(o);
        let w = self.find_window_by_handle(*n)?;
        let was_split = !self.is_float(w);
        let old = self
            .window_by_id(w)
            .map(|x| x.config.clone())
            .unwrap_or_default();
        let old_minimal = old.minimal;
        let mut fc = old;
        let to_split = o.str("relative").is_empty()
            && !(o.has("external") && o.bool("external"))
            && (o.has("split") || o.has("vertical") || was_split);
        let will_float =
            (!was_split && !to_split) || !o.str("relative").is_empty() || o.bool("external");
        self.parse_win_config(Some(w), &o, &mut fc, !was_split || to_split, will_float)?;
        if to_split {
            // `win_config_split`: `vertical` alone keeps the side the window is on.
            let old_split = self.win_split_dir(w);
            let split = if o.has("split") {
                o.str("split").to_ascii_lowercase()
            } else if o.has("vertical") {
                let right = old_split == "right" || self.buf.opts.splitright;
                let below = old_split == "below" || self.buf.opts.splitbelow;
                if o.bool("vertical") {
                    if right { "right" } else { "left" }
                } else if below {
                    "below"
                } else {
                    "above"
                }
                .to_string()
            } else {
                old_split.to_string()
            };
            if (o.has("split") || o.has("vertical"))
                && !(was_split && !o.has("win") && split == old_split)
            {
                let parent = if o.int("win") == 0 {
                    Some(self.win.id)
                } else {
                    self.find_window_by_handle(o.int("win")).ok()
                };
                if parent.is_some_and(|p| self.is_float(p)) {
                    return Err("Cannot split a floating window".into());
                }
                // shortcut: a window is not moved into the layout or around it by the API, upgrade when a script needs it.
                return Err(format!("Failed to move window {w} into split"));
            }
            // `resize`: only the size changes.
            // `win_setwidth_win`, `win_setheight_win`: as with the window current (the current one may be a float, outside the layout).
            if o.has("width") {
                self.with_window(w, |e| e.win_set_size(w, true, fc.width.max(0) as usize));
            }
            if o.has("height") {
                self.with_window(w, |e| e.win_set_size(w, false, fc.height.max(0) as usize));
            }
            let minimal = fc.minimal;
            if let Some(x) = self.window_mut_any(w) {
                x.config = fc;
            }
            if minimal && !old_minimal {
                self.win_set_minimal_style(w);
            }
            return Ok(());
        }
        if o.has("win")
            && let Some(x) = self.window_by_id(w)
            && x.float.is_some()
        {
            self.find_window_by_handle(fc.window as i64)?;
        }
        if was_split {
            // `win_new_float(wp)`: a window of the layout becomes a float.
            if self.window_ids().len() == 1 {
                return Err("Cannot change last window into float".into());
            }
            let before = self.win_rects();
            self.frame_remove(w);
            self.layout_changed(&before, true);
            self.floats.insert(0, w);
            if let Some(x) = self.window_mut_any(w) {
                x.float = Some(Geom::default());
            }
        }
        let minimal = fc.minimal;
        self.win_config_float(w, fc);
        if minimal && !old_minimal {
            self.win_set_minimal_style(w);
        }
        Ok(())
    }

    /// `nvim_win_get_config(win)`.
    fn win_get_config(&mut self, a: &[Value]) -> Result<Value, String> {
        let Value::Int(n) = &a[0] else {
            return Err(
                "Wrong type for argument 1 when calling nvim_win_get_config, expecting Window"
                    .into(),
            );
        };
        let id = self.find_window_by_handle(*n)?;
        let w = self.window_by_id(id).expect("a window");
        let (c, float) = (w.config.clone(), w.float);
        let mut d = DictMap::new();
        let b = |x: bool| Value::Bool(x);
        d.insert("focusable".into(), b(c.focusable));
        d.insert("external".into(), b(c.external));
        d.insert("hide".into(), b(c.hide));
        d.insert("mouse".into(), b(c.mouse));
        d.insert(
            "style".into(),
            Value::Str(if c.minimal { "minimal" } else { "" }.into()),
        );
        if float.is_some() {
            d.insert("width".into(), Value::Int(c.width));
            d.insert("height".into(), Value::Int(c.height));
            if c.relative == Rel::Win {
                d.insert("win".into(), Value::Int(c.window as i64));
                if c.bufpos.0 >= 0 {
                    d.insert(
                        "bufpos".into(),
                        Value::list(vec![Value::Int(c.bufpos.0), Value::Int(c.bufpos.1)]),
                    );
                }
            }
            d.insert(
                "anchor".into(),
                Value::Str(ANCHOR_NAMES[c.anchor as usize].into()),
            );
            d.insert("row".into(), Value::Float(c.row));
            d.insert("col".into(), Value::Float(c.col));
            d.insert("zindex".into(), Value::Int(c.zindex));
            if c.border {
                let border: Vec<Value> = (0..8)
                    .map(|i| {
                        let s = Value::Str(c.border_chars[i].as_str().into());
                        match self
                            .hl_groups
                            .group_name(c.border_hl[i] as i64)
                            .filter(|n| c.border_hl[i] > 0 && !n.is_empty())
                        {
                            Some(name) => Value::list(vec![s, Value::Str(name.into())]),
                            None => s,
                        }
                    })
                    .collect();
                d.insert("border".into(), Value::list(border));
                for (k, chunks, pos) in [
                    ("title", &c.title, c.title_pos),
                    ("footer", &c.footer, c.footer_pos),
                ] {
                    if let Some(ch) = chunks {
                        d.insert(k.into(), self.virt_text_array(ch, true));
                        d.insert(
                            format!("{k}_pos").as_str().into(),
                            Value::Str(ALIGN_NAMES[pos as usize].into()),
                        );
                    }
                }
            } else {
                d.insert("border".into(), Value::Str("none".into()));
            }
        } else {
            let (w, h) =
                self.with_window(id, |e| (e.win.text_w.min(e.cols) + e.gutter(), e.win.rows));
            let (rw, rh) = self
                .win_rects()
                .into_iter()
                .find(|(x, _)| *x == id)
                .map_or((w, h), |(_, r)| (r.w, r.h.saturating_sub(1).max(1)));
            d.insert("width".into(), Value::Int(rw as i64));
            d.insert("height".into(), Value::Int(rh as i64));
            d.insert("split".into(), Value::Str(self.win_split_dir(id).into()));
        }
        d.insert(
            "relative".into(),
            Value::Str(
                if float.is_some() {
                    REL_NAMES[c.relative as usize]
                } else {
                    ""
                }
                .into(),
            ),
        );
        if let Some(off) = c.cmdline_offset {
            d.insert("_cmdline_offset".into(), Value::Int(off));
        }
        // `api_keydict_to_dict` walks `win_config_table` (the generated order of the keyset), not the `PUT_KEY_X` order.
        const TABLE: [&str; 24] = [
            "col",
            "row",
            "win",
            "hide",
            "width",
            "split",
            "title",
            "mouse",
            "fixed",
            "style",
            "anchor",
            "bufpos",
            "height",
            "zindex",
            "footer",
            "border",
            "external",
            "relative",
            "vertical",
            "focusable",
            "noautocmd",
            "title_pos",
            "footer_pos",
            "_cmdline_offset",
        ];
        d.sort_by_cached_key(|k, _| TABLE.iter().position(|t| **t == **k));
        Ok(Value::dict(d))
    }

    /// `win_split_dir`: where window `id` is from the window before it in its frame.
    fn win_split_dir(&self, id: usize) -> &'static str {
        match self.split.split_dir_of(id) {
            Some((true, next)) => {
                if next {
                    "left"
                } else {
                    "right"
                }
            }
            Some((false, next)) => {
                if next {
                    "above"
                } else {
                    "below"
                }
            }
            None => "left",
        }
    }

    /// `win_close` of a float: `WinLeave` (and `BufLeave`) when it is the current one, `WinClosed`, its buffer left, and the window
    /// `win_float_find_altwin` names becomes current.
    pub(super) fn float_close(&mut self, id: usize, free_buf: bool) -> Result<(), String> {
        use super::script::auevents::{EVENT_BUFLEAVE, EVENT_WINLEAVE};
        if self.aucmd_win == Some(id) {
            return Err(super::windows::E813.into());
        }
        let was_cur = id == self.win.id;
        if was_cur {
            let alt = self.float_altwin(id);
            let buf = self.buf.id;
            if self.window_by_id(alt).is_some_and(|w| w.buf != buf) {
                self.au_buf(EVENT_BUFLEAVE, buf);
                if self.window_by_id(id).is_none() {
                    return Err(String::new());
                }
            }
            self.au_buf(EVENT_WINLEAVE, self.buf.id);
            if self.window_by_id(id).is_none() {
                return Err(String::new());
            }
        }
        if !self.trigger_winclosed(id) {
            return Ok(());
        }
        let Some(w) = self.window_by_id(id) else {
            return Ok(());
        };
        let (buf, opts, lnum, col) = (
            w.buf,
            w.opts.clone(),
            if w.line == 0 { 0 } else { w.line + 1 },
            w.col,
        );
        if was_cur {
            if self.buf_nwindows() == 1 {
                self.buf_win_leave(buf, free_buf.then_some(super::bufdel::BufAction::Unload));
                if self.window_by_id(id).is_none() {
                    return Ok(());
                }
            }
        } else if !self.shown_in_a_window_but(buf, id) {
            self.au.left = Some(buf);
        }
        self.save_winopts(buf, id, opts, (lnum, col));
        if self.win.id == id {
            let alt = self.float_altwin(id);
            let alt = self.next_not_preview_float(alt, id);
            self.park_and_take(alt);
        }
        let gone_alist = self
            .windows
            .iter()
            .find(|w| w.id == id)
            .map_or(0, |w| w.alist);
        // `win_free`: `qf_free_all(wp)`.
        self.qf_free_all(Some(id));
        self.windows.retain(|w| w.id != id);
        self.floats.retain(|&f| f != id);
        self.alist_unlink_check(gone_alist);
        self.free_window(id);
        if was_cur {
            self.update_cwd(true);
        }
        if self.prevwin == Some(id) {
            self.prevwin = None;
        }
        self.unload_if_unused(buf, free_buf);
        if was_cur {
            self.enter_window_events(buf);
        }
        Ok(())
    }

    /// `win_float_find_altwin(win, NULL)`: the previous window when it can be gone to, else the first one.
    fn float_altwin(&self, win: usize) -> usize {
        match self.prevwin.and_then(|p| self.window_by_id(p)) {
            Some(w) if w.id != win && w.config.focusable && !w.config.hide => w.id,
            _ => self.window_ids()[0],
        }
    }

    /// `win_close`: the window the cursor goes to is not the preview window, nor a float that cannot be gone to, when another one is
    /// there (the next one in the list).
    fn next_not_preview_float(&self, wp: usize, gone: usize) -> usize {
        let bad = |id: usize| {
            self.window_by_id(id).is_some_and(|w| {
                w.opts.previewwindow || w.float.is_some() && (w.config.hide || !w.config.focusable)
            })
        };
        if !self.window_by_id(wp).is_some_and(|w| w.opts.previewwindow) {
            return wp;
        }
        let ids: Vec<usize> = self.win_list().into_iter().filter(|&i| i != gone).collect();
        let k = ids.iter().position(|&i| i == wp).unwrap_or(0);
        (1..ids.len())
            .map(|j| ids[(k + j) % ids.len()])
            .find(|&id| !bad(id))
            .unwrap_or(wp)
    }
}

/// `nvim_open_win({buf}, {enter}, {config})`.
pub(in crate::editor) fn f_nvim_open_win(e: &mut Editor, a: &[Value]) -> Value {
    match e.open_win(a) {
        Ok(id) => Value::Int(id),
        Err(m) => api_err(e, m),
    }
}

/// `nvim_win_set_config({win}, {config})`.
pub(in crate::editor) fn f_nvim_win_set_config(e: &mut Editor, a: &[Value]) -> Value {
    match e.win_set_config(a) {
        Ok(()) => Value::None,
        Err(m) => api_err(e, m),
    }
}

/// `nvim_win_get_config({win})`.
pub(in crate::editor) fn f_nvim_win_get_config(e: &mut Editor, a: &[Value]) -> Value {
    match e.win_get_config(a) {
        Ok(v) => v,
        Err(m) => api_err(e, m),
    }
}

/// `nvim_win_get_height({win})`: `w_height`, the text and the window bar (without the status row).
pub(in crate::editor) fn f_nvim_win_get_height(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Int(n) = &a[0] else {
        return api_err(
            e,
            "Wrong type for argument 1 when calling nvim_win_get_height, expecting Window",
        );
    };
    let id = match e.find_window_by_handle(*n) {
        Ok(id) => id,
        Err(m) => return api_err(e, m),
    };
    let h = e.window_by_id(id).map_or(0, |w| w.rows) + e.above_of(id).max(0) as usize;
    Value::Int(h as i64)
}

/// `nvim_win_text_height({window}, {opts})`: the rows a range of text takes in a window (`win_text_height` of `plines.c`).
pub(in crate::editor) fn f_nvim_win_text_height(e: &mut Editor, a: &[Value]) -> Value {
    const F: &str = "nvim_win_text_height";
    let r = (|| -> Result<Value, String> {
        let Value::Int(n) = &a[0] else {
            return Err(format!(
                "Wrong type for argument 1 when calling {F}, expecting Window"
            ));
        };
        let o = keydict(
            &a[1],
            &[
                "start_row",
                "end_row",
                "start_vcol",
                "end_vcol",
                "max_height",
            ],
        )
        .map_err(|m| {
            if m.is_empty() {
                format!(
                    "Wrong type for argument 2 when calling {F}, expecting Dict(win_text_height) *"
                )
            } else {
                m
            }
        })?;
        let mut keys: [Option<i64>; 5] = [None; 5];
        for (k, v) in &o {
            let Value::Int(x) = v else {
                return Err(format!(
                    "Invalid '{k}': expected Integer, got {}",
                    api_type(v)
                ));
            };
            let at = [
                "start_row",
                "end_row",
                "start_vcol",
                "end_vcol",
                "max_height",
            ]
            .iter()
            .position(|n| n == k)
            .expect("a key of the keydict");
            keys[at] = Some(*x);
        }
        let [start_row, end_row, start_vcol, end_vcol, max_height] = keys;
        let id = e.find_window_by_handle(*n)?;
        e.with_window(id, |e| -> Result<Value, String> {
            let line_count = e.line_count() as i64;
            let mut oob = false;
            // `normalize_index`: a negative index counts from the bottom, out of bounds is clamped.
            let mut norm = |i: i64| {
                let i = if i < 0 { line_count + i } else { i };
                if i > line_count - 1 {
                    oob = true;
                    line_count
                } else if i < 0 {
                    oob = true;
                    1
                } else {
                    i + 1
                }
            };
            let start_lnum = start_row.map_or(1, &mut norm);
            let mut end_lnum = end_row.map_or(line_count, &mut norm);
            if oob {
                return Err("Line index out of bounds".into());
            }
            if start_lnum > end_lnum {
                return Err("'start_row' is higher than 'end_row'".into());
            }
            const MAXCOL: i64 = 0x7fff_ffff;
            let mut svcol = -1;
            if let Some(v) = start_vcol {
                if start_row.is_none() {
                    return Err("'start_vcol' specified without 'start_row'".into());
                }
                if !(0..=MAXCOL).contains(&v) {
                    return Err("Invalid 'start_vcol': out of range".into());
                }
                svcol = v;
            }
            let mut evcol = -1;
            if let Some(v) = end_vcol {
                if end_row.is_none() {
                    return Err("'end_vcol' specified without 'end_row'".into());
                }
                if !(0..=MAXCOL).contains(&v) {
                    return Err("Invalid 'end_vcol': out of range".into());
                }
                evcol = v;
            }
            let mut max = i64::MAX;
            if let Some(m) = max_height {
                if m <= 0 {
                    return Err("Invalid 'max_height': out of range".into());
                }
                max = m;
            }
            if start_lnum == end_lnum && svcol >= 0 && evcol >= 0 && svcol > evcol {
                return Err("'start_vcol' is higher than 'end_vcol'".into());
            }
            let mut fill = 0;
            let mut all =
                e.win_text_height(start_lnum, svcol, &mut end_lnum, &mut evcol, &mut fill, max);
            if end_row.is_none() {
                let end_fill = e.win_fill(line_count as isize + 1) as i64;
                fill += end_fill;
                all += end_fill;
            }
            let mut d = DictMap::new();
            d.insert("all".into(), Value::Int(all));
            d.insert("fill".into(), Value::Int(fill));
            d.insert("end_row".into(), Value::Int(end_lnum - 1));
            d.insert("end_vcol".into(), Value::Int(evcol));
            Ok(Value::dict(d))
        })
    })();
    r.unwrap_or_else(|m| api_err(e, m))
}

/// `nvim_win_close({win}, {force})`: `ex_win_close`.
pub(in crate::editor) fn f_nvim_win_close(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Int(n) = &a[0] else {
        return api_err(
            e,
            "Wrong type for argument 1 when calling nvim_win_close, expecting Window",
        );
    };
    let force = match super::tabpage::api_arg_bool(&a[1], 2, "nvim_win_close") {
        Ok(b) => b,
        Err(m) => return api_err(e, m),
    };
    let id = match e.find_window_by_handle(*n) {
        Ok(id) => id,
        Err(m) => return api_err(e, m),
    };
    let ((), m) = e.api_try(|e| {
        if let Err(m) = e.ex_win_close(force, id) {
            e.error(m);
        }
    });
    m.map_or(Value::None, |m| api_err(e, m))
}

/// `nvim_win_hide({win})`: `win_close(w, false, false)`.
pub(in crate::editor) fn f_nvim_win_hide(e: &mut Editor, a: &[Value]) -> Value {
    let Value::Int(n) = &a[0] else {
        return api_err(
            e,
            "Wrong type for argument 1 when calling nvim_win_hide, expecting Window",
        );
    };
    let id = match e.find_window_by_handle(*n) {
        Ok(id) => id,
        Err(m) => return api_err(e, m),
    };
    let ((), m) = e.api_try(|e| {
        if e.aucmd_win == Some(id) {
            e.error(super::windows::E813);
        } else if let Err(m) = e.win_close(id, false)
            && !m.is_empty()
        {
            e.error(m);
        }
    });
    m.map_or(Value::None, |m| api_err(e, m))
}

impl Editor {
    /// `TRY_WRAP`: the first error message `f` gives, not shown: the error of the API call (with `Vim:` before it).
    pub(super) fn api_try<R>(&mut self, f: impl FnOnce(&mut Self) -> R) -> (R, Option<String>) {
        let outer = self.api_try.replace(None);
        let r = f(self);
        let m = std::mem::replace(&mut self.api_try, outer).flatten();
        (r, m.map(|m| format!("Vim:{m}")))
    }

    /// `win_set_buf`: window `wp` shows buffer `b` (`do_buffer(DOBUF_GOTO)` with the window current, no redraw).
    pub(super) fn win_set_buf(&mut self, wp: usize, b: usize) -> Result<(), String> {
        let tab = self.tab_of_win(wp).unwrap_or(self.cur_tab);
        // `nvim_win_set_buf`: 'autochdir' is off while the buffer is set in another window.
        let save_acd = self.acd_off;
        self.acd_off |= wp != self.win.id;
        let (ok, m) = self.api_try(|e| {
            e.with_tab_window(tab, wp, |e| {
                let ok = e.do_buffer_goto(
                    false,
                    super::buffers::BufStart::First,
                    true,
                    b as i64,
                    false,
                );
                e.validate_cursor();
                ok
            })
        });
        self.acd_off = save_acd;
        if let Some(m) = m {
            return Err(m);
        }
        if ok {
            Ok(())
        } else {
            Err(format!("Failed to switch to buffer {b}"))
        }
    }

    /// `win_float_remove` (`:fclose`): the floats, the highest first, close until `count` did (all of them with `bang`); a hidden or a
    /// 'winpinned' one stays.
    pub(super) fn win_float_remove(&mut self, bang: bool, count: usize) -> Result<(), String> {
        let mut wins: Vec<(usize, i64)> = self
            .floats
            .iter()
            .rev()
            .filter_map(|&id| {
                self.window_by_id(id)
                    .filter(|w| !w.config.hide && !w.opts.winpinned)
                    .map(|w| (id, w.config.zindex))
            })
            .collect();
        wins.sort_by_key(|&(_, z)| std::cmp::Reverse(z));
        let mut count = count;
        for (id, _) in wins {
            if self.win_list().contains(&id) {
                self.win_close(id, false)?;
            }
            if !bang {
                count = count.saturating_sub(1);
                if count == 0 {
                    break;
                }
            }
        }
        Ok(())
    }
}
