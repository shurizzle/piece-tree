//! Ex mode: Neovim 0.13 `vim._core.exmode` (`exmode.lua`), `:exmode` and `[count]q:`. A command-line window that stays open
//! (`[Ex mode]`): Enter runs its line against the window Ex mode was entered from, the output comes back as `"` lines, the
//! current line is printed after a cursor move or a change, and the lines of a block (`:append`, `:function`, `:if`...) are
//! gathered until it is complete. `:visual` and the commands that quit end it.

use std::collections::HashSet;

use super::{
    Editor,
    cmdhist::HIST_CMD,
    mapping::{INSERT, K_LUA, MKey, MapBlock, NORMAL, Remap},
    script::Value,
};

/// The 'statuscolumn' of the window: `:`, a blank on a continuation line (`M._statuscolumn`).
pub(super) const STC: &str = "%#NonText#%{v:lua.require(\"vim._core.exmode\")._statuscolumn()}";
/// Its `%{}` item, which rim evaluates natively.
pub(super) const STC_ITEM: &str = "v:lua.require(\"vim._core.exmode\")._statuscolumn()";

/// The commands that end Ex mode before they run, in the window it was entered from (`exit_cmds`).
const EXIT_CMDS: &[&str] = &[
    "cquit", "exit", "quit", "quitall", "restart", "view", "visual", "wq", "wqall", "xall", "xit",
];

/// The state of `M.open` while Ex mode is on.
#[derive(Clone, Default)]
pub(super) struct ExMode {
    /// The window commands run in.
    pub caller: usize,
    /// The buffer of the Ex mode window.
    pub buf: usize,
    /// The first line of the command being typed (1-based).
    pub block_start: usize,
    /// The continuation lines of a block, for the 'statuscolumn' (`cont_lines`; kept after Ex mode ends, as the Lua module keeps it).
    pub cont_lines: HashSet<usize>,
}

/// `util.cmd_errmsg`: the message of an error of `nvim_exec2()` without the `Vim(cmd):` before it.
fn cmd_errmsg(err: &str) -> String {
    let err = err.split('\n').next().unwrap_or(err);
    let after_vim = |s: &str| {
        s.trim_start_matches([' ', '\t', '\n', '\r', '\x0b', '\x0c'])
            .to_string()
    };
    // `Vim%b():%s*(.*)`: the first `Vim` followed by balanced parentheses and a colon.
    let mut from = 0;
    while let Some(i) = err[from..].find("Vim(") {
        let start = from + i + 3;
        let mut depth = 0;
        let mut end = None;
        for (j, c) in err[start..].char_indices() {
            match c {
                '(' => depth += 1,
                ')' => {
                    depth -= 1;
                    if depth == 0 {
                        end = Some(start + j + 1);
                        break;
                    }
                }
                _ => {}
            }
        }
        if let Some(e) = end
            && err[e..].starts_with(':')
        {
            return strip_lua(&after_vim(&err[e + 1..]));
        }
        from = start;
    }
    if let Some(i) = err.find("Vim:") {
        return strip_lua(&after_vim(&err[i + 4..]));
    }
    // `^.-:%d+:%s*`: a `file:line:` in front.
    let b = err.as_bytes();
    for (i, _) in err.match_indices(':') {
        let digits = b[i + 1..].iter().take_while(|c| c.is_ascii_digit()).count();
        if digits > 0 && b.get(i + 1 + digits) == Some(&b':') {
            return strip_lua(&after_vim(&err[i + 2 + digits..]));
        }
    }
    strip_lua(err)
}

fn strip_lua(s: &str) -> String {
    s.strip_prefix("Lua:")
        .map_or(s, |r| r.trim_start())
        .to_string()
}

impl Editor {
    /// `ex_normal_busy`: inside `:normal`, a menu item or `feedkeys(.., 'x')` without `!`.
    pub(super) fn ex_normal_busy(&self) -> bool {
        self.exec_normal > self.exec_dangerous
    }

    /// `main()` with `-e`/`-E`: the cursor goes to the last line after the windows are made.
    pub fn exmode_start_cursor(&mut self) {
        (self.win.line, self.win.col) = (self.line_count().saturating_sub(1), 0);
        self.win.want_set = true;
    }

    /// `ex_exmode`: Ex mode cannot run inside `:normal` or `:global`; the rest of the command is dropped.
    pub(super) fn ex_exmode(&mut self) {
        if self.ex_normal_busy() || self.scripts.global_busy {
            self.tb.clear();
            self.scripts.feedq.clear();
            self.flush_typeahead = true;
            return;
        }
        self.exmode_open();
    }

    /// `M.open`: the command-line window as `[Ex mode]`, Enter mapped to `M.run` in Normal and Insert mode, Insert mode started.
    fn exmode_open(&mut self) {
        let caller = self.win.id;
        self.open_cmdwin(':', "", 0);
        if self.win.id == caller {
            return;
        }
        self.buf.title = Some("[Ex mode]");
        self.buf_set_name("[Ex mode]");
        let block_start = self.line_count();
        self.exmode = Some(ExMode {
            caller,
            buf: self.buf.id,
            block_start,
            cont_lines: HashSet::new(),
        });
        self.command(&format!(
            "setlocal statuscolumn={}",
            STC.replace(' ', "\\ ").replace('"', "\\\"")
        ));
        // `nvim_echo(.., true, {})`: kept in the history, `:filter` does not drop it.
        self.msg_id_next += 1;
        let filter = self.scripts.cmod_filter.take();
        self.info_whole("Entering Ex mode.  Type \"visual\" to go to Normal mode.".into());
        self.scripts.cmod_filter = filter;
        // `vim.keymap.set({'n', 'i'}, {'<CR>', '<NL>'}, run, {buffer = buf})`: noremap, the callback is `K_LUA`; its `mods` say which
        // of the four Lua functions it stands for in a listing.
        let (sid, lnum) = (0, 0);
        for (i, (mode, lhs)) in [(NORMAL, 13), (NORMAL, 10), (INSERT, 13), (INSERT, 10)]
            .into_iter()
            .enumerate()
        {
            let rhs = vec![MKey {
                code: K_LUA,
                mods: i as u32,
            }];
            let mp = MapBlock {
                lhs: vec![MKey::ch(char::from(lhs))],
                rhs,
                mode,
                noremap: Remap::None,
                nowait: false,
                expr: false,
                silent: false,
                orig_rhs: String::new(),
                alt: None,
                abbr: false,
                desc: None,
                simplified: false,
                sid,
                lnum,
            };
            let _ = self.buf.maps.define(mode, mp, false);
        }
        // `nvim_feedkeys('i', 'ni')`: before the keys already typed, so `1q:cmd<CR>` types `cmd` into the window.
        self.ins_typebuf(&[MKey::ch('i')], Remap::None);
    }

    /// `K_LUA` of the mappings of `M.open`: `run`.
    pub(super) fn exmode_lua(&mut self) {
        if self.exmode.as_ref().is_some_and(|x| x.buf == self.buf.id) {
            self.exmode_run();
        }
    }

    /// `insert_check` after a key: `:stopinsert` ran, Insert mode ends as with Esc (no repeat count), unless completion is active.
    pub(super) fn may_stop_insert(&mut self) {
        if !self.stop_insert_mode {
            return;
        }
        if self.mode != super::Mode::Insert {
            // `edit()` clears it when Insert mode starts again.
            self.stop_insert_mode = false;
        } else if !self.ins_compl_active() {
            self.stop_insert_mode = false;
            self.insert_repeat.0 = 1;
            self.leave_insert();
        }
    }

    /// The `<Lua N: ...>` a listing of the mappings shows for `K_LUA` (`mods`, as `exmode_open` and `install_default_maps` gave them).
    // shortcut: the numbers are the ones `nvim --clean` 0.13 gives the Lua functions of the first Ex mode and of `defaults.lua`, when a listing needs them.
    pub(super) fn lua_ref_name(mods: u32) -> &'static str {
        [
            "<Lua 71: vim/_core/exmode:120>",
            "<Lua 83: vim/_core/exmode:120>",
            "<Lua 82: vim/_core/exmode:120>",
            "<Lua 84: vim/_core/exmode:120>",
            "<Lua 6: vim/_core/defaults:111>",
            "<Lua 9: vim/_core/defaults:114>",
        ][mods as usize % 6]
    }

    /// The window is closed or Ex mode ended: the state goes (`cont_lines` stays).
    pub(super) fn exmode_end(&mut self) {
        if let Some(x) = self.exmode.as_mut() {
            x.buf = 0;
        }
    }

    /// `M._statuscolumn`.
    pub(super) fn exmode_stc(&self) -> String {
        let lnum = match self.vim_vars.borrow().get("lnum") {
            Some(Value::Int(n)) => *n as usize,
            _ => 0,
        };
        if self
            .exmode
            .as_ref()
            .is_some_and(|x| x.cont_lines.contains(&lnum))
        {
            " ".into()
        } else {
            ":".into()
        }
    }

    /// `run`: Enter in the Ex mode window.
    fn exmode_run(&mut self) {
        let Some(mut x) = self.exmode.clone() else {
            return;
        };
        if self.window_by_id(x.caller).is_none() && self.win.id != x.caller {
            // The window commands run in is gone: Ex mode ends.
            self.cmdwin_cleanup(true);
            return;
        }
        let mut line = self.buf.doc.text().line(self.win.line).into_owned();
        let lnum = self.win.line + 1;
        if lnum >= x.block_start {
            let block: Vec<String> = (x.block_start - 1..lnum)
                .map(|l| self.buf.doc.text().line(l).into_owned())
                .collect();
            if !self.block_complete(&block) {
                if let Some(s) = self.exmode.as_mut() {
                    s.cont_lines.insert(lnum + 1);
                }
                self.set_buffer_lines(
                    self.buf.id,
                    lnum as i64,
                    true,
                    &Value::list(vec![Value::Str("".into())]),
                );
                (self.win.line, self.win.col) = (lnum, 0);
                self.win.want_set = true;
                return;
            }
            line = block.join("\n");
        }
        let first = line.split('\n').next().unwrap_or("").to_string();
        let parsed = self.nvim_parse_cmd(&first);
        if let Some((cmd, has_args)) = &parsed
            && !line.contains('\n')
            && EXIT_CMDS.contains(&cmd.as_str())
        {
            self.history.init(self.buf.opts.history);
            self.history.add(HIST_CMD, &line, '\0', None);
            self.cmdwin_cleanup(true);
            self.exmode_end();
            self.command("stopinsert");
            if !matches!(cmd.as_str(), "visual" | "view") || *has_args {
                // `pcall(vim.cmd, line)`: the error is echoed (`util.echo_err`).
                if let Err(m) = self.exmode_exec(&line, false) {
                    self.exmode_echo_err(cmd_errmsg(&m));
                }
            }
            return;
        }
        let mut out: Vec<String> = Vec::new();
        // `vim.split(text, '\n', {trimempty = true})`: empty items go at both ends only.
        let put = |out: &mut Vec<String>, text: &str| {
            out.extend(
                text.trim_matches('\n')
                    .split('\n')
                    .filter(|_| !text.trim_matches('\n').is_empty())
                    .map(|l| format!("\" {l}")),
            )
        };
        let (prev_lnum, prev_tick) = self.with_window(x.caller, |e| (e.win.line, e.tick()));
        if line.is_empty() {
            // An empty line goes one line down (POSIX ex `+`); it is printed below.
            let at_end = self.with_window(x.caller, |e| {
                if e.win.line + 1 >= e.line_count() {
                    return true;
                }
                (e.win.line, e.win.col) = (e.win.line + 1, 0);
                e.win.want_set = true;
                false
            });
            if at_end {
                put(&mut out, "E501: At end-of-file");
            }
        } else {
            let r = self.with_window(x.caller, |e| e.exmode_exec(&line, true));
            match r {
                Ok(s) => put(&mut out, &s),
                Err(m) => put(&mut out, &cmd_errmsg(&m)),
            }
            self.history.init(self.buf.opts.history);
            self.history.add(HIST_CMD, &line, '\0', None);
        }
        if self.window_by_id(x.caller).is_none() && self.win.id != x.caller {
            // The command closed the window (`:close`): Ex mode goes on with another one, or the editor quits.
            let all: Vec<usize> = (0..self.tabs.len())
                .flat_map(|t| self.tab_win_list(t))
                .chain(self.win_list())
                .collect();
            let mut wins: Vec<usize> = Vec::new();
            for w in all {
                if !wins.contains(&w) && self.win_buf(w) != x.buf {
                    wins.push(w);
                }
            }
            wins.sort_unstable();
            let Some(&w) = wins.first() else {
                self.command("quit");
                return;
            };
            x.caller = w;
            if let Some(s) = self.exmode.as_mut() {
                s.caller = w;
            }
        }
        // The current line is printed after a cursor move or a change, unless the command printed something.
        let typed_text = parsed
            .as_ref()
            .is_some_and(|(c, _)| matches!(c.as_str(), "append" | "insert" | "change"));
        let (cur, tick, text) = self.with_window(x.caller, |e| {
            (
                e.win.line,
                e.tick(),
                e.buf.doc.text().line(e.win.line).into_owned(),
            )
        });
        if out.is_empty()
            && !typed_text
            && (parsed.as_ref().is_some_and(|(c, _)| c.is_empty())
                || cur != prev_lnum
                || tick != prev_tick)
        {
            put(&mut out, &text);
        }
        out.push(String::new());
        let last = self.line_count() as i64;
        self.set_buffer_lines(
            self.buf.id,
            last,
            true,
            &Value::list(out.into_iter().map(|l| Value::Str(l.into())).collect()),
        );
        let block_start = self.line_count();
        if let Some(s) = self.exmode.as_mut() {
            s.block_start = block_start;
        }
        (self.win.line, self.win.col) = (block_start - 1, 0);
        self.win.want_set = true;
    }

    /// `b:changedtick` of the current buffer.
    fn tick(&mut self) -> u64 {
        self.buf.sync_tick();
        self.buf.changedtick
    }

    /// `block_complete`: whether `lines` need no more lines (`:append` text up to `.`, a `:function` body, a here document, a block):
    /// they are run skipped (`if v:false`... `endif`) and the reader is asked for one more when the block is still open.
    fn block_complete(&mut self, lines: &[String]) -> bool {
        if self
            .nvim_parse_cmd(&lines[0])
            .is_some_and(|(c, _)| matches!(c.as_str(), "append" | "insert" | "change"))
        {
            return lines[1..].iter().any(|l| l == ".");
        }
        // A last item no line of a block is: when the reader gets to it the construct is still open.
        const SENTINEL: &str = "\u{1}exmode-eof";
        let mut feed = vec![Value::Str("if v:false".into())];
        feed.extend(lines.iter().map(|l| Value::Str(l.as_str().into())));
        feed.push(Value::Str("endif".into()));
        feed.push(Value::Str(SENTINEL.into()));
        let n = feed.len();
        let list = Value::list(feed);
        let Value::List(l) = &list else { return true };
        // `vim._with({silent = true, emsg_silent = true})` (which is also a `TRY_WRAP`).
        let save_silent_col = self.msgs.silent_col;
        self.scripts.msg_silent += 1;
        self.scripts.emsg_silent += 1;
        let next = std::rc::Rc::new(std::cell::Cell::new(0));
        let ((), _) = self.try_wrap(|e| {
            e.scripts.list_cookies.push((l.clone(), next.clone()));
            e.scripts.next_base = Some(super::script::docmd::ReaderBase::List(
                e.scripts.list_cookies.len() - 1,
            ));
            e.do_cmdline(None, false, false, false);
            e.scripts.list_cookies.pop();
        });
        self.scripts.msg_silent -= 1;
        self.scripts.emsg_silent -= 1;
        // The probe wrote nothing that stays: the next message starts at column 0.
        self.msgs.silent_col = save_silent_col;
        next.get() < n
    }

    /// `nvim_exec2(line, {output = output})` with its `TRY_WRAP`: the output, or the error as the API gives it.
    pub(super) fn exmode_exec(&mut self, line: &str, output: bool) -> Result<String, String> {
        self.exec_impl("nvim_exec2()", line, output)
    }

    /// `exec_impl`: `line` sourced as `name`.
    pub(super) fn exec_impl(
        &mut self,
        name: &str,
        line: &str,
        output: bool,
    ) -> Result<String, String> {
        self.exec_capture(output, |e| {
            e.source_string(name, line);
        })
    }

    /// `TRY_WRAP` around `run`, its messages captured when `output` is set (`nvim_exec2()`, `nvim_cmd()`).
    pub(in crate::editor) fn exec_capture(
        &mut self,
        output: bool,
        run: impl FnOnce(&mut Self),
    ) -> Result<String, String> {
        let (out, err) = self.try_wrap(|e| {
            if !output {
                run(e);
                return String::new();
            }
            let save_silent = e.scripts.msg_silent;
            let saved_cap = e.msgs.cap.replace(String::new());
            // `msg_col` before (as `execute()` keeps it): put back, since nothing should have been written.
            let (save_col, save_silent_col) =
                (e.msgs.start_col.max(e.msgs.redir_col), e.msgs.silent_col);
            e.scripts.msg_silent += 1;
            // Prevents leading spaces.
            (e.msgs.start_col, e.msgs.silent_col) = (0, 0);
            run(e);
            e.scripts.msg_silent = save_silent;
            (e.msgs.start_col, e.msgs.silent_col) = (save_col, save_silent_col);
            std::mem::replace(&mut e.msgs.cap, saved_cap).unwrap_or_default()
        });
        if let Some(m) = err {
            return Err(m);
        }
        // A capture of one byte is no output; `:redir` puts a newline first (`:echon` does not).
        if out.len() <= 1 {
            return Ok(String::new());
        }
        Ok(out.strip_prefix('\n').map_or(out.clone(), str::to_string))
    }

    /// `try_enter`/`try_leave` (`TRY_WRAP`): errors are thrown as exceptions while `f` runs; the message of the first one, or of the
    /// exception nothing caught.
    pub(in crate::editor) fn try_wrap<R>(
        &mut self,
        f: impl FnOnce(&mut Self) -> R,
    ) -> (R, Option<String>) {
        let s = &mut self.scripts;
        let saved = (
            s.current_exception.take(),
            s.msg_list.replace(Vec::new()),
            s.did_throw,
            s.need_rethrow,
            s.did_emsg,
        );
        (s.did_throw, s.need_rethrow, s.did_emsg) = (false, false, false);
        s.trylevel += 1;
        let r = f(self);
        let s = &mut self.scripts;
        s.trylevel -= 1;
        s.did_emsg = false;
        s.force_abort = false;
        let mut err = None;
        if let Some(m) = s.msg_list.as_ref().and_then(|l| l.first()) {
            err = Some(format!(
                "Vim:{}",
                m.throw_msg.clone().unwrap_or_else(|| m.msg.clone())
            ));
        } else if s.did_throw || s.need_rethrow {
            if let Some(ex) = s.current_exception.clone() {
                let ex = ex.borrow();
                err = Some(match (ex.throw_name.is_empty(), ex.throw_lnum) {
                    (true, _) => ex.value.to_string(),
                    (false, 0) => format!("{}: {}", ex.throw_name, ex.value),
                    (false, l) => format!("{}, line {l}: {}", ex.throw_name, ex.value),
                });
            }
            self.discard_current_exception();
        }
        let s = &mut self.scripts;
        (
            s.current_exception,
            s.msg_list,
            s.did_throw,
            s.need_rethrow,
            s.did_emsg,
        ) = saved;
        (r, err)
    }

    /// `util.echo_err`: `nvim_echo(.., true, {err = true})`.
    fn exmode_echo_err(&mut self, text: String) {
        self.msg_id_next += 1;
        if self.scripts.trylevel > 0 {
            let keep = self.buf.opts.msg_history;
            self.capture_msg("", false);
            self.msgs.hist_add_error(text.clone(), keep);
        }
        self.error(text);
    }
}

#[cfg(test)]
mod tests {
    #[test]
    fn cmd_errmsg_strips_the_api_prefix() {
        assert_eq!(
            super::cmd_errmsg("Vim(echo):E121: Undefined variable: x"),
            "E121: Undefined variable: x"
        );
        assert_eq!(
            super::cmd_errmsg("Vim:E492: Not an editor command: foo"),
            "E492: Not an editor command: foo"
        );
        assert_eq!(
            super::cmd_errmsg("nvim_exec2(), line 1: x"),
            "nvim_exec2(), line 1: x"
        );
        assert_eq!(super::cmd_errmsg("file.lua:12: Lua: boom"), "boom");
    }
}
