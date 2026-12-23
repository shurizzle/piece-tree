//! The 'statusline' format: `build_stl_str_hl` and `check_stl_option` of Neovim (`statusline.c`, `optionstr.c`), used for the
//! 'statuscolumn' of a window (`build_statuscol_str`, `draw_statuscol` of `drawline.c`) and by `nvim_eval_statusline()`.
//!
//! The text is built in a byte buffer, as in C, and the items keep the offset they start at; the groups, the separators and the
//! truncation work on it the same way.

// The items are indexed while `out` and the other items are changed, as the C code does: iterators would not borrow.
#![allow(clippy::needless_range_loop)]

use super::{Editor, Mode, graphemes, sign::RowSigns};

/// `MAXPATHL`: the size of the buffer a format is built in.
const OUTLEN: usize = 4096;
/// `MAX_STCWIDTH`: `MAX_NUMBERWIDTH + SIGN_SHOW_MAX * SIGN_WIDTH + 9`.
pub(super) const MAX_STCWIDTH: usize = 20 + 9 * 2 + 9;
/// `MAX_STL_EVAL_DEPTH`.
const MAX_EVAL_DEPTH: usize = 100;
/// `STL_ALL`.
const STL_ALL: &str = "fFtcvVlLnkoObBrRhHyYwWmMqpPaNSCs{=<*#$TX@";

/// `check_stl_option`: the message when a format is not valid.
pub(super) fn check_stl_option(s: &str) -> Option<String> {
    let b = s.as_bytes();
    let (mut i, mut groupdepth) = (0, 0i32);
    let at = |i: usize| b.get(i).copied().unwrap_or(0);
    let illegal = |c: u8| {
        Some(format!(
            "E539: Illegal character <{}>",
            graphemes::transchar(c as char).unwrap_or_else(|| (c as char).to_string())
        ))
    };
    while at(i) != 0 {
        while at(i) != 0 && at(i) != b'%' {
            i += 1;
        }
        if at(i) == 0 {
            break;
        }
        i += 1;
        if matches!(at(i), b'%' | b'<' | b'=') {
            i += 1;
            continue;
        }
        if at(i) == b')' {
            i += 1;
            groupdepth -= 1;
            if groupdepth < 0 {
                break;
            }
            continue;
        }
        if at(i) == b'-' {
            i += 1;
        }
        while at(i).is_ascii_digit() {
            i += 1;
        }
        if at(i) == b'*' {
            continue;
        }
        if at(i) == b'.' {
            i += 1;
            while at(i) != 0 && at(i).is_ascii_digit() {
                i += 1;
            }
        }
        if at(i) == b'(' {
            groupdepth += 1;
            continue;
        }
        if at(i) == 0 || !STL_ALL.as_bytes().contains(&at(i)) {
            return illegal(at(i));
        }
        if at(i) == b'{' {
            i += 1;
            let reevaluate = at(i) == b'%';
            if reevaluate {
                i += 1;
                if at(i) == b'}' {
                    return illegal(b'}');
                }
            }
            while (at(i) != b'}' || (reevaluate && b[i - 1] != b'%')) && at(i) != 0 {
                i += 1;
            }
            if at(i) != b'}' {
                return Some("E540: Unclosed expression sequence".into());
            }
        }
    }
    if groupdepth != 0 {
        return Some("E542: Unbalanced groups".into());
    }
    None
}

#[derive(Clone, Copy, PartialEq, Debug)]
enum Kind {
    Normal,
    NormalEmpty,
    Group,
    Separate,
    Highlight,
    HighlightCombining,
    /// `%#(`: `minwid` is the index of the highlight in effect at the start of the scope, -1 for none.
    HighlightScope,
    HighlightSign,
    HighlightFold,
    TabPage,
    ClickFunc,
    Trunc,
    /// Where the result of a `%{%...%}` was put back into the format.
    Expression,
    /// A `%=` or `%<` of a group that ended: the groups around it and the top level do not use it.
    Disabled,
}

#[derive(Clone, Debug)]
struct Item {
    start: usize,
    cmd: Option<String>,
    minwid: i32,
    maxwid: i32,
    kind: Kind,
}

impl Default for Item {
    fn default() -> Self {
        Item {
            start: 0,
            cmd: None,
            minwid: 0,
            maxwid: 0,
            kind: Kind::Normal,
        }
    }
}

/// `stl_hlrec_t`: where a highlight starts. `userhl` is 0 for none, 1 to 9 for `User1` to `User9`, below 0 the number of a group
/// (negated); `item` the flag the highlight belongs to for 'statuscolumn' (`C` fold, `s` sign, `$` combining, 0 else).
#[derive(Clone, Copy, Debug)]
pub(super) struct HlRec {
    pub start: usize,
    pub userhl: i32,
    pub item: u8,
}

/// `StlClickDefinition`.
#[derive(Clone, Debug, Default, PartialEq)]
pub(super) struct ClickDef {
    /// 0: ignored, 1: switch to a tab, 2: close a tab, 3: run a function.
    pub kind: u8,
    pub tabnr: i32,
    pub func: Option<String>,
}

/// `StlClickRecord`.
#[derive(Clone, Debug)]
pub(super) struct ClickRec {
    pub start: usize,
    pub def: ClickDef,
}

/// `statuscol_T`: what the format of a 'statuscolumn' is built for.
pub(super) struct StatusCol {
    /// The width of the column.
    pub width: usize,
    /// `sign_cul_id`: the `culhl` group of the first sign when the line has the cursor line highlight, else 0.
    pub sign_cul_id: usize,
    /// The signs of the line (`sattrs`).
    pub signs: Option<RowSigns>,
    /// `compute_foldcolumn`: the width of the fold column.
    pub fdc: usize,
    /// The cells of the fold column for the line, worked out by the caller (`fill_foldcolumn`).
    pub fold_cells: String,
}

#[cfg(test)]
thread_local! {
    /// Status lines drawn again from the last time, counted by the tests.
    pub(super) static STL_REUSED: std::cell::Cell<usize> = const { std::cell::Cell::new(0) };
}

/// What the status line of a window shows, with what it was made from (`StlCache::matches` asks the editor if any of it changed, without
/// copying anything).
pub(super) struct StlCache {
    fmt: String,
    local: bool,
    winbar: bool,
    maxwidth: usize,
    active: bool,
    win: usize,
    buf: usize,
    changedtick: u64,
    dirty: bool,
    path: Option<std::path::PathBuf>,
    sfname: Option<String>,
    lines: usize,
    cursor: (usize, usize),
    top: usize,
    botline: isize,
    mode: (u8, bool),
    pending: String,
    recording: Option<char>,
    buf_opts: super::options::Options,
    win_opts: super::options::WinOpts,
    global_opts: super::options::Options,
    generation: u64,
    env: super::highlight::Env,
    anchor: Option<(usize, usize)>,
    pub spans: Vec<super::render::Span>,
}

/// The mode as the status line can tell it apart: its kind, and whether Insert replaces.
fn mode_key(e: &Editor) -> (u8, bool) {
    use super::{Mode, VKind};
    let kind = match &e.mode {
        Mode::Normal => 0,
        Mode::Insert => 1,
        Mode::Visual(VKind::Char) => 2,
        Mode::Visual(VKind::Line) => 3,
        Mode::Visual(VKind::Block) => 4,
        Mode::Command(_) => 5,
        Mode::Search(_) => 6,
        Mode::Expr(_) => 7,
        Mode::Confirm => 8,
    };
    (kind, e.replacing.is_some())
}

/// The other end of the Visual selection, which Neovim's `show_cursor_info_later` compares too (`w_stl_visual_*`): it changes with the
/// cursor and the mode but for a selection started again elsewhere.
fn visual_anchor(e: &Editor) -> Option<(usize, usize)> {
    matches!(e.mode, super::Mode::Visual(_)).then_some(e.anchor)
}

impl StlCache {
    fn new(
        e: &Editor,
        maxwidth: usize,
        active: bool,
        spans: Vec<super::render::Span>,
        winbar: bool,
    ) -> StlCache {
        let (fmt, opt) = if winbar {
            e.winbar_format()
        } else {
            e.statusline_format()
        };
        StlCache {
            fmt,
            local: matches!(
                opt,
                StlOpt::Statusline { local: true } | StlOpt::Winbar { local: true }
            ),
            winbar,
            maxwidth,
            active,
            win: e.win.id,
            buf: e.buf.id,
            changedtick: e.buf.changedtick,
            dirty: e.buf.is_dirty(),
            path: e.buf.path.clone(),
            sfname: e.buf.sfname.clone(),
            lines: e.line_count(),
            cursor: (e.win.line, e.win.col),
            top: e.win.top,
            botline: e.win.view.botline,
            mode: mode_key(e),
            pending: e.showcmd_text(),
            recording: e.recording,
            buf_opts: e.buf.opts.clone(),
            win_opts: e.win.opts.clone(),
            global_opts: e.global_opts.clone(),
            generation: e.hl_groups.generation(),
            env: e.buf.opts.env(),
            anchor: visual_anchor(e),
            spans,
        }
    }

    fn matches(&mut self, e: &Editor, maxwidth: usize, active: bool) -> bool {
        // The height and 'scroll' the options keep are the scratch of whichever window of the buffer was looked at last: not what a status line
        // shows, and different at each look.
        (self.buf_opts.win_height, self.buf_opts.scroll) =
            (e.buf.opts.win_height, e.buf.opts.scroll);
        let local = if self.winbar {
            !e.win.opts.winbar.is_empty()
        } else {
            !e.win.opts.statusline.is_empty()
        };
        let fmt = if self.winbar {
            if local {
                &e.win.opts.winbar
            } else {
                &e.global_opts.winbar
            }
        } else if local {
            &e.win.opts.statusline
        } else {
            &e.global_opts.statusline
        };
        self.maxwidth == maxwidth
            && self.active == active
            && self.win == e.win.id
            && self.buf == e.buf.id
            && self.changedtick == e.buf.changedtick
            && self.anchor == visual_anchor(e)
            && self.local == local
            && self.fmt == *fmt
            && self.cursor == (e.win.line, e.win.col)
            && self.top == e.win.top
            && self.botline == e.win.view.botline
            && self.mode == mode_key(e)
            && self.lines == e.line_count()
            && self.recording == e.recording
            && self.generation == e.hl_groups.generation()
            && self.dirty == e.buf.is_dirty()
            && self.path == e.buf.path
            && self.sfname == e.buf.sfname
            && self.pending == e.showcmd_text()
            && self.env == e.buf.opts.env()
            && self.buf_opts == e.buf.opts
            && self.win_opts == e.win.opts
            && self.global_opts == e.global_opts
    }
}

/// The result of `build_stl_str_hl`.
pub(super) struct StlOut {
    pub text: String,
    pub width: usize,
    pub hl: Vec<HlRec>,
    pub clicks: Vec<ClickRec>,
}

/// What an option that holds a format is, for the error that makes it go back to its default.
#[derive(Clone, Copy, PartialEq)]
pub(super) enum StlOpt {
    StatusColumn,
    /// 'statusline'; `local` when the window's own value is the one being built (an error then clears that one).
    Statusline {
        local: bool,
    },
    Rulerformat,
    /// 'tabline'.
    Tabline,
    /// 'winbar'; `local` when the window's own value is the one being built.
    Winbar {
        local: bool,
    },
    /// `nvim_eval_statusline()`: no option (`kOptInvalid`).
    None,
}

/// Cells of a cluster (`ptr2cells`): `^A` and `<80>` take what they show.
fn cluster_cells(g: &str) -> usize {
    if g.starts_with('\t') {
        // A Tab is not printable for `ptr2cells`: it takes the two cells of `^I`.
        return 2;
    }
    match g.chars().next().and_then(graphemes::transchar) {
        Some(t) => t.chars().count(),
        None => graphemes::width(g, 1),
    }
}

/// `vim_strsize` of bytes.
fn cells_of(b: &[u8]) -> usize {
    let s = String::from_utf8_lossy(b);
    graphemes::iter(&s).map(cluster_cells).sum()
}

pub(super) fn cells_of_pub(b: &[u8]) -> usize {
    cells_of(b)
}

/// The cells and the bytes of the cluster at the start of `b` (`ptr2cells`, `utfc_ptr2len`).
fn first_cluster(b: &[u8]) -> (usize, usize) {
    if b.is_empty() {
        return (0, 1);
    }
    let end = (0..b.len().min(64) + 1)
        .rev()
        .find(|&n| std::str::from_utf8(&b[..n]).is_ok())
        .unwrap_or(0);
    let s = std::str::from_utf8(&b[..end]).unwrap_or("");
    match graphemes::iter(s).next() {
        Some(g) => (cluster_cells(g), g.len()),
        None => (1, 1),
    }
}

/// `%*d`, `%0*d` and `%*X` with the width as an argument (a negative one aligns to the left).
fn fmt_num(num: i64, width: i32, zero: bool, hex: bool) -> String {
    let digits = if hex {
        format!("{num:X}")
    } else {
        num.to_string()
    };
    let w = width.unsigned_abs() as usize;
    if digits.len() >= w {
        digits
    } else if width < 0 {
        format!("{digits:<w$}")
    } else if zero {
        format!("{digits:0>w$}")
    } else {
        format!("{digits:>w$}")
    }
}

/// The Lua items of the default 'statusline' as Vimscript, rim having no Lua; any other expression as it is.
pub(super) fn lua_item(expr: &str) -> &str {
    match expr.trim() {
        // `vim._core.util.remote_host()`: the host name in an SSH session, on the bottom-left (or global) status line.
        "v:lua.require('vim._core.util').remote_host()" => {
            "exists('$SSH_CONNECTION') && (&laststatus == 3 || (winnr('j') == winnr() && winnr('h') == winnr())) ? hostname() : ''"
        }
        // `term_exitcode()` reads a terminal buffer, `vim.ui` and `vim.diagnostic` are not loaded: all empty.
        "v:lua.require('vim._core.util').term_exitcode()"
        | "luaeval('(package.loaded[''vim.ui''] and vim.api.nvim_get_current_win() == tonumber(vim.g.actual_curwin or -1) and vim.ui.progress_status()) or '''' ')"
        | "luaeval('(package.loaded[''vim.diagnostic''] and next(vim.diagnostic.count(0)) and vim.diagnostic.status() .. '' '') or '''' ')" => {
            "''"
        }
        _ => expr,
    }
}

/// `StlPadding`: where `stl_expand` puts the fill when there is no `%=`.
#[derive(Clone, Copy, PartialEq)]
enum Padding {
    None,
    Left,
    Right,
}

/// `stl_truncate`: cuts `out[start_p..]` (`width` cells, over `maxwid`) at its first `%<` among `items[startitem..curitem]`, else at
/// its first item, else at its start; when that is not enough the end goes and a `>` ends it. Fills up to `minwid` after.
#[allow(clippy::too_many_arguments)]
fn stl_truncate(
    width: &mut i64,
    minwid: i64,
    maxwid: i64,
    fill: &[u8],
    items: &mut [Item],
    startitem: usize,
    curitem: &mut usize,
    start_p: usize,
    out: &mut Vec<u8>,
) {
    let minwid = minwid.min(maxwid);
    let mut item_idx = startitem;
    let mut trunc_p = start_p;
    if startitem != *curitem {
        trunc_p = items[startitem].start;
        if let Some(i) = (startitem..*curitem).find(|&i| items[i].kind == Kind::Trunc) {
            trunc_p = items[i].start;
            item_idx = i;
        }
    }
    if *width - cells_of(&out[trunc_p.min(out.len())..]) as i64 >= maxwid {
        // The truncation point is past what fits: the end goes.
        trunc_p = start_p;
        *width = 0;
        while trunc_p < out.len() {
            let (c, n) = first_cluster(&out[trunc_p..]);
            if *width + c as i64 >= maxwid {
                break;
            }
            *width += c as i64;
            trunc_p += n;
        }
        if let Some(i) = (startitem..*curitem).find(|&i| items[i].start > trunc_p) {
            *curitem = i;
        }
        out.truncate(trunc_p);
        out.push(b'>');
    } else {
        let mut trunc_len = 0usize;
        while *width >= maxwid && trunc_p + trunc_len < out.len() {
            let (c, n) = first_cluster(&out[trunc_p + trunc_len..]);
            *width -= c as i64;
            trunc_len += n;
        }
        let trunc_end = trunc_p + trunc_len;
        out.splice(trunc_p..trunc_end, *b"<");
        // The `<` is not counted in what the items move back.
        let item_offset = trunc_len.saturating_sub(1);
        for it in &mut items[item_idx..*curitem] {
            if it.start >= trunc_end {
                it.start -= item_offset;
            } else {
                it.start = trunc_p;
            }
        }
    }
    // Fill up for half a double-wide character.
    loop {
        *width += 1;
        if *width >= minwid {
            break;
        }
        out.extend(fill);
    }
}

/// `stl_expand`: widens `out[start_p..]` to `target` cells at the `%=` among `items[startitem..curitem]` (evenly, the last one taking
/// the rest), else by `padding`; no more than `remaining` bytes are added.
#[allow(clippy::too_many_arguments)]
fn stl_expand(
    width: &mut i64,
    target: i64,
    padding: Padding,
    remaining: usize,
    fill: &[u8],
    items: &mut [Item],
    startitem: usize,
    curitem: usize,
    start_p: usize,
    out: &mut Vec<u8>,
) {
    let added_cells = (target - *width)
        .min((remaining / fill.len()) as i64)
        .max(0) as usize;
    let added_bytes = added_cells * fill.len();
    let mut num_separators = items[startitem..curitem]
        .iter()
        .filter(|it| it.kind == Kind::Separate)
        .count();
    if let Some(standard_spaces) = added_cells.checked_div(num_separators) {
        let final_spaces = added_cells - standard_spaces * (num_separators - 1);
        let mut cumulated = 0usize;
        for it in &mut items[startitem..curitem] {
            it.start += cumulated;
            if it.kind == Kind::Separate {
                num_separators -= 1;
                let cells = if num_separators > 0 {
                    standard_spaces
                } else {
                    final_spaces
                };
                cumulated += cells * fill.len();
                out.splice(it.start..it.start, fill.repeat(cells));
            }
        }
        *width += added_cells as i64;
    } else if padding == Padding::Right {
        // (`width` is not counted up here, nor on the left, as in Neovim: no caller reads it after.)
        out.extend(fill.repeat(added_cells));
    } else if padding == Padding::Left {
        out.splice(start_p..start_p, fill.repeat(added_cells));
        for it in &mut items[startitem..curitem] {
            it.start += added_bytes;
        }
    }
}

impl Editor {
    /// `number_width` with a 'statuscolumn': the width the format has grown to (`w_nrwidth_width`). It starts at 'numberwidth' (0
    /// without 'number' and 'relativenumber') and is made again when the number of lines changes, or an option is set.
    pub(super) fn stc_number_width(&self, lines: usize, rows: usize) -> usize {
        let o = &self.win.opts;
        let lnum = if o.relativenumber && !o.number {
            rows
        } else {
            lines
        };
        if lnum == self.win.nrwidth_line_count.get() {
            return self.win.nrwidth_width.get();
        }
        self.win.nrwidth_line_count.set(lnum);
        // The width is estimated again.
        self.win.statuscol_line_count.set(0);
        let w = if o.number || o.relativenumber {
            o.numberwidth
        } else {
            0
        };
        self.win.nrwidth_width.set(w);
        w
    }

    /// `w_nrwidth_line_count = 0`: the width is made again (an option that changes it was set).
    pub(super) fn reset_nrwidth(&self) {
        self.win.nrwidth_line_count.set(0);
    }

    /// The style of the number of a line (`get_line_number_attr`) in the color plane of `env`: `LineNr`, `CursorLineNr` (`on_cursor`:
    /// `use_cursor_line_nr`), `LineNrAbove` or `LineNrBelow`, with the `numhl` group of a sign over it.
    fn num_hl_style_cul(
        &self,
        line: usize,
        numhl: usize,
        on_cursor: bool,
        env: super::highlight::Env,
    ) -> super::highlight::Style {
        let name = if on_cursor {
            "CursorLineNr"
        } else if self.win.opts.relativenumber && line < self.win.line {
            "LineNrAbove"
        } else if self.win.opts.relativenumber && line > self.win.line {
            "LineNrBelow"
        } else {
            "LineNr"
        };
        let base = self.hl_groups.style(name, env).unwrap_or_default();
        match self.group_hl_env(numhl, env) {
            Some(n) if numhl != 0 => base.combine(n),
            _ => base,
        }
    }

    /// The style of highlight group number `id` in the color plane of `env`.
    fn group_hl_env(
        &self,
        id: usize,
        env: super::highlight::Env,
    ) -> Option<super::highlight::Style> {
        self.hl_groups
            .style(self.hl_groups.group_name(id as i64)?, env)
    }

    /// `w_cursorline`: the line the cursor line highlight is on, from 0 (the first line of the closed fold the cursor is in).
    pub(super) fn cursorline_row(&self) -> usize {
        match self.has_folding(self.win.line as i64 + 1) {
            Some((first, _)) => first as usize - 1,
            None => self.win.line,
        }
    }

    /// `statuscol_T` of a line (1-based) of the current window.
    pub(super) fn make_statuscol(
        &self,
        lnum: i64,
        width: usize,
        fdc: usize,
        is_virt: bool,
    ) -> StatusCol {
        let row = (lnum - 1).max(0) as usize;
        let signs = self.row_signs(row);
        let cul = self.win.opts.cul_number() && row == self.cursorline_row();
        let sign_cul_id = if cul {
            signs.as_ref().map_or(0, |r| r.cul_hl)
        } else {
            0
        };
        let fold_cells = if fdc > 0 {
            self.fold_column_cells(lnum, lnum, fdc, is_virt)
        } else {
            String::new()
        };
        StatusCol {
            width,
            sign_cul_id,
            signs,
            fdc,
            fold_cells,
        }
    }

    /// `build_statuscol_str`: the text of the column of a line, with v:lnum, v:relnum and v:virtnum set.
    fn build_statuscol_str(
        &mut self,
        lnum: i64,
        relnum: i64,
        stcp: &mut StatusCol,
        clicks: bool,
    ) -> StlOut {
        if relnum >= 0 {
            self.set_vim_var_nr("lnum", lnum);
            self.set_vim_var_nr("relnum", relnum);
        }
        let fmt = self.win.opts.fold.statuscolumn.clone();
        let width = stcp.width;
        self.build_stl_str_hl(&fmt, StlOpt::StatusColumn, '\0', width, Some(stcp), clicks)
    }

    /// The first part of `draw_statuscol`: the text of one screen row of the status column of line `lnum` (1-based), `virtnum` rows into the
    /// line. `width` is the width of the whole column (`win_col_off`), `fdc` the fold column in it. None when the column is too narrow or
    /// the format went wrong: its width is changed, and `stc_redraw` asks for the window to be drawn again.
    pub(super) fn stc_out(
        &mut self,
        lnum: i64,
        virtnum: i64,
        width: usize,
        fdc: usize,
    ) -> Option<(StlOut, StatusCol)> {
        self.stc_out_at(lnum, lnum, virtnum, virtnum == 0, width, fdc)
    }

    /// `stc_out` of a row of line `row_lnum` (`wlv->lnum`) whose `v:lnum` is `lnum` (the line above for its virtual lines); `v:lnum`
    /// and `v:relnum` are set only when `set_rel`.
    fn stc_out_at(
        &mut self,
        row_lnum: i64,
        lnum: i64,
        virtnum: i64,
        set_rel: bool,
        width: usize,
        fdc: usize,
    ) -> Option<(StlOut, StatusCol)> {
        let mut stcp = self.make_statuscol(row_lnum, width, fdc, virtnum < 0);
        let line = (lnum - 1).max(0) as usize;
        let relnum = if set_rel {
            self.rel_lnum_pub(line).abs()
        } else {
            -1
        };
        let (nu, rnu) = (self.win.opts.number, self.win.opts.relativenumber);
        let lines = self.line_count();
        let nrcount = if rnu && !nu { self.win.rows } else { lines } as i64;
        // The width is estimated with the largest line number, once for each number of lines.
        if self.win.statuscol_line_count.get() != self.win.nrwidth_line_count.get() {
            self.win
                .statuscol_line_count
                .set(self.win.nrwidth_line_count.get());
            self.set_vim_var_nr("virtnum", 0);
            let w = self
                .build_statuscol_str(
                    self.win.nrwidth_line_count.get() as i64,
                    self.win.nrwidth_line_count.get() as i64,
                    &mut stcp,
                    false,
                )
                .width;
            let _ = nrcount;
            if w > width {
                let add = (w - width).min(MAX_STCWIDTH.saturating_sub(width));
                self.win
                    .nrwidth_width
                    .set(self.win.nrwidth_width.get() + add);
                self.stc_redraw = true;
                return None;
            }
        }
        self.set_vim_var_nr("virtnum", virtnum);
        let fillclick = relnum >= 0 && width > 0 && line == self.win.top;
        let out = self.build_statuscol_str(lnum, relnum, &mut stcp, fillclick);
        // An error, or a text that does not fit: the width is made again from the top.
        if self.win.opts.fold.statuscolumn.is_empty() || (out.width > width && width < MAX_STCWIDTH)
        {
            if self.win.opts.fold.statuscolumn.is_empty() {
                self.win.nrwidth_line_count.set(0);
                let w = if nu || rnu {
                    self.win.opts.numberwidth
                } else {
                    0
                };
                self.win.nrwidth_width.set(w);
            } else {
                let add = (out.width - width).min(MAX_STCWIDTH - width);
                self.win
                    .nrwidth_width
                    .set(self.win.nrwidth_width.get() + add);
            }
            self.stc_redraw = true;
            return None;
        }
        // The click definitions of the window come from the row of its first line.
        if fillclick {
            self.win.stc_click_defs = click_defs(&out, width, true);
        }
        Some((out, stcp))
    }

    /// `draw_statuscol`: the spans of one screen row of the status column.
    pub(super) fn stc_spans(
        &mut self,
        lnum: i64,
        virtnum: i64,
        width: usize,
        fdc: usize,
    ) -> Option<(Vec<super::render::Span>, Vec<ClickRec>)> {
        self.stc_spans_at(lnum, virtnum, None, width, fdc)
    }

    /// `draw_statuscol` of a filler row of line `lnum` (diff filler or virtual line, `virtnum` < 0): `prev` says whether the row
    /// belongs to the line above (a virtual line below it: `v:lnum` and the `numhl` are of that line), `set_rel` whether `v:lnum` and
    /// `v:relnum` are set (the first row of the filler, and the first one of the line itself).
    pub(super) fn stc_filler_spans(
        &mut self,
        lnum: i64,
        virtnum: i64,
        prev: bool,
        set_rel: bool,
        width: usize,
        fdc: usize,
    ) -> Option<Vec<super::render::Span>> {
        self.stc_spans_at(lnum, virtnum, Some((prev, set_rel)), width, fdc)
            .map(|(s, _)| s)
    }

    fn stc_spans_at(
        &mut self,
        lnum: i64,
        virtnum: i64,
        filler: Option<(bool, bool)>,
        width: usize,
        fdc: usize,
    ) -> Option<(Vec<super::render::Span>, Vec<ClickRec>)> {
        use super::render::{Span, Style};
        let prev = filler.is_some_and(|f| f.0);
        let (out, stcp) = match filler {
            Some((prev, set_rel)) => {
                self.stc_out_at(lnum, lnum - i64::from(prev), virtnum, set_rel, width, fdc)?
            }
            None => self.stc_out(lnum, virtnum, width, fdc)?,
        };
        let line = (lnum - 1).max(0) as usize;
        let cul = self.win.opts.cul_number() && line == self.cursorline_row();
        // (A filler row is above the text: never `CursorLineNr`; the virtual lines below a line take the `numhl` of that line.)
        let numhl = if prev {
            self.row_signs(line.saturating_sub(1))
                .map_or(0, |r| r.num_hl)
        } else {
            stcp.signs.as_ref().map_or(0, |r| r.num_hl)
        };
        // `use_cursor_line_nr`: the rows after the first of a wrapped line only with `line` in 'cursorlineopt'.
        let on_cursor = filler.is_none()
            && cul
            && (virtnum == 0 || self.win.opts.culopt() & super::options::CULOPT_LINE != 0);
        // (Neovim tells cells apart by the colors of both planes: each attribute is worked out in both.)
        let env = self.buf.opts.env();
        let attrs = |env: super::highlight::Env| {
            let num_style = self.num_hl_style_cul(line, numhl, on_cursor, env);
            let scl_style = self
                .hl_groups
                .style(if cul { "CursorLineSign" } else { "SignColumn" }, env)
                .unwrap_or_default();
            let mut cur = vec![num_style];
            for rec in &out.hl {
                let base = match rec.item {
                    b's' => scl_style,
                    b'C' => super::highlight::Style::default(),
                    _ => num_style,
                };
                let named = if rec.userhl < 0 {
                    self.group_hl_env((-rec.userhl) as usize, env)
                } else {
                    None
                };
                cur.push(base.combine(named.unwrap_or_default()));
            }
            cur
        };
        let (a, b) = (
            attrs(env),
            attrs(super::highlight::Env {
                gui: !env.gui,
                ..env
            }),
        );
        let style = |i: usize| Style::Dual(a[i], b[i]);
        let mut spans: Vec<Span> = Vec::new();
        let mut p = 0usize;
        let mut cur = 0;
        for (i, rec) in out.hl.iter().enumerate() {
            let start = rec.start.min(out.text.len());
            if start > p {
                spans.push(Span {
                    style: style(cur),
                    text: graphemes::transstr_untab(&out.text[p..start]),
                });
            }
            cur = i + 1;
            p = start.max(p);
        }
        if p < out.text.len() {
            spans.push(Span {
                style: style(cur),
                text: graphemes::transstr_untab(&out.text[p..]),
            });
        }
        let used: usize = spans.iter().map(|s| cells_of(s.text.as_bytes())).sum();
        if width > used {
            spans.push(Span {
                style: style(cur),
                text: " ".repeat(width - used),
            });
        }
        Some((spans, out.clicks))
    }

    /// `comp_col`: the screen columns of the pending keys (`sc_col`) and the ruler (`ru_col`) on the last row; `last_has_status` is whether
    /// the last window has a status line (which shows the ruler itself).
    pub(super) fn comp_col(&self, cols: usize, last_has_status: bool) -> (usize, usize) {
        const COL_RULER: usize = 18;
        const SHOWCMD_COLS: usize = 10;
        let o = &self.buf.opts;
        let (mut sc, mut ru) = (0, 0);
        if o.ruler {
            ru = if o.ru_wid > 0 { o.ru_wid } else { COL_RULER };
            if !last_has_status {
                sc = ru;
            }
        }
        if o.showcmd && o.showcmdloc == "last" {
            sc += SHOWCMD_COLS;
            if !o.ruler || last_has_status {
                sc += 1;
            }
        }
        (
            cols.saturating_sub(sc).max(1),
            cols.saturating_sub(ru).max(1),
        )
    }

    /// `redraw_ruler` for a window without a status line: the column the ruler starts at on the last row and what is drawn there, when
    /// there is one (`ruler` set).
    pub(super) fn ruler_cells(&mut self, cols: usize) -> Option<(usize, Vec<super::render::Span>)> {
        if !self.buf.opts.ruler {
            return None;
        }
        let (_, ru_col) = self.comp_col(cols, false);
        // `win_redr_stl_expr` with the leading `%-99(` of the format left out: the group is implied by `ru_col`.
        let ruf = self.global_opts.rulerformat.clone();
        let mut f = ruf.as_str();
        if let Some(r) = f.strip_prefix('%') {
            let r = r.strip_prefix('-').unwrap_or(r);
            let digits = r.bytes().take_while(u8::is_ascii_digit).count();
            let r = if digits > 0 && r[..digits].parse::<usize>().is_ok_and(|n| n != 0) {
                &r[digits..]
            } else {
                r
            };
            f = r.strip_prefix('(').unwrap_or(&ruf);
        }
        // `col = MAX(ru_col, Columns / 2)`, `maxwidth = Columns - col`: the ruler goes to the last column.
        let col = ru_col.max(cols / 2);
        let maxwidth = cols.saturating_sub(col);
        if maxwidth == 0 {
            return None;
        }
        let fmt = f.to_string();
        let (spans, _) = self.custom_spans(
            &fmt,
            StlOpt::Rulerformat,
            ' ',
            maxwidth,
            super::highlight::Style::default(),
            true,
        );
        Some((col, spans))
    }

    /// The format of the status line of the current window: its own 'statusline', else the global one (`win_redr_custom`).
    fn statusline_format(&self) -> (String, StlOpt) {
        let local = !self.win.opts.statusline.is_empty();
        let fmt = if local {
            self.win.opts.statusline.clone()
        } else {
            self.global_opts.statusline.clone()
        };
        (fmt, StlOpt::Statusline { local })
    }

    /// The format of the window bar of the current window: its own 'winbar', else the global one.
    fn winbar_format(&self) -> (String, StlOpt) {
        let local = !self.win.opts.winbar.is_empty();
        let fmt = if local {
            self.win.opts.winbar.clone()
        } else {
            self.global_opts.winbar.clone()
        };
        (fmt, StlOpt::Winbar { local })
    }

    /// `win_redr_custom` with `draw_winbar`: the spans of the window bar of the current window, `maxwidth` cells wide.
    pub(super) fn winbar_spans(
        &mut self,
        maxwidth: usize,
        active: bool,
    ) -> Vec<super::render::Span> {
        if let Some(mut c) = self.win.winbar_cache.take()
            && c.matches(self, maxwidth, active)
        {
            let spans = c.spans.clone();
            self.win.winbar_cache = Some(c);
            return spans;
        }
        let errors = self.scripts.emsg_count;
        let spans = self.winbar_spans_x(maxwidth, active);
        let cache = StlCache::new(self, maxwidth, active, spans.clone(), true);
        self.win.winbar_cache = (self.scripts.emsg_count == errors).then_some(cache);
        spans
    }

    fn winbar_spans_x(&mut self, maxwidth: usize, active: bool) -> Vec<super::render::Span> {
        let (fmt, opt) = self.winbar_format();
        let fill = self.fillchar_pub("wbr", ' ');
        let (spans, out) = self.custom_spans_dual(
            &fmt,
            opt,
            fill,
            maxwidth,
            if active { "WinBar" } else { "WinBarNC" },
            active,
        );
        self.win.winbar_click_defs = click_defs(&out, maxwidth, true);
        spans
    }

    /// `win_redr_custom` for the status line of the current window: the spans of one row `maxwidth` cells wide. `active` is whether the
    /// window is the current one (`StatusLine`, else `StatusLineNC`). The click definitions of the row are kept for the window.
    pub(super) fn status_line_spans(
        &mut self,
        maxwidth: usize,
        active: bool,
    ) -> Vec<super::render::Span> {
        self.status_line_cached(maxwidth, active)
    }

    /// `status_redraw_curbuf` and `status_redraw_all`: the status lines of the windows that show the current buffer, or of all, are made
    /// again at the next frame.
    pub(super) fn redraw_status(&mut self, all: bool) {
        let buf = self.buf.id;
        for w in self.windows.iter_mut().chain([&mut self.win]) {
            if all || w.buf == buf {
                w.stl_cache = None;
                w.winbar_cache = None;
            }
        }
    }

    /// The status line of the window as it was made, while nothing it shows has changed: Neovim makes it again when the window is marked
    /// for it (`redraw_status_later`: the buffer changed, the cursor of the window moved, the mode, an option, the size, `:redrawstatus`),
    /// not at each redraw. What a `%{expr}` reads outside these (`g:x`, a register) shows at the next one, as there.
    fn status_line_cached(&mut self, maxwidth: usize, active: bool) -> Vec<super::render::Span> {
        if let Some(mut c) = self.win.stl_cache.take()
            && c.matches(self, maxwidth, active)
        {
            #[cfg(test)]
            STL_REUSED.with(|n| n.set(n.get() + 1));
            let spans = c.spans.clone();
            self.win.stl_cache = Some(c);
            return spans;
        }
        let errors = self.scripts.emsg_count;
        let spans = self.status_line_spans_x(maxwidth, active);
        // A format that failed went back to its default: the next one is made again.
        self.win.stl_cache = (self.scripts.emsg_count == errors)
            .then(|| StlCache::new(self, maxwidth, active, spans.clone(), false));
        spans
    }

    fn status_line_spans_x(&mut self, maxwidth: usize, active: bool) -> Vec<super::render::Span> {
        let (fmt, opt) = self.statusline_format();
        let fill = self.fillchar_pub(if active { "stl" } else { "stlnc" }, ' ');
        let (spans, out) = self.custom_spans_dual(
            &fmt,
            opt,
            fill,
            maxwidth,
            if active { "StatusLine" } else { "StatusLineNC" },
            active,
        );
        self.win.stl_click_defs = click_defs(&out, maxwidth, true);
        spans
    }

    /// `custom_spans` over group `group`, the cells in both color planes: what a menu over the row blends with, and `screenattr()`, tell
    /// the cells apart by both.
    pub(super) fn custom_spans_dual(
        &mut self,
        fmt: &str,
        opt: StlOpt,
        fill: char,
        maxwidth: usize,
        group: &str,
        active: bool,
    ) -> (Vec<super::render::Span>, StlOut) {
        let env = self.buf.opts.env();
        let base = self.hl_groups.style(group, env).unwrap_or_default();
        let (spans, out) = self.custom_spans(fmt, opt, fill, maxwidth, base, active);
        let env_alt = super::highlight::Env {
            gui: !env.gui,
            ..env
        };
        let base_alt = self.hl_groups.style(group, env_alt).unwrap_or_default();
        let alt = self.stl_spans_of(&out, fill, maxwidth, base_alt, active, env_alt);
        let spans = spans
            .into_iter()
            .zip(alt)
            .map(|(a, b)| match (a.style, b.style) {
                (super::render::Style::Syntax(x), super::render::Style::Syntax(y)) => {
                    super::render::Span {
                        style: super::render::Style::Dual(x, y),
                        text: a.text,
                    }
                }
                _ => a,
            })
            .collect();
        (spans, out)
    }

    /// The part of `win_redr_custom` that draws what `build_stl_str_hl` made: the pieces in the highlight of their group over `base`
    /// (`User1` to `User9` over `StatusLineNC` in a window that is not the current one), then the rest of the `maxwidth` cells filled.
    pub(super) fn custom_spans(
        &mut self,
        fmt: &str,
        opt: StlOpt,
        fill: char,
        maxwidth: usize,
        base: super::highlight::Style,
        active: bool,
    ) -> (Vec<super::render::Span>, StlOut) {
        let out = self.build_stl_str_hl(fmt, opt, fill, maxwidth, None, true);
        let spans = self.stl_spans_of(&out, fill, maxwidth, base, active, self.buf.opts.env());
        (spans, out)
    }

    /// The spans of the pieces of a status line that was built, with the colors of the groups in the color plane `env` names.
    pub(super) fn stl_spans_of(
        &self,
        out: &StlOut,
        fill: char,
        maxwidth: usize,
        base: super::highlight::Style,
        active: bool,
        env: super::highlight::Env,
    ) -> Vec<super::render::Span> {
        use super::render::{Span, Style};
        let mut spans: Vec<Span> = Vec::new();
        let (mut p, mut cur) = (0usize, base);
        for rec in &out.hl {
            let start = rec.start.min(out.text.len());
            if start > p {
                spans.push(Span {
                    style: Style::Syntax(cur),
                    text: graphemes::transstr_untab(&out.text[p..start]),
                });
            }
            let named = match rec.userhl {
                0 => None,
                n if n < 0 => self
                    .hl_groups
                    .group_name((-n) as i64)
                    .and_then(|name| self.hl_groups.style(name, env)),
                n => self.hl_groups.style(&format!("User{n}"), env),
            };
            cur = match (rec.userhl, named) {
                (0, _) => base,
                // `HLF_SNC` under the user group, so a window that is not the current one keeps its own colors where the group has none.
                (n, Some(g)) if n > 0 && !active => base.combine(g),
                (_, Some(g)) if rec.item == b'$' => cur.combine(g),
                (_, Some(g)) => base.combine(g),
                (_, None) => base,
            };
            p = start.max(p);
        }
        if p < out.text.len() {
            spans.push(Span {
                style: Style::Syntax(cur),
                text: graphemes::transstr_untab(&out.text[p..]),
            });
        }
        let used: usize = spans.iter().map(|s| cells_of(s.text.as_bytes())).sum();
        if maxwidth > used {
            spans.push(Span {
                style: Style::Syntax(cur),
                text: fill.to_string().repeat(maxwidth - used),
            });
        }
        spans
    }
}

/// `stl_fill_click_defs`: what a click on each cell of the column does.
pub(super) fn click_defs(out: &StlOut, width: usize, only_funcs: bool) -> Vec<ClickDef> {
    let mut defs: Vec<ClickDef> = Vec::new();
    let mut cur = ClickDef::default();
    let mut prev = 0usize;
    for rec in &out.clicks {
        let len = cells_of(&out.text.as_bytes()[..rec.start.min(out.text.len())]);
        let _ = prev;
        while defs.len() < len {
            defs.push(cur.clone());
        }
        prev = rec.start;
        cur = rec.def.clone();
        // A status column and a status line only have click functions.
        if only_funcs && !(cur.kind == 0 || cur.kind == 3) {
            cur.kind = 0;
        }
    }
    while defs.len() < width {
        defs.push(cur.clone());
    }
    defs
}

impl Editor {
    /// `calc_percentage`.
    fn calc_percentage(part: i64, whole: i64) -> i64 {
        if whole == 0 {
            return 0;
        }
        if part > 1_000_000 {
            part / (whole / 100).max(1)
        } else {
            part * 100 / whole
        }
    }

    /// `get_rel_pos`: `All`, `Top`, `Bot` or the percentage of lines above the window.
    pub(super) fn get_rel_pos(&mut self) -> String {
        let above = self.win.top as i64;
        let below = self.line_count() as i64 - self.win.view.botline as i64 + 1;
        if below <= 0 {
            return if above == 0 { "All" } else { "Bot" }.into();
        }
        if above <= 0 {
            return "Top".into();
        }
        format!(
            "{:>3}",
            format!("{}%", Self::calc_percentage(above, above + below))
        )
    }

    /// `build_stl_str_hl` for the current window. `fillchar` is the character that fills (a blank when 0), `maxwidth` the width to make
    /// the text (0: as it is). `stcp` is given when the format is a 'statuscolumn'; the click records are only made when `clicks`.
    pub(super) fn build_stl_str_hl(
        &mut self,
        fmt: &str,
        opt: StlOpt,
        fillchar: char,
        maxwidth: usize,
        mut stcp: Option<&mut StatusCol>,
        clicks: bool,
    ) -> StlOut {
        let did_emsg_before = self.scripts.emsg_count;
        let fillchar = if fillchar == '\0' { ' ' } else { fillchar };
        let mut fillbuf = [0u8; 4];
        let fill: Vec<u8> = fillchar.encode_utf8(&mut fillbuf).as_bytes().to_vec();
        let mut usefmt: Vec<u8> = fmt.as_bytes().to_vec();

        // When the format starts with "%!" it is an expression whose result is the format.
        if usefmt.starts_with(b"%!") {
            let expr = String::from_utf8_lossy(&usefmt[2..]).into_owned();
            let wid = self.win.id as i64;
            self.set_global_var("statusline_winid", super::script::Value::Int(wid));
            let r = self.eval_stl_expr(&expr);
            self.unset_global_var("statusline_winid");
            if let Some(f) = r {
                usefmt = f.into_bytes();
            }
        }

        // The cursor line of the window and its first character.
        let lines = self.line_count();
        let cur_line = self.win.line.min(lines - 1);
        let line_text = self.buf.doc.text().line(cur_line).to_string();
        let empty_line = line_text.is_empty();
        let col_byte = graphemes::byte_of(&line_text, self.win.col);
        let byteval = line_text[col_byte.min(line_text.len())..]
            .chars()
            .next()
            .map_or(0, |c| c as i64);
        let insert = matches!(self.mode, Mode::Insert);
        let col_num = if !insert && empty_line {
            0
        } else {
            col_byte as i64 + 1
        };

        let mut out: Vec<u8> = Vec::new();
        let out_end = OUTLEN - 1;
        let mut items: Vec<Item> = Vec::new();
        let mut groupitems: Vec<usize> = Vec::new();
        let mut curitem = 0usize;
        let (mut groupdepth, mut evaldepth) = (0usize, 0usize);
        let mut prevchar_isflag = true;
        let mut prevchar_isitem = false;
        // The index of the last `%#name#`, `%*` or `%#)` item, -1 for none.
        let mut curr_hl_pos: i32 = -1;
        let mut fp = 0usize;

        macro_rules! slot {
            ($i:expr) => {{
                let i = $i;
                while items.len() <= i {
                    items.push(Item::default());
                }
                &mut items[i]
            }};
        }

        while fp < usefmt.len() {
            let at = |i: usize, f: &Vec<u8>| f.get(i).copied().unwrap_or(0);
            if at(fp, &usefmt) != b'%' {
                prevchar_isflag = false;
                prevchar_isitem = false;
            }
            // The text up to the next item.
            while fp < usefmt.len() && usefmt[fp] != b'%' && out.len() < out_end {
                out.push(usefmt[fp]);
                fp += 1;
            }
            if fp >= usefmt.len() || out.len() >= out_end {
                break;
            }
            fp += 1;
            if fp >= usefmt.len() {
                break;
            }
            if usefmt[fp] == b'%' {
                out.push(b'%');
                fp += 1;
                prevchar_isflag = false;
                prevchar_isitem = false;
                continue;
            }
            // STL_SEPARATE.
            if usefmt[fp] == b'=' {
                fp += 1;
                // (0.13: inside a group too, which expands at it.)
                let it = slot!(curitem);
                it.kind = Kind::Separate;
                it.start = out.len();
                curitem += 1;
                continue;
            }
            // STL_TRUNCMARK.
            if usefmt[fp] == b'<' {
                fp += 1;
                let it = slot!(curitem);
                it.kind = Kind::Trunc;
                it.start = out.len();
                curitem += 1;
                continue;
            }
            // The end of a group.
            if usefmt[fp] == b')' {
                fp += 1;
                if groupdepth < 1 {
                    continue;
                }
                groupdepth -= 1;
                let g = groupitems[groupdepth];
                if items[g].kind != Kind::Group {
                    // `%{%...%}` can break the syntax: a `%)` may close a highlight scope.
                    continue;
                }
                let t = items[g].start;
                let mut group_len = cells_of(&out[t..]) as i64;
                if curitem > g + 1 && items[g].minwid == 0 {
                    let (mut start_hl, mut end_hl) = (0, 0);
                    for n in (0..g).rev() {
                        if matches!(items[n].kind, Kind::Highlight | Kind::HighlightCombining) {
                            start_hl = items[n].minwid;
                            end_hl = items[n].minwid;
                            break;
                        }
                    }
                    let mut n = g + 1;
                    while n < curitem {
                        if items[n].kind == Kind::Normal {
                            break;
                        }
                        if matches!(items[n].kind, Kind::Highlight | Kind::HighlightCombining) {
                            end_hl = items[n].minwid;
                        }
                        n += 1;
                    }
                    if n == curitem && start_hl == end_hl {
                        // An empty group goes.
                        out.truncate(t);
                        group_len = 0;
                        for n in g + 1..curitem {
                            if matches!(items[n].kind, Kind::Highlight | Kind::HighlightCombining) {
                                items[n].kind = Kind::Disabled;
                            }
                            if items[n].kind == Kind::TabPage {
                                items[n].start = out.len();
                            }
                        }
                    }
                }
                let maxwid = i64::from(items[g].maxwid);
                let minwid = i64::from(items[g].minwid);
                let padding = if minwid < 0 {
                    Padding::Right
                } else {
                    Padding::Left
                };
                let minwid = minwid.abs();
                // (A 'statuscolumn' fold item is never a group here: only `Group` items get this far.)
                if group_len > maxwid {
                    stl_truncate(
                        &mut group_len,
                        minwid,
                        maxwid,
                        &fill,
                        &mut items,
                        g + 1,
                        &mut curitem,
                        t,
                        &mut out,
                    );
                } else if minwid > group_len {
                    stl_expand(
                        &mut group_len,
                        minwid,
                        padding,
                        out_end.saturating_sub(out.len()),
                        &fill,
                        &mut items,
                        g + 1,
                        curitem,
                        t,
                        &mut out,
                    );
                }
                // Deactivate separation/truncation markers for wrapping item groups and top-level.
                for it in &mut items[g + 1..curitem] {
                    if matches!(it.kind, Kind::Separate | Kind::Trunc) {
                        it.kind = Kind::Disabled;
                    }
                }
                continue;
            }
            let mut minwid = 0i32;
            let mut maxwid = 9999i32;
            let mut foldsignitem: Option<usize> = None;
            let mut left_align_num = false;
            let mut left_align = false;
            let zeropad = usefmt[fp] == b'0';
            if zeropad {
                fp += 1;
            }
            if at(fp, &usefmt) == b'-' {
                fp += 1;
                left_align = true;
            }
            if at(fp, &usefmt).is_ascii_digit() {
                minwid = getdigits(&usefmt, &mut fp, 0);
            }
            // User highlight groups.
            if at(fp, &usefmt) == b'*' {
                curr_hl_pos = curitem as i32;
                let it = slot!(curitem);
                it.kind = Kind::Highlight;
                it.start = out.len();
                it.minwid = if minwid > 9 { 1 } else { minwid };
                fp += 1;
                curitem += 1;
                continue;
            }
            // Tab page labels (a tabline only).
            if matches!(at(fp, &usefmt), b'T' | b'X') {
                if at(fp, &usefmt) == b'X' {
                    if minwid == 0 {
                        for n in (0..curitem).rev() {
                            if items[n].kind == Kind::TabPage && items[n].minwid >= 0 {
                                minwid = items[n].minwid;
                                break;
                            }
                        }
                    } else {
                        minwid = -minwid;
                    }
                }
                let it = slot!(curitem);
                it.kind = Kind::TabPage;
                it.start = out.len();
                it.minwid = minwid;
                fp += 1;
                curitem += 1;
                continue;
            }
            if at(fp, &usefmt) == b'@' {
                fp += 1;
                let t = fp;
                while at(fp, &usefmt) != b'@' && at(fp, &usefmt) != 0 {
                    fp += 1;
                }
                if at(fp, &usefmt) != b'@' {
                    break;
                }
                let cmd = clicks.then(|| String::from_utf8_lossy(&usefmt[t..fp]).into_owned());
                let it = slot!(curitem);
                it.kind = Kind::ClickFunc;
                it.start = out.len();
                it.cmd = cmd;
                it.minwid = minwid;
                fp += 1;
                curitem += 1;
                continue;
            }
            if at(fp, &usefmt) == b'.' {
                fp += 1;
                if at(fp, &usefmt).is_ascii_digit() {
                    maxwid = getdigits(&usefmt, &mut fp, 50);
                    if maxwid <= 0 {
                        // An overflow or an explicit zero.
                        maxwid = 50;
                    }
                }
            }
            minwid *= if left_align { -1 } else { 1 };
            // The start of a group.
            if at(fp, &usefmt) == b'(' {
                groupitems.truncate(groupdepth);
                groupitems.push(curitem);
                groupdepth += 1;
                let it = slot!(curitem);
                it.kind = Kind::Group;
                it.start = out.len();
                it.minwid = minwid;
                it.maxwid = maxwid;
                fp += 1;
                curitem += 1;
                continue;
            }
            if at(fp, &usefmt) == b'}' && evaldepth > 0 {
                fp += 1;
                evaldepth -= 1;
                if groupdepth > 0 {
                    // A result without normal items is one normal item, so that the group around it is not hidden. A `%{%` met
                    // before any normal item starts this block: a nested one would have been made normal unless it had some.
                    let normal_items = (0..curitem)
                        .rev()
                        .take_while(|&i| items[i].kind != Kind::Expression)
                        .any(|i| matches!(items[i].kind, Kind::Normal | Kind::NormalEmpty));
                    if !normal_items {
                        let it = slot!(curitem);
                        it.kind = Kind::Normal;
                        it.start = out.len();
                        curitem += 1;
                    }
                }
                continue;
            }
            // A highlight scope: `%#(` remembers the highlight, `%#)` puts it back.
            if at(fp, &usefmt) == b'#' && at(fp + 1, &usefmt) == b'(' {
                fp += 2;
                groupitems.truncate(groupdepth);
                groupitems.push(curitem);
                groupdepth += 1;
                let it = slot!(curitem);
                it.kind = Kind::HighlightScope;
                it.start = out.len();
                it.minwid = curr_hl_pos;
                curitem += 1;
                continue;
            }
            if at(fp, &usefmt) == b'#' && at(fp + 1, &usefmt) == b')' {
                fp += 2;
                if groupdepth < 1 {
                    continue;
                }
                groupdepth -= 1;
                let scope_start = groupitems[groupdepth];
                if items[scope_start].kind != Kind::HighlightScope {
                    continue;
                }
                let hl_pos = items[scope_start].minwid;
                curr_hl_pos = curitem as i32;
                let minwid = if hl_pos == -1 {
                    0
                } else {
                    items[hl_pos as usize].minwid
                };
                let it = slot!(curitem);
                it.kind = Kind::Highlight;
                it.start = out.len();
                it.minwid = minwid;
                curitem += 1;
                for i in if hl_pos == -1 { 0 } else { hl_pos as usize + 1 }..scope_start {
                    if items[i].kind == Kind::HighlightCombining {
                        let minwid = items[i].minwid;
                        let it = slot!(curitem);
                        it.kind = Kind::HighlightCombining;
                        it.start = out.len();
                        it.minwid = minwid;
                        curitem += 1;
                    }
                }
                continue;
            }
            if at(fp, &usefmt) == 0 {
                break;
            }
            if !STL_ALL.as_bytes().contains(&usefmt[fp]) {
                fp += 1;
                continue;
            }
            let opt_ch = usefmt[fp];
            fp += 1;

            let mut hex = false;
            let mut itemisflag = false;
            let mut fillable = true;
            let mut num: i64 = -1;
            let mut s: Option<String> = None;
            let mut stcsign = false;
            match opt_ch {
                b'f' | b'F' | b't' => {
                    fillable = false;
                    let b = &self.buf;
                    let name = if opt_ch == b'F'
                        && !(b.path.is_none()
                            || b.opts.bt_nofilename()
                            || b.opts.buftype.starts_with('q'))
                    {
                        let name = super::short_name(
                            &b.path
                                .as_ref()
                                .map(|p| p.display().to_string())
                                .unwrap_or_default(),
                            &std::env::var("HOME").unwrap_or_default(),
                        );
                        name.chars()
                            .map(|c| graphemes::transchar(c).unwrap_or_else(|| c.to_string()))
                            .collect()
                    } else {
                        get_trans_bufname(b)
                    };
                    s = Some(if opt_ch == b't' {
                        name.rsplit('/').next().unwrap_or("").to_string()
                    } else {
                        name
                    });
                }
                b'{' => {
                    let block_start = fp - 1;
                    let reevaluate = at(fp, &usefmt) == b'%';
                    // `%0{}` keeps the result as it is.
                    itemisflag = !zeropad;
                    if reevaluate {
                        fp += 1;
                    }
                    let t = out.len();
                    while (at(fp, &usefmt) != b'}' || (reevaluate && usefmt[fp - 1] != b'%'))
                        && at(fp, &usefmt) != 0
                        && out.len() < out_end
                    {
                        out.push(usefmt[fp]);
                        fp += 1;
                    }
                    if at(fp, &usefmt) != b'}' {
                        // A `}` is missing, or there is no room: nothing is evaluated.
                    } else {
                        fp += 1;
                        if reevaluate && !out.is_empty() {
                            out.pop();
                        }
                        let expr = String::from_utf8_lossy(&out[t..]).into_owned();
                        out.truncate(t);
                        s = self.eval_stl_expr(&expr);
                        // A result that is a number is a number item.
                        if let Some(v) = &s
                            && !zeropad
                            && !v.is_empty()
                            && v.bytes().all(|c| c.is_ascii_digit())
                        {
                            // `atoi`: the low 32 bits of what `strtol` gives (`LONG_MAX` when it does not fit).
                            num = i64::from(v.parse::<i64>().map_or(-1, |n| n as i32));
                            s = None;
                            itemisflag = false;
                        }
                        // `%{% expr %}`: the result is a format of its own.
                        if reevaluate
                            && evaldepth < MAX_EVAL_DEPTH
                            && let Some(v) = s.clone().filter(|v| !v.is_empty() && v.contains('%'))
                        {
                            let mut new_fmt: Vec<u8> = usefmt[..block_start].to_vec();
                            new_fmt.extend(v.as_bytes());
                            new_fmt.extend(b"%}");
                            new_fmt.extend(&usefmt[fp..]);
                            usefmt = new_fmt;
                            fp = block_start;
                            evaldepth += 1;
                            let it = slot!(curitem);
                            it.kind = Kind::Expression;
                            it.start = out.len();
                            curitem += 1;
                            continue;
                        }
                    }
                }
                b'l' => {
                    // `%l` is the line number of 'statuscolumn', or a sign when 'signcolumn' is `number`.
                    if let Some(sc) = stcp
                        .as_deref()
                        .filter(|_| self.win.opts.number || self.win.opts.relativenumber)
                    {
                        if self.vim_var_int("virtnum") == 0 {
                            if super::sign::scl_limits(&self.win.opts).1 == -2
                                && sc
                                    .signs
                                    .as_ref()
                                    .is_some_and(|r| r.cells.first().is_some_and(|c| c.0[0] != 0))
                            {
                                stcsign = true;
                            } else {
                                let relnum = self.vim_var_int("relnum");
                                let (nu, rnu) =
                                    (self.win.opts.number, self.win.opts.relativenumber);
                                num = if !rnu || (nu && relnum == 0) {
                                    self.vim_var_int("lnum")
                                } else {
                                    relnum
                                };
                                left_align_num = rnu && nu && relnum == 0;
                                if !left_align_num {
                                    let it = slot!(curitem);
                                    it.kind = Kind::Separate;
                                    it.start = out.len();
                                    curitem += 1;
                                }
                            }
                        }
                    } else if stcp.is_none() {
                        num = if self.buf.ml_empty() {
                            0
                        } else {
                            cur_line as i64 + 1
                        };
                    }
                }
                b'L' => num = lines as i64,
                b'c' => num = col_num,
                b'v' | b'V' => {
                    let virtcol = self.win.view.virtcol as i64 + 1;
                    if !(opt_ch == b'V' && virtcol == col_num) {
                        num = virtcol;
                    }
                }
                b'p' => num = Self::calc_percentage(cur_line as i64 + 1, lines as i64),
                b'P' => s = Some(self.get_rel_pos()),
                // `find_option(p_sloc) == opt_idx`: the pending keys show where 'showcmdloc' says.
                b'S' => {
                    let loc = match opt {
                        StlOpt::Statusline { .. } => "statusline",
                        StlOpt::Tabline => "tabline",
                        _ => "",
                    };
                    if self.buf.opts.showcmd && !loc.is_empty() && self.buf.opts.showcmdloc == loc {
                        s = Some(self.showcmd_text());
                    } else if opt == StlOpt::None {
                        s = Some(String::new());
                    }
                }
                b'a' => {
                    fillable = false;
                    let t = self.append_arg_number();
                    if !t.is_empty() {
                        s = Some(t);
                    }
                }
                b'k' => {
                    fillable = false;
                    // `get_keymap_str` with `<%s>` into `TMPLEN` bytes: nothing when it does not fit.
                    s = self
                        .keymap_label()
                        .map(|p| format!("<{p}>"))
                        .filter(|t| t.len() < 70);
                }
                b'N' => num = 0,
                b'n' => num = self.buf.id as i64,
                b'O' | b'o' => {
                    hex = opt_ch == b'O';
                    let l = self.buf.doc.text().line_to_offset(cur_line) as i64;
                    num = if self.buf.ml_empty() {
                        0
                    } else {
                        l + 1
                            + if !insert && empty_line {
                                0
                            } else {
                                col_byte as i64
                            }
                    };
                }
                b'B' | b'b' => {
                    hex = opt_ch == b'B';
                    num = byteval;
                    if num == 10 {
                        num = 0;
                    }
                }
                b'r' | b'R' => {
                    itemisflag = true;
                    if self.buf.opts.readonly {
                        s = Some(if opt_ch == b'R' { ",RO" } else { "[RO]" }.into());
                    }
                }
                b'h' | b'H' => {
                    itemisflag = true;
                    if self.buf.opts.buftype == "help" {
                        s = Some(if opt_ch == b'H' { ",HLP" } else { "[Help]" }.into());
                    }
                }
                b'C' | b's' => stcsign = true,
                b'y' => {
                    let ft = &self.buf.opts.filetype;
                    if !ft.is_empty() && ft.len() < 67 {
                        s = Some(format!("[{ft}]"));
                    }
                }
                b'Y' => {
                    itemisflag = true;
                    let ft = &self.buf.opts.filetype;
                    if !ft.is_empty() && ft.len() < 68 {
                        s = Some(format!(",{}", ft.to_uppercase()));
                    }
                }
                b'w' | b'W' => {
                    itemisflag = true;
                    if self.win.opts.previewwindow {
                        s = Some(if opt_ch == b'W' { ",PRV" } else { "[Preview]" }.into());
                    }
                }
                b'q' => {
                    if self.buf.opts.buftype.starts_with('q') {
                        s = Some(
                            if self.win.llist_ref.is_some() {
                                "[Location List]"
                            } else {
                                "[Quickfix List]"
                            }
                            .into(),
                        );
                    }
                }
                b'm' | b'M' => {
                    itemisflag = true;
                    let k = usize::from(opt_ch == b'M')
                        + usize::from(self.is_dirty()) * 2
                        + usize::from(!self.buf.opts.modifiable) * 4;
                    s = match k {
                        2 => Some("[+]"),
                        3 => Some(",+"),
                        4 => Some("[-]"),
                        5 => Some(",-"),
                        6 => Some("[+-]"),
                        7 => Some(",+-"),
                        _ => None,
                    }
                    .map(str::to_string);
                }
                b'#' | b'$' => {
                    let t = fp;
                    while at(fp, &usefmt) != opt_ch && at(fp, &usefmt) != 0 {
                        fp += 1;
                    }
                    if at(fp, &usefmt) == opt_ch {
                        let name = String::from_utf8_lossy(&usefmt[t..fp]).into_owned();
                        let id = self.hl_groups.name2id_pub(&name) as i32;
                        if opt_ch == b'#' {
                            curr_hl_pos = curitem as i32;
                        }
                        let it = slot!(curitem);
                        it.kind = if opt_ch == b'$' {
                            Kind::HighlightCombining
                        } else {
                            Kind::Highlight
                        };
                        it.start = out.len();
                        it.minwid = -id;
                        curitem += 1;
                        fp += 1;
                    }
                    continue;
                }
                _ => {}
            }

            if stcsign && let Some(sc) = stcp.as_deref() {
                let fdc = if opt_ch == b'C' { sc.fdc } else { 0 };
                let width = if opt_ch == b'C' {
                    usize::from(fdc > 0)
                } else if opt_ch == b's' {
                    self.win.scwidth
                } else {
                    1
                };
                if width > 0 {
                    foldsignitem = Some(curitem);
                    let lnum = self.vim_var_int("lnum");
                    let cul =
                        self.win.opts.cul_number() && lnum == self.cursorline_row() as i64 + 1;
                    let mut tmp = String::new();
                    if fdc > 0 {
                        slot!(curitem).minwid = -(self.hl_groups.name2id_pub(if cul {
                            "CursorLineFold"
                        } else {
                            "FoldColumn"
                        }) as i32);
                        tmp.push_str(&sc.fold_cells);
                    }
                    let mut signlen = 0usize;
                    for i in 0..width {
                        slot!(curitem).start = out.len() + signlen;
                        if fdc == 0 {
                            let cell = sc
                                .signs
                                .as_ref()
                                .and_then(|r| r.cells.get(i))
                                .filter(|c| c.0[0] != 0 && self.vim_var_int("virtnum") == 0);
                            if let Some(&(text, hl)) = cell {
                                let t = super::sign::schar_text(text);
                                signlen += t.len();
                                tmp.push_str(&t);
                                slot!(curitem).minwid = -(if sc.sign_cul_id != 0 {
                                    sc.sign_cul_id
                                } else {
                                    hl
                                } as i32);
                            } else {
                                tmp.push_str("  ");
                                signlen += 2;
                                slot!(curitem).minwid = 0;
                            }
                        }
                        slot!(curitem).kind = if fdc > 0 {
                            Kind::HighlightFold
                        } else {
                            Kind::HighlightSign
                        };
                        curitem += 1;
                    }
                    s = Some(tmp);
                }
            }

            // The item is a normal one now.
            {
                let it = slot!(curitem);
                it.start = out.len();
                it.kind = Kind::Normal;
            }

            if let Some(str_) = s.as_deref().filter(|t| !t.is_empty()) {
                let mut t: &[u8] = str_.as_bytes();
                if itemisflag {
                    if t.len() > 1
                        && ((!prevchar_isitem && t[0] == b',') || (prevchar_isflag && t[0] == b' '))
                    {
                        t = &t[1..];
                    }
                    prevchar_isflag = true;
                }
                let mut l = cells_of(t) as i64;
                if l > 0 {
                    prevchar_isitem = true;
                }
                if l > i64::from(maxwid) {
                    while l >= i64::from(maxwid) {
                        let (c, n) = first_cluster(t);
                        l -= c as i64;
                        t = &t[n.min(t.len())..];
                    }
                    if out.len() >= out_end {
                        break;
                    }
                    out.push(b'<');
                }
                if minwid > 0 {
                    while l < i64::from(minwid) && out.len() < out_end {
                        if l + 1 == i64::from(minwid)
                            && fillchar == '-'
                            && t.first().is_some_and(u8::is_ascii_digit)
                        {
                            out.push(b' ');
                        } else {
                            out.extend(&fill);
                        }
                        l += 1;
                    }
                    minwid = 0;
                    if let Some(fs) = foldsignitem {
                        let offset = out.len() - items[fs].start;
                        for it in &mut items[fs..curitem] {
                            it.start += offset;
                        }
                    }
                } else {
                    minwid = -minwid;
                }
                let mut k = 0;
                while k < t.len() && out.len() < out_end {
                    if fillable
                        && t[k] == b' '
                        && (!t.get(k + 1).is_some_and(u8::is_ascii_digit) || fillchar != '-')
                    {
                        out.extend(&fill);
                    } else {
                        out.push(t[k]);
                    }
                    k += 1;
                }
                if foldsignitem.is_some() {
                    let it = slot!(curitem);
                    it.kind = Kind::Highlight;
                    it.start = out.len();
                    it.minwid = 0;
                }
                while l < i64::from(minwid) && out.len() < out_end {
                    out.extend(&fill);
                    l += 1;
                }
            } else if num >= 0 {
                if out.len() + 20 > out_end {
                    break;
                }
                prevchar_isitem = true;
                let base: i64 = if hex { 16 } else { 10 };
                let mut num_chars = 1;
                let mut n = num;
                while n >= base {
                    num_chars += 1;
                    n /= base;
                }
                if opt_ch == b'V' {
                    num_chars += 1;
                }
                let prefix = if opt_ch == b'V' { "-" } else { "" };
                let mw = if opt_ch == b'V' { minwid - 1 } else { minwid };
                if num_chars > maxwid {
                    let mut nc = num_chars + 2;
                    let n_exp = nc - maxwid;
                    let mut num = num;
                    while nc > maxwid {
                        nc -= 1;
                        num /= base;
                    }
                    let first = fmt_num(num, 0, zeropad, hex);
                    let exp = fmt_num(i64::from(n_exp), 0, false, hex);
                    out.extend(format!("{prefix}{first}>{exp}").as_bytes());
                } else {
                    // `vim_snprintf_safelen`: what does not fit in the buffer is left out.
                    let text = format!(
                        "{prefix}{}",
                        fmt_num(num, mw.clamp(-(OUTLEN as i32), OUTLEN as i32), zeropad, hex)
                    );
                    out.extend(&text.as_bytes()[..text.len().min(out_end - out.len())]);
                }
            } else {
                slot!(curitem).kind = Kind::NormalEmpty;
            }
            if num >= 0 || (!itemisflag && s.as_deref().is_some_and(|t| !t.is_empty())) {
                prevchar_isflag = false;
            }
            curitem += 1;
            if left_align_num {
                let it = slot!(curitem);
                it.kind = Kind::Separate;
                it.start = out.len();
                curitem += 1;
            }
        }

        let mut width = cells_of(&out) as i64;
        if maxwidth > 0
            && width > maxwidth as i64
            && (stcp.is_none() || width > MAX_STCWIDTH as i64)
        {
            // The result is too long: it is truncated at a `%<` item, or at the start.
            stl_truncate(
                &mut width,
                0,
                maxwidth as i64,
                &fill,
                &mut items,
                0,
                &mut curitem,
                0,
                &mut out,
            );
        } else if width < maxwidth as i64 {
            // Room left: the `%=` items take it.
            stl_expand(
                &mut width,
                maxwidth as i64,
                Padding::None,
                out_end.saturating_sub(out.len()),
                &fill,
                &mut items,
                0,
                curitem,
                0,
                &mut out,
            );
        }
        let width = width as usize;
        let itemcnt = curitem;

        let mut hl = Vec::new();
        for it in &items[..itemcnt] {
            if matches!(
                it.kind,
                Kind::Highlight
                    | Kind::HighlightCombining
                    | Kind::HighlightFold
                    | Kind::HighlightSign
            ) {
                let item = match it.kind {
                    Kind::HighlightSign => b's',
                    Kind::HighlightFold => b'C',
                    Kind::HighlightCombining => b'$',
                    _ => 0,
                };
                hl.push(HlRec {
                    start: it.start,
                    userhl: it.minwid,
                    item,
                });
            }
        }
        let mut click_recs = Vec::new();
        if clicks {
            for it in &items[..itemcnt] {
                match it.kind {
                    Kind::TabPage => {
                        let def = if it.minwid == 0 {
                            ClickDef {
                                kind: 0,
                                tabnr: 0,
                                func: None,
                            }
                        } else if it.minwid > 0 {
                            ClickDef {
                                kind: 1,
                                tabnr: it.minwid,
                                func: None,
                            }
                        } else {
                            ClickDef {
                                kind: 2,
                                tabnr: -it.minwid,
                                func: None,
                            }
                        };
                        click_recs.push(ClickRec {
                            start: it.start,
                            def,
                        });
                    }
                    Kind::ClickFunc => click_recs.push(ClickRec {
                        start: it.start,
                        def: ClickDef {
                            kind: 3,
                            tabnr: it.minwid,
                            func: it.cmd.clone(),
                        },
                    }),
                    _ => {}
                }
            }
        }

        // An error leaves a display that would be drawn again for ever: the option goes back to its default.
        if self.scripts.emsg_count > did_emsg_before {
            match opt {
                StlOpt::StatusColumn => self.win.opts.fold.statuscolumn.clear(),
                // The option is set to an empty string in the scope the format came from (`set_option_direct`): the global 'statusline'
                // stays empty (no default is put back) until it is set again.
                StlOpt::Statusline { local: true } => self.win.opts.statusline.clear(),
                StlOpt::Statusline { local: false } => self.global_opts.statusline.clear(),
                StlOpt::Rulerformat => {
                    self.global_opts.rulerformat.clear();
                    self.buf.opts.rulerformat.clear();
                }
                StlOpt::Tabline => {
                    self.global_opts.tabline.clear();
                    self.buf.opts.tabline.clear();
                }
                StlOpt::Winbar { local: true } => self.win.opts.winbar.clear(),
                StlOpt::Winbar { local: false } => self.global_opts.winbar.clear(),
                StlOpt::None => {}
            }
        }
        let _ = &mut stcp;
        StlOut {
            text: String::from_utf8_lossy(&out).into_owned(),
            width,
            hl,
            clicks: click_recs,
        }
    }

    /// `eval_to_string_safe`: the value of an expression as a string, none after an error (the message is given).
    fn eval_stl_expr(&mut self, expr: &str) -> Option<String> {
        if expr.trim() == super::exmode::STC_ITEM {
            return Some(self.exmode_stc());
        }
        // `g:actual_curbuf` and `g:actual_curwin` are the current buffer and window, not those of the window the text is for.
        let (cur_win, cur_buf) = self.actual_cur.unwrap_or((self.win.id, self.buf.id));
        self.set_global_var(
            "actual_curbuf",
            super::script::Value::Str(cur_buf.to_string().into()),
        );
        self.set_global_var(
            "actual_curwin",
            super::script::Value::Str(cur_win.to_string().into()),
        );
        let r = self.eval(lua_item(expr));
        self.unset_global_var("actual_curbuf");
        self.unset_global_var("actual_curwin");
        match r {
            Ok(v) => self.string_chk(&v),
            Err(m) => {
                if !m.is_empty() {
                    self.error(m);
                }
                None
            }
        }
    }

    fn set_global_var(&self, name: &str, v: super::script::Value) {
        self.vars.borrow_mut().insert(name.into(), v);
    }

    fn unset_global_var(&self, name: &str) {
        self.vars.borrow_mut().remove(name);
    }

    /// The string of the value of a `%{}` item: a Number or a String as it is, the others as `string()` does; a Funcref or a Blob is
    /// an error (the message is given).
    fn string_chk(&mut self, v: &super::script::Value) -> Option<String> {
        use super::script::Value;
        match v {
            Value::Float(_) | Value::List(_) | Value::Dict(_) | Value::Bool(_) | Value::None => {
                Some(v.encode(super::script::value::Enc::String).0)
            }
            _ => match self.to_string(v) {
                Ok(s) => Some(s),
                Err(m) => {
                    self.error(m);
                    None
                }
            },
        }
    }

    /// The number a `v:` variable holds.
    pub(super) fn vim_var_int(&self, name: &str) -> i64 {
        match self.vim_vars.borrow().get(name) {
            Some(super::script::Value::Int(n)) => *n,
            _ => 0,
        }
    }

    pub(super) fn set_vim_var_nr(&self, name: &str, n: i64) {
        self.vim_vars
            .borrow_mut()
            .insert(name.into(), super::script::Value::Int(n));
    }
}

/// `getdigits_int`: the digits at `*i`; `def` when there are none, or a number that is too large.
fn getdigits(b: &[u8], i: &mut usize, def: i32) -> i32 {
    let mut n: i64 = 0;
    let start = *i;
    while *i < b.len() && b[*i].is_ascii_digit() {
        n = (n * 10 + i64::from(b[*i] - b'0')).min(i64::from(i32::MAX) + 1);
        *i += 1;
    }
    if *i == start || n > i64::from(i32::MAX) {
        def
    } else {
        n as i32
    }
}

use super::script::{Value, funcs::int, value::DictMap};

fn dict(items: Vec<(&str, Value)>) -> Value {
    let mut d = DictMap::new();
    for (k, v) in items {
        d.insert(k.into(), v);
    }
    Value::dict(d)
}

/// The type name `api_typename` gives in `Invalid 'key': expected X, got Y`.
fn api_type(v: &Value) -> &'static str {
    match v {
        Value::Int(_) => "Integer",
        Value::Float(_) => "Float",
        Value::Str(_) => "String",
        Value::List(_) => "Array",
        Value::Dict(_) => "Dict",
        Value::Bool(_) => "Boolean",
        Value::None => "nil",
        _ => "Object",
    }
}

/// `nvim_eval_statusline({str}, {opts})`.
pub(in crate::editor) fn f_nvim_eval_statusline(e: &mut Editor, a: &[Value]) -> Value {
    let err = |e: &mut Editor, m: String| {
        e.error(format!("E5555: API call: {m}"));
        int(0)
    };
    let Value::Str(fmt) = &a[0] else {
        return err(
            e,
            "Wrong type for argument 1 when calling nvim_eval_statusline, expecting String".into(),
        );
    };
    let Value::Dict(d) = &a[1] else {
        return err(e, "Wrong type for argument 2 when calling nvim_eval_statusline, expecting Dict(eval_statusline) *".into());
    };
    // The keys and their types (`api_dict_to_keydict`).
    let items: Vec<(String, Value)> = d
        .borrow()
        .iter()
        .map(|(k, v)| (k.to_string(), v.clone()))
        .collect();
    let (
        mut winid,
        mut maxwidth,
        mut fillchar,
        mut highlights,
        mut use_winbar,
        mut use_tabline,
        mut stc_lnum,
    ) = (None, None, None, false, false, false, None);
    let as_bool = |v: &Value| -> Option<bool> {
        match v {
            Value::Bool(b) => Some(*b),
            Value::Int(n) => Some(*n != 0),
            _ => None,
        }
    };
    for (k, v) in &items {
        match k.as_str() {
            "winid" => match v {
                Value::Int(n) => winid = Some(*n),
                _ => {
                    return err(
                        e,
                        format!("Invalid 'winid': expected Window, got {}", api_type(v)),
                    );
                }
            },
            "maxwidth" => match v {
                Value::Int(n) => maxwidth = Some(*n),
                _ => {
                    return err(
                        e,
                        format!("Invalid 'maxwidth': expected Integer, got {}", api_type(v)),
                    );
                }
            },
            "fillchar" => match v {
                Value::Str(t) => fillchar = Some(t.to_string()),
                _ => {
                    return err(
                        e,
                        format!("Invalid 'fillchar': expected String, got {}", api_type(v)),
                    );
                }
            },
            "highlights" | "use_winbar" | "use_tabline" => match as_bool(v) {
                Some(b) => match k.as_str() {
                    "highlights" => highlights = b,
                    "use_winbar" => use_winbar = b,
                    _ => use_tabline = b,
                },
                None => return err(e, format!("Invalid '{k}': expected boolean")),
            },
            "use_statuscol_lnum" => match v {
                Value::Int(n) => stc_lnum = Some(*n),
                _ => {
                    return err(
                        e,
                        format!(
                            "Invalid 'use_statuscol_lnum': expected Integer, got {}",
                            api_type(v)
                        ),
                    );
                }
            },
            _ => return err(e, format!("Invalid key: '{k}'")),
        }
    }
    if !fmt.starts_with("%!")
        && let Some(m) = check_stl_option(fmt)
    {
        return err(e, m);
    }
    let fillchar = match &fillchar {
        Some(t) => {
            let mut it = t.chars();
            match (it.next(), it.next()) {
                (Some(c), None) => Some(c),
                _ => return err(e, "Invalid 'fillchar': expected single character".into()),
            }
        }
        None => None,
    };
    let wid = match winid {
        None | Some(0) => e.win.id,
        Some(n) => match usize::try_from(n).ok().filter(|i| e.win_list().contains(i)) {
            Some(i) if !use_tabline => i,
            _ if use_tabline => e.win.id,
            _ => return err(e, format!("unknown winid {n}")),
        },
    };
    let mut use_bools = usize::from(use_winbar) + usize::from(use_tabline);
    let fmt = fmt.to_string();
    let r = e.with_window(wid, |e| -> Result<Value, String> {
        let lines = e.line_count() as i64;
        if let Some(n) = stc_lnum {
            if n <= 0 || n > lines {
                return Err("Invalid 'use_statuscol_lnum': out of range".into());
            }
            use_bools += 1;
        }
        if use_bools > 1 {
            return Err(
                "Can only use one of 'use_winbar', 'use_tabline' and 'use_statuscol_lnum'".into(),
            );
        }
        let mut stcp = None;
        let (mut stc_hl, mut scl_hl) = (String::new(), String::new());
        let mut fill = fillchar.unwrap_or('\0');
        if let Some(lnum) = stc_lnum {
            let row = (lnum - 1) as usize;
            let rs = e.row_signs(row);
            let cul = e.win.opts.cul_number() && row == e.cursorline_row();
            let cul_id = if cul {
                rs.as_ref().map_or(0, |r| r.cul_hl)
            } else {
                0
            };
            scl_hl = if cul { "CursorLineSign" } else { "SignColumn" }.into();
            let num_id = rs.as_ref().map_or(0, |r| r.num_hl);
            stc_hl = if num_id != 0 {
                e.hl_groups
                    .group_name(num_id as i64)
                    .unwrap_or("")
                    .to_string()
            } else if cul {
                "CursorLineNr".into()
            } else if e.win.opts.relativenumber {
                if row < e.win.line {
                    "LineNrAbove"
                } else {
                    "LineNrBelow"
                }
                .into()
            } else {
                "LineNr".into()
            };
            let w = e
                .win_rects()
                .iter()
                .find(|(id, _)| *id == e.win.id)
                .map_or(80, |(_, r)| r.w);
            let fdc = e.fdc_count().min(w.saturating_sub(1));
            // The line of the fold column is not set by the API: a fold never starts in it.
            let fold_cells = if fdc > 0 {
                e.fold_column_text_for(lnum, 0, fdc)
            } else {
                String::new()
            };
            stcp = Some(StatusCol {
                width: 0,
                sign_cul_id: cul_id,
                signs: rs,
                fdc,
                fold_cells,
            });
            let rel = e.rel_lnum_pub(row).abs();
            e.set_vim_var_nr("lnum", lnum);
            e.set_vim_var_nr("relnum", rel);
            e.set_vim_var_nr("virtnum", 0);
        } else if fill == '\0' && !use_tabline {
            let current = e.actual_cur.is_none_or(|(w, _)| w == wid);
            fill = if use_winbar {
                e.fillchar_pub("wbr", ' ')
            } else if current {
                e.fillchar_pub("stl", ' ')
            } else {
                e.fillchar_pub("stlnc", ' ')
            };
        }
        let width_default = if stc_lnum.is_some() {
            e.lead_cols() + e.num_cols(e.line_count(), e.win.rows)
        } else {
            e.win_rects()
                .iter()
                .find(|(id, _)| *id == e.win.id)
                .map_or(80, |(_, r)| r.w)
        };
        let maxwidth = maxwidth.map_or(width_default, |m| m.max(0) as usize);
        let out = e.build_stl_str_hl(&fmt, StlOpt::None, fill, maxwidth, stcp.as_mut(), false);
        let mut res = vec![("width", int(out.width as i64))];
        if highlights {
            let current = e.actual_cur.is_none_or(|(w, _)| w == wid);
            let dflt = if use_tabline {
                "TabLineFill".to_string()
            } else if use_winbar {
                if current { "WinBar" } else { "WinBarNC" }.to_string()
            } else if !stc_hl.is_empty() {
                stc_hl.clone()
            } else if current {
                "StatusLine".to_string()
            } else {
                "StatusLineNC".to_string()
            };
            let rec = |start: usize, group: &str, groups: Vec<String>| {
                dict(vec![
                    ("start", int(start as i64)),
                    ("group", Value::Str(group.to_string().into())),
                    (
                        "groups",
                        Value::list(groups.into_iter().map(|g| Value::Str(g.into())).collect()),
                    ),
                ])
            };
            let mut list = Vec::new();
            if out.hl.first().is_none_or(|h| h.start != 0) {
                list.push(rec(0, &dflt, vec![dflt.clone()]));
            }
            for h in &out.hl {
                let grp = if h.userhl == 0 {
                    dflt.clone()
                } else if h.userhl < 0 {
                    e.hl_groups
                        .group_name(i64::from(-h.userhl))
                        .unwrap_or("")
                        .to_string()
                } else {
                    format!("User{}", h.userhl)
                };
                let combine = match h.item {
                    b's' => scl_hl.clone(),
                    b'C' => grp.clone(),
                    _ => dflt.clone(),
                };
                let groups = if combine != grp {
                    vec![combine, grp.clone()]
                } else {
                    vec![grp.clone()]
                };
                list.push(rec(h.start, &grp, groups));
            }
            res.push(("highlights", Value::list(list)));
        }
        res.push(("str", Value::Str(out.text.into())));
        Ok(dict(res))
    });
    match r {
        Ok(v) => v,
        Err(m) => err(e, m),
    }
}

/// `get_trans_bufname`: the name of the buffer as `%f` shows it (`buf_spname` or the name with the home directory as `~`), unprintable
/// chars made printable.
pub(super) fn get_trans_bufname(b: &super::buffers::Buffer) -> String {
    let name = if b.path.is_none() || b.opts.bt_nofilename() || b.opts.buftype.starts_with('q') {
        b.name()
    } else {
        super::short_name(
            &b.path_name().unwrap_or_default(),
            &std::env::var("HOME").unwrap_or_default(),
        )
    };
    name.chars()
        .map(|c| graphemes::transchar(c).unwrap_or_else(|| c.to_string()))
        .collect()
}
