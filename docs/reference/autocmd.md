# Autocommands

`:autocmd`, `:augroup`, `:doautocmd`, `:doautoall` and the events are Neovim's `autocmd.c` in
`crates/rim/src/editor/script/autocmd.rs`; the table of events (names, numbers, window-local ones) is
`script/auevents.rs`, generated from Neovim's `auevents.lua` by `tools/auevents.py`; the API functions are `api/autocmd.c` in
`script/autocmdapi.rs`. The corpora `autocmd` to `autocmd7` and `autocmdapi` compare them with Neovim (`cases/autocmd*.vim`).

## Commands

- `:autocmd [group] {event} {pat} [++once] [++nested] {cmd}` adds, `:autocmd! ...` removes, without a command it lists (`--- Autocommands ---`,
  the group, the event, the pattern, the commands; `:verbose` adds `Last set from`). Errors and their numbers are Neovim's (`E215`, `E216`,
  `E219`, `E220`, `E680`, `E983`, `E1155`...). Patterns are file patterns (`file_pat_to_reg_pat`), `<buffer>`, `<buffer=N>` and
  `<buffer=abuf>` are buffer-local; a pattern without `/` matches the tail of the name.
- `:augroup {name}`, `:augroup END`, `:augroup! {name}` (`W19`, `E367`, `E936`). Neovim's own groups (`nvim.popupmenu`, `nvim.terminal`,
  `nvim.cmdwin`, `nvim.swapfile`) exist, without their autocommands.
- `:doautocmd [<nomodeline>] [group] {event} [fname]` and `:doautoall` (every loaded buffer). `:noautocmd {cmd}` runs the command with
  every event off (`au_event_disable`). `'eventignore'` and `'eventignorewin'` (`E474` for a name that is not an event) are honoured.
- `exists('#Event')`, `exists('#Group#Event#pat')`, `exists('##Event')` (`au_exists`, `autocmd_supported`).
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
| `OptionSet` | `:set`, `:setlocal`, `:setglobal`, `:let &opt` (`v:option_*`), not while starting (`starting`) |
| `SourcePre`, `SourcePost`, `SourceCmd` | `:source` and every other `do_source` (the init file, color schemes) |
| `FocusGained`, `FocusLost` | the terminal's focus reports |
| `ColorSchemePre`, `ColorScheme` | `:colorscheme` (`ColorScheme` only when a scheme was found) |
| `SessionWritePost` | `:mkview` (also when the file could not be written) |
| `MenuPopup` | the pop-up menu of the right button, after what Neovim's default autocommand does |
| `BufNew`, `BufAdd` | every `buflist_new`: `:e`, `:enew`, `:new`, `:badd`, `bufadd()`, the argument list, the alternate name of `:w`/`:file`/`:saveas` |
| `BufLeave`, `BufEnter`, `BufWinLeave`, `BufWinEnter`, `BufHidden` | switching buffers (`:e`, `:b`, `:bd` of the current one...), splitting, closing and entering windows |
| `BufUnload`, `BufDelete`, `BufWipeout` | `close_buffer`/`buf_freeall`: `:bunload`, `:bdelete`, `:bwipeout`, `'bufhidden'`, a reused empty buffer |
| `BufReadPre`, `BufReadPost`, `BufNewFile` | a buffer read from its file when it is entered or edited |
| `FileReadPre`, `FileReadPost` | `:read file` |
| `BufWriteCmd`/`Pre`/`Post`, `FileWriteCmd`/`Pre`/`Post`, `FileAppendCmd`/`Pre`/`Post` | `:w` of the whole buffer, of a range, `:w >>`, `:wq`, `:x`, `:wall`; a `Cmd` autocommand writes instead of rim (an `acwrite` buffer needs one: `E676`), `E203` when the `Pre` ones delete the buffer |
| `BufFilePre`, `BufFilePost` | `:file {name}`, `:0file` |
| `WinNew`, `WinEnter`, `WinLeave`, `WinClosed` | `:split` and its family, `Ctrl-W` moves, `win_gotoid()`, `:close`, `:only`, `:quit` of a window |

A write on a thread (`:w` of the buffer's own file) is waited for when a `BufWritePost` autocommand matches, so the event comes after the
file is written. A redirection gets the line `"name" ` of `filemess` that a write (and `:read`) begins with, as Neovim's does.

## Not the same as Neovim

- The events of the modes (`InsertEnter`, `ModeChanged`, `CursorMoved`, `TextChanged`, `TextYankPost`, `Cmdline*`, `CmdwinEnter`...),
  of Vim's life (`VimEnter`, `VimLeave`, `QuitPre`, `ExitPre`, `VimResized`, `VimSuspend`), `DirChanged`, `ShellCmdPost`,
  `Filter*`, `StdinRead*`, `CursorHold`, `SafeState`, `MarkSet`, `WinScrolled`, `WinResized`, `Tab*`, `FileChanged*` and
  `DiffUpdated` are known names but never fire yet.
- No Lua callbacks (no Lua), so `data` of `nvim_exec_autocmds()` reaches no one. The name of a callback in a listing is not in `SpecialKey`.
- The numbers `nvim_create_autocmd()` gives start at 1: Neovim's default autocommands (Lua) took the first ones there.
- The file is read before `BufReadPre`/`FileReadPre` run, so they cannot make it or see an empty buffer (`shortcut:` in `autocmd.rs` and
  `ex.rs`).
- `BufWinLeave`/`BufHidden` of a buffer a window leaves run once the window shows the new buffer; Neovim runs them before
  (`shortcut:` in `autocmd.rs`). The events of a write run with the current buffer, not the one written (`aucmd_prepbuf`).
- `OptionSet` runs once the whole `:set` is done, not after each option (`shortcut:` in `autocmd.rs`).
- The `Syntax` event matches an empty value (rim has no 'syntax' option).
- `:doautoall` does not apply the modelines of a buffer no window shows.
- `<amatch>` of `FuncUndefined` for an `s:` function is `<SNR>..` (Neovim shows its raw special bytes).
- A pattern the translation to a Rust regex cannot take fails without `vim_regcomp`'s error.
- The default groups of Neovim have no autocommands, so a bare `:autocmd` lists only what the user made.
