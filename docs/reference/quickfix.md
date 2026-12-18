# Quickfix and location lists

Port of Neovim's `quickfix.c`: `crates/rim/src/editor/quickfix.rs` (the lists, 'errorformat', the commands, the builtins) and
`crates/rim/src/editor/qfwin.rs` (the quickfix and location list windows). Corpora `qf` and `qfwin`
(`python3 -I tools/qf_cases.py [list|win] > cases/qf.vim`, `qfwin.vim`, recorded with `tools/vimscript_oracle.py`; both run in a
directory of their own, `CWD_CORPORA`).

## Data

- `QfState` (`Editor::qf`): the stacks by number (`stacks`, 0 is the quickfix stack `QF_STACK`), `last_qf_id`, the ids of
  `'makeef'` names, the `'quickfixtextfunc'` callback, the `.`/`$` of the command being parsed (`addr`: `qf_set_addr` before the
  range, read by `AddrType::Quickfix`/`QuickfixValid` in `script/range.rs`).
- A stack (`QfInfo`) has its kind (quickfix or location), `refcount`, `'chistory'`/`'lhistory'` lists (`QfList`: entries,
  current index, title, context, id, `changedtick`, `'quickfixtextfunc'` of the list, `nonevalid`, `has_user_data`).
- A window has `llist` (its location list stack) and `llist_ref` (the stack a location list window shows); a buffer has
  `has_qf_entry` (`BUF_HAS_QF_ENTRY`, `BUF_HAS_LL_ENTRY`: `qf_mark_adjust` is skipped for the others) and `qf_stack_buf`
  (`[Quickfix List]`, `[Location List]` from `special_name`).
- New windows copy the location lists of the window they come from (`copy_loclist_stack` in `split_ins`, `split_toplevel`,
  floats, the autocommand window: each copy takes a new id), unless `WSP_NEWLOC`; closing a window frees its stack
  (`qf_free_all`) and unlists the list buffer (`qf_unlist_on_close`).

## Reading lines

'errorformat' (`DFLT_EFM`), 'grepformat' (`%f:%l:%c:%m` with `rg --vimgrep -uu ` for 'grepprg' when `rg` is in `$PATH`, as
`_defaults.lua`), `%f %l %c %v %e %k %t %n %m %r %p %s %o %+ %- %A %E %W %I %N %C %Z %G %O %P %Q %D %X %>`; the patterns are
translated to the `regex` crate (`parse_efm_option`, `efm_to_regpat`). Directory stacks (`Entering directory`, `%D`/`%X`), file
stacks (`%P`/`%Q`), multi-line messages, `'makeencoding'` (`enc_canonize` with the tables of `mbyte.c`).

## Commands

`:cc`, `:cnext`/`:cprevious`/`:cNext`, `:cfirst`/`:crewind`/`:clast`, `:cnfile`/`:cpfile`/`:cNfile`, `:cabove`/`:cbelow`/
`:cbefore`/`:cafter`, `:colder`/`:cnewer`, `:chistory`, `:clist[!] [range|+N]`, `:cexpr`/`:cgetexpr`/`:caddexpr`,
`:cbuffer`/`:cgetbuffer`/`:caddbuffer`, `:cfile`/`:cgetfile`/`:caddfile`, `:make`, `:grep`/`:grepadd`, `:vimgrep`/`:vimgrepadd`,
`:cdo`/`:cfdo`, `:copen`/`:cwindow`/`:cclose`/`:cbottom`, and every `l` form; `:ltag` makes a location list
(`add_llist_tags`). `:make coffee` says `Milk and sugar?`. `QuickFixCmdPre`/`QuickFixCmdPost` fire around them; an abort before
`:cexpr` evaluates leaves the rest of its line unrun. The jump messages (`(N of M)`, `(line deleted)`), `:clist` with `:filter`,
'switchbuf' (`useopen`, `usetab`, `uselast`, `split`, `vsplit`, `newtab`), 'winfixbuf'. The vimgrep pattern is protected from `|` and from file name
expansion (`skip_grep_pat`); `:make`/`:grep` build the command with 'makeprg'/'grepprg', `$*`, 'shellpipe' (`append_redir`: a format with `%s`, `%%` a `%`, else the name follows it), 'makeef' (`##`), and
print `:!cmd` (`do_shell`: the redirection gets the `\r` before the line break, `:!` too). `:vimgrep` shows the name of the file it
reads once a second, reads a file no buffer has into a dummy buffer (`load_dummy_buffer`: unlisted, in the autocommand window,
without `FileType` and modelines; `BufReadPre`/`BufReadPost` or `BufNewFile`, `"name" [New]`, `"name" is a directory` and
`Cannot open file`), wipes it without a match, unloads it with one (`:hide` keeps it loaded unless 'bufhidden' unloads it), keeps
the buffer of the first match loaded when it jumps there, with its `FileType` then (the jump lists it before `BufEnter`, `do_ecmd`).
`BufReadPost` (like `BufWritePost`, `FileAppendPost`, `VimLeave`, `VimLeavePre`) leaves 'modified' as it was before the
autocommands (`apply_autocmds_group`).

`:cdo`, `:cfdo`, `:ldo`, `:lfdo` are in `ex_listdo` (`arglist.rs`): the body runs even after an uncaught exception in the one
before (no `aborting()` check: only the commands that edit a file stop, `do_ecmd` fails when aborting).

## Builtins

`getqflist()`, `getloclist()`, `setqflist()`, `setloclist()` with every item (`all`, `changedtick`, `context`, `efm`, `id`, `idx`,
`items`, `lines`, `nr`, `qfbufnr`, `quickfixtextfunc`, `size`, `title`, `winid`), `win_gettype()` (`quickfix`, `loclist`),
`getwininfo()` `quickfix`/`loclist`.

## Windows

`qfwin.rs`: `:copen` at the bottom (quickfix, `WSP_BOT`) or below the window (location list), 'winfixheight', `buftype=quickfix`,
`bufhidden=hide`, `foldmethod=manual`, `filetype=qf` set each time the buffer is filled (`BufReadPost quickfix`,
`BufWinEnter quickfix`), 'nomodifiable', `w:quickfix_title`. The buffer lines are `qf_buf_line` (or 'quickfixtextfunc' and the
list's own, a funcref or lambda too; a result that is not a list is ignored). Filling the buffer is `ml_delete`/`ml_append`: no
undo, 'modifiable' ignored, the buffer not changed. `<CR>` in it (`qf_view_result`), `CTRL-W <CR>` (a split), `:.cc` uses the
cursor line (`ADDR_OTHER` in a quickfix buffer), `:split`/`:vsplit` and `CTRL-W s`/`v` in it are `:new`/`:vnew`. The current entry
line has `QuickFixLine`, which replaces a 'cursorline' with a foreground there (with `screenline` in 'cursorlineopt' it goes over it). Opening the quickfix window keeps a snapshot of the layout (`make_snapshot(SNAP_QUICKFIX_IDX)`, any other
split forgets it, so does closing another window); closing the quickfix window gives the space to the window that was current
then and, when the layout has its shape and size again, gives every window its old size back (`restore_snapshot`).

## Shortcuts

See [limitations.md](limitations.md):
'makeencoding' converts only Latin-1, the `:vimgrep` pattern and 'errorformat' parts are Rust regexes (what the translation lacks
matches no line), the undo steps of a list window are dropped when
lines are added to it, no `:helpgrep` (no help).
