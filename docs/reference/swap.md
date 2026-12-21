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
- CLI `-n` (updatecount 0), `-r`/`-L` (recovery mode), `-c`/`+cmd`/`--cmd` (commands run after startup; the first
  also sets `v:swapcommand` as `:<cmd>\r`), `rim -r` without files prints the `recover_names` listing on stderr.
- Recovery (`ml_recover` in `Editor::swap_recover`): `:recover[!] [file]`, `rim -r file`, direct `.s[a-w][a-z]` swap file
  names, `recover_names` searches in every directory of 'directory' (`.` names `.f.txt.sw?`/`f.txt.sw?`, `//` percent
  names, fallback `.swp`), single match or listing + number prompt; messages `Using swap file`, `Original file`, `E308`,
  `E305`–`E312`, `???` markers for damaged pointer/data blocks and `???END`, negative block numbers read from the
  original file, recovered buffer install, `'modified'` when the recovered lines differ from the original file, `BF_RECOVERED`,
  `Recovery completed...` messages with the diff hint or the equal-contents line, `Note: process STILL RUNNING: pid`,
  `BufReadPost`/`BufWinEnter`.
- Neovim's default `nvim.swapfile` `SwapExists` handler ported into `findswapname` (`default_swapfile`): a swap file of a
  running process of the same user sets `v:swapchoice='e'` and shows `W325: Ignoring swapfile from Nvim process %d`;
  `autocmd! nvim.swapfile` disables it; user `SwapExists` autocommands run after it and may override `v:swapchoice`.
- `v:swapcommand` set from the first `-c`/`+cmd` command.

- The block tree (`editor/swap/memline.rs`) is a port of `ml_append_int`/`ml_delete_int`/`ml_flush_line`/`ml_find_line`,
  `mf_new`/`mf_get`/`mf_put`/`mf_free`/`mf_trans_add`/`mf_sync` with Neovim's map iteration order and pointer/data splits;
  line edits of a buffer become `ml_replace`/`ml_append`/`ml_delete` from their splice range, touching only the lines
  the edits cover (`offset_to_line` and slices of those lines; several edits of one change are applied in order; a ~100k-line
  buffer takes 2000 edits without copying the buffer). Byte tests against Neovim fixtures: fresh 3-line block 0/blocks, fresh
  30-line multi-block, setline/append/delete edits, block delete + block reuse. The swap file is rebuilt from the lines only
  when no mirror exists (e.g. a `:file` name given to a scratch buffer before its first swap). Syncs write only the dirty
  blocks at their file offsets (no whole-file rewrite; block 0 is written directly; `:preserve` writes the blocks it translates).
  The mirror keeps the data blocks in memory (like Neovim's cached blocks, about the swap file's size, no eviction) and no
  full copy of the swap image; a write batch copies each dirty block only while it is written.

## Not yet

- Pointer block split above 170 data blocks is ported but has no recorded byte fixture; deleting a block that leaves an
  earlier negative block can leave different untouched negatives negative than Neovim (recovery/pointer semantics stay valid).
- Line-splitting edits (Enter inside a line) are mapped as a replace/append from their splice; whole-line edits match
  Neovim's fixtures.
