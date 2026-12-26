//! The command-line window (`Ctrl+F` on the command line, `q:`, `q/`, `q?`): Neovim 0.13 `vim._core.cmdwin` (`cmdwin.lua`), a
//! plain window and buffer at the bottom of the screen with the history of `:` or `/`. Enter feeds the line under the cursor
//! to a new command line, `Ctrl+C` starts one with the line in it; `:q` and the like close it as any window.

use crate::keys::{KeyCode, KeyEvent, KeyModifiers};
use piece_tree::Document;

use super::{
    Editor, Mode,
    script::{
        auevents::{EVENT_BUFWINLEAVE, EVENT_CMDWINENTER, EVENT_CMDWINLEAVE, EVENT_WINCLOSED},
        autocmd::NativeAu,
    },
};

/// `e_cmdline_window_already_open`.
pub(super) const E1292: &str = "E1292: Command-line window is already open";

/// The command-line window while it is open (`state` of `cmdwin.lua`, `cmdwin_type` and `cmdwin_buf` of the C side).
#[derive(Clone)]
pub(super) struct CmdWin {
    /// `:`, `/` or `?`.
    pub kind: char,
    /// The buffer of the window and the window to go back to when it closes.
    pub buf: usize,
    pub caller_win: usize,
}

impl Editor {
    /// `cmdwin_in_curtab`: a window of the current tab page shows the buffer of the command-line window.
    pub(super) fn cmdwin_in_curtab(&self) -> bool {
        self.cmdwin
            .as_ref()
            .is_some_and(|c| self.win_list().iter().any(|&w| self.win_buf(w) == c.buf))
    }

    /// `bt_cmdwin(curbuf)`.
    pub(super) fn in_cmdwin_buf(&self) -> bool {
        self.cmdwin.as_ref().is_some_and(|c| c.buf == self.buf.id)
    }

    /// `M.open(type, init_line, init_col)`: the window on the history of `kind`, with `typed` as its last line and the cursor at
    /// byte `pos` of it.
    pub(super) fn open_cmdwin(&mut self, kind: char, typed: &str, pos: usize) {
        if self.cmdwin.is_some() {
            if self.cmdwin_in_curtab() {
                // `nvim_echo(.., {err = true})`: an id.
                self.msg_id_next += 1;
                return self.error(E1292);
            }
            // Replace the cmdwin in another tab page, staying in this window.
            let w = self.win.id;
            if let Some(c) = self.cmdwin.as_mut() {
                c.caller_win = w;
            }
            self.cmdwin_cleanup(true);
        }
        let caller = self.win.id;
        // `botright {cwh}new`.
        self.command(&format!("botright {}new", self.buf.opts.cmdwinheight));
        if self.win.id == caller {
            return;
        }
        let hist = self.history.list(if kind == ':' {
            super::cmdhist::HIST_CMD
        } else {
            super::cmdhist::HIST_SEARCH
        });
        // `fill_history`: one line for each entry that is not empty, a line break in an entry is a NUL.
        let mut lines: Vec<String> = hist
            .iter()
            .filter(|h| !h.text.is_empty())
            .map(|h| h.text.replace('\n', "\0"))
            .collect();
        lines.push(typed.replace('\n', "\0"));
        let stc = format!("%#NonText#{kind}");
        self.command(&format!("setlocal buftype=nofile bufhidden=wipe noswapfile buflisted nofoldenable noscrollbind statuscolumn={stc}"));
        self.buf.doc = Document::from_string(lines.join("\n"));
        (self.win.line, self.win.col) = (self.line_count() - 1, pos.min(typed.len()));
        self.win.want_set = true;
        self.clamp_normal();
        self.buf.title = Some("[Command Line]");
        self.buf_set_name("[Command Line]");
        if kind == ':' {
            self.command("setlocal filetype=vim");
        }
        if self.buf.opts.wildchar == 9 {
            self.command("inoremap <buffer> <Tab> <C-X><C-V>");
            self.command("nnoremap <buffer> <Tab> a<C-X><C-V>");
        }
        let buf = self.buf.id;
        self.cmdwin = Some(CmdWin {
            kind,
            buf,
            caller_win: caller,
        });
        self.autocmd_register_native(EVENT_WINCLOSED, buf, NativeAu::CmdwinWinClosed);
        self.autocmd_register_native(EVENT_BUFWINLEAVE, buf, NativeAu::CmdwinBufWinLeave);
        let t = kind.to_string();
        self.apply_autocmds(EVENT_CMDWINENTER, Some(&t), Some(&t), false, Some(buf));
    }

    /// `M._cleanup(opts)`: the state goes, `CmdwinLeave`, the buffer is wiped out (unless `delbuf` is false) and the window it was
    /// opened from becomes current again when it is in this tab page.
    pub(super) fn cmdwin_cleanup(&mut self, delbuf: bool) {
        let Some(c) = self.cmdwin.take() else { return };
        let t = c.kind.to_string();
        let id = self.buf.id;
        self.apply_autocmds(EVENT_CMDWINLEAVE, Some(&t), Some(&t), false, Some(id));
        if delbuf && self.buffer(c.buf).is_some() {
            self.command(&format!("silent! bwipeout! {}", c.buf));
        }
        if c.caller_win != self.win.id && self.tab_of_win(c.caller_win) == Some(self.cur_tab) {
            self.win_enter(c.caller_win);
        }
    }

    /// The buffer-local `WinClosed` autocommand of `cmdwin.lua`: when window `closing` was the last one of the command-line window,
    /// it is cleaned up and the autocommand goes (true).
    pub(super) fn cmdwin_win_closed(&mut self, closing: usize) -> bool {
        let Some(b) = self.cmdwin.as_ref().map(|c| c.buf) else {
            return false;
        };
        let ids: Vec<usize> = (0..self.tabs.len())
            .flat_map(|t| self.tab_win_list(t))
            .chain(self.win_list())
            .collect();
        if ids.iter().any(|&w| w != closing && self.win_buf(w) == b) {
            return false;
        }
        self.cmdwin_cleanup(true);
        true
    }

    /// The buffer-local `BufWinLeave` autocommand of `cmdwin.lua`: the buffer leaves its last window; the buffer is not deleted
    /// here, `close_buffer` does it. True: the autocommand goes.
    pub(super) fn cmdwin_buf_win_leave(&mut self) -> bool {
        if self.cmdwin.is_none() {
            return false;
        }
        self.cmdwin_cleanup(false);
        true
    }

    /// Enter and `Ctrl+C` in the command-line window (Normal or Insert mode, nothing pending): `M.confirm` and `M.cancel`; true
    /// when handled.
    pub(super) fn cmdwin_key(&mut self, key: KeyEvent) -> bool {
        if !self.in_cmdwin_buf() {
            return false;
        }
        let ctrl_c =
            key.code == KeyCode::Char('c') && key.modifiers.contains(KeyModifiers::CONTROL);
        let enter = key.code == KeyCode::Enter && key.modifiers.is_empty();
        if !matches!(self.mode, Mode::Normal | Mode::Insert)
            || !self.pending.is_empty()
            || !(enter || ctrl_c)
        {
            return false;
        }
        let insert = self.mode != Mode::Normal;
        let col = self.win.col;
        let line = self.buf.doc.text().line(self.win.line).into_owned();
        let kind = self.cmdwin.as_ref().map_or(':', |c| c.kind);
        if insert {
            self.key_inner(KeyCode::Escape.into());
        }
        self.cmdwin_cleanup(true);
        // The keys are fed to the typeahead, the stuff buffer is empty: `normal_check` redraws the screen without the window before
        // they run (a message of the command scrolls up over that screen).
        self.validate_cursor();
        self.update_topline();
        let _ = self.screen_update(self.cols, self.term_rows);
        let line = line.replace('\0', "\n");
        let text_keys = super::parse::text_keys;
        let mut keys = text_keys(&kind.to_string());
        if enter {
            // Control characters are typed after `Ctrl+V`.
            let mut s = String::new();
            for ch in line.chars() {
                if ch.is_ascii_control() {
                    s.push('\x16');
                }
                s.push(ch);
            }
            keys.extend(text_keys(&s));
        } else {
            // In Normal mode a cursor on the last char is after it.
            let col = if !insert && line.get(col..).is_none_or(|s| s.chars().count() <= 1) {
                line.len()
            } else {
                col
            };
            let mut s = String::new();
            for ch in line.chars() {
                if ch.is_ascii_control() || matches!(ch, '"' | '\\') || !ch.is_ascii() {
                    for b in ch.encode_utf8(&mut [0; 4]).bytes() {
                        s.push_str(&format!("\\x{b:02x}"));
                    }
                } else {
                    s.push(ch);
                }
            }
            keys.push(KeyEvent::new(KeyCode::Function(233), KeyModifiers::NONE));
            keys.extend(text_keys(&format!("call setcmdline(\"{s}\", {})", col + 1)));
        }
        keys.push(KeyCode::Enter.into());
        // `nvim_feedkeys(keys, 'nt', ..)`: at the end of the typeahead, not mapped, typed.
        self.scripts
            .feedq
            .extend(keys.into_iter().map(|k| (k, true, true)));
        true
    }

    /// `open_cmdwin` of `Ctrl+F` on the command line: the line ends as with `Ctrl+C` (without going into the history) and the
    /// window opens once the typeahead is done (`loop_schedule_deferred`). True when the key was taken.
    pub(super) fn cmdline_open_cmdwin(&mut self) -> bool {
        let secret = self.input_line.as_ref().is_some_and(|i| i.secret);
        let kind = self.cmdline_type().filter(|t| matches!(t, ':' | '/' | '?'));
        let Some(kind) =
            kind.filter(|_| self.scripts.textlock == 0 && !secret && !self.cmdwin_in_curtab())
        else {
            self.beep_flush();
            return true;
        };
        let (text, pos) = (std::mem::take(self.line_buf()), self.line_pos);
        self.line_pos = 0;
        self.line_leave("\x03", true);
        self.cmdwin_pending = Some((kind, text, pos));
        true
    }

    /// `open_cmdwin_event`: the window `Ctrl+F` asked for, now that the keys are done.
    pub(super) fn run_cmdwin_pending(&mut self) {
        if let Some((kind, text, pos)) = self.cmdwin_pending.take() {
            self.open_cmdwin(kind, &text, pos);
        }
    }

    /// `q:`, `q/` and `q?` in Normal and Visual mode (`nv_q`): `[count]q:` is `:exmode`, Visual `q:` starts the line with `'<,'>`.
    pub(super) fn open_cmdwin_from_normal(&mut self, kind: char, count: Option<usize>) {
        if self.cmdwin_in_curtab() {
            return self.error(E1292);
        }
        if kind == ':' && count.is_some_and(|c| c > 0) {
            // `[count]q:`: Ex mode (`E565` on textlock).
            self.command("exmode");
            return;
        }
        let insert_range = kind == ':' && matches!(self.mode, Mode::Visual(_));
        // The new window shows another buffer: Visual mode ends (`win_enter` with another buffer).
        self.end_visual_mode();
        if insert_range {
            self.open_cmdwin(kind, "'<,'>", 4)
        } else {
            self.open_cmdwin(kind, "", 0)
        }
    }

    /// `check_text_or_curbuf_locked`: the text is locked (`E565`), or `FileChangedRO` runs and another buffer may not be
    /// edited (`curbuf_locked`, `E788`).
    pub(super) fn text_or_curbuf_locked(&mut self) -> bool {
        if self.scripts.textlock > 0 {
            self.error("E565: Not allowed to change text or change window");
            return true;
        }
        self.curbuf_locked()
    }

    /// `curbuf_locked`: `FileChangedRO` runs (`b_ro_locked`), another buffer may not be edited (`E788`).
    pub(super) fn curbuf_locked(&mut self) -> bool {
        if self.buf.ro_locked > 0 {
            self.error("E788: Not allowed to edit another buffer now");
            return true;
        }
        self.allbuf_locked()
    }
}
