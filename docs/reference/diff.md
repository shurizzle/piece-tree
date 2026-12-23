# Diff mode

Diff mode is ported from Neovim 0.12.7 (`diff.c`, `linematch.c`, `src/xdiff`). This file says what is there and what is not yet.

## The line diff: `editor/xdiff.rs`

A port of Neovim's `src/xdiff` (LibXDiff as git ships it), the engine of 'diffopt' `internal`. Only what `diff_file_internal` calls is ported: `xdl_diff` with a `hunk_func` and `ctxlen` 0. `xdiff::diff(a, b, flags)` gives the hunks `hunk_func` gets (0-based starts and counts), or `DiffError` where `xdl_diff` fails (the histogram index met 64 different lines in one hash chain: `scanA`; Neovim gives `E960` then).

- Flags as in `xdiff.h`: `NEED_MINIMAL` (`algorithm:minimal`), `PATIENCE_DIFF`, `HISTOGRAM_DIFF`, `IGNORE_WHITESPACE` (`iwhiteall`), `IGNORE_WHITESPACE_CHANGE` (`iwhite`), `IGNORE_WHITESPACE_AT_EOL` (`iwhiteeol`), `IGNORE_CR_AT_EOL`, `IGNORE_BLANK_LINES` (`iblank`), `INDENT_HEURISTIC`.
- The functions keep the C names (`prepare_env`, `cleanup_records`, `split`, `recs_cmp`, `patience_diff`, `histogram_diff`, `change_compact`...) so that the two read side by side. The pointers of the C lists are indexes; `rchg` keeps its zeros at -1 and `nrec`.
- With no context, `xdl_get_hunk` gives each change as a hunk of its own and drops the changes of only blank lines under `IGNORE_BLANK_LINES`: `diff` does that directly while it walks the changes (`xdl_build_script`).
- Neovim passes no anchors to patience, so they are not ported.
- `isspace` is the C locale's (see "Neovim bugs not copied" in [limitations.md](limitations.md)). The hash steps over `char` as signed, as on macOS and x86_64: the value only places lines in hash chains.
- The recursions of Myers, patience and histogram grow the stack with `stacker`.

Tests (`editor/xdiff/tests.rs`): `hunks_are_neovims` replays `editor/xdiff.cases`, 3501 pairs of texts with the hunks of Neovim 0.12.7's `vim.diff(a, b, {result_type = 'indices'})` (the same `xdl_diff` call, less the 1 `lua_pushhunk` adds to a start), recorded by `tools/xdiff_oracle.py` (seed 1): small and medium random texts over lines the whitespace flags tell apart, under every algorithm and flag; texts of 1500 to 2500 lines; blocks moved among 300 and 2000 different lines (one of 36000 lines a side, the size from which `mxcost` passes 256 and the heuristics of `xdl_split` run); runs of blank lines and indents past 200 under the indent heuristic; 65 lines in one histogram chain (`ERR`). All match. `recmatch_follows_the_whitespace_flags` checks the rules that only a hash collision reaches.

## Diff mode: `editor/diff.rs`

A port of `diff.c`, function by function under the C names (`diff_buf_add`, `diff_mark_adjust_tp`, `diff_check_with_linestatus` as
`diff_check_ls`, `diff_set_topline`, `diffgetput`, `diff_find_change`...), and of `linematch.c` (`editor/diff/linematch.rs`:
`linematch_nbuffers`).

- State: each tab page has its `DiffTab` (`tp_diffbuf`, the blocks of `tp_first_diff` as a `Vec`, `tp_diff_invalid`,
  `tp_diff_update`); the current one is `Editor::diff`, the others are in `TabPage::diff` and `swap_tab` swaps them. The globals of
  `diff.c` (`diff_flags`, `diff_context`, `diff_foldcolumn`, `linematch_lines`, `diff_busy`, `need_diff_redraw`,
  `diff_need_scrollbind`...) are `Editor::diffg`. A new tab page starts with its diffs invalid, as `alloc_tabpage` does.
- `diff_check` brings the blocks up to date from functions that only read (`win_get_fill`, the folds): the diffs are in a `RefCell`
  and what `ex_diffupdate` then does to the windows (`diff_redraw`, `DiffUpdated`, its errors) waits for `diff_flush`. The places
  of Neovim that first ask for the diffs in a command do it at once (`diff_sync`: `update_topline` of a buffer that is not empty, the end of a Normal mode command
  with 'scrollbind' or 'cursorbind', `diff_filler()`, `diff_hlID()`, `diff_set_topline`, `diff_move_to`...), and a frame flushes
  what is left (`update_screen`: `diff_redraw` of `need_diff_redraw`). An edit inside one line (`changed_bytes`) asks
  `diff_lnum_win` of another diff window, which updates the diffs when they are invalid, so the text typed after `o` is not in them.
- `foldOpenCursor` (Insert mode starting, `setManualFold`) in a 'scrollbind' window with 'foldmethod' `diff` opens the fold at the
  matching line of the other such windows (`diff_lnum_win`, which updates diffs made invalid by the edit that started Insert mode,
  so `O` then a typed char is matched against the lines before the char). `diff_set_topline` ends with `set_topline_valid`; the top
  line of a window counts `w_topfill` as its filler (`plines_win_full`), without asking the diffs.
- `w_botline` gates `linematch` (only blocks on screen are matched); as in Neovim it is approximate after an edit
  (`VALID_BOTLINE_AP`), and `foldUpdateAll` keeps the `w_valid` flags; `foldUpdateIEMS` calls `changed_window_setting` only when a
  fold changed (`fold_changed`).
- Options: 'diff' (window), 'diffopt' (`parse_diffopt` is the parser of `diffopt_changed`; `E474` when it fails), 'diffexpr',
  'diffanchors' (global-local: `check_diffanchors` checks the addresses as `get_address` skips them, `E1549` past 20, `E1247`
  for an offset that overflows from `.` (the cursor line of the window that sets it), `$` (its line count) or a number; a change with `anchor` in 'diffopt' invalidates the tab pages that show the buffer), 'patchexpr'. In a
  modeline 'foldmethod' and 'wrap' are skipped in a diff window. `diff_win_options` and `:diffoff` save and restore 'scrollbind',
  'cursorbind', 'wrap', 'foldmethod', 'foldenable', 'foldlevel', 'foldcolumn' (`WinOpts::diff_save`).
- The changes: `mark_adjust` calls `diff_mark_adjust` (`changemarks.rs`; a join deletes its line for the diffs as `del_lines`
  does), `changed_common` and the entries of an undo call `diff_changed` (`tp_diff_update`, the inline cache of the block). The
  end of a Normal mode command does what `normal_check` does: `ex_diffupdate` when an update is due, then `check_scrollbind(0, 0)`.
  `foldUpdate` does nothing while `need_diff_redraw` is set (rim's folds follow an edit before its `mark_adjust`: `lines_follow`
  stands for the `need_diff_redraw` of a change that adds or deletes lines).
- The update (`diff/update.rs`, `diff_try_update`): with `anchor` in 'diffopt' the buffers are cut at the lines of
  'diffanchors' (`parse_diffanchors`: `get_address` in the first window of the buffer, silent, the last search pattern kept;
  `E1550` when one fails, `E1562` for a hidden buffer) and each section is diffed alone. Without `internal` the buffers are
  written to temp files (`diff_write`: `FilterWritePre`/`FilterWritePost`, 'fileformat' `unix`) and 'diffexpr' (`v:fname_in`,
  `v:fname_new`, `v:fname_out`, run in the context of the script that set it) or `diff [-a] [-b] [-w] [-Z] [-B] [-i]` makes the
  output, read in the ed or the unified format (`E98` when neither; `check_external_diff` tries the `-a` flag once: `E810`,
  `E97`). These two need the editor to change, so the lazy update of `diff_valid` leaves them to the next place that can
  (`diff_valid_mut`: `diff_redraw`, `check_scrollbind`, the drawing of a diff window, the commands and builtins).
- Commands: `:diffthis`, `:diffoff[!]`, `:diffsplit`, `:diffpatch` (`ex_diffpatch`: 'patchexpr' or `patch -o`, `E816`; the
  new window gets `{name}.new` and `filetypedetect`), `:diffupdate[!]`, `:diffget`/`:diffput` with a range (one more than the last
  line is allowed, as `invalid_range` does for them) and a buffer argument (`E101`, `E102`, `E103`, `E787`, `E793`; a pattern matches only buffers in diff mode, and `-complete=diff_buffer` lists
  them less the current one: `BUF_DIFF_FILTER`), `do`/`dp`
  (the count before the operator is the buffer), `]c`/`[c` (`diff_move_to`: a jump, charwise exclusive).
- Windows and buffers: `closeoff` runs `:diffoff!` when the last but one diff window of a tab page closes; `hiddenoff` takes a
  buffer that becomes hidden out of the diff, an unloaded one always goes (`buf_freeall`); entering a buffer in a diff window adds
  it, `:edit` adds it and invalidates it (`do_ecmd`); entering a tab page asks for the scroll binding again.
- 'scrollbind' and 'cursorbind' in diff windows: `check_scrollbind` syncs by `diff_set_topline` (vertical always), the cursor goes
  to `diff_get_corresponding_line`.
- 'foldmethod' `diff`: `foldlevelDiff` is `diff_infold`, the context of 'diffopt' widens the lines `foldUpdateIEMS` looks at.
- Filler lines: `win_get_fill` adds `diff_check_fill` (`topline.rs`), so `topfill`, `plines`, the scrolling and `winsaveview()` see
  them.
- `diff_filler()`, `diff_hlID()` (the `hlf_T` values of `DiffAdd`, `DiffChange`, `DiffText`, `DiffTextAdd`, which are rim's group
  ids), with the inline changes of `inline:simple`, `inline:char` and `inline:word`.
- Drawing (`win_line`, `render.rs`): `diff_line_hl` gives the `diff_hlf` of each char of a line as `win_line` steps through its
  changes; `DiffColors` holds the groups of the window ('winhighlight' remaps them, `win_hl_attr`) and `over` puts the group of
  a cell over the colors of the text and under a match or the Visual area (`set_line_attr_for_diff`, `hl_combine_attr`), with
  'cursorline' over it, or under it with an underline when `CursorLine` has no foreground (`line_attr_lowprio`). A char of
  'listchars' or `^A` out of a match gets its group over the diff one (`extra_attr`, the `DIFF_LINE` query of `style_at`). The
  group goes on to the end of the window, `DiffChange` after a change, under the blanks a virtual text at the end of the line
  leaves. Filler rows are the `diff` item of 'fillchars' in `DiffDelete` after the fold column (`fill_foldcolumn` with
  `is_virt`: the level outside a fold that starts on the line), a blank sign column and a blank number column
  (`filler_gutter`, which the rows of `virt_lines` use too).

- `rim -d file...` (`main.rs`, `diff_mode_init`/`diff_mode_windows`): 'diff' in the first window before the init file, then
  `make_windows` and `edit_buffers` of `main.c`, a window for each file, side by side unless 'diffopt' has `horizontal`; a
  directory after a file is the file of the same name in it.

Tests: the corpus `diff` (`tools/diff_cases.py`, 441 cases recorded from Neovim 0.12.7; `DiffState()` echoes for every window the
buffer, the options, `diff_filler()` of each line, `diff_hlID()` of each column, the folds, the cursor, the top line and
`topfill`): random texts, 'diffopt' values, two and three buffers, edits, undo, `do`/`dp`, `:diffget`/`:diffput` ranges, `]c`/`[c`,
scrolling, closing and hiding windows, 'diffanchors', the external diff and its 'shellredir', 'diffexpr', `:diffpatch` and 'patchexpr'. All match. `diff_redraw` leaves the folds `foldUpdateAll` marked to the next `hasFolding` as Neovim does
(`checkupdate`: the `diff_check_fill` of a buffer that has diffs, `update_topline`, the drawing of the window, the fold commands and
builtins); one asked in Insert mode is dropped (`foldUpdate` does nothing there). `diff/tests.rs` checks the parser of 'diffopt' and a pairing of `linematch`;
`diff/update.rs` the parsers of the ed and unified output; `diff_mode_start_opens_a_window_for_each_file_as_nvim_d` the layout
of `nvim -d a b c`.

`diff_draws_as_neovim_does` replays `editor/diffscreen.cases` (`tools/diffscreen_oracle.py`, 75 screens recorded through
`tools/nvim_ui.py`): 'diffopt' `inline:`, `-filler`, `iwhite`, `linematch`, the columns, 'cursorline', 'hlsearch', Visual,
'list', 'nowrap', 'showbreak', 'breakindent', Tabs, wide chars, custom `Diff*` groups, 'winhighlight', signs, virtual text and
lines, edits, `:diffget`, 'colorcolumn', 'cursorcolumn', 'statuscolumn' on the filler rows, virtual and filler lines above a top
line part of them scrolled off. All match. The script of a case is an RPC request to Neovim, so the test runs `check_binds` after it
(`normal_finish_command` of its `K_EVENT`).

Above a line the virtual lines come first, then the filler lines of diff mode; with `w_topfill` on the top line, `win_line` draws
the last `min(virtual lines, w_topfill)` virtual lines and fills the rest with filler lines (`filler_row`).

The filler rows and the rows of `virt_lines` get the columns of `draw_statuscol` with a negative `v:virtnum`, which 0.13 counts
down from -1 over the rows of each line (`filler_virtnum`: the rows that belong to the line above go on after the rows above that
line; on the top line the rows `w_topfill` hides are counted, `filler_lines_skip`, `virt_below_skip`):
`v:lnum` and `v:relnum` are set on the first filler row and on the first one of the line itself (`v:lnum` is the line above for
the virtual lines below it), the number is never `CursorLineNr`, and the rows `(n_virt_lines - filler_todo) < n_virt_below` calls
the line above's (Neovim counts the diff filler lines in that too) take its `numhl`, with or without 'statuscolumn'.

`diff_check_ls` (`diff_check_with_linestatus`) and `diff_infold` resume their scan from Neovim's scan finger (e7e29d9b6d:
`diff_scan_start`, `diff_scan_remember`; blocks and tab pages carry an id for it); a new block or `diff_mark_adjust_tp` drops it.
`diff_find_change`: text appended to a line is not an added line when its change starts after the leading white space (9.2.1458).

## Not yet

Nothing known.
