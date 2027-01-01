//! 'inccommand': the live preview of `:s` while it is typed (`cmdpreview_may_show`, `cmdpreview_prepare`,
//! `cmdpreview_restore_state`, `cmdpreview_open_buf`, `cmdpreview_open_win` of `ex_getln.c`, `show_sub` of `ex_cmds.c`).
//!
//! The command runs for real in a sandbox (no messages, no events, a fresh undo tree), the screen is drawn while its change is in
//! place, and everything is put back. The key that changes the line makes the preview to know whether there is one (then the line
//! gets no 'incsearch'), and leaves what Neovim leaves (the `[Preview]` buffer and its lines, the id the preview window took,
//! `v:errmsg`, an emptied 'inccommand' after 'redrawtime'); the frame drawn next makes it again to draw it.

use std::cell::{Cell, RefCell};
use std::ops::Range;
use std::time::Instant;

use super::buffers::Mark;
use super::{Editor, Mode};

/// `SubResult`: a match of the preview, lines 1-based, byte columns; `end.0` 0 for the matches of a count (`n` flag).
#[derive(Clone, Copy, Debug)]
pub(super) struct SubResult {
    pub start: (usize, usize),
    pub end: (usize, usize),
    /// The line the listing starts on when the match starts below the line it was found from (`\n\zs`); 0 otherwise.
    pub pre_match: usize,
}

/// `PreviewLines`, the bytes of the buffer the preview highlights and the range of the command (`eap->line1`, `eap->line2`).
#[derive(Default)]
pub(super) struct PreviewLines {
    pub subresults: Vec<SubResult>,
    pub hl: Vec<Range<usize>>,
    pub range: (usize, usize),
}

/// Where `do_sub` stops looking for matches for the preview: at a line past `w_botline` once the matches so far need more lines than
/// 'cmdwinheight' (`lines_needed`, grown by `PUSH_PREVIEW_LINES`). The lines are those of the text as substituted so far: a
/// replacement that breaks lines moves the lines after it down, a match that takes lines moves them up.
pub(super) struct PreviewCut {
    cwh: isize,
    botline: isize,
    /// `lines_needed`: a match of a count has its end on line 0, so it takes lines away.
    needed: Cell<isize>,
    /// `kv_last(preview_lines.subresults).end.lnum`.
    last_end: Cell<Option<isize>>,
    /// The lines the substitutions so far added (below 0: removed).
    shift: Cell<isize>,
    stopped: Cell<bool>,
    /// The match kept whose replacement is not made yet: its line (in the text before the command) and the line breaks it takes.
    pub pending: Cell<(usize, usize)>,
    /// The matches kept before their `\=` expressions are evaluated: their line, whether the loop over the lines comes to a new one
    /// with them, the line breaks they take.
    pub deferred: RefCell<Vec<(usize, bool, usize)>>,
}

impl PreviewCut {
    pub fn new(cwh: usize, botline: usize) -> Self {
        Self {
            cwh: cwh as isize,
            botline: botline as isize,
            needed: Cell::new(0),
            last_end: Cell::new(None),
            shift: Cell::new(0),
            stopped: Cell::new(false),
            pending: Cell::new((0, 0)),
            deferred: RefCell::new(Vec::new()),
        }
    }

    /// Whether the loop of `do_sub` comes to line `l` (0-based, in the text before the command): the condition of the `for` over the
    /// lines, which ends it for good.
    pub fn reaches(&self, l: usize) -> bool {
        if !self.stopped.get()
            && self.needed.get() > self.cwh
            && l as isize + self.shift.get() + 1 > self.botline
        {
            self.stopped.set(true);
        }
        !self.stopped.get()
    }

    /// `PUSH_PREVIEW_LINES` of a match from line `start` to `end` (1-based): a match that starts on the line the last one ended on
    /// needs one line less.
    fn push(&self, start: isize, end: isize) {
        let merged = self.last_end.get() == Some(start);
        self.needed
            .set(self.needed.get() + end - start + 1 - isize::from(merged));
        self.last_end.set(Some(end));
    }

    /// A match on line `l` that takes `takes` line breaks, replaced by text with `crs`: it ends where its replacement does.
    pub fn substituted(&self, l: usize, takes: usize, crs: usize) {
        let start = l as isize + self.shift.get() + 1;
        self.push(start, start + crs as isize);
        self.shift
            .set(self.shift.get() + crs as isize - takes as isize);
    }

    /// A match of a count (`n`) on line `l`: `current_match.end` stays 0.
    pub fn counted(&self, l: usize) {
        self.push(l as isize + 1, 0);
    }

    /// A match of a pattern without its second delimiter, from line `l` to line `end` (0-based, the line of the end of the match).
    pub fn found(&self, l: usize, end: usize) {
        self.push(l as isize + 1, end as isize + 1);
    }
}

/// The command line the key made a preview for (`cmdpreview`).
pub(super) struct CmdPreview {
    pub line: String,
}

/// What a window had before the preview (`CpWinInfo`: the cursor, the view, 'cursorline').
struct WinSave {
    id: usize,
    line: usize,
    col: usize,
    want: (usize, (isize, usize, usize), bool),
    top: (usize, isize, usize, i64),
    view: super::topline::View,
    off: Mark,
    jumps: (JumpList, Vec<super::buffers::AdditionalData>, usize),
    cursorline: (bool, bool),
    fold: super::fold::FoldState,
    rows: (usize, isize, usize, Option<isize>, usize),
    coladd: usize,
}

type JumpList = Vec<(usize, Mark, i64, Option<String>)>;

/// `CpInfo`: what the preview changes and gives back.
struct CpInfo {
    wins: Vec<WinSave>,
    buf: usize,
    modified: bool,
    changedtick: (u64, u64, u64),
    /// The marks: for a frame all of them, else `b_op_start`, `b_op_end` (the jump list, the change list and the other marks keep
    /// what the preview did to them, as in Neovim).
    marks: std::collections::HashMap<char, Mark>,
    frame: bool,
    changes: (
        Vec<Mark>,
        Vec<(i64, super::buffers::AdditionalData)>,
        usize,
        bool,
    ),
    undo: super::undo::UndoTree,
    undolevels: i64,
    modifiable: bool,
    hl: bool,
    last_search: Option<super::search::Search>,
    search_pat: Option<super::search::Search>,
    sub_pat: Option<super::search::Search>,
    last_sub_used: bool,
    last_sub: Option<super::substitute::LastSub>,
    sub_prev: String,
    layout: (
        super::windows::Split,
        std::collections::BTreeMap<usize, isize>,
    ),
    errmsg: Option<super::script::Value>,
    noredir: bool,
    /// What the command being typed has done so far (`end_command`: `'.`, the change list, `.`): the preview adds nothing.
    command: (bool, bool, Option<usize>, bool),
}

impl Editor {
    /// `command_line_changed` with 'inccommand' set: the preview of the line, made now; true when it is shown (the line then gets
    /// no 'incsearch'). Only for a line typed at the prompt, with nothing waiting (`!vpeekc_any()`).
    pub(super) fn cmdpreview_key(&mut self) -> bool {
        self.cmdpreview = None;
        let Mode::Command(line) = &self.mode else {
            return false;
        };
        if self.buf.opts.inccommand.is_empty() || self.current_sctx().0 != 0 || self.char_avail() {
            return false;
        }
        let line = line.clone();
        let kind = self.cmdpreview_run(&line, false, None);
        if kind != 0 {
            self.cmdpreview = Some(CmdPreview { line });
        }
        kind != 0
    }

    /// The frame of the preview of the key: drawn with the text as the command leaves it and the preview window open (when the key
    /// had one), and everything put back. None when the key made no preview for the line shown now.
    pub(super) fn cmdpreview_frame(&mut self, w: usize, h: usize) -> Option<super::render::Frame> {
        let line = match (&self.mode, &self.cmdpreview) {
            (Mode::Command(l), Some(p)) if *l == p.line && !self.buf.opts.inccommand.is_empty() => {
                l.clone()
            }
            _ => return None,
        };
        // The preview scrolls and splits in the windows of this screen (`update_topline`, `win_split` see their sizes).
        self.lay_out_screen(w, h);
        let mut out = None;
        self.cmdpreview_run(
            &line,
            true,
            Some(&mut |e: &mut Self| out = Some(e.frame_now(w, h))),
        );
        out
    }

    /// `cmdpreview_may_show`: the preview of `line` and its `cmdpreview_type`; `draw` runs while it is in place. `frame`: made
    /// again for a frame, leaving nothing behind that the key did not leave already.
    fn cmdpreview_run(
        &mut self,
        line: &str,
        frame: bool,
        draw: Option<&mut dyn FnMut(&mut Self)>,
    ) -> u8 {
        // `parse_cmdline`, errors blocked: only `:substitute` previews (`EX_PREVIEW`), once its pattern delimiter is typed
        // (`ex_substitute_preview`).
        let rest = match super::script::cmdline::parse_modifiers(line, &self.buf.opts) {
            Ok((r, _)) => r,
            Err(_) => return 0,
        };
        let Ok(c) = super::ex::parse(rest) else {
            return 0;
        };
        if matches!(c.name, "&" | "~") {
            return 0;
        }
        let arg = c.arg.trim_start_matches([' ', '\t']);
        if arg.is_empty() || arg.starts_with(|ch: char| ch.is_ascii_alphanumeric()) {
            return 0;
        }
        let Some(Ok(sub)) =
            super::substitute::parse(c.range.clone(), c.name, arg, self.buf.opts.magic)
        else {
            return 0;
        };
        let next_win = self.next_win;
        let cp = self.cmdpreview_prepare(frame);
        // `cmdpreview_open_buf`: the buffer the preview window shows; not when it is the current one.
        let mut split = self.buf.opts.inccommand == "split";
        let pbuf = if split {
            self.cmdpreview_open_buf(frame)
        } else {
            None
        };
        split &= pbuf.is_some();
        let old_cursor = self.win.line + 1;
        let limit = super::undo::limit_after(std::time::Duration::from_millis(
            self.buf.opts.redrawtime as u64,
        ));
        let mut pv = PreviewLines::default();
        let shown = self.do_sub(sub, Some(&mut pv));
        // The search the command sets is not highlighted (`p_hls = false`).
        self.hl = false;
        let mut kind = 0;
        // `do_sub`: too slow, 'inccommand' is emptied (`profile_passed_limit`).
        if Instant::now() > limit {
            if !frame {
                self.buf.opts.inccommand.clear();
                self.share_global();
            }
        } else if shown {
            kind = self.show_sub(&pv, old_cursor, split.then_some(pbuf).flatten());
        }
        // `cmdpreview_open_win`: the preview window, at the bottom, 'cmdwinheight' rows; without room the preview is in the window.
        let mut pwin = None;
        if let (2, Some(b)) = (kind, pbuf) {
            pwin = self.cmdpreview_open_win(b);
            if pwin.is_none() {
                kind = 1;
            }
        }
        if kind != 0
            && let Some(d) = draw
        {
            d(self);
        }
        if let Some(w) = pwin {
            self.windows.retain(|x| x.id != w);
        }
        self.cmdpreview_hl.clear();
        self.cmdpreview_restore_state(cp);
        // The `setpcmark()` of `do_sub` at its first match stays in the jump list (with the cursor the command was typed at).
        if !frame && !pv.subresults.is_empty() {
            self.set_jump();
        }
        // The frame takes no window id: the key took it already.
        if frame {
            self.next_win = next_win;
        }
        kind
    }

    /// `cmdpreview_prepare`: what the preview may change is kept, and the undo tree is a fresh one that can undo all of it.
    fn cmdpreview_prepare(&mut self, frame: bool) -> CpInfo {
        let mut wins = Vec::new();
        let cur = self.win.id;
        for id in std::iter::once(cur).chain(self.windows.iter().map(|w| w.id).collect::<Vec<_>>())
        {
            let w = if id == cur {
                &mut self.win
            } else {
                self.windows
                    .iter_mut()
                    .find(|w| w.id == id)
                    .expect("a window")
            };
            wins.push(WinSave {
                id,
                line: w.line,
                col: w.col,
                want: (w.want_col, w.want_neg, w.want_set),
                top: (w.top, w.top_sub, w.left, w.topfill),
                view: w.view.clone(),
                off: w.off,
                jumps: (w.jumps.clone(), w.jump_add.clone(), w.jump_idx),
                cursorline: (w.opts.cursorline, w.all_opts.cursorline),
                fold: w.fold.clone(),
                rows: (w.wcol, w.wrow, w.fraction, w.prev_fraction_row, w.rows),
                coladd: w.coladd,
            });
            // 'cursorline' would hide the highlights.
            (w.opts.cursorline, w.all_opts.cursorline) = (false, false);
        }
        let b = &mut self.buf;
        let cp = CpInfo {
            wins,
            buf: b.id,
            modified: b.modified,
            changedtick: (b.changedtick, b.last_changedtick, b.last_changedtick_i),
            marks: if frame {
                b.marks.clone()
            } else {
                b.marks
                    .iter()
                    .filter(|(c, _)| matches!(c, '[' | ']'))
                    .map(|(c, m)| (*c, *m))
                    .collect()
            },
            frame,
            changes: (
                b.changes.clone(),
                b.changes_meta.clone(),
                b.change_idx,
                b.new_change,
            ),
            undo: std::mem::replace(
                &mut b.undo,
                super::undo::UndoTree::new(b.doc.text().is_empty()),
            ),
            undolevels: b.opts.undolevels,
            modifiable: b.opts.modifiable,
            hl: self.hl,
            last_search: self.last_search.clone(),
            search_pat: self.search_pat.clone(),
            sub_pat: self.sub_pat.clone(),
            last_sub_used: self.last_sub_used,
            last_sub: self.last_sub.clone(),
            sub_prev: self.sub_prev.clone(),
            layout: (self.split.clone(), self.dh.clone()),
            errmsg: frame
                .then(|| self.vim_vars.borrow().get("errmsg").cloned())
                .flatten(),
            noredir: self.scripts.emsg_noredir,
            command: (self.changed, self.dot_set, self.change_off, self.redo_force),
        };
        // `u_clearall` and an 'undolevels' that keeps every step.
        self.buf.opts.undolevels = i64::MAX;
        // 'hlsearch' is off during the preview.
        self.hl = false;
        // `emsg_silent++`, `msg_silent++`, `block_autocmds()`; the frame does not write its errors to a redirection again.
        self.scripts.emsg_silent += 1;
        self.scripts.msg_silent += 1;
        self.au.blocked += 1;
        self.scripts.emsg_noredir |= frame;
        self.u_sync(true);
        cp
    }

    /// `cmdpreview_restore_state`: the changes undone and forgotten, the undo tree, the flags, the marks and the windows back.
    fn cmdpreview_restore_state(&mut self, cp: CpInfo) {
        // The preview may have left another buffer current (it does not, but the state goes back to the one it was made in).
        debug_assert_eq!(self.buf.id, cp.buf);
        let t = &self.buf.undo;
        let mut count = 0;
        let mut h = t.curhead.or(t.newhead);
        while let Some(i) = h {
            count += 1;
            h = t.headers[i].next;
        }
        if count > 0 {
            if !self.buf.undo.synced {
                self.u_sync(true);
            }
            // Undo invisibly.
            assert!(self.u_undo_and_forget(count), "the preview can be undone");
        }
        let b = &mut self.buf;
        b.undo = cp.undo;
        b.modified = cp.modified;
        (b.changedtick, b.last_changedtick, b.last_changedtick_i) = cp.changedtick;
        if cp.frame {
            b.marks = cp.marks;
            (b.changes, b.changes_meta, b.change_idx, b.new_change) = cp.changes;
        } else {
            for c in ['[', ']'] {
                match cp.marks.get(&c) {
                    Some(m) => b.marks.insert(c, *m),
                    None => b.marks.remove(&c),
                };
            }
        }
        b.opts.undolevels = cp.undolevels;
        b.opts.modifiable = cp.modifiable;
        let cur = self.win.id;
        for s in cp.wins {
            let w = if s.id == cur {
                &mut self.win
            } else {
                match self.windows.iter_mut().find(|w| w.id == s.id) {
                    Some(w) => w,
                    None => continue,
                }
            };
            (w.line, w.col) = (s.line, s.col);
            (w.want_col, w.want_neg, w.want_set) = s.want;
            (w.top, w.top_sub, w.left, w.topfill) = s.top;
            w.view = s.view;
            w.off = s.off;
            (w.jumps, w.jump_add, w.jump_idx) = s.jumps;
            (w.opts.cursorline, w.all_opts.cursorline) = s.cursorline;
            w.fold = s.fold;
            (w.wcol, w.wrow, w.fraction, w.prev_fraction_row, w.rows) = s.rows;
            w.coladd = s.coladd;
        }
        (self.split, self.dh) = cp.layout;
        self.hl = cp.hl;
        (
            self.last_search,
            self.search_pat,
            self.sub_pat,
            self.last_sub_used,
            self.last_sub,
            self.sub_prev,
        ) = (
            cp.last_search,
            cp.search_pat,
            cp.sub_pat,
            cp.last_sub_used,
            cp.last_sub,
            cp.sub_prev,
        );
        if let Some(v) = cp.errmsg {
            self.vim_vars.borrow_mut().insert("errmsg".into(), v);
        }
        self.scripts.emsg_silent -= 1;
        self.scripts.msg_silent -= 1;
        self.au.blocked -= 1;
        self.scripts.emsg_noredir = cp.noredir;
        (self.changed, self.dot_set, self.change_off, self.redo_force) = cp.command;
    }

    /// `cmdpreview_open_buf`: the `[Preview]` buffer, made the first time (unlisted scratch: `nvim_create_buf(false, true)`),
    /// emptied, 'undolevels' -1 and 'textwidth' 0. None when it is the current buffer, or (for a frame) when it is gone.
    fn cmdpreview_open_buf(&mut self, frame: bool) -> Option<usize> {
        let id = match self.cmdpreview_bufnr.filter(|&b| self.buffer(b).is_some()) {
            Some(b) => b,
            None if frame => return None,
            None => {
                let b = self.new_scratch();
                let path = super::fname("[Preview]");
                let buf = self.buffer_mut(b).expect("the new buffer");
                buf.listed = false;
                (buf.opts.buftype, buf.opts.bufhidden) = ("nofile".into(), "hide".into());
                (buf.path, buf.sfname) = (Some(path), Some("[Preview]".into()));
                b
            }
        };
        if id == self.buf.id {
            return None;
        }
        self.cmdpreview_bufnr = Some(id);
        let b = self.buffer_mut(id).expect("the preview buffer");
        b.doc = piece_tree::Document::new("");
        (b.opts.modifiable, b.opts.undolevels) = (true, -1);
        Some(id)
    }

    /// `cmdpreview_open_win`: a window at the bottom of 'cmdwinheight' rows showing buffer `b`, the cursor back in the window it
    /// was in. None without room.
    fn cmdpreview_open_win(&mut self, b: usize) -> Option<usize> {
        let old = self.win.id;
        if !self.split_toplevel(
            false,
            super::script::cmdline::WSP_BOT,
            None,
            None,
            self.buf.opts.cmdwinheight,
        ) {
            return None;
        }
        let id = self.win.id;
        // `do_buffer(DOBUF_GOTO, ..)` in the new window, with no events.
        let j = self
            .buffers
            .iter()
            .position(|x| x.id == b)
            .expect("the preview buffer is not the current one");
        std::mem::swap(&mut self.buf, &mut self.buffers[j]);
        self.win.buf = b;
        (self.win.line, self.win.col, self.win.top) = (0, 0, 0);
        (self.win.opts.cursorline, self.win.opts.fold.enable) = (false, false);
        self.park_and_take(old);
        Some(id)
    }

    /// `show_sub`: the cursor on the first match from the line it was on (the view follows), the matches highlighted, and with
    /// `pbuf` (the range is not only the cursor line) the lines of the matches listed in the preview buffer. 2 when the preview
    /// window is wanted, else 1.
    fn show_sub(&mut self, pv: &PreviewLines, old_cursor: usize, pbuf: Option<usize>) -> u8 {
        let text = self.buf.doc.text().clone();
        // "Place cursor on nearest matching line, to undo do_sub() cursor placement."
        if let Some(m) = pv.subresults.iter().find(|m| m.start.0 >= old_cursor) {
            let l = m.start.0 - 1;
            (self.win.line, self.win.col) = self.pos_of(text.line_to_offset(l) + m.start.1);
        }
        self.clamp_normal();
        self.update_topline();
        let id = self.buf.id;
        self.cmdpreview_hl = pv
            .hl
            .iter()
            .filter(|r| !r.is_empty())
            .map(|r| (id, r.clone()))
            .collect();
        let preview = pbuf.filter(|_| pv.range != (old_cursor, old_cursor));
        let Some(pb) = preview else { return 1 };
        // "|lnum| line": the width of the numbers of the last match, and `| ` around them.
        let col_width = pv
            .subresults
            .last()
            .map_or(0, |m| m.start.0.max(m.end.0).to_string().len() + 3);
        let count = text.line_count();
        let mut out = String::new();
        let mut starts: Vec<usize> = Vec::new();
        let mut hl: Vec<Range<usize>> = Vec::new();
        let (mut linenr_preview, mut linenr_origbuf) = (0usize, 0usize);
        for m in &pv.subresults {
            let (mut p_start, mut p_end) = ((0usize, m.start.1), (0usize, m.end.1));
            let mut next = if m.pre_match == 0 {
                m.start.0
            } else {
                m.pre_match
            };
            // "Don't add line twice."
            if next == linenr_origbuf {
                next += 1;
                p_start.0 = linenr_preview;
                p_end.0 = linenr_preview;
            }
            while next <= m.end.0 {
                if next == m.start.0 {
                    p_start.0 = linenr_preview + 1;
                }
                if next == m.end.0 {
                    p_end.0 = linenr_preview + 1;
                }
                let line = if next == count + 1 {
                    String::new()
                } else {
                    text.line(next - 1).to_string()
                };
                if linenr_preview > 0 {
                    out.push('\n');
                }
                starts.push(out.len());
                out.push_str(&format!("|{next:>w$}| {line}", w = col_width - 3));
                linenr_preview += 1;
                next += 1;
            }
            linenr_origbuf = m.end.0;
            // `bufhl_add_hl_pos_offset`: the lines between the first and the last from the blank after `|lnum|` on.
            for l in p_start.0.max(1)..=p_end.0 {
                let Some(&s) = starts.get(l - 1) else {
                    continue;
                };
                let len = out[s..].find('\n').unwrap_or(out.len() - s);
                let from = if l == p_start.0 {
                    p_start.1 + col_width
                } else {
                    col_width.saturating_sub(1)
                };
                let to = if l == p_end.0 {
                    p_end.1 + col_width
                } else {
                    len
                };
                if from < to.min(len) {
                    hl.push(s + from..s + to.min(len));
                }
            }
        }
        if let Some(b) = self.buffer_mut(pb) {
            b.doc = piece_tree::Document::new(&out);
        }
        self.cmdpreview_hl.extend(hl.into_iter().map(|r| (pb, r)));
        2
    }
}
