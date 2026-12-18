# File timestamps: `:checktime`, 'autoread', `FileChangedShell`

`editor/timestamp.rs` ports `fileio.c` `check_timestamps`, `buf_check_timestamp`, `buf_reload`, `buf_store_file_info`, `time_differs`
and the `check_mtime` of `bufwrite.c`. Corpus `checktime` (`tools/checktime_cases.py`, recorded with `tools/vimscript_oracle.py`).

## What is kept

Each buffer keeps a `Stamp` (`b_mtime`, `b_mtime_ns`, `b_mtime_read`, `b_orig_size`, `b_orig_mode`):

- `Buffer::read_stamp` after a read of the buffer's own file (`Editor::open`, `:e`, `load_current`, the read of a new buffer, the
  second read of `BufReadPre`, the quickfix load); a file that does not exist stores zeros. Not after `BufReadCmd` or stdin.
- `Editor::ml_timestamp` after a write over the buffer's own file (the background write once it ended, `:w >>`, a partial write,
  `BufWriteCmd`) and after `:file` (the new name).

## When the files are checked

- `check_timestamps`: every loaded buffer shown in a window. It is postponed (`ts.need`) while the typeahead has keys, a script
  runs, autocommands run or the buffer is locked. `ts.need` is set by `:!`, `:r !`, the filters; it is looked at by `normal_check`
  (`may_check_timestamps` in `normal_check_au`), Insert mode (`ins_redraw_au`) and focus gained (`check_timestamps(true)`, at most
  once in 2 seconds).
- `buf_check_timestamp(buf)` alone: `:checktime {N}` / `:checktime {name}` (`:checktime` with no argument checks all), entering a
  loaded buffer (`enter_events`), `:edit` of a loaded buffer (`do_ecmd`), `:drop` of a file a window shows (with 'autoread' forced,
  unless changed), `:diffupdate!` (each buffer from the first of the diff).

## `buf_check_timestamp`

A buffer without a file, not loaded, not `bt_normal`, being written or checked already is skipped. The file changed when it is gone,
its time differs (`time_differs`, Linux allows one second of tolerance) or its mode differs:

- 'autoread' (global-local, `&l:ar` is `-1` when unset), the buffer unchanged and the file there: reload, no message.
- Else the reason, in order: `deleted`, `conflict` (buffer changed), `changed` (size or text), `mode`, `time` (only the time:
  `b_mtime_read` follows, no message). `v:fcs_reason` is set, `v:fcs_choice` emptied, and `FileChangedShell` runs with `allbuf_lock`
  (`E811` from `curbuf_locked` and `:cd`): `reload` (not for `deleted`) reads the file, `edit` reads it with its options again
  ('fileformat' detected), `ask` goes on with the warning, anything else ends it (no `FileChangedShellPost`). A buffer the
  autocommands deleted gives `E246`.
- The messages: `E211` (deleted, once), `W12` (conflict), `W11` (changed), `W16` (mode); `W13` for a new buffer whose file appeared.
  `v:warningmsg` gets them. With a buffer that can be reloaded the dialog `&OK`, `&Load File`, `Load File &and Options` asks
  (`do_dialog`); else a command line or a second warning gives an error, the first one a message in error colors.
- `FileChangedShellPost` when something was done.

`buf_reload` runs in the buffer (`aucmd_prepbuf`): with 'undoreload' (or a negative one) the old text is one undo step; `BufReadPre`,
`BufReadPost`, `FileType` again; the cursor and top line come back (clamped, the start of a closed fold at the end), marks stay,
manual folds stay, the others are worked out again, `diff_invalidate`, 'readonly' kept when the mode did not change, modelines.

## Writing

`:w` without `!` over the buffer's own file when the file changed since it was read: `WARNING: The file has been changed since
reading it!!!` and `Do you really want to write to it (y/n)?` (`ask_yesno`: `y` or `n`, `Esc` and `Ctrl+C` are `n`). Headless
Neovim waits for the key, so the test `write_asks_when_the_file_changed_since_it_was_read` holds the rules instead of the corpus.
