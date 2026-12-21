# Swap files

`editor/swap.rs` writes Neovim's swap file format as a mirror of the buffer (`Editor::swap_*`), byte-compatible with
`memline.c`/`memfile.c`: block 0 is `ZeroBlock` (version `VIM 8.1`, page size 4096, file mtime/inode, pid, user, host,
home-replaced `~user` file name, `fileencoding` `utf-8`, flags: file format + 1, same-directory bit, has-fenc bit, dirty flag),
pointer blocks (`PTR_ID`, entries `(bnum, line_count, old_lnum, page_count)` in 24-byte slots, 170 per page) and data blocks
(`DATA_ID`, header 24 bytes, text stored from the end with the first line at the highest address, 4-byte index entries,
including the stale index slot `db_txt_start - 1` Neovim leaves after its dummy line). The tree is rebuilt from the buffer's
lines on each sync; one data block per page when they fit, multi-page blocks for long lines, extra pointer levels above 170
leaves. Recovery reads the same tree; block 0 carries the fields `swapinfo()` reports.

## What follows Neovim

- Options: `'swapfile'` (buffer-local, default on), `'updatecount'` (global, default 200; `-n` sets it to 0), `'directory'`
  (the first directory of the list, `.` and `./x` relative names, `//` percent-encoded full paths, `.swp`/`.swo` ... down to
  `.saa`, `E326`), and `'shortmess'` `A` (no ATTENTION prompt).
- Naming: `makeswapname`/`findswapname` (`resolve_symlink`, `modname`, `get_file_in_dir`, the last directory created when it
  does not exist, `E303`/`E302`), `:swapname` (`No swap file`), `swapname()` (empty when the buffer has no swap file),
  `swapfilelist()`, `swapinfo()`.
- Lifecycle: creation when a file is read (`check_need_swap`, including a new file) or at the first change, on
  `set updatecount=200` from 0 (`ml_open_files`), on `set swapfile` (`ml_open_file`/`delete`), rename on `:file`
  (`ml_setname`); syncs on `:preserve` (`File preserved`, `E313`/`E314`), after `'updatecount'` typed characters, when input
  idles (`'updatetime'`, `updatetime`/`Editor::idle`), after writes (`ml_timestamp`), deletion at unload/`:bdelete`/
  `:bwipeout` and at a normal exit (`ml_close_all(true)`).
- Existing swap files: the same-file check by inode and name (`fnamecmp_ino`), `swapfile_unchanged()` auto-delete,
  `SwapExists` with `v:swapname`/`v:swapchoice`, the ATTENTION dialog (default Open Read-Only in headless, choices
  Open Read-Only, Edit anyway, Recover, Delete it, Quit, Abort; `proc_running` hides Delete it for a running process), `E325`
  message text, and `E768` in `check_overwrite` (`:w!` to another name with a swap file, `:silent!` overrides).
- CLI `-n` (updatecount 0), `-r`/`-L` (recovery mode: no ATTENTION prompt).

## Not yet

- `:recover`, `nvim -r file`, the `-r` listing, `recover_names`.
- Neovim's default `nvim.swapfile` `SwapExists` autocommand (skips the prompt and shows `W325` for a swap file owned by a
  running Nvim process of the same user).
- `v:swapcommand` (only set by Neovim for `-c`/`+cmd` arguments).
- Exact block-by-block history of Neovim's memline after edits (single-block buffers and freshly read buffers match
  byte-for-byte; multi-block buffers are structurally valid and recoverable).
