# Handoff

Goal: port every Neovim feature into rim except Lua. Last step done: the missing autocommand events (every event of what rim has
fires; `docs/reference/autocmd.md` lists the rest and why).

State of the working tree: `cargo test -p rim` 743 passed, 0 failed, 2 ignored; `cargo clippy --workspace --all-targets` clean.

## Next

1. `:delmarks` (rim lacks it). Port `ex_delmarks` of `mark.c`; with `MarkSet` now firing (`changemarks.rs` `markset_au`), check
   whether Neovim fires anything on delete (it does not fire `MarkSet`). New cases in a marks corpus, docs in `rim.md`.
2. Shortcuts of the autocommand work, each one a `// shortcut:` in the code and a row in `docs/reference/limitations.md`:
   - `FileChangedRO`: only commands refused with `E788` (`script/docmd.rs` `curbuf_locked`), not `CTRL-^` and window keys.
   - `WinNewPre` does not lock the layout.
   - `v:char` of Backspace/Delete ending the command line is U+0095, not the byte 0x95 (`cmdline.rs`; needs byte strings).
   - `ExitPre` skips `check_more`; pending `:defer` functions are not called at exit, exit value always 0 (`autocmd.rs` `getout`).
   - `BufReadPre`/`FileReadPre` run after the file is read.
   - `BufWinLeave`/`BufHidden` run with the new buffer current; write events with the current buffer (`aucmd_prepbuf`).
   - `OptionSet` after the whole `:set`, not per option.
   - `:doautoall` skips modelines of a buffer without a window.
   - Command line: no `Ctrl+K` digraphs, codes after `Ctrl+V`, `Ctrl+G`/`Ctrl+T` of 'incsearch'; other ctrl letters are inserted
     literally.
3. Features whose events never fire (each one a larger port): tab pages (`Tab*`), terminal and jobs (`Term*`, `Chan*`,
   `TextChangedT`), Insert completion (`Complete*`, `TextChangedP`), quickfix (`QuickFixCmd*`), swap files (`SwapExists`), diff mode
   (`DiffUpdated`), `:mksession` (`SessionLoad*`), `:checktime` / file times (`FileChangedShell*`), `nvim_echo()` (`Progress`),
   'shelltemp' (`Filter*`), 'syntax' option (`Syntax` matches an empty value).

Pick from `docs/reference/limitations.md` for the full list of what is still missing beyond autocommands.

## Working notes

- Neovim source: shallow clone of tag `v0.12.7` (it was in the scratchpad, `nvim-src/src/nvim/`; clone again if gone).
- Oracle: `python3 -I tools/vimscript_oracle.py <file.vim>`; a new corpus gets a `KNOWN` entry and a `run()` test in
  `script/golden.rs`; `RIM_GOLDEN_SHOW=1` shows the diffs.
- In corpora, print `v:event` fields one by one: rim sorts Dict keys.
- Under `feedkeys(..., 'x')` Neovim leaves screen artifacts after `Ctrl-R =` and `q::q`: use `silent call feedkeys` or a unit test
  in `editor/tests.rs`.
- Python for file copies in scripts: `cp` is aliased to `cp -i` and hangs.
