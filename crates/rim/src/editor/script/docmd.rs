//! Running command lines and scripts: Neovim's `do_cmdline` and `do_one_cmd` (`ex_docmd.c`),
//! `getsourceline` and `do_source` (`runtime.c`), and the error header of `emsg` (`message.c`).
//!
//! Not ported yet, with the commands that need them: reading further lines for a command
//! (`get_loop_line`, `:function`, `:append`), `:try` and exceptions, `:silent`.

use super::value::RcStr;
use std::{collections::HashMap, fs, path::PathBuf};

use super::{
    Res, Vars,
    cmdline::{self, BANG, EXTRA, NEEDARG, RANGE, TRLBAR, WHOLEFOLD, XFILE, ZEROR, skipwhite},
    cstack::{
        CSF_ACTIVE, CSF_FINALLY, CSF_FOR, CSF_TRY, CSF_WHILE, CSL_HAD_CONT, CSL_HAD_ENDLOOP,
        CSL_HAD_FINA, CSL_HAD_LOOP, Cstack, rewind_conditionals,
    },
    range::AddrType,
};
use crate::editor::{
    Editor,
    ex::{Addr, Base, LineRange, abbr},
};

/// The lines of a file being sourced (`source_cookie_T`).
pub(super) struct SourceCookie {
    /// The physical lines, each with its newline when it has one.
    lines: Vec<String>,
    pos: usize,
    /// A line read ahead to see whether it continues the one before.
    nextline: Option<String>,
    pub(super) sourcing_lnum: usize,
    pub finished: bool,
}

impl Frame {
    /// `SOURCING_NAME`: what the entry of the execution stack is called (the file, the function).
    pub(in crate::editor) fn sourcing_name(&self) -> String {
        self.name.to_string()
    }

    /// The report of an exception that was thrown at `name` (`estack_push(ETYPE_EXCEPT, ..)`).
    pub(super) fn except(name: RcStr, lnum: usize) -> Self {
        Frame {
            kind: FrameKind::Except,
            name,
            lnum,
            cookie: SourceCookie::new(""),
        }
    }

    /// A modeline on line `lnum` being applied (`estack_push(ETYPE_MODELINE, "modelines", lnum)`).
    pub(in crate::editor) fn modeline(lnum: usize) -> Self {
        Frame {
            kind: FrameKind::Modeline,
            name: "modelines".into(),
            lnum,
            cookie: SourceCookie::new(""),
        }
    }

    /// Autocommands that start to run (`estack_push(ETYPE_AUCMD, NULL, 0)`).
    pub(super) fn aucmd() -> Self {
        Frame {
            kind: FrameKind::Aucmd,
            name: "".into(),
            lnum: 0,
            cookie: SourceCookie::new(""),
        }
    }

    /// A call of the function `name` (`estack_push_ufunc` with line 1).
    pub(super) fn new_func(name: RcStr) -> Self {
        Frame {
            kind: FrameKind::Func,
            name,
            lnum: 1,
            cookie: SourceCookie::new(""),
        }
    }
}

impl SourceCookie {
    fn new(text: &str) -> Self {
        Self {
            lines: text.split_inclusive('\n').map(str::to_string).collect(),
            pos: 0,
            nextline: None,
            sourcing_lnum: 0,
            finished: false,
        }
    }

    /// The lines of a buffer (no newlines), the first being line `first_lnum + 1`.
    fn from_lines(lines: Vec<String>, first_lnum: usize) -> Self {
        Self {
            lines,
            pos: 0,
            nextline: None,
            sourcing_lnum: first_lnum,
            finished: false,
        }
    }

    /// `get_one_sourceline`: a line, without its newline unless that is escaped by `Ctrl-V`.
    fn get_one_sourceline(&mut self) -> Option<String> {
        self.sourcing_lnum += 1;
        let mut buf = String::new();
        let mut have_read = false;
        while self.pos < self.lines.len() {
            buf.push_str(&self.lines[self.pos]);
            self.pos += 1;
            have_read = true;
            if buf.ends_with('\n') {
                let b = buf.as_bytes();
                let len = b.len() as i64;
                let mut c = len - 2;
                while c >= 0 && b[c as usize] == 0x16 {
                    c -= 1;
                }
                if (len & 1) != (c & 1) {
                    // An escaped newline: the line goes on.
                    self.sourcing_lnum += 1;
                    continue;
                }
                buf.pop();
            }
            break;
        }
        have_read.then_some(buf)
    }

    /// `getsourceline`: the next line; with `do_concat` the `\` lines after it are joined (one line is read ahead then).
    fn getsourceline(&mut self, do_concat: bool) -> Option<String> {
        let mut line = if self.finished {
            None
        } else if let Some(n) = self.nextline.take() {
            self.sourcing_lnum += 1;
            Some(n)
        } else {
            self.get_one_sourceline()
        }?;
        if !do_concat {
            return Some(line);
        }
        self.sourcing_lnum -= 1;
        self.nextline = self.get_one_sourceline();
        let continues = |l: &str| {
            let p = skipwhite(l);
            p.starts_with('\\') || p.starts_with("\"\\ ")
        };
        if self.nextline.as_deref().is_some_and(continues) {
            while let Some(n) = self.nextline.as_deref() {
                // `concat_continued_line`
                let l = skipwhite(n);
                if !l.starts_with("\"\\ ") {
                    if l.is_empty() || !l.starts_with('\\') {
                        break;
                    }
                    line.push_str(&l[1..]);
                }
                self.nextline = self.get_one_sourceline();
            }
        }
        Some(line)
    }
}

/// Where the lines a command reads (`ea_getline`) come from: the state of one `do_cmdline` (`cmd_loop_cookie` and the
/// `lines_ga` of Neovim).
pub(super) struct Reader {
    /// The lines kept for `:while` and `:for` to run again, with their line numbers (`lines_ga`).
    pub lines: Vec<(String, usize)>,
    pub current_line: usize,
    /// `cmd_getline == get_loop_line`: the command reads through `lines`.
    pub loop_getline: bool,
    /// `cmd_loop_cookie.repeating`: the lines are replayed, not read.
    pub repeating: bool,
    /// What `get_loop_line` and a plain command read from when `lines` has nothing more (`fgetline`).
    pub base: ReaderBase,
}

pub(in crate::editor) enum ReaderBase {
    /// The items of the List of `execute()` number `i` of `State::list_cookies` (`get_list_line`).
    List(usize),
    /// The lines of the user function call number `i` of `State::calls` (`get_func_line`).
    Func(usize),
    /// A typed command line: nothing can be read (`getexline` is not supported).
    None,
    /// The file being sourced (`getsourceline`).
    Source,
    /// The reader of the `do_cmdline` that called this one (`:execute` passes its `ea_getline`).
    Outer,
    /// The autocommands being run, number `i` of `Autocmds::apcs` (`getnextac`).
    Aucmd(usize),
}

/// One entry of the execution stack (`estack_T`): a script being sourced.
/// What an entry of the execution stack is (`etype_T`).
#[derive(Clone, Copy, PartialEq)]
pub(in crate::editor) enum FrameKind {
    Script,
    Func,
    /// An uncaught exception being reported (`ETYPE_EXCEPT`): named by where it was thrown.
    Except,
    /// The modeline being applied (`ETYPE_MODELINE`).
    Modeline,
    /// Autocommands being run (`ETYPE_AUCMD`): named by the event and the pattern, nameless between patterns.
    Aucmd,
}

pub(in crate::editor) struct Frame {
    pub(super) kind: FrameKind,
    pub(super) name: RcStr,
    /// The line being executed (`SOURCING_LNUM`); of an entry below the top, the line that sourced
    /// the next.
    pub(in crate::editor) lnum: usize,
    pub(super) cookie: SourceCookie,
}

/// What the scripts of the editor keep: their `s:` variables, the files being sourced, the state
/// of the error messages.
#[derive(Default)]
pub(in crate::editor) struct State {
    /// `s:` variables of each script; 0 is for the commands typed.
    pub vars: Vec<Vars>,
    pub(super) ids: HashMap<PathBuf, usize>,
    /// The script `s:` means now.
    pub cur: usize,
    pub(in crate::editor) stack: Vec<Frame>,
    /// `did_emsg`: an error was reported since the last line was read (or since the start of the
    /// innermost `do_cmdline`).
    pub did_emsg: bool,
    /// `echo_hl_id`: the group `:echohl` set, for `:echo`, `:echon`, `:echomsg` and the prompt of `input()`.
    pub echo_hl: usize,
    /// `did_emsg++` of `emsg_multiline`: every error counts, where the flag above is only set (and cleared by `do_cmdline`).
    pub emsg_count: u64,
    /// `starting == 0`: the init file and the files of the command line are loaded (`has('vim_starting')` is true until then).
    pub started: bool,
    pub did_endif: bool,
    /// `do_cmdline` nesting (`cmdline_call_depth`).
    pub depth: usize,
    /// The `Reader` of each `do_cmdline` running, the innermost last.
    pub(super) readers: Vec<Reader>,
    /// `*eap->cmdlinep`: the whole command line the running command came from (a `trim` here document needs its indent).
    pub cmdlinep: String,
    /// The user functions (`func_hashtab`), by name.
    pub funcs: super::userfunc::Funcs,
    /// Every function by its number (`UFunc::id`), also the ones a redefinition or `:delfunction` took out of `funcs`.
    pub func_ids: HashMap<usize, std::rc::Rc<super::userfunc::UFunc>>,
    pub last_func_id: usize,
    /// `get_lambda_name`: the number of the last lambda.
    pub last_lambda: usize,
    /// `func_nr`: the number of the last function that went in a Dictionary (its name).
    pub last_dict_func: usize,
    /// `trylevel`: the `:try` conditionals open, over all the nested `do_cmdline`s.
    pub trylevel: usize,
    /// `DOCMD_NOWAIT` for the next outermost `do_cmdline` (`nvim_command()`, `do_cmdline_cmd`): its messages do not go below each
    /// other and nothing holds a hit-enter prompt back.
    pub nowait: bool,
    /// The outermost `do_cmdline` running was not `DOCMD_NOWAIT`: it holds the hit-enter prompts back (`no_wait_return`).
    pub wait_held: bool,
    /// `callback_depth`: the callbacks running (timers; `state()` has one `c` each, at most three).
    pub callback_depth: usize,
    /// An exception is being thrown, and which (`did_throw`, `current_exception`).
    pub did_throw: bool,
    pub current_exception: Option<super::exceptions::ExRef>,
    /// An uncaught exception of the command that ran is thrown again in the `do_cmdline` that called it; `:return` or
    /// `:finish` of a nested one must find the conditionals of the outer.
    pub need_rethrow: bool,
    pub check_cstack: bool,
    /// An error under `abort`, a throw not caught: everything but finally clauses is cancelled.
    pub force_abort: bool,
    pub cause_abort: bool,
    pub suppress_errthrow: bool,
    /// The messages of the command that runs, to be thrown (`msg_list`).
    pub msg_list: Option<Vec<super::exceptions::Msg>>,
    /// The message that comes next is the one to throw if there are several (`emsg_severe`).
    pub emsg_severe: bool,
    /// The exceptions that were caught, the one of the innermost catch clause last.
    pub caught_stack: Vec<super::exceptions::ExRef>,
    /// What `trans_function_name` found about a Dictionary item.
    pub fudi: super::userfunc::FuncDict,
    /// `eval_lavars_used`: set while a lambda is skipped over; true when it uses a local variable or argument.
    pub lavars: Option<bool>,
    /// A term of the expression being evaluated has a value (see the value of a lambda that fails).
    pub eval_progress: bool,
    /// `current_sctx.sc_seq`: which run of the script this is (a script sourced again is another run), and the last one given.
    pub cur_seq: usize,
    pub last_seq: usize,
    /// A function typed at the prompt that waits for the lines of its body.
    pub pending_func: Option<super::userfunc::PendingFunc>,
    /// The running calls of user functions, the innermost last (`current_funccal`).
    pub calls: Vec<super::userfunc::FuncCall>,
    /// The line source the next `do_cmdline` reads from, when it is not the file being sourced (`get_func_line`).
    pub(in crate::editor) next_base: Option<ReaderBase>,
    /// `'maxfuncdepth'`.
    pub maxfuncdepth: usize,
    /// `eap->line1` and `line2` of the `:call` that runs: `a:firstline` and `a:lastline`.
    pub call_range: (usize, usize),
    /// The range of the `:call` being run, for the function it calls first.
    pub call_range_cmd: Option<(usize, usize)>,
    /// A `range` function was called: `:call` calls it once for the whole range (`doesrange`).
    pub does_range: bool,
    /// A here document typed at the prompt that waits for its lines.
    pub pending_here: Option<super::heredoc::PendingHeredoc>,
    /// A typed `:append`, `:insert` or `:change` that waits for its lines.
    pub pending_append: Option<super::append::AppendState>,
    /// `eap->nextcmd` a command sets itself while it runs (a here document in a string).
    pub nextcmd: Option<String>,
    /// The running `do_cmdline` reads a sourced file (`getline_equal(.., getsourceline)`).
    pub sourcing: bool,
    /// `DOCMD_VERBOSE`: errors of `do_one_cmd` are followed by the command line.
    pub(in crate::editor) verbose: bool,
    /// `msg_silent` (`:silent`: messages are not shown) and `emsg_silent` (`:silent!`: errors are
    /// not shown and do not end the line).
    pub msg_silent: u32,
    pub emsg_silent: u32,
    /// `cmdmod.cmod_flags & CMOD_HIDE` of the command being run.
    pub cmod_hide: bool,
    /// `CMOD_CONFIRM` of the command being run (`:confirm`): a changed buffer that would be abandoned asks (`dialog_changed`).
    pub cmod_confirm: bool,
    /// `CMOD_LOCKMARKS` of the command being run (`:lockmarks`): `'[`/`']` and the marks that follow lines stay where they are.
    pub cmod_lockmarks: bool,
    /// `CMOD_KEEPJUMPS` of the command being run (`:keepjumps`): `setpcmark` does nothing, `'.`, `'^` and the change list stay.
    pub cmod_keepjumps: bool,
    /// `cmdmod.cmod_filter_regmatch` and `cmod_filter_force` of the command being run (`message_filtered`).
    pub cmod_filter: Option<(regex::Regex, bool)>,
    /// `CMOD_BROWSE` (`:browse`) of the command being run.
    pub cmod_browse: bool,
    /// `:view` and `:sview` are running: `readonlymode`, so a file read is 'readonly' (its message has it).
    pub view_cmd: bool,
    /// `CMOD_NOSWAPFILE`: no swap file for the buffers this command opens (`ml_open`).
    pub cmod_noswapfile: bool,
    /// `sandbox`: `:sandbox`, or a function defined in it, is running: what could do harm is refused (`E48`).
    pub sandbox: u32,
    /// `secure`: the command of a tags file is running (1); 2 once it tried something `check_secure` refuses (`E12`).
    pub secure: u8,
    /// `cmdmod.cmod_split` of the command being run (`cmdline::WSP_*`).
    pub cmod_split: u8,
    /// `cmdmod.cmod_tab`: `:{N}tab`, the tab page number plus one (0: none).
    pub cmod_tab: i64,
    /// `eap->line2` of `:{N}split`, `:{N}new` and their `v` forms, when there is a count: the size `win_split()` gets (0: half).
    pub ea_size: usize,
    /// `emsg_noredir`: an error under `:silent!` is not written to a redirection either (`execute()`).
    pub emsg_noredir: bool,
    /// The Lists `execute()` runs line by line: the List and the index of the next item (`GetListLineCookie`), kept in `for_watch` like a `:for` does.
    pub list_cookies: Vec<(super::value::List, std::rc::Rc<std::cell::Cell<usize>>)>,
    /// `emsg_skip`: while a command is only being walked over (to find where it ends) its errors are not given.
    pub emsg_skip: u32,
    /// `textlock`: while an `<expr>` mapping is evaluated the text and the windows may not change.
    pub textlock: u32,
    /// The matches the `\=` expressions being evaluated are for, the innermost last (`rsm`, saved by a nested `substitute()`).
    pub submatch: Vec<super::statefuncs::SubMatch>,
    /// `expr_map_lock`: an `<expr>` mapping or abbreviation is evaluated, `:normal` is refused.
    pub expr_map_lock: u32,
    /// `tv_equal_recurse_limit`.
    pub equal_limit: usize,
    /// `global_busy`: a `:global` runs its commands; their reports come once at the end.
    pub global_busy: bool,
    /// `listcmd_busy`: `:argdo`, `:bufdo`, `:windo` or `:tabdo` runs its command; the jumps it makes leave no `''` mark.
    pub listcmd_busy: bool,
    /// `msg_listdo_overwrite`: the same commands run; a file message does not overwrite the output of the command ('shortmess' `O`).
    pub listdo_overwrite: u32,
    /// `global_need_beginline`: a `:s` ran inside `:global`, which ends with the cursor on the first non-blank.
    pub global_need_beginline: bool,
    /// `called_emsg`: errors given so far, also when they were not shown (`:silent!`).
    pub called_emsg: usize,
    /// `in_assert_fails`: `assert_fails()` runs its command; the first error is kept with where it was given
    /// (`emsg_assert_fails_msg`, `_lnum`, `_context`).
    pub in_assert_fails: bool,
    pub emsg_assert_fails: Option<(String, usize, String)>,
    /// An error was given while `:global` ran its commands: `emsg` makes `global_busy` 2 and `global_exe` stops.
    pub global_error: bool,
    /// `sub_nsubs` and `sub_nlines`: what the `:s` of the command line (or of a `:global`) changed so far.
    pub sub_nsubs: usize,
    pub sub_nlines: usize,
    /// `KeyTyped`: the command line comes from the user, not from a script.
    pub typed: bool,
    /// The command that ran ends its line (an `:unlet` whose lvalue failed): no command after it.
    pub drop_next: bool,
    /// Keys a command put into the typeahead (`:put .`), typed once the outermost command line is done.
    pub stuffed: Vec<(Option<&'static str>, Vec<crate::keys::KeyEvent>)>,
    /// Keys `feedkeys()` queued without the 'x' flag, run by the next call that has it.
    pub feedq: Vec<(crate::keys::KeyEvent, bool, bool)>,
    /// The register, count and flags `do_one_cmd` read for the command that runs (`eap->regname`, the count, `eap->flags`).
    pub ea: cmdline::Prefix,
    /// What follows the argument of the command that runs, up to the end of its line (`| echo 1`): a message that quotes
    /// its argument by pointer shows it too (`E716: Key not present in Dictionary: "zz | echo 1"`).
    pub arg_rest: String,
    /// The `:for` loops over a List (its address) with the index of the item they take next.
    pub for_watch: Vec<(usize, std::rc::Weak<std::cell::Cell<usize>>)>,
    /// `eval7`'s `recurse`: how deep the expression being evaluated nests.
    pub(super) expr_depth: usize,
    /// A command asked to quit.
    pub quitting: bool,
    /// `last_sourcing_name` and `last_sourcing_lnum` of `message.c`.
    pub(super) last_name: Option<RcStr>,
    last_lnum: usize,
    /// The last error that named its place was the report of an uncaught exception.
    pub(super) last_was_except: bool,
}

impl State {
    pub fn new() -> Self {
        Self {
            vars: vec![super::new_vars()],
            maxfuncdepth: 100,
            ..Self::default()
        }
    }

    /// `reset_last_sourcing`: the next error names its file and line again.
    pub fn reset_last_sourcing(&mut self) {
        self.last_name = None;
        self.last_lnum = 0;
        self.last_was_except = false;
    }

    /// `estack_sfile(ESTACK_NONE)`: `a[3]..b`.
    pub(super) fn chain_string(&self) -> String {
        self.chain_string_with(false)
    }

    /// `estack_sfile`: `stack` also gives the line of the last entry (`<stack>`).
    pub(super) fn chain_string_with(&self, stack: bool) -> String {
        // `estack_sfile`: "function One[123]..Two[456]..Three": the type is named when it changes (a script that follows a
        // function is "script a.vim").
        let n = self.stack.len();
        let mut last = FrameKind::Script;
        let mut out = Vec::new();
        for (i, f) in self.stack.iter().enumerate() {
            // An entry without a name (`es_name` NULL) is left out.
            if f.kind == FrameKind::Aucmd && f.name.is_empty() {
                continue;
            }
            let mut t = String::new();
            if f.kind != last {
                t = match f.kind {
                    FrameKind::Script => "script ",
                    FrameKind::Func => "function ",
                    FrameKind::Except | FrameKind::Modeline | FrameKind::Aucmd => "",
                }
                .to_string();
                last = f.kind;
            }
            out.push(if (i + 1 < n || stack) && f.lnum != 0 {
                format!("{t}{}[{}]", f.name, f.lnum)
            } else {
                format!("{t}{}", f.name)
            });
        }
        out.join("..")
    }

    /// `msg_source`: the lines that go in front of an error: where it is, when that changed.
    /// What `get_emsg_source` and `get_emsg_lnum` give for an error that is not shown (`:silent!`):
    /// the same lines, with nothing remembered.
    pub fn error_header_silent(&self) -> Vec<String> {
        let mut out = Vec::new();
        let Some(top) = self.stack.last() else {
            return out;
        };
        let other = self.last_name.as_deref() != Some(&*top.name);
        if other {
            out.push(format!("Error in {}:", self.chain_string()));
        }
        if (other || top.lnum != self.last_lnum) && top.lnum != 0 {
            out.push(format!("line {:>4}:", top.lnum));
        }
        out
    }

    pub fn error_header(&mut self) -> Vec<String> {
        let mut out = Vec::new();
        let Some(top) = self.stack.last() else {
            self.last_name = None;
            return out;
        };
        let (name, lnum) = (top.name.clone(), top.lnum);
        self.last_was_except = matches!(top.kind, FrameKind::Except);
        let other = self.last_name.as_deref() != Some(&*name);
        if other {
            out.push(format!("Error in {}:", self.chain_string()));
        }
        if (other || lnum != self.last_lnum) && lnum != 0 {
            out.push(format!("line {lnum:>4}:"));
            self.last_lnum = lnum;
        }
        if other {
            self.last_name = Some(name);
        }
        out
    }
}

/// Which getter of a `do_cmdline` a command reads through: its own `fgetline`, or `get_loop_line`.
#[derive(Clone, Copy)]
enum Getter {
    Base,
    Loop,
}

/// `has_loop_cmd`: the line starts with `:while` or `:for` (after modifiers).
fn has_loop_cmd(line: &str) -> bool {
    let mut p = line;
    loop {
        p = p.trim_start_matches([' ', '\t', ':']);
        let w = p
            .split(|c: char| !c.is_ascii_alphabetic())
            .next()
            .unwrap_or("");
        if !w.is_empty() && abbr(w, "vert", "vertical") {
            p = &p[w.len()..];
        } else {
            break;
        }
    }
    p.starts_with("wh") || p.starts_with("for")
}

impl Editor {
    /// `check_secure`: in secure mode (the command of a tags file) `E12` is given, in the sandbox `E48`, and the caller does nothing.
    pub(in crate::editor) fn check_secure(&mut self) -> bool {
        if self.scripts.secure != 0 {
            self.scripts.secure = 2;
            self.error("E12: Command not allowed in secure mode in current dir or tag search");
            return true;
        }
        if self.scripts.sandbox > 0 {
            self.error("E48: Not allowed in sandbox");
            return true;
        }
        false
    }

    /// `message_filtered`: `:filter` was used and `msg` does not match its pattern (`:filter!`: does match).
    pub(in crate::editor) fn message_filtered(&self, msg: &str) -> bool {
        self.scripts
            .cmod_filter
            .as_ref()
            .is_some_and(|(re, force)| re.is_match(msg) == *force)
    }

    /// Runs the command line(s) `line`, which may hold `|`, comments and blocks. Returns false to quit.
    pub(in crate::editor) fn command(&mut self, line: &str) -> bool {
        let go = self.do_cmdline(Some(line.to_string()), false, false, false);
        if self.scripts.depth == 0 {
            self.run_stuffed();
        }
        go
    }

    /// `getsourceline`: the next line of the file being sourced; its number becomes the current one.
    fn getsourceline(&mut self, do_concat: bool) -> Option<String> {
        let f = self.scripts.stack.last_mut()?;
        f.lnum = f.cookie.sourcing_lnum + 1;
        f.cookie.getsourceline(do_concat)
    }

    /// The reader number `i` ends, through `:execute`, at a file, a function, or nothing.
    fn root_base(&self, mut i: usize) -> Option<usize> {
        loop {
            match self.scripts.readers[i].base {
                ReaderBase::Outer => i = i.checked_sub(1)?,
                ReaderBase::None => return None,
                _ => return Some(i),
            }
        }
    }

    /// `getline_equal(eap->ea_getline, eap->cookie, getsourceline)` for the command that is running.
    pub(in crate::editor) fn ea_getline_is_source(&self) -> bool {
        self.scripts
            .readers
            .len()
            .checked_sub(1)
            .is_some_and(|top| self.base_is_source(top))
    }

    /// `getline_equal(.., getsourceline)`.
    fn base_is_source(&self, i: usize) -> bool {
        self.root_base(i)
            .is_some_and(|r| matches!(self.scripts.readers[r].base, ReaderBase::Source))
    }

    /// The running `do_cmdline` reads the lines of a user function: its call number.
    fn func_call_of(&self) -> Option<usize> {
        let top = self.scripts.readers.len().checked_sub(1)?;
        match self.scripts.readers[self.root_base(top)?].base {
            ReaderBase::Func(c) => Some(c),
            _ => None,
        }
    }

    fn base_is_func_without_abort(&self) -> bool {
        self.func_call_of()
            .is_some_and(|c| self.scripts.calls[c].func.flags & super::userfunc::FC_ABORT == 0)
    }

    fn base_is_func_with_abort(&self) -> bool {
        self.func_call_of()
            .is_some_and(|c| self.scripts.calls[c].func.flags & super::userfunc::FC_ABORT != 0)
    }

    /// `source_finished`: the file being sourced was finished by a `:finish`.
    fn input_finished_script(&self) -> bool {
        let Some(top) = self.scripts.readers.len().checked_sub(1) else {
            return false;
        };
        self.base_is_source(top) && self.scripts.stack.last().is_some_and(|f| f.cookie.finished)
    }

    /// `source_finished` for a file and `func_has_ended` for a function: no more lines are to be read.
    fn input_finished(&self) -> bool {
        let Some(top) = self.scripts.readers.len().checked_sub(1) else {
            return false;
        };
        match self.root_base(top).map(|r| &self.scripts.readers[r].base) {
            Some(ReaderBase::Source) => {
                self.scripts.stack.last().is_some_and(|f| f.cookie.finished)
            }
            Some(ReaderBase::Func(c)) => self.func_has_ended(*c),
            _ => false,
        }
    }

    /// The `Reader` of the running `do_cmdline`.
    fn rd(&mut self) -> &mut Reader {
        self.scripts
            .readers
            .last_mut()
            .expect("a do_cmdline is running")
    }

    /// `eap->ea_getline`: the next line a command reads for itself (`:let x =<< END`), without joining `\` lines. None
    /// when nothing can be read: a typed command line, or the end of the file.
    pub(in crate::editor) fn ea_getline(&mut self, do_concat: bool) -> Option<String> {
        let top = self.scripts.readers.len().checked_sub(1)?;
        self.getline_at(
            top,
            if self.scripts.readers[top].loop_getline {
                Getter::Loop
            } else {
                Getter::Base
            },
            do_concat,
        )
    }

    /// The line `cmd_getline` of the `do_cmdline` number `i` gives (`get_loop_line`) or its `fgetline`.
    fn getline_at(&mut self, i: usize, getter: Getter, do_concat: bool) -> Option<String> {
        if matches!(getter, Getter::Loop) {
            let r = &mut self.scripts.readers[i];
            if r.current_line + 1 >= r.lines.len() {
                // Trying to read past `:endwhile` / `:endfor` (replaying) gives nothing.
                if r.repeating {
                    return None;
                }
                // The first time inside the loop: read it and keep it.
                let line = self.getline_at(i, Getter::Base, do_concat)?;
                let lnum = self.sourcing_lnum();
                let r = &mut self.scripts.readers[i];
                r.lines.push((line.clone(), lnum));
                r.current_line += 1;
                return Some(line);
            }
            r.current_line += 1;
            let (line, lnum) = r.lines[r.current_line].clone();
            self.set_sourcing_lnum(lnum);
            return Some(line);
        }
        match self.scripts.readers[i].base {
            ReaderBase::None => None,
            ReaderBase::Source => self.getsourceline(do_concat),
            ReaderBase::Func(c) => self.get_func_line(c),
            ReaderBase::List(c) => self.get_list_line(c),
            ReaderBase::Aucmd(a) => self.getnextac(a),
            ReaderBase::Outer => {
                let parent = i.checked_sub(1)?;
                let g = if self.scripts.readers[parent].loop_getline {
                    Getter::Loop
                } else {
                    Getter::Base
                };
                self.getline_at(parent, g, do_concat)
            }
        }
    }

    /// `get_list_line`: the next item of the List `execute()` runs, as a line.
    fn get_list_line(&mut self, c: usize) -> Option<String> {
        let (list, next) = &self.scripts.list_cookies[c];
        let n = next.get();
        // A command may have changed the List: the item is found by its index (9.2.1443).
        let item = list.borrow().get(n).cloned()?;
        next.set(n + 1);
        self.str_chk(&item)
    }

    fn set_sourcing_lnum(&mut self, lnum: usize) {
        if let Some(f) = self.scripts.stack.last_mut() {
            f.lnum = lnum;
        }
    }

    pub(in crate::editor) fn sourcing_lnum(&self) -> usize {
        self.scripts.stack.last().map_or(0, |f| f.lnum)
    }

    /// `do_cmdline`: runs `cmdline` and, when `sourcing`, the lines of the file being sourced after
    /// it (`repeat`: until all are read, `DOCMD_REPEAT`; else only to close the blocks `cmdline`
    /// opens). `verbose` is `DOCMD_VERBOSE`. Returns false to quit.
    pub(in crate::editor) fn do_cmdline(
        &mut self,
        cmdline: Option<String>,
        sourcing: bool,
        repeat: bool,
        verbose: bool,
    ) -> bool {
        // Every level of `:source` and `:execute` nests the whole command dispatcher: the stack
        // grows on demand, so the 200 levels of Neovim fit.
        stacker::maybe_grow(256 * 1024, 8 * 1024 * 1024, || {
            self.do_cmdline_inner(cmdline, sourcing, repeat, verbose)
        })
    }

    fn do_cmdline_inner(
        &mut self,
        cmdline: Option<String>,
        sourcing: bool,
        repeat: bool,
        verbose: bool,
    ) -> bool {
        // An endless `:execute` or `:source` is caught here (`do_cmdline_start`: 200 levels).
        if self.scripts.depth >= 200 {
            self.error("E169: Command too recursive");
            return true;
        }
        self.scripts.depth += 1;
        // The messages of the commands that run here are kept apart to be thrown (`private_msg_list`).
        let saved_msg_list = self.scripts.msg_list.replace(Vec::new());
        let initial_trylevel = self.scripts.trylevel;
        // The outermost `do_cmdline` (not `DOCMD_NOWAIT`, not recursive) puts the messages of all its
        // commands below each other (`msg_scroll`), and waits for a key at the end if they do not fit.
        if self.scripts.depth == 1 {
            self.scripts.wait_held = !self.scripts.nowait;
        }
        if self.scripts.depth == 1 && !self.scripts.nowait {
            self.msgs.scroll = true;
            // (Below the messages of a hit-enter prompt the first one starts a row of its own.)
            self.msgs.didout = self.msgs.under;
            // A new command line: no interruption and no prompt given up from before (a command line typed at `-- More --`
            // keeps its `lines_left` grace: `more_at` stays).
            (
                self.got_int,
                self.msgs.more_off,
                self.msgs.more_end,
                self.msgs.more_colon,
            ) = (false, false, false, false);
            if !self.msgs.under {
                self.msgs.more_at = None;
            }
        }
        let saved_sourcing = std::mem::replace(&mut self.scripts.sourcing, sourcing);
        let saved_verbose = std::mem::replace(&mut self.scripts.verbose, verbose);
        let mut cstack = Cstack::new();
        // `fgetline`: a nested `do_cmdline` of `:execute` reads through the one that called it, while one of
        // `:source` reads its own file.
        let base = if let Some(b) = self.scripts.next_base.take() {
            b
        } else if !sourcing {
            ReaderBase::None
        } else if self
            .scripts
            .readers
            .last()
            .is_some_and(|r| !matches!(r.base, ReaderBase::None))
            && !repeat
        {
            ReaderBase::Outer
        } else {
            ReaderBase::Source
        };
        self.scripts.readers.push(Reader {
            lines: Vec::new(),
            current_line: 0,
            loop_getline: false,
            repeating: false,
            base,
        });
        // `getline_equal(.., getsourceline)`: the lines come from a file being sourced (also through `:execute`).
        let top = self.scripts.readers.len() - 1;
        self.scripts.sourcing = self.base_is_source(top);
        let reading = !matches!(self.scripts.readers[top].base, ReaderBase::None);
        self.scripts.did_emsg = false;
        self.scripts.did_throw = false;
        let mut next_cmdline = cmdline;
        loop {
            if next_cmdline.is_none()
                && cstack.idx < 0
                && !self.scripts.force_abort
                && !self.base_is_func_with_abort()
            {
                self.scripts.did_emsg = false;
            }
            if cstack.looplevel > 0 && self.rd().current_line < self.rd().lines.len() {
                if self.input_finished() {
                    break;
                }
                let r = self.rd();
                let (line, lnum) = r.lines[r.current_line].clone();
                next_cmdline = Some(line);
                self.set_sourcing_lnum(lnum);
            }
            if next_cmdline.is_none() {
                let line = if reading {
                    self.getline_at(self.scripts.readers.len() - 1, Getter::Base, true)
                } else {
                    None
                };
                match line {
                    Some(l) => next_cmdline = Some(l),
                    None => break,
                }
            }
            let cmd = next_cmdline.take().expect("a command line");
            let mut current_line_before = 0;
            if cstack.looplevel > 0 || has_loop_cmd(&cmd) {
                // Another getline for the command: it stores the lines it reads (a `:function` inside a loop) or takes them from the
                // stored ones.
                let lnum = self.sourcing_lnum();
                let r = self.rd();
                r.loop_getline = true;
                r.repeating = r.current_line < r.lines.len();
                if r.current_line == r.lines.len() {
                    r.lines.push((cmd.clone(), lnum));
                }
                current_line_before = r.current_line;
            } else {
                self.rd().loop_getline = false;
            }
            self.scripts.did_endif = false;
            // `msg_verbose_cmd`: the command that is run, with 'verbose' 15 (in a script) or 16.
            let v = self.buf.opts.verbose;
            if (v >= 15 && !self.scripts.stack.is_empty()) || v >= 16 {
                let lnum = self.scripts.stack.last().map_or(0, |f| f.lnum);
                self.verbose_msg(if lnum == 0 {
                    format!("Executing: {cmd}\n")
                } else {
                    format!("line {lnum}: {cmd}\n")
                });
            }
            next_cmdline = self.do_one_cmd(&cmd, &mut cstack);
            // Reset `did_emsg` for a function that is not aborted by an error.
            if self.scripts.did_emsg
                && !self.scripts.force_abort
                && self.base_is_func_without_abort()
            {
                self.scripts.did_emsg = false;
            }
            if cstack.looplevel > 0 {
                self.rd().current_line += 1;
                if cstack.lflags & (CSL_HAD_CONT | CSL_HAD_ENDLOOP) != 0 {
                    cstack.lflags &= !(CSL_HAD_CONT | CSL_HAD_ENDLOOP);
                    let top = usize::try_from(cstack.idx).ok();
                    if !self.scripts.did_emsg
                        && !self.scripts.did_throw
                        && let Some(t) = top
                        && cstack.flags[t] & (CSF_WHILE | CSF_FOR) != 0
                        && cstack.line[t] >= 0
                        && cstack.flags[t] & CSF_ACTIVE != 0
                    {
                        self.rd().current_line = cstack.line[t] as usize;
                        cstack.lflags |= CSL_HAD_LOOP;
                    } else if cstack.idx >= 0 {
                        let idx = cstack.idx - 1;
                        rewind_conditionals(&mut cstack, idx, CSF_WHILE | CSF_FOR);
                    }
                } else if cstack.lflags & CSL_HAD_LOOP != 0 {
                    cstack.lflags &= !CSL_HAD_LOOP;
                    let top = cstack.idx as usize;
                    cstack.line[top] = current_line_before as isize;
                }
            }
            if cstack.looplevel == 0 {
                if let Some(lnum) = self.rd().lines.last().map(|l| l.1) {
                    self.set_sourcing_lnum(lnum);
                    self.rd().lines.clear();
                }
                self.rd().current_line = 0;
            }
            // A `:finally` makes `did_emsg` and `did_throw` pending for the `:endtry`: they are reset here and the finally
            // clause is made active.
            if cstack.lflags & CSL_HAD_FINA != 0 {
                cstack.lflags &= !CSL_HAD_FINA;
                let top = cstack.idx as usize;
                // `report_make_pending`: what the `:finally` made pending.
                let value = if self.scripts.did_throw {
                    self.scripts
                        .current_exception
                        .as_ref()
                        .map(|e| e.borrow().value.to_string())
                } else {
                    None
                };
                self.report_pending(
                    0,
                    cstack.pending[top] & (super::cstack::CSTP_ERROR | super::cstack::CSTP_THROW),
                    value.as_deref(),
                );
                self.scripts.did_emsg = false;
                self.scripts.did_throw = false;
                cstack.flags[top] |= CSF_ACTIVE | CSF_FINALLY;
            }
            // The global `trylevel` for the recursive calls from the commands of this loop.
            self.scripts.trylevel = initial_trylevel + cstack.trylevel;
            // The outermost try is left: the way that is not aborting is back.
            if self.scripts.trylevel == 0 && !self.scripts.did_emsg && !self.scripts.did_throw {
                self.scripts.force_abort = false;
            }
            // `DOCMD_REPEAT`: a sourced file goes on until its lines are all read.
            if self.scripts.quitting
                || self.got_int
                || ((self.scripts.did_emsg && self.scripts.force_abort) || self.scripts.did_throw)
                    && cstack.trylevel == 0
                || !(next_cmdline.is_some() || cstack.idx >= 0 || repeat)
            {
                break;
            }
        }
        if cstack.idx >= 0 {
            // A file or function that ran to its end: the conditional that was not closed is reported.
            // Neovim exits at the `:qa`, nothing more is reported.
            if !self.scripts.quitting
                && (self.base_is_source(top) || self.func_call_of().is_some())
                && !self.input_finished()
                && !self.scripts.did_throw
                && !self.aborting()
            {
                let fl = cstack.flags[cstack.idx as usize];
                let msg = if fl & CSF_TRY != 0 {
                    "E600: Missing :endtry"
                } else if fl & CSF_WHILE != 0 {
                    "E170: Missing :endwhile"
                } else if fl & CSF_FOR != 0 {
                    "E170: Missing :endfor"
                } else {
                    "E171: Missing :endif"
                };
                self.error(msg);
            }
            // `trylevel` is reset for a `:finish`, `:return` or a missing `:endtry`; whatever is pending goes.
            loop {
                let mut idx = self.cleanup_conditionals(&mut cstack, 0, true);
                if idx >= 0 {
                    idx -= 1;
                }
                rewind_conditionals(&mut cstack, idx, CSF_WHILE | CSF_FOR);
                if cstack.idx < 0 {
                    break;
                }
            }
            self.scripts.trylevel = initial_trylevel;
        }
        // An error message to be thrown (the missing `:endtry`, a failing `:execute` line...) is thrown now.
        let in_func = self.func_call_of().is_some();
        self.do_errthrow(
            Some(&mut cstack),
            if in_func { Some("endfunction") } else { None },
        );
        if self.scripts.trylevel == 0 {
            // An exception that came out of the outermost try is reported and the commands stop.
            if self.scripts.did_throw {
                self.handle_did_throw();
            } else if self.scripts.did_emsg && self.scripts.force_abort {
                self.scripts.suppress_errthrow = true;
            }
        }
        // The `do_cmdline` that called this one must find the exception again, or the `:return` or `:finish`.
        if self.scripts.did_throw {
            self.scripts.need_rethrow = true;
        }
        if matches!(
            self.scripts.readers.last().map(|r| &r.base),
            Some(ReaderBase::Outer)
        ) && !self.scripts.did_throw
        {
            self.scripts.check_cstack = true;
        }
        self.scripts.msg_list = saved_msg_list;
        self.scripts.readers.pop();
        self.scripts.sourcing = saved_sourcing;
        self.scripts.verbose = saved_verbose;
        self.scripts.depth -= 1;
        if self.scripts.depth == 0 {
            self.scripts.wait_held = false;
            self.msgs.scroll = false;
            self.msgs.didout = false;
            // Interrupted at `-- More --`: the message the command wrote is cleared (`wait_return` with `quit_more` redraws the window);
            // with `:` it stays above the command line that starts at the bottom (`skip_redraw`, `need_wait_return = false`).
            if std::mem::take(&mut self.got_int) {
                if self.msgs.more_colon {
                    self.msgs.didout = true;
                } else {
                    self.msgs.clear();
                }
                self.msgs.scrolled = false;
            } else if let Some(t) = self.msgs.more_at.take() {
                // The prompt let the command go on and no message came after: the pager shows the page it went on from.
                self.msgs.pager = Some(t);
            }
        }
        !self.scripts.quitting
    }

    /// `do_one_cmd`: the first command of `cmdline`; returns what follows it (after a `|`).
    fn do_one_cmd(&mut self, cmdline: &str, cstack: &mut Cstack) -> Option<String> {
        // `quitmore` counts down with each command, but not those of a function (a `'statusline'` call) or of an autocommand
        // (`QuitPre`).
        if self.quitmore > 0
            && !self
                .scripts
                .readers
                .len()
                .checked_sub(1)
                .and_then(|t| self.root_base(t))
                .is_some_and(|r| {
                    matches!(
                        self.scripts.readers[r].base,
                        ReaderBase::Func(_) | ReaderBase::Aucmd(_)
                    )
                })
        {
            self.quitmore -= 1;
        }
        let mut errormsg: Option<String> = None;
        let mut next: Option<String> = None;
        let saved_cmdlinep = std::mem::replace(&mut self.scripts.cmdlinep, cmdline.to_string());
        let verbose = self.scripts.verbose;
        let mut err_cmdline = cmdline.to_string();
        // The name of the command, for the exception of an error it gives (`cmdnames[ea.cmdidx].cmd_name`).
        let mut cmd_name: Option<&'static str> = None;
        let mut saved_msg_silent: Option<u32> = None;
        let mut did_esilent = 0;
        let mut saved_hide = self.scripts.cmod_hide;
        let mut saved_confirm = self.scripts.cmod_confirm;
        let mut saved_lockmarks = self.scripts.cmod_lockmarks;
        let mut saved_keepjumps = self.scripts.cmod_keepjumps;
        let mut saved_browse = self.scripts.cmod_browse;
        let mut saved_noswapfile = self.scripts.cmod_noswapfile;
        let mut saved_filter = None;
        let mut did_sandbox = false;
        let mut saved_ei: Option<String> = None;
        let mut saved_verbose: Option<i64> = None;
        let saved_split = self.scripts.cmod_split;
        let saved_tab = self.scripts.cmod_tab;
        'doend: {
            // 1. Blanks and `:`, the command modifiers.
            let (s, mut mods) = match cmdline::parse_modifiers(cmdline) {
                Ok(r) => r,
                Err(n) => {
                    next = n.map(str::to_string);
                    break 'doend;
                }
            };
            // `skip_vimgrep_pat` of `:filter` put a NUL after its pattern: the line ends there.
            let s_end = s.as_ptr() as usize - cmdline.as_ptr() as usize + s.len();
            if s_end < cmdline.len() {
                err_cmdline.truncate(s_end);
            }
            // `:{N}tab`: the address in front of `tab` counts tab pages; none is the current one.
            if let Some((a, b)) = mods.tab_at {
                let cur = self.win.line as i64 + 1;
                match self.get_address(&cmdline[a..b], AddrType::Tabs, false, false, cur, false) {
                    Ok((None, _)) => mods.tab = Some(self.cur_tabnr() as i64 + 1),
                    Ok((Some(n), _)) if (0..=self.tab_count() as i64).contains(&n) => {
                        mods.tab = Some(n + 1)
                    }
                    Ok(_) => {
                        errormsg = Some("E16: Invalid range".into());
                        break 'doend;
                    }
                    Err(e) => {
                        errormsg = (!e.is_empty()).then_some(e);
                        break 'doend;
                    }
                }
            }
            // `apply_cmdmod`; each command starts with the modifiers it has itself (`CLEAR_POINTER(cmod)`).
            // `apply_cmdmod`: 'verbose' for this command only.
            if let Some(v) = mods.verbose {
                saved_verbose.get_or_insert(self.buf.opts.verbose);
                self.buf.opts.verbose = v - 1;
                self.global_opts.verbose = v - 1;
            }
            saved_hide = std::mem::replace(&mut self.scripts.cmod_hide, mods.hide);
            saved_confirm = std::mem::replace(&mut self.scripts.cmod_confirm, mods.confirm);
            saved_lockmarks = std::mem::replace(&mut self.scripts.cmod_lockmarks, mods.lockmarks);
            saved_keepjumps = std::mem::replace(&mut self.scripts.cmod_keepjumps, mods.keepjumps);
            saved_browse = std::mem::replace(&mut self.scripts.cmod_browse, mods.browse);
            saved_noswapfile =
                std::mem::replace(&mut self.scripts.cmod_noswapfile, mods.noswapfile);
            saved_filter = Some(std::mem::replace(
                &mut self.scripts.cmod_filter,
                mods.filter.take(),
            ));
            if mods.sandbox {
                self.scripts.sandbox += 1;
                did_sandbox = true;
            }
            // `apply_cmdmod`: `:noautocmd` makes 'eventignore' "all".
            if mods.noautocmd {
                saved_ei = Some(self.au_event_disable_all());
            }
            // `vim_regcomp` gives its error, the command is then `:filter` itself.
            if let Some(pat) = mods.filter_err.take() {
                self.error(format!("E383: Invalid search string: {pat}"));
            }
            self.scripts.cmod_split = mods.split;
            self.scripts.cmod_tab = mods.tab.unwrap_or(0);
            if mods.silent || mods.unsilent {
                saved_msg_silent = Some(self.scripts.msg_silent);
            }
            if mods.silent {
                self.scripts.msg_silent += 1;
            }
            if mods.unsilent {
                self.scripts.msg_silent = 0;
            }
            if mods.errsilent {
                self.scripts.emsg_silent += 1;
                did_esilent = 1;
            }
            let skip = self.scripts.did_emsg
                || self.scripts.did_throw
                || (cstack.idx >= 0 && cstack.flags[cstack.idx as usize] & CSF_ACTIVE == 0);
            // 2. The command (to know what the range counts), then the range.
            let name_of = |t: &str| -> usize {
                // `one_letter_cmd`: `:k` can be followed by any character, but `:kee[pmarks]` is another command.
                if cmdline::one_letter_k(t) || cmdline::one_letter_s(t) {
                    return 1;
                }
                let n = t.bytes().take_while(u8::is_ascii_alphabetic).count();
                if n == 0 && t.starts_with(['@', '!', '=', '>', '<', '&', '~', '#']) {
                    1
                } else {
                    n
                }
            };
            let peek = cmdline::skip_range(s);
            let found = cmdline::lookup(&peek[..name_of(peek)]);
            // `find_ex_command`: a name no command has that starts with an uppercase letter is looked up among the user
            // commands, which may have digits in their names.
            let ufound = if found.is_none() && peek.starts_with(|c: char| c.is_ascii_uppercase()) {
                self.find_ucmd(&peek[..peek.bytes().take_while(u8::is_ascii_alphanumeric).count()])
            } else {
                super::usercmd::Found::None
            };
            let mut addr_t = match (&found, &ufound) {
                (Some(d), _) => cmdline::addr_type(d.long),
                (None, super::usercmd::Found::Cmd(uc, _)) => uc.addr,
                _ => AddrType::Lines,
            };
            // `:.cc` in the quickfix window uses the line number.
            if found
                .as_ref()
                .is_some_and(|d| matches!(d.long, "cc" | "ll"))
                && self.buf.opts.bt_quickfix()
            {
                addr_t = AddrType::Other;
            }
            if matches!(addr_t, AddrType::Quickfix | AddrType::QuickfixValid) {
                let name = found.as_ref().map_or("", |d| d.long);
                self.qf_set_addr(name, addr_t);
            }
            // `:wincmd` counts what its argument says.
            if found.as_ref().is_some_and(|d| d.long == "wincmd") {
                addr_t = cmdline::wincmd_addr_type(
                    peek[name_of(peek)..].trim_start_matches([' ', '\t']),
                );
            }
            let range = match self.parse_cmd_address(
                s,
                addr_t,
                skip,
                matches!(ufound, super::usercmd::Found::Cmd(..)),
                found.as_ref().is_some_and(|d| d.long == "quit"),
            ) {
                Ok(r) => r,
                Err(e) => {
                    errormsg = (!e.is_empty()).then_some(e);
                    break 'doend;
                }
            };
            // Where the range parse stopped: a range without a command goes to the line, or with `|`
            // shows it. The command itself is the one found by skipping the range as text
            // (`find_excmd_after_range`): what lies between the two, like the `.` of `5.d`, is ignored.
            let parse_end = s[range.end..].trim_start_matches([' ', '\t', ':']);
            let after_range = peek;
            let range_len = s.len() - after_range.len();
            if parse_end.is_empty()
                || parse_end.starts_with('"')
                || cmdline::check_nextcmd(parse_end).is_some()
            {
                next = cmdline::check_nextcmd(parse_end).map(str::to_string);
                if skip {
                    break 'doend;
                }
                if parse_end.starts_with('|') {
                    if let Some(e) = self.invalid_range(&range, AddrType::Lines, true, false, false)
                    {
                        errormsg = Some(e.into());
                        break 'doend;
                    }
                    if let Err(e) = self.print(range.to_line_range(false).as_ref()) {
                        errormsg = Some(e);
                    }
                } else if range.addr_count != 0 {
                    // `ex_range_without_command`: the cursor goes to the last line given.
                    let line2 = range.line2.min(self.line_count() as i64);
                    if line2 < 0 {
                        errormsg = Some("E16: Invalid range".into());
                    } else if let Err(e) = self.goto_line(Some(&LineRange {
                        first: Addr {
                            base: Base::Line(line2 as usize),
                            offset: 0,
                        },
                        last: None,
                        semi: false,
                    })) {
                        errormsg = Some(e);
                    }
                }
                break 'doend;
            }
            // `find_ex_command`: a name is letters, or one of `@!=><&~#`.
            // A user command takes the part of the name it matched: digits after a full name are its count.
            // An undefined user command: the `CmdUndefined` autocommands may define it, then it is looked for again.
            let mut ufound = ufound;
            if !skip
                && found.is_none()
                && matches!(ufound, super::usercmd::Found::None)
                && after_range.starts_with(|c: char| c.is_ascii_uppercase())
                && self.au.has_event(super::auevents::EVENT_CMDUNDEFINED)
            {
                let cmdname = &after_range[..after_range
                    .bytes()
                    .take_while(u8::is_ascii_alphanumeric)
                    .count()];
                if self.apply_autocmds(
                    super::auevents::EVENT_CMDUNDEFINED,
                    Some(cmdname),
                    Some(cmdname),
                    true,
                    None,
                ) && !self.aborting()
                {
                    ufound = self.find_ucmd(cmdname);
                }
            }
            let ambiguous = matches!(ufound, super::usercmd::Found::Ambiguous);
            let (user, n_full) = match ufound {
                super::usercmd::Found::Cmd(uc, len) => (Some(uc), len),
                _ => (None, name_of(after_range)),
            };
            // `:dl`, `:delp`: `:delete` with a flag, which is no part of the name.
            let dflag = if user.is_some() {
                None
            } else {
                cmdline::delete_flag(&after_range[..n_full])
            };
            let n = n_full - usize::from(dflag.is_some());
            let (name, argtxt) = (&after_range[..n], &after_range[n_full..]);
            let argpos = s.len() - argtxt.len();
            let def = cmdline::lookup(name);
            if def.is_none() && user.is_none() {
                // The modifiers are commands too (`ex_wrongmodifier`) and none takes a range: `3silent echo 1` is E481.
                if !skip && ambiguous {
                    errormsg = Some("E464: Ambiguous use of user-defined command".into());
                } else if !skip && range.addr_count > 0 && cmdline::is_modifier(name) {
                    errormsg = Some("E481: No range allowed".into());
                } else if !skip {
                    // Sourcing, the command line is added where every error of this kind gets it. Otherwise it is
                    // `after_modifier`: the text after the blanks, colons and modifiers.
                    errormsg = Some(if verbose {
                        "E492: Not an editor command".into()
                    } else {
                        format!("E492: Not an editor command: {s}")
                    });
                }
                break 'doend;
            }
            // A user command has no name in the table: `""` matches none of the commands below.
            let long = def.map_or("", |d| d.long);
            cmd_name = def.map(|d| d.long);
            // A user command is never allowed in the sandbox.
            if !skip && self.scripts.sandbox > 0 && !cmdline::sboxok(long) {
                errormsg = Some("E48: Not allowed in sandbox".into());
                break 'doend;
            }
            // `text_locked`: a command that changes the text or the windows is refused (`E565`).
            if self.scripts.textlock > 0 && !skip {
                const NAMED: &[&str] = &[
                    "update",
                    "view",
                    "sview",
                    "syncbind",
                    "wnext",
                    "wNext",
                    "wprevious",
                    "drop",
                    "pclose",
                    "pedit",
                    "pbuffer",
                    "args",
                    "arglocal",
                    "argglobal",
                    "argadd",
                    "argdelete",
                    "argedit",
                    "argument",
                    "next",
                    "previous",
                    "Next",
                    "first",
                    "last",
                    "rewind",
                    "sargument",
                    "snext",
                    "sNext",
                    "sprevious",
                    "srewind",
                    "sfirst",
                    "slast",
                    "argdedupe",
                    "all",
                    "sall",
                    "argdo",
                    "bufdo",
                    "windo",
                    "tabdo",
                    "enew",
                    "new",
                    "vnew",
                    "split",
                    "vsplit",
                    "edit",
                    "file",
                    "bnext",
                    "bprevious",
                    "bNext",
                    "brewind",
                    "bfirst",
                    "blast",
                    "bmodified",
                    "buffer",
                    "sbuffer",
                    "sbnext",
                    "sbprevious",
                    "sbNext",
                    "sbrewind",
                    "sbfirst",
                    "sblast",
                    "sbmodified",
                    "mkview",
                    "mksession",
                    "loadview",
                    "folddoopen",
                    "folddoclosed",
                    "sort",
                    "hide",
                    "bdelete",
                    "bwipeout",
                    "bunload",
                ];
                const PLAIN: &[&str] = &[
                    "earlier",
                    "later",
                    "undo",
                    "redo",
                    "delete",
                    "put",
                    "read",
                    "join",
                    "copy",
                    "t",
                    "move",
                    ">",
                    "<",
                    "substitute",
                    "&",
                    "&&",
                    "~",
                    "global",
                    "vglobal",
                ];
                if NAMED.contains(&long) {
                    // `DOCMD_VERBOSE` (always set where a text lock can be held) names the command at `doend`.
                    errormsg = Some("E565: Not allowed to change text or change window".into());
                    break 'doend;
                }
                if PLAIN.contains(&long) {
                    self.error("E565: Not allowed to change text or change window");
                    break 'doend;
                }
            }
            // `curbuf_locked`: while `FileChangedRO` runs, a command that may edit another buffer is refused, and `:edit` or `:file`
            // with a name (`do_exedit`, `ex_file`).
            if !skip && user.is_none() && self.buf.ro_locked > 0 {
                let named = matches!(long, "edit" | "file")
                    && !argtxt
                        .trim_start_matches('!')
                        .split('|')
                        .next()
                        .unwrap_or("")
                        .trim()
                        .is_empty();
                if named
                    || (!matches!(long, "checktime" | "edit" | "file")
                        && cmdline::NO_CMDWIN.binary_search(&long).is_ok())
                {
                    self.error("E788: Not allowed to edit another buffer now");
                    break 'doend;
                }
            }
            // `ex_normal`: `expr_map_locked` (an `<expr>` mapping is evaluated), not `textlock`.
            if long == "normal" && self.scripts.expr_map_lock > 0 && !skip {
                self.error("E523: Not allowed here");
                break 'doend;
            }
            let argt = def.map_or_else(|| user.as_ref().map_or(0, |u| u.argt), |d| d.argt);
            // 3. `!`, and what the command allows.
            let forceit =
                argtxt.starts_with('!') && !matches!(long, "substitute" | "&" | "&&" | "~");
            if !skip && argt & RANGE == 0 && range.addr_count > 0 {
                errormsg = Some("E481: No range allowed".into());
                break 'doend;
            }
            if argt & BANG == 0 && forceit {
                errormsg = Some("E477: No ! allowed".into());
                break 'doend;
            }
            let mut range = range;
            if !skip && argt & RANGE != 0 {
                // A backwards range is asked about (`ask_yesno`: the command waits for the answer; anything but `y` ends the line here, what
                // follows it included), swapped under `:silent`, left as it is under `:global` (the range fails below).
                if !self.scripts.global_busy && range.line1 > range.line2 {
                    if self.scripts.msg_silent == 0 {
                        if verbose {
                            errormsg = Some("E493: Backwards range given".into());
                            break 'doend;
                        }
                        if super::inputfuncs::ask_yesno(self, "Backwards range given, OK to swap")
                            != 'y'
                        {
                            break 'doend;
                        }
                    }
                    std::mem::swap(&mut range.line1, &mut range.line2);
                }
                if let Some(e) = self.invalid_range(
                    &range,
                    addr_t,
                    true,
                    matches!(long, "diffget" | "diffput"),
                    long == "quit",
                ) {
                    errormsg = Some(e.into());
                    break 'doend;
                }
            }
            // The first line goes to the start of a closed fold, the last line to its end.
            if !skip
                && (argt & WHOLEFOLD != 0 || range.addr_count >= 2)
                && !self.scripts.global_busy
                && addr_t == AddrType::Lines
                && !(range.addr_count == 0 && cmdline::dflall(long))
            {
                let (l1, l2) = (range.line1, range.line2);
                // (`hasFolding`: `checkupdate`.)
                self.fold_checkupdate();
                if let Some((first, _)) = self.has_folding(l1) {
                    range.line1 = first;
                }
                if let Some((_, last)) = self.has_folding(l2) {
                    range.line2 = last;
                }
                // The handlers get the range as text: two lines make two addresses.
                if (range.line1, range.line2) != (l1, l2) && range.addr_count < 2 {
                    range.addr_count = 2;
                }
            }
            // `correct_range`: line 0 is line 1 unless the command takes it.
            let zero_ok = argt & ZEROR != 0;
            let range_text = match range.to_line_range(zero_ok) {
                None => String::new(),
                Some(LineRange {
                    first:
                        Addr {
                            base: Base::Line(a),
                            ..
                        },
                    last: None,
                    ..
                }) => a.to_string(),
                Some(LineRange {
                    first:
                        Addr {
                            base: Base::Line(a),
                            ..
                        },
                    last:
                        Some(Addr {
                            base: Base::Line(b),
                            ..
                        }),
                    ..
                }) => format!("{a},{b}"),
                Some(_) => String::new(),
            };
            let _ = range_len;
            // 4. The argument, up to where the command ends.
            // `ea.arg`: after the `!` and the blanks.
            let rest = argtxt
                .strip_prefix('!')
                .filter(|_| forceit)
                .unwrap_or(argtxt);
            let mut arg_in = skipwhite(rest);
            // `:>>>`: each `>` or `<` after the name shifts once more.
            if matches!(long, ">" | "<") {
                arg_in = skipwhite(arg_in.trim_start_matches(long));
            }
            // Where the argument starts: what is in front of it is the command, rebuilt for the handler.
            let head_len = argpos + (argtxt.len() - arg_in.len());
            // `replace_makeprg`: the line of `:make` and `:grep` is 'makeprg' or 'grepprg' with the argument in it, and it is the command line
            // from here on.
            let made = if skip {
                None
            } else {
                self.replace_makeprg(long, arg_in)
            };
            if let Some(m) = &made {
                self.msg_make(arg_in);
                arg_in = m.as_str();
            }
            let after_bang = arg_in;
            let usefilter = long == "!"
                || (long == "write" && after_bang.starts_with('!'))
                || (long == "read" && (forceit || after_bang.starts_with('!')));
            // `++opt=val` first, then `+cmd` (`getargopt`, `getargcmd`).
            let mut ecmd: Option<String> = None;
            if !usefilter {
                if argt & cmdline::ARGOPT != 0 {
                    while arg_in.starts_with("++") {
                        match cmdline::getargopt(arg_in) {
                            Ok(r) => arg_in = r,
                            Err(cut) => {
                                errormsg = Some("E474: Invalid argument".into());
                                // A bad value ends the command line for the message.
                                if let Some(end) = cut {
                                    err_cmdline = format!(
                                        "{}{}{}",
                                        &cmdline[..cmdline.len() - s.len()],
                                        &s[..head_len],
                                        &arg_in[..end]
                                    );
                                }
                                break 'doend;
                            }
                        }
                    }
                }
                if argt & cmdline::CMDARG != 0 {
                    (ecmd, arg_in) = cmdline::getargcmd(arg_in);
                }
            }
            let (arg, nextcmd) = if argt & TRLBAR != 0 && !usefilter {
                cmdline::separate_nextcmd(
                    arg_in,
                    argt,
                    if self.grep_internal(long) {
                        "vimgrep"
                    } else {
                        long
                    },
                )
            } else if usefilter {
                // A newline ends a shell command; a backslash in front of it does not.
                let mut v: Vec<u8> = arg_in.as_bytes().to_vec();
                let mut nx = None;
                let mut i = 0;
                while i < v.len() {
                    if v[i] == b'\\' && v.get(i + 1) == Some(&b'\n') {
                        v.remove(i);
                    } else if v[i] == b'\n' {
                        nx = Some(String::from_utf8_lossy(&v[i + 1..]).into_owned());
                        v.truncate(i);
                        break;
                    }
                    i += 1;
                }
                (String::from_utf8_lossy(&v).into_owned(), nx)
            } else if skip && cmdline::skipped_when_inactive(long) {
                // `skip_cmd`: the command is not run, so nothing finds where it ends.
                (arg_in.to_string(), None)
            } else {
                cmdline::own_end(self, long, arg_in).unwrap_or_else(|| (arg_in.to_string(), None))
            };
            // `*ea.cmdlinep`, as the commands that cut their line (`NUL` in place) leave it.
            if argt & TRLBAR != 0 || usefilter {
                err_cmdline = if made.is_some() {
                    arg.clone()
                } else {
                    format!(
                        "{}{}{arg}",
                        &cmdline[..cmdline.len() - s.len()],
                        &s[..head_len]
                    )
                };
            }
            next = nextcmd;
            let bare = skipwhite(&arg);
            // 5. The register, count and flags, then the arguments that are not allowed or missing.
            // A user command reads its register (`valid_yank_reg(.., false)`) but never takes `=` as one.
            let pargt = if user.is_some() && bare.starts_with('=') {
                argt & !cmdline::REGSTR
            } else {
                argt
            };
            let rest = match cmdline::parse_prefix(pargt, bare, long == "put" || user.is_some()) {
                Ok((mut p, r)) => {
                    p.flags |= dflag.unwrap_or(0);
                    self.scripts.ea = p;
                    r
                }
                Err(e) => {
                    errormsg = Some(e.into());
                    break 'doend;
                }
            };
            if argt & (EXTRA | XFILE) == 0
                && !rest.is_empty()
                && !rest.starts_with('"')
                && (!rest.starts_with('|') || argt & TRLBAR == 0)
            {
                errormsg = Some(format!("E488: Trailing characters: {rest}"));
                break 'doend;
            }
            if argt & NEEDARG != 0 && (bare.is_empty() || (user.is_some() && rest.is_empty())) {
                errormsg = Some("E471: Argument required".into());
                break 'doend;
            }
            if skip && cmdline::skipped_when_inactive(long) {
                break 'doend;
            }
            // `EX_MODIFY`: a buffer that is not 'modifiable' takes none of these.
            if !skip
                && !self.buf.opts.modifiable
                && matches!(
                    long,
                    "append"
                        | "center"
                        | "change"
                        | "copy"
                        | "delete"
                        | "insert"
                        | "join"
                        | "left"
                        | "move"
                        | "put"
                        | "read"
                        | "retab"
                        | "right"
                        | "sort"
                        | "t"
                        | "diffpatch"
                )
            {
                errormsg = Some("E21: Cannot make changes, 'modifiable' is off".into());
                break 'doend;
            }
            // `ex_sort` returns before it reads its arguments when there are fewer than two lines.
            if long == "sort" {
                let n = self.line_count();
                match self.lines(range.to_line_range(false).as_ref(), (1, n)) {
                    Ok((a, b)) if b.saturating_sub(a) < 1 => next = None,
                    Ok(_) => {}
                    Err(e) => {
                        errormsg = Some(e);
                        break 'doend;
                    }
                }
            }
            // `expand_filename`: `%`, `#`, `<cword>`... in a file name.
            // For a user command, the argument after its register and count (`eap->arg`).
            let xarg = if user.is_some() { rest } else { arg.as_str() };
            let expanded = if argt & XFILE != 0 && !skip {
                // `skip_grep_pat`: the pattern of `:vimgrep` is not expanded.
                let pl = if matches!(long, "vimgrep" | "vimgrepadd" | "lvimgrep" | "lvimgrepadd")
                    || self.grep_internal(long)
                {
                    crate::editor::quickfix::skip_grep_pat(xarg)
                } else {
                    0
                };
                match self.expand_filename(&xarg[pl..], argt & cmdline::NOSPC != 0, usefilter) {
                    Ok(a) => Some(format!("{}{a}", &xarg[..pl])),
                    Err(m) => {
                        errormsg = Some(m);
                        break 'doend;
                    }
                }
            } else {
                None
            };
            // 6. Execute it.
            let emsg0 = self.scripts.emsg_count;
            let res: Res<()> = match long {
                "if" => self.ex_if(cstack, bare),
                "elseif" | "else" => self.ex_else(cstack, long == "elseif", bare),
                "endif" => self.ex_endif(cstack),
                "while" | "for" => self.ex_while(cstack, long == "for", bare),
                "endwhile" | "endfor" => self.ex_endwhile(cstack, long == "endfor"),
                "continue" => self.ex_continue(cstack),
                "break" => self.ex_break(cstack),
                "finish" => self.ex_finish(cstack),
                // `ex_wrongmodifier`: a modifier that is not one, as `:filter` without a pattern and a command.
                "filter" => Err("E476: Invalid command".into()),
                "try" => self.ex_try(cstack),
                "catch" => {
                    let r = self.ex_catch(cstack, bare);
                    if let Some(n) = self.scripts.nextcmd.take() {
                        next = Some(n);
                    }
                    r
                }
                "finally" => self.ex_finally(cstack),
                "endtry" => self.ex_endtry(cstack),
                "throw" => {
                    self.ex_throw(cstack, skip, bare);
                    Ok(())
                }
                "scriptencoding" if !skip => {
                    // The conversion of a script that is not UTF-8 is not done: `'encoding'` is UTF-8 and so are the scripts rim reads.
                    if !self.ea_getline_is_source() {
                        errormsg =
                            Some("E167: :scriptencoding used outside of a sourced file".into());
                        break 'doend;
                    }
                    Ok(())
                }
                "loadkeymap" if !skip => {
                    self.ex_loadkeymap();
                    Ok(())
                }
                "append" | "insert" | "change" if skip => {
                    self.ex_append_skip(bare, &mut next);
                    Ok(())
                }
                "append" | "insert" | "change" if !skip => {
                    let (l1, l2) = (range.line1.max(0) as usize, range.line2.max(0) as usize);
                    if long == "change" {
                        self.ex_change(l1, l2, forceit, bare, &mut next);
                    } else {
                        self.ex_append(long, l2, forceit, bare, &mut next, None);
                    }
                    Ok(())
                }
                "buffer" | "sbuffer" | "bnext" | "bprevious" | "bNext" | "brewind" | "bfirst"
                | "blast" | "bmodified" | "sbnext" | "sbprevious" | "sbNext" | "sbrewind"
                | "sbfirst" | "sblast" | "sbmodified"
                    if !skip =>
                {
                    // `set_cmd_count`: a count is the second address.
                    let (mut addr_count, mut line2) = (range.addr_count, range.line2);
                    if let Some(n) = self.scripts.ea.count {
                        (line2, addr_count) = (n as i64, addr_count.max(1));
                    }
                    self.ex_buffer_family(long, forceit, addr_count, line2, rest)
                }
                "diffget" | "diffput" if !skip => {
                    self.ex_diffgetput(
                        long == "diffput",
                        rest,
                        range.addr_count,
                        range.line1,
                        range.line2,
                    );
                    Ok(())
                }
                "file" if !skip => {
                    let arg = expanded.as_deref().unwrap_or(rest);
                    self.ex_file(forceit, range.addr_count, range.line2, arg)
                }
                "pclose" if !skip => self.ex_pclose(forceit),
                "pedit" | "pbuffer" if !skip => {
                    // Open the preview window or popup and make it the current window.
                    let save = self.win.id;
                    let pvh = self.buf.opts.previewheight;
                    self.prepare_tagpreview(pvh);
                    let r = if long == "pbuffer" {
                        let (mut addr_count, mut line2) = (range.addr_count, range.line2);
                        if let Some(n) = self.scripts.ea.count {
                            (line2, addr_count) = (n as i64, addr_count.max(1));
                        }
                        self.ex_buffer_family("buffer", forceit, addr_count, line2, rest)
                    } else {
                        // Edit the file.
                        let text = format!(
                            "edit{} {}",
                            if forceit { "!" } else { "" },
                            expanded.as_deref().unwrap_or(&arg)
                        );
                        self.command_one(&text);
                        Ok(())
                    };
                    // The `+cmd` runs in the preview window.
                    if let Some(c) = ecmd.take()
                        && r.is_ok()
                        && (self.scripts.emsg_count == emsg0 || long == "pbuffer")
                    {
                        self.command(&c);
                    }
                    self.back_to_current_window(save);
                    r
                }
                "badd" | "balt" if !skip => {
                    let arg = expanded.as_deref().unwrap_or(rest);
                    self.ex_badd(long == "balt", arg)
                }
                "ball" | "sball" if !skip => {
                    let (mut addr_count, mut line2) = (range.addr_count, range.line2);
                    if let Some(n) = self.scripts.ea.count {
                        (line2, addr_count) = (n as i64, addr_count.max(1));
                    }
                    self.ex_buffer_all(if addr_count == 0 { 9999 } else { line2 });
                    Ok(())
                }
                "args" | "argglobal" | "arglocal" | "argadd" | "argdelete" | "argedit"
                | "argument" | "next" | "previous" | "Next" | "first" | "last" | "rewind"
                | "sargument" | "snext" | "sNext" | "sprevious" | "srewind" | "sfirst"
                | "slast" | "argdedupe" | "all" | "sall" | "wnext" | "wNext" | "wprevious"
                | "drop"
                    if !skip =>
                {
                    let (mut addr_count, mut line2) = (range.addr_count, range.line2);
                    if let Some(n) = self.scripts.ea.count {
                        (line2, addr_count) = (n as i64, addr_count.max(1));
                    }
                    // `ADDR_OTHER`: the default is 1.
                    if matches!(
                        long,
                        "next"
                            | "previous"
                            | "Next"
                            | "snext"
                            | "sprevious"
                            | "sNext"
                            | "wnext"
                            | "wNext"
                            | "wprevious"
                    ) && addr_count == 0
                    {
                        line2 = 1;
                    }
                    let arg = expanded.as_deref().unwrap_or(rest);
                    self.ex_arglist_cmd(long, forceit, addr_count, range.line1, line2, arg)
                }
                "tag" | "pop" | "tnext" | "tNext" | "tprevious" | "trewind" | "tfirst"
                | "tlast" | "tselect" | "tjump" | "stag" | "stselect" | "stjump" | "ptag"
                | "ppop" | "ptnext" | "ptNext" | "ptprevious" | "ptrewind" | "ptfirst"
                | "ptlast" | "ptselect" | "ptjump" | "ltag"
                    if !skip =>
                {
                    let (mut addr_count, mut line2) = (range.addr_count, range.line2);
                    if let Some(n) = self.scripts.ea.count {
                        (line2, addr_count) = (n as i64, addr_count.max(1));
                    }
                    let m = super::usercmd::uc_mods(&mods, self.cur_tabnr() as i64, false);
                    self.ex_tag_cmd(
                        long,
                        m,
                        forceit,
                        if addr_count > 0 { line2 } else { 1 },
                        rest,
                    );
                    Ok(())
                }
                // 0.13 `ex_log` of `vim._core.ex_cmd`: `util.wrapped_edit` reads `eap.smods`.
                "log" if !skip => {
                    let split = mods.tab.is_some_and(|t| t > 1)
                        || mods.split_all != 0
                        || mods.horizontal
                        || mods.vertical;
                    let m = super::usercmd::uc_mods(&mods, self.cur_tabnr() as i64, false);
                    self.ex_log(rest, split.then_some(m));
                    Ok(())
                }
                // quickfix.c
                _ if !skip && crate::editor::quickfix::is_qf_cmd(long) => {
                    let (mut addr_count, mut line1, mut line2) =
                        (range.addr_count, range.line1, range.line2);
                    // `ADDR_OTHER`: the default is 1.
                    if addr_t == AddrType::Other && addr_count == 0 {
                        line2 = 1;
                    }
                    // `correct_range`: none of them takes a zero.
                    (line1, line2) = (
                        if line1 == 0 { 1 } else { line1 },
                        if line2 == 0 { 1 } else { line2 },
                    );
                    if let Some(n) = self.scripts.ea.count {
                        (line2, addr_count) = (n as i64, addr_count.max(1));
                    }
                    let count = (addr_count > 0).then_some(line2);
                    let arg = expanded.as_deref().unwrap_or(rest);
                    let title = err_cmdline.clone();
                    self.ex_qf_cmd(
                        long,
                        forceit,
                        (addr_count > 0).then_some((line1, line2)),
                        count,
                        arg,
                        &title,
                    );
                    if std::mem::take(&mut self.qf.drop_nextcmd) {
                        next = None;
                    }
                    Ok(())
                }
                "tags" if !skip => {
                    self.do_tags();
                    Ok(())
                }
                "find" | "sfind" if !skip => {
                    let (mut addr_count, mut line2) = (range.addr_count, range.line2);
                    if let Some(n) = self.scripts.ea.count {
                        (line2, addr_count) = (n as i64, addr_count.max(1));
                    }
                    self.ex_find(
                        long == "sfind",
                        forceit,
                        addr_count,
                        line2,
                        expanded.as_deref().unwrap_or(rest),
                    )
                }
                "tabnext" | "tabprevious" | "tabNext" | "tabfirst" | "tabrewind" | "tablast"
                | "tabmove" | "tabclose" | "tabonly"
                    if !skip =>
                {
                    let count = (range.addr_count > 0).then_some(range.line2);
                    let (a, before) = (rest.trim_end_matches([' ', '\t']), &s[..range_len]);
                    match long {
                        "tabmove" => self.ex_tabmove(a, count, before),
                        "tabclose" => self.ex_tabclose(forceit, a, count, before),
                        "tabonly" => self.ex_tabonly(forceit, a, count, before),
                        _ => self.ex_tabnext(long, a, count, before),
                    }
                }
                "tabs" if !skip => {
                    self.ex_tabs();
                    Ok(())
                }
                "tabnew" | "tabedit" | "tabfind" if !skip => {
                    let count = (range.addr_count > 0).then_some(range.line2);
                    self.ex_tab_splitview(long, forceit, count, expanded.as_deref().unwrap_or(rest))
                }
                "argdo" | "bufdo" | "windo" | "tabdo" | "cdo" | "cfdo" | "ldo" | "lfdo"
                    if !skip =>
                {
                    // `correct_range`, then `EX_DFLALL`: every entry, buffer, window or tab page.
                    let (mut line1, mut line2) = (range.line1.max(1), range.line2.max(1));
                    if range.addr_count == 0 {
                        (line1, line2) = self.dflall_range(addr_t);
                    }
                    self.ex_listdo(long, forceit, line1, line2, rest);
                    Ok(())
                }
                "checktime" if !skip => {
                    let (mut addr_count, mut line2) = (range.addr_count, range.line2);
                    if let Some(n) = self.scripts.ea.count {
                        (line2, addr_count) = (n as i64, addr_count.max(1));
                    }
                    // `EX_BUFNAME`: the argument names a buffer (trailing blanks ignored).
                    let arg = rest.trim_end_matches([' ', '\t']);
                    if !arg.is_empty() && addr_count == 0 {
                        line2 = self.buflist_findpat_shown(arg, arg, false, false);
                        if line2 < 0 {
                            break 'doend;
                        }
                        addr_count = 1;
                    }
                    self.ex_checktime(addr_count, line2);
                    Ok(())
                }
                "bdelete" | "bwipeout" | "bunload" if !skip => {
                    let (mut addr_count, mut line2) = (range.addr_count, range.line2);
                    if let Some(n) = self.scripts.ea.count {
                        (line2, addr_count) = (n as i64, addr_count.max(1));
                    }
                    // `EX_BUFNAME`: a first word that is no count names a buffer.
                    let mut args = rest;
                    if !args.is_empty() && addr_count == 0 {
                        let p = crate::editor::bufdel::skiptowhite_esc(args);
                        line2 =
                            self.buflist_findpat_shown(&args[..p], args, long == "bwipeout", false);
                        if line2 < 0 {
                            break 'doend;
                        }
                        (addr_count, args) = (1, args[p..].trim_start_matches([' ', '\t']));
                    }
                    let action = match long {
                        "bdelete" => crate::editor::bufdel::BufAction::Del,
                        "bwipeout" => crate::editor::bufdel::BufAction::Wipe,
                        _ => crate::editor::bufdel::BufAction::Unload,
                    };
                    self.do_bufdel(action, args, addr_count, range.line1, line2, forceit)
                }
                "function" => {
                    self.ex_function(skip, forceit, bare);
                    if let Some(n) = self.scripts.nextcmd.take() {
                        next = Some(n);
                    }
                    Ok(())
                }
                "delfunction" => {
                    self.ex_delfunction(skip, forceit, bare);
                    if let Some(n) = self.scripts.nextcmd.take() {
                        next = Some(n);
                    }
                    Ok(())
                }
                "return" => {
                    self.ex_return(cstack, skip, bare);
                    if let Some(n) = self.scripts.nextcmd.take() {
                        next = Some(n);
                    } else {
                        next = None;
                    }
                    Ok(())
                }
                "endfunction" if !skip => {
                    self.ex_endfunction();
                    Ok(())
                }
                // A here document in an inactive block is read and thrown away.
                // `ex_map`, `ex_unmap`, `ex_mapclear`.
                n if !skip && super::super::mapping::map_command(n).is_some() => {
                    let (kind, mode, _) =
                        super::super::mapping::map_command(n).expect("checked above");
                    self.do_map(kind, bare, mode, forceit);
                    Ok(())
                }
                n if !skip && super::super::mapping::mapclear_mode(n).is_some() => {
                    let (mode, _) = super::super::mapping::mapclear_mode(n).expect("checked above");
                    self.do_mapclear(mode, forceit, bare, false);
                    Ok(())
                }
                n if !skip && super::super::mapping::abbrev_command(n).is_some() => {
                    let (kind, mode) =
                        super::super::mapping::abbrev_command(n).expect("checked above");
                    self.do_abbrev(kind, bare, mode);
                    Ok(())
                }
                n if !skip && super::super::mapping::abclear_mode(n).is_some() => {
                    let mode = super::super::mapping::abclear_mode(n).expect("checked above");
                    self.do_mapclear(mode, false, bare, true);
                    Ok(())
                }
                n if !skip && super::super::menu::is_menu_cmd(n) => {
                    let r = self.ex_menu(n, forceit, range.addr_count, range.line2, bare);
                    self.menu_emsg(r);
                    Ok(())
                }
                "emenu" if !skip => {
                    let r = (range.addr_count > 0).then_some((range.line1, range.line2));
                    let r = self.ex_emenu(bare, r);
                    self.menu_emsg(r);
                    Ok(())
                }
                "menutranslate" if !skip => {
                    let r = self.ex_menutranslate(bare);
                    self.menu_emsg(r);
                    Ok(())
                }
                "popup" if !skip => {
                    let r = self.ex_popup(forceit, bare);
                    self.menu_emsg(r);
                    Ok(())
                }
                "let" | "const" if skip => {
                    if let Some(h) = cmdline::heredoc_arg(bare) {
                        let cmdline = self.scripts.cmdlinep.clone();
                        if self.heredoc_is_typed(h) {
                            self.heredoc_pend(&cmdline, h, true, None);
                        } else {
                            let (_, nextcmd) = self.heredoc_get(&cmdline, h, true);
                            if nextcmd.is_some() {
                                next = nextcmd;
                            }
                        }
                    }
                    Ok(())
                }
                "command" if !skip => {
                    self.ex_command(&arg, forceit);
                    Ok(())
                }
                "delcommand" if !skip => {
                    self.ex_delcommand(bare);
                    Ok(())
                }
                "comclear" if !skip => {
                    self.ex_comclear();
                    Ok(())
                }
                "autocmd" | "augroup" if !skip => {
                    self.ex_autocmd(long == "augroup", bare, forceit);
                    if let Some(n) = self.scripts.nextcmd.take() {
                        next = Some(n);
                    }
                    Ok(())
                }
                _ if !skip && let Some(uc) = &user => {
                    let (mut line1, mut line2, mut addr_count) =
                        (range.line1, range.line2, range.addr_count);
                    // `ADDR_OTHER`: the default is 1, not the cursor line.
                    if addr_t == AddrType::Other && addr_count == 0 {
                        line2 = 1;
                    }
                    // `correct_range`
                    if argt & cmdline::ZEROR == 0 {
                        line1 = line1.max(1);
                        line2 = line2.max(1);
                    }
                    if argt & cmdline::DFLALL != 0 && addr_count == 0 {
                        (line1, line2) = self.dflall_range(addr_t);
                    }
                    // `set_cmd_count`
                    if let Some(n) = self.scripts.ea.count {
                        let n = n as i64;
                        if addr_t != AddrType::Lines {
                            line2 = n;
                            addr_count = addr_count.max(1);
                        } else {
                            line1 = line2;
                            line2 = if line2 >= i64::from(i32::MAX) - (n - 1) {
                                i64::from(i32::MAX)
                            } else {
                                line2 + n - 1
                            };
                            addr_count += 1;
                            line2 = line2.min(self.line_count() as i64);
                        }
                    }
                    let a = expanded.as_deref().unwrap_or(rest);
                    let ea = super::usercmd::UcArgs {
                        arg: a,
                        forceit,
                        line1,
                        line2,
                        addr_count,
                        reg: self.scripts.ea.reg,
                        mods: &mods,
                        tabnr: self.cur_tabnr() as i64,
                    };
                    self.do_ucmd(uc, &ea);
                    Ok(())
                }
                _ if skip => Ok(()),
                _ => {
                    if matches!(long, "split" | "vsplit" | "new" | "vnew" | "sview")
                        && range.addr_count > 0
                    {
                        self.scripts.ea_size = range.line2.max(1) as usize;
                    }
                    // `ex_splitview`: a `:split` in the quickfix window works like `:new` (not two quickfix windows), unless with `:tab`.
                    let head = match long {
                        "split" | "vsplit" if self.buf.opts.bt_quickfix() && mods.tab.is_none() => {
                            format!(
                                "{}new{} ",
                                if long == "vsplit" { "v" } else { "" },
                                if forceit { "!" } else { "" }
                            )
                        }
                        _ => s[range_len..head_len].to_string(),
                    };
                    let text = format!("{range_text}{head}{}", expanded.as_deref().unwrap_or(&arg));
                    self.scripts.arg_rest = arg_in
                        .get(arg.trim_end_matches([' ', '\t']).len()..)
                        .unwrap_or("")
                        .to_string();
                    if !self.command_one(&text) {
                        self.scripts.quitting = true;
                    }
                    self.scripts.ea_size = 0;
                    if std::mem::take(&mut self.scripts.drop_next) {
                        next = None;
                    }
                    if let Some(n) = self.scripts.nextcmd.take() {
                        next = Some(n);
                    }
                    Ok(())
                }
            };
            // The `+cmd` runs once the file or buffer is entered; after the buffer commands also when they failed.
            if let Some(c) = ecmd
                && res.is_ok()
                && (self.scripts.emsg_count == emsg0 || cmdline::is_buffer_cmd(long))
            {
                self.command(&c);
            }
            if let Err(e) = res {
                errormsg = Some(e);
            }
        }
        // The command called `do_cmdline` and an uncaught exception, a `:return` or a `:finish` came out of it: this one has
        // to find the conditionals of its own.
        if errormsg.is_none() {
            if self.scripts.need_rethrow {
                self.do_throw(cstack);
            } else if self.scripts.check_cstack {
                if self.input_finished_script() {
                    self.do_finish(cstack, true);
                } else if let Some(c) = self.func_call_of()
                    && self.scripts.calls[c].returned
                {
                    self.do_return(cstack, true, false, None);
                }
            }
            self.scripts.need_rethrow = false;
            self.scripts.check_cstack = false;
        }
        if let Some(mut e) = errormsg.filter(|e| !e.is_empty()) {
            // Only when nothing reported it already.
            if !self.scripts.did_emsg {
                if verbose {
                    // `DOCMD_VERBOSE` (sourcing): the command line follows the message.
                    e = format!("{e}: {err_cmdline}");
                }
                self.error(e);
            }
        }
        // The messages of the command that failed are thrown as an exception.
        self.do_errthrow(Some(cstack), cmd_name);
        self.scripts.cmdlinep = saved_cmdlinep;
        // `undo_cmdmod`
        self.scripts.cmod_hide = saved_hide;
        self.scripts.cmod_confirm = saved_confirm;
        self.scripts.cmod_lockmarks = saved_lockmarks;
        self.scripts.cmod_keepjumps = saved_keepjumps;
        self.scripts.cmod_browse = saved_browse;
        self.scripts.cmod_noswapfile = saved_noswapfile;
        if let Some(f) = saved_filter {
            self.scripts.cmod_filter = f;
        }
        if did_sandbox {
            self.scripts.sandbox -= 1;
        }
        if let Some(ei) = saved_ei {
            self.au_event_restore(ei);
        }
        // `undo_cmdmod`
        if let Some(v) = saved_verbose {
            self.buf.opts.verbose = v;
            self.global_opts.verbose = v;
        }
        self.scripts.cmod_split = saved_split;
        self.scripts.cmod_tab = saved_tab;
        if let Some(save) = saved_msg_silent {
            if !self.scripts.did_emsg || self.scripts.msg_silent > save {
                self.scripts.msg_silent = save;
            }
            self.scripts.emsg_silent = self.scripts.emsg_silent.saturating_sub(did_esilent);
            // "silent reg" or "silent echo x" inside "redir" leaves msg_col somewhere in the line: back to the first column.
            if self.msgs.redirecting() {
                self.msgs.silent_col = 0;
                self.msgs.start_col = 0;
            }
        }
        next.filter(|n| !n.is_empty())
    }

    /// `cmd_source`: `:source {file}`, or the lines of the buffer without one. Returns false to quit.
    pub(in crate::editor) fn source_cmd(
        &mut self,
        range: Option<&LineRange>,
        bang: bool,
        arg: &str,
    ) -> Res<bool> {
        if !arg.is_empty() && range.is_some() {
            return Err("E481: No range allowed".into());
        }
        if arg.is_empty() {
            if bang {
                return Err("E471: Argument required".into());
            }
            return Ok(self.source_buffer(range));
        }
        if bang {
            // `openscript`: Normal mode commands from a file are not supported.
            return Err(":source! is not supported (Normal mode commands from a file)".into());
        }
        self.source_name(&expand_env(arg))
    }

    /// `do_source` of a file name that is used as it is.
    pub(in crate::editor) fn source_name(&mut self, name: &str) -> Res<bool> {
        let name = name.to_string();
        let full = PathBuf::from(fix_fname(&name));
        let fname_exp = full.display().to_string();
        let buf = self.buf.id;
        // `SourceCmd` autocommands source the file themselves.
        if self.has_autocmd(super::auevents::EVENT_SOURCECMD, &fname_exp, None)
            && self.apply_autocmds(
                super::auevents::EVENT_SOURCECMD,
                Some(&fname_exp),
                Some(&fname_exp),
                false,
                Some(buf),
            )
        {
            if !self.aborting() {
                let buf = self.buf.id;
                self.apply_autocmds(
                    super::auevents::EVENT_SOURCEPOST,
                    Some(&fname_exp),
                    Some(&fname_exp),
                    false,
                    Some(buf),
                );
            }
            return Ok(true);
        }
        // `SourcePre` autocommands may make the file.
        self.apply_autocmds(
            super::auevents::EVENT_SOURCEPRE,
            Some(&fname_exp),
            Some(&fname_exp),
            false,
            Some(buf),
        );
        if full.is_dir() {
            self.info(format!("Cannot source a directory: \"{name}\""));
            return Err(format!("E484: Can't open file {name}"));
        }
        let Ok(bytes) = fs::read(&full) else {
            // `p_verbose > 1`
            if self.buf.opts.verbose > 1 {
                let msg = self.sourcing_prefix(&format!("could not source \"{name}\""));
                self.verbose_msg(msg);
            }
            return Err(format!("E484: Can't open file {name}"));
        };
        let r = self.source_verbose(
            &name,
            fname_exp.clone(),
            SourceCookie::new(&String::from_utf8_lossy(&bytes)),
        );
        let buf = self.buf.id;
        self.apply_autocmds(
            super::auevents::EVENT_SOURCEPOST,
            Some(&fname_exp),
            Some(&fname_exp),
            false,
            Some(buf),
        );
        Ok(r)
    }

    /// The text of a verbose message of `:source`: it says the line of the command when a script runs it.
    fn sourcing_prefix(&self, text: &str) -> String {
        match self.scripts.stack.last() {
            None => text.to_string(),
            Some(top) => format!("line {}: {text}", top.lnum),
        }
    }

    /// `do_source` of a file that was read: the messages of 'verbose' 2 and up around the script.
    fn source_verbose(&mut self, fname: &str, full: String, cookie: SourceCookie) -> bool {
        if self.buf.opts.verbose > 1 {
            let msg = self.sourcing_prefix(&format!("sourcing \"{fname}\""));
            self.verbose_msg(msg);
        }
        let go = self.source_text(full, cookie);
        if self.buf.opts.verbose > 1 {
            self.verbose_msg(format!("finished sourcing {fname}"));
            if let Some(top) = self.scripts.stack.last() {
                let name = top.sourcing_name();
                self.verbose_msg(format!("continuing in {name}"));
            }
        }
        go
    }

    /// `do_source` on the lines `range` of the current buffer (`cmd_source_buffer`).
    fn source_buffer(&mut self, range: Option<&LineRange>) -> bool {
        let n = self.line_count();
        let (a, b) = match self.lines(range, (1, n)) {
            Ok(r) => r,
            Err(e) => {
                self.error(e);
                return true;
            }
        };
        let name = match &self.buf.path {
            Some(p) => p.display().to_string(),
            None => format!(":source buffer={}", self.buf.id),
        };
        let text = self.buf.doc.text();
        let (lo, hi) = (a.max(1) - 1, b);
        let lines: Vec<String> = if lo < hi {
            text.lines_in(text.line_to_offset(lo)..text.line_end(hi - 1))
                .map(std::borrow::Cow::into_owned)
                .collect()
        } else {
            Vec::new()
        };
        self.source_text(name, SourceCookie::from_lines(lines, a.max(1) - 1))
    }

    /// `do_source_ext` once the lines are read: runs them with `name` on the execution stack.
    fn source_text(&mut self, name: String, cookie: SourceCookie) -> bool {
        let next = self.scripts.vars.len();
        let id = *self.scripts.ids.entry(PathBuf::from(&name)).or_insert(next);
        if id == next {
            self.scripts.vars.push(super::new_vars());
        }
        let before = std::mem::replace(&mut self.scripts.cur, id);
        self.scripts.last_seq += 1;
        let before_seq = std::mem::replace(&mut self.scripts.cur_seq, self.scripts.last_seq);
        self.scripts.stack.push(Frame {
            kind: FrameKind::Script,
            name: name.into(),
            lnum: 0,
            cookie,
        });
        let go = self.do_cmdline(None, true, true, true);
        self.scripts.stack.pop();
        self.scripts.cur = before;
        self.scripts.cur_seq = before_seq;
        go
    }

    /// `current_sctx` with `SOURCING_LNUM` added: the script a command runs in and its line there (0, 0 for one that was typed).
    pub(in crate::editor) fn current_sctx(&self) -> (usize, usize) {
        let sid = self.scripts.cur;
        let Some(top) = self.scripts.stack.last() else {
            return (sid, 0);
        };
        // In a function the script is the one it was defined in, and the line of its `:function` comes first.
        match self.scripts.calls.last() {
            Some(c) if top.kind == FrameKind::Func => (c.func.sid, c.func.sc_lnum + top.lnum),
            // `current_sctx` is the one of the autocommand, and `SOURCING_LNUM` is 0.
            _ if top.kind == FrameKind::Aucmd => self
                .aucmd_sctx(self.scripts.stack.len() - 1)
                .unwrap_or((sid, 0)),
            _ => (sid, top.lnum),
        }
    }

    /// `get_scriptname` of every script that was sourced: the file with the home directory as `~`.
    pub(in crate::editor) fn script_names(&self) -> std::collections::HashMap<usize, String> {
        let home = std::env::var("HOME").ok().filter(|h| !h.is_empty());
        self.scripts
            .ids
            .iter()
            .map(|(path, &id)| {
                let name = path.display().to_string();
                let name = match &home {
                    Some(h)
                        if name
                            .strip_prefix(h.as_str())
                            .is_some_and(|r| r.is_empty() || r.starts_with('/')) =>
                    {
                        format!("~{}", &name[h.len()..])
                    }
                    _ => name,
                };
                (id, name)
            })
            .collect()
    }

    /// Runs `text` as a script called `name` (a color scheme rim carries).
    pub(in crate::editor) fn source_string(&mut self, name: &str, text: &str) -> bool {
        self.source_text(name.to_string(), SourceCookie::new(text))
    }

    /// `do_source` for the init file: runs `path` if it exists.
    pub(in crate::editor) fn source_file(&mut self, path: &std::path::Path) -> Res<bool> {
        self.source_name(&path.display().to_string())
    }
}

/// `fix_fname` (`vim_FullName` forced): the directory of the file made absolute with its symbolic
/// links and `..` resolved (`path_full_dir_name`), the file name itself as written. When the
/// directory is not there the name stays as it is.
pub(in crate::editor) fn fix_fname(name: &str) -> String {
    let (dir, file) = match name.rfind('/') {
        Some(i) => (&name[..=i], &name[i + 1..]),
        None if name == ".." => ("..", ""),
        None => ("", name),
    };
    // A trailing `/..` belongs to the directory.
    let (dir, file) = if file == ".." {
        (name, "")
    } else {
        (dir, file)
    };
    let Ok(abs) = std::fs::canonicalize(if dir.is_empty() { "." } else { dir }) else {
        return name.to_string();
    };
    let abs = abs.display().to_string();
    if file.is_empty() {
        abs
    } else if abs.ends_with('/') {
        format!("{abs}{file}")
    } else {
        format!("{abs}/{file}")
    }
}

/// `os_get_userdir`: the home directory of `name` (`getpwnam`), none when there is no such user.
fn user_dir(name: &str) -> Option<String> {
    let name = std::ffi::CString::new(name).ok()?;
    // SAFETY: `getpwnam` reads a NUL-terminated name and returns a pointer to a static `passwd`,
    // checked for null; the string it points to is copied before anything else can replace it.
    unsafe {
        let pw = libc::getpwnam(name.as_ptr());
        if pw.is_null() || (*pw).pw_dir.is_null() {
            return None;
        }
        Some(
            std::ffi::CStr::from_ptr((*pw).pw_dir)
                .to_str()
                .ok()?
                .to_string(),
        )
    }
}

/// `expand_env_esc(.., one = true)`: `~` at the start and `$VAR`, `${VAR}` anywhere are replaced by
/// what the environment has. An unset `$VAR` (or one with an empty value) is removed; an unset
/// `${VAR}`, an empty one stay as written; `~user` is the home directory of that user (kept as written
/// when there is no such user). A backslash drops itself and keeps the char after it as written, not
/// expanded.
pub(in crate::editor) fn expand_env(s: &str) -> String {
    expand_env_opt(s, true, true, false)
}

/// `expand_env_esc(.., one)` with the backslash kept (`halve` false: `expand_env_save`) or dropped (`backslash_halve` after
/// it). `one`: the string is one file name, so a `~` after a blank or a comma is not expanded.
pub(in crate::editor) fn expand_env_opt(
    s: &str,
    one: bool,
    halve: bool,
    keep_unset: bool,
) -> String {
    let src = skipwhite(s);
    let b = src.as_bytes();
    let (mut out, mut i, mut at_start) = (String::new(), 0, true);
    let idc = |c: u8| c.is_ascii_alphanumeric() || c == b'_';
    while i < b.len() {
        // What replaces the text from `i` to `end` (an empty one removes it); none: kept as written.
        let mut repl: Option<(String, usize)> = None;
        if b[i] == b'~' && at_start {
            if b.get(i + 1)
                .is_none_or(|c| *c == b'/' || b" ,\t\n".contains(c))
            {
                if let Some(home) = std::env::var("HOME").ok().filter(|v| !v.is_empty()) {
                    repl = Some((home, i + 1));
                }
            } else {
                // `~user`: the home directory of that user; one that does not exist stays as written.
                let end = src[i + 1..]
                    .find(['/', ' ', '\t', '\n'])
                    .map_or(src.len(), |j| i + 1 + j);
                if let Some(dir) = user_dir(&src[i + 1..end]) {
                    repl = Some((dir, end));
                }
            }
        } else if b[i] == b'$' {
            let braced = b.get(i + 1) == Some(&b'{');
            let (name, end) = if braced {
                match src[i + 2..].find('}') {
                    Some(e) => (&src[i + 2..i + 2 + e], i + 2 + e + 1),
                    None => ("", i + 1),
                }
            } else {
                let mut t = i + 1;
                while t < b.len() && idc(b[t]) {
                    t += 1;
                }
                (&src[i + 1..t], t)
            };
            // A lone `$` is kept.
            if end != i + 1 {
                match std::env::var(name).ok().filter(|v| !v.is_empty()) {
                    Some(v) => repl = Some((v, end)),
                    None if !braced && !keep_unset => repl = Some((String::new(), end)),
                    None => {}
                }
            }
        }
        if let Some((v, end)) = repl {
            out.push_str(&v);
            // A path separator right after a value that ends in one is not doubled.
            i = if v.ends_with('/') && b.get(end) == Some(&b'/') {
                end + 1
            } else {
                end
            };
            continue;
        }
        at_start = false;
        // A backslash keeps the next char as it is, not expanded; `halve` drops it too. A blank or a comma starts a new name for `~`.
        if b[i] == b'\\' && i + 1 < b.len() {
            if !halve {
                out.push('\\');
            }
            i += 1;
        } else if (b[i] == b' ' || b[i] == b',') && !one {
            at_start = true;
        }
        let l = src[i..].chars().next().map_or(1, char::len_utf8);
        out.push_str(&src[i..i + l]);
        i += l;
    }
    out
}

impl Editor {
    /// `nvim_parse_cmd(line)` (`parse_cmdline` with `skipmods` false) as far as `exmode.lua` reads it: the full name of the command
    /// (empty for a range or modifiers alone) and whether `args` has items; `None` where it fails ("Parsing command-line"). The
    /// range may search or move the cursor: both are put back.
    pub(in crate::editor) fn nvim_parse_cmd(&mut self, line: &str) -> Option<(String, bool)> {
        let save = ((self.win.line, self.win.col), self.last_search.clone());
        let r = self.parse_cmdline_api(line);
        ((self.win.line, self.win.col), self.last_search) = save;
        r
    }

    fn parse_cmdline_api(&mut self, line: &str) -> Option<(String, bool)> {
        let rest = match cmdline::parse_modifiers(line) {
            Ok((r, _)) => r,
            // No command: an empty line or a comment fails, blanks, colons or modifiers alone are a command without a name.
            // shortcut: modifiers followed by a comment pass (`parse_modifiers` does not say where it stopped), when a caller cares
            Err(_) => {
                return (!line.is_empty()
                    && !line.trim_start_matches([' ', '\t', ':']).starts_with('"'))
                .then(|| (String::new(), false));
            }
        };
        let name_of = |t: &str| -> usize {
            if cmdline::one_letter_k(t) || cmdline::one_letter_s(t) {
                return 1;
            }
            let n = t.bytes().take_while(u8::is_ascii_alphabetic).count();
            if n == 0 && t.starts_with(['@', '!', '=', '>', '<', '&', '~', '#']) {
                1
            } else {
                n
            }
        };
        // `find_excmd_after_range`: the command, to know what the range counts.
        let peek = cmdline::skip_range(rest);
        let found = cmdline::lookup(&peek[..name_of(peek)]);
        let ufound = if found.is_none() && peek.starts_with(|c: char| c.is_ascii_uppercase()) {
            self.find_ucmd(&peek[..peek.bytes().take_while(u8::is_ascii_alphanumeric).count()])
        } else {
            super::usercmd::Found::None
        };
        let addr_t = match (&found, &ufound) {
            (Some(d), _) => cmdline::addr_type(d.long),
            (None, super::usercmd::Found::Cmd(uc, _)) => uc.addr,
            (None, super::usercmd::Found::Ambiguous) => return None,
            _ => AddrType::Lines,
        };
        let range = self
            .parse_cmd_address(
                rest,
                addr_t,
                false,
                matches!(ufound, super::usercmd::Found::Cmd(..)),
                false,
            )
            .ok()?;
        let cmd = rest[range.end..].trim_start_matches([' ', '\t', ':']);
        if cmd.starts_with('"') {
            return None;
        }
        if cmd.is_empty() {
            return Some((String::new(), false));
        }
        let (user, n_full) = match ufound {
            super::usercmd::Found::Cmd(uc, len) => (Some(uc), len),
            _ => (None, name_of(peek)),
        };
        let dflag = if user.is_some() {
            None
        } else {
            cmdline::delete_flag(&peek[..n_full])
        };
        let def = cmdline::lookup(&peek[..n_full - usize::from(dflag.is_some())]);
        let (name, argt) = match (def, &user) {
            (Some(d), _) => (d.long.to_string(), d.argt),
            (None, Some(u)) => (u.name.clone(), u.argt),
            (None, None) => return None,
        };
        let mut p = &peek[n_full..];
        // `parse_bang`
        let forceit =
            p.starts_with('!') && !matches!(name.as_str(), "substitute" | "&" | "&&" | "~");
        if forceit {
            p = &p[1..];
        }
        let arg = if name == "!" { p } else { skipwhite(p) };
        let arg = if argt & TRLBAR != 0 {
            cmdline::separate_nextcmd(arg, argt, &name).0
        } else {
            arg.to_string()
        };
        if (argt & BANG == 0 && forceit && name != "read")
            || (argt & RANGE == 0 && range.addr_count > 0)
        {
            return None;
        }
        // `parse_count`: a count of zero (`E939`).
        if argt & cmdline::COUNT != 0 && arg.starts_with(|c: char| c.is_ascii_digit()) {
            let after = arg.trim_start_matches(|c: char| c.is_ascii_digit());
            let counts =
                argt & cmdline::BUFNAME == 0 || after.is_empty() || after.starts_with([' ', '\t']);
            if counts
                && argt & ZEROR == 0
                && arg[..arg.len() - after.len()].bytes().all(|c| c == b'0')
            {
                return None;
            }
        }
        // `args`: one item with `EX_NOSPC`, else the words.
        let has_args = if argt & cmdline::NOSPC != 0 {
            !arg.is_empty()
        } else {
            !arg.trim_matches([' ', '\t']).is_empty()
        };
        Some((name, has_args))
    }
}
