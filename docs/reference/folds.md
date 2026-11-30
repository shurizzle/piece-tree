# Folds in rim

Port of Neovim 0.12.6 `fold.c` (and the fold branches of `move.c`, `normal.c`, `ops.c`, `edit.c`, `ex_docmd.c`, `register.c`,
`change.c`, `mark.c`). Every behaviour is recorded with Neovim: corpora `fold` (600), `fold2` (800, edits), `fold3` (600, the view:
`line('w0')`, `line('w$')`, `winline()` while scrolling and moving over folds), `fold4` (800, undo and `:move`), `fold5` (400,
`foldtextresult()` with 'foldtext', 'commentstring' and 'foldmarker'), `fold6` (500, the `'foldopen'` rules with typed keys), `fold7` (500,
'foldcolumn' and the width of the text) and `fold8` (600, the methods `indent`, `expr` and `marker` while the text changes) and `fold9` (881, the same with `J`, `3J`, `o`, `O`, `p`, `P`, `S`, `yyp`, `ddp`), `fold10` (4791, the same with charwise deletes over lines: `d3w`, Visual `d`, `d}`) and `visfold` (912, Visual operators in closed folds, `O`, `S`/`R`/`C`/`X`/`D`/`Y`, `<Tab>`/`CTRL-O`) and `fdtlist` (42, a 'foldtext' that returns a List) and `foldmark` (800, `zf`, `zF`, `:fold` with 'foldmethod' marker, 'commentstring' and 'comments'), all match.

## Where things are

| Need | File |
|---|---|
| The fold tree of a window (`fold_T`, `foldFind`, `check_closed`/`checkSmall`, `hasFoldingWin`, `setManualFoldWin`, `foldCreate`, `deleteFoldEntry`, `foldMarkAdjust`, `foldMoveTo`) | `crates/rim/src/editor/fold.rs` |
| The editor side: `has_folding`, `fold_info`, `close_fold`/`open_fold`, `op_fold_range`, `fold_open_cursor`, `fold_create`, `delete_fold`, `fold_move_to`, `nv_zet_fold` (`zo zO zc zC za zA zv zx zX zm zM zr zR zn zN zi zd zD zE zj zk`), `visual_fold` (Visual `zf zF zo zO zc zC zd zD`), `:fold`, `:foldopen`, `:foldclose`, `:folddoopen`, `:folddoclosed`, `cursor_up_inner`/`cursor_down_inner`, `include_folds` (`do_pending_operator`), `fold_adjust_visual`, `set_topline_cur` | `crates/rim/src/editor/foldops.rs` |
| `zf` (`OP_FOLD`) | `parse.rs`, `Editor::operate` |
| The options (`foldenable foldlevel foldlevelstart foldmethod foldminlines foldnestmax foldmarker foldignore foldexpr foldtext foldcolumn foldopen foldclose`) | `options.rs` (`FoldOpts` in `WinOpts`), the `did_set_*` callbacks in `ex.rs::win_out` |
| `EX_WHOLEFOLD`: a range is extended over closed folds | `script/cmdline.rs` (`WHOLEFOLD`, `dflall`), `script/docmd.rs` |
| The methods `indent`, `expr`, `marker` and `diff` (which finds no fold: no diff mode): `foldUpdateIEMS`, `foldUpdateIEMSRecurse`, the level getters, `foldMerge` | `crates/rim/src/editor/fold_iems.rs` |
| `'foldmethod'` `syntax`: Neovim has no tree-sitter fold method, its `:syntax` regions do not exist here, and `vim.treesitter.foldexpr()` needs Lua, so `syntax` runs the `expr` machinery on the levels of `_fold.lua` (`compute_folds_levels`: the `@fold` captures of `folds.scm` run on the main tree, `#trim!`, `'foldminlines'`, `'foldnestmax'`, `>N` for a line where a fold starts). `folds.scm` is read like the other queries (`queries/<name>/folds.scm` of the runtime directory, `; inherits:` works); the built-in grammars have one (`editor/queries/folds/`): Neovim's own for c, lua, markdown and vim, ours for the rest (see `reference/syntax.md`; only gitignore and gitattributes have none). The levels are a cache that, as in `_fold.lua`, is filled from the event loop: `foldexpr` only reads it (`syntax_foldexpr`; 0 until the first computation, the Number -1 for a line just added). The edits reach it as `on_bytes` (`FoldInfo::on_bytes`: `add_range`/`remove_range` shift the cache, `on_bytes_range` and `foldupdate_range` accumulate rows through `edit_range`); they are the same splices the signs follow (`SignOp`, `Buffer::apply_sign_op`, also when an undo or redo replays them). `Editor::run_scheduled` runs what Neovim's `vim.schedule` does: `compute_folds_levels` of the edited rows (from `'foldminlines'` above them), the rows the parse changed (`on_changedtree`, `changed_ranges` against the tree of the last fold parse), then `foldupdate` (`foldUpdate` of the rows in each window with `syntax`; deferred to `InsertLeave` in Insert mode, which `CTRL-C` does not give). It runs when rim waits for a key (`main.rs`) and in `:sleep` (`do_sleep`; a script cannot wait for it otherwise, as in Neovim). `'foldminlines'`/`'foldnestmax'` make the cache again (`OptionSet`, not given while starting up). The folds have a tree of their own (`fold_parse`: parsed with a line break after the last line, as Neovim parses a buffer, and edited once per edit like its `on_bytes`: a line added or taken away at the end of a line goes as `X\n` from the start of the next one, so `changed_ranges` starts on the row Neovim's does; the command says which rows a delete or a join takes, `Editor::line_del`/`line_join`, because the bytes alone can be `\nX` or `X\n` when a row is empty). The two callbacks of `_fold.lua` run one after the other with a `foldUpdate` after each (`fold_parse_work`, `fold_parse_changes`), and the cache is made when 'foldmethod' becomes `syntax` (`syntax_fold_touch`: the buffer is still empty then, so nothing is scheduled until an edit says so), so `changed_ranges` is what Neovim's is. `:move` updates the folds once, when the lines are in place (`do_move`'s `disable_fold_update`), so the moved lines are read from the shifted cache | `crates/rim/src/editor/syntax/folds.rs`, `fold_iems.rs` (`foldlevel_expr`), `foldops.rs` (`do_foldupdate` in `syntax.rs`); corpus `foldts` and `foldts2` (300 random op sequences over a C and a Markdown buffer, generator in the handoff; no known difference; `fold11`: deleting the only line of the buffer with 'foldmethod' `expr`) (`fdm=syntax` for rim, `fdm=expr foldexpr=v:lua.vim.treesitter.foldexpr()` for Neovim) |
| `foldtext()`, `foldtextresult()`, `get_foldtext`, `foldtext_cleanup`, the markers added and deleted by `zf` and `zd` with 'foldmethod' marker | `foldops.rs`, `script/funcs.rs` |
| The display: the `Folded` row, the fold column (`fill_foldcolumn`), 'fillchars', the relative numbers that count a closed fold as one line | `render.rs` (`window_rows`, `fold_column_text`, `rel_lnum`), `mouse.rs` (a click in the fold column) |
| The window rows: a closed fold is one row | `topline.rs` (`plines`, `topline_back`, `botline_forw`, `comp_botline`, `update_topline`, `scroll_cursor_*`, `scrollup`, `scrolldown`, `cursor_correct`, `nv_scroll_line`, `pagescroll`, `curs_columns`), `motion.rs` (`screengo`) |

## Rules worth knowing

- Lines are Neovim's (from 1, `i64`) inside `fold.rs`; a nested fold's `top` is relative to its parent.
- `fd_small` is a `Cell`: `check_closed` updates it while the tree is only borrowed.
- `foldUpdate` and `foldMarkAdjust` run from `Editor::edit` (after `map_marks`) and from `mark_adjust_ex`; the join and `u_savedel`
  calls of `mark_adjust` do not touch folds (`folds = false`): a join deletes the line it joins, which is `del_lines` for folds.
- `foldAdjustVisual` and `foldCheckClose` run only for interactive keys, not between the commands of `:normal` (`normal_check_folds`
  is called by the state loop, `exec_normal` does not).
- `'foldopen'`: `Editor::fdo_open` and `fdo_motion` (called by `move_to`, `u_undo_end`, `jump_list`) open the cursor line after a *typed*
  motion of the kind a flag names (`hor`, `block`, `percent`, `search`, `mark`, `jump`, `undo`); `insert` and `all` do not need a typed
  key. `fdo_motion` does nothing when the motion failed (`clearopbeep`). `:normal` and `execute "normal!"` are not typed
  (`key_typed`), `feedkeys(.., 'xt')` is.
- The word motions (`w`, `b`, `e`) start from the end (or the start) of a closed fold, `{` and `}` skip one (`fwd_word`, `bck_word`,
  `end_word`, `findpar`).
- With the methods other than `manual` `foldUpdate` runs `fold_update_iems` for the lines a change touched; during Insert mode only for
  `indent` (`foldUpdateAfterInsert` works the folds out again when it ends). `disable_fold_update` is `fold_update_off`: `:s`, `>`, `<`
  and the markers of `zf`/`zd` update the folds once, when all their changes are done.
- 'foldcolumn' `auto:N` changes the width of the text with the nesting of the folds: `fdc_sync` keeps `text_w` right.

## Known differences

- Neovim changes the text of some commands in two steps, and with the methods `indent`, `expr` and `marker` the open or closed state of the
  folds it recreates depends on it. Ported, each step with `foldUpdate` on the text of that moment (`Editor::fold_changed_in` runs the update on
  a temporary text, `fold_adjust_defer` keeps the `foldMarkAdjust` calls until their turn): `J`/`gJ` (the joined line while the lines below it are
  still there, then `del_lines`), `cc`/`S` over several lines, a charwise delete over lines (`truncate_line`, `del_lines` of the lines between,
  `del_bytes`, `do_join`: `fold_charwise_delete`), and the lines that come (`o`, `O`, `p`, `P`: `foldUpdate` gets the new lines only; a pure insert
  does not mark the folds below it as maybe small). `del_lines` that leaves the cursor past the end looks for a closed fold at the end while the
  folds have not moved: a fold that reaches past the end is `E315: ml_get: Invalid lnum` (`3J` near the end of the buffer).
- A 'foldtext' that returns a List is drawn chunk by chunk (`get_foldtext`, `parse_virt_text`; `kHlModeCombine` over `Folded`; a Tab is padded from the start of the text; errors while evaluating are not shown, as `emsg_off`): corpus `fdtlist` (42). A chunk group is a name (made when it is new, `syn_check_group`: case does not matter, `@a.b` makes `@a` first, a name with a character other than letters, digits and `_ . @ -`, or longer than 200, is none) or the number of a group (`hlID()`; `editor/hlids.rs` has the 398 groups of Neovim v0.12.6 in its order, the ones made later come next; out of range is none): `Highlights::check_group`/`group_name`, unit test `group_numbers_are_neovims`. The groups are Neovim's (`:highlight` is a port, corpus `highlight`).
- The fold column of the cursor line is drawn with `CursorLineFold` when 'cursorline' is set (`use_cursor_line_highlight`; rim has no 'cursorlineopt', so it is always `both`). The sign column is the one of `docs/reference/signs.md`: it comes after the fold column and before the number column.
- `:mkview` and `:loadview` write and read the view of the current window, with `put_folds`/`put_foldopen_recurse` (`editor/session.rs`): see `docs/reference/vimscript.md`.
