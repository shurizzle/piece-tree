# Handoff

Goal: port every Neovim feature into rim except Lua. Last step done: the shortcuts left from the autocommand work (corpus
`autocmd16`, `incsearch_previews_search_and_command_lines_as_neovim`): lines `BufReadPre` adds stay below the file, the autocommand
window of a hidden buffer (`aucmd_win`, `win_list()`, `E813`, `win_gettype()`), 'incsearch' for `:g`/`:v`/`:sort`/`:vimgrep` lines
with their range (`parse_pattern_and_range`), `Ctrl+G`/`Ctrl+T` on `:s` lines too, the count of `3/`, offsets in the preview,
`d/pat` searching from where `Ctrl+G` left the cursor.

State of the working tree: `cargo test -p rim` 747 passed, 0 failed, 2 ignored (`buffers_switch_list_and_delete` failed once
at its `:ls` message in a full run, not reproduced alone nor in 2 runs of `editor::tests`); `cargo clippy --workspace --all-targets`
clean.

## Next

1. `v:char` of Backspace/Delete ending the command line is U+0095, not the byte 0x95 (needs byte strings in `Value::Str`; kept as a
   shortcut). No 'inccommand' (a `:s` line previews nothing). `:silent` drops the "written" message of `:wall` from `:redir`, Neovim
   keeps it.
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
