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
  also sets `v:swapcommand` as `:<cmd>\r`), `rim -r` without files prints on stderr the
  `list_swaps` listing of `vim._core.swapfile` (`Swap files found:`, `N. ` and the `format_swap` rows, `   -- none --` with no
  line break; `recover_list_text`).
- Recovery (`ml_recover` in `Editor::swap_recover`): `:recover[!] [file]`, `rim -r file`, direct `.s[a-w][a-z]` swap file
  names, `recover_names` searches in every directory of 'directory' (`.` names `.f.txt.sw?`/`f.txt.sw?`, `//` percent
  names, fallback `.swp`), single match, or for several the `vim.ui.select()` of `select_swap` (`vim._core.swapfile`: `Select a swapfile:`, each
  item as `format_swap` writes it, `script::format_swap`) whose answer queues `<Cmd>recover! {swapfile}<CR>`; messages `Using swap file`, `Original file`, `E308`,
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

- Neovim's block numbers after `:preserve` depend on the order of its block map, which every read (`ml_get`, `ml_find_line`)
  changes as well as every edit: `Memline::get`/`find` replay a read. The mirror sees the edits of the editor, not its reads (the
  fixture tests replay the reads Neovim traced), so in the editor a delete or a sync may number the negative blocks it translates
  differently from Neovim; the tree, the counts and recovery are the same. Block 0 is taken (`mf_get(0)`) when a file is read
  (`check_need_swap` comes before the lines), at `ml_open_file`, `ml_timestamp` and `ml_setname` (`upd_block0`); `ml_setflags`
  changes it in place (`set_block0`). `ml_preserve` forgets the stack after each sync (`ml_stack_top = 0`).
- Commands that split or join lines tell the memline their own calls (`Editor::swap_batch` holds back the edits of the splice):
  Enter in Insert mode and `o`/`O` are `open_line` (`ml_append` of the new line, `ml_replace` when its indent is set, then
  `ml_replace` of the head), `J`/`:join` is `do_join` (`ml_replace` of the first line, then `del_lines`).
- Byte fixtures (`script/cases/swap_neovim*.swp`, recorded from Neovim 0.13.0 with `updatecount=200` by `tools/nvim_fixtures.py swap`, the user,
  host, file name and process ID of block 0 replaced): fresh 3-line and 30-line files, setline/append/delete, block delete and reuse, a 700-line file (pointer
  block split, `ptrsplit`), a block delete before `:preserve` (`blockdelete`), Enter inside a line (`enter`), `J` and `3J`
  (`join`, `join3`), `o` and `O` (`opena`, `openb`), `3dd` and `dd` of the last line (`dd3`, `ddlast`).
- The ATTENTION prompt is `E325` (`emsg`) and `do_dialog` with the buttons of `findswapname` (no `(D)elete it` when the process
  runs): the message starts on a new row and scrolls up under a `msgsep` row; "Quit" and "Abort" leave the file unread and go to
  the buffer before or a new empty one (`handle_swap_exists`), "Recover" reads the file and recovers it. The commands that ask
  set `swap_exists_action` to `SEA_DIALOG` as Neovim's do: `:edit` (`do_ecmd`), and `:buffer`/`:sbuffer` and their family,
  `:argdo`/`:bufdo` of a buffer not loaded (`Editor::goto_buffer`, `goto_buffer` of `buffer.c`: "Quit" after `:sbuffer`
  closes the new window); `load_current` alone (`bufload()`, API) does not ask.
- The dialog and what the command writes after it are drawn over the screen as it was (no window is drawn while a command runs: the windows keep the
  rows of the last frame while a message is scrolled up, `Editor::frozen`). Esc is `SEA_CHOICE_NONE` (a line break, the hit-enter prompt). Under
  `nvim_command()`/`do_cmdline_cmd` (`DOCMD_NOWAIT`, `Scripts::nowait`) nothing holds the hit-enter prompt back
  (`no_wait_return` is 0): each message of a recovery waits for a key where it is written (`Editor::msg_end`), so a UI sees
  `Using swap file` alone first; a typed `:recover`/`:edit` (`Scripts::wait_held`) waits once, at the end.
- Its screens are `attention.cases` (`tools/attention_oracle.py`: `:edit`, `:buffer`, `:sbuffer`; the directory of a case has a
  fixed length and is masked, the full name in `Original file` wraps at the same place), replayed by
  `attention_prompt_draws_as_neovim_does`.

## Not yet

- Only the messages of a recovery wait in the middle of a command (`msg_end`), and only after an ATTENTION prompt is the screen
  kept under scrolled messages; Neovim does both for every message.
- `load_current` reads the file before the swap check (the memline mirror is built from the lines); on "Quit" the text is
  dropped, nothing of it was shown.
- The memline mirror sees edits, not reads (`ml_get` of drawing, motions, searches): after a `:preserve` or a `:w` with two or
  more blocks appended since the file was read, their numbers can differ from Neovim's (same tree, same recovery).
- `rim`'s message rows have the attribute of `Normal`, Neovim's the one of the empty `MsgArea` (same look; the replay test maps
  one to the other).
