//! Vim-like modal editor: state and key handling.
//!
//! Key handling never touches the terminal, and rendering builds a `Frame`
//! before drawing it, so both are tested without a terminal.

mod addsub;
mod arglist;
mod autowrite;
mod bind;
mod block;
mod bufarg;
mod bufdel;
mod buffers;
mod builtin;
mod changemarks;
mod cmdatom;
mod cmdline;
mod cmdpreview;
mod cmdwin;
mod collate;
mod comments;
mod conceal;
mod cursor;
mod digraphs;
mod drawflow;
mod equiclass;
mod exmode;
mod findmatch;
mod flp;
mod indent;
mod indent_c;
mod paste;
mod script;
mod selection;
mod showmatch;
mod tagblock;
mod textformat;
mod virttext;
pub(crate) use script::delete_tempdir;
mod arabic;
mod cmdhist;
mod diff;
mod ex;
mod filetype;
mod float;
mod fold;
mod fold_iems;
mod foldops;
mod frames;
mod getchar;
mod gotofile;
mod graphemes;
mod highlight;
mod hltable;
mod inserttab;
mod insexpand;
mod insshift;
mod intro;
mod keymap;
mod keymaps;
mod layout;
mod literal;
mod mapping;
mod menu;
mod messages;
mod modeline;
mod motion;
mod mouse;
mod objects;
mod opfunc;
mod optinfo;
mod options;
mod parse;
mod popup;
mod pum;
mod qfwin;
mod quickfix;
mod redraw;
mod registers;
mod render;
pub(super) mod replace;
mod screen;
mod search;
mod sentence;
mod session;
mod setvalues;
mod sign;
mod smartindent;
mod stl;
mod substitute;
mod swap;
mod syntax;
mod tabpage;
mod tag;
mod timestamp;
mod topline;
mod ttydetect;
mod tui;
mod undo;
mod viewopts;
mod widths;
mod wild;
mod windows;
mod wordclass;
mod words;
mod xdiff;

use std::{
    collections::HashMap,
    fs, io, mem,
    ops::Range,
    path::{Path, PathBuf},
    rc::Rc,
};

use crate::keys::{KeyCode, KeyEvent, KeyModifiers};
use piece_tree::{Document, Edit, LineEnding, Text};

use buffers::Buffer;
pub use getchar::{KeyReader, Poller, Sleeper, Waiter};
use graphemes::LineIndex;
use objects::Obj;
pub use options::Background;
use options::Options;
use parse::{
    Cmd, MAX_COUNT, OP_FOLD, OP_FORMAT, OP_FORMAT2, OP_FUNCTION, OP_LOWER, OP_ROT13, OP_TOGGLE,
    OP_UPPER, Parse, VISUAL_KEYS, char_key, normal_char, parse, strip_counts, valid_reg,
};
pub use paste::PasteHold;
pub use registers::parse_osc52_reply;
use registers::{Reg, RegKind, Registers};
use search::Search;
pub use tui::{
    CURSOR_COLORED,
    caps::{Caps, Env as TermEnv},
};
use windows::Window;
use wordclass::class;

const G_EARLIER: char = parse::g_key('-');
const G_LATER: char = parse::g_key('+');
const G_COUNTS: char = parse::g_key('\x07');
const G_MESS: char = parse::g_key('<');
const G_ASCII: char = parse::g_key('a');
const G_UTF8: char = parse::g_key('8');
const G_BYTE: char = parse::g_key('o');
const G_NEXT: char = parse::g_key('n');
const G_PREV: char = parse::g_key('N');
const G_DOWN: char = parse::g_key('j');
const G_END_BACK: char = parse::g_key('e');
const G_END_BACK_BIG: char = parse::g_key('E');
const G_UP: char = parse::g_key('k');
const G_HOME: char = parse::g_key('0');
const G_CARET: char = parse::g_key('^');
const G_MID: char = parse::g_key('m');
const G_MIDDLE: char = parse::g_key('M');
const G_DOLLAR: char = parse::g_key('$');
const G_UNDER: char = parse::g_key('_');
const G_END: char = parse::g_key('\x7f');
const G_SUBST: char = parse::g_key('&');
const G_VISUAL: char = parse::g_key('v');
/// `gh`, `gH` and `g CTRL-H`: start Select mode, charwise, linewise or blockwise.
const G_SELECT_CHAR: char = parse::g_key('h');
const G_SELECT_LINE: char = parse::g_key('H');
const G_SELECT_BLOCK: char = parse::g_key('\x08');
const G_INSERT: char = parse::g_key('i');
/// `gR` and `gr`: Virtual Replace mode.
const G_VREPLACE: char = parse::g_key('R');
const G_VREPLACE_ONE: char = parse::g_key('r');
const G_JOIN: char = parse::g_key('J');
/// `gf` and `gF`: edit the file under the cursor.
const G_FILE: char = parse::g_key('f');
/// `g]` and `g Ctrl+]`.
const G_TAG_SELECT: char = parse::g_key(']');
const G_TAG_JUMP: char = parse::g_key('\x1d');
const G_FILE_LNUM: char = parse::g_key('F');
const G_PASTE: char = parse::g_key('p');
const G_PASTE_BEFORE: char = parse::g_key('P');
const G_OLDER_CHANGE: char = parse::g_key(';');
const G_NEWER_CHANGE: char = parse::g_key(',');
/// Entries kept in a jump list and a change list.
const LIST_MAX: usize = 100;

/// Most bytes `:compact` and the idle compaction copy pieces into per chunk: the size of the
/// library's largest add chunk, so a compacted text has as many chunks as a typed one.
const COMPACT_MAX: usize = 64 * 1024;

/// Nesting limit for macros calling macros (`qa@aq@a` would never end).
const MAX_MACRO_DEPTH: usize = 100;

/// `(line, col)`, col in chars.
type Pos = (usize, usize);

/// `'<`, `'>` and the last Visual area as they were when Visual mode began.
type VisSaved = (
    Option<buffers::Mark>,
    Option<buffers::Mark>,
    Option<(VKind, buffers::Mark, buffers::Mark)>,
);

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum VKind {
    Char,
    Line,
    Block,
}

/// What only the terminal side can do.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum HostRequest {
    /// Stop the process as the shell's job control does and draw again when it continues.
    Suspend,
}

/// What `inputsave()` puts aside: the typeahead with its remap state and deadline, and the `feedkeys()` queue.
type SavedTypeahead = (
    (
        std::collections::VecDeque<getchar::TKey>,
        mapping::Remap,
        Option<std::time::Instant>,
    ),
    Vec<(KeyEvent, bool, bool)>,
);

/// The key a click gives to a dialog that waits for one (`inputlist()`): the row is in `Editor::dialog_click`.
pub const DIALOG_MOUSE_KEY: u8 = 255;

#[derive(Debug, PartialEq, Eq)]
pub enum Mode {
    Normal,
    Insert,
    Visual(VKind),
    Command(String),
    Search(String),
    /// Typing an expression for the expression register (`Ctrl+R =`, `"=`).
    Expr(String),
    /// Answering the prompt of `:s///c`.
    Confirm,
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum Kind {
    Exclusive,
    Inclusive,
    Linewise,
}

/// What `.` replays: `count` (replaced by a new one), the command keys without counts, then the
/// keys typed after it (insert text, Visual keys).
#[derive(Clone, Debug)]
struct LastChange {
    /// A Visual operator (`redo_VIsual_*`): kind, columns wanted and lines of the area, which `.` selects again from the cursor; `tail`
    /// then holds the keys of the operator.
    vis: Option<(VKind, usize, usize)>,
    count: Option<usize>,
    cmd: String,
    tail: Vec<KeyEvent>,
}

/// Line breaks in bytes `r` of `t`: two line lookups, no copy of the range.
pub(super) fn newlines_in(t: &Text, r: std::ops::Range<usize>) -> usize {
    t.offset_to_line(r.end) - t.offset_to_line(r.start)
}

/// Lines `a..=b` of `t` with their numbers, read in place; none when `a > b`. Take it from a clone of the
/// text to edit those lines meanwhile, as long as the edits keep the line count.
pub(super) fn lines_between(
    t: &Text,
    a: usize,
    b: usize,
) -> impl Iterator<Item = (usize, std::borrow::Cow<'_, str>)> {
    let lines = (a <= b).then(|| t.lines_in(t.line_to_offset(a)..t.line_end(b)));
    (a..=b).zip(lines.into_iter().flatten())
}

fn sorted(a: Pos, b: Pos) -> (Pos, Pos) {
    if a <= b { (a, b) } else { (b, a) }
}

/// `swapchar` of `g~`, `gU`, `gu`: one char for one char, `mb_toupper`/`mb_tolower`.
fn swap_case(s: &str, op: char) -> String {
    use script::fuzzy::{tolower, toupper};
    s.chars()
        .map(|c| {
            let (u, l) = (toupper(c), tolower(c));
            if u != c {
                if op == OP_LOWER { c } else { u }
            } else if l != c && op != OP_UPPER {
                l
            } else {
                c
            }
        })
        .collect()
}

fn toggle_case(s: &str) -> String {
    swap_case(s, OP_TOGGLE)
}

/// `g?`: ASCII letters only, as the `ROT13` macro of Neovim.
fn rot13(s: &str) -> String {
    s.chars()
        .map(|c| match c {
            'a'..='z' => (((c as u8 - b'a') + 13) % 26 + b'a') as char,
            'A'..='Z' => (((c as u8 - b'A') + 13) % 26 + b'A') as char,
            c => c,
        })
        .collect()
}

fn case_fn(op: char) -> Option<fn(&str) -> String> {
    match op {
        OP_LOWER => Some(|s| swap_case(s, OP_LOWER)),
        OP_UPPER => Some(|s| swap_case(s, OP_UPPER)),
        OP_TOGGLE => Some(toggle_case),
        OP_ROT13 => Some(rot13),
        _ => None,
    }
}

/// How many bytes from the start of `chunks` are ASCII and neither a CR nor a newline, and how many are printable ASCII.
fn head_lens<'a>(chunks: impl Iterator<Item = &'a str>) -> (usize, usize) {
    // The first byte `bad` says yes to: 32 bytes at a time with no early exit (vectorized), then a byte at a time in the block that has
    // it. A byte at a time made the start of a line of 50 KB cost 25 µs each time the cursor came to it (`feel_check`, `j x150`).
    fn first(b: &[u8], bad: impl Fn(u8) -> bool) -> usize {
        let mut at = 0;
        for c in b.chunks(32) {
            if c.iter().fold(false, |m, &x| m | bad(x)) {
                return at + c.iter().position(|&x| bad(x)).unwrap_or(c.len());
            }
            at += c.len();
        }
        b.len()
    }
    let (mut a, mut p, mut a_done, mut p_done) = (0, 0, false, false);
    for c in chunks {
        let b = c.as_bytes();
        if !a_done {
            let k = first(b, |x| !x.is_ascii() || x == b'\r' || x == b'\n');
            (a, a_done) = (a + k, k < b.len());
        }
        if !p_done {
            let k = first(b, |x| !(b' '..=b'~').contains(&x));
            (p, p_done) = (p + k, k < b.len());
        }
        if a_done && p_done {
            break;
        }
    }
    (a, p)
}

/// Whether bytes `range` of `text` are ASCII without a CR, each one a cluster: read in place, the pieces are not copied. (An end inside
/// a char is not ASCII.)
fn ascii_clusters_in(text: &Text, range: Range<usize>) -> bool {
    text.floor_char_boundary(range.end) == range.end
        && text
            .chunks_in(range)
            .all(|c| graphemes::ascii_clusters(c.as_bytes()))
}

/// Byte where cluster column `col` of `s` starts (`s.len()` past the end).
fn byte_of_col(s: &str, col: usize) -> usize {
    graphemes::byte_of(s, col)
}

/// `home_replace`: a name under the home directory is shown as `~/...`.
pub(super) fn short_name(name: &str, home: &str) -> String {
    if home.is_empty() {
        return name.to_string();
    }
    match name.strip_prefix(home) {
        Some("") => "~".to_string(),
        Some(rest) if rest.starts_with('/') => format!("~{rest}"),
        _ => name.to_string(),
    }
}

/// A file name an ex command takes, made a full name: `expand_filename` has expanded `~`, `$VAR`, wildcards and the backslashes already.
pub(super) fn fname(arg: &str) -> PathBuf {
    // `fname_expand`: the buffer holds the full name; what is shown is the one under the current directory (`shorten_fname`).
    PathBuf::from(script::full_name(arg, false))
}

/// Loads `path` (missing file → empty): the document, `'endofline'` (the file ended with a line break;
/// an empty or missing file counts as yes, as Neovim does) and whether the file had bytes (`ML_EMPTY`).
pub fn read_doc(path: &Path) -> io::Result<(Document, bool, bool)> {
    let content = match fs::read_to_string(path) {
        Ok(s) => s,
        Err(e) if e.kind() == io::ErrorKind::NotFound => String::new(),
        // `readfile`: a directory is an empty buffer, `filemess` says so where the file is entered.
        Err(_) if path.is_dir() => String::new(),
        Err(e) => return Err(e),
    };
    let (had_bytes, endofline) = (
        !content.is_empty(),
        content.is_empty() || content.ends_with(['\n', '\r']),
    );
    Ok((doc_without_final_eol(content), endofline, had_bytes))
}

/// The text of a file as a buffer holds it: the line break at the end of the file is not a line of
/// its own (Neovim's buffer has `N` lines for a file of `N` line breaks, with `'eol'` on; rim has no
/// `'fixeol'`, so every write gives it back).
pub(super) fn doc_without_final_eol(mut content: String) -> Document {
    let eol = LineEnding::detect(&content);
    let cut = if content.ends_with("\r\n") {
        2
    } else if content.ends_with(['\n', '\r']) {
        1
    } else {
        0
    };
    content.truncate(content.len() - cut);
    let mut doc = Document::from_string(content);
    doc.set_eol(eol);
    doc
}

/// State of a `:s///c` session. Offsets are in the current text: every replacement moves `next`
/// and `end` by its size change.
struct Confirm {
    search: Search,
    rep: String,
    /// 'magic' when the command ran (`REGSUB_MAGIC`).
    magic: bool,
    all: bool,
    next: usize,
    end: usize,
    n: usize,
    lines: usize,
    last_line: Option<usize>,
    /// `subflags.do_ask`: off once `a` answered, and then the end puts the cursor at the start of the line.
    ask: bool,
    /// The line of the cursor after a replacement answered `y` or `l`: `do_sub` puts the cursor at its column 0 (and one line
    /// down for each line break of the replacement); a match asked after it moves the cursor there.
    col0: Option<usize>,
    /// Byte range of the match being asked about, drawn like a selection.
    cur: Range<usize>,
    /// `did_save` of `do_sub`: the cursor line was saved for undo.
    did_save: bool,
}

impl Confirm {
    /// Next match (and its replacement) in range; `next` past the text means none. The last flag: the match took the line
    /// break after the last line, which is not in the text, so the range stops at the end of the text and nothing follows.
    fn find(&self, text: &Text) -> Option<(Range<usize>, String, bool)> {
        if self.next > text.len() {
            return None;
        }
        let hay = search::eol_hay(text);
        // (An expression is evaluated once the answer is known: the replacement is the expression then.)
        let g = hay.captures_from(&self.search.re, self.next).next()?;
        let m = g[0].clone().expect("the whole match is always there");
        let rep = if self.rep.starts_with(substitute::SUB_EXPR) {
            self.rep.clone()
        } else {
            substitute::regsub(&self.rep, self.magic, true, |i| {
                g.get(i).cloned().flatten().map(|r| hay.slice(r))
            })
        };
        if m.start > self.end {
            return None;
        }
        Some((m.start..m.end.min(text.len()), rep, m.end > text.len()))
    }
}

/// Text version, pattern, lines and result of `Editor::matches_in`.
/// One `foldMarkAdjust` call: first line, last line, amount (`None`: deleted), amount for the lines after.
type FoldAdjust = (i64, i64, Option<i64>, i64);

type MatchCache = (
    Text,
    std::rc::Rc<piece_tree::Regex>,
    Range<usize>,
    std::rc::Rc<Vec<Vec<Range<usize>>>>,
);

/// Neovim numbers window ids from 1000 (`win_getid()`, the window argument of `line()`/`col()`); the first window is 1000.
const FIRST_WIN_ID: usize = 1000;

pub struct Editor {
    /// The current buffer and window; the others are parked in `buffers` and `windows`.
    buf: Buffer,
    win: Window,
    /// `g:` variables.
    vars: script::Vars,
    /// `t:`: the variables of the tab page (there is one).
    tab_vars: script::Vars,
    /// `l:` and `a:` outside a function: always empty.
    func_vars: script::Vars,
    /// `v:`.
    vim_vars: script::Vars,
    /// What the scripts keep: `s:` variables, the files being sourced.
    scripts: script::State,
    /// The timers (`timer_start()`...), run from the event loop (`evloop.rs`, `Editor::run_timers`).
    timers: script::timers::Timers,
    /// The jobs and channels (`jobstart()`...): their threads push events here (`Editor::run_jobs`).
    jobs: script::jobs::Jobs,
    buffers: Vec<Buffer>,
    /// The statics of `did_set_paste`: 'paste' was on, and the 'showmatch', 'smarttab' and 'ruler' it saved.
    paste_old: (bool, bool, bool, bool),
    windows: Vec<Window>,
    split: windows::Split,
    /// Last ids given to a buffer and a window.
    next_buf: usize,
    next_win: usize,
    /// Buffer `Ctrl+^` goes back to.
    /// Window area and cursor cell of the last frame, for `Ctrl+W hjkl`.
    screen: windows::Rect,
    /// `Rows`: the lines of the terminal; the windows have what 'cmdheight' leaves.
    term_rows: usize,
    /// `min_set_ch`: the 'cmdheight' that was set, the least a window layout gives the command line back to.
    min_set_ch: usize,
    /// `bckend_word` (`ge`) returned before its end: `move_to` does not call `adjust_skipcol`.
    ge_early: bool,
    /// `coladd` the motion's `coladvance2` gave, for `move_to` to apply (None: leave it as it is).
    pending_coladd: Option<usize>,
    /// `coladd` of the two ends of the pending operator (`oap->start.coladd`, `oap->end.coladd`).
    op_start_add: usize,
    op_end_add: usize,
    op_adds: (usize, usize),
    /// The virtual offsets of the corners `force_block` sets.
    force_sa: usize,
    force_ea: usize,
    /// The `insert()` of a line break does not break a Tab or add spaces (`open_line`).
    ins_no_break: bool,
    /// `topframe->fr_height`: the height the top frame has (0: the area). It is not always the area nor the rows the frames use: the
    /// frames can sum to less (`win_split_ins` of a single window with 'winfixheight' that gets its status row takes the status row off
    /// twice: a row stays unused) and the frame can be higher than the screen (`frame_setheight` adds the rows between the last window
    /// and the command line to it after they were counted in it). `win_equal` spreads this height.
    top_h: usize,
    /// A single window that is lower than the top frame: the rows the frames added up to less than `top_h` when the other windows
    /// were closed (`frame_flatten` keeps the height of the top frame, the window keeps its own).
    /// `w_height` less the height of its frame, for the windows that are not as high as their frame: Neovim sets the height of a
    /// window and of its frame apart (a single window keeps its height when the other windows are closed, the old window of a vertical
    /// split keeps it when the new one takes the whole frame). A frame that is resized sets its windows right again (`touched`).
    dh: std::collections::BTreeMap<usize, isize>,
    /// The windows whose frame a `Frame` operation resized (`frame_new_height` sets the window height from the frame).
    touched: std::cell::RefCell<Vec<usize>>,
    /// `win_splitmove` between `winframe_remove` and the end of `win_split_ins`: the top frame is not flattened yet (`FrameCtx::unflat`).
    unflat_root: bool,
    /// The tab pages (`first_tabpage`), the index of the current one, the handle of the one used before (`lastused_tabpage`), the
    /// last handle given; `tl_h`: the rows of the tab pages line the layout was made for. See `tabpage.rs`.
    tabs: Vec<tabpage::TabPage>,
    cur_tab: usize,
    lastused_tab: Option<usize>,
    last_tab_handle: usize,
    tl_h: usize,
    /// `tab_page_click_defs`: what a click on each cell of the tab pages line does.
    tab_click_defs: Vec<stl::ClickDef>,
    /// The statics of `do_check_scrollbind` and `do_check_cursorbind`, `did_syncbind` (`bind.rs`).
    bind: bind::BindState,
    /// The diffs of the current tab page (`curtab->tp_diffbuf`, `tp_first_diff`...): in a cell, as `diff_check` brings them up to date
    /// from the functions that only read (the filler lines of `win_get_fill`).
    diff: std::cell::RefCell<diff::DiffTab>,
    /// The statics and globals of `diff.c` (`diff_flags`, `diff_busy`...).
    diffg: diff::DiffGlobals,
    /// The checks of the timestamps of the files (`need_check_timestamps`, `did_check_timestamps`, `already_warned`, `allbuf_lock`).
    ts: timestamp::Checks,
    /// `in_tab_line` of `do_mouse`: the button went down on the tab pages line, a drag moves the tab page.
    in_tab_line: bool,
    /// `postponed_split_tab`, `tabpage_move_disallowed`, the `recursive` flag of `trigger_tabclosedpre`.
    postponed_split_tab: i64,
    tabpage_move_disallowed: u32,
    in_tabclosedpre: bool,
    /// `tp_snapshot[SNAP_QUICKFIX_IDX]`: the frames before the quickfix window was opened, and the window that was current then.
    qf_snapshot: Option<(frames::Frame, usize)>,
    /// `need_status` of the `win_split_ins` that is making room for a window (see `FrameCtx::unflat_status`).
    unflat_status: isize,
    /// Columns of the terminal as the last frame had them (80 before the first): where a message is cut to fit the row.
    cols: usize,
    /// A size `'lines'`/`'columns'` asked of the terminal (`CSI 8 ; rows ; columns t`), written by the next frame.
    resize_request: Option<(usize, usize)>,
    cursor_cell: (usize, usize),
    /// The cells of the gutter of the cursor row, and of the rows after it (with 'cpoptions' `n` the text starts under the number): the
    /// cursor line's background starts after them.
    cursor_gutters: (usize, usize),
    /// The interface groups of the last frame in the color plane shown and in the other, and the highlight generation and colors they were
    /// resolved for: two `Ui::new` a frame cost a held `u` 3% of its time.
    ui_cache: Option<(u64, highlight::Env, highlight::Ui, highlight::Ui)>,
    /// What the last `settle` on the command line left: the text, the window, its cursor and scroll, the screen size and the validity of
    /// the view. A key typed on the command line changes none of them, and laying the window out again for it gives what it gave.
    /// The start of the cursor line (`ascii_head`): the text and line it was measured in, how many of its first bytes are ASCII without a CR
    /// (a cluster each) and how many printable ASCII (a cell each). `map_marks` carries it across an edit, so typing in a long line does not
    /// read its start again at each key.
    ascii_head: std::cell::RefCell<Option<(Text, usize, usize, usize)>>,
    /// What the size of the current window came from when it was last laid out (`settle` or a frame, `window_shape`): Insert mode
    /// settles a key without a layout while it stays.
    settled_shape: Option<render::WindowShape>,
    /// What `insert_check` keeps between the keys of an insert (`InsertState`): see `topline::InsView`.
    ins_view: topline::InsView,
    /// `screen_search_hl.tm`: when the time of 'hlsearch' in this redraw ends (`start_search_hl`, `'redrawtime'`).
    hl_deadline: std::cell::Cell<std::time::Instant>,
    /// A search of 'hlsearch' ran past `hl_deadline`: the frame ends with `set_no_hlsearch` (`next_search_hl`).
    hl_timed_out: std::cell::Cell<bool>,
    /// Counts the options set (`share_global`), for what keeps a result worked out from them.
    opt_tick: u64,
    #[allow(clippy::type_complexity)]
    cmd_settled: Option<(
        Text,
        (
            usize,
            usize,
            u64,
            (usize, usize),
            (usize, isize, usize, i64),
            u8,
            (usize, usize),
        ),
    )>,
    /// `prevwin`: the window the current one was entered from (`Ctrl+W p`, `winnr('#')`).
    prevwin: Option<usize>,
    /// The directory before the last `:cd` (`:cd -`).
    prev_dir: Option<String>,
    /// `globaldir`: the global directory while a window or the tab page has a local one (the process is in that one).
    globaldir: Option<String>,
    /// `last_chdir_reason`: the directory was last changed by 'autochdir' (`:verbose pwd` says `[autochdir]`).
    acd_reason: bool,
    /// 'autochdir' is off for a while (`nvim_win_set_buf()` of another window).
    acd_off: bool,
    /// `_ctx_did_chdir` of `context.c`: a `:cd`, `:tcd`, `:lcd`, `:bcd` or `chdir()` since the innermost switched context began.
    ctx_did_chdir: bool,
    /// `curtab->tp_localdir` and `tp_prevdir`: the directory of `:tcd` of the current tab page and the one before it (`TabPage` keeps
    /// those of the others).
    tp_localdir: Option<String>,
    tp_prevdir: Option<String>,
    /// The argument list (`global_alist`).
    arglist: Vec<arglist::ArgEntry>,
    /// `aucmd_win`: the id of the window that shows a buffer no window shows while its autocommands run (made once, then reused);
    /// it is not in the layout (Neovim's is floating).
    aucmd_win: Option<usize>,
    /// The floating windows, in the order of the window list (`float.rs`), and the count that orders them on the screen.
    floats: Vec<usize>,
    float_seq: u64,
    /// `TRY_WRAP` of an API function: the first error message given while it runs, not shown (`Editor::api_try`).
    api_try: Option<Option<String>>,
    /// `autocmd_no_enter`, `autocmd_no_leave`: `WinEnter`/`BufEnter` and `WinLeave`/`BufLeave` do not happen.
    au_no_enter: u32,
    au_no_leave: u32,
    /// What the detection of the terminal's colors keeps (`ttydetect.rs`).
    tty: ttydetect::TtyDetect,
    /// The window a float's split puts in the layout, and the float (`Editor::split_from_float`).
    split_new: Option<(windows::Window, usize)>,
    /// The layout and screen size the floats were last placed for (`Editor::floats_check_anchored`).
    float_layout: Option<float::LayoutKey>,
    /// The line of a Backspace while `auto_indent` was set: the next key checks what it did to it (`ins_bs`).
    bs_ai: Option<usize>,
    /// `split_disallowed`, `close_disallowed`: `window_layout_lock` while `WinNewPre` runs.
    split_disallowed: u32,
    close_disallowed: u32,
    /// The exit value of the process (`getout(exitval)`): `:cquit` sets it.
    exit_value: i64,
    /// `arg_had_last`: the last file of the global argument list was edited; `:q` does not say `E173` then.
    arg_had_last: bool,
    /// `quitmore`: after `E173` the next `:q` quits (counted down by each command line).
    quitmore: u8,
    /// The defined signs (`sign_map`), the namespaces made for sign groups and the age of the last sign placed.
    sign_defs: Vec<sign::SignDef>,
    namespaces: Vec<std::rc::Rc<str>>,
    /// The named namespaces of `nvim_create_namespace()` and the next id (`next_namespace_id`; 1 and 2 are made by Neovim at start).
    ext_ns: Vec<(String, u32)>,
    ext_next_ns: u32,
    /// `ns_hl_global`: the highlight namespace of `nvim_set_hl_ns()`.
    pub(super) ns_hl_global: i64,
    /// `ns_hl_fast`: the highlight namespace of `nvim_set_hl_ns_fast()`, -1 for none; `screenclear` drops it.
    pub(super) ns_hl_fast: i64,
    /// `msg_id_next`: the id `msg_multihl` gives the next message (`nvim_echo()` returns it, `:messages` uses one per entry).
    pub(super) msg_id_next: i64,
    /// The cursor of the current window while another window of its buffer is drawn in Visual mode (`win_line` draws the area there).
    pub(super) visual_other: Option<(usize, usize)>,
    /// With `visual_other`: the cursor's `coladd`, whether its `w_curswant` is `MAXCOL` and whether 'virtualedit' of the current window has
    /// `block` (`win_update` measures a Visual block for each window from them).
    pub(super) visual_other_blk: (usize, bool, bool),
    sign_add_seq: u64,
    /// The window and buffer that are current while another window is made the current one to be drawn (`g:actual_curwin`).
    actual_cur: Option<(usize, usize)>,
    /// A 'statuscolumn' grew while a window was drawn: it is drawn again.
    stc_redraw: bool,
    /// `window_rows` already scrolled the window for a line that did not fit (`win_update` knows `w_botline` once per redraw).
    stuck_scrolled: bool,
    /// The local argument lists (`:arglocal`) by their id (`alist_T.id`), and the last id given (`max_alist_id`).
    alists: std::collections::HashMap<usize, Vec<arglist::ArgEntry>>,
    max_alist_id: usize,
    /// The list `:all` works on (`al_refcount++`): it stays while no window has it.
    alist_held: usize,
    /// `ECMD_HIDE` of the `do_ecmd` of `:all`: the buffer left is hidden, not unloaded, whatever 'hidden' says.
    ecmd_hide: bool,
    /// `do_ecmd` without an `eap` (`gf`, a tag): `E37` does not ask for `!` (no `CCGD_EXCMD`).
    ecmd_no_eap: bool,
    msgs: messages::Messages,
    mode: Mode,
    /// Visual-mode selection end opposite the cursor.
    anchor: Pos,
    /// `VIsual.coladd`: the virtual offset of the Visual anchor.
    anchor_add: usize,
    /// `VIsual_select`: the Visual area is a Select mode one (typed text replaces it).
    select: bool,
    /// `restart_VIsual_select`: `CTRL-O` in Select mode runs one command in Visual mode (2), then Select mode comes back (1 at the end of the next one).
    restart_select: u8,
    /// `normal_prepare` ran for the Normal-mode command being typed: `v:prevcount` took `v:count` and `v:count` is reset.
    pub(super) vcount_prepared: bool,
    /// A share of `golden::LOAD_LOCK` while the editor of a test lives: a timed corpus (`job`) runs with no test loading the cores.
    #[cfg(test)]
    _load: Option<parking_lot::RwLockReadGuard<'static, ()>>,
    /// Normal-mode keys typed so far, re-parsed on every key.
    pending: String,
    /// The mappings of every buffer (`maphash`); the ones of a buffer are in `Buffer::maps`.
    maps: mapping::MapTable,
    /// The abbreviations (`:abbreviate`); the ones of a buffer are in `Buffer::abbrs`.
    abbrs: mapping::MapTable,
    /// The user commands (`ucmds`), sorted by name; the ones of a buffer are in `Buffer::ucmds`.
    ucmds: Vec<script::usercmd::Ucmd>,
    /// The autocommands and their groups (`autocmd.c`).
    au: script::autocmd::Autocmds,
    /// How many of the next keys are not abbreviated: the ones an abbreviation put there (`tb_no_abbr_cnt`).
    no_abbr: usize,
    /// `:lmap` mappings are in use on the `:` line that is typed.
    cmd_lang: bool,
    /// Where the text of Insert mode began again after a key that moved the cursor.
    abbr_min: Option<Pos>,
    /// The keys that wait to be given to a command: the start of a mapping, and what a mapping has put in front (`getchar.rs`).
    tb: std::collections::VecDeque<getchar::TKey>,
    /// `ins_typebuf` put keys in front of it that nothing has run yet.
    tb_pushed: bool,
    /// The menus (`:menu`) and the pop-up that is open.
    menus: menu::Menus,
    popup: Option<popup::Popup>,
    /// Mappings made since a key was given to a command (`mapdepth`, against `'maxmapdepth'`).
    mapdepth: usize,
    /// When the keys that wait for the rest of a mapping are given up.
    map_deadline: Option<std::time::Instant>,
    /// Whether the keys that come now may be mapped: not those of `.`, `:normal!` and `feedkeys(..., 'n')`.
    input_remap: mapping::Remap,
    /// The key being run was made by a mapping.
    mapped_exec: bool,
    /// How many keys are being run inside each other (`feedkeys()` keys wait for the outer one).
    key_depth: u32,
    /// The keys of the `:normal!` or `feedkeys(.., 'n')` that runs are not mapped.
    keys_noremap: bool,
    /// Depth of `run_keys_as`: the keys come from `exec_normal`, not from the terminal.
    exec_normal: usize,
    /// The levels of `exec_normal` that are `feedkeys(.., 'x!')`: not `ex_normal_busy`.
    exec_dangerous: usize,
    /// `Ins.stop_insert_mode`: `:stopinsert` ran, Insert mode ends after the key (`insert_check`).
    stop_insert_mode: bool,
    /// Ex mode (`exmode.rs`).
    exmode: Option<exmode::ExMode>,
    /// 'smoothscroll', which a page scroll turns on while it scrolls (`scroll_with_sms`); no option of it exists.
    sms: bool,
    regs: Registers,
    /// Register named by the current command's `"x` prefix.
    cur_reg: Option<char>,
    /// `oap->use_reg_one` of the operator that runs.
    reg_one: bool,
    /// The operator runs on a Visual area (`oap->is_VIsual`).
    op_visual: bool,
    /// `finish_op`: the key being run ends an operator (`no` of `mode(1)`).
    finish_op: bool,
    /// `p_opfunc`: the Funcref of 'operatorfunc' (`did_set_operatorfunc`).
    opfunc_cb: Option<script::value::Value>,
    /// `cmdchar` `r` of `edit()` (`r<CR>`, `r<Tab>`): no `InsertEnter`, `InsertLeavePre` or `InsertLeave`.
    ins_quiet: bool,
    /// Insert mode is left by `Ctrl-C`: no `InsertLeave`.
    ins_leave_ctrl_c: bool,
    /// The char comes from the `v:char` of `InsertCharPre`: no new event for it.
    char_pre_done: bool,
    /// A command set `'.` itself.
    dot_set: bool,
    /// An operator ran (not `y`): `prep_redo` made it the command `.` repeats, whether or not it changed the text.
    redo_force: bool,
    /// `bangredo`: the command line a `!` operator opened puts the command it runs in the redo buffer (`do_bang`).
    bangredo: bool,
    /// The last delete took the last line left (`ML_EMPTY`): "--No lines in buffer--" is kept to be shown.
    ml_empty: bool,
    /// `PUT_CURSEND` for the put that runs next (`gp`, `gP`).
    put_cursend: bool,
    /// `nested` of `get_expr_line`: how deep the `=` register is being evaluated.
    expr_nested: u8,
    /// `@=`: 1 while its expression is typed, 2 when the `=` that runs it comes back.
    at_expr: u8,
    /// `TextYankPost` of a yank, fired after its marks (register name, register written, inclusive, Visual).
    yank_post: Option<(Option<char>, char, bool, bool)>,
    /// The buffer each file mark (`A`-`Z`, `0`-`9`) is in; the mark is in the `marks` of that buffer.
    file_mark_owner: HashMap<char, usize>,
    /// ShaDa timestamp and additional data of each file mark.
    file_mark_meta: HashMap<char, (i64, buffers::AdditionalData)>,
    /// File marks whose file has no buffer yet (`namedfm[i].fname`).
    pending_marks: HashMap<char, buffers::PendingMark>,
    /// The editor is the main process (not a test): files opened later read their ShaDa marks.
    shada_auto: bool,
    /// The swap subsystem runs (the main editor and the golden corpora, not the unit tests of other features).
    pub(in crate::editor) swap_enabled: bool,
    /// The swap file state shared by the buffers (`swap_exists_action`, `recoverymode`, the `'updatecount'` counter).
    pub(in crate::editor) swap_state: swap::SwapState,
    /// The exclusive rule changed the end of the motion that runs (`oap->end_adjusted`).
    end_adjusted: bool,
    /// The exclusive rule made the area linewise: `oap->end` stays in column 0 of the line before (what `g@` puts in `']`).
    end_col0: bool,
    /// An inclusive object rim keeps exclusive (it ends on a NUL or is empty): `g@` sees `oap->inclusive`.
    obj_incl: bool,
    /// Marks a command left past the last line (`dd` on it): the position and the length of the text then.
    /// The command moves marks itself (`:sort`): `adjust_marks` leaves them alone.
    marks_manual: bool,
    /// The next edit leaves the change list alone: the command tells it of the change itself (`do_sub`'s one `changed_lines`).
    changes_manual: bool,
    /// `'<` and `'>` as they were when Visual mode began.
    vis_saved: Option<VisSaved>,
    /// The edit is a line break typed in Insert mode (`open_line` without `OPENLINE_MARKFIX`): the marks of the line stay on it.
    marks_split: bool,
    /// The edit opens lines below the one it is made at (`o`, `:t`, `:put`): on an empty line it looks like `O` (`appended_lines_mark`).
    marks_below: bool,
    /// An undo or redo moves the text: the signs follow the splices of the change, not the text.
    undoing: bool,
    /// The edit is the text of a charwise `op_delete`: over line breaks it is `del_lines` of the lines between and a `do_join` of
    /// the last one, never `deleted_lines_mark` of whole lines (the marks of the first line stay).
    marks_chardel: bool,
    /// `u_savedel` was called: the next edit that removes a line break deletes whole lines (`del_lines`), it joins none.
    marks_dellines: bool,
    /// The last text object ended inclusively (`oap->inclusive`): the exclusive rules of `do_pending_operator` do not apply to it.
    obj_inclusive: std::cell::Cell<Option<bool>>,
    /// The `coladd` of the start and end of the last word object (`current_word` keeps them in `oap->start` and the cursor).
    obj_adds: std::cell::Cell<(usize, usize)>,
    /// `CA_NO_ADJ_OP_END` of `nv_object` (the tag objects): the `o_v` rule does not change the end of the area.
    obj_no_adj: std::cell::Cell<bool>,
    /// A beep waits for the next frame (`vim_beep`): `Some(true)` for the visual bell; and when the last ones were (at most three in half a second).
    bell: Option<bool>,
    beeps: (Option<std::time::Instant>, u32),
    /// Where a failed word object left the cursor.
    obj_fail: std::cell::Cell<Option<Pos>>,
    /// The area of the last word object is empty because it is inclusive on a NUL (an empty line): it is not an empty region.
    obj_nul: bool,
    obj_nul_pos: Option<Pos>,
    /// The last word object ended inclusively on a NUL.
    obj_end_nul: std::cell::Cell<Option<Pos>>,
    /// `resel_VIsual_mode`, `resel_VIsual_vcol`, `resel_VIsual_line_count`: the size of the area of the last Visual operator.
    resel_visual: Option<(VKind, usize, usize)>,
    /// `b_visual.vi_curswant`: the column the cursor wanted when the last Visual area ended.
    vis_want: usize,
    /// `got_fdt_error` and `last_wp`/`last_lnum` of `get_foldtext`: an error in 'foldtext' stops evaluating it until the window changes or the lines start over.
    fdt_error: bool,
    /// `disable_fold_update`: while it is above 0 a change does not update the folds.
    fold_update_off: u32,
    /// `foldMarkAdjust` calls kept back (`do_join`: the folds are updated with the joined line before the lines go).
    fold_adjust_defer: Option<Vec<FoldAdjust>>,
    /// The edit being made is one line of a join: the text it takes after the line break is blanks or a comment leader.
    marks_join: bool,
    /// A forced block yank whose motion was not inclusive: `']` is one char back.
    block_excl: bool,
    /// `virtual_op`: whether `virtual_active()` was on when the operator started (`Some` while one runs).
    op_virtual: Option<bool>,
    /// A block operator left the cursor where Normal mode would not allow it (`check_cursor_col` with `virtual_op`); the
    /// end of the key must not clamp it.
    keep_cursor_col: bool,
    /// The next Normal mode key answers a hit-enter prompt that was never drawn: it is eaten.
    swallow_key: bool,
    /// Lines `ml_get` was asked for beyond the buffer by a fold (`E315`), given once the update is over.
    fold_bad_lnum: std::cell::RefCell<Vec<i64>>,
    /// `foldtextresult()` rejects a recursive call.
    in_foldtextresult: bool,
    fdt_last: Option<(usize, i64)>,
    /// `kVatomVoid` of the Visual session (`rec` holds its keys from the command that started it): something `.` cannot replay
    /// touched the area (the mouse, scrolling, Select mode).
    vis_void: bool,
    /// `redo_VIsual_*`: like `resel_visual`, for operators other than `y`; with the index in `rec` where the operator's keys start.
    redo_vis: Option<((VKind, usize, usize), usize)>,
    /// `del_bytes(.., fixpos)` is running.
    del_fixpos: bool,
    /// The last printable key of an Insert mode was one typed in a row: Neovim changes such a batch in one call.
    ins_batch: bool,
    /// `Insstart`: where the Insert mode began (typed text goes after it).
    ins_start: Option<Pos>,
    /// `Insstart_orig`, a line and a byte (as Neovim keeps it: Backspace does not move it back): where Insert began for Backspace and
    /// `Ctrl+W`. At each key of Insert mode it is `Insstart` again while `update_orig` is set (`update_Insstart_orig`), which `stop_arrow`
    /// clears after the cursor moved right of it without an undo step to make.
    ins_start_orig: Option<(usize, usize)>,
    ins_start_b: Option<(usize, usize)>,
    /// `Insstart_textlen`: cells of the line when Insert mode began, for `'formatoptions'` `l`.
    ins_start_textlen: usize,
    /// `Insstart_blank_vcol`: column of the first typed blank of the insertion, `usize::MAX` when none, for `b`.
    ins_start_blank_vcol: usize,
    update_orig: bool,
    /// An arrow key moved the cursor since the last change in Insert mode (`arrow_used`): the insert is not repeated and the
    /// next change starts a new insertion.
    arrow_used: bool,
    /// The cursor move of `arrow_used` was a jump (`kInsJump`: mouse, `PageUp`, `Ctrl+Home`, `Ctrl+O`...): `.` repeats only what follows it.
    /// A cursor key (`kInsArrow`) is part of the insert `.` repeats.
    arrow_jump: bool,
    /// Something was typed since Insert mode began (`!ins_need_undo`).
    ins_edited: bool,
    /// `ins_need_undo`: the next change in Insert mode saves the cursor line first (`stop_arrow`).
    ins_need_undo: bool,
    /// `KeyTyped`: the last key read was typed, not replayed by `:normal`, a macro or `.`.
    key_typed: bool,
    /// `maptick`: counts the typed keys (`gotchars`).
    maptick: u64,
    /// `keep_msg`: the sequence number of the message kept for the next redraw (`msgs.seq` at the time), and whether it is a
    /// "more lines" one (`keep_msg_more`). Another message makes it stale.
    keep_msg: Option<(u64, bool)>,
    /// The key taken came from a `<silent>` mapping (`cmd_silent`): the command line it types is not drawn.
    pub(super) cmd_silent: bool,
    /// `msgs.seq`, `msgs.cleared` and the text of the command line typed last: it is left on the message row while no message comes and
    /// nothing clears the row.
    pub(super) cmdline_left: Option<(u64, u64, String)>,
    /// Depth of `:normal` commands being run.
    ex_normal: usize,
    /// `RedrawingDisabled = 0` of `:redraw` while it checks the cursor and the top line.
    redraw_forced: bool,
    /// No screen to ask on (the golden tests run as a headless Neovim does): a hit-enter prompt waits for nothing.
    pub(super) headless: bool,
    /// A UI is attached, so `win_ui_flush` puts the grids of floats into the compositor (`ui_comp_mouse_focus` finds them);
    /// a headless Neovim has none.
    pub(super) ui_active: bool,
    /// `still_may_intro` of `update_screen`: the intro is drawn until the first frame it may not be; only a start without a file sets it.
    still_may_intro: bool,
    /// `:intro` was given: the next frame is the intro alone, and the next key only takes it away (`ex_intro`).
    intro_colon: bool,
    /// The rows of the windows of the last frame no message scrolled up: `update_screen` is not called while one did
    /// (`msg_scrolled`), the windows show these under it.
    frozen_rows: Option<render::FrozenRows>,
    /// The screen is not redrawn under the messages that scrolled up while a command line ran, until a frame has none.
    pub(super) frozen: bool,
    /// `settle` stood in for a frame after the last one, at this screen size: `frozen_rows` are older than the screen Neovim would show.
    pub(super) rows_stale: Option<(usize, usize)>,
    /// The frame is the `update_screen` of `:redraw` or of the command line starting: its windows are drawn though a command runs.
    pub(super) update_screen: bool,
    /// `exiting`: a command that quits the editor runs (`:wq`, `:x` in the last window, `:wqall`): the file messages of its
    /// writes scroll instead of overwriting each other.
    pub(super) exiting: bool,
    /// `u_oldcount` and `u_newcount`: lines in the regions an undo or redo replaced, before and after.
    u_oldcount: i64,
    u_newcount: i64,
    /// A typed `Ctrl+C` ended Insert mode (`got_int`): nothing is copied to the other lines of a block.
    interrupted: bool,
    /// `got_int`: `q`, Esc or Ctrl+C at a `-- More --` prompt stopped the command (`do_more_prompt`): `:p` and `:g` stop at the line
    /// they were printing.
    pub(super) got_int: bool,
    /// Insert mode was left with `CTRL-C`: `InsertLeave` does not fire.
    left_by_ctrl_c: bool,
    /// The whole lines (first row, count) the next edit takes away: the bytes alone cannot say it (`\nX` from the end of the row above
    /// or `X\n` from the start of the first one are the same text when a row is empty), Neovim's `deleted_lines_mark` can.
    line_del: Option<(usize, usize)>,
    /// `line_del` while the edit it was set for is told to the marks, signs and trees.
    line_del_now: Option<(usize, usize)>,
    /// The first row of the whole lines the next edit adds (`appended_lines_mark`): `\nX` at the end of a row and `X\n` at the start of the
    /// next are the same text when a row is empty, Neovim's call is for the rows.
    line_add: Option<usize>,
    line_add_now: Option<usize>,
    /// The edits of a command that tells the swap file's memline its own `ml_*` calls when it is done (`open_line`,
    /// `do_join`) do not reach it one by one.
    swap_batch: u32,
    /// The next edit as the command asks it (start byte, bytes taken, bytes put): `Document` trims what both sides share, which moves the
    /// splice Neovim reports (a join when the next line is empty: Neovim's tree is edited at the end of the first line; `set_indent`
    /// replaces the whole indent).
    splice_as: Option<(usize, usize, usize)>,
    splice_as_now: Option<(usize, usize, usize)>,
    last_search: Option<Search>,
    /// `spats[RE_SEARCH]`: the last search pattern as the ShaDa file keeps it.
    search_pat: Option<Search>,
    /// `spats[RE_SUBST]`: the last substitute pattern as the ShaDa file keeps it.
    sub_pat: Option<Search>,
    /// `last_idx == 1`: the last used pattern was the substitute one.
    last_sub_used: bool,
    /// `old_sub.sub`, its timestamp and additional data (`SubReplacementString`).
    sub_raw: Option<(String, i64, buffers::AdditionalData)>,
    /// Last `:s` (pattern, replacement, flags) for `&`, `:&`, `g&`.
    last_sub: Option<substitute::LastSub>,
    /// The flags of the last `:s` (`static subflags_T`).
    sub_flags: substitute::SubFlags,
    /// `reg_prev_sub`: what `~` stands for in a replacement.
    sub_prev: String,
    /// `:s///c` in progress (mode `Confirm`).
    confirm: Option<Confirm>,
    /// incsearch: the pattern being typed after `/`, when it compiles.
    inc_search: Option<Search>,
    /// `incsearch_state_T` of the search line.
    inc_is: cmdline::IncState,
    /// The bytes the 'inccommand' preview highlights (`Substitute`), by buffer, while a frame draws it.
    cmdpreview_hl: Vec<(usize, std::ops::Range<usize>)>,
    /// The 'inccommand' preview the last key made for the command line.
    cmdpreview: Option<cmdpreview::CmdPreview>,
    /// `cmdpreview_bufnr`: the `[Preview]` buffer of 'inccommand' `split`, once made.
    cmdpreview_bufnr: Option<usize>,
    /// hlsearch: matches of `last_search` are highlighted until `:noh`.
    hl: bool,
    /// `:nohlsearch` ran (`no_hlsearch` is this and no search since: `hl`).
    noh_done: bool,
    /// `prevcmd`: the last shell command of `:r !cmd`, which a `!` in the next one stands for.
    prevcmd: Option<String>,
    /// Something only the terminal side can do, asked by a command (`take_host_request`).
    host_request: Option<HostRequest>,
    /// `:highlight` groups, for every buffer.
    hl_groups: highlight::Highlights,
    /// `:set background` was used: the colors of `Normal` do not change it (`option_was_set`).
    bg_was_set: bool,
    /// Where each option was last set (the script and the line), for `:verbose set`.
    pub(super) opt_last_set: std::collections::HashMap<(String, bool), (usize, usize)>,
    /// The scope of the `:set` that runs.
    set_scope: options::Scope,
    /// The options a `:setglobal` set, with their old values: their `OptionSet` waits for the local values to be back.
    optset_pending: Option<(Vec<script::autocmd::OptOld>, Vec<&'static str>)>,
    /// The argument of the `:set` being run, for the `E474` of an option that is given up after it was set (`did_set_verbosefile`).
    set_arg: String,
    /// A color scheme is being sourced (`load_colors` is not recursive).
    loading_colors: bool,
    /// Cursor when `/` started, for incsearch and Esc; `?` searches backward.
    search_origin: Pos,
    /// The operator waiting for the search typed after it (`d/pat`): operator, register, where it started, count.
    search_op: Option<(char, Option<char>, Pos, usize)>,
    search_back: bool,
    /// Last `f`/`F`/`t`/`T`, for `;`, `,` and `getcharsearch()`.
    last_find: motion::CharSearch,
    /// What `searchcount()` counted last (`update_search_stat`).
    search_stat: script::searchfuncs::SearchStat,
    /// Keys of the command in progress; its counts, keys without counts and key count.
    rec: Vec<KeyEvent>,
    rec_cmd: Option<(Option<usize>, String, usize)>,
    last_change: Option<LastChange>,
    /// `.` is replaying: nothing is recorded.
    replaying: bool,
    /// `KeyStuffed`: the keys come from the stuff buffer (a count repeating the insert, like `start_redo_ins`).
    key_stuffed: bool,
    /// Keys typed in the current insert session, replayed for a count (`3ix<Esc>`);
    /// the flag opens a new line before each repeat (`3o`).
    insert_keys: Vec<KeyEvent>,
    /// The state of the Insert mode completion (the `compl_*` variables of `insexpand.c`).
    compl: insexpand::Compl,
    /// The pop-up menu of Insert mode completion (`pum_*` of `popupmenu.c`).
    pum: pum::Pum,
    /// The text of the last Insert mode, the `.` register.
    last_insert: Option<String>,
    /// The keys of the last Insert mode, to type them again (`:put .`).
    last_insert_keys: Option<Vec<KeyEvent>>,
    insert_repeat: (usize, bool),
    /// Line holding only an indent added by autoindent; emptied if left that way.
    auto_indent: Option<usize>,
    /// `format_lines`/`internal_format` while formatting from an operator (Normal mode `State = MODE_INSERT`).
    pub(super) formatting: bool,
    /// `did_add_space` of `textformat.c`: `auto_format()` put a space after the cursor to keep a paragraph going.
    pub(super) did_add_space: bool,
    /// `saved_cursor` of `textformat.c`: a cursor position kept across formatting and moved with the edits (`mark_adjust`).
    saved_cursor: Option<buffers::Mark>,
    /// An operator that changed text through Insert mode (`c`, Visual `I`/`A`, `c` of a block): `auto_format(false, true)`
    /// runs after Insert mode ends (`op_change`, `do_pending_operator`).
    pub(super) format_after_insert: bool,
    /// Where the cursor was when the pending operator ran (`oap->cursor_start`).
    op_start_cursor: Pos,
    block_insert: Option<block::BlockInsert>,
    /// Register being recorded into (`q`) and the keys so far; macros live in registers as text.
    recording: Option<char>,
    macro_keys: Vec<KeyEvent>,
    /// A paste replayed from a redo or a macro (`K_PASTE_START` .. `K_PASTE_END`): its text so far and how many times it is put.
    paste_buf: Option<(String, usize)>,
    /// What `vim.paste` keeps from one piece of a streamed paste to the next.
    paste_state: paste::PasteState,
    last_macro: Option<char>,
    /// The keys of the `:normal` or the macro that runs and are not given yet (`getchar()` takes them first).
    rest: std::collections::VecDeque<KeyEvent>,
    /// `rest` holds keys that were not typed (`:normal`, `feedkeys()` without `t`): they count as `tb_maplen` for `typebuf_typed`.
    rest_mapped: bool,
    /// `composite.open` and `composite.origin` of `input_cmdatom.c`: the user action in progress and the buffer, cursor and
    /// `b:changedtick` at its start; undo puts the cursor back there (`atom_origin_pos`).
    atom: Option<cmdatom::Origin>,
    /// `filetype_expand_what`: which words `:filetype` completes, set by `set_context_in_filetype_cmd` (0 all, 1 `plugin`, 2 `indent`,
    /// 3 `on`/`off`).
    pub(in crate::editor) filetype_expand_what: std::cell::Cell<u8>,
    /// How deep `key_exec` is nested: a command at 0 is a toplevel frame (`CmdFrame.parent == NULL`).
    atom_depth: usize,
    /// The register the last macro was recorded in (`reg_recorded()`).
    last_recorded: Option<char>,
    /// `reg_executing`: the register the macro that runs comes from.
    reg_executing: Option<char>,
    /// `was_safe`: `SafeState` came and no key was got since (`state()` has no `S`).
    was_safe: bool,
    /// The modifiers of the key `getchar()` last gave (`getcharmod()`).
    last_mod: u32,
    /// Where `getchar()` gets a key of the terminal when no key waits.
    key_reader: Option<getchar::KeyReader>,
    /// How `:sleep` waits while the loop runs.
    sleeper: Option<getchar::Sleeper>,
    /// `ins_just_started`: Insert mode began and no key of it came yet (for 'autocomplete'); `ins_normalchar`: the key was inserted as a
    /// char (`normalchar` of `insert_execute`).
    ins_just_started: bool,
    ins_normalchar: bool,
    waiter: Option<getchar::Waiter>,
    poller: Option<getchar::Poller>,
    flusher: Option<getchar::Flusher>,
    /// `State == MODE_SHOWMATCH`: the cursor is on the match of a bracket just typed (`showmatch`).
    showing_match: bool,
    /// `VIsual_select_exclu_adj`: the cursor was moved one char on by `adjust_for_sel`.
    sel_adj: bool,
    macro_depth: usize,
    macro_abort: bool,
    quit: bool,
    changed: bool,
    /// Lines `:g` and `:normal` have still to visit, one entry per nested command.
    line_marks: Vec<ex::LineMarks>,
    /// Replace mode (`R`) or Virtual Replace mode (`gR`), in `Mode::Insert` (`REPLACE_FLAG`, `VREPLACE_FLAG`).
    replacing: Option<replace::Replace>,
    /// `replace_stack`: the bytes each char typed in Replace mode took the place of (`replace.rs`), and `replace_offset`.
    rstack: Vec<u8>,
    replace_offset: usize,
    /// The insert started as `gR`: `<Insert>` goes back to Virtual Replace mode (`replaceState`).
    insert_was_virtual: bool,
    /// `orig_line_count`: the lines of the buffer when Virtual Replace mode started; below them a line break adds a line.
    orig_line_count: usize,
    /// `Ctrl+V` started a new insertion after a cursor key: it is not part of it (`last_insert`); of what `.` repeats only after a
    /// jump (`kInsJump`, the value).
    lit_after_arrow: Option<bool>,
    /// `old_indent`: the indent `^ Ctrl+D` took away, which the next line without indent gets (`second_line_indent`).
    old_indent: Option<usize>,
    /// `Ins.did_si`, `Ins.can_si`, `Ins.can_si_back` ('smartindent').
    si: smartindent::Si,
    /// `vr_lines_changed`: the lines from `Insstart` on that Virtual Replace mode saved for undo.
    vr_lines_changed: usize,
    /// `inserted_space`: a space was typed and nothing since moved the cursor or backspaced a stop (Backspace then deletes it alone).
    inserted_space: bool,
    /// `flush_buffers`: a command failed (`beep_flush`, an error message): the rest of the keys of `:normal`, a macro or `.` is dropped.
    flush_typeahead: bool,
    /// The key after the one being handled, when the keys come from typeahead (`:normal`, a macro, `.`): `vpeekc()`.
    peek_key: Option<KeyEvent>,
    /// The last key was a printable ASCII char of a run `insertchar` took from the typeahead in one go: the chars after the
    /// first of the run do not go through the Insert mode loop, so a space among them is not `inserted_space`.
    typed_batch: bool,
    /// The next edit is the continuation of a batch of typed chars: `b:changedtick` counts the batch once.
    tick_skip: bool,
    /// The char being inserted is followed by another of its batch: its splice waits in `held_splice` (one `ins_str`, one `on_bytes`).
    splice_hold: bool,
    /// The splice of the batch of typed chars so far, not yet told to the signs and the fold tree.
    held_splice: Option<sign::SignOp>,
    /// `OPT_LOCAL`: an option is being set from `&l:`.
    opt_local: bool,
    /// A modeline is being applied (`OPT_MODELINE`): `all` is no word of `:set` then.
    opt_modeline: bool,
    /// `OPT_NOWIN`: the modelines of a buffer no window shows (`:doautoall`) leave the window-local options alone.
    opt_nowin: bool,
    /// The window that was current when a layout change is being worked out (`layout_changed`).
    layout_cur: Option<usize>,
    /// `skip_update_topline`: `update_topline` does nothing while `win_fix_scroll` works ('splitkeep') or `line()` looks at another window.
    skip_update_topline: bool,
    /// `skip_win_fix_scroll`: a new size of the screen does not scroll the windows while the tab page changes.
    skip_win_fix_scroll: bool,
    /// Where the command's last edit happened, for the change list.
    change_off: Option<usize>,
    /// Insert mode waits for the register of `Ctrl+R` (`'r'`) or the key of `Ctrl+V` (`'v'`).
    insert_pending: Option<char>,
    /// `Ctrl+O` in Insert mode: one Normal command runs, then Insert resumes; the cursor before it.
    insert_one: Option<Pos>,
    /// `ins_at_eol` of `ins_ctrl_o`: the cursor was past the end of its line when Insert mode was left;
    /// Insert mode comes back past its end when the command ended on that line.
    ins_at_eol: bool,
    /// `can_cindent` of `edit.c`: C indenting may run on this line.
    can_cindent: bool,
    /// The key being handled is `<Left>` or `<Right>`, which 'whichwrap' lists apart from `h` and `l`.
    arrow_key: bool,
    /// `old_col` of `normal_cmd`: `w_curswant` when the command began, which `do_pending_operator` goes back to after a linewise delete.
    old_col: usize,
    /// `CA_NO_ADJ_OP_END`: the motion that runs ends on purpose in column 0 of a later line (`dh` over a line break).
    no_adj_op_end: bool,
    /// The command-line histories (`cmdhist.c`); the entry being shown by Up/Down and the text typed before the first of
    /// them.
    history: cmdhist::History,
    /// `some_key_typed`: a key of the command line being typed came from the user (only then is a `:` or `=` line kept).
    line_typed: bool,
    /// `last_cmdline` (the register `:`) and `new_last_cmdline`, the typed line that becomes it once it has run.
    last_cmdline: Option<String>,
    new_last_cmdline: Option<String>,
    hist_at: Option<(usize, String)>,
    /// The completion going on on the command line.
    wild: Option<wild::Wild>,
    /// The command line waits for the register of `Ctrl+R` (`'r'`) or the key of `Ctrl+V` (`'v'`).
    line_pending: Option<char>,
    /// Cursor of the command line (byte offset in its text), and overstrike (`Insert`).
    line_pos: usize,
    /// `new_cmdpos`: where `setcmdpos()` wants the cursor; `Ctrl+R =` takes it before it types the value, an `<expr>` mapping never does.
    new_cmdpos: Option<usize>,
    /// The line of `input()` being typed.
    input_line: Option<cmdline::InputLine>,
    /// `inputsave()`: the typeahead and the `feedkeys()` queue put aside.
    input_saved: Vec<SavedTypeahead>,
    /// Whether the key `get_key` gave last was typed.
    got_typed: bool,
    /// A dialog (`confirm()`, `inputlist()`) waits for its answer: its rows are not a message to dismiss.
    pub dialog: bool,
    /// The state of the tag commands between them (`tag.c`).
    tags: tag::TagState,
    /// The quickfix and location list stacks (`quickfix.c`).
    qf: quickfix::QfState,
    /// The row of the click that answered it (`DIALOG_MOUSE_KEY` was read).
    pub dialog_click: Option<usize>,
    line_over: bool,
    /// `ignore_drag_release` of `getcmdline`: a drag or release with no press of the line before it is dropped.
    line_ignore_drag: bool,
    /// `prompt_id`: a new one for every command line, so `CmdlineChanged` compares a line only with itself.
    line_id: u64,
    /// The code after a `Ctrl+V`, and the first character of a `Ctrl+K` digraph, being typed.
    lit: Option<literal::Lit>,
    dig_first: Option<char>,
    /// Digraphs defined by `:digraphs`.
    user_digraphs: Vec<digraphs::Digr>,
    /// `called_vim_beep`: `vim_beep` was called, also when it gave no bell (`assert_beeps()`).
    called_vim_beep: bool,
    /// A frame has been laid out, so `screen` is the real one.
    screen_drawn: bool,
    /// What the terminal shows (`draw` writes only what differs).
    shown: screen::Shown,
    /// The number of the last frame laid out (`Frame::seq`).
    frame_seq: u64,
    /// What the pressed mouse button is doing.
    drag: Option<mouse::Drag>,
    /// `check_multiclick` (`os/input.c`): the clicks in a row, the key of the last press (or of a drag or release that moved), the
    /// cell of the last event and the time of the last press.
    click: mouse::MultiClick,
    /// `orig_cursor` of `do_mouse`: where the area of a multiple click started.
    mouse_orig: (usize, usize),
    /// The cell of the last mouse event and of the one before it.
    mouse_cell: (usize, usize),
    mouse_prev: (usize, usize),
    /// `nvim_input()` keys and `nvim_input_mouse()` events: the input buffer of `os/input.c`, read after the typeahead (`getchar()`)
    /// or by the loop the next time it reads input.
    pending_input: std::collections::VecDeque<crate::input::InEvent>,
    /// The terminal event of the mouse key going through the typeahead, and that key: the place of `mouse_row`/`mouse_col`,
    /// taken by the command the key reaches.
    mouse_in: Option<(crate::keys::MouseEvent, crate::keys::KeyEvent)>,
    /// A press of the extend button (Alt or Shift left) was on a status line: its drags move the status line, not the cursor (`status_line_offset`).
    mouse_on_status: bool,
    /// The cells of the completion menu on screen: row, first and last column, candidate.
    menu_hit: Vec<(usize, usize, usize, usize)>,
    /// Counts the times a buffer was left (`Buffer::used`).
    clock: u64,
    /// Where the expression being typed goes when it is done.
    expr_from: Option<cmdline::ExprFrom>,
    /// The command-line window, while it is open.
    cmdwin: Option<cmdwin::CmdWin>,
    /// The command-line window `Ctrl+F` asked for, opened when the keys are done.
    cmdwin_pending: Option<(char, String, usize)>,
    /// Reads the system clipboard (an OSC 52 query, set by `main`); none in tests and on
    /// terminals the editor does not query.
    clipboard_reader: Option<Box<dyn FnMut() -> Option<String>>>,
    /// `clipboard_didwarn`: the message of no clipboard provider was given once.
    clip_didwarn: bool,
    /// Directory holding `grammars/` and `queries/` (`main`: `<config dir>/rim`), and the grammars loaded from it by name.
    runtime: Option<PathBuf>,
    /// The buffers read from standard input whose events wait for the init file (`open_rest`).
    stdin_bufs: Vec<usize>,
    /// `-p[N]`: `make_tabpages` count, when more than one tab page is asked for (`open_rest`).
    start_tabs: Option<i64>,
    langs: HashMap<String, Option<Rc<syntax::Lang>>>,
    /// `:syntax on|off`: while off nothing is parsed or colored and the `f`/`c`/`a` objects do nothing.
    syntax_on: bool,
    /// More keys wait to be read: the next frame draws from the syntax tree as the edits left it and does not parse (`set_defer_parse`).
    defer_parse: bool,
    /// More input waits behind the key being run (`set_input_waiting`): Neovim's `char_avail()` for the loop.
    input_waiting: bool,
    /// The incsearch preview of the typed pattern was left for the key that comes last (`incsearch_postponed`).
    incsearch_postponed: bool,
    /// How long the incsearch preview searches before it shows nothing: Neovim's 500 ms (`sa_tm`); tests shorten it.
    incsearch_limit: std::time::Duration,
    /// A frame gave up its parse for lack of time (`syntax_lines`): the loop draws again at once, which resumes it.
    parse_pending: bool,
    /// What a frame may spend on an incremental parse (`syntax::PARSE_BUDGET`; tests set it).
    parse_budget: Option<std::time::Duration>,
    /// The global values of the options, which a new buffer starts from (`:set` and `:let &` change them with the buffer's
    /// own; a modeline only the buffer's, but for the options of global scope).
    global_opts: Options,
}

/// Whether a line ends with a blank.
fn at_head_has_blanks(l: &str) -> bool {
    l.ends_with([' ', '\t'])
}

impl Editor {
    pub fn new(doc: Document, path: PathBuf) -> Self {
        Self::with_path(doc, Some(path))
    }

    /// An editor on `doc`, without a file (`[No Name]`) when `path` is none.
    pub fn with_path(doc: Document, path: Option<PathBuf>) -> Self {
        // Another editor on this thread may have changed the directory of the process.
        buffers::forget_cwd();
        // Nor its table of `setcellwidths()`.
        graphemes::set_cell_widths(Vec::new());
        graphemes::set_uhex(false);
        graphemes::set_arshape(true);
        graphemes::set_widths(false, true);
        script::expand::set_fic(Options::start().fileignorecase);
        script::fuzzy::set_casemap("internal,keepascii");
        let mut e = Self {
            buf: Buffer::new(1, doc, path, Options::start())
                .for_window(FIRST_WIN_ID)
                .first_in_window(),
            global_opts: Options::start(),
            // `win_alloc_first`: the first window is zeroed, `w_set_curswant` is false (`enter_buffer` sets it only for later buffers).
            // The status row of the default 'laststatus' takes a row of it at startup (`last_status`, `win_new_height`): the cursor row,
            // 0, is the one its fraction was last made for.
            win: Window {
                want_set: false,
                prev_fraction_row: Some(0),
                ..Window::new(FIRST_WIN_ID, 1)
            },
            vars: script::new_vars(),
            tab_vars: script::new_vars(),
            func_vars: script::new_vars(),
            vim_vars: script::init_vim_vars(),
            scripts: script::State::new(),
            timers: Default::default(),
            jobs: Default::default(),
            buffers: Vec::new(),
            paste_old: (false, false, false, false),
            windows: Vec::new(),
            split: windows::Split::Win(FIRST_WIN_ID),
            next_buf: 1,
            next_win: FIRST_WIN_ID,
            screen: windows::Rect {
                x: 0,
                y: 0,
                w: 80,
                h: 23,
            },
            term_rows: 24,
            min_set_ch: 1,
            ge_early: false,
            pending_coladd: None,
            op_start_add: 0,
            op_end_add: 0,
            op_adds: (0, 0),
            force_sa: 0,
            force_ea: 0,
            ins_no_break: false,
            top_h: 0,
            dh: std::collections::BTreeMap::new(),
            touched: std::cell::RefCell::new(Vec::new()),
            unflat_root: false,
            qf_snapshot: None,
            tabs: vec![tabpage::TabPage::new(1, FIRST_WIN_ID, 1, 2)],
            cur_tab: 0,
            lastused_tab: None,
            last_tab_handle: 1,
            tl_h: 0,
            tab_click_defs: Vec::new(),
            bind: Default::default(),
            diff: Default::default(),
            diffg: Default::default(),
            ts: Default::default(),
            in_tab_line: false,
            postponed_split_tab: 0,
            tabpage_move_disallowed: 0,
            in_tabclosedpre: false,
            unflat_status: 0,
            cols: 80,
            resize_request: None,
            cursor_cell: (0, 0),
            cursor_gutters: (0, 0),
            ui_cache: None,
            cmd_settled: None,
            opt_tick: 0,
            hl_deadline: std::cell::Cell::new(std::time::Instant::now()),
            hl_timed_out: std::cell::Cell::new(false),
            settled_shape: None,
            ins_view: Default::default(),
            ascii_head: std::cell::RefCell::new(None),
            prevwin: None,
            prev_dir: None,
            globaldir: None,
            acd_reason: false,
            acd_off: false,
            ctx_did_chdir: false,
            tp_localdir: None,
            tp_prevdir: None,
            arglist: Vec::new(),
            exit_value: 0,
            aucmd_win: None,
            floats: Vec::new(),
            float_seq: 0,
            api_try: None,
            au_no_enter: 0,
            au_no_leave: 0,
            tty: Default::default(),
            split_new: None,
            float_layout: None,
            bs_ai: None,
            split_disallowed: 0,
            close_disallowed: 0,
            arg_had_last: false,
            quitmore: 0,
            sign_defs: Vec::new(),
            namespaces: Vec::new(),
            // `mc_init()` (`mcursor.c`) creates "nvim.multicursor" first, then `defaults.lua` the terminal ones.
            ext_ns: vec![
                ("nvim.terminal.prompt".into(), 3),
                ("nvim.terminal.exitmsg".into(), 2),
                ("nvim.multicursor".into(), 1),
            ],
            ext_next_ns: 4,
            ns_hl_global: 0,
            ns_hl_fast: -1,
            msg_id_next: 1,
            visual_other: None,
            visual_other_blk: (0, false, false),
            sign_add_seq: 0,
            actual_cur: None,
            stc_redraw: false,
            stuck_scrolled: false,
            alists: std::collections::HashMap::new(),
            max_alist_id: 0,
            alist_held: 0,
            ecmd_hide: false,
            ecmd_no_eap: false,
            msgs: messages::Messages::default(),
            mode: Mode::Normal,
            anchor: (0, 0),
            anchor_add: 0,
            select: false,
            restart_select: 0,
            vcount_prepared: false,
            #[cfg(test)]
            _load: script::golden::load_share(),
            pending: String::new(),
            maps: Default::default(),
            abbrs: mapping::MapTable::flat(),
            ucmds: Vec::new(),
            au: script::autocmd::Autocmds::default(),
            no_abbr: 0,
            cmd_lang: false,
            abbr_min: None,
            tb: Default::default(),
            tb_pushed: false,
            menus: Default::default(),
            popup: None,
            mapdepth: 0,
            map_deadline: None,
            input_remap: mapping::Remap::Yes,
            mapped_exec: false,
            key_depth: 0,
            keys_noremap: false,
            exec_normal: 0,
            exec_dangerous: 0,
            stop_insert_mode: false,
            exmode: None,
            sms: false,
            regs: Registers::default(),
            cur_reg: None,
            reg_one: false,
            op_visual: false,
            finish_op: false,
            opfunc_cb: None,
            ins_quiet: false,
            ins_leave_ctrl_c: false,
            did_add_space: false,
            saved_cursor: None,
            format_after_insert: false,
            char_pre_done: false,
            dot_set: false,
            redo_force: false,
            bangredo: false,
            ml_empty: false,
            put_cursend: false,
            expr_nested: 0,
            at_expr: 0,
            yank_post: None,
            file_mark_owner: HashMap::new(),
            file_mark_meta: HashMap::new(),
            pending_marks: HashMap::new(),
            shada_auto: false,
            swap_enabled: false,
            swap_state: Default::default(),
            end_adjusted: false,
            end_col0: false,
            obj_incl: false,
            marks_manual: false,
            changes_manual: false,
            vis_saved: None,
            marks_split: false,
            marks_below: false,
            undoing: false,
            marks_chardel: false,
            marks_dellines: false,
            obj_inclusive: std::cell::Cell::new(None),
            obj_adds: std::cell::Cell::new((0, 0)),
            obj_no_adj: std::cell::Cell::new(false),
            bell: None,
            beeps: (None, 0),
            obj_fail: std::cell::Cell::new(None),
            obj_nul: false,
            obj_nul_pos: None,
            obj_end_nul: std::cell::Cell::new(None),
            resel_visual: None,
            vis_want: 0,
            fdt_error: false,
            fold_update_off: 0,
            fold_adjust_defer: None,
            marks_join: false,
            block_excl: false,
            op_virtual: None,
            keep_cursor_col: false,
            swallow_key: false,
            fold_bad_lnum: Default::default(),
            in_foldtextresult: false,
            fdt_last: None,
            redo_vis: None,
            vis_void: false,
            del_fixpos: false,
            ins_batch: false,
            ins_start: None,
            ins_start_orig: None,
            ins_start_b: None,
            ins_start_textlen: 0,
            ins_start_blank_vcol: usize::MAX,
            update_orig: true,
            arrow_used: false,
            arrow_jump: false,
            ins_edited: false,
            ins_need_undo: false,
            key_typed: false,
            maptick: 0,
            keep_msg: None,
            cmd_silent: false,
            cmdline_left: None,
            ex_normal: 0,
            redraw_forced: false,
            headless: false,
            ui_active: true,
            still_may_intro: false,
            frozen_rows: None,
            frozen: false,
            rows_stale: None,
            update_screen: false,
            exiting: false,
            intro_colon: false,
            u_oldcount: 0,
            u_newcount: 0,
            interrupted: false,
            got_int: false,
            left_by_ctrl_c: false,
            line_del: None,
            line_del_now: None,
            line_add: None,
            line_add_now: None,
            swap_batch: 0,
            splice_as: None,
            splice_as_now: None,
            last_search: None,
            search_pat: None,
            sub_pat: None,
            last_sub_used: false,
            sub_raw: None,
            last_sub: None,
            sub_flags: substitute::SubFlags::default(),
            sub_prev: String::new(),
            confirm: None,
            inc_search: None,
            inc_is: cmdline::IncState::default(),
            cmdpreview_hl: Vec::new(),
            cmdpreview: None,
            cmdpreview_bufnr: None,
            hl: false,
            noh_done: false,
            prevcmd: None,
            host_request: None,
            hl_groups: highlight::Highlights::default(),
            bg_was_set: false,
            opt_last_set: Default::default(),
            set_scope: options::Scope::Both,
            optset_pending: None,
            set_arg: String::new(),
            loading_colors: false,
            search_origin: (0, 0),
            search_op: None,
            search_back: false,
            last_find: motion::CharSearch {
                ch: None,
                tail: parse::Tail::default(),
                forward: true,
                until: true,
            },
            search_stat: Default::default(),
            rec: Vec::new(),
            rec_cmd: None,
            last_change: None,
            replaying: false,
            key_stuffed: false,
            insert_keys: Vec::new(),
            compl: insexpand::Compl::new(),
            pum: pum::Pum::default(),
            last_insert: None,
            last_insert_keys: None,
            insert_repeat: (1, false),
            auto_indent: None,
            formatting: false,
            op_start_cursor: (0, 0),
            block_insert: None,
            recording: None,
            macro_keys: Vec::new(),
            paste_buf: None,
            paste_state: paste::PasteState::default(),
            last_macro: None,
            rest: Default::default(),
            rest_mapped: false,
            atom: None,
            filetype_expand_what: std::cell::Cell::new(0),
            atom_depth: 0,
            last_recorded: None,
            reg_executing: None,
            was_safe: false,
            last_mod: 0,
            key_reader: None,
            sleeper: None,
            ins_just_started: false,
            ins_normalchar: false,
            waiter: None,
            poller: None,
            flusher: None,
            showing_match: false,
            sel_adj: false,
            macro_depth: 0,
            macro_abort: false,
            quit: false,
            changed: false,
            line_marks: Vec::new(),
            replacing: None,
            rstack: Vec::new(),
            replace_offset: 0,
            insert_was_virtual: false,
            orig_line_count: 0,
            vr_lines_changed: 1,
            lit_after_arrow: None,
            old_indent: None,
            si: smartindent::Si::default(),
            inserted_space: false,
            flush_typeahead: false,
            peek_key: None,
            typed_batch: false,
            splice_hold: false,
            held_splice: None,
            tick_skip: false,
            opt_local: false,
            opt_modeline: false,
            opt_nowin: false,
            layout_cur: None,
            skip_update_topline: false,
            skip_win_fix_scroll: false,
            change_off: None,
            insert_pending: None,
            insert_one: None,
            ins_at_eol: false,
            can_cindent: false,
            arrow_key: false,
            old_col: 0,
            no_adj_op_end: false,
            history: Default::default(),
            line_typed: false,
            last_cmdline: None,
            new_last_cmdline: None,
            hist_at: None,
            wild: None,
            line_pending: None,
            line_pos: 0,
            new_cmdpos: None,
            input_line: None,
            input_saved: Vec::new(),
            got_typed: true,
            dialog: false,
            tags: tag::TagState::default(),
            qf: quickfix::QfState::default(),
            dialog_click: None,
            line_over: false,
            line_ignore_drag: true,
            line_id: 0,
            lit: None,
            dig_first: None,
            user_digraphs: Vec::new(),
            called_vim_beep: false,
            cmdwin: None,
            cmdwin_pending: None,
            expr_from: None,
            clock: 0,
            drag: None,
            click: mouse::MultiClick::default(),
            mouse_orig: (0, 0),
            mouse_cell: (usize::MAX, usize::MAX),
            mouse_prev: (usize::MAX, usize::MAX),
            pending_input: std::collections::VecDeque::new(),
            mouse_in: None,
            mouse_on_status: false,
            menu_hit: Vec::new(),
            screen_drawn: false,
            shown: Default::default(),
            frame_seq: 0,
            clipboard_reader: None,
            clip_didwarn: false,
            runtime: None,
            stdin_bufs: Vec::new(),
            start_tabs: None,
            syntax_on: true,
            defer_parse: false,
            input_waiting: false,
            incsearch_postponed: false,
            incsearch_limit: std::time::Duration::from_millis(500),
            parse_pending: false,
            // The tests run in a debug build where a parse can take longer than a frame: a budget would make their frames depend on the clock.
            parse_budget: if cfg!(test) {
                None
            } else {
                Some(syntax::PARSE_BUDGET)
            },
            langs: HashMap::new(),
        };
        // The mappings Neovim starts with that are not Lua (`:help default-mappings`).
        e.msg_geom();
        e.install_default_maps();
        e.install_default_menus();
        e.msgs
            .show_hint("i insert | Esc normal | :w save | :q quit");
        e
    }

    pub fn open(path: PathBuf) -> io::Result<Self> {
        let (doc, endofline, had_bytes, denied) = match read_doc(&path) {
            Ok((d, e, h)) => (d, e, h, false),
            Err(_) => (Document::new(""), true, false, true),
        };
        // `shorten_fnames(false)` at the start only shortens an absolute name: a relative one stays as typed.
        let typed = (!path.is_absolute()).then(|| path.display().to_string());
        let mut e = Self::new(doc, path);
        e.buf.sfname = typed;
        if denied {
            e.denied_message();
        }
        e.dir_message();
        (e.buf.opts.endofline, e.buf.empty_at_open, e.buf.chunks) =
            (endofline, !had_bytes, had_bytes);
        e.buf.undo.empty = e.buf.doc.text().is_empty() && !had_bytes;
        e.buf.save_file_ff();
        e.buf.read_stamp();
        let id = e.buf.id;
        e.fmarks_check_names(id);
        e.check_marks_read();
        e.arglist.push(arglist::ArgEntry {
            fname: e.buf.name(),
            fnum: 1,
        });
        Ok(e)
    }

    /// An editor on the first of the files of the command line, taken from `args`. No argument
    /// gives an empty buffer without a file; `-` is the text `stdin` reads, in a buffer without a
    /// file that counts as modified, like vim.
    pub fn start(
        args: &mut impl Iterator<Item = PathBuf>,
        stdin: &mut impl FnMut() -> io::Result<String>,
    ) -> io::Result<Self> {
        Ok(match args.next() {
            None => {
                let mut e = Self::with_path(Document::new(""), None);
                e.still_may_intro = true;
                e
            }
            Some(p) if p.as_os_str() == "-" => {
                let mut e = Self::from_text(&stdin()?);
                e.stdin_bufs.push(e.buf.id);
                e
            }
            Some(p) => Self::open(p)?,
        })
    }

    /// `-p[N]`: the number of tab pages (0: one per file); more than one is `make_tabpages` in `open_rest`.
    pub fn set_start_tabs(&mut self, n: i64) {
        self.start_tabs = (n > 1).then_some(n);
    }

    /// The other files of the command line, loaded as hidden buffers (after the init file, so they
    /// copy its options). With `-p[N]` the first few are loaded in tab pages (`create_windows`,
    /// `make_tabpages`, `edit_buffers` of main.c): one for each tab page up to 'tabpagemax', the
    /// others empty listed buffers; the rest stay hidden.
    pub fn open_rest(
        &mut self,
        args: impl Iterator<Item = PathBuf>,
        stdin: &mut impl FnMut() -> io::Result<String>,
    ) -> io::Result<()> {
        // `read_stdin`, after the init file.
        for id in mem::take(&mut self.stdin_bufs) {
            self.read_stdin_events(id);
        }
        let args: Vec<PathBuf> = args.collect();
        if let Some(want) = self.start_tabs.take() {
            let total = (want as usize).min(self.buf.opts.tabpagemax.max(1) as usize);
            if total > 1 {
                // `command_line_scan`: every remaining file has its listed, unloaded buffer first.
                let mut ids = Vec::with_capacity(args.len());
                for p in &args {
                    if p.as_os_str() == "-" {
                        let id = self.add_text(&stdin()?);
                        self.read_stdin_events(id);
                        ids.push(Some(id));
                    } else {
                        ids.push(Some(self.open_more(p.clone())?));
                    }
                }
                // `make_tabpages`: count = min(maxcount, 'tabpagemax'), count - 1 new tab pages, autocommands blocked.
                let saved = self.au_event_disable_all();
                let mut made = 1;
                for _ in 1..total {
                    if !self.win_new_tabpage(0, None) {
                        break;
                    }
                    made += 1;
                }
                self.au_event_restore(saved);
                let total = made;
                // `edit_buffers`: the other tab pages get the files of the argument list in order,
                // or an empty new buffer when there are no more files; Win/Buf Enter/Leave are off.
                self.au_no_enter += 1;
                self.au_no_leave += 1;
                for i in 1..total {
                    self.goto_tabpage_tp(i, true, true);
                    self.win.arg_idx = i;
                    match ids.get(i - 1).copied().flatten() {
                        Some(id) => {
                            if args.get(i - 1).is_some_and(|p| p.as_os_str() == "-") {
                                self.switch_buffer_as(id, true, None);
                            } else {
                                let name = args
                                    .get(i - 1)
                                    .map(|p| p.to_string_lossy().into_owned())
                                    .unwrap_or_default();
                                let hide = std::mem::replace(&mut self.ecmd_hide, true);
                                let _ = self.edit_file_noj(&name);
                                self.ecmd_hide = hide;
                            }
                        }
                        None => {
                            let id = self.new_scratch();
                            self.au_buf_new(id, true);
                            self.switch_buffer_as(id, true, None);
                        }
                    }
                }
                self.goto_tabpage_tp(0, true, true);
                self.au_no_enter -= 1;
                let first = self.window_ids().first().copied().unwrap_or(self.win.id);
                self.win_enter(first);
                self.au_no_leave -= 1;
                return Ok(());
            }
        }
        for p in args {
            if p.as_os_str() == "-" {
                let id = self.add_text(&stdin()?);
                self.read_stdin_events(id);
            } else {
                self.open_more(p)?;
            }
        }
        Ok(())
    }

    /// An editor on `text` without a file, modified.
    pub fn from_text(text: &str) -> Self {
        let mut e = Self::with_path(Document::from_string(text.to_string()), None);
        e.buf.set_modified(true);
        e
    }

    /// How `"+`/`"*` are read: `read` asks the terminal for the clipboard.
    pub fn set_clipboard_reader(&mut self, read: impl FnMut() -> Option<String> + 'static) {
        self.clipboard_reader = Some(Box::new(read));
    }

    /// `last_cmdline`: the last typed command line that ended. A typed line that runs becomes it only when it is done.
    fn last_cmdline(&self) -> Option<&str> {
        self.last_cmdline.as_deref()
    }

    /// Register `name` for reading: `+`/`*` ask the terminal (linewise when the text ends with a
    /// line break), with an error message when it does not answer.
    fn reg(&mut self, name: char) -> Option<Reg> {
        // `=`: the expression that `setreg()` set, evaluated now (`get_expr_line`).
        if name == '='
            && let Some(expr) = self.regs.expr_line.clone()
        {
            // `get_expr_line`: evaluated recursively 10 levels deep at most, then the text as it is.
            if self.expr_nested >= 10 {
                return Some(Reg {
                    text: expr,
                    kind: RegKind::Char,
                });
            }
            self.expr_nested += 1;
            let v = self.eval(&expr);
            self.expr_nested -= 1;
            let v = match v {
                Ok(v) => v,
                Err(e) => {
                    self.error(e);
                    return None;
                }
            };
            let text = self.typval2string(&v);
            return Some(Reg {
                text,
                kind: RegKind::Char,
            });
        }
        // `/`: the last used search pattern (`last_search_pat()` is `spats[last_idx]`).
        if name == '/' {
            let pat = if self.last_sub_used {
                self.sub_pat.as_ref()
            } else {
                self.search_pat.as_ref()
            };
            return pat.map(|s| Reg {
                text: s.pat.clone(),
                kind: RegKind::Char,
            });
        }
        // `get_spec_reg`: the file name, the alternate file name and the last command line.
        let special = match name {
            // `b_fname`: the name as typed, or shortened under the current directory.
            '%' => self.buf.path_name(),
            '#' => self
                .win
                .alt
                .and_then(|id| self.buffer(id))
                .and_then(|b| b.path_name()),
            ':' => self.last_cmdline().map(str::to_string),
            _ => None,
        };
        if matches!(name, '%' | '#' | ':') {
            return special.map(|text| Reg {
                text,
                kind: RegKind::Char,
            });
        }
        // `.`: the last inserted text.
        if name == '.' {
            return self.last_insert.clone().map(|text| Reg {
                text,
                kind: RegKind::Char,
            });
        }
        if !matches!(name, '+' | '*') {
            return self.regs.get(name).cloned();
        }
        if self.clip_no_provider(false) {
            // `get_yank_register` with `YREG_PASTE` when `get_clipboard` fails: the register last written, else the internal
            // `"+`/`"*`.
            return match self.regs.previous() {
                Some(k) => self.regs.get_key(k).cloned(),
                None => self.regs.get_key(name).cloned(),
            };
        }
        match self.clipboard_reader.as_mut().and_then(|read| read()) {
            Some(text) => {
                let kind = if text.ends_with('\n') {
                    RegKind::Line
                } else {
                    RegKind::Char
                };
                Some(Reg { text, kind })
            }
            None => {
                // rim's own message (Neovim has no terminal to ask): it takes the place of what the command showed, each read of
                // the register gives it again.
                self.msgs.clear();
                self.error("Clipboard read failed: the terminal did not answer OSC 52");
                None
            }
        }
    }

    /// `get_reg_contents`: register `name` as `getreg()`, `@r` and `:let @r .=` read it (`get_yank_register` with `YREG_PUT`:
    /// `"+`/`"*` without a clipboard provider are empty).
    fn reg_contents(&mut self, name: char) -> Option<Reg> {
        if matches!(name, '+' | '*') && self.clip_no_provider(false) {
            return None;
        }
        self.reg(name)
    }

    /// `set_clipboard`: rim sends `"+`/`"*` to the terminal at the next draw (`Registers::clipboard`); without a provider the
    /// message of `adjust_clipboard_name`.
    pub(super) fn set_clipboard(&mut self, name: Option<char>) {
        if matches!(name, Some('+' | '*')) {
            self.clip_no_provider(false);
        }
    }

    /// `adjust_clipboard_name` of an explicit `"+`/`"*`: true when there is no clipboard provider (rim has none without a
    /// terminal to ask, `eval_has_provider`), after its message (not an error, so that `:redir` goes on), given once inside
    /// a nested `do_cmdline` (`batch_change_count`) or while redirecting.
    pub(super) fn clip_no_provider(&mut self, quiet: bool) -> bool {
        if self.clipboard_reader.is_some() {
            return false;
        }
        if self.scripts.depth <= 1 && !quiet && (!self.clip_didwarn || !self.msgs.redirecting()) {
            self.clip_didwarn = true;
            self.info("clipboard: No provider. Try \":checkhealth\" or \":h clipboard\".");
        }
        true
    }

    /// Sources the init file at `path` (missing: nothing): a script like any `:source`d one, whose
    /// errors are reported with their lines while the other lines still run.
    pub fn load_init(&mut self, path: &Path) {
        match self.source_file(path) {
            Ok(_) => {}
            // No init file is no error.
            Err(_) if !path.exists() => {}
            Err(e) => self.error(e),
        }
    }

    /// The init file and the files of the command line are loaded: `has('vim_starting')` is false from now on.
    /// Runs one Ex command line (`-c`, `+cmd`, `--cmd`) or a command of the init file.
    pub fn run_cmdline(&mut self, line: &str) -> bool {
        self.command(line)
    }

    /// The main editor writes swap files; the unit tests of other features leave them off.
    pub fn enable_swap(&mut self) {
        self.swap_enabled = true;
    }

    /// `'updatecount'` from the command line (`-n` sets it to 0), before the files are opened.
    pub fn set_updatecount(&mut self, n: i64) {
        self.global_opts.updatecount = n;
        self.buf.opts.updatecount = n;
    }

    /// The first buffer was opened before the init file: its swap file is created now (`check_need_swap`).
    /// `no_wait_return` of `main()` around `create_windows` (`rim -r`).
    pub fn hold_wait_return(&mut self, on: bool) {
        self.scripts.wait_held = on;
    }

    /// False when the answer at the ATTENTION prompt was "Quit" or "Abort": rim exits with 1 (`check_swap_exists_action`).
    pub fn swap_after_start(&mut self) -> bool {
        let id = self.buf.id;
        let newfile = self.buf.new_file || !self.buf.path.as_deref().is_some_and(|p| p.exists());
        self.swap_init_buffer(id);
        let saved = self.swap_dialog_enter();
        // `create_windows` runs with `no_wait_return` set: the messages of a recovery wait once, at the end.
        let held = std::mem::replace(&mut self.scripts.wait_held, true);
        self.swap_check_need_swap(id, newfile);
        let quit = self.swap_state.exists_action == swap::SEA_QUIT;
        if !quit {
            self.handle_swap_exists(None);
        }
        self.scripts.wait_held = held;
        self.swap_dialog_leave(saved);
        !quit
    }

    /// `finish_start_commands`, then `enter` (the tests that run no `-c` command).
    #[cfg(test)]
    pub fn finish_start(&mut self) {
        self.finish_start_commands();
        self.enter();
    }

    /// `main`: 'autochdir' postponed, then `VimEnter`, after the `-c` commands (`exe_commands`).
    pub fn enter(&mut self) {
        // `main`: "'autochdir' has been postponed".
        self.do_autochdir();
        self.vim_enter();
    }

    /// What `main` does before the `-c` commands.
    pub fn finish_start_commands(&mut self) {
        // `main()`: `setpcmark()` after the first buffer is entered, so the jump list starts with the first position and `Ctrl+O`
        // after a move that is no jump goes back there.
        self.set_jump();
        self.scripts.started = true;
        // After the init file, which may set `nomodeline`.
        self.check_modelines();
    }

    /// Where grammars and queries live; none without it (the text stays plain).
    pub fn set_runtime(&mut self, dir: PathBuf) {
        self.runtime = Some(dir);
    }

    /// The main process: ShaDa files are read for the buffers opened after startup.
    pub fn enable_shada(&mut self) {
        self.shada_auto = true;
    }

    /// `-i` or `:set shadafile`: the file name used instead of 'shada' (`NONE` disables).
    pub fn set_shadafile(&mut self, file: String) {
        self.global_opts.shadafile = file;
        self.buf.opts.shadafile = self.global_opts.shadafile.clone();
        // `-i` sets the option: `was_set`, script id 0.
        self.opt_last_set
            .insert(("shadafile".into(), false), (0, 0));
        self.opt_last_set.insert(("shadafile".into(), true), (0, 0));
    }

    /// `NVIM_NOTTYFAST` at startup (`set_init_2`): 'nottyfast', `was_set` with script id 0; the terminal is not asked for its colors.
    pub fn set_nottyfast(&mut self) {
        self.buf.opts.ttyfast = false;
        self.global_opts.ttyfast = false;
        for local in [false, true] {
            self.opt_last_set.insert(("ttyfast".into(), local), (0, 0));
        }
    }

    /// `'ttyfast'`.
    pub fn ttyfast(&self) -> bool {
        self.global_opts.ttyfast
    }

    /// Tells the next `render` that input is waiting, so it does not parse the syntax tree: the parse is the cost of an edit in a big
    /// file (43 ms at 200 000 lines, benchmarks.md), and the keys that wait would each pay it for a frame nobody sees.
    pub fn set_defer_parse(&mut self, on: bool) {
        self.defer_parse = on;
    }

    /// Tells the editor whether input waits behind the key it is about to get: the incsearch of a typed pattern is left for the last
    /// one (`char_avail()` in `may_do_incsearch_highlighting`), where one search per key of a flood took seconds on a big file.
    pub fn set_input_waiting(&mut self, on: bool) {
        self.input_waiting = on;
    }

    /// The main loop is about to wait for a key, or to take the next one (`waiting`): the events Neovim fires there (`normal_check`,
    /// `ins_redraw`, `command_line_check`).
    pub fn main_loop_check(&mut self, waiting: bool) {
        let before = mem::replace(&mut self.input_waiting, waiting);
        match self.mode {
            Mode::Normal | Mode::Visual(_) => {
                // `normal_check`: `w_topline` and the cursor cell (`w_wrow`, which `w_fraction` is taken from when a split changes the
                // height) are up to date before `WinScrolled` looks at them.
                if self.exec_normal == 0 && self.pending.is_empty() {
                    self.update_topline();
                    self.validate_cursor();
                }
                self.normal_check_au(!waiting)
            }
            Mode::Insert => self.ins_redraw_au(),
            Mode::Command(_) | Mode::Search(_) | Mode::Expr(_) => {
                self.may_trigger_safestate(self.wild.is_none())
            }
            Mode::Confirm => {}
        }
        // `normal_check_stuff_buffer`: a message of an event (a timer, a job, an autocommand) waits as one of a command does.
        self.check_wait_return();
        self.input_waiting = before;
    }

    /// `'updatetime'` left before `CursorHold` or `CursorHoldI` fires, None when it will not.
    pub fn cursorhold_wait(&self, since_key: std::time::Duration) -> Option<std::time::Duration> {
        self.cursorhold_event()?;
        Some(
            std::time::Duration::from_millis(self.buf.opts.updatetime.max(0) as u64)
                .saturating_sub(since_key),
        )
    }

    /// `'updatetime'` passed without a key: `CursorHold` or `CursorHoldI`.
    pub fn cursorhold(&mut self) {
        self.cursorhold_au();
    }

    /// `char_avail()`: a key waits in the loop or in the typeahead.
    pub(super) fn char_avail(&self) -> bool {
        self.input_waiting || !self.tb.is_empty()
    }

    pub(super) fn set_background(&mut self, bg: Background) {
        self.buf.opts.background = bg;
        self.global_opts.background = bg;
        self.did_set_background();
    }

    /// Work for when no key came for a while (`main`): compacts the text once its piece count
    /// passes `compactat`, between commands only.
    pub fn idle(&mut self) {
        if self.swap_enabled {
            self.swap_idle();
        }
        let at = self.buf.opts.compactat;
        if at > 0
            && self.mode == Mode::Normal
            && self.buf.undo.synced
            && self.buf.doc.text().piece_count() > at
        {
            self.compact();
        }
    }

    /// `:compact`: `Document::compact`, keeping a clean buffer clean. Returns the piece counts
    /// before and after.
    fn compact(&mut self) -> (usize, usize) {
        let before = self.buf.doc.text().piece_count();
        self.buf.doc.compact(COMPACT_MAX);
        (before, self.buf.doc.text().piece_count())
    }

    /// `:stats`: the current version's structure, its size, and the history length.
    fn stats(&self) -> String {
        let t = self.buf.doc.text();
        format!(
            "{} pieces, {} chunks, {} bytes in memory, {} bytes, {} chars, {} lines, {} versions",
            t.piece_count(),
            t.chunk_count(),
            t.memory_bytes(),
            t.len(),
            t.char_count(),
            t.line_count(),
            self.buf.doc.history_len(),
        )
    }

    fn is_dirty(&self) -> bool {
        self.buf.is_dirty()
    }

    /// `anyBufIsChanged` for the buffers that are not the current one.
    fn other_buffers_modified(&self) -> bool {
        self.buffers.iter().any(|b| b.modified)
    }

    fn line_count(&self) -> usize {
        self.buf.doc.text().line_count()
    }

    /// Runs `f` on the `LineIndex` of `line` when it is long (kept in `Buffer::cols` across edits);
    /// None for a short line, which is scanned whole.
    fn with_index<R>(&self, line: usize, f: impl FnOnce(&LineIndex) -> R) -> Option<R> {
        let text = self.buf.doc.text();
        if text.line_end(line) - text.line_to_offset(line) < graphemes::INDEXED {
            return None;
        }
        let mut cols = self.buf.cols.borrow_mut();
        let i = match cols.iter().position(|ix| ix.is(text, line)) {
            Some(i) => i,
            None => {
                if cols.len() == buffers::INDEXES {
                    cols.remove(0);
                }
                cols.push(LineIndex::build(text, line));
                cols.len() - 1
            }
        };
        Some(f(&cols[i]))
    }

    /// Clusters in `line`.
    fn line_chars(&self, line: usize) -> usize {
        self.with_index(line, LineIndex::count)
            .unwrap_or_else(|| graphemes::count(&self.buf.doc.text().line(line)))
    }

    /// Leading blanks of `line`, read in growing windows so a huge line is not read past its indent.
    fn first_non_blank(&self, line: usize) -> usize {
        let text = self.buf.doc.text();
        let end = text.line_end(line);
        let (mut cols, mut from, mut window) = (0, text.line_to_offset(line), 256);
        loop {
            let to = text.floor_char_boundary(from + window).min(end);
            let chunk = text.slice(from..to);
            let blanks = chunk.len() - chunk.trim_start().len();
            if blanks < chunk.len() || to == end {
                return cols + graphemes::col_of(&chunk, blanks);
            }
            cols += graphemes::count(&chunk);
            (from, window) = (to, window * 2);
        }
    }

    fn indent_of(&self, line: usize) -> String {
        self.buf
            .doc
            .text()
            .line(line)
            .chars()
            .take_while(|c| matches!(c, ' ' | '\t'))
            .collect()
    }

    /// Byte offset of `(line, col)`; a column past the line end means the end.
    /// How many of the first bytes of the cursor line are ASCII without a CR, and how many printable ASCII (`ascii_head` field): measured
    /// in place when the text or the line is not the one kept.
    pub(super) fn ascii_head(&self) -> (usize, usize) {
        let (text, line) = (self.buf.doc.text(), self.win.line);
        if let Some((t, l, a, p)) = &*self.ascii_head.borrow()
            && *l == line
            && t.ptr_eq(text)
        {
            return (*a, *p);
        }
        let (a, p) = head_lens(text.chunks_in(text.line_to_offset(line)..text.line_end(line)));
        *self.ascii_head.borrow_mut() = Some((text.clone(), line, a, p));
        (a, p)
    }

    /// `ascii_head` across one edit of the text `before` that made `after`: the bytes before the edit keep what they were, the ones it put
    /// count when they are ASCII, and the ones after it when all it put did. An edit before the line, or several, forget it.
    fn ascii_head_follow(&self, before: &Text, edits: &[Edit], after: &Text) {
        let mut head = self.ascii_head.borrow_mut();
        *head = match (head.take(), edits) {
            (Some((t, line, a, p)), [e])
                if t.ptr_eq(before)
                    && e.start >= before.line_to_offset(line)
                    && line < after.line_count() =>
            {
                let ls = before.line_to_offset(line);
                let put = head_lens(after.chunks_in(e.start..e.start + e.new_len));
                let follow = |len: usize, good: usize| {
                    if e.start > ls + len {
                        len
                    } else if e.start + e.old_len <= ls + len && good == e.new_len {
                        len - e.old_len + e.new_len
                    } else {
                        e.start - ls + good
                    }
                };
                Some((after.clone(), line, follow(a, put.0), follow(p, put.1)))
            }
            _ => None,
        };
    }

    fn offset_of(&self, (line, col): Pos) -> usize {
        let text = self.buf.doc.text();
        let start = text.line_to_offset(line);
        // Cluster `col` is at byte `col` when the bytes up to it and itself are ASCII (see `graphemes::byte_of`): read in place, a line that
        // spans pieces (the one being typed in) is not copied at each key.
        let len = text.line_end(line) - start;
        let n = len.min(col.saturating_add(1));
        if (line == self.win.line && n <= self.ascii_head().0)
            || (len < graphemes::INDEXED && ascii_clusters_in(text, start..start + n))
        {
            return start + col.min(len);
        }
        let b = self
            .with_index(line, |ix| ix.byte_of(col))
            .unwrap_or_else(|| byte_of_col(&text.line(line), col));
        start + b
    }

    /// Byte of column `col` inside `line` (its length past the end).
    fn line_byte(&self, line: usize, col: usize) -> usize {
        self.offset_of((line, col)) - self.buf.doc.text().line_to_offset(line)
    }

    /// Column of the cluster holding byte `b` of `line`.
    fn line_col(&self, line: usize, b: usize) -> usize {
        self.pos_of(self.buf.doc.text().line_to_offset(line) + b).1
    }

    /// Byte offset of the cursor.
    fn offset(&self) -> usize {
        self.offset_of((self.win.line, self.win.col))
    }

    /// Line and column of the cluster holding byte `off`.
    fn pos_of(&self, off: usize) -> Pos {
        let text = self.buf.doc.text();
        let line = text.offset_to_line(off);
        let start = text.line_to_offset(line);
        let b = off - start;
        // As in `offset_of`: the column of byte `b` of an ASCII start is `b`, read in place.
        let len = text.line_end(line) - start;
        let n = len.min(b.saturating_add(1));
        if (line == self.win.line && n <= self.ascii_head().0)
            || (len < graphemes::INDEXED && ascii_clusters_in(text, start..start + n))
        {
            return (line, b.min(len));
        }
        (
            line,
            self.with_index(line, |ix| ix.col_of(b))
                .unwrap_or_else(|| graphemes::col_of(&text.line(line), b)),
        )
    }

    /// Offset of the `\n` ending `line`, or the text length on the last line.
    fn line_end_offset(&self, line: usize) -> usize {
        self.buf.doc.text().line_end(line)
    }

    /// First char and byte length of the cluster at `p`; `('\n', 0)` past the line end. Reads a
    /// small window of the line, grown for a long cluster.
    fn cluster_at(&self, p: Pos) -> (char, usize) {
        let text = self.buf.doc.text();
        let (off, end) = (self.offset_of(p), text.line_end(p.0));
        let mut window = 64;
        loop {
            let to = text.floor_char_boundary(off + window).min(end);
            let s = text.slice(off..to);
            let Some(c) = s.chars().next() else {
                return ('\n', 0);
            };
            let n = graphemes::next(&s, 0);
            if n < s.len() || to == end {
                return (c, n);
            }
            window *= 2;
        }
    }

    /// First char of the cluster at `p`; `\n` past the line end.
    fn char_at(&self, p: Pos) -> char {
        self.cluster_at(p).0
    }

    /// Bytes of the cluster at `p`; 0 past the line end.
    fn cluster_len(&self, p: Pos) -> usize {
        self.cluster_at(p).1
    }

    /// Screen cell of the cluster at `p` in its line, and the cells it takes (1 past the end).
    fn cell_of(&self, (line, col): Pos) -> (usize, usize) {
        let inl = self.inline_of(line);
        let (s, tabs) = (
            self.buf.doc.text().line(line),
            graphemes::Tabs {
                inl: &inl,
                ..self.buf.opts.tabs()
            },
        );
        let (a, e) = graphemes::cell_range(&s, col, tabs, self.wrap_w());
        (a, e - a)
    }

    /// `update_curswant`: the column wanted is the cursor's virtual column, when the cursor moved since it was taken.
    /// `w_curswant` as it would be after `update_curswant`, without updating it.
    fn cursor_want(&mut self) -> usize {
        if self.win.want_set {
            self.validate_virtcol()
        } else {
            self.win.want_col
        }
    }

    pub(super) fn update_curswant(&mut self) {
        if self.win.want_set {
            self.win.want_col = self.validate_virtcol();
            self.win.want_set = false;
        }
    }

    /// `get_ve_flags`: the 'virtualedit' flags of the current window.
    pub(super) fn ve_flags(&self) -> u8 {
        options::ve_flags(&self.win.opts.ve, &self.global_opts.ve)
    }

    /// `virtual_active`: the current mode may put the cursor where there is no character.
    pub(super) fn virtual_active(&self) -> bool {
        if let Some(v) = self.op_virtual {
            return v;
        }
        let f = self.ve_flags();
        f == options::VE_ALL
            || (f & options::VE_BLOCK_MASK != 0 && matches!(self.mode, Mode::Visual(VKind::Block)))
            || (f & options::VE_INSERT_MASK != 0 && matches!(self.mode, Mode::Insert))
    }

    /// `coladvance2`: the cursor position of `line` at virtual column `wcol`, as (cluster, coladd, OK). `addspaces` (the
    /// spaces of `coladvance_force`) is not ported yet.
    pub(super) fn coladvance2(
        &self,
        line: usize,
        addspaces: bool,
        finetune: bool,
        wcol: usize,
    ) -> (usize, usize, bool) {
        let _ = addspaces; // shortcut: no addspaces (coladvance_force), port with Insert/put past the end
        let maxcol = usize::MAX;
        let one_more = matches!(self.mode, Mode::Insert)
            || self.visual_past()
            || self.insert_one.is_some()
            || (self.ve_flags() & options::VE_ONEMORE != 0 && wcol < maxcol);
        let one_more = usize::from(one_more);
        let n = self.line_chars(line);
        if wcol >= maxcol {
            let idx = (n + one_more).saturating_sub(1);
            let mut coladd = 0;
            if finetune && one_more == 0 && n > 0 {
                let (_, w) = self.cell_of((line, idx));
                coladd = w.saturating_sub(1);
            }
            return (idx, coladd, true);
        }
        // With wrapping, do not go past the last cell of the row unless Insert mode is just past the text.
        let mut wcol = wcol;
        let width = self.win.text_w;
        if finetune && self.win.opts.wrap && self.win.width != 0 && wcol >= width && width > 0 {
            // (`linetabsize_disp_eol`: displayed cells, the `eol` of 'listchars' included.)
            let eol = self.win.opts.list
                && options::parse_listchars(&self.buf.opts.listchars)
                    .is_ok_and(|l| l.eol.is_some());
            let csize = (self.linetabsize_disp(line) + usize::from(eol)).saturating_sub(1);
            let disp_wcol = self.vcol2disp_vcol(line, wcol);
            if disp_wcol / width > csize / width
                && (!matches!(self.mode, Mode::Insert) || disp_wcol > csize + 1)
            {
                wcol = self.disp_vcol2vcol(line, (csize / width + 1) * width - 1);
            }
        }
        let s = self.buf.doc.text().line(line);
        let inl = self.inline_of(line);
        let (mut col, mut idx, mut cells, mut head) = (0usize, 0usize, 0usize, 0usize);
        for c in graphemes::cells(
            &s,
            0,
            0,
            graphemes::Tabs {
                inl: &inl,
                ..self.buf.opts.tabs()
            },
            self.wrap_w(),
            usize::MAX,
        ) {
            if col > wcol {
                break;
            }
            cells = c.cells;
            head = c.head;
            col = c.end();
            idx += 1;
        }
        let virtual_active = self.virtual_active();
        if col > wcol || (!virtual_active && one_more == 0) {
            idx = idx.saturating_sub(1);
            col = col.saturating_sub(cells.saturating_sub(head));
        }
        let mut coladd = 0usize;
        let mut reached = col as isize;
        if finetune {
            let b = wcol as isize - col as isize;
            let limit = i32::MAX as isize - 2 * self.win.width.min(i32::MAX as usize) as isize;
            if b > 0 && b < limit {
                coladd = b as usize;
            }
            reached += b;
        }
        (idx, coladd, reached >= wcol as isize)
    }

    /// `getvpos`: `coladvance2` as `coladvance` calls it (`finetune` when virtual editing is active).
    pub(super) fn getvpos(&self, line: usize, wcol: usize) -> (usize, usize, bool) {
        self.coladvance2(line, false, self.virtual_active(), wcol)
    }
    /// `coladvance_force`: go to the cursor line's screen column `wcol`, adding spaces or breaking a Tab as 'virtualedit' allows.
    /// The cursor line must already be saved for undo (`ins_char_bytes`, `do_put`, `op_delete`).
    pub(super) fn coladvance_force(&mut self, wcol: usize) -> bool {
        let line = self.win.line;
        let n = self.line_chars(line);
        if wcol == usize::MAX {
            return false;
        }
        let (idx, _, _) = self.coladvance2(line, false, false, wcol);
        if idx >= n {
            let col = self.linetabsize(line);
            if wcol > col {
                let correct = wcol - col;
                let at = self.line_end_offset(line);
                let spaces = " ".repeat(correct);
                self.edit_insert(at, &spaces);
                self.win.col = n + correct;
            } else {
                self.win.col = n;
            }
            self.win.coladd = 0;
            return wcol <= col.max(self.win.col);
        }
        let (start, csize) = self.cell_of((line, idx));
        if (start != wcol && start + 1 != wcol) || csize > 1 {
            let correct = wcol as isize - start as isize - csize as isize + 1;
            if -correct > csize as isize {
                self.win.col = idx;
                self.win.coladd = 0;
                return false;
            }
            let byte = self.line_byte(line, idx);
            let len = self.cluster_len((line, idx)).max(1);
            let off = self.buf.doc.text().line_to_offset(line) + byte;
            let spaces = " ".repeat(csize);
            self.edit_replace(off..off + len, &spaces);
            self.win.col = (idx as isize + csize as isize - 1 + correct).max(0) as usize;
            self.win.coladd = 0;
            return (start as isize + correct) >= wcol as isize;
        }
        self.win.col = idx;
        self.win.coladd = 0;
        start >= wcol
    }

    /// `coladvance_force(getviscol())` before a char is inserted or replaced, and after a virtual Tab is broken.
    pub(super) fn ins_prepare_virtual(&mut self) {
        if self.virtual_active() && self.win.coladd > 0 {
            let v = self.cursor_vcols().2;
            self.coladvance_force(v);
        }
    }

    /// `oneleft` when `virtual_active`: the cursor goes to the cell left of its screen column.
    pub(super) fn virtual_oneleft(&mut self) -> bool {
        let l = self.win.line;
        let v = self.cursor_vcols().2;
        if v == 0 {
            return false;
        }
        let (nc, na) = self.oneleft_from(l, v, (self.win.col, self.win.coladd));
        self.win.col = nc;
        self.win.coladd = na;
        self.win.want_set = true;
        true
    }

    /// The loop of `oneleft` when `virtual_active`, from the cell `v` of `line` (`cur` is where it starts).
    pub(super) fn oneleft_from(&self, l: usize, v: usize, cur: (usize, usize)) -> (usize, usize) {
        let mut width = 1usize;
        let (mut nc, mut na) = cur;
        while width <= v {
            let (c, a, _) = self.coladvance2(l, false, true, v - width);
            if self.vvcol(l, c, a).2 < v {
                (nc, na) = (c, a);
                break;
            }
            width += 1;
        }
        if na == 1 && nc < self.line_chars(l) {
            let ch = self.char_at((l, nc));
            if ch != '\t' && !ch.is_control() && self.cell_of((l, nc)).1 > 1 {
                na = 0;
            }
        }
        (nc, na)
    }

    /// `oneright` when `virtual_active`: the cursor goes to the cell right of its screen column.
    pub(super) fn virtual_oneright(&mut self) -> bool {
        let l = self.win.line;
        let old = (self.win.col, self.win.coladd);
        let v = self.cursor_vcols().2;
        let step = if self.win.col < self.line_chars(l) {
            let ch = self.char_at((l, self.win.col));
            if ch != '\t' && !ch.is_control() {
                self.cell_of((l, self.win.col)).1
            } else {
                1
            }
        } else {
            1
        };
        let (c, a, _) = self.coladvance2(l, false, true, v + step);
        self.win.col = c;
        self.win.coladd = a;
        self.win.want_set = true;
        (c, a) != old
    }

    /// `coladvance`: the cluster column of `line` at virtual column `wcol`.
    pub(super) fn coladvance(&self, line: usize, wcol: usize) -> usize {
        self.getvpos(line, wcol).0
    }

    /// `coladvance` with the virtual offset it leaves (`col` and `coladd`).
    pub(super) fn coladvance_pos(&self, line: usize, wcol: usize) -> (usize, usize) {
        let (c, a, _) = self.getvpos(line, wcol);
        (c, a)
    }

    /// The column of `line` the cursor wants (`coladvance(curwin->w_curswant)`).
    pub(super) fn col_wanted(&self, line: usize) -> usize {
        self.coladvance(line, self.win.want_col)
    }

    /// `check_cursor_col`: the cursor stays on the line; 'virtualedit' keeps a virtual column.
    pub(super) fn check_cursor_col(&mut self) {
        let len = self.line_chars(self.win.line);
        let oldcol = self.win.col;
        let old = oldcol.saturating_add(self.win.coladd);
        let flags = self.ve_flags();
        if len == 0 {
            self.win.col = 0;
        } else if self.win.col >= len {
            if matches!(self.mode, Mode::Insert)
                || self.insert_one.is_some()
                || self.visual_past()
                || flags & options::VE_ONEMORE != 0
                || self.virtual_active()
            {
                self.win.col = len;
            } else {
                self.win.col = len - 1;
            }
        }
        if oldcol == usize::MAX {
            self.win.coladd = 0;
        } else if flags == options::VE_ALL {
            if old > self.win.col {
                self.win.coladd = old - self.win.col;
                if self.win.col + 1 < len {
                    let (_, width) = self.cell_of((self.win.line, self.win.col));
                    self.win.coladd = self.win.coladd.min(width.saturating_sub(1));
                }
            } else {
                self.win.coladd = 0;
            }
        }
    }

    /// Byte range covered by a motion from `a` to `b` (`a <= b`).
    fn range(&self, a: Pos, b: Pos, kind: Kind) -> Range<usize> {
        if kind == Kind::Linewise {
            return self.buf.doc.text().line_to_offset(a.0)..self.line_end_offset(b.0);
        }
        let mut e = self.offset_of(b);
        if kind == Kind::Inclusive {
            e += self.cluster_len(b);
        }
        self.offset_of(a)..e
    }

    /// Runs one `Document` edit inside the command's group and moves the marks with it.
    #[track_caller]
    fn edit<R>(&mut self, f: impl FnOnce(&mut Document) -> R) -> R {
        // 'nomodifiable' or the sandbox: `u_save` has refused (`E21`, `E48`), the change is made on a copy that goes.
        if !self.buf.opts.modifiable || self.scripts.sandbox > 0 {
            let t = self.buf.doc.text();
            return f(&mut Document::from_string(t.slice(0..t.len()).into_owned()));
        }
        // Every change is announced by a `u_save*` call (as in Neovim), which opens the undo step.
        debug_assert!(
            !self.buf.undo.synced,
            "an edit without u_save at {}",
            std::panic::Location::caller()
        );
        let before = self.buf.doc.text().clone();
        let cur0 = (self.win.line, self.win.col);
        let line_del = self.line_del.take();
        let splice_as = self.splice_as.take();
        let line_add = self.line_add.take();
        let r = f(&mut self.buf.doc);
        // `changed()`: the line operations reach the memline mirror, then the swap file is created at the first change.
        if self.swap_enabled && self.swap_batch == 0 {
            let id = self.buf.id;
            let after = self.buf.doc.text().clone();
            let edits = self.buf.doc.last_edits().to_vec();
            self.swap_memline_edit(id, &before, &after, &edits);
            self.swap_changed(id);
        }
        // `changed()`: a command that rewrites a line with the same text modifies the buffer too.
        self.buf.set_modified(true);
        self.buf.changedtick += u64::from(!mem::take(&mut self.tick_skip));
        if !self.buf.doc.text().is_empty() {
            self.buf.undo.empty = false;
        }
        // `ml_updatechunk`: a line added or deleted, or one that changed its length, starts the sizes of the lines.
        let after = self.buf.doc.text();
        if after.len() != before.len() || after.line_count() != before.line_count() {
            self.buf.chunks = true;
        }
        // (A splice that writes the text that was there leaves no edit, but the command did change the buffer: `.` repeats it.)
        self.changed = true;
        if let Some(e) = self.buf.doc.last_edits().last().copied() {
            (self.changed, self.change_off) = (true, Some(e.start));
            // `changed_common`: the windows keep what an edit does not touch.
            let first = self.buf.doc.last_edits()[0];
            let lnum = before.offset_to_line(first.start);
            // The column of the edit: only the start of its line is read (a line of megabytes is not copied and scanned for each key typed in it);
            // one more char past the edit shows where the cluster before it ends.
            let col = render::edit_col(&before, lnum, first.start);
            let xtra = self.buf.doc.text().line_count() as isize - before.line_count() as isize;
            let after = self.buf.doc.text().clone();
            // The first line below the lines the edit changed (`lnume` of `changed_lines`): a range that ends at the start of a line does not
            // reach it.
            let end = first.start + first.old_len;
            let end_line = before.offset_to_line(end);
            let lnume = if end > first.start
                && end_line < before.line_count()
                && end == before.line_to_offset(end_line)
            {
                end_line
            } else {
                end_line + 1
            };
            // Lines removed from the middle of a line (join, charwise delete) and not as whole lines.
            let joined = first.start != before.line_to_offset(lnum)
                || first.start + first.old_len
                    != (if lnume < before.line_count() {
                        before.line_to_offset(lnume)
                    } else {
                        before.len()
                    });
            // `del_bytes` with `fixpos`: the cursor is already left of the deleted text when the change is reported.
            let at_end = first.new_len == 0
                && xtra == 0
                && first.start + first.old_len == before.line_end(lnum);
            let bump = self.del_fixpos && at_end && self.win.col > 0 && self.win.line == lnum;
            self.win.col -= usize::from(bump);
            self.changed_common(lnum, lnume, col, xtra, joined, &after);
            self.cursormoved_changed(lnum, lnume, xtra);
            self.win.col += usize::from(bump);
            self.line_del_now = line_del;
            self.line_add_now = line_add;
            self.splice_as_now = splice_as;
            self.map_marks(&before);
            self.diff_changed(lnum as i64 + 1);
            // `changed_bytes` (an edit inside one line): the other diff windows ask `diff_lnum_win` for their line, which brings the
            // diffs up to date when an earlier change made them invalid. (The lines are only for the redraw, which rim does whole.)
            if xtra == 0 && lnume == lnum + 1 && self.win.opts.diff {
                let me = self.win.id;
                if let Some(w) = self
                    .win_list()
                    .into_iter()
                    .find(|&w| w != me && self.window_by_id(w).is_some_and(|x| x.opts.diff))
                {
                    self.diff_lnum_win(lnum as i64 + 1, w);
                }
            }
            self.line_del_now = None;
            self.line_add_now = None;
            self.splice_as_now = None;
            // `changed_common`: the folds of the windows that show the buffer are updated (after `mark_adjust`, which is where
            // Neovim's callers have called `foldMarkAdjust` by then).
            // Whole lines that come (`appended_lines_mark`, `open_line`, `do_put`) tell `foldUpdate` the new lines only. Insert
            // mode splits a line (`changed_lines(lnum, col, lnum + 1, 1)`: the line and the new one), which only the indent method sees.
            let ins = after.slice(first.start..first.start + first.new_len);
            let n = ins.matches('\n').count() as i64;
            let line_start = before.line_to_offset(lnum);
            // Lines taken away (`deleted_lines_mark`): the text edit is `\nX` from the end of a line, Neovim's call is for the lines X on
            // their own, one row below, and `foldUpdate` gets the line after them.
            let removed = before.slice(first.start..first.start + first.old_len);
            let at_line_end = |off: usize| {
                off >= before.len() || {
                    let r = before.offset_to_line(off);
                    off == before.line_end(r)
                }
            };
            let range = if let Some(row) = line_add
                .filter(|_| first.old_len == 0 && n > 0 && !matches!(self.mode, Mode::Insert))
            {
                Some((row as i64 + 1, row as i64 + n))
            } else if let Some((row, _)) = line_del.filter(|_| {
                first.new_len == 0 && first.old_len > 0 && !matches!(self.mode, Mode::Insert)
            }) {
                Some((row as i64 + 1, row as i64))
            } else if first.old_len > 0
                && first.new_len == 0
                && removed.starts_with('\n')
                && at_line_end(first.start + first.old_len)
                && !matches!(self.mode, Mode::Insert)
            {
                Some((lnum as i64 + 2, lnum as i64 + 1))
            } else if first.old_len > 0 || n == 0 || matches!(self.mode, Mode::Insert) {
                None
            } else if ins.starts_with('\n') && first.start == before.line_end(lnum) {
                Some((lnum as i64 + 2, lnum as i64 + 1 + n))
            } else if ins.ends_with('\n') && first.start == line_start {
                Some((lnum as i64 + 1, lnum as i64 + n))
            } else {
                None
            };
            let (top, bot) = range.unwrap_or((lnum as i64 + 1, lnume as i64 + xtra as i64));
            self.diffg.lines_follow = xtra != 0;
            self.fold_changed(top, bot);
            self.diffg.lines_follow = false;
            // `changed_lines`/`changed_bytes`: the change list follows each edit (only the first one of an undo step can start
            // a new entry), so a later edit of the same command does not take the place of an older entry.
            if !mem::take(&mut self.changes_manual) {
                let at = self.mark_at(e.start);
                self.add_change_at(at);
            }
            self.check_visual_pos();
            self.keep_cursor_byte(&before, cur0, first);
        }
        r
    }

    /// A lam and an alef next to each other are one cluster (`arabic_combine`), so an edit that makes or breaks such a pair moves the
    /// numbers of the clusters after it. Neovim's cursor is a byte (`mb_adjust_cursor` puts it on the start of the cluster it is in): in Normal
    /// mode the cursor of the edited line is found again from its byte.
    fn keep_cursor_byte(&mut self, before: &Text, cur0: Pos, e: piece_tree::Edit) {
        if !matches!(self.mode, Mode::Normal)
            || cur0.0 != self.win.line
            || e.old_len + e.new_len > 64
        {
            return;
        }
        let after = self.buf.doc.text();
        // Only the chars next to the edit can join or leave a pair.
        let near = |t: &Text, off: usize| {
            let (a, b) = (
                t.floor_char_boundary(off.saturating_sub(4)),
                t.floor_char_boundary((off + 4).min(t.len())),
            );
            t.slice(a..b)
                .chars()
                .any(|c| matches!(c, '\u{644}' | '\u{622}' | '\u{623}' | '\u{625}' | '\u{627}'))
        };
        if !near(before, e.start) && !near(after, e.start + e.new_len) {
            return;
        }
        let lnum = before.offset_to_line(e.start);
        if lnum != cur0.0
            || before.slice(e.start..e.start + e.old_len).contains('\n')
            || after.slice(e.start..e.start + e.new_len).contains('\n')
        {
            return;
        }
        let (old_line, line_start) = (before.line(lnum), before.line_to_offset(lnum));
        let b0 = graphemes::iter(&old_line)
            .take(cur0.1)
            .map(str::len)
            .sum::<usize>()
            + line_start;
        let b = if b0 <= e.start {
            b0
        } else if b0 < e.start + e.old_len {
            e.start
        } else {
            b0 + e.new_len - e.old_len
        };
        let col = graphemes::col_of(&after.line(lnum), b - line_start);
        self.win.col = col.min(self.line_chars(lnum).saturating_sub(1));
    }

    /// Moves every mark through the last `Document` call's edits, made to text `before`; the line
    /// indexes of `before` follow them, others are dropped.
    fn map_marks(&mut self, before: &Text) {
        self.ascii_head_follow(before, self.buf.doc.last_edits(), self.buf.doc.text());
        // `b_mod_set`: the buffer changed since the last redraw.
        self.ins_view.mod_set |= !self.buf.doc.last_edits().is_empty();
        let Buffer {
            doc,
            cols,
            syntax,
            redraw_log,
            ..
        } = &mut self.buf;
        let (edits, text) = (doc.last_edits(), doc.text());
        if !edits.is_empty() {
            redraw_log.push(redraw::change_of(edits, before, text));
        }
        if let Some(s) = syntax {
            s.edit(before, edits, text);
        }
        cols.get_mut()
            .retain_mut(|ix| ix.is_of(before) && ix.update(edits, text));
        self.signs_follow(before);
        self.adjust_marks(before);
        let edits = self.buf.doc.last_edits();
        let text = self.buf.doc.text();
        for m in &mut self.line_marks {
            m.map(edits, text);
        }
    }

    #[track_caller]
    fn edit_insert(&mut self, off: usize, s: &str) {
        self.edit(|d| d.insert(off, s));
    }

    #[track_caller]
    fn edit_delete(&mut self, range: Range<usize>) {
        self.edit(|d| d.delete(range));
    }

    /// Replaces `range` with `s` (no change when it already holds `s`).
    #[track_caller]
    fn edit_replace(&mut self, range: Range<usize>, s: &str) {
        self.edit(|d| d.splice(range, s));
    }

    /// Sets the Visual anchor at a position with no virtual offset.
    pub(super) fn set_anchor(&mut self, p: Pos) {
        self.anchor = p;
        self.anchor_add = 0;
    }

    /// A mark at a position with a virtual offset (its byte column, as `Mark` keeps it).
    fn mark_at_pos(&self, p: Pos, add: usize) -> buffers::Mark {
        let mut mk = self.mark_at(self.offset_of(p));
        mk.coladd = add;
        mk
    }

    /// `end_visual_mode`: leaves Visual mode where it is, keeping the area for `gv`, `'<` and `'>`.
    pub(super) fn end_visual_mode(&mut self) {
        let Mode::Visual(kind) = self.mode else {
            return;
        };
        self.sel_adj = false;
        let cur = (self.win.line, self.win.col);
        let (a, aa, b, ab) =
            if (self.anchor.0, self.anchor.1, self.anchor_add) <= (cur.0, cur.1, self.win.coladd) {
                (self.anchor, self.anchor_add, cur, self.win.coladd)
            } else {
                (cur, self.win.coladd, self.anchor, self.anchor_add)
            };
        let (lo, hi) = (self.mark_at_pos(a, aa), self.mark_at_pos(b, ab));
        self.buf.marks.insert('<', lo);
        self.buf.marks.insert('>', hi);
        self.buf.last_visual = Some((
            kind,
            self.mark_at_pos(self.anchor, self.anchor_add),
            self.mark_at_pos(cur, self.win.coladd),
        ));
        self.buf.visual_eval = None;
        self.vis_want = self.cursor_want();
        self.vis_saved = None;
        self.mode = Mode::Normal;
        // `end_visual_mode`: no virtual offset is left where the mode no longer allows one.
        if !self.virtual_active() {
            self.win.coladd = 0;
        }
    }

    /// `check_visual_pos`: the start of the Visual area stays in the text (`changed_common` calls it).
    pub(super) fn check_visual_pos(&mut self) {
        if matches!(self.mode, Mode::Visual(_)) {
            let last = self.line_count() - 1;
            if self.anchor.0 > last {
                self.anchor = (last, 0);
                self.anchor_add = 0;
            } else {
                let len = self.line_chars(self.anchor.0);
                if self.anchor.1 > len {
                    self.anchor.1 = len;
                    self.anchor_add = 0;
                }
            }
        }
    }

    /// Closes the undo group; a command that changed the text becomes the one `.` repeats.
    pub(super) fn end_command(&mut self) {
        self.fdc_sync();
        let changed = mem::take(&mut self.changed);
        let dot_set = mem::take(&mut self.dot_set);
        if changed && let Some(off) = self.change_off.take() {
            if !dot_set {
                self.put_off('.', off);
            }
            self.add_change();
        }
        let redo = mem::take(&mut self.redo_force);
        if (changed || redo)
            && !self.replaying
            && let Some((count, cmd, n)) = &self.rec_cmd
        {
            let (count, cmd, n) = (*count, cmd.clone(), *n);
            if let Some((vis, at)) = self.redo_vis.take() {
                let at = at.min(self.rec.len());
                let gv = self.rec[..at]
                    .windows(2)
                    .any(|w| w == [char_key('g'), char_key('v')]);
                if !self.vis_void && !gv {
                    // `atom_visual_end_suffix`: `.` replays the keys of the Visual session, the selection and the operator (64a301184e).
                    self.last_change = Some(LastChange {
                        vis: None,
                        count: None,
                        cmd: String::new(),
                        tail: self.rec.clone(),
                    });
                } else {
                    // An unreplayable session (or one with `gv`): `1v` selects an area of the size of the last one, then the operator.
                    let tail = self.rec[at..].to_vec();
                    self.last_change = Some(LastChange {
                        vis: Some(vis),
                        count: None,
                        cmd: String::new(),
                        tail,
                    });
                }
            } else {
                let tail = self.rec[n.min(self.rec.len())..].to_vec();
                self.last_change = Some(LastChange {
                    vis: None,
                    count,
                    cmd,
                    tail,
                });
            }
        }
    }

    /// `changed_common`'s change list part: the last entry follows `'.` (`b_last_change`); a change that starts an undo step
    /// and is on another line than the last entry, or 79 columns away from it, makes a new entry.
    pub(super) fn add_change(&mut self) {
        let Some(last) = self.buf.marks.get(&'.').copied() else {
            return;
        };
        self.add_change_at(last);
    }

    /// `changed_common` for a change at `last`.
    fn add_change_at(&mut self, last: buffers::Mark) {
        // `changed_common`: no change list entry under `:keepjumps`.
        if self.scripts.cmod_keepjumps {
            return;
        }
        let ch = &mut self.buf.changes;
        if self.buf.new_change || ch.is_empty() {
            let add = ch.last().is_none_or(|p| {
                p.line != last.line || p.col + 79 < last.col || last.col + 79 < p.col
            });
            if add {
                self.buf.new_change = false;
                if ch.len() == LIST_MAX {
                    ch.remove(0);
                    self.buf.changes_meta.remove(0);
                }
                ch.push(last);
                self.buf
                    .changes_meta
                    .push((undo::now(), Default::default()));
            }
        }
        if let Some(e) = ch.last_mut() {
            *e = last;
        }
        if let Some(m) = self.buf.changes_meta.last_mut() {
            *m = (undo::now(), Default::default());
        }
        self.buf.change_idx = ch.len();
    }

    /// `g;` (`back`) and `g,`: `n` entries through the change list.
    fn change_list(&mut self, back: bool, n: usize) {
        let (len, idx) = (self.buf.changes.len(), self.buf.change_idx);
        // `get_changelist`: out of the list it goes to the first or the last entry, and fails when it is there already.
        let to = (len > 0).then(|| {
            if back {
                (idx != 0).then(|| idx.saturating_sub(n))
            } else if idx + n >= len {
                (idx != len - 1).then_some(len - 1)
            } else {
                Some(idx + n)
            }
        });
        let Some(Some(to)) = to else {
            // `nv_pcmark`: each case has its message.
            return self.error(if len == 0 {
                "E664: Changelist is empty"
            } else if back {
                "E662: At start of changelist"
            } else {
                "E663: At end of changelist"
            });
        };
        self.buf.change_idx = to;
        if self.buf.changes[to].line >= self.line_count() {
            return self.error("E19: Mark has invalid line number");
        }
        let off = self.mark_offset(self.buf.changes[to]);
        (self.win.line, self.win.col) = self.pos_of(off);
        self.win.want_set = true;
    }

    /// `cleanup_jumplist`: an entry that has a later one on the same line of the same buffer goes; with `loadfiles` (all but ShaDa)
    /// and the index past the end, a last entry on the cursor line goes too (no phantom jump).
    pub(super) fn cleanup_jumplist(&mut self, loadfiles: bool) {
        // The phantom jump is compared with the current buffer (`curbuf`) and the cursor line of the window cleaned (`wp->w_cursor`), which
        // differ for a window other than the current one.
        if loadfiles {
            let unresolved: Vec<(usize, String)> = self
                .win
                .jumps
                .iter()
                .enumerate()
                .filter(|(_, j)| j.0 == 0 && j.1.line != usize::MAX)
                .filter_map(|(i, j)| j.3.clone().map(|f| (i, f)))
                .collect();
            for (i, fname) in unresolved {
                let expanded = if let Some(rest) = fname.strip_prefix("~/") {
                    match std::env::var("HOME").ok().filter(|h| !h.is_empty()) {
                        Some(h) => format!("{h}/{rest}"),
                        None => fname.clone(),
                    }
                } else {
                    fname.clone()
                };
                let full = script::full_name(&expanded, false);
                let path = std::path::PathBuf::from(&full);
                let id = if let Some(id) = self
                    .all_buffers()
                    .iter()
                    .find(|b| {
                        b.path
                            .as_deref()
                            .is_some_and(|bp| buffers::same_file(bp, &path))
                    })
                    .map(|b| b.id)
                {
                    id
                } else {
                    let id = self.buflist_add_path(path);
                    let short = buffers::shorten_fname(std::path::Path::new(&full));
                    self.set_sfname(id, &short);
                    self.au_buf_new(id, false);
                    id
                };
                if let Some(j) = self.win.jumps.get_mut(i) {
                    j.0 = id;
                    j.3 = None;
                }
            }
        }
        let (cur_buf, cur_line) = (self.actual_cur.map_or(self.buf.id, |c| c.1), self.win.line);
        let jumps = std::mem::take(&mut self.win.jumps);
        let adds = std::mem::take(&mut self.win.jump_add);
        let (len, mut idx) = (jumps.len(), self.win.jump_idx);
        let mut kept: Vec<(usize, buffers::Mark, i64, Option<String>)> = Vec::with_capacity(len);
        let mut kept_add: Vec<buffers::AdditionalData> = Vec::with_capacity(len);
        for from in 0..len {
            if idx == from {
                idx = kept.len();
            }
            let dup = jumps[from].0 != 0
                && jumps[from + 1..]
                    .iter()
                    .any(|j| j.0 == jumps[from].0 && j.1.line == jumps[from].1.line);
            if !dup {
                kept.push(jumps[from].clone());
                kept_add.push(adds.get(from).cloned().unwrap_or_default());
            }
        }
        if idx == len {
            idx = kept.len();
        }
        if loadfiles
            && idx == kept.len()
            && kept
                .last()
                .is_some_and(|l| l.0 == cur_buf && l.1.line == cur_line)
        {
            kept.pop();
            kept_add.pop();
            idx -= 1;
        }
        (self.win.jumps, self.win.jump_add, self.win.jump_idx) = (kept, kept_add, idx);
    }

    /// `Ctrl+O` (`back`) and `Ctrl+I`: `n` entries through the jump list (`get_jumplist`), switching buffer when
    /// the entry is in another one.
    fn jump_list(&mut self, back: bool, n: usize) {
        self.cleanup_jumplist(true);
        self.win
            .jumps
            .retain(|j| j.0 == self.buf.id || self.buffers.iter().any(|b| b.id == j.0));
        self.win.jump_idx = self.win.jump_idx.min(self.win.jumps.len());
        let mut count = if back { -(n as isize) } else { n as isize };
        let target = loop {
            let (len, idx) = (self.win.jumps.len() as isize, self.win.jump_idx as isize);
            if len == 0 || idx + count < 0 || idx + count >= len {
                self.beep_flush();
                return;
            }
            // The first `Ctrl+O` after a jump adds the cursor position to the list.
            if idx == len {
                self.push_jump();
                self.win.jump_idx = self.win.jumps.len() - 1;
                if self.win.jump_idx as isize + count < 0 {
                    self.beep_flush();
                    return;
                }
            }
            self.win.jump_idx = (self.win.jump_idx as isize + count) as usize;
            let (buf, mk, _, _fname) = self.win.jumps[self.win.jump_idx].clone();
            if buf == self.buf.id || self.buffers.iter().any(|b| b.id == buf) {
                break (buf, mk);
            }
            count += if count < 0 { -1 } else { 1 };
        };
        if target.0 != self.buf.id && !self.enter_buffer_msg(target.0, false) {
            return;
        }
        // `mark_check_line_bounds`: the line went with a delete of the last lines.
        if target.1.line >= self.line_count() {
            self.error("E19: Mark has invalid line number");
            return;
        }
        let off = self.mark_offset(target.1);
        let from = self.win.line;
        (self.win.line, self.win.col) = self.pos_of(off);
        self.win.want_set = true;
        // `nv_pcmark`: a typed `Ctrl+O` or `Ctrl+I` to another line opens the folds there.
        if self.win.line != from {
            self.fdo_open("mark");
        }
    }

    /// The jump list part of `setpcmark`: the cursor goes to the end of the list (the oldest entry goes when it is full).
    pub(super) fn push_jump(&mut self) {
        let (id, mk) = (self.buf.id, self.mark_at(self.offset()));
        let jumps = &mut self.win.jumps;
        jumps.push((id, mk, undo::now(), None));
        self.win.jump_add.push(Default::default());
        if jumps.len() > LIST_MAX {
            jumps.remove(0);
            self.win.jump_add.remove(0);
        }
        self.win.jump_idx = jumps.len();
    }

    /// The registers of operator `op` (`y`, `d`, `c`), then `TextYankPost`. `inclusive` is `oap->inclusive`: a Visual area is
    /// inclusive, also a linewise one, unless it ends past the end of a line (`v$`).
    fn store_reg(&mut self, text: String, kind: RegKind, op: char, inclusive: bool) {
        let name = self.cur_reg.take();
        if let Some(r) = self
            .regs
            .store(name, Reg { text, kind }, op == 'y', self.reg_one)
        {
            let visual = self.op_visual;
            // `op_yank` sets `'[`, `']` and its message before `TextYankPost`: the caller fires it (`yank_post_fire`).
            if op == 'y' {
                self.yank_post = Some((name, r, inclusive, visual));
            } else {
                // `set_clipboard` of `op_delete`.
                self.set_clipboard(name);
                self.textyankpost(op, name, r, inclusive, visual);
            }
        }
    }

    /// The `TextYankPost` of a yank that `store_reg` kept back.
    pub(super) fn yank_post_fire(&mut self) {
        if let Some((name, r, inclusive, visual)) = self.yank_post.take() {
            // `set_clipboard` of `op_yank`, after its message.
            self.set_clipboard(name);
            self.textyankpost('y', name, r, inclusive, visual);
        }
    }

    /// Returns false to quit.
    /// `set_vcount` without `set_prevcount`: `v:count` and `v:count1` are the count of the command being typed or run.
    fn set_vcount(&mut self, count: Option<usize>) {
        let n = count.map_or(0, |c| i64::try_from(c).unwrap_or(i64::MAX));
        let mut vars = self.vim_vars.borrow_mut();
        vars.insert("count".into(), script::Value::Int(n));
        vars.insert("count1".into(), script::Value::Int(n.max(1)));
    }

    /// `normal_prepare` before the first key of a Normal-mode command (Visual mode too) is taken from the typeahead (its mapping
    /// may read `v:count`): `set_vcount_ca` with no count, `v:prevcount` taking `v:count` (`set_prevcount`: no operator and no
    /// register pending, `self.pending` is empty).
    pub(super) fn vcount_prepare(&mut self) {
        if self.vcount_prepared
            || !self.pending.is_empty()
            || !matches!(self.mode, Mode::Normal | Mode::Visual(_))
        {
            return;
        }
        self.vcount_prepared = true;
        let old = self.vim_vars.borrow().get("count").cloned();
        if let Some(old) = old {
            self.vim_vars.borrow_mut().insert("prevcount".into(), old);
        }
        self.set_vcount(None);
    }

    /// After a key of Normal or Visual mode: the command ended (the next one prepares again), or `set_vcount_ca` of
    /// `normal_get_command_count` and of an operator or a register pending (`opcount` times the count typed after it).
    pub(super) fn vcount_after_key(&mut self) {
        if !matches!(self.mode, Mode::Normal | Mode::Visual(_)) {
            return;
        }
        if self.pending.is_empty() {
            self.vcount_prepared = false;
            return;
        }
        // (The count of what is pending is the one of the command it would make with any key that completes it.)
        let count =
            ["l", "w", "("]
                .iter()
                .find_map(|k| match parse(&format!("{}{k}", self.npending())) {
                    Parse::Cmd(c) => Some(c.count),
                    _ => None,
                });
        if let Some(c) = count {
            self.set_vcount(c);
        }
    }

    /// What a command asked of the terminal side (`:stop`, `Ctrl-Z`), once.
    pub fn take_host_request(&mut self) -> Option<HostRequest> {
        self.host_request.take()
    }

    /// Whether a command asked to quit.
    pub fn quitting(&self) -> bool {
        self.quit
    }

    /// The exit status of the process, as `exit()` gives it (the low byte).
    pub fn exit_status(&self) -> u8 {
        self.exit_value as u8
    }

    fn key_exec(&mut self, key: KeyEvent) -> bool {
        // `gotchars`: a typed mouse key is recorded like any other (the rest are in `key_inner`).
        if self.recording.is_some()
            && !self.swallow_key
            && self.macro_depth == 0
            && !self.replaying
            && !self.mapped_exec
            && mouse::is_mouse_key(key)
        {
            self.macro_keys.push(key);
        }
        // `nv_mouse`, `ins_mouse`...: a mouse key that reached a command acts where its event was.
        let one = self.insert_one.is_some();
        if self.mouse_key_exec(key) {
            // A mouse key may be the command of `CTRL-O` (`nv_mouse` with `restart_edit`).
            if one {
                self.insert_one_done();
            }
            return !self.quit;
        }
        self.atom_frame(|e| e.key_exec_frame(key))
    }

    fn key_exec_frame(&mut self, key: KeyEvent) -> bool {
        // `ex_intro` ends with `plain_vgetc`: the key is read and dropped.
        if mem::take(&mut self.intro_colon) {
            return true;
        }
        if self.msgs.hint {
            self.msgs.clear();
        }
        // Macros and `.` replay keys as typed, so they dismiss it too; `:g` and `:normal` have no screen.
        // A message taller than the screen row waits for a key (vim's hit-enter prompt); Enter, Space and Esc only dismiss it.
        if self.line_marks.is_empty() && self.pager_key(key) {
            return true;
        }
        // Keys of `:normal` do not answer a hit-enter prompt: it runs inside the command, without going back to `wait_return`. Nor do the
        // keys of `input()`: its line is typed below the messages (`getcmdline_prompt`).
        // `normal_check_stuff_buffer` ran when the message was written between keys: a key typed ahead finds the prompt the next frame
        // would draw.
        self.check_wait_return();
        // `wait_return`: Enter, Space, `q` and `Ctrl+C` dismiss the prompt; any other key goes back to the typeahead (in Insert mode
        // Esc still ends it, a count and an operator wait for their rest).
        let consumed = matches!(key.code, KeyCode::Enter | KeyCode::Char('q'))
            || matches!(key.code, KeyCode::Char(' ' | 'c'))
                && (key.code == KeyCode::Char('c'))
                    == key.modifiers.contains(KeyModifiers::CONTROL);
        if self.msgs.hit_enter
            && self.line_marks.is_empty()
            && self.ex_normal == 0
            && !self.headless
            && self.input_line.is_none()
        {
            // The prompt is there from the moment the message is given, drawn or not (`wait_return` reads the key from the typeahead).
            let (drawn, prompt) = (
                self.msgs.prompt,
                self.msgs.prompt || self.buf.opts.msg_hit_enter,
            );
            // `wait_return` with 'more': the keys that scroll back are ignored while the messages fit the screen, the ones that scroll on
            // once they fill it (`msg_scrolled > Rows - 2`), so that one `j` too many does not take them away.
            if drawn && self.buf.opts.more && self.mode == Mode::Normal {
                let scrolled = (self.msg_lines(self.msgs.text(), self.cols).len() + 1)
                    .saturating_sub(self.buf.opts.cmdheight);
                let ctrl = key.modifiers.contains(KeyModifiers::CONTROL);
                let back = matches!(
                    (key.code, ctrl),
                    (KeyCode::Char('b'), _)
                        | (KeyCode::Char('k' | 'u' | 'g'), false)
                        | (KeyCode::Up | KeyCode::PageUp, _)
                );
                let on = matches!(
                    (key.code, ctrl),
                    (KeyCode::Char('j' | 'd'), false)
                        | (KeyCode::Char('f'), _)
                        | (KeyCode::Down | KeyCode::PageDown, _)
                );
                if back || (on && scrolled + 2 > self.term_rows) {
                    return true;
                }
            }
            // `wait_return`: a command line started there is typed below the messages, which stay (`skip_redraw`); a search line with
            // 'incsearch' is typed there too, and the first redraw takes the messages away (`frame`).
            let line = &[':', '/', '?'][..];
            if self.mode == Mode::Normal && line.iter().any(|&c| key == KeyCode::Char(c).into()) {
                (self.msgs.hit_enter, self.msgs.pager, self.msgs.under) = (false, None, true);
                self.msgs.under_seq = self.msgs.seq;
            } else {
                self.msgs.clear();
                self.msgs.scrolled = false;
            }
            self.msgs.need_wait = false;
            // `wait_return`: the next error names its file and line again.
            self.scripts.reset_last_sourcing();
            if prompt && !drawn && matches!(self.mode, Mode::Normal) && consumed {
                // The key goes on as a no-op, as the Enter of a macro always did.
                self.swallow_key = true;
            } else if prompt && consumed {
                return true;
            }
        }
        // `normal_redraw_mode_message`: the mode message waited behind a message of a `Ctrl+O` command; a key ends the wait and the
        // redraw shows the mode.
        if self.msgs.mode_delay.is_some() && !self.msgs.hit_enter && self.msgs.pager.is_none() {
            self.msgs.clear();
        }
        // The ruler and the shown command are drawn again beside a message written after the redraw.
        self.msgs.eos = None;
        // `add_to_showcmd`/`clear_showcmd` write the shown command over what the message row holds.
        if self.mode == Mode::Normal
            && self.buf.opts.showcmd
            && self.buf.opts.showcmdloc == "last"
            && self.scripts.msg_silent == 0
            && self.ex_normal == 0
        {
            self.msgs.sc_over = Some(self.msgs.seq);
        }
        // `nv_mousescroll`: a wheel key is a command of its own.
        if let KeyCode::Function(n @ parse::WHEEL_KEY..=251) = key.code
            && !(self.insert_pending.is_some() && matches!(self.mode, Mode::Insert))
        {
            // A command waiting for its argument (`i`, `z`, `"`) takes the key as it: nothing it knows, so it fails.
            if self.pending.chars().any(|c| !c.is_ascii_digit()) {
                self.pending.clear();
                self.win.want_set = true;
                self.beep_flush();
                return true;
            }
            self.pending.clear();
            self.wheel_key(n - parse::WHEEL_KEY);
            return true;
        }
        // `insert_check`: before a key Insert mode makes the top line and the cursor cell valid (not while a count repeats the text).
        if matches!(self.mode, Mode::Insert) && self.insert_repeat.0 <= 1 {
            self.update_topline();
            self.validate_cursor();
        }
        self.key_typed = !self.replaying && self.macro_depth == 0 && !self.mapped_exec;
        // `gotchars`: a typed key starts another "mapping" for the search history.
        if self.key_typed {
            self.maptick += 1;
        }
        self.may_sync_undo();
        let win_before = self.win.id;
        let one_was = self.insert_one.is_some();
        let before = mem::discriminant(&self.mode);
        let was_expr = matches!(self.mode, Mode::Expr(_));
        let in_visual = matches!(self.mode, Mode::Visual(_));
        // `nv_visual` stopping Visual mode (`end_visual_mode`) leaves the column wanted alone.
        // (A count before the key does not make it another command: `1v` toggles too.)
        let toggle_off = in_visual
            && self.pending.bytes().all(|b| b.is_ascii_digit())
            && matches!(normal_char(key), Some('v' | 'V' | '\x16'));
        // 'cmdheight' 0: a message of this key goes below a blank row (`msg_start` scrolls once, then starts a line).
        // 'cmdheight' 0: a message over the windows that asks for no key (`msg_scrolled`) goes at the next `update_screen`, which a change
        // of the text asks for (`must_redraw`).
        let ch0_msg =
            (self.buf.opts.cmdheight == 0 && !self.msgs.hit_enter && !self.msgs.text().is_empty())
                .then_some((self.msgs.seq, self.buf.changedtick));
        self.msgs.head = (self.buf.opts.cmdheight == 0).then(String::new);
        // (Under `:normal` the command line it runs in scrolled already: `msg_start` scrolls no row in.)
        self.msgs.key_head = self.buf.opts.cmdheight == 0 && !self.ex_normal_busy();
        let more = self.key_inner(key);
        if let Some((seq, tick)) = ch0_msg
            && self.msgs.seq == seq
            && self.buf.changedtick != tick
            && !self.msgs.hit_enter
        {
            self.msgs.clear();
        }
        // `normal_redraw`: the buffer was used when a Normal mode command ended.
        // Neovim reads the clock at every pass of its Normal mode loop (once per key too), which this is; 23 ns against about 1 us
        // for a key (docs/guides/benchmarks.md, `key_clock_cost`)
        if matches!(self.mode, Mode::Normal) {
            self.buf.last_used = undo::now();
        }
        // `nv_esc` and the operators: leaving Visual mode takes the column wanted from the cursor again.
        if in_visual && !toggle_off && !matches!(self.mode, Mode::Visual(_)) {
            self.win.want_set = true;
        }
        // The message row now shows the mode or the command line. Back in Insert after a `Ctrl+O` command the message stays, under
        // `normal_redraw_mode_message`.
        let restarted = one_was && self.insert_one.is_none() && matches!(self.mode, Mode::Insert);
        if !was_expr
            && !restarted
            && before != mem::discriminant(&self.mode)
            && matches!(
                self.mode,
                Mode::Insert | Mode::Visual(_) | Mode::Command(_) | Mode::Search(_) | Mode::Expr(_)
            )
            && !self.msgs.under
        {
            // `showmode` writes the last row only (`msg_pos_mode`): rows `command_height` cleared stay so; a command line fills them.
            let plain = self.msgs.area_plain && matches!(self.mode, Mode::Insert | Mode::Visual(_));
            self.msgs.clear();
            self.msgs.area_plain = plain;
        }
        // The command line typed below the messages ended: the redraw takes them away, unless it wrote something (another prompt).
        if self.msgs.under
            && !matches!(
                self.mode,
                Mode::Command(_) | Mode::Search(_) | Mode::Expr(_)
            )
        {
            if std::mem::take(&mut self.msgs.more_colon) {
                // `:` at `-- More --` waits in the typeahead: its command line is typed below the message (just ended).
            } else {
                self.msgs.under = false;
                if self.msgs.seq == self.msgs.under_seq
                    || !self.msgs.hit_enter && self.msgs.wait != Some(self.msgs.seq)
                {
                    self.msgs.clear();
                    self.msgs.scrolled = false;
                    self.cmdline_left = None;
                }
            }
        }
        // `winheight` and `winwidth`: whatever entered the window (`Ctrl+W`, `:b`, `:q`, a command line).
        if self.win.id != win_before {
            self.enforce_win_size();
        }
        more
    }

    fn key_inner(&mut self, key: KeyEvent) -> bool {
        if self.swap_enabled {
            let bytes = match key.code {
                KeyCode::Char(c) => c.len_utf8(),
                _ => 1,
            };
            self.swap_key_count(bytes);
        }
        // An open pop-up menu takes the keys.
        if self.popup.is_some() && self.popup_key(key) {
            return !self.quit;
        }
        // `normal_check` before the first key of a Normal mode command (`CursorMoved`, `TextChanged`...).
        self.normal_check_au(false);
        // A `Ctrl+O` command in progress (not the `Ctrl+O` key itself).
        let one = self.insert_one.is_some();
        if self.paste_key(key) {
            return !self.quit;
        }
        // The key of a hit-enter prompt that was never drawn (`wait_return` reads it with recording off): it is not recorded,
        // and it does not end the recording.
        if let Some(r) = self.recording.filter(|_| !self.swallow_key) {
            // `q` ends the recording wherever it comes from (a `:normal`, a macro, a mapping: `nv_record` is a command); what is recorded is what was typed.
            // (`nv_record` is a command of Visual mode too: `checkclearop` only wants no operator.)
            if !self.replaying
                && (self.mode == Mode::Normal
                    || matches!(self.mode, Mode::Visual(_)) && !self.select)
                && self.pending.is_empty()
                && key == KeyCode::Char('q').into()
            {
                let keys = mem::take(&mut self.macro_keys);
                let text = parse::macro_text(self.expand_pastes(keys));
                // `do_record`: `RecordingLeave` while `reg_recording()` still names the register, before it is set.
                if self.au.has_event(script::auevents::EVENT_RECORDINGLEAVE) {
                    let items = vec![
                        ("regcontents", script::Value::Str(text.as_str().into())),
                        ("regname", script::Value::Str(r.to_string().as_str().into())),
                    ];
                    self.with_v_event(items, |e| {
                        let id = e.buf.id;
                        e.apply_autocmds(
                            script::auevents::EVENT_RECORDINGLEAVE,
                            None,
                            None,
                            false,
                            Some(id),
                        );
                    });
                }
                self.last_recorded = Some(r);
                self.recording = None;
                // `do_record` with 'cmdheight' above 0: `msg("", 0)`, a line break below what was shown (`:redir` gets it).
                if self.buf.opts.cmdheight > 0 {
                    self.capture_msg("", false);
                    if self.scripts.msg_silent == 0 {
                        // A message taller than 'cmdheight' scrolled (`need_wait_return`): it stays for the hit-enter prompt of `msg_end`.
                        if self.msg_lines(self.msgs.text(), self.cols).len()
                            > self.buf.opts.cmdheight
                        {
                        } else if self.msgs.scroll && self.msgs.new_row() {
                            let keep = self.buf.opts.msg_history;
                            self.msgs.append(messages::Level::Info, "\n", keep);
                            (self.msgs.didout, self.msgs.below, self.msgs.open_row) =
                                (false, false, true);
                        } else {
                            self.msgs.clear();
                        }
                    }
                }
                self.regs.set_macro(r, text);
                return !self.quit;
            }
            if self.macro_depth == 0 && !self.replaying && !self.mapped_exec {
                self.macro_keys.push(key);
            }
        }
        if !self.replaying {
            if self.mode == Mode::Normal && self.pending.is_empty() {
                self.rec.clear();
                self.vis_void = false;
            }
            if matches!(self.mode, Mode::Normal | Mode::Insert | Mode::Visual(_)) {
                self.rec.push(key);
            }
        }
        if self.cmdwin_key(key) {
            return !self.quit;
        }
        // `nv_down`: Enter in the quickfix window views the result under the cursor.
        if self.mode == Mode::Normal
            && key == KeyEvent::from(KeyCode::Enter)
            && self.buf.opts.bt_quickfix()
            && self.pending.bytes().all(|b| b.is_ascii_digit())
        {
            self.pending.clear();
            self.qf_view_result(false);
            return !self.quit;
        }
        // `normal_check`, `edit`: the column wanted is taken from the cursor before each command, in the mode it runs in.
        // Insert mode takes it when a key needs it (`move_vertical`), as `update_curswant` is only called when `w_curswant` is used:
        // it reads the line up to the cursor, which typing in a long line must not do at every key.
        // A `:` does not: the command line runs with the column the last command left, which `beginline` of an ex command reads.
        let colon = key == KeyEvent::from(KeyCode::Char(':')) && self.pending.is_empty();
        if matches!(self.mode, Mode::Normal | Mode::Visual(_)) && !colon {
            // `exec_normal`: `:normal` and `feedkeys()` run `update_topline_cursor` before each command.
            if self.exec_normal > 0 && self.pending.is_empty() {
                self.update_topline_cursor();
            } else {
                self.update_curswant();
            }
        }
        let was_visual = matches!(self.mode, Mode::Visual(_));
        // `normal_cmd`: `finish_op` when an operator waits for this key; `nv_optrans` makes `x`, `X`, `D`, `C`, `s` and `S` an
        // operator and a motion.
        if self.mode == Mode::Normal {
            let optrans = parse::only_prefix(&self.pending)
                && matches!(key.code, KeyCode::Char('x' | 'X' | 'D' | 'C' | 's' | 'S'))
                && key.modifiers.is_empty();
            self.finish_op = optrans || parse::op_pending(&self.npending());
            self.may_trigger_modechanged();
            // `nv_optrans` stuffs `dl`, `dh`, `d$`, `c$`, `cl` or `cc`: `nv_operator` sets `v:operator`.
            if optrans && let KeyCode::Char(c) = key.code {
                self.set_op_var(if matches!(c, 'x' | 'X' | 'D') {
                    'd'
                } else {
                    'c'
                });
            }
        }
        let op_before = self.mode == Mode::Normal && parse::op_pending(&self.npending());
        let key = if matches!(self.mode, Mode::Normal | Mode::Visual(_)) && self.pending.is_empty()
        {
            self.keymodel(key)
        } else {
            key
        };
        match self.mode {
            Mode::Normal => {
                self.normal_key(key);
                // `nv_operator`: the key made an operator wait for its motion.
                if !op_before && self.mode == Mode::Normal && parse::op_pending(&self.npending()) {
                    let p = self.npending();
                    if let Parse::Cmd(c) = parse(&format!("{p}_"))
                        && let Some(op) = c.op
                    {
                        self.set_op_var(op);
                    }
                }
            }
            Mode::Insert => self.insert_key(key),
            Mode::Visual(kind) => self.visual_key(key, kind),
            Mode::Command(_) | Mode::Search(_) | Mode::Expr(_) => {
                // 'rightleftcmd' `search`: Left and Right of the `/` line move the other way, when typed.
                let key = if self.rl_search_line()
                    && self.key_typed
                    && matches!(key.code, KeyCode::Left | KeyCode::Right)
                {
                    Self::rl_invert(key)
                } else {
                    key
                };
                self.line_key(key)
            }
            Mode::Confirm => self.confirm_key(key),
        }
        // `'<` and `'>` are set when Visual mode ends (`end_visual_mode`): while it goes on they are what they were.
        if matches!(self.mode, Mode::Visual(_)) {
            if let Some((lo, hi, last)) = self.vis_saved {
                self.buf.last_visual = last;
                for (m, mk) in [('<', lo), ('>', hi)] {
                    match mk {
                        Some(mk) => self.buf.marks.insert(m, mk),
                        None => self.buf.marks.remove(&m),
                    };
                }
            } else if !was_visual && self.vis_saved.is_none() {
                self.vis_saved = Some((
                    self.buf.marks.get(&'<').copied(),
                    self.buf.marks.get(&'>').copied(),
                    self.buf.last_visual,
                ));
            }
        } else {
            self.vis_saved = None;
            // `end_visual_mode` sets `b_visual_mode_eval` for `visualmode()`.
            self.buf.visual_mode_cleared &= !was_visual;
        }
        // `normal_end`: the command is done.
        if matches!(self.mode, Mode::Normal | Mode::Visual(_)) && self.pending.is_empty() {
            self.finish_op = false;
            self.may_trigger_modechanged();
        }
        // `normal_end` after a command and the loop of `edit` before each key: the bound windows follow.
        if matches!(self.mode, Mode::Normal | Mode::Visual(_) | Mode::Insert)
            && self.pending.is_empty()
        {
            self.check_binds();
        }
        if one {
            self.insert_one_done();
        }
        // `normal_cmd` and `insert_handle_key_post`: a key typed may give `CursorHold` again, a command that reads more keys not.
        self.au.did_cursorhold = !self.pending.is_empty();
        !self.quit
    }

    /// Back to Insert mode after a `CTRL-O` command is done (`edit()` runs again, `restart_edit`).
    pub(super) fn insert_one_done(&mut self) {
        if self.mode == Mode::Normal
            && self.pending.is_empty()
            && let Some(before) = self.insert_one.take()
        {
            // Back to Insert after `Ctrl+O` (`edit`, restart_edit): the cursor goes past the end of its line when the
            // command started there and ends on the last char of it, or when the column wanted is beyond the cursor.
            self.insert_enter_au();
            self.mode = Mode::Insert;
            self.may_trigger_modechanged();
            // `edit()` after `restart_edit`: `showmode` waits behind a message, which the row shows without the ruler
            // (`normal_need_redraw_mode_message`); with 'cmdheight' 0 there is no mode to show.
            if self.buf.opts.cmdheight > 0 {
                self.msgs.delay_mode();
            }
            // `edit()` runs again (`arrow_used`): the next change saves its line and starts what `.` repeats (`stop_arrow`), nothing
            // typed leaves the insertion before `Ctrl+O` as the change.
            self.arrow_used = true;
            self.arrow_jump = true;
            // `edit()`: `Insstart` is the cursor (before it goes past the end), and `Insstart_orig` follows it.
            self.set_ins_start(Some((self.win.line, self.win.col)));
            self.ins_start_textlen = self.str_cells(&self.buf.doc.text().line(self.win.line), 0);
            self.ins_start_blank_vcol = usize::MAX;
            (self.ins_start_orig, self.update_orig) = (None, true);
            self.update_curswant();
            let (line, last) = (
                self.win.line,
                self.line_chars(self.win.line).saturating_sub(1),
            );
            let at_eol = mem::take(&mut self.ins_at_eol);
            if ((at_eol && line == before.0) || self.win.want_col > self.cursor_vcols().2)
                && self.win.col == last
                && self.line_chars(line) > 0
            {
                self.win.col += 1;
            }
        }
    }

    /// `normal_handle_special_visual_command` and the start of `normal_execute` with 'keymodel': `stopsel` ends Visual mode before an unshifted
    /// cursor key, `startsel` starts it for a shifted one, and a shifted key moves as the unshifted one.
    fn keymodel(&mut self, key: KeyEvent) -> KeyEvent {
        let km = self.buf.opts.keymodel.clone();
        let (startsel, stopsel) = (km.contains("startsel"), km.contains("stopsel"));
        if !startsel && !stopsel {
            return key;
        }
        let (shift, ctrl) = (
            key.modifiers.contains(KeyModifiers::SHIFT),
            key.modifiers.contains(KeyModifiers::CONTROL),
        );
        let arrow = matches!(
            key.code,
            KeyCode::Left
                | KeyCode::Right
                | KeyCode::Up
                | KeyCode::Down
                | KeyCode::Home
                | KeyCode::End
        );
        let page = matches!(key.code, KeyCode::PageUp | KeyCode::PageDown);
        // `NV_SS`: the shifted Left, Right, Up, Down, Home and End (`K_S_LEFT`...). `NV_SSS`: `Ctrl+Shift` of Left, Right, Home and End and
        // Shift PageUp and PageDown, which start a selection by the shift modifier. `NV_STS`: the keys that stop one without it.
        let ss = arrow && shift && !ctrl;
        let sss = shift
            && ((arrow
                && ctrl
                && matches!(
                    key.code,
                    KeyCode::Left | KeyCode::Right | KeyCode::Home | KeyCode::End
                ))
                || page);
        let ctrl_page = ctrl && !shift && matches!(key.code, KeyCode::Char('b' | 'f' | 'n' | 'p'));
        let sts = !shift && (arrow || page || ctrl_page);
        let visual = matches!(self.mode, Mode::Visual(_));
        if stopsel && visual && sts {
            self.end_visual_mode();
        }
        if startsel && (ss || sss) {
            if !matches!(self.mode, Mode::Visual(_)) {
                // `start_selection`: Select mode when 'selectmode' has `key` and the key was typed.
                self.select =
                    self.key_typed && self.buf.opts.selectmode.split(',').any(|m| m == "key");
                // (The marks and the area `gv` has are kept as they are while Visual mode goes on: taken before the key moves the cursor.)
                self.vis_saved = Some((
                    self.buf.marks.get(&'<').copied(),
                    self.buf.marks.get(&'>').copied(),
                    self.buf.last_visual,
                ));
                self.set_anchor((self.win.line, self.win.col));
                self.anchor_add = self.win.coladd;
                self.mode = Mode::Visual(VKind::Char);
                self.fold_adjust_visual();
            }
            let mut mods = key.modifiers;
            mods.remove(KeyModifiers::SHIFT);
            return KeyEvent::new(key.code, mods);
        }
        key
    }

    /// What `normal_execute`, `nv_ctrlg`, `nv_ctrlh` and `nv_ctrlo` do for a key in Visual mode that is special to Select mode. False for any
    /// other key.
    fn select_key(&mut self, key: KeyEvent, kind: VKind) -> bool {
        // `Visual.select`: Select mode input makes the session unreplayable.
        if self.select {
            self.vis_void = true;
        }
        let plain = key.modifiers.difference(KeyModifiers::SHIFT).is_empty();
        // `normal_execute`: `old_col` is `w_curswant` when the command begins.
        self.old_col = self.cursor_want();
        let ctrl =
            |c: char| key.code == KeyCode::Char(c) && key.modifiers.contains(KeyModifiers::CONTROL);
        // `CTRL-G` toggles between Visual and Select mode (`nv_ctrlg`).
        if ctrl('g') || (key.code == KeyCode::Char('\x07') && plain) {
            self.select = !self.select;
            self.may_trigger_modechanged();
            return true;
        }
        // Delete is `x` in Visual mode too (`nv_abbrev`).
        if key.code == KeyCode::Delete && plain {
            self.visual_op('x', kind, 1);
            return true;
        }
        if !self.select {
            return false;
        }
        // `CTRL-O`: Visual mode for one command (`nv_ctrlo`).
        if ctrl('o') || (key.code == KeyCode::Char('\x0f') && plain) {
            self.select = false;
            // (`ModeChanged` comes before `restart_VIsual_select` is set: `s:v`; the main loop tells `v:vs` when the command is done.)
            self.may_trigger_modechanged();
            self.restart_select = 2;
            return true;
        }
        // Backspace and `CTRL-H` are `x` (`nv_ctrlh`).
        if matches!(key.code, KeyCode::Backspace)
            || ctrl('h')
            || (key.code == KeyCode::Char('\x08') && plain)
        {
            self.visual_op('x', kind, 1);
            return true;
        }
        // Typed text replaces the area: a fake `c` (`d` when Insert mode restarts by itself) and the char typed again in Insert mode.
        let typed = match key.code {
            // (An Alt char is typed text too: `vim_isprintc` looks at the char, `ins_char_typebuf` passes the modifier on.)
            KeyCode::Char(c)
                if key
                    .modifiers
                    .difference(KeyModifiers::SHIFT | KeyModifiers::ALT)
                    .is_empty()
                    && !c.is_control() =>
            {
                true
            }
            KeyCode::Enter => plain,
            _ => false,
        };
        if typed {
            let restart = self.insert_one.is_some();
            self.visual_op(if restart { 'd' } else { 'c' }, kind, 1);
            self.ins_char_typebuf(key);
            return true;
        }
        false
    }

    fn finish(&mut self) {
        // `normal_finish_command`: Select mode comes back after the one command `CTRL-O` asked for in Visual mode.
        if self.pending.is_empty() {
            // (`may_trigger_modechanged` comes first there: the mode is told before Select mode is back.)
            self.may_trigger_modechanged();
            if self.restart_select == 1 {
                if matches!(self.mode, Mode::Visual(_)) {
                    self.select = true;
                    self.may_trigger_modechanged();
                }
                self.restart_select = 0;
            }
            if self.restart_select == 2 {
                self.restart_select = 1;
            }
        }
        if !matches!(self.mode, Mode::Visual(_)) {
            self.select = false;
            self.restart_select = 0;
        }
        // A confirm session is one command (one undo step) across its keys.
        if !matches!(self.mode, Mode::Insert | Mode::Confirm) {
            self.end_command();
            self.cur_reg = None;
        }
        // `normal_check_folds` runs when Neovim waits for a key, not between the commands of `:normal` (`exec_normal`): a closed fold is in
        // the Visual area completely.
        if self.exec_normal == 0 {
            self.fold_adjust_visual();
            // When 'foldclose' is set, 'foldlevel' is applied to the folds that do not hold the cursor; when 'foldopen' is "all", the
            // folds under the cursor open.
            if self.has_any_folding() {
                self.fold_check_close();
                if self.fdo_all() {
                    self.fold_open_cursor();
                }
            }
        }
        if matches!(self.mode, Mode::Normal | Mode::Visual(_)) && self.pending.is_empty() {
            // `normal_end`: check if the cursor moved since the context mark was set.
            self.checkpcmark();
            self.mb_check_adjust_col();
            // After `Ctrl+O` Insert resumes at the cursor the command left, past the end of its line too.
            if !std::mem::take(&mut self.keep_cursor_col) && self.insert_one.is_none() {
                self.clamp_normal();
            }
        }
    }

    /// `nv_normal` for `CTRL-\`: the key after it, `CTRL-N` or `CTRL-G`, ends Visual mode and what is pending; any other one is a beep.
    /// True when the key was part of it.
    fn ctrl_bsl_key(&mut self, key: KeyEvent) -> bool {
        if self.pending == "\x1c" {
            self.pending.clear();
            if matches!(normal_char(key), Some('\x0e' | '\x07')) {
                self.mode = Mode::Normal;
            } else {
                self.beep_flush();
            }
            return true;
        }
        if self.pending.is_empty() && normal_char(key) == Some('\x1c') {
            self.pending.push('\x1c');
            return true;
        }
        false
    }

    /// The command line of `/` and `?` is drawn from the right: a 'rightleft' window and `'rightleftcmd'` `search`.
    pub(super) fn rl_search_line(&self) -> bool {
        matches!(self.mode, Mode::Search(_))
            && self.win.opts.rightleft
            && self.win.opts.rightleftcmd == "search"
    }

    /// `normal_invert_horizontal`: with 'rightleft' the keys that move or shift one way do the other, when they were typed.
    fn rl_invert(key: KeyEvent) -> KeyEvent {
        let code = match key.code {
            KeyCode::Char('h') => KeyCode::Char('l'),
            KeyCode::Char('l') => KeyCode::Char('h'),
            KeyCode::Char('<') => KeyCode::Char('>'),
            KeyCode::Char('>') => KeyCode::Char('<'),
            KeyCode::Left => KeyCode::Right,
            KeyCode::Right => KeyCode::Left,
            c => c,
        };
        KeyEvent { code, ..key }
    }

    /// Whether the next key of a Normal mode command is the command itself (not the argument of `f`, `r`, `"`...; after a count, a register or
    /// an operator it is).
    fn rl_command_position(&self) -> bool {
        let s = parse::strip_counts(&self.pending);
        let mut t = s.as_str();
        while let Some(r) = t.strip_prefix('"') {
            t = r
                .get(r.chars().next().map_or(0, char::len_utf8)..)
                .unwrap_or("");
        }
        let t = t.trim_end_matches(['v', 'V', '\x16']);
        matches!(
            t,
            "" | "d"
                | "c"
                | "y"
                | "<"
                | ">"
                | "!"
                | "="
                | "gu"
                | "gU"
                | "g~"
                | "gq"
                | "gw"
                | "g?"
                | "g@"
                | "zf"
        )
    }

    /// `normal_execute`: a command (also one of `:normal`, a mapping or a macro) starts with `msg_didout = false` and `msg_col = 0`:
    /// a message of the command does not scroll the screen up.
    fn normal_execute_msg(&mut self) {
        self.msgs.didout = false;
        self.msgs.silent_col = 0;
    }

    fn normal_key(&mut self, key: KeyEvent) {
        if self.pending.is_empty() {
            self.normal_execute_msg();
        }
        let key = if self.win.opts.rightleft && self.key_typed && self.rl_command_position() {
            Self::rl_invert(key)
        } else {
            key
        };
        if key.code == KeyCode::Escape {
            // `nv_esc`: Esc with nothing to cancel beeps.
            if self.pending.is_empty() {
                self.vim_beep("esc");
            }
            self.pending.clear();
            return;
        }
        if self.ctrl_bsl_key(key) {
            return;
        }
        // `nv_esc` with `CTRL-C`: with nothing to cancel it says how to leave, then beeps like Esc does.
        if key.code == KeyCode::Char('c') && key.modifiers.contains(KeyModifiers::CONTROL) {
            let no_reason = self.pending.is_empty();
            if no_reason && self.insert_one.is_none() {
                let changed = self.buf.modified || self.other_buffers_modified();
                self.info(if changed {
                    "Type  :qa!  and press <Enter> to abandon all changes and exit Nvim"
                } else {
                    "Type  :qa  and press <Enter> to exit Nvim"
                });
            }
            self.pending.clear();
            if no_reason {
                self.vim_beep("esc");
            }
            return;
        }
        // `r<CR>` replaces the chars by a line break.
        // `z<CR>` is a command too (`nv_zet`).
        let enter_after_r = key.code == KeyCode::Enter && self.pending.ends_with(['r', 'z']);
        // A key that answered a hit-enter prompt that was never drawn (see `key`) does nothing more.
        if mem::take(&mut self.swallow_key) {
            return;
        }
        let Some(c) = normal_char(key).or(enter_after_r.then_some('\r')) else {
            return;
        };
        self.arrow_key = matches!(key.code, KeyCode::Left | KeyCode::Right);
        if self.pending.is_empty() {
            self.old_col = self.win.want_col;
            // A command starts with the cursor on a char (`:>` can leave it past the end, where `col()` still shows it);
            // a Visual command may start past the end of a line (`coladvance` with `one_more`).
            if !matches!(self.mode, Mode::Visual(_)) {
                self.clamp_normal();
            }
        }
        let c = if key.code == KeyCode::End && self.pending.ends_with('g') {
            parse::G_END_MARK
        } else {
            c
        };
        // `"=`: the expression is typed now, the command that uses its value follows.
        if c == '=' && parse::reg_pending(&self.pending) {
            return self.start_expr(cmdline::ExprFrom::Normal(None));
        }
        // `nv_at`: `@=` reads the expression first (`get_expr_register`).
        if c == '=' && mem::replace(&mut self.at_expr, 0) != 2 && {
            let mut p = self.pending.clone();
            p.push('=');
            matches!(parse(&p), Parse::Cmd(cmd) if cmd.key == '@' && cmd.arg == Some('='))
        } {
            self.at_expr = 1;
            return self.start_expr(cmdline::ExprFrom::Normal(None));
        }
        self.pending.push(c);
        let mut parsed = parse(&self.npending());
        // `normal_get_additional_char`: the char of `r`, `f`, `F`, `t` and `T` takes the composing chars that wait in the typeahead (the alef
        // after the lam that a keymap gave).
        while let Parse::Cmd(cmd) = &parsed
            && let (Some(a), true) = (cmd.arg, matches!(cmd.key, 'f' | 'F' | 't' | 'T' | 'r'))
            && let Some(getchar::TKey {
                ev:
                    Some(KeyEvent {
                        code: KeyCode::Char(next),
                        modifiers,
                        ..
                    }),
                ..
            }) = self.tb.front()
            && !modifiers.contains(KeyModifiers::CONTROL)
            && graphemes::iter(
                &std::iter::once(a)
                    .chain(cmd.tail.chars().iter().copied())
                    .chain(std::iter::once(*next))
                    .collect::<String>(),
            )
            .count()
                == 1
        {
            let next = *next;
            self.tb.pop_front();
            self.pending.push(next);
            parsed = parse(&self.npending());
        }
        if parsed == Parse::Incomplete {
            // `nv_zet` for `zf`: the operator is checked and 'foldenable' set when it starts, not when its motion is done.
            if strip_counts(&self.pending).ends_with("zf")
                && strip_counts(&self.pending).trim_start_matches('"').len() <= 3
            {
                if self.fold_manual_allowed(true) {
                    // `set_option_value` only when 'foldenable' changes (end of `nv_zet`).
                    self.zet_set_foldenable(true);
                } else {
                    self.pending.clear();
                    self.beep_flush();
                }
            }
            return;
        }
        let pending = mem::take(&mut self.pending);
        if let Parse::Cmd(cmd) = parsed {
            // A change an Ex command made earlier in this line (`:put | call feedkeys("gg")`) is not a change of this command:
            // Neovim's redo buffer only holds Normal-mode commands.
            if self.changed && !self.replaying && self.insert_one.is_none() {
                self.rec_cmd = None;
                self.end_command();
            }
            if !self.replaying {
                // (The redo buffer holds the operator `g~` of a 'tildeop' `~`: `.` does it again without 'tildeop'.)
                let redo = if self.buf.opts.tildeop && self.mode == Mode::Normal {
                    parse::tilde_op(&pending)
                } else {
                    std::borrow::Cow::Borrowed(pending.as_str())
                };
                self.rec_cmd = Some((cmd.count, strip_counts(&redo), pending.chars().count()));
                self.redo_vis = None;
            }
            self.cur_reg = cmd.reg;
            self.set_vcount(cmd.count);
            self.normal(cmd);
        } else {
            // `nv_error`: not a command.
            self.beep_flush();
        }
        self.finish();
    }

    /// `beep_flush`: a command failed; unless errors are silenced, what is left to type in `:normal`, a macro or `.` is dropped.
    pub(super) fn beep_flush(&mut self) {
        if self.scripts.emsg_silent == 0 {
            self.flush_typeahead = true;
            self.vim_beep("error");
        }
    }

    /// `vim_beep(val)`: the bell (or the flash with 'visualbell') unless 'belloff' has `val` or `all`; no more than three in half a second.
    // shortcut: only the `error` and `showmatch` beeps are given (the other `kOptBoFlag*` places of Neovim are not ported), upgrade with them
    pub(super) fn vim_beep(&mut self, val: &str) {
        self.called_vim_beep = true;
        if self.scripts.emsg_silent != 0 || self.scripts.in_assert_fails {
            return;
        }
        if !self
            .buf
            .opts
            .belloff
            .split(',')
            .any(|f| f == "all" || f == val)
        {
            self.ring_bell();
        }
        // 'debug' `beep`: a message, with where it comes from.
        if self.buf.opts.debug.contains('e') {
            self.msg_source();
            self.next_msg_in("Beep!", "WarningMsg");
            self.info("Beep!");
        }
    }

    /// The bell of `vim_beep`: no more than three in half a second.
    fn ring_bell(&mut self) {
        let now = std::time::Instant::now();
        if self
            .beeps
            .0
            .is_none_or(|t| now.duration_since(t) > std::time::Duration::from_millis(500))
        {
            self.beeps = (Some(now), 0);
        }
        self.beeps.1 += 1;
        if self.beeps.1 <= 3 {
            self.bell = Some(self.buf.opts.visualbell);
        }
    }

    fn normal(&mut self, cmd: Cmd) {
        // `nv_g_cmd` for `gh`, `gH` and `g CTRL-H`: `nv_visual` with `cap->arg` set, which starts Select mode.
        let (cmd, start_select) = match cmd.key {
            G_SELECT_CHAR => (Cmd { key: 'v', ..cmd }, true),
            G_SELECT_LINE => (Cmd { key: 'V', ..cmd }, true),
            G_SELECT_BLOCK => (Cmd { key: '\x16', ..cmd }, true),
            _ => (cmd, false),
        };
        let Cmd {
            count,
            op,
            key,
            arg,
            ..
        } = cmd;
        let n = count.unwrap_or(1);
        let arg = || arg.expect("parse requires an argument");
        if let (Some(op), 'i' | 'a') = (op, key) {
            // Only the objects of the grammar need the tree (a parse Neovim does not make here would give the folds other changed ranges).
            if matches!(arg(), 'f' | 'c' | 'a') {
                self.sync_syntax();
            }
            match self.text_object(key == 'a', arg(), n) {
                Some(Obj::Chars(r)) => {
                    let (a, b) = self.include_folds(
                        self.pos_of(r.start),
                        self.pos_of(r.end),
                        Kind::Exclusive,
                    );
                    // Only the word objects know whether their end is inclusive.
                    let (a, b, kind) = match self.obj_inclusive.take() {
                        Some(incl) => {
                            self.no_adj_op_end = incl || self.obj_no_adj.take();
                            self.obj_nul_pos = self.obj_end_nul.take();
                            self.obj_nul = self.obj_nul_pos.is_some();
                            self.obj_incl = incl;
                            if incl && !self.obj_nul && b.1 > 0 && a < b {
                                // An inclusive end on a char: `op_yank` marks that char, not the position after it.
                                (a, (b.0, b.1 - 1), Kind::Inclusive)
                            } else {
                                self.exclusive_rule(a, b, Kind::Exclusive)
                            }
                        }
                        None => (a, b, Kind::Exclusive),
                    };
                    if cmd.force == Some('\x16') {
                        return self.force_block(op, a, b, n, kind != Kind::Inclusive, false);
                    }
                    let forced = Self::forced_kind(cmd.force, kind);
                    if cmd.force.is_some() {
                        // The type changed: the `o_v` rule looks at the new one.
                        self.no_adj_op_end = false;
                        let (a, b, kind) = if forced == Kind::Exclusive {
                            self.exclusive_rule(a, b, forced)
                        } else {
                            (a, b, forced)
                        };
                        return self.operate_pending(op, a, b, kind);
                    }
                    let kind = self.delete_rule(op, a, b, kind);
                    (self.op_start_add, self.op_end_add) = self.obj_adds.take();
                    self.operate_pending(op, a, b, kind)
                }
                Some(Obj::Lines(a, b)) => {
                    let (from, to) = self.include_folds((a, 0), (b, 0), Kind::Linewise);
                    if cmd.force == Some('\x16') {
                        return self.force_block(op, from, to, n, true, false);
                    }
                    let kind = Self::forced_kind(cmd.force, Kind::Linewise);
                    let (from, to, kind) = if kind == Kind::Exclusive {
                        self.exclusive_rule(from, to, kind)
                    } else {
                        (from, to, kind)
                    };
                    // `current_par` sets only the lines and columns: `oap->start` and the cursor keep the cursor's `coladd`.
                    (self.op_start_add, self.op_end_add) = (self.win.coladd, self.win.coladd);
                    self.operate_pending(op, from, to, kind)
                }
                // `nv_object`: no such object; the cursor stays where the search for it left it.
                None => {
                    if let Some(p) = self.obj_fail.take() {
                        (self.win.line, self.win.col) = p;
                        self.win.want_set = true;
                    }
                    self.beep_flush()
                }
            }
            return;
        }
        // `nv_diffgetput`: `dp` and `do`.
        if op == Some('d') && matches!(key, 'p' | 'o') {
            self.nv_diffgetput(key == 'p', cmd.opcount);
            return;
        }
        if op == Some(key) {
            // `nv_lineop`: `cursor_down` fails on the last line (a count then has nowhere to go).
            if n > 1 && self.cursor_down_fails(self.win.line) {
                // `clearopbeep`.
                self.beep_flush();
                return;
            }
            let last = self.cursor_down_inner(self.win.line, n - 1, false);
            // `nv_lineop` moves the cursor to the column the operator wants (the wanted column for `d`, `<` and `>`, else the first
            // non-blank); the region starts at the smaller of that and where the cursor was, which is where `uh_cursor` is.
            let at = if matches!(key, 'd' | '<' | '>') {
                self.sol_col(self.win.line)
            } else {
                self.first_non_blank(self.win.line)
                    .min(self.line_chars(self.win.line).saturating_sub(1))
            };
            let col = if last > self.win.line || key == 'y' {
                self.win.col
            } else {
                self.win.col.min(at)
            };
            // `nv_lineop`: for `=` the cursor moves to the first non-blank of the last line (`beginline(BL_WHITE | BL_FIX)`).
            let end_col = if matches!(key, '=' | OP_FUNCTION) {
                self.first_non_blank(last)
                    .min(self.line_chars(last).saturating_sub(1))
            } else {
                self.win.col
            };
            // `g@`: the area runs from where the cursor was (its `coladd` too) to the first non-blank of the last line, in order.
            if key == OP_FUNCTION {
                let cur = (self.win.line, self.win.col, self.win.coladd);
                let (from, to) = if (last, end_col, 0) < cur {
                    self.op_start_add = 0;
                    self.op_end_add = cur.2;
                    ((last, end_col), (cur.0, cur.1))
                } else {
                    self.op_start_add = cur.2;
                    ((cur.0, cur.1), (last, end_col))
                };
                return self.operate_pending(key, from, to, Kind::Linewise);
            }
            let (from, to) =
                self.include_folds((self.win.line, col), (last, end_col), Kind::Linewise);
            return self.operate_pending(key, from, to, Kind::Linewise);
        }
        if matches!(key, G_NEXT | G_PREV) {
            return self.select_match(op, key == G_NEXT, n);
        }
        if let (Some(op), '/' | '?') = (op, key) {
            // `d/pat`: the search is typed, then the operator runs up to where it lands.
            self.search_op = Some((op, cmd.reg, (self.win.line, self.win.col), n));
            self.search_origin = (self.win.line, self.win.col);
            self.search_back = key == '?';
            self.inc_search = None;
            self.enter_line(Mode::Search(String::new()));
            self.inc_is.count = n;
            return;
        }
        if (parse::is_motion(key) || parse::is_bracket_motion(key, cmd.arg))
            && !(op.is_none() && matches!(key, '/' | '?'))
        {
            let Some((to, kind)) = self.motion(&cmd) else {
                // `clearopbeep`; `nv_brace` and `nv_findpar` had set `w_set_curswant` before they failed.
                self.win.want_set |= matches!(key, '(' | ')' | '{' | '}');
                self.beep_flush();
                return;
            };
            match op {
                Some(op) => {
                    // The jump motions set the previous context mark with an operator too (`setpcmark`).
                    let moved = to != (self.win.line, self.win.col);
                    if (moved
                        && (motion::JUMPS.contains(key)
                            || matches!(key, parse::CTRL_HOME_KEY | parse::CTRL_END_KEY)))
                        || matches!(key, 'G' | 'g')
                    {
                        self.set_jump();
                    }
                    // `use_reg_one`: these motions send a delete inside a line to `"1` too.
                    self.reg_one = matches!(key, 'n' | 'N' | '%' | '(' | ')' | '{' | '}');
                    // `do_pending_operator` with `motion_force`: the type of the motion changes (the `o_v` rule still applies, a delete
                    // that takes whole lines does not).
                    let kind = Self::forced_kind(cmd.force, kind);
                    // No `mark_mb_adjustpos` of the start: 0.13 `nv_optrans` runs `x` as `dl` before `mb_check_adjust_col` (`exec_stuffed`).
                    let start_add = self.win.coladd;
                    let end_add = self.pending_coladd.take().unwrap_or(0);
                    let end_add = self.adjust_wide_coladd(to, end_add);
                    if cmd.force == Some('\x16') {
                        self.force_sa = start_add;
                        self.force_ea = end_add;
                        return self.force_block(
                            op,
                            (self.win.line, self.win.col),
                            to,
                            n,
                            kind != Kind::Inclusive,
                            key == '$',
                        );
                    }
                    let is_fmt = matches!(op, OP_FORMAT | OP_FORMAT2);
                    let (from, to) = self.include_folds((self.win.line, self.win.col), to, kind);
                    let (from, to, kind) = if is_fmt {
                        (from, to, Kind::Linewise)
                    } else {
                        self.exclusive_rule(from, to, kind)
                    };
                    let kind = if cmd.force.is_some() || is_fmt {
                        kind
                    } else {
                        self.delete_rule(op, from, to, kind)
                    };
                    if !is_fmt {
                        self.op_start_add = start_add;
                        self.op_end_add = end_add;
                    }
                    self.operate_pending(op, from, to, kind);
                    self.op_start_add = 0;
                    self.op_end_add = 0;
                    self.reg_one = false;
                }
                // `N%` is a line motion like `G`: it keeps the column.
                None => self.move_to(
                    if key == '%' && cmd.count.is_some() {
                        'G'
                    } else {
                        key
                    },
                    to,
                ),
            }
            return;
        }
        let len = self.line_chars(self.win.line);
        match key {
            'i' => {
                self.normal_insert_col();
                self.insert_at(self.win.col);
            }
            'a' => {
                // `nv_edit`: in virtual space `coladd` grows instead of the column; a NUL or a Tab appends before it too.
                if self.virtual_active()
                    && (self.win.coladd > 0
                        || self.win.col >= len
                        || self.char_at((self.win.line, self.win.col)) == '\t')
                {
                    self.win.coladd += 1;
                } else if self.win.col < len {
                    self.set_col(self.win.col + 1);
                }
                self.normal_insert_col();
                self.insert_at(self.win.col);
            }
            'I' => {
                self.win.coladd = 0;
                self.insert_at(self.first_non_blank(self.win.line));
            }
            'A' => {
                self.win.coladd = 0;
                self.insert_at(len);
            }
            // `n_opencmd`: nothing is saved, the new line is the change.
            'o' => {
                // `n_opencmd`: open below the last line of a folded sequence of lines.
                if let Some((_, last)) = self.has_folding(self.win.line as i64 + 1) {
                    self.win.line = last as usize - 1;
                }
                self.u_save(self.win.line + 1, self.win.line + 2);
                self.open_line(true);
            }
            'O' => {
                // Open above the first line of a folded sequence of lines.
                if let Some((first, _)) = self.has_folding(self.win.line as i64 + 1) {
                    self.win.line = first as usize - 1;
                }
                self.u_save(self.win.line, self.win.line + 1);
                self.open_line(false);
            }
            'x' => self.normal(Cmd {
                op: Some('d'),
                key: 'l',
                arg: None,
                ..cmd
            }),
            'X' => self.normal(Cmd {
                op: Some('d'),
                key: 'h',
                arg: None,
                ..cmd
            }),
            's' => self.normal(Cmd {
                op: Some('c'),
                key: 'l',
                arg: None,
                ..cmd
            }),
            'D' => self.normal(Cmd {
                op: Some('d'),
                key: '$',
                arg: None,
                ..cmd
            }),
            'C' => self.normal(Cmd {
                op: Some('c'),
                key: '$',
                arg: None,
                ..cmd
            }),
            'S' => self.normal(Cmd {
                op: Some('c'),
                key: 'c',
                arg: None,
                ..cmd
            }),
            // The built-in `Y` is `yy` (Neovim's default mapping `y$` is a mapping, not a command).
            'Y' => self.normal(Cmd {
                op: Some('y'),
                key: 'y',
                arg: None,
                ..cmd
            }),
            'J' => self.join_cmd_normal(n, true),
            G_JOIN => self.join_cmd_normal(n, false),
            G_FILE | G_FILE_LNUM => self.nv_gotofile(n, key == G_FILE_LNUM),
            'p' => {
                self.paste(true, n);
            }
            'P' => {
                self.paste(false, n);
            }
            G_PASTE | G_PASTE_BEFORE => {
                // The cursor goes just after the pasted text.
                self.put_cursend = true;
                self.paste(key == G_PASTE, n);
                self.put_cursend = false;
            }
            ']' | '[' => {
                // `nv_brackets`: `[z` and `]z` move to the start or the end of the open fold; `]p` puts with the indent adjusted.
                if arg() == 'f' {
                    // "[f" or "]f": Edit file under the cursor (same as "gf").
                    self.nv_gotofile(n, false);
                } else if arg() == 'z' {
                    if !self.fold_move_to(false, key == ']', n) {
                        self.beep_flush();
                    }
                } else if matches!(arg(), 'p' | 'P') {
                    // "[p", "[P", "]P" put above, "]p" below.
                    self.paste_indented(n, key == ']' && arg() == 'p');
                } else {
                    // Not a command (`nv_brackets` makes `clearopbeep` of it).
                    self.beep_flush();
                }
            }
            'R' => {
                self.normal_insert_col();
                self.replacing = Some(replace::Replace::Normal);
                self.insert_was_virtual = false;
                self.enter_insert();
            }
            // `nv_Replace` with `gR`: `edit()` in MODE_VREPLACE state.
            G_VREPLACE => {
                self.normal_insert_col();
                self.replacing = Some(replace::Replace::Virtual);
                self.insert_was_virtual = true;
                self.orig_line_count = self.line_count();
                self.vr_lines_changed = 1;
                self.enter_insert();
            }
            // `nv_vreplace`: `gr{char}` is `gR{char}<Esc>` with the count of the insert; a control char is typed after `Ctrl+V`.
            G_VREPLACE_ONE => {
                self.redo_force = true;
                if !self.buf.opts.modifiable {
                    self.error("E21: Cannot make changes, 'modifiable' is off");
                    return;
                }
                let c = arg();
                self.normal_insert_col();
                self.replacing = Some(replace::Replace::Virtual);
                self.insert_was_virtual = true;
                self.orig_line_count = self.line_count();
                self.vr_lines_changed = 1;
                self.enter_insert();
                if self.mode != Mode::Insert {
                    return;
                }
                self.insert_repeat = (n, false);
                if (c as u32) < 0x20 {
                    self.insert_key(KeyEvent::new(KeyCode::Char('v'), KeyModifiers::CONTROL));
                }
                self.insert_key(KeyEvent::from(KeyCode::Char(c)));
                for &t in cmd.tail.chars() {
                    self.insert_key(KeyEvent::from(KeyCode::Char(t)));
                }
                self.insert_key(KeyCode::Escape.into());
            }
            '\x0f' => self.jump_list(true, n),
            '\x09' => self.jump_list(false, n),
            '\x05' | '\x19' => self.scroll_redraw(key == '\x05', n),
            // `nv_page` and `nv_halfpage`
            '\x06' | '\x02' => {
                self.pagescroll(key == '\x06', n, false);
            }
            '\x04' | '\x15' => {
                self.pagescroll(key == '\x04', count.unwrap_or(0), true);
            }
            G_OLDER_CHANGE | G_NEWER_CHANGE => self.change_list(key == G_OLDER_CHANGE, n),
            // `nv_gv_cmd`: no selection (or one past the end of the text) is a beep, with no message.
            // While Visual mode goes on the last area is the one it began with (`b_visual` is set when it ends).
            G_VISUAL => match (if matches!(self.mode, Mode::Visual(_)) {
                self.vis_saved.and_then(|v| v.2)
            } else {
                self.buf.last_visual
            })
            .filter(|(_, a, c)| a.line < self.line_count() && c.line != changemarks::GONE)
            {
                Some((kind, a, c)) => {
                    let (a_off, c_off, a_add, c_add) =
                        (self.mark_offset(a), self.mark_offset(c), a.coladd, c.coladd);
                    // In Visual mode the area now and the last one change places.
                    if let Mode::Visual(now) = self.mode {
                        let old_anchor = self.mark_at_pos(self.anchor, self.anchor_add);
                        let old_cursor =
                            self.mark_at_pos((self.win.line, self.win.col), self.win.coladd);
                        let new_last = Some((now, old_anchor, old_cursor));
                        self.buf.last_visual = new_last;
                        let (lo, hi) = if (old_anchor.line, old_anchor.col, old_anchor.coladd)
                            <= (old_cursor.line, old_cursor.col, old_cursor.coladd)
                        {
                            (old_anchor, old_cursor)
                        } else {
                            (old_cursor, old_anchor)
                        };
                        self.buf.marks.insert('<', lo);
                        self.buf.marks.insert('>', hi);
                        self.vis_saved = Some((Some(lo), Some(hi), new_last));
                    }
                    self.set_anchor(self.pos_of(a_off));
                    self.anchor_add = a_add;
                    (self.win.line, self.win.col) = self.pos_of(c_off);
                    self.win.coladd = c_add;
                    // `nv_gv`: `w_curswant = vi_curswant`.
                    (self.win.want_col, self.win.want_set) = (self.vis_want, false);
                    self.mode = Mode::Visual(kind);
                }
                None => self.beep_flush(),
            },
            G_INSERT => {
                // At the mark `^`, where Insert mode was last left.
                if let Some(mk) = self.mark_get('^') {
                    let l = mk.line.min(self.line_count() - 1);
                    let text = self.buf.doc.text();
                    let line = text.line(l);
                    let mut add = mk.coladd;
                    let mut col = mk.col.min(line.len());
                    // A mark whose column went past the shortened line keeps the extra as virtual space.
                    if mk.col > line.len() {
                        if self.virtual_active() {
                            add += mk.col - line.len();
                        }
                        col = line.len();
                    }
                    let col = graphemes::col_of(&line, line.floor_char_boundary(col));
                    (self.win.line, self.win.col) = (l, col);
                    self.win.coladd = add;
                }
                self.normal_insert_col();
                self.insert_at(self.win.col);
            }
            // `nv_undo` and `nv_redo` want the column of the cursor again (`:undo` and `g-` do not).
            'u' => {
                self.u_undo(n);
                self.win.want_set = true;
            }
            '\x12' => {
                self.u_redo(n);
                self.win.want_set = true;
            }
            // `nv_Undo`: `U` brings back the line as it was before the latest changes to it.
            'U' => {
                self.u_undoline();
                // `nv_Undo` makes no redo: `.` goes on repeating the command before.
                self.rec_cmd = None;
                self.win.want_set = true;
            }
            // `nv_colon`: a count is a range, `3:` is `:.,.+2`.
            ':' => {
                let range = match count {
                    None => String::new(),
                    Some(1) => ".".to_string(),
                    Some(n) => format!(".,.+{}", n - 1),
                };
                self.enter_line(Mode::Command(range))
            }
            '/' | '?' => {
                self.search_origin = (self.win.line, self.win.col);
                self.search_back = key == '?';
                self.inc_search = None;
                self.enter_line(Mode::Search(String::new()));
                // `getcmdline(cap->cmdchar, cap->count1, ..)`: the preview and `Ctrl+G` go that many matches.
                self.inc_is.count = n;
            }
            'v' | 'V' | '\x16' => {
                // `may_start_select('c')`: typed `v`, `V` and `CTRL-V` start Select mode when 'selectmode' has `cmd`.
                self.select = start_select
                    || (self.key_typed && self.buf.opts.selectmode.split(',').any(|m| m == "cmd"));
                self.set_anchor((self.win.line, self.win.col));
                self.anchor_add = self.win.coladd;
                self.mode = Mode::Visual(match key {
                    'v' => VKind::Char,
                    'V' => VKind::Line,
                    _ => VKind::Block,
                });
                // `n_start_visual_mode`: a closed fold at the cursor is in the area completely.
                self.fold_adjust_visual();
                // With a count the area of the last Visual operator is selected again, else that many characters or lines
                // (`nv_right`, `nv_down`).
                if let (Some(cnt), Some((rk, rvcol, rlines))) = (count, self.resel_visual) {
                    self.reselect_visual(cnt, rk, rvcol, rlines);
                } else if count
                    .is_some_and(|c| c > 1 || (c > 0 && key != 'V' && self.sel_exclusive()))
                {
                    let k = if key == 'V' { 'j' } else { 'l' };
                    // `n_start_visual_mode`: with 'selection' exclusive a charwise or blockwise area has one more char (`count1++`).
                    let extra = usize::from(key != 'V' && self.sel_exclusive());
                    let c2 = Cmd {
                        op: None,
                        key: k,
                        arg: None,
                        count: count.map(|c| c - 1 + extra),
                        ..cmd
                    };
                    // A motion that does not move at all fails (`nv_right`: only when it did not move at all).
                    // (`oneright` does not go on to the NUL with 'selection' old.)
                    let clip = |this: &Self, (l, c): Pos| {
                        (
                            l,
                            if this.visual_past() {
                                c
                            } else {
                                c.min(this.line_chars(l).saturating_sub(1))
                            },
                        )
                    };
                    if let Some((to, _)) = self
                        .motion(&c2)
                        .map(|(to, k)| (clip(self, to), k))
                        .filter(|(to, _)| *to != (self.win.line, self.win.col))
                    {
                        (self.win.line, self.win.col) = to;
                        self.win.want_set = true;
                    } else {
                        // `clearopbeep`: the rest of the typeahead goes.
                        self.beep_flush();
                    }
                }
            }
            '~' if len == 0 && !self.buf.opts.whichwrap.contains('~') => self.beep_flush(),
            '~' => {
                // `n_swapchar`: the chars are swapped one by one, `inc_cursor` after each; at the NUL 'whichwrap' `~` goes on to the
                // next line.
                self.u_save_cursor();
                let wrap = self.buf.opts.whichwrap.contains('~');
                let (mut l, mut c) = (self.win.line, self.win.col);
                let start = self.offset();
                // (line, first col, end col) of what is swapped.
                let mut spans: Vec<(usize, usize, usize)> = Vec::new();
                for _ in 0..n {
                    let ll = self.line_chars(l);
                    if c < ll {
                        match spans.last_mut() {
                            Some(s) if s.0 == l && s.2 == c => s.2 = c + 1,
                            _ => spans.push((l, c, c + 1)),
                        }
                        c += 1;
                    } else if l + 1 < self.line_count() {
                        (l, c) = (l + 1, 0);
                        self.win.coladd = 0;
                    }
                    if c >= self.line_chars(l) {
                        if wrap && l + 1 < self.line_count() {
                            (l, c) = (l + 1, 0);
                        } else {
                            break;
                        }
                    }
                }
                // From the last line up, so that the columns of the others stay right.
                let mut did_change = false;
                for &(sl, a, b) in spans.iter().rev() {
                    let range = self.range((sl, a), (sl, b), Kind::Exclusive);
                    let old = self.buf.doc.text().slice(range.clone()).into_owned();
                    let s = toggle_case(&old);
                    did_change |= s != old;
                    self.edit_replace(range, &s);
                }
                // `check_cursor`: the cursor goes back onto the last char of its line; in virtual space it stays on the NUL.
                let len = self.line_chars(l);
                let col = if spans.is_empty() && c >= len {
                    c
                } else {
                    c.min(len.saturating_sub(1))
                };
                // `'[` the first char, `']` the cursor's column less one, `'.` the first.
                if did_change {
                    // `b_op_end` is the cursor less one byte (not one char).
                    let at = self.mark_off(l, col);
                    let last = if at > self.mark_off(l, 0) { at - 1 } else { at };
                    self.unlocked(|e| e.set_op_marks(start, last));
                    self.set_dot(start);
                }
                (self.win.line, self.win.col) = (l, col);
                self.win.want_set = true;
            }
            'r' => {
                // Vim refuses when fewer than `count` chars remain.
                let lit = cmd.force == Some('\x16');
                let mut len = self.line_chars(self.win.line);
                // `nv_replace`: break a Tab or add spaces past the text before replacing.
                if self.virtual_active() {
                    if !self.u_save_cursor() {
                        return;
                    }
                    if self.gchar_cursor().is_none() {
                        let v = self.cursor_vcols().2;
                        self.coladvance_force(v + n);
                        self.win.col = self.win.col.saturating_sub(n);
                    } else if self.gchar_cursor() == Some('\t') {
                        let v = self.cursor_vcols().2;
                        self.coladvance_force(v);
                    }
                    len = self.line_chars(self.win.line);
                }
                // `prep_redo`: `.` repeats it, also when nothing changed (not when there are fewer chars than the count).
                self.redo_force = self.win.col + n <= len;
                if self.win.col + n <= len && !lit && matches!(arg(), '\r' | '\n') {
                    // `nv_replace`: the chars go (`del_chars`), then `edit()` types a line break and Esc: one break, however many chars.
                    self.u_save_cursor();
                    let range = self.range(
                        (self.win.line, self.win.col),
                        (self.win.line, self.win.col + n),
                        Kind::Exclusive,
                    );
                    self.edit_delete(range);
                    // `edit()` with `cmdchar` `r`: no Insert events.
                    self.ins_quiet = true;
                    self.enter_insert();
                    self.newline();
                    self.leave_insert();
                    // (`edit()` got the `\r`: the insertion is a line break.)
                    self.last_insert = Some("\n".into());
                    self.ins_quiet = false;
                } else if self.win.col + n <= len
                    && !lit
                    && arg() == '\t'
                    && (self.buf.opts.expandtab || self.buf.opts.smarttab)
                {
                    // `nv_replace`: with 'expandtab' or 'smarttab' the Tab is typed in Replace mode: `R<Tab><Esc>`, the count in front, go
                    // into the stuff buffer (and are what `.` repeats).
                    self.redo_force = false;
                    self.stuff_replace_tab(n);
                } else if self.win.col + n <= len {
                    // `nv_replace`.
                    self.u_save_cursor();
                    let range = self.range(
                        (self.win.line, self.win.col),
                        (self.win.line, self.win.col + n),
                        Kind::Exclusive,
                    );
                    let start = range.start;
                    let rep: String = std::iter::once(arg())
                        .chain(cmd.tail.chars().iter().copied())
                        .collect();
                    self.edit_replace(range, &rep.repeat(n));
                    // The cursor is on the last char replaced, by its byte: it may be inside a cluster (a lam and an alef) now.
                    let last = start + (n - 1) * rep.len();
                    let c = if self.cursor_near_arabic(last) {
                        self.pos_of(last).1
                    } else {
                        self.win.col + n - 1
                    };
                    self.set_col(c);
                    // `nv_replace`: `'[` the first char, `']` and `'.` the last one replaced.
                    let last = self.offset();
                    self.unlocked(|e| e.set_op_marks(start, last));
                    self.set_dot(last);
                    // `set_last_insert`: the `.` register is the char (a control char after `Ctrl+V`).
                    let c = arg();
                    self.last_insert = Some(if (c as u32) < 0x20 || c == '\x7f' {
                        format!("\x16{rep}")
                    } else {
                        rep
                    });
                } else {
                    // `nv_replace`: fewer chars than the count.
                    self.beep_flush();
                }
            }
            '.' => self.repeat(count),
            G_EARLIER => self.undo_time(-(n as i64), false, false, false),
            '\x07' => self.info(self.file_info()),
            // The default mapping of Neovim, `:nohlsearch|diffupdate|normal! <C-L>`: `nv_clear` draws the whole screen again.
            '\x0c' => {
                // (`screenclear`: the message and the command line typed last go too.)
                self.cmdline_left = None;
                self.msgs.clear();
                self.hl = false;
                self.noh_done = true;
                self.ns_hl_fast = -1;
                self.redraw_cmd();
            }
            // `nv_suspend`: Visual mode ends first.
            '\x1a' => {
                if matches!(self.mode, Mode::Visual(_)) {
                    self.end_visual_mode();
                }
                self.ex_stop(false);
            }
            '\x17' if matches!(arg(), 'g' | '\x07') => {
                self.window_g_cmd(cmd.tail.chars().first().copied(), count)
            }
            '\x17' => self.window_cmd(arg(), count),
            // `nv_ident` for `Ctrl+]`: `:tag {identifier}` (`NV_NCW`).
            '\x1d' if !self.text_or_curbuf_locked() => {
                self.nv_tag_ident('\x1d', false, count.unwrap_or(0))
            }
            '\x1d' => {}
            // `nv_ident` for `K`: 'keywordprg'.
            'K' => self.nv_k_ident(count.unwrap_or(0)),
            // `nv_tagpop`: `Ctrl+T` goes back in the tag stack (`NV_NCW`).
            '\x14' if !self.text_or_curbuf_locked() => {
                self.do_tag("", tag::Dt::Pop, n as i64, false, true)
            }
            '\x14' => {}
            // `gt`, `<C-PageDown>`: tab page `count` (the next one without); `gT`, `<C-PageUp>`: `count` tab pages back; `g<Tab>`: the
            // tab page used before.
            k if k == parse::g_key('t') || k == parse::CTRL_PAGEDOWN_KEY => {
                self.goto_tabpage(count.unwrap_or(0) as i64)
            }
            k if k == parse::g_key('T') || k == parse::CTRL_PAGEUP_KEY => {
                self.goto_tabpage(-(n as i64))
            }
            k if k == parse::g_key('\x09') => {
                if !self.goto_tabpage_lastused() {
                    self.beep_flush();
                }
            }
            G_TAG_SELECT | G_TAG_JUMP => self.nv_tag_ident(
                if key == G_TAG_SELECT { ']' } else { '\x1d' },
                true,
                count.unwrap_or(0),
            ),
            // `NV_NCW`.
            '\x1e' if !self.text_or_curbuf_locked() => self.alternate_buffer(count.unwrap_or(0)),
            '\x1e' => {}
            // `&` is `:s`, `g&` is `:%s//~/&` (last substitute on the whole text, same flags).
            '&' => self.substitute(substitute::Sub::again(false)),
            G_SUBST => self.substitute(substitute::Sub::again(true)),
            G_COUNTS => self.info_whole(self.counts()),
            G_ASCII | G_UTF8 => {
                let c = self.char_at((self.win.line, self.win.col));
                self.info(match (key, c) {
                    (_, '\n') => "NUL".into(),
                    (G_ASCII, c) => format!("<{c}> {0}, Hex {0:04x}, Oct {0:o}", c as u32),
                    (_, c) => c
                        .encode_utf8(&mut [0; 4])
                        .bytes()
                        .map(|b| format!("{b:02x}"))
                        .collect::<Vec<_>>()
                        .join(" "),
                });
            }
            G_LATER => self.undo_time(n as i64, false, false, false),
            // `g<`: the output of the last command that gave several rows is shown again; none is a beep (`do_more_prompt`).
            G_MESS => match self.msgs.last_rows.clone() {
                Some((_, text, marks)) => {
                    self.msgs.pending = marks;
                    self.info_whole(text);
                    // (Not shown, under `:silent` or `:filter`: the runs are not for the next message.)
                    self.msgs.pending.clear();
                }
                None => self.vim_beep("mess"),
            },
            '\x01' | '\x18' => self.op_addsub(cmd.key == '\x18', n as i64, false, None),
            'm' => {
                let off = self.offset();
                let m = arg();
                if !self.set_mark(m, off) {
                    // `nv_mark`: `clearopbeep`.
                    self.beep_flush();
                } else {
                    // `setmark` keeps the cursor's `coladd` with the mark.
                    let coladd = self.win.coladd;
                    match m {
                        '`' | '\'' => self.win.pcmark.coladd = coladd,
                        _ => {
                            if let Some(mk) = self.buf.marks.get_mut(&m) {
                                mk.coladd = coladd;
                            }
                        }
                    }
                }
            }
            'q' => match arg() {
                k @ (':' | '/' | '?') => self.open_cmdwin_from_normal(k, count),
                r @ ('a'..='z' | 'A'..='Z') => {
                    self.recording = Some(r);
                    self.macro_keys.clear();
                    let id = self.buf.id;
                    self.apply_autocmds(
                        script::auevents::EVENT_RECORDINGENTER,
                        None,
                        None,
                        false,
                        Some(id),
                    );
                }
                _ => self.error("Invalid register name"),
            },
            '@' => match arg() {
                '@' => match self.last_macro {
                    Some(r) => self.play_macro(r, n),
                    None => self.error("E748: No previously used register"),
                },
                r => self.play_macro(r, n),
            },
            // `nv_zet`
            // `zF` is `zfzf`.
            'z' if arg() == 'F' => {
                if self.fold_manual_allowed(true) {
                    self.zet_set_foldenable(true);
                    self.normal(Cmd {
                        op: Some(OP_FOLD),
                        key: OP_FOLD,
                        arg: None,
                        ..cmd
                    });
                } else {
                    self.beep_flush();
                }
            }
            'z' => {
                if !self.nv_zet_fold(arg(), count.unwrap_or(0)) {
                    self.nv_zet(arg(), count.unwrap_or(0));
                }
            }
            _ => unreachable!("parse yields only known keys"),
        }
        if matches!(
            key,
            'i' | 'a' | 'I' | 'A' | 'o' | 'O' | 'R' | G_INSERT | G_VREPLACE
        ) {
            self.insert_repeat = (n, matches!(key, 'o' | 'O'));
        }
    }

    /// `.`: replays the last change; a count replaces the original one.
    fn repeat(&mut self, count: Option<usize>) {
        let Some(lc) = self.last_change.clone() else {
            return;
        };
        let head: Vec<char> = if let Some((kind, _, _)) = lc.vis {
            // An unreplayable Visual session: `1v` selects an area of the size of the last one, then the operator.
            let sel = match kind {
                VKind::Char => 'v',
                VKind::Line => 'V',
                VKind::Block => '\x16',
            };
            vec!['1', sel]
        } else {
            count
                .or(lc.count)
                .map(|n| n.to_string())
                .unwrap_or_default()
                .chars()
                .chain(lc.cmd.chars())
                .collect()
        };
        let keys: Vec<KeyEvent> = head
            .into_iter()
            .map(char_key)
            .chain(self.expand_pastes(lc.tail))
            .collect();
        self.replaying = true;
        let saved = self.tb_save(mapping::Remap::None);
        let mut flushed = false;
        for (i, &k) in keys.iter().enumerate() {
            self.peek_key = keys.get(i + 1).copied();
            self.flush_typeahead = false;
            if !self.key(k) || mem::take(&mut self.flush_typeahead) {
                flushed = keys.len() > i + 1;
                break;
            }
        }
        self.peek_key = None;
        self.tb_restore(saved, false);
        self.replaying = false;
        // `flush_buffers` that discards the keys of `.` in Visual mode ends it at the end of the command (`Visual.need_end`).
        if flushed && matches!(self.mode, Mode::Visual(_)) {
            self.end_visual_mode();
        }
    }

    /// `do_execreg` of `@{r}` without `:`: the keys of the register and whether they are remapped; `None` when it fails.
    fn execreg_keys(&mut self, r: char) -> Option<(Vec<KeyEvent>, bool)> {
        match r {
            // The last command line, its control chars escaped with Ctrl+V, typed after a `:` and before an Enter, never remapped
            // (`put_in_typebuf` with `esc` and `colon`).
            ':' => {
                let Some(line) = self.last_cmdline().map(str::to_string) else {
                    self.error("E30: No previous command line");
                    return None;
                };
                // The line containing `@:` is not kept.
                self.new_last_cmdline = None;
                // In Visual mode `'<,'>` is put in front of the command line: not twice.
                let line = match line.strip_prefix("'<,'>") {
                    Some(rest) if matches!(self.mode, Mode::Visual(_)) => rest.to_string(),
                    _ => line,
                };
                let mut esc = String::from(":");
                for c in line.chars() {
                    if ('\x01'..='\x1f').contains(&c) {
                        esc.push('\x16');
                    }
                    esc.push(c);
                }
                esc.push('\r');
                Some((parse::text_keys(&esc), true))
            }
            // `get_expr_line`, never remapped (`put_in_typebuf` with `esc`).
            '=' => self.reg('=').map(|reg| (parse::text_keys(&reg.text), true)),
            // `get_last_insert_save`, remapped (`put_in_typebuf` without `esc`).
            '.' => match self.last_insert.clone() {
                Some(text) => Some((parse::text_keys(&text), false)),
                None => {
                    self.error("E29: No inserted text yet");
                    None
                }
            },
            r => self.reg(r).map(|reg| (parse::text_keys(&reg.text), false)),
        }
    }

    fn play_macro(&mut self, r: char, n: usize) {
        let seq = self.msgs.seq;
        // `do_execreg`: `%` and `#` are not executed.
        if matches!(r, '%' | '#') {
            self.error(format!("E354: Invalid register name: '{r}'"));
            return;
        }
        // `execreg_lastc`: what `@@` repeats, also when it fails.
        self.last_macro = Some(r);
        // The black hole register stuffs nothing.
        if r == '_' {
            return;
        }
        // `nv_at`: `do_execreg` once per count, each in front of the typeahead (the last one runs first); a failure flushes
        // the ones before it (`clearopbeep`).
        let mut runs = Vec::with_capacity(n);
        let mut noremap = false;
        for _ in 0..n {
            let Some((keys, nr)) = self.execreg_keys(r) else {
                if self.msgs.seq == seq {
                    self.beep_flush();
                }
                return;
            };
            noremap = nr;
            runs.push(keys);
        }
        if self.macro_depth >= MAX_MACRO_DEPTH {
            self.macro_abort = true;
            return;
        }
        self.macro_depth += 1;
        // `do_execreg`: what `reg_executing()` gives until the keys of the register are used up.
        // Only a named register sets `reg_executing`.
        let outer_reg = if matches!(r, ':' | '=' | '.') {
            self.reg_executing
        } else {
            self.reg_executing.replace(r)
        };
        let outer_rest = mem::take(&mut self.rest);
        // What waits in the typeahead comes after the keys of the register.
        let saved = self.tb_save(mapping::Remap::Yes);
        'outer: for keys in runs.iter().rev() {
            if self.has_maps() {
                // The keys of the register go through the mappings, with the ones that wait after them.
                let outer = self.input_remap;
                if noremap {
                    self.input_remap = mapping::Remap::None;
                }
                self.feed_keys(keys, false, false);
                self.input_remap = outer;
                if self.macro_abort {
                    break 'outer;
                }
                continue;
            }
            self.rest = keys.iter().copied().collect();
            while let Some(k) = self.rest.pop_front() {
                self.peek_key = self.rest.front().copied();
                self.flush_typeahead = false;
                if !self.key(k) || self.macro_abort || mem::take(&mut self.flush_typeahead) {
                    break 'outer;
                }
            }
        }
        self.peek_key = None;
        self.rest = outer_rest;
        self.tb_restore(saved, false);
        self.reg_executing = outer_reg;
        self.macro_depth -= 1;
        if self.macro_depth == 0 && mem::take(&mut self.macro_abort) {
            self.error("Macro recursion too deep");
        }
    }

    /// `nv_replace`: `r<Tab>` with 'expandtab' or 'smarttab' is `{count}R<Tab><Esc>` in the stuff buffer.
    // (Out of the Normal mode command: its frame is on the stack of each level of a recursive macro.)
    #[inline(never)]
    fn stuff_replace_tab(&mut self, n: usize) {
        let keys: Vec<_> = n
            .to_string()
            .chars()
            .map(|c| KeyCode::Char(c).into())
            .chain([
                KeyCode::Char('R').into(),
                KeyCode::Tab.into(),
                KeyCode::Escape.into(),
            ])
            .map(getchar::mkey_of)
            .collect();
        self.ins_typebuf(&keys, mapping::Remap::None);
    }

    /// `mark_mb_adjustpos`: `coladd` 1 on the right half of a wide char is the start of it.
    pub(super) fn adjust_wide_coladd(&self, (line, col): Pos, add: usize) -> usize {
        if add == 1 && col < self.line_chars(line) {
            let ch = self.char_at((line, col));
            if ch != '\t' && !ch.is_control() {
                let (a, e, _) = self.vvcol(line, col, 0);
                if e.saturating_sub(a) > 1 {
                    return 0;
                }
            }
        }
        add
    }

    /// `mb_check_adjust_col` at the end of a Normal or Visual mode command: `coladd` 1 on the right half of a wide char is 0.
    fn mb_check_adjust_col(&mut self) {
        if self.win.col != 0 && self.win.coladd > 0 {
            let add = self.adjust_wide_coladd((self.win.line, self.win.col), self.win.coladd);
            self.win.coladd = add;
        }
    }

    /// `nv_edit` for `i` and `a`: a cursor in virtual space goes to the cell it is at (`coladvance(getviscol())` pretending Insert mode).
    fn normal_insert_col(&mut self) {
        if self.win.coladd > 0 {
            let v = self.cursor_vcols().2;
            let (c, a, _) = self.coladvance2(self.win.line, false, true, v);
            self.win.col = c;
            self.win.coladd = a;
        }
    }

    fn insert_at(&mut self, col: usize) {
        self.set_col(col);
        self.enter_insert();
    }

    /// Starts Insert mode; `Insstart` is where it began.
    fn enter_insert(&mut self) {
        // `edit()`: no Insert mode in the sandbox.
        if self.check_secure() {
            return;
        }
        // `edit()`: Insert mode needs a buffer that can be changed.
        if !self.buf.opts.modifiable {
            self.error("E21: Cannot make changes, 'modifiable' is off");
            return;
        }
        self.insert_enter_au();
        self.mode = Mode::Insert;
        // `edit()`: `ResetRedobuff` for a command that starts Insert mode: `.` repeats it, also when nothing is typed.
        self.redo_force = true;
        self.ins_just_started = true;
        // `ins_compl_clear`: nothing is left of a completion.
        self.ins_compl_clear();
        // The operator that started Insert mode (`c`) is done.
        self.finish_op = false;
        self.may_trigger_modechanged();
        self.ins_need_undo = true;
        self.can_cindent = true;
        self.ins_batch = false;
        self.inserted_space = false;
        self.typed_batch = false;
        // `edit()`: the cursor line is not in a closed fold, unless restarting.
        if self.insert_one.is_none() {
            self.fold_open_cursor();
        }
        // (`'foldopen'` `insert`: the folds of the cursor line open at the start of any Insert mode, typed or not.)
        if self.global_opts.foldopen.split(',').any(|f| f == "insert") {
            self.fold_open_cursor();
        }
        let pos = (self.win.line, self.win.col);
        if self.ins_start.is_none() {
            self.set_ins_start(Some(pos));
        }
        // `edit()`: `Insstart_textlen` and `Insstart_blank_vcol`.
        self.ins_start_textlen = self.str_cells(&self.buf.doc.text().line(self.win.line), 0);
        self.ins_start_blank_vcol = usize::MAX;
    }

    /// Sets `Insstart`, and the byte of it Neovim keeps (`Insstart.col`, a byte that later edits of the line do not move).
    pub(super) fn set_ins_start(&mut self, p: Option<Pos>) {
        self.ins_start = p;
        self.ins_start_b = p.map(|(l, c)| (l, self.line_byte(l, c.min(self.line_chars(l)))));
    }

    /// `Insstart_orig` (line and byte), where Insert began for Backspace.
    pub(super) fn insstart_orig(&self) -> Option<(usize, usize)> {
        self.ins_start_orig.or(self.ins_start_b)
    }

    /// `do_insert_char_pre`: `InsertCharPre` with `v:char`; what it was changed to, None when it was not (or no autocommand ran).
    fn do_insert_char_pre(&mut self, c: char) -> Option<String> {
        // Stuffed text (`.`, a count) was transformed when typed: like abbreviations it is not transformed again.
        if self.replaying
            || self.key_stuffed
            || !self.au.has_event(script::auevents::EVENT_INSERTCHARPRE)
        {
            return None;
        }
        let ch = c.to_string();
        self.scripts.textlock += 1;
        self.vim_vars
            .borrow_mut()
            .insert("char".into(), script::Value::Str(ch.as_str().into()));
        let mut res = None;
        if self.ins_apply_autocmds(script::auevents::EVENT_INSERTCHARPRE)
            && let Some(script::Value::Str(v)) = self.vim_vars.borrow().get("char")
            && v.as_ref() != ch
        {
            res = Some(v.to_string());
        }
        self.vim_vars
            .borrow_mut()
            .insert("char".into(), script::Value::Str("".into()));
        self.scripts.textlock -= 1;
        res
    }

    /// `insert_enter`: `InsertEnter` with `v:insertmode`; the cursor goes back where it was when an autocommand moved it, unless
    /// it set `v:char`.
    fn insert_enter_au(&mut self) {
        if self.ins_quiet || !self.au.has_event(script::auevents::EVENT_INSERTENTER) {
            return;
        }
        let save = (self.win.line, self.win.col);
        let mode = if self.replacing.is_some() { "r" } else { "i" };
        self.vim_vars
            .borrow_mut()
            .insert("insertmode".into(), script::Value::Str(mode.into()));
        self.vim_vars
            .borrow_mut()
            .insert("char".into(), script::Value::Str("".into()));
        self.ins_apply_autocmds(script::auevents::EVENT_INSERTENTER);
        let vchar_empty = matches!(self.vim_vars.borrow().get("char"), Some(script::Value::Str(c)) if c.is_empty());
        if (self.win.line, self.win.col) != save && vchar_empty && save.0 < self.line_count() {
            self.win.line = save.0;
            // `check_cursor_col` in Insert mode: the column may be past the last char.
            self.win.col = save.1.min(self.line_chars(save.0));
        }
    }

    /// `o`/`O`: a new line below/above with the current line's indent (autoindent).
    fn open_line(&mut self, below: bool) {
        // `open_line`: the indent is made again (`set_indent`) with tabs and spaces as 'expandtab' says, not copied.
        let line = self.buf.doc.text().line(self.win.line).into_owned();
        let ai = self.buf.opts.autoindent;
        let do_comments = self.has_format_option('o');
        let trunc_line = below && self.auto_indent.is_some();
        let (newindent, do_si, no_si) = self.open_line_indent(
            self.win.line,
            &line,
            below,
            do_comments,
            None,
            trunc_line,
            0,
            false,
        );
        let cino = self.cino();
        let do_cindent = self.cindent_on()
            && self.in_cinkeys(if below { 0x101 } else { 0x102 }, b' ', true, &cino);
        let after_code =
            self.buf.opts.cindent && do_cindent && below && !self.has_format_option('/');
        let (prefix, leader_len, indent_len) = self.comment_prefix(
            self.win.line,
            &line,
            line.len(),
            newindent,
            do_comments,
            !below,
            false,
            after_code,
        );
        let saved_pi = self.copyindent_pi(indent_len);
        let indent = prefix;
        if no_si {
            self.si.did = false;
        }
        let lines_before = self.line_count();
        self.swap_batch += 1;
        if below {
            self.marks_below = true;
            self.line_add = Some(self.win.line + 1);
            self.edit_insert(self.line_end_offset(self.win.line), &format!("\n{indent}"));
            self.marks_below = false;
            self.win.line += 1;
        } else {
            self.line_add = Some(self.win.line);
            self.edit_insert(
                self.buf.doc.text().line_to_offset(self.win.line),
                &format!("{indent}\n"),
            );
        }
        self.swap_batch -= 1;
        // `open_line(FORWARD)` in Insert mode (the repeats of `3o`) also truncates the line above at the cursor.
        let head = (below && matches!(self.mode, Mode::Insert)).then(|| self.win.line - 1);
        if self.line_count() > lines_before {
            self.swap_ml_open_line(self.win.line, head);
        }
        // `Insstart` of `o` and `O` is the start of the new line, before its indent, and so is `'.`.
        if !matches!(self.mode, Mode::Insert) {
            let start = self.buf.doc.text().line_to_offset(self.win.line);
            self.set_ins_start(Some((self.win.line, 0)));
            self.set_dot(start);
        }
        // `open_line`: no `U` after adding a line.
        self.u_clearline();
        self.insert_at(graphemes::count(&indent));
        // `open_line`: `did_ai` with 'autoindent' or 'smartindent', whatever the indent, and with a comment leader.
        self.auto_indent = (ai || do_si || leader_len > 0).then_some(self.win.line);
        self.can_cindent = true;
        if do_cindent {
            self.do_c_expr_indent();
        }
        self.buf.opts.preserveindent = saved_pi;
    }

    /// Empties the cursor line if it only holds an unused auto indent (vim).
    /// `stop_insert`: if we just did an auto-indent, remove the white space from the end of the line (from the cursor on: in Virtual
    /// Replace mode the blanks of the line it typed over), and put the cursor back.
    fn stop_insert_ai(&mut self) {
        if self.auto_indent.take() != Some(self.win.line) || self.arrow_used {
            return;
        }
        // Don't strip if non-whitespace follows: setline() from a <Cmd> mapping or CursorHoldI autocmd may have inserted content.
        let strip_col = if self.gchar_cursor().is_none() {
            self.win.col.saturating_sub(1)
        } else {
            self.win.col
        };
        let line = self.buf.doc.text().line(self.win.line);
        if !line[graphemes::byte_of(&line, strip_col)..]
            .bytes()
            .all(|b| b == b' ' || b == b'\t')
        {
            return;
        }
        drop(line);
        let mut deleted = false;
        let prev_col = self.win.col;
        let cc = loop {
            if self.gchar_cursor().is_none() && self.win.col > 0 {
                self.win.col -= 1;
            }
            let cc = self.gchar_cursor();
            if !matches!(cc, Some(' ' | '\t')) {
                break cc;
            }
            let off = self.offset();
            self.edit_delete(off..off + 1);
            deleted = true;
        };
        if deleted {
            // Taking the indent away is a change (`changed_bytes`): `'.` goes there.
            self.set_dot(self.offset());
        }
        // put cursor back on the NUL
        if self.win.col < prev_col
            && cc.is_some()
            && self.win.col + 1 == self.line_chars(self.win.line)
        {
            self.win.col += 1;
        }
        self.win.want_set = true;
    }

    fn clear_auto_indent(&mut self) {
        if self.auto_indent.take() == Some(self.win.line)
            && self.line_chars(self.win.line) > 0
            && self.buf.doc.text().line(self.win.line).trim().is_empty()
        {
            let start = self.buf.doc.text().line_to_offset(self.win.line);
            self.edit_delete(start..self.line_end_offset(self.win.line));
            // Taking the indent away is a change (`changed_bytes`): `'.` goes there.
            self.set_dot(start);
            self.set_col(0);
        }
    }

    /// `op_delete`: a delete over line breaks that starts in the indent and ends at the end of a line takes whole lines
    /// (not in Visual mode).
    fn delete_rule(&self, op: char, from: Pos, to: Pos, kind: Kind) -> Kind {
        let (a, b) = sorted(from, to);
        if op == 'd' && kind != Kind::Linewise && a.0 != b.0 && self.takes_whole_lines(a, b, kind) {
            Kind::Linewise
        } else {
            kind
        }
    }

    /// The condition of `op_delete` that makes a charwise delete over lines linewise: nothing but blanks follows the end,
    /// and only blanks come before the start.
    fn takes_whole_lines(&self, a: Pos, b: Pos, kind: Kind) -> bool {
        let line = self.buf.doc.text().line(b.0);
        let from = b.1 + usize::from(kind == Kind::Inclusive);
        let rest: String = line.chars().skip(from).collect();
        rest.chars().all(|c| c == ' ' || c == '\t') && a.1 <= self.indent_of(a.0).chars().count()
    }

    /// The rule of `do_pending_operator` for an exclusive motion that ends in column 0 of a later line: it ends on the
    /// line before, at its last char (inclusive), or, when the start is in the indent, takes whole lines.
    fn exclusive_rule(&mut self, from: Pos, to: Pos, kind: Kind) -> (Pos, Pos, Kind) {
        let (a, b) = sorted(from, to);
        if mem::take(&mut self.no_adj_op_end) || kind != Kind::Exclusive || b.1 != 0 || b.0 <= a.0 {
            return (from, to, kind);
        }
        // `oap->end_adjusted`: a linewise delete or shift then keeps the cursor where the operator left it.
        self.end_adjusted = true;
        let before = b.0 - 1;
        let indent = self.indent_of(a.0).chars().count();
        if a.1 <= indent {
            self.end_col0 = true;
            // (The end keeps the start's column on the same line: the area is sorted by position.)
            return (
                a,
                (before, if before == a.0 { a.1 } else { 0 }),
                Kind::Linewise,
            );
        }
        match self.line_chars(before) {
            0 => (a, (before, 0), Kind::Exclusive),
            n => (a, (before, n - 1), Kind::Inclusive),
        }
    }

    /// `do_pending_operator`: an operator typed in Normal mode. With 'nostartofline' (Neovim's default) a linewise `d`,
    /// `<` or `>` goes back to the column the cursor wanted before it ran (`:d` and `:>` do not).
    fn operate_pending(&mut self, op: char, from: Pos, to: Pos, kind: Kind) {
        let old_col = self.old_col;
        let (sa, ea) = (
            mem::take(&mut self.op_start_add),
            mem::take(&mut self.op_end_add),
        );
        self.op_adds = if from <= to { (sa, ea) } else { (ea, sa) };
        self.op_start_cursor = (self.win.line, self.win.col);
        // `do_pending_operator`: `w_set_curswant = true`.
        self.win.want_set = true;
        let adjusted = mem::take(&mut self.end_adjusted);
        // `do_pending_operator`: the cursor is at the start of the region when the operator runs (what `uh_cursor` is).
        let start = sorted(from, to).0;
        if op != 'y' {
            (self.win.line, self.win.col) = start;
        }
        self.operate(op, from, to, kind);
        self.obj_nul = false;
        self.obj_nul_pos = None;
        // `op_tilde` does not move the cursor: a linewise `g~~` leaves it where the region started, not on the first non-blank.
        if kind == Kind::Linewise && case_fn(op).is_some() {
            self.win.line = start.0;
            self.set_col(start.1);
        }
        if kind == Kind::Linewise
            && !adjusted
            && matches!(op, 'd' | '<' | '>')
            && !self.global_opts.startofline
        {
            let (c, add, _) = self.getvpos(self.win.line, old_col);
            self.win.col = c;
            self.win.coladd = add;
            // `w_set_curswant` is set again: the next command takes the column where the cursor is now (checked against Neovim).
            self.win.want_set = true;
        }
    }

    fn operate(&mut self, op: char, from: Pos, to: Pos, kind: Kind) {
        // `op_delete`, `op_yank`: `valid_yank_reg(regname, true)` refuses the read-only registers.
        if matches!(op, 'd' | 'c' | 'y') && matches!(self.cur_reg, Some('.' | '%' | ':' | '/')) {
            self.cur_reg = None;
            return self.beep_flush();
        }
        // A delete leaves the cursor on the byte where it started, which may be inside a cluster that the delete made (`keep_cursor_byte`).
        let start = (op == 'd' && kind != Kind::Linewise && matches!(self.mode, Mode::Normal))
            .then(|| self.offset_of(sorted(from, to).0));
        self.operate_inner(op, from, to, kind);
        if let Some(off) = start
            && self.changed
            && self.cursor_near_arabic(off)
        {
            let off = off.min(self.buf.doc.text().len());
            let (l, c) = self.pos_of(off);
            if l == self.win.line {
                self.win.col = c.min(self.line_chars(l).saturating_sub(1));
            }
        }
    }

    /// Whether the chars next to byte `off` hold a lam or an alef, which can make a cluster of two chars.
    fn cursor_near_arabic(&self, off: usize) -> bool {
        let t = self.buf.doc.text();
        let (a, b) = (
            t.floor_char_boundary(off.saturating_sub(4)),
            t.floor_char_boundary((off + 4).min(t.len())),
        );
        t.slice(a..b)
            .chars()
            .any(|c| matches!(c, '\u{644}' | '\u{622}' | '\u{623}' | '\u{625}' | '\u{627}'))
    }

    /// `charwise_block_prep` + `yank_copy_line` with 'virtualedit': the text of lines `a..=b` a charwise operator yanks.
    fn virtual_yank_text(&self, a: Pos, b: Pos, kind: Kind, sa: usize, ea: usize) -> String {
        let incl = kind == Kind::Inclusive;
        let mut out = String::new();
        for l in a.0..=b.0 {
            if l > a.0 {
                out.push('\n');
            }
            let line = self.buf.doc.text().line(l);
            let plen = line.len();
            let mut startcol = 0usize;
            let mut startspaces = 0usize;
            if l == a.0 {
                startcol = self.line_byte(l, a.1).min(plen);
                // A Tab or a wide char with a `coladd` is partly selected: its blanks, then the text after it. Neovim's `startcol++`
                // moves one byte, into a wide char (NEOVIM_BUGS `virtualedit` 564): the whole char is skipped here.
                if sa > 0 && a.1 < self.line_chars(l) {
                    let (cs, e, _) = self.vcols_at((l, a.1));
                    let ce = e.saturating_sub(1);
                    if ce != cs {
                        let width = ce - cs + 1;
                        startspaces = width.saturating_sub(sa);
                        startcol = (startcol + self.cluster_len((l, a.1)).max(1)).min(plen);
                    }
                }
            }
            let mut endcol = plen;
            let mut endspaces = 0usize;
            let mut is_one = false;
            if l == b.0 {
                let b_byte = self.line_byte(l, b.1);
                let clen = if b.1 < self.line_chars(l) {
                    self.cluster_len((l, b.1)).max(1)
                } else {
                    0
                };
                let adjusted_tail = incl && clen > 1;
                let end_byte_adj = if adjusted_tail {
                    b_byte + clen - 1
                } else {
                    b_byte
                };
                let (cs, e, _) = self.vcols_at((l, b.1));
                let ce = e.saturating_sub(1);
                let at_end = b_byte >= plen;
                let inside = !adjusted_tail && b.1 < self.line_chars(l) && cs + ea < ce;
                if at_end || inside {
                    if a.0 == b.0 && a.1 == b.1 {
                        is_one = true;
                        startspaces =
                            (ea as isize - sa as isize + isize::from(incl)).max(0) as usize;
                        endcol = startcol;
                    } else {
                        endspaces = ea + usize::from(incl);
                        endcol = end_byte_adj.saturating_sub(usize::from(incl));
                    }
                } else {
                    endcol = end_byte_adj;
                }
            }
            let textlen = if is_one || startcol > endcol {
                0
            } else {
                endcol - startcol + usize::from(incl)
            };
            let from = startcol.min(plen);
            let n = textlen.min(plen.saturating_sub(from));
            out.push_str(&" ".repeat(startspaces));
            out.push_str(&String::from_utf8_lossy(&line.as_bytes()[from..from + n]));
            out.push_str(&" ".repeat(endspaces));
        }
        out
    }

    /// `op_delete` with 'virtualedit': break Tabs in the area and work out the bytes gone, with `coladd` taken into account.
    fn op_delete_virtual(
        &mut self,
        a: Pos,
        b: Pos,
        kind: Kind,
        sa: usize,
        ea: usize,
    ) -> Option<(Pos, Pos, Range<usize>)> {
        let line = a.0;
        let mut a = a;
        let mut b = b;
        let mut sa = sa;
        let mut ea = ea;
        let start_tab = a.1 < self.line_chars(line) && self.char_at(a) == '\t';
        let end_tab_first = b.1 < self.line_chars(b.0)
            && self.char_at(b) == '\t'
            && ea == 0
            && kind == Kind::Inclusive;
        if !start_tab && !end_tab_first && sa == 0 && ea == 0 {
            return None;
        }
        if start_tab {
            self.u_save_line(line);
            let endv = if a.0 == b.0 {
                Some(self.vvcol(b.0, b.1, ea).2)
            } else {
                None
            };
            let startv = self.vvcol(line, a.1, sa).2;
            self.win.line = line;
            self.win.col = a.1;
            self.win.coladd = sa;
            self.coladvance_force(startv);
            a = (line, self.win.col);
            sa = 0;
            if let Some(ev) = endv {
                let (c, ad, _) = self.coladvance2(line, false, true, ev);
                b = (line, c);
                ea = ad;
            }
        }
        if b.1 < self.line_chars(b.0)
            && self.char_at(b) == '\t'
            && ea == 0
            && kind == Kind::Inclusive
        {
            self.u_save_line(b.0);
            let endv = self.vvcol(b.0, b.1, ea).2;
            self.win.line = b.0;
            self.win.col = b.1;
            self.win.coladd = ea;
            self.coladvance_force(endv);
            b = (b.0, self.win.col);
            ea = 0;
        }
        self.win.line = a.0;
        self.win.col = a.1;
        if a.0 != b.0 {
            self.win.coladd = 0;
            let range = self.range(a, b, kind);
            return Some((a, b, range));
        }
        let line = a.0;
        self.win.coladd = if a.1 < self.line_chars(line) { 0 } else { sa };
        let line_len = self.buf.doc.text().line(line).len();
        let start_byte = self.line_byte(line, a.1);
        let end_byte = self.line_byte(line, b.1);
        let incl = kind == Kind::Inclusive;
        let end_len = if b.1 < self.line_chars(line) {
            self.cluster_len((line, b.1)).max(1)
        } else {
            0
        };
        let end_off = if incl { end_byte + end_len } else { end_byte };
        let mut n = end_off as isize - start_byte as isize;
        let end_check = if incl {
            end_off.saturating_sub(1)
        } else {
            end_byte
        };
        if ea != 0
            && end_check >= line_len.saturating_sub(1)
            && !(sa != 0 && end_check >= line_len.saturating_sub(1))
        {
            n += 1;
        }
        if n == 0 && sa != ea {
            n = 1;
        }
        if n <= 0 || start_byte >= line_len {
            return None;
        }
        let n = (n as usize).min(line_len - start_byte);
        if n == 0 {
            return None;
        }
        let off = self.buf.doc.text().line_to_offset(line) + start_byte;
        Some((a, b, off..off + n))
    }

    fn operate_inner(&mut self, op: char, from: Pos, to: Pos, kind: Kind) {
        let (sa, ea) = mem::take(&mut self.op_adds);
        let end_col0 = mem::take(&mut self.end_col0);
        let obj_incl = mem::take(&mut self.obj_incl);
        let virtual_op = self.virtual_active();
        // `zf` is never redone, and changes no text.
        if op == OP_FOLD {
            let (a, b) = sorted(from, to);
            self.fold_create(a.0 as i64 + 1, b.0 as i64 + 1);
            return;
        }
        // `do_pending_operator` calls `prep_redo` before the operator (not for `y`), even when it will find nothing to do.
        self.redo_force |= op != 'y';
        let (mut a, mut b) = sorted(from, to);
        // `empty_region_error`: with `E` in 'cpoptions' an operator on an empty region is an error: a beep and nothing done.
        let empty = ((kind == Kind::Exclusive && a == b)
            || (op == 'y' && kind == Kind::Inclusive && a == b && b.1 >= self.line_chars(b.0)))
            && !(virtual_op && sa != ea);
        if empty
            && self.buf.opts.cpoptions.contains('E')
            && (matches!(op, 'd' | 'y' | 'c') || case_fn(op).is_some())
        {
            self.redo_force = false;
            return self.vim_beep("operator");
        }
        // A linewise area on one line starts at `from`, column and all (the end has column 0, which `sorted` would put first).
        if kind == Kind::Linewise && from.0 == to.0 && self.replaying {
            a = from;
        }
        if matches!(op, '<' | '>') {
            self.shift(a.0, b.0, op == '>', 1, a.1, true);
            self.auto_format(false, true);
            return;
        }
        if matches!(op, OP_FORMAT | OP_FORMAT2) {
            self.op_format_operator(a, b, op == OP_FORMAT2, kind);
            return;
        }
        if op == OP_FUNCTION {
            let t = if kind == Kind::Linewise {
                "line"
            } else {
                "char"
            };
            if end_col0 {
                b.1 = 0;
            }
            // A linewise area is inclusive in Visual mode only (`oap->inclusive = true` of a Visual area).
            let inclusive = kind == Kind::Inclusive
                || (kind == Kind::Exclusive && obj_incl)
                || (kind == Kind::Linewise && self.op_visual);
            self.op_function((a, sa), (b, ea), t, inclusive);
            return;
        }
        if op == '=' {
            self.op_indent_operator(a, b, kind);
            return;
        }
        if op == '!' {
            // `op_colon`: the cursor is on the first line, so the range is `.`, then `$` or `.+N`; the command line waits for the command.
            let mut range = ".".to_string();
            if b.0 > a.0 {
                range.push_str(&if b.0 + 1 == self.line_count() {
                    ",$".to_string()
                } else {
                    format!(",.+{}", b.0 - a.0)
                });
            }
            self.bangredo = true;
            self.enter_line(Mode::Command(format!("{range}!")));
            return;
        }
        let (old_lines, regname) = (self.line_count() as i64, self.cur_reg);
        if let Some(f) = case_fn(op)
            && kind == Kind::Exclusive
            && a == b
        {
            // `op_tilde` goes one char back from the end of an exclusive area (`dec`) also when the area is empty: that is the char
            // under the cursor on the first line, or the end of the line before, so the rest of the cursor line is changed.
            let end = if b.1 > 0 {
                (b.0, b.1 - 1)
            } else if b.0 > 0 {
                (b.0 - 1, self.line_chars(b.0 - 1))
            } else {
                b
            };
            let len = self.line_chars(a.0);
            let stop = if end.0 == a.0 {
                (end.1 + 1).min(len)
            } else {
                len
            }
            .max(a.1);
            let range = self.range(a, (a.0, stop), Kind::Exclusive);
            let old = self.buf.doc.text().slice(range.clone()).into_owned();
            let s = f(&old);
            let changed = s != old;
            self.u_save_lines(a.0, a.0);
            let tick = self.buf.changedtick;
            let start_off = self.offset_of(a);
            self.edit_replace(range, &s);
            self.buf.changedtick = tick + u64::from(changed);
            self.set_op_marks(start_off, self.mark_off(end.0, end.1));
            if changed {
                self.set_dot(start_off);
            }
            (self.win.line, self.win.col) = a;
            self.win.want_set = true;
            // `oap->line_count` is 1 for an empty area.
            if self.buf.opts.report < 1 {
                self.info("1 line changed".to_string());
            }
            return;
        }
        let mut range = self.range(a, b, kind);
        // The byte column of the start in the line as it is now: a linewise delete leaves that column in the marks.
        // (A redone `V` area starts at the cursor column, which may be past the end of the line: Neovim keeps it in the marks.)
        let a_byte = self.line_byte(a.0, a.1.min(self.line_chars(a.0)))
            + a.1.saturating_sub(self.line_chars(a.0));
        let (start_off, end_pos_off) = (range.start, self.offset_of(b));
        if let Some(f) = case_fn(op) {
            let s = f(&self.buf.doc.text().slice(range.clone()));
            // `op_tilde`: `'[` and `']` are the start and the last char (a line: its last byte, below).
            let end = self.range_last_char(&range, kind, end_pos_off);
            let changed = self.buf.doc.text().slice(range.clone()) != s;
            // `op_tilde`.
            self.u_save_lines(a.0, b.0);
            let tick = self.buf.changedtick;
            self.edit_replace(range, &s);
            // `changed_lines` only when a char changed.
            self.buf.changedtick = tick + u64::from(changed);
            if kind == Kind::Linewise {
                // `op_tilde`: the end of a line is its length less one, a byte that may be inside a multibyte char.
                let len = self.buf.doc.text().line(b.0).len();
                self.set_op_marks_bytes((a.0, 0), (b.0, len.saturating_sub(1)));
            } else if kind == Kind::Exclusive && b.1 == 0 && b.0 > a.0 {
                // An exclusive end at the start of a line goes back with `dec` onto the NUL of the line before.
                let nul = self.buf.doc.text().line(b.0 - 1).len();
                self.set_op_marks_bytes((a.0, a_byte), (b.0 - 1, nul));
            } else {
                self.set_op_marks(start_off, end);
            }
            if changed {
                self.set_dot(start_off);
            }
            self.win.line = a.0;
            if kind != Kind::Linewise {
                self.set_col(a.1);
            } else {
                // A line operator leaves the cursor on the first non-blank.
                let c = self
                    .first_non_blank(a.0)
                    .min(self.line_chars(a.0).saturating_sub(1));
                self.set_col(c);
            }
            // `op_tilde`: "N lines changed" over 'report' lines.
            let lines = b.0 - a.0 + 1;
            if lines > self.buf.opts.report {
                self.info(format!(
                    "{lines} line{} changed",
                    if lines == 1 { "" } else { "s" }
                ));
            }
            return;
        }
        // `op_delete` has nothing to do in a buffer with no lines (`ML_EMPTY`): the registers stay.
        if op == 'd' && self.buf.doc.text().is_empty() && self.buf.undo.empty {
            return;
        }
        let buf_is_empty = op == 'd' && kind == Kind::Linewise && self.buf.doc.text().is_empty();
        // `op_delete` does nothing for an empty region (`d{` on the first line).
        let virtual_candidate = matches!(op, 'd' | 'c')
            && kind != Kind::Linewise
            && virtual_op
            && (sa > 0
                || ea > 0
                || self.char_at(a) == '\t'
                || (kind == Kind::Inclusive && self.char_at(b) == '\t'));
        if op == 'd' && kind != Kind::Linewise && range.is_empty() && !virtual_candidate {
            // ... but an empty exclusive region (`oap->empty`) saves the line for undo, so the change still has a step; an inclusive one
            // on an empty line (`D`, `d$`) is the "trying to delete in an empty line" check, which comes before any saving.
            if kind != Kind::Inclusive {
                self.u_save_line(a.0);
            }
            self.win.want_set = true;
            return;
        }
        // `op_change` calls it first: an empty region yanks nothing, and Insert mode starts all the same.
        // (`oap->empty` is for an exclusive range; an inclusive one on an empty line still yanks the empty text.)
        let empty_change =
            op == 'c' && kind == Kind::Exclusive && range.is_empty() && !self.obj_nul;
        let yank_range = range.clone();
        let mut yanked = self.buf.doc.text().slice(range.clone()).into_owned();
        if kind == Kind::Linewise {
            yanked.push('\n');
        }
        if virtual_op && matches!(op, 'y' | 'd' | 'c') && kind != Kind::Linewise {
            yanked = self.virtual_yank_text(a, b, kind, sa, ea);
        }
        // `op_delete` has nothing to do in a buffer with no lines (`ML_EMPTY`), also for `c`: no register is set.
        let ml_empty_change = op == 'c'
            && kind == Kind::Linewise
            && self.buf.doc.text().is_empty()
            && self.buf.undo.empty;
        if !empty_change && !ml_empty_change {
            self.store_reg(
                yanked,
                if kind == Kind::Linewise {
                    RegKind::Line
                } else {
                    RegKind::Char
                },
                op,
                kind == Kind::Inclusive || (self.op_visual && kind == Kind::Linewise),
            );
        }
        // `op_delete` with 'virtualedit': break the Tabs the area includes and count the coladd into the chars deleted.
        if matches!(op, 'd' | 'c')
            && kind != Kind::Linewise
            && virtual_op
            && let Some((na, nb, nr)) = self.op_delete_virtual(a, b, kind, sa, ea)
        {
            a = na;
            b = nb;
            range = nr;
        }
        // `op_delete`: "When deleted a char in the line, reset coladd." (`gchar_cursor() != NUL`).
        if matches!(op, 'd' | 'c')
            && kind != Kind::Linewise
            && virtual_op
            && a.0 == b.0
            && a.1 < self.line_chars(a.0)
        {
            self.win.coladd = 0;
        }
        let tick0 = self.buf.changedtick;
        match (op, kind) {
            ('y', Kind::Linewise) => {
                // The cursor goes to where the operator started (`oap->start`).
                self.win.line = a.0;
                let len = self.line_chars(a.0);
                let limit = if self.virtual_active() || self.ve_flags() & options::VE_ONEMORE != 0 {
                    len
                } else {
                    len.saturating_sub(1)
                };
                self.win.col = a.1.min(limit);
                if self.op_visual {
                    self.win.coladd = 0;
                }
            }
            ('d', Kind::Linewise) => {
                // The last line has no `\n` after it: take the one before.
                let Range { start, end } = range;
                let range = if end < self.buf.doc.text().len() {
                    start..end + 1
                } else {
                    start.saturating_sub(1)..end
                };
                // `del_lines` leaves the one empty line of a buffer as it is (`buf_is_empty`, 0.13): no undo step, no change.
                if !buf_is_empty {
                    self.u_savedel(a.0 + 1, b.0 - a.0 + 1);
                    self.line_del = Some((a.0, b.0 - a.0 + 1));
                    self.edit_delete(range);
                }
                // `op_delete`: "`U` is not possible after `dd`".
                self.u_clearline();
                self.win.line = a.0.min(self.line_count() - 1);
                // `check_cursor_lnum`: a closed fold at the end of the file puts the cursor in its first line.
                if a.0 >= self.line_count() {
                    self.fold_adjust_cursor();
                }
                // `beginline(BL_WHITE | BL_FIX)`: not on the NUL of a line of blanks.
                self.set_col(
                    self.first_non_blank(self.win.line)
                        .min(self.line_chars(self.win.line).saturating_sub(1)),
                );
                // `beginline(BL_WHITE | BL_FIX)` ends with `adjust_skipcol`, with the cursor on the first non-blank.
                self.adjust_skipcol();
            }
            ('c', Kind::Linewise) => {
                // Autoindent: the first line keeps its indent.
                // (`op_delete` of a change keeps the indent as it is: `beginline(BL_WHITE)` and `truncate_line`.)
                // (Without 'autoindent' the cursor goes to column 0 and the whole line goes.)
                let ai = self.buf.opts.autoindent;
                let indent = if ai {
                    self.indent_of(a.0)
                } else {
                    String::new()
                };
                // `op_delete` of a change: the lines after the first are deleted, then the first is saved.
                if b.0 > a.0 {
                    self.u_savedel(a.0 + 2, b.0 - a.0);
                }
                // The lines after the first are gone by now. `u_save_cursor()` keeps the line for `U`, then `cc` clears it for 2 lines.
                self.u_saveline(a.0);
                self.u_savecommon_lc(a.0, a.0 + 2, 0, self.line_count() - (b.0 - a.0));
                // `op_delete` of a change: `del_lines` takes the lines after the first (`deleted_lines_mark`), the first stays.
                // The folds are updated twice, as `del_lines` (the first line still has its text) and `truncate_line` do.
                let two_step = b.0 > a.0 && self.fold_iems_any();
                let first_text = two_step.then(|| {
                    (
                        self.buf.doc.text().clone(),
                        self.buf.doc.text().line(a.0).to_string(),
                    )
                });
                self.fold_update_off += u32::from(two_step);
                self.marks_manual = true;
                let nothing_to_cut = range.start + indent.len() >= range.end;
                let orig = self.buf.doc.text().clone();
                self.edit_delete(range.start + indent.len()..range.end);
                self.marks_manual = false;
                // `truncate_line` reports the line as changed (`changed_bytes`) also when there was nothing to cut: the folds are updated.
                if nothing_to_cut && b.0 == a.0 {
                    self.fold_changed(a.0 as i64 + 1, a.0 as i64 + 1);
                }
                // `U` is not possible after `2cc`.
                if b.0 > a.0 {
                    self.u_clearline();
                }
                self.mark_adjust(a.0 + 1, b.0 - a.0, None, -((b.0 - a.0) as isize));
                // `deleted_lines_mark`: the rows after the first go (the edit above ran with the marks manual).
                if b.0 > a.0 {
                    let (s0, e0) = (orig.line_to_offset(a.0 + 1), orig.line_end(b.0) + 1);
                    self.sign_op(sign::SignOp::Splice {
                        start: (a.0 + 1, 0),
                        old: (b.0 - a.0, 0),
                        new: (0, 0),
                        by: sign::By::new(s0, e0 - s0, 0),
                    });
                }
                // `truncate_line`: the rest of the first line goes (`del_bytes`).
                let cut = orig.line(a.0).len() - indent.len();
                if cut > 0 && !nothing_to_cut {
                    self.sign_op(sign::SignOp::Splice {
                        start: (a.0, indent.len()),
                        old: (0, cut),
                        new: (0, 0),
                        by: sign::By::new(orig.line_to_offset(a.0) + indent.len(), cut, 0),
                    });
                }
                if let Some((text, line)) = first_text {
                    self.fold_update_off -= 1;
                    let (cur, start) = (self.buf.doc.text().clone(), text.line_to_offset(a.0));
                    let mid = format!(
                        "{}{line}{}",
                        cur.slice(0..start),
                        cur.slice(start + cur.line(a.0).len()..cur.len())
                    );
                    // `changed_lines(lnum + 1, 0, lnum + 1 + n, -n)`: `foldUpdate` gets the line below the first and the first.
                    self.fold_changed_in(mid, a.0 as i64 + 2, a.0 as i64 + 1);
                    self.fold_changed(a.0 as i64 + 1, a.0 as i64 + 1);
                }
                // `del_lines` of the lines after the first, then `truncate_line`.
                self.buf.changedtick = tick0 + if b.0 > a.0 { 2 } else { 1 };
                // `truncate_line` is a change (`changed_bytes`) also when the line has nothing past its indent.
                let off = self.mark_off(a.0, graphemes::count(&indent));
                self.set_dot(off);
                self.win.line = a.0;
                self.insert_at(graphemes::count(&indent));
                // `op_delete`: `did_ai` with 'autoindent', whatever the indent.
                self.auto_indent = ai.then_some(a.0);
                // `op_change`: like opening a new line, do smart indent
                self.si.can = self.may_do_si();
                // `op_change` of a line-wise change: `fix_indent`.
                if self.cindent_on() {
                    self.do_c_expr_indent();
                    // `edit()` starts after `fix_indent`: `Insstart` is where the reindent left the cursor.
                    self.set_ins_start(Some((self.win.line, self.win.col)));
                }
            }
            _ => {
                if op != 'y' {
                    // `op_delete`: an empty region only prepares the undo for `op_change`; within a line the line is saved, over line breaks
                    // the lines with the text after the end.
                    let saved = if a.0 == b.0 || range.is_empty() {
                        self.u_save_line(a.0)
                    } else {
                        self.u_save_lines(a.0, b.0)
                    };
                    // `u_save() == FAIL` (`E565` under the text lock): the register is written, the text stays.
                    if !saved && self.scripts.textlock > 0 {
                        return;
                    }
                    self.marks_chardel = true;
                    // `del_bytes(.., fixpos)`: a delete up to the end of the line moves the cursor left before it reports the change.
                    self.del_fixpos = op == 'd'
                        && !virtual_op
                        && a.0 == b.0
                        && !matches!(self.mode, Mode::Visual(_));
                    // Over line breaks the folds of the methods that follow the text are updated after each of the steps below.
                    let steps = a.0 != b.0
                        && !range.is_empty()
                        && self.fold_iems_any()
                        && self.buf.doc.text().offset_to_line(range.start)
                            != self.buf.doc.text().offset_to_line(range.end);
                    let before = steps.then(|| self.buf.doc.text().clone());
                    if steps {
                        self.fold_update_off += 1;
                        self.fold_adjust_defer = Some(Vec::new());
                    }
                    // `del_bytes(.., use_delcombine)`: a plain `d` of at most one cluster in a line.
                    let range = if op == 'd' && a.0 == b.0 && !matches!(self.mode, Mode::Visual(_))
                    {
                        self.delcombine(range.clone()).unwrap_or(range)
                    } else {
                        range
                    };
                    // `del_bytes` of the end line counts only when it deletes something (`col < oldlen`, `n != 0`).
                    let end_del_tick = u64::from(
                        a.0 != b.0
                            && !self.buf.doc.text().line(b.0).is_empty()
                            && (kind == Kind::Inclusive || b.1 > 0),
                    );
                    if !range.is_empty() || !virtual_op {
                        self.edit_delete(range.clone());
                        if let Some(before) = before {
                            self.fold_update_off -= 1;
                            let deferred = self.fold_adjust_defer.take().unwrap_or_default();
                            self.fold_charwise_delete(&before, range, deferred);
                        }
                    }
                    self.del_fixpos = false;
                    self.marks_chardel = false;
                    // Over line breaks: `truncate_line`, `del_lines` of the lines between (when there are any), `del_bytes` and
                    // `do_join` (two); within a line one `del_bytes`.
                    if a.0 != b.0 {
                        self.buf.changedtick = tick0 + 3 + u64::from(b.0 - a.0 > 1) + end_del_tick;
                        // `do_join`: the cursor is left on the joined line with no virtual offset.
                        self.win.coladd = 0;
                        self.win.want_set = true;
                    }
                }
                self.win.line = a.0;
                self.set_col(a.1);
                if matches!(op, 'd' | 'c')
                    && kind != Kind::Linewise
                    && self.win.col == a.1
                    && sa == 0
                    && self.win.coladd == 1
                {
                    // `x` on the right half of a wide char (the start's `coladd` was not valid): the cursor keeps no offset.
                    self.win.coladd = 0;
                }
                if op == 'y' {
                    // `op_yank`: the cursor stays on the start of the area, virtual offset and all.
                    self.win.coladd = sa;
                }
                if op == 'c' {
                    self.enter_insert();
                }
            }
        }
        // `op_delete` formats the paragraph after a charwise delete, before it reports the lines (`msgmore`).
        if op == 'd' && kind != Kind::Linewise {
            self.auto_format(false, true);
        }
        // `op_yank` sets `'[` and `']` to the text (a line: from its start to its end), `op_delete` to where it was.
        if op == 'y' {
            let (s, e) = if kind == Kind::Linewise {
                (self.mark_off(a.0, 0), self.line_end_offset(b.0))
            } else if kind == Kind::Exclusive && yank_range.is_empty() {
                // `op_yank_reg`: `decl(&b_op_end)` of an empty region steps back, over a line break too.
                let e = if a.1 > 0 {
                    self.mark_off(a.0, a.1 - 1)
                } else if a.0 > 0 {
                    self.last_char_off(a.0 - 1)
                } else {
                    start_off
                };
                (start_off, e)
            } else {
                (
                    start_off,
                    self.range_last_char(&yank_range, kind, end_pos_off),
                )
            };
            // An inclusive end is the last byte of its char (`do_pending_operator`: `end.col += len - 1`).
            // (A motion that ended on the NUL of a line was made inclusive on its last char by `adjust_cursor`.)
            let at_nul = kind == Kind::Exclusive && b.1 > 0 && b.1 >= self.line_chars(b.0);
            let extra = if (kind == Kind::Inclusive || at_nul) && !yank_range.is_empty() {
                self.cluster_len(self.pos_of(e)).saturating_sub(1)
            } else {
                0
            };
            let (sp, ep) = (self.pos_of(s), self.pos_of(e));
            if kind == Kind::Linewise {
                // `op_yank`: a line yank ends at `MAXCOL`.
                self.set_op_marks_bytes((a.0, 0), (b.0, 2147483647));
            } else if self.obj_nul && !yank_range.is_empty() {
                // The line break is yanked with the text; `']` is the NUL's position, or the last char before it.
                let e = self.obj_nul_pos.map_or(yank_range.end, |p| {
                    self.mark_off(p.0, p.1.saturating_sub(1))
                });
                self.set_op_marks(s, e);
            } else if yank_range.is_empty() && self.obj_nul {
                // An empty yank: `'[` and `']` are both where it started.
                self.set_op_marks(start_off, start_off);
            } else if extra > 0 {
                let (sb, eb) = (self.line_byte(sp.0, sp.1), self.line_byte(ep.0, ep.1));
                self.set_op_marks_bytes((sp.0, sb), (ep.0, eb + extra));
            } else {
                self.set_op_marks(s, e);
            }
        } else if op == 'd' || op == 'c' {
            if kind == Kind::Linewise && op == 'd' {
                self.put_op_mark(
                    '[',
                    buffers::Mark {
                        line: a.0,
                        col: a_byte,
                        coladd: 0,
                    },
                );
                self.put_op_mark(
                    ']',
                    buffers::Mark {
                        line: a.0,
                        col: a_byte,
                        coladd: 0,
                    },
                );
            } else {
                self.put_mark('[', a.0, a.1);
                self.put_mark(']', a.0, a.1);
            }
            // `del_lines` or `do_join` made the last change: the line after the start of a delete over line breaks.
            if (kind == Kind::Linewise && op == 'd' && !buf_is_empty)
                || (kind != Kind::Linewise && b.0 > a.0)
            {
                self.put_mark('.', if kind == Kind::Linewise { a.0 } else { a.0 + 1 }, 0);
                self.dot_set = true;
            }
        }
        if op == 'y' {
            // `op_yank`: a message when more than 'report' lines were yanked (a charwise one in one line counts none).
            let lines = if kind != Kind::Linewise && a.0 == b.0 {
                0
            } else {
                b.0 - a.0 + 1
            };
            // `op_yank` returns at once for the black hole register: no message.
            if lines > self.buf.opts.report && regname != Some('_') {
                let into = regname.map_or_else(String::new, |c| format!(" into \"{c}"));
                self.info(format!(
                    "{lines} line{} yanked{into}",
                    if lines == 1 { "" } else { "s" }
                ));
            }
            self.yank_post_fire();
        } else {
            // `op_delete` ends with the report of the lines it took away. Taking them all leaves
            // "--No lines in buffer--" to be shown at the next redraw, which keeps the report back
            // (`keep_msg`): it is no message of the command, a `:redir` does not get it.
            self.ml_empty = op != 'c'
                && kind == Kind::Linewise
                && (b.0 - a.0 + 1) as i64 == old_lines
                && !buf_is_empty;
            // `del_lines` of the last line: `ml_delete` leaves the buffer `ML_EMPTY`.
            if self.ml_empty {
                self.buf.undo.empty = true;
            }
            // `deleted_lines_mark` of the only line: the edit has no line break, so `adjust_marks` saw none.
            if op == 'd' && self.ml_empty && old_lines == 1 {
                self.mark_adjust(0, 1, None, -1);
                // The folds were updated by the edit, before `mark_adjust` took the fold of the line away: `changed_lines` comes after it.
                self.fold_changed(1, 0);
                // ... and its `changed_lines(1, 0, ..)` puts `'.` on the line that is left.
                self.put_mark('.', 0, 0);
                self.dot_set = true;
            }
            // (`set_keep_msg` keeps nothing under `:silent`: then the report is given.)
            if self.ml_empty && old_lines > 1 && self.scripts.msg_silent == 0 {
                let keep = self.buf.opts.msg_history;
                self.msgs.show_with(
                    messages::Level::Info,
                    "--No lines in buffer--".into(),
                    keep,
                    false,
                );
                // `ml_delete_int`: `set_keep_msg`, so a "more lines" message that follows is not shown over it.
                self.keep_msg = Some((self.msgs.seq, false));
            } else {
                self.msgmore(self.line_count() as i64 - old_lines);
            }
        }
        if op == 'c' {
            self.format_after_insert = true;
        } else if op == 'd'
            && kind == Kind::Linewise
            && self.has_format_option('a')
            && self.u_save_cursor()
        {
            self.auto_format(false, true);
        }
    }

    /// `>`/`<`: moves the indent of lines by `times` × `shiftwidth` columns (a tab counts `tabstop`),
    /// rewritten as `expandtab` says; empty lines are untouched.
    fn shift(
        &mut self,
        first: usize,
        last: usize,
        right: bool,
        times: usize,
        start_col: usize,
        curs_top: bool,
    ) -> usize {
        // `op_shift`: the cursor column goes with the loop: an empty line is column 0, a line whose indent changes the
        // length of its new indent (`set_indent`); a line already right (`set_indent` returns early) leaves it.
        let mut col = self.win.col;
        let mut any = false;
        // `'[` is `oap->start`, a byte column that is not moved by the shift.
        let start_byte = self.line_byte(first, start_col);
        // `op_shift`.
        let tick = self.buf.changedtick;
        self.u_save_lines(first, last);
        let snap = self.buf.doc.text().clone();
        // `shift_line(.., call_changed_bytes = false)`: the folds are updated by the `changed_lines` at the end, after `foldOpenCursor`.
        self.fold_update_off += 1;
        for (l, line) in lines_between(&snap, first, last) {
            if line.is_empty() {
                col = 0;
                continue;
            }
            let blanks = line.len() - line.trim_start_matches([' ', '\t']).len();
            let cols = self.buf.opts.indent_width(&line[..blanks]);
            let indent = self.buf.opts.indent_from(
                &line[..blanks],
                self.buf
                    .opts
                    .shift_indent(cols, right, times, self.buf.opts.shiftround),
            );
            if line[..blanks] == indent {
                continue;
            }
            col = indent.chars().count();
            let start = self.buf.doc.text().line_to_offset(l);
            // `set_indent`: one splice of the whole old indent by the new one.
            self.splice_as = Some((start, blanks, indent.len()));
            self.edit_replace(start..start + blanks, &indent);
            any = true;
        }
        // `changed_lines(first, 0, ..)`, also when no line changed: `'.` is the start of the first line.
        let _ = any;
        let off = self.mark_off(first, 0);
        self.set_dot(off);
        // `changed_lines` is the one change `op_shift` makes, whatever the number of lines it rewrote.
        self.buf.changedtick = tick + 1;
        // `op_shift`: `'[` is where the operator started, `']` the last char of the last line.
        // `']` is the last byte of the last line (`strlen - 1`).
        let end_byte = self.buf.doc.text().line(last).len().saturating_sub(1);
        self.set_op_marks_bytes((first, start_byte), (last, end_byte));
        // `beginline(BL_SOL | BL_FIX)` with 'nostartofline' leaves `w_curswant` alone.
        self.win.line = first;
        self.win.col = self.first_non_blank(first);
        if !self.global_opts.startofline && curs_top {
            // `beginline(BL_SOL | BL_FIX)` with 'nostartofline' is `coladvance(w_curswant)`.
            self.win.col = self.coladvance(first, self.win.want_col);
        }
        if self.global_opts.startofline && curs_top {
            // `op_shift` with `curs_top`: `beginline(BL_SOL | BL_FIX)` goes to the first non-blank (`:>` has no such call).
            self.win.col = self
                .first_non_blank(first)
                .min(self.line_chars(first).saturating_sub(1));
            self.win.want_set = true;
        }
        // The cursor line is not in a closed fold: the first line for `>>` (`curs_top`), the last one for `:>`.
        let cursor_line =
            std::mem::replace(&mut self.win.line, if curs_top { first } else { last });
        self.fold_open_cursor();
        self.win.line = cursor_line;
        self.fold_update_off -= 1;
        self.fold_changed(first as i64 + 1, last as i64 + 1);
        // `op_shift`: a message when more than 'report' lines were shifted.
        let count = last - first + 1;
        if count > self.buf.opts.report {
            let (op, t) = (
                if right { '>' } else { '<' },
                if times == 1 { "" } else { "s" },
            );
            let text = format!(
                "{count} line{} {op}ed {times} time{t}",
                if count == 1 { "" } else { "s" }
            );
            self.info(text.clone());
            // `msg_keep(.., true, ..)`: the message is shown again after the redraw, and no "more lines" message goes over it.
            self.set_keep_msg(&text, false);
        }
        col
    }

    /// Joins `times` lines below the cursor line to it; `spaces`: drop their leading blanks and
    /// put one space between (`J`), else just remove the line breaks (`:j!`).
    /// `nv_join`: a count past the end of the text joins what is there, but not when that is one line only.
    fn join_cmd_normal(&mut self, n: usize, spaces: bool) {
        let count0 = n.max(2);
        let left = self.line_count() - self.win.line;
        let count0 = if count0 > left {
            if count0 <= 2 {
                // `nv_join`: nothing to join with.
                self.beep_flush();
                return;
            }
            left
        } else {
            count0
        };
        self.join(count0 - 1, spaces);
    }

    /// The pending keys as `parse` reads them: with 'tildeop' a `~` of Normal mode is an operator (`nv_tilde`).
    pub(super) fn npending(&self) -> std::borrow::Cow<'_, str> {
        if self.buf.opts.tildeop && self.mode == Mode::Normal {
            parse::tilde_op(&self.pending)
        } else {
            std::borrow::Cow::Borrowed(&self.pending)
        }
    }

    fn join(&mut self, times: usize, spaces: bool) {
        let first = self.win.line;
        // `do_join`: `changed_lines` for the joined line and `deleted_lines_mark` for the ones gone, however many.
        let tick = self.buf.changedtick;
        // `do_join`: the lines joined are saved.
        self.u_save_lines(first, (first + times).min(self.line_count() - 1));
        let first_len = self.buf.doc.text().line(first).len();
        let mut joined = false;
        let mut n_joined = 0;
        let lines_before = self.line_count();
        // `endcurr1` and `endcurr2`: the last two chars of the text joined so far.
        let last2 = |t: &str| {
            let mut it = t.chars().rev();
            (it.next(), it.next())
        };
        let (mut prev_end, mut prev_end2) = last2(self.buf.doc.text().line(first).as_ref());
        self.swap_batch += 1;
        // `do_join`: the folds are updated twice, by `changed_lines` of the joined line (the lines below it still there, the folds
        // not yet moved) and by `del_lines`.
        let two_step = self.fold_iems_any();
        let before_text = self.buf.doc.text().clone();
        if two_step {
            self.fold_update_off += 1;
            self.fold_adjust_defer = Some(Vec::new());
        }
        // `do_join`: with 'formatoptions' `j` the comment leader of a line that follows a comment line goes.
        let remove_comments = self.has_format_option('j');
        let mut prev_was_comment = false;
        if remove_comments {
            prev_was_comment = self
                .skip_comment(&self.buf.doc.text().line(first), false, spaces, true)
                .1;
        }
        for _ in 0..times {
            if self.win.line + 1 >= self.line_count() {
                break;
            }
            let off = self.line_end_offset(self.win.line);
            let next = self.buf.doc.text().line(self.win.line + 1).to_string();
            let mut cut = 0;
            if remove_comments {
                let (len, is_comment) = self.skip_comment(&next, prev_was_comment, spaces, true);
                cut = len;
                prev_was_comment = if prev_was_comment {
                    is_comment
                } else {
                    self.skip_comment(&next, false, spaces, true).1
                };
            }
            let rest = &next[cut..];
            let trimmed = if spaces {
                rest.trim_start_matches([' ', '\t'])
            } else {
                rest
            };
            let blanks = next.len() - trimmed.len();
            // `do_join`: a space goes between the lines unless the next one is empty or starts with `)`, the text so far is empty, or the
            // line before it (`endcurr1`: an empty one has none) ends in a Tab or a space; 'formatoptions' `M` and `B` keep it off between
            // multibyte chars. With 'joinspaces' one more follows a `.`, `?` or `!` (before a space that ends the line too).
            let ended = self
                .buf
                .doc
                .text()
                .slice(self.buf.doc.text().line_to_offset(self.win.line)..off);
            let mut cond = spaces
                && !trimmed.is_empty()
                && !trimmed.starts_with(')')
                && !ended.is_empty()
                && prev_end != Some('\t');
            if cond {
                let (c, e) = (
                    trimmed.chars().next().map_or(0, u32::from),
                    prev_end.map_or(0, u32::from),
                );
                cond = (!self.has_format_option('M') || (c < 0x100 && e < 0x100))
                    && (!self.has_format_option('B')
                        || (c < 0x100 && !utf_eat_space(e))
                        || (e < 0x100 && !utf_eat_space(c)));
            }
            let mut n_spaces = 0;
            if cond {
                let mut e1 = prev_end;
                if e1 == Some(' ') {
                    e1 = prev_end2;
                } else {
                    n_spaces += 1;
                }
                if self.buf.opts.joinspaces && matches!(e1, Some('.' | '?' | '!')) {
                    n_spaces += 1;
                }
            }
            (prev_end, prev_end2) = last2(trimmed);
            let col = self.line_chars(self.win.line);
            // One edit: `do_join` moves the marks of the second line by where its text ends up.
            self.marks_join = true;
            self.splice_as = Some((off, 1 + blanks, n_spaces));
            self.edit_replace(off..off + 1 + blanks, &" ".repeat(n_spaces));
            self.splice_as = None;
            self.marks_join = false;
            self.set_col(col);
            joined = true;
            n_joined += 1;
        }
        self.swap_batch -= 1;
        // ('nomodifiable' joins a copy: nothing changed.)
        if joined && self.line_count() + n_joined == lines_before {
            self.swap_ml_join(first, n_joined);
        }
        if two_step {
            self.fold_update_off -= 1;
            // `do_join` deletes the joined lines with one `del_lines`, so one `foldMarkAdjust` for all of them; rim joins them one by one,
            // each deleting the line that follows the first one.
            let mut deferred: Vec<FoldAdjust> = Vec::new();
            for c in self.fold_adjust_defer.take().unwrap_or_default() {
                match deferred.last_mut() {
                    Some(last) if last.2.is_none() && c.2.is_none() && last.0 == c.0 => {
                        last.1 += c.1 - c.0 + 1;
                        last.3 += c.3;
                    }
                    _ => deferred.push(c),
                }
            }
            if joined {
                let l = first as i64 + 1;
                let line = self.buf.doc.text().line(first).to_string();
                let (s, e) = (
                    before_text.line_to_offset(first),
                    before_text.line_to_offset(first) + before_text.line(first).len(),
                );
                let mid = format!(
                    "{}{line}{}",
                    before_text.slice(0..s),
                    before_text.slice(e..before_text.len())
                );
                self.fold_changed_in(mid, l, l);
                // `del_lines`: when the cursor line (the first joined one, moved down by one) is past the end, `check_cursor_lnum`
                // looks for a closed fold at the end while the folds have not moved yet; a fold that reaches past the end is `E315`.
                if first + 1 >= self.line_count() {
                    let _ = self.has_folding(self.line_count() as i64);
                    self.flush_fold_errors();
                }
                for (a, b, amount, after) in deferred {
                    self.fold_mark_adjust(a, b, amount, after);
                }
                self.fold_changed(l + 1, l);
            }
        }
        // `do_join`: `'[` is where the first line ended, `']` the end of the joined line, `'.` the line that went.
        if joined {
            let start = self.buf.doc.text().line_to_offset(first);
            self.set_op_marks(start + first_len, self.line_end_offset(first));
            // `changed_lines(lnum, currsize)` for the first line, then `del_lines` reports the line that went: two turns at
            // the change list, the first after `mark_col_adjust` moved the entries of the joined lines.
            self.put_mark('.', first, first_len);
            self.add_change();
            self.put_mark('.', first + 1, 0);
            self.add_change();
            self.dot_set = true;
            self.buf.changedtick = tick + 2;
        } else if times == 0 {
            // `do_join` of one line (`3J` on the last line): the cursor goes to the column where "the last join" would be, 0.
            self.set_col(0);
            // ... and the marks are at its end.
            let end = self.line_end_offset(first);
            self.set_op_marks(end, end);
            self.set_dot(end);
        }
        self.win.coladd = 0;
    }

    /// `put_do_autocmd` of `do_put`: the `v:event` contents of register `name` (`reg`, None when it holds nothing). A special
    /// register (`get_spec_reg`) is one charwise line, cut at its first line break (`=` puts a NUL there before the event).
    fn put_contents(name: Option<char>, reg: Option<&Reg>) -> Option<(Vec<String>, String)> {
        let reg = reg?;
        match name {
            Some('%' | '#' | ':' | '/' | '=') => Some((
                vec![reg.text.split('\n').next().unwrap_or("").into()],
                "v".into(),
            )),
            _ => Some(reg.event_contents()),
        }
    }

    /// `TextPutPre` and `TextPutPost` of a put of the `.` register: the text is stuffed, so both come before it is put.
    fn put_dot_events(&mut self, after: bool, n: usize, visual: bool) {
        let c = self.reg('.').map(|r| (vec![r.text.repeat(n)], "v".into()));
        self.textput(false, Some('.'), c.clone(), after, visual);
        self.textput(true, Some('.'), c, after, visual);
    }

    /// The start of `do_put`: `'[` and `']` go to the cursor, whatever `:lockmarks` says; the marks they had are returned.
    fn put_marks_start(&mut self) -> (Option<buffers::Mark>, Option<buffers::Mark>) {
        let old = (
            self.buf.marks.get(&'[').copied(),
            self.buf.marks.get(&']').copied(),
        );
        let line = self.win.line;
        let m = buffers::Mark {
            line,
            col: self.line_byte(line, self.win.col),
            coladd: 0,
        };
        self.buf.marks.insert('[', m);
        self.buf.marks.insert(']', m);
        old
    }

    /// The `end:` of `do_put`: under `:lockmarks` the marks of before come back (before `TextPutPost`).
    fn put_marks_end(&mut self, old: (Option<buffers::Mark>, Option<buffers::Mark>)) {
        if !self.scripts.cmod_lockmarks {
            return;
        }
        for (m, v) in [('[', old.0), (']', old.1)] {
            match v {
                Some(v) => self.buf.marks.insert(m, v),
                None => self.buf.marks.remove(&m),
            };
        }
    }

    /// `stuff_inserted(cmd, n, false)` and `exec_stuffed`: `cmd`, the text inserted last `n` times, Esc.
    fn put_dot_keys(&mut self, cmd: char, n: usize, cursend: bool) {
        let Some(keys) = self.last_insert_keys.clone() else {
            self.error("E29: No inserted text yet");
            return;
        };
        let mut stuffed = vec![char_key(cmd)];
        for _ in 0..n {
            stuffed.extend(keys.iter().cloned());
        }
        stuffed.push(KeyCode::Escape.into());
        // `PUT_CURSEND`: `l` after the insert, unless it would ring the bell at the end of the line (or one past the end of the
        // last line), which 'virtualedit' `all` or `onemore` allow.
        if cursend {
            let len = self.line_chars(self.win.line);
            let one_past_line = self.win.col >= len;
            let eol = !one_past_line && self.win.col + 1 >= len;
            let ve = self.ve_flags();
            let ve_allows = ve == options::VE_ALL || ve == options::VE_ONEMORE;
            let eof = self.win.line + 1 == self.line_count() && one_past_line;
            if ve_allows || !(eol || eof) {
                stuffed.push(char_key('l'));
            }
        }
        self.run_keys(&stuffed);
    }

    /// `TextPutPost` at the end of `do_put`, over the register `do_put` read (after `TextPutPre`): a clipboard register is
    /// not fetched again.
    fn put_post(&mut self, name: Option<char>, after: bool, visual: bool, reg: Option<Reg>) {
        let c = Self::put_contents(name, reg.as_ref());
        self.textput(true, name, c, after, visual);
    }

    /// The register `do_put` holds until `TextPutPost`, copied only when there is one.
    fn held_for_post(&self, reg: &Option<Reg>) -> Option<Reg> {
        reg.clone()
            .filter(|_| self.au.has_event(script::auevents::EVENT_TEXTPUTPOST))
    }

    /// The register of the command (`"` by default) for a paste; reports an empty one. The second value says whether `do_put`
    /// got as far as `TextPutPost`.
    fn paste_source(&mut self, after: bool, n: usize) -> (Option<Reg>, bool) {
        let raw = self.cur_reg.take();
        let name = raw.unwrap_or('"');
        if name == '_' {
            return (None, false);
        }
        if let Some(e) = self.spec_reg_error(name) {
            self.error(e);
            return (None, false);
        }
        // `get_spec_reg` of `=` evaluates the expression once, before the undo save; no value puts nothing.
        let expr = (name == '=').then(|| self.reg(name));
        if matches!(expr, Some(None)) {
            return (None, false);
        }
        // `do_put` saves the cursor line before the event: a buffer that cannot change stops there.
        if !self.u_save(self.win.line + 1, self.win.line + 2) {
            return (None, false);
        }
        if name == '.' {
            self.put_dot_events(after, n, false);
            return (self.reg(name), false);
        }
        // `get_spec_reg` with `errmsg`: a special register without a value returns before the events. Any other is read for
        // `TextPutPre` only when there is one (`get_yank_register` twice: a clipboard register is fetched twice).
        let special = matches!(name, '%' | '#' | ':' | '/' | '=');
        let reg = match &expr {
            Some(r) => r.clone(),
            None if special || self.au.has_event(script::auevents::EVENT_TEXTPUTPRE) => {
                self.reg(name)
            }
            None => None,
        };
        let post = reg.is_some() || !special;
        if post {
            let c = Self::put_contents(raw, reg.as_ref());
            self.textput(false, raw, c, after, false);
        }
        let mut reg = match expr {
            Some(r) => r,
            None => self.reg(name),
        };
        // `=`: a trailing line break makes the text linewise.
        if name == '='
            && let Some(r) = &mut reg
            && r.text.ends_with('\n')
        {
            r.kind = RegKind::Line;
        }
        if reg.is_none() && post {
            self.error(format!("E353: Nothing in register {name}"));
        }
        (reg, post)
    }

    /// The type of a motion after `v` or `V` typed after the operator (`oap->motion_force`): the same positions, a different kind.
    fn forced_kind(force: Option<char>, kind: Kind) -> Kind {
        match (force, kind) {
            (Some('V'), _) => Kind::Linewise,
            (Some('v'), Kind::Linewise | Kind::Inclusive) => Kind::Exclusive,
            (Some('v'), Kind::Exclusive) => Kind::Inclusive,
            (_, k) => k,
        }
    }

    /// `d<C-v>{motion}`: the motion becomes a Visual block from where the operator started to where the motion ended.
    /// `exclusive`: the motion was not inclusive (`oap->inclusive`); `dollar`: it was `$`.
    fn force_block(
        &mut self,
        op: char,
        from: Pos,
        to: Pos,
        n: usize,
        exclusive: bool,
        dollar: bool,
    ) {
        let key = match op {
            parse::OP_UPPER => 'U',
            parse::OP_LOWER => 'u',
            parse::OP_TOGGLE => '~',
            parse::OP_ROT13 => '?',
            c @ ('d' | 'c' | 'y' | '<' | '>' | OP_FUNCTION) => c,
            _ => return self.beep_flush(),
        };
        // `oap->empty` is never set for a block (9.2.1233): `oap->end` is already its last column.
        self.set_anchor(from);
        self.anchor_add = self.force_sa;
        (self.win.line, self.win.col) = to;
        self.win.coladd = self.force_ea;
        if dollar {
            (self.win.want_col, self.win.want_set) = (usize::MAX, false);
        }
        self.mode = Mode::Visual(VKind::Block);
        self.block_excl = exclusive;
        self.visual_op(key, VKind::Block, n);
        self.block_excl = false;
    }

    /// `p`/`P`: returns the offset just after the pasted text (for a block, after `']`).
    fn paste(&mut self, after: bool, n: usize) -> Option<usize> {
        // `nv_put`: `prep_redo_cmd` comes before `do_put`, so `.` repeats a put that found nothing to put as well.
        self.redo_force = true;
        // (`nv_put_opt` formats after `do_put` even when the register was empty.)
        let name = self.cur_reg;
        let marks = self.put_marks_start();
        let (reg, post) = self.paste_source(after, n);
        let held = self.held_for_post(&reg);
        let cursend = self.put_cursend;
        let linewise = reg.as_ref().is_some_and(|r| r.kind == RegKind::Line);
        let r = if name == Some('.') {
            // `do_put` of `.`: the insert is stuffed and run (`stuff_inserted`, `exec_stuffed`).
            self.put_dot_keys(if after { 'a' } else { 'i' }, n, cursend);
            None
        } else {
            reg.and_then(|reg| self.paste_reg(reg, after, n))
        };
        if cursend && let Some(end) = r {
            let end = end.min(self.buf.doc.text().len());
            (self.win.line, self.win.col) = self.pos_of(end);
            // `PUT_CURSEND` of lines: the line after them, or the last line, at column 0.
            if linewise {
                self.win.col = 0;
            }
            self.win.want_set = true;
        }
        self.put_marks_end(marks);
        if post {
            self.put_post(name, after, false, held);
        }
        self.auto_format(false, true);
        r
    }

    fn paste_reg(&mut self, Reg { text, kind }: Reg, after: bool, n: usize) -> Option<usize> {
        if text.is_empty() {
            return None;
        }
        // `do_put`: nothing is saved first, so the undo step starts here, then what the kind of register needs.
        self.u_save(self.win.line + 1, self.win.line + 2);
        match kind {
            RegKind::Line => {
                let s = text.repeat(n);
                // A closed fold counts as one line: the text goes after its last line or before its first one.
                let fold = self.has_folding(self.win.line as i64 + 1);
                let line = match (after, fold) {
                    (true, Some((_, last))) => last as usize,
                    (true, None) => self.win.line + 1,
                    (false, Some((first, _))) => first as usize - 1,
                    (false, None) => self.win.line,
                };
                // In an empty buffer the empty line is replaced, so it is saved too.
                if self.buf.doc.text().is_empty() {
                    self.u_save(0, 2);
                } else {
                    self.u_save(line, line + 1);
                }
                let at = if line < self.line_count() {
                    let at = self.buf.doc.text().line_to_offset(line);
                    self.edit_insert(at, &s);
                    at
                } else {
                    // Past the last line: move the register's trailing `\n` to the front.
                    let at = self.buf.doc.text().len();
                    // `ml_append` below the last line: the marks on it (an empty one too) stay.
                    self.marks_below = true;
                    self.edit_insert(at, &format!("\n{}", &s[..s.len() - 1]));
                    self.marks_below = false;
                    at
                };
                self.win.line = line;
                if !self.put_cursend {
                    self.win.coladd = 0;
                }
                self.set_col(self.first_non_blank(line));
                self.msgmore(s.matches('\n').count() as i64 + i64::from(!s.ends_with('\n')));
                // `do_put`: `'[` is the start of the first line, `']` the last char of the last, `'.` the first line.
                let lines = s.matches('\n').count() + usize::from(!s.ends_with('\n'));
                let (start, end) = (self.mark_off(line, 0), self.last_char_off(line + lines - 1));
                self.set_op_marks(start, end);
                self.set_dot(start);
                Some(at + s.len())
            }
            RegKind::Char => {
                self.u_save_cursor();
                // `do_put` with 'virtualedit' "all": break a Tab or add the spaces the cursor is past the text by.
                if self.ve_flags() == options::VE_ALL {
                    if self.gchar_cursor() == Some('\t') {
                        let viscol = self.cursor_vcols().2;
                        let pad = self.buf.opts.tabs_plain().pad(viscol);
                        if (after && pad != 1) || (!after && self.win.coladd > 0) {
                            self.coladvance_force(viscol);
                        } else {
                            self.win.coladd = 0;
                        }
                    } else if self.win.coladd > 0 || self.gchar_cursor().is_none() {
                        let viscol = self.cursor_vcols().2;
                        self.coladvance_force(viscol + usize::from(after));
                    }
                }
                let s = text.repeat(n);
                let mut off = self.offset();
                // `do_put`: the cursor (and `'[`) goes past the char only when the first line of the register is not empty.
                let op_start = off;
                if after {
                    off += self.cluster_len((self.win.line, self.win.col));
                }
                let op_start = if text.starts_with('\n') {
                    op_start
                } else {
                    off
                };
                self.edit_insert(off, &s);
                // `do_put` moves the cursor past the char before it reports the change, so the change is before the cursor.
                self.changed_cline_bef_curs();
                self.clear_botline();
                // Text over several lines: the cursor stays on the first char put, and `']` is the first byte of the last char of the
                // last piece, on the line where the first repetition ends.
                let multi = text.contains('\n');
                let one_end = off + s.len();
                (self.win.line, self.win.col) =
                    self.pos_of(if multi { off } else { off + s.len() - 1 });
                self.win.want_set = true;
                self.msgmore(s.matches('\n').count() as i64);
                // `'[` is the first char put, `']` the last, `'.` the start.
                let last = if multi {
                    let piece = text.rsplit('\n').next().unwrap_or("");
                    let end_line = self.pos_of(one_end).0;
                    let start = self.buf.doc.text().line_to_offset(end_line);
                    if mem::take(&mut self.put_cursend) {
                        // `PUT_CURSEND`: `']` is the cursor, one byte before it when the last piece has two bytes or more (the quirk
                        // leaves it on the byte after a one-byte piece).
                        start
                            + if piece.len() > 1 {
                                piece.len() - 1
                            } else {
                                piece.len()
                            }
                    } else {
                        start
                            + if piece.len() > 1 {
                                piece.floor_char_boundary(piece.len() - 1)
                            } else {
                                0
                            }
                    }
                } else {
                    self.buf.doc.text().floor_char_boundary(off + s.len() - 1)
                };
                self.set_op_marks(op_start, last);
                self.set_dot(off);
                Some(off + s.len())
            }
            RegKind::Block(width) => Some(self.put_block(&text, width, after, n)),
        }
    }

    /// `]p`: like `p`, but a linewise register's lines get the cursor line's indent in place of
    /// the first pasted line's, the others keeping their indent relative to it.
    fn paste_indented(&mut self, n: usize, after: bool) {
        let name = self.cur_reg;
        let marks = self.put_marks_start();
        let (reg, post) = self.paste_source(after, n);
        let held = self.held_for_post(&reg);
        let cursend = self.put_cursend;
        let linewise = reg.as_ref().is_some_and(|r| r.kind == RegKind::Line);
        if let Some(end) = self.paste_indented_reg(reg, n, after)
            && cursend
        {
            let end = end.min(self.buf.doc.text().len());
            (self.win.line, self.win.col) = self.pos_of(end);
            if linewise {
                self.win.col = 0;
            }
            self.win.want_set = true;
        }
        self.put_marks_end(marks);
        if post {
            self.put_post(name, after, false, held);
        }
        self.auto_format(false, true);
    }

    fn paste_indented_reg(&mut self, reg: Option<Reg>, n: usize, after: bool) -> Option<usize> {
        let reg = reg?;
        let Reg {
            text,
            kind: RegKind::Line,
        } = &reg
        else {
            return self.paste_reg(reg, after, n);
        };
        let width = |l: &str| -> (usize, usize) {
            let blanks = l.len() - l.trim_start_matches([' ', '\t']).len();
            (blanks, self.buf.opts.indent_width(&l[..blanks]))
        };
        let (_, want) = width(&self.indent_of(self.win.line));
        let first = text.lines().next().map_or(0, |l| width(l).1);
        let lines: String = text
            .lines()
            .map(|l| {
                let (blanks, w) = width(l);
                if l.is_empty() {
                    "\n".to_string()
                } else {
                    format!(
                        "{}{}\n",
                        self.buf
                            .opts
                            .indent_from(&l[..blanks], (w + want).saturating_sub(first)),
                        &l[blanks..]
                    )
                }
            })
            .collect();
        self.paste_reg(
            Reg {
                text: lines,
                kind: RegKind::Line,
            },
            after,
            n,
        )
    }

    fn visual_key(&mut self, key: KeyEvent, kind: VKind) {
        if self.pending.is_empty() {
            self.normal_execute_msg();
        }
        let key = if self.win.opts.rightleft && self.key_typed && self.rl_command_position() {
            Self::rl_invert(key)
        } else {
            key
        };
        // `<`/`>`: the selection's start and end, kept after leaving Visual (vim); `gv` restores it.
        let cur = (self.win.line, self.win.col);
        let (a, aa, b, ab) =
            if (self.anchor.0, self.anchor.1, self.anchor_add) <= (cur.0, cur.1, self.win.coladd) {
                (self.anchor, self.anchor_add, cur, self.win.coladd)
            } else {
                (cur, self.win.coladd, self.anchor, self.anchor_add)
            };
        {
            let (lo, hi) = (self.mark_at_pos(a, aa), self.mark_at_pos(b, ab));
            self.buf.marks.insert('<', lo);
            self.buf.marks.insert('>', hi);
            self.buf.last_visual = Some((
                kind,
                self.mark_at_pos(self.anchor, self.anchor_add),
                self.mark_at_pos(cur, self.win.coladd),
            ));
            self.buf.visual_eval = None;
            // (A count digit is not a command: the column wanted is not looked at for it.)
            if !matches!(key.code, KeyCode::Char(d) if d.is_ascii_digit()) {
                self.vis_want = self.cursor_want();
            }
        }
        // `atom_cmd_end`: a key that scrolls (`kKeyScrollMove`, `kKeyScrollView`) makes the session unreplayable.
        let ctrl = key.modifiers.contains(KeyModifiers::CONTROL);
        if self.pending.is_empty()
            && !self.replaying
            && (matches!(key.code, KeyCode::PageUp | KeyCode::PageDown)
                || (ctrl && matches!(key.code, KeyCode::Char('d' | 'u' | 'f' | 'b' | 'e' | 'y'))))
        {
            self.vis_void = true;
        }
        // `nv_esc` for `CTRL-C` in Visual mode ends it as Esc does.
        if key.code == KeyCode::Escape
            || (key.code == KeyCode::Char('c') && key.modifiers.contains(KeyModifiers::CONTROL))
        {
            // A command that waits for its argument (`i`, `a`, `"`) takes the Esc as it: it fails and Visual mode goes on.
            if self.pending.chars().any(|c| !c.is_ascii_digit()) {
                self.pending.clear();
                self.beep_flush();
                return self.finish();
            }
            self.pending.clear();
            self.mode = Mode::Normal;
            // `nv_esc`: `end_visual_mode()`, `check_cursor_col()` and `w_set_curswant = true`.
            if !self.virtual_active() {
                self.win.coladd = 0;
            }
            self.check_cursor_col();
            self.win.want_set = true;
            return self.finish();
        }
        if self.ctrl_bsl_key(key) {
            return self.finish();
        }
        // `nv_suspend`: Visual mode ends, then the process stops (the same key in Normal mode is in `normal_key`).
        if self.pending.is_empty() && normal_char(key) == Some('\x1a') {
            self.end_visual_mode();
            self.ex_stop(false);
            return self.finish();
        }
        // Select mode: typed text replaces the area, Backspace and Delete delete it, `CTRL-G` and `CTRL-O` leave it.
        if self.pending.is_empty() && self.select_key(key, kind) {
            return self.finish();
        }
        // `r<CR>` in Visual block mode splits the lines.
        let enter_after_r =
            key.code == KeyCode::Enter && kind == VKind::Block && self.pending.ends_with('r');
        let Some(c) = normal_char(key).or(enter_after_r.then_some('\r')) else {
            return;
        };
        self.arrow_key = matches!(key.code, KeyCode::Left | KeyCode::Right);
        if self.pending.is_empty() {
            // (`w_curswant` after a motion that sets `w_set_curswant` is the column the cursor is in.)
            self.old_col = self.cursor_want();
        }
        let c = if key.code == KeyCode::End && self.pending.ends_with('g') {
            parse::G_END_MARK
        } else {
            c
        };
        if parse::reg_pending(&self.pending) {
            // `nv_regname`: `"=` reads the expression now (`get_expr_register`), Visual mode goes on after it.
            if c == '=' {
                return self.start_expr(cmdline::ExprFrom::Normal(None));
            }
            if valid_reg(c) {
                self.pending.push(c);
            } else {
                self.pending.clear();
            }
            return;
        }
        if c == '"' && parse::only_prefix(&self.pending) {
            return self.pending.push(c);
        }
        // Counts and registers in front (`2"a3`) are one count, the product, and the last register.
        let (reg, rest) = {
            let mut it = self.pending.chars().peekable();
            let mut reg = None;
            let n = parse::prefix(&mut it, &mut reg).ok().flatten();
            let tail: String = it.collect();
            (reg, n.map_or(String::new(), |n| n.to_string()) + &tail)
        };
        let digits = |s: &str| s.bytes().all(|b| b.is_ascii_digit());
        // `zf`, `zF`, `zo`, `zO`, `zc`, `zC`, `zd`, `zD` are operators in Visual mode.
        if rest.strip_suffix('z').is_some_and(digits)
            && matches!(c, 'f' | 'F' | 'o' | 'O' | 'c' | 'C' | 'd' | 'D')
        {
            let n = rest
                .strip_suffix('z')
                .and_then(|d| d.parse::<usize>().ok())
                .unwrap_or(1)
                .min(MAX_COUNT);
            self.pending.clear();
            self.cur_reg = reg;
            self.visual_fold(c, kind, n);
            return self.finish();
        }
        let num = |s: &str| s.parse::<usize>().map_or(1, |n| n.min(MAX_COUNT));
        if rest.strip_suffix('r').is_some_and(digits) {
            self.pending.clear();
            self.visual_replace(c, kind);
        } else if let Some(cnt) = rest.strip_suffix(['i', 'a'])
            && digits(cnt)
        {
            let around = rest.ends_with('a');
            let n = num(cnt);
            self.pending.clear();
            self.visual_object(around, c, n);
        } else if digits(rest.strip_suffix('g').unwrap_or("x"))
            && rest.ends_with('g')
            && matches!(c, 'p' | 'P')
        {
            // `gp`/`gP` (`PUT_CURSEND`): `nv_put_opt` keeps the registers only for `P` itself, so both delete into them.
            let n = num(rest.strip_suffix('g').unwrap_or(""));
            self.pending.clear();
            self.cur_reg = reg;
            self.visual_put(kind, false, n, true);
        } else if digits(rest.strip_suffix('g').unwrap_or("x"))
            && rest.ends_with('g')
            && matches!(c, 'q' | 'w')
        {
            let n = num(rest.strip_suffix('g').unwrap_or(""));
            self.pending.clear();
            self.cur_reg = reg;
            self.visual_op(if c == 'q' { OP_FORMAT } else { OP_FORMAT2 }, kind, n);
        } else if digits(rest.strip_suffix('g').unwrap_or("x"))
            && rest.ends_with('g')
            && matches!(c, 'u' | 'U' | '~' | '?' | 'J' | '@')
        {
            // `gu`, `gU`, `g~` and `gJ` are `u`, `U`, `~` and `J` (without the spaces) on the area (`nv_operator`, `nv_join`).
            let n = num(rest.strip_suffix('g').unwrap_or(""));
            self.pending.clear();
            self.cur_reg = reg;
            let op = match c {
                'J' => G_JOIN,
                '@' => OP_FUNCTION,
                c => c,
            };
            self.visual_op(op, kind, n);
        } else if digits(rest.strip_suffix('g').unwrap_or(&rest)) && matches!(c, '\x01' | '\x18') {
            // `nv_addsub` in Visual mode: `op_addsub` over the area, `g` adds one more step on each changed line.
            let n = num(rest.strip_suffix('g').unwrap_or(&rest)) as i64;
            self.pending.clear();
            self.op_addsub(c == '\x18', n, rest.ends_with('g'), Some(kind));
        } else if digits(&rest) && matches!(c, 'i' | 'a' | 'r') {
            return self.pending.push(c);
        } else if digits(&rest) && VISUAL_KEYS.contains(c) {
            let n = num(&rest);
            self.pending.clear();
            self.cur_reg = reg;
            self.visual_op(c, kind, n);
        } else {
            // `nv_at`: `@=` reads the expression first (`get_expr_register`).
            if c == '=' && mem::replace(&mut self.at_expr, 0) != 2 && {
                let mut p = self.pending.clone();
                p.push('=');
                matches!(parse(&p), Parse::Cmd(cmd) if cmd.key == '@' && cmd.arg == Some('='))
            } {
                self.at_expr = 1;
                return self.start_expr(cmdline::ExprFrom::Normal(None));
            }
            self.pending.push(c);
            let parsed = parse(&self.pending);
            if parsed == Parse::Incomplete {
                return;
            }
            self.pending.clear();
            // `nv_error`: not a command, also in Visual mode.
            if parsed == Parse::Invalid {
                self.beep_flush();
            }
            if let Parse::Cmd(cmd) = parsed
                && cmd.op.is_none()
            {
                self.set_vcount(cmd.count);
                if cmd.key == '@' {
                    // `nv_at` in Visual mode: the keys of the register run with the area still selected.
                    let n = cmd.count.unwrap_or(1);
                    match cmd.arg {
                        Some('@') => match self.last_macro {
                            Some(r) => self.play_macro(r, n),
                            None => self.error("E748: No previously used register"),
                        },
                        Some(r) => self.play_macro(r, n),
                        None => {}
                    }
                } else if matches!(cmd.key, G_NEXT | G_PREV) {
                    self.select_match(None, cmd.key == G_NEXT, cmd.count.unwrap_or(1));
                } else if matches!(cmd.key, G_SELECT_CHAR | G_SELECT_LINE | G_SELECT_BLOCK) {
                    // `gh`, `gH` and `g CTRL-H` in Visual mode: `v`, `V` or `CTRL-V` that goes to Select mode (`nv_visual`: `VIsual_select = cap->arg`).
                    self.select = true;
                    let v = match cmd.key {
                        G_SELECT_CHAR => 'v',
                        G_SELECT_LINE => 'V',
                        _ => '\x16',
                    };
                    self.visual_op(v, kind, 1);
                    self.may_trigger_modechanged();
                } else if matches!(cmd.key, '\x1d' | 'K' | G_TAG_SELECT | G_TAG_JUMP)
                    || (cmd.key == '\x17'
                        && matches!(cmd.arg, Some(']' | '\x1d' | '}' | 'g' | '\x07')))
                {
                    // `CTRL-]`, `K`, `g]`, `g CTRL-]` and the `CTRL-W` forms take the text of the area (`nv_ident`).
                    self.normal(cmd);
                } else if matches!(cmd.key, G_FILE | G_FILE_LNUM)
                    || (matches!(cmd.key, '[' | ']') && cmd.arg == Some('f'))
                    || (cmd.key == '\x17' && matches!(cmd.arg, Some('f' | 'F' | '\x06')))
                {
                    // `gf`, `[f` and `CTRL-W f` take the text of the area.
                    self.normal(cmd);
                } else if cmd.key == 'q' && matches!(cmd.arg, Some(':' | '/' | '?')) {
                    self.open_cmdwin_from_normal(cmd.arg.unwrap_or(':'), cmd.count);
                } else if cmd.key == G_VISUAL
                    || matches!(
                        cmd.key,
                        '\x05' | '\x19' | '\x06' | '\x02' | '\x04' | '\x15' | 'z'
                    )
                {
                    self.normal(cmd);
                } else if matches!(cmd.key, '\x0f' | '\x09') {
                    // `nv_pcmark`: `checkclearopq` is `clearopbeep` in Visual mode.
                    self.beep_flush();
                } else if parse::is_bracket_motion(cmd.key, cmd.arg) {
                    match self.motion(&cmd) {
                        Some((to, _)) => self.move_to(cmd.key, to),
                        None => self.beep_flush(),
                    }
                } else if parse::is_motion(cmd.key) {
                    // `nv_csearch`: the cursor `adjust_for_sel` moved on goes back for the search, and again if it fails.
                    let csearch = matches!(cmd.key, 'f' | 'F' | 't' | 'T' | ';' | ',');
                    let undo_adj =
                        csearch && self.sel_exclusive() && self.visual_is_char() && self.sel_adj;
                    if undo_adj {
                        self.unadjust_for_sel();
                    }
                    // `end_word`: the cursor `adjust_for_sel` moved on goes back before the word end is looked for.
                    if matches!(cmd.key, 'e' | 'E')
                        && self.sel_exclusive()
                        && self.visual_is_char()
                        && self.sel_adj
                    {
                        self.unadjust_for_sel();
                    }
                    match self.motion(&cmd) {
                        Some((to, kind)) => {
                            self.move_to(cmd.key, to);
                            // The motions of `normal.c` that end with `adjust_for_sel`.
                            if matches!(
                                cmd.key,
                                'f' | 't' | ';' | ',' | '%' | 'w' | 'W' | 'e' | 'E' | G_UNDER
                            ) {
                                self.adjust_for_sel(kind == Kind::Inclusive);
                            }
                        }
                        // `clearopbeep`: a motion that fails drops the rest of the typeahead in Visual mode too.
                        // `Revert unadjust when failed`: `searchc` made the motion inclusive for a forward search before it looked, but
                        // not when there was no char to repeat.
                        None => {
                            self.win.want_set |= matches!(cmd.key, '(' | ')' | '{' | '}');
                            if undo_adj {
                                let forward = match cmd.key {
                                    'f' | 't' => true,
                                    ';' | ',' => {
                                        self.last_find.ch.is_some()
                                            && self.last_find.forward == (cmd.key == ';')
                                    }
                                    _ => false,
                                };
                                self.adjust_for_sel(forward);
                            }
                            self.beep_flush();
                        }
                    }
                }
            }
        }
        self.finish();
    }

    /// The Visual selection as a motion: `(from, to, kind)`. A charwise selection ending on an
    /// empty line takes its line break, like vim.
    fn visual_range(
        &self,
        kind: VKind,
        a: Pos,
        b: Pos,
        virtual_op: bool,
        include_lb: bool,
    ) -> (Pos, Pos, Kind) {
        if kind == VKind::Line {
            // A cursor before the anchor is where the region starts, column and all (`oap->start`): `Vky` leaves it there, `Vjy` goes to
            // the start of the line.
            let col = if (self.win.line, self.win.col) == a && self.anchor != a {
                a.1
            } else {
                0
            };
            ((a.0, col), (b.0, 0), Kind::Linewise)
        } else if kind == VKind::Char {
            let end_nul = b.1 >= self.line_chars(b.0);
            if end_nul && (include_lb || !virtual_op) {
                // The line break is in the area, unless the end is on the NUL of the last line (`*p_sel == 'o'` does not extend).
                if b.0 + 1 < self.line_count() && self.buf.opts.selection != options::Selection::Old
                {
                    (a, (b.0 + 1, 0), Kind::Exclusive)
                } else {
                    (a, b, Kind::Exclusive)
                }
            } else {
                // Inclusive, also on the NUL when virtual editing keeps the cursor past the line.
                (a, b, Kind::Inclusive)
            }
        } else if b.1 >= self.line_chars(b.0)
            && b.0 + 1 < self.line_count()
            && self.buf.opts.selection != options::Selection::Old
        {
            (a, (b.0 + 1, 0), Kind::Exclusive)
        } else if b.1 >= self.line_chars(b.0) {
            (a, b, Kind::Exclusive)
        } else {
            (a, b, Kind::Inclusive)
        }
    }

    fn visual_op(&mut self, c: char, kind: VKind, n: usize) {
        // `oap->is_VIsual` for `TextYankPost`.
        let was = std::mem::replace(&mut self.op_visual, true);
        self.visual_op_inner(c, kind, n);
        self.op_visual = was;
    }

    fn visual_op_inner(&mut self, c: char, kind: VKind, n: usize) {
        // `nv_operator` in Visual mode (and `nv_put_opt`, whose delete is `d`).
        if matches!(
            c,
            'd' | 'c' | 'y' | '<' | '>' | '!' | '=' | OP_FORMAT | OP_FORMAT2 | OP_FUNCTION
        ) {
            self.set_op_var(c);
        }
        let orig_kind = kind;
        // `do_pending_operator`: `virtual_op = virtual_active(curwin)`, taken before `VIsual_active` goes off.
        let virtual_op = self.virtual_active();
        let saved_virtual_op = self.op_virtual.replace(virtual_op);
        // `S`, `R` and `C` change, `X` and `D` delete, `Y` yanks whole lines (`v_visop` makes the area linewise; a block keeps its columns for `Y`).
        let (c, kind) = match (c, kind) {
            ('S' | 'R', _) | ('C', VKind::Char | VKind::Line) => ('c', VKind::Line),
            ('X' | 'D', VKind::Char | VKind::Line) => ('d', VKind::Line),
            ('Y', VKind::Char | VKind::Line) => ('y', VKind::Line),
            ('X', VKind::Block) => ('d', VKind::Block),
            ('Y', VKind::Block) => ('y', VKind::Block),
            // `D` and `C` of a block go to the end of every line (`w_curswant = MAXCOL`).
            ('C' | 'D', VKind::Block) => {
                (self.win.want_col, self.win.want_set) = (usize::MAX, false);
                (if c == 'C' { 'c' } else { 'd' }, VKind::Block)
            }
            _ => (c, kind),
        };
        // `do_pending_operator`: in Select mode a linewise area is operated upon like a charwise one that runs from the first column of its
        // first line to the end of its last, the line break included (but `gH<Del>` deletes the lines).
        let pre_kind = kind;
        let kind = if self.select && kind == VKind::Line && c == 'c' {
            let len = |row: usize| {
                let t = self.buf.doc.text();
                t.line_end(row) - t.line_to_offset(row)
            };
            if self.anchor < (self.win.line, self.win.col) {
                self.anchor.1 = 0;
                self.win.col = len(self.win.line);
            } else {
                self.win.col = 0;
                self.anchor.1 = len(self.anchor.0);
            }
            VKind::Char
        } else {
            kind
        };
        // `v_visop`: the area became linewise (`VIsual_mode = 'V'`), which `visualmode()` and `gv` tell.
        if pre_kind != orig_kind || (matches!(c, 'I' | 'A') && kind != VKind::Block) {
            self.buf.visual_eval = Some(if matches!(c, 'I' | 'A') && kind != VKind::Block {
                VKind::Line
            } else {
                pre_kind
            });
        }
        // 'selection' exclusive: a charwise area ends one char before the cursor or the anchor (`unadjust_for_sel`).
        // (The area that Select mode made charwise is not: `if (VIsual_select && ..) {..} else if (VIsual_mode == 'v')`.)
        let mut include_lb = false;
        if kind == VKind::Char
            && pre_kind == VKind::Char
            && !matches!(c, 'v' | 'V' | '\x16' | 'o' | 'O' | 'p' | 'P' | 'I' | 'A')
        {
            include_lb = self.unadjust_for_sel();
        }
        // `do_pending_operator`: "w_virtcol may have been updated" when the cursor goes back to the start of the area (`oap->start`:
        // `VIsual`, column 0 for a linewise one), after `unadjust_for_sel`. (`nv_visual`, which changes the mode only, is not an operator.)
        let cur = (self.win.line, self.win.col);
        let cur_add = self.win.coladd;
        let anchor_add = self.anchor_add;
        let op_start_lt = if kind == VKind::Line {
            (self.anchor.0, 0usize, 0usize) < (cur.0, cur.1, cur_add)
        } else {
            (self.anchor.0, self.anchor.1, anchor_add) < (cur.0, cur.1, cur_add)
        };
        if op_start_lt && !matches!(c, 'v' | 'V' | '\x16') {
            self.win.view.valid &= !topline::VALID_VIRTCOL;
        }
        // `oap->start = VIsual` with column 0 for a linewise selection.
        let (a, aa, b, ab) =
            if (self.anchor.0, self.anchor.1, anchor_add) <= (cur.0, cur.1, cur_add) {
                (self.anchor, anchor_add, cur, cur_add)
            } else {
                (cur, cur_add, self.anchor, anchor_add)
            };
        let (vis, vis_add) = if kind == VKind::Line {
            ((self.anchor.0, 0), 0)
        } else {
            (self.anchor, anchor_add)
        };
        let (a_op, a_op_add, b_op, b_op_add) = if (vis.0, vis.1, vis_add) <= (cur.0, cur.1, cur_add)
        {
            (vis, vis_add, cur, cur_add)
        } else {
            (cur, cur_add, vis, vis_add)
        };
        self.mode = Mode::Normal;
        // `do_pending_operator`: the size of the area is kept to select the same amount again (`3v`, `2V`).
        if !matches!(c, 'v' | 'V' | '\x16' | 'o' | ':') {
            let lines = b.0 - a.0 + 1;
            let vcol = if self.win.want_col == usize::MAX && !self.win.want_set {
                usize::MAX
            } else if kind == VKind::Block {
                // `oap->end_vcol - oap->start_vcol + 1` of the block.
                let op = self.block_oparg(block::BOp::Yank);
                (op.end_vcol - op.start_vcol + 1).max(0) as usize
            } else {
                let end_vcol = self.vcols_at(b).1.saturating_sub(1);
                if lines <= 1 {
                    end_vcol + 1 - self.vcols_at(a).0.min(end_vcol + 1)
                } else {
                    end_vcol
                }
            };
            self.resel_visual = Some((kind, vcol, lines));
            if c != 'y' && !self.replaying && kind != VKind::Block {
                // The keys of the operator: its count and register go with it.
                let mut at = self.rec.len().saturating_sub(1);
                while at > 0
                    && matches!(self.rec[at - 1].code, KeyCode::Char(d) if d.is_ascii_digit())
                {
                    at -= 1;
                }
                if at >= 2 && self.rec[at - 2] == char_key('"') {
                    at -= 2;
                }
                self.redo_vis = Some(((kind, vcol, lines), at));
            }
        }
        match c {
            'v' | 'V' | '\x16' => {
                let k = match c {
                    'v' => VKind::Char,
                    'V' => VKind::Line,
                    _ => VKind::Block,
                };
                if k != kind {
                    self.mode = Mode::Visual(k);
                }
            }
            // `v_swap_corners`: `O` in a block goes to the other corner in the same line; elsewhere it is `o`.
            'O' if kind == VKind::Block => {
                // The corners are worked out with the area still on (`coladvance` may land on the NUL).
                self.mode = Mode::Visual(kind);
                let old = ((self.win.line, self.win.col), self.win.coladd);
                let (left, mut right) = self.getvcols(old, (self.anchor, self.anchor_add));
                let (c, a) = self.coladvance_pos(self.anchor.0, left);
                self.set_anchor((self.anchor.0, c));
                self.anchor_add = a;
                // 'selection' exclusive and the cursor at the right-bottom corner: it goes one column right.
                let want = right + usize::from(old.0.0 >= self.anchor.0 && self.sel_exclusive());
                let (c, a) = self.coladvance_pos(old.0.0, want);
                (self.win.col, self.win.coladd) = (c, a);
                self.win.want_col = want;
                if self.win.col == old.0.1 && (!self.virtual_active() || self.win.coladd == old.1) {
                    right += usize::from(old.0.0 <= self.anchor.0 && self.sel_exclusive());
                    let (c, a) = self.coladvance_pos(self.anchor.0, right);
                    self.set_anchor((self.anchor.0, c));
                    self.anchor_add = a;
                    let (c, a) = self.coladvance_pos(old.0.0, left);
                    (self.win.col, self.win.coladd) = (c, a);
                    self.win.want_col = left;
                }
                self.mode = Mode::Visual(kind);
                self.win.want_set = false;
            }
            'o' | 'O' => {
                self.mode = Mode::Visual(kind);
                let old_add = self.win.coladd;
                (self.win.line, self.win.col, self.win.coladd) =
                    (self.anchor.0, self.anchor.1, anchor_add);
                self.win.want_set = true;
                self.win.view.valid &= !topline::VALID_VIRTCOL;
                self.set_anchor(cur);
                self.anchor_add = old_add;
            }
            'J' | G_JOIN => {
                // `op_join`: the cursor is at the start of the area; fewer lines than the join needs is a beep, nothing else.
                (self.win.line, self.win.col) = a_op;
                // 'selection' old: an exclusive end in column 0 of a later line (the NUL of an empty line) is the end of the line before.
                let end_line = if kind == VKind::Char
                    && self.buf.opts.selection == options::Selection::Old
                    && b_op.0 > a_op.0
                    && b_op.1 == 0
                    && self.line_chars(b_op.0) == 0
                {
                    b_op.0 - 1
                } else {
                    b_op.0
                };
                if a_op.0 + (end_line - a_op.0).max(1) >= self.line_count() {
                    self.beep_flush();
                } else {
                    self.join((end_line - a_op.0).max(1), c == 'J');
                    self.auto_format(false, true);
                }
            }
            // `visual_key` has set marks `<` and `>` for the range.
            // `op_colon`: the cursor is at the start of the area when the command runs.
            ':' => {
                (self.win.line, self.win.col) = a_op;
                self.enter_line(Mode::Command("'<,'>".into()))
            }
            // `op_colon` with `'<,'>`, also for a block; `do_bang` puts the command in the redo buffer.
            '!' => {
                (self.win.line, self.win.col) = a_op;
                self.redo_force = true;
                self.bangredo = true;
                self.enter_line(Mode::Command("'<,'>!".into()))
            }
            '<' | '>' if kind == VKind::Block => self.block_shift(c == '>', n),
            '<' | '>' => {
                let old_col = self.old_col;
                // `oap->start` of a linewise selection is `VIsual` at column 0 (the cursor when that is above it).
                let start_col = if kind == VKind::Line && cur.0 >= self.anchor.0 {
                    0
                } else {
                    a.1
                };
                // `prep_redo` comes before the operator: `.` repeats a shift that changed nothing too.
                self.redo_force = true;
                // 'selection' old: an exclusive end in column 0 of a later line (the NUL of an empty line) is the end of the line before.
                let last = if kind == VKind::Char
                    && self.buf.opts.selection == options::Selection::Old
                    && b.0 > a.0
                    && b.1 == 0
                    && self.line_chars(b.0) == 0
                {
                    b.0 - 1
                } else {
                    b.0
                };
                self.shift(a.0, last, c == '>', n, start_col, true);
                self.auto_format(false, true);
                // The same 'nostartofline' rule as `operate_pending`.
                if !self.global_opts.startofline {
                    // A redone charwise area ends at the column `redo_VIsual` worked out (`w_curswant`): that is where `beginline`
                    // of `op_shift` goes back to (`.` does not restore the column of a charwise operator).
                    self.win.col = self.coladvance(self.win.line, old_col);
                }
                self.win.want_set = true;
            }
            // `oap->empty`: a block of the NUL of one line has nothing to delete, and the registers stay.
            'd' if kind == VKind::Block
                && self.anchor == cur
                && cur.1 >= self.line_chars(cur.0) =>
            {
                self.u_save_cursor();
            }
            OP_FUNCTION if kind == VKind::Block => {
                let op = self.block_oparg(block::BOp::Yank);
                (self.win.line, self.win.col, self.win.coladd) =
                    (op.start.0, op.start.1, op.start_add);
                self.redo_force = true;
                self.op_function(
                    (op.start, op.start_add),
                    (op.end, op.end_add),
                    "block",
                    op.inclusive,
                );
            }
            _ if kind == VKind::Block && matches!(c, OP_FORMAT | OP_FORMAT2 | '=') => {
                let (a, b) = sorted(self.anchor, cur);
                let from = if kind == VKind::Block { (a.0, 0) } else { a };
                let to = (b.0, self.line_chars(b.0));
                self.operate_pending(c, from, to, Kind::Linewise);
            }
            _ if kind == VKind::Block && !matches!(c, 'p' | 'P') => self.block_op(c, n),
            // `v_visop`: `I` and `A` make the area linewise, so `VIsual` has column 0 (`do_pending_operator`) and `oap->start` and
            // `oap->end` are the earlier and the later of it and the cursor.
            'I' | 'A' => {
                let anchor = (self.anchor.0, 0);
                let (start, end) = sorted(anchor, cur);
                if c == 'I' {
                    self.win.line = start.0;
                    self.insert_at(start.1);
                } else {
                    // `op_insert`: `check_cursor_col`, then "just like an `i` on the next character" unless the cursor is on the
                    // first cell (`start_vcol` is only known for one line, else 0; `end_vcol` is the last cell of the end).
                    let len = self.line_chars(end.0);
                    let tabs = self.buf.opts.tabs();
                    let line = self.buf.doc.text().line(end.0);
                    // `end_vcol` stays 0 when `curswant` is `$` (`do_pending_operator` does not look at it then).
                    let end_vcol = if self.win.want_col == usize::MAX {
                        0
                    } else {
                        graphemes::cell_range(&line, end.1, tabs, self.wrap_w())
                            .1
                            .saturating_sub(1)
                    };
                    let start_vcol = if start.0 == end.0 {
                        graphemes::cell_range(
                            &self.buf.doc.text().line(start.0),
                            start.1,
                            tabs,
                            self.wrap_w(),
                        )
                        .0
                    } else {
                        0
                    };
                    let col = end.1.min(len.saturating_sub(1));
                    self.win.line = end.0;
                    self.insert_at(if len > 0 && start_vcol != end_vcol {
                        col + 1
                    } else {
                        col
                    });
                }
            }
            'p' | 'P' => self.visual_put(kind, c == 'P', n, false),
            _ => {
                // The start of a linewise area is `VIsual` at column 0 (`oap->start`); the case operators leave the cursor there.
                let case_op = matches!(c, '~' | 'u' | 'U' | '?' | OP_FUNCTION);
                let (base_a, base_b, sa0, sb0) = if case_op {
                    (a_op, b_op, a_op_add, b_op_add)
                } else {
                    (a, b, aa, ab)
                };
                let (from, mut to, k) = if c == OP_FUNCTION && kind == VKind::Line {
                    (base_a, base_b, Kind::Linewise)
                } else {
                    self.visual_range(kind, base_a, base_b, virtual_op, include_lb)
                };
                // For `=`, `oap->end` of a linewise area is the cursor, not column 0 (`get_op_vcol` only changes Ctrl-V).
                if c == '=' && k == Kind::Linewise {
                    to.1 = base_b.1;
                }
                // `(!oap->is_VIsual || *p_sel == 'o')`: only with 'selection' old does the exclusive rule apply to a Visual area.
                let (from, to, k) =
                    if k == Kind::Exclusive && self.buf.opts.selection == options::Selection::Old {
                        self.exclusive_rule(from, to, k)
                    } else {
                        (from, to, k)
                    };
                let op = match c {
                    'x' => 'd',
                    's' => 'c',
                    '~' => OP_TOGGLE,
                    'u' => OP_LOWER,
                    'U' => OP_UPPER,
                    '?' => OP_ROT13,
                    op => op,
                };
                let (sa, ea) = if kind == VKind::Line && c == OP_FUNCTION {
                    (sa0, sb0)
                } else if kind == VKind::Line {
                    (0, 0)
                } else if !case_op
                    && to.0 == base_b.0 + 1
                    && to.1 == 0
                    && base_b.1 >= self.line_chars(base_b.0)
                {
                    (sa0, 0)
                } else {
                    (sa0, sb0)
                };
                self.op_start_add = sa;
                self.op_end_add = ea;
                self.operate_pending(op, from, to, k);
                self.op_start_add = 0;
                self.op_end_add = 0;
                if case_fn(op).is_some() {
                    self.set_col(from.1);
                }
            }
        }
        self.op_virtual = saved_virtual_op;
    }

    /// `nv_put_opt` in Visual mode (`v_p`, `v_P`): the selection is deleted and the register put in its place; `p` leaves the deleted text in
    /// the unnamed register, `P` keeps the registers.
    fn visual_put(&mut self, kind: VKind, keep: bool, n: usize, cursend: bool) {
        let name = self.cur_reg;
        // `PUT_LINE_FORWARD`: lines put over a block go below its end (`vi_end`, the cursor).
        let block_end = (self.win.line, self.win.col);
        // `do_put` of one charwise line over a Visual area puts it in each of its lines (`end_lnum` of `b_visual`).
        let orig_end = self.anchor.0.max(self.win.line);
        // Where the keys of the put begin in `rec` (its count and register with it).
        let put_at = {
            let mut at = self.rec.len().saturating_sub(if cursend { 2 } else { 1 });
            while at > 0 && matches!(self.rec[at - 1].code, KeyCode::Char(c) if c.is_ascii_digit())
            {
                at -= 1;
            }
            if at >= 2 && self.rec[at - 2] == char_key('"') {
                at -= 2;
            }
            at
        };
        // `nv_put` of `.` over a charwise or block area: no delete, `do_put` stuffs `c`, the text and Esc; the direction compares
        // the cursor with the `'[` there is.
        if name == Some('.') && kind != VKind::Line {
            let forward = self
                .buf
                .marks
                .get(&'[')
                .is_some_and(|m| self.line_byte(self.win.line, self.win.col) < m.col);
            self.put_marks_start();
            self.put_dot_events(forward, n, true);
            self.cur_reg = None;
            self.mode = Mode::Visual(kind);
            self.put_dot_keys('c', n, cursend);
            return;
        }
        // The delete may overwrite the register that is to be put: it is copied first.
        // `nv_put`: only these are copied before the delete; `do_put` reads the others itself (after `TextPutPre`). A clipboard
        // register is fetched by `do_put` alone: once, twice with `TextPutPre`.
        let copied = matches!(name, None | Some('"' | '0'..='9' | '-'));
        let clip = matches!(name, Some('+' | '*'));
        let mut saved = if clip {
            None
        } else {
            self.reg(name.unwrap_or('"'))
        };
        let save_fen = self.win.opts.fold.enable;
        // Folding is off while the text is deleted: deleting a fold marker may put the cursor in a fold.
        self.win.opts.fold.enable = false;
        // `cap->oap->regname = keep_registers ? '_' : NUL`: the area goes to the unnamed register, whatever is put.
        self.cur_reg = keep.then_some('_');
        self.scripts.msg_silent += 1;
        self.visual_op('d', kind, 1);
        // The put has its own cursor: the delete's clamp exemption does not apply to the end of the key.
        self.keep_cursor_col = false;
        // The delete of an empty block leaves Visual mode on (`end_visual_mode` is not reached by `block_op`).
        if matches!(self.mode, Mode::Visual(_)) {
            self.mode = Mode::Normal;
        }
        // `atom_visual_end` of the put: `.` replays the session and the put; the delete inside it preps nothing (`atom_suppress`).
        // A session that cannot be replayed leaves `prep_redo_cmd`: `.` is the put alone, outside Visual mode.
        if !self.replaying {
            self.redo_vis = None;
            if !self.vis_void {
                if let Some((rk, mut vcol, lines)) = self.resel_visual {
                    // `do_pending_operator(cap, 0, false)`: the inner linewise delete leaves `w_curswant` at old_col 0 (no `MAXCOL`).
                    if kind == VKind::Line && vcol == usize::MAX {
                        vcol = 0;
                    }
                    self.redo_vis = Some(((rk, vcol, lines), put_at));
                }
            } else {
                self.rec_cmd = Some((None, String::new(), put_at));
            }
        }
        self.scripts.msg_silent -= 1;
        // `empty = (curbuf->b_ml.ml_flags & ML_EMPTY)`: a charwise delete of everything leaves a line, but not the flag.
        let empty = self.ml_empty && self.buf.doc.text().is_empty();
        self.cur_reg = None;
        // The cursor is on a char of the line, as `check_cursor` leaves it; after a linewise delete it is in column 0.
        self.clamp_normal();
        if kind == VKind::Line {
            self.win.col = 0;
        }
        // When a linewise area was deleted the register is put as lines; after a charwise delete lines split the line.
        let start = self
            .buf
            .marks
            .get(&'[')
            .copied()
            .unwrap_or(crate::editor::buffers::Mark {
                line: 0,
                col: 0,
                coladd: 0,
            });
        // Marks hold byte columns (`curwin->w_cursor.col < b_op_start.col`).
        let forward = if kind == VKind::Line {
            self.win.line < start.line
        } else {
            self.line_byte(self.win.line, self.win.col) < start.col
        };
        let mut put_end = None;
        let marks = self.put_marks_start();
        let post = match name {
            Some('_') => false,
            Some('.') => {
                // A linewise area: `:put _` (`:put! _`), `i`, the text, Esc, `g'[`.
                self.put_dot_events(forward, n, true);
                if let Some(keys) = self.last_insert_keys.clone() {
                    let mut stuffed = vec![char_key('i')];
                    stuffed.extend(keys);
                    stuffed.push(KeyCode::Escape.into());
                    let put = if forward { "put _" } else { "put! _" };
                    if cursend {
                        // `PUT_CURSEND` with `PUT_LINE` stuffs `j0` instead of `g'[`: a `j` that fails flushes the `0` (`beep_flush`).
                        self.command(put);
                        self.run_keys(&stuffed);
                        if self.win.line + 1 < self.line_count() {
                            self.win.line += 1;
                            self.win.col = 0;
                            self.win.want_set = true;
                        }
                    } else {
                        self.scripts.stuffed.push((Some(put), stuffed));
                        self.run_stuffed();
                    }
                } else {
                    self.error("E29: No inserted text yet");
                }
                saved = None;
                false
            }
            _ => {
                if clip && self.au.has_event(script::auevents::EVENT_TEXTPUTPRE) {
                    saved = self.reg(name.unwrap_or('"'));
                }
                let c = Self::put_contents(name, saved.as_ref());
                self.textput(false, name, c, forward, true);
                if !copied {
                    saved = self.reg(name.unwrap_or('"'));
                }
                true
            }
        };
        let put_reg = saved.clone();
        // `PUT_LINE_FORWARD` turns `do_put` forward after `TextPutPre`.
        let mut post_forward = forward;
        match saved {
            None if name == Some('.') => {}
            None => {
                let off = self.offset();
                self.set_op_marks(off, off);
                if self.u_save(self.win.line + 1, self.win.line + 2) {
                    self.error(format!("E353: Nothing in register {}", name.unwrap_or('"')));
                }
            }
            Some(reg) => {
                let reg = if kind == VKind::Line && reg.kind != RegKind::Line {
                    Reg {
                        text: format!(
                            "{}\n",
                            if reg.kind == RegKind::Line {
                                reg.text.trim_end_matches('\n')
                            } else {
                                reg.text.as_str()
                            }
                        ),
                        kind: RegKind::Line,
                    }
                } else {
                    reg
                };
                if reg.text.is_empty() {
                    // An empty register puts nothing: `'[` and `']` stay on the cursor.
                    let off = self.offset();
                    self.set_op_marks(off, off);
                } else if kind == VKind::Char && reg.kind == RegKind::Line {
                    // `PUT_LINE_SPLIT`: the line is split at the cursor and the lines go in between.
                    self.u_save(self.win.line + 1, self.win.line + 2);
                    let len = self.line_chars(self.win.line);
                    let at = if forward && self.win.col < len {
                        self.win.col + 1
                    } else {
                        self.win.col
                    }
                    .min(len);
                    let off = self.offset_of((self.win.line, at));
                    self.edit_insert(off, "\n");
                    put_end = self.paste_reg(reg, true, n);
                } else if kind == VKind::Block && reg.kind == RegKind::Line && !keep {
                    post_forward = true;
                    (self.win.line, self.win.col) = (block_end.0.min(self.line_count() - 1), 0);
                    put_end = self.paste_reg(reg, true, n);
                } else {
                    let line_text = (reg.kind == RegKind::Char
                        && !reg.text.contains('\n')
                        && kind == VKind::Block)
                        .then(|| reg.text.repeat(n));
                    let first = self.win.line;
                    let len = self.line_chars(first);
                    let at = if forward && self.win.col < len {
                        self.win.col + 1
                    } else {
                        self.win.col
                    }
                    .min(len);
                    let vcol = self.vcols_at((first, at)).0;
                    self.put_cursend = cursend;
                    put_end = self.paste_reg(reg, forward, n);
                    self.put_cursend = false;
                    if let Some(text) = line_text.filter(|t| !t.is_empty()) {
                        for l in first + 1..=orig_end.min(self.line_count() - 1) {
                            let line = self.buf.doc.text().line(l);
                            let width = if self.line_chars(l) == 0 {
                                0
                            } else {
                                self.vcols_at((l, self.line_chars(l) - 1)).1
                            };
                            let _ = &line;
                            // `getvpos` fails past the end of a short line: nothing is put there.
                            if vcol > width {
                                continue;
                            }
                            let col = if vcol == width {
                                self.line_chars(l)
                            } else {
                                self.coladvance(l, vcol)
                            };
                            self.u_save(l + 1, l + 2);
                            let off = self.offset_of((l, col));
                            self.edit_insert(off, &text);
                        }
                    }
                }
            }
        }
        self.put_marks_end(marks);
        if post {
            let c = Self::put_contents(name, put_reg.as_ref());
            self.textput(true, name, c, post_forward, true);
        }
        if save_fen {
            self.win.opts.fold.enable = true;
        }
        // The lines of an emptied buffer: `do_put` leaves an empty line that is deleted now.
        if empty
            && self.buf.doc.text().line(self.line_count() - 1).is_empty()
            && self.line_count() > 1
        {
            let last = self.line_count() - 1;
            let start = self.buf.doc.text().line_to_offset(last) - 1;
            self.u_save(last, last + 1);
            self.edit_delete(start..self.buf.doc.text().len());
            if self.win.line > self.line_count() - 1 {
                self.win.line = self.line_count() - 1;
                self.win.col = self.coladvance(self.win.line, usize::MAX);
            }
        }
        // `PUT_CURSEND`: the cursor goes just after the text put.
        if cursend && let Some(end) = put_end {
            (self.win.line, self.win.col) = self.pos_of(end.min(self.buf.doc.text().len()));
        }
        // `gv` reselects the text just put (`b_visual.vi_start/vi_end` are `'[` and `']`).
        if let (Some(a), Some(mut b), Some((k, _, _))) = (
            self.buf.marks.get(&'[').copied(),
            self.buf.marks.get(&']').copied(),
            self.buf.last_visual,
        ) {
            // 'selection' exclusive: `inc(&curbuf->b_visual.vi_end)`, the area ends after the char put.
            if self.sel_exclusive() {
                let line = self.buf.doc.text().line(b.line.min(self.line_count() - 1));
                if b.col < line.len() {
                    b.col += line[b.col..].chars().next().map_or(1, char::len_utf8);
                } else if b.line + 1 < self.line_count() {
                    (b.line, b.col) = (b.line + 1, 0);
                }
            }
            self.buf.last_visual = Some((k, a, b));
            self.buf.marks.insert('<', a);
            self.buf.marks.insert('>', b);
        }
        self.win.want_set = true;
        self.auto_format(false, true);
    }

    /// Visual `r<c>`: every selected cluster (not line breaks) becomes `ch`.
    fn visual_replace(&mut self, ch: char, kind: VKind) {
        let virtual_op = self.virtual_active();
        // 'selection' exclusive: the area ends one char before the cursor or the anchor.
        let mut include_lb = false;
        if kind == VKind::Char {
            include_lb = self.unadjust_for_sel();
        }
        let cur = (self.win.line, self.win.col);
        let (a, b) =
            if (self.anchor.0, self.anchor.1, self.anchor_add) <= (cur.0, cur.1, self.win.coladd) {
                (self.anchor, cur)
            } else {
                (cur, self.anchor)
            };
        self.mode = Mode::Normal;
        let replace = |e: &mut Self, r: Range<usize>| {
            let s: String = graphemes::iter(&e.buf.doc.text().slice(r.clone()))
                .map(|g| if g == "\n" { '\n' } else { ch })
                .collect();
            e.edit_replace(r, &s);
        };
        if kind == VKind::Block {
            let saved = self.op_virtual.replace(virtual_op);
            self.block_replace(ch);
            self.op_virtual = saved;
        } else {
            (self.win.line, self.win.col) = a;
            // `op_replace`: a selection that ends at the end of a line takes its line break, so the next line is saved too.
            let end = if kind == VKind::Char
                && b.1 >= self.line_chars(b.0)
                && b.0 + 1 < self.line_count()
            {
                b.0 + 1
            } else {
                b.0
            };
            self.u_save_lines(a.0, end);
            let (from, to, k) = self.visual_range(kind, a, b, virtual_op, include_lb);
            let r = self.range(from, to, k);
            replace(self, r);
            self.win.line = a.0;
            self.set_col(if kind == VKind::Line { 0 } else { a.1 });
            // `op_replace`: `'[` and `']` are the ends of the area, a line one from its first to its last byte.
            let (start, end) = if kind == VKind::Line {
                let len = self.buf.doc.text().line(b.0).len();
                ((a.0, 0), (b.0, len.saturating_sub(1)))
            } else {
                (
                    (a.0, self.line_byte(a.0, a.1)),
                    (b.0, self.line_byte(b.0, b.1)),
                )
            };
            self.set_op_marks_bytes(start, end);
        }
    }

    fn insert_key(&mut self, key: KeyEvent) {
        // `s->did_backspace` of `insert_check`: the key was one of `ins_bs`.
        let ctrl =
            |c: char| key.code == KeyCode::Char(c) && key.modifiers.contains(KeyModifiers::CONTROL);
        self.ins_view.did_bs =
            key.code == KeyCode::Backspace || ctrl('h') || ctrl('w') || ctrl('u');
        // A key of Insert mode: the start of Insert mode is past (`ins_just_started`).
        self.ins_just_started = false;
        self.ins_normalchar = false;
        let (len_before, line_before) = (self.buf.doc.text().len(), self.win.line);
        let cindent_on = self.cindent_on();
        let line_is_white = self.inindent();
        let keytyped = getchar::mkey_of(key).code;
        self.insert_key_inner(key);
        if matches!(self.mode, Mode::Insert) && self.can_cindent && cindent_on {
            let cino = self.cino();
            if self.in_cinkeys(keytyped, b' ', line_is_white, &cino) {
                if self.arrow_used {
                    self.stop_arrow();
                } else if self.ins_need_undo {
                    self.u_save_cursor();
                    self.ins_need_undo = false;
                }
                self.do_c_expr_indent();
            }
        }
        // 'autocomplete': after a typed char that was inserted (`normalchar`), or a Backspace, `Ctrl+W` or `Ctrl+U` that deleted.
        if mem::take(&mut self.ins_normalchar)
            && let KeyCode::Char(c) = key.code
        {
            self.may_trigger_autocomplete(Some(c));
        } else if self.ins_view.did_bs
            && !self.compl.started
            && self.buf.doc.text().len() < len_before
            && self.win.line == line_before
        {
            // (`ins_bs` says it deleted only for chars of the line: joining it with the line above is not `did_backspace`)
            self.may_trigger_autocomplete(None);
        }
        // `ins_char`, `ins_eol`, `ins_bs`: when inserting or deleting something the cursor line must never be in a closed fold.
        if matches!(self.mode, Mode::Insert)
            && (matches!(key.code, KeyCode::Enter | KeyCode::Backspace)
                || (matches!(key.code, KeyCode::Char(_))
                    && !key.modifiers.contains(KeyModifiers::CONTROL)))
        {
            self.fold_open_cursor();
        }
    }

    fn insert_key_inner(&mut self, key: KeyEvent) {
        // `edit()`: `if (update_Insstart_orig) Insstart_orig = Insstart` before each key.
        if self.update_orig {
            self.ins_start_orig = self.ins_start_b;
        }
        // `insert_execute`: with 'rightleft' Left and Right (and with Shift or Control) go the other way.
        let key = if self.win.opts.rightleft && matches!(key.code, KeyCode::Left | KeyCode::Right) {
            KeyEvent {
                code: if key.code == KeyCode::Left {
                    KeyCode::Right
                } else {
                    KeyCode::Left
                },
                ..key
            }
        } else {
            key
        };
        // The batch ended without its next char (a mapping took it): what it inserted is told now.
        if !matches!(key.code, KeyCode::Char(_)) || key.modifiers.contains(KeyModifiers::CONTROL) {
            self.flush_held_splice();
        }
        let ctrl_c =
            key.code == KeyCode::Char('c') && key.modifiers.contains(KeyModifiers::CONTROL);
        if (key.code != KeyCode::Escape && !ctrl_c) || self.insert_pending.is_some() {
            self.insert_keys.push(key);
        }
        // Cursor keys are not part of what an insertion types: not for the repeat, nor for the `.` register (`.` is `start_arrow`'s).
        if matches!(
            key.code,
            KeyCode::Left
                | KeyCode::Right
                | KeyCode::Up
                | KeyCode::Down
                | KeyCode::Home
                | KeyCode::End
                | KeyCode::PageUp
                | KeyCode::PageDown
        ) && self.insert_pending.is_none()
        {
            self.insert_keys.pop();
        }
        // `ins_bs`: `did_ai` stays after a Backspace (`Ctrl+W`, `Ctrl+U`) unless it joined lines or left the cursor in the first two
        // columns; the key after it sees what it left.
        if let Some(l) = self.bs_ai.take() {
            let col = self.offset() - self.buf.doc.text().line_to_offset(self.win.line);
            if self.win.line != l || col <= 1 {
                self.auto_indent = None;
            }
        }
        let ctrl_k =
            |c: char| key.modifiers.contains(KeyModifiers::CONTROL) && key.code == KeyCode::Char(c);
        let bs_like = key.code == KeyCode::Backspace || ctrl_k('h') || ctrl_k('w') || ctrl_k('u');
        // (`did_ai` stays for a key of the completion, and for `Ctrl+E`/`Ctrl+Y` until they copy a char.)
        let copy_key = key.modifiers.contains(KeyModifiers::CONTROL)
            && matches!(key.code, KeyCode::Char('e' | 'y'));
        if !matches!(key.code, KeyCode::Escape | KeyCode::Enter)
            && !copy_key
            && !bs_like
            && !self.compl_keeps_ai(key)
        {
            self.auto_indent = None;
        }
        // `Ins.did_si`, `can_si`, `can_si_back` are for the key right after `open_line`: `insertchar`, `ins_bs`, `ins_del`,
        // `ins_shift`, `ins_tab`, `stop_insert` take them (a key of the completion: `insert_do_complete`).
        let si = if key.code == KeyCode::Enter || self.compl_keeps_ai(key) {
            self.si
        } else {
            mem::take(&mut self.si)
        };
        if bs_like && self.auto_indent.is_some() && self.insert_pending.is_none() {
            self.bs_ai = Some(self.win.line);
        }
        if let Some(p) = self.insert_pending.take() {
            if p == 'l' {
                // The key that ends a code typed after `Ctrl+V` goes on as an ordinary key.
                if self.insert_lit_key(key) {
                    return;
                }
            } else {
                return self.insert_pending_key(p, key);
            }
        }
        // `edit.c`: `!key` in 'cinkeys' reindents now without inserting the key; `*key` reindents before it is inserted.
        if self.cindent_on() && self.compl.mode == insexpand::Cx::Normal {
            let line_is_white = self.inindent();
            let cino = self.cino();
            let kt = getchar::mkey_of(key).code;
            if self.in_cinkeys(kt, b'!', line_is_white, &cino) {
                if self.insert_keys.last() == Some(&key) {
                    self.insert_keys.pop();
                }
                if !self.replaying && self.rec.last() == Some(&key) {
                    self.rec.pop();
                }
                if self.arrow_used {
                    self.stop_arrow();
                } else if self.ins_need_undo {
                    self.u_save_cursor();
                    self.ins_need_undo = false;
                }
                self.do_c_expr_indent();
                return;
            }
            if self.can_cindent && self.in_cinkeys(kt, b'*', line_is_white, &cino) {
                if self.arrow_used {
                    self.stop_arrow();
                } else if self.ins_need_undo {
                    self.u_save_cursor();
                    self.ins_need_undo = false;
                }
                self.do_c_expr_indent();
            }
        }
        let ctrl = key.modifiers.contains(KeyModifiers::CONTROL);
        if !matches!(key.code, KeyCode::Char(_)) || ctrl {
            self.typed_batch = false;
        }
        // `Ctrl+H` is Backspace.
        if ctrl && key.code == KeyCode::Char('h') {
            // (`Ctrl+H` is what the insertion holds, when it did something.)
            self.insert_keys.pop();
            let before = self.insert_keys.clone();
            self.insert_key(KeyCode::Backspace.into());
            // (`stop_arrow` may have started a new insertion: the Backspace is then the first key of it.)
            if self.insert_keys != before
                && let Some(last) = self
                    .insert_keys
                    .iter_mut()
                    .rev()
                    .find(|k| k.code == KeyCode::Backspace)
            {
                *last = key;
            }
            return;
        }
        if !matches!(key.code, KeyCode::Char(_)) || ctrl {
            self.ins_batch = false;
        }
        // Moving the cursor, `Ctrl+R` and `Ctrl+U` mean no space was just typed.
        if matches!(
            key.code,
            KeyCode::Left
                | KeyCode::Right
                | KeyCode::Up
                | KeyCode::Down
                | KeyCode::Home
                | KeyCode::End
                | KeyCode::PageUp
                | KeyCode::PageDown
        ) || (ctrl && matches!(key.code, KeyCode::Char('r' | 'u')))
        {
            self.inserted_space = false;
        }
        let moves = matches!(
            key.code,
            KeyCode::Left
                | KeyCode::Right
                | KeyCode::Up
                | KeyCode::Down
                | KeyCode::Home
                | KeyCode::End
                | KeyCode::PageUp
                | KeyCode::PageDown
        );
        let before = (self.win.line, self.win.col);
        let before_add = self.win.coladd;
        // `ins_bs` beeps before `stop_arrow` when there is nothing it may delete: no new insertion, nothing saved for undo.
        let bs_denied = (key.code == KeyCode::Backspace
            || (ctrl && matches!(key.code, KeyCode::Char('w' | 'u'))))
            && self.ins_bs_denied();
        // (A Backspace that deletes nothing is not in what `.` and the `.` register have.)
        if bs_denied {
            self.insert_keys.pop();
            if !self.replaying {
                self.rec.pop();
            }
        }
        // `ins_ctrl_g` makes no change: what follows it does (`Ctrl+G u` breaks the undo, the next change saves the line).
        let no_save = bs_denied
            || (ctrl && matches!(key.code, KeyCode::Char('g' | 'o')))
            || key.code == KeyCode::Insert;
        if !moves
            && !no_save
            && self.arrow_used
            && key.code != KeyCode::Escape
            && !(ctrl && key.code == KeyCode::Char('c'))
        {
            // (`ins_ctrl_v` puts `Ctrl+V` in the redo buffer before `insert_special` starts the new insertion: it is not in it; after
            // a captured cursor key (not `kInsJump`) the redo buffer goes on and keeps it.)
            self.lit_after_arrow =
                (ctrl && matches!(key.code, KeyCode::Char('v' | 'q'))).then_some(self.arrow_jump);
            self.stop_arrow();
        }
        // `stop_arrow`: the line is saved for undo before the first change, and again after a cursor key.
        if !moves
            && !no_save
            && key.code != KeyCode::Escape
            && !(ctrl && key.code == KeyCode::Char('c'))
            && mem::take(&mut self.ins_need_undo)
        {
            self.u_save_cursor();
        }
        if !moves && key.code != KeyCode::Escape && !(ctrl && key.code == KeyCode::Char('c')) {
            self.ins_edited = true;
        }
        // Ctrl+N, Ctrl+P and what works on the matches while they are there.
        if self.ins_compl_key(key) {
            return;
        }
        match key.code {
            // `Ctrl+C` ends Insert mode like Esc; typed, it also interrupts (`got_int`).
            KeyCode::Char('c') if ctrl => {
                self.left_by_ctrl_c = true;
                self.ins_leave_ctrl_c = true;
                // Typed: not replayed by `:normal`, a macro or `.`.
                if self.macro_depth == 0 {
                    self.interrupted = true;
                    self.insert_repeat.0 = 1;
                }
                self.leave_insert();
            }
            KeyCode::Escape => self.leave_insert(),
            KeyCode::Char('w' | 'u') if ctrl && bs_denied => self.vim_beep("backspace"),
            KeyCode::Char(c @ ('w' | 'u')) if ctrl && self.replacing.is_some() => {
                self.replace_bs(if c == 'w' {
                    replace::Bs::Word
                } else {
                    replace::Bs::Line
                });
                self.auto_format(false, true);
            }
            // `ins_shift`: one 'shiftwidth' more (`Ctrl+T`) or less (`Ctrl+D`) indent; `0` or `^` before `Ctrl+D` takes it all.
            KeyCode::Char(c @ ('t' | 'd')) if ctrl => {
                let n = self.insert_keys.len();
                let lastc = n
                    .checked_sub(2)
                    .and_then(|i| self.insert_keys.get(i))
                    .and_then(|k| match k.code {
                        KeyCode::Char(ch) if !k.modifiers.contains(KeyModifiers::CONTROL) => {
                            Some(ch)
                        }
                        _ => None,
                    });
                self.ins_shift(c == 'd', lastc);
                self.auto_format(false, true);
                self.inserted_space = false;
            }
            KeyCode::Char('w') if ctrl => {
                if self.win.coladd > 0 {
                    self.win.coladd = 0;
                } else {
                    self.delete_before(true);
                }
                self.auto_format(false, true);
            }
            KeyCode::Char('u') if ctrl => {
                // `ins_bs`: `BACKSPACE_LINE` eats the virtual spaces, then goes on as usual.
                if self.win.coladd > 0 {
                    self.win.coladd = 0;
                }
                self.delete_before(false);
                self.auto_format(false, true);
            }
            // `ins_ctrl_ey`: the char of the line above (`Ctrl+Y`) or below (`Ctrl+E`) at the column of the cursor, taken literally.
            KeyCode::Char(c @ ('e' | 'y')) if ctrl => {
                let line = if c == 'y' {
                    self.win.line.checked_sub(1)
                } else {
                    Some(self.win.line + 1)
                }
                .filter(|&l| l < self.line_count());
                let copied = line.and_then(|l| {
                    let vcol = self.vcols_at((self.win.line, self.win.col)).0;
                    let text = self.buf.doc.text().line(l);
                    let col =
                        graphemes::col_at_vcol(&text, 0, self.buf.opts.tabs(), self.wrap_w(), vcol);
                    graphemes::iter(&text).nth(col).map(str::to_string)
                });
                match copied {
                    Some(s) => {
                        self.auto_indent = None;
                        self.insert_typed(&s);
                        self.auto_format(false, true);
                        // What `.` and a count repeat is the char (a space after `Ctrl+V`), not the key: the line above may be
                        // another one then.
                        let lit: Vec<KeyEvent> = s
                            .chars()
                            .flat_map(|c| {
                                if c == ' ' {
                                    vec![
                                        KeyEvent::new(KeyCode::Char('v'), KeyModifiers::CONTROL),
                                        KeyEvent::from(KeyCode::Char(c)),
                                    ]
                                } else {
                                    vec![KeyEvent::from(KeyCode::Char(c))]
                                }
                            })
                            .collect();
                        if self.insert_keys.last() == Some(&key) {
                            self.insert_keys.pop();
                            self.insert_keys.extend(lit.iter().copied());
                        }
                        if !self.replaying && self.rec.last() == Some(&key) {
                            self.rec.pop();
                            self.rec.extend(lit);
                        }
                    }
                    // `ins_copychar`: no such line, or nothing at that column: nothing is typed, nothing is repeated.
                    None => {
                        if self.insert_keys.last() == Some(&key) {
                            self.insert_keys.pop();
                        }
                        if !self.replaying && self.rec.last() == Some(&key) {
                            self.rec.pop();
                        }
                        self.vim_beep("copy")
                    }
                }
            }
            KeyCode::Char('\\' | '\x1c') if ctrl || key.code == KeyCode::Char('\x1c') => {
                self.insert_pending = Some('\\')
            }
            KeyCode::Char(c @ ('r' | 'v' | 'k')) if ctrl => self.insert_pending = Some(c),
            // `ins_ctrl_hat`: with `:lmap` mappings, Ctrl+^ turns their use on and off.
            KeyCode::Char('6' | '^') if ctrl => self.toggle_lmap(false),
            // `Ctrl+G`: `u`, `j`, `k` follow; none of them is typed text.
            KeyCode::Char('g') if ctrl => {
                self.insert_keys.pop();
                self.insert_pending = Some('g');
            }
            KeyCode::Char('o') if ctrl => self.ins_ctrl_o(Some(key), None),
            // `Ctrl+Z` and `Ctrl+L` are not Insert mode keys in Neovim ('insertmode' is off), and `Ctrl+N`, `Ctrl+P` (an empty
            // 'complete'), `Ctrl+F` and `Ctrl+S` are not outside their mode of Ctrl+X (`normalchar`): they are typed as the character
            // they are.
            KeyCode::Char(c @ ('z' | 'l' | 'n' | 'p' | 'f' | 's')) if ctrl => {
                // (`insertchar`: `did_ai` goes, also for a key the completion left as it was.)
                self.auto_indent = None;
                let off = self.offset();
                self.insert_typed(&char::from(c as u8 - b'a' + 1).to_string());
                self.set_dot(off);
                self.auto_format(false, true);
            }
            KeyCode::Char(c)
                if !key.modifiers.contains(KeyModifiers::CONTROL)
                    && !mem::take(&mut self.char_pre_done)
                    && !self.buf.opts.paste
                    && let Some(res) = self.do_insert_char_pre(c) =>
            {
                self.ins_normalchar = true;
                // The new value of `v:char` is inserted literally, in place of the key (also for the redo).
                self.insert_keys.pop();
                for ch in res.chars() {
                    if matches!(ch, '\r' | '\n') {
                        self.insert_keys.push(KeyCode::Enter.into());
                        self.newline();
                    } else {
                        self.char_pre_done = true;
                        self.insert_key_inner(KeyCode::Char(ch).into());
                    }
                }
            }
            KeyCode::Insert => {
                // `ins_insert`: `InsertChange` with the mode it goes to, then Insert and Replace swap.
                // (`replaceState`: what the insert started as, `gR` or `R`.)
                let virt = self.insert_was_virtual;
                let to = if self.replacing.is_some() {
                    "i"
                } else if virt {
                    "v"
                } else {
                    "r"
                };
                self.vim_vars
                    .borrow_mut()
                    .insert("insertmode".into(), script::Value::Str(to.into()));
                self.ins_apply_autocmds(script::auevents::EVENT_INSERTCHANGE);
                // `AppendCharToRedobuff(K_INS)`: after a cursor key (or `Ctrl+O`) the insertion that `.` repeats has ended, the key is
                // added after it (and `.` then starts Insert mode again).
                if self.arrow_used
                    && self.arrow_jump
                    && !self.replaying
                    && let Some(lc) = self.last_change.as_mut()
                {
                    lc.tail.push(key);
                }
                self.replacing = if self.replacing.is_some() {
                    None
                } else if virt {
                    Some(replace::Replace::Virtual)
                } else {
                    Some(replace::Replace::Normal)
                };
                self.may_trigger_modechanged();
            }
            KeyCode::Char(c) if !key.modifiers.contains(KeyModifiers::CONTROL) => {
                self.ins_normalchar = true;
                // Try to perform smart-indenting.
                self.ins_try_si(c, si);
                // `insertchar` takes a run of printable ASCII chars from the typeahead at once (not in Replace mode): only the first
                // of them is a key of the Insert mode loop.
                let printable = c.is_ascii() && !c.is_ascii_control() && c != '\x7f';
                let in_batch = printable && self.typed_batch;
                // `InsertState::insert_typed`: 'formatoptions' `b` remembers the column of the first typed blank.
                if c == ' '
                    && !in_batch
                    && self.ins_start_blank_vcol == usize::MAX
                    && self.ins_start.is_none_or(|(l, _)| l == self.win.line)
                {
                    self.ins_start_blank_vcol = self.nolist_virtcol();
                }
                if c == ' ' && self.inindent() {
                    self.can_cindent = false;
                }
                // Auto-format before the char goes in (`insertchar` calls `internal_format` first).
                let formats = self.comp_textwidth(false) > 0;
                if formats {
                    self.flush_held_splice();
                    self.format_typed_char(c);
                }
                // A run of typed chars is one change for Neovim (`'.` is where it began); Replace mode changes one by one.
                let (off, first) = (self.offset(), self.replacing.is_some() || !self.ins_batch);
                self.ins_batch = self.replacing.is_none();
                // A char taken from the typeahead with the one before it is part of one `ins_str`: one `changed_bytes`.
                self.tick_skip = self.typed_batch
                    && c.is_ascii()
                    && !c.is_ascii_control()
                    && c != '\x7f'
                    && self.replacing.is_none();
                let batch_goes_on = printable
                    && self.replacing.is_none()
                    && self.peek_key.is_some_and(|k| matches!(k.code, KeyCode::Char(n) if n.is_ascii() && !n.is_ascii_control() && n != '\x7f') && !k.modifiers.contains(KeyModifiers::CONTROL));
                self.splice_hold = batch_goes_on;
                if self.replacing.is_some() {
                    self.replace_char(c);
                } else {
                    self.insert(c.encode_utf8(&mut [0; 4]));
                }
                self.splice_hold = false;
                if !batch_goes_on {
                    self.flush_held_splice();
                }
                self.tick_skip = false;
                if c == ' ' && !in_batch {
                    self.inserted_space = true;
                }
                self.typed_batch = batch_goes_on;
                // Set after the edit: a mark at the place of an insertion would move behind it.
                if first {
                    self.set_dot(off);
                }
                self.auto_format(false, true);
            }
            KeyCode::Tab => {
                self.inserted_space = false;
                self.ins_tab();
                self.auto_format(false, true);
            }
            KeyCode::Enter => {
                self.newline();
                self.auto_format(false, false);
                self.inserted_space = false;
            }
            // A Backspace in a Tab or the indent may delete to the previous stop ('smarttab', 'softtabstop').
            // `ins_bs`: nothing to delete in an empty buffer or before the cursor in the buffer, nothing before where the Insert
            // started unless 'backspace' has `start`, no line break unless it has `eol`, no indent unless it has `indent`.
            KeyCode::Backspace if self.ins_bs_denied() => {
                self.vim_beep("backspace");
                self.auto_format(false, true);
            }
            // `ins_bs`: in virtual space a Backspace eats a virtual space before the indent or replace logic.
            KeyCode::Backspace if self.win.coladd > 0 => {
                self.win.coladd -= 1;
                self.auto_format(false, true);
            }
            KeyCode::Backspace if self.win.col > 0 && self.ins_bs_stops() => {
                self.auto_format(false, true)
            }
            KeyCode::Backspace if self.replacing.is_some() => {
                self.replace_bs(replace::Bs::Char);
                self.auto_format(false, true);
            }
            KeyCode::Backspace => {
                if self.inindent() {
                    self.can_cindent = false;
                }
                // `ins_bs`: joining with the line above when the Insert began on this line saves it too (`u_save(lnum - 2, lnum + 1)`).
                if self.win.col == 0
                    && self.win.line > 0
                    && self.ins_start.is_none_or(|p| p.0 == self.win.line)
                {
                    self.u_save_lines(self.win.line - 1, self.win.line);
                    // `Insstart` follows the join: the end of the line above.
                    if self.ins_start.is_some() {
                        self.set_ins_start(Some((
                            self.win.line - 1,
                            self.line_chars(self.win.line - 1),
                        )));
                    }
                }
                let (end, col) = (self.offset(), self.win.col);
                self.move_left();
                let start = self.offset();
                // 'delcombine': only the last of the chars that compose the cluster goes, and the cursor stays after the rest of it.
                match self.delcombine(start..end) {
                    Some(r) => {
                        self.edit_delete(r);
                        self.win.col = col;
                    }
                    None => self.edit_delete(start..end),
                }
                self.ins_bs_lower_orig();
                self.auto_format(false, true);
            }
            // `ins_del`: nothing under the cursor, and no next line to join.
            KeyCode::Delete
                if self.win.col >= self.line_chars(self.win.line)
                    && (self.win.line + 1 >= self.line_count() || !self.buf.opts.can_bs("eol")) =>
            {
                self.vim_beep("backspace");
                self.auto_format(false, true);
            }
            KeyCode::Delete => {
                let start = self.offset();
                // `ins_del`: joining with the next line saves it too (`do_join`).
                if self.win.col >= self.line_chars(self.win.line)
                    && self.win.line + 1 < self.line_count()
                {
                    self.u_save_lines(self.win.line, self.win.line + 1);
                }
                if start < self.buf.doc.text().len() {
                    // At line end the next char is the `\n`.
                    let len = self.cluster_len((self.win.line, self.win.col)).max(1);
                    let r = self
                        .delcombine(start..start + len)
                        .unwrap_or(start..start + len);
                    self.edit_delete(r);
                }
                self.auto_format(false, true);
            }
            // `ins_s_left`, `ins_s_right`: a word at a time with Shift or Ctrl; nothing to move over is a beep.
            KeyCode::Left
                if key
                    .modifiers
                    .intersects(KeyModifiers::SHIFT | KeyModifiers::CONTROL) =>
            {
                if self.win.line > 0 || self.win.col > 0 {
                    let (p, _) = self.bck_word((self.win.line, self.win.col), 1, false, false);
                    (self.win.line, self.win.col) = p;
                    self.win.want_set = true;
                } else {
                    self.vim_beep("cursor");
                }
            }
            KeyCode::Right
                if key
                    .modifiers
                    .intersects(KeyModifiers::SHIFT | KeyModifiers::CONTROL) =>
            {
                if self.win.line + 1 < self.line_count()
                    || self.win.col < self.line_chars(self.win.line)
                {
                    let (p, _) = self.fwd_word((self.win.line, self.win.col), 1, false, false);
                    (self.win.line, self.win.col) = (p.0, p.1.min(self.line_chars(p.0)));
                    self.win.want_set = true;
                } else {
                    self.vim_beep("cursor");
                }
            }
            // `ins_left`, `ins_right`: 'whichwrap' with `[` and `]` lets them cross a line break.
            KeyCode::Left => {
                if self.virtual_active() {
                    if !self.virtual_oneleft() {
                        if self.buf.opts.whichwrap.contains('[') && self.win.line > 0 {
                            self.win.line -= 1;
                            let (c, a, _) = self.getvpos(self.win.line, usize::MAX);
                            self.win.col = c;
                            self.win.coladd = a;
                            self.win.want_set = true;
                        } else {
                            self.vim_beep("cursor");
                        }
                    }
                } else if self.win.col > 0 {
                    self.set_col(self.win.col - 1);
                } else if self.buf.opts.whichwrap.contains('[') && self.win.line > 0 {
                    self.win.line -= 1;
                    self.set_col(self.line_chars(self.win.line));
                } else {
                    self.vim_beep("cursor");
                }
            }
            KeyCode::Right => {
                if self.virtual_active() {
                    self.virtual_oneright();
                } else if self.win.col < self.line_chars(self.win.line) {
                    self.set_col(self.win.col + 1);
                } else if self.buf.opts.whichwrap.contains(']')
                    && self.win.line + 1 < self.line_count()
                {
                    self.win.line += 1;
                    self.set_col(0);
                } else {
                    self.vim_beep("cursor");
                }
            }
            // `cursor_up`, `cursor_down` fail on the first and the last line: nothing moves.
            KeyCode::Up if !key.modifiers.contains(KeyModifiers::SHIFT) && self.win.line > 0 => {
                self.move_vertical(-1)
            }
            KeyCode::Down
                if !key.modifiers.contains(KeyModifiers::SHIFT)
                    && self.win.line + 1 < self.line_count() =>
            {
                self.move_vertical(1)
            }
            // `ins_pageup`, `ins_pagedown` (and `<S-Up>`, `<S-Down>`): a page by `pagescroll()`, a beep when nothing moved.
            KeyCode::PageUp | KeyCode::PageDown | KeyCode::Up | KeyCode::Down
                if matches!(key.code, KeyCode::PageUp | KeyCode::PageDown)
                    || key.modifiers.contains(KeyModifiers::SHIFT) =>
            {
                if !(self.mode == Mode::Insert && self.insert_repeat.0 > 1) {
                    self.update_curswant();
                }
                if !self.pagescroll(
                    matches!(key.code, KeyCode::PageDown | KeyCode::Down),
                    1,
                    false,
                ) {
                    self.vim_beep("cursor");
                }
            }
            // `cursor_up` and `cursor_down` failed.
            KeyCode::Up | KeyCode::Down => self.vim_beep("cursor"),
            KeyCode::Home => {
                self.win.coladd = 0;
                self.set_col(0);
            }
            KeyCode::End => {
                self.win.coladd = 0;
                self.set_col(self.line_chars(self.win.line));
            }
            _ => {}
        }
        // `start_arrow`: a cursor key that moved (`Home` and `End` always do) ends the insertion; a jump also ends what `.` repeats.
        let jump = matches!(key.code, KeyCode::PageUp | KeyCode::PageDown)
            || (matches!(key.code, KeyCode::Up | KeyCode::Down)
                && key.modifiers.contains(KeyModifiers::SHIFT))
            || (matches!(key.code, KeyCode::Home | KeyCode::End)
                && key.modifiers.contains(KeyModifiers::CONTROL));
        let moved = before != (self.win.line, self.win.col)
            || before_add != self.win.coladd
            || matches!(key.code, KeyCode::Home | KeyCode::End);
        // `.` has a cursor key that moved, until a jump; a jump has the Esc `start_arrow` puts in its place.
        if moves
            && !self.replaying
            && self.mode == Mode::Insert
            && !(moved && !jump && !(self.arrow_used && self.arrow_jump))
            && self.rec.last() == Some(&key)
        {
            self.rec.pop();
        }
        if moves && moved && (!self.arrow_used || (jump && !self.arrow_jump)) {
            self.start_arrow(before, jump);
        }
    }

    /// The key after `Ctrl+R` (a register to insert) or `Ctrl+V` (a key to insert as itself: Tab
    /// as a tab, Ctrl+<letter> as its control char, Esc as `\x1b`).
    fn insert_pending_key(&mut self, p: char, key: KeyEvent) {
        let ctrl = key.modifiers.contains(KeyModifiers::CONTROL);
        // `CTRL-\ CTRL-N` and `CTRL-\ CTRL-G` leave Insert mode as Esc does, `CTRL-\ CTRL-O` is `CTRL-O`; any other key is typed after the `CTRL-\`.
        if p == '\\' {
            self.insert_keys.pop();
            match normal_char(key) {
                Some('\x0e' | '\x07') => return self.leave_insert(),
                Some('\x0f') => {
                    self.insert_repeat = (1, false);
                    self.insert_one = Some((self.win.line, self.win.col));
                    self.ins_at_eol = false;
                    self.mode = Mode::Normal;
                    return;
                }
                _ => {
                    self.insert_typed("\x1c");
                    return self.insert_key(key);
                }
            }
        }
        if p == 'g' {
            self.insert_keys.pop();
            // Neither `Ctrl+G` nor its key is in what `.` replays.
            if !self.replaying {
                self.rec.pop();
                self.rec.pop();
            }
            return self.ins_ctrl_g(key);
        }
        // `ins_reg`: `Ctrl+R Ctrl+R`, `Ctrl+R Ctrl+O` and `Ctrl+R Ctrl+P` read a third key (`literally`).
        if p == 'r' && ctrl && matches!(key.code, KeyCode::Char('r' | 'o' | 'p')) {
            if let KeyCode::Char(c) = key.code {
                self.insert_pending = Some(c.to_ascii_uppercase());
            }
            return;
        }
        let (p, literally) = match p {
            'R' | 'O' | 'P' => ('r', Some(p)),
            p => (p, None),
        };
        // `ins_reg`: `Ctrl+O`/`Ctrl+P`, or a register of more than one line that `is_literal_register`, is put with `do_put`
        // (`BACKWARD`, `PUT_CURSEND`, `PUT_FIXINDENT` for `Ctrl+P`).
        if p == 'r'
            && !ctrl
            && let KeyCode::Char(c) = key.code
            && c != '='
            && parse::valid_reg(c)
            && (matches!(literally, Some('O' | 'P'))
                || (c.is_ascii_alphanumeric() || matches!(c, '*' | '+'))
                    && self.reg(c).is_some_and(|r| r.event_contents().0.len() > 1))
        {
            self.cur_reg = Some(c);
            self.put_cursend = true;
            if literally == Some('P') {
                self.paste_indented(1, false);
            } else {
                self.paste(false, 1);
            }
            self.put_cursend = false;
            self.cur_reg = None;
            self.inserted_space = false;
            return;
        }
        let s = match (p, key.code) {
            ('r', KeyCode::Char('=')) if !ctrl => {
                self.start_expr(cmdline::ExprFrom::Insert {
                    keys: 0,
                    rec: None,
                    literal: literally == Some('R'),
                });
                return;
            }
            ('r', KeyCode::Char(c)) if !ctrl => match self.reg(c) {
                Some(r) => {
                    // `stuffescaped`: the text goes into the stuff buffer and is typed from there, through the loop of Insert mode, without
                    // mappings and abbreviations: it is what the insertion and the `.` register hold, not `Ctrl+R` and the name.
                    if self.insert_keys.len() >= 2 {
                        self.insert_keys.truncate(self.insert_keys.len() - 2);
                    }
                    if !self.replaying {
                        self.rec.pop();
                        self.rec.pop();
                    }
                    let keys: Vec<_> = r
                        .text
                        .chars()
                        .map(|ch| {
                            getchar::mkey_of(match ch {
                                '\n' => KeyCode::Enter.into(),
                                '\t' => KeyCode::Tab.into(),
                                ch if (ch as u32) < 0x20 && (ch as u32) > 0 => KeyEvent::new(
                                    KeyCode::Char(char::from(ch as u8 + b'a' - 1)),
                                    KeyModifiers::CONTROL,
                                ),
                                ch => KeyCode::Char(ch).into(),
                            })
                        })
                        .collect();
                    self.no_abbr += keys.len();
                    self.ins_typebuf(&keys, mapping::Remap::None);
                    self.auto_format(false, true);
                    self.inserted_space = false;
                    return;
                }
                // `ins_reg`: a register that does not exist or is empty cannot be inserted.
                None => {
                    self.vim_beep("register");
                    self.auto_format(false, true);
                    self.inserted_space = false;
                    return;
                }
            },
            ('v', KeyCode::Char(c @ 'a'..='z')) if ctrl => {
                char::from(c as u8 - b'a' + 1).to_string()
            }
            ('v', KeyCode::Char(c)) if !ctrl && literal::Lit::begin(c).is_some() => {
                (self.lit, self.insert_pending) = (literal::Lit::begin(c), Some('l'));
                return;
            }
            ('v', KeyCode::Char(c)) => c.to_string(),
            ('k', KeyCode::Char(c)) if !ctrl => {
                (self.dig_first, self.insert_pending) = (Some(c), Some('K'));
                return;
            }
            ('K', KeyCode::Char(c)) if !ctrl => match self.dig_first.take() {
                Some(a) => digraphs::typed(&self.user_digraphs, a, c).to_string(),
                None => return,
            },
            ('v', KeyCode::Tab) => "\t".into(),
            ('v', KeyCode::Escape) => "\x1b".into(),
            ('v', KeyCode::Enter) => "\n".into(),
            // `ins_ctrl_v` and `ins_digraph` (`get_digraph` returns a special second key too): a special key (or one with a
            // modifier) is inserted as its name (`insert_special`).
            ('k' | 'K' | 'v', code)
                if !matches!(code, KeyCode::Char(_)) && {
                    let m = getchar::mkey_of(key);
                    m.code < 0 || m.mods != 0
                } =>
            {
                self.dig_first = None;
                getchar::mkey_of(key).display(false, false)
            }
            // `ins_reg`: no valid register name.
            ('r', _) => {
                self.vim_beep("register");
                self.auto_format(false, true);
                self.inserted_space = false;
                return;
            }
            _ => return,
        };
        // `ins_ctrl_v` after a cursor key: the `Ctrl+V` went into the redo buffer before `stop_arrow` reset it, `.` has the char alone.
        if p == 'v'
            && let Some(jump) = self.lit_after_arrow.take()
        {
            let is_lit = |k: &KeyEvent| {
                k.modifiers.contains(KeyModifiers::CONTROL)
                    && matches!(k.code, KeyCode::Char('v' | 'q'))
            };
            if self.insert_keys.len() >= 2 && is_lit(&self.insert_keys[self.insert_keys.len() - 2])
            {
                self.insert_keys.remove(self.insert_keys.len() - 2);
            }
            if jump
                && !self.replaying
                && self.rec.len() >= 2
                && is_lit(&self.rec[self.rec.len() - 2])
            {
                self.rec.remove(self.rec.len() - 2);
            }
        }
        self.insert_typed(&s);
        self.auto_format(false, true);
    }

    /// Types what `Ctrl+V` or `Ctrl+K` made: over the character under the cursor in Replace mode.
    fn insert_typed(&mut self, s: &str) {
        let mut chars = s.chars();
        match (self.replacing.is_some(), chars.next(), chars.next()) {
            (true, Some(c), None) => self.replace_char(c),
            (true, _, _) => s.chars().for_each(|c| self.replace_char(c)),
            _ => self.insert(s),
        }
    }

    /// A key while the digits of a `Ctrl+V` code are typed; false when it ends the code without
    /// being a part of it (the caller handles it as an ordinary key).
    fn insert_lit_key(&mut self, key: KeyEvent) -> bool {
        let Some(mut lit) = self.lit.take() else {
            return false;
        };
        let plain = match key.code {
            KeyCode::Char(c)
                if !key
                    .modifiers
                    .intersects(KeyModifiers::CONTROL | KeyModifiers::ALT) =>
            {
                Some(c)
            }
            _ => None,
        };
        let step = plain.map_or(literal::Push::End, |c| lit.push(c));
        if step == literal::Push::More {
            (self.lit, self.insert_pending) = (Some(lit), Some('l'));
            return true;
        }
        if let Some(c) = lit.finish() {
            // `ins_ctrl_v`: what is inserted (and the `.` register) has the `Ctrl+V` and the char it made, not the digits.
            let is_lit = |k: &KeyEvent| {
                k.modifiers.contains(KeyModifiers::CONTROL)
                    && matches!(k.code, KeyCode::Char('v' | 'q'))
            };
            let after = self.lit_after_arrow.take();
            let keep = usize::from(after.is_none());
            if let Some(p) = self.insert_keys.iter().rposition(is_lit) {
                let end = if step == literal::Push::Full {
                    None
                } else {
                    self.insert_keys.pop()
                };
                self.insert_keys.truncate(p + keep);
                self.insert_keys.push(KeyCode::Char(c).into());
                self.insert_keys.extend(end);
            }
            // What `.` repeats is the same (`AppendToRedobuffLit`).
            if !self.replaying
                && let Some(p) = self.rec.iter().rposition(is_lit)
            {
                let end = if step == literal::Push::Full {
                    None
                } else {
                    self.rec.pop()
                };
                self.rec.truncate(p + usize::from(after != Some(true)));
                self.rec.push(KeyCode::Char(c).into());
                self.rec.extend(end);
            }
            self.insert_typed(c.encode_utf8(&mut [0; 4]));
            self.auto_format(false, true);
        }
        step == literal::Push::Full
    }

    /// Insert `Ctrl+W` (`word`) and `Ctrl+U`: deletes the word before the cursor (blanks, then a
    /// run of one class), or back to the indent (to the line start from the indent or before it).
    /// At the line start they join the line to the one above, like Backspace.
    fn delete_before(&mut self, word: bool) {
        let (line, col) = (self.win.line, self.win.col);
        let kw = self.buf.opts.kw;
        if col == 0 {
            // `ins_bs`: deleting the line break of the line Insert started in moves `Insstart` to the end of the line above.
            if self.ins_start.is_some_and(|(l, _)| l == line) && line > 0 {
                self.u_save_lines(line - 1, line);
                let above = line - 1;
                self.set_ins_start(Some((above, self.line_chars(above))));
            }
            let end = self.offset();
            self.move_left();
            let start = self.offset();
            self.edit_delete(start..end);
            self.auto_indent = None;
            return;
        }
        // `ins_bs`: `call_fix_indent` when Ctrl+U keeps the indent.
        let mut call_fix_indent = false;
        let to = if word {
            let mut it = self
                .bwd((line, col - 1))
                .take_while(|&((l, _), _)| l == line)
                .peekable();
            let mut to = col;
            while let Some(&((_, c), ch)) = it.peek()
                && class(ch, &kw) == 0
            {
                (to, _) = (c, it.next());
            }
            if let Some(&(_, ch)) = it.peek() {
                let cls = class(ch, &kw);
                while let Some(&((_, c), ch)) = it.peek()
                    && class(ch, &kw) == cls
                {
                    (to, _) = (c, it.next());
                }
            }
            to
        } else {
            // `ins_bs`: 'autoindent' or C indenting keeps the indent (`mincol`).
            let indent = self.first_non_blank(line);
            call_fix_indent = col > indent && (self.buf.opts.autoindent || self.cindent_on());
            if call_fix_indent { indent } else { 0 }
        };
        // `ins_bs`: the loop stops where Insert began (`Insstart_orig`) when it gets there from the right.
        // (The loop stops where the byte of the cursor is the one of `Insstart_orig`: a byte inside a char is never stopped at.)
        let text = self.buf.doc.text().line(line).into_owned();
        let to = match self.insstart_orig() {
            Some((l, b))
                if l == line && text.is_char_boundary(b.min(text.len())) && b <= text.len() =>
            {
                let c = graphemes::col_of(&text, b);
                if graphemes::byte_of(&text, c) == b && c < col && to < c {
                    c
                } else {
                    to
                }
            }
            _ => to,
        };
        let (start, end) = (self.offset_of((line, to)), self.offset());
        self.edit_delete(start..end);
        self.set_col(to);
        if self.line_byte(line, to) <= 1 {
            self.auto_indent = None;
        }
        // `fix_indent` ('lisp' is not an option of rim).
        if call_fix_indent && self.cindent_on() {
            self.do_c_expr_indent();
        }
        self.ins_bs_lower_orig();
    }

    /// The end of `ins_bs`: if deleted before the insertion point, adjust it.
    pub(super) fn ins_bs_lower_orig(&mut self) {
        let b = self.line_byte(self.win.line, self.win.col);
        if let Some((l, c)) = self.ins_start_orig
            && l == self.win.line
            && b < c
        {
            self.ins_start_orig = Some((l, b));
        }
    }

    /// Enter: splits the line; the new one gets the indent before the cursor (autoindent).
    fn newline(&mut self) {
        if self.replacing == Some(replace::Replace::Virtual) {
            return self.vreplace_newline();
        }
        // `ins_eol`: put the cursor on the NUL when it is on the last char with `coladd` (after `Ctrl+O`).
        if self.virtual_active() && self.win.coladd > 0 {
            let v = self.cursor_vcols().2;
            let (c, a, _) = self.coladvance2(self.win.line, false, true, v);
            (self.win.col, self.win.coladd) = (c, a);
        }
        let line = self.buf.doc.text().line(self.win.line).into_owned();
        let ai = self.buf.opts.autoindent;
        let split = graphemes::byte_of(&line, self.win.col.min(graphemes::count(&line)));
        let saved = &line[..split];
        let do_comments = self.has_format_option('r');
        // `open_line` makes the indent again (`set_indent`) as 'expandtab' says, it does not copy it (without 'copyindent'); the
        // indent of ^^D in Insert mode is the second line indent.
        let second = self.old_indent.take().unwrap_or(0);
        let first = line[split..]
            .trim_start_matches([' ', '\t'])
            .bytes()
            .next()
            .unwrap_or(0);
        let did_ai = self.auto_indent.is_some();
        let (newindent, do_si, no_si) = self.open_line_indent(
            self.win.line,
            saved,
            true,
            do_comments,
            Some(first),
            did_ai,
            second,
            false,
        );
        // `open_line`: after an auto indent nothing was typed on the line (`did_ai`), so the blanks it ends with go.
        let trunc_line = self.auto_indent == Some(self.win.line) && self.replacing.is_none();
        self.clear_auto_indent();
        let cino = self.cino();
        let line_white = self.linewhite(self.win.line as i64);
        let do_cindent = self.cindent_on() && self.in_cinkeys(0x101, b' ', line_white, &cino);
        let after_code = self.buf.opts.cindent && do_cindent && !self.has_format_option('/');
        let (prefix, leader_len, indent_len) = self.comment_prefix(
            self.win.line,
            saved,
            split,
            newindent,
            do_comments,
            false,
            true,
            after_code,
        );
        let saved_pi = self.copyindent_pi(indent_len);
        // Strange Vi behaviour: In Replace mode, typing a NL will not delete the character under the cursor.  Only push a NUL on the
        // replace stack, nothing to put back when the NL is deleted.  `open_line`: then the blanks it deletes after the cursor,
        // preceded by a NUL.
        let replace = self.replacing == Some(replace::Replace::Normal);
        if replace {
            self.replace_push_nul();
            self.replace_push_nul();
        }
        self.marks_split = true;
        self.ins_no_break = true;
        let lines_before = self.line_count();
        self.swap_batch += 1;
        self.insert(&format!("\n{prefix}"));
        self.ins_no_break = false;
        self.marks_split = false;
        if trunc_line && at_head_has_blanks(&self.buf.doc.text().line(self.win.line - 1)) {
            let head = self.win.line - 1;
            let text = self.buf.doc.text().line(head).into_owned();
            let start = self.buf.doc.text().line_to_offset(head);
            self.edit_delete(start + text.trim_end_matches([' ', '\t']).len()..start + text.len());
        }
        // `open_line` with 'autoindent': the blanks the text moved to the new line starts with go.
        let (at, rest) = (
            self.win.line,
            self.buf.doc.text().line(self.win.line).into_owned(),
        );
        let from = graphemes::byte_of(&rest, self.win.col.min(graphemes::count(&rest)));
        let blanks = if ai {
            rest.as_bytes()[from..]
                .iter()
                .take_while(|b| matches!(b, b' ' | b'\t'))
                .count()
        } else {
            0
        };
        if replace {
            self.replace_push(&rest.as_bytes()[from..from + blanks]);
            // for each character of the new indent and comment leader, there must be a NUL on the replace stack
            for _ in 0..prefix.len() {
                self.replace_push_nul();
            }
        }
        if blanks > 0 {
            let b = graphemes::col_of(&rest, from + blanks);
            let range = self.range((at, self.win.col), (at, b), Kind::Exclusive);
            self.edit_delete(range);
        }
        self.swap_batch -= 1;
        if self.line_count() > lines_before {
            self.swap_ml_open_line(at, Some(at - 1));
        }
        // `open_line`: no `U` after adding a line.
        self.u_clearline();
        // `open_line`: `did_ai` with 'autoindent' or 'smartindent', whatever the indent, and with a comment leader.
        self.auto_indent = (ai || do_si || leader_len > 0).then_some(self.win.line);
        if no_si {
            self.si.did = false;
        }
        self.can_cindent = true;
        if do_cindent {
            self.do_c_expr_indent();
        }
        self.buf.opts.preserveindent = saved_pi;
    }

    /// `stop_arrow`: the first change after an arrow key starts a new insertion at the cursor. `Insstart_orig` stays
    /// where it was when the cursor moved right of it (no new insertion for the block operators then).
    fn stop_arrow(&mut self) {
        self.arrow_used = false;
        let jumped = mem::take(&mut self.arrow_jump);
        let need_undo = self.ins_need_undo;
        self.u_save_cursor();
        self.ins_need_undo = false;
        let here = (self.win.line, self.win.col);
        self.set_ins_start(Some(here));
        self.ins_start_textlen = self.str_cells(&self.buf.doc.text().line(self.win.line), 0);
        // Don't update the original insert position when moved to the right, except when nothing was inserted yet.
        // (Neovim compares the columns only, in bytes.)
        if let (Some((_, b)), Some((_, ob))) = (self.ins_start_b, self.insstart_orig())
            && b > ob
            && !need_undo
        {
            self.update_orig = false;
        }
        // A new insertion: what is typed from here on is what `.` and the `.` register hold (`ResetRedobuff`, `1i`).
        let key = self.insert_keys.pop();
        self.insert_keys.clear();
        self.insert_keys.extend(key);
        // (After a cursor key the insert `.` repeats goes on.)
        if !self.replaying && jumped {
            let n = self.rec.len().saturating_sub(1);
            self.rec_cmd = Some((None, "i".into(), n));
        }
        // (`ResetRedobuff`: the new insertion is what `.` repeats, also when it changes nothing.)
        self.redo_force = true;
    }

    /// `ins_ctrl_g`: the key after `Ctrl+G` in Insert mode. `u` starts a new undoable change (`u_sync`; `Insstart` moves here and
    /// `Insstart_orig` stays); `j` and `k` move a line down and up to the column where Insert began.
    /// The first test of `ins_bs`: Backspace cannot delete anything here.
    fn ins_bs_denied(&self) -> bool {
        let (line, col) = (self.win.line, self.win.col);
        let empty = self.line_count() == 1 && self.line_chars(0) == 0;
        let start = self
            .insstart_orig()
            .unwrap_or((line, self.line_byte(line, col)));
        let o = &self.buf.opts;
        empty
            || (line == 0 && col == 0)
            || (!o.can_bs("start")
                && (self.arrow_used || (line == start.0 && self.line_byte(line, col) <= start.1)))
            || (!o.can_bs("indent") && !self.arrow_used && self.auto_indent == Some(line) && {
                let ai = self.indent_of(line).chars().count();
                ai > 0 && col <= ai
            })
            || (!o.can_bs("eol") && col == 0)
    }

    fn ins_ctrl_g(&mut self, key: KeyEvent) {
        let ctrl = key.modifiers.contains(KeyModifiers::CONTROL);
        match key.code {
            KeyCode::Char('u') if !ctrl => {
                self.u_sync(true);
                self.ins_need_undo = true;
                // Need to reset Insstart, esp. because a BS that joins a line to the previous one must save for undo.
                self.update_orig = false;
                self.set_ins_start(Some((self.win.line, self.win.col)));
                self.ins_edited = false;
            }
            KeyCode::Char('j') | KeyCode::Down | KeyCode::Char('k') | KeyCode::Up => {
                let down = matches!(key.code, KeyCode::Char('j') | KeyCode::Down);
                let before = (self.win.line, self.win.col);
                let to = if down {
                    Some(before.0 + 1)
                } else {
                    before.0.checked_sub(1)
                }
                .filter(|&l| l < self.line_count());
                if let Some(l) = to {
                    let start = self.ins_start.map_or(0, |(il, ic)| {
                        let s = self.buf.doc.text().line(il);
                        graphemes::cell_range(&s, ic, self.buf.opts.tabs(), self.wrap_w()).0
                    });
                    self.win.line = l;
                    self.win.col = self.coladvance(l, start);
                    self.win.want_set = true;
                    if !self.arrow_used {
                        self.start_arrow(before, false);
                    }
                    // `start_arrow` captures `CTRL-G j` and `CTRL-G k` in what `.` repeats.
                    if !self.replaying {
                        self.rec
                            .push(KeyEvent::new(KeyCode::Char('g'), KeyModifiers::CONTROL));
                        self.rec.push(char_key(if down { 'j' } else { 'k' }));
                    }
                } else {
                    // `ins_up`, `ins_down`: no line there.
                    self.vim_beep("cursor");
                }
            }
            // `CTRL-G U` (do not break undo for the next cursor key) and `<Esc>` (cancel).
            KeyCode::Char('U') | KeyCode::Escape => {}
            // An unknown `CTRL-G` command is reserved for the future.
            _ => self.vim_beep("ctrlg"),
        }
    }

    /// `start_arrow`: a cursor key that moved ends the insertion as Esc does (the text typed so far is the last inserted text,
    /// `'[` and `']` are its ends, the undo group is closed); the next change starts a new one (`stop_arrow`). `end` is where the
    /// cursor was before the key.
    /// `jump`: a move `start_arrow` gets no key for (`NUL`), which also ends what `.` repeats; after a cursor key `.` repeats the
    /// whole insert, the key included (64a301184e).
    pub(super) fn start_arrow(&mut self, end: Pos, jump: bool) {
        if !self.arrow_used {
            self.stop_insert_format();
            // `stop_insert`: abandon replace stack
            self.rstack.clear();
            self.insert_repeat.0 = 1;
            let keys = mem::take(&mut self.insert_keys);
            self.last_insert_keys = Some(keys.clone());
            self.last_insert = Some(keys_text(&keys));
            let end = self.mark_off(end.0, end.1);
            let start = self.ins_start;
            self.unlocked(|e| {
                e.set_op_marks(end, end);
                if let Some((l, c)) = start {
                    e.put_mark('[', l, c);
                }
            });
        } else if !jump || self.arrow_jump {
            return;
        }
        // (After a cursor key the session goes on: the `.` it sets here is replaced when it ends.)
        self.redo_force |= self.arrow_used;
        self.end_command();
        self.arrow_used = true;
        self.arrow_jump = jump;
    }

    /// `Ctrl+O` in Insert mode leaves it for one Normal command (`restart_edit`). `visual`: the mouse started a Visual area while
    /// Insert mode was still active (`do_mouse` then stuffs `Ctrl+O`), which stays active as the mode after Insert leaves.
    pub(super) fn ins_ctrl_o(&mut self, key: Option<KeyEvent>, visual: Option<VKind>) {
        // set curwin->w_curswant for next K_DOWN or K_UP (the loop of `edit()` before each key)
        if !self.arrow_used {
            self.win.want_set = true;
        }
        // One Normal command; a count no longer repeats the insert (vim).
        self.insert_repeat = (1, false);
        // `stop_insert`: abandon replace stack
        self.rstack.clear();
        // `ins_esc` with `restart_edit`: Insert mode is left, with its events.
        self.ins_apply_autocmds(script::auevents::EVENT_INSERTLEAVEPRE);
        self.insert_one = Some((self.win.line, self.win.col));
        self.ins_at_eol = self.win.col >= self.line_chars(self.win.line);
        // `ins_esc`: the insertion so far is the change `.` repeats, ended by an Esc (`AppendToRedobuff(ESC_STR)`), and the last
        // inserted text; after a cursor key `start_arrow` did that already.
        if let Some(key) = key
            && self.insert_keys.last() == Some(&key)
        {
            self.insert_keys.pop();
        }
        if !self.arrow_used || !self.arrow_jump {
            // `ins_esc` appends the Esc after a cursor key too: the session with its moves is what `.` repeats.
            self.redo_force |= self.arrow_used;
            if let Some(key) = key
                && !self.replaying
                && self.rec.last() == Some(&key)
            {
                self.rec.pop();
                self.rec.push(KeyCode::Escape.into());
            }
        }
        if !self.arrow_used {
            let keys = self.insert_keys.clone();
            self.last_insert = Some(keys_text(&keys));
            self.last_insert_keys = Some(keys);
            // `stop_insert`: `'[` is where the insert started, `']` where it ended.
            let end = self.offset();
            let start = self.ins_start;
            self.unlocked(|e| {
                e.set_op_marks(end, end);
                if let Some((l, c)) = start {
                    e.put_mark('[', l, c);
                }
            });
        }
        self.end_command();
        self.mode = match visual {
            Some(kind) => Mode::Visual(kind),
            None => Mode::Normal,
        };
        self.may_trigger_modechanged();
        self.ins_apply_autocmds(script::auevents::EVENT_INSERTLEAVE);
    }

    fn leave_insert(&mut self) {
        if let Some(l) = self.bs_ai.take() {
            let col = self.offset() - self.buf.doc.text().line_to_offset(self.win.line);
            if self.win.line != l || col <= 1 {
                self.auto_indent = None;
            }
        }
        let (n, open) = mem::replace(&mut self.insert_repeat, (1, false));
        let keys = mem::take(&mut self.insert_keys);
        // After a cursor key the insertion was ended by `start_arrow`: `Esc` has nothing to add to what `.` holds.
        if !self.arrow_used {
            self.last_insert_keys = Some(keys.clone());
            // `get_last_insert`: what was typed (an Enter is a line break).
            self.last_insert = Some(keys_text(&keys));
        }
        for r in 1..n {
            // `insert_check`: with the last repeat left (`count <= 1`) the top line follows the cursor before every key.
            let last = r + 1 == n;
            if last {
                self.update_topline_cursor();
            }
            if open {
                self.open_line(true);
            }
            // Each repeat is typed ahead as one run: `'.` is where the last one began.
            self.ins_batch = false;
            self.key_stuffed = true;
            for (i, &k) in keys.iter().enumerate() {
                if last {
                    self.update_topline_cursor();
                }
                self.peek_key = keys.get(i + 1).copied();
                self.insert_key(k);
            }
            self.key_stuffed = false;
            self.peek_key = None;
            if last {
                self.update_topline_cursor();
            }
        }
        self.insert_keys.clear();
        let block = self.finish_block_insert();
        // `ins_esc`: when an autoindent was removed `w_curswant` stays after the indent (the cursor column is not the one wanted).
        let (temp, temp_vcol) = (self.win.col, self.cursor_vcols().0);
        if !self.arrow_used {
            self.stop_insert_format();
        }
        self.stop_insert_ai();
        let indent_removed = self.win.col != temp;
        if indent_removed {
            self.win.want_col = temp_vcol;
            self.win.want_set = false;
        }
        let quiet = self.ins_quiet;
        if !quiet {
            self.ins_apply_autocmds(script::auevents::EVENT_INSERTLEAVEPRE);
        }
        self.replacing = None;
        // `stop_insert`: abandon replace stack
        self.rstack.clear();
        // `stop_insert`: `'[` is where the insert started, `']` where it ended.
        let end = self.offset();
        let start = self.ins_start.take();
        // (`Insstart` is a byte: the text before it may have changed, the mark is still that byte of the line.)
        let start_b = self.ins_start_b;
        let was_arrow = self.arrow_used;
        // `ins_esc` after a cursor key: the Esc closes the session `.` repeats, moves included.
        self.redo_force |= was_arrow && !mem::take(&mut self.arrow_jump);
        (self.ins_start_orig, self.ins_start_b, self.update_orig) = (None, None, true);
        self.arrow_used = false;
        self.ins_edited = false;
        self.interrupted = false;
        // `ins_esc`: after a cursor key `stop_insert` ran at the key, with the marks of the text typed before it.
        let lock = mem::take(&mut self.scripts.cmod_lockmarks);
        if !was_arrow {
            self.set_op_marks(end, end);
            if let Some((line, col)) = start_b {
                // (Not checked against the line: `'[` may be past its end, as `b_op_start` is.)
                self.put_op_mark(
                    '[',
                    buffers::Mark {
                        line,
                        col,
                        coladd: 0,
                    },
                );
            } else if let Some((l, c)) = start {
                self.put_mark('[', l, c);
            }
        }
        // `block_insert` sets `']` after Insert mode has set its own.
        if let Some(off) = block.op_end {
            self.put_off(']', off);
        }
        self.scripts.cmod_lockmarks = lock;
        // `^`: where Insert mode was left, for `gi` (with its `coladd`).
        self.put_off('^', self.offset());
        if let Some(mk) = self.buf.marks.get_mut(&'^') {
            mk.coladd = self.win.coladd;
        }
        self.end_command();
        // `insert_check` runs before the Esc is read: with no repeat left `update_curswant()` takes the column the cursor is on
        // (past the last char), and `ins_esc` only flags it for a new update. An Ex command that follows (`:m`, `:t`, `:N`) uses
        // this raw value, as `beginline()` does not update it.
        self.update_curswant();
        self.win.want_set |= !was_arrow && !indent_removed;
        // `ins_esc`: the cursor goes back onto the last char typed (or the virtual cell before it).
        let mut keep_end = false;
        if block.cursor.is_none() && (self.win.col > 0 || self.win.coladd > 0) {
            if self.win.coladd > 0 || self.ve_flags() == options::VE_ALL {
                keep_end = self.win.coladd > 0 && self.ve_flags() != options::VE_ALL;
                self.virtual_oneleft();
            } else {
                self.set_col(self.win.col - 1);
            }
        }
        self.mode = Mode::Normal;
        // The cursor is where it was, but a Tab under it now covers its last cell, not its first.
        self.win.view.valid &= !(topline::VALID_VIRTCOL | topline::VALID_WCOL);
        if let Some(p) = block.cursor {
            (self.win.line, self.win.col) = p;
            self.win.want_set = true;
        }
        if !(keep_end && self.win.col >= self.line_chars(self.win.line)) {
            self.clamp_normal();
        }
        self.may_trigger_modechanged();
        self.fold_update_after_insert();
        // `insert_execute`: not after `Ctrl-C`.
        if !quiet && !mem::take(&mut self.ins_leave_ctrl_c) {
            self.ins_apply_autocmds(script::auevents::EVENT_INSERTLEAVE);
        }
        self.ins_leave_ctrl_c = false;
        // `op_change` and `do_pending_operator` (`I`/`A` of a block) format after `edit()` returns.
        if std::mem::take(&mut self.format_after_insert) {
            self.auto_format(false, true);
        }
        // `edit()` after the loop of `ins_esc`.
        self.pum_check_clear();
    }

    /// A search for typed `pat`, with `ignorecase`/`smartcase` applied (`pat` is kept as typed).
    fn new_search(&self, pat: &str) -> Result<Search, String> {
        // `(?m)`: `^` and `$` are the start and the end of a line, as in vim.
        let mut s = Search::new(&format!("(?m){}", self.buf.opts.case_pattern(pat)))?
            .with_src(search::Src::Pat(pat.into()), Some(&self.buf.opts));
        s.pat = pat.into();
        Ok(s)
    }

    /// `ex_undo`, `ex_redo` and `ex_later` (`:earlier`, `:later`): `:undo`, `:undo N`, `:undo!`, `:redo`, `:earlier {N}[smhdf]`.
    fn time_travel(&mut self, name: &str, bang: bool, arg: &str) {
        match name {
            "redo" => self.u_redo(1),
            "undo" if arg.is_empty() => {
                if bang {
                    self.u_undo_and_forget(1);
                } else {
                    self.u_undo(1);
                }
            }
            "undo" => {
                let Ok(step) = arg.parse::<i64>() else {
                    return self.error(format!("E488: Trailing characters: {arg}"));
                };
                if !bang {
                    return self.undo_time(step, false, false, true);
                }
                // `:undo! N`: N must be an older change on this branch (and then the changes after it are forgotten).
                let (cur, bad) = (
                    self.buf.undo.seq_cur as i64,
                    "E5767: Cannot use :undo! to redo or move to a different undo branch",
                );
                if step >= cur {
                    return self.error(bad);
                }
                let t = &self.buf.undo;
                let (mut count, mut uhp) = (0, t.curhead.or(t.newhead));
                while let Some(u) = uhp.filter(|&u| t.headers[u].seq as i64 > step) {
                    (uhp, count) = (t.headers[u].next, count + 1);
                }
                if step != 0 && uhp.is_none_or(|u| (t.headers[u].seq as i64) < step) {
                    return self.error(bad);
                }
                self.u_undo_and_forget(count);
            }
            _ => {
                let (num, unit) =
                    arg.split_at(arg.find(|c: char| !c.is_ascii_digit()).unwrap_or(arg.len()));
                let (mut count, mut rest) = (1i64, unit);
                if !num.is_empty() {
                    count = num.parse().unwrap_or(i64::from(i32::MAX));
                }
                let (mut sec, mut file) = (false, false);
                if !num.is_empty() {
                    match unit.chars().next() {
                        Some('s') => (sec, rest) = (true, &unit[1..]),
                        Some('m') => (sec, rest, count) = (true, &unit[1..], count * 60),
                        Some('h') => (sec, rest, count) = (true, &unit[1..], count * 3600),
                        Some('d') => (sec, rest, count) = (true, &unit[1..], count * 86400),
                        Some('f') => (file, rest) = (true, &unit[1..]),
                        _ => {}
                    }
                } else {
                    rest = unit;
                }
                if !rest.is_empty() {
                    self.error(format!("E475: Invalid argument: {arg}"));
                } else {
                    self.undo_time(
                        if name == "earlier" { -count } else { count },
                        sec,
                        file,
                        false,
                    );
                }
            }
        }
    }

    /// `Ctrl+G`: name, modified flag, line count and position in percent, cut at the start when it does not fit (`msg_trunc`).
    fn file_info(&self) -> String {
        self.msg_may_trunc(self.file_info_whole())
    }

    /// `fileinfo(false, false, true)`: the whole text of the message of `Ctrl+G`, `:file` and a file read.
    fn file_info_whole(&self) -> String {
        let lines = self.line_count();
        let name = short_name(&self.buf.name(), &std::env::var("HOME").unwrap_or_default());
        let b = &self.buf;
        let dirty = self.is_dirty();
        let o = &b.opts;
        // (No `[Read errors]`: `BF_READERR` is not tracked, see `list_buffers`.)
        let flags = format!(
            "{}{}{}",
            if b.notedited && !o.bt_dontwrite() {
                "[Not edited]"
            } else {
                ""
            },
            if b.new_file && !o.bt_dontwrite() {
                "[New]"
            } else {
                ""
            },
            if o.readonly {
                if o.shortmess('r') {
                    "[RO]"
                } else {
                    "[readonly]"
                }
            } else {
                ""
            },
        );
        let state = if dirty {
            if o.shortmess('m') {
                " [+]"
            } else {
                " [Modified]"
            }
        } else {
            " "
        };
        let tail = if b.ml_empty() {
            "--No lines in buffer--".to_string()
        } else {
            format!(
                "{lines} line{} --{}%--",
                if lines == 1 { "" } else { "s" },
                (self.win.line + 1) * 100 / lines
            )
        };
        format!(
            "\"{name}\"{state}{flags}{}{tail}{}",
            if dirty || !flags.is_empty() || o.readonly {
                " "
            } else {
                ""
            },
            self.append_arg_number()
        )
    }

    /// `g Ctrl+G`: cursor position against the text's totals (columns and chars from the
    /// library's char metrics; words are blank-separated, counted by a scan).
    fn counts(&self) -> String {
        let text = self.buf.doc.text();
        let off = self.offset();
        let all = text.slice(0..text.len());
        // The cursor's word is the last one starting at or before it.
        let starts: Vec<usize> = all
            .split_whitespace()
            .map(|w| w.as_ptr() as usize - all.as_ptr() as usize)
            .collect();
        let (words, word) = (starts.len(), starts.partition_point(|&s| s <= off));
        format!(
            "Col {} of {}; Line {} of {}; Word {} of {}; Char {} of {}; Byte {} of {}",
            self.win.col + 1,
            self.line_chars(self.win.line),
            self.win.line + 1,
            self.line_count(),
            word,
            words,
            text.offset_to_char(off) + 1,
            text.char_count(),
            off + 1,
            text.len(),
        )
    }

    /// `:[range]s/pat/rep/[flags]`: one undo step through `Document::replace_matching`.
    /// `do_sub` up to the search: the pattern and replacement (typed, or the last substitute's), the flags (they stay from
    /// one `:s` to the next), the count and the end of the command.
    fn substitute(&mut self, s: substitute::Sub) {
        self.do_sub(s, None);
    }

    /// `vim_regsub_multi` of `\=` in `:s`: the replacement of each match in `found` (byte ranges of `hay`: the text, with the line
    /// break the last line may take), the expression evaluated in turn with `submatch()` giving its groups, a line each, on the
    /// text as `do_sub` has it then: it puts a line into the buffer once its last match is done, or a match took a line break
    /// (the line it ended in is joined to it), and the lines the replacements break off before that go above the line at once.
    /// So an expression sees the lines above substituted and its own line as it was, the cursor on the match in it. With
    /// `count` (`n`) nothing is substituted. The text and the cursor are put back after.
    /// With `cut`, the preview: the matches it keeps (`cut.deferred`) stop at the line the loop of `do_sub` does not come to.
    /// An expression that leaves `aborting()` true (an error in `:try` or under `abort`, once a function is called after it:
    /// `update_force_abort`) ends the command: its match is not substituted (`sublen == 0 || aborting()`) and the loop over the
    /// lines stops. A count has counted it already, and the matches after it on its line too; the list is then shorter than `found`, and
    /// the second value is where the cursor was put for that match (`curwin->w_cursor`, where `do_sub` leaves it).
    fn sub_expr_reps(
        &mut self,
        hay: &Text,
        re: &piece_tree::Regex,
        src: &str,
        found: &[Range<usize>],
        count: bool,
        cut: Option<&cmdpreview::PreviewCut>,
    ) -> (Vec<String>, Option<(usize, usize)>) {
        let cursor = (self.win.line, self.win.col);
        let base = self.buf.doc.text().clone();
        // The buffer as `do_sub` has it; offsets of `base` from the line being substituted on are `delta` further in it.
        let (mut view, mut delta) = (base.clone(), 0isize);
        // The line being substituted (`lnum`): where it starts in `view`, how far it is copied (`copycol`), the text made of it
        // since the last line break a replacement put (`new_start`), and the match before (to know when the line is done).
        let (mut ls, mut copy, mut acc) = (0, 0, String::new());
        let mut prev: Option<&Range<usize>> = None;
        let mut out = Vec::with_capacity(found.len());
        let mut aborted = None;
        for (i, m) in found.iter().enumerate() {
            let gate = cut.map(|c| (c, c.deferred.borrow()[i]));
            if let Some((c, (l, true, _))) = gate
                && !c.reaches(l)
            {
                break;
            }
            let groups = hay
                .captures_from(re, m.start)
                .next()
                .filter(|g| g[0].as_ref() == Some(m))
                .unwrap_or_else(|| vec![Some(m.clone())]);
            let groups = groups
                .iter()
                .map(|g| g.clone().map(|r| hay.slice(r).into_owned()))
                .collect();
            let start = m.start.min(base.len());
            let next_line = prev.is_none_or(|p| {
                hay.slice(p.clone()).contains('\n')
                    || base.offset_to_line(p.start.min(base.len())) != base.offset_to_line(start)
            });
            if next_line && prev.is_some() {
                // `ml_replace` of the line done (the lines a match took go with it).
                view.delete(ls..copy);
                view.insert(ls, &acc);
                delta += acc.len() as isize - (copy - ls) as isize;
            }
            let at = start.saturating_add_signed(delta);
            if next_line {
                ls = view.line_to_offset(view.offset_to_line(at));
                (copy, acc) = (ls, String::new());
            }
            if !view.ptr_eq(self.buf.doc.text()) {
                self.buf.doc.swap_text(view.clone());
            }
            (self.win.line, self.win.col) = self.pos_of(at);
            let rep = self
                .sub_expr(
                    &script::statefuncs::SubExpr::Src(src),
                    script::statefuncs::SubMatch {
                        groups,
                        lines: true,
                    },
                )
                .unwrap_or_default();
            if self.aborting() {
                aborted = Some((self.win.line, self.win.col));
                if count {
                    // (The expressions of the rest of the line find `aborting()`: their functions are not called.)
                    let line = base.offset_to_line(start);
                    out.extend(
                        found[i..]
                            .iter()
                            .take_while(|f| base.offset_to_line(f.start.min(base.len())) == line)
                            .map(|_| String::new()),
                    );
                }
                break;
            }
            if let Some((c, (l, _, takes))) = gate {
                c.substituted(
                    l,
                    takes,
                    rep.matches(['\r', '\n']).count() - rep.matches("\r\n").count(),
                );
            }
            if !count {
                acc.push_str(&view.slice(copy..at));
                acc.push_str(&rep.replace("\r\n", "\n").replace('\r', "\n"));
                copy = m.end.min(base.len()).saturating_add_signed(delta);
                // `ml_append` of the lines the replacement broke off.
                if let Some(cut) = acc.rfind('\n').map(|p| p + 1) {
                    view.insert(ls, &acc[..cut]);
                    (ls, copy, delta) = (ls + cut, copy + cut, delta + cut as isize);
                    acc.drain(..cut);
                }
                prev = Some(m);
            }
            out.push(rep);
        }
        if !base.ptr_eq(self.buf.doc.text()) {
            self.buf.doc.swap_text(base);
        }
        (self.win.line, self.win.col) = cursor;
        (out, aborted)
    }

    /// `do_sub`; with `pv`, the 'inccommand' preview (`cmdpreview_ns > 0`): nothing is remembered, nothing said, the text changed
    /// only after the second delimiter, and the matches kept in `pv`. True when the preview is to be shown (`pat != NULL`, no error
    /// before the search).
    pub(in crate::editor) fn do_sub(
        &mut self,
        s: substitute::Sub,
        mut pv: Option<&mut cmdpreview::PreviewLines>,
    ) -> bool {
        use substitute::LastSub;
        let preview = pv.is_some();
        let second_delim = s.second_delim;
        let tilde = s.tilde;
        // The pattern: typed, or `RE_SUBST` (`:s`, `:&`) or `RE_LAST` (`:~`, `:s//`, the `r` flag).
        let mut which_last = tilde;
        let mut which_search = false;
        let (typed_pat, rep) = match (&s.pat, &s.rep) {
            (Some(p), Some(r)) => {
                match s.backslash {
                    Some('&') => which_last = false,
                    Some(_) => which_search = true,
                    None => which_last = true,
                }
                // `sub_set_replacement`: the replacement typed is the one `:&` uses.
                (Some(p.clone()), r.clone())
            }
            _ => {
                let Some(last) = &self.last_sub else {
                    self.error("E33: No previous substitute regular expression");
                    return false;
                };
                (None, last.rep.clone())
            }
        };
        // `sub_set_replacement` is not done for the preview.
        if typed_pat.is_some() && !preview {
            self.last_sub = Some(LastSub {
                pat: self
                    .last_sub
                    .as_ref()
                    .map_or_else(String::new, |l| l.pat.clone()),
                rep: rep.clone(),
            });
            if let Some(raw) = &s.raw_rep {
                self.sub_raw = Some((raw.clone(), undo::now(), Default::default()));
            }
        }
        let mut flags = self.sub_flags;
        let (rest, r_flag) = flags.parse(&s.flags, self.buf.opts.gdefault);
        self.sub_flags = flags;
        which_last |= r_flag;
        // A count after the flags: that many lines from the last line of the range.
        let rest = rest.trim_start_matches([' ', '\t']);
        let mut lines = None;
        let mut after = rest;
        if rest.starts_with(|c: char| c.is_ascii_digit()) {
            let len = rest
                .find(|c: char| !c.is_ascii_digit())
                .unwrap_or(rest.len());
            match rest[..len].parse::<i64>() {
                Ok(n) if n > 0 && n < i64::from(i32::MAX) => lines = Some(n as usize),
                Ok(n) if n >= i64::from(i32::MAX) => {
                    self.error(format!("E1247: Value too large: {}", &rest[..len]));
                    return false;
                }
                _ if flags.error => {
                    self.error("E939: Positive count required");
                    return false;
                }
                _ => {}
            }
            after = &rest[len..];
        }
        let after = after.trim_start_matches([' ', '\t']);
        if !after.is_empty() && !after.starts_with('"') {
            self.error(format!("E488: Trailing characters: {after}"));
            return false;
        }
        let (first, last) = match self.range0(s.range.as_ref(), false) {
            // `cmdpreview_may_show`: a range given backwards is swapped.
            Ok(r) if preview => self.counted((r.0.min(r.1), r.0.max(r.1)), lines),
            Ok(r) => self.counted(r, lines),
            Err(e) => {
                self.error(e);
                return false;
            }
        };
        if let Some(pv) = pv.as_deref_mut() {
            pv.range = (first + 1, last + 1);
        }
        // The preview does not ask (`subflags.do_ask && cmdpreview_ns <= 0`).
        if flags.ask && !flags.count && !self.line_marks.is_empty() && !preview {
            // shortcut: no `c` flag under `:g`/`:normal` (the prompt would need the loop to wait), when someone needs it
            self.error("The c flag cannot be used here");
            return false;
        }
        // `search_regcomp`: an empty pattern is the one `which_pat` names.
        let pat = match typed_pat.filter(|p| !p.is_empty()) {
            Some(p) => {
                // `SEARCH_HIS`, which the preview leaves out.
                if !preview {
                    self.history
                        .add(cmdhist::HIST_SEARCH, &p, '\0', Some(self.maptick));
                }
                p
            }
            None => {
                let from = if which_search || which_last {
                    self.last_search.as_ref().map(|l| l.pat.clone())
                } else {
                    self.last_sub
                        .as_ref()
                        .map(|l| l.pat.clone())
                        .filter(|p| !p.is_empty())
                };
                match from {
                    Some(p) => p,
                    None => {
                        self.error(if which_search || which_last {
                            "E35: No previous regular expression"
                        } else {
                            "E33: No previous substitute regular expression"
                        });
                        if flags.error {
                            self.error("E476: Invalid command");
                        }
                        return false;
                    }
                }
            }
        };
        if !preview {
            // `old_sub` keeps the replacement as typed, before `regtilde`.
            let typed = self
                .last_sub
                .as_ref()
                .map_or_else(String::new, |l| l.rep.clone());
            self.last_sub = Some(LastSub {
                pat: pat.clone(),
                rep: typed,
            });
        }
        // `sub_joining_lines`: `:s/\n//` with no flag (or `g`, `l`, `p`, `#`) joins the lines of the range and the next.
        if pat == "\\n"
            && rep.is_empty()
            && !tilde
            && (s.flags.is_empty() || (s.flags.len() == 1 && "glp#".contains(&s.flags[..])))
        {
            // `sub_joining_lines` joins nothing for the preview, and there is none.
            if preview {
                return false;
            }
            self.win.line = first;
            let mut joined = last - first + 1;
            if last + 1 < self.line_count() {
                joined += 1;
            }
            if joined > 1 {
                self.join(joined - 1, false);
                // `do_join` ends with `check_cursor_col()`: a last piece that is empty leaves the column on the end of the line.
                self.clamp_normal();
                (self.scripts.sub_nsubs, self.scripts.sub_nlines) = (joined - 1, 1);
                self.do_sub_msg(false);
                let flag = s.flags.chars().next();
                if let Some(f) = flag.filter(|f| "lp#".contains(*f)) {
                    let l = self.win.line;
                    let text = self.print_line(l, f == '#', f == 'l');
                    self.info(text);
                }
            }
            if let Some(l) = self.last_search.as_mut() {
                l.pat = pat.clone();
                l.src = None;
            } else if let Ok(mut se) = Search::new("(?m)\\n") {
                se.pat = pat.clone();
                self.last_search = Some(se);
            }
            if let Some(mut se) = self.last_search.clone() {
                se.timestamp = undo::now();
                se.magic = true;
                se.additional = Default::default();
                self.sub_pat = Some(se);
                self.last_sub_used = true;
            }
            self.set_no_hlsearch(false);
            return false;
        }
        // `regtilde` (after `sub_joining_lines`, which leaves `reg_prev_sub`): `~` is the replacement before this one (`\~` is a
        // tilde), and this one is what `~` stands for next.
        // (Not for an expression: `\=` is evaluated as typed, and `~` stays the replacement before.)
        let rep: String = if rep.starts_with(substitute::SUB_EXPR) {
            rep
        } else {
            // Not remembered after a preview.
            let prev = if preview {
                self.sub_prev.clone()
            } else {
                std::mem::take(&mut self.sub_prev)
            };
            let out = substitute::raw_tilde(&rep, &prev, self.buf.opts.magic);
            if !preview {
                self.sub_prev = out.clone();
            }
            out
        };
        let s = SubRun {
            all: flags.all,
            ignore_case: flags.ic,
            confirm: flags.ask,
            count: flags.count,
            rep,
            error: flags.error,
            print: flags.print,
            number: flags.number,
            list: flags.list,
        };
        let pattern = match s.ignore_case {
            Some(true) => format!("(?i){pat}"),
            Some(false) => format!("(?-i){pat}"),
            None => self.buf.opts.case_pattern(&pat),
        };
        let mut search = match Search::new(&format!("(?m){pattern}")) {
            Ok(r) => r,
            Err(e) => {
                self.error(e);
                return false;
            }
        };
        // What `@/` and the next `n` show is the pattern as typed; `n` and 'hlsearch' compile it with the options, without the flags.
        search.pat = pat.clone();
        let search = search.with_src(
            search::Src::Pat(pat.clone()),
            s.ignore_case.is_none().then_some(&self.buf.opts),
        );
        let text = self.buf.doc.text().clone();
        let (start, end) = (text.line_to_offset(first), self.line_end_offset(last));
        // The last line has a line break the text does not hold: a pattern can match it.
        let hay = search::eol_hay(&text);
        if s.confirm && !s.count && !preview {
            self.set_sub_search(search.clone());
            self.hl = true;
            self.confirm = Some(Confirm {
                search,
                rep: s.rep,
                magic: self.buf.opts.magic,
                all: s.all,
                next: start,
                end,
                n: 0,
                lines: 0,
                last_line: None,
                ask: true,
                col0: None,
                cur: 0..0,
                did_save: false,
            });
            self.mode = Mode::Confirm;
            if !self.confirm_prompt() {
                // No match: nothing to ask, so the session must not outlive the command (it would swallow every key).
                self.confirm = None;
                self.mode = Mode::Normal;
                if s.error && !self.scripts.global_busy {
                    self.error(format!("E486: Pattern not found: {pat}"));
                }
                return false;
            }
            // `prompt_for_input` in the loop of `do_sub`: the command waits for each answer (keys not mapped, those of `:normal` first,
            // Esc when there are none: `vgetc` with `ex_normal_busy`), and what follows it on the line runs after the session.
            while self.confirm.is_some() {
                let key = self
                    .get_key(None, false)
                    .unwrap_or_else(|| KeyEvent::from(KeyCode::Escape));
                self.confirm_key(key);
            }
            return false;
        }
        // The preview looks at no more lines than the window shows once the preview window would be full.
        let cut = cmdpreview::PreviewCut::new(
            self.buf.opts.cmdwinheight,
            self.win.view.botline.max(1) as usize,
        );
        let magic = self.buf.opts.magic;
        let expr = s.rep.strip_prefix(substitute::SUB_EXPR).map(str::to_string);
        // The matches of a `\=` are kept before their expressions are evaluated: the evaluation follows the end of the preview.
        let defer = preview && expr.is_some() && second_delim && !s.count;
        // A match belongs to the line it starts on; without `g` only the first per line counts.
        let mut lines: Vec<usize> = Vec::new();
        let mut reach = 0;
        // `lastone`: once a match leaves `matchcol` at the end of its line, only a pattern `re_multiline` looks at the line break.
        let multiline = search::re_multiline(&pat, &self.buf.opts);
        let mut matchcol = None;
        let mut pick = |m: Range<usize>| {
            if m.start < start || m.start > end {
                return false;
            }
            let l = text.offset_to_line(m.start);
            if !multiline && lines.last() == Some(&l) && matchcol == Some(text.line_end(l)) {
                return false;
            }
            matchcol = Some(if m.is_empty() && m.end < text.line_end(l) {
                let ls = text.line_to_offset(l);
                ls + graphemes::next(&text.line(l), m.end - ls)
            } else {
                m.end
            });
            // A match that starts in a line an earlier match took (`do_again`) goes on the same output line.
            let new_line = lines.last() != Some(&l) && !(lines.last().is_some() && reach >= l);
            if preview && !defer && new_line && !cut.reaches(l) {
                return false;
            }
            if !s.all && lines.last() == Some(&l) {
                return false;
            }
            if new_line {
                lines.push(l);
            }
            reach = text.offset_to_line(m.end.min(text.len()));
            if preview {
                let takes = hay.offset_to_line(m.end) - hay.offset_to_line(m.start);
                if s.count {
                    cut.counted(l);
                } else if !second_delim {
                    cut.found(l, hay.offset_to_line(m.end));
                } else if defer {
                    cut.deferred.borrow_mut().push((l, new_line, takes));
                } else {
                    cut.pending.set((l, takes));
                }
            }
            true
        };
        // The preview of a count (`n`), or of a pattern without its second delimiter, changes nothing: it keeps the matches.
        if let Some(pv) = pv.as_deref_mut().filter(|_| s.count || !second_delim) {
            let found: Vec<Range<usize>> = hay
                .find_iter_in(&search.re, start..end)
                .filter(|m| pick(m.clone()))
                .collect();
            for m in &found {
                let (sl, sc) = self.pos_of(m.start);
                // A match that takes the line break of the last line ends on the line below it (`sub_firstlnum + nmatch`): the listing
                // shows that line, empty.
                let (el, ec) = if m.end > text.len() {
                    (text.line_count(), 0)
                } else {
                    self.pos_of(m.end)
                };
                // A count leaves the match without its columns (`last_match.end.lnum` may be 0 using 'n' flag).
                pv.subresults.push(if s.count {
                    cmdpreview::SubResult {
                        start: (sl + 1, 0),
                        end: (0, 0),
                        pre_match: 0,
                    }
                } else {
                    cmdpreview::SubResult {
                        start: (sl + 1, sc),
                        end: (el + 1, ec),
                        pre_match: 0,
                    }
                });
                pv.hl.push(if s.count {
                    0..0
                } else {
                    m.start..m.end.min(text.len())
                });
            }
            // `curwin->w_cursor.lnum = lnum` for each match.
            if let Some(m) = found.last() {
                self.win.line = self.pos_of(m.start).0;
            } else if s.error && !self.scripts.global_busy {
                self.error(format!("E486: Pattern not found: {pat}"));
            }
            return true;
        }
        if s.count {
            // (Every match from the first line of the range: an empty one at the end of the text is in the range too.) `do_count`
            // substitutes nothing, so a match that takes a line break leaves the next line to be searched from its start.
            let mut found: Vec<Range<usize>> = Vec::new();
            let mut from = Some(start);
            while let Some(f) = from.take() {
                for m in hay
                    .captures_from(&search.re, f)
                    .filter_map(|g| g[0].clone())
                {
                    if m.start > end {
                        break;
                    }
                    if !pick(m.clone()) {
                        continue;
                    }
                    let next = hay.offset_to_line(m.start) + 1;
                    let takes = hay.slice(m.clone()).contains('\n');
                    found.push(m);
                    if takes && next < hay.line_count() {
                        from = Some(hay.line_to_offset(next));
                        break;
                    }
                }
            }
            // `do_count`: an expression is evaluated for each match all the same, in the sandbox and with 'modifiable' off.
            if let Some(src) = &expr {
                let ma = std::mem::replace(&mut self.buf.opts.modifiable, false);
                self.scripts.sandbox += 1;
                let counted = self
                    .sub_expr_reps(&hay, &search.re, src, &found, true, None)
                    .0
                    .len();
                found.truncate(counted);
                self.scripts.sandbox -= 1;
                self.buf.opts.modifiable = ma;
            }
            let n = found.len();
            self.set_sub_search(search);
            self.hl = true;
            if n == 0 {
                if s.error && !self.scripts.global_busy {
                    self.error(format!("E486: Pattern not found: {pat}"));
                }
            } else {
                // `sub_nsubs > start_nsubs`: the marks are the range, also when nothing is changed.
                let (so, eo) = (self.mark_off(first, 0), self.mark_off(last, 0));
                self.set_op_marks(so, eo);
                // The cursor stays on its line, at the first non-blank (`beginline(BL_WHITE | BL_FIX)`).
                let l = self.win.line;
                self.set_col(self.first_non_blank(l));
                self.clamp_normal();
                self.scripts.global_need_beginline |= self.scripts.global_busy;
                // (Nothing is joined: a match counts on the line it starts in.)
                let mut starts: Vec<usize> = found
                    .iter()
                    .map(|m| text.offset_to_line(m.start.min(text.len())))
                    .collect();
                starts.dedup();
                self.sub_report(n, starts.len(), true);
            }
            return false;
        }
        // Where an expression that aborts left the cursor.
        let mut aborted = None;
        // The saves `do_sub` makes, line by line, before the text changes.
        let plan = if let Some(src) = &expr {
            // The matches first, then their replacements in order (each expression on the text as `do_sub` has it at its match),
            // then the plan made of them.
            let mut kept: Vec<Range<usize>> = hay
                .captures_from(&search.re, start)
                .filter_map(|g| g[0].clone())
                .filter(|m| pick(m.clone()))
                .collect();
            let reps;
            (reps, aborted) =
                self.sub_expr_reps(&hay, &search.re, src, &kept, false, defer.then_some(&cut));
            // The preview or an expression that aborts ended before the last of them.
            kept.truncate(reps.len());
            if aborted.is_some() {
                // Only the lines substituted on count (`sub_nlines`).
                let last = kept
                    .last()
                    .map(|m| text.offset_to_line(m.start.min(text.len())));
                lines.retain(|l| last.is_some_and(|last| *l <= last));
            }
            let mut reps = reps.into_iter();
            let mut next = kept.iter().peekable();
            let keep = |m: Range<usize>| next.next_if(|k| **k == m).is_some();
            let rep = |_: &piece_tree::Groups| reps.next().unwrap_or_default();
            self.buf
                .doc
                .plan_replace_eol_by(&search.re, rep, start, keep)
        } else if preview {
            // The lines of a replacement move the lines the preview looks at.
            let rep = |g: &piece_tree::Groups| {
                let r = substitute::regsub(&s.rep, magic, true, |i| {
                    g.get(i).cloned().flatten().map(|r| hay.slice(r))
                });
                let (l, takes) = cut.pending.get();
                cut.substituted(l, takes, memchr::memchr_iter(b'\n', r.as_bytes()).count());
                r
            };
            self.buf
                .doc
                .plan_replace_eol_by(&search.re, rep, start, pick)
        } else {
            let rep = |g: &piece_tree::Groups| {
                substitute::regsub(&s.rep, magic, true, |i| {
                    g.get(i).cloned().flatten().map(|r| hay.slice(r))
                })
            };
            self.buf
                .doc
                .plan_replace_eol_by(&search.re, rep, start, pick)
        };
        // `u_save` of the first match refuses (`E21`) and `do_sub` stops there, with no `E486`.
        if !plan.edits().is_empty() && !self.buf.opts.modifiable {
            self.error("E21: Cannot make changes, 'modifiable' is off");
            return false;
        }
        if !plan.edits().is_empty() {
            // `do_sub`: `setpcmark()` at the first match, with the cursor where the command found it (the preview's is made by
            // `cmdpreview_run`, once the text is back).
            if !preview {
                self.set_jump();
            }
            let (mut delta, mut items) = (0isize, Vec::with_capacity(plan.edits().len()));
            // After a match that takes lines `do_sub` puts the text so far into the buffer line, and the next match works on that
            // line: its end line, where that line starts in the new text, and its text.
            let mut half: Option<(usize, usize, String)> = None;
            // The line of the edits so far and where it starts in the new text: the edits before on that line moved what follows them,
            // not its start.
            let mut line_at: Option<(usize, isize)> = None;
            for e in plan.edits() {
                let old = (e.start as isize - delta) as usize;
                let line = text.offset_to_line(old);
                if line_at.is_none_or(|(l, _)| l != line) {
                    line_at = Some((line, delta));
                }
                let takes = newlines_in(&text, old..old + e.old_len);
                let crs = newlines_in(plan.text(), e.start..e.start + e.new_len);
                if half.as_ref().is_some_and(|h| h.0 != line) {
                    half = None;
                }
                let before_line = half.as_ref().map(|h| h.2.clone());
                if takes > 0 {
                    let line_delta = line_at.map_or(delta, |(_, d)| d);
                    let gstart = half.as_ref().map_or_else(
                        || (text.line_to_offset(line) as isize + line_delta) as usize,
                        |h| h.1,
                    );
                    let (end_line, mid) = (
                        text.offset_to_line(old + e.old_len),
                        plan.text().slice(gstart..e.start + e.new_len).into_owned(),
                    );
                    // A line break the replacement made starts the line that is left.
                    let cut = mid.rfind('\n').map_or(0, |p| p + 1);
                    let tail = text.slice(old + e.old_len..text.line_end(end_line));
                    half = Some((end_line, gstart + cut, format!("{}{tail}", &mid[cut..])));
                }
                items.push(undo::SubItem {
                    line,
                    takes,
                    crs,
                    half: before_line,
                });
                delta += e.new_len as isize - e.old_len as isize;
            }
            self.sub_undo(&items, &text, &mut false);
        }
        // `do_sub`: the folds are updated once, by the `changed_lines` at the end, from the first line substituted to the last.
        let first_edit = plan.edits().first().map(|e| e.start);
        // The last edit of the plan, in the new text: `last_edits` has none when the text did not change (an empty match replaced
        // by nothing), and `do_sub` still counts the substitution.
        let last_planned = plan.edits().last().copied();
        // The preview highlights the replacements, in the new text (`current_match` after the substitution).
        let replaced: Vec<Range<usize>> = if preview {
            plan.edits()
                .iter()
                .map(|e| e.start..e.start + e.new_len)
                .collect()
        } else {
            Vec::new()
        };
        self.fold_update_off += 1;
        // `do_sub` calls `changed_lines` once, at the first line substituted and column 0: the change list hears of that alone.
        self.changes_manual = true;
        let n = if plan.edits().is_empty() {
            0
        } else {
            self.edit(|d| d.apply_replacement(plan))
        };
        self.changes_manual = false;
        self.fold_update_off -= 1;
        if let (true, Some(start)) = (n > 0, first_edit) {
            let at = buffers::Mark {
                line: self.buf.doc.text().offset_to_line(start),
                col: 0,
                coladd: 0,
            };
            self.add_change_at(at);
            let first_l = self.buf.doc.text().offset_to_line(start) as i64 + 1;
            let last_edit = last_planned.expect("n > 0");
            let last_l =
                self.buf
                    .doc
                    .text()
                    .offset_to_line(last_edit.start + last_edit.new_len) as i64
                    + 1;
            self.fold_changed(first_l, last_l);
        }
        self.set_sub_search(search);
        self.hl = true;
        if n == 0 {
            // The match an expression aborted at was found (`got_match`): no error, the cursor stays where that match put it.
            if let Some(at) = aborted {
                (self.win.line, self.win.col) = at;
                return preview;
            }
            // Inside `:global` a line without a match is no error, and the `e` flag silences it too.
            if s.error && !self.scripts.global_busy {
                self.error(format!("E486: Pattern not found: {pat}"));
            }
            return preview;
        }
        if let Some(pv) = pv {
            for r in replaced {
                let (sl, sc) = self.pos_of(r.start);
                let (el, ec) = self.pos_of(r.end);
                pv.subresults.push(cmdpreview::SubResult {
                    start: (sl + 1, sc),
                    end: (el + 1, ec),
                    pre_match: 0,
                });
                pv.hl.push(r);
            }
            // The cursor is on the line of the last change, as after the command.
            let last_edit = last_planned.expect("n > 0");
            self.win.line = self
                .buf
                .doc
                .text()
                .offset_to_line(last_edit.start + last_edit.new_len);
            return true;
        }
        // `do_sub`: `'[` and `']` are the first and the last line of the range (it follows the lines added or removed),
        // `'.` the first line that was substituted.
        let delta = self.line_count() as i64 - text.line_count() as i64;
        self.put_mark('[', first, 0);
        self.put_mark(']', (last as i64 + delta).max(0) as usize, 0);
        let dot_line = lines.first().copied().unwrap_or(first);
        self.put_mark('.', dot_line, 0);
        self.dot_set = true;
        // The line where the last replacement ends (the edits are in order, each in the text
        // left by the previous ones, so the last one is already in final coordinates).
        let last_edit = last_planned.expect("n > 0");
        // (An expression that aborted leaves it on the line of its match.)
        let l = aborted.map_or_else(
            || {
                self.buf
                    .doc
                    .text()
                    .offset_to_line(last_edit.start + last_edit.new_len)
            },
            |a| a.0,
        );
        self.win.line = l;
        self.set_col(self.first_non_blank(l));
        self.clamp_normal();
        self.scripts.global_need_beginline |= self.scripts.global_busy;
        self.sub_report(n, lines.len(), false);
        if s.print {
            let l = self.win.line;
            let text = self.print_line(l, s.number, s.list);
            self.info(text);
        }
        // `.` does not repeat `:` commands (vim), so this undo group is not the last change.
        self.rec_cmd = None;
        self.end_command();
        true
    }

    /// `gn`/`gN`: the match under the cursor, else the next/previous one, as an operator target
    /// or a Visual selection.
    /// `nv_visual` with a count after a Visual operator: the area of that operator selected again (`resel_VIsual_*`), `cnt` times as
    /// wide (a block) or as long. (A function of its own: `normal` is deep in the recursion of a macro, its frame stays small.)
    #[inline(never)]
    fn reselect_visual(&mut self, cnt: usize, rk: VKind, rvcol: usize, rlines: usize) {
        self.mode = Mode::Visual(rk);
        let start_add = self.win.coladd;
        self.set_anchor((self.win.line, self.win.col));
        self.anchor_add = start_add;
        if rk != VKind::Char || rlines > 1 {
            self.win.line =
                (self.win.line + rlines.saturating_mul(cnt) - 1).min(self.line_count() - 1);
            // `check_cursor`: the byte column, cut at the end of the line (the NUL is allowed in Visual mode, not with
            // 'selection' old).
            let text = self.buf.doc.text();
            let (first, last) = (text.line(self.anchor.0), text.line(self.win.line));
            let max = if self.visual_past() {
                last.len()
            } else {
                graphemes::prev(&last, last.len())
            };
            // (The byte column of the cursor, `w_cursor.col`, may be inside a char of the line it ends on.)
            let cursor_byte = graphemes::byte_of(&first, self.anchor.1).min(max);
            self.win.col = graphemes::col_of(&last, cursor_byte);
        }
        if rk == VKind::Char {
            if rlines <= 1 {
                self.win.want_col = self.cursor_vcols().2;
                self.win.want_col = self
                    .win
                    .want_col
                    .saturating_add(rvcol.saturating_mul(cnt))
                    .saturating_sub(usize::from(!self.sel_exclusive()));
            } else {
                self.win.want_col = rvcol;
            }
            let (c, ad, _) = self.getvpos(self.win.line, self.win.want_col);
            (self.win.col, self.win.coladd) = (c, ad);
            self.win.want_set = false;
        }
        if rvcol == usize::MAX {
            self.win.want_col = usize::MAX;
            let (c, ad, _) = self.getvpos(self.win.line, usize::MAX);
            (self.win.col, self.win.coladd) = (c, ad);
            self.win.want_set = false;
        } else if rk == VKind::Block {
            // As wide as the block was, `count` times, from the column of `Visual.start` (the cursor where the area starts).
            let line = self.win.line;
            let first_col = self.anchor.1;
            self.win.line = self.anchor.0;
            let col = self.win.col;
            self.win.col = first_col;
            // `update_curswant_force`: `validate_virtcol`, so a cursor back where it was keeps the column worked out then (the
            // last cell of a Tab in Normal mode).
            let start_virtcol = self.validate_virtcol();
            (self.win.line, self.win.col) = (line, col);
            let w = start_virtcol
                .saturating_add(rvcol.saturating_mul(cnt))
                .saturating_sub(1)
                + usize::from(self.sel_exclusive());
            self.win.want_col = w;
            self.win.col = self.coladvance(self.win.line, w);
            self.win.want_set = false;
        } else {
            // (`w_set_curswant`: the wanted column is where the cursor ended.)
            self.win.want_set = true;
        }
    }

    fn select_match(&mut self, op: Option<char>, forward: bool, count: usize) {
        // 'selection' exclusive: the cursor is one char past the end of the area, so the search starts from the char before.
        if op.is_none()
            && matches!(self.mode, Mode::Visual(_))
            && self.sel_exclusive()
            && self.anchor < (self.win.line, self.win.col)
        {
            let mut p = (self.win.line, self.win.col);
            self.dec_cur(&mut p);
            (self.win.line, self.win.col) = p;
        }
        if self.last_search.is_some() {
            self.hl = true;
        }
        // `nv_g_cmd`: `clearopbeep` when there is no match (the mode and the cursor are as they were).
        if !script::searchfuncs::current_search(self, count, forward) {
            return self.vim_beep("error");
        }
        if let Some(op) = op {
            // The operator takes the Visual area `current_search` made (`do_pending_operator`).
            let (a, b) = (
                self.anchor.min((self.win.line, self.win.col)),
                self.anchor.max((self.win.line, self.win.col)),
            );
            self.mode = Mode::Normal;
            if op != 'y' {
                (self.win.line, self.win.col) = a;
            }
            // An inclusive end on the end of a line (`$`) takes its line break.
            if !self.sel_exclusive() && b.1 >= self.line_chars(b.0) && b.0 + 1 < self.line_count() {
                return self.operate(op, a, (b.0 + 1, 0), Kind::Exclusive);
            }
            self.operate(
                op,
                a,
                b,
                if self.sel_exclusive() {
                    Kind::Exclusive
                } else {
                    Kind::Inclusive
                },
            )
        }
    }

    /// Moves the cursor to the next match of the confirm session and asks; false when none is left.
    fn confirm_prompt(&mut self) -> bool {
        let Some(c) = &self.confirm else { return false };
        let Some((m, ..)) = c.find(self.buf.doc.text()) else {
            return false;
        };
        let (l, col) = self.pos_of(m.start);
        let Some(c) = &mut self.confirm else {
            return false;
        };
        // (An expression shows as typed, `\=` and all.)
        let ask = format!(
            "replace with {}? (y)es/(n)o/(a)ll/(q)uit/(l)ast/scroll up(^E)/down(^Y)",
            c.rep.replace(substitute::SUB_EXPR, "\\=")
        );
        c.cur = m;
        c.col0 = None;
        // `prompt_for_input(p, HLF_R, ..)`: the prompt of a command line, not a message (`redir_off`): what `:redir` gets is the line
        // break of the command line it starts on.
        self.capture_msg("", false);
        if self.scripts.msg_silent == 0 {
            let keep = self.buf.opts.msg_history;
            self.msgs.show_question(ask, keep);
        }
        (self.win.line, self.win.col) = (l, col);
        self.win.want_set = true;
        if self.win.opts.cursorbind {
            self.do_check_cursorbind();
        }
        true
    }

    /// Ends a confirm session: cursor on the last replacement's line, summary message.
    fn confirm_finish(&mut self) {
        let Some(c) = self.confirm.take() else { return };
        self.mode = Mode::Normal;
        self.msgs.end_questions();
        if let Some(l) = c.last_line {
            self.set_jump();
            // `do_sub`: "when interactive leave cursor on the match", the last one asked.
            if !c.ask {
                self.win.line = l;
                self.set_col(self.first_non_blank(l));
            } else if let Some(l) = c.col0 {
                self.win.line = l;
                self.set_col(0);
            }
        }
        self.clamp_normal();
        // Without a report the prompt is cleared (`msg("")`, which `:redir` gets as a line break), with 'cmdheight' above 0.
        if !self.sub_report(c.n, c.lines, false) && self.buf.opts.cmdheight > 0 {
            self.capture_msg("", false);
            self.msgs.clear();
        }
        self.rec_cmd = None;
    }

    /// `y` replaces, `n` skips, `a` replaces this and all the rest, `l` replaces this and stops,
    /// `q`/Esc stop.
    fn confirm_key(&mut self, key: KeyEvent) {
        let ctrl_c =
            key.code == KeyCode::Char('c') && key.modifiers.contains(KeyModifiers::CONTROL);
        let k = if key.code == KeyCode::Escape || ctrl_c {
            'q'
        } else {
            normal_char(key).unwrap_or(' ')
        };
        if !matches!(k, 'y' | 'n' | 'a' | 'l' | 'q') {
            // `Ctrl+E` and `Ctrl+Y` scroll the window (`scrollup_clamp`, `scrolldown_clamp`), then the question again.
            match k {
                '\x05' => self.scrollup_clamp(),
                '\x19' => self.scrolldown_clamp(),
                _ => {}
            }
            self.confirm_prompt();
            return;
        }
        loop {
            let Some(c) = &mut self.confirm else { return };
            let text = self.buf.doc.text().clone();
            let Some((m, rep, eats)) = c.find(&text) else {
                return self.confirm_finish();
            };
            if k == 'q' {
                return self.confirm_finish();
            }
            let rep = match rep.strip_prefix(substitute::SUB_EXPR).filter(|_| k != 'n') {
                Some(src) => {
                    let re = c.search.re.clone();
                    let hay = search::eol_hay(&text);
                    let src = src.to_string();
                    // An expression that aborts ends the command.
                    match self
                        .sub_expr_reps(&hay, &re, &src, std::slice::from_ref(&m), false, None)
                        .0
                        .pop()
                    {
                        Some(r) => r.replace("\r\n", "\n").replace('\r', "\n"),
                        None => return self.confirm_finish(),
                    }
                }
                None => rep,
            };
            let Some(c) = &mut self.confirm else { return };
            let at = if k == 'n' {
                m.end
            } else {
                c.n += 1;
                c.end = (c.end + rep.len()).saturating_sub(m.len());
                let l = text.offset_to_line(m.start);
                if c.last_line != Some(l) {
                    c.lines += 1;
                }
                c.last_line = Some(l);
                let item = undo::SubItem {
                    line: l,
                    takes: newlines_in(&text, m.clone()),
                    crs: rep.matches('\n').count(),
                    half: None,
                };
                let mut did_save = c.did_save;
                self.sub_undo(&[item], &text, &mut did_save);
                if let Some(c) = self.confirm.as_mut() {
                    c.did_save = did_save;
                }
                self.edit(|d| d.splice(m.clone(), &rep));
                let at = m.start + rep.len();
                if let Some(c) = self.confirm.as_mut() {
                    c.col0 = Some(self.buf.doc.text().offset_to_line(at));
                }
                at
            };
            let c = self.confirm.as_mut().expect("session is open");
            let text = self.buf.doc.text();
            // Without `g` the rest of the line is skipped; an empty match steps a char so the
            // search always advances. `len + 1` means "nothing left".
            c.next = if !c.all {
                let l = text.offset_to_line(at);
                if l + 1 < text.line_count() {
                    text.line_to_offset(l + 1)
                } else {
                    text.len() + 1
                }
            } else if m.is_empty() {
                if at >= text.len() {
                    text.len() + 1
                } else {
                    text.char_to_offset(text.offset_to_char(at) + 1)
                }
            } else {
                at
            };
            if eats {
                c.next = usize::MAX;
            }
            if k == 'l' {
                return self.confirm_finish();
            }
            if k == 'a' {
                c.ask = false;
            } else {
                break;
            }
        }
        if !self.confirm_prompt() {
            self.confirm_finish();
        }
    }

    /// `:e`/`:e!`: replaces the buffer with the file on disk; history starts over.
    fn reload(&mut self) {
        // `ml_open` and `unchanged()` each count once: a reload is two ticks, whatever the edits below made.
        let tick = self.buf.changedtick;
        let was_unloaded = self.buf.unloaded;
        self.buf.unloaded = false;
        let Some(path) = self.buf.path.clone() else {
            return self.error("E32: No file name");
        };
        // `buf_freeall`: `BufUnload` for the text that goes; autocommands that leave the buffer or abort end the `:e!`.
        let id = self.buf.id;
        if !was_unloaded {
            self.au_bufname(script::auevents::EVENT_BUFUNLOAD, id);
            if self.buf.id != id || self.aborting() {
                return;
            }
        }
        // `readfile`: `BufReadCmd` reads instead, once the buffer is empty; else `BufReadPre`.
        let read_cmd = self
            .buf
            .path_name()
            .is_some_and(|f| self.bufreadcmd_wanted(&f, Some(id)));
        let nofileread = read_cmd || self.buf.opts.bt_nofileread();
        // `readfile` with `BF_CHECK_RO`: 'readonly' is reset, and set again for a file this process may not write; a file that
        // cannot be opened fails before `BufReadPre`.
        let denied =
            !nofileread && path.exists() && !path.is_dir() && std::fs::File::open(&path).is_err();
        if !nofileread {
            self.buf.opts.readonly = false;
        }
        let file_ro = !nofileread
            && !denied
            && path.exists()
            && !path.is_dir()
            && script::sysfuncs::file_readonly(&path);
        if !read_cmd && !denied {
            self.read_pre();
        }
        // `READ_NOFILE`: a buffer that is not a file does not read its name.
        match if nofileread || denied {
            Ok((Document::new(""), true, false))
        } else {
            read_doc(&path)
        } {
            Ok((doc, endofline, had_bytes)) => {
                self.buf.opts.endofline = endofline;
                if !nofileread {
                    self.buf.read_stamp();
                }
                // `buf_freeall` and the read: the folds of every window that shows the buffer are made again.
                let id = self.buf.id;
                for w in self.windows.iter_mut().filter(|w| w.buf == id) {
                    w.fold = fold::FoldState::default();
                    w.fold.invalid.set(true);
                }
                self.win.fold = fold::FoldState::default();
                self.fold_update_all();
                let lc = self.line_count();
                // `'undoreload'`: a buffer of up to that many lines (any, when negative) is saved first, so the reload can be undone.
                let ur = self.buf.opts.undoreload;
                if ur < 0 || lc as i64 <= ur {
                    self.u_sync(false);
                    self.u_savecommon_lc(0, lc + 1, 0, lc);
                    let (new, len) = (
                        doc.text().slice(0..doc.text().len()).into_owned(),
                        self.buf.doc.text().len(),
                    );
                    let old = self.buf.doc.text().clone();
                    self.edit(|d| {
                        d.splice(0..len, &new);
                        d.set_eol(doc.eol());
                    });
                    self.u_find_first_changed(&old);
                    self.buf.undo.empty = doc.text().is_empty() && !had_bytes;
                } else {
                    self.buf.doc = doc;
                    self.buf.undo = undo::UndoTree::new(self.buf.doc.text().is_empty());
                    // `u_clearall`.
                    self.u_clearline();
                }
                // `u_unchanged()` and `unchanged()` after the file is read (`ex_cmds.c`): undoing the reload modifies the buffer.
                self.buf.undo.unchanged();
                self.buf.set_modified(false);
                self.buf.save_file_ff();
                self.buf.empty_at_open = !had_bytes;
                self.buf.chunks |= had_bytes;
                self.changed = false;
                self.buf.changedtick = tick + if was_unloaded { 0 } else { 2 };
                self.buf.read_ticks();
                self.clamp();
                if file_ro {
                    self.buf.opts.readonly = true;
                }
                if denied {
                    // `open_buffer` after a failed `readfile`: `BufEnter` only.
                    self.denied_message();
                    let id = self.buf.id;
                    self.au_buf(script::auevents::EVENT_BUFENTER, id);
                    return;
                }
                if read_cmd {
                    self.buf.read_cmd = true;
                    self.read_pre();
                }
                self.do_modelines();
                // `readfile`: the file messages, unless `'shortmess'` has `F`, as opening does.
                if !read_cmd && !nofileread {
                    if path.is_file() {
                        let eol = self.buf.opts.endofline;
                        self.read_file_messages(&path, eol, had_bytes);
                    }
                    self.dir_message();
                    self.new_file_message();
                }
                if !read_cmd {
                    self.read_post();
                }
                // `open_buffer`.
                self.enter_after_read();
            }
            Err(e) => self.error(format!("Reload failed: {e}")),
        }
    }

    /// Inserts `s` at the cursor and moves after it; a typed combining mark joins the cluster before it.
    #[track_caller]
    fn insert(&mut self, s: &str) {
        // `stop_arrow`: the first change of an insertion saves the line (also a register or expression put by `Ctrl+R`).
        if mem::take(&mut self.ins_need_undo) {
            self.u_save_cursor();
        }
        // `ins_char_bytes`/`ins_str`: break a Tab or add spaces when the cursor is past the text in virtual space.
        if !self.ins_no_break {
            self.ins_prepare_virtual();
        }
        let off = self.offset();
        self.edit_insert(off, s);
        (self.win.line, self.win.col) = self.pos_of(off + s.len());
        self.win.coladd = 0;
        self.win.want_set = true;
        let mut chars = s.chars();
        if let (Some(c), None) = (chars.next(), chars.next()) {
            self.showmatch(c, off);
        }
    }

    fn set_col(&mut self, col: usize) {
        self.win.col = col;
        self.win.want_set = true;
    }

    fn move_left(&mut self) {
        if self.win.col > 0 {
            self.set_col(self.win.col - 1);
        } else if self.win.line > 0 {
            self.win.line -= 1;
            self.set_col(self.line_chars(self.win.line));
        }
    }

    fn move_vertical(&mut self, delta: isize) {
        // `insert_check` takes the column wanted from the cursor before each key only when no count repeats the insert (`count <= 1`).
        if !(self.mode == Mode::Insert && self.insert_repeat.0 > 1) {
            self.update_curswant();
        }
        let last = self.line_count() - 1;
        self.win.line = self.win.line.saturating_add_signed(delta).min(last);
        let (c, a, _) = self.getvpos(self.win.line, self.win.want_col);
        self.win.col = c;
        self.win.coladd = a;
    }

    /// Keeps the cursor inside the text after undo/redo or reload.
    fn clamp(&mut self) {
        self.win.line = self.win.line.min(self.line_count() - 1);
        self.set_col(self.win.col.min(self.line_chars(self.win.line)));
        self.clamp_normal();
    }

    /// Normal mode keeps the cursor on a char, not past the line end (vim).
    fn clamp_normal(&mut self) {
        // `check_cursor_col` allows the end of the line with 'virtualedit' 'onemore' and `virtual_active`.
        if self.ve_flags() & options::VE_ONEMORE != 0 || self.virtual_active() {
            self.win.col = self.win.col.min(self.line_chars(self.win.line));
            return;
        }
        // `adjust_cursor`: only Visual mode (with 'selection' inclusive) keeps the cursor on the end of the line.
        let past = usize::from(self.visual_past());
        self.win.col = self
            .win
            .col
            .min((self.line_chars(self.win.line) + past).saturating_sub(1));
    }

    /// Writes the current buffer; false on failure.
    fn save(&mut self, bang: bool) -> bool {
        self.save_buffer_in(self.buf.id, true, bang)
    }

    /// `save` of a buffer that is written under a name that is not its own yet.
    fn save_other(&mut self, bang: bool) -> bool {
        self.save_buffer_in(self.buf.id, false, bang)
    }
}

#[cfg(test)]
pub(crate) mod tests;

/// What one `:s` runs with: its flags and replacement settled.
struct SubRun {
    all: bool,
    ignore_case: Option<bool>,
    confirm: bool,
    count: bool,
    rep: String,
    error: bool,
    print: bool,
    number: bool,
    list: bool,
}

/// `utf_eat_space`: punctuation after which no space is needed.
fn utf_eat_space(cc: u32) -> bool {
    matches!(cc, 0x2000..=0x206F | 0x2e00..=0x2e7f | 0x3000..=0x303f | 0xff01..=0xff0f | 0xff1a..=0xff20 | 0xff3b..=0xff40 | 0xff5b..=0xff65)
}

/// The text the keys of an insertion typed (`get_last_insert`, from the redo buffer): a control key is its char, a special key its
/// code.
fn keys_text(keys: &[KeyEvent]) -> String {
    keys.iter()
        .filter_map(|k| match k.code {
            KeyCode::Char(c)
                if k.modifiers.contains(KeyModifiers::CONTROL) && c.is_ascii_alphabetic() =>
            {
                Some(((c as u8) & 0x1f) as char)
            }
            KeyCode::Char(c) => Some(c),
            KeyCode::Enter => Some('\n'),
            KeyCode::Tab => Some('\t'),
            // A key that is no char is `K_SPECIAL` and its code in the redo buffer.
            _ => getchar::mkey_char(getchar::mkey_of(*k)),
        })
        .collect()
}
