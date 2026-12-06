# Handoff

Goal: port every Neovim feature into rim except Lua. Last step done: 'inccommand' (`editor/cmdpreview.rs`: `nosplit` and `split`,
the `[Preview]` buffer and window, 'redrawtime'; the preview branches of `do_sub`; `Substitute` and `IncSearch` drawn), checked
against screens and state recorded from Neovim (`incsearch_and_inccommand_screens_as_neovim`, 29 cases); the 'hlsearch' match under the cursor is `CurSearch`; `:s` tells the change list
of its first line only (`changed_lines` once, `changes_manual`); `:silent` keeps the "written" message in `:redir`; the tests that
print paths take `CWD_LOCK`.

State of the working tree: `cargo test -p rim` 748 passed, 0 failed, 2 ignored (about 17 minutes in debug); `cargo clippy --workspace --all-targets` clean.

## Next

1. `v:char` of Backspace/Delete ending the command line is U+0095, not the byte 0x95 (needs byte strings in `Value::Str`; kept as a
   shortcut). rim draws no `~` past the end of the buffer (the recorded screens are compared without it).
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
