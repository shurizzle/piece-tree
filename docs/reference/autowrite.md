# 'autowrite' and 'confirm'

Port of what Neovim does with a changed buffer that a command would abandon, and of the checks before a write:
`crates/rim/src/editor/autowrite.rs` (`ex_cmds2.c`: `autowrite`, `autowrite_all`, `check_changed`, `can_abandon`, `dialog_changed`;
`ex_cmds.c`: `check_overwrite`, `check_readonly`, `not_writing`). Corpus `autowrite` (`python3 -I tools/autowrite_cases.py >
cases/autowrite.vim`, recorded with `tools/vimscript_oracle.py`; it runs in a directory of its own, `CWD_CORPORA`, and turns 'hidden'
off: with it on, which is Neovim's default, a buffer is hidden and nothing is written or asked). `:!` and `:stop` are in the unit test
`shell_and_stop_autowrite_changed_buffers`: a headless Neovim sends the output of `:!` to its terminal.

## Options

- 'autowrite' (`aw`), 'autowriteall' (`awa`), 'write', 'writeany' (`wa`), 'confirm' (`cf`): global flags of `options.rs`.
- `:confirm {cmd}`: `scripts.cmod_confirm` while the command runs (`CMOD_CONFIRM`); `confirm_on` is the option or the modifier.

## `check_changed` and its callers

`check_changed(buf, flags)` is true when the buffer is changed and may not be left: not with `CCGD_FORCEIT`, not when another window
shows it unless `CCGD_MULTWIN`, not when `CCGD_AW` and `autowrite` wrote it. Then 'confirm' (and 'write') asks, else `E37` (with "add
! to override" for `CCGD_EXCMD`). `autowrite` writes only with 'autowrite' or 'autowriteall' and 'write', never a `nofile`/`nowrite`
buffer, one without a name or a 'readonly' one without `!`; the write waits for its thread (`buf_write_all`).

| Command | Check |
|---|---|
| `:edit`, `:enew`, `:sfind`..., a tag, a quickfix entry (`do_ecmd`, `ecmd_check_changed`) | 'autowriteall' only; the same file again checks with `CCGD_MULTWIN`; without an `eap` (`gf`, a tag) `E37` has no "add !" (`ecmd_no_eap`) |
| `Ctrl+^`, `:tag`, the jumps of the quickfix list (`getfile`, `getfile_abandon`) | 'autowrite'; 'confirm' the option only, not `:confirm` |
| `gf` (`nv_gotofile`) | `autowrite` of a buffer in this window only, not hidden |
| `:next`, `:argument`, `:first`... (`do_argfile`), `:argdo`, `:bufdo`... (`ex_listdo`) | `CCGD_AW` |
| `:all` and `:ball`/`:sball` closing a window | `autowrite` of a changed buffer that would be lost |
| `:buffer`, `:bnext`... (`do_buffer`) | `can_abandon`, then the dialog |
| `:bdelete`, `:bunload`, `:bwipeout` | the dialog, else `E89` |
| `:quit`, `:close`, `:only`, `:tabclose` of another tab page | 'autowriteall' for `:quit`; `can_abandon` for `:only` (`E445`); the dialog |
| `:qall`, the last `:quit` (`check_changed_any`) | each changed buffer: 'autowriteall', the dialog with "Save All" and "Discard All" when several are changed; `E162` unless 'confirm' |
| `:make`, `:grep`, `:!` (no range), `:stop`, `Ctrl+Z` | `autowrite_all` (not `:stop!`) |
| `:drop` | `CCGD_AW` without messages: when the buffer may not be left the file goes in a new window |

`dialog_changed`: "Save changes to "{name}"?" with Yes (a buffer without a name is written as `Untitled`), No (`unchanged`), Cancel;
with several changed buffers also Save All (not the 'readonly' ones) and Discard All. The dialogs are `do_dialog` of
`script/inputfuncs.rs`, the one of `confirm()`: without a terminal (the corpora) they answer their default button, as Neovim does
without a UI.

## Writing

`do_write` (`write_cmd_ex`): `E142` without 'write'; `check_readonly` ('readonly', or a file whose permissions forbid writing:
`E45`, `E505`, a dialog with 'confirm'); `E140` for a part of the buffer unless 'writeany' (a dialog with 'confirm'); `check_overwrite`
(another file, or the buffer's own file when the buffer was not read from it or it is new: `E13`, `E17` for a directory, a dialog,
'writeany' skips it). A yes of a dialog is `!` for the rest of the command (`:wall` keeps it for the next buffers). `:wall` and
`:wqall` (`do_wqall`) check each buffer the same way.

## `:wnext`, `:wNext`, `:wprevious`, `:drop`

`ex_wnext`: `do_write` of the whole buffer (to the file argument), then `do_argfile` with the count. `ex_drop`: the argument list
becomes the files; a window that shows the first one is gone to, else the current window edits it when its buffer may be left, else a
new one; `:tab drop` is `:tab all` that keeps the windows and tab pages (`do_arg_all` with `keep_tabs`, an empty window is used).

Not ported: see [limitations.md](limitations.md) (swap files, `BF_READERR`); the timestamp check of `:drop` is in [checktime.md](checktime.md).
