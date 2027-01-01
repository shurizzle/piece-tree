//! Windows (`:sp`, `:vs`, `Ctrl+W`): views of buffers laid out by a tree of splits.

use std::{cell::RefCell, mem};

use super::script::cmdline::{WSP_ABOVE, WSP_BELOW, WSP_BOT, WSP_ROOM, WSP_TOP, WSP_VERT};
use super::{
    Editor, MatchCache, Mode,
    buffers::{Buffer, Mark},
    ex, layout,
    options::WinOpts,
};

/// One view of a buffer: cursor and scroll state.
pub(super) struct Window {
    pub id: usize,
    /// `w_arg_idx`: the entry of the argument list this window is at.
    pub arg_idx: usize,
    /// `w_alist`: the argument list of the window, 0 for the global one, else the id of a local one (`:arglocal`).
    pub alist: usize,
    /// `w_arg_idx_invalid`: the window is not editing the file at its place in the argument list.
    pub arg_idx_invalid: bool,
    /// `w_scwidth`: the signs the sign column shows side by side, as of the last time the window was drawn or 'signcolumn' was set.
    pub scwidth: usize,
    /// `w_nrwidth_line_count`, `w_nrwidth_width` and `w_statuscol_line_count`: the width of the number column of a 'statuscolumn' and the
    /// number of lines it was worked out for (a `Cell`: it is asked where the window is only read).
    pub nrwidth_line_count: std::cell::Cell<usize>,
    pub nrwidth_width: std::cell::Cell<usize>,
    pub statuscol_line_count: std::cell::Cell<usize>,
    /// `w_statuscol_click_defs`: what a click on each cell of the 'statuscolumn' does, from the row of the first line.
    pub stc_click_defs: Vec<super::stl::ClickDef>,
    /// `w_status_click_defs`: what a click on each cell of the status line does.
    pub stl_click_defs: Vec<super::stl::ClickDef>,
    /// `w_winbar_click_defs`: what a click on each cell of the window bar does.
    pub winbar_click_defs: Vec<super::stl::ClickDef>,
    /// `w_ns_hl`: the highlight namespace of the window (`nvim_win_set_hl_ns()`, 'winhighlight'), -1 for the global one.
    pub ns_hl: i64,
    /// `w_ns_hl_winhl`: the namespace 'winhighlight' fills, 0 before it is first set.
    pub ns_hl_winhl: i64,
    /// The window `ns_hl` and `ns_hl_winhl` belong to: a window made as a copy of another starts with its own (`win_alloc`).
    pub ns_owner: usize,
    /// The value of 'winhighlight' `ns_hl` was last worked out from.
    pub ns_spec: String,
    /// `w_winbar_height`: 1 when the window bar is shown (`set_winbar_win`).
    pub winbar_height: isize,
    /// `w_status_height` of a float: 1 when its own 'statusline' is shown, 0 otherwise (`win_config_float`).
    pub status_height: isize,
    /// `w_alt_fnum`: the alternate buffer of this window (`#`, `Ctrl+^`).
    pub alt: Option<usize>,
    /// Id of the buffer shown.
    pub buf: usize,
    /// Cursor line and column, in chars.
    pub line: usize,
    pub col: usize,
    /// `w_curswant`: the virtual column (screen cells) kept across vertical moves; `usize::MAX` after `$`. Only
    /// meaningful while `want_set` is false.
    pub want_col: usize,
    /// A negative `w_curswant` (`nv_screengo` with 'cpoptions' `n`: the wanted column went left of the number column), the line and
    /// column the cursor was left on: it counts only while the cursor is still there and `want_col` is 0.
    pub want_neg: (isize, usize, usize),
    /// `w_set_curswant`: the cursor moved, so `want_col` is taken from it before the next command (`Editor::update_curswant`).
    pub want_set: bool,
    pub top: usize,
    /// Screen rows of line `top` scrolled off the top (a cursor line taller than the screen).
    pub top_sub: isize,
    pub left: usize,
    pub rows: usize,
    /// Text width of the last frame: the wrap width of `gj`/`gk`, `Ctrl-D`/`Ctrl-U`, `H`/`M`/`L`
    /// (`usize::MAX` before the first frame).
    pub text_w: usize,
    /// `w_view_width`: the width of the window in the last frame, the columns before the text too (`usize::MAX` before the first
    /// frame). `text_w` is at least 1; this says when the columns before the text take the whole window.
    pub width: usize,
    /// The width of the fold column `text_w` was worked out with (`'foldcolumn'` `auto` follows the nesting of the folds).
    pub fdc_seen: usize,
    /// `w_nrwidth`: the width of the number column the window was drawn with last (0 before the first frame).
    pub nr_seen: usize,
    /// Rows of the cursor line and of recent huge lines, kept between frames (`wrap`).
    pub layout: RefCell<layout::Layouts>,
    /// Highlight matches of the last frame: text version, pattern, lines, result.
    pub match_cache: RefCell<Option<MatchCache>>,
    /// What the last frame showed in each row, to tell the terminal what scrolled (`redraw.rs`).
    pub drawn: Option<super::redraw::Drawn>,
    /// The status line as it was made, and from what (`stl.rs`).
    pub stl_cache: Option<super::stl::StlCache>,
    /// The window bar as it was made (`stl.rs`).
    pub winbar_cache: Option<super::stl::StlCache>,
    /// The rows of the last frame as hashes (`redraw.rs`).
    pub row_hashes: Option<super::redraw::RowHashes>,
    /// Cursor byte offset while the window is parked, shifted by the edits made in other windows;
    /// `line`/`col` are recomputed from it when the window comes back.
    pub off: Mark,
    /// Jump list (`Ctrl+O`/`Ctrl+I`): buffer id and byte offset of each position jumped from,
    /// oldest first, shifted by edits; `jump_idx` is the entry the next `Ctrl+O` goes back from
    /// (`jumps.len()` when not moving through the list). The third value is the time of the jump (`fmark.timestamp`), which places a
    /// jump `ctxpop()` brings back.
    pub jumps: Vec<(usize, Mark, i64, Option<String>)>,
    /// ShaDa additional data of each jump, parallel to `jumps`.
    pub jump_add: Vec<super::buffers::AdditionalData>,
    pub jump_idx: usize,
    /// The tag stack (`w_tagstack`, at most `TAGSTACKSIZE` entries) and the entry the next tag goes to (`w_tagstackidx`).
    pub tagstack: Vec<super::tag::Taggy>,
    pub tagstackidx: usize,
    /// `w_llist`: the location list stack of the window; `w_llist_ref`: the one a location list window shows (ids of
    /// `QfState::stacks`).
    pub llist: Option<usize>,
    pub llist_ref: Option<usize>,
    /// Window-local options (`w_onebuf_opt`): what the window shows now, and (`all_opts`, `w_allbuf_opt`) the values a buffer
    /// that was never in this window gets. `:set` writes both, a modeline the first one only.
    pub opts: WinOpts,
    pub all_opts: WinOpts,
    /// `w:` variables.
    pub vars: super::script::Vars,
    /// `w_localdir` and `w_prevdir`: the directory of `:lcd` and the one before it.
    pub localdir: Option<String>,
    /// `w_pcmark`: the previous context mark `''` of the window (`GONE` is lnum 0, not set).
    pub pcmark: Mark,
    /// `w_prev_pcmark`: the context mark before it, for `checkpcmark`.
    pub prev_pcmark: Mark,
    pub prevdir: Option<String>,
    /// `w_wcol`, `w_wrow`: the cell the cursor was in the window the last time Neovim worked it out (`curs_columns`): at a redraw, and
    /// when the window changes its height.
    pub wcol: usize,
    pub wrow: isize,
    /// `w_fraction`, `w_prev_fraction_row`: where in the window the cursor is, to keep it there when the height changes.
    pub fraction: usize,
    pub prev_fraction_row: Option<isize>,
    /// `w_prev_height`, `w_prev_winrow`: the height (status row not counted) and the row the window had when 'splitkeep' last
    /// looked (`win_fix_scroll`).
    pub prev_height: usize,
    pub prev_winrow: usize,
    /// `w_do_win_fix_cursor`: the height changed with 'splitkeep' not `cursor`; the cursor may be out of the text shown until the
    /// window is entered (`win_fix_cursor`).
    pub do_fix_cursor: bool,
    /// The `w_valid` flags and the values they vouch for (`w_botline`, `w_cline_row`...).
    pub(super) view: super::topline::View,
    /// `w_scbind_pos`: the top line (with filler lines) 'scrollbind' last saw, the relative offset to the other windows.
    pub(super) scbind_pos: i64,
    /// `w_topfill` (no diff mode, so only what `winrestview()` set and `update_topline` takes away again).
    pub(super) topfill: i64,
    /// `w_last_width`, `w_last_height`, `w_last_topline`, `w_last_topfill`, `w_last_leftcol`, `w_last_skipcol`: the last snapshot
    /// `WinScrolled` and `WinResized` compare with.
    pub(super) last_scroll: [i64; 6],
    /// `w_cursor.coladd`: the cell offset of a virtual cursor position (past the end of the line or inside a Tab).
    pub coladd: usize,
    /// `w_folds`, `w_fold_manual`, `w_foldinvalid`.
    pub(super) fold: super::fold::FoldState,
    /// `w_match_head`: the matches, by priority; `w_next_match_id`.
    pub matches: Vec<super::script::hlfuncs::MatchItem>,
    pub next_match_id: i64,
    /// `w_config`: what the API set (`nvim_open_win()`, `nvim_win_set_config()`).
    pub config: super::float::WinConfig,
    /// `w_floating`, with where the float is and its size (`float.rs`).
    pub float: Option<super::float::Geom>,
    /// `w_grid.row_offset`, `w_grid.col_offset` as the last frame left them (`win_grid_alloc`): where a window of the layout is, the
    /// border of a float; 0 before the window is drawn.
    pub grid_off: (i64, i64),
    /// `w_float_is_info`: the float of `popup` in 'completeopt' (`win_float_create_preview`).
    pub float_is_info: bool,
}

const FRACTION_MULT: usize = 16384;

/// `e_not_allowed_to_change_window_layout_in_this_autocmd`.
pub(super) const E1312: &str = "E1312: Not allowed to change the window layout in this autocmd";
/// `e_autocmd_close`.
pub(super) const E813: &str = "E813: Cannot close autocmd window";

impl Window {
    pub fn new(id: usize, buf: usize) -> Self {
        Self {
            id,
            arg_idx: 0,
            alist: 0,
            arg_idx_invalid: false,
            scwidth: 0,
            nrwidth_line_count: std::cell::Cell::new(0),
            nrwidth_width: std::cell::Cell::new(0),
            statuscol_line_count: std::cell::Cell::new(0),
            stc_click_defs: Vec::new(),
            stl_click_defs: Vec::new(),
            winbar_click_defs: Vec::new(),
            ns_hl: -1,
            ns_hl_winhl: 0,
            ns_owner: 0,
            ns_spec: String::new(),
            winbar_height: 0,
            status_height: 0,
            alt: None,
            // `win_init_empty`: the context mark on line 1, the previous one not set.
            pcmark: Mark {
                line: 0,
                col: 0,
                coladd: 0,
            },
            prev_pcmark: Mark {
                line: super::changemarks::GONE,
                col: 0,
                coladd: 0,
            },
            buf,
            line: 0,
            col: 0,
            want_col: 0,
            want_neg: (0, 0, 0),
            want_set: true,
            top: 0,
            top_sub: 0,
            left: 0,
            rows: 1,
            text_w: usize::MAX,
            width: usize::MAX,
            fdc_seen: 0,
            nr_seen: 0,
            layout: RefCell::default(),
            match_cache: RefCell::default(),
            drawn: None,
            stl_cache: None,
            winbar_cache: None,
            row_hashes: None,
            off: Mark {
                line: 0,
                col: 0,
                coladd: 0,
            },
            jumps: Vec::new(),
            jump_add: Vec::new(),
            jump_idx: 0,
            tagstack: Vec::new(),
            tagstackidx: 0,
            llist: None,
            llist_ref: None,
            opts: WinOpts::default(),
            all_opts: WinOpts::default(),
            vars: super::script::new_vars(),
            localdir: None,
            prevdir: None,
            wcol: 0,
            wrow: 0,
            fraction: 0,
            prev_fraction_row: None,
            prev_height: 0,
            prev_winrow: 0,
            do_fix_cursor: false,
            view: Default::default(),
            topfill: 0,
            scbind_pos: 1,
            last_scroll: [0; 6],
            coladd: 0,
            fold: Default::default(),
            matches: Vec::new(),
            next_match_id: super::script::hlfuncs::FIRST_MATCH_ID,
            config: Default::default(),
            float: None,
            grid_off: (0, 0),
            float_is_info: false,
        }
    }

    /// Scroll and column memory, dropped when the window shows another buffer.
    pub fn reset_view(&mut self) {
        (
            self.top,
            self.top_sub,
            self.left,
            self.want_col,
            self.want_set,
        ) = (0, 0, 0, 0, true);
        // `enter_buffer`: `w_topline = 1`, `w_topfill = 0`.
        self.topfill = 0;
        // `win_init_empty`: the bottom line is 2 until the window is drawn.
        (self.view.botline, self.view.valid) = (2, 0);
    }
}

/// Screen area of a window, its status row included.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Rect {
    pub x: usize,
    pub y: usize,
    pub w: usize,
    pub h: usize,
}

/// What `:resize` and `Ctrl+W + - _ |` ask for.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum Resize {
    /// `Ctrl+W _`: all the rows there are (`Rows - min_set_ch`).
    Fill,
    To(usize),
    By(isize),
    Max,
}

/// A child of a split, with the rows (`Col`) or columns (`Row`) it asked for through `:resize` or
/// `Ctrl+W +`; without a size it shares what is left.
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct Child {
    pub node: Split,
    pub size: Option<usize>,
}

impl From<Split> for Child {
    fn from(node: Split) -> Self {
        Child { node, size: None }
    }
}

/// Window layout: `Row` children sit side by side (`:vs`), `Col` children are stacked (`:sp`).
/// Children share the space equally, unless they hold a size; side by side ones are separated
/// by a 1-column bar.
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) enum Split {
    Win(usize),
    Row(Vec<Child>),
    Col(Vec<Child>),
}

/// The height and width a window keeps (`winfixheight`, `winfixwidth`, the command-line window).
pub(super) type Fixed = (Option<usize>, Option<usize>);

/// Extents of the children along an axis of `total` cells: windows that keep a size first, then
/// the explicit sizes (scaled down when they do not fit), the rest shared equally. `min` is the
/// least a child gets; what is left over with every child sized goes to the last one.
fn lengths(
    total: usize,
    keeps: &[Option<usize>],
    asks: &[Option<usize>],
    min: usize,
) -> Vec<usize> {
    let n = keeps.len();
    let flexible = keeps.iter().filter(|k| k.is_none()).count();
    let mut out = vec![0; n];
    let mut left = total;
    for (o, k) in out.iter_mut().zip(keeps) {
        if let Some(h) = *k {
            *o = h.min(left.saturating_sub(flexible * min)).max(min);
            left = left.saturating_sub(*o);
        }
    }
    let explicit: Vec<usize> = (0..n)
        .filter(|&i| keeps[i].is_none() && asks[i].is_some())
        .collect();
    let autos: Vec<usize> = (0..n)
        .filter(|&i| keeps[i].is_none() && asks[i].is_none())
        .collect();
    let want: usize = explicit.iter().filter_map(|&i| asks[i]).sum();
    let room = left.saturating_sub(autos.len() * min);
    // Frames that add up to more than the area (`E36` left a status row without a frame) overflow it as in Neovim.
    if want <= room || (autos.is_empty() && explicit.len() == n) {
        for &i in &explicit {
            out[i] = asks[i].unwrap_or(min);
        }
        left = left.saturating_sub(want);
    } else {
        let mut used = 0;
        for (k, &i) in explicit.iter().enumerate() {
            let a = asks[i].unwrap_or(min);
            out[i] = if k + 1 == explicit.len() {
                room.saturating_sub(used).max(min)
            } else {
                (a * room / want).max(min)
            };
            used += out[i];
        }
        left = left.saturating_sub(room);
    }
    if let Some((&last, rest)) = autos.split_last() {
        let each = left / autos.len();
        for &i in rest {
            out[i] = each;
        }
        out[last] = left - each * rest.len();
    } else if n > 0 && !(explicit.len() == n && want <= room) {
        // With every size given the frames can add up to less than the area: Neovim leaves the rows unused (`Editor::top_h`).
        out[n - 1] += left;
    }
    out
}

/// What `Split::halve` needs to know of the rows: the status row of the new window and its text rows.
#[derive(Clone, Copy)]
pub struct Halve {
    pub new_below: usize,
    pub new_text: usize,
}

impl Split {
    #[cfg(test)]
    pub fn row(nodes: Vec<Split>) -> Split {
        Split::Row(nodes.into_iter().map(Child::from).collect())
    }

    #[cfg(test)]
    pub fn col(nodes: Vec<Split>) -> Split {
        Split::Col(nodes.into_iter().map(Child::from).collect())
    }

    /// Window ids in layout order (`Ctrl+W w`).
    pub fn leaves(&self, out: &mut Vec<usize>) {
        match self {
            Split::Win(id) => out.push(*id),
            Split::Row(v) | Split::Col(v) => v.iter().for_each(|c| c.node.leaves(out)),
        }
    }

    /// `frame2win`: the first window of the frame.
    pub fn first_leaf(&self) -> usize {
        match self {
            Split::Win(id) => *id,
            Split::Row(v) | Split::Col(v) => v[0].node.first_leaf(),
        }
    }

    /// `frame_fixed_height`: a column is fixed when every child is, a row when one is.
    fn fixed_h(&self, f: &dyn Fn(usize) -> Fixed) -> bool {
        match self {
            Split::Win(id) => f(*id).0.is_some(),
            Split::Row(v) => v.iter().any(|c| c.node.fixed_h(f)),
            Split::Col(v) => v.iter().all(|c| c.node.fixed_h(f)),
        }
    }

    /// `frame_fixed_width`.
    fn fixed_w(&self, f: &dyn Fn(usize) -> Fixed) -> bool {
        match self {
            Split::Win(id) => f(*id).1.is_some(),
            Split::Col(v) => v.iter().any(|c| c.node.fixed_w(f)),
            Split::Row(v) => v.iter().all(|c| c.node.fixed_w(f)),
        }
    }

    /// `win_altframe`: the first window of the frame that gets the room of window `id` when it closes, and becomes the current
    /// window then. The next frame by default, the previous one with 'splitbelow' (in a column) or 'splitright' (in a row), or
    /// when the next one keeps its size and the previous one does not.
    pub fn altframe(
        &self,
        id: usize,
        splitbelow: bool,
        splitright: bool,
        f: &dyn Fn(usize) -> Fixed,
    ) -> Option<usize> {
        let row = matches!(self, Split::Row(_));
        let (Split::Row(v) | Split::Col(v)) = self else {
            return None;
        };
        if let Some(i) = v.iter().position(|c| c.node == Split::Win(id)) {
            let t = if i == 0 {
                1
            } else if i + 1 == v.len() {
                i - 1
            } else {
                let (mut t, mut o) = (i + 1, i - 1);
                if (!row && splitbelow) || (row && splitright) {
                    std::mem::swap(&mut t, &mut o);
                }
                let fixed = if row {
                    v[t].node.fixed_w(f) && !v[o].node.fixed_w(f)
                } else {
                    v[t].node.fixed_h(f) && !v[o].node.fixed_h(f)
                };
                if fixed { o } else { t }
            };
            return Some(v[t].node.first_leaf());
        }
        v.iter()
            .find_map(|c| c.node.altframe(id, splitbelow, splitright, f))
    }

    /// The frames from the root down to window `id`: each one's children, the index of the one on the way, and whether it is a row.
    fn ancestors<'a>(&'a self, id: usize, out: &mut Vec<(&'a [Child], usize, bool)>) -> bool {
        let (Split::Row(v) | Split::Col(v)) = self else {
            return false;
        };
        let row = matches!(self, Split::Row(_));
        for (i, c) in v.iter().enumerate() {
            out.push((v, i, row));
            if c.node == Split::Win(id) || c.node.ancestors(id, out) {
                return true;
            }
            out.pop();
        }
        false
    }

    /// `win_vert_neighbor` (`vertical`) and `win_horz_neighbor`: the window `count` frames up or down (left or right) of `from`;
    /// where a frame holds a row of windows (a column) the one at the cursor cell `at` is taken.
    pub fn neighbor_of(
        &self,
        from: usize,
        vertical: bool,
        backward: bool,
        count: usize,
        rects: &[(usize, Rect)],
        at: (usize, usize),
    ) -> usize {
        let rect = |id: usize| rects.iter().find(|(i, _)| *i == id).map(|(_, r)| *r);
        let mut found = from;
        for _ in 0..count {
            let mut anc = Vec::new();
            self.ancestors(found, &mut anc);
            // Up the tree to a frame with a neighbour on the right axis.
            let mut next: Option<&Split> = None;
            while let Some(&(v, i, row)) = anc.last() {
                let n = if backward {
                    i.checked_sub(1).map(|j| &v[j].node)
                } else {
                    v.get(i + 1).map(|c| &c.node)
                };
                if row != vertical && n.is_some() {
                    next = n;
                    break;
                }
                anc.pop();
            }
            let Some(mut nfr) = next else { return found };
            // Down to a window.
            loop {
                let (Split::Row(v) | Split::Col(v)) = nfr else {
                    if let Split::Win(w) = nfr {
                        found = *w;
                    }
                    break;
                };
                let row = matches!(nfr, Split::Row(_));
                let mut k = 0;
                // The frame at the cursor column (going vertically through a row) or row (horizontally through a column).
                if vertical == row {
                    while k + 1 < v.len() {
                        let first = v[k].node.first_leaf();
                        let Some(r) = rect(first) else { break };
                        let end = if vertical {
                            r.x + v[k].node.extent(rects, true) + 1
                        } else {
                            r.y + v[k].node.extent(rects, false)
                        };
                        if end <= if vertical { at.0 } else { at.1 } {
                            k += 1;
                        } else {
                            break;
                        }
                    }
                }
                if vertical != row && backward {
                    k = v.len() - 1;
                }
                nfr = &v[k].node;
            }
        }
        found
    }

    /// Puts window `new` before window `at` (after it with `after`: 'splitbelow', 'splitright'), side by side when `row`.
    pub fn insert(&mut self, at: usize, new: usize, row: bool, after: bool) -> bool {
        let same = matches!(self, Split::Row(_)) == row;
        match self {
            Split::Win(id) if *id == at => {
                let pair = if after {
                    vec![Split::Win(at).into(), Split::Win(new).into()]
                } else {
                    vec![Split::Win(new).into(), Split::Win(at).into()]
                };
                *self = if row {
                    Split::Row(pair)
                } else {
                    Split::Col(pair)
                };
                true
            }
            Split::Win(_) => false,
            Split::Row(v) | Split::Col(v) => {
                if same && let Some(i) = v.iter().position(|c| c.node == Split::Win(at)) {
                    v.insert(i + usize::from(after), Split::Win(new).into());
                    return true;
                }
                v.iter_mut().any(|c| c.node.insert(at, new, row, after))
            }
        }
    }

    /// Puts window `new` on the far side of the whole layout (`win_split_ins` with `WSP_TOP`/`WSP_BOT`): in the top split when it has the
    /// layout wanted (`row`: a row of windows), else around it.
    pub fn insert_toplevel(&mut self, new: usize, row: bool, top: bool) {
        let same = !matches!(self, Split::Win(_)) && matches!(self, Split::Row(_)) == row;
        if same {
            let (Split::Row(v) | Split::Col(v)) = self else {
                unreachable!("same layout")
            };
            if top {
                v.insert(0, Split::Win(new).into());
            } else {
                v.push(Split::Win(new).into());
            }
        } else {
            let old = std::mem::replace(self, Split::Win(0));
            let pair = if top {
                vec![Split::Win(new).into(), old.into()]
            } else {
                vec![old.into(), Split::Win(new).into()]
            };
            *self = if row {
                Split::Row(pair)
            } else {
                Split::Col(pair)
            };
        }
    }

    /// Removes window `id`; a split left with one child becomes that child. The root window
    /// alone is never removed.
    /// With `give` (the layout on screen, when `equalalways` is off) the sizes stay and the next
    /// sibling (the previous one for the last) takes the room of the window.
    pub fn remove(&mut self, id: usize, give: Option<&[(usize, Rect)]>) -> bool {
        let row = matches!(self, Split::Row(_));
        let (Split::Row(v) | Split::Col(v)) = self else {
            return false;
        };
        if let Some(i) = v.iter().position(|c| c.node == Split::Win(id)) {
            if let Some(rects) = give {
                let mut ext: Vec<usize> = v.iter().map(|c| c.node.extent(rects, row)).collect();
                let to = if i + 1 < v.len() { i + 1 } else { i - 1 };
                ext[to] += ext[i] + usize::from(row);
                v.remove(i);
                ext.remove(i);
                for (c, e) in v.iter_mut().zip(ext) {
                    c.size = Some(e);
                }
            } else {
                v.remove(i);
            }
        } else if !v.iter_mut().any(|c| c.node.remove(id, give)) {
            return false;
        }
        if v.len() == 1 {
            *self = v.pop().expect("one child").node;
        }
        self.flatten();
        true
    }

    /// A split that holds a split of its own direction takes its children (a frame whose only child went is replaced by it, and
    /// two nested columns are one: `winframe_remove`).
    fn flatten(&mut self) {
        let row = matches!(self, Split::Row(_));
        let (Split::Row(v) | Split::Col(v)) = self else {
            return;
        };
        let mut out = Vec::with_capacity(v.len());
        for mut c in std::mem::take(v) {
            c.node.flatten();
            match c.node {
                Split::Row(inner) if row => out.extend(inner),
                Split::Col(inner) if !row => out.extend(inner),
                _ => out.push(c),
            }
        }
        *v = out;
    }

    /// Each window's area inside `r`; `fixed` gives the size a window keeps, if any.
    #[cfg(test)]
    pub fn rects(
        &self,
        r: Rect,
        fixed: &dyn Fn(usize) -> Fixed,
        mins: (usize, usize),
        out: &mut Vec<(usize, Rect)>,
    ) {
        self.rects_dh(r, fixed, mins, &|_| 0, out);
    }

    /// `rects`, for windows that are `dh(id)` rows higher than their frame (`Editor::dh`).
    pub fn rects_dh(
        &self,
        r: Rect,
        fixed: &dyn Fn(usize) -> Fixed,
        mins: (usize, usize),
        dh: &dyn Fn(usize) -> isize,
        out: &mut Vec<(usize, Rect)>,
    ) {
        let (Split::Row(v) | Split::Col(v)) = self else {
            if let Split::Win(id) = self {
                out.push((
                    *id,
                    Rect {
                        h: (r.h as isize + dh(*id)).max(0) as usize,
                        ..r
                    },
                ));
            }
            return;
        };
        let row = matches!(self, Split::Row(_));
        let n = v.len();
        let keeps: Vec<Option<usize>> = v
            .iter()
            .map(|c| match c.node {
                Split::Win(id) => {
                    if row {
                        fixed(id).1
                    } else {
                        fixed(id).0
                    }
                }
                _ => None,
            })
            .collect();
        let asks: Vec<Option<usize>> = v.iter().map(|c| c.size).collect();
        if row {
            let lens = lengths(r.w.saturating_sub(n - 1), &keeps, &asks, mins.1);
            let mut x = r.x;
            for (c, w) in v.iter().zip(lens) {
                c.node.rects_dh(Rect { x, w, ..r }, fixed, mins, dh, out);
                x += w + 1;
            }
        } else {
            let lens = lengths(r.h, &keeps, &asks, mins.0);
            let mut y = r.y;
            for (c, h) in v.iter().zip(lens) {
                c.node.rects_dh(Rect { y, h, ..r }, fixed, mins, dh, out);
                y += h;
            }
        }
    }

    /// After `insert(at, new, row)` without `equalalways`: the new window takes half of what `at`
    /// had (`rects` is the layout before), the other windows keep their size.
    pub fn halve(
        &mut self,
        at: usize,
        new: usize,
        rects: &[(usize, Rect)],
        row: bool,
        rows: Halve,
    ) -> bool {
        let Halve {
            new_below,
            new_text,
        } = rows;
        let is_row = matches!(self, Split::Row(_));
        let (Split::Row(v) | Split::Col(v)) = self else {
            return false;
        };
        if is_row == row
            && let Some(i) = v.iter().position(|c| c.node == Split::Win(new))
            && let Some(j) = [i + 1, i.wrapping_sub(1)]
                .into_iter()
                .find(|&j| v.get(j).is_some_and(|c| c.node == Split::Win(at)))
        {
            let mut ext: Vec<usize> = v
                .iter()
                .map(|c| {
                    if c.node == Split::Win(new) {
                        0
                    } else {
                        c.node.extent(rects, row)
                    }
                })
                .collect();
            let old = ext[j];
            // `win_split_ins`: the new window takes half of the text rows or columns of `at` (a row: the bar between them is one
            // more column); a column also gives it a status row.
            let (n, o) = if row {
                let n = new_text.max(1);
                (n, old.saturating_sub(n + 1).max(1))
            } else {
                let n = new_text.max(1) + new_below;
                (n, old.saturating_sub(n))
            };
            ext[i] = n;
            ext[j] = o;
            for (c, e) in v.iter_mut().zip(ext) {
                c.size = Some(e);
            }
            return true;
        }
        v.iter_mut()
            .any(|c| c.node.halve(at, new, rects, row, rows))
    }

    /// Whether window `id` touches the bottom of the layout (`is_bottom_win`): the last frame of every column it is in.
    pub fn at_bottom(&self, id: usize) -> bool {
        match self {
            Split::Win(w) => *w == id,
            Split::Row(v) => v.iter().any(|c| c.node.at_bottom(id)),
            Split::Col(v) => v.last().is_some_and(|c| c.node.at_bottom(id)),
        }
    }

    /// The leaf windows next to window `at` in its parent frame, and whether the parent is a row (`oldwin->w_frame->fr_parent`).
    pub fn leaf_siblings(&self, at: usize) -> Option<(bool, Vec<usize>)> {
        let (Split::Row(v) | Split::Col(v)) = self else {
            return None;
        };
        if v.iter().any(|c| c.node == Split::Win(at)) {
            let sib = v
                .iter()
                .filter_map(|c| {
                    if let Split::Win(w) = c.node {
                        (w != at).then_some(w)
                    } else {
                        None
                    }
                })
                .collect();
            return Some((matches!(self, Split::Row(_)), sib));
        }
        v.iter().find_map(|c| c.node.leaf_siblings(at))
    }

    /// `curwin->w_frame->fr_parent == win_frame` of `win_close`: whether, once window `gone` is closed (and the frame it was in
    /// flattened), the parent frame it was in (which stays when it keeps a layout of its own) is the parent of window `cur`.
    pub fn closed_parent_is_parent_of(&self, gone: usize, cur: usize) -> bool {
        self.closed_parent_in(gone, cur, None)
    }

    /// `closed_parent_is_parent_of` for a node whose parent has the layout `up` (`Some(true)`: a row).
    fn closed_parent_in(&self, gone: usize, cur: usize, up: Option<bool>) -> bool {
        let (Split::Row(v) | Split::Col(v)) = self else {
            return false;
        };
        let row = matches!(self, Split::Row(_));
        if let Some(i) = v.iter().position(|c| c.node == Split::Win(gone)) {
            if v.len() >= 3 {
                return v.iter().any(|c| c.node == Split::Win(cur));
            }
            // The frame next to it takes the place of the parent: the parent stays when that one has a layout, unless the frame above has
            // the same layout (then they are merged and the parent is freed).
            return match &v[1 - i].node {
                Split::Win(_) => false,
                other @ (Split::Row(k) | Split::Col(k)) => {
                    up != Some(matches!(other, Split::Row(_)))
                        && k.iter().any(|c| c.node == Split::Win(cur))
                }
            };
        }
        v.iter()
            .any(|c| c.node.closed_parent_in(gone, cur, Some(row)))
    }

    /// Whether the parent of window `id` is a column.
    pub fn parent_is_col(&self, id: usize) -> bool {
        let (Split::Row(v) | Split::Col(v)) = self else {
            return false;
        };
        if v.iter().any(|c| c.node == Split::Win(id)) {
            return matches!(self, Split::Col(_));
        }
        v.iter().any(|c| c.node.parent_is_col(id))
    }

    /// `stl_connected`: whether the status line of window `id` goes on in the window on its right (a frame after it in a row, before a
    /// frame after it in a column).
    pub fn stl_connected(&self, id: usize) -> bool {
        fn walk(s: &Split, id: usize, out: &mut Vec<(bool, bool)>) -> bool {
            match s {
                Split::Win(w) => *w == id,
                Split::Row(v) | Split::Col(v) => {
                    for (i, c) in v.iter().enumerate() {
                        if walk(&c.node, id, out) {
                            out.push((matches!(s, Split::Row(_)), i + 1 < v.len()));
                            return true;
                        }
                    }
                    false
                }
            }
        }
        let mut steps = Vec::new();
        walk(self, id, &mut steps);
        for (row, next) in steps {
            if next {
                return row;
            }
        }
        false
    }

    /// `win_split_dir`: whether the parent of window `id` is a row, and whether a frame comes after the window's; None at the top.
    pub fn split_dir_of(&self, id: usize) -> Option<(bool, bool)> {
        let (Split::Row(v) | Split::Col(v)) = self else {
            return None;
        };
        if let Some(i) = v.iter().position(|c| c.node == Split::Win(id)) {
            return Some((matches!(self, Split::Row(_)), i + 1 < v.len()));
        }
        v.iter().find_map(|c| c.node.split_dir_of(id))
    }

    /// How many frames the parent of window `id` has, and whether it is a row.
    pub fn parent_len(&self, id: usize) -> Option<(bool, usize)> {
        let (Split::Row(v) | Split::Col(v)) = self else {
            return None;
        };
        if v.iter().any(|c| c.node == Split::Win(id)) {
            return Some((matches!(self, Split::Row(_)), v.len()));
        }
        v.iter().find_map(|c| c.node.parent_len(id))
    }

    /// The children of the frame that holds window `id` as one of them, and its place among them.
    fn parent_of(&mut self, id: usize) -> Option<(&mut Vec<Child>, usize)> {
        let (Split::Row(v) | Split::Col(v)) = self else {
            return None;
        };
        if let Some(i) = v.iter().position(|c| c.node == Split::Win(id)) {
            return Some((v, i));
        }
        v.iter_mut().find_map(|c| c.node.parent_of(id))
    }

    /// `win_exchange`: window `cur` and the next one (the previous for the last; the one that is `count`th in the row or column when
    /// there is a count) change places, each with its size. The other window is returned, None when they cannot.
    /// Adds `delta` rows to the frame of window `id` when it is a child of a column (`frame_fix_height`); false when it is not.
    pub fn add_height(&mut self, id: usize, delta: isize) -> bool {
        let row = matches!(self, Split::Row(_));
        let (Split::Row(v) | Split::Col(v)) = self else {
            return false;
        };
        if let Some(c) = v.iter_mut().find(|c| c.node == Split::Win(id)) {
            if row {
                return false;
            }
            c.size = c.size.map(|s| (s as isize + delta).max(0) as usize);
            return true;
        }
        v.iter_mut().any(|c| c.node.add_height(id, delta))
    }

    /// `win_move_after`: window `win1` goes right after `win2`, with its size; false (and nothing moves) when they are not in the same
    /// row or column (`fr_parent`).
    pub fn move_after(&mut self, win1: usize, win2: usize) -> bool {
        if win1 == win2 {
            return true;
        }
        let Some((v, i)) = self.parent_of(win1) else {
            return false;
        };
        let Some(j) = v.iter().position(|c| c.node == Split::Win(win2)) else {
            return false;
        };
        if j + 1 != i {
            let c = v.remove(i);
            let j = if i < j { j - 1 } else { j };
            v.insert(j + 1, c);
        }
        true
    }

    pub fn exchange(&mut self, cur: usize, count: usize) -> Option<usize> {
        let (v, i) = self.parent_of(cur)?;
        let j = if count > 0 {
            count - 1
        } else if i + 1 < v.len() {
            i + 1
        } else {
            i.checked_sub(1)?
        };
        // Only a window can be exchanged with a window, not a frame that holds windows.
        let Split::Win(other) = v.get(j)?.node else {
            return None;
        };
        if other == cur {
            return None;
        }
        v.swap(i, j);
        Some(other)
    }

    /// `win_rotate`: the windows of the row or column that holds `cur` move one place, the first becoming the last (`upwards`) or the
    /// last the first; `Err` when a frame of it holds more than a window.
    pub fn rotate(&mut self, cur: usize, upwards: bool, count: usize) -> Result<(), ()> {
        let Some((v, _)) = self.parent_of(cur) else {
            return Ok(());
        };
        if v.iter().any(|c| !matches!(c.node, Split::Win(_))) {
            return Err(());
        }
        for _ in 0..count {
            if upwards {
                v.rotate_left(1)
            } else {
                v.rotate_right(1)
            }
        }
        Ok(())
    }

    /// Rows or columns the leaves of this node cover on screen.
    fn extent(&self, rects: &[(usize, Rect)], width: bool) -> usize {
        let mut ids = Vec::new();
        self.leaves(&mut ids);
        let spans = rects
            .iter()
            .filter(|(id, _)| ids.contains(id))
            .map(|(_, r)| {
                if width {
                    (r.x, r.x + r.w)
                } else {
                    (r.y, r.y + r.h)
                }
            });
        let (lo, hi) = spans.fold((usize::MAX, 0), |(lo, hi), (a, b)| (lo.min(a), hi.max(b)));
        hi.saturating_sub(lo)
    }

    /// Every child back to its equal share (`Ctrl+W =`, a new or closed window).
    pub fn equalize(&mut self) {
        if let Split::Row(v) | Split::Col(v) = self {
            for c in v {
                c.size = None;
                c.node.equalize();
            }
        }
    }
}

/// What `win_equal` reads: the options, the status rows, the window that will be current, and the sizes the frames have.
pub(super) struct EqualCtx<'a> {
    pub wiw: i64,
    pub wmw: i64,
    pub wh: i64,
    pub wmh: i64,
    /// `w_status_height` of every window: 1 or 0.
    pub below: &'a dyn Fn(usize) -> i64,
    /// `w_winbar_height` of every window: 1 or 0.
    pub above: &'a dyn Fn(usize) -> i64,
    /// The global 'winbar' is set (`global_winbar_height() > 0`).
    pub global_winbar: bool,
    /// `'laststatus'` is 0: the bottom window has no status row, which counts as a row of its own.
    pub ls0: bool,
    /// `'laststatus'` is 3: every column of frames counts a row for a window without status row or separator (`win_equal_rec`: `else if
    /// (global_stl_height() > 0) extra_sep = 1`, not only for the bottom). The bottom ones have it in the layout (see `win_area`).
    pub ls3: bool,
    /// `cmdline_row`: the rows of the screen above the command line.
    pub cmdline_row: i64,
    /// `next_curwin`.
    pub next: usize,
    /// `current`: only the frame of `next` is done (the others keep their size).
    pub current: bool,
    /// `dir`: `'v'` heights, `'h'` widths, `'b'` both.
    pub dir: char,
    pub fixed: &'a dyn Fn(usize) -> Fixed,
    /// The windows as they were laid out before the split or the close: their sizes are the `fr_width` and `fr_height` of the frames.
    pub before: &'a [(usize, Rect)],
}

/// `get_maximum_wincount` of a column of frames: how many windows fit in `height` rows.
fn max_wincount_col(v: &[Child], cx: &EqualCtx, mut height: i64) -> i64 {
    if cx.global_winbar {
        return height / (cx.wmh + 2);
    }
    let mut total = 0;
    for c in v {
        let each = cx.wmh + 1 + (cx.above)(c.node.first_leaf());
        if height < each {
            break;
        }
        height -= each;
        total += 1;
    }
    total + height / (cx.wmh + 1)
}

/// `get_maximum_wincount` of frame `node`: how many windows of it fit in `height` rows.
fn max_wincount(node: &Split, cx: &EqualCtx, height: i64) -> i64 {
    match node {
        Split::Col(v) => max_wincount_col(v, cx, height),
        _ => height / (cx.wmh + 1 + (cx.above)(node.first_leaf())),
    }
}

impl Split {
    fn kids(&self) -> &[Child] {
        match self {
            Split::Win(_) => &[],
            Split::Row(v) | Split::Col(v) => v,
        }
    }

    /// `frame_has_win`.
    fn has_win(&self, id: usize) -> bool {
        match self {
            Split::Win(w) => *w == id,
            _ => self.kids().iter().any(|c| c.node.has_win(id)),
        }
    }

    /// `frame_fixed_height`: a window with `'winfixheight'`; a row of frames when one is fixed, a column when all are.
    fn fixed_height(&self, cx: &EqualCtx) -> bool {
        match self {
            Split::Win(id) => (cx.fixed)(*id).0.is_some(),
            Split::Row(v) => v.iter().any(|c| c.node.fixed_height(cx)),
            Split::Col(v) => v.iter().all(|c| c.node.fixed_height(cx)),
        }
    }

    /// `frame_fixed_width`.
    fn fixed_width(&self, cx: &EqualCtx) -> bool {
        match self {
            Split::Win(id) => (cx.fixed)(*id).1.is_some(),
            Split::Col(v) => v.iter().any(|c| c.node.fixed_width(cx)),
            Split::Row(v) => v.iter().all(|c| c.node.fixed_width(cx)),
        }
    }

    /// `frame_minheight`: `special` gives `'winheight'` to `next_curwin`.
    fn min_height(&self, cx: &EqualCtx, special: bool) -> i64 {
        match self {
            Split::Win(id) => {
                (if special && *id == cx.next {
                    cx.wh
                } else {
                    cx.wmh
                }) + (cx.below)(*id)
                    + (cx.above)(*id)
            }
            Split::Row(v) => v
                .iter()
                .map(|c| c.node.min_height(cx, special))
                .max()
                .unwrap_or(0),
            Split::Col(v) => v.iter().map(|c| c.node.min_height(cx, special)).sum(),
        }
    }

    /// `frame_minwidth`; `right`: the frame ends at the right edge of the screen, so its windows have no separator column.
    fn min_width(&self, cx: &EqualCtx, special: bool, right: bool) -> i64 {
        match self {
            Split::Win(id) => {
                (if special && *id == cx.next {
                    cx.wiw
                } else {
                    cx.wmw
                }) + i64::from(!right)
            }
            Split::Col(v) => v
                .iter()
                .map(|c| c.node.min_width(cx, special, right))
                .max()
                .unwrap_or(0),
            Split::Row(v) => v
                .iter()
                .enumerate()
                .map(|(i, c)| c.node.min_width(cx, special, right && i + 1 == v.len()))
                .sum(),
        }
    }

    /// The `fr_width` and `fr_height` the frame has before the layout changes: the extent of its windows that were laid out (a
    /// window that has a right neighbour counts its separator column); None when none of them was.
    fn old_extent(&self, cx: &EqualCtx, right: bool) -> Option<(i64, i64)> {
        let mut ids = Vec::new();
        self.leaves(&mut ids);
        let rs: Vec<&Rect> = cx
            .before
            .iter()
            .filter(|(id, _)| ids.contains(id))
            .map(|(_, r)| r)
            .collect();
        let (x0, x1) = (
            rs.iter().map(|r| r.x).min()?,
            rs.iter().map(|r| r.x + r.w).max()?,
        );
        let (y0, y1) = (
            rs.iter().map(|r| r.y).min()?,
            rs.iter().map(|r| r.y + r.h).max()?,
        );
        Some(((x1 - x0) as i64 + i64::from(!right), (y1 - y0) as i64))
    }

    /// `win_equal(next_curwin, current, dir)` on the whole layout in `screen`.
    pub(super) fn win_equal(&mut self, cx: &EqualCtx, screen: Rect) {
        self.equal_rec(
            cx,
            screen.y as i64,
            screen.w as i64,
            screen.h as i64,
            true,
            true,
        );
    }

    /// `win_equal_rec`: sizes (as `fr_width` and `fr_height`: a window that is not at the right edge counts its separator column,
    /// and its status row is part of its height) spread over the frames. A child stores its size as `rects` wants it: without the
    /// separator column in a row. `top`: this is the top frame.
    ///
    /// shortcut: no global status line and no floating window, so the heights have no part for them.
    fn equal_rec(
        &mut self,
        cx: &EqualCtx,
        row: i64,
        width: i64,
        height: i64,
        right: bool,
        top: bool,
    ) {
        let is_row = matches!(self, Split::Row(_));
        let (Split::Row(v) | Split::Col(v)) = self else {
            return;
        };
        let k = v.len();
        struct Info {
            n: i64,
            m: i64,
            has: bool,
            fixed: bool,
            old: Option<i64>,
            last: bool,
            right: bool,
        }
        let infos: Vec<Info> = v
            .iter()
            .enumerate()
            .map(|(i, c)| {
                let (last, r) = (i + 1 == k, right && (i + 1 == k || !is_row));
                let nd = &c.node;
                if is_row {
                    Info {
                        n: nd.min_width(cx, false, r),
                        m: nd.min_width(cx, true, r),
                        has: nd.has_win(cx.next),
                        fixed: nd.fixed_width(cx),
                        old: nd.old_extent(cx, r).map(|e| e.0),
                        last,
                        right: r,
                    }
                } else {
                    Info {
                        n: nd.min_height(cx, false),
                        m: nd.min_height(cx, true),
                        has: nd.has_win(cx.next),
                        fixed: nd.fixed_height(cx),
                        old: nd.old_extent(cx, r).map(|e| e.1),
                        last,
                        right: r,
                    }
                }
            })
            .collect();
        let (min_one, win_min, win_cur) = if is_row {
            (cx.wmw + 1, cx.wmw, cx.wiw)
        } else {
            (cx.wmh + 1, cx.wmh, cx.wh)
        };
        let (equalize, along) = if is_row {
            (cx.dir != 'v', width)
        } else {
            (cx.dir != 'h', height)
        };
        // The number of windows that fit in `size` of a frame `nd` of this node.
        let count_of = |nd: &Child, size: i64| {
            if is_row {
                size / min_one
            } else {
                max_wincount(&nd.node, cx, size)
            }
        };
        let (mut totwincount, mut room, mut next_size, mut has_next) = (0, 0, 0, false);
        let mut newsize = vec![0; k];
        if equalize {
            // The most windows that fit, and the room left for them when `next_curwin` has what `'winwidth'` or `'winheight'` say.
            let n: i64 = infos.iter().map(|i| i.n).sum();
            let extra_sep = if is_row {
                i64::from(right)
            } else {
                i64::from(row + height >= cx.cmdline_row && cx.ls0 || cx.ls3)
            };
            totwincount = if is_row {
                (n + extra_sep) / min_one
            } else {
                max_wincount_col(v, cx, n + extra_sep)
            };
            has_next = infos.iter().any(|i| i.has);
            let m: i64 = infos.iter().map(|i| i.m).sum();
            room = along - m;
            if room < 0 {
                // Less room than 'winwidth' or 'winheight' for the current window: it gets what there is.
                next_size = win_cur + room;
                room = 0;
            } else {
                next_size = -1;
                for (i, info) in infos.iter().enumerate() {
                    if !info.fixed {
                        continue;
                    }
                    // 'winfixwidth' and 'winfixheight': the size is kept if possible.
                    let mut new_size = info.old.unwrap_or(info.n);
                    if info.has {
                        room += win_cur - win_min;
                        next_size = 0;
                        new_size = new_size.max(win_cur);
                    } else {
                        // A window that is not sized does not use up room.
                        totwincount -=
                            count_of(&v[i], info.n + if info.last { extra_sep } else { 0 });
                    }
                    room -= new_size - info.n;
                    if room < 0 {
                        new_size += room;
                        room = 0;
                    }
                    newsize[i] = new_size;
                }
                if next_size == -1 {
                    if !has_next {
                        next_size = 0;
                    } else if totwincount > 1
                        && (room + (totwincount - 2)) / (totwincount - 1) > win_cur
                    {
                        // All the windows can be bigger than 'winwidth': the room is spread equally.
                        next_size =
                            (room + win_cur + (totwincount - 1) * win_min + (totwincount - 1))
                                / totwincount;
                        room -= next_size - win_cur;
                    } else {
                        next_size = win_cur;
                    }
                }
            }
            if has_next {
                totwincount -= 1;
            }
        }
        let (mut at, mut left) = (0i64, along);
        for i in 0..k {
            let info = &infos[i];
            let mut wincount = 1;
            let new_size;
            if info.last {
                // The last frame gets all that remains (no round-off error).
                new_size = left;
            } else if !equalize {
                new_size = info.old.unwrap_or(info.n);
            } else if info.fixed {
                new_size = newsize[i];
                wincount = 0;
            } else {
                wincount = count_of(&v[i], info.n);
                let hnc = has_next && info.has;
                if hnc {
                    wincount -= 1;
                }
                let mut s = if totwincount == 0 {
                    room
                } else {
                    (wincount * room + totwincount / 2) / totwincount
                };
                if hnc {
                    next_size -= win_cur - (info.m - info.n);
                    if is_row {
                        next_size = next_size.max(0);
                    }
                    s += next_size;
                    room -= s - next_size;
                } else {
                    room -= s;
                }
                new_size = s + info.n;
            }
            // A frame that keeps its size is not done again when only the frame of `next_curwin` is (a split or a close).
            let same_dir = if is_row { cx.dir == 'v' } else { cx.dir == 'h' };
            if !cx.current || !same_dir || !top || info.old != Some(new_size) || info.has {
                let (w, h) = if is_row {
                    (new_size, height)
                } else {
                    (width, new_size)
                };
                v[i].node.equal_rec(
                    cx,
                    if is_row { row } else { row + at },
                    w,
                    h,
                    info.right,
                    false,
                );
            }
            v[i].size = Some(
                (if is_row {
                    new_size - i64::from(!info.right)
                } else {
                    new_size
                })
                .max(0) as usize,
            );
            at += new_size;
            left -= new_size;
            totwincount -= wincount;
        }
    }
}

impl Editor {
    /// Window ids in layout order.
    pub(super) fn window_ids(&self) -> Vec<usize> {
        let mut ids = Vec::new();
        self.split.leaves(&mut ids);
        ids
    }

    /// Whether window `id` has a fixed height and a fixed width (`'winfixheight'`, `'winfixwidth'`).
    pub(super) fn fixed_size(&self, id: usize) -> Fixed {
        let w = if self.win.id == id {
            Some(&self.win)
        } else {
            self.windows.iter().find(|w| w.id == id)
        };
        w.map_or((None, None), |w| {
            (
                w.opts.winfixheight.then_some(0),
                w.opts.winfixwidth.then_some(0),
            )
        })
    }

    /// The windows on screen as the last frame laid them out. A window is as high as its text, its status row or separator, or the
    /// virtual row a window without one gets (see `adj`): its text is `rect.h - 1`.
    pub(super) fn win_rects(&self) -> Vec<(usize, Rect)> {
        let mut rects = Vec::new();
        self.split.rects_dh(
            self.win_area(self.screen),
            &|_| (None, None),
            self.win_mins(),
            &|id| self.adj(id),
            &mut rects,
        );
        rects
    }

    /// The frames of the layout as Neovim keeps them (`fr_height`): the windows without the virtual row and the height they differ
    /// from their frame by.
    pub(super) fn frame_rects(&self) -> Vec<(usize, Rect)> {
        let mut rects = Vec::new();
        self.split.rects_dh(
            self.win_area(self.screen),
            &|_| (None, None),
            self.win_mins(),
            &|_| 0,
            &mut rects,
        );
        rects
    }

    /// The rows below the text of window `id` (`w_status_height + w_hsep_height`: 0 or 1). With 'laststatus' 0 and 3 the windows at the
    /// bottom have none (3: the global statusline is below them), with 1 a single window has none.
    pub(super) fn below_of(&self, id: usize) -> isize {
        self.below_in(&self.split, id)
    }

    /// The rows below the text of every window, for `refix_below`.
    pub(super) fn all_below(&self) -> Vec<(usize, isize)> {
        self.window_ids()
            .into_iter()
            .map(|id| (id, self.below_of(id)))
            .collect()
    }

    /// `win_exchange` and `win_rotate` move the frames with their windows and exchange the status rows and separators of the windows
    /// that change places, so that the places keep theirs; `frame_fix_height` then sets the frame of each from its text and the rows it
    /// has now. `old` is `all_below` before the windows moved.
    fn refix_below(&mut self, old: &[(usize, isize)]) {
        let now = self.window_ids();
        for (k, &(id, ob)) in old.iter().enumerate() {
            // A window that moved takes its text along and `frame_fix_height` makes its frame again: the row a failed
            // `last_status` set without a frame (`dh`) becomes part of the frame.
            let moved = now.get(k) != Some(&id);
            let delta = self.below_of(id) - ob
                + if moved {
                    self.dh.remove(&id).unwrap_or(0)
                } else {
                    0
                };
            if delta != 0 && !self.split.add_height(id, delta) {
                *self.dh.entry(id).or_insert(0) += delta;
            }
        }
    }

    /// `below_of` for another layout (the one an operation is about to make).
    fn below_in(&self, split: &Split, id: usize) -> isize {
        let bottom = split.at_bottom(id);
        let has = match self.buf.opts.laststatus {
            l if l <= 0 || l == 3 => !bottom,
            1 => {
                let mut ids = Vec::new();
                split.leaves(&mut ids);
                ids.len() > 1
            }
            _ => true,
        };
        isize::from(has)
    }

    /// `w_winbar_height` of window `id`: 1 when its window bar is shown.
    pub(super) fn above_of(&self, id: usize) -> isize {
        if id == self.win.id {
            self.win.winbar_height
        } else {
            self.windows
                .iter()
                .find(|w| w.id == id)
                .map_or(0, |w| w.winbar_height)
        }
    }

    /// The rows below the text of window `id` as it is drawn: for a float its own status line, else its layout status row.
    pub(super) fn status_height(&self, id: usize) -> usize {
        if self.is_float(id) {
            self.window_by_id(id)
                .map_or(0, |w| w.status_height.max(0) as usize)
        } else {
            self.below_of(id).max(0) as usize
        }
    }

    /// The height the window bar of window `id` wants now (`set_winbar_win`): a float only its own 'winbar', a window of the
    /// layout the global one or its own.
    fn winbar_want(&self, id: usize) -> isize {
        let w = if id == self.win.id {
            Some(&self.win)
        } else {
            self.windows.iter().find(|w| w.id == id)
        };
        let Some(w) = w else { return 0 };
        let on = if w.float.is_some() {
            !w.opts.winbar.is_empty()
        } else {
            !self.global_opts.winbar.is_empty() || !w.opts.winbar.is_empty()
        };
        isize::from(on)
    }

    /// `set_winbar_win(wp, false, valid_cursor)` of window `id` after `get_winopts`: the bar follows the 'winbar' the window
    /// got with the buffer it enters. Without `make_room` a layout window with one row left gets none and a float is `E36`.
    pub(super) fn sync_winbar_no_room(&mut self, id: usize) {
        let want = self.winbar_want(id);
        if want == self.above_of(id) {
            return;
        }
        let Some((_, _, ow, oh)) = self.win_box(id) else {
            return;
        };
        if want == 1 && oh <= 1 {
            if self.is_float(id) {
                self.error("E36: Not enough room");
            }
            return;
        }
        let w = if id == self.win.id {
            Some(&mut self.win)
        } else {
            self.windows.iter_mut().find(|w| w.id == id)
        };
        let Some(w) = w else { return };
        w.winbar_height = want;
        w.winbar_cache = None;
        if want == 0 {
            w.winbar_click_defs.clear();
        }
        let (nw, nh) = match self.window_by_id(id).and_then(|w| w.float) {
            Some(g) => (g.width, g.height.saturating_sub(want as usize)),
            None => match self.win_rects().into_iter().find(|(i, _)| *i == id) {
                Some((_, r)) => (r.w, r.h.saturating_sub(1 + want as usize)),
                None => return,
            },
        };
        if nh != oh || nw != ow {
            self.win.row_hashes = None;
            self.win.stl_cache = None;
            self.win.winbar_cache = None;
            self.windows.iter_mut().for_each(|w| {
                w.row_hashes = None;
                w.stl_cache = None;
                w.winbar_cache = None;
            });
            self.layout_cur = Some(self.win.id);
            self.with_window(id, |e| e.win_set_inner_size(id, (ow, oh), (nw, nh)));
            self.layout_cur = None;
        }
    }

    /// `set_winbar(true)`: every window of the tab page gets or loses its window bar for the current value of 'winbar'.
    pub(super) fn set_winbar_all(&mut self) {
        if !self.screen_drawn {
            for id in self.win_list() {
                let want = self.winbar_want(id);
                if let Some(w) = if id == self.win.id {
                    Some(&mut self.win)
                } else {
                    self.windows.iter_mut().find(|w| w.id == id)
                } {
                    w.winbar_height = want;
                }
            }
            return;
        }
        let mut old: Vec<(usize, usize, usize)> = Vec::new();
        let mut changed = false;
        for id in self.win_list() {
            let want = self.winbar_want(id);
            if want == self.above_of(id) {
                continue;
            }
            let Some((_, _, ow, oh)) = self.win_box(id) else {
                continue;
            };
            if want == 1 && oh <= 1 {
                if self.is_float(id) {
                    self.error("E36: Not enough room");
                    continue;
                }
                // `resize_frame_for_winbar`: the frame above or holding this one gives a row.
                let mut donor_found = false;
                self.with_frames(|fr, cx| {
                    let Some(path) = fr.path_to(id) else { return };
                    if let Some(dp) = fr.winbar_donor(cx, &path) {
                        fr.take_row_for_winbar(cx, &path, &dp);
                        fr.set_wb(id, want);
                        donor_found = true;
                    }
                });
                if !donor_found {
                    self.error("E36: Not enough room");
                    break;
                }
            }
            old.push((id, ow, oh));
            if let Some(w) = if id == self.win.id {
                Some(&mut self.win)
            } else {
                self.windows.iter_mut().find(|w| w.id == id)
            } {
                w.winbar_height = want;
                w.winbar_cache = None;
                if want == 0 {
                    w.winbar_click_defs.clear();
                }
            }
            changed = true;
        }
        if changed {
            let rects = self.win_rects();
            for &(id, ow, oh) in &old {
                let (w, nh) = match self.window_by_id(id).and_then(|w| w.float) {
                    Some(g) => (g.width, g.height.saturating_sub(self.above_of(id) as usize)),
                    None => match rects.iter().find(|(i, _)| *i == id) {
                        Some((_, r)) => (r.w, r.h.saturating_sub(1 + self.above_of(id) as usize)),
                        None => continue,
                    },
                };
                if nh != oh || w != ow {
                    self.layout_cur = Some(self.win.id);
                    self.with_window(id, |e| e.win_set_inner_size(id, (ow, oh), (w, nh)));
                    self.layout_cur = None;
                }
            }
            self.win.row_hashes = None;
            self.win.stl_cache = None;
            self.win.winbar_cache = None;
            self.windows.iter_mut().for_each(|w| {
                w.row_hashes = None;
                w.stl_cache = None;
                w.winbar_cache = None;
            });
        }
    }

    /// How much higher the rectangle of window `id` is than its frame: the height it differs by (`dh`) and the virtual row of a
    /// window with no status row or separator (the text of a window is always `rect.h - 1`).
    pub(super) fn adj(&self, id: usize) -> isize {
        self.dh.get(&id).copied().unwrap_or(0) + 1 - self.below_of(id)
    }

    /// The area the frames are laid out in: the top frame (`topframe->fr_height`).
    pub(super) fn win_area(&self, area: Rect) -> Rect {
        // The tab pages line is above the windows.
        Rect {
            y: area.y + self.tl_h,
            h: if self.top_h > 0 {
                self.top_h
            } else {
                self.default_top(area.h)
            },
            ..area
        }
    }

    /// `ROWS_AVAIL`: the rows of the windows, less the one of the global statusline and the tab pages line.
    fn default_top(&self, screen_h: usize) -> usize {
        screen_h
            .saturating_sub(usize::from(self.buf.opts.laststatus == 3) + self.tl_h)
            .max(1)
    }

    /// After the frames of a layout were written back: the top frame is as high as they made it.
    fn sync_top(&mut self, fr: &super::frames::Frame) {
        self.top_h = fr.h.max(1) as usize;
        self.forget_touched();
    }

    /// `frame_new_height` set the windows of the frames the operation resized to the height of their frame.
    fn forget_touched(&mut self) {
        for id in self.touched.borrow_mut().drain(..) {
            self.dh.remove(&id);
        }
    }

    /// The top frame is the whole area again (a single window, or the screen changed).
    fn reset_top(&mut self) {
        self.top_h = self.default_top(self.screen.h);
        self.dh.clear();
    }

    /// The least rows (status row included) and columns a window gets (`winminheight`, `winminwidth`).
    pub(super) fn win_mins(&self) -> (usize, usize) {
        let o = &self.buf.opts;
        // The least a frame gets: a window without status row or separator needs only its text.
        (o.winminheight, o.winminwidth)
    }

    /// Parks the current window and brings back `id`, with its buffer.
    pub(super) fn park_and_take(&mut self, id: usize) {
        self.park_and_take_ext(id, true);
    }

    /// `park_and_take`; without `clamp` the cursor of the window taken stays past the end of its line in Normal mode, as a visit
    /// (`switch_win`) leaves `w_cursor` alone.
    pub(super) fn park_and_take_ext(&mut self, id: usize, clamp: bool) {
        self.win.off = self.mark_at(self.offset());
        let i = self
            .windows
            .iter()
            .position(|w| w.id == id)
            .expect("a known window");
        mem::swap(&mut self.win, &mut self.windows[i]);
        if self.win.buf != self.buf.id {
            let j = self
                .buffers
                .iter()
                .position(|b| b.id == self.win.buf)
                .expect("a window shows a known buffer");
            self.clock += 1;
            self.buf.used = self.clock;
            mem::swap(&mut self.buf, &mut self.buffers[j]);
        }
        // `:e!` replaces the text without edits to map `off` through: clamp it to a char boundary.
        (self.win.line, self.win.col) = self.pos_of(self.mark_offset(self.win.off));
        // (The top line may be the one after the last when it shows only the filler lines of the last line, `zb`.)
        self.win.top = self
            .win
            .top
            .min(self.line_count() - 1 + usize::from(self.win.topfill > 0));
        // Insert mode keeps a cursor past the line end (drawing the other windows swaps back).
        if self.mode != Mode::Insert && clamp {
            self.clamp_normal();
        }
    }

    /// Where the cursor of the current window is on the screen (`w_wincol + w_wcol`, `w_winrow + w_wrow`): the values of the last
    /// `curs_columns`, which a redraw and a change of the height of the window make (a script that only moves the cursor does not).
    fn win_cursor_cell(&self) -> (usize, usize) {
        let (_, (y, x)) = self.win_pos(self.win.id);
        (
            (x.max(0) as usize) + self.win.wcol,
            (y as isize + self.win.wrow).max(0) as usize,
        )
    }

    /// The size of the current window without anything else.
    fn set_inner_size_only(&mut self, w: usize, h: usize) {
        self.set_inner_size(w, h);
    }

    /// `changed_line_abv_curs_win` and `invalidate_botline_win`.
    fn clear_valid_row_col(&mut self) {
        self.changed_window_setting();
    }

    /// The text size of the current window (`w_view_width` less the number column, `w_view_height`).
    pub(super) fn set_inner_size(&mut self, w: usize, h: usize) {
        let before = self.win.rows;
        self.win.rows = h.max(1);
        if before != self.win.rows {
            self.comp_scroll();
        }
        let gutter = self.gutter();
        self.win.text_w = w.saturating_sub(gutter).max(1);
        self.win.width = w;
        // The text width has the columns in front of the text taken off: `fdc_sync` must not take them off again.
        self.win.fdc_seen = self.lead_cols();
    }

    /// `:redraw`: the current window is drawn, so its cursor cell is known.
    pub(super) fn redraw_cmd(&mut self) {
        // `update_screen`: `screenclear`/`showmode` run `msg_grid_validate()`.
        self.msgs.grid = true;
        // The screen is drawn again: nothing is written on the message row (`msg_didout`).
        self.msgs.wrote = false;
        // `ex_redraw`: `msg_didout = false; msg_col = 0;` (a typed `:redraw` of `:normal` left the column after its text).
        (self.msgs.didout, self.msgs.below, self.msgs.start_col) = (false, false, 0);
        // The screen is composed again: so is the separator row, with the 'fillchars' of now.
        self.msgs.sep = None;
        // `update_screen` with `msg_scrolled`: the rows a message scrolled up are drawn over and the command line is cleared.
        if self.msg_scrolled() {
            self.msgs.clear();
            self.msgs.scrolled = false;
        } else {
            // The rows stay on the screen; `msg_row` is still the last of them, where the next message of the command goes.
            self.msgs.row_kept = true;
        }
        // `ex_redraw`: `need_wait_return = false`, the message left on the row asks for no prompt.
        self.msgs.no_wait = Some(self.msgs.seq);
        self.msgs.need_wait = false;
        self.redraw_status(true);
        self.invalidate_screen();
        let Some((_, _, w, h)) = self.win_box(self.win.id) else {
            return;
        };
        // `ex_redraw`: the cursor, the top line, then the screen (which works `w_botline` out).
        self.set_inner_size(w, h);
        self.redraw_forced = true;
        self.validate_cursor();
        self.update_topline();
        self.redraw_forced = false;
        // (`update_screen` does not work `w_botline` out: the field as it is, a scroll may have approximated it, is what `win_update`
        // compares with; `window_layout` does the rest.)
        // No terminal to draw on (a script run headless): the screen is made in memory, for `screenstring()` and `screenattr()`.
        // With one the frame is drawn when the command is over, but a message that scrolls up after this keeps the windows as they are now.
        let f = self.screen_update(self.cols, self.term_rows);
        if self.headless {
            let size = (self.cols as u16, self.term_rows as u16);
            if self.shown.size != size {
                self.shown.reset(size);
            }
            let _ = super::render::draw(&f, &mut self.shown, &mut std::io::sink());
        }
    }

    /// `win_set_inner_size` for every window whose size is not what it was in `before` (rects, and whether they had a status row):
    /// the cursor cell is worked out for the current window and the others keep their place by `w_fraction` (`scroll_to_fraction`).
    pub(super) fn layout_changed(&mut self, before: &[(usize, Rect)], before_status: bool) {
        let after = self.win_rects();
        let (st0, st1) = (usize::from(before_status), 1usize);
        for &(id, r) in &after {
            let ab = self.above_of(id) as usize;
            let h = r.h.saturating_sub(st1 + ab);
            let (h0, w0) = before
                .iter()
                .find(|(b, _)| *b == id)
                .map_or((0, r.w), |(_, b)| (b.h.saturating_sub(st0 + ab), b.w));
            if h != h0 || r.w != w0 {
                self.with_window(id, |e| e.win_set_inner_size(id, (w0, h0), (r.w, h)));
            }
        }
    }

    /// `win_set_inner_size` of the current window (`old` and `new` are width and height).
    fn win_set_inner_size(&mut self, id: usize, old: (usize, usize), new: (usize, usize)) {
        let _ = id;
        let (cur, (w0, h0), (w, h)) = (self.is_curwin_during_layout(), old, new);
        // 'splitkeep' other than `cursor`: the text stays where it is, `win_fix_scroll` works out the scroll afterwards.
        if !self.spk_cursor() && self.win.float.is_none() {
            if h != h0 {
                if h > 0 && Some(self.win.wrow) != self.win.prev_fraction_row {
                    self.set_fraction(h0);
                }
                // (`redraw_later` only: the bottom line stays what it was until it is worked out again.)
                self.set_inner_size_only(w, h);
            } else if w != w0 {
                self.set_inner_size_only(w, h);
                self.clear_valid_row_col();
            }
            return;
        }
        if h != h0 {
            if h > 0 {
                if cur && h0 > 0 {
                    // `validate_cursor(curwin)`: with the size it has.
                    self.set_inner_size(w0, h0);
                    self.validate_cursor();
                }
                if Some(self.win.wrow) != self.win.prev_fraction_row {
                    self.set_fraction(h0);
                }
                self.win.top_sub = 0;
                self.scroll_to_fraction(cur, w, h, h0);
            }
        } else if w != w0 {
            // The width changed: `changed_line_abv_curs_win`, `invalidate_botline_win` and, for the current window, `curs_columns`.
            self.set_inner_size_only(w, h);
            self.clear_valid_row_col();
            if cur {
                self.curs_columns();
            }
        }
    }

    /// `win_set_inner_size(wp, true)` of a float that `win_config_float` gave a new size (`old` and `new` are width and height).
    pub(super) fn float_inner_size(&mut self, id: usize, old: (usize, usize), new: (usize, usize)) {
        let saved = self.layout_cur.replace(self.win.id);
        self.with_window(id, |e| e.win_set_inner_size(id, old, new));
        self.layout_cur = saved;
    }

    /// Whether the window `with_window` brought in is the one that was current when the layout changed.
    fn is_curwin_during_layout(&self) -> bool {
        self.layout_cur == Some(self.win.id)
    }

    /// `set_fraction`: where the cursor is in a window of `h0` rows, in 16384ths.
    pub(super) fn set_fraction(&mut self, h0: usize) {
        if h0 > 1 {
            self.win.fraction =
                (self.win.wrow.max(0) as usize * FRACTION_MULT + FRACTION_MULT / 2) / h0;
        }
    }

    /// `scroll_to_fraction`: the top line that keeps the cursor at the same place of a window that has `h` rows now.
    /// `scroll_to_fraction(curwin, curwin->w_height)`.
    pub(super) fn scroll_to_fraction_cur(&mut self) {
        let (w, h) = (self.win.width, self.win.rows);
        self.scroll_to_fraction(true, w, h, h);
    }

    fn scroll_to_fraction(&mut self, cur: bool, w: usize, h: usize, prev_h: usize) {
        let gutter = self.gutter_cols(self.line_count(), h);
        let before_rows = self.win.rows;
        (self.win.text_w, self.win.width, self.win.rows) = (w.saturating_sub(gutter).max(1), w, h);
        self.win.fdc_seen = self.lead_cols();
        if before_rows != h {
            self.comp_scroll();
        }
        // A 'scrollbind' window that is not the current one keeps its top line (`curwin`: the window `with_window` left).
        let curwin = self.actual_cur.is_none_or(|(w, _)| w == self.win.id);
        if h > 0
            && (!self.win.opts.scrollbind || curwin)
            && (h < self.line_count() || self.win.top > 0)
        {
            let mult = FRACTION_MULT as isize;
            let (line1, h_i) = ((self.win.line + 1) as isize, h as isize);
            let mut wrow = (self.win.fraction as isize * h_i - 1) / mult;
            // `plines_win_col`/`plines_win`: a window with no width yet (`win_new_height` of a vertical split) has one row a line.
            let zero = w == 0;
            let plines = |e: &Self, n: usize| {
                if zero {
                    usize::from(!e.decor_conceal_line(n, false))
                } else {
                    e.height_to(n, usize::MAX / 2)
                }
            };
            let line_size0 = if zero {
                0
            } else {
                self.cursor_row().0 as isize
            };
            let mut sline = wrow - line_size0;
            if sline >= 0 {
                // The whole cursor line is to be seen, when it can be.
                let rows = plines(self, self.win.line) as isize;
                if sline > h_i - rows {
                    sline = h_i - rows;
                    wrow -= rows - line_size0;
                }
            }
            let mut lnum = line1;
            if sline < 0 {
                // The cursor line is the first one of the window.
                wrow = line_size0;
            } else if sline > 0 {
                let mut line_size = line_size0;
                while sline > 0 && lnum > 1 {
                    lnum -= 1;
                    line_size = plines(self, lnum as usize - 1) as isize;
                    sline -= line_size;
                }
                if sline < 0 {
                    lnum += 1;
                    wrow -= line_size + sline;
                } else if sline > 0 {
                    lnum = 1;
                    wrow -= sline;
                }
            }
            self.set_topline(lnum.max(1));
            self.win.wrow = wrow;
        }
        if cur {
            self.set_inner_size(w, h);
            self.curs_columns_may(false);
        }
        if prev_h > 0 {
            self.win.prev_fraction_row = Some(self.win.wrow);
        }
        self.clear_botline();
    }

    /// `win_enter_ext` after the window is entered: `changed_line_abv_curs` ('splitkeep' is `cursor`), or `win_fix_cursor`.
    pub(super) fn win_enter_fix_cursor(&mut self, spk_c: bool) {
        if spk_c {
            use super::topline::{
                VALID_CHEIGHT, VALID_CROW, VALID_TOPLINE, VALID_VIRTCOL, VALID_WCOL, VALID_WROW,
            };
            self.clear_valid(
                VALID_WROW
                    | VALID_WCOL
                    | VALID_VIRTCOL
                    | VALID_CROW
                    | VALID_CHEIGHT
                    | VALID_TOPLINE,
            );
        } else {
            let normal = self.spk_state().0;
            self.win_fix_cursor(normal);
        }
    }

    /// `win_init` with 'splitkeep' not `cursor`: window `w`, split off the current one, starts with its bottom line (`topline`: its
    /// skipped part too) and its height and row in `rects`.
    fn spk_win_init(&self, w: &mut Window, rects: &[(usize, Rect)]) {
        if self.spk_cursor() {
            return;
        }
        if self.buf.opts.splitkeep.starts_with('t') {
            w.top_sub = self.win.top_sub;
        }
        w.view.botline = self.win.view.botline;
        if let Some(&(_, r)) = rects.iter().find(|(id, _)| *id == self.win.id) {
            (w.prev_height, w.prev_winrow) = (r.h.saturating_sub(1), r.y);
        }
    }

    /// 'splitkeep' is `cursor`.
    pub(super) fn spk_cursor(&self) -> bool {
        !matches!(
            self.buf.opts.splitkeep.as_bytes().first(),
            Some(b's' | b't')
        )
    }

    /// `get_real_state() & (MODE_NORMAL | MODE_CMDLINE | MODE_TERMINAL)` and `get_real_state() & MODE_CMDLINE`.
    fn spk_state(&self) -> (bool, bool) {
        match &self.mode {
            Mode::Normal => (!super::parse::op_pending(&self.npending()), false),
            Mode::Command(_) | Mode::Search(_) | Mode::Expr(_) => (true, true),
            _ => (false, false),
        }
    }

    /// `win_fix_scroll`: with 'splitkeep' `screen` or `topline`, the windows whose height changed keep their text (`screen`: the
    /// rows they had stay on the screen; `topline`: their top line), and the cursor of the current one is moved into the text when
    /// not in Normal mode or when `resize`.
    pub(super) fn win_fix_scroll(&mut self, resize: bool) {
        if self.spk_cursor() {
            return;
        }
        let screen = self.buf.opts.splitkeep.starts_with('s');
        let cur = self.win.id;
        self.skip_update_topline = true;
        for (id, r) in self.win_rects() {
            let (h, row, vh) = (
                r.h.saturating_sub(1),
                r.y,
                r.h.saturating_sub(1 + self.above_of(id) as usize),
            );
            self.with_window(id, |e| {
                if h != e.win.prev_height {
                    // The cursor may be out of the text now, until the window is entered.
                    e.win.do_fix_cursor = true;
                    e.set_inner_size(r.w, vh);
                    let botline = e.win.view.botline;
                    if screen && row != e.win.prev_winrow && botline - 1 <= e.line_count() as isize
                    {
                        // The window moved: the bottom line moves by as much, so the rows stay on the screen.
                        let diff = (row as isize - e.win.prev_winrow as isize)
                            + (h as isize - e.win.prev_height as isize);
                        let (line, col) = (e.win.line, e.win.col);
                        let bot = (botline - 2).max(0) as usize;
                        e.win.line = if diff > 0 {
                            e.cursor_down_inner(bot, diff as usize, false)
                        } else {
                            e.cursor_up_inner(bot, diff.unsigned_abs(), false)
                        };
                        // (`plines_win_col` stops at the end of the line.)
                        e.win.col = col.min(e.line_chars(e.win.line));
                        e.win.fraction = FRACTION_MULT;
                        let (w, prev) = (e.win.width, e.win.prev_height);
                        e.scroll_to_fraction(id == cur, w, vh, prev);
                        (e.win.line, e.win.col) = (line, col);
                        e.clear_valid(super::topline::VALID_WCOL);
                    } else if id == cur {
                        e.clear_valid(super::topline::VALID_CROW);
                    }
                    e.clear_botline();
                    e.validate_botline();
                }
                (e.win.prev_height, e.win.prev_winrow) = (h, row);
            });
        }
        self.skip_update_topline = false;
        let (normal, _) = self.spk_state();
        if !normal {
            self.win_fix_cursor(false);
        } else if resize {
            self.win_fix_cursor(true);
        }
    }

    /// `win_fix_cursor`: with 'splitkeep', the cursor of the current window goes into the text it shows ('scrolloff' counted): in
    /// Normal mode (`normal`) it moves, with a jump; otherwise the text scrolls to it.
    pub(super) fn win_fix_cursor(&mut self, normal: bool) {
        let rows = self.win.rows;
        if !self.win.do_fix_cursor || self.line_count() < rows || self.spk_state().1 {
            return;
        }
        self.win.do_fix_cursor = false;
        let so = (rows / 2).min(self.so_value().max(0) as usize);
        let (lnum, topline, botline) = (self.win.line, self.win.top, self.win.view.botline);
        let top = self.cursor_down_inner(topline, so, false);
        let bot = self.cursor_up_inner((botline - 2).max(0) as usize, so, false);
        let nlnum = if lnum > bot && botline - self.line_count() as isize != 1 {
            Some(bot)
        } else if lnum < top && topline != 0 {
            Some(if so == rows / 2 { bot } else { top })
        } else {
            None
        };
        if let Some(n) = nlnum {
            if normal {
                // `setmark('\'')`: the jump is in the jump list, the cursor does not scroll the text.
                self.set_mark('\'', self.offset());
                self.win.line = n;
                self.clamp_normal();
            } else {
                self.win.fraction = if n == bot { FRACTION_MULT } else { 0 };
                let (w, prev) = (self.win.width, self.win.prev_height);
                self.scroll_to_fraction(true, w, rows, prev);
                self.validate_botline();
            }
        }
    }

    /// `did_set_splitkeep`: the windows of all tab pages take their height and row now as the ones 'splitkeep' looks from.
    pub(super) fn did_set_splitkeep(&mut self) {
        for i in 0..self.tabs.len() {
            if i != self.cur_tab {
                self.swap_tab(i);
            }
            for (id, r) in self.win_rects() {
                if let Some(w) = self.window_mut_any(id) {
                    (w.prev_height, w.prev_winrow) = (r.h.saturating_sub(1), r.y);
                }
            }
            if i != self.cur_tab {
                self.swap_tab(i);
            }
        }
    }

    /// `last_status_rec`: a window at the bottom whose height changed by one (the status row came or went) takes it as the one
    /// 'splitkeep' looks from.
    pub(super) fn spk_last_status(&mut self) {
        for (id, r) in self.win_rects() {
            let h = r.h.saturating_sub(1);
            if self.split.at_bottom(id)
                && let Some(w) = self.window_mut_any(id)
                && h.abs_diff(w.prev_height) == 1
            {
                w.prev_height = h;
            }
        }
    }

    /// `win_vert_neighbor` and `win_horz_neighbor` of window `from` for the key `c` (`h`, `j`, `k`, `l`) and a count.
    pub(super) fn win_neighbor(&mut self, from: usize, c: char, count: usize) -> usize {
        let rects = self.win_rects();
        let at = self.win_cursor_cell();
        self.split.neighbor_of(
            from,
            matches!(c, 'j' | 'k'),
            matches!(c, 'k' | 'h'),
            count,
            &rects,
            at,
        )
    }

    /// `win_enter(id)`: window `id` becomes the current one; the one left is `prevwin` (`Ctrl+W p`, `winnr('#')`).
    /// `win_goto`: window `wp` of the current tab page becomes the current one; not while the text or the buffer is locked (a beep).
    pub(super) fn win_goto(&mut self, wp: usize) {
        if self.text_or_curbuf_locked() {
            self.beep_flush();
            return;
        }
        if self.win_buf(wp) != self.buf.id {
            self.end_visual_mode();
        } else if matches!(self.mode, super::Mode::Visual(_))
            && let Some(w) = self.windows.iter_mut().find(|w| w.id == wp)
        {
            (w.line, w.col) = (self.win.line, self.win.col);
        }
        self.win_enter(wp);
    }

    pub(super) fn win_enter(&mut self, id: usize) {
        self.win_enter_ext(id, false);
    }

    /// `win_enter_ext` with `WEE_TRIGGER_LEAVE_AUTOCMDS` and `WEE_TRIGGER_ENTER_AUTOCMDS`, and `WEE_TRIGGER_NEW_AUTOCMDS` when
    /// `new` (a window just split off).
    pub(super) fn win_enter_ext(&mut self, id: usize, new: bool) {
        use super::script::auevents::{
            EVENT_BUFENTER, EVENT_BUFLEAVE, EVENT_WINENTER, EVENT_WINLEAVE, EVENT_WINNEW,
        };
        if id == self.win.id {
            return;
        }
        let other = self.window_by_id(id).is_some_and(|w| w.buf != self.buf.id);
        if other {
            self.au_buf(EVENT_BUFLEAVE, self.buf.id);
        }
        self.au_buf(EVENT_WINLEAVE, self.buf.id);
        // Autocommands may have gone to the window, or closed it.
        if id == self.win.id || self.window_by_id(id).is_none() {
            return;
        }
        // `win_enter_ext`: the old window is scrolled before it is left ('splitkeep' is `cursor`).
        let spk_c = self.spk_cursor();
        if spk_c {
            self.update_topline();
        }
        self.prevwin = Some(self.win.id);
        self.park_and_take(id);
        self.win_enter_fix_cursor(spk_c);
        self.update_cwd(true);
        // The end of `win_enter_ext`: the window gets at least 'winheight' rows and 'winwidth' columns.
        self.enforce_win_size();
        if new {
            self.au_buf(EVENT_WINNEW, self.buf.id);
        }
        self.au_buf(EVENT_WINENTER, self.buf.id);
        if other {
            self.au_buf(EVENT_BUFENTER, self.buf.id);
        }
        // The end of `win_enter_ext`: 'autochdir'.
        self.do_autochdir();
    }

    /// `win_move_after(win1, curwin)`: window `win1` goes below (or right of) the current one and is entered; nothing happens when
    /// they are not in the same row or column.
    pub(super) fn win_move_after(&mut self, win1: usize) {
        let (before, before_status) = (self.win_rects(), true);
        let old_below = self.all_below();
        if !self.split.move_after(win1, self.win.id) {
            return;
        }
        self.refix_below(&old_below);
        self.layout_cur = Some(self.win.id);
        self.layout_changed(&before, before_status);
        self.layout_cur = None;
        self.win_enter(win1);
    }

    /// Runs `f` with window `id` current, then restores the current window (drawing).
    pub(super) fn with_window<R>(&mut self, id: usize, f: impl FnOnce(&mut Self) -> R) -> R {
        if id == self.win.id {
            return f(self);
        }
        let back = self.win.id;
        let actual = self
            .actual_cur
            .replace(self.actual_cur.unwrap_or((back, self.buf.id)));
        self.park_and_take_ext(id, false);
        let r = f(self);
        self.actual_cur = actual;
        // `restore_win`: the window comes back unless autocommands closed it or it is in another tab page (a window out of the layout
        // while it moves, as `win_totop` does, still comes back).
        let gone = self.window_by_id(back).is_none()
            || self.tab_of_win(back).is_some_and(|t| t != self.cur_tab);
        // (`restore_win` gives `curwin` back as it was: no `check_cursor`, the cursor of Visual mode stays past the end of the line while
        // 'scrollbind' turns Visual mode off.)
        if self.win.id != back && !gone {
            self.park_and_take_ext(back, false);
        }
        r
    }

    /// `win_equal(next_curwin, current, dir)`: the sizes of the windows evened out as `'equalalways'` does after a split or a close.
    /// `before` is the layout the frames have now.
    pub(super) fn win_equal(
        &mut self,
        next: usize,
        current: bool,
        dir: char,
        before: &[(usize, Rect)],
    ) {
        let mut split = self.split.clone();
        {
            let o = &self.buf.opts;
            let fixed = |id: usize| self.fixed_size(id);
            let below = |id: usize| self.below_of(id) as i64;
            let above = |id: usize| self.above_of(id) as i64;
            // `before` as frames: without the virtual row and the height a window differs from its frame by.
            let before_frames: Vec<(usize, Rect)> = before
                .iter()
                .map(|&(id, r)| {
                    (
                        id,
                        Rect {
                            h: (r.h as isize - self.adj(id)).max(0) as usize,
                            ..r
                        },
                    )
                })
                .collect();
            let cx = EqualCtx {
                wiw: o.winwidth as i64,
                wmw: o.winminwidth as i64,
                wh: o.winheight as i64,
                wmh: o.winminheight as i64,
                below: &below,
                above: &above,
                global_winbar: !self.global_opts.winbar.is_empty(),
                ls0: o.laststatus <= 0,
                ls3: o.laststatus == 3,
                cmdline_row: self.screen.h as i64,
                next,
                current,
                dir,
                fixed: &fixed,
                before: &before_frames,
            };
            split.win_equal(&cx, self.win_area(self.screen));
        }
        self.split = split;
        // `win_equal_rec` sets the height of the frame of a window whose size or position changes: its window gets that height.
        let after = self.win_rects();
        for (id, r) in &after {
            if before
                .iter()
                .find(|(b, _)| b == id)
                .is_none_or(|(_, b)| b != r)
            {
                self.dh.remove(id);
            }
        }
    }

    /// `'eadirection'` lets the windows of a row (`row`) or a column be made equal.
    fn ead_allows(&self, row: bool) -> bool {
        match self.buf.opts.eadirection.as_str() {
            "hor" => row,
            "ver" => !row,
            _ => true,
        }
    }

    /// `do_equal` of `win_split_ins` for a split of window `old` (a window at a far side of the layout).
    fn split_needs_equal_for(
        &self,
        old: usize,
        before: &[(usize, Rect)],
        row: bool,
        new_size: i64,
        need_status: i64,
    ) -> bool {
        if !self.buf.opts.equalalways || !self.ead_allows(row) {
            return false;
        }
        let status = 1i64;
        let Some(&(_, r)) = before.iter().find(|(id, _)| *id == old) else {
            return true;
        };
        let old_size = if row {
            r.w as i64
        } else {
            (r.h as i64) - 1i64 - need_status
        };
        let rest = old_size - new_size - if row { 1 } else { status.max(1) };
        let Some((_, sib)) = self.split.leaf_siblings(old) else {
            return false;
        };
        sib.iter()
            .filter_map(|id| before.iter().find(|(b, _)| b == id))
            .any(|(_, r)| {
                let size = if row { r.w as i64 } else { r.h as i64 - 1i64 };
                size > new_size || size > rest
            })
    }

    /// `do_equal` of `win_split_ins` for the current window split in a row or a column of the layout `before`.
    fn split_needs_equal(
        &self,
        before: &[(usize, Rect)],
        row: bool,
        new_size: i64,
        no_fit: bool,
        need_status: i64,
    ) -> bool {
        let o = &self.buf.opts;
        let status = 1i64;
        let Some(&(_, r)) = before.iter().find(|(id, _)| *id == self.win.id) else {
            return true;
        };
        // The text size of the window split and of the two halves.
        let (old, min) = if row {
            (r.w as i64, o.winminwidth as i64)
        } else {
            ((r.h as i64) - 1i64 - need_status, o.winminheight as i64)
        };
        let rest = old - new_size - if row { 1 } else { status.max(1) };
        let _ = min;
        if no_fit {
            return true;
        }
        if !self.buf.opts.equalalways || !self.ead_allows(row) {
            return false;
        }
        let Some((_, sib)) = self.split.leaf_siblings(self.win.id) else {
            return false;
        };
        sib.iter()
            .filter_map(|id| before.iter().find(|(b, _)| b == id))
            .any(|(_, r)| {
                let size = if row { r.w as i64 } else { r.h as i64 - 1i64 };
                size > new_size || size > rest
            })
    }

    /// The current window is the autocommand window (`is_aucmd_win(curwin)`).
    pub(super) fn in_aucmd_win(&self) -> bool {
        self.aucmd_win == Some(self.win.id)
    }

    /// The windows a script sees (`firstwin` to `lastwin`): the layout, the floats, then the autocommand window while it is the
    /// current one (floating in Neovim, made last).
    pub(super) fn win_list(&self) -> Vec<usize> {
        let mut ids = self.window_ids();
        ids.extend(self.floats.iter().copied());
        ids.extend(self.aucmd_win.filter(|&a| self.win.id == a));
        ids
    }

    /// The preview window ('previewwindow'), if there is one.
    pub(super) fn preview_win(&self) -> Option<usize> {
        self.window_ids()
            .into_iter()
            .find(|&id| self.window_by_id(id).is_some_and(|w| w.opts.previewwindow))
    }

    /// `prepare_tagpreview`: the preview window becomes the current one; when there is none one is split off the current window,
    /// `height` rows (0 or less: half). True when a window was made.
    pub(super) fn prepare_tagpreview(&mut self, height: i64) -> bool {
        if self.win.opts.previewwindow {
            return false;
        }
        // already preview window open, use one.
        if let Some(id) = self.preview_win() {
            self.win_enter(id);
            return false;
        }
        // no preview window open yet. one.
        if !self.split_window(false, usize::try_from(height).unwrap_or(0)) {
            return false;
        }
        // Don't take over 'scrollbind' and 'cursorbind'.
        self.reset_binding();
        for o in [&mut self.win.opts, &mut self.win.all_opts] {
            (o.previewwindow, o.winfixheight) = (true, true);
            // no 'foldcolumn'
            o.fold.column = "0".into();
        }
        true
    }

    /// `back_to_current_window`: after `:pedit` and `:pbuffer` the window that was current is entered again.
    pub(super) fn back_to_current_window(&mut self, save: usize) {
        if self.win.id != save && self.win_list().contains(&save) {
            // Return cursor to where we were
            self.validate_cursor();
            self.win_enter(save);
        }
    }

    /// `ex_pclose`: the preview window is closed.
    pub(super) fn ex_pclose(&mut self, forceit: bool) -> Result<(), String> {
        match self.preview_win() {
            Some(id) => self.ex_win_close(forceit, id),
            None => Ok(()),
        }
    }

    /// `only_one_window`: whether the current window is the only one that counts: a help window (when the current one is not
    /// one) and the preview window do not.
    pub(super) fn only_one_window(&self) -> bool {
        // If there is another tab page there always is another window.
        if self.tabs.len() > 1 {
            return false;
        }
        let help = |b: usize| self.buffer(b).is_some_and(|b| b.opts.buftype == "help");
        let cur_help = self.buf.opts.buftype == "help";
        let count = self.win_list().into_iter().filter(|&id| {
            self.aucmd_win != Some(id)
                && (id == self.win.id
                    || self.window_by_id(id).is_some_and(|w| {
                        !(help(w.buf) && !cur_help) && w.float.is_none() && !w.opts.previewwindow
                    }))
        });
        count.count() <= 1
    }

    /// `win_free_mem`: the window that gets the room of a closed one becomes current, unless it is the preview window: then the
    /// next one in the list that is not (`next` if there is none).
    fn not_preview(&self, next: usize, gone: usize) -> usize {
        if !self
            .window_by_id(next)
            .is_some_and(|w| w.opts.previewwindow)
        {
            return next;
        }
        let ids: Vec<usize> = self
            .window_ids()
            .into_iter()
            .filter(|&i| i != gone)
            .collect();
        let k = ids.iter().position(|&i| i == next).unwrap_or(0);
        (1..ids.len())
            .map(|j| ids[(k + j) % ids.len()])
            .find(|&id| !self.window_by_id(id).is_some_and(|w| w.opts.previewwindow))
            .unwrap_or(next)
    }

    /// `win_split_ins` from a floating window: the last window of the layout is split (`lastwin_nofloating`), and the new window
    /// gets the buffer, cursor and options of the autocommand window.
    fn split_from_aucmd(&mut self, row: bool) -> bool {
        let aw = self.win.id;
        let last = *self.window_ids().last().expect("a window");
        self.park_and_take(last);
        if !self.split_window(row, 0) {
            self.park_and_take(aw);
            return false;
        }
        let i = self
            .windows
            .iter()
            .position(|w| w.id == aw)
            .expect("the autocommand window");
        let a = &self.windows[i];
        let (buf, opts, all_opts, alt, line, col, top) = (
            a.buf,
            a.opts.clone(),
            a.all_opts.clone(),
            a.alt,
            a.line,
            a.col,
            a.top,
        );
        if self.buf.id != buf {
            let j = self
                .buffers
                .iter()
                .position(|b| b.id == buf)
                .expect("a window shows a known buffer");
            mem::swap(&mut self.buf, &mut self.buffers[j]);
        }
        (self.win.buf, self.win.opts, self.win.all_opts, self.win.alt) = (buf, opts, all_opts, alt);
        (self.win.line, self.win.col, self.win.top) = (line, col, top);
        self.clamp_normal();
        true
    }

    /// `win_split_ins` from a float: the last window of the layout (`lastwin_nofloating`) is split, the new window is made like the float
    /// (`win_init(wp, curwin)`) and entered from it.
    fn split_from_float(&mut self, row: bool, size: usize) -> bool {
        let fl = self.win.id;
        let mut w = self.new_split_window();
        (w.jumps, w.jump_add, w.jump_idx) = (
            self.win.jumps.clone(),
            self.win.jump_add.clone(),
            self.win.jump_idx,
        );
        (w.tagstack, w.tagstackidx) = (self.win.tagstack.clone(), self.win.tagstackidx);
        self.copy_loclist_stack(fl, &mut w);
        // `win_init`: the float's frame is not the new window's.
        (w.config, w.float) = (Default::default(), None);
        let last = *self.window_ids().last().expect("a window");
        self.park_and_take(last);
        self.split_new = Some((w, fl));
        // `win_split_ins`: `WinNewPre` before anything is looked at, with the layout locked (`trigger_winnewpre`).
        (self.split_disallowed, self.close_disallowed) =
            (self.split_disallowed + 1, self.close_disallowed + 1);
        self.apply_autocmds(
            super::script::auevents::EVENT_WINNEWPRE,
            None,
            None,
            false,
            None,
        );
        (self.split_disallowed, self.close_disallowed) =
            (self.split_disallowed - 1, self.close_disallowed - 1);
        let flags = self.scripts.cmod_split;
        let row = row || flags & WSP_VERT != 0;
        let ok = self.split_ins(row, flags & !(WSP_VERT | WSP_TOP | WSP_BOT), None, size);
        // Not split: back to the float, if it is still there.
        self.split_new = None;
        if !ok && self.win.id == last && self.window_by_id(fl).is_some() {
            self.park_and_take(fl);
        }
        ok
    }

    /// `check_split_disallowed`: `E242` while the layout is locked; true then.
    pub(super) fn check_split_disallowed(&mut self) -> bool {
        if self.split_disallowed > 0 {
            self.error("E242: Can't split a window while closing another");
            return true;
        }
        false
    }

    /// `window_layout_locked`: `E1312` while the layout is locked; true then.
    pub(super) fn window_layout_locked(&mut self) -> bool {
        if self.split_disallowed > 0 || self.close_disallowed > 0 {
            self.error(E1312);
            return true;
        }
        false
    }

    /// `:sp`/`:vs`: a new window on the current buffer and cursor, before the current one.
    pub(super) fn split_window(&mut self, row: bool, size: usize) -> bool {
        self.split_window_flags(row, size, 0)
    }

    /// `win_split(size, flags)`: [`Editor::split_window`] with flags of its own (`WSP_BELOW`, `WSP_ROOM`) besides those of `:vertical`
    /// and the like.
    pub(super) fn split_window_flags(&mut self, row: bool, size: usize, extra: u8) -> bool {
        if self.check_split_disallowed() {
            return false;
        }
        // `:tab {cmd}` opens a new tab page instead.
        if self.may_open_tabpage() {
            return true;
        }
        // `win_split`: a snapshot of the layout when the quickfix window is made, else the snapshot is no longer valid.
        self.qf_snapshot = None;
        if (self.scripts.cmod_split | extra) & super::script::cmdline::WSP_QUICKFIX != 0 {
            let (fr, _) = self.run_frames(|_, _| {});
            self.qf_snapshot = Some((fr, self.win.id));
        }
        if self.in_aucmd_win() {
            return self.split_from_aucmd(row);
        }
        if self.win.float.is_some() {
            return self.split_from_float(row, size);
        }
        // `win_split_ins`: `WinNewPre` before anything is looked at, with the layout locked (`trigger_winnewpre`).
        (self.split_disallowed, self.close_disallowed) =
            (self.split_disallowed + 1, self.close_disallowed + 1);
        self.apply_autocmds(
            super::script::auevents::EVENT_WINNEWPRE,
            None,
            None,
            false,
            None,
        );
        (self.split_disallowed, self.close_disallowed) =
            (self.split_disallowed - 1, self.close_disallowed - 1);
        // `flags |= cmdmod.cmod_split`: `:vertical` makes any split a side by side one.
        let flags = self.scripts.cmod_split | extra;
        let row = row || flags & WSP_VERT != 0;
        let flags = flags & !WSP_VERT;
        if flags & (WSP_TOP | WSP_BOT) != 0 {
            return self.split_toplevel(row, flags, None, None, size);
        }
        self.split_ins(row, flags, None, size)
    }

    /// `win_split_ins` beside the current window: a new window made like it, or `moving`, a window taken out of the layout
    /// (`win_splitmove`) with the direction its removal gave room in. `size` is what the window gets, 0 for half.
    fn split_ins(
        &mut self,
        row: bool,
        flags: u8,
        moving: Option<(usize, char)>,
        size: usize,
    ) -> bool {
        let (fits, available, min) = self.split_has_room(row, flags & WSP_ROOM != 0);
        if !fits {
            self.error("E36: Not enough room");
            return false;
        }
        // (A float splits the last window of the layout with a window made like the float: `split_from_float`.)
        let (prebuilt, from_float) = self
            .split_new
            .take()
            .map_or((None, None), |(w, f)| (Some(w), Some(f)));
        let mut new = if moving.is_some() {
            None
        } else {
            Some(prebuilt.unwrap_or_else(|| {
                let mut w = self.new_split_window();
                // `win_init`: the location lists of the window split, unless `WSP_NEWLOC`.
                if flags & super::script::cmdline::WSP_NEWLOC == 0 {
                    self.copy_loclist_stack(self.win.id, &mut w);
                }
                // `win_init`: `copy_jumplist`.
                (w.jumps, w.jump_add, w.jump_idx) = (
                    self.win.jumps.clone(),
                    self.win.jump_add.clone(),
                    self.win.jump_idx,
                );
                (w.tagstack, w.tagstackidx) = (self.win.tagstack.clone(), self.win.tagstackidx);
                w
            }))
        };
        let wid = new
            .as_ref()
            .map_or_else(|| moving.expect("a window").0, |w| w.id);
        // `win_split_ins` does not like to take the room of the new window from a window with a fixed size: the windows next to it give
        // that room first.
        let (mut new_size0, mut no_fit, mut did_set_fraction) = (1, false, false);
        // A single window gets a status row when it is split with 'laststatus' 1.
        let need_status = i64::from(self.window_ids().len() == 1 && self.buf.opts.laststatus == 1);
        if need_status == 1 {
            self.clr_eos_for_status();
        }
        // A vertical split gives the new window the height of the old one; a horizontal one sets both heights from their frames (before the layout of the split, as
        // `win_split_ins` sets the heights before `win_equal`).
        if row {
            if let Some(&d) = self.dh.get(&self.win.id) {
                self.dh.insert(wid, d);
            }
        } else {
            self.dh.remove(&self.win.id);
        }
        if self.screen_drawn {
            let rects = self.win_rects();
            let st = 1usize;
            if let Some(&(_, r)) = rects.iter().find(|(id, _)| *id == self.win.id) {
                // The size of the new window is worked out before the old window gets its room.
                new_size0 = if size > 0 {
                    size
                } else if row {
                    r.w / 2
                } else {
                    (r.h - st).saturating_sub(need_status as usize) / 2
                };
                // Not more than there is room for, not less than a window can have (`wmh1` counts the window bar).
                let least = if row {
                    self.buf.opts.winminwidth.max(1) as isize
                } else {
                    self.buf.opts.winminheight.max(1) as isize + self.above_of(self.win.id)
                };
                new_size0 = ((new_size0 as isize).min(available - min - 1)).max(least) as usize;
                // It does not fit in what the window has: the sizes are made equal.
                no_fit = if row {
                    (r.w as isize) - new_size0 as isize - 1 < self.buf.opts.winminwidth as isize
                } else {
                    ((r.h - st) as isize) - need_status as isize - new_size0 as isize - 1
                        < self.buf.opts.winminheight as isize
                };
                let (fixed_h, fixed_w) = (
                    self.fixed_size(self.win.id).0.is_some(),
                    self.fixed_size(self.win.id).1.is_some(),
                );
                if row && fixed_w {
                    self.win_set_size(self.win.id, true, r.w + new_size0 + 1);
                } else if !row && fixed_h {
                    let text = r.h - st;
                    self.set_fraction(self.win.rows);
                    did_set_fraction = true;
                    // `w_status_height` is already 1 when a single window gets its status row (`need_status`).
                    self.win_set_size(
                        self.win.id,
                        false,
                        text + new_size0 + 1 + need_status as usize,
                    );
                }
            }
        }
        let mut before = self.win_rects();
        let before_frames = self.frame_rects();
        let before_status = true;
        // `win_split_ins`: the cursor keeps its place in the old window, by its old height, and the new window takes that place.
        if !did_set_fraction {
            self.set_fraction(self.win.rows);
        }
        // `win_init`: the new window starts as the old one was; a window that moves gets only the fraction.
        let (wrow, frac, pfr) = (self.win.wrow, self.win.fraction, self.win.prev_fraction_row);
        // `win_init` with 'splitkeep': the new window starts with the bottom line, the height and the row of the old one.
        if let Some(w) = new.as_mut() {
            self.spk_win_init(w, &before);
        }
        match &mut new {
            Some(w) => (w.wrow, w.fraction, w.prev_fraction_row) = (wrow, frac, pfr),
            None => {
                if let Some(w) = self.windows.iter_mut().find(|w| w.id == wid) {
                    w.fraction = frac;
                }
            }
        }
        let after = if flags & WSP_BELOW != 0 {
            true
        } else if flags & WSP_ABOVE != 0 {
            false
        } else if row {
            self.buf.opts.splitright
        } else {
            self.buf.opts.splitbelow
        };
        // `do_equal` looks at the frame the window is in before the new one is put in.
        let needs_equal = moving.is_some()
            || self.split_needs_equal(&before, row, new_size0 as i64, no_fit, need_status)
                && size == 0
            || no_fit;
        assert!(
            self.split.insert(self.win.id, wid, row, after),
            "the current window is in the layout"
        );
        let is_new = new.is_some();
        self.windows.extend(new);
        if !self.screen_drawn {
            self.split.equalize();
        } else {
            // `win_split_ins`: the new window takes half of the old one; the sizes are made equal when a window next to it is
            // bigger than one of the halves (or when they do not fit), `win_equal(wp, true, dir)`.
            let new_below = self.below_of(wid) as usize;
            self.split.halve(
                self.win.id,
                wid,
                &before_frames,
                row,
                Halve {
                    new_below,
                    new_text: new_size0,
                },
            );
            if row && is_new {
                self.height_before_width(wid, &mut before);
            }
            if needs_equal {
                let provisional = self.win_rects();
                // The windows get the sizes of the split (`win_new_height`, `win_new_width`) before `win_equal` changes them.
                self.layout_cur = Some(self.win.id);
                self.layout_changed(&before, true);
                self.layout_cur = None;
                before.clone_from(&provisional);
                // `vertical ? (dir == 'v' ? 'b' : 'h') : (dir == 'h' ? 'b' : 'v')`.
                let c = match (row, moving.map(|m| m.1)) {
                    (true, Some('v')) | (false, Some('h')) => 'b',
                    (true, _) => 'h',
                    (false, _) => 'v',
                };
                self.win_equal(wid, true, c, &provisional);
            }
        }
        self.layout_cur = Some(self.win.id);
        self.layout_changed(&before, before_status);
        self.layout_cur = None;
        self.win_fix_scroll(needs_equal);
        // From a float: the new window is entered from it.
        if let Some(f) = from_float
            && self.window_by_id(f).is_some()
        {
            self.park_and_take(f);
        }
        self.win_enter_sized(wid, is_new, row, size);
        true
    }

    /// `win_split_ins` of a vertical split: the new window gets its height (`win_new_height`) while it has no width yet, then
    /// `layout_changed` gives it its width (`win_new_width`).
    fn height_before_width(&mut self, id: usize, before: &mut Vec<(usize, Rect)>) {
        let Some((_, r)) = self.win_rects().into_iter().find(|(i, _)| *i == id) else {
            return;
        };
        let h = r.h.saturating_sub(1 + self.above_of(id) as usize);
        self.with_window(id, |e| e.win_set_inner_size(id, (0, 0), (0, h)));
        before.push((id, Rect { w: 0, ..r }));
    }

    /// `win_split_ins`: with a size given, 'winwidth' (vertical) or 'winheight' is that size while the new window is entered, so it
    /// is not made bigger.
    fn win_enter_sized(&mut self, id: usize, is_new: bool, vertical: bool, size: usize) {
        let saved = (self.buf.opts.winwidth, self.buf.opts.winheight);
        if size != 0 {
            if vertical {
                self.buf.opts.winwidth = size as _;
            } else {
                self.buf.opts.winheight = size as _;
            }
        }
        self.win_enter_ext(id, is_new);
        (self.buf.opts.winwidth, self.buf.opts.winheight) = saved;
    }

    /// `win_split_ins` with `WSP_TOP` or `WSP_BOT`: a window on the far side of the whole layout, full width (`vertical` false) or
    /// full height. `moving` is a window that has been taken out of the layout (`win_splitmove`) and is put back; `dir` the direction
    /// its removal gave room in (`'v'` or `'h'`), which makes the sizes equal. `size` is what the new window gets, 0 for half
    /// (`win_split(size, flags)`: the command-line window asks for 'cmdwinheight' rows).
    /// `win_split_ins` with `need_status`: the line typed last loses what is past the column the shown command had before the window
    /// got its status row (`msg_clr_eos_force` from the old `sc_col`).
    fn clr_eos_for_status(&mut self) {
        let sc = self.sc_col();
        let Some((_, _, t)) = self.cmdline_left.as_mut() else {
            return;
        };
        t.truncate(super::messages::cut_cells(t, sc).len());
    }

    pub(super) fn split_toplevel(
        &mut self,
        vertical: bool,
        flags: u8,
        moving: Option<usize>,
        dir: Option<char>,
        size: usize,
    ) -> bool {
        let top = flags & WSP_TOP != 0;
        let ids = self.window_ids();
        let old = if top {
            ids[0]
        } else {
            *ids.last().expect("a window")
        };
        let n = ids.len();
        let need_status = isize::from(n == 1 && self.buf.opts.laststatus == 1);
        let (wmh, wmw) = (
            self.buf.opts.winminheight as isize,
            self.buf.opts.winminwidth as isize,
        );
        let mut new_size = 1;
        let mut no_fit = false;
        let mut before = Vec::new();
        let mut before_status = false;
        let drawn = self.screen_drawn;
        if drawn {
            let mut rects = self.win_rects();
            let Some(&(_, ro)) = rects.iter().find(|(id, _)| *id == old) else {
                return false;
            };
            let mut room = (true, 0, 0);
            let _ = self.run_frames(|fr, cx| {
                room = fr.split_room(cx, &[], vertical, false, need_status, 0)
            });
            // `E36`: not enough room, or a single window of 'winminheight' rows that cannot get a status row.
            if !room.0 || (!vertical && need_status == 1 && ro.h as isize <= wmh) {
                self.error("E36: Not enough room");
                return false;
            }
            if need_status == 1 {
                self.clr_eos_for_status();
            }
            let (available, min) = (room.1, room.2);
            let (fix_h, fix_w) = (
                self.fixed_size(old).0.is_some(),
                self.fixed_size(old).1.is_some(),
            );
            if vertical {
                let wmw1 = wmw.max(1);
                new_size = (if size > 0 {
                    size as isize
                } else {
                    ro.w as isize / 2
                })
                .min(available - min - 1)
                .max(wmw1);
                no_fit = ro.w as isize - new_size - 1 < wmw;
                if fix_w {
                    self.win_set_size(old, true, (ro.w as isize + new_size + 1) as usize);
                }
            } else {
                let wmh1 = wmh.max(1);
                let oh = ro.h as isize - 1 - need_status;
                new_size = (if size > 0 { size as isize } else { oh / 2 })
                    .min(available - min - 1)
                    .max(wmh1);
                no_fit = oh - new_size - 1 < wmh;
                if fix_h {
                    self.with_window(old, |e| e.set_fraction(e.win.rows));
                    // `oldwin->w_height + new_size + STATUS_HEIGHT` as `win_setheight_win` takes it, with the status row `need_status` gave it.
                    self.unflat_status = need_status;
                    self.win_set_size(
                        old,
                        false,
                        (ro.h as isize - 1 + new_size + 1 + need_status) as usize,
                    );
                    self.unflat_status = 0;
                }
            }
            if fix_h || fix_w {
                rects = self.win_rects();
            }
            before = rects;
            before_status = true;
        }
        let do_equal = drawn
            && (no_fit
                || dir.is_some()
                || size == 0
                    && self.split_needs_equal_for(
                        old,
                        &before,
                        vertical,
                        new_size as i64,
                        need_status as i64,
                    ));
        // The window: a new one made like the current one, or the one that moves.
        let (id, window) = match moving {
            Some(id) => (id, None),
            None => {
                let mut w = self.new_split_window();
                // `win_init`: the location lists of the window split, unless `WSP_NEWLOC`.
                if flags & super::script::cmdline::WSP_NEWLOC == 0 {
                    self.copy_loclist_stack(self.win.id, &mut w);
                }
                let frac = self.with_window(old, |e| {
                    e.set_fraction(e.win.rows);
                    e.win.fraction
                });
                (w.wrow, w.fraction, w.prev_fraction_row) =
                    (self.win.wrow, frac, self.win.prev_fraction_row);
                let rects = self.win_rects();
                self.spk_win_init(&mut w, &rects);
                (w.id, Some(w))
            }
        };
        let mut split = self.split.clone();
        split.insert_toplevel(id, vertical, top);
        if drawn {
            // The new window has the rows below it that the layout it is in gives it, and the windows that had none and get them
            // (`frame_add_statusline`, `frame_add_hsep`) count them in `frame_minheight` before the frames are resized.
            let status_after = self.below_in(&split, id);
            let wb_new = self.window_by_id(id).map_or_else(
                || {
                    window
                        .as_ref()
                        .map_or(self.win.winbar_height, |w| w.winbar_height)
                },
                |w| w.winbar_height,
            );
            let bump: Vec<usize> = self
                .window_ids()
                .into_iter()
                .filter(|&w| self.below_of(w) == 0 && self.below_in(&split, w) == 1)
                .collect();
            let (fr, ch) = self.run_frames(|fr, cx| {
                for &w in &bump {
                    fr.set_st(w, 1);
                }
                fr.insert_toplevel(cx, status_after, wb_new, vertical, top, id, new_size);
            });
            fr.apply(&mut split, true);
            self.split = split;
            self.set_cmdheight(ch);
            self.sync_top(&fr);
        } else {
            self.split = split;
            self.split.equalize();
        }
        if let Some(w) = window {
            self.windows.push(w);
        }
        if do_equal {
            let provisional = self.win_rects();
            let c = if vertical {
                if dir == Some('v') { 'b' } else { 'h' }
            } else if dir == Some('h') {
                'b'
            } else {
                'v'
            };
            self.win_equal(id, true, c, &provisional);
        }
        if drawn {
            self.layout_cur = Some(self.win.id);
            self.layout_changed(&before, before_status);
            self.layout_cur = None;
        }
        self.win_fix_scroll(do_equal);
        if moving.is_none() {
            self.win_enter_sized(id, true, vertical, size);
        }
        true
    }

    /// A window made like the current one, for `win_split_ins` (`win_init`, `win_copy_options`).
    pub(super) fn new_split_window(&mut self) -> Window {
        self.next_win += 1;
        let mut w = Window::new(self.next_win, self.buf.id);
        (w.opts, w.all_opts) = (self.win.opts.clone(), self.win.all_opts.clone());
        for o in [&mut w.opts, &mut w.all_opts] {
            // `copy_winopt` leaves 'winfixbuf' out: a new window does not have it.
            (o.winfixheight, o.winfixwidth, o.previewwindow, o.winfixbuf) =
                (false, false, false, false);
        }
        w.alt = self.win.alt;
        w.winbar_height = self.win.winbar_height;
        // `win_init_some`: the new window uses the argument list of the old one.
        (w.alist, w.arg_idx, w.arg_idx_invalid) =
            (self.win.alist, self.win.arg_idx, self.win.arg_idx_invalid);
        // `win_init`: the local directory of the old window.
        (w.localdir, w.prevdir) = (self.win.localdir.clone(), self.win.prevdir.clone());
        (w.pcmark, w.prev_pcmark) = (self.win.pcmark, self.win.prev_pcmark);
        // `win_copy_options` ends with `check_signcolumn`: the new window has no width of its own yet.
        w.scwidth = super::sign::check_scl(&w.opts, 0);
        // `win_copy_options` ends with `didset_window_options`: `parse_winhl_opt` gives the new window its own 'winhighlight' namespace.
        let st = (w.ns_hl, w.ns_hl_winhl, w.ns_owner, w.ns_spec.clone());
        let (spec, dead) = (w.opts.winhighlight.clone(), w.opts.winhl_dead);
        if let Some(st) = self.parse_winhl_opt(w.id, st, spec, dead, true) {
            (w.ns_hl, w.ns_hl_winhl, w.ns_owner, w.ns_spec) = st;
        }
        // `copyFoldingState`.
        w.fold = self.win.fold.clone();
        (w.line, w.col, w.want_col, w.want_set, w.top, w.off) = (
            self.win.line,
            self.win.col,
            self.win.want_col,
            self.win.want_set,
            self.win.top,
            self.mark_at(self.offset()),
        );
        w
    }

    /// `win_splitmove(wp, size, flags)`: window `id` goes to the far side of the layout (`wincmd K`, `J`, `H`, `L`, with `WSP_TOP` or
    /// `WSP_BOT`) or beside the current window (`win_splitmove()`), where it is entered.
    pub(super) fn win_splitmove(
        &mut self,
        id: usize,
        size: usize,
        flags: u8,
        vertical: bool,
    ) -> bool {
        if self.window_ids().len() == 1 {
            return true;
        }
        if self.aucmd_win == Some(id) || self.check_split_disallowed() {
            return false;
        }
        let before = self.win_rects();
        let before_status = true;
        let saved = self.split.clone();
        let height = self.with_window(id, |e| e.win.rows);
        let dir = if self.split.parent_is_col(id) {
            'v'
        } else {
            'h'
        };
        // `winframe_remove`: the frame goes and the one `win_altframe` names gets its room.
        // A window of the top column that leaves a single frame behind: C does not flatten it until the window is back (a row would send
        // the size to the top frame itself).
        let mut wrapped = false;
        let _ = self.run_frames(|fr, _| {
            wrapped = !fr.row && fr.path_to(id).is_some_and(|p| p.len() == 1) && fr.kids.len() == 2
        });
        self.frame_remove(id);
        self.unflat_root = wrapped;
        let ok = if flags & (WSP_TOP | WSP_BOT) != 0 {
            self.split_toplevel(vertical, flags, Some(id), Some(dir), size)
        } else {
            self.split_ins(vertical, flags, Some((id, dir)), size)
        };
        self.unflat_root = false;
        if !ok {
            self.split = saved;
            return false;
        }
        // Splitting horizontally: the window keeps its height, and the others are made equal.
        if size == 0 && !vertical {
            self.win_set_size(id, false, height);
            if self.buf.opts.equalalways {
                let now = self.win_rects();
                let cur = self.win.id;
                self.win_equal(cur, cur == id, 'v', &now);
                self.layout_cur = Some(id);
                self.layout_changed(&now, true);
                self.layout_cur = None;
                self.win_fix_scroll(true);
            }
        }
        let _ = (before, before_status);
        true
    }

    /// `win_altframe` and what `winframe_remove` does to it: the window that gets the room of window `gone` (and is the current one
    /// when `gone` was), and the index of its frame among the frames that `gone` was in.
    fn removal_target(&self, gone: usize) -> Option<(usize, usize)> {
        let alt = self.split.altframe(
            gone,
            self.buf.opts.splitbelow,
            self.buf.opts.splitright,
            &|id| self.fixed_size(id),
        )?;
        let mut found = None;
        let _ = self.run_frames(|fr, cx| {
            let (Some(path), Some(apath)) = (fr.path_to(gone), fr.path_to(alt)) else {
                return;
            };
            let to = fr.remove_target(cx, &path, apath[path.len() - 1]);
            let parent_path = &path[..path.len() - 1];
            found = Some((fr.at_ref(parent_path).kids[to].first_win(), to));
        });
        found
    }

    /// `winframe_remove`: the frame of window `gone` goes and the frame `win_altframe` names gets its room.
    pub(super) fn frame_remove(&mut self, gone: usize) {
        let pre = self.frame_rects();
        let to = self.removal_target(gone).map(|(_, to)| to);
        let mut new_rects = Vec::new();
        let _ = self.run_frames(|fr, cx| {
            let (Some(path), Some(to)) = (fr.path_to(gone), to) else {
                return;
            };
            fr.remove(cx, &path, to);
            fr.rects(0, 0, true, &mut new_rects);
        });
        // The shape of the layout without the window, with the sizes the frames have.
        self.split.remove(gone, None);
        super::frames::Frame::of_dh(
            &self.split,
            &new_rects,
            true,
            &|_| 0,
            &|id| self.below_of(id),
            &|id| self.above_of(id),
        )
        .apply(&mut self.split, true);
        self.forget_touched();
        // `winframe_remove` + `frame_flatten`: the top frame is as high as the frames it held (a single window gets that height).
        if self.screen_drawn && self.window_ids().len() == 1 {
            let used = pre
                .iter()
                .map(|(_, r)| r.y + r.h)
                .max()
                .unwrap_or(0)
                .saturating_sub(self.win_area(self.screen).y);
            // The window keeps its height while its frame is the top frame: it is lower than it.
            // A frame that overflowed the top frame (a status row set without a frame, `E36`) keeps overflowing it.
            let top = self.win_area(self.screen).h;
            if let Some(&id) = self.window_ids().first() {
                let kept = self.dh.get(&id).copied().unwrap_or(0);
                self.dh.insert(id, used as isize - top as isize + kept);
            }
            self.top_h = top;
        }
    }

    /// `win_split_ins`'s check that there is room for the new window (`E36`).
    /// With `room` (`WSP_ROOM`) the new window needs 'winheight' rows ('winwidth' columns) instead of 'winminheight'.
    fn split_has_room(&mut self, row: bool, room: bool) -> (bool, isize, isize) {
        if !self.screen_drawn {
            return (true, isize::MAX / 4, 0);
        }
        let n = self.window_ids().len();
        // A single window gets a status row when it is split with 'laststatus' 1.
        let need_status = isize::from(n == 1 && self.buf.opts.laststatus == 1);
        let (id, ea) = (self.win.id, self.buf.opts.equalalways);
        let (wh, wiw) = (
            self.buf.opts.winheight as isize,
            self.buf.opts.winwidth as isize,
        );
        let mut ok = (true, isize::MAX / 4, 0);
        let _ = self.run_frames(|fr, cx| {
            if let Some(path) = fr.path_to(id) {
                let extra = if !room {
                    0
                } else if row {
                    wiw - cx.wmw.max(1)
                } else {
                    wh - cx.wmh.max(1)
                };
                ok = fr.split_room(cx, &path, row, ea, need_status, extra);
            }
        });
        ok
    }

    /// The window a count or a window number names (`:close 2`, `:2hide`): in layout order, one too large is the last window.
    pub(super) fn window_by_number(&self, n: Option<usize>) -> usize {
        let ids = self.win_list();
        n.map_or(self.win.id, |n| ids[(n.max(1) - 1).min(ids.len() - 1)])
    }

    /// `win_find_nr` for `:close` and `:hide` with a count: only the windows that have a number count, past them `lastwin`.
    fn win_find_nr_or_last(&self, n: Option<usize>) -> usize {
        let ids = self.win_list();
        let tab = self.cur_tab;
        n.map_or(self.win.id, |n| {
            ids.iter()
                .copied()
                .filter(|&w| self.win_has_winnr_tp(w, tab))
                .nth(n.max(1) - 1)
                .unwrap_or(ids[ids.len() - 1])
        })
    }

    /// `win_close(win, free_buf, ..)`: the window goes; with `free_buf` its buffer is unloaded when no window shows it any more.
    pub(super) fn win_close(&mut self, id: usize, free_buf: bool) -> Result<(), String> {
        if self.is_float(id) {
            return self.float_close(id, free_buf);
        }
        let ids = self.window_ids();
        let (prev_curtab, had_diffmode) = (
            self.cur_tab,
            self.window_by_id(id).is_some_and(|w| w.opts.diff),
        );
        if self.aucmd_win == Some(id) {
            return Err(E813.into());
        }
        // `last_window`: the only window of the only tab page.
        if ids.len() == 1 && self.tabs.len() == 1 {
            return Err("E444: Cannot close last window".into());
        }
        if self.split_disallowed > 0 || self.close_disallowed > 0 {
            return Err(E1312.into());
        }
        if ids.len() == 1 {
            // The last window of a tab page: the floats go first (`can_close_floating_windows`), then the tab page with it.
            if !self.floats.is_empty() {
                let lost = |e: &Self, f: usize| {
                    let b = e.win_buf(f);
                    let n = usize::from(e.win.buf == b)
                        + e.windows.iter().filter(|w| w.buf == b).count();
                    e.buffer(b).is_some_and(Buffer::is_dirty) && n <= 1 && !e.buf_hide()
                };
                if self.floats.iter().any(|&f| self.aucmd_win == Some(f)) {
                    return Err(
                        "E814: Cannot close window, only autocmd window would remain".into(),
                    );
                }
                if self.floats.iter().any(|&f| lost(self, f)) {
                    return Err(
                        "E5601: Cannot close window, only floating window would remain".into(),
                    );
                }
                while let Some(&f) = self.floats.last() {
                    let free = !self.buf_hide();
                    self.win_close(f, free)?;
                    if self.floats.last() == Some(&f) {
                        return Ok(());
                    }
                }
                if self.window_by_id(id).is_none() {
                    return Ok(());
                }
                if self.window_ids().len() == 1 && self.tabs.len() == 1 {
                    return Err("E444: Cannot close last window".into());
                }
            }
            // The window is gone with its tab page, but `win_close` fails: the callers that loop stop.
            self.close_last_window_tabpage(id, free_buf);
            return Err(String::new());
        }
        let gone = id;
        let (before, before_status) = (self.win_rects(), true);
        let was_cur = self.win.id;
        // Closing the quickfix window may restore the layout from before it was opened; closing another one makes that snapshot invalid.
        let quickfix_window = self
            .buffer(self.win_buf(gone))
            .is_some_and(|b| b.opts.bt_quickfix());
        if !quickfix_window {
            self.qf_snapshot = None;
        }
        let buf = if gone == self.win.id {
            use super::script::auevents::{EVENT_BUFLEAVE, EVENT_WINLEAVE};
            let next = self
                .removal_target(gone)
                .expect("another window gets the room")
                .0;
            let buf = self.buf.id;
            if self.window_by_id(next).is_some_and(|w| w.buf != buf) {
                self.au_buf(EVENT_BUFLEAVE, buf);
                if self.win.id != gone || self.window_ids().len() == 1 {
                    return Ok(());
                }
            }
            self.au_buf(EVENT_WINLEAVE, self.buf.id);
            if self.win.id != gone || self.window_ids().len() == 1 {
                return Ok(());
            }
            if !self.trigger_winclosed(gone) {
                return Ok(());
            }
            self.qf_unlist_on_close(gone);
            let next = self
                .removal_target(gone)
                .expect("another window gets the room")
                .0;
            let buf = self.buf.id;
            // `close_buffer` before the window goes: its buffer is still current.
            if self.buf_nwindows() == 1 {
                self.buf_win_leave(buf, free_buf.then_some(super::bufdel::BufAction::Unload));
                if self.win.id != gone || self.buf.id != buf || self.window_ids().len() == 1 {
                    return Ok(());
                }
            }
            // `close_buffer`: the options of the window are kept for the buffer it showed, and a cursor in line 1 is not a position.
            let lnum = if self.win.line == 0 {
                0
            } else {
                self.win.line + 1
            };
            self.save_winopts(buf, gone, self.win.opts.clone(), (lnum, self.win.col));
            let mut next = self.not_preview(next, gone);
            // Closing the quickfix window moves the cursor back to the current window of the snapshot.
            if quickfix_window
                && let Some(&(_, w)) = self
                    .qf_snapshot
                    .as_ref()
                    .filter(|s| s.1 != gone && self.window_ids().contains(&s.1))
            {
                next = w;
            }
            self.park_and_take(next);
            buf
        } else {
            if !self.trigger_winclosed(gone) {
                return Ok(());
            }
            self.qf_unlist_on_close(gone);
            let Some(w) = self.windows.iter().find(|w| w.id == gone) else {
                return Ok(());
            };
            if !self.shown_in_a_window_but(w.buf, gone) {
                self.au.left = Some(w.buf);
            }
            let (buf, opts, lnum, col) = (
                w.buf,
                w.opts.clone(),
                if w.line == 0 { 0 } else { w.line + 1 },
                w.col,
            );
            self.save_winopts(buf, gone, opts, (lnum, col));
            buf
        };
        let mut equalized = false;
        let mut before = before;
        if !self.screen_drawn {
            self.split.remove(gone, None);
            self.split.equalize();
        } else {
            let parent = self.split.parent_len(gone);
            let layout_before = self.split.clone();
            self.frame_remove(gone);
            if self.buf.opts.equalalways
                && let Some((row, n)) = parent
                && self.ead_allows(row)
            {
                // Only the frame the closed window was in is done when the window that is current now is next to it (and
                // that frame is still there); otherwise all the windows are.
                let cur = self.win.id;
                let current = layout_before.closed_parent_is_parent_of(gone, cur);
                let _ = n;
                let provisional = self.win_rects();
                // `winframe_remove` gives the room to its neighbor (`frame_new_height`) before `win_equal` spreads it: curwin is
                // still the closed window then.
                self.layout_cur = (gone != was_cur).then_some(was_cur);
                self.layout_changed(&before, before_status);
                self.layout_cur = None;
                before.clone_from(&provisional);
                self.win_equal(cur, current, if row { 'h' } else { 'v' }, &provisional);
                equalized = true;
            }
        }
        // `win_free`: the window gives up its argument list.
        let gone_alist = self
            .windows
            .iter()
            .find(|w| w.id == gone)
            .map_or(0, |w| w.alist);
        // `win_free`: `qf_free_all(wp)`.
        self.qf_free_all(Some(gone));
        self.windows.retain(|w| w.id != gone);
        self.alist_unlink_check(gone_alist);
        self.free_window(gone);
        // The windows that got the room of the closed one change their height.
        self.layout_cur = Some(if gone == was_cur {
            self.win.id
        } else {
            was_cur
        });
        self.layout_changed(&before, before_status);
        self.layout_cur = None;
        // `last_status(false)`, then `win_equal` or `win_fix_scroll(false)`.
        self.spk_last_status();
        self.win_fix_scroll(equalized);
        // `win_enter_ext` of the window that is current now.
        if gone == was_cur {
            if !self.spk_cursor() {
                self.win_enter_fix_cursor(false);
            }
            self.update_cwd(true);
            self.enforce_win_size();
        }
        // `win_free`: no window is the previous one when it is gone.
        if self.prevwin == Some(gone) {
            self.prevwin = None;
        }
        self.unload_if_unused(buf, free_buf);
        if gone == was_cur {
            self.enter_window_events(buf);
        }
        // After closing the quickfix window, try restoring the window layout from before it was opened.
        if quickfix_window {
            self.restore_qf_snapshot(gone == was_cur);
        }
        // If the window had 'diff' set and now there is only one window left in the tab page with 'diff' set, and "closeoff" is in
        // 'diffopt', then execute ":diffoff!".
        if self.diffopt_closeoff() && had_diffmode && self.cur_tab == prev_curtab {
            let diffcount = self
                .win_list()
                .into_iter()
                .filter(|&w| self.window_by_id(w).is_some_and(|x| x.opts.diff))
                .count();
            if diffcount == 1 {
                self.do_cmdline(Some("diffoff!".into()), false, false, false);
            }
        }
        Ok(())
    }

    /// `restore_snapshot(SNAP_QUICKFIX_IDX, close_curwin)`: the sizes of the snapshot come back when the layout has its shape and size
    /// again and its current window is still there (then current again when the closed window was).
    fn restore_qf_snapshot(&mut self, close_curwin: bool) {
        let Some((sn, cur)) = self.qf_snapshot.take() else {
            return;
        };
        if !self.screen_drawn || !self.window_ids().contains(&cur) {
            return;
        }
        fn same_shape(a: &super::frames::Frame, b: &super::frames::Frame) -> bool {
            a.win.is_some() == b.win.is_some()
                && a.row == b.row
                && a.kids.len() == b.kids.len()
                && a.kids.iter().zip(&b.kids).all(|(x, y)| same_shape(x, y))
        }
        fn restore(sn: &super::frames::Frame, fr: &mut super::frames::Frame) {
            (fr.w, fr.h) = (sn.w, sn.h);
            for (s, f) in sn.kids.iter().zip(fr.kids.iter_mut()) {
                restore(s, f);
            }
        }
        let (top, _) = self.run_frames(|_, _| {});
        if sn.w != top.w || sn.h != top.h || !same_shape(&sn, &top) {
            return;
        }
        let rects = self.win_rects();
        self.with_frames(|fr, _| restore(&sn, fr));
        self.layout_cur = Some(self.win.id);
        self.layout_changed(&rects, true);
        self.layout_cur = None;
        if close_curwin && cur != self.win.id {
            self.win_enter(cur);
        }
    }

    /// `trigger_winclosed`: `WinClosed` of window `id`, with its number as the pattern; false when autocommands closed it, or
    /// left it the only one.
    pub(super) fn trigger_winclosed(&mut self, id: usize) -> bool {
        let buf = self.window_by_id(id).map_or(self.buf.id, |w| w.buf);
        let winid = id.to_string();
        self.apply_autocmds(
            super::script::auevents::EVENT_WINCLOSED,
            Some(&winid),
            Some(&winid),
            false,
            Some(buf),
        );
        // (`one_window`: a float is never the last window.)
        self.window_by_id(id).is_some() && (self.is_float(id) || self.window_ids().len() > 1)
    }

    /// The end of `win_enter_ext` for the window that took the place of a closed one: `WinEnter`, and `BufEnter` when it shows
    /// another buffer than `left` did.
    pub(super) fn enter_window_events(&mut self, left: usize) {
        use super::script::auevents::{EVENT_BUFENTER, EVENT_WINENTER};
        self.au_buf(EVENT_WINENTER, self.buf.id);
        if self.buf.id != left {
            self.au_buf(EVENT_BUFENTER, self.buf.id);
        }
    }

    /// Whether a window other than `win` shows buffer `buf`.
    pub(super) fn shown_in_a_window_but(&self, buf: usize, win: usize) -> bool {
        (self.win.id != win && self.win.buf == buf)
            || self.windows.iter().any(|w| w.id != win && w.buf == buf)
    }

    /// `ex_close` and `ex_win_close`: close the window `wnr` names (the current one without it). A buffer that would be lost is
    /// refused (`E37`) unless it is hidden or `forceit`.
    pub(super) fn ex_close(&mut self, forceit: bool, wnr: Option<usize>) -> Result<(), String> {
        let id = self.win_find_nr_or_last(wnr);
        self.ex_win_close(forceit, id)
    }

    /// `ex_win_close`: window `id` goes; a changed buffer that no other window shows refuses unless `forceit` or 'hidden'.
    pub(super) fn ex_win_close(&mut self, forceit: bool, id: usize) -> Result<(), String> {
        // `ex_win_close`: never the autocommand window.
        if self.aucmd_win == Some(id) {
            return Err(E813.into());
        }
        if self.window_layout_locked() {
            return Ok(());
        }
        let buf = if id == self.win.id {
            self.buf.id
        } else {
            self.windows
                .iter()
                .find(|w| w.id == id)
                .map_or(self.buf.id, |w| w.buf)
        };
        let nwindows =
            usize::from(self.win.buf == buf) + self.windows.iter().filter(|w| w.buf == buf).count();
        let mut need_hide = self.buffer(buf).is_some_and(Buffer::is_dirty) && nwindows <= 1;
        if need_hide && !self.buf_hide() && !forceit {
            if !(self.confirm_on() && self.buf.opts.write) {
                self.error(ex::DIRTY);
                return Ok(());
            }
            self.dialog_changed(buf, false);
            if self.buf_changed(buf) {
                return Ok(());
            }
            need_hide = false;
        }
        let free = !need_hide && !self.buf_hide();
        if let Err(m) = self.win_close(id, free) {
            self.error(m);
        }
        Ok(())
    }

    /// `ex_hide`: the window goes, its buffer is not unloaded.
    pub(super) fn ex_hide(&mut self, wnr: Option<usize>) {
        let id = self.win_find_nr_or_last(wnr);
        if self.aucmd_win == Some(id) {
            return self.error(E813);
        }
        if self.window_layout_locked() {
            return;
        }
        if let Err(m) = self.win_close(id, false) {
            self.error(m);
        }
    }

    /// `win_drag_status_line` (`vsep` false) and `win_drag_vsep_line`: the status row of window `id` moves `offset` rows down, or its
    /// separator `offset` columns right; negative is up or left.
    pub(super) fn win_drag(&mut self, id: usize, vsep: bool, offset: isize) {
        let rects = self.win_rects();
        self.with_frames(|fr, cx| {
            let Some(path) = fr.path_to(id) else { return };
            if vsep {
                fr.drag_vsep_line(cx, &path, offset);
            } else {
                fr.drag_status_line(cx, &path, offset);
            }
        });
        self.layout_cur = Some(self.win.id);
        self.layout_changed(&rects, true);
        self.layout_cur = None;
        if !vsep {
            self.win_fix_scroll(true);
        }
    }

    /// `win_setheight_win` and `win_setwidth_win`: window `id` gets `size` rows (`width` false, the status row not counted) or
    /// columns, taking them from the windows next to it or giving them.
    pub(super) fn win_set_size(&mut self, id: usize, width: bool, size: usize) {
        let rects = self.win_rects();
        let before_status = true;
        // The rows below the text of the window are part of its frame.
        let status = self.below_of(id);
        let (wmh, wmw) = (self.buf.opts.winminheight, self.buf.opts.winminwidth);
        // The current window is at least one row or column, even when 'winminheight' or 'winminwidth' is 0; it keeps room
        // for its window bar too (`win_setheight_win`).
        let size = if width {
            if id == self.win.id {
                size.max(wmw).max(1)
            } else {
                size
            }
        } else {
            size.max(
                (if id == self.win.id { wmh.max(1) } else { wmh }) + self.above_of(id) as usize,
            )
        };
        let cur = self.win.id;
        self.with_frames(|fr, cx| {
            let Some(path) = fr.path_to(id) else { return };
            if width {
                // The frame has the separator column of the window.
                let vsep = isize::from(!fr.is_right(&path));
                fr.set_width(cx, &path, size as isize + vsep);
            } else {
                fr.set_height(cx, &path, size as isize + status);
            }
        });
        self.layout_cur = Some(cur);
        self.layout_changed(&rects, before_status);
        self.layout_cur = None;
        if !width {
            self.win_fix_scroll(true);
        }
    }

    /// The terminal got another size: `frame_new_height` and `frame_new_width` of the top frame give the windows what there is.
    pub(super) fn screen_changed(&mut self, area: Rect) {
        // `win_new_screen_rows` also when the tab pages line came or went.
        let tl = self.tabline_height();
        if area == self.screen && tl == self.tl_h {
            return;
        }
        self.tl_h = tl;
        if !self.screen_drawn && self.window_ids().len() > 1 {
            // Windows made before the screen had its size (`-o`, an init file): the sizes are made equal, as `main` does.
            self.screen = area;
            self.split.equalize();
            let cur = self.win.id;
            self.win_equal(cur, false, 'b', &[]);
            return;
        }
        // `win_new_height` of each window: it keeps the cursor where it was (`scroll_to_fraction`).
        let before = (self.window_ids().len() > 1).then(|| self.win_rects());
        if self.window_ids().len() > 1 {
            let (fr, _) = self.run_frames(|fr, cx| {
                fr.screen_size(cx, area.w as isize, self.default_top(area.h) as isize)
            });
            let mut split = self.split.clone();
            fr.apply(&mut split, true);
            self.split = split;
            self.sync_top(&fr);
        }
        self.screen = area;
        if self.window_ids().len() == 1 {
            self.reset_top();
        }
        if let Some(before) = before {
            self.layout_cur = Some(self.win.id);
            self.layout_changed(&before, true);
            self.layout_cur = None;
        }
        if !self.skip_win_fix_scroll {
            self.win_fix_scroll(true);
        }
    }

    /// 'cmdheight' as a layout made it (the screen has the rest); `min_set_ch` stays what was set.
    fn set_cmdheight(&mut self, ch: usize) {
        if ch == self.buf.opts.cmdheight {
            return;
        }
        self.buf.opts.cmdheight = ch;
        self.on_global(|g| g.cmdheight = ch);
        self.share_global();
        self.screen.h = self.term_rows.saturating_sub(ch).max(1);
    }

    /// `command_height`: 'cmdheight' was set to `new` (it was `old`): the windows give their rows to the command line or get them
    /// back; `min_set_ch` becomes the new value.
    pub(super) fn command_height(&mut self, old: usize, new: usize) {
        let rects = self.win_rects();
        let before_status = true;
        let mut res = (true, new as isize);
        // The layout is made for the new height: the screen is as high as it leaves.
        let (fr, _) =
            self.run_frames(|fr, cx| res = fr.command_height(cx, old as isize, new as isize));
        // `command_height`: when the windows cannot give the rows, 'cmdheight' is what they gave (`p_ch = old_p_ch`).
        let new = res.1 as usize;
        if !res.0 {
            self.error("E36: Not enough room");
            self.buf.opts.cmdheight = new;
            self.on_global(|g| g.cmdheight = new);
            self.share_global();
        }
        let mut split = self.split.clone();
        fr.apply(&mut split, true);
        self.split = split;
        self.min_set_ch = new;
        self.screen.h = self.term_rows.saturating_sub(new).max(1);
        self.sync_top(&fr);
        if self.window_ids().len() == 1 {
            self.reset_top();
        }
        self.layout_cur = Some(self.win.id);
        self.layout_changed(&rects, before_status);
        self.layout_cur = None;
        self.win_fix_scroll(true);
    }

    /// 'laststatus' changed from `old_ls` (`did_set_laststatus`, then `last_status`): the top frame gives its last row to the global
    /// statusline or gets it back, and the windows at the bottom that had no status row and get one take the row from their own text
    /// or a frame (`Frame::gain_status`); `E36` when no frame has a row to give: the status row stays and the window is one row
    /// higher than its frame. `before` and `old_below` are the layout and the rows below each window before the option changed.
    pub(super) fn laststatus_changed(
        &mut self,
        before: &[(usize, Rect)],
        old_below: &[(usize, isize)],
        old_ls: i64,
    ) {
        let (was3, is3) = (old_ls == 3, self.buf.opts.laststatus == 3);
        let old = |id: usize| {
            old_below
                .iter()
                .find(|(i, _)| *i == id)
                .map_or(1, |&(_, b)| b)
        };
        let gain: Vec<usize> = self
            .window_ids()
            .into_iter()
            .filter(|&id| old(id) == 0 && self.below_of(id) == 1 && self.split.at_bottom(id))
            .collect();
        let mut failed = Vec::new();
        if self.window_ids().len() > 1 {
            let (adj, below) = (
                |id: usize| self.dh.get(&id).copied().unwrap_or(0) + 1 - old(id),
                |id: usize| old(id),
            );
            let above = |id: usize| self.above_of(id);
            let (fr, _) = self.run_frames_with(before, &adj, &below, &above, |fr, cx| {
                if is3 != was3 {
                    fr.resize_top(cx, if is3 { -1 } else { 1 });
                }
                failed = fr.gain_status(cx, &gain);
            });
            let mut split = self.split.clone();
            fr.apply(&mut split, true);
            self.split = split;
            self.sync_top(&fr);
        } else {
            self.reset_top();
            // The only window is the top frame: it needs `'winminheight'` and the row.
            if !gain.is_empty() && self.top_h as isize <= self.buf.opts.winminheight as isize + 1 {
                failed = gain;
            }
        }
        if !failed.is_empty() {
            self.error("E36: Not enough room");
            for id in failed {
                *self.dh.entry(id).or_insert(0) += 1;
            }
        }
        self.layout_cur = Some(self.win.id);
        self.layout_changed(before, true);
        self.layout_cur = None;
        self.spk_last_status();
    }

    /// The frames of the layout, changed by `f`, and put back.
    fn with_frames(&mut self, f: impl FnOnce(&mut super::frames::Frame, &super::frames::FrameCtx)) {
        let (fr, ch) = self.run_frames(f);
        let mut split = self.split.clone();
        fr.apply(&mut split, true);
        self.split = split;
        self.set_cmdheight(ch);
        self.sync_top(&fr);
    }

    /// `run_frames` for the code that sets options.
    pub(super) fn run_frames_pub(
        &self,
        f: impl FnOnce(&mut super::frames::Frame, &super::frames::FrameCtx),
    ) -> (super::frames::Frame, usize) {
        self.run_frames(f)
    }

    /// The frames of the layout, changed by `f` (the layout itself is not).
    fn run_frames(
        &self,
        f: impl FnOnce(&mut super::frames::Frame, &super::frames::FrameCtx),
    ) -> (super::frames::Frame, usize) {
        let rects = self.win_rects();
        self.run_frames_from(&rects, f)
    }

    /// `run_frames` for the layout as `rects` say it was.
    fn run_frames_from(
        &self,
        rects: &[(usize, Rect)],
        f: impl FnOnce(&mut super::frames::Frame, &super::frames::FrameCtx),
    ) -> (super::frames::Frame, usize) {
        self.run_frames_with(
            rects,
            &|id| self.adj(id),
            &|id| self.below_of(id),
            &|id| self.above_of(id),
            f,
        )
    }

    /// `run_frames` for a layout where the windows have the rows below them (`below`) and the heights from their frames (`adj`) given.
    fn run_frames_with(
        &self,
        rects: &[(usize, Rect)],
        adj: &dyn Fn(usize) -> isize,
        below: &dyn Fn(usize) -> isize,
        above: &dyn Fn(usize) -> isize,
        f: impl FnOnce(&mut super::frames::Frame, &super::frames::FrameCtx),
    ) -> (super::frames::Frame, usize) {
        let mut fr = super::frames::Frame::of_dh(&self.split, rects, true, adj, below, above);
        // `topframe->fr_height`, which is not always what the frames below it add up to.
        if self.top_h > 0 {
            fr.h = self.top_h as isize;
        }
        let (wfh, wfw) = (
            |id: usize| self.fixed_size(id).0.is_some(),
            |id: usize| self.fixed_size(id).1.is_some(),
        );
        let o = &self.buf.opts;
        let cx = super::frames::FrameCtx {
            wmh: o.winminheight as isize,
            wmw: o.winminwidth as isize,
            columns: self.screen.w as isize,
            rows_total: self
                .term_rows
                .saturating_sub(usize::from(self.buf.opts.laststatus == 3) + self.tl_h)
                as isize,
            unflat_status: self.unflat_status,
            unflat_dh: if self.unflat_root {
                self.window_ids()
                    .first()
                    .and_then(|id| self.dh.get(id))
                    .copied()
                    .unwrap_or(0)
            } else {
                0
            },
            cmdheight: std::cell::Cell::new(o.cmdheight as isize),
            min_set_ch: self.min_set_ch as isize,
            wfh: &wfh,
            wfw: &wfw,
            cur: Some(self.win.id),
            unflat: self.unflat_root,
            touched: &self.touched,
        };
        f(&mut fr, &cx);
        (fr, cx.cmdheight.get() as usize)
    }

    /// Changes the height (`width` false) or width of the current window; the neighbours give or take the difference. A given
    /// height or width leaves out the status row, like Neovim's.
    pub(super) fn resize_window(&mut self, width: bool, how: Resize) {
        self.resize_window_of(self.win.id, width, how);
    }

    /// `ex_resize` of window `id` (`:{N}resize`).
    pub(super) fn resize_window_of(&mut self, id: usize, width: bool, how: Resize) {
        if !self.screen_drawn {
            return;
        }
        let rects = self.win_rects();
        let Some(&(_, r)) = rects.iter().find(|(w, _)| *w == id) else {
            return;
        };
        let status = usize::from(!width && true);
        let cur = if width { r.w } else { r.h - status };
        let size = match how {
            Resize::To(n) => n,
            Resize::By(d) => (cur as isize).saturating_add(d).max(0) as usize,
            Resize::Max => 9999,
            Resize::Fill => self.term_rows.saturating_sub(self.min_set_ch),
        };
        self.win_set_size(id, width, size);
    }

    /// The current window gets at least `winheight` rows and `winwidth` columns when others can give
    /// them (vim does it when a window is entered).
    pub(super) fn enforce_win_size(&mut self) {
        if !self.screen_drawn {
            return;
        }
        let (rows, cols) = (self.buf.opts.winheight, self.buf.opts.winwidth);
        let status = 1usize;
        let (id, wfh, wfw) = (
            self.win.id,
            self.fixed_size(self.win.id).0.is_some(),
            self.fixed_size(self.win.id).1.is_some(),
        );
        let size = |e: &Self| {
            e.win_rects()
                .iter()
                .find(|(i, _)| *i == id)
                .map(|(_, r)| (r.h.saturating_sub(status), r.w))
        };
        // `win_enter_ext`: at least 'winheight' rows and 'winwidth' columns, unless the size is fixed.
        if size(self).is_some_and(|(h, _)| h < rows && !wfh) {
            self.win_set_size(id, false, rows);
        } else if size(self).is_some_and(|(h, _)| h == 0) {
            self.win_set_size(id, false, 1);
        }
        if size(self).is_some_and(|(_, w)| w < cols && !wfw) {
            self.win_set_size(id, true, cols);
        }
    }

    /// `close_others(message, forceit)` (`:only`, `Ctrl+W o`): every other window goes, except one whose buffer is changed and
    /// would be lost (not hidden, in no other window, no `!`). A 'winpinned' window stays unless `ignore_pinned` (`:tabclose`).
    pub(super) fn only_window(&mut self, forceit: bool, message: bool, ignore_pinned: bool) {
        // `close_others` from a floating window: nothing, said outside autocommands.
        if self.in_aucmd_win() || self.win.float.is_some() {
            if message && !self.au.busy {
                self.error("E5601: Cannot close window, only floating window would remain");
            }
            return;
        }
        if self.win_list().len() == 1 {
            if message && !self.au.busy {
                self.info("Already only one window");
            }
            return;
        }
        for id in self.win_list() {
            if id == self.win.id
                || self
                    .window_by_id(id)
                    .is_none_or(|w| w.opts.winpinned && !ignore_pinned)
            {
                continue;
            }
            let Some(buf) = self.windows.iter().find(|w| w.id == id).map(|w| w.buf) else {
                continue;
            };
            // Check if it's allowed to abandon this window ('autowrite' writes it).
            if !self.can_abandon(buf, forceit) {
                if !self.win_list().contains(&id) {
                    continue;
                }
                if message && self.confirm_on() && self.buf.opts.write {
                    self.dialog_changed(buf, false);
                    if !self.win_list().contains(&id) {
                        continue;
                    }
                }
                if self.buf_changed(buf) {
                    continue;
                }
            }
            if !self.win_list().contains(&id) {
                continue;
            }
            let changed = self.buf_changed(buf);
            let free = !self.buffer(buf).is_some_and(|b| self.buf_hide_of(b)) && !changed;
            let _ = self.win_close(id, free);
        }
        // Only when a window that is not pinned is left.
        if message
            && self.win_list().len() > 1
            && self.win_list().into_iter().any(|id| {
                id != self.win.id && self.window_by_id(id).is_some_and(|w| !w.opts.winpinned)
            })
        {
            self.error("E445: Other window contains changes");
        }
    }

    /// `Ctrl+W` followed by `c`; `n` is the count.
    pub(super) fn window_cmd(&mut self, c: char, count: Option<usize>) {
        let n = count.unwrap_or(1);
        let res: Result<(), String> = match c {
            'h' | 'j' | 'k' | 'l' => {
                // `win_goto_ver`/`win_goto_hor`: `win_vert_neighbor`, `win_horz_neighbor`.
                let id = self.win_neighbor(self.win.id, c, n);
                self.win_enter(id);
                Ok(())
            }
            'p' => {
                // `win_goto_prev`: back to the window left last; nothing when there is none.
                match self.prevwin.filter(|&p| {
                    self.win_list().contains(&p)
                        && self
                            .window_by_id(p)
                            .is_some_and(|w| !w.config.hide && w.config.focusable)
                }) {
                    Some(p) => self.win_enter(p),
                    None => self.beep_flush(),
                }
                Ok(())
            }
            'w' | 'W' => {
                // `CTRL-W w` and `W`: the next and the previous window, wrapping; with a count that window.
                // From the autocommand window too, which is last.
                let ids = self.win_list();
                // A float that is hidden or not focusable is passed over.
                let skip = |i: usize| {
                    self.window_by_id(ids[i]).is_some_and(|w| {
                        w.float.is_some() && (w.config.hide || !w.config.focusable)
                    })
                };
                if ids.len() == 1 && count != Some(1) {
                    self.beep_flush();
                } else {
                    let at = ids
                        .iter()
                        .position(|&id| id == self.win.id)
                        .expect("listed");
                    let id = match count {
                        Some(k) if k > 0 => {
                            let (mut i, mut last_focusable) = (0, 0);
                            for _ in 1..k {
                                if !skip(i) {
                                    last_focusable = i;
                                }
                                if i + 1 == ids.len() {
                                    break;
                                }
                                i += 1;
                            }
                            while i < ids.len() && skip(i) {
                                i += 1;
                            }
                            ids[if i == ids.len() { last_focusable } else { i }]
                        }
                        _ if c == 'W' => {
                            let mut i = Some(if at == 0 { ids.len() - 1 } else { at - 1 });
                            while let Some(k) = i.filter(|&k| skip(k)) {
                                i = k.checked_sub(1);
                            }
                            // (Neovim stops at `NULL` before the first window: `win_goto(NULL)` does nothing.)
                            match i {
                                Some(k) => ids[k],
                                None => self.win.id,
                            }
                        }
                        _ => {
                            let mut i = at + 1;
                            while i < ids.len() && skip(i) {
                                i += 1;
                            }
                            ids[if i == ids.len() { 0 } else { i }]
                        }
                    };
                    self.win_enter(id);
                }
                Ok(())
            }
            // split current window and edit alternate file
            '^' | '\x1e' => {
                self.end_visual_mode();
                let nr = count.unwrap_or(0);
                let exists = if nr == 0 {
                    self.win.alt.is_some_and(|id| self.buffer(id).is_some())
                } else {
                    self.buffer(nr).is_some()
                };
                if !exists {
                    Err(if nr == 0 {
                        "E23: No alternate file".to_string()
                    } else {
                        format!("E92: Buffer {nr} not found")
                    })
                } else {
                    if !self.curbuf_locked() && self.split_window(false, 0) {
                        self.alternate_buffer_ext(nr, false);
                    }
                    Ok(())
                }
            }
            't' => {
                let id = self.window_ids()[0];
                self.win_enter(id);
                Ok(())
            }
            'b' => {
                let id = *self.window_ids().last().expect("a window");
                self.win_enter(id);
                Ok(())
            }
            // close preview window
            'z' => {
                self.command("pclose");
                Ok(())
            }
            // cursor to preview window
            'P' => match self.preview_win() {
                Some(id) => {
                    self.win_enter(id);
                    Ok(())
                }
                None => Err("E441: There is no preview window".into()),
            },
            // When splitting the quickfix window open a new buffer in it, don't replicate the quickfix buffer.
            'c' | 'q' | 'o' | 'n' | 's' | 'v'
                if matches!(c, 'c' | 'q' | 'o' | 'n') || self.buf.opts.bt_quickfix() =>
            {
                // `cmd_with_count`: the command with the count in front.
                let name = match c {
                    'c' => "close",
                    'q' => "quit",
                    'o' => "only",
                    'v' => "vnew",
                    _ => "new",
                };
                let text = format!("{}{name}", count.map_or(String::new(), |k| k.to_string()));
                self.command(&text);
                Ok(())
            }
            '+' | '-' => {
                self.resize_window(
                    false,
                    Resize::By(if c == '+' { n as isize } else { -(n as isize) }),
                );
                Ok(())
            }
            '>' | '<' => {
                self.resize_window(
                    true,
                    Resize::By(if c == '>' { n as isize } else { -(n as isize) }),
                );
                Ok(())
            }
            '_' | '|' => {
                self.resize_window(
                    c == '|',
                    count.map_or(
                        if c == '_' { Resize::Fill } else { Resize::Max },
                        Resize::To,
                    ),
                );
                Ok(())
            }
            'x' | '\x18' | 'r' | 'R' | '\x12' if self.win.float.is_some() => {
                Err("E5602: Cannot exchange or rotate float".into())
            }
            // shortcut: `win_totop` of a float (which puts it into the layout) beeps, upgrade when it is needed.
            'K' | 'J' | 'H' | 'L' if self.win.float.is_some() => {
                self.beep_flush();
                Ok(())
            }
            'x' | '\x18' => {
                // `win_exchange`; the cursor stays where it was on the screen, so the other window is entered.
                let cur = self.win.id;
                let (before, before_status) = (self.win_rects(), true);
                let old_below = self.all_below();
                if self.window_ids().len() == 1 {
                    self.beep_flush();
                } else if let Some(other) = self.split.exchange(cur, count.unwrap_or(0)) {
                    self.refix_below(&old_below);
                    self.layout_cur = Some(cur);
                    self.layout_changed(&before, before_status);
                    self.layout_cur = None;
                    self.win_enter(other);
                }
                Ok(())
            }
            'r' | 'R' | '\x12' => {
                // `win_rotate`
                let (before, before_status) = (self.win_rects(), true);
                let old_below = self.all_below();
                if self.window_ids().len() == 1 {
                    self.beep_flush();
                    Ok(())
                } else if self.split.rotate(self.win.id, c == 'R', n).is_err() {
                    Err("E443: Cannot rotate when another window is split".into())
                } else {
                    self.refix_below(&old_below);
                    self.layout_cur = Some(self.win.id);
                    self.layout_changed(&before, before_status);
                    self.layout_cur = None;
                    Ok(())
                }
            }
            '=' => {
                let (before, before_status) = (self.win_rects(), true);
                self.win_equal(self.win.id, false, 'b', &before);
                self.layout_cur = Some(self.win.id);
                self.layout_changed(&before, before_status);
                self.layout_cur = None;
                self.win_fix_scroll(true);
                Ok(())
            }
            's' => {
                self.split_window(false, count.unwrap_or(0));
                Ok(())
            }
            // Quickfix window only: view the result under the cursor in a new split.
            '\r' => {
                if self.buf.opts.bt_quickfix() {
                    self.qf_view_result(true);
                }
                Ok(())
            }
            // `win_splitmove`: the window goes to the top, bottom, left or right of the whole layout.
            'K' | 'J' | 'H' | 'L' => {
                let (flags, vertical) = match c {
                    'K' => (WSP_TOP, false),
                    'J' => (WSP_BOT, false),
                    'H' => (WSP_TOP, true),
                    _ => (WSP_BOT, true),
                };
                self.win_splitmove(self.win.id, 0, flags, vertical);
                Ok(())
            }
            'v' => {
                self.split_window(true, count.unwrap_or(0));
                Ok(())
            }
            // split window and jump to tag under cursor (`}`: in the preview window)
            ']' | '\x1d' | '}' => {
                self.window_tag(c, count);
                Ok(())
            }
            // move window to new tab page
            'T' => {
                if self.win.float.is_none() && self.window_ids().len() == 1 {
                    self.info("Already only one window");
                } else {
                    // First create a new tab with the window, then go back to the old tab and close the window there.
                    let (oldtab, wp) = (self.tabs[self.cur_tab].handle, self.win.id);
                    if self.win_new_tabpage(count.map_or(0, |n| n as i64), None)
                        && let Some(i) = self.tab_by_handle(oldtab)
                    {
                        let newtab = self.tabs[self.cur_tab].handle;
                        self.goto_tabpage_tp(i, true, true);
                        if self.win.id == wp {
                            let _ = self.win_close(wp, false);
                        }
                        if let Some(j) = self.tab_by_handle(newtab) {
                            self.goto_tabpage_tp(j, true, true);
                            self.au_buf(super::script::auevents::EVENT_TABNEWENTERED, self.buf.id);
                        }
                    }
                }
                Ok(())
            }
            // edit file name under cursor in a new window
            'f' | 'F' | '\x06' => {
                self.win_gotofile(n, c == 'F');
                Ok(())
            }
            _ => Ok(()),
        };
        if let Err(e) = res {
            self.error(e);
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn rects(s: &Split, w: usize, h: usize) -> Vec<(usize, Rect)> {
        let mut out = Vec::new();
        s.rects(
            Rect { x: 0, y: 0, w, h },
            &|_| (None, None),
            (2, 1),
            &mut out,
        );
        out
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn insert_remove_and_leaves() {
        let mut s = Split::Win(1);
        assert!(s.insert(1, 2, false, false));
        assert_eq!(s, Split::col(vec![Split::Win(2), Split::Win(1)]));
        assert!(s.insert(2, 3, false, false), "same direction: a sibling");
        assert!(
            s.insert(1, 4, true, false),
            "other direction: the leaf becomes a row"
        );
        assert!(!s.insert(9, 5, true, false));
        assert_eq!(
            s,
            Split::col(vec![
                Split::Win(3),
                Split::Win(2),
                Split::row(vec![Split::Win(4), Split::Win(1)])
            ])
        );
        let mut ids = Vec::new();
        s.leaves(&mut ids);
        assert_eq!(ids, [3, 2, 4, 1]);
        assert!(s.remove(4, None), "a row left with one child collapses");
        assert_eq!(
            s,
            Split::col(vec![Split::Win(3), Split::Win(2), Split::Win(1)])
        );
        assert!(!s.remove(9, None));
        assert!(s.remove(3, None) && s.remove(2, None));
        assert_eq!(s, Split::Win(1));
        assert!(!s.remove(1, None), "the last window stays");
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn rects_share_space_and_leave_separators() {
        let s = Split::row(vec![
            Split::Win(1),
            Split::col(vec![Split::Win(2), Split::Win(3)]),
        ]);
        assert_eq!(
            rects(&s, 21, 11),
            [
                (
                    1,
                    Rect {
                        x: 0,
                        y: 0,
                        w: 10,
                        h: 11
                    }
                ),
                (
                    2,
                    Rect {
                        x: 11,
                        y: 0,
                        w: 10,
                        h: 5
                    }
                ),
                (
                    3,
                    Rect {
                        x: 11,
                        y: 5,
                        w: 10,
                        h: 6
                    }
                ),
            ]
        );
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn neighbours_and_the_frame_that_gets_the_room() {
        // Row of 1 and a column of 2 over 3: the cursor column decides which of the windows above a window is reached.
        let s = Split::col(vec![
            Split::row(vec![Split::Win(1), Split::Win(2)]),
            Split::Win(3),
        ]);
        let r = rects(&s, 21, 11);
        assert_eq!(s.neighbor_of(3, true, true, 1, &r, (0, 8)), 1);
        assert_eq!(s.neighbor_of(3, true, true, 1, &r, (15, 8)), 2);
        assert_eq!(s.neighbor_of(1, true, false, 1, &r, (0, 0)), 3);
        assert_eq!(s.neighbor_of(1, false, false, 1, &r, (0, 0)), 2);
        assert_eq!(
            s.neighbor_of(1, false, true, 1, &r, (0, 0)),
            1,
            "no window on the left: stays"
        );
        assert_eq!(
            s.neighbor_of(3, true, true, 2, &r, (0, 8)),
            1,
            "a second step has nothing above"
        );
        // The next frame gets the room of the one closed, the previous one at the end or with 'splitbelow'.
        let none = |_: usize| (None, None);
        let c = Split::col(vec![Split::Win(1), Split::Win(2), Split::Win(3)]);
        assert_eq!(c.altframe(1, false, false, &none), Some(2));
        assert_eq!(c.altframe(2, false, false, &none), Some(3));
        assert_eq!(c.altframe(2, true, false, &none), Some(1));
        assert_eq!(c.altframe(3, false, false, &none), Some(2));
        let rw = Split::row(vec![Split::Win(1), Split::Win(2), Split::Win(3)]);
        assert_eq!(rw.altframe(2, true, true, &none), Some(1));
        assert_eq!(rw.altframe(2, true, false, &none), Some(3));
        // A window that keeps its height does not take the room when the other one can.
        let keep = |id: usize| {
            if id == 3 {
                (Some(3), None)
            } else {
                (None, None)
            }
        };
        assert_eq!(c.altframe(2, false, false, &keep), Some(1));
    }
}
