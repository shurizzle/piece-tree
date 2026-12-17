# Diff mode

Diff mode is being ported from Neovim 0.12.7 (`diff.c`, `linematch.c`, `src/xdiff`). This file says what is there so far.

## The line diff: `editor/xdiff.rs`

A port of Neovim's `src/xdiff` (LibXDiff as git ships it), the engine of 'diffopt' `internal`. Only what `diff_file_internal` calls is ported: `xdl_diff` with a `hunk_func` and `ctxlen` 0. `xdiff::diff(a, b, flags)` gives the hunks `hunk_func` gets (0-based starts and counts), or `DiffError` where `xdl_diff` fails (the histogram index met 64 different lines in one hash chain: `scanA`; Neovim gives `E960` then).

- Flags as in `xdiff.h`: `NEED_MINIMAL` (`algorithm:minimal`), `PATIENCE_DIFF`, `HISTOGRAM_DIFF`, `IGNORE_WHITESPACE` (`iwhiteall`), `IGNORE_WHITESPACE_CHANGE` (`iwhite`), `IGNORE_WHITESPACE_AT_EOL` (`iwhiteeol`), `IGNORE_CR_AT_EOL`, `IGNORE_BLANK_LINES` (`iblank`), `INDENT_HEURISTIC`.
- The functions keep the C names (`prepare_env`, `cleanup_records`, `split`, `recs_cmp`, `patience_diff`, `histogram_diff`, `change_compact`...) so that the two read side by side. The pointers of the C lists are indexes; `rchg` keeps its zeros at -1 and `nrec`.
- With no context, `xdl_get_hunk` gives each change as a hunk of its own and drops the changes of only blank lines under `IGNORE_BLANK_LINES`: `diff` does that directly while it walks the changes (`xdl_build_script`).
- Neovim passes no anchors to patience, so they are not ported.
- `isspace` is the C locale's (see "Neovim bugs not copied" in [limitations.md](limitations.md)). The hash steps over `char` as signed, as on macOS and x86_64: the value only places lines in hash chains.
- The recursions of Myers, patience and histogram grow the stack with `stacker`.

Tests (`editor/xdiff/tests.rs`): `hunks_are_neovims` replays `editor/xdiff.cases`, 3501 pairs of texts with the hunks of Neovim 0.12.7's `vim.diff(a, b, {result_type = 'indices'})` (the same `xdl_diff` call, less the 1 `lua_pushhunk` adds to a start), recorded by `tools/xdiff_oracle.py` (seed 1): small and medium random texts over lines the whitespace flags tell apart, under every algorithm and flag; texts of 1500 to 2500 lines; blocks moved among 300 and 2000 different lines (one of 36000 lines a side, the size from which `mxcost` passes 256 and the heuristics of `xdl_split` run); runs of blank lines and indents past 200 under the indent heuristic; 65 lines in one histogram chain (`ERR`). All match. `recmatch_follows_the_whitespace_flags` checks the rules that only a hash collision reaches.

## Not yet

Everything of `diff.c`: `:diffthis`, `:diffsplit`, `:diffupdate`, `:diffoff`, `:diffget`/`:diffput`, `]c`/`[c`, `do`/`dp`, 'diff', 'diffopt', 'diffexpr' and the external `diff`, filler lines, the `Diff*` highlights, `inline:`, `linematch` (`linematch.c`), 'foldmethod' `diff`, `diff_filler()`, `diff_hlID()`.
