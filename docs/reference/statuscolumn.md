# 'statuscolumn' and the statusline format

Code: `crates/rim/src/editor/stl.rs` (port of `statusline.c` `build_stl_str_hl`, `drawline.c` `draw_statuscol`), drawing in `render.rs`, clicks in `mouse.rs`.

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
