# Autocommands

`:autocmd`, `:augroup`, `:doautocmd`, `:doautoall` and the events are Neovim's `autocmd.c` in
`crates/rim/src/editor/script/autocmd.rs`; the table of events (names, numbers, window-local ones) is
`script/auevents.rs`, generated from Neovim's `auevents.lua` by `tools/auevents.py`; the API functions are `api/autocmd.c` in
`script/autocmdapi.rs`. The corpora `autocmd` to `autocmd16` and `autocmdapi` compare them with Neovim (`cases/autocmd*.vim`); the events of the main loop, of the exit, of the terminal and of nested command lines, which `feedkeys()` cannot reach, have unit tests in `editor/tests.rs` (their values recorded from a running Neovim).

## Commands

- `:autocmd [group] {event} {pat} [++once] [++nested] {cmd}` adds, `:autocmd! ...` removes, without a command it lists (`--- Autocommands ---`,
  the group, the event, the pattern, the commands; `:verbose` adds `Last set from`). Errors and their numbers are Neovim's (`E215`, `E216`,
  `E219`, `E220`, `E680`, `E983`, `E1155`...). Patterns are file patterns (`file_pat_to_reg_pat`), `<buffer>`, `<buffer=N>` and
  `<buffer=abuf>` are buffer-local; a pattern without `/` matches the tail of the name.
- `:augroup {name}`, `:augroup END`, `:augroup! {name}` (`W19`, `E367`, `E936`). Neovim's own groups (`nvim.popupmenu`, `nvim.terminal`,
  `nvim.cmdwin`, `nvim.swapfile`, `nvim.tty`, then `nvim.tty.attach` without a terminal at startup, or with one `nvim.tty.background`
  (with 'ttyfast') and `nvim.progress`) exist, without their autocommands, but for the native ones of the terminal
  (`editor/ttydetect.rs`): the `TermResponse` handlers of the background and 'termguicolors', the `VimEnter` one that sets
  'termguicolors', and the `Progress` handler `Display native progress bars`, which writes OSC 9;4 to the terminal (`ESC ]9;4;1;N ESC \`
  for `running` with a percent, `ESC ]9;4;3 ESC \` without, `ESC ]9;4;0;0 ESC \` else; `nvim_ui_send()`: bytes taken by the next frame).
  They list as `<Lua N: vim/tty:37>`, `<Lua N: vim/_core/defaults:832>`, `<Lua N: vim/_core/defaults:1108>` with the `N` of
  `nvim --clean` 0.13 in a terminal, counted as its startup makes Lua functions (`TtyDetect::lua_fn`; the multicursor query of
  `vim._core.mcursor` is counted, not sent). The `-c` commands run before `VimEnter` (`exe_commands`). `nvim_del_augroup_by_id()` of an id with no group gives `E367: No such group id: N`.
- `:doautocmd [<nomodeline>] [group] {event} [fname]` and `:doautoall` (every loaded buffer). `:noautocmd {cmd}` runs the command with
  every event off (`au_event_disable`). `'eventignore'` and `'eventignorewin'` (`E474` for a name that is not an event) are honoured.
- `exists('#Event')`, `exists('#Group#Event#pat')`, `exists('##Event')` (`au_exists`, `autocmd_supported`).
- The commands of an event run through `do_cmdline` with `DOCMD_NOWAIT` (`Editor::apply_autocmds`): their messages do not go below each other
  unless something before turned `msg_scroll` on (a typed command line, an error), and they hold no hit-enter prompt back.
- `<afile>`, `<abuf>`, `<amatch>` in file names and `expand()`; `v:cmdarg`/`v:cmdbang` for the events of reading and writing.

## API functions

`nvim_create_autocmd({event}, {opts})` (`buf`/`buffer`, `callback`, `command`, `desc`, `group`, `nested`, `once`, `pattern`; it returns the
number of the autocommands it made), `nvim_get_autocmds({opts})` (`event`, `group`, `pattern`, `buf`/`buffer`, `id`), `nvim_del_autocmd({id})`,
`nvim_clear_autocmds({opts})`, `nvim_create_augroup({name}, {opts})` (`clear`), `nvim_del_augroup_by_id({id})`,
`nvim_del_augroup_by_name({name})` (both delete the autocommands of the group too) and `nvim_exec_autocmds({event}, {opts})` (`group`,
`pattern`, `buf`/`buffer`, `modeline`, `data`), with Neovim's checks and messages (`E5555: API call: ...`). A callback is the name of a Vim
function: it is called without arguments and what it returns does not matter (a Funcref is nil to the API: `Invalid 'callback'`). `:autocmd`
lists it as `<vim function: Name>`, a `desc` follows in brackets. Neovim has no `autocmd_add()`, `autocmd_get()` and `autocmd_delete()` (they
are Vim's).

While an autocommand runs, the call stack (`<stack>`, `expand('<sfile>')`, error messages: `Error detected while processing BufEnter
Autocommands for "*"..`) has its frame, the function calls of the caller are put aside (`save_funccal`), the last search pattern is kept,
and nesting stops at 10 (`E218`).

## Where events fire

| Events | Where |
|---|---|
| `User` | `:doautocmd` only |
| `CmdUndefined`, `FuncUndefined` | an unknown user command (`find_ucmd` is tried again), an unknown function (`call_user`) |
| `FileType`, `Syntax` | `:set filetype`, `:setfiletype`, modelines; `FileType` after `BufReadPost` when no autocommand set the filetype a buffer got |
| `OptionSet` | `:set`, `:setlocal`, `:setglobal`, `:let &opt` (`v:option_*`; after each option of a `:set` line, before the next is set), not while starting (`starting`). For 'modified' it is deferred (`aucmd_defer_modified`, as `MarkSet`), also when `changed()` or `unchanged()` turn the flag (`Buffer::set_modified` records the turn, `Editor::queue_modified_turns` queues it): `:setlocal` values, the buffer current; not for an unlisted `nofile` buffer, not inside another `OptionSet`, not for a turn made before the first `OptionSet` autocommand (Neovim 0.13 dropped `BufModifiedSet`) |
| `SourcePre`, `SourcePost`, `SourceCmd` | `:source` and every other `do_source` (the init file, color schemes) |
| `FocusGained`, `FocusLost` | the terminal's focus reports |
| `ColorSchemePre`, `ColorScheme` | `:colorscheme` (`ColorScheme` only when a scheme was found) |
| `SessionWritePre`, `SessionWritePost` | `:mksession`: `Pre` once the file can be written, `Post` at the end (also when it could not be written) |
| `MenuPopup` | the pop-up menu of the right button, after what Neovim's default autocommand does |
| `BufNew`, `BufAdd` | every `buflist_new`: `:e`, `:enew`, `:new`, `:badd`, `bufadd()`, the argument list, the alternate name of `:w`/`:file`/`:saveas` |
| `BufLeave`, `BufEnter`, `BufWinLeave`, `BufWinEnter`, `BufHidden` | switching buffers (`:e`, `:b`, `:bd` of the current one...), splitting, closing and entering windows; `BufWinLeave`/`BufHidden` (and `BufUnload`/`BufDelete` of a buffer that goes) run before the window shows the new buffer |
| `BufUnload`, `BufDelete`, `BufWipeout` | `close_buffer`/`buf_freeall`: `:bunload`, `:bdelete`, `:bwipeout`, `'bufhidden'`, a reused empty buffer |
| `BufReadPre`, `BufReadPost`, `BufNewFile` | a buffer read from its file when it is entered or edited; `BufReadPre`/`FileReadPre` run before the file is read, on an empty buffer (lines they add stay below the file; `E200` when they deleted the file, `E201` when they changed the buffer); after `BufReadPost`, `BufWritePost`, `FileAppendPost`, `VimLeave`, `VimLeavePre`, 'modified' is what it was before them (same buffer) |
| `FileReadPre`, `FileReadPost` | `:read file` |
| `BufWriteCmd`/`Pre`/`Post`, `FileWriteCmd`/`Pre`/`Post`, `FileAppendCmd`/`Pre`/`Post` | `:w` of the whole buffer, of a range, `:w >>`, `:wq`, `:x`, `:wall` (with the buffer written current: in a window that shows it, else in the autocommand window); a `Cmd` autocommand writes instead of rim (an `acwrite` buffer needs one: `E676`), `E203` when the `Pre` ones delete the buffer |
| `BufFilePre`, `BufFilePost` | `:file {name}`, `:0file` |
| `WinNew`, `WinEnter`, `WinLeave`, `WinClosed` | `:split` and its family, `Ctrl-W` moves, `win_gotoid()`, `:close`, `:only`, `:quit` of a window |
| `WinNewPre` | before a window is split off; the layout is locked while it runs (`E242` for a split, `E1312` for `:close`, `:only`, `:hide`, `:quit`) |
| `InsertEnter`, `InsertChange`, `InsertCharPre` (not for keys a count or `.` repeats: `KeyStuffed`), `InsertLeavePre`, `InsertLeave`, `ModeChanged`, `TextYankPost`, `TextPutPre`, `TextPutPost`, `RecordingEnter`, `RecordingLeave`, `SearchWrapped` | the keys that change the mode, a yank, a put (`put_do_autocmd` of `do_put`: `p`, `:put`, Visual put, Insert `Ctrl-R`, the `.` register (both before its text goes in), a paste (`nvim_put()`, register `_`; Replace mode none); `v:event` has `regcontents`, `regname`, `regtype`, `operator`, `visual`; text lock; `:lockmarks` restores `'[`/`']` before `TextPutPost`), `q`, a search that wraps |
| `CursorMoved`, `CursorMovedI`, `TextChanged`, `TextChangedI`, `SafeState`, `WinScrolled`, `WinResized` | the main loop before it waits for a key (`Editor::main_loop_check`: `normal_check`, `ins_redraw`); an edit on the cursor line counts as a move |
| `CursorHold`, `CursorHoldI` | `'updatetime'` ms without a key (`Editor::cursorhold`), once until the next key, not while an operator or a count waits |
| `CmdlineEnter`, `CmdlineChanged`, `CursorMovedC`, `CmdlineLeavePre`, `CmdlineLeave` | the `:`, `/`, `?`, `=` lines and the `-` lines of `:append` and of here documents; `v:event` has `cmdtype` and `cmdlevel` (the `=` line of `Ctrl+R` and a line typed in the command-line window are nested), `CmdlineLeave` an `abort` the autocommand may set; `v:char` is the key that ended the line |
| `CmdwinEnter`, `CmdwinLeave` | the command-line window (`cmdwin.lua`: `CmdwinEnter` once the window is made, `CmdwinLeave` when it closes, with `getcmdwintype()` already empty); its buffer-local `WinClosed` and `BufWinLeave` callbacks are real autocommands (listed as `<Lua 197: vim/_core/cmdwin:119>` and `<Lua 198: vim/_core/cmdwin:138>`, ids of `nvim_create_autocmd()`, run natively by `NativeAu` of `script/autocmd.rs`; `nvim_get_autocmds()` gives them without `callback`) |
| `VimEnter`, `UIEnter`, `QuitPre`, `ExitPre`, `VimLeavePre`, `VimLeave`, `UILeave` | the end of the start (after the init file and the files); `:q`, `:qa`, `:wq`, `:x` and their family (`getout`, once); `ExitPre` only when the quit will exit (`check_more`: not with more files of the argument list to edit); `:cquit` runs no `QuitPre`/`ExitPre`; `v:exiting` is set when the quit starts, so the `:defer` functions of the running functions see it |
| `VimResized`, `VimSuspend`, `VimResume`, `Signal` | a new terminal size; `Ctrl-Z` and `:suspend` (`VimResume` with the first input after); `SIGUSR1` |
| `StdinReadPre`, `StdinReadPost` | `rim -` |
| `BufReadCmd`, `FileReadCmd` | a buffer read, `:r file`: the autocommand reads instead of rim |
| `FileChangedRO` | the first change of a 'readonly' buffer, before `W10` (another buffer may not be edited meanwhile: `E788`, also `CTRL-^`, jumps to another buffer and `:q`) |
| `ShellCmdPost`, `ShellFilterPost` | `:!`; a filter and `:r !` |
| `FileChangedShell`, `FileChangedShellPost` | a file changed outside rim (`:checktime`, the checks after `:!`, entering a buffer, focus gained: [checktime.md](checktime.md)); buffers may not change while the first runs (`E811`) |
| `MarkSet` | `m`, `:mark`, `:k`, `setpos()`, `:delmarks` (line and column 0, only for a mark that was set); deferred as Neovim's (`aucmd_defer`): it runs when the main loop waits or at `:sleep`, with the buffer of the mark current and `v:event` `name`, `line`, `col` |
| `TabMoved` | `:tabmove`, `:+tabmove`... (`tabpage_move`), deferred as `MarkSet`: `<amatch>` the old number, `v:event` `tabnr_old`, `tabnr_new` |
| `DirChangedPre`, `DirChanged` | `:cd`, `:lcd`, `:tcd`, `:bcd` (scope `buffer`; none while a `:bcd` keeps the process in its directory), `:lcd!`/`:tcd!`/`:bcd!`, `chdir()`, entering a buffer with a `:bcd` directory (scope `buffer`) or a window with another local directory (`changed_window` true); not while a buffer is changed in its directory without being current |

A write is synchronous, as in Neovim: `BufWritePost` comes after the file is written. A redirection gets the line `"name" ` of `filemess` that a write (and `:read`) begins with, as Neovim's does.

## Not the same as Neovim

- `CompleteChanged`, `CompleteDonePre`, `CompleteDone` and `TextChangedP` (`editor/insexpand.rs`) fire as in Neovim's Insert completion: `v:event` of the first has `completed_item`, `height`, `width`, `row`, `col`, `size` and `scrollbar` (the place the pop-up menu would have: `editor/pum.rs`), of the last `complete_word`, `complete_type` (`keyword` or `eval`) and `reason` (`accept`, `cancel`, `discard`); `TextChangedI` waits while the menu is up and `TextChangedP` runs instead.

- Events of what rim does not have never fire: `Term*` but `TermResponse`, `Chan*`, `TextChangedT` (no
  terminal, no jobs), `SpellFileMissing`, `SwapExists` (no swap
  file), `DiffUpdated`, `SessionLoad*`, `Progress`
  (no `nvim_echo()`), `CmdAtom` (`input_cmdatom.c`, not ported), `Lsp*`, `DiagnosticChanged`, `PackChanged*` (Lua runtime). `TermResponse` fires for each reply of the terminal
  (`v:termresponse` set first, forced as `do_termresponse_autocmd`; see rim.md for the replies). `Filter*` fire only with 'shelltemp', off by default (rim has none), and `GUIEnter`,
  `GUIFailed`, `EncodingChanged`, `FileEncoding`, `RemoteReply` never fire in Neovim either.
- `v:char` of a Backspace or Delete that ends the command line is U+0095 (Neovim gives the lone byte 0x95: rim's strings are UTF-8);
  the text of `rim -` is read before the init file, so `StdinReadPre` sees it (`shortcut:` in `cmdline.rs`, `buffers.rs`).
- No Lua callbacks (no Lua), so `data` of `nvim_exec_autocmds()` reaches no one.
- The numbers `nvim_create_autocmd()` gives start at 1: Neovim's default autocommands (Lua) took the first ones there.
- A buffer no window shows gets its autocommands (a write of `:wall`, `:doautoall`, `setbufline()`) in the autocommand window
  (`aucmd_prepbuf`, `script/bufline.rs` `with_buffer`): the options of the current window, the first line, `win_gettype()` `autocmd`,
  counted last by `winnr('$')` while it is the current window; `:close` and `:hide` of it are `E813`, `:only` and `:resize` do
  nothing there, and `:split` splits the last window of the layout (Neovim's is a floating window).
- The `Syntax` event matches an empty value (rim has no 'syntax' option).
- `<amatch>` of `FuncUndefined` for an `s:` function is `<SNR>..` (Neovim shows its raw special bytes).
- A pattern the translation to a Rust regex cannot take fails without `vim_regcomp`'s error.
- The default groups of Neovim have no autocommands, so a bare `:autocmd` lists only what the user made.
