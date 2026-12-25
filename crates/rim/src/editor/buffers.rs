//! Buffers (`:e`, `:b`, `:ls`, `:bd`, `Ctrl+^`) and `:w` on a background thread.

use std::{
    cell::RefCell,
    collections::HashMap,
    fs, io, mem,
    path::{Path, PathBuf},
    sync::{
        Arc,
        atomic::{AtomicBool, AtomicU64, Ordering},
    },
    thread::{self, JoinHandle},
};

use piece_tree::{Document, LineEnding};

use super::{
    Editor, ex, filetype,
    graphemes::LineIndex,
    options::{Options, WinOpts},
    read_doc,
    undo::UndoTree,
};

/// The order of the turns of 'modified' over all the buffers (the order of Neovim's queue of deferred events).
static MODIFIED_TURN: AtomicU64 = AtomicU64::new(0);

/// Long lines whose cluster index a buffer keeps.
pub(super) const INDEXES: usize = 4;

/// `AdditionalData` of `shada.c`: unknown msgpack items of a ShaDa entry, kept across a read and a write.
#[derive(Clone, Debug, Default, PartialEq, Eq)]
pub(in crate::editor) struct AdditionalData {
    pub items: Vec<Vec<u8>>,
}

impl AdditionalData {
    pub fn len(&self) -> usize {
        self.items.len()
    }

    pub fn push(&mut self, item: Vec<u8>) {
        self.items.push(item);
    }
}

/// A mark: 0-based line and byte column, as `pos_T` (the column is not adjusted when text before it in the line changes).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) struct Mark {
    pub line: usize,
    pub col: usize,
    pub coladd: usize,
}

/// A global mark or jump whose file has no buffer yet (`xfmark_T` with `fnum == 0`).
#[derive(Clone)]
pub(in crate::editor) struct PendingMark {
    pub fname: String,
    pub mark: Mark,
    pub timestamp: i64,
    pub additional: AdditionalData,
}

/// One file being edited: its text and history, its marks and options.
/// What `U` swaps with a line: the text the line had before the latest run of changes made to it, and the column.
#[derive(Clone, Debug)]
pub struct ULine {
    /// 0-based line (`b_u_line_lnum` - 1).
    pub line: usize,
    pub text: String,
    pub col: usize,
}

/// Where `do_buffer_ext` starts looking (`DOBUF_CURRENT`, `DOBUF_FIRST`, `DOBUF_LAST`, `DOBUF_MOD`).
#[derive(Clone, Copy, PartialEq)]
pub(super) enum BufStart {
    Current,
    First,
    Last,
    Mod,
}

pub(super) struct Buffer {
    /// Number shown by `:ls` and taken by `:b N`, never reused.
    pub id: usize,
    /// `b_kmap_ga` and `KEYMAP_LOADED`: the `from` of the `:lmap`s `:loadkeymap` made.
    pub kmap_from: Vec<String>,
    pub kmap_loaded: bool,
    /// `KEYMAP_INIT` of `b_kmap_state`: the keymap is still to be loaded, at the first `enter_buffer`.
    pub kmap_init: bool,
    /// The value of 'keymap' that was set last without an error.
    pub kmap_name: String,
    /// `b_maphash`: the mappings made with `<buffer>`.
    pub maps: super::mapping::MapTable,
    /// The abbreviations made with `<buffer>`.
    pub abbrs: super::mapping::MapTable,
    /// `b_ucmds`: the user commands made with `-buffer`, sorted by name.
    pub ucmds: Vec<super::script::usercmd::Ucmd>,
    /// `b_localdir` and `b_prevdir`: the directory of `:bcd` and the one before it.
    pub localdir: Option<String>,
    pub prevdir: Option<String>,
    pub doc: Document,
    /// The file; none for a buffer made by `:enew` or started without one (`[No Name]`).
    pub path: Option<PathBuf>,
    /// When the buffer was last left, as a tick of `Editor::clock` (`wildmode=lastused`).
    pub used: u64,
    /// `b:changedtick`: counted where Neovim's `changed_common()`, `changed()` and `unchanged()` count (commands rim lacks are not).
    pub changedtick: u64,
    /// The lines the edits replaced, for the windows to see what scrolled (`redraw.rs`).
    pub redraw_log: super::redraw::ChangeLog,
    /// `BF_NEVERLOADED`: made by `badd` or `bufadd()` and not read yet.
    pub never_loaded: bool,
    /// `BF_NOTEDITED`: the name is not the one of the file read (after `:file name`).
    pub notedited: bool,
    /// `BF_NEW`: the file did not exist when the buffer was made.
    pub new_file: bool,
    /// `BF_NEW_W`: `W13` was given for the file that appeared.
    pub new_warned: bool,
    /// The file as it was read or written (`b_mtime`, `b_mtime_ns`, `b_orig_size`, `b_orig_mode`; `b_mtime_read` and
    /// `b_mtime_read_ns` of `check_mtime`): see `timestamp.rs`.
    pub stamp: super::timestamp::Stamp,
    /// `b_sfname`: the name as it was typed when the buffer got it (`./x`, `d/`, an absolute one); none: the full name under the
    /// current directory is shortened (`shorten_fnames`, after `:cd`).
    pub sfname: Option<String>,
    /// `b_did_warn`: `W10` was given for this readonly buffer.
    pub did_warn: bool,
    /// `b_last_used`: when the buffer was last used (seconds; 0 before it was).
    pub last_used: i64,
    /// `b_ml.ml_mfp == NULL`: the text is not in memory; it is read again when the buffer is entered.
    pub unloaded: bool,
    /// `b_did_filetype`: a `FileType` autocommand set the filetype, `:setfiletype` does nothing.
    pub did_filetype: bool,
    /// `b_au_did_filetype`: `FileType` autocommands ran while the file was read.
    pub au_did_filetype: bool,
    /// `b_locked`: the buffer is being closed (its autocommands run); it may not be deleted.
    pub locked: u32,
    /// Name shown instead of `[No Name]` (the command-line window's buffer).
    pub title: Option<&'static str>,
    /// Shown by `:ls` and reached by `:bn`/`:bp`; the command-line window's buffer is not.
    pub listed: bool,
    /// `b_changed` (`'modified'`): set by an edit, cleared by a write, `:e!` and `:set nomodified`; undo and redo
    /// put it back from the header's `UH_CHANGED` (`undo.rs`).
    pub modified: bool,
    /// `b_modified_was_set`: `:set modified` was the last word on the flag (a `prompt` buffer counts as changed only then).
    pub modified_was_set: bool,
    /// The turns of the flag `changed_internal()` and `unchanged()` made, each with its place among those of every buffer, for the
    /// `OptionSet modified` they queue (`aucmd_defer_modified`; `Editor::queue_modified_turns`).
    pub modified_turns: Vec<(u64, bool)>,
    /// The text was not read: `BufReadCmd` reads it (`read_pre`).
    pub read_cmd: bool,
    /// `b_ro_locked`: `FileChangedRO` runs, another buffer may not be edited (`E788`).
    pub ro_locked: u32,
    /// `b_last_changedtick` and `b_last_changedtick_i`: the tick `TextChanged` and `TextChangedI` last saw.
    pub last_changedtick: u64,
    pub last_changedtick_i: u64,
    /// `b_last_changedtick_pum`: the tick `TextChangedP` last saw.
    pub last_changedtick_pum: u64,
    /// `b_start_ffc` (`save_file_ff`): the line ending when the file was read or written; a different one is a change too
    /// (`file_ff_differs`).
    pub start_eol: LineEnding,
    /// `b_start_eol`: `'endofline'` at that time.
    pub start_endofline: bool,
    /// The file had no bytes, or there was none.
    pub empty_at_open: bool,
    /// `ml_chunksize`: the sizes of the lines are kept once a line was added or deleted or changed its length (`ml_updatechunk`); before
    /// that `line2byte()` has nothing to count with.
    pub chunks: bool,
    /// `a`–`z`, `'`, `[`, `<`... as Neovim keeps them: a line and a byte column, which can lie past the end of the text.
    pub marks: HashMap<char, Mark>,
    /// Timestamp and ShaDa additional data of the local marks (`" ^ . a`–`z`).
    pub mark_meta: HashMap<char, (i64, AdditionalData)>,
    /// Whether the ShaDa file's marks of this buffer were read (`b_marks_read`).
    pub marks_read: bool,
    /// `additional_data` of the buffer list entry.
    pub additional: AdditionalData,
    /// Timestamp and ShaDa additional data of the change list entries, parallel to `changes`.
    pub changes_meta: Vec<(i64, AdditionalData)>,
    /// Cluster indexes of recently used long lines, the most recent last (`Editor::with_index`).
    pub cols: RefCell<Vec<LineIndex>>,
    pub opts: Options,
    /// The parsed `'cinoptions'` (`b_ind_*`), cached for the values of `'cinoptions'`, `'shiftwidth'` and `'tabstop'` it came from.
    pub cino: Option<(String, usize, usize, super::indent::CIndent)>,
    /// Cursor byte offset when the buffer last left a window, where `:b` puts it back.
    pub last: usize,
    /// Change list (`g;`/`g,`): offsets of recent changes, oldest first, shifted by edits;
    /// `change_idx` is where the next `g;` goes back from (`changes.len()` after a new change).
    pub changes: Vec<Mark>,
    /// The signs placed in the buffer (extmarks of `sign.c`) and the last id of each group (`b_extmark_ns`).
    pub signs: Vec<super::sign::Sign>,
    pub sign_ids: std::collections::HashMap<Option<std::rc::Rc<str>>, u32>,
    /// The marks of `nvim_buf_set_extmark()` and the last id of each namespace (`b_marktree`, `b_extmark_ns`).
    pub extmarks: Vec<super::script::extmarkapi::Extmark>,
    pub ext_ids: std::collections::HashMap<u32, u32>,
    pub change_idx: usize,
    /// The line `U` brings back (`b_u_line_ptr`, `b_u_line_lnum`, `b_u_line_colnr`).
    pub u_line: Option<ULine>,
    /// `b_new_change`: an undo step began since the last entry was added to the change list.
    pub new_change: bool,
    /// `visualmode(1)` was called since Visual mode last ended.
    pub visual_mode_cleared: bool,
    /// Last Visual selection (`gv`): kind, anchor and cursor offsets, shifted by edits.
    pub last_visual: Option<(super::VKind, Mark, Mark)>,
    /// `b_visual_mode_eval`: what `visualmode()` says when a command made the area linewise (`v_visop`) after `last_visual` was kept.
    pub visual_eval: Option<super::VKind>,
    /// Syntax tree of the filetype's grammar (`Editor::sync_syntax`).
    pub syntax: Option<super::syntax::Syntax>,
    /// `b:` variables.
    pub vars: super::script::Vars,
    /// What each window last had of this buffer, most recent first (`b_wininfo`).
    pub wininfo: Vec<WinInfo>,
    /// `b_has_qf_entry`: `BUF_HAS_QF_ENTRY`, `BUF_HAS_LL_ENTRY`: an entry of a list is in the buffer.
    pub has_qf_entry: u8,
    /// The buffer of the window of the quickfix list (`qf_stack_get_bufnr()`): `[Quickfix List]`, not `[Location List]`.
    pub qf_stack_buf: bool,
    /// Read from a file whose modelines have not been looked at yet (`Editor::check_modelines`).
    pub modelines_pending: bool,
    /// The swap file of the buffer (`b_ml.ml_mfp`, `memline.c`).
    pub swap: super::swap::Swap,
    /// Undo headers (`b_u_*`).
    pub undo: UndoTree,
}

/// `WinInfo`: the window-local options a window had when it left the buffer. `win` is none once the window is gone.
pub struct WinInfo {
    pub win: Option<usize>,
    pub opts: Option<WinOpts>,
    /// `wi_mark`: the cursor line (1-based, 0 for a buffer entered but not left yet) and column the window had there.
    pub lnum: usize,
    pub col: usize,
}

impl Buffer {
    /// `b_ffname`: the full name of the file, when it has one.
    pub(in crate::editor) fn ffname(&self) -> Option<String> {
        self.path
            .as_ref()
            .map(|p| super::script::full_name(&p.display().to_string(), false))
    }

    pub fn new(id: usize, doc: Document, path: Option<PathBuf>, mut opts: Options) -> Self {
        opts.filetype = path
            .as_deref()
            .map_or("", |p| filetype::detect_text(p, doc.text()))
            .into();
        let modelines_pending = path.is_some();
        let mut read_marks = if path.is_some() && !doc.text().is_empty() {
            HashMap::from([
                (
                    '[',
                    Mark {
                        line: 0,
                        col: 0,
                        coladd: 0,
                    },
                ),
                (
                    ']',
                    Mark {
                        line: doc.text().line_count() - 1,
                        col: 0,
                        coladd: 0,
                    },
                ),
            ])
        } else {
            HashMap::new()
        };
        // `buflist_new` calls `clrallmarks`, which puts `'"` on the first line.
        read_marks.insert(
            '"',
            Mark {
                line: 0,
                col: 0,
                coladd: 0,
            },
        );
        let doc_empty = doc.text().is_empty();
        Self {
            id,
            kmap_from: Vec::new(),
            kmap_loaded: false,
            // `buf_copy_options`: a buffer made while 'keymap' has a global value loads it when it is entered (`KEYMAP_INIT`).
            kmap_init: !opts.keymap.is_empty(),
            kmap_name: String::new(),
            maps: Default::default(),
            abbrs: super::mapping::MapTable::flat(),
            ucmds: Vec::new(),
            localdir: None,
            prevdir: None,
            modified: false,
            modified_was_set: false,
            modified_turns: Vec::new(),
            read_cmd: false,
            ro_locked: 0,
            last_changedtick: 2,
            last_changedtick_i: 2,
            last_changedtick_pum: 2,
            start_eol: doc.eol(),
            start_endofline: opts.endofline,
            empty_at_open: doc.text().is_empty(),
            chunks: !doc.text().is_empty(),
            doc,
            path,
            listed: true,
            used: 0,
            title: None,
            // `readfile`: a file read is `'[` to `']`.
            marks: read_marks,
            mark_meta: HashMap::new(),
            marks_read: false,
            additional: AdditionalData::default(),
            changes_meta: Vec::new(),
            cols: RefCell::default(),
            opts,
            cino: None,
            last: 0,
            changes: Vec::new(),
            signs: Vec::new(),
            sign_ids: std::collections::HashMap::new(),
            extmarks: Vec::new(),
            ext_ids: std::collections::HashMap::new(),
            change_idx: 0,
            new_change: false,
            u_line: None,
            visual_mode_cleared: false,
            last_visual: None,
            visual_eval: None,
            syntax: None,
            vars: super::script::new_vars(),
            wininfo: Vec::new(),
            has_qf_entry: 0,
            qf_stack_buf: false,
            last_used: 0,
            did_warn: false,
            changedtick: 2,
            redraw_log: Default::default(),
            never_loaded: false,
            notedited: false,
            new_file: false,
            new_warned: false,
            stamp: Default::default(),
            sfname: None,
            unloaded: false,
            did_filetype: false,
            au_did_filetype: false,
            locked: 0,
            modelines_pending,
            swap: Default::default(),
            undo: UndoTree::new(doc_empty),
        }
    }

    /// `buflist_new`: the buffer is created for window `win`, which has no options for it yet.
    pub fn for_window(mut self, win: usize) -> Self {
        self.wininfo.push(WinInfo {
            win: Some(win),
            opts: None,
            lnum: 0,
            col: 0,
        });
        self
    }

    /// The buffer of the first window at the start: its window has been in it (`line 1`), where a buffer made by `buflist_new` later has not.
    pub fn first_in_window(mut self) -> Self {
        if let Some(w) = self.wininfo.first_mut() {
            w.lnum = 1;
        }
        self
    }

    /// `buf_freeall` + `buf_clear_file`: the text and the undo information go, the name, the marks and what each window had stay.
    pub fn unload(&mut self) {
        self.doc = Document::new("");
        // `buf_clear_file`: `unchanged()`.
        self.set_modified(false);
        self.start_eol = self.doc.eol();
        (self.opts.endofline, self.start_endofline) = (true, true);
        (self.empty_at_open, self.chunks) = (true, false);
        self.undo = UndoTree::new(true);
        (self.u_line, self.syntax, self.new_change) = (None, None, false);
        self.cols = RefCell::default();
        self.unloaded = true;
    }

    /// The buffer read from its file again (`open_buffer` of an unloaded buffer).
    pub fn load(&mut self, doc: Document, endofline: bool, had_bytes: bool) {
        self.install(doc, endofline, had_bytes);
        // A buffer that was never loaded counts the read once, one that was loaded before twice (`ml_open` and `unchanged()`).
        self.changedtick += if std::mem::take(&mut self.never_loaded) {
            1
        } else {
            2
        };
        self.read_ticks();
    }

    /// The text of a file read: what `load` sets but `b:changedtick`.
    pub fn install(&mut self, doc: Document, endofline: bool, had_bytes: bool) {
        self.start_eol = doc.eol();
        // A file of one line break has one empty line, not `ML_EMPTY`.
        self.undo = UndoTree::new(doc.text().is_empty() && !had_bytes);
        self.doc = doc;
        // `unchanged()` of `open_buffer` and `buf_reload`.
        self.set_modified(false);
        (self.opts.endofline, self.empty_at_open, self.chunks) = (endofline, !had_bytes, had_bytes);
        self.save_file_ff();
        self.modelines_pending = self.path.is_some();
        self.unloaded = false;
        // `readfile`: `'[` is the first line read and `']` the last.
        let last = self.doc.text().line_count().saturating_sub(1);
        self.marks.insert(
            '[',
            Mark {
                line: 0,
                col: 0,
                coladd: 0,
            },
        );
        self.marks.insert(
            ']',
            Mark {
                line: last,
                col: 0,
                coladd: 0,
            },
        );
    }

    /// `readfile`: a buffer just read has no `TextChanged` or `TextChangedI` to give.
    pub fn read_ticks(&mut self) {
        (self.last_changedtick, self.last_changedtick_i) = (self.changedtick, self.changedtick);
    }

    /// `ML_EMPTY`: the buffer has no lines (a write gives nothing for it). A file read into the buffer is not empty even when
    /// it holds a single line break; deleting the last line empties it, `ml_replace` (an edit that leaves one empty line) does not.
    pub fn ml_empty(&self) -> bool {
        self.doc.text().is_empty() && self.undo.empty
    }

    /// `save_file_ff`: the line ending and `'endofline'` as the file has them now.
    pub fn save_file_ff(&mut self) {
        (self.start_eol, self.start_endofline) = (self.doc.eol(), self.opts.endofline);
    }

    /// `file_ff_differs`: `'fileformat'` is not what it was when the file was read or written, or `'endofline'` is not and
    /// the last line break is written as it is (`'binary'`, `'nofixendofline'`). `'endoffile'`, `'bomb'` and `'fileencoding'`
    /// do not exist in rim.
    /// `b:changedtick` is an item of the buffer's own dictionary, read-only and fixed: the counter is copied into it before the
    /// dictionary is read.
    pub fn sync_tick(&self) {
        self.vars.borrow_mut().insert_fixed(
            "changedtick".into(),
            super::script::Value::Int(self.changedtick as i64),
            super::script::Lock::Fixed,
        );
    }

    pub fn ff_differs(&self) -> bool {
        // `file_ff_differs`: a buffer that was never loaded has no file format to differ from.
        !self.unloaded
            && (self.doc.eol() != self.start_eol
                || ((self.opts.binary || !self.opts.fixendofline)
                    && self.opts.endofline != self.start_endofline))
    }

    /// `changed_internal()` and `unchanged()`: the flag, and the turn for `OptionSet modified` when it turns.
    pub fn set_modified(&mut self, on: bool) {
        if self.modified != on {
            self.modified_turns
                .push((MODIFIED_TURN.fetch_add(1, Ordering::Relaxed), on));
        }
        self.modified = on;
    }

    /// `bufIsChanged`: a `nofile` or `nowrite` buffer is never changed, a `prompt` one only when it was said so.
    pub fn is_dirty(&self) -> bool {
        if self.opts.buftype.starts_with('p') {
            return self.modified_was_set;
        }
        !self.opts.bt_dontwrite() && (self.modified || self.ff_differs())
    }

    /// `buf_spname` for a buffer without a name: `[Scratch]` for the types whose name is no file name, `[Prompt]`, the lists of
    /// `quickfix`, else `[No Name]`.
    fn special_name(&self) -> String {
        match self.opts.buftype.as_bytes().first() {
            Some(b'q') if self.qf_stack_buf => "[Quickfix List]",
            Some(b'q') => "[Location List]",
            Some(b'p') => "[Prompt]",
            _ if self.opts.bt_nofilename() => "[Scratch]",
            _ => "[No Name]",
        }
        .into()
    }

    /// `b_fname`: the name of the file as typed (or shortened), none for a buffer without one.
    pub fn path_name(&self) -> Option<String> {
        self.path
            .as_ref()
            .map(|p| self.sfname.clone().unwrap_or_else(|| shorten_fname(p)))
    }

    /// The file name as shown to the user.
    pub fn name(&self) -> String {
        if self.opts.buftype.starts_with('q') {
            return self.special_name();
        }
        self.path_name()
            .unwrap_or_else(|| self.title.map_or_else(|| self.special_name(), String::from))
    }
}

/// A `:w` running on a thread: it writes a clone of the text (a snapshot) while editing goes on.
pub(super) struct Saving {
    buf: usize,
    path: PathBuf,
    /// `b_fname` as shown in the message.
    name: String,
    eol: LineEnding,
    /// Started under `:silent`: the outcome is not shown either (a redirection gets it).
    silent: bool,
    /// The file did not exist (`[New]`), the last line has no break (`[noeol]`), and the lines written.
    new: bool,
    noeol: bool,
    lines: usize,
    handle: JoinHandle<io::Result<u64>>,
    /// Set by the thread when the write is over, before it wakes the loop: `JoinHandle::is_finished` can still say no right after that.
    done: Arc<AtomicBool>,
    /// `Messages::seq` after the "writing" message: the write reports itself only if nothing else was shown since.
    seq: u64,
}

fn writing_msg(path: &Path) -> String {
    format!("\"{}\" writing...", path.display())
}

thread_local! {
    /// The current directory, asked of the system once: `getcwd` opens the directory on some systems (macOS), which a status line made at
    /// each frame paid for in every window.
    static CWD: std::cell::RefCell<Option<String>> = const { std::cell::RefCell::new(None) };
}

/// The current directory as `std::env::current_dir` says it, kept until `forget_cwd`.
pub(super) fn cwd() -> Option<String> {
    CWD.with(|c| {
        let mut c = c.borrow_mut();
        if c.is_none() {
            *c = std::env::current_dir()
                .ok()
                .map(|d| d.display().to_string());
        }
        c.clone()
    })
}

/// The directory of the process changed (`:cd`, an editor starting): it is asked again.
pub(super) fn forget_cwd() {
    CWD.with(|c| *c.borrow_mut() = None);
}

/// `shorten_fname`: a full name under the current directory shown without it; any other name as it is.
pub(super) fn shorten_fname(p: &Path) -> String {
    let full = p.display().to_string();
    if let Some(cwd) = cwd()
        && let Some(rest) = full
            .strip_prefix(&cwd)
            .filter(|r| r.starts_with('/') && cwd != "/")
    {
        return rest.trim_start_matches('/').to_string();
    }
    full
}

pub(super) fn same_file(a: &Path, b: &Path) -> bool {
    a == b || fs::canonicalize(a).is_ok_and(|a| fs::canonicalize(b).is_ok_and(|b| a == b))
}

impl Editor {
    pub(super) fn buffer(&self, id: usize) -> Option<&Buffer> {
        if self.buf.id == id {
            Some(&self.buf)
        } else {
            self.buffers.iter().find(|b| b.id == id)
        }
    }

    pub(super) fn buffer_mut(&mut self, id: usize) -> Option<&mut Buffer> {
        if self.buf.id == id {
            Some(&mut self.buf)
        } else {
            self.buffers.iter_mut().find(|b| b.id == id)
        }
    }

    /// Every buffer, by id.
    pub(super) fn all_buffers(&self) -> Vec<&Buffer> {
        let mut all: Vec<_> = self.buffers.iter().chain([&self.buf]).collect();
        all.sort_by_key(|b| b.id);
        all
    }

    /// A new empty buffer without a file, not shown yet; returns its id.
    pub(super) fn new_scratch(&mut self) -> usize {
        self.next_buf += 1;
        let opts = self.global_opts.clone();
        self.buffers.push(
            Buffer::new(self.next_buf, Document::new(""), None, opts).for_window(self.win.id),
        );
        self.next_buf
    }

    /// `buflist_new(name, NULL, 1, 0)`: an unlisted buffer for `name`, not shown; returns its number.
    pub(super) fn buflist_add(&mut self, name: &str) -> usize {
        self.buflist_add_path(PathBuf::from(name))
    }

    /// `buflist_add` for a name that is a path already.
    pub(super) fn buflist_add_path(&mut self, path: PathBuf) -> usize {
        self.next_buf += 1;
        let mut b = Buffer::new(
            self.next_buf,
            Document::new(""),
            Some(path),
            self.global_opts.clone(),
        )
        .for_window(self.win.id);
        (b.listed, b.unloaded, b.changedtick, b.never_loaded) = (false, true, 1, true);
        self.buffers.push(b);
        let id = self.next_buf;
        self.fmarks_check_names(id);
        id
    }

    /// Loads `text` into a new modified buffer without a file, not shown (`rim - -`).
    pub fn add_text(&mut self, text: &str) -> usize {
        let id = self.new_scratch();
        let b = self
            .buffers
            .iter_mut()
            .find(|b| b.id == id)
            .expect("just added");
        b.doc = Document::from_string(text.to_string());
        b.set_modified(true);
        id
    }

    /// The events of `readfile` for standard input, read into buffer `id` before the init file: `StdinReadPre`, `StdinReadPost`, with
    /// the buffer current while they run.
    // shortcut: the text is read before the init file, so `StdinReadPre` sees it already and the options of the init file do not
    // change how it is read, when reading moves after it.
    pub(super) fn read_stdin_events(&mut self, id: usize) {
        use super::script::auevents::{EVENT_STDINREADPOST, EVENT_STDINREADPRE};
        self.with_buffer(id, |e| {
            e.apply_autocmds_exarg(
                EVENT_STDINREADPRE,
                None,
                None,
                false,
                Some(id),
                (String::new(), false),
            );
            (e.win.line, e.win.col) = (0, 0);
            e.apply_autocmds(EVENT_STDINREADPOST, None, None, false, Some(id));
        });
    }

    /// `buf_hide`: a buffer that leaves its last window stays loaded ('hidden', or `:hide cmd`).
    pub(super) fn buf_hide(&self) -> bool {
        self.buf_hide_of(&self.buf)
    }

    /// `buf_hide(buf)`: 'bufhidden' decides first, then 'hidden' and `:hide`.
    pub(super) fn buf_hide_of(&self, b: &Buffer) -> bool {
        match b.opts.bufhidden.as_str() {
            "unload" | "wipe" | "delete" => false,
            "hide" => true,
            _ => self.buf.opts.hidden || self.scripts.cmod_hide,
        }
    }

    /// Whether a window shows buffer `id`.
    pub(super) fn shown_in_a_window(&self, id: usize) -> bool {
        self.win.buf == id || self.windows.iter().any(|w| w.buf == id)
    }

    /// The end of `close_buffer(win, buf, unload)` for a buffer a window left: with `unload`, one that no window shows is freed.
    pub(super) fn unload_if_unused(&mut self, id: usize, unload: bool) {
        if self.shown_in_a_window(id) {
            // Autocommands showed it again: it stays.
            if self.au.freed == Some(id) {
                self.au.freed = None;
            }
            return;
        }
        let action = self.leave_action(id, unload.then_some(super::bufdel::BufAction::Unload));
        self.au_win_leave(id, action.is_some());
        if let Some(a) = action {
            self.close_buffer_action(id, a);
        }
    }

    /// What `close_buffer` does to buffer `id` that leaves its last window: 'bufhidden' forces its end, else `action`.
    pub(super) fn leave_action(
        &self,
        id: usize,
        action: Option<super::bufdel::BufAction>,
    ) -> Option<super::bufdel::BufAction> {
        match self.buffer(id).map(|b| b.opts.bufhidden.as_str()) {
            Some("delete") => Some(super::bufdel::BufAction::Del),
            Some("wipe") => Some(super::bufdel::BufAction::Wipe),
            Some("unload") => Some(super::bufdel::BufAction::Unload),
            _ => action,
        }
    }

    /// `open_buffer` of the buffer just entered when it was unloaded: its file is read again.
    /// The name of the current buffer as `filemess` shows it (home as `~`).
    fn buf_short_name(&self) -> String {
        super::short_name(&self.buf.name(), &std::env::var("HOME").unwrap_or_default())
    }

    /// `b_sfname` of buffer `id`: the name as typed.
    pub(super) fn set_sfname(&mut self, id: usize, typed: &str) {
        if let Some(b) = self.buffer_mut(id) {
            b.sfname = Some(typed.to_string());
        }
    }

    /// `:file`, `:file name`, `:0file`: `ex_file` and `rename_buffer`.
    pub(super) fn ex_file(
        &mut self,
        bang: bool,
        addr_count: u32,
        line2: i64,
        arg: &str,
    ) -> Result<(), String> {
        if addr_count > 0 && (!arg.is_empty() || line2 > 0 || addr_count > 1) {
            // `emsg`, not `errormsg`: `DOCMD_VERBOSE` does not add the command line.
            self.error("E474: Invalid argument");
            return Ok(());
        }
        if (!arg.is_empty() || addr_count == 1) && !self.rename_buffer_au(arg)? {
            return Ok(());
        }
        // The name goes on the message line, unless 'shortmess' has `F` and a name was given.
        if arg.is_empty() || !self.buf.opts.shortmess('F') {
            if bang {
                // `dont_truncate`: `msg_start()` and `msg_scroll`, the message is whole.
                let text = self.file_info_whole();
                self.capture_msg("", false);
                self.info_whole(text);
            } else {
                let text = self.file_info();
                self.info(text);
            }
        }
        Ok(())
    }

    /// `rename_buffer` with its autocommands: `BufFilePre`, the new name, `BufFilePost`. False when autocommands went to another
    /// buffer or aborted.
    fn rename_buffer_au(&mut self, arg: &str) -> Result<bool, String> {
        use super::script::auevents::{EVENT_BUFFILEPOST, EVENT_BUFFILEPRE};
        let id = self.buf.id;
        self.au_buf(EVENT_BUFFILEPRE, id);
        // Autocommands went to another buffer: the name is not changed now.
        if self.buf.id != id || self.aborting() {
            return Ok(false);
        }
        self.rename_buffer(arg)?;
        self.au_buf(EVENT_BUFFILEPOST, self.buf.id);
        // `setfname`: `check_arg_idx(curwin)`.
        self.check_arg_idx();
        Ok(true)
    }

    /// `nvim_buf_set_name` of the current buffer (errors are dropped, as `pcall` does).
    pub(super) fn buf_set_name(&mut self, name: &str) {
        let _ = self.rename_buffer_au(name);
    }

    /// `rename_buffer`: the current buffer gets the name `new` (none: no name); the old name goes to an unlisted buffer that is
    /// the alternate file now.
    fn rename_buffer(&mut self, new: &str) -> Result<(), String> {
        let (old_path, old_name) = (self.buf.path.clone(), self.buf.name());
        if new.is_empty() {
            (self.buf.path, self.buf.sfname) = (None, None);
        } else {
            let path = super::fname(new);
            // `setfname`: a name another buffer has: refused when it is loaded or in a window, else that buffer goes.
            let other = self
                .all_buffers()
                .iter()
                .find(|b| {
                    b.id != self.buf.id && b.path.as_deref().is_some_and(|p| same_file(p, &path))
                })
                .map(|b| b.id);
            if let Some(o) = other {
                if self.buffer(o).is_some_and(|b| !b.unloaded) || self.shown_in_a_window(o) {
                    return Err("E95: Buffer with this name already exists".into());
                }
                self.close_buffer_action(o, super::bufdel::BufAction::Wipe);
            }
            self.buf.path = Some(path);
            self.buf.sfname = Some(new.to_string());
        }
        let renamed = self.buf.id;
        self.fmarks_check_names(renamed);
        self.buf.notedited = true;
        // `setfname`: `ml_timestamp`, the time of the file of the new name.
        let id = self.buf.id;
        if self.swap_enabled {
            self.swap_setname(id);
        }
        self.ml_timestamp(id);
        if let Some(old) = old_path.filter(|_| !old_name.is_empty()) {
            // `buflist_new(.., lnum, 0)`: the buffer of that name (this one, when the name did not change) and the line the
            // cursor is on for this window.
            let lnum = self.win.line + 1;
            let found = self
                .all_buffers()
                .iter()
                .find(|b| b.path.as_deref().is_some_and(|p| same_file(p, &old)))
                .map(|b| b.id);
            let id = found.unwrap_or_else(|| {
                let id = self.buflist_add_path(old);
                self.set_sfname(id, &old_name);
                self.au_buf_new(id, false);
                id
            });
            let win = self.win.id;
            if let Some(w) = self
                .buffer_mut(id)
                .and_then(|b| b.wininfo.iter_mut().find(|w| w.win == Some(win)))
            {
                w.lnum = lnum;
            }
            self.win.alt = Some(id);
        }
        Ok(())
    }

    /// `:badd [+lnum] file`, `:balt`: `do_ecmd` with `ECMD_ADDBUF`/`ECMD_ALTBUF` lists the file without editing it; `balt`
    /// also makes it the alternate file.
    pub(super) fn ex_badd(&mut self, alt: bool, arg: &str) -> Result<(), String> {
        let (cmd, file) = super::script::cmdline::getargcmd(arg);
        let file = file.trim_end_matches([' ', '\t']);
        if file.is_empty() {
            return Ok(());
        }
        let path = super::fname(file);
        // `atol(command)`: the line the buffer starts at; none gives 0, and a command that is not a number 1.
        let lnum = cmd.map(|c| {
            let n: i64 = c.bytes().take_while(u8::is_ascii_digit).fold(0i64, |a, d| {
                a.saturating_mul(10).saturating_add(i64::from(d - b'0'))
            });
            n.max(1) as usize
        });
        let found = self
            .all_buffers()
            .iter()
            .find(|b| b.path.as_deref().is_some_and(|p| same_file(p, &path)))
            .map(|b| b.id);
        let id = match found {
            Some(id) => {
                self.list_buffer(id);
                id
            }
            None => {
                let id = self.buflist_add_path(path);
                self.set_sfname(id, file);
                if let Some(b) = self.buffer_mut(id) {
                    b.listed = true;
                }
                self.au_buf_new(id, true);
                id
            }
        };
        if let Some(b) = self.buffers.iter_mut().find(|b| b.id == id) {
            b.listed = true;
            if let Some(l) = lnum
                && let Some(w) = b.wininfo.first_mut()
            {
                w.lnum = l;
            }
        }
        if alt {
            self.win.alt = Some(id);
        }
        Ok(())
    }

    /// `readfile`'s `filemess(.., "is a directory")` for the buffer just read.
    pub(super) fn dir_message(&mut self) {
        // `if (!silent)`: 'shortmess' `F` (the default) keeps it quiet. `filemess` writes to the screen: a redirection does not get it.
        if !self.buf.opts.shortmess('F') && self.buf.path.as_deref().is_some_and(|p| p.is_dir()) {
            let name = self.buf_short_name();
            self.show_echo(format!("\"{name}\" is a directory"));
        }
    }

    /// `readfile` of a file that does not exist: `[New]`, or `[New DIRECTORY]` when its directory is not there either (`filemess`, which
    /// a redirection does not get).
    pub(super) fn new_file_message(&mut self) {
        let (Some(path), Some(name)) = (self.buf.path.clone(), self.buf.path_name()) else {
            return;
        };
        if self.buf.opts.shortmess('F') || path.exists() {
            return;
        }
        let dir_exists = path
            .parent()
            .is_none_or(|d| d.as_os_str().is_empty() || d.exists());
        self.show_echo(format!(
            "\"{name}\" {}",
            if dir_exists {
                "[New]"
            } else {
                "[New DIRECTORY]"
            }
        ));
    }

    /// The file messages of `readfile` for a file that was read (`filemess` first, then the name with the flags and the count
    /// replacing it): none with 'shortmess' `F`.
    // shortcut: no `[fifo]`, `[CR missing]`, `[long lines split]`, `[converted]`, `[ILLEGAL BYTE in line N]` and the other flags, and 'fileformats'
    // is not an option (the format is the one `LineEnding::detect` finds), when more of `readfile` gets ported
    pub(super) fn read_file_messages(
        &mut self,
        path: &std::path::Path,
        endofline: bool,
        had_bytes: bool,
    ) {
        if self.buf.opts.shortmess('F') {
            return;
        }
        let Some(name) = self.buf.path_name() else {
            return;
        };
        let bytes = std::fs::metadata(path).map_or(0, |m| m.len());
        let lines = if had_bytes {
            self.buf.doc.text().line_count()
        } else {
            0
        };
        self.filemess_busy(&name, format!("\"{name}\""), true);
        let mut text = format!("\"{name}\" ");
        let mut c = false;
        if self.buf.opts.readonly || self.scripts.view_cmd {
            text.push_str(if self.buf.opts.shortmess('r') {
                "[RO]"
            } else {
                "[readonly]"
            });
            c = true;
        }
        if !endofline && had_bytes {
            text.push_str("[noeol]");
            c = true;
        }
        // `msg_add_fileformat`
        match self.buf.doc.eol() {
            piece_tree::LineEnding::CrLf => text.push_str("[dos]"),
            piece_tree::LineEnding::Cr => text.push_str("[mac]"),
            piece_tree::LineEnding::Lf => {}
        }
        c |= self.buf.doc.eol() != piece_tree::LineEnding::Lf;
        let sp = if c { " " } else { "" };
        if self.buf.opts.shortmess('l') {
            text.push_str(&format!("{sp}{lines}L, {bytes}B"));
        } else {
            let plural = |n: u64, w: &str| format!("{n} {w}{}", if n == 1 { "" } else { "s" });
            text.push_str(&format!(
                "{sp}{}, {}",
                plural(lines as u64, "line"),
                plural(bytes, "byte")
            ));
        }
        if self.scripts.msg_silent == 0 {
            self.capture_msg("\r", true);
            // `readfile`: `msg_scroll = false`, the message overwrites the file message.
            self.msgs.overwrite_row();
        }
        self.info(text);
    }

    pub(super) fn load_current(&mut self) {
        if !self.buf.unloaded {
            return;
        }
        let nofileread = self.buf.opts.bt_nofileread();
        // `readfile`: `BufReadCmd` reads the file instead (`read_pre`).
        let read_cmd = self
            .buf
            .path_name()
            .is_some_and(|f| self.bufreadcmd_wanted(&f, Some(self.buf.id)));
        if read_cmd {
            self.buf.load(Document::new(""), true, false);
            self.buf.read_cmd = true;
            return;
        }
        match self.buf.path.clone().map(|p| {
            if nofileread {
                Ok((Document::new(""), true, false))
            } else {
                read_doc(&p)
            }
        }) {
            Some(Ok((doc, endofline, had_bytes))) => {
                self.buf.load(doc, endofline, had_bytes);
                if !nofileread {
                    self.buf.read_stamp();
                }
                // `readfile` with `BF_CHECK_RO`: a file this process may not write makes the buffer 'readonly'.
                if !nofileread
                    && self
                        .buf
                        .path
                        .as_deref()
                        .is_some_and(|p| p.is_file() && super::script::sysfuncs::file_readonly(p))
                {
                    self.buf.opts.readonly = true;
                }
                if !nofileread && let Some(p) = self.buf.path.clone().filter(|p| p.is_file()) {
                    let eol = self.buf.opts.endofline;
                    self.read_file_messages(&p, eol, had_bytes);
                }
                self.dir_message();
                if !nofileread {
                    self.new_file_message();
                }
            }
            Some(Err(_)) => {
                self.buf.load(Document::new(""), true, false);
                self.denied_message();
                self.au.read_failed = true;
            }
            None => self.buf.load(Document::new(""), true, false),
        }
        self.check_marks_read();
        if self.swap_enabled {
            if self.scripts.cmod_noswapfile {
                self.buf.opts.swapfile = false;
            }
            let id = self.buf.id;
            let newfile = self.buf.new_file;
            self.swap_init_memline(id, !self.buf.empty_at_open);
            self.swap_init_buffer(id);
            // The ATTENTION prompt asks when the command that enters the buffer set `swap_exists_action` (`goto_buffer`, `do_ecmd`).
            self.swap_check_need_swap(id, newfile);
            // `readfile` reads nothing after "Quit": `handle_swap_exists` of the caller unloads the buffer.
            if self.swap_state.exists_action == super::swap::SEA_QUIT {
                self.buf.load(Document::new(""), true, false);
                self.au.read = false;
            }
        }
    }

    /// `readfile` when the file cannot be opened: `[Permission Denied]`, and the buffer is 'readonly' (`w!` is needed).
    pub(super) fn denied_message(&mut self) {
        self.buf.opts.readonly = true;
        // (`filemess` gives nothing under `:silent`, a redirection does not get it either.)
        if self.scripts.msg_silent != 0 {
            return;
        }
        let name = self.buf_short_name();
        // `filemess`: with `O` in 'shortmess' the message overwrites the line a message left (`msg_scroll` off: `\r`).
        let cr = if self.msgs.redir_col != 0
            && self.buf.opts.shortmess('O')
            && self.scripts.listdo_overwrite == 0
        {
            "\r"
        } else {
            ""
        };
        self.info(format!("{cr}\"{name}\" [Permission Denied]"));
    }

    /// `b_nwindows` of the current buffer: the current window and the others that show it.
    pub(super) fn buf_nwindows(&self) -> usize {
        1 + self.windows.iter().filter(|w| w.buf == self.buf.id).count()
    }

    /// `curbuf_reusable`: a file takes the buffer over when it has no name, no text, no change and one window.
    pub(super) fn curbuf_reusable(&self) -> bool {
        self.buf.path.is_none()
            && self.buf.title.is_none()
            && self.buf_nwindows() <= 1
            && self.buf.doc.text().is_empty()
            && !self.buf.is_dirty()
    }

    /// `buflist_new(.., BLN_CURBUF)` for a buffer that stays reusable: the same number, nothing else kept.
    fn reuse_curbuf(&mut self, doc: Document, path: Option<PathBuf>) {
        if self.swap_enabled {
            self.swap_before_reuse_curbuf();
        }
        // `do_ecmd` makes the buffer the alternate one first and gives the old alternate back when the buffer is reused;
        // with none before, the buffer is its own alternate.
        self.win.alt = self.win.alt.or(Some(self.buf.id));
        let tick = self.buf.changedtick;
        self.buf =
            Buffer::new(self.buf.id, doc, path, self.global_opts.clone()).for_window(self.win.id);
        // `buf_freeall` and `readfile` of the reused buffer count twice.
        self.buf.changedtick = tick + 2;
        self.buf.read_ticks();
        // The buffer stays in its window: `do_ecmd` does not read the window options again (`get_winopts` is for a buffer that was
        // not the current one).
        self.win.reset_view();
        (self.win.line, self.win.col) = (0, 0);
        // `do_ecmd` ends with the buffer used now.
        self.buf.last_used = super::undo::now();
        // `do_ecmd`: the keymap a global 'keymap' asks for.
        if std::mem::take(&mut self.buf.kmap_init) {
            let _ = self.keymap_init();
        }
    }

    /// `:enew`: an empty buffer without a file in the current window (the current one when it is `curbuf_reusable`). `hide`:
    /// `ECMD_HIDE`, the buffer left is not unloaded.
    pub(super) fn enew(&mut self, bang: bool, hide: bool, split: bool) -> Result<(), String> {
        // `do_exedit`: `setpcmark()` before `do_ecmd`.
        self.set_jump();
        if self.curbuf_reusable() {
            // `buflist_new(.., BLN_CURBUF)`: the buffer is freed and made again, with its number.
            let id = self.buf.id;
            self.free_events(id, true, true);
            self.reuse_curbuf(Document::new(""), None);
            // `do_ecmd` of another file: the context mark goes to line 1.
            self.win.pcmark = Mark {
                line: 0,
                col: 0,
                coladd: 0,
            };
            self.au_buf_new(id, true);
            self.enter_events();
            return Ok(());
        }
        if self.ecmd_check_changed(true, hide, bang) {
            return Err(String::new());
        }
        let prev = self.buf.id;
        let id = self.new_scratch();
        self.au_buf_new(id, true);
        self.switch_buffer_as(
            id,
            !split,
            (!hide).then_some(super::bufdel::BufAction::Unload),
        );
        if self.buf.id == id {
            self.win.pcmark = Mark {
                line: 0,
                col: 0,
                coladd: 0,
            };
        }
        self.unload_if_unused(prev, !hide);
        self.enter_events();
        Ok(())
    }

    /// Shows buffer `id` in the current window, its cursor where it was left.
    pub(super) fn switch_buffer(&mut self, id: usize, unload: bool) {
        self.switch_buffer_as(id, true, unload.then_some(super::bufdel::BufAction::Unload));
    }

    /// `switch_buffer`; without `leave` the window does not remember what it had in the buffer it leaves (`do_ecmd` with no
    /// `oldwin`, after a split). `action`: what the caller does to the buffer left when no window shows it (`close_buffer`); its
    /// events run here, while it is still current, and the caller frees it after.
    pub(super) fn switch_buffer_as(
        &mut self,
        id: usize,
        leave: bool,
        action: Option<super::bufdel::BufAction>,
    ) {
        if id == self.buf.id {
            return;
        }
        let prev = self.buf.id;
        self.au_buf(super::script::auevents::EVENT_BUFLEAVE, prev);
        // Autocommands may have gone to the buffer, or wiped it.
        if id == self.buf.id || self.buffer(id).is_none() {
            return;
        }
        // `close_buffer` of the buffer left, still current: `set_last_cursor` first, when the window leaves it (after a split
        // `do_ecmd` has no `oldwin` and `close_buffer` no window).
        if leave {
            let here = self.mark_at(self.offset());
            self.buf.marks.insert('"', here);
        }
        // `close_buffer` (9.2.0581): a window leaving a quickfix buffer loses 'winfixheight'.
        if self.buf.opts.buftype == "quickfix" {
            self.win.opts.winfixheight = false;
        }
        if self.buf_nwindows() == 1 {
            self.buf_win_leave(prev, action);
            // `set_curbuf`: the buffer is entered unless the autocommands deleted it, entered it already or aborted.
            if id == self.buf.id || self.buffer(id).is_none() || self.aborting() {
                return;
            }
        } else if self.aborting() {
            // `set_curbuf`: an error turned into an exception (`aborting()`) enters no buffer.
            return;
        }
        let i = self
            .buffers
            .iter()
            .position(|b| b.id == id)
            .expect("switch to a known buffer");
        self.buf.last = self.offset();
        self.clock += 1;
        self.buf.used = self.clock;
        mem::swap(&mut self.buf, &mut self.buffers[i]);
        // `enter_buffer`.
        self.buf.last_used = super::undo::now();
        self.buf.did_filetype = false;
        self.au.read = self.buf.unloaded && self.buf.path.is_some();
        self.load_current();
        self.win.alt = Some(self.buffers[i].id);
        self.win.buf = id;
        // `close_buffer` of the buffer left and `get_winopts` of the one entered.
        if leave {
            self.save_winopts(
                self.buffers[i].id,
                self.win.id,
                self.win.opts.clone(),
                (self.win.line + 1, self.win.col),
            );
        }
        // 'winfixheight' and 'winfixwidth' belong to the window, not to the buffer it shows.
        let fixed = (
            self.win.opts.winfixheight,
            self.win.opts.winfixwidth,
            self.win.opts.previewwindow,
            self.win.opts.winfixbuf,
        );
        // 'scroll' is the window's own (`w_p_scr` is not in `winopt_T`): it stays.
        let scroll = self.win.opts.scroll;
        self.win.opts = self.get_winopts(self.win.id, id);
        self.win.opts.scroll = scroll;
        if self.win.config.minimal {
            self.win_set_minimal_style(self.win.id);
        }
        (
            self.win.opts.winfixheight,
            self.win.opts.winfixwidth,
            self.win.opts.previewwindow,
            self.win.opts.winfixbuf,
        ) = fixed;
        // `get_winopts` ends with `didset_window_options(curwin, false)`: the bar of the window follows the 'winbar' it got.
        self.sync_winbar_no_room(self.win.id);
        self.sync_float_status(self.win.id);
        // `get_winopts`: `clearFolding`, 'foldlevel' set to 'foldlevelstart' when that is not negative, and the folds are worked out
        // later (`enter_buffer`: `foldUpdateAll`).
        self.win.fold = super::fold::FoldState::default();
        if self.global_opts.foldlevelstart >= 0 {
            self.win.opts.fold.level = self.global_opts.foldlevelstart;
        }
        self.fold_update_all();
        if self.win.opts.diff {
            self.diff_buf_add(self.buf.id);
        }
        self.win.reset_view();
        // `do_ecmd`: `w_scbind_pos` is the top line `update_topline` gives, which rim works out when it is needed.
        self.win.scbind_pos = super::bind::SCBIND_AT_TOP;
        (self.win.line, self.win.col) =
            self.pos_of(self.buf.doc.text().floor_char_boundary(self.buf.last));
        // `buflist_getfpos`: on line 1 in the indent, the line the window (else the first one) last had in the buffer.
        if self.win.line == 0 && self.inindent() {
            let win = self.win.id;
            if let Some(&WinInfo { lnum, col, .. }) = self
                .buf
                .wininfo
                .iter()
                .find(|w| w.win == Some(win))
                .or(self.buf.wininfo.first())
                .filter(|w| w.lnum > 0)
            {
                self.win.line = (lnum - 1).min(self.line_count() - 1);
                self.win.col = if self.global_opts.startofline { 0 } else { col };
                self.win.want_set = true;
            }
        }
        self.clamp_normal();
        self.check_modelines();
        // `enter_buffer`: `check_arg_idx(curwin)`; `get_winopts` ends with `check_signcolumn`.
        self.check_arg_idx();
        self.check_signcolumn();
    }

    /// `buflist_setfpos` with `copy_options`: window `win` leaves buffer `buf` and its options are kept for it.
    /// `buflist_setfpos(buf, win, lnum, col, true)`: the window leaves the buffer with its options and cursor.
    pub(super) fn save_winopts(
        &mut self,
        buf: usize,
        win: usize,
        opts: WinOpts,
        (lnum, col): (usize, usize),
    ) {
        let Some(b) = self.buffer_mut(buf) else {
            return;
        };
        let mut wip = match b.wininfo.iter().position(|w| w.win == Some(win)) {
            Some(i) => b.wininfo.remove(i),
            // A new entry has line 1 even when the window gives 0.
            None => WinInfo {
                win: Some(win),
                opts: None,
                lnum: 1,
                col: 0,
            },
        };
        // A new entry sets its line even when it is 0.
        if lnum != 0 {
            (wip.lnum, wip.col) = (lnum, col);
        }
        wip.opts = Some(opts);
        b.wininfo.insert(0, wip);
    }

    /// The window `id`, wherever it is parked.
    pub(super) fn window_by_id(&self, id: usize) -> Option<&super::windows::Window> {
        if self.win.id == id {
            Some(&self.win)
        } else {
            self.windows.iter().find(|w| w.id == id)
        }
    }

    /// `get_winopts`: the window-local options window `win` gets for `buf`, which it enters: those it had there last
    /// time or, if it never was in it, those of the window that has it now or had it last, else its own global ones.
    pub(super) fn get_winopts(&self, win: usize, buf: usize) -> WinOpts {
        let all = self
            .window_by_id(win)
            .map(|w| w.all_opts.clone())
            .unwrap_or_default();
        let Some(b) = self.buffer(buf) else {
            return all;
        };
        let shows = |w: Option<usize>| {
            w.and_then(|w| self.window_by_id(w))
                .is_some_and(|w| w.buf == buf)
        };
        // `find_wininfo`: this window's entry with options, else the first one with options or whose window shows the buffer.
        let wip = b
            .wininfo
            .iter()
            .find(|w| w.win == Some(win) && w.opts.is_some())
            .or_else(|| b.wininfo.iter().find(|w| w.opts.is_some() || shows(w.win)));
        // A window of `style` `minimal` gives no options.
        let minimal = |w: Option<usize>| {
            w.and_then(|w| self.window_by_id(w))
                .is_some_and(|w| w.config.minimal)
        };
        match wip {
            Some(w) if w.win != Some(win) && shows(w.win) && !minimal(w.win) => self
                .window_by_id(w.win.expect("shows a window"))
                .map(|w| w.opts.clone())
                .unwrap_or(all),
            Some(WinInfo {
                opts: Some(o),
                win: w,
                ..
            }) if w.is_none() || *w == Some(win) || !minimal(*w) => o.clone(),
            _ => all,
        }
    }

    /// `win_free`: no buffer remembers window `id` any more; of the entries without a window only the first is kept.
    pub(super) fn free_window(&mut self, id: usize) {
        for b in self.buffers.iter_mut().chain([&mut self.buf]) {
            let pos_wip = b.wininfo.iter().rposition(|w| w.win == Some(id));
            let pos_null = b.wininfo.iter().rposition(|w| w.win.is_none());
            if let Some(p) = pos_wip {
                b.wininfo[p].win = None;
                if let Some(n) = pos_null {
                    b.wininfo.remove(n.max(p));
                }
            }
        }
    }

    /// The modelines of the current buffer, once, when a file is first shown (Neovim reads a file when it enters it).
    pub(super) fn check_modelines(&mut self) {
        if std::mem::take(&mut self.buf.modelines_pending) {
            self.do_modelines();
        }
    }

    /// `:e file`: switches to the buffer of `file`, or loads it into a new one. `reload`: the command
    /// reads the file again when the buffer already holds it (Neovim's `:e`; `:sp`/`:vs` only switch).
    pub(super) fn edit_file(&mut self, file: &str, bang: bool, reload: bool) -> Result<(), String> {
        self.edit_file_ex(file, bang, reload, reload)
    }

    /// `edit_file`; `leave`: the window remembers its place in the buffer it leaves (`do_ecmd` with an `oldwin`).
    pub(super) fn edit_file_ex(
        &mut self,
        file: &str,
        bang: bool,
        reload: bool,
        leave: bool,
    ) -> Result<(), String> {
        // `do_exedit`: `setpcmark()` before `do_ecmd`.
        self.set_jump();
        let r = self.edit_file_inner(file, bang, reload, leave);
        if r.is_ok() {
            self.ecmd_diff();
            // `do_ecmd`: `check_arg_idx(curwin)`.
            self.check_arg_idx();
            // `do_ecmd` ends with the buffer used now.
            self.buf.last_used = super::undo::now();
        }
        r
    }

    /// `do_ecmd`: tell the diff stuff that this buffer is new and/or needs updating. Also needed when re-editing the same buffer,
    /// because unloading will have removed it as a diff buffer.
    fn ecmd_diff(&mut self) {
        if self.win.opts.diff {
            self.diff_buf_add(self.buf.id);
            self.diff_invalidate(self.buf.id);
        }
    }

    /// `do_ecmd` of `:all`: no `setpcmark` (that is `do_exedit`'s).
    pub(super) fn edit_file_noj(&mut self, file: &str) -> Result<(), String> {
        let r = self.edit_file_inner(file, false, false, true);
        if r.is_ok() {
            self.ecmd_diff();
            self.check_arg_idx();
            self.buf.last_used = super::undo::now();
        }
        r
    }

    fn edit_file_inner(
        &mut self,
        file: &str,
        bang: bool,
        reload: bool,
        leave: bool,
    ) -> Result<(), String> {
        let path = super::fname(file);
        // `expand_filename` expands wildcards for `:e`/`:sp`: a `~user` there is no user for leaves
        // nothing to open, and Neovim says `E79` after a bare newline, with a plain message (no error,
        // the line goes on).
        if path
            .to_str()
            .and_then(|s| s.strip_prefix('~'))
            .is_some_and(|rest| !rest.is_empty() && !rest.starts_with('/'))
        {
            // `msg_putchar('\n')`, `msg(...)`, `msg_start()`: a line before and after in a redirection.
            self.capture_msg("", false);
            self.info("E79: Cannot expand wildcards");
            self.capture_msg("", false);
            return Ok(());
        }
        // `do_ecmd`: the buffer left is unloaded when it is not hidden (`ECMD_HIDE`), and refuses to go when it is changed.
        let (hide, prev) = (self.buf_hide() || self.ecmd_hide, self.buf.id);
        let found = self
            .all_buffers()
            .iter()
            .find(|b| b.path.as_deref().is_some_and(|p| same_file(p, &path)))
            .map(|b| b.id);
        if found != Some(prev) && self.ecmd_check_changed(true, hide, bang) {
            // `setaltfname`: the file the command wanted becomes the alternate one, in a buffer made for it when it has none.
            let alt = found.unwrap_or_else(|| {
                let id = self.buflist_add_path(path);
                self.set_sfname(id, file);
                self.au_buf_new(id, false);
                id
            });
            self.win.alt = Some(alt);
            return Err(String::new());
        }
        if let Some(id) = found {
            if reload && id == self.buf.id {
                if self.ecmd_check_changed(false, hide, bang) {
                    return Err(String::new());
                }
                self.reload();
                // `do_ecmd`: `set_buflisted(true)` for the buffer edited.
                self.list_buffer(id);
                return Ok(());
            }
            // The current buffer was made over for this file: it is read now.
            if id == prev && self.buf.unloaded {
                // `do_ecmd`: `swap_exists_action = SEA_DIALOG` while the file is read, `handle_swap_exists` after.
                self.swap_state.exists_action = super::swap::SEA_DIALOG;
                self.load_current();
                let quit = self.swap_state.exists_action == super::swap::SEA_QUIT;
                self.handle_swap_exists(Some(prev));
                if quit {
                    return Err(String::new());
                }
                self.win.reset_view();
                (self.win.line, self.win.col) = (0, 0);
                return Ok(());
            }
            // `ECMD_OLDBUF` on the file of the buffer ("re-edit same file, nothing changes"): `curwin_init` puts the cursor on the first
            // line, `beginline(BL_WHITE | BL_FIX)` on its first non-blank.
            if id == prev {
                self.list_buffer(id);
                self.win.reset_view();
                self.first_line(0);
                self.oldbuf_message();
                return Ok(());
            }
            // `buflist_new(.., BLN_LISTED)` of a buffer that exists lists it.
            self.list_buffer(id);
            let loaded = self.buffer(id).is_some_and(|b| !b.unloaded);
            if loaded {
                // `do_ecmd` of an existing memfile: `buf_check_timestamp`; autocommands that made the buffer invalid or changed the
                // current buffer end it.
                self.buf_check_timestamp(id);
                if self.buffer(id).is_none() || self.buf.id != prev {
                    return Err(String::new());
                }
            }
            // `do_ecmd` of a buffer that is not loaded: `swap_exists_action = SEA_DIALOG` while it is read.
            if !loaded {
                self.swap_state.exists_action = super::swap::SEA_DIALOG;
            }
            self.switch_buffer_as(
                id,
                leave,
                (!hide).then_some(super::bufdel::BufAction::Unload),
            );
            // `do_ecmd`: `curwin->w_pcmark` goes back to line 1, column 0 on another file.
            if self.buf.id == id {
                self.win.pcmark = Mark {
                    line: 0,
                    col: 0,
                    coladd: 0,
                };
            }
            // `do_ecmd`: autocommands, or an error or exception before them, abort: `goto theend` (FAIL).
            if self.buf.id != id && self.aborting() {
                self.swap_state.exists_action = super::swap::SEA_NONE;
                return Err(String::new());
            }
            self.unload_if_unused(prev, !hide);
            self.enter_events_nocwd();
            if !loaded {
                let quit = self.swap_state.exists_action == super::swap::SEA_QUIT;
                self.handle_swap_exists(Some(prev));
                if quit {
                    return Err(String::new());
                }
            }
            // `do_ecmd` of a buffer that is loaded already: `msg_start()` before the file info (`'shortmess'` `F` has it off).
            if loaded {
                self.oldbuf_message();
            }
            // `do_ecmd`: to the directory of the new current buffer after the file message.
            self.update_cwd(false);
            return Ok(());
        }
        // `readfile`: `BufReadCmd` reads the file instead.
        let read_cmd = self.bufreadcmd_wanted(file, None);
        let (doc, endofline, had_bytes, denied) = match if read_cmd {
            Ok((Document::new(""), true, false))
        } else {
            read_doc(&path)
        } {
            Ok((d, e, h)) => (d, e, h, false),
            Err(_) => (Document::new(""), true, false, true),
        };
        let path_exists = path.exists();
        // (`readfile` with `BF_CHECK_RO`: a file this process may not write makes the buffer 'readonly'.)
        let file_ro = !read_cmd
            && !denied
            && path_exists
            && !path.is_dir()
            && super::script::sysfuncs::file_readonly(&path);
        if self.curbuf_reusable() {
            // `buflist_new(.., BLN_CURBUF)`: the buffer is freed and made again, with its number.
            let id = self.buf.id;
            self.free_events(id, true, true);
            self.reuse_curbuf(doc, Some(path));
            self.buf.sfname = Some(file.to_string());
            self.fmarks_check_names(id);
            self.au_buf_new(id, true);
        } else {
            self.next_buf += 1;
            let mut b = Buffer::new(self.next_buf, doc, Some(path), self.global_opts.clone())
                .for_window(self.win.id);
            b.sfname = Some(file.to_string());
            self.buffers.push(b);
            let id = self.next_buf;
            self.fmarks_check_names(id);
            self.au_buf_new(id, true);
            if self.buffer(id).is_some() {
                self.switch_buffer_as(
                    id,
                    leave,
                    (!hide).then_some(super::bufdel::BufAction::Unload),
                );
                if self.buf.id == id {
                    self.win.pcmark = Mark {
                        line: 0,
                        col: 0,
                        coladd: 0,
                    };
                }
            }
            if self.buf.id != id && self.aborting() {
                return Err(String::new());
            }
            self.unload_if_unused(prev, !hide);
        }
        (
            self.buf.opts.endofline,
            self.buf.empty_at_open,
            self.buf.chunks,
        ) = (endofline, !had_bytes, had_bytes);
        self.buf.undo.empty = self.buf.doc.text().is_empty() && !had_bytes;
        self.buf.save_file_ff();
        if denied {
            self.denied_message();
        }
        if !read_cmd {
            self.buf.read_stamp();
        }
        self.check_marks_read();
        self.buf.new_file = !denied && !path_exists;
        self.buf.read_cmd = read_cmd;
        if let Some(l) = self.au.left {
            self.au_win_leave(l, false);
        }
        if denied && !read_cmd {
            // `readfile` fails before `BufReadPre`; `open_buffer` gives `BufEnter` and returns: no modelines, no `BufWinEnter`.
            if std::mem::take(&mut self.buf.kmap_init) {
                let _ = self.keymap_init();
            }
            let id = self.buf.id;
            self.au_buf(super::script::auevents::EVENT_BUFENTER, id);
            return Ok(());
        }
        if file_ro {
            self.buf.opts.readonly = true;
        }
        if !read_cmd
            && !denied
            && path_exists
            && let Some(p) = self.buf.path.clone().filter(|p| p.is_file())
        {
            let eol = self.buf.opts.endofline;
            self.read_file_messages(&p, eol, had_bytes);
        }
        if !read_cmd && !denied && !path_exists {
            self.new_file_message();
        }
        if self.swap_enabled {
            if self.scripts.cmod_noswapfile {
                self.buf.opts.swapfile = false;
            }
            let id = self.buf.id;
            let newfile = self.buf.new_file;
            self.swap_init_memline(id, had_bytes);
            self.swap_init_buffer(id);
            // `do_ecmd`: `swap_exists_action = SEA_DIALOG` while the file is read.
            self.swap_state.exists_action = super::swap::SEA_DIALOG;
            self.swap_check_need_swap(id, newfile);
            // `readfile` does not read the file after "Quit" at the ATTENTION prompt: `open_buffer` gives `BufEnter` and fails, and
            // `do_ecmd` fails after `handle_swap_exists`.
            if self.swap_state.exists_action == super::swap::SEA_QUIT {
                self.au_buf(super::script::auevents::EVENT_BUFENTER, id);
                self.handle_swap_exists(Some(prev));
                return Err(String::new());
            }
        }
        if self.read_pre() {
            self.enter_after_read();
            self.handle_swap_exists(Some(prev));
            self.update_cwd(false);
            return Ok(());
        }
        self.dir_message();
        self.check_modelines();
        self.read_post();
        self.enter_after_read();
        self.handle_swap_exists(Some(prev));
        // `do_ecmd`: `update_cwd(kCdCauseBuffer)` at the end.
        self.update_cwd(false);
        Ok(())
    }

    /// Loads `path` into a new buffer without showing it (`rim a b`); a file already loaded is skipped. Returns its buffer.
    pub fn open_more(&mut self, path: PathBuf) -> io::Result<usize> {
        if let Some(id) = self
            .all_buffers()
            .iter()
            .find(|b| b.path.as_deref().is_some_and(|p| same_file(p, &path)))
            .map(|b| b.id)
        {
            return Ok(id);
        }
        // The buffer is not loaded until it is entered, as Neovim's arguments are; a file that cannot be read is reported then.
        self.next_buf += 1;
        // `shorten_fnames(false)` at the start only shortens an absolute name: a relative one stays as typed.
        let typed = (!path.is_absolute()).then(|| path.display().to_string());
        let mut b = Buffer::new(
            self.next_buf,
            Document::new(""),
            Some(path),
            self.global_opts.clone(),
        )
        .for_window(self.win.id);
        b.sfname = typed;
        b.unload();
        self.arglist.push(super::arglist::ArgEntry {
            fname: b.name(),
            fnum: b.id,
        });
        let id = b.id;
        self.buffers.push(b);
        self.fmarks_check_names(id);
        Ok(id)
    }

    /// `do_buffer_ext(DOBUF_GOTO / DOBUF_SPLIT, ..)`: go to a buffer, `start` says where the search begins and `count` how
    /// far it goes. Errors are given here (`emsg`); false after one.
    pub(super) fn do_buffer_goto(
        &mut self,
        split: bool,
        start: BufStart,
        forward: bool,
        count: i64,
        forceit: bool,
    ) -> bool {
        let ids: Vec<usize> = self.all_buffers().iter().map(|b| b.id).collect();
        let listed = |e: &Editor, id: usize| e.buffer(id).is_some_and(|b| b.listed);
        let next = |id: usize, fwd: bool| {
            let i = ids
                .iter()
                .position(|&x| x == id)
                .expect("a buffer in the list");
            if fwd {
                ids[(i + 1) % ids.len()]
            } else {
                ids[(i + ids.len() - 1) % ids.len()]
            }
        };
        let cur = self.buf.id;
        let mut buf = Some(match start {
            BufStart::First => ids[0],
            BufStart::Last => ids[ids.len() - 1],
            BufStart::Current | BufStart::Mod => cur,
        });
        if start == BufStart::Mod {
            // The next modified buffer.
            let mut b = cur;
            for _ in 0..count.max(0) {
                loop {
                    b = next(b, true);
                    if b == cur || self.buffer(b).is_some_and(Buffer::is_dirty) {
                        break;
                    }
                }
            }
            if !self.buffer(b).is_some_and(Buffer::is_dirty) {
                self.error("E84: No modified buffer found");
                return false;
            }
            buf = Some(b);
        } else if start == BufStart::First && count != 0 {
            // The buffer with that number.
            buf = ids.iter().copied().find(|&id| id as i64 == count);
        } else {
            let (mut b, mut bp, mut count) = (buf.expect("set above"), None, count);
            while count > 0 || (bp != Some(b) && !listed(self, b)) {
                // Where it started, to come back there when no buffer is listed.
                if bp.is_none() {
                    bp = Some(b);
                }
                b = next(b, forward);
                // Unlisted buffers are not counted.
                if listed(self, b) {
                    count -= 1;
                    bp = None;
                }
                if bp == Some(b) {
                    self.error("E85: There is no listed buffer");
                    return false;
                }
            }
            buf = Some(b);
        }
        let Some(buf) = buf else {
            if start == BufStart::First {
                self.error(format!("E86: Buffer {count} does not exist"));
            } else if forward {
                self.error("E87: Cannot go beyond last buffer");
            } else {
                self.error("E88: Cannot go before first buffer");
            }
            return false;
        };
        // No other buffer in a window with 'winfixbuf' (`DOBUF_GOTO` only).
        if !split && buf != self.buf.id && !self.check_can_set_curbuf(forceit) {
            return false;
        }
        // If 'switchbuf' is set jump to the window containing "buf".
        if split && self.swbuf_goto_win_with_buf(Some(buf)).is_some() {
            return true;
        }
        if split && !self.split_window(false, 0) {
            return false;
        }
        // Going to the current buffer: nothing to do.
        if buf == self.buf.id {
            return true;
        }
        // `can_abandon`: the buffer left may not be changed, unless it is hidden, shown in another window, written by 'autowrite',
        // or `!`; 'confirm' asks.
        if !split && !self.can_abandon(self.buf.id, forceit) {
            if self.confirm_on() && self.buf.opts.write {
                self.dialog_changed(self.buf.id, false);
                if self.buffer(buf).is_none() {
                    return false;
                }
            }
            if self.buf.is_dirty() {
                self.error(ex::DIRTY);
                return false;
            }
        }
        // `set_curbuf(.., update_jumplist = true)`: the buffer left is unloaded when it is not hidden, only for `:b` (not `:sb`).
        self.set_jump();
        let (prev, unload) = (
            self.buf.id,
            !split && !self.buf_hide() && !self.buf.is_dirty(),
        );
        self.switch_buffer(buf, unload);
        self.unload_if_unused(prev, unload);
        self.enter_events();
        // Reset 'scrollbind' and 'cursorbind'.
        if split {
            self.reset_binding();
        }
        true
    }

    /// `ex_buffer_all` of `:ball` and `:sball`: a window for the first `count` listed buffers (9999: all). Windows of buffers that
    /// are not in the list, the other windows, the floats and the windows that are not the full width are closed first (when the
    /// buffer may go); the window of the first buffer is current at the end.
    pub(super) fn ex_buffer_all(&mut self, count: i64) {
        use super::script::cmdline::{WSP_BELOW, WSP_ROOM, WSP_VERT};
        let had_tab = self.scripts.cmod_tab;
        self.end_visual_mode();
        self.set_jump();
        let mut open_wins: i64 = 0;
        // The windows of the current tab in Neovim's window list order: the layout, then the floats.
        let order = |e: &Self| {
            let mut v = e.window_ids();
            v.extend(e.floats.iter().copied());
            v
        };
        if had_tab > 0 {
            self.goto_tabpage_tp(0, true, true);
        }
        loop {
            let mut tpnext = self.tabs.get(self.cur_tab + 1).map(|t| t.handle);
            let mut list = order(self);
            let mut k = 0;
            while k < list.len() {
                let wp = list[k];
                k += 1;
                let Some(w) = self.window_by_id(wp) else {
                    continue;
                };
                let (bid, floating) = (w.buf, w.float.is_some());
                let nwin = self.win_list_all_tabs_showing(bid);
                let firstwin = self.window_ids().first().copied();
                let vertical = self.scripts.cmod_split & WSP_VERT != 0;
                let narrow = if vertical {
                    let h = self.window_by_id(wp).map_or(0, |w| w.rows);
                    let below = self.below_of(wp).max(0) as usize;
                    let avail = self.term_rows.saturating_sub(
                        self.buf.opts.cmdheight
                            + self.tabline_height()
                            + usize::from(self.buf.opts.laststatus == 3),
                    );
                    h + below < avail
                } else {
                    self.win_rects()
                        .into_iter()
                        .find(|(id, _)| *id == wp)
                        .is_some_and(|(_, r)| r.w != self.cols)
                };
                let cond = nwin > 1 || floating || narrow || (had_tab > 0 && Some(wp) != firstwin);
                let one_window = self.window_ids().len() == 1 && self.floats.is_empty();
                let locked = self.buffer(bid).is_some_and(|b| b.locked > 0);
                if cond && !one_window && !locked && self.aucmd_win != Some(wp) {
                    if self.win_close(wp, false).is_err() {
                        break;
                    }
                    // Autocommands may have done something strange: start over from the first window and the first tab page.
                    list = order(self);
                    k = 0;
                    tpnext = self.tabs.first().map(|t| t.handle);
                    open_wins = 0;
                } else {
                    open_wins += 1;
                }
            }
            if had_tab == 0 {
                break;
            }
            let Some(h) = tpnext else { break };
            let i = self.tab_by_handle(h).unwrap_or(0);
            self.goto_tabpage_tp(i, true, true);
        }
        // The buffers: a window for each listed one that has none; one that has a window moves below the current one.
        self.au_no_enter += 1;
        let last = self.window_ids().last().copied().unwrap_or(self.win.id);
        self.win_enter(last);
        self.au_no_leave += 1;
        let ids: Vec<usize> = self.all_buffers().iter().map(|b| b.id).collect();
        let mut split_ok = true;
        for bid in ids {
            if open_wins >= count {
                break;
            }
            let Some(listed) = self.buffer(bid).map(|b| b.listed) else {
                continue;
            };
            if !listed {
                continue;
            }
            let need_window = if had_tab != 0 {
                self.win_list_all_tabs_showing(bid) == 0
            } else if let Some(w) = self
                .window_ids()
                .into_iter()
                .find(|&w| self.win_buf(w) == bid)
            {
                self.win_move_after(w);
                false
            } else {
                true
            };
            if need_window && split_ok {
                // `set_curbuf(buf, DOBUF_GOTO, !clean)`: the buffer is entered without hiding the one left.
                let (ea, gea) = (
                    mem::replace(&mut self.buf.opts.equalalways, true),
                    mem::replace(&mut self.global_opts.equalalways, true),
                );
                split_ok = self.split_window_flags(false, 0, WSP_ROOM | WSP_BELOW);
                (self.buf.opts.equalalways, self.global_opts.equalalways) = (ea, gea);
                open_wins += 1;
                if !split_ok {
                    continue;
                }
                self.swap_state.exists_action = super::swap::SEA_DIALOG;
                // `set_curbuf(buf, DOBUF_GOTO, !(jop_flags & kOptJopFlagClean))`.
                if !self.buf.opts.jumpoptions.split(',').any(|o| o == "clean") {
                    self.set_jump();
                }
                let prev = self.buf.id;
                self.switch_buffer_as(bid, true, None);
                if self.buffer(bid).is_none() {
                    self.swap_state.exists_action = super::swap::SEA_NONE;
                    break;
                }
                if self.swap_state.exists_action == super::swap::SEA_QUIT {
                    let _ = self.win_close(self.win.id, true);
                    open_wins -= 1;
                    self.swap_state.exists_action = super::swap::SEA_NONE;
                } else {
                    self.handle_swap_exists(Some(prev));
                }
            }
            if self.aborting() {
                break;
            }
            // When ":tab" was used open a new tab for a new window repeatedly.
            if had_tab > 0 && (self.tabs.len() as i64) < self.buf.opts.tabpagemax {
                self.scripts.cmod_tab = 9999;
            }
        }
        self.au_no_enter -= 1;
        let first = self.window_ids().first().copied().unwrap_or(self.win.id);
        self.win_enter(first);
        self.au_no_leave -= 1;
        // Close superfluous windows, from the last one back.
        let mut cur = order(self).last().copied();
        while open_wins > count {
            let Some(wp) = cur else { break };
            if self.window_by_id(wp).is_none() {
                cur = order(self).last().copied();
                continue;
            }
            let bid = self.win_buf(wp);
            let hide = self.buffer(bid).is_some_and(|b| self.buf_hide_of(b));
            let changed = self.buf_changed(bid);
            let r = (hide || !changed || self.autowrite(bid, false)) && self.aucmd_win != Some(wp);
            if r {
                let _ = self.win_close(wp, !hide);
                open_wins -= 1;
                cur = order(self).last().copied();
            } else {
                let ord = order(self);
                cur = ord
                    .iter()
                    .position(|&x| x == wp)
                    .and_then(|i| i.checked_sub(1))
                    .map(|i| ord[i]);
                if cur.is_none() {
                    break;
                }
            }
        }
    }

    /// `:b`, `:bn`, `:bp`, `:bN`, `:bfirst`, `:brewind`, `:blast`, `:bmodified` and their `:sb` forms (`ex_buffer`, `ex_bnext`,
    /// `ex_bprevious`, `ex_brewind`, `ex_blast`, `ex_bmodified`). `addr_count` and `line2` are the range or the count.
    // shortcut: no `+cmd` argument (`CMDARG`), when `:e +cmd` has it
    pub(super) fn ex_buffer_family(
        &mut self,
        long: &str,
        forceit: bool,
        mut addr_count: u32,
        mut line2: i64,
        arg: &str,
    ) -> Result<(), String> {
        let split = long.starts_with("sb");
        let name = long.strip_prefix('s').filter(|_| split).unwrap_or(long);
        let name = if name == "bfirst" { "brewind" } else { name };
        if name == "buffer" {
            // `EX_BUFNAME`: a name that is not a count is a pattern for a buffer.
            let pat = arg.trim_end_matches([' ', '\t']);
            if !pat.is_empty() && addr_count == 0 {
                let found = self.buflist_findpat_emsg(pat, true);
                if found < 0 {
                    return Ok(());
                }
                (line2, addr_count) = (found, 1);
            } else if !arg.is_empty() {
                return Err(format!("E488: Trailing characters: {arg}"));
            }
            self.goto_buffer(split, |e| {
                if addr_count == 0 {
                    e.do_buffer_goto(split, BufStart::Current, true, 0, forceit)
                } else {
                    e.do_buffer_goto(split, BufStart::First, true, line2, forceit)
                }
            });
            return Ok(());
        }
        // `ADDR_OTHER`: the default is 1, not the cursor line.
        if addr_count == 0 {
            line2 = 1;
        }
        let line2 = i64::from(line2 as i32);
        self.goto_buffer(split, |e| match name {
            "bnext" => e.do_buffer_goto(split, BufStart::Current, true, line2, forceit),
            "bprevious" | "bNext" => {
                e.do_buffer_goto(split, BufStart::Current, false, line2, forceit)
            }
            "bmodified" => e.do_buffer_goto(split, BufStart::Mod, true, line2, forceit),
            "brewind" => e.do_buffer_goto(split, BufStart::First, true, 0, forceit),
            _ => e.do_buffer_goto(split, BufStart::Last, false, 0, forceit),
        });
        Ok(())
    }

    /// `goto_buffer`: `go` enters the buffer with the ATTENTION prompt on (`SEA_DIALOG`, unless an answer is set already), then
    /// `handle_swap_exists`; "Quit" of a split form closes the new window, nothing else.
    pub(super) fn goto_buffer(&mut self, split: bool, go: impl FnOnce(&mut Self) -> bool) {
        let (save_sea, old) = (self.swap_state.exists_action, self.buf.id);
        if self.swap_state.exists_action == super::swap::SEA_NONE {
            self.swap_state.exists_action = super::swap::SEA_DIALOG;
        }
        go(self);
        if self.swap_state.exists_action == super::swap::SEA_QUIT && split {
            // Quitting means closing the split window, nothing else.
            let _ = self.win_close(self.win.id, true);
            self.swap_state.exists_action = save_sea;
        } else {
            self.handle_swap_exists(Some(old));
        }
    }

    /// `check_can_set_curbuf_forceit`: false, with `E1513`, when the window keeps its buffer ('winfixbuf') and there is no `!`.
    pub(super) fn check_can_set_curbuf(&mut self, forceit: bool) -> bool {
        if !forceit && self.win.opts.winfixbuf {
            self.error(ex::WINFIXBUF);
            return false;
        }
        true
    }

    /// `nv_hat` -> `buflist_getfile(count, 0, GETF_SETMARK | GETF_ALT, false)`: buffer `n`, the alternate one for 0.
    pub(super) fn alternate_buffer(&mut self, n: usize) {
        self.alternate_buffer_ext(n, true);
    }

    /// `buflist_getfile(n, 0, GETF_ALT, false)`, with `GETF_SETMARK` when `setpm`.
    pub(super) fn alternate_buffer_ext(&mut self, n: usize, setpm: bool) {
        let id = if n == 0 {
            self.win.alt.filter(|&id| self.buffer(id).is_some())
        } else {
            self.buffer(n).map(|b| b.id)
        };
        let Some(id) = id else {
            return self.error(if n == 0 {
                "E23: No alternate file".to_string()
            } else {
                format!("E92: Buffer {n} not found")
            });
        };
        // `getfile`: the same buffer is nothing to do; another one may not leave a changed buffer behind.
        if id == self.buf.id || !self.check_can_set_curbuf(false) {
            return;
        }
        if !self.getfile_abandon(false) {
            return;
        }
        if setpm {
            self.set_jump();
        }
        let (prev, unload) = (self.buf.id, !self.buf_hide() && !self.buf.is_dirty());
        if self.enter_buffer_msg(id, unload) {
            self.unload_if_unused(prev, unload);
        }
    }

    /// `do_ecmd` of a buffer that is loaded already (`getfile`, `:edit` of it): `msg_start()` begins a message line of its own and
    /// the file info follows unless 'shortmess' has `F`.
    pub(super) fn oldbuf_message(&mut self) {
        self.capture_msg("", false);
        if !self.buf.opts.shortmess('F') {
            self.info(self.file_info());
        }
    }

    /// `buflist_getfile` once the buffer is chosen: the window goes there, with the message of `do_ecmd`.
    pub(super) fn enter_buffer_msg(&mut self, id: usize, unload: bool) -> bool {
        // `buflist_getfile`: `text_or_buf_locked`.
        if self.text_or_curbuf_locked() {
            return false;
        }
        let loaded = self.buffer(id).is_some_and(|b| !b.unloaded);
        self.switch_buffer(id, unload);
        // `do_ecmd`: `set_buflisted(true)` once the buffer is current, before `BufEnter`.
        self.list_buffer(id);
        self.enter_events_nocwd();
        if loaded {
            self.oldbuf_message();
        }
        self.update_cwd(false);
        true
    }

    /// `buflist_list`: `:ls[!] [flags]`. A buffer is `a` (loaded and in a window) or `h` (loaded, hidden; rim never unloads
    /// one yet), `%` current, `#` alternate, `+` modified; `line N` goes to column 40 or one blank after the name.
    // (No terminal buffers in rim: `R` and `F` list none.)
    // shortcut: `x` lists none and no buffer shows it: `BF_READERR` is set when autocommands abort the read of a file (`aborting()` in
    // `open_buffer`), which rim does not track; when a read can be aborted.
    pub(super) fn list_buffers(&self, bang: bool, arg: &str) -> Vec<String> {
        let home = std::env::var("HOME").unwrap_or_default();
        let has = |c: char| arg.contains(c);
        let mut out = Vec::new();
        let mut all = self.all_buffers();
        // `t`: the buffer used last first (`buf_time_compare` for `qsort`, whose order for equal times is the one of the libc).
        if has('t') {
            let mut idx: Vec<usize> = (0..all.len()).collect();
            super::script::bsd_qsort(&mut idx, &mut |x, y| {
                all[y].last_used.cmp(&all[x].last_used)
            });
            all = idx.into_iter().map(|i| all[i]).collect();
        }
        for b in all {
            let shown = b.id == self.buf.id || self.windows.iter().any(|w| w.buf == b.id);
            let dirty = b.is_dirty();
            let alt = Some(b.id) == self.win.alt && b.id != self.buf.id;
            if (!b.listed && !bang && !has('u'))
                || (has('u') && b.listed)
                || (has('+') && !dirty)
                || (has('a') && (b.unloaded || !shown))
                || (has('h') && (b.unloaded || shown))
                || (has('-') && b.opts.modifiable)
                || (has('=') && !b.opts.readonly)
                || has('R')
                || has('F')
                || has('x')
                || (has('%') && b.id != self.buf.id)
                || (has('#') && !alt)
            {
                continue;
            }
            let name = super::short_name(&b.name(), &home);
            if self.message_filtered(&name) {
                continue;
            }
            // `buflist_findlnum`: the line the current window (else the last one) had in the buffer; 0 before it was left.
            let lnum = if b.id == self.buf.id {
                self.win.line + 1
            } else {
                b.wininfo
                    .iter()
                    .find(|w| w.win == Some(self.win.id))
                    .or(b.wininfo.first())
                    .map_or(1, |w| w.lnum)
            };
            let mark = if b.id == self.buf.id {
                '%'
            } else if alt {
                '#'
            } else {
                ' '
            };
            let mut row = format!(
                "{:>3}{}{}{}{}{} \"{name}\"",
                b.id,
                if b.listed { ' ' } else { 'u' },
                mark,
                if b.unloaded {
                    ' '
                } else if shown {
                    'a'
                } else {
                    'h'
                },
                if !b.opts.modifiable {
                    '-'
                } else if b.opts.readonly {
                    '='
                } else {
                    ' '
                },
                if dirty { '+' } else { ' ' }
            );
            let pad = 40usize.saturating_sub(super::messages::cells(&row)).max(1);
            row.push_str(&" ".repeat(pad));
            if has('t') && b.last_used != 0 {
                row.push_str(&super::undo::fmt_time(b.last_used, super::undo::now()));
            } else {
                row.push_str(&format!("line {lnum}"));
            }
            out.push(row);
        }
        out
    }

    /// Starts writing buffer `id` on a thread, after any running write of the same file; with `wait`, also waits for it.
    /// Returns false when a write that was waited for failed. `check_bt` is false when the buffer is written under another name (`do_write` with `other`), which a
    /// `nofile`, `nowrite` or `prompt` buffer may do. `bang`: `v:cmdbang` of the autocommands.
    pub(super) fn save_buffer_in(
        &mut self,
        id: usize,
        wait: bool,
        check_bt: bool,
        bang: bool,
    ) -> bool {
        let b = self.buffer(id).expect("save a known buffer");
        if check_bt && b.opts.bt_dontwrite() {
            self.error(super::ex::BT_DONTWRITE);
            return false;
        }
        let Some(sfname) = b.path_name() else {
            self.error("E32: No file name");
            return false;
        };
        let last = self
            .buffer(id)
            .map_or(0, |b| b.doc.text().line_count().saturating_sub(1));
        match self.write_pre(id, &sfname, false, true, check_bt, bang, (0, last)) {
            super::script::autocmd::WriteAu::Write => {}
            super::script::autocmd::WriteAu::Done => return true,
            super::script::autocmd::WriteAu::Fail => return false,
        }
        // `get_fileinfo`: without `!`, the file must not have changed since it was read (`check_mtime`).
        if check_bt
            && !bang
            && let Some(p) = self.buffer(id).and_then(|b| b.path.clone())
            && !self.check_mtime(id, &p)
        {
            return false;
        }
        // `BufWritePost` comes after the file is written: the thread is waited for.
        let post = self.has_write_post(&sfname, false, true);
        // What collects the messages gets the one of the write where Neovim, which writes at once, gives it (`execute('silent update')`).
        let wait = wait || post || self.msgs.redirecting();
        let Some(b) = self.buffer(id) else {
            return false;
        };
        let Some(path) = b.path.clone() else {
            return false;
        };
        let (text, eol) = (b.doc.text().clone(), b.doc.eol());
        let name = b.path_name().unwrap_or_default();
        // The last line gets its line break unless `'binary'`/`'nofixendofline'` leave it to `'endofline'`.
        let final_eol = !((b.opts.binary || !b.opts.fixendofline) && !b.opts.endofline);
        let empty = b.ml_empty();
        let mut ok = self.wait_saves_where(|s| same_file(&s.path, &path));
        let (new, noeol, lines) = (
            !path.exists(),
            !final_eol,
            if empty { 0 } else { text.line_count() },
        );
        let done = Arc::new(AtomicBool::new(false));
        let handle = {
            let (path, text, done, waker) = (
                path.clone(),
                text.clone(),
                Arc::clone(&done),
                self.waker.clone(),
            );
            thread::spawn(move || {
                let r = ex::write_atomic(&path, &text, eol, final_eol, empty);
                done.store(true, Ordering::Release);
                // The loop is asleep until something happens: this is what happens.
                if let Some(wake) = waker {
                    wake();
                }
                r
            })
        };
        // A write is a command of its own in Neovim (`msg_scroll`): its message is never cut.
        self.filemess_busy(&sfname, writing_msg(&path), false);
        let seq = self.msgs.seq;
        self.saves.push(Saving {
            buf: id,
            path,
            name,
            eol,
            silent: self.scripts.msg_silent > 0,
            new,
            noeol,
            lines,
            handle,
            done,
            seq,
        });
        // `u_update_save_nr`: the change this text ends with is the one of this write (`:earlier 1f`).
        // `unchanged()`, `save_file_ff()` and `u_unchanged()` as the write begins (`bufwrite.c`): later edits and the steps they
        // make count from here; a write that fails gives the flag back.
        if let Some(b) = self.buffer_mut(id) {
            b.undo.update_save_nr();
            // `unchanged()` counts when it clears the flag.
            b.changedtick += u64::from(b.is_dirty());
            // `buf_write`: the count of `unchanged()` is no `TextChanged`.
            if b.last_changedtick + 1 == b.changedtick {
                b.last_changedtick = b.changedtick;
            }
            // `BF_WRITE_MASK` goes with a write of the whole buffer.
            (b.notedited, b.new_file) = (false, false);
            b.set_modified(false);
            b.save_file_ff();
            b.undo.unchanged();
        }
        if wait {
            ok &= self.wait_saves_where(|s| s.buf == id);
        }
        if post && ok {
            self.write_post(id, &sfname, false, true, bang);
        }
        ok
    }

    /// What wakes the loop when a write is over (`main` makes it: the loop does not poll for it).
    pub fn set_waker(&mut self, wake: Arc<dyn Fn() + Send + Sync>) {
        self.jobs.set_waker(Arc::clone(&wake));
        self.waker = Some(wake);
    }

    /// `b_saving` of buffer `id`: a write of it runs.
    pub(super) fn saving_buf(&self, id: usize) -> bool {
        self.saves.iter().any(|s| s.buf == id)
    }

    #[cfg(test)]
    pub fn saving(&self) -> bool {
        !self.saves.is_empty()
    }

    /// Applies the writes that ended (called by `main` while `saving`, and after every key).
    pub fn poll_saves(&mut self) {
        self.wait_saves_where(|s| s.done.load(Ordering::Acquire));
    }

    /// Waits for every running write (before quitting).
    pub(super) fn wait_saves(&mut self) -> bool {
        self.wait_saves_where(|_| true)
    }

    /// Joins the writes matching `pick`: a buffer whose write succeeded becomes clean at the
    /// version written, so edits made meanwhile keep it modified. False if one failed.
    fn wait_saves_where(&mut self, pick: impl Fn(&Saving) -> bool) -> bool {
        let mut ok = true;
        let (done, running) = mem::take(&mut self.saves)
            .into_iter()
            .partition(|s| pick(s));
        self.saves = running;
        // The outcome of a write belongs to the command that started it, not to the one running now: it
        // replaces the row instead of going below what that command shows.
        let scroll = mem::take(&mut self.msgs.scroll);
        for s in done {
            match s.handle.join().expect("the save thread does not panic") {
                Ok(bytes) => {
                    // If written to the current file, update the timestamp (`ml_timestamp`).
                    if self
                        .buffer(s.buf)
                        .and_then(|b| b.path.as_deref())
                        .is_some_and(|p| same_file(p, &s.path))
                    {
                        self.ml_timestamp(s.buf);
                    }
                    // Success does not cover what a later command reported; a failure does.
                    // Under `:silent` the message is not shown, but a redirection gets it (`msg_silent` only hides).
                    if self.msgs.seq == s.seq {
                        self.scripts.msg_silent += u32::from(s.silent);
                        self.info_whole(ex::written_msg(
                            &s.name, s.new, s.eol, s.noeol, s.lines, bytes,
                        ));
                        self.scripts.msg_silent -= u32::from(s.silent);
                    }
                }
                Err(e) => {
                    // (The error turns `msg_scroll` on: without `msg_didout` it still starts the row over.)
                    self.msgs.didout = false;
                    self.error(format!("Save failed: {e}"));
                    if let Some(b) = self.buffer_mut(s.buf) {
                        b.set_modified(true);
                    }
                    ok = false;
                }
            }
        }
        self.msgs.scroll = scroll;
        ok
    }
}
