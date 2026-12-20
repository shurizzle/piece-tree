# Scroll and cursor binding

Port of 'scrollbind', 'cursorbind', 'scrollopt' and `:syncbind`: `crates/rim/src/editor/bind.rs` (`do_check_scrollbind`,
`check_scrollbind` of `normal.c`, `do_check_cursorbind` of `move.c`, `ex_syncbind` of `ex_docmd.c`, `did_set_scrollbind` of
`option.c`, `get_vtopline`, `plines_m_win_fill`, `RESET_BINDING`). Corpus `bind` (`python3 -I tools/bind_cases.py >
cases/bind.vim`, recorded with `tools/vimscript_oracle.py`; it runs in a directory of its own, `CWD_CORPORA`).

## When the windows follow

- At the end of a Normal mode command (`normal_end`: also the commands of `:normal`, `feedkeys()`, a mapping) and before each key of
  Insert mode (the loop of `edit`): `Editor::check_binds` after the dispatch of `Editor::key`. Ex commands run from a script do not
  check: the next Normal mode command does.
- `:windo` after each window it runs the command in; `screen_resize`; the cursor of each question of `:s///c` ('cursorbind').
- 'scrollbind': the windows of the current tab page that have it scroll as many lines (with the filler lines of virtual text, not
  folds or wrapping: `plines_m_win_fill`) as the current one did since the last check (`ver` of 'scrollopt'), and take its first
  column (`hor`, for a vertical or a horizontal scroll). Not after an `:edit` in that window (another buffer). Each window keeps
  `w_scbind_pos`, its relative offset; going to another window with `jump` in 'scrollopt' makes the others jump to keep the offset
  of the new one. A window past the end of its buffer stops at its last line. A window with 'scrollbind' that is not current keeps
  its top line when its height changes (`scroll_to_fraction`).
- 'cursorbind': the windows of the tab page that have it put their cursor on the line and the byte column of the current one, then
  on the start of the char there; the column may be just past the end of the line (`check_cursor` with `restart_edit`); their
  `curswant` is the one of the current window. They scroll to show the cursor unless they have 'scrollbind' too.
- Visual mode is off while the other windows are visited (`VIsual_active`, `VIsual_select`), and a visit leaves their cursor where
  it is: neither `with_window` going there nor coming back clamps a cursor (`switch_win_noblock`/`restore_win_noblock` call no
  `check_cursor`; their callers do, as `win_execute()` after its command).

## `:syncbind`

The 'scrollbind' windows of the tab page are put at the same relative top line, the smallest one they can all have (less
'scrolloff'), and `did_syncbind` makes the next check take the positions without scrolling; when the cursor of the current window
moved a `Ctrl+O` is put in the typeahead (`ins_typebuf`). The previous context mark comes back when the cursor did not move
(`checkpcmark`).

## Where the binding goes

`RESET_BINDING` turns 'scrollbind' and 'cursorbind' off for the buffer the window shows (`w_onebuf_opt`: the global values of the
window come back when it enters another buffer, `get_winopts`): `:split file`, `:new file`, `:sfind` (`ex_splitview`; `:split` alone
keeps them), `:sbuffer` and its family (after the buffer changed), `:sargument` and the split forms (`do_argfile`), `CTRL-W f`/`F`, a
tag in a new window, the preview window, the quickfix window and its options, a split of 'switchbuf' for a quickfix entry, the
first window of a new tab page, the autocommand window.

## `:view`, `:sview`, `CTRL-W ^`

Ported with this change: `:view` and `:sview` are `:edit` and `:split` with `readonlymode`: the buffer gets 'readonly' unless
another window shows it. `CTRL-W ^` (and `CTRL-W CTRL-^`) splits and edits the alternate buffer, or buffer N with a count
(`E23`, `E86`), without the previous context mark.

Diff windows (`'diff'`) always bind vertically and sync by the lines of the diff: `check_scrollbind` takes `diff_set_topline`,
'cursorbind' `diff_get_corresponding_line` ([diff.md](diff.md)).

`'virtualedit'`: `'cursorbind'` copies `coladd` and, with 'virtualedit' `all`, keeps the visual column when the other line is shorter
(`check_cursor_col`), then `mb_adjust_cursor`; `'scrollbind'` is not affected. Cases with `coladd` are in `bind.vim`.
