# 'statusline', 'winbar', 'ruler' and 'statuscolumn'

Code: `crates/rim/src/editor/stl.rs` (port of `statusline.c` `build_stl_str_hl`, `win_redr_custom`, `redraw_ruler`, `comp_col`; `drawline.c` `draw_statuscol`), drawing in `render.rs`, clicks in `mouse.rs`.

## Format engine

`Editor::build_stl_str_hl` builds a byte buffer plus items, as the C code does: groups `%(`, separators `%=`, truncation `%<`, `%{}` and `%{%%}`, numbers, flags (`%w` `[Preview]` and `%W` `,PRV` of the preview window), `%#hl#`, `%@func@`, `%T`/`%X`. With a status column also `%s` (signs), `%C` (fold column), `%l` (line number). `%v`/`%V` read the raw cached `w_virtcol`, stale between redraws as in Neovim headless.
`nvim_eval_statusline()` is the oracle entry point (`use_statuscol_lnum`); errors are E5555 messages. `check_stl_option` validates the option value (skipped for `%!`).

## Width

`win_col_off` = number width (no +1 with 'statuscolumn') + fold column + 2 * sign columns. The number width is cached per window (`nrwidth_width`), starts at `'numberwidth'` with 'number'/'relativenumber', grows when the built text is wider (max `MAX_STCWIDTH` = 47) and resets when the line count changes or the option is set. Growth sets `Editor::stc_redraw`; `window_rows` draws again (up to 12 times). An evaluation error resets the option to empty.

## Drawing

Each screen row calls `stc_spans(lnum, virtnum, width, fdc)`; `v:lnum`, `v:relnum`, `v:virtnum` are set (`virtnum` is the row within the line). `%s` combines SignColumn/CursorLineSign, `%C` carries FoldColumn/CursorLineFold, other text uses the line number style. The pieces of a status line, window bar or status column are made printable as `win_redr_custom` does (`graphemes::transstr_untab`: a Tab is `^I`), and the fill goes to the cells the translated text left, not to the width `build_stl_str_hl` reports (which counts the cell of a wide char `%<` cut); a `%#Group#` is resolved in the color plane being built (an unknown group is the base). The click regions of the first row of the window are kept in `Window.stc_click_defs`.

### When it is made

As Neovim marks a window for its status line (`redraw_status_later`) instead of making it at each redraw, a window keeps its last status line (`Window::stl_cache`, `StlCache` in `stl.rs`) and makes it again only when something it shows changed: the format and the width, the buffer (id, `changedtick`, name, modified), the window's cursor, top line and bottom line, the mode, the pending keys and the register being recorded, the line count, all the options (the buffer's, the window's and the global ones: `&ruler`, `&showcmdloc`, `&busy`...), the highlight groups (`Highlights::generation`) and `:redrawstatus` (the windows of the current buffer, all with a `!`, as Neovim's `status_redraw_curbuf` and `status_redraw_all`) or `:redraw` (all, `Editor::redraw_status`). The other end of a Visual selection is part of it too, as Neovim compares it (`w_stl_visual_*`). The height and 'scroll' that `Options` keeps for the window last looked at are not part of it. Whatever a `%{expr}` reads outside this (`g:x`, a register, the time) shows at the next time one of these changes or at `:redrawstatus`, as in Neovim; a status line whose build gave an error is made again at the next frame. `status_lines_kept_from_the_last_frame_are_the_ones_made_from_scratch` runs the same keys on two editors, one that forgets its status lines before each frame, and compares the frames; `a_status_line_shows_what_a_variable_became_at_the_next_redraw_of_it` is the `g:x` case.

## Clicks

A click in the column puts the cursor on the line and calls the `%@func@` of the cell with `(minwid, clicks, 'l', mods)`; a click on a `%C` fold mark opens or closes the fold (`MOUSE_FOLD_OPEN`/`_CLOSE`).

## Tests

Corpus `cases/stlbuild.vim` (500 cases) against Neovim; unit tests `statuscolumn_*` and `a_click_in_the_statuscolumn_*` in `editor/tests.rs`.

## 'statusline'

Global-local like 'fillchars' (`Options.statusline` / `local_statusline`, `WinOpts.statusline`): `:set` gives the global value and clears the window's own one, `:setlocal` sets the window's. An empty global value is the default again (`Editor::on_global`). The default is Neovim's without its three Lua items (`term_exitcode()`, `vim.ui.progress_status()`, `vim.diagnostic.status()`, which give an empty string without the plugins that set them): rim has no Lua (`DEFAULT_STATUSLINE`; `nvim_eval_statusline()` of it matches Neovim's for the same reason). It reads 'showcmdloc', 'busy', 'ruler' and 'rulerformat'.
`status_line_spans` (`win_redr_custom`) builds the row of a window: fill from 'fillchars' `stl`/`stlnc`, `StatusLine`/`StatusLineNC` as the base, `%#Group#` and `%N*` over it (`User1`..`User9`). 'laststatus' 3 builds it once, for the current window, as wide as the screen. An error in the format empties the option in the scope it came from (the global one stays empty, no default is put back). A click on a `%@func@` region calls the function (`Window.stl_click_defs`), elsewhere on the row it grabs the line.
`:setlocal` lists the local 'statusline' only when the window has one. `:mkview` writes it when the window has one.

## 'winbar'

Global-local like 'statusline' (`Options.winbar` / `local_winbar`, `WinOpts.winbar`): `:set` sets the global value and clears the window's own, `:setlocal` sets only the window's. A float uses only its own value (`set_winbar_win`: a one-row float clears the copied local value; setting one when its view height is <= 1 is `E36`). `Window.winbar_height` is `w_winbar_height` (0 or 1); `Editor::set_winbar_all` is `set_winbar(true)` from the option hook: adding a bar when the view is at least two rows takes a row from the window's text (frame unchanged), otherwise `resize_frame_for_winbar` takes a row from the nearest frame above or holding it (`Frame::winbar_donor`, `E36` and the loop stops when none can give). Removing it gives the text row back without resizing the frame. `Frame.wb` is the bar height in `frame_minheight`; `win_equal_rec` counts it per window (`max_wincount_col`, `EqualCtx.above`). `get_winopts` ends with `didset_window_options(curwin, false)`: `Editor::sync_winbar_no_room` is `set_winbar_win(wp, false, false)`, so `:new`, `:e` and a split onto another buffer take or give the row without resizing a frame (`E36` only for a float; a layout window with one row keeps none). The bar is counted in `win_setheight_win` (`win_set_size` keeps `max('winminheight', 1)` plus the bar of the current window or `'winminheight'` plus it), `frame_minheight` (`Frame.wb`) and `win_split_ins` (`frames.rs` `split_room`'s `wmh1` and `split_ins`'s least size). The row is drawn at the top of the window (`win_redr_custom` with `draw_winbar`): fill `'fillchars'` `wbr`, base `WinBar` (current window) / `WinBarNC`, built by `build_stl_str_hl` and cached like the status line (`Window.winbar_cache`; `:redrawstatus` clears it). A click in it calls the `%@func@` of the cell (`Window.winbar_click_defs`); `getmousepos()`/`winrow` count from the top of the frame and `getwininfo()` reports `winbar`, with `height` excluding the bar (`winheight()` too); `nvim_win_get_height()` gives the text and the bar; `nvim_input_mouse()` puts the pointer at the cell (`getmousepos()` at once) and queues the event for the event loop. Tests: corpus `cases/winbar.vim` (55) and the screens of `winbar.cases` (55, `tools/winbar_oracle.py`, replayed by `winbar_draws_as_neovim_does`), plus unit tests `winbar_*` in `editor/tests.rs`.

## 'ruler', 'rulerformat', 'showcmdloc'

A window without a status line shows the ruler on the message row (`ruler_cells`, `redraw_ruler`): `line,col[-vcol]` and `All`/`Top`/`Bot`/`NN%` (`get_rel_pos` reads the raw `w_topline`/`w_botline`: stale between redraws, as in Neovim headless; a new window has `w_botline` 2 and `:enew` sets it again as `win_init_empty`), starting at `ru_col` and never left of the middle. 'rulerformat' is built by `build_stl_str_hl` from `ru_col`; a leading `%99(` gives its width (`Options.ru_wid`) and is not part of the text. `comp_col` gives the columns of the pending keys (`sc_col`) and the ruler. 'showcmdloc' `statusline` puts the pending keys at the `%S` of the status line instead; `tabline` shows them nowhere (rim has no tabline). 'busy' (buffer-local) makes the default 'statusline' show a mark.
