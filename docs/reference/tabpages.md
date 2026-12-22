# Tab pages

Port of the tab pages of Neovim (`window.c`: `win_new_tabpage`, `leave_tabpage`, `enter_tabpage`, `goto_tabpage`, `tabpage_move`,
`close_last_window_tabpage`, `win_close_othertab`; `ex_docmd.c`: `:tabnext` and its family, `:tabclose`, `:tabonly`, `:tabmove`,
`:tabs`, `get_tabpage_arg`; `statusline.c` `draw_tabline`; `mouse.c` the tab pages line; `api/tabpage.c`):
`crates/rim/src/editor/tabpage.rs`. Corpus `tabpage` (`python3 -I tools/tabpage_cases.py > cases/tabpage.vim`, recorded with
`tools/vimscript_oracle.py`; it runs in a directory of its own, `CWD_CORPORA`); the drawn line and its mouse are in
`crates/rim/src/editor/tabline.cases` (`python3 -I tools/tabline_oracle.py crates/rim/src/editor/tabline.cases`, a UI of Neovim
through `tools/nvim_ui.py`; replayed by `tabline_draws_as_neovim_does`).

## Data

- Every window is in `Editor::windows` (or is `Editor::win`), whatever its tab page; `Editor::tabs` has a `TabPage` per tab page,
  `cur_tab` is the current one, `lastused_tab` the handle of the one before (`tabpagenr('#')`, `g<Tab>`), `last_tab_handle` the last
  handle given (`nvim_list_tabpages()`; handles are never used again).
- A tab page owns its layout: the frames (`split`), the floats, `prevwin`, `top_h`, `dh`, the quickfix snapshot, `t:`
  (`tab_vars`), the directory of `:tcd` and the one before, the screen it was laid out for and the rows of the tab pages line then
  (`tl_h`), its 'cmdheight' (`ch_used`) and 'laststatus' (`ls_used`), `tp_curwin`, `did_tabclosedpre`. The current tab page has these
  in the fields of the editor; `swap_tab` exchanges them with its `TabPage` (which holds placeholders while it is current).
- `with_tab_window(i, id, f)` is `switch_win_noblock(.., no_display)` and `restore_win_noblock`: `f` runs with tab page `i` and its
  window `id` current, no autocommands, and the tab page and window come back if they are still there (an autocommand of `f` may
  close them); the current window of the visited tab page stays what it was. Neither way clamps the cursor (`check_cursor` is the
  callers': `win_execute()` does it after the command, `win_execute_after`). `with_window` restores the window only when it is
  still in the tab page.
- `FOR_ALL_TAB_WINDOWS` is `all_tab_windows()` (the tab pages in order); `FOR_ALL_WINDOWS` is `win_list()` (current tab page).

## Commands

- `:tabnew`, `:tabedit`, `:tabfind` (`ex_splitview` with `:tab`; 'findfunc' or 'path'), `:[N]tab {cmd}` (`cmod_tab`: the next
  split opens a tab page, `may_open_tabpage`), `:tabclose[!] [N]`, `:tabonly[!] [N]`, `:tabnext [N]`, `:tabprevious`/`:tabNext
  [N]`, `:tabfirst`/`:tabrewind`, `:tablast`, `:tabmove [N|+N|-N|0|$]`, `:tabs`, `:tabdo`; the ranges and counts are
  `get_tabpage_arg` (`ADDR_TABS`, `ADDR_TABS_RELATIVE`, `E16`, `E475`), `$` is the tab count in Ex commands and 9999 in
  `goto_tabpage`.
- `gt`, `gT`, `g<Tab>`, `Ctrl+PageDown`, `Ctrl+PageUp`, `CTRL-W T`, `CTRL-W gf`, `CTRL-W gF`, `CTRL-W g<Tab>`, `:wincmd g{x}`.
- `:tab` before `:split`, `:new`, `:sbuffer` and its family, `:argument`/`:all`/`:sall` (a tab page for each entry while 'tabpagemax'
  allows, all tab pages are looked at: `arg_all_close_unused_windows`), `:ball`/`:sball` (one window per listed buffer, `:tab ball`
  creates tab pages while 'tabpagemax' allows; `ex_buffer_all` in `editor/buffers.rs`), `:copen` (no existing list window is reused), tags
  (`:tag`, `Ctrl+]` with 'switchbuf' `newtab`), `gf`/`gF`; `<mods>` of a user command gives `tab` or `{N}tab`.
- 'switchbuf' `usetab` (`buf_jump_open_tab`, `qf_goto_tabwin_with_file`) and `newtab`.
- Closing the last window of a tab page closes the tab page (`close_last_window_tabpage`: 'tabclose' `left`/`uselast`); `E444`
  only for the last window of the last tab page; `:bdelete`/`:bwipeout` close the windows of the buffer in every tab page
  (`win_close_othertab`), `:qall` and the like look for a changed buffer in the other tab pages too and go to its window.
- Events: `TabNew`, `TabNewEntered`, `TabEnter`, `TabLeave`, `TabClosed`, `TabClosedPre`, with `WinNew`, `WinEnter`, `WinLeave`,
  `WinClosed`, `BufWinLeave` in the tab page they belong to (a window of another tab page is closed in its own context).

## Options

'showtabline' (0, 1, 2: `tabline_height`; changing it lays the windows out again, `tab_refit`), 'tabline' (`build_stl_str_hl`
with `%T`, `%X`, `%@func@`; an error clears the option), 'tabpagemax', 'tabclose'.

## The tab pages line

`tabline_spans` is `draw_tabline`: a label per tab page (`TabLineSel` for the current one, `TabLine` for the others, as the
'winhighlight' of the tab page's current window makes them), the number of windows in `Title` over it when there are several,
`+` when a buffer of the tab page is changed, the buffer name with its directories shortened (`shorten_dir`), cut from the front
to fit; `TabLine`/`TabLineSel` of the labels combined over `TabLineFill` (0.13), `TabLineFill` for the rest and an `X` at the end when there are several tab pages; the pending keys with 'showcmdloc'
`tabline`; `|` and `_` on a terminal with fewer than 8 colors. The click definitions of each cell are in `tab_click_defs`.

The mouse (`do_mouse`): a click on a label goes to its tab page (to the next one past the labels), a double click opens a new tab
page there, the middle button or a click on the `X` closes a tab page (`mouse_tab_close`), a `%@func@` region calls its function
with the click count, the button and the modifiers, a drag that started on the line moves the current tab page
(`move_tab_to_mouse`).

## API

`nvim_list_tabpages()`, `nvim_get_current_tabpage()`, `nvim_set_current_tabpage()`, `nvim_open_tabpage()` (`win_new_tabpage` with
`enter` false: the tab page is made without leaving the current one; `WinNew` and `TabNew` run in its window), `nvim_tabpage_list_wins()`,
`nvim_tabpage_get_var()`, `nvim_tabpage_set_var()`, `nvim_tabpage_del_var()` (`dict_set_var`, values through `vim_to_object`:
`api_roundtrip`), `nvim_tabpage_get_win()`, `nvim_tabpage_set_win()`, `nvim_tabpage_get_number()`, `nvim_tabpage_is_valid()`,
`nvim_win_get_tabpage()`. A `Boolean` argument is a Boolean or a Number that is not negative (`api_arg_bool`, also for
`nvim_open_win()` and `nvim_win_close()`).

## Builtins

`tabpagenr()`, `tabpagewinnr()`, `tabpagebuflist()`, `gettabinfo()`, `gettabvar()`, `settabvar()`, `gettabwinvar()`,
`settabwinvar()`, `win_id2tabwin()`, `win_gotoid()`, `win_getid()` with a tab page, `getwininfo()` (`tabnr`), `win_findbuf()`,
`win_execute()`, `getcwd()`/`haslocaldir()` with a tab page, `arglistid()`, `getbufinfo()` (`windows` of every tab page).

`-p[N]` on the command line (`main.rs`, `Editor::open_rest`): one tab page per file, `N` (default: the
number of files, `-p0` too) limited by `'tabpagemax'`; each tab page loads the file at its place in the
argument list (`edit_buffers`), the files past the tab pages stay hidden and unloaded, and the extra
tab pages get empty listed buffers numbered after the argument buffers.

Not ported: `:help` (rim has none).
