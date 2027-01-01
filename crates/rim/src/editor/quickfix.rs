//! Quickfix and location lists (`quickfix.c`): the stacks of lists (the quickfix one and those of the windows), 'errorformat' and how
//! lines become entries (`qf_init_ext`), the jumps (`qf_jump`), `:clist`, `:colder`, `:chistory`, the commands that fill a list
//! (`:cexpr`, `:cbuffer`, `:cfile`, `:make`, `:grep`, `:vimgrep`), the marks that follow edits (`qf_mark_adjust`), `getqflist()`,
//! `setqflist()` and their location list forms. The quickfix window is in `qfwin.rs`.

use std::collections::HashMap;
use std::rc::Rc;

use super::Editor;
use super::script::Value;
use super::script::funcs::int;
use super::script::value::DictMap;

/// The id of the quickfix stack in `QfState::stacks`; the location list stacks have the ids after it.
pub(super) const QF_STACK: usize = 0;
/// `INVALID_QFBUFNR`.
const INVALID_QFBUFNR: usize = 0;
/// `QF_WINHEIGHT`: the default height of the quickfix window.
pub(super) const QF_WINHEIGHT: usize = 10;
/// `LINE_MAXLEN`: the most bytes a line of an error file has.
const LINE_MAXLEN: usize = 4096;
/// `IOSIZE`.
const IOSIZE: usize = 1024 + 1;
/// `CMDBUFFSIZE`.
pub(super) const CMDBUFFSIZE: usize = 256;
/// `FMT_PATTERNS`: the `%` items of 'errorformat'.
const FMT_PATTERNS: usize = 14;
const FMT_PATTERN_M: usize = 8;
const FMT_PATTERN_R: usize = 9;
/// `BUF_HAS_QF_ENTRY`, `BUF_HAS_LL_ENTRY` of `b_has_qf_entry`.
pub(super) const BUF_HAS_QF_ENTRY: u8 = 1;
pub(super) const BUF_HAS_LL_ENTRY: u8 = 2;

const E_NO_MORE_ITEMS: &str = "E553: No more items";
const E_QF_CHANGED: &str = "E925: Current quickfix list was changed";
const E_LL_CHANGED: &str = "E926: Current location list was changed";
pub(super) const E_NO_ERRORS: &str = "E42: No Errors";
pub(super) const E_LOCLIST: &str = "E776: No location list";

/// `fmt_pat`: the pattern of each `%` item, in the order of the `addr` of an `Efm`.
const FMT_PAT: [(u8, &str); FMT_PATTERNS] = [
    (b'f', ".\\+"),
    (b'b', "\\d\\+"),
    (b'n', "\\d\\+"),
    (b'l', "\\d\\+"),
    (b'e', "\\d\\+"),
    (b'c', "\\d\\+"),
    (b'k', "\\d\\+"),
    (b't', "."),
    (b'm', ".\\+"),
    (b'r', ".*"),
    (b'p', "[-\t .]*"),
    (b'v', "\\d\\+"),
    (b's', ".\\+"),
    (b'o', ".\\+"),
];

/// `qfltype_T`.
#[derive(Clone, Copy, PartialEq, Eq, Debug, Default)]
pub(super) enum Qflt {
    #[default]
    Quickfix,
    Location,
    Internal,
}

/// `qfline_T`: an entry of a list.
#[derive(Clone, Default)]
pub(super) struct QfLine {
    pub lnum: i64,
    pub end_lnum: i64,
    /// `qf_fnum`: the buffer, 0 for none.
    pub fnum: usize,
    pub col: i64,
    pub end_col: i64,
    pub nr: i64,
    pub module: Option<String>,
    /// `qf_fname`: the name to show when it is not the one of the buffer (hard links).
    pub fname: Option<String>,
    pub pattern: Option<String>,
    pub text: String,
    pub viscol: bool,
    /// The line was deleted.
    pub cleared: bool,
    /// `qf_type`: the type char (`E`, `W`...), 0 for none, 1 for `:helpgrep`.
    pub typ: u8,
    pub user_data: Option<Value>,
    pub valid: bool,
}

/// `qf_list_T`: one list of the stack.
#[derive(Clone, Default)]
pub(super) struct QfList {
    pub id: u32,
    pub kind: Qflt,
    pub items: Vec<QfLine>,
    /// `qf_ptr`: the current entry (an index in `items`, meaningful while there is one).
    pub ptr: usize,
    /// `qf_index`: the number of the current entry, 0 when there is none yet.
    pub index: usize,
    pub nonevalid: bool,
    pub has_user_data: bool,
    pub title: Option<String>,
    pub ctx: Option<Value>,
    /// `qf_qftf_cb`: the 'quickfixtextfunc' of this list.
    pub qftf: Option<Value>,
    /// `qf_dir_stack` (top first) and `qf_directory`: the directories `%D` entered.
    dir_stack: Vec<String>,
    directory: Option<String>,
    /// `qf_file_stack` and `qf_currfile`: the files `%P` pushed.
    file_stack: Vec<String>,
    currfile: Option<String>,
    multiline: bool,
    multiignore: bool,
    multiscan: bool,
    pub changedtick: i64,
}

impl QfList {
    fn empty(&self) -> bool {
        self.items.is_empty()
    }

    fn has_valid_entries(&self) -> bool {
        !self.empty() && !self.nonevalid
    }

    /// `qf_free_items`: the entries go, with what the parsing kept.
    fn free_items(&mut self) {
        self.items.clear();
        (self.ptr, self.index, self.nonevalid) = (0, 0, true);
        self.dir_stack.clear();
        self.directory = None;
        self.file_stack.clear();
        self.currfile = None;
        (self.multiline, self.multiignore, self.multiscan) = (false, false, false);
    }

    /// `qf_free`.
    fn free(&mut self) {
        self.free_items();
        self.title = None;
        self.ctx = None;
        self.qftf = None;
        self.id = 0;
        self.changedtick = 0;
    }
}

/// `qf_info_T`: a stack of lists.
#[derive(Clone)]
pub(super) struct QfInfo {
    /// `qf_refcount`: the windows that use a location list stack (its own and its location list window).
    pub refcount: i32,
    /// The lists (`qf_listcount` of them).
    pub lists: Vec<QfList>,
    pub curlist: usize,
    pub maxcount: usize,
    pub kind: Qflt,
    /// `qf_bufnr`: the buffer of the window of the list, 0 for none.
    pub bufnr: usize,
}

impl QfInfo {
    fn new(kind: Qflt, n: usize) -> QfInfo {
        QfInfo {
            refcount: i32::from(kind != Qflt::Quickfix),
            lists: Vec::new(),
            curlist: 0,
            maxcount: n,
            kind,
            bufnr: INVALID_QFBUFNR,
        }
    }

    fn stack_empty(&self) -> bool {
        self.lists.is_empty()
    }

    pub fn cur(&self) -> &QfList {
        &self.lists[self.curlist]
    }

    fn cur_mut(&mut self) -> &mut QfList {
        &mut self.lists[self.curlist]
    }

    /// `qf_list_empty(qf_get_curlist(qi))` of a stack that may have no list.
    pub(super) fn cur_empty(&self) -> bool {
        self.lists.get(self.curlist).is_none_or(QfList::empty)
    }

    /// `qf_id2nr`.
    fn id2nr(&self, id: u32) -> Option<usize> {
        self.lists.iter().position(|l| l.id == id)
    }

    /// `qf_pop_stack`.
    fn pop_stack(&mut self, adjust: bool) {
        if self.lists.is_empty() {
            return;
        }
        self.lists.remove(0);
        if adjust {
            self.curlist = if self.curlist == 0 {
                self.lists.len().saturating_sub(1)
            } else {
                self.curlist - 1
            };
        } else {
            // The list goes, the slot stays for the new one (`memset` of the top).
            self.lists.push(QfList::default());
        }
    }
}

/// One part of 'errorformat' (`efm_T`).
struct Efm {
    re: Option<regex::Regex>,
    /// `addr`: the group of each `%` item, 0 when the part has none.
    addr: [u8; FMT_PATTERNS],
    prefix: u8,
    flags: u8,
    conthere: bool,
}

/// What `quickfix.c` keeps besides the stacks (its `static` variables).
#[derive(Default)]
pub(super) struct QfState {
    /// The stacks by id: `QF_STACK` is the quickfix one (`ql_info`), the others are location list stacks.
    pub stacks: HashMap<usize, QfInfo>,
    next_stack: usize,
    /// `last_qf_id`.
    last_qf_id: u32,
    /// `last_efm` and `fmt_first` of `qf_init_ext`, and `fmt_start` of `qf_parse_line` (the part `%>` stays at).
    efm_cache: Option<(String, Rc<Vec<Efm>>)>,
    fmt_start: Option<usize>,
    /// `qf_last_bufname` and `qf_last_bufref`.
    last_bufname: Option<(String, usize)>,
    /// `qftf_cb`: the Funcref of 'quickfixtextfunc'.
    pub qftf_cb: Option<Value>,
    /// `quickfix_busy` and `qf_delq_head`: location list stacks to free when the code that uses them is done.
    busy: u32,
    delq: Vec<usize>,
    /// `start` and `off` of `get_mef_name`.
    mef: Option<(i64, i64)>,
    /// `did_bufnr_emsg` of `qf_add_entry_from_dict`.
    did_bufnr_emsg: bool,
    /// `recursive` of `call_qftf_func` and of `set_qf_ll_list`.
    pub qftf_recursive: bool,
    setlist_recursive: u32,
    /// 'switchbuf' was emptied by `qf_open_new_file_win` (`p_swb = empty_string_option`).
    pub swb_cleared: bool,
    /// `.` and `$` of the range of the command being run, for `ADDR_QUICKFIX` and `ADDR_QUICKFIX_VALID`.
    pub addr: (i64, i64),
    /// `ex_cexpr` returned before `eval0` found where its expression ends: the commands after it on the line do not run.
    pub drop_nextcmd: bool,
}

/// `qffields_T`.
#[derive(Default)]
struct Fields {
    namebuf: String,
    bnr: usize,
    module: String,
    errmsg: String,
    lnum: i64,
    end_lnum: i64,
    col: i64,
    end_col: i64,
    use_viscol: bool,
    pattern: String,
    enr: i64,
    typ: u8,
    valid: bool,
}

/// `QF_*` statuses.
#[derive(Clone, Copy, PartialEq, Eq)]
enum St {
    Fail,
    Ok,
    IgnoreLine,
    Multiscan,
}

/// Where the lines of `qf_init_ext` come from (`qfstate_T`).
pub(super) enum Src<'a> {
    /// A file, by name (`-` for standard input).
    File(&'a str),
    /// The lines of a buffer, from and to (1-based).
    Buf(usize, i64, i64),
    /// A String.
    Str(&'a str),
    /// The Strings of a List.
    List(Vec<Value>),
}

/// The state of the reading of `qf_init_ext`.
struct Reader {
    lines: std::vec::IntoIter<Vec<u8>>,
}

/// Directions of `qf_jump` (`FORWARD`, `BACKWARD`, `FORWARD_FILE`, `BACKWARD_FILE`; 0 for a number).
#[derive(Clone, Copy, PartialEq, Eq)]
pub(super) enum Dir {
    None,
    Forward,
    Backward,
    ForwardFile,
    BackwardFile,
}

/// `skipwhite`.
fn skipwhite(s: &str) -> &str {
    s.trim_start_matches([' ', '\t'])
}

/// `atol` of the digits at the start.
fn atol(s: &str) -> i64 {
    s.bytes().take_while(u8::is_ascii_digit).fold(0i64, |a, d| {
        a.wrapping_mul(10).wrapping_add(i64::from(d - b'0'))
    })
}

/// `remove_bom`: the UTF-8 byte order mark at the start of a line.
fn remove_bom(s: &mut Vec<u8>) {
    if s.starts_with(&[0xef, 0xbb, 0xbf]) {
        s.drain(..3);
    }
}

/// `efm_option_part_len`.
fn efm_option_part_len(efm: &[u8]) -> usize {
    let mut len = 0;
    while len < efm.len() && efm[len] != b',' {
        if efm[len] == b'\\' && len + 1 < efm.len() {
            len += 1;
        }
        len += 1;
    }
    len.min(efm.len())
}

/// `skip_to_option_part`: past the comma and the blanks.
fn skip_to_option_part(s: &[u8]) -> &[u8] {
    let mut i = 0;
    if s.first() == Some(&b',') {
        i += 1;
    }
    while i < s.len() && s[i] == b' ' {
        i += 1;
    }
    &s[i..]
}

impl Editor {
    // ---- the stacks --------------------------------------------------------------------------------------------------------------

    /// `ql_info`: the quickfix stack, made with 'chistory' lists the first time (`qf_init_stack`).
    pub(super) fn ql_info(&mut self) -> usize {
        if !self.qf.stacks.contains_key(&QF_STACK) {
            let n = self.global_opts.chistory as usize;
            self.qf
                .stacks
                .insert(QF_STACK, QfInfo::new(Qflt::Quickfix, n));
        }
        QF_STACK
    }

    pub(super) fn qi(&self, qi: usize) -> &QfInfo {
        &self.qf.stacks[&qi]
    }

    pub(super) fn qi_mut(&mut self, qi: usize) -> &mut QfInfo {
        self.qf.stacks.get_mut(&qi).expect("a quickfix stack")
    }

    fn qi_exists(&self, qi: usize) -> bool {
        self.qf.stacks.contains_key(&qi)
    }

    /// `qf_alloc_stack`: a new stack of `n` lists; a location list one has one reference.
    fn qf_alloc_stack(&mut self, kind: Qflt, n: usize) -> usize {
        if kind == Qflt::Quickfix {
            return self.ql_info();
        }
        self.qf.next_stack += 1;
        let id = self.qf.next_stack;
        self.qf.stacks.insert(id, QfInfo::new(kind, n));
        id
    }

    /// `IS_LL_WINDOW(wp)`: a window that shows a location list (its buffer is a `quickfix` one and it refers to a stack).
    pub(super) fn is_ll_window(&self, win: usize) -> bool {
        self.window_by_id(win).is_some_and(|w| {
            w.llist_ref.is_some() && self.buffer(w.buf).is_some_and(|b| b.opts.bt_quickfix())
        })
    }

    /// `IS_QF_WINDOW(wp)`.
    pub(super) fn is_qf_window(&self, win: usize) -> bool {
        self.window_by_id(win).is_some_and(|w| {
            w.llist_ref.is_none() && self.buffer(w.buf).is_some_and(|b| b.opts.bt_quickfix())
        })
    }

    /// `GET_LOC_LIST(wp)`: the location list stack of a window, the one it shows for a location list window.
    pub(super) fn get_loc_list(&self, win: usize) -> Option<usize> {
        let w = self.window_by_id(win)?;
        if self.is_ll_window(win) {
            w.llist_ref
        } else {
            w.llist
        }
    }

    /// `ll_get_or_alloc_list`.
    fn ll_get_or_alloc_list(&mut self, win: usize) -> usize {
        if self.is_ll_window(win) {
            return self
                .window_by_id(win)
                .and_then(|w| w.llist_ref)
                .expect("a location list window");
        }
        // For a non-location list window, w_llist_ref should not point to a location list.
        let r = self.window_mut_any(win).and_then(|w| w.llist_ref.take());
        self.ll_free_all(r);
        if let Some(l) = self.window_by_id(win).and_then(|w| w.llist) {
            return l;
        }
        let n = self.window_by_id(win).map_or(10, |w| w.opts.fold.lhistory) as usize;
        let l = self.qf_alloc_stack(Qflt::Location, n);
        if let Some(w) = self.window_mut_any(win) {
            w.llist = Some(l);
        }
        l
    }

    /// `ll_free_all`: one reference less to a location list stack; with none left its window buffer is wiped out and it goes.
    pub(super) fn ll_free_all(&mut self, qi: Option<usize>) {
        let Some(qi) = qi else { return };
        if !self.qi_exists(qi) {
            return;
        }
        if self.qf.busy > 0 {
            self.qf.delq.push(qi);
            return;
        }
        let q = self.qi_mut(qi);
        q.refcount -= 1;
        if q.refcount < 1 {
            self.wipe_qf_buffer(qi);
            self.qf.stacks.remove(&qi);
        }
    }

    /// `qf_free_all(wp)`: the location lists of a window that goes; for none the lists of the quickfix stack.
    pub(super) fn qf_free_all(&mut self, win: Option<usize>) {
        match win {
            Some(w) => {
                let (a, b) = self
                    .window_mut_any(w)
                    .map_or((None, None), |w| (w.llist.take(), w.llist_ref.take()));
                self.ll_free_all(a);
                self.ll_free_all(b);
            }
            None => {
                if let Some(q) = self.qf.stacks.get_mut(&QF_STACK) {
                    for l in &mut q.lists {
                        l.free();
                    }
                }
            }
        }
    }

    pub(super) fn incr_quickfix_busy(&mut self) {
        self.qf.busy += 1;
    }

    /// `decr_quickfix_busy`: the stacks freed while the code ran go now.
    pub(super) fn decr_quickfix_busy(&mut self) {
        self.qf.busy -= 1;
        if self.qf.busy == 0 {
            while let Some(q) = self.qf.delq.pop() {
                self.ll_free_all(Some(q));
            }
        }
    }

    /// `wipe_qf_buffer`: the buffer of the window of the list is wiped out when no window shows it.
    fn wipe_qf_buffer(&mut self, qi: usize) {
        let bufnr = self.qi(qi).bufnr;
        if bufnr == INVALID_QFBUFNR {
            return;
        }
        if self.buffer(bufnr).is_some() && !self.shown_in_a_window(bufnr) {
            self.close_buffer_action(bufnr, super::bufdel::BufAction::Wipe);
            self.qf_set_bufnr(qi, INVALID_QFBUFNR);
        }
    }

    /// `qf_cmd_get_stack`: the stack of a command, the location list of the current window for an `l` command.
    pub(super) fn qf_cmd_get_stack(&mut self, loclist: bool, print_emsg: bool) -> Option<usize> {
        if loclist {
            let qi = self.get_loc_list(self.win.id);
            if qi.is_none() && print_emsg {
                self.error(E_LOCLIST);
            }
            return qi;
        }
        Some(self.ql_info())
    }

    /// `qf_cmd_get_or_alloc_stack`: with the window of a location list command.
    fn qf_cmd_get_or_alloc_stack(&mut self, loclist: bool) -> (usize, Option<usize>) {
        if loclist {
            let w = self.win.id;
            return (self.ll_get_or_alloc_list(w), Some(w));
        }
        (self.ql_info(), None)
    }

    /// `qf_new_list`: a new list after the current one (the lists after it go); the oldest goes when the stack is full.
    fn qf_new_list(&mut self, qi: usize, title: Option<&str>) {
        self.qf.last_qf_id += 1;
        let id = self.qf.last_qf_id;
        let q = self.qi_mut(qi);
        // If the current entry is not the last entry, delete entries beyond the current entry.
        while q.lists.len() > q.curlist + 1 {
            q.lists.pop();
        }
        // When the stack is full, remove to oldest entry Otherwise, add a new entry.
        if q.lists.len() >= q.maxcount && q.maxcount > 0 {
            q.pop_stack(false);
            q.curlist = q.lists.len() - 1;
        } else {
            q.curlist = q.lists.len();
            q.lists.push(QfList::default());
        }
        let kind = q.kind;
        let cur = q.curlist;
        q.lists[cur] = QfList {
            title: title.map(str::to_string),
            kind,
            id,
            ..QfList::default()
        };
    }

    /// `qf_resize_stack_base`: the stack holds `n` lists; the oldest ones go when there are more.
    fn qf_resize_stack_base(&mut self, qi: usize, n: usize) {
        let q = self.qi_mut(qi);
        if n == q.maxcount {
            return;
        }
        if n < q.maxcount && n < q.lists.len() {
            let amount = q.lists.len() - n;
            for _ in 0..amount {
                q.pop_stack(true);
            }
        }
        q.maxcount = n;
        self.qf_update_buffer(qi, None);
    }

    /// `qf_resize_stack`: 'chistory' was set.
    pub(super) fn qf_resize_stack(&mut self, n: usize) {
        let qi = self.ql_info();
        self.qf_resize_stack_base(qi, n);
    }

    /// `ll_resize_stack`: 'lhistory' of window `win` was set.
    pub(super) fn ll_resize_stack(&mut self, win: usize, n: usize) {
        // check if given window is a location list window; if so then sync its 'lhistory' to the parent window or vice versa
        if self.is_ll_window(win) {
            // `qf_sync_llw_to_win`.
            let r = self.window_by_id(win).and_then(|w| w.llist_ref);
            if let Some(r) = r
                && let Some(wp) = self.qf_find_win_with_loclist(r)
                && let Some(w) = self.window_mut_any(wp)
            {
                w.opts.fold.lhistory = n as i64;
            }
        } else if let Some(l) = self.window_by_id(win).and_then(|w| w.llist) {
            // `qf_sync_win_to_llw`.
            let found = self.window_ids().into_iter().find(|&w| {
                self.window_by_id(w).is_some_and(|x| x.llist_ref == Some(l)) && self.win_shows_qf(w)
            });
            if let Some(w) = found.and_then(|w| self.window_mut_any(w)) {
                w.opts.fold.lhistory = n as i64;
            }
        }
        let qi = self.ll_get_or_alloc_list(win);
        self.qf_resize_stack_base(qi, n);
    }

    /// Whether window `w` shows a `quickfix` buffer (`bt_quickfix(wp->w_buffer)`).
    pub(super) fn win_shows_qf(&self, w: usize) -> bool {
        self.window_by_id(w)
            .and_then(|w| self.buffer(w.buf))
            .is_some_and(|b| b.opts.bt_quickfix())
    }

    /// `copy_loclist_stack`: window `to` gets a copy of the location lists of `from` (those it shows for a location list window).
    /// `win_alloc_aucmd_win` → `win_init(aucmd_win, curwin)`: the autocommand window gets a copy of the location lists of the current
    /// window, each with a new id. (Rim makes that window anew each time it is used: only the ids the copies took are kept.)
    pub(super) fn qf_aucmd_win_alloc(&mut self) {
        let from = self.win.id;
        let qi = if self.is_ll_window(from) {
            self.win.llist_ref
        } else {
            self.win.llist
        };
        if let Some(qi) = qi {
            self.qf.last_qf_id += self.qi(qi).lists.len() as u32;
        }
    }

    pub(super) fn copy_loclist_stack(&mut self, from: usize, to: &mut super::windows::Window) {
        let Some(qi) = (if self.is_ll_window(from) {
            self.window_by_id(from).and_then(|w| w.llist_ref)
        } else {
            self.window_by_id(from).and_then(|w| w.llist)
        }) else {
            return;
        };
        let lhi = self.window_by_id(from).map_or(10, |w| w.opts.fold.lhistory) as usize;
        let new = self.qf_alloc_stack(Qflt::Location, lhi);
        to.llist = Some(new);
        to.opts.fold.lhistory = lhi as i64;
        let src = self.qi(qi).clone();
        let mut lists = Vec::new();
        for from_qfl in &src.lists {
            self.qf.last_qf_id += 1;
            // `copy_loclist`.
            let mut to_qfl = QfList {
                kind: from_qfl.kind,
                nonevalid: from_qfl.nonevalid,
                has_user_data: from_qfl.has_user_data,
                title: from_qfl.title.clone(),
                ctx: from_qfl.ctx.clone(),
                qftf: from_qfl.qftf.clone(),
                items: from_qfl
                    .items
                    .iter()
                    .map(|q| QfLine {
                        fname: None,
                        cleared: false,
                        ..q.clone()
                    })
                    .collect(),
                ptr: from_qfl.ptr,
                index: from_qfl.index,
                id: self.qf.last_qf_id,
                changedtick: 0,
                ..QfList::default()
            };
            if to_qfl.nonevalid {
                (to_qfl.ptr, to_qfl.index) = (0, 1);
            }
            lists.push(to_qfl);
        }
        let q = self.qi_mut(new);
        q.lists = lists;
        q.curlist = src.curlist;
    }

    // ---- 'errorformat' -----------------------------------------------------------------------------------------------------------

    /// `parse_efm_option`: the parts of 'errorformat' as patterns; none after an error.
    fn parse_efm_option(&mut self, efm: &str) -> Option<Vec<Efm>> {
        let mut out = Vec::new();
        let mut rest = efm.as_bytes();
        while !rest.is_empty() {
            let len = efm_option_part_len(rest);
            let mut fmt = Efm {
                re: None,
                addr: [0; FMT_PATTERNS],
                prefix: 0,
                flags: 0,
                conthere: false,
            };
            let pat = self.efm_to_regpat(&rest[..len], &mut fmt)?;
            // `vim_regcomp(fmtstr, RE_MAGIC + RE_STRING)`, matched ignoring case.
            let fclass = self.isfname_class();
            fmt.re = super::flp::translate_ext(&String::from_utf8_lossy(&pat), Some(&fclass))
                .and_then(|t| regex::Regex::new(&format!("(?i){t}")).ok());
            // shortcut: a part with what the translation to the `regex` crate lacks (`\%[`, `\z`, backreferences...) matches no line,
            // Neovim gives the error of its regexp engine; when such patterns are needed.
            out.push(fmt);
            rest = skip_to_option_part(&rest[len..]);
        }
        if out.is_empty() {
            self.error("E378: 'errorformat' contains no pattern");
            return None;
        }
        Some(out)
    }

    /// `\f` as a class of the `regex` crate: the chars of 'isfname', and those above 255.
    fn isfname_class(&self) -> String {
        let mut tab = [false; 256];
        super::wordclass::parse_isopt(&self.global_opts.isfname, &mut tab);
        let mut s = String::from("[");
        for (c, _) in tab.iter().enumerate().filter(|(_, b)| **b) {
            s.push_str(&format!("\\x{{{c:x}}}"));
        }
        s.push_str("\\x{100}-\\x{10ffff}]");
        s
    }

    /// `efm_to_regpat`: one part of 'errorformat' as a Vim pattern; the `%` items are noted in `fmt`.
    fn efm_to_regpat(&mut self, efm: &[u8], fmt: &mut Efm) -> Option<Vec<u8>> {
        let mut ptr: Vec<u8> = vec![b'^'];
        let mut round: u8 = 0;
        let len = efm.len();
        let mut i = 0;
        while i < len {
            if efm[i] == b'%' {
                i += 1;
                let c = efm.get(i).copied().unwrap_or(0);
                if let Some(idx) = FMT_PAT.iter().position(|&(cc, _)| cc == c) {
                    // `efmpat_to_regpat`.
                    if fmt.addr[idx] != 0 {
                        // Each errorformat pattern can occur only once
                        self.error(format!("E372: Too many %{} in format string", c as char));
                        return None;
                    }
                    if (idx != 0 && idx < FMT_PATTERN_R && b"DXOPQ".contains(&fmt.prefix))
                        || (idx == FMT_PATTERN_R && !b"OPQ".contains(&fmt.prefix))
                    {
                        self.error(format!("E373: Unexpected %{} in format string", c as char));
                        return None;
                    }
                    round += 1;
                    fmt.addr[idx] = round;
                    ptr.extend_from_slice(b"\\(");
                    if c == b'f' && i + 1 < len {
                        if efm[i + 1] != b'\\' && efm[i + 1] != b'%' {
                            // A file name may contain spaces, but this isn't in "\f".  For "%f:%l:%m" there may be a ":" in the file name.
                            // Use ".\{-1,}x" instead (x is the next character), the requirement that :999: follows should work.
                            ptr.extend_from_slice(b".\\{-1,}");
                        } else {
                            // File name followed by '\\' or '%': include as many file name chars as possible.
                            ptr.extend_from_slice(b"\\f\\+");
                        }
                    } else {
                        ptr.extend_from_slice(FMT_PAT[idx].1.as_bytes());
                    }
                    ptr.extend_from_slice(b"\\)");
                } else if c == b'*' {
                    i += 1;
                    // `scanf_fmt_to_regpat`.
                    let c = efm.get(i).copied().unwrap_or(0);
                    if c == b'[' || c == b'\\' {
                        ptr.push(c);
                        if c == b'[' {
                            // %*[^a-z0-9] etc.
                            if efm.get(i + 1) == Some(&b'^') {
                                i += 1;
                                ptr.push(efm[i]);
                            }
                            if i < len {
                                // could be ']'
                                i += 1;
                                ptr.push(efm.get(i).copied().unwrap_or(0));
                                loop {
                                    if i >= len {
                                        break;
                                    }
                                    i += 1;
                                    let x = efm.get(i).copied().unwrap_or(0);
                                    ptr.push(x);
                                    if x == b']' {
                                        break;
                                    }
                                }
                                if i >= len {
                                    self.error("E374: Missing ] in format string");
                                    return None;
                                }
                            }
                        } else if i < len {
                            // %*\D, %*\s etc.
                            i += 1;
                            ptr.push(efm.get(i).copied().unwrap_or(0));
                        }
                        ptr.extend_from_slice(b"\\+");
                    } else {
                        self.error(format!("E375: Unsupported %{} in format string", c as char));
                        return None;
                    }
                } else if b"%\\.^$~[".contains(&c) && c != 0 {
                    // regexp magic characters
                    ptr.push(c);
                } else if c == b'#' {
                    ptr.push(b'*');
                } else if c == b'>' {
                    fmt.conthere = true;
                } else if i == 1 {
                    // `efm_analyze_prefix`: prefix is allowed only at the beginning of the errorformat option part
                    let mut c = c;
                    if c == b'+' || c == b'-' {
                        fmt.flags = c;
                        i += 1;
                        c = efm.get(i).copied().unwrap_or(0);
                    }
                    if b"DXAEWINCZGOPQ".contains(&c) && c != 0 {
                        fmt.prefix = c;
                    } else {
                        self.error(format!(
                            "E376: Invalid %{} in format string prefix",
                            printable(c)
                        ));
                        return None;
                    }
                } else {
                    self.error(format!("E377: Invalid %{} in format string", printable(c)));
                    return None;
                }
            } else {
                // copy normal character
                if efm[i] == b'\\' && i + 1 < len {
                    i += 1;
                } else if b".*^$~[".contains(&efm[i]) {
                    // escape regexp atoms
                    ptr.push(b'\\');
                }
                ptr.push(efm[i]);
            }
            i += 1;
        }
        ptr.push(b'$');
        Some(ptr)
    }

    // ---- reading -----------------------------------------------------------------------------------------------------------------

    /// `qf_setup_state` and the `qf_get_next_*_line` functions: the lines to parse, each without its line break.
    fn qf_read_lines(&mut self, src: &Src, enc: Option<&str>) -> Option<Reader> {
        let mut lines: Vec<Vec<u8>> = Vec::new();
        match src {
            Src::File(name) => {
                let data = if *name == "-" {
                    let mut v = Vec::new();
                    let _ = std::io::Read::read_to_end(&mut std::io::stdin(), &mut v);
                    Some(v)
                } else {
                    std::fs::read(name)
                        .ok()
                        .filter(|_| !std::path::Path::new(name).is_dir())
                };
                let Some(data) = data else {
                    self.error(format!("E40: Can't open errorfile {name}"));
                    return None;
                };
                // `qf_get_next_file_line`: lines of at most `LINE_MAXLEN` bytes, the rest of a longer one is dropped.
                for l in data.split_inclusive(|&b| b == b'\n') {
                    let mut l = l.to_vec();
                    if l.len() >= IOSIZE && l.len() > LINE_MAXLEN - 1 {
                        let nl = l.ends_with(b"\n");
                        l.truncate(LINE_MAXLEN - 1);
                        if nl && l.len() < LINE_MAXLEN - 1 {
                            l.push(b'\n');
                        }
                    }
                    // shortcut: only Latin-1 is converted ('makeencoding'), other encodings are read as they are, until rim has iconv
                    if enc.is_some_and(is_latin1) && l.iter().any(|&b| b >= 0x80) {
                        l = l
                            .iter()
                            .map(|&b| char::from(b))
                            .collect::<String>()
                            .into_bytes();
                    }
                    lines.push(l);
                }
            }
            Src::Buf(buf, first, last) => {
                let Some(b) = self.buffer(*buf) else {
                    return Some(Reader {
                        lines: Vec::new().into_iter(),
                    });
                };
                let t = b.doc.text();
                for l in *first..=*last {
                    if l < 1 || l as usize > t.line_count() {
                        break;
                    }
                    lines.push(t.line(l as usize - 1).into_owned().into_bytes());
                }
            }
            Src::Str(s) => {
                // `qf_get_next_str_line`: the text up to each line break, with it.
                for l in s.as_bytes().split_inclusive(|&b| b == b'\n') {
                    lines.push(qf_clip(l));
                }
            }
            Src::List(items) => {
                // `qf_get_next_list_line`: the String items, the others are skipped.
                for v in items {
                    if let Value::Str(s) = v {
                        lines.push(qf_clip(s.as_bytes()));
                    }
                }
            }
        }
        for l in &mut lines {
            if l.last() == Some(&b'\n') {
                l.pop();
            }
            remove_bom(l);
        }
        Some(Reader {
            lines: lines.into_iter(),
        })
    }

    // ---- parsing -----------------------------------------------------------------------------------------------------------------

    /// `qf_parse_line`.
    fn qf_parse_line(
        &mut self,
        qi: usize,
        qf_idx: usize,
        linebuf: &[u8],
        fmts: &[Efm],
        fields: &mut Fields,
    ) -> St {
        let mut linebuf = linebuf.to_vec();
        'restofline: loop {
            // If there was no %> item start at the first pattern
            let start = self.qf.fmt_start.take().unwrap_or(0);
            // Try to match each part of 'errorformat' until we find a complete match or no match.
            fields.valid = true;
            let (multiline, multiscan) = {
                let l = &self.qi(qi).lists[qf_idx];
                (l.multiline, l.multiscan)
            };
            let mut found: Option<usize> = None;
            let mut tail: Option<usize> = None;
            let mut idx = 0u8;
            for (k, fmt) in fmts.iter().enumerate().skip(start) {
                idx = fmt.prefix;
                let (st, t) = self.qf_parse_get_fields(&linebuf, fmt, fields, multiline, multiscan);
                if st == St::Ok {
                    found = Some(k);
                    tail = t;
                    break;
                }
            }
            self.qi_mut(qi).lists[qf_idx].multiscan = false;
            match found.filter(|_| idx != b'D' && idx != b'X') {
                None => {
                    if found.is_some() {
                        // 'D' and 'X' directory specifiers.
                        let st = self.qf_parse_dir_pfx(idx, fields, qi, qf_idx);
                        if st != St::Ok {
                            return st;
                        }
                    }
                    // `qf_parse_line_nomatch`.
                    fields.namebuf.clear();
                    fields.lnum = 0;
                    fields.valid = false;
                    fields.errmsg = String::from_utf8_lossy(&linebuf).into_owned();
                    if found.is_none() {
                        let l = &mut self.qi_mut(qi).lists[qf_idx];
                        (l.multiline, l.multiignore) = (false, false);
                    }
                }
                Some(fi) => {
                    let fmt = &fmts[fi];
                    // honor %> item
                    if fmt.conthere {
                        self.qf.fmt_start = found;
                    }
                    if b"AEWIN".contains(&idx) {
                        let l = &mut self.qi_mut(qi).lists[qf_idx];
                        // start of a multi-line message, reset continuation
                        (l.multiline, l.multiignore) = (true, false);
                    } else if b"CZ".contains(&idx) {
                        // continuation of multi-line msg
                        let st = self.qf_parse_multiline_pfx(idx, qi, qf_idx, fields);
                        if st != St::Ok {
                            return st;
                        }
                    } else if b"OPQ".contains(&idx) {
                        // global file names
                        let st = self.qf_parse_file_pfx(
                            idx,
                            fields,
                            qi,
                            qf_idx,
                            tail.map(|t| &linebuf[t..]),
                        );
                        if st == St::Multiscan {
                            let t = tail.expect("a tail");
                            let s = skipwhite_b(&linebuf[t..]);
                            if s.len() >= linebuf.len() {
                                return St::IgnoreLine;
                            }
                            linebuf = s.to_vec();
                            continue 'restofline;
                        }
                    }
                    if fmt.flags == b'-' {
                        // generally exclude this line
                        let l = &mut self.qi_mut(qi).lists[qf_idx];
                        if l.multiline {
                            // also exclude continuation lines
                            l.multiignore = true;
                        }
                        return St::IgnoreLine;
                    }
                }
            }
            return St::Ok;
        }
    }

    /// `qf_parse_get_fields`: the fields of a line one part of 'errorformat' matches, and where its `%r` starts.
    fn qf_parse_get_fields(
        &mut self,
        linebuf: &[u8],
        fmt: &Efm,
        fields: &mut Fields,
        multiline: bool,
        multiscan: bool,
    ) -> (St, Option<usize>) {
        if multiscan && !b"OPQ".contains(&fmt.prefix) {
            return (St::Fail, None);
        }
        fields.namebuf.clear();
        fields.bnr = 0;
        fields.module.clear();
        fields.pattern.clear();
        if !multiscan {
            fields.errmsg.clear();
        }
        (
            fields.lnum,
            fields.end_lnum,
            fields.col,
            fields.end_col,
            fields.use_viscol,
            fields.enr,
            fields.typ,
        ) = (0, 0, 0, 0, false, -1, 0);
        let line = String::from_utf8_lossy(linebuf);
        let Some(re) = &fmt.re else {
            return (St::Fail, None);
        };
        let Some(caps) = re.captures(&line) else {
            return (St::Fail, None);
        };
        // `qf_parse_match`.
        let idx = fmt.prefix;
        if (idx == b'C' || idx == b'Z') && !multiline {
            return (St::Fail, None);
        }
        fields.typ = if b"EWIN".contains(&idx) && idx != 0 {
            idx
        } else {
            0
        };
        let mut tail = None;
        // Extract error message data from matched line.  We check for an actual submatch, because "\[" and "\]" in the 'errorformat' may
        // cause the wrong submatch to be used.
        for i in 0..FMT_PATTERNS {
            let midx = fmt.addr[i] as usize;
            let m = if midx > 0 { caps.get(midx) } else { None };
            let st = if i == 0 && midx > 0 {
                // `qf_parse_fmt_f`: expand ~/file and $HOME/file to full path.
                match m {
                    None => St::Fail,
                    Some(m) => {
                        fields.namebuf = super::script::docmd::expand_env(m.as_str());
                        // For separate filename patterns (%O, %P and %Q), the specified file should exist.
                        if b"OPQ".contains(&idx)
                            && idx != 0
                            && !std::path::Path::new(&fields.namebuf).exists()
                        {
                            St::Fail
                        } else {
                            St::Ok
                        }
                    }
                }
            } else if i == FMT_PATTERN_M {
                if fmt.flags == b'+' && !multiscan {
                    // %+: copy the whole line
                    fields.errmsg = line.clone().into_owned();
                    St::Ok
                } else if midx > 0 {
                    match m {
                        None => St::Fail,
                        Some(m) => {
                            fields.errmsg = m.as_str().to_string();
                            St::Ok
                        }
                    }
                } else {
                    St::Ok
                }
            } else if i == FMT_PATTERN_R && midx > 0 {
                match m {
                    None => St::Fail,
                    Some(m) => {
                        tail = Some(m.start());
                        St::Ok
                    }
                }
            } else if midx > 0 {
                match m {
                    None => St::Fail,
                    Some(m) => self.qf_parse_fmt(i, m.as_str(), fields),
                }
            } else {
                St::Ok
            };
            if st != St::Ok {
                return (st, None);
            }
        }
        (St::Ok, tail)
    }

    /// The `qf_parse_fmt_*` functions of the items that are neither `%f`, `%m` nor `%r`.
    fn qf_parse_fmt(&mut self, i: usize, s: &str, fields: &mut Fields) -> St {
        match FMT_PAT[i].0 {
            b'b' => {
                let bnr = atol(s);
                if bnr <= 0 || self.buffer(bnr as usize).is_none() {
                    return St::Fail;
                }
                fields.bnr = bnr as usize;
            }
            b'n' => fields.enr = i64::from(atol(s) as i32),
            b'l' => fields.lnum = i64::from(atol(s) as i32),
            b'e' => fields.end_lnum = i64::from(atol(s) as i32),
            b'c' => fields.col = i64::from(atol(s) as i32),
            b'k' => fields.end_col = i64::from(atol(s) as i32),
            b't' => fields.typ = s.as_bytes().first().copied().unwrap_or(0),
            b'p' => {
                // `qf_parse_fmt_p`: the column the pointer line points at, a Tab counting to the next multiple of 8.
                let mut col = 0;
                for b in s.bytes() {
                    col += 1;
                    if b == b'\t' {
                        col += 7;
                        col -= col % 8;
                    }
                }
                fields.col = col + 1;
                fields.use_viscol = true;
            }
            b'v' => {
                fields.col = i64::from(atol(s) as i32);
                fields.use_viscol = true;
            }
            b's' => {
                // `qf_parse_fmt_s`: a search for the whole line, as it is.
                let mut len = s.len().min(CMDBUFFSIZE - 5);
                while !s.is_char_boundary(len) {
                    len -= 1;
                }
                fields.pattern = format!("^\\V{}\\$", &s[..len]);
            }
            b'o' => {
                let mut m = format!("{}{s}", fields.module);
                let mut n = m.len().min(CMDBUFFSIZE - 1);
                while !m.is_char_boundary(n) {
                    n -= 1;
                }
                m.truncate(n);
                fields.module = m;
            }
            _ => {}
        }
        St::Ok
    }

    /// `qf_parse_dir_pfx`: `%D` and `%X`.
    fn qf_parse_dir_pfx(&mut self, idx: u8, fields: &Fields, qi: usize, qf_idx: usize) -> St {
        if idx == b'D' {
            // enter directory
            if fields.namebuf.is_empty() {
                self.error("E379: Missing or empty directory name");
                return St::Fail;
            }
            let l = &mut self.qi_mut(qi).lists[qf_idx];
            l.directory = qf_push_dir(&fields.namebuf, &mut l.dir_stack, false);
            if l.directory.is_none() {
                return St::Fail;
            }
        } else if idx == b'X' {
            // leave directory
            let l = &mut self.qi_mut(qi).lists[qf_idx];
            l.directory = qf_pop_dir(&mut l.dir_stack);
        }
        St::Ok
    }

    /// `qf_parse_file_pfx`: `%O`, `%P` and `%Q`.
    fn qf_parse_file_pfx(
        &mut self,
        idx: u8,
        fields: &mut Fields,
        qi: usize,
        qf_idx: usize,
        tail: Option<&[u8]>,
    ) -> St {
        fields.valid = false;
        if fields.namebuf.is_empty() || std::path::Path::new(&fields.namebuf).exists() {
            let l = &mut self.qi_mut(qi).lists[qf_idx];
            if !fields.namebuf.is_empty() && idx == b'P' {
                l.currfile = qf_push_dir(&fields.namebuf, &mut l.file_stack, true);
            } else if idx == b'Q' {
                l.currfile = qf_pop_dir(&mut l.file_stack);
            }
            fields.namebuf.clear();
            if tail.is_some_and(|t| !t.is_empty()) {
                l.multiscan = true;
                return St::Multiscan;
            }
        }
        St::Ok
    }

    /// `qf_parse_multiline_pfx`: `%C` and `%Z` add to the entry before.
    fn qf_parse_multiline_pfx(&mut self, idx: u8, qi: usize, qf_idx: usize, fields: &Fields) -> St {
        let (multiignore, empty) = {
            let l = &self.qi(qi).lists[qf_idx];
            (l.multiignore, l.items.is_empty())
        };
        if !multiignore {
            if empty {
                return St::Fail;
            }
            let need_fnum = self.qi(qi).lists[qf_idx]
                .items
                .last()
                .expect("an entry")
                .fnum
                == 0;
            let fnum = if need_fnum {
                let (dir, cur) = {
                    let l = &self.qi(qi).lists[qf_idx];
                    (l.directory.clone(), l.currfile.clone())
                };
                let name = if !fields.namebuf.is_empty() || dir.is_some() {
                    Some(fields.namebuf.clone())
                } else if cur.is_some() && fields.valid {
                    cur
                } else {
                    None
                };
                self.qf_get_fnum(qi, qf_idx, dir.as_deref(), name.as_deref())
            } else {
                0
            };
            let prev = self.qi_mut(qi).lists[qf_idx]
                .items
                .last_mut()
                .expect("an entry");
            if !fields.errmsg.is_empty() {
                prev.text.push('\n');
                prev.text.push_str(&fields.errmsg);
            }
            if prev.nr == -1 {
                prev.nr = fields.enr;
            }
            if fields.typ != 0 && is_printc(fields.typ) && prev.typ == 0 {
                // only printable chars allowed
                prev.typ = fields.typ;
            }
            if prev.lnum == 0 {
                prev.lnum = fields.lnum;
            }
            if prev.end_lnum == 0 {
                prev.end_lnum = fields.end_lnum;
            }
            if prev.col == 0 {
                prev.col = fields.col;
                prev.viscol = fields.use_viscol;
            }
            if prev.end_col == 0 {
                prev.end_col = fields.end_col;
            }
            if prev.fnum == 0 {
                prev.fnum = fnum;
            }
        }
        if idx == b'Z' {
            let l = &mut self.qi_mut(qi).lists[qf_idx];
            (l.multiline, l.multiignore) = (false, false);
        }
        St::IgnoreLine
    }

    // ---- entries -----------------------------------------------------------------------------------------------------------------

    /// `qf_get_fnum`: the buffer of file `directory/fname` (made, unlisted, when there is none); sets `b_has_qf_entry`.
    fn qf_get_fnum(
        &mut self,
        qi: usize,
        qf_idx: usize,
        directory: Option<&str>,
        fname: Option<&str>,
    ) -> usize {
        let Some(fname) = fname.filter(|f| !f.is_empty()) else {
            return 0;
        };
        let bufname = match directory {
            Some(dir) if !fname.starts_with('/') => {
                // Here we check if the file really exists.  This should normally be true, but if make works without "leaving directory"-messages
                // we might have missed a directory change.
                let p = concat_fnames(dir, fname);
                if std::path::Path::new(&p).exists() {
                    p
                } else {
                    let l = &mut self.qi_mut(qi).lists[qf_idx];
                    match qf_guess_filepath(l, fname) {
                        Some(d) => concat_fnames(&d, fname),
                        None => fname.to_string(),
                    }
                }
            }
            _ => fname.to_string(),
        };
        let buf = match &self.qf.last_bufname {
            Some((n, b)) if *n == bufname && self.buffer(*b).is_some() => *b,
            _ => {
                let b = self.qf_buflist_new(&bufname);
                self.qf.last_bufname = Some((bufname, b));
                b
            }
        };
        let kind = self.qi(qi).kind;
        if let Some(b) = self.buffer_mut(buf) {
            b.has_qf_entry = if kind == Qflt::Quickfix {
                BUF_HAS_QF_ENTRY
            } else {
                BUF_HAS_LL_ENTRY
            };
        }
        buf
    }

    /// `buflist_new(name, NULL, 0, BLN_NOOPT)`: the buffer of a file, or a new unlisted one.
    fn qf_buflist_new(&mut self, name: &str) -> usize {
        let path = super::fname(name);
        if let Some(id) = self
            .all_buffers()
            .iter()
            .find(|b| {
                b.path
                    .as_deref()
                    .is_some_and(|p| super::buffers::same_file(p, &path))
            })
            .map(|b| b.id)
        {
            return id;
        }
        let id = self.buflist_add_path(path);
        self.set_sfname(id, name);
        self.au_buf_new(id, false);
        id
    }

    /// `qf_add_entry`: an entry at the end of a list. A buffer number is used as it is, else the buffer of `dir/fname`.
    #[allow(clippy::too_many_arguments)]
    fn qf_add_entry(
        &mut self,
        qi: usize,
        qf_idx: usize,
        dir: Option<&str>,
        fname: Option<&str>,
        e: QfLine,
    ) {
        let mut e = e;
        let kind = self.qi(qi).kind;
        if e.fnum != 0 {
            if let Some(b) = self.buffer_mut(e.fnum) {
                b.has_qf_entry |= if kind == Qflt::Quickfix {
                    BUF_HAS_QF_ENTRY
                } else {
                    BUF_HAS_LL_ENTRY
                };
            }
        } else {
            e.fnum = self.qf_get_fnum(qi, qf_idx, dir, fname);
        }
        e.fname = None;
        if let Some(f) = fname {
            let full = super::script::docmd::fix_fname(f);
            if let Some(ffname) = self
                .buffer(e.fnum)
                .and_then(|b| b.path.as_ref())
                .map(|p| p.display().to_string())
                && !fnames_equal(&full, &ffname)
            {
                e.fname = Some(path_try_shorten_fname(&full));
            }
        }
        if e.user_data.is_some() {
            self.qi_mut(qi).lists[qf_idx].has_user_data = true;
        }
        if e.pattern.as_deref() == Some("") {
            e.pattern = None;
        }
        if e.module.as_deref() == Some("") {
            e.module = None;
        }
        if e.typ != 1 && !is_printc(e.typ) {
            // only printable chars allowed
            e.typ = 0;
        }
        e.cleared = false;
        let l = &mut self.qi_mut(qi).lists[qf_idx];
        let valid = e.valid;
        if l.items.is_empty() {
            // first element in the list
            (l.ptr, l.index) = (0, 0);
        }
        l.items.push(e);
        if l.index == 0 && valid {
            // first valid entry
            l.index = l.items.len();
            l.ptr = l.items.len() - 1;
        }
    }

    // ---- filling a list ----------------------------------------------------------------------------------------------------------

    /// `qf_init_ext`: the lines of `src` parsed with `errorformat` into list `qf_idx` of stack `qi` (a new list for `newlist` or when it is
    /// one past the last). For a buffer its local 'errorformat' is used when the global one is asked for. The count of entries, -1 for an
    /// error.
    #[allow(clippy::too_many_arguments)]
    pub(super) fn qf_init_ext(
        &mut self,
        qi: usize,
        qf_idx: usize,
        src: Src,
        errorformat: Option<&str>,
        newlist: bool,
        title: Option<&str>,
        enc: Option<&str>,
    ) -> i64 {
        // Do not used the cached buffer, it may have been wiped out.
        self.qf.last_bufname = None;
        let reader = self.qf_read_lines(&src, enc);
        let mut old_last = None;
        let mut adding = false;
        let qf_idx = if reader.is_none() {
            qf_idx
        } else if newlist || qf_idx == self.qi(qi).lists.len() {
            // make place for a new list
            self.qf_new_list(qi, title);
            self.qi(qi).curlist
        } else {
            // Adding to existing list, use last entry.
            adding = true;
            let l = &self.qi(qi).lists[qf_idx];
            if !l.empty() {
                old_last = Some(l.items.len() - 1);
            }
            qf_idx
        };
        let mut retval = -1;
        'end: {
            let Some(mut reader) = reader else { break 'end };
            // Use the local value of 'errorformat' if it's set.
            let efm = match (errorformat, &src) {
                (None, Src::Buf(b, ..)) => {
                    let local = self
                        .buffer(*b)
                        .map(|b| b.opts.local_errorformat.clone())
                        .unwrap_or_default();
                    if local.is_empty() {
                        self.global_opts.errorformat.clone()
                    } else {
                        local
                    }
                }
                (None, _) => self.global_opts.errorformat.clone(),
                (Some(e), _) => e.to_string(),
            };
            // If the errorformat didn't change between calls, then reuse the previously parsed values.
            let fmts = match &self.qf.efm_cache {
                Some((last, f)) if *last == efm => Some(f.clone()),
                _ => {
                    self.qf.efm_cache = None;
                    self.qf.fmt_start = None;
                    self.parse_efm_option(&efm).map(|f| {
                        let f = Rc::new(f);
                        self.qf.efm_cache = Some((efm.clone(), f.clone()));
                        f
                    })
                }
            };
            let ok = 'read: {
                let Some(fmts) = fmts else { break 'read false };
                let mut fields = Fields::default();
                // Read the lines in the error file one by one.  Try to recognize one of the error formats in each line.
                for line in reader.lines.by_ref() {
                    // `qf_init_process_nextline`.
                    let st = self.qf_parse_line(qi, qf_idx, &line, &fmts, &mut fields);
                    match st {
                        St::Fail => break 'read false,
                        St::IgnoreLine => continue,
                        _ => {}
                    }
                    let (dir, cur) = {
                        let l = &self.qi(qi).lists[qf_idx];
                        (l.directory.clone(), l.currfile.clone())
                    };
                    let name = if !fields.namebuf.is_empty() || dir.is_some() {
                        Some(fields.namebuf.clone())
                    } else if cur.is_some() && fields.valid {
                        cur
                    } else {
                        None
                    };
                    let e = QfLine {
                        fnum: fields.bnr,
                        module: Some(fields.module.clone()),
                        text: fields.errmsg.clone(),
                        lnum: fields.lnum,
                        end_lnum: fields.end_lnum,
                        col: fields.col,
                        end_col: fields.end_col,
                        viscol: fields.use_viscol,
                        pattern: Some(fields.pattern.clone()),
                        nr: fields.enr,
                        typ: fields.typ,
                        valid: fields.valid,
                        ..QfLine::default()
                    };
                    self.qf_add_entry(qi, qf_idx, dir.as_deref(), name.as_deref(), e);
                }
                true
            };
            if ok {
                let l = &mut self.qi_mut(qi).lists[qf_idx];
                if l.index == 0 {
                    // no valid entry found
                    (l.ptr, l.index, l.nonevalid) = (0, 1, true);
                } else {
                    l.nonevalid = false;
                }
                // return number of matches
                retval = l.items.len() as i64;
                break 'end;
            }
            if !adding {
                // Error when creating a new list. Free the new list
                let q = self.qi_mut(qi);
                q.lists.remove(qf_idx);
                if q.curlist > 0 {
                    q.curlist -= 1;
                }
            }
        }
        if self.qi_exists(qi) && qf_idx == self.qi(qi).curlist {
            self.qf_update_buffer(qi, old_last);
        }
        retval
    }

    /// `qf_init`: an error file into the quickfix list, or the location list of `win`.
    fn qf_init(
        &mut self,
        win: Option<usize>,
        efile: &str,
        errorformat: Option<&str>,
        newlist: bool,
        title: &str,
        enc: Option<&str>,
    ) -> i64 {
        let qi = match win {
            None => self.ql_info(),
            Some(w) => self.ll_get_or_alloc_list(w),
        };
        let cur = self.qi(qi).curlist;
        self.qf_init_ext(
            qi,
            cur,
            Src::File(efile),
            errorformat,
            newlist,
            Some(title),
            enc,
        )
    }
}

/// Whether a value of 'makeencoding' names Latin-1.
fn is_latin1(enc: &str) -> bool {
    matches!(
        enc.to_ascii_lowercase().replace('_', "-").as_str(),
        "latin1" | "latin-1" | "iso-8859-1" | "iso8859-1" | "iso-8859" | "iso8859"
    )
}

/// The bytes of a line given as a String or a List item, at most `LINE_MAXLEN - 1` (`qf_grow_linebuf`).
fn qf_clip(l: &[u8]) -> Vec<u8> {
    if l.len() > IOSIZE - 2 && l.len() > LINE_MAXLEN {
        l[..LINE_MAXLEN - 1].to_vec()
    } else {
        l.to_vec()
    }
}

fn skipwhite_b(s: &[u8]) -> &[u8] {
    let n = s.iter().take_while(|&&b| b == b' ' || b == b'\t').count();
    &s[n..]
}

/// `vim_isprintc` of a type char.
fn is_printc(c: u8) -> bool {
    c >= 0x20 && c != 0x7f && c < 0x80 || c >= 0xa0
}

/// A char of an error message, as `%c` of `semsg` writes it.
fn printable(c: u8) -> String {
    if c == 0 {
        String::new()
    } else {
        (c as char).to_string()
    }
}

/// `concat_fnames(dir, fname, true)`.
pub(super) fn concat_fnames(dir: &str, fname: &str) -> String {
    if dir.is_empty() || dir.ends_with('/') {
        format!("{dir}{fname}")
    } else {
        format!("{dir}/{fname}")
    }
}

/// `path_fnamecmp`: the names compared as the file system does (case ignored on macOS and Windows, as 'fileignorecase').
fn fnames_equal(a: &str, b: &str) -> bool {
    super::script::expand::fname_eq(a, b)
}

/// `path_try_shorten_fname`: a full name under the current directory without it.
pub(super) fn path_try_shorten_fname(full: &str) -> String {
    super::buffers::shorten_fname(std::path::Path::new(full))
}

/// `qf_push_dir`: a directory onto a stack (top first); a relative one is looked for under the directories on it.
fn qf_push_dir(dirbuf: &str, stack: &mut Vec<String>, is_file_stack: bool) -> Option<String> {
    // push the new element onto the stack; store directory on the stack
    if dirbuf.starts_with('/') || stack.is_empty() || is_file_stack {
        stack.insert(0, dirbuf.to_string());
        return Some(dirbuf.to_string());
    }
    // Okay we don't have an absolute path.  dirbuf must be a subdir of one of the directories on the stack.  Let's search...
    let found = stack
        .iter()
        .position(|d| std::path::Path::new(&concat_fnames(d, dirbuf)).is_dir());
    match found {
        Some(k) => {
            let dirname = concat_fnames(&stack[k], dirbuf);
            // clean up all dirs we already left
            stack.drain(..k);
            stack.insert(0, dirname.clone());
            Some(dirname)
        }
        None => {
            // Nothing found -> it must be on top level
            stack.clear();
            stack.insert(0, dirbuf.to_string());
            Some(dirbuf.to_string())
        }
    }
}

/// `qf_pop_dir`: the top of the stack goes, the new top is the current directory.
fn qf_pop_dir(stack: &mut Vec<String>) -> Option<String> {
    if !stack.is_empty() {
        stack.remove(0);
    }
    stack.first().cloned()
}

/// `qf_guess_filepath`: the directory of the stack (below its top) the file is in; the ones above it go.
fn qf_guess_filepath(l: &mut QfList, filename: &str) -> Option<String> {
    // no dirs on the stack - there's nothing we can do
    if l.dir_stack.is_empty() {
        return None;
    }
    let k = (1..l.dir_stack.len())
        .find(|&k| std::path::Path::new(&concat_fnames(&l.dir_stack[k], filename)).exists());
    // clean up all dirs we already left
    let end = k.unwrap_or(l.dir_stack.len());
    l.dir_stack.drain(1..end);
    k.map(|_| l.dir_stack[1].clone())
}

/// `qf_types`: the kind of an entry and its number, for messages and listings.
pub(super) fn qf_types(c: u8, nr: i64) -> String {
    let p = match c {
        b'W' | b'w' => " warning".to_string(),
        b'I' | b'i' => " info".to_string(),
        b'N' | b'n' => " note".to_string(),
        b'E' | b'e' => " error".to_string(),
        0 if nr > 0 => " error".to_string(),
        0 | 1 => String::new(),
        c => format!(" {}", c as char),
    };
    if nr <= 0 {
        p
    } else {
        format!("{p} {:>3}", nr as i32)
    }
}

/// `qf_fmt_text`: the line breaks of a message become one blank, with the blanks after them.
pub(super) fn qf_fmt_text(text: &str) -> String {
    let b = text.as_bytes();
    let mut out = Vec::with_capacity(b.len());
    let mut p = 0;
    while p < b.len() {
        if b[p] == b'\n' {
            out.push(b' ');
            p += 1;
            while p < b.len() && (b[p] == b' ' || b[p] == b'\t' || b[p] == b'\n') {
                p += 1;
            }
        } else {
            out.push(b[p]);
            p += 1;
        }
    }
    String::from_utf8(out).unwrap_or_default()
}

/// `qf_range_text`: `lnum-end_lnum col c-e`.
pub(super) fn qf_range_text(q: &QfLine) -> String {
    let mut s = (q.lnum as i32).to_string();
    if q.end_lnum > 0 && q.lnum != q.end_lnum {
        s.push_str(&format!("-{}", q.end_lnum as i32));
    }
    if q.col > 0 {
        s.push_str(&format!(" col {}", q.col as i32));
        if q.end_col > 0 && q.col != q.end_col {
            s.push_str(&format!("-{}", q.end_col as i32));
        }
    }
    s
}

/// `get_list_range`: `N`, `N,M`, `,M` (decimal, signed); none for a range that is not one.
fn get_list_range(s: &str, n1: &mut i64, n2: &mut i64) -> Option<usize> {
    let num = |s: &str| -> (i64, usize) {
        let b = s.as_bytes();
        let neg = b.first() == Some(&b'-');
        let st = usize::from(neg);
        let d = b[st..].iter().take_while(|c| c.is_ascii_digit()).count();
        if d == 0 {
            return (0, if neg { 1 } else { 0 });
        }
        let v = s[st..st + d].bytes().fold(0i64, |a, c| {
            a.saturating_mul(10).saturating_add(i64::from(c - b'0'))
        });
        (if neg { -v } else { v }, st + d)
    };
    let mut p = s.len() - skipwhite(s).len();
    let mut first = false;
    let at = |p: usize| s.as_bytes().get(p).copied().unwrap_or(0);
    if at(p) == b'-' || at(p).is_ascii_digit() {
        let (v, l) = num(&s[p..]);
        p += l;
        if v > i64::from(i32::MAX) {
            return None;
        }
        *n1 = v;
        first = true;
    }
    p = s.len() - skipwhite(&s[p..]).len();
    if at(p) == b',' {
        p = s.len() - skipwhite(&s[p + 1..]).len();
        let (v, l) = num(&s[p..]);
        if l > 0 {
            p = s.len() - skipwhite(&s[p + l..]).len();
            if v > i64::from(i32::MAX) {
                return None;
            }
            *n2 = v;
        } else if !first {
            return None;
        }
    } else if first {
        *n2 = *n1;
    }
    Some(p)
}

impl Editor {
    // ---- jumps -------------------------------------------------------------------------------------------------------------------

    /// `qflist_valid`: whether the list with id `qf_id` is still in the stack of `win` (the quickfix one for none).
    fn qflist_valid(&self, win: Option<usize>, qf_id: u32) -> bool {
        let qi = match win {
            Some(w) => {
                if self.window_by_id(w).is_none() {
                    return false;
                }
                self.get_loc_list(w)
            }
            None => self.qf.stacks.contains_key(&QF_STACK).then_some(QF_STACK),
        };
        qi.and_then(|q| self.qf.stacks.get(&q))
            .is_some_and(|q| q.lists.iter().any(|l| l.id == qf_id))
    }

    /// `qf_get_entry`: the entry `errornr` (for no direction) or the `errornr`th valid one in direction `dir`, as `(ptr, index)`; none
    /// after an error.
    fn qf_get_entry(&mut self, l: &QfList, errornr: i64, dir: Dir) -> Option<(usize, usize)> {
        let (mut ptr, mut idx) = (l.ptr, l.index);
        if dir != Dir::None {
            // `get_nth_valid_entry`.
            let mut err = Some(E_NO_MORE_ITEMS);
            let mut n = errornr;
            while n > 0 {
                n -= 1;
                let old_fnum = l.items[ptr].fnum;
                let (mut p, mut i) = (ptr, idx);
                let found = loop {
                    let fwd = matches!(dir, Dir::Forward | Dir::ForwardFile);
                    if fwd {
                        if i == l.items.len() || p + 1 >= l.items.len() {
                            break false;
                        }
                        i += 1;
                        p += 1;
                    } else {
                        if i == 1 || p == 0 {
                            break false;
                        }
                        i -= 1;
                        p -= 1;
                    }
                    let q = &l.items[p];
                    let file = matches!(dir, Dir::ForwardFile | Dir::BackwardFile);
                    if !((!l.nonevalid && !q.valid) || (file && q.fnum == old_fnum)) {
                        break true;
                    }
                };
                if !found {
                    if let Some(e) = err {
                        self.error(e);
                        return None;
                    }
                    break;
                }
                (ptr, idx) = (p, i);
                err = None;
            }
        } else if errornr != 0 {
            // `get_nth_entry`.
            while errornr < idx as i64 && idx > 1 && ptr > 0 {
                idx -= 1;
                ptr -= 1;
            }
            while errornr > idx as i64 && idx < l.items.len() && ptr + 1 < l.items.len() {
                idx += 1;
                ptr += 1;
            }
        }
        Some((ptr, idx))
    }

    /// `qf_jump`.
    pub(super) fn qf_jump(&mut self, qi: usize, dir: Dir, errornr: i64, forceit: bool) {
        self.qf_jump_newwin(qi, dir, errornr, forceit, false);
    }

    /// `qf_jump_newwin`: goes to an entry of the current list of `qi`, in a new window for `newwin`.
    pub(super) fn qf_jump_newwin(
        &mut self,
        qi: usize,
        dir: Dir,
        errornr: i64,
        forceit: bool,
        newwin: bool,
    ) {
        let old_swb = self.global_opts.switchbuf.clone();
        let old_key_typed = self.key_typed;
        if self.qi(qi).stack_empty() || self.qi(qi).cur_empty() {
            self.error(E_NO_ERRORS);
            return;
        }
        self.incr_quickfix_busy();
        let curlist = self.qi(qi).curlist;
        let (old_ptr, old_index) = {
            let l = self.qi(qi).cur();
            (l.ptr, l.index)
        };
        let l = self.qi(qi).cur().clone();
        let (mut ptr, mut index) = (old_ptr, old_index);
        let mut keep = true;
        'theend: {
            let Some((p, i)) = self.qf_get_entry(&l, errornr, dir) else {
                break 'theend;
            };
            (ptr, index) = (p, i);
            {
                let c = self.qi_mut(qi).cur_mut();
                (c.ptr, c.index) = (ptr, index);
            }
            // No need to print the error message if it's visible in the error window
            let print_message = !self.qf_win_pos_update(qi, old_index);
            let prev_winid = self.win.id;
            let mut opened_window = false;
            let entry = l.items[ptr].clone();
            let mut retval =
                self.qf_jump_open_window(qi, curlist, ptr, &entry, newwin, &mut opened_window);
            if retval == Jr::Fail {
                (ptr, index) = (old_ptr, old_index);
                break 'theend;
            }
            if retval == Jr::Abort {
                keep = false;
                break 'theend;
            }
            if retval == Jr::NotDone {
                break 'theend;
            }
            retval = self.qf_jump_to_buffer(
                qi,
                ptr,
                index,
                &entry,
                forceit,
                prev_winid,
                &mut opened_window,
                old_key_typed,
                print_message,
            );
            if retval == Jr::Abort {
                // Quickfix/location list was modified by an autocmd
                keep = false;
            }
            if retval != Jr::Ok {
                if opened_window {
                    let w = self.win.id;
                    let _ = self.win_close(w, true);
                }
                if retval != Jr::Abort && entry.fnum != 0 {
                    // Couldn't open file, so put index back where it was.  This could happen if the file was readonly and we changed
                    // something.
                    (ptr, index) = (old_ptr, old_index);
                }
            }
        }
        if keep && self.qi_exists(qi) && self.qi(qi).lists.len() > curlist {
            let c = &mut self.qi_mut(qi).lists[curlist];
            (c.ptr, c.index) = (ptr, index);
        }
        if self.global_opts.switchbuf.is_empty() && self.qf.swb_cleared {
            // Restore old 'switchbuf' value, but not when an autocommand or modeline has changed the value.
            self.global_opts.switchbuf = old_swb;
        }
        self.qf.swb_cleared = false;
        self.decr_quickfix_busy();
    }

    /// `qf_jump_open_window`: in the window of a list another window is used (or opened) to show the file.
    fn qf_jump_open_window(
        &mut self,
        qi: usize,
        curlist: usize,
        ptr: usize,
        entry: &QfLine,
        newwin: bool,
        opened_window: &mut bool,
    ) -> Jr {
        let (tick, kind) = {
            let l = &self.qi(qi).lists[curlist];
            (l.changedtick, l.kind)
        };
        let changed = |e: &Editor| {
            !e.qi_exists(qi)
                || e.qi(qi).curlist != curlist
                || e.qi(qi).cur().changedtick != tick
                || e.qi(qi).cur().items.len() <= ptr
        };
        if changed(self) {
            self.error(if kind == Qflt::Quickfix {
                E_QF_CHANGED
            } else {
                E_LL_CHANGED
            });
            return Jr::Abort;
        }
        // If currently in the quickfix window, find another window to show the file.
        if self.buf.opts.bt_quickfix() && !*opened_window {
            // If there is no file specified, we don't know where to go.  But do advance, otherwise ":cn" gets stuck.
            if entry.fnum == 0 {
                return Jr::NotDone;
            }
            if !self.qf_jump_to_usable_window(entry.fnum, newwin, opened_window) {
                return Jr::Fail;
            }
        }
        if changed(self) {
            self.error(if kind == Qflt::Quickfix {
                E_QF_CHANGED
            } else {
                E_LL_CHANGED
            });
            return Jr::Abort;
        }
        Jr::Ok
    }

    /// `qf_jump_to_buffer`: the file of the entry, then its line, the folds and the message.
    #[allow(clippy::too_many_arguments)]
    fn qf_jump_to_buffer(
        &mut self,
        qi: usize,
        ptr: usize,
        index: usize,
        entry: &QfLine,
        forceit: bool,
        prev_winid: usize,
        opened_window: &mut bool,
        openfold: bool,
        print_message: bool,
    ) -> Jr {
        let old_curbuf = self.buf.id;
        let old_lnum = self.win.line;
        let mut retval = Jr::Ok;
        if entry.fnum != 0 {
            retval = self.qf_jump_edit_buffer(qi, ptr, entry, forceit, prev_winid, opened_window);
            if retval != Jr::Ok {
                return retval;
            }
        }
        // When not switched to another buffer, still need to set pc mark
        if self.buf.id == old_curbuf {
            self.set_jump();
        }
        self.qf_jump_goto_line(
            entry.lnum,
            entry.col,
            entry.viscol,
            entry.pattern.as_deref(),
        );
        if self
            .global_opts
            .foldopen
            .split(',')
            .any(|f| f == "quickfix" || f == "all")
            && openfold
        {
            self.fold_open_cursor();
        }
        if print_message {
            self.qf_jump_print_msg(qi, index, entry, old_curbuf, old_lnum);
        }
        retval
    }

    /// `qf_jump_edit_buffer`.
    fn qf_jump_edit_buffer(
        &mut self,
        qi: usize,
        ptr: usize,
        entry: &QfLine,
        forceit: bool,
        prev_winid: usize,
        opened_window: &mut bool,
    ) -> Jr {
        let (curlist, tick, kind, save_id) = {
            let q = self.qi(qi);
            (q.curlist, q.cur().changedtick, q.kind, q.cur().id)
        };
        let mut retval = true;
        let fnum = entry.fnum;
        if !forceit && self.win.opts.winfixbuf && self.buf.id != fnum {
            if kind == Qflt::Location {
                // Location lists cannot split or reassign their window so 'winfixbuf' windows must fail
                self.error(super::ex::WINFIXBUF);
                return Jr::Fail;
            }
            if let Some(p) = self.prevwin.filter(|&p| {
                self.window_by_id(p).is_some_and(|w| !w.opts.winfixbuf) && !self.win_shows_qf(p)
            }) {
                // 'winfixbuf' is set; attempt to change to a window without it that isn't a quickfix/location list window.
                self.win_enter(p);
            }
            if self.win.opts.winfixbuf {
                // Split the window, which will be 'nowinfixbuf', and set curwin to that
                if self.split_window(false, 0) {
                    *opened_window = true;
                }
                if self.win.opts.winfixbuf {
                    self.error(super::ex::WINFIXBUF);
                    retval = false;
                }
            }
        }
        if retval {
            retval = self.qf_buflist_getfile(fnum, forceit);
        }
        // If a location list, check whether the associated window is still present.
        if kind == Qflt::Location
            && self.window_by_id(prev_winid).is_none()
            && self.win.llist != Some(qi)
        {
            self.error("E924: Current window was closed");
            *opened_window = false;
            return Jr::Abort;
        }
        if kind == Qflt::Quickfix && !self.qflist_valid(None, save_id) {
            self.error(E_QF_CHANGED);
            return Jr::Abort;
        }
        // Check if the list was changed.  The pointers may happen to be identical, thus also check qf_changedtick.
        if !self.qi_exists(qi)
            || self.qi(qi).curlist != curlist
            || self.qi(qi).cur().changedtick != tick
            || self.qi(qi).cur().items.len() <= ptr
        {
            self.error(if kind == Qflt::Quickfix {
                E_QF_CHANGED
            } else {
                E_LL_CHANGED
            });
            return Jr::Abort;
        }
        if retval { Jr::Ok } else { Jr::Fail }
    }

    /// `buflist_getfile(fnum, 1, GETF_SETMARK | GETF_SWITCH, forceit)`.
    fn qf_buflist_getfile(&mut self, fnum: usize, forceit: bool) -> bool {
        if self.buffer(fnum).is_none() {
            self.error(format!("E92: Buffer {fnum} not found"));
            return false;
        }
        // if alternate file is the current buffer, nothing to do
        if fnum == self.buf.id {
            return true;
        }
        if self.text_or_curbuf_locked() {
            return false;
        }
        // If 'switchbuf' is set jump to the window containing "buf".
        let wp = self.swbuf_goto_win_with_buf(Some(fnum));
        let swb = self.global_opts.switchbuf.clone();
        let has = |f: &str| swb.split(',').any(|x| x == f);
        // If 'switchbuf' contains "split", "vsplit" or "newtab" and the current buffer isn't empty: open new tab or window
        if wp.is_none() && (has("split") || has("vsplit") || has("newtab")) && !self.buf_is_empty()
        {
            if has("newtab") {
                self.tabpage_new();
            } else {
                let save = self.scripts.cmod_split;
                if has("vsplit") {
                    self.scripts.cmod_split |= super::script::cmdline::WSP_VERT;
                }
                let ok = self.split_window(false, 0);
                self.scripts.cmod_split = save;
                if !ok {
                    return false;
                }
            }
            self.reset_binding();
        }
        if fnum == self.buf.id {
            // `getfile` of the current buffer: the pc mark, then the line.
            self.set_jump();
            self.line_wanted_col(0);
            return true;
        }
        self.buflist_getfile_tag(fnum, 1, forceit)
    }

    /// `buf_is_empty(curbuf)`: one empty line.
    fn buf_is_empty(&self) -> bool {
        self.line_count() == 1 && self.buf.doc.text().is_empty()
    }

    /// `qf_jump_goto_line`: the line and column of an entry, or its pattern searched from the start.
    fn qf_jump_goto_line(&mut self, lnum: i64, col: i64, viscol: bool, pattern: Option<&str>) {
        match pattern {
            None => {
                // Go to line with error, unless qf_lnum is 0.
                if lnum > 0 {
                    self.win.line = (lnum.min(self.line_count() as i64) - 1) as usize;
                }
                if col > 0 {
                    let l = self.win.line;
                    if viscol {
                        let c = self.coladvance(l, (col - 1) as usize);
                        self.win.col = c;
                        self.coladvance_cached(l, c, (col - 1) as usize);
                    } else {
                        let s = self.buf.doc.text().line(l).len();
                        let b = ((col - 1) as usize).min(s);
                        self.win.col = self.line_col(l, b);
                    }
                    self.win.want_set = true;
                    self.clamp_cursor_qf();
                } else {
                    let l = self.win.line;
                    self.first_line(l);
                }
            }
            Some(pat) => {
                // Move the cursor to the first line in the buffer
                let re = match pat.strip_prefix("^\\V").and_then(|p| p.strip_suffix("\\$")) {
                    // The pattern of `%s`: the line as it is.
                    Some(lit) if !lit.contains('\\') => {
                        piece_tree::Regex::new(&format!("(?m)^{}$", regex::escape(lit))).ok()
                    }
                    _ => super::script::searchfuncs::search_regex(self, pat),
                };
                let Some(re) = re else { return };
                let text = self.buf.doc.text();
                if let Some(m) = text.find_from(&re, 0) {
                    let (line, b) = self.pos_of(m.start);
                    self.win.line = line;
                    self.win.col = self.line_col(line, b);
                    self.win.want_set = true;
                }
            }
        }
    }

    /// `check_cursor`.
    fn clamp_cursor_qf(&mut self) {
        let last = self.line_count().saturating_sub(1);
        self.win.line = self.win.line.min(last);
        self.clamp_normal();
    }

    /// `qf_jump_print_msg`: `(N of M): text`.
    fn qf_jump_print_msg(
        &mut self,
        qi: usize,
        index: usize,
        entry: &QfLine,
        old_curbuf: usize,
        old_lnum: usize,
    ) {
        let count = self.qi(qi).cur().items.len();
        let msg = format!(
            "({index} of {count}){}{}: {}",
            if entry.cleared { " (line deleted)" } else { "" },
            qf_types(entry.typ, entry.nr),
            qf_fmt_text(skipwhite(&entry.text))
        );
        // Overwrite to avoid scrolling when the 'O' flag is present in 'shortmess'; But when not jumping, print the whole message.
        let save = self.msgs.scroll;
        if self.buf.id == old_curbuf && self.win.line == old_lnum {
            self.msgs.scroll = true;
        } else if !self.msgs.scrolled && self.buf.opts.shortmess('O') {
            self.msgs.scroll = false;
        }
        let text = self.msg_strtrunc(msg);
        self.info_whole(text.clone());
        self.set_keep_msg(&text, false);
        self.msgs.scroll = save;
    }

    // ---- windows to jump to ------------------------------------------------------------------------------------------------------

    /// `qf_find_win_with_loclist`: a window that is not a list window and uses stack `ll`.
    pub(super) fn qf_find_win_with_loclist(&self, ll: usize) -> Option<usize> {
        self.window_ids().into_iter().find(|&w| {
            self.window_by_id(w).is_some_and(|x| x.llist == Some(ll)) && !self.win_shows_qf(w)
        })
    }

    /// `bt_normal` of the buffer of window `w`.
    fn win_bt_normal(&self, w: usize) -> bool {
        self.window_by_id(w)
            .and_then(|w| self.buffer(w.buf))
            .is_some_and(|b| b.opts.buftype.is_empty())
    }

    /// `win_set_loclist`.
    fn win_set_loclist(&mut self, win: usize, qi: usize) {
        if let Some(w) = self.window_mut_any(win) {
            w.llist = Some(qi);
        }
        self.qi_mut(qi).refcount += 1;
    }

    /// `qf_open_new_file_win`: a window above the list window for the file.
    fn qf_open_new_file_win(&mut self, ll_ref: Option<usize>) -> bool {
        let save = self.scripts.cmod_split;
        self.scripts.cmod_split |= super::script::cmdline::WSP_ABOVE;
        if ll_ref.is_some() {
            self.scripts.cmod_split |= super::script::cmdline::WSP_NEWLOC;
        }
        let ok = self.split_window(false, 0);
        self.scripts.cmod_split = save;
        if !ok {
            // not enough room for window
            return false;
        }
        // don't split again
        self.global_opts.switchbuf.clear();
        self.reset_binding();
        self.qf.swb_cleared = true;
        if let Some(l) = ll_ref {
            // The new window should use the location list from the location list window
            let w = self.win.id;
            self.win_set_loclist(w, l);
        }
        true
    }

    /// `qf_goto_win_with_ll_file`.
    fn qf_goto_win_with_ll_file(
        &mut self,
        use_win: Option<usize>,
        fnum: usize,
        ll_ref: Option<usize>,
    ) {
        let wins = self.window_ids();
        let win = use_win.unwrap_or_else(|| {
            // Find the window showing the selected file in the current tab page.
            if let Some(w) = wins
                .iter()
                .copied()
                .find(|&w| self.window_by_id(w).is_some_and(|x| x.buf == fnum))
            {
                return w;
            }
            // Find a previous usable window
            let cur = wins.iter().position(|&w| w == self.win.id).unwrap_or(0);
            let mut k = cur;
            loop {
                if self.win_bt_normal(wins[k]) {
                    break;
                }
                k = if k == 0 { wins.len() - 1 } else { k - 1 };
                if k == cur {
                    break;
                }
            }
            wins[k]
        });
        self.win_enter(win);
        // If the location list for the window is not set, then set it to the location list from the location window
        if let Some(l) = ll_ref
            && self.window_by_id(win).is_some_and(|w| w.llist.is_none())
        {
            self.win_set_loclist(win, l);
        }
    }

    /// `qf_goto_win_with_qfl_file`.
    fn qf_goto_win_with_qfl_file(&mut self, fnum: usize) {
        let wins = self.window_ids();
        let cur = wins.iter().position(|&w| w == self.win.id).unwrap_or(0);
        let mut k = cur;
        let mut altwin = None;
        let win = loop {
            if self.window_by_id(wins[k]).is_some_and(|w| w.buf == fnum) {
                break wins[k];
            }
            k = if k == 0 { wins.len() - 1 } else { k - 1 };
            if self.is_qf_window(wins[k]) {
                // Didn't find it, go to the window before the quickfix window, unless 'switchbuf' contains 'uselast': in this case we try
                // to jump to the previously used window first.
                let uselast = self
                    .global_opts
                    .switchbuf
                    .split(',')
                    .any(|f| f == "uselast");
                if let Some(p) = self
                    .prevwin
                    .filter(|&p| uselast && self.window_by_id(p).is_some_and(|w| !w.opts.winfixbuf))
                {
                    break p;
                } else if let Some(a) = altwin {
                    break a;
                } else if cur > 0 {
                    break wins[cur - 1];
                } else {
                    break wins.get(cur + 1).copied().unwrap_or(wins[cur]);
                }
            }
            // Remember a usable window.
            if altwin.is_none()
                && self
                    .window_by_id(wins[k])
                    .is_some_and(|w| !w.opts.previewwindow && !w.opts.winfixbuf)
                && self.win_bt_normal(wins[k])
            {
                altwin = Some(wins[k]);
            }
        };
        self.win_enter(win);
    }

    /// `qf_jump_to_usable_window`: from a list window, to a window for file `fnum` (a new one for `newwin`).
    fn qf_jump_to_usable_window(
        &mut self,
        fnum: usize,
        newwin: bool,
        opened_window: &mut bool,
    ) -> bool {
        // If opening a new window, then don't use the location list referred by the current window.  Otherwise two windows will refer to
        // the same location list.
        let ll_ref = if newwin { None } else { self.win.llist_ref };
        let mut usable_wp = None;
        let mut usable_win = false;
        if let Some(l) = ll_ref {
            // Find a non-quickfix window with this location list
            usable_wp = self.qf_find_win_with_loclist(l);
            usable_win = usable_wp.is_some();
        }
        if !usable_win {
            // Locate a window showing a normal buffer
            usable_win = self.window_ids().into_iter().any(|w| self.win_bt_normal(w));
        }
        // If no usable window is found and 'switchbuf' contains "usetab" then search in other tabs.
        if !usable_win && self.global_opts.switchbuf.split(',').any(|x| x == "usetab") {
            usable_win = self.qf_goto_tabwin_with_file(fnum);
        }
        let one_window = self.window_ids().len() == 1;
        // If there is only one window and it is the quickfix window, create a new one above the quickfix window.
        if (one_window && self.buf.opts.bt_quickfix()) || !usable_win || newwin {
            if !self.qf_open_new_file_win(ll_ref) {
                return false;
            }
            // close it when fail
            *opened_window = true;
        } else if self.win.llist_ref.is_some() {
            // In a location window
            self.qf_goto_win_with_ll_file(usable_wp, fnum, ll_ref);
        } else {
            // In a quickfix window
            self.qf_goto_win_with_qfl_file(fnum);
        }
        true
    }

    // ---- listing -----------------------------------------------------------------------------------------------------------------

    /// `qf_list`: `:clist`, `:llist`.
    pub(super) fn qf_list(&mut self, loclist: bool, forceit: bool, arg: &str) {
        let Some(qi) = self.qf_cmd_get_stack(loclist, true) else {
            return;
        };
        if self.qi(qi).stack_empty() || self.qi(qi).cur_empty() {
            self.error(E_NO_ERRORS);
            return;
        }
        let mut all = forceit;
        let (plus, arg) = match arg.strip_prefix('+') {
            Some(r) => (true, r),
            None => (false, arg),
        };
        let (mut idx1, mut idx2) = (1i64, -1i64);
        match get_list_range(arg, &mut idx1, &mut idx2) {
            Some(p) if p == arg.len() => {}
            Some(p) => {
                self.error(format!("E488: Trailing characters: {}", &arg[p..]));
                return;
            }
            None => {
                self.error(format!("E488: Trailing characters: {}", skipwhite(arg)));
                return;
            }
        }
        let l = self.qi(qi).cur().clone();
        if plus {
            let i = l.index as i64;
            idx2 = i + idx1;
            idx1 = i;
        } else {
            let i = l.items.len() as i64;
            if idx1 < 0 {
                idx1 = if -idx1 > i { 0 } else { idx1 + i + 1 };
            }
            if idx2 < 0 {
                idx2 = if -idx2 > i { 0 } else { idx2 + i + 1 };
            }
        }
        if l.nonevalid {
            all = true;
        }
        let lcs = super::options::parse_listchars(&self.win.opts.listchars).unwrap_or_default();
        let mut rows: Vec<String> = Vec::new();
        let mut tails: Vec<String> = Vec::new();
        for (k, q) in l.items.iter().enumerate() {
            let i = k as i64 + 1;
            if (q.valid || all) && idx1 <= i && i <= idx2 {
                // `qf_list_entry`.
                let module = q.module.as_deref().filter(|m| !m.is_empty());
                let fname = if module.is_none() && q.fnum != 0 {
                    self.buffer(q.fnum)
                        .and_then(|b| q.fname.clone().or_else(|| b.path_name()))
                } else {
                    None
                };
                let head = match (module, &fname) {
                    (Some(m), _) => format!("{:>2} {m}", i),
                    (None, Some(f)) => format!("{:>2} {f}", i),
                    (None, None) => format!("{:>2}", i),
                };
                // Support for filtering entries using :filter /pat/ clist.  Match against the module name, file name, search pattern and
                // text of the entry.
                let mut filter_entry = true;
                if let Some(m) = module {
                    filter_entry &= self.message_filtered(m);
                }
                if filter_entry && let Some(f) = &fname {
                    filter_entry &= self.message_filtered(f);
                }
                if filter_entry && let Some(p) = &q.pattern {
                    filter_entry &= self.message_filtered(p);
                }
                if filter_entry {
                    filter_entry &= self.message_filtered(&q.text);
                }
                if filter_entry {
                    continue;
                }
                let mut row = super::messages::trans(&head, false);
                if q.lnum != 0 {
                    row.push(':');
                }
                let mut g = if q.lnum != 0 {
                    qf_range_text(q)
                } else {
                    String::new()
                };
                g.push_str(&qf_types(q.typ, q.nr));
                row.push_str(&g);
                row.push(':');
                if let Some(p) = &q.pattern {
                    row.push_str(&qf_fmt_text(p));
                    row.push(':');
                }
                row.push(' ');
                // `msg_prt_line` stops on `got_int` after `q` at `-- More --`: the redirection has the row up to the space before it.
                tails.push(row.clone());
                // Remove newlines and leading whitespace from the text.  For an unrecognized line keep the indent, the compiler may mark a
                // word with ^^^^.
                let t = qf_fmt_text(if fname.is_some() || q.lnum != 0 {
                    skipwhite(&q.text)
                } else {
                    &q.text
                });
                row.push_str(&super::ex::msg_prt_line(
                    &t,
                    self.win.opts.list,
                    self.buf.opts.tabs(),
                    &lcs,
                ));
                rows.push(row);
            }
        }
        let filter = self.scripts.cmod_filter.take();
        if !rows.is_empty() {
            self.info_rows_paged_at_col(
                format!("\n{}", rows.join("\n")),
                super::messages::AfterQ::Lines(tails),
            );
        }
        self.scripts.cmod_filter = filter;
    }

    /// `qf_msg`: `error list N of M; K errors` and the title.
    fn qf_msg(&mut self, qi: usize, which: usize, lead: &str) {
        let q = self.qi(qi);
        // (An empty stack has an empty first list in Neovim's array.)
        let (count, title) = q
            .lists
            .get(which)
            .map_or((0, None), |l| (l.items.len(), l.title.as_ref()));
        let mut buf = format!(
            "{lead}error list {} of {}; {count} errors ",
            which + 1,
            q.lists.len()
        );
        if let Some(t) = title {
            while buf.len() < 34 {
                buf.push(' ');
            }
            buf.push_str(t);
        }
        let room = self.cols.saturating_sub(1);
        let buf = if super::messages::cells(&buf) > room {
            super::messages::trunc_string(&buf, room)
        } else {
            buf
        };
        self.info(buf);
    }

    /// `qf_age`: `:colder`, `:cnewer`, `:lolder`, `:lnewer`.
    pub(super) fn qf_age(&mut self, loclist: bool, older: bool, count: Option<i64>) {
        let Some(qi) = self.qf_cmd_get_stack(loclist, true) else {
            return;
        };
        let mut count = count.unwrap_or(1);
        while count > 0 {
            count -= 1;
            let q = self.qi_mut(qi);
            if older {
                if q.curlist == 0 {
                    self.error("E380: At bottom of quickfix stack");
                    break;
                }
                q.curlist -= 1;
            } else {
                if q.curlist + 1 >= q.lists.len() {
                    self.error("E381: At top of quickfix stack");
                    break;
                }
                q.curlist += 1;
            }
        }
        let cur = self.qi(qi).curlist;
        self.qf_msg(qi, cur, "");
        self.qf_update_buffer(qi, None);
    }

    /// `qf_history`: `:chistory`, `:lhistory`.
    pub(super) fn qf_history(&mut self, loclist: bool, count: Option<i64>) {
        let qi = self.qf_cmd_get_stack(loclist, false);
        if let Some(n) = count {
            let Some(qi) = qi else {
                self.error(E_LOCLIST);
                return;
            };
            // Jump to the specified quickfix list
            if n > 0 && n as usize <= self.qi(qi).lists.len() {
                self.qi_mut(qi).curlist = n as usize - 1;
                let cur = self.qi(qi).curlist;
                self.qf_msg(qi, cur, "");
                self.qf_update_buffer(qi, None);
            } else {
                self.error("E16: Invalid range");
            }
            return;
        }
        match qi.filter(|&q| !self.qi(q).stack_empty()) {
            None => self.info("No entries"),
            Some(qi) => {
                let cur = self.qi(qi).curlist;
                for i in 0..self.qi(qi).lists.len() {
                    self.qf_msg(qi, i, if i == cur { "> " } else { "  " });
                }
            }
        }
    }

    // ---- marks -------------------------------------------------------------------------------------------------------------------

    /// `qf_mark_adjust`: the entries of buffer `buf` in the quickfix stack (for no window) or the location lists of `win` follow a change
    /// of lines `line1..=line2` (1-based); `amount` `None` is `MAXLNUM`, the lines are gone.
    #[allow(clippy::too_many_arguments)]
    pub(super) fn qf_mark_adjust(
        &mut self,
        buf: usize,
        has_flag: u8,
        win: Option<usize>,
        line1: i64,
        line2: i64,
        amount: Option<i64>,
        amount_after: i64,
    ) -> bool {
        if self
            .buffer(buf)
            .is_none_or(|b| b.has_qf_entry & has_flag == 0)
        {
            return false;
        }
        let qi = match win {
            None => QF_STACK,
            Some(w) => match self.window_by_id(w).and_then(|w| w.llist) {
                Some(l) => l,
                None => return false,
            },
        };
        let Some(q) = self.qf.stacks.get_mut(&qi) else {
            return false;
        };
        let mut found_one = false;
        for l in &mut q.lists {
            for e in &mut l.items {
                if e.fnum == buf {
                    found_one = true;
                    if e.lnum >= line1 && e.lnum <= line2 {
                        match amount {
                            None => e.cleared = true,
                            Some(a) => e.lnum += a,
                        }
                    } else if amount_after != 0 && e.lnum > line2 {
                        e.lnum += amount_after;
                    }
                }
            }
        }
        found_one
    }

    /// The `qf_mark_adjust` calls of `mark_adjust_internal`: the quickfix stack, then the location lists of the windows (a flag that no
    /// entry is left is cleared).
    pub(super) fn qf_mark_adjust_all(
        &mut self,
        line1: i64,
        line2: i64,
        amount: Option<i64>,
        amount_after: i64,
    ) {
        let buf = self.buf.id;
        // quickfix marks
        if !self.qf_mark_adjust(
            buf,
            BUF_HAS_QF_ENTRY,
            None,
            line1,
            line2,
            amount,
            amount_after,
        ) {
            self.buf.has_qf_entry &= !BUF_HAS_QF_ENTRY;
        }
        // location lists
        let mut found_one = false;
        for w in self.win_list() {
            found_one |= self.qf_mark_adjust(
                buf,
                BUF_HAS_LL_ENTRY,
                Some(w),
                line1,
                line2,
                amount,
                amount_after,
            );
        }
        if !found_one {
            self.buf.has_qf_entry &= !BUF_HAS_LL_ENTRY;
        }
    }

    // ---- commands that jump ------------------------------------------------------------------------------------------------------

    /// `qf_get_size`: the entries of the current list of the command, for `ADDR_QUICKFIX`.
    pub(super) fn qf_get_size(&mut self, loclist: bool) -> usize {
        self.qf_cmd_get_stack(loclist, false)
            .filter(|&q| !self.qi(q).stack_empty())
            .map_or(0, |q| self.qi(q).cur().items.len())
    }

    /// `qf_get_valid_size`: the valid entries (`:cdo`), or the files of them (`:cfdo`).
    pub(super) fn qf_get_valid_size(&mut self, loclist: bool, fdo: bool) -> usize {
        let Some(qi) = self
            .qf_cmd_get_stack(loclist, false)
            .filter(|&q| !self.qi(q).stack_empty())
        else {
            return 0;
        };
        let mut prev_fnum = 0;
        let mut sz = 0;
        for e in &self.qi(qi).cur().items {
            if !e.valid {
                continue;
            }
            if !fdo {
                sz += 1;
            } else if e.fnum > 0 && e.fnum != prev_fnum {
                sz += 1;
                prev_fnum = e.fnum;
            }
        }
        sz
    }

    /// `qf_get_cur_idx`.
    pub(super) fn qf_get_cur_idx(&mut self, loclist: bool) -> usize {
        self.qf_cmd_get_stack(loclist, false)
            .filter(|&q| !self.qi(q).stack_empty())
            .map_or(0, |q| self.qi(q).cur().index)
    }

    /// `qf_get_cur_valid_idx`: the number of the current entry among the valid ones (or of its file for `fdo`); 1 for none.
    pub(super) fn qf_get_cur_valid_idx(&mut self, loclist: bool, fdo: bool) -> usize {
        let Some(qi) = self
            .qf_cmd_get_stack(loclist, false)
            .filter(|&q| !self.qi(q).stack_empty())
        else {
            return 1;
        };
        let l = self.qi(qi).cur();
        // Check if the list has valid errors.
        if !l.has_valid_entries() {
            return 1;
        }
        let mut prev_fnum = 0;
        let mut eidx = 0;
        for e in l.items.iter().take(l.index) {
            if !e.valid {
                continue;
            }
            if fdo {
                if e.fnum > 0 && e.fnum != prev_fnum {
                    eidx += 1;
                    prev_fnum = e.fnum;
                }
            } else {
                eidx += 1;
            }
        }
        if eidx != 0 { eidx } else { 1 }
    }

    /// `ex_cc`: `:cc`, `:crewind`, `:cfirst`, `:clast`, their `l` forms, and the jumps of `:cdo` and `:cfdo` (`fdo`).
    pub(super) fn ex_cc(
        &mut self,
        name: &str,
        loclist: bool,
        forceit: bool,
        count: Option<(i64, i64)>,
    ) {
        let Some(qi) = self.qf_cmd_get_stack(loclist, true) else {
            return;
        };
        let mut errornr = match (count, name) {
            (Some((_, l2)), _) => l2,
            (None, "cc" | "ll") => 0,
            (None, "crewind" | "lrewind" | "cfirst" | "lfirst") => 1,
            _ => 32767,
        };
        // For cdo and ldo commands, jump to the nth valid error.  For cfdo and lfdo commands, jump to the nth valid file entry.
        if matches!(name, "cdo" | "ldo" | "cfdo" | "lfdo") {
            let n = count.map_or(1, |(l1, _)| l1.max(0) as usize);
            let fdo = matches!(name, "cfdo" | "lfdo");
            errornr = if self.qi(qi).stack_empty() {
                1
            } else {
                qf_get_nth_valid_entry(self.qi(qi).cur(), n, fdo) as i64
            };
        }
        self.qf_jump(qi, Dir::None, errornr, forceit);
    }

    /// `ex_cnext`: `:cnext`, `:cNext`, `:cprevious`, `:cnfile`, `:cNfile`, `:cpfile`, their `l` forms, and the steps of `:cdo` and `:cfdo`.
    pub(super) fn ex_cnext(
        &mut self,
        name: &str,
        loclist: bool,
        forceit: bool,
        count: Option<i64>,
    ) {
        let Some(qi) = self.qf_cmd_get_stack(loclist, true) else {
            return;
        };
        let is_do = matches!(name, "cdo" | "ldo" | "cfdo" | "lfdo");
        let errornr = match count {
            Some(n) if !is_do => n,
            _ => 1,
        };
        // Depending on the command jump to either next or previous entry/file.
        let dir = match name {
            "cprevious" | "lprevious" | "cNext" | "lNext" => Dir::Backward,
            "cnfile" | "lnfile" | "cfdo" | "lfdo" => Dir::ForwardFile,
            "cpfile" | "lpfile" | "cNfile" | "lNfile" => Dir::BackwardFile,
            _ => Dir::Forward,
        };
        self.qf_jump(qi, dir, errornr, forceit);
    }

    /// `ex_cbelow`: `:cabove`, `:cbelow`, `:cbefore`, `:cafter` and their `l` forms.
    pub(super) fn ex_cbelow(&mut self, name: &str, count: Option<i64>) {
        if count.is_some_and(|n| n <= 0) {
            self.error("E16: Invalid range");
            return;
        }
        let loclist = name.starts_with('l');
        // Check whether the current buffer has any quickfix entries
        let flag = if loclist {
            BUF_HAS_LL_ENTRY
        } else {
            BUF_HAS_QF_ENTRY
        };
        if self.buf.has_qf_entry & flag == 0 {
            self.error(E_NO_ERRORS);
            return;
        }
        let Some(qi) = self.qf_cmd_get_stack(loclist, true) else {
            return;
        };
        if self.qi(qi).stack_empty() || !self.qi(qi).cur().has_valid_entries() {
            self.error(E_NO_ERRORS);
            return;
        }
        // Forward motion commands
        let forward = matches!(&name[1..], "below" | "after");
        let linewise = matches!(&name[1..], "below" | "above");
        // A quickfix entry column number is 1 based whereas cursor column number is 0 based. Adjust the column number.
        let pos = (
            self.win.line as i64 + 1,
            self.line_byte(self.win.line, self.win.col) as i64 + 1,
        );
        let errornr = qf_find_nth_adj_entry(
            self.qi(qi).cur(),
            self.buf.id,
            pos,
            count.unwrap_or(0),
            forward,
            linewise,
        );
        if errornr > 0 {
            self.qf_jump(qi, Dir::None, errornr as i64, false);
        } else {
            self.error(E_NO_MORE_ITEMS);
        }
    }
}

/// The results of the parts of a jump (`OK`, `FAIL`, `NOTDONE`, `QF_ABORT`).
#[derive(Clone, Copy, PartialEq, Eq)]
enum Jr {
    Ok,
    Fail,
    NotDone,
    Abort,
}

/// `qf_get_nth_valid_entry`: the number of the `n`th valid entry (or of the first entry of the `n`th file for `fdo`); 1 for none.
fn qf_get_nth_valid_entry(l: &QfList, n: usize, fdo: bool) -> usize {
    // Check if the list has valid errors.
    if !l.has_valid_entries() {
        return 1;
    }
    let mut prev_fnum = 0;
    let mut eidx = 0;
    for (k, e) in l.items.iter().enumerate() {
        if e.valid {
            if fdo {
                if e.fnum > 0 && e.fnum != prev_fnum {
                    eidx += 1;
                    prev_fnum = e.fnum;
                }
            } else {
                eidx += 1;
            }
        }
        if eidx == n {
            return k + 1;
        }
    }
    1
}

/// `qf_find_nth_adj_entry`: the number of the `n`th entry after (or before) position `pos` (line, 1-based byte column) in buffer `bnr`;
/// 0 for none.
fn qf_find_nth_adj_entry(
    l: &QfList,
    bnr: usize,
    pos: (i64, i64),
    n: i64,
    forward: bool,
    linewise: bool,
) -> usize {
    let it = &l.items;
    let after = |q: &QfLine| {
        if linewise {
            q.lnum > pos.0
        } else {
            q.lnum > pos.0 || (q.lnum == pos.0 && q.col > pos.1)
        }
    };
    let before = |q: &QfLine| {
        if linewise {
            q.lnum < pos.0
        } else {
            q.lnum < pos.0 || (q.lnum == pos.0 && q.col < pos.1)
        }
    };
    let on_or_after = |q: &QfLine| {
        if linewise {
            q.lnum >= pos.0
        } else {
            q.lnum > pos.0 || (q.lnum == pos.0 && q.col >= pos.1)
        }
    };
    let on_or_before = |q: &QfLine| {
        if linewise {
            q.lnum <= pos.0
        } else {
            q.lnum < pos.0 || (q.lnum == pos.0 && q.col <= pos.1)
        }
    };
    // `qf_find_first_entry_on_line`.
    let first_on_line = |mut k: usize| {
        while k > 0 && it[k].fnum == it[k - 1].fnum && it[k].lnum == it[k - 1].lnum {
            k -= 1;
        }
        k
    };
    // `qf_find_closest_entry`: find the first entry in this file
    let Some(mut k) = it.iter().position(|q| q.fnum == bnr) else {
        return 0;
    };
    if forward {
        // `qf_find_entry_after_pos`.
        if !after(&it[k]) {
            // Find the entry just before or at the position 'pos'
            while k + 1 < it.len() && it[k + 1].fnum == bnr && on_or_before(&it[k + 1]) {
                k += 1;
            }
            if k + 1 >= it.len() || it[k + 1].fnum != bnr {
                // No entries found after position 'pos'
                return 0;
            }
            // Use the entry just after position 'pos'
            k += 1;
        }
    } else {
        // `qf_find_entry_before_pos`: find the entry just before the position 'pos'
        while k + 1 < it.len() && it[k + 1].fnum == bnr && before(&it[k + 1]) {
            k += 1;
        }
        if on_or_after(&it[k]) {
            return 0;
        }
        if linewise {
            // If multiple entries are on the same line, then use the first entry
            k = first_on_line(k);
        }
    }
    let mut n = n - 1;
    if n > 0 {
        // Go to the n'th entry in the current buffer
        if forward {
            // `qf_get_nth_below_entry`.
            while n > 0 {
                n -= 1;
                let first = k;
                if linewise {
                    // Treat all the entries on the same line in this file as one
                    while k + 1 < it.len()
                        && it[k].fnum == it[k + 1].fnum
                        && it[k].lnum == it[k + 1].lnum
                    {
                        k += 1;
                    }
                }
                if k + 1 >= it.len() || it[k + 1].fnum != it[k].fnum {
                    if linewise {
                        k = first;
                    }
                    break;
                }
                k += 1;
            }
        } else {
            // `qf_get_nth_above_entry`.
            while n > 0 {
                n -= 1;
                if k == 0 || it[k - 1].fnum != it[k].fnum {
                    break;
                }
                k -= 1;
                if linewise {
                    k = first_on_line(k);
                }
            }
        }
    }
    k + 1
}

/// `qf_cmdtitle`: the title of a list made by a command, `:` and its line.
fn qf_cmdtitle(cmd: &str) -> String {
    let mut t = format!(":{cmd}");
    if t.len() > IOSIZE - 1 {
        let mut n = IOSIZE - 1;
        while !t.is_char_boundary(n) {
            n -= 1;
        }
        t.truncate(n);
    }
    t
}

/// Whether a command is one of the location list ones (`is_loclist_cmd`): its name starts with `l` (`:lmake`, `:lvimgrep`...).
pub(super) fn is_loclist_cmd(name: &str) -> bool {
    name.starts_with('l')
}

impl Editor {
    /// `qf_list_changed`.
    fn qf_list_changed(&mut self, qi: usize, idx: usize) {
        self.qi_mut(qi).lists[idx].changedtick += 1;
    }

    /// `qf_restore_list`: the list with id `id` is made the current one; false when it is gone.
    fn qf_restore_list(&mut self, qi: usize, id: u32) -> bool {
        if self.qi(qi).cur().id == id {
            return true;
        }
        match self.qi(qi).id2nr(id) {
            Some(n) => {
                self.qi_mut(qi).curlist = n;
                true
            }
            None => false,
        }
    }

    /// `qf_jump_first`: to the first entry, when there is one.
    fn qf_jump_first(&mut self, qi: usize, save_qfid: u32, forceit: bool) {
        if !self.qf_restore_list(qi, save_qfid) {
            return;
        }
        if !self.check_can_set_curbuf(forceit) {
            return;
        }
        // Autocommands might have cleared the list, check for that
        if !self.qi(qi).cur_empty() {
            self.qf_jump(qi, Dir::None, 0, forceit);
        }
    }

    /// The `b_fname` of the current buffer, as the `QuickFixCmd` events get it.
    fn curbuf_fname(&self) -> Option<String> {
        self.buf.path_name()
    }

    /// `apply_autocmds(EVENT_QUICKFIXCMDPRE/POST, name, fname, force, curbuf)`.
    fn qf_cmd_event(&mut self, pre: bool, au_name: &str, with_fname: bool) -> bool {
        use super::script::auevents::{EVENT_QUICKFIXCMDPOST, EVENT_QUICKFIXCMDPRE};
        let fname = if with_fname {
            self.curbuf_fname()
        } else {
            None
        };
        let b = self.buf.id;
        self.apply_autocmds(
            if pre {
                EVENT_QUICKFIXCMDPRE
            } else {
                EVENT_QUICKFIXCMDPOST
            },
            Some(au_name),
            fname.as_deref(),
            with_fname,
            Some(b),
        )
    }

    /// `grep_internal`: `:grep` with 'grepprg' `internal` is `:vimgrep`.
    pub(super) fn grep_internal(&self, name: &str) -> bool {
        matches!(name, "grep" | "lgrep" | "grepadd" | "lgrepadd") && self.grepprg() == "internal"
    }

    /// The 'grepprg' of the current buffer.
    fn grepprg(&self) -> String {
        if self.buf.opts.local_grepprg.is_empty() {
            self.global_opts.grepprg.clone()
        } else {
            self.buf.opts.local_grepprg.clone()
        }
    }

    /// `replace_makeprg`: the line of `:make` and `:grep` is 'makeprg' or 'grepprg' with `$*` replaced by the argument (or the argument
    /// after a blank); `None` for the other commands.
    pub(super) fn replace_makeprg(&mut self, name: &str, arg: &str) -> Option<String> {
        let isgrep = matches!(name, "grep" | "lgrep" | "grepadd" | "lgrepadd");
        // Don't do it when ":vimgrep" is used for ":grep".
        if !(matches!(name, "make" | "lmake") || isgrep) || self.grep_internal(name) {
            return None;
        }
        let program = if isgrep {
            self.grepprg()
        } else if self.buf.opts.local_makeprg.is_empty() {
            self.global_opts.makeprg.clone()
        } else {
            self.buf.opts.local_makeprg.clone()
        };
        let arg = skipwhite(arg);
        // Replace $* by given arguments
        let cmd = if program.contains("$*") {
            program.replace("$*", arg)
        } else {
            format!("{program} {arg}")
        };
        Some(cmd)
    }

    /// `get_mef_name`: the error file of `:make`, 'makeef' with `##` made unique, else a temporary name.
    fn get_mef_name(&mut self) -> Option<String> {
        let mef = self.global_opts.makeef.clone();
        if mef.is_empty() {
            let name = super::script::sysfuncs::vim_tempname();
            if name.is_none() {
                self.error("E483: Can't get temp file name");
            }
            return name;
        }
        let Some(p) = mef.find("##") else {
            return Some(mef);
        };
        // Keep trying until the name doesn't exist yet.
        loop {
            let (start, off) = match self.qf.mef {
                None => (i64::from(std::process::id()), 0),
                Some((s, o)) => (s, o + 19),
            };
            self.qf.mef = Some((start, off));
            let name = format!("{}{start}{off}{}", &mef[..p], &mef[p + 2..]);
            // Don't accept a symbolic link, it's a security risk.
            if std::fs::symlink_metadata(&name).is_err() {
                return Some(name);
            }
        }
    }

    /// `ex_make`: `:make`, `:lmake`, `:grep`, `:grepadd`, `:lgrep`, `:lgrepadd`; `cmd` is the line `replace_makeprg` made.
    pub(super) fn ex_make(&mut self, name: &str, forceit: bool, cmd: &str) {
        let enc = self.makeencoding();
        let Some(au_name) = Some(name) else { return };
        if self.qf_cmd_event(true, au_name, true) && self.aborting() {
            return;
        }
        let wp = is_loclist_cmd(name).then_some(self.win.id);
        self.autowrite_all();
        let Some(fname) = self.get_mef_name() else {
            return;
        };
        // in case it's not unique
        let _ = std::fs::remove_file(&fname);
        // `make_get_fullcmd`: 'shellquote' around the command, then 'shellpipe' and the file.
        let shq = self.global_opts.shellquote.clone();
        let mut full = format!("{shq}{cmd}{shq}");
        let sp = self.global_opts.shellpipe.clone();
        if !sp.is_empty() {
            self.append_redir(&mut full, &sp, &fname);
        }
        // `do_shell(cmd, 0)`.
        let argv = self.shell_argv(&full);
        let (status, out) = super::script::run_command(&argv, None);
        self.vim_vars
            .borrow_mut()
            .insert("shell_error".into(), int(status));
        let mut text = format!(":!{}\n\n", super::messages::trans(&full, false));
        if let Some(o) = out {
            text.push_str(&String::from_utf8_lossy(&o));
        }
        if status != 0 && self.scripts.emsg_silent == 0 {
            text.push_str(&format!("\nshell returned {status}\n"));
        }
        // `do_shell` puts `\r` before the line break: a redirection gets it.
        self.info_whole_redir(
            text,
            ":!".len() + super::messages::trans(&full, false).len(),
        );
        let b = self.buf.id;
        self.apply_autocmds(
            super::script::auevents::EVENT_SHELLCMDPOST,
            None,
            None,
            false,
            Some(b),
        );
        self.incr_quickfix_busy();
        let errorformat = if matches!(name, "make" | "lmake") {
            self.global_opts.errorformat.clone()
        } else if self.buf.opts.local_grepformat.is_empty() {
            self.global_opts.grepformat.clone()
        } else {
            self.buf.opts.local_grepformat.clone()
        };
        let newlist = !matches!(name, "grepadd" | "lgrepadd");
        let res = self.qf_init(
            wp,
            &fname,
            Some(&errorformat),
            newlist,
            &qf_cmdtitle(cmd),
            enc.as_deref(),
        );
        'cleanup: {
            let qi = match wp {
                None => self.ql_info(),
                Some(w) => match self.get_loc_list(w) {
                    Some(q) => q,
                    None => break 'cleanup,
                },
            };
            if self.qi(qi).stack_empty() {
                break 'cleanup;
            }
            if res >= 0 {
                let c = self.qi(qi).curlist;
                self.qf_list_changed(qi, c);
            }
            // Remember the current quickfix list identifier, so that we can check for autocommands changing the current quickfix list.
            let save_qfid = self.qi(qi).cur().id;
            self.qf_cmd_event(false, au_name, true);
            if res > 0 && !forceit && self.qflist_valid(wp, save_qfid) && self.qi_exists(qi) {
                // display the first error
                self.qf_jump_first(qi, save_qfid, false);
            }
        }
        self.decr_quickfix_busy();
        let _ = std::fs::remove_file(&fname);
    }

    /// 'makeencoding' of the current buffer, none when empty.
    fn makeencoding(&self) -> Option<String> {
        let e = if self.buf.opts.local_makeencoding.is_empty() {
            &self.global_opts.makeencoding
        } else {
            &self.buf.opts.local_makeencoding
        };
        (!e.is_empty()).then(|| e.clone())
    }

    /// `ex_cfile`: `:cfile`, `:cgetfile`, `:caddfile` and their `l` forms.
    pub(super) fn ex_cfile(&mut self, name: &str, forceit: bool, arg: &str, cmdline: &str) {
        if self.qf_cmd_event(true, name, false) && self.aborting() {
            return;
        }
        // `set_string_option_direct(kOptErrorfile, ...)`.
        if !arg.is_empty() {
            self.buf.opts.errorfile = arg.to_string();
            self.share_global();
        }
        let enc = self.makeencoding();
        let wp = is_loclist_cmd(name).then_some(self.win.id);
        self.incr_quickfix_busy();
        // :cfile always creates a new quickfix list and may jump to the first error.  :cgetfile creates a new quickfix list but doesn't
        // jump to the first error.  :caddfile adds to an existing quickfix list. If there is no quickfix list then a new list is created.
        let ef = self.global_opts.errorfile.clone();
        let efm = self.global_opts.errorformat.clone();
        let res = self.qf_init(
            wp,
            &ef,
            Some(&efm),
            !matches!(name, "caddfile" | "laddfile"),
            &qf_cmdtitle(cmdline),
            enc.as_deref(),
        );
        let qi = match wp {
            None => self.ql_info(),
            Some(w) => match self.get_loc_list(w) {
                Some(q) => q,
                None => {
                    self.decr_quickfix_busy();
                    return;
                }
            },
        };
        if self.qi(qi).stack_empty() {
            self.decr_quickfix_busy();
            return;
        }
        if res >= 0 {
            let c = self.qi(qi).curlist;
            self.qf_list_changed(qi, c);
        }
        let save_qfid = self.qi(qi).cur().id;
        self.qf_cmd_event(false, name, false);
        // Jump to the first error for a new list and if autocmds didn't free the list.
        if res > 0 && matches!(name, "cfile" | "lfile") && self.qflist_valid(wp, save_qfid) {
            // display the first error
            self.qf_jump_first(qi, save_qfid, forceit);
        }
        self.decr_quickfix_busy();
    }

    /// `ex_cbuffer`: `:cbuffer`, `:cgetbuffer`, `:caddbuffer` and their `l` forms.
    pub(super) fn ex_cbuffer(
        &mut self,
        name: &str,
        forceit: bool,
        range: Option<(i64, i64)>,
        arg: &str,
        cmdline: &str,
    ) {
        if self.qf_cmd_event(true, name, true) && self.aborting() {
            return;
        }
        // Must come after autocommands.
        let (qi, wp) = self.qf_cmd_get_or_alloc_stack(is_loclist_cmd(name));
        // `cbuffer_process_args`.
        let buf = if arg.is_empty() {
            Some(self.buf.id)
        } else if skipwhite(arg.trim_start_matches(|c: char| c.is_ascii_digit())).is_empty() {
            let n = atol(arg) as usize;
            self.buffer(n).map(|b| b.id)
        } else {
            None
        };
        let Some(buf) = buf else {
            self.error("E474: Invalid argument");
            return;
        };
        if self.buffer(buf).is_some_and(|b| b.unloaded) {
            self.error("E681: Buffer is not loaded");
            return;
        }
        let count = self.buffer(buf).map_or(0, |b| b.doc.text().line_count()) as i64;
        let (line1, line2) = range.unwrap_or((1, count));
        if line1 < 1 || line1 > count || line2 < 1 || line2 > count {
            self.error("E16: Invalid range");
            return;
        }
        let mut title = qf_cmdtitle(cmdline);
        if let Some(sf) = self.buffer(buf).and_then(|b| b.path_name()) {
            title = format!("{title} ({sf})");
        }
        self.incr_quickfix_busy();
        let cur = self.qi(qi).curlist;
        let mut res = self.qf_init_ext(
            qi,
            cur,
            Src::Buf(buf, line1, line2),
            None,
            !matches!(name, "caddbuffer" | "laddbuffer"),
            Some(&title),
            None,
        );
        if self.qi(qi).stack_empty() {
            self.decr_quickfix_busy();
            return;
        }
        if res >= 0 {
            let c = self.qi(qi).curlist;
            self.qf_list_changed(qi, c);
        }
        // Remember the current quickfix list identifier, so that we can check for autocommands changing the current quickfix list.
        let save_qfid = self.qi(qi).cur().id;
        let old = self.buf.id;
        self.qf_cmd_event(false, name, true);
        if self.buf.id != old {
            // Autocommands changed buffer, don't jump now, "qi" may be invalid.
            res = 0;
        }
        // Jump to the first error for new list and if autocmds didn't free the list.
        if res > 0 && matches!(name, "cbuffer" | "lbuffer") && self.qflist_valid(wp, save_qfid) {
            // display the first error
            self.qf_jump_first(qi, save_qfid, forceit);
        }
        self.decr_quickfix_busy();
    }

    /// `ex_cexpr`: `:cexpr`, `:cgetexpr`, `:caddexpr` and their `l` forms.
    pub(super) fn ex_cexpr(&mut self, name: &str, forceit: bool, arg: &str, cmdline: &str) {
        // `trigger_cexpr_autocmd`.
        if self.qf_cmd_event(true, name, true) && self.aborting() {
            // (Before `eval0`: the rest of the line is not reached.)
            self.qf.drop_nextcmd = true;
            return;
        }
        // Evaluate the expression.  When the result is a string or a list we can use it to fill the errorlist.
        let tv = match self.eval(arg) {
            Ok(v) => v,
            Err(e) => {
                if !e.is_empty() {
                    self.error(e);
                }
                return;
            }
        };
        self.cexpr_core(name, forceit, tv, cmdline);
    }

    /// `cexpr_core`.
    pub(super) fn cexpr_core(
        &mut self,
        name: &str,
        forceit: bool,
        tv: Value,
        cmdline: &str,
    ) -> bool {
        let (qi, wp) = self.qf_cmd_get_or_alloc_stack(is_loclist_cmd(name));
        let src = match &tv {
            Value::Str(s) => Src::Str(s),
            Value::List(l) => Src::List(l.borrow().items.iter().map(|i| i.tv.clone()).collect()),
            _ => {
                self.error("E777: String or List expected");
                return false;
            }
        };
        self.incr_quickfix_busy();
        let cur = self.qi(qi).curlist;
        let res = self.qf_init_ext(
            qi,
            cur,
            src,
            None,
            !matches!(name, "caddexpr" | "laddexpr"),
            Some(&qf_cmdtitle(cmdline)),
            None,
        );
        if self.qi(qi).stack_empty() {
            self.decr_quickfix_busy();
            return false;
        }
        if res >= 0 {
            let c = self.qi(qi).curlist;
            self.qf_list_changed(qi, c);
        }
        // Remember the current quickfix list identifier, so that we can check for autocommands changing the current quickfix list.
        let save_qfid = self.qi(qi).cur().id;
        self.qf_cmd_event(false, name, true);
        // Jump to the first error for a new list and if autocmds didn't free the list.
        if res > 0 && matches!(name, "cexpr" | "lexpr") && self.qflist_valid(wp, save_qfid) {
            // display the first error
            self.qf_jump_first(qi, save_qfid, forceit);
        }
        self.decr_quickfix_busy();
        true
    }

    // ---- :vimgrep ----------------------------------------------------------------------------------------------------------------

    /// `ex_vimgrep`: `:vimgrep`, `:vimgrepadd`, their `l` forms, and `:grep` with 'grepprg' `internal`.
    pub(super) fn ex_vimgrep(
        &mut self,
        name: &str,
        forceit: bool,
        count: Option<i64>,
        arg: &str,
        cmdline: &str,
    ) {
        if !self.check_can_set_curbuf(forceit) {
            return;
        }
        let au_name = name;
        if self.qf_cmd_event(true, au_name, true) && self.aborting() {
            return;
        }
        let (qi, wp) = self.qf_cmd_get_or_alloc_stack(is_loclist_cmd(name));
        // `vgr_process_args`.
        let title = qf_cmdtitle(cmdline);
        let mut tomatch = count.unwrap_or(i64::from(i32::MAX));
        // Get the search pattern: either white-separated or enclosed in //
        let Some((spat, flags, rest)) = skip_vimgrep_pat(arg) else {
            self.error("E682: Invalid search pattern or delimiter");
            return;
        };
        // `vgr_init_regmatch`.
        let pat = if spat.is_empty() {
            match &self.last_search {
                Some(s) => s.pat.clone(),
                None => {
                    self.error("E35: No previous regular expression");
                    return;
                }
            }
        } else {
            spat.clone()
        };
        let fuzzy = flags.contains('f');
        let re = if fuzzy {
            None
        } else {
            // shortcut: the pattern is a Rust regex, as the other searches of rim, not Vim's syntax
            let full = format!(
                "{}{pat}",
                if self.buf.opts.ignorecase { "(?i)" } else { "" }
            );
            match regex::Regex::new(&full) {
                Ok(r) => Some(r),
                Err(_) => {
                    self.error(format!("E383: Invalid search string: {pat}"));
                    return;
                }
            }
        };
        let rest = skipwhite(rest);
        if rest.is_empty() {
            self.error("E683: File name missing or invalid pattern");
            return;
        }
        // Parse the list of arguments, wildcards have already been expanded.
        let mut words = Vec::new();
        let mut r = rest;
        while !r.is_empty() {
            let (w, n) = super::arglist::do_one_arg(r);
            words.push(w);
            r = n;
        }
        use super::script::expand::{EW_FILE, EW_NOTFOUND, EW_NOTWILD};
        let pats: Vec<&str> = words.iter().map(String::as_str).collect();
        let fnames = self
            .expand_wildcards(&pats, EW_FILE | EW_NOTFOUND | EW_NOTWILD)
            .unwrap_or_default();
        if fnames.is_empty() {
            self.error("E479: No match");
            return;
        }
        if !matches!(name, "grepadd" | "lgrepadd" | "vimgrepadd" | "lvimgrepadd")
            || self.qi(qi).stack_empty()
        {
            // make place for a new list
            self.qf_new_list(qi, Some(&title));
        }
        self.incr_quickfix_busy();
        // `vgr_process_files`.
        let mut save_qfid = self.qi(qi).cur().id;
        let mut first_match_buf = None;
        let mut seconds = 0;
        let ok = 'files: {
            for f in &fnames {
                if tomatch <= 0 {
                    break;
                }
                let fname = path_try_shorten_fname(f);
                // Display the file name every second or so, show the user we are working on it.
                let now = super::undo::now();
                if now > seconds {
                    seconds = now;
                    self.vgr_display_fname(&fname);
                }
                let existing = self.buflist_findname_exp(f);
                let loaded = existing.filter(|&b| self.buffer(b).is_some_and(|b| !b.unloaded));
                // Remember that a buffer with this name already exists.
                let duplicate_name = loaded.is_none() && existing.is_some();
                // The lines of a loaded buffer, else of the file loaded into a dummy buffer (`vgr_load_dummy_buf`).
                let (lines, dummy) = match loaded {
                    Some(b) => {
                        let t = self.buffer(b).expect("loaded").doc.text();
                        (
                            Some(
                                (0..t.line_count())
                                    .map(|l| t.line(l).into_owned())
                                    .collect::<Vec<_>>(),
                            ),
                            None,
                        )
                    }
                    None => {
                        let (id, lines) = self.vgr_load_dummy_buf(f, &fname);
                        (lines, Some(id))
                    }
                };
                // Check whether the quickfix list is still valid. When loading a buffer above, autocommands might have changed the quickfix list.
                // `vgr_qflist_valid`.
                if !self.qflist_valid(wp, save_qfid) {
                    if wp.is_some() {
                        // An autocmd has freed the location list
                        self.error(E_LL_CHANGED);
                        break 'files false;
                    }
                    // Quickfix list is not found, create a new one.
                    self.qf_new_list(qi, Some(&title));
                } else if !self.qf_restore_list(qi, save_qfid) {
                    break 'files false;
                }
                save_qfid = self.qi(qi).cur().id;
                let Some(lines) = lines else {
                    self.info(format!("Cannot open file \"{fname}\""));
                    continue;
                };
                // Try for a match in all lines of the buffer.  For ":1vimgrep" look for first match only.
                let fnum = match (loaded, dummy) {
                    (Some(b), _) => b,
                    (None, Some(d)) if !duplicate_name => d,
                    _ => 0,
                };
                let found = vgr_scan(
                    &lines,
                    re.as_ref(),
                    &spat,
                    flags.contains('g'),
                    tomatch,
                    &self.buf.opts.kw,
                );
                let found_match = !found.is_empty();
                let cur = self.qi(qi).curlist;
                for (lnum, end_lnum, col, end_col, text) in found {
                    let e = QfLine {
                        fnum,
                        text,
                        lnum,
                        end_lnum,
                        col,
                        end_col,
                        valid: true,
                        ..QfLine::default()
                    };
                    self.qf_add_entry(qi, cur, None, Some(&fname), e);
                    tomatch -= 1;
                }
                let Some(d) = dummy else { continue };
                if found_match && first_match_buf.is_none() {
                    first_match_buf = Some(d);
                }
                // `:hide` keeps the dummy buffer loaded, unless its 'bufhidden' unloads it.
                let bh = self
                    .buffer(d)
                    .map_or(String::new(), |b| b.opts.bufhidden.clone());
                let hide = self.scripts.cmod_hide
                    && !(bh.starts_with('u') || bh.starts_with('w') || bh.starts_with('d'));
                if duplicate_name {
                    // Never keep a dummy buffer if there is another buffer with the same name.
                    self.wipe_dummy_buffer(d);
                } else if !hide && !found_match {
                    // When no match was found we don't need to remember the buffer, wipe it out.
                    self.wipe_dummy_buffer(d);
                } else if !hide && (first_match_buf != Some(d) || flags.contains('j')) {
                    // If there was a match and it wasn't the first one or we won't jump there: only unload the buffer.
                    self.close_buffer_action(d, super::bufdel::BufAction::Unload);
                } else if self.buffer(d).is_some() {
                    // The buffer is still loaded, the Filetype autocommands need to be done now, in that buffer.
                    self.with_buffer(d, |e| {
                        let (ft, name) = (e.buf.opts.filetype.clone(), e.buf.path_name());
                        e.apply_autocmds(
                            super::script::auevents::EVENT_FILETYPE,
                            Some(&ft),
                            name.as_deref(),
                            true,
                            Some(d),
                        );
                    });
                }
            }
            true
        };
        if !ok {
            self.decr_quickfix_busy();
            return;
        }
        let cur = self.qi(qi).curlist;
        {
            let l = &mut self.qi_mut(qi).lists[cur];
            l.nonevalid = false;
            (l.ptr, l.index) = (0, 1);
        }
        self.qf_list_changed(qi, cur);
        self.qf_update_buffer(qi, None);
        // Remember the current quickfix list identifier, so that we can check for autocommands changing the current quickfix list.
        let save_qfid = self.qi(qi).cur().id;
        self.qf_cmd_event(false, au_name, true);
        // The QuickFixCmdPost autocmd may free the quickfix list. Check the list is still valid.
        if !self.qflist_valid(wp, save_qfid)
            || !self.qi_exists(qi)
            || !self.qf_restore_list(qi, save_qfid)
        {
            self.decr_quickfix_busy();
            return;
        }
        // Jump to first match.
        if !self.qi(qi).cur_empty() {
            if !flags.contains('j') {
                // `vgr_jump_to_match`.
                self.qf_jump(qi, Dir::None, 0, forceit);
            }
        } else {
            self.error(format!("E480: No match: {spat}"));
        }
        self.decr_quickfix_busy();
    }
}

/// `skip_grep_pat`: the length of the pattern and flags of `:vimgrep` at the start of `arg` (0 for a bad one).
pub(in crate::editor) fn skip_grep_pat(arg: &str) -> usize {
    if arg.is_empty() {
        return 0;
    }
    skip_vimgrep_pat(arg).map_or(0, |(_, _, rest)| arg.len() - rest.len())
}

/// `skip_vimgrep_pat`: the pattern (white-separated, or between two of a char that is not an identifier char), the flags `g`, `j`, `f`,
/// and what follows; none when the closing char is missing.
fn skip_vimgrep_pat(p: &str) -> Option<(String, String, &str)> {
    let first = p.chars().next()?;
    if first.is_alphanumeric() || first == '_' {
        // ":vimgrep pattern fname"
        let end = p.find([' ', '\t']).unwrap_or(p.len());
        let rest = if end < p.len() { &p[end + 1..] } else { "" };
        return Some((p[..end].to_string(), String::new(), rest));
    }
    // ":vimgrep /pattern/[g][j] fname"
    let body = &p[first.len_utf8()..];
    let end = super::script::cmdline::skip_regexp(body, 0, first as u8);
    if !first.is_ascii() || !body[end..].starts_with(first) {
        return None;
    }
    let spat = body[..end].to_string();
    let mut rest = &body[end + first.len_utf8()..];
    let n = rest
        .bytes()
        .take_while(|b| matches!(b, b'g' | b'j' | b'f'))
        .count();
    let flags = rest[..n].to_string();
    rest = &rest[n..];
    Some((spat, flags, rest))
}

/// `vgr_match_buflines`: the matches of a pattern in lines, as (line, end line, column, end column, text of the line), at most `tomatch`.
fn vgr_scan(
    lines: &[String],
    re: Option<&regex::Regex>,
    spat: &str,
    global: bool,
    tomatch: i64,
    kw: &super::wordclass::Chartab,
) -> Vec<(i64, i64, i64, i64, String)> {
    let mut out = Vec::new();
    let mut left = tomatch;
    for (k, line) in lines.iter().enumerate() {
        if left <= 0 {
            break;
        }
        let lnum = k as i64 + 1;
        match re {
            Some(re) => {
                let mut col = 0;
                while let Some(m) = re.find_at(line, col).filter(|_| col <= line.len()) {
                    out.push((
                        lnum,
                        lnum,
                        m.start() as i64 + 1,
                        m.end() as i64 + 1,
                        line.clone(),
                    ));
                    left -= 1;
                    if left == 0 || !global {
                        break;
                    }
                    col = m.end() + usize::from(col == m.end());
                    while col < line.len() && !line.is_char_boundary(col) {
                        col += 1;
                    }
                    if col > line.len() {
                        break;
                    }
                }
            }
            None => {
                // Fuzzy string match
                let mut col = 0;
                while col <= line.len() {
                    let Some(pos) =
                        super::script::fuzzy::fuzzy_match_positions(&line[col..], spat, kw)
                    else {
                        break;
                    };
                    out.push((lnum, 0, pos[0] as i64 + col as i64 + 1, 0, line.clone()));
                    left -= 1;
                    if left == 0 || !global {
                        break;
                    }
                    // `matches[pat_len - 1]`: the bytes of the pattern, at most `FUZZY_MATCH_MAX_LEN`.
                    let last = pos[spat.len().clamp(1, pos.len()) - 1] as usize;
                    col += last + 1;
                    while col < line.len() && !line.is_char_boundary(col) {
                        col += 1;
                    }
                }
            }
        }
    }
    out
}

// ---- getqflist(), setqflist() and their location list forms ---------------------------------------------------------------------------

const GL_TITLE: u32 = 0x1;
const GL_ITEMS: u32 = 0x2;
const GL_NR: u32 = 0x4;
const GL_WINID: u32 = 0x8;
const GL_CONTEXT: u32 = 0x10;
const GL_ID: u32 = 0x20;
const GL_IDX: u32 = 0x40;
const GL_SIZE: u32 = 0x80;
const GL_TICK: u32 = 0x100;
const GL_FILEWINID: u32 = 0x200;
const GL_QFBUFNR: u32 = 0x400;
const GL_QFTF: u32 = 0x800;
const GL_ALL: u32 = 0xfff;

fn s(v: &str) -> Value {
    Value::Str(v.into())
}

/// `qf_getprop_keys2flags`.
fn keys2flags(what: &super::script::value::DictData, loclist: bool) -> u32 {
    let mut flags = 0;
    if what.contains_key("all") {
        flags |= GL_ALL;
        if !loclist {
            // File window ID is applicable only to location list windows
            flags &= !GL_FILEWINID;
        }
    }
    for (k, f) in [
        ("title", GL_TITLE),
        ("nr", GL_NR),
        ("winid", GL_WINID),
        ("context", GL_CONTEXT),
        ("id", GL_ID),
        ("items", GL_ITEMS),
        ("idx", GL_IDX),
        ("size", GL_SIZE),
        ("changedtick", GL_TICK),
        ("qfbufnr", GL_QFBUFNR),
        ("quickfixtextfunc", GL_QFTF),
    ] {
        if what.contains_key(k) {
            flags |= f;
        }
    }
    if loclist && what.contains_key("filewinid") {
        flags |= GL_FILEWINID;
    }
    flags
}

impl Editor {
    /// `get_qfline_items`: an entry as a Dictionary.
    fn qfline_dict(&self, q: &QfLine) -> Value {
        // Handle entries with a non-existing buffer number.
        let bufnum = if q.fnum != 0 && self.buffer(q.fnum).is_none() {
            0
        } else {
            q.fnum
        };
        let mut d = DictMap::new();
        d.insert("bufnr".into(), int(bufnum as i64));
        d.insert("lnum".into(), int(i64::from(q.lnum as i32)));
        d.insert("end_lnum".into(), int(i64::from(q.end_lnum as i32)));
        d.insert("col".into(), int(i64::from(q.col as i32)));
        d.insert("end_col".into(), int(i64::from(q.end_col as i32)));
        d.insert("vcol".into(), int(i64::from(q.viscol)));
        d.insert("nr".into(), int(i64::from(q.nr as i32)));
        d.insert("module".into(), s(q.module.as_deref().unwrap_or("")));
        d.insert("pattern".into(), s(q.pattern.as_deref().unwrap_or("")));
        d.insert("text".into(), s(&q.text));
        d.insert(
            "type".into(),
            s(&if q.typ == 0 {
                String::new()
            } else {
                char::from(q.typ).to_string()
            }),
        );
        if let Some(u) = &q.user_data {
            d.insert("user_data".into(), u.clone());
        }
        d.insert("valid".into(), int(i64::from(q.valid)));
        Value::dict(d)
    }

    /// `get_errorlist`: the entries of list `idx` (the current one for none) of stack `qi`, or entry `eidx` only.
    fn get_errorlist(&self, qi: Option<usize>, idx: Option<usize>, eidx: i64) -> Vec<Value> {
        let Some(q) = qi.and_then(|q| self.qf.stacks.get(&q)) else {
            return Vec::new();
        };
        if eidx < 0 {
            return Vec::new();
        }
        let idx = idx.unwrap_or(q.curlist);
        let Some(l) = q.lists.get(idx) else {
            return Vec::new();
        };
        if eidx > 0 {
            return l
                .items
                .get(eidx as usize - 1)
                .map(|e| vec![self.qfline_dict(e)])
                .unwrap_or_default();
        }
        l.items.iter().map(|e| self.qfline_dict(e)).collect()
    }

    /// `qf_winid`: the window of the list, 0 for none.
    fn qf_winid(&self, qi: Option<usize>) -> i64 {
        qi.and_then(|q| self.qf_find_win(q)).map_or(0, |w| w as i64)
    }

    /// `qf_get_list_from_lines`: the entries `lines` make with 'errorformat' (or `efm`), no list changed.
    fn qf_get_list_from_lines(
        &mut self,
        what: &super::script::value::DictData,
        lines: &Value,
        ret: &mut DictMap,
    ) -> bool {
        // Only a List value is supported
        let Value::List(l) = lines else { return false };
        let mut efm = self.global_opts.errorformat.clone();
        // If errorformat is supplied then use it, otherwise use the 'efm' option setting
        if let Some(e) = what.get("efm") {
            let Value::Str(e) = e else { return false };
            efm = e.to_string();
        }
        let items: Vec<Value> = l.borrow().items.iter().map(|i| i.tv.clone()).collect();
        let qi = self.qf_alloc_stack(Qflt::Internal, 1);
        let mut out = Vec::new();
        if self.qf_init_ext(qi, 0, Src::List(items), Some(&efm), true, None, None) > 0 {
            out = self.get_errorlist(Some(qi), Some(0), 0);
        }
        self.qf.stacks.remove(&qi);
        ret.insert("items".into(), Value::list(out));
        true
    }

    /// `qf_getprop_qfidx`: the list `nr` or `id` of `what` names, the current one by default; none when there is no such list.
    fn qf_getprop_qfidx(
        &mut self,
        qi: usize,
        what: &super::script::value::DictData,
    ) -> Option<usize> {
        let q = self.qi(qi);
        let mut idx = Some(q.curlist);
        if let Some(v) = what.get("nr") {
            // Use the specified quickfix/location list
            idx = match v {
                // for zero use the current list
                Value::Int(0) => Some(q.curlist),
                Value::Int(n) => usize::try_from(n - 1).ok().filter(|&i| i < q.lists.len()),
                Value::Str(s) if &**s == "$" => Some(q.lists.len() - 1),
                _ => None,
            };
        }
        if let Some(v) = what.get("id") {
            // Look for a list with the specified id
            idx = match v {
                // For zero, use the current list or the list specified by 'nr'
                Value::Int(0) => idx,
                Value::Int(n) => q.id2nr(*n as u32),
                _ => None,
            };
        }
        idx
    }

    /// `qf_get_properties`: what `getqflist({what})` returns (`win` for `getloclist()`).
    fn qf_get_properties(
        &mut self,
        win: Option<usize>,
        what: &super::script::value::DictData,
    ) -> DictMap {
        let mut ret = DictMap::new();
        if let Some(lines) = what.get("lines") {
            let lines = lines.clone();
            self.qf_get_list_from_lines(what, &lines, &mut ret);
            return ret;
        }
        let qi = match win {
            None => Some(self.ql_info()),
            Some(w) => self.get_loc_list(w),
        };
        let flags = keys2flags(what, win.is_some());
        let idx = qi
            .filter(|&q| !self.qi(q).stack_empty())
            .and_then(|q| self.qf_getprop_qfidx(q, what));
        // List is not present or is empty
        let (Some(qi), Some(idx)) = (qi, idx) else {
            // `qf_getprop_defaults`.
            if flags & GL_TITLE != 0 {
                ret.insert("title".into(), s(""));
            }
            if flags & GL_ITEMS != 0 {
                ret.insert("items".into(), Value::list(Vec::new()));
            }
            if flags & GL_NR != 0 {
                ret.insert("nr".into(), int(0));
            }
            if flags & GL_WINID != 0 {
                ret.insert("winid".into(), int(self.qf_winid(qi)));
            }
            if flags & GL_CONTEXT != 0 {
                ret.insert("context".into(), s(""));
            }
            if flags & GL_ID != 0 {
                ret.insert("id".into(), int(0));
            }
            if flags & GL_IDX != 0 {
                ret.insert("idx".into(), int(0));
            }
            if flags & GL_SIZE != 0 {
                ret.insert("size".into(), int(0));
            }
            if flags & GL_TICK != 0 {
                ret.insert("changedtick".into(), int(0));
            }
            if win.is_some() && flags & GL_FILEWINID != 0 {
                ret.insert("filewinid".into(), int(0));
            }
            if flags & GL_QFBUFNR != 0 {
                ret.insert("qfbufnr".into(), int(self.qf_getprop_qfbufnr(qi)));
            }
            if flags & GL_QFTF != 0 {
                ret.insert("quickfixtextfunc".into(), s(""));
            }
            return ret;
        };
        let mut eidx = 0;
        // If an entry index is specified, use that
        if let Some(v) = what.get("idx") {
            let Value::Int(n) = v else { return ret };
            eidx = *n;
        }
        let l = self.qi(qi).lists[idx].clone();
        if flags & GL_TITLE != 0 {
            ret.insert("title".into(), s(l.title.as_deref().unwrap_or("")));
        }
        if flags & GL_NR != 0 {
            ret.insert("nr".into(), int(idx as i64 + 1));
        }
        if flags & GL_WINID != 0 {
            ret.insert("winid".into(), int(self.qf_winid(Some(qi))));
        }
        if flags & GL_ITEMS != 0 {
            ret.insert(
                "items".into(),
                Value::list(self.get_errorlist(Some(qi), Some(idx), eidx)),
            );
        }
        if flags & GL_CONTEXT != 0 {
            ret.insert("context".into(), l.ctx.clone().unwrap_or_else(|| s("")));
        }
        if flags & GL_ID != 0 {
            ret.insert("id".into(), int(i64::from(l.id)));
        }
        if flags & GL_IDX != 0 {
            // `qf_getprop_idx`: for empty lists, current index is set to 0
            let e = if eidx == 0 {
                if l.empty() { 0 } else { l.index as i64 }
            } else {
                eidx
            };
            ret.insert("idx".into(), int(e));
        }
        if flags & GL_SIZE != 0 {
            ret.insert("size".into(), int(l.items.len() as i64));
        }
        if flags & GL_TICK != 0 {
            ret.insert("changedtick".into(), int(l.changedtick));
        }
        if let Some(w) = win
            && flags & GL_FILEWINID != 0
        {
            // `qf_getprop_filewinid`.
            let id = if self.is_ll_window(w) {
                self.qf_find_win_with_loclist(qi).map_or(0, |x| x as i64)
            } else {
                0
            };
            ret.insert("filewinid".into(), int(id));
        }
        if flags & GL_QFBUFNR != 0 {
            ret.insert("qfbufnr".into(), int(self.qf_getprop_qfbufnr(Some(qi))));
        }
        if flags & GL_QFTF != 0 {
            ret.insert(
                "quickfixtextfunc".into(),
                l.qftf.clone().unwrap_or_else(|| s("")),
            );
        }
        ret
    }

    /// `qf_getprop_qfbufnr`.
    fn qf_getprop_qfbufnr(&self, qi: Option<usize>) -> i64 {
        qi.and_then(|q| self.qf.stacks.get(&q))
            .map(|q| q.bufnr)
            .filter(|&b| self.buffer(b).is_some())
            .map_or(0, |b| b as i64)
    }

    /// `get_qf_loc_list`.
    fn get_qf_loc_list(&mut self, is_qf: bool, win: Option<usize>, what: Option<&Value>) -> Value {
        match what {
            None => {
                let mut l = Vec::new();
                if is_qf {
                    let qi = self.ql_info();
                    l = self.get_errorlist(Some(qi), None, 0);
                } else if let Some(w) = win {
                    let qi = self.get_loc_list(w);
                    l = self.get_errorlist(qi, None, 0);
                }
                Value::list(l)
            }
            Some(what) => {
                let mut d = DictMap::new();
                if is_qf || win.is_some() {
                    match what {
                        Value::Dict(w) => {
                            let w = w.borrow().clone();
                            d = self.qf_get_properties(win, &w);
                        }
                        _ => self.error("E715: Dictionary required"),
                    }
                }
                Value::dict(d)
            }
        }
    }

    // ---- setting -----------------------------------------------------------------------------------------------------------------

    /// `qf_add_entry_from_dict`: an entry made of a Dictionary; whether it is valid.
    fn qf_add_entry_from_dict(
        &mut self,
        qi: usize,
        idx: usize,
        d: &super::script::value::DictData,
        first_entry: bool,
    ) -> bool {
        if first_entry {
            self.qf.did_bufnr_emsg = false;
        }
        let get_str = |e: &mut Editor, k: &str| d.get(k).map(|v| e.tv_str(v));
        let get_nr = |e: &mut Editor, k: &str| d.get(k).map_or(0, |v| e.nr(v));
        let filename = get_str(self, "filename");
        let module = get_str(self, "module");
        let mut bufnum = get_nr(self, "bufnr") as i32 as i64;
        let lnum = get_nr(self, "lnum") as i32 as i64;
        let end_lnum = get_nr(self, "end_lnum") as i32 as i64;
        let col = get_nr(self, "col") as i32 as i64;
        let end_col = get_nr(self, "end_col") as i32 as i64;
        let vcol = get_nr(self, "vcol") as i8 != 0;
        let nr = get_nr(self, "nr") as i32 as i64;
        let typ = d
            .get("type")
            .and_then(|v| self.str_chk(v))
            .and_then(|t| t.bytes().next())
            .unwrap_or(0);
        let pattern = get_str(self, "pattern");
        let text = get_str(self, "text").unwrap_or_default();
        let user_data = d.get("user_data").cloned();
        let mut valid = !((filename.is_none() && bufnum == 0) || (lnum == 0 && pattern.is_none()));
        // Mark entries with non-existing buffer number as not valid. Give the error message only once.
        if bufnum != 0 && (bufnum < 0 || self.buffer(bufnum as usize).is_none()) {
            if !self.qf.did_bufnr_emsg {
                self.qf.did_bufnr_emsg = true;
                self.error(format!("E92: Buffer {bufnum} not found"));
            }
            valid = false;
            bufnum = 0;
        }
        // If the 'valid' field is present it overrules the detected value.
        if let Some(v) = d.get("valid") {
            valid = self.nr(v) != 0;
        }
        let e = QfLine {
            fnum: bufnum as usize,
            module,
            text,
            lnum,
            end_lnum,
            col,
            end_col,
            viscol: vcol,
            pattern,
            nr,
            typ,
            user_data,
            valid,
            ..QfLine::default()
        };
        let fname = filename;
        self.qf_add_entry(qi, idx, None, fname.as_deref(), e);
        valid
    }

    /// `qf_add_entries`: the Dictionaries of `list` into list `idx` of `qi`: a new list (` `), added (`a`), in place of the entries (`r`),
    /// or in place with the entry nearest to the current one selected (`u`).
    fn qf_add_entries(
        &mut self,
        qi: usize,
        idx: usize,
        list: &[Value],
        title: &str,
        action: char,
    ) -> bool {
        let mut idx = idx;
        let mut old_last = None;
        let mut valid_entry = false;
        // If there's an entry selected in the quickfix list, remember its location (file, line, column), so we can select the nearest entry
        // in the updated quickfix list.
        let prev = self
            .qi(qi)
            .lists
            .get(idx)
            .and_then(|l| l.items.get(l.ptr))
            .map(|e| (e.fnum, e.lnum, e.col))
            .unwrap_or((0, 0, 0));
        let mut select_first_entry = false;
        let mut select_nearest_entry = false;
        if action == ' ' || idx == self.qi(qi).lists.len() {
            select_first_entry = true;
            // make place for a new list
            self.qf_new_list(qi, Some(title));
            idx = self.qi(qi).curlist;
        } else if action == 'a' {
            let l = &self.qi(qi).lists[idx];
            if l.empty() {
                // Appending to empty list, select first entry.
                select_first_entry = true;
            } else {
                // Adding to existing list, use last entry.
                old_last = Some(l.items.len() - 1);
            }
        } else if action == 'r' || action == 'u' {
            select_first_entry = action == 'r';
            select_nearest_entry = action == 'u';
            let l = &mut self.qi_mut(qi).lists[idx];
            l.free_items();
            l.title = Some(title.to_string());
        }
        let mut to_select: Option<usize> = None;
        for (k, v) in list.iter().enumerate() {
            // Skip non-dict items.
            let Value::Dict(d) = v else { continue };
            let d = d.borrow().clone();
            valid_entry |= self.qf_add_entry_from_dict(qi, idx, &d, k == 0);
            let l = &self.qi(qi).lists[idx];
            let entry = l.items.len() - 1;
            let closer = |o: usize| entry_is_closer_to_target(&l.items[entry], &l.items[o], prev);
            if (select_first_entry && to_select.is_none())
                || (select_nearest_entry && to_select.is_none_or(closer))
            {
                to_select = Some(entry);
            }
        }
        let l = &mut self.qi_mut(qi).lists[idx];
        // Check if any valid error entries are added to the list.
        if valid_entry {
            l.nonevalid = false;
        } else if l.index == 0 {
            l.nonevalid = true;
        }
        // Set the current error.
        if let Some(e) = to_select {
            (l.ptr, l.index) = (e, e + 1);
        }
        // Don't update the cursor in quickfix window when appending entries
        self.qf_update_buffer(qi, old_last);
        true
    }

    /// `qf_setprop_get_qfidx`: the list `nr` or `id` of `what` names; `newlist` is whether a list is to be made.
    fn qf_setprop_get_qfidx(
        &self,
        qi: usize,
        what: &super::script::value::DictData,
        action: char,
        newlist: &mut bool,
    ) -> Option<usize> {
        let q = self.qi(qi);
        // default is the current list
        let mut idx = q.curlist as i64;
        if let Some(v) = what.get("nr") {
            // Use the specified quickfix/location list
            match v {
                Value::Int(n) => {
                    // for zero use the current list
                    if *n != 0 {
                        idx = n - 1;
                    }
                    if (action == ' ' || action == 'a') && idx == q.lists.len() as i64 {
                        // When creating a new list, accept qf_idx pointing to the next non-available list and add the new list at the end of
                        // the stack.
                        *newlist = true;
                        idx = if q.stack_empty() {
                            0
                        } else {
                            q.lists.len() as i64 - 1
                        };
                    } else if idx < 0 || idx >= q.lists.len() as i64 {
                        return None;
                    } else if action != ' ' {
                        // use the specified list
                        *newlist = false;
                    }
                }
                Value::Str(s) if &**s == "$" => {
                    if !q.stack_empty() {
                        idx = q.lists.len() as i64 - 1;
                    } else if *newlist {
                        idx = 0;
                    } else {
                        return None;
                    }
                }
                _ => return None,
            }
        }
        if !*newlist && let Some(v) = what.get("id") {
            // Use the quickfix/location list with the specified id
            let Value::Int(n) = v else { return None };
            return q.id2nr(*n as u32);
        }
        Some(idx as usize)
    }

    /// `qf_set_properties`: what `setqflist([], action, {what})` sets.
    fn qf_set_properties(
        &mut self,
        qi: usize,
        what: &super::script::value::DictData,
        action: char,
        title: &str,
    ) -> bool {
        let mut newlist = action == ' ' || self.qi(qi).stack_empty();
        // List not found
        let Some(mut idx) = self.qf_setprop_get_qfidx(qi, what, action, &mut newlist) else {
            return false;
        };
        if newlist {
            self.qi_mut(qi).curlist = idx;
            self.qf_new_list(qi, Some(title));
            idx = self.qi(qi).curlist;
        }
        let mut retval = false;
        if let Some(v) = what.get("title") {
            // `qf_setprop_title`.
            retval = match v {
                Value::Str(t) => {
                    self.qi_mut(qi).lists[idx].title = Some(t.to_string());
                    if idx == self.qi(qi).curlist {
                        self.qf_update_win_titlevar(qi);
                    }
                    true
                }
                _ => false,
            };
        }
        if let Some(v) = what.get("items") {
            // `qf_setprop_items`.
            retval = match v {
                Value::List(l) => {
                    let items: Vec<Value> = l.borrow().items.iter().map(|i| i.tv.clone()).collect();
                    let title_save = self.qi(qi).lists[idx].title.clone().unwrap_or_default();
                    self.qf_add_entries(
                        qi,
                        idx,
                        &items,
                        &title_save,
                        if action == ' ' { 'a' } else { action },
                    )
                }
                _ => false,
            };
        }
        if let Some(v) = what.get("lines") {
            // `qf_setprop_items_from_lines`: use the user supplied errorformat settings (if present)
            retval = 'lines: {
                let mut efm = self.global_opts.errorformat.clone();
                if let Some(e) = what.get("efm") {
                    let Value::Str(e) = e else { break 'lines false };
                    efm = e.to_string();
                }
                // Only a List value is supported
                let Value::List(l) = v else {
                    break 'lines false;
                };
                if action == 'r' || action == 'u' {
                    self.qi_mut(qi).lists[idx].free_items();
                }
                let items: Vec<Value> = l.borrow().items.iter().map(|i| i.tv.clone()).collect();
                self.qf_init_ext(qi, idx, Src::List(items), Some(&efm), false, None, None) >= 0
            };
        }
        if let Some(v) = what.get("context") {
            self.qi_mut(qi).lists[idx].ctx = Some(v.clone());
            retval = true;
        }
        if let Some(v) = what.get("idx") {
            // `qf_setprop_curidx`: if the specified index is '$', then use the last entry
            retval = 'idx: {
                let count = self.qi(qi).lists[idx].items.len() as i64;
                let newidx = match v {
                    Value::Str(s) if &**s == "$" => count,
                    v => match self.nr_chk(v) {
                        Some(n) => i64::from(n as i32),
                        None => break 'idx false,
                    },
                };
                // sanity check
                if newidx < 1 {
                    break 'idx false;
                }
                let newidx = newidx.min(count);
                let l = self.qi(qi).lists[idx].clone();
                let old = l.index;
                // `get_nth_entry`.
                let Some((ptr, index)) = self.qf_get_entry(&l, newidx, Dir::None) else {
                    break 'idx false;
                };
                if l.items.is_empty() {
                    break 'idx false;
                }
                let c = &mut self.qi_mut(qi).lists[idx];
                (c.ptr, c.index) = (ptr, index);
                // If the current list is modified and it is displayed in the quickfix window, then Update it.
                if self.qi(qi).cur().id == l.id {
                    self.qf_win_pos_update(qi, old);
                }
                true
            };
        }
        if let Some(v) = what.get("quickfixtextfunc") {
            // `qf_setprop_qftf`.
            retval = if self.check_secure() {
                false
            } else {
                self.qi_mut(qi).lists[idx].qftf = callback_from_typval(v);
                true
            };
        }
        if newlist || retval {
            self.qf_list_changed(qi, idx);
        }
        if newlist {
            self.qf_update_buffer(qi, None);
        }
        retval
    }

    /// `qf_free_stack`: the whole stack goes; an open list window is emptied.
    fn qf_free_stack(&mut self, win: Option<usize>, qi: usize) {
        let qfwin = self.qf_find_win(qi);
        if qfwin.is_some() {
            // If the quickfix/location list window is open, then clear it
            let q = self.qi_mut(qi);
            if q.curlist < q.lists.len() {
                let c = q.curlist;
                q.lists[c].free();
            }
            self.qf_update_buffer(qi, None);
        }
        let mut wp = win;
        if let Some(w) = wp
            && self.is_ll_window(w)
        {
            // If in the location list window, then use the non-location list window with this location list (if present)
            if let Some(l) = self.qf_find_win_with_loclist(qi) {
                wp = Some(l);
            }
        }
        self.qf_free_all(wp);
        match wp {
            None => {
                // quickfix list
                let q = self.qi_mut(qi);
                q.curlist = 0;
                q.lists.clear();
            }
            Some(w) => {
                if let Some(qw) = qfwin {
                    // If the location list window is open, then create a new empty location list
                    let lhi = self.window_by_id(w).map_or(10, |x| x.opts.fold.lhistory) as usize;
                    let new_ll = self.qf_alloc_stack(Qflt::Location, lhi);
                    let b = self.window_by_id(qw).map_or(0, |x| x.buf);
                    self.qf_set_bufnr(new_ll, b);
                    // first free the list reference in the location list window
                    let r = self.window_mut_any(qw).and_then(|x| x.llist_ref.take());
                    self.ll_free_all(r);
                    if let Some(x) = self.window_mut_any(qw) {
                        x.llist_ref = Some(new_ll);
                    }
                    if w != qw {
                        self.win_set_loclist(w, new_ll);
                    }
                }
            }
        }
    }

    /// `set_errorlist`.
    fn set_errorlist(
        &mut self,
        win: Option<usize>,
        list: &[Value],
        action: char,
        title: &str,
        what: Option<&super::script::value::DictData>,
    ) -> bool {
        let qi = match win {
            Some(w) => self.ll_get_or_alloc_list(w),
            None => self.ql_info(),
        };
        if action == 'f' {
            // Free the entire quickfix or location list stack
            self.qf_free_stack(win, qi);
            return true;
        }
        // A dict argument cannot be specified with a non-empty list argument
        if !list.is_empty() && what.is_some() {
            self.error("E475: Invalid argument: cannot have both a list and a \"what\" argument");
            return false;
        }
        self.incr_quickfix_busy();
        let retval = match what {
            Some(w) => self.qf_set_properties(qi, w, action, title),
            None => {
                let cur = self.qi(qi).curlist;
                let r = self.qf_add_entries(qi, cur, list, title, action);
                if r {
                    let c = self.qi(qi).curlist;
                    self.qf_list_changed(qi, c);
                }
                r
            }
        };
        self.decr_quickfix_busy();
        retval
    }

    /// `set_qf_ll_list`: `setqflist()` and `setloclist()` (for `win`); 0 or -1.
    fn set_qf_ll_list(&mut self, win: Option<usize>, a: &[Value]) -> Value {
        let Some(Value::List(list)) = a.first() else {
            self.error("E714: List required");
            return int(-1);
        };
        if self.qf.setlist_recursive != 0 {
            self.error("E952: Autocommand caused recursive behavior");
            return int(-1);
        }
        let mut action = ' ';
        let mut title: Option<String> = None;
        let mut what = None;
        if let Some(act) = a.get(1) {
            let Value::Str(act) = act else {
                self.error("E928: String required");
                return int(-1);
            };
            match act.as_bytes() {
                [c @ (b'a' | b'r' | b'u' | b' ' | b'f')] => action = *c as char,
                _ => {
                    self.error(format!("E927: Invalid action: '{act}'"));
                    return int(-1);
                }
            }
            match a.get(2) {
                None => {}
                Some(Value::Str(t)) => title = Some(t.to_string()),
                Some(Value::Dict(d)) => what = Some(d.borrow().clone()),
                Some(_) => {
                    self.error("E715: Dictionary required");
                    return int(-1);
                }
            }
        }
        let title = title.unwrap_or_else(|| {
            (if win.is_some() {
                ":setloclist()"
            } else {
                ":setqflist()"
            })
            .to_string()
        });
        self.qf.setlist_recursive += 1;
        let l: Vec<Value> = list.borrow().items.iter().map(|i| i.tv.clone()).collect();
        let ok = self.set_errorlist(win, &l, action, &title, what.as_ref());
        self.qf.setlist_recursive -= 1;
        int(if ok { 0 } else { -1 })
    }
}

/// `callback_from_typval` of 'quickfixtextfunc': a Funcref, or a function name (none for an empty one or 0).
pub(super) fn callback_from_typval(v: &Value) -> Option<Value> {
    match v {
        Value::Func(_) | Value::Partial(_) => Some(v.clone()),
        Value::Str(s) if !s.is_empty() => Some(Value::Func(s.clone())),
        _ => None,
    }
}

/// `entry_is_closer_to_target`: whether `entry` is nearer than `other` to the file, line and column `target`.
fn entry_is_closer_to_target(entry: &QfLine, other: &QfLine, target: (usize, i64, i64)) -> bool {
    let (fnum, lnum, col) = target;
    // First, compare entries to target file.
    if fnum == 0 {
        // Without a target file, we can't know which is closer.
        return false;
    }
    let is_target = entry.fnum != 0 && entry.fnum == fnum;
    let other_is_target = other.fnum != 0 && other.fnum == fnum;
    if is_target != other_is_target {
        return is_target;
    }
    // Both entries are pointing at the exact same file. Now compare line numbers.
    if lnum == 0 {
        return false;
    }
    let dist = |x: i64, t: i64| {
        if x != 0 {
            (x - t).abs()
        } else {
            i64::from(i32::MAX)
        }
    };
    let (a, b) = (dist(entry.lnum, lnum), dist(other.lnum, lnum));
    if a != b {
        return a < b;
    }
    // Both entries are pointing at the exact same line number (or no line number at all). Now compare columns.
    if col == 0 {
        return false;
    }
    dist(entry.col, col) < dist(other.col, col)
}

/// `getqflist([{what}])`.
pub(super) fn f_getqflist(e: &mut Editor, a: &[Value]) -> Value {
    e.get_qf_loc_list(true, None, a.first())
}

/// `getloclist({nr} [, {what}])`.
pub(super) fn f_getloclist(e: &mut Editor, a: &[Value]) -> Value {
    let win = super::script::funcs::find_win_by_nr_or_id(e, &a[0]);
    e.get_qf_loc_list(false, win, a.get(1))
}

/// `setqflist({list} [, {action} [, {what}]])`.
pub(super) fn f_setqflist(e: &mut Editor, a: &[Value]) -> Value {
    e.set_qf_ll_list(None, a)
}

/// `setloclist({nr}, {list} [, {action} [, {what}]])`.
pub(super) fn f_setloclist(e: &mut Editor, a: &[Value]) -> Value {
    match super::script::funcs::find_win_by_nr_or_id(e, &a[0]) {
        Some(w) => e.set_qf_ll_list(Some(w), &a[1..]),
        None => int(-1),
    }
}

impl Editor {
    /// `did_set_xhistory` and `did_set_quickfixtextfunc`: what setting option `name` does to the stacks; false for a value that cannot be
    /// a function (`E474`).
    pub(super) fn qf_did_set(&mut self, name: &str) -> bool {
        match name {
            "chistory" => self.qf_resize_stack(self.global_opts.chistory as usize),
            "lhistory" => self.ll_resize_stack(self.win.id, self.win.opts.fold.lhistory as usize),
            "quickfixtextfunc" => {
                let v = self.global_opts.quickfixtextfunc.clone();
                match self.option_set_callback_value(&v) {
                    Ok((text, cb)) => {
                        (self.global_opts.quickfixtextfunc, self.qf.qftf_cb) = (text, cb)
                    }
                    Err(()) => return false,
                }
            }
            // `did_set_operatorfunc`.
            "operatorfunc" => {
                let v = self.global_opts.operatorfunc.clone();
                match self.option_set_callback_value(&v) {
                    Ok((text, cb)) => {
                        self.buf.opts.operatorfunc = text.clone();
                        (self.global_opts.operatorfunc, self.opfunc_cb) = (text, cb);
                    }
                    Err(()) => {
                        // The value stays the one of the Funcref in use (`opt_from_callback`).
                        self.global_opts.operatorfunc = match &self.opfunc_cb {
                            None => String::new(),
                            Some(Value::Func(n) | Value::Str(n)) => n.to_string(),
                            Some(v) => v.literal(),
                        };
                        self.buf.opts.operatorfunc = self.global_opts.operatorfunc.clone();
                        return false;
                    }
                }
            }
            _ => {}
        }
        true
    }
}

impl Editor {
    /// `msg_make`: a message for one argument of `:make`.
    pub(super) fn msg_make(&mut self, arg: &str) {
        let arg = skipwhite(arg);
        if arg.starts_with("coffee") {
            let rs: String = "Plon#dqg#vxjduB".bytes().map(|b| (b - 3) as char).collect();
            self.info_puts(format!("\n{rs}"));
        }
    }
}

impl Editor {
    /// What `.` and `$` are in the range of command `name` (`qf_get_cur_idx`/`qf_get_size`, or their valid forms).
    pub(super) fn qf_set_addr(&mut self, name: &str, t: super::script::range::AddrType) {
        let loclist = is_loclist_cmd(name);
        let fdo = matches!(name, "cfdo" | "lfdo");
        self.qf.addr = if t == super::script::range::AddrType::QuickfixValid {
            (
                self.qf_get_cur_valid_idx(loclist, fdo) as i64,
                self.qf_get_valid_size(loclist, fdo) as i64,
            )
        } else {
            (
                self.qf_get_cur_idx(loclist) as i64,
                self.qf_get_size(loclist) as i64,
            )
        };
    }
}

/// The commands of `quickfix.c` that `Editor::ex_qf_cmd` runs.
pub(in crate::editor) fn is_qf_cmd(name: &str) -> bool {
    matches!(
        name,
        "cc" | "ll"
            | "crewind"
            | "lrewind"
            | "cfirst"
            | "lfirst"
            | "clast"
            | "llast"
            | "cnext"
            | "lnext"
            | "cNext"
            | "lNext"
            | "cprevious"
            | "lprevious"
            | "cnfile"
            | "lnfile"
            | "cNfile"
            | "lNfile"
            | "cpfile"
            | "lpfile"
            | "cabove"
            | "labove"
            | "cbelow"
            | "lbelow"
            | "cbefore"
            | "lbefore"
            | "cafter"
            | "lafter"
            | "colder"
            | "lolder"
            | "cnewer"
            | "lnewer"
            | "chistory"
            | "lhistory"
            | "clist"
            | "llist"
            | "cwindow"
            | "lwindow"
            | "copen"
            | "lopen"
            | "cclose"
            | "lclose"
            | "cbottom"
            | "lbottom"
            | "make"
            | "lmake"
            | "grep"
            | "grepadd"
            | "lgrep"
            | "lgrepadd"
            | "cfile"
            | "cgetfile"
            | "caddfile"
            | "lfile"
            | "lgetfile"
            | "laddfile"
            | "cbuffer"
            | "cgetbuffer"
            | "caddbuffer"
            | "lbuffer"
            | "lgetbuffer"
            | "laddbuffer"
            | "cexpr"
            | "cgetexpr"
            | "caddexpr"
            | "lexpr"
            | "lgetexpr"
            | "laddexpr"
            | "vimgrep"
            | "vimgrepadd"
            | "lvimgrep"
            | "lvimgrepadd"
    )
}

impl Editor {
    /// The quickfix commands: `range` the two lines when one was given, `count` its last line; `cmdline` the command line (for titles).
    pub(super) fn ex_qf_cmd(
        &mut self,
        name: &str,
        forceit: bool,
        range: Option<(i64, i64)>,
        count: Option<i64>,
        arg: &str,
        cmdline: &str,
    ) {
        let ll = name.starts_with('l');
        match name {
            "cc" | "ll" | "crewind" | "lrewind" | "cfirst" | "lfirst" | "clast" | "llast" => {
                self.ex_cc(name, ll, forceit, range)
            }
            "cnext" | "lnext" | "cNext" | "lNext" | "cprevious" | "lprevious" | "cnfile"
            | "lnfile" | "cNfile" | "lNfile" | "cpfile" | "lpfile" => {
                self.ex_cnext(name, ll, forceit, count)
            }
            "cabove" | "labove" | "cbelow" | "lbelow" | "cbefore" | "lbefore" | "cafter"
            | "lafter" => self.ex_cbelow(name, count),
            "colder" | "lolder" | "cnewer" | "lnewer" => {
                self.qf_age(ll, name.contains("older"), count)
            }
            "chistory" | "lhistory" => self.qf_history(ll, count),
            "clist" | "llist" => self.qf_list(ll, forceit, arg),
            "cwindow" | "lwindow" => self.ex_cwindow(ll, count),
            "copen" | "lopen" => self.ex_copen(ll, count),
            "cclose" | "lclose" => self.ex_cclose(ll),
            "cbottom" | "lbottom" => self.ex_cbottom(ll),
            "make" | "lmake" | "grep" | "grepadd" | "lgrep" | "lgrepadd"
                if !self.grep_internal(name) =>
            {
                self.ex_make(name, forceit, arg)
            }
            "cfile" | "cgetfile" | "caddfile" | "lfile" | "lgetfile" | "laddfile" => {
                self.ex_cfile(name, forceit, arg, cmdline)
            }
            "cbuffer" | "cgetbuffer" | "caddbuffer" | "lbuffer" | "lgetbuffer" | "laddbuffer" => {
                self.ex_cbuffer(name, forceit, range, arg, cmdline)
            }
            "cexpr" | "cgetexpr" | "caddexpr" | "lexpr" | "lgetexpr" | "laddexpr" => {
                self.ex_cexpr(name, forceit, arg, cmdline)
            }
            _ => self.ex_vimgrep(name, forceit, count, arg, cmdline),
        }
    }
}

impl Editor {
    /// `set_errorlist(wp, list, action, title, NULL)` for the other modules (`:ltag`).
    pub(super) fn set_errorlist_pub(
        &mut self,
        win: Option<usize>,
        list: &[Value],
        action: char,
        title: &str,
    ) -> bool {
        self.set_errorlist(win, list, action, title, None)
    }
}

impl Editor {
    /// `vgr_load_dummy_buf` (`load_dummy_buffer`): file `f` read into a new buffer that is in no list, in the autocommand window, without
    /// `FileType` autocommands; its number and lines, none when it could not be read (`"name" [New]`, `"name" is a directory`: the buffer
    /// is wiped then).
    fn vgr_load_dummy_buf(&mut self, f: &str, fname: &str) -> (usize, Option<Vec<String>>) {
        let save_ei = self.au_event_disable(",Filetype");
        let id = self.buflist_add_path(super::fname(f));
        self.set_sfname(id, f);
        // `buflist_new(.., BLN_DUMMY)`: `buflist_setfpos` for no window, line 1.
        if let Some(b) = self.buffer_mut(id) {
            b.wininfo = vec![super::buffers::WinInfo {
                win: None,
                opts: None,
                lnum: 1,
                col: 0,
            }];
        }
        let path = std::path::PathBuf::from(f);
        let lines = self.with_buffer(id, |e| {
            // `ml_open`: the buffer is loaded, empty, before the file is read.
            if path.is_dir() {
                e.buf.load(piece_tree::Document::new(""), true, false);
                e.info(format!("\"{fname}\" is a directory"));
                return None;
            }
            if !path.exists() {
                e.buf.load(piece_tree::Document::new(""), true, false);
                e.info(format!("\"{fname}\" [New]"));
                e.buf.new_file = true;
                e.read_pre();
                return None;
            }
            if !e.read_pre() && e.buf.unloaded {
                let (doc, endofline, had_bytes) = super::read_doc(&path).ok()?;
                e.buf.load(doc, endofline, had_bytes);
                e.buf.read_stamp();
            }
            e.buf.modelines_pending = false;
            if let Some(name) = e.buf.path_name() {
                e.apply_autocmds(
                    super::script::auevents::EVENT_BUFREADPOST,
                    None,
                    Some(&name),
                    false,
                    Some(id),
                );
            }
            let t = e.buf.doc.text();
            Some(
                (0..t.line_count())
                    .map(|l| t.line(l).into_owned())
                    .collect::<Vec<_>>(),
            )
        });
        self.au_event_restore(save_ei);
        if lines.is_none() {
            self.wipe_dummy_buffer(id);
        }
        (id, lines)
    }

    /// `wipe_dummy_buffer`: the error, interrupt and exception state is put aside so that `aborting()` does not stop the wipe.
    fn wipe_dummy_buffer(&mut self, id: usize) {
        let cs = self.enter_cleanup();
        self.close_buffer_action(id, super::bufdel::BufAction::Wipe);
        self.leave_cleanup(cs);
    }

    /// `vgr_display_fname`: the name of the file `:vimgrep` searches, which the next message overwrites (`msg_col = 0`).
    fn vgr_display_fname(&mut self, fname: &str) {
        let p = self.msg_strtrunc(fname.to_string());
        self.capture_msg(&p, false);
        (self.msgs.redir_col, self.msgs.start_col) = (0, 0);
    }
}
