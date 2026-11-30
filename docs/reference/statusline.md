# 'statusline', 'ruler' and 'statuscolumn'

Code: `crates/rim/src/editor/stl.rs` (port of `statusline.c` `build_stl_str_hl`, `win_redr_custom`, `redraw_ruler`, `comp_col`; `drawline.c` `draw_statuscol`), drawing in `render.rs`, clicks in `mouse.rs`.

## Format engine

`Editor::build_stl_str_hl` builds a byte buffer plus items, as the C code does: groups `%(`, separators `%=`, truncation `%<`, `%{}` and `%{%%}`, numbers, flags, `%#hl#`, `%@func@`, `%T`/`%X`. With a status column also `%s` (signs), `%C` (fold column), `%l` (line number). `%v`/`%V` read the raw cached `w_virtcol`, stale between redraws as in Neovim headless.
`nvim_eval_statusline()` is the oracle entry point (`use_statuscol_lnum`); errors are E5555 messages. `check_stl_option` validates the option value (skipped for `%!`).

## Width

`win_col_off` = number width (no +1 with 'statuscolumn') + fold column + 2 * sign columns. The number width is cached per window (`nrwidth_width`), starts at `'numberwidth'` with 'number'/'relativenumber', grows when the built text is wider (max `MAX_STCWIDTH` = 47) and resets when the line count changes or the option is set. Growth sets `Editor::stc_redraw`; `window_rows` draws again (up to 12 times). An evaluation error resets the option to empty.

## Drawing

Each screen row calls `stc_spans(lnum, virtnum, width, fdc)`; `v:lnum`, `v:relnum`, `v:virtnum` are set (`virtnum` is the row within the line). `%s` combines SignColumn/CursorLineSign, `%C` carries FoldColumn/CursorLineFold, other text uses the line number style. The click regions of the first row of the window are kept in `Window.stc_click_defs`.

## Clicks

A click in the column puts the cursor on the line and calls the `%@func@` of the cell with `(minwid, clicks, 'l', mods)`; a click on a `%C` fold mark opens or closes the fold (`MOUSE_FOLD_OPEN`/`_CLOSE`).

## Tests

Corpus `cases/stlbuild.vim` (500 cases) against Neovim; unit tests `statuscolumn_*` and `a_click_in_the_statuscolumn_*` in `editor/tests.rs`.

## 'statusline'

Global-local like 'fillchars' (`Options.statusline` / `local_statusline`, `WinOpts.statusline`): `:set` gives the global value and clears the window's own one, `:setlocal` sets the window's. An empty global value is the default again (`Editor::on_global`). The default is Neovim's without its three Lua items (`term_exitcode()`, `vim.ui.progress_status()`, `vim.diagnostic.status()`, which give an empty string without the plugins that set them): rim has no Lua (`DEFAULT_STATUSLINE`; `nvim_eval_statusline()` of it matches Neovim's for the same reason). It reads 'showcmdloc', 'busy', 'ruler' and 'rulerformat'.
`status_line_spans` (`win_redr_custom`) builds the row of a window: fill from 'fillchars' `stl`/`stlnc`, `StatusLine`/`StatusLineNC` as the base, `%#Group#` and `%N*` over it (`User1`..`User9`). 'laststatus' 3 builds it once, for the current window, as wide as the screen. An error in the format empties the option in the scope it came from (the global one stays empty, no default is put back). A click on a `%@func@` region calls the function (`Window.stl_click_defs`), elsewhere on the row it grabs the line.
`:setlocal` lists the local 'statusline' only when the window has one. `:mkview` does not write it.

## 'ruler', 'rulerformat', 'showcmdloc'

A window without a status line shows the ruler on the message row (`ruler_cells`, `redraw_ruler`): `line,col[-vcol]` and `All`/`Top`/`Bot`/`NN%` (`get_rel_pos` reads the raw `w_topline`/`w_botline`: stale between redraws, as in Neovim headless; a new window has `w_botline` 2 and `:enew` sets it again as `win_init_empty`), starting at `ru_col` and never left of the middle. 'rulerformat' is built by `build_stl_str_hl` from `ru_col`; a leading `%99(` gives its width (`Options.ru_wid`) and is not part of the text. `comp_col` gives the columns of the pending keys (`sc_col`) and the ruler. 'showcmdloc' `statusline` puts the pending keys at the `%S` of the status line instead; `tabline` shows them nowhere (rim has no tabline). 'busy' (buffer-local) makes the default 'statusline' show a mark.
