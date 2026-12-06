# Handoff

Goal: port every Neovim feature into rim except Lua. Last step done: the shortcuts of the autocommand work (corpus `autocmd16`):
`FileChangedRO` locks `CTRL-^` and jumps, `WinNewPre` locks the layout (`E242`, `E1312`), `check_more` (`E173`) before `ExitPre`,
`:cquit` and the exit status, `v:exiting` for `:defer` at the exit, `BufReadPre`/`FileReadPre` before the read, `BufWinLeave`/
`BufHidden`/`BufUnload` before the switch, write events in the buffer written (`:wall`), `OptionSet` per option, `:doautoall`
modelines, `Ctrl+G`/`Ctrl+T` of 'incsearch', `/pat/e` matching under the cursor (`SEARCH_END`).

State of the working tree: `cargo test -p rim` 746 passed, 0 failed, 2 ignored; `cargo clippy --workspace --all-targets` clean.

## Next

1. Shortcuts left from the autocommand work (`docs/reference/limitations.md`):
   - `v:char` of Backspace/Delete ending the command line is U+0095, not the byte 0x95 (needs byte strings in `Value::Str`).
   - Lines a `BufReadPre` autocommand adds are dropped (`autocmd.rs` `read_pre`).
   - `with_buffer` swaps a hidden buffer into the current window instead of an autocommand window (`bufline.rs`).
   - 'incsearch' for `:s`/`:g` patterns (`parse_pattern_and_range`), and the count of `3/` in the preview and `Ctrl+G`.
2. Features whose events never fire (each one a larger port): tab pages (`Tab*`), terminal and jobs (`Term*`, `Chan*`,
   `TextChangedT`), Insert completion (`Complete*`, `TextChangedP`), quickfix (`QuickFixCmd*`), swap files (`SwapExists`), diff mode
   (`DiffUpdated`), `:mksession` (`SessionLoad*`), `:checktime` / file times (`FileChangedShell*`), `nvim_echo()` (`Progress`),
   'shelltemp' (`Filter*`), 'syntax' option (`Syntax` matches an empty value).

Pick from `docs/reference/limitations.md` for the full list of what is still missing beyond autocommands.

## Working notes

- Neovim source: shallow clone of tag `v0.12.7` (it was in the scratchpad, `nvim-src/src/nvim/`; clone again if gone).
- Oracle: `python3 -I tools/vimscript_oracle.py <file.vim>`; a new corpus gets a `KNOWN` entry and a `run()` test in
  `script/golden.rs`; `RIM_GOLDEN_SHOW=1` shows the diffs.
- In corpora, print `v:event` fields one by one: rim sorts Dict keys.
- `split()` and other functions taking a pattern use Rust regex syntax, not Vim's (`'\zs'` fails): use List literals in corpora.
- Under `feedkeys(..., 'x')` Neovim leaves screen artifacts after `Ctrl-R =` and `q::q`: use `silent call feedkeys` or a unit test
  in `editor/tests.rs`.
- rim has no `getwinvar()` nor `strtrans()`; an error message with a control char shows `^G` where Neovim writes the raw byte.
- Python for file copies in scripts: `cp` is aliased to `cp -i` and hangs.
