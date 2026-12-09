# Testing guide

## Commands

```sh
cargo test -p piece-tree                     # debug, ~4 s
cargo test --release -p piece-tree           # same tests, optimized
cargo clippy --workspace --all-targets
cargo +nightly-2026-11-20 llvm-cov -p piece-tree --lib --branch --show-missing-lines
cargo +nightly-2026-11-20 miri test -p piece-tree --lib    # tests that reach unsafe, ~4 min
cargo +nightly-2026-11-20 miri test -p piece-tree --lib -- -Z unstable-options --report-time   # per-test time
```

Miri needs the component once: `rustup component add miri --toolchain nightly-2026-11-20`.

Branch coverage needs nightly (`--branch`). To list branches never taken:

```sh
cargo +nightly-2026-11-20 llvm-cov report -p piece-tree --branch --text | grep -E 'True: 0|False: 0' -B3
```

## Coverage policy

100% lines, functions and branches for `piece-tree`, test code included. Known residue: 2 regions in `text.rs` that are the error paths of `Text::try_for_each_eol` in the instantiations that cannot fail (`write_to` into a `Vec`, `Display`). The same code is covered by the `FailAt` instantiations; no source line or segment is uncovered.

When coverage drops:
- Unreachable branch in production code → simplify the code (e.g. `detect` dropped a redundant condition), with a comment proving it.
- Unreachable branch in an `assert!(a && b)` in tests → split into `assert_eq!` on the full value.
- Hard-to-reach guard (e.g. 4 GiB) → extract into a function taking the value (`assert_fits_u32(len)`) and test it directly.

## Miri

`unsafe` code is in `chunk.rs`, `newlines.rs` and `eol.rs` (`normalize_owned`, covered by `normalize_matches_replace`). Miri does not run SIMD intrinsics, so under Miri `mask64` is the portable SWAR one: Miri still executes `positions`, `copy_positions`, `push_block` and `flatten` (every unsafe pointer write of `newlines.rs`). The NEON and SSE2 `byte_mask64` bodies are covered natively: `masks_report_exactly_the_needle_lanes` checks each of the 64 lanes alone, all lanes and none for `\n` and `\r`, for every mask (native and SWAR), with noise bytes next to the needle in value and bit pattern; the differential tests compare `positions`, `copy_positions` (copy and offsets) and the callback against a naive scan at every length around the 16/64-byte boundaries and the zero-padded tail, `eol_counts_match_the_naive_count` does the same for the `(\n, \r, \r\n)` counts, plus a `\r\n` split by every block boundary, and `normalize_matches_the_naive_rewrite` for the block normalizer (in place, from offset 0 and from the first `\r`, and appending after a prefix, both masks, every length, four densities, split pairs, all-`\r`, all-CRLF; under Miri it checks the in-place writes against Stacked Borrows). Miri runs the whole library suite (default Stacked Borrows), so every path that creates, appends to, reads or drops a chunk is checked, including `concurrent_appends_get_disjoint_spans`, `concurrent_edits_on_shared_versions` and `snapshot_written_on_a_thread_while_editing_in_place` (reads of a published piece racing in-place appends to the same add chunk).

**What runs under Miri**: a test runs if it reaches `unsafe` in a way no other Miri test does (a storage kind, an append path, a piece boundary shape, threads, in-place against persistent edits). Oracle tests of safe logic are `#[cfg_attr(miri, ignore = "<reason>")]`, the reason naming what covers their `unsafe` part: under the interpreter they re-run the same few chunk reads millions of times and find nothing new. Measured before this rule: the regex oracles took 286-325 s each and the whole run passed 40 minutes; after it, 154 tests in about 4 minutes.

**`rim`** has its own `unsafe`: the parse input (`Reader::read` in `editor/syntax.rs`, a slice of a piece handed out for longer than the cursor borrow) and the grammar loading (`dlopen`, a C symbol: foreign code Miri cannot run). Every `rim` test is `#[cfg_attr(miri, ignore = "…")]` except `reader_returns_bytes_from_any_offset_and_they_stay_valid` and `reader_bytes_survive_typing_into_the_shared_chunk` in `editor/syntax/tests.rs`, which read random versions of a `Text` at any offset, keep the slices while the reader moves on, and type into the shared chunk meanwhile. The rest is safe editor logic or calls tree-sitter's C code; the two `dlopen` tests say so in their reason, and so does `clock_round_trips_through_libc` (`editor/script/strfuncs.rs`: `tzset`, `localtime_r`, `strftime`, `strptime` and `mktime` are libc's C code), and `libc_calls_answer` (`editor/script/sysfuncs.rs`: `gethostname`, `getuid` and `access`). `language_from_a_loaded_library` finds the grammar of the test binary with `dlopen(NULL)`; on Linux `crates/rim/build.rs` exports `tree_sitter_rust` from the binaries (`--export-dynamic-symbol`), since an ELF executable exports nothing to `dlsym` by default. `main.rs` leaves mimalloc out under Miri. `cargo +nightly-2026-11-20 miri test -p rim` takes about 15 s (2 tests run).

Excluded or scaled under Miri, never removed (normal runs and coverage are unchanged):
- Safe logic, ignored: the regex oracles in `search/tests.rs` (`find_iter_and_find_from_match_regex`, `replace_all_matches_regex`, `replace_matching_matches_regex_on_the_kept_matches`, `rfind_before_matches_a_brute_force_oracle`, `find_iter_in_matches_regex_in_a_range`, `replacement_at_expands_one_match`; `TextCursor` stays covered by `cursor_*` and `literal_alternation_across_piece_boundaries`) and `replace_matching_logs_one_edit_per_match`; the batch and rebuild strategy tests (`apply_edits_matches_the_model`, `apply_edits_uses_both_strategies`, `apply_edits_clustered_in_a_fragmented_text`, `apply_edits_edge_cases`, `rebuild_choice_follows_the_piece_count`, `piece_count_bounds_hold_on_every_shape`); the char metric oracles (`char_metrics_on_long_pieces`, `char_to_offset_matches_the_model`); the history differentials (`undo_redo_differential`, `history_tree_differential`).
- Heavy, ignored: the medium/grow-only/delete-heavy differentials, `large_text`, `edits_copy_only_a_path`, `height_stays_logarithmic`, `typing_continues_in_a_new_chunk_when_full`.
- `assert_same` (text tests) samples lines and skips the char metrics under Miri.
- Scaled:
  - small differential: 2 seeds × 40 steps;
  - `every_mask_matches_the_naive_scan_at_every_length`: only the lengths next to a 16/64-byte boundary (258 s with every length, 22 s);
  - `split_at_every_offset`: texts up to 30 chars; in-place tree differential: 30 steps; `compact_differential`: 60 steps;
  - `rfind_before_crosses_windows`: 9 000 bytes (still three windows);
  - join loops: 6×6;
  - concurrent tests: 5 ops per thread;
  - undo/redo differential: 200 steps;
  - `extend_at`/`insert_at_every_offset`: 10 chars;
  - `delete_in_every_range`: 8 chars;
  - `insert_at_keeps_balance_under_many_inserts`: 40 inserts.
- `MAX_ADD_BYTES` is 64 KiB normally and **1 KiB under Miri** (`#[cfg(miri)]` const in `chunk.rs`). Large-text tests size their input from the constant (`MAX_ADD_BYTES / unit + 1`), so under Miri they still reach the exact and owned chunk paths with about 1 KiB. With 66 KiB a single such test took 151 s under Miri.
- **Rule**: every new exhaustive or large test gets its Miri scale in the same change. An unscaled exhaustive test once kept Miri on a single test for more than 30 minutes.
- Miri found real UB once: freeing an owned chunk through pointers derived from `as_mut_str()`/`as_mut_slice()`, which only cover `len`, not capacity. Take allocation pointers from `Vec::as_mut_ptr`.
- In files counted by coverage (`src/*.rs`), scale with `#[cfg(miri)]` / `#[cfg(not(miri))]` consts (see `UNDO_REDO_STEPS` in `document/tests.rs`): `if cfg!(miri)` leaves a dead region that breaks 100%.

## Layout

| File | Scope |
|---|---|
| `src/chunk/tests.rs` | exact and owned chunks (`from_string` keeps the buffer: pointer check), geometric growth and caps, contiguous appends, conditional append (`at`), byte and newline capacity refusal (reserves nothing), concurrent appends from 8 threads, 4 GiB guard, empty chunk panics |
| `src/tree/tests.rs` | white-box: piece queries and `nl_first`, `split` and `sub` at every position and their panics (range, inside a char), `store`/`try_extend`, `extend_at` at every offset (shape unchanged, `f` called once, declines), `insert_at` at every offset and under mixed front/back/middle inserts, `delete_in` for every range (Some iff inside one piece), `join`/`join2` over all height pairs up to 41×41, `split` at every offset, `expose` move vs clone, rotations, height bound on 20 000 pieces |
| `src/text/tests.rs` | public `Text` behavior: `chunks_in`/`lines_in` differential against `String` slices on fragmented texts (random ranges, empty and full), borrowed vs owned lines, their panics; every differential step also checks the char metrics (`char_count`, both conversions, line/column, `line_char_len`, `line_end`) against `String`; char metrics on a long sealed piece under edits and at every 7th char; char boundary queries (`is_char_boundary`, `floor_char_boundary`, `ceil_char_boundary`); panics; 4 differential suites, edge cases, `Cow` borrowing, chunks order, multibyte boundaries, 100 000-line text, path-copy bound, cross-thread snapshot, a snapshot written on a thread (`write_to`, CRLF) while the original is edited in place (`snapshot_written_on_a_thread_while_editing_in_place`, Miri: 5 rounds), piece extension (typing at end and in the middle, diverging versions, full chunks, large inserts, a large insert with `\r\n` taking over the normalized copy (`insert`), after delete), concurrent edits on shared versions, every `line()` fast/fallback path, `From<String>` without copy and with normalization, one `should_panic` per assert; `apply_edits`: differential against a model on single-piece and fragmented texts (both strategies), edge cases (no-ops, inserts at one offset, adjacent edits, big replacements, `\r\n`), panics, the strategy choice and the piece-count bounds; `compact_differential` (random edits, compaction with several `max`, content and invariants checked, pre-compaction versions untouched), `compact_merges_runs_up_to_max`, `piece_chunk_and_memory_counts` |
| `src/search/tests.rs` | cursor walks like `chunks()` both ways (ends unchanged), `cursor_at` at every offset, empty text, **differential** `find_iter`/`find_from` against `regex` over 16 patterns (Unicode, `\b`, empty matches, `(?m)`, captures) on empty, single-piece and many-piece texts, **differential** `replace_all` against `regex::Regex::replace_all` over 8 replacements (`$1`, `${w}`, `$$`, `$0`, empty, `\r\n`), no-match keeps the version, large replacement in one owned chunk, **differential** `replace_matching` (every other match kept) against `regex` captures + `expand`, the filter sees each match range in order, rejecting all keeps the version, `Document::replace_all`/`replace_matching` one undo step (none without accepted matches), invalid pattern error, regression test for the regex-cursor prefilter bug, `rfind_before` against a brute-force oracle and across windows, `find_iter_in` against `regex` over ranges (look-around, matches ending past the range, invalid ranges), `replacement_at` against `regex` captures |
| `src/eol.rs` (inline) | detection incl. every tie, `\r\r\n`, leading `\n`, parse/display round-trip, normalization, borrow-when-unchanged, `normalize_owned` reusing the buffer, `normalize` / `normalize_owned` / `push_normalized` against the old double `replace` on 2000 random `\r`/`\n`/multibyte strings |
| `src/document/tests.rs` | EOL round-trip for all endings (every output check also compares `Display` with `write_to`), output across piece boundaries, writer error at every write call (`FailAt`), undo/redo differential over 2000 ops, **differential** history tree (edits, splices, nested groups, undo, redo, earlier, later, goto) against a model tree, with every `last_edits` checked to turn the previous text into the current one, groups as one version (nesting, empty group, undo closing a group), branches and redo following the last visit, time travel on set timestamps, `splice` and `Edit::map`/`map_offset`, one edit per `replace_matching` match, `versions()`, no-op edits, set_eol not an undo step, `from_string` equals `new`, `Document` is `Send + Sync`; `compact_keeps_text_and_history`, `drop_history_keeps_the_subtree` (renumbering, refused drops, moves and `last_edits` between the kept versions, groups closed) |
| `src/lib.rs` doctest | end-to-end usage |
| `src/test_util.rs` | `Rng` (64-bit LCG), `boundary`, `range`, `text`, `ATOMS` (ASCII, `é`, `€`, `ß`, `🦀`, `\n`), `TextExt` (`ins` / `del`: a copy of a `Text` with one edit, for tests that keep the version they started from; the library only has the in-place `insert` / `delete`) |

## Differential tests

`text::tests::differential(seed, steps, cap, delete_pct)` applies the same random edits to `Text` and `String`:
- inserts at 0, at the end, or at random boundaries; deletes of everything, prefixes, suffixes or random ranges;
- deletes are forced above `cap` bytes;
- after **every** step `assert_same` checks content, chunks, length, line count, `line_to_offset`/`line` (all lines while the text is under 512 bytes or every 64 steps, otherwise a sample), `offset_to_line` and `slice` on random offsets, and `tree::check`;
- every 25 steps a snapshot is saved; at the end all snapshots must still match their model (persistence).

Suites: 40 seeds × 400 steps on small texts, 3 × 3000 medium, grow-only 1200, delete-heavy 4000.

**Performance note**: model checks are O(n) per step, so a grow-only run is quadratic. 4000 grow-only steps took 31 s; 1200 keep the whole suite at ~3 s. Increase sizes in `large_text`-style tests (sampled checks) instead of in the differential loop.

### Vimscript against Neovim (rim)

**Screens recorded from Neovim.** What the previews of 'incsearch' and 'inccommand' draw cannot come from `:redir`: `incsearch_previews_search_and_command_lines_as_neovim` and `incsearch_and_inccommand_screens_as_neovim` (`editor/tests.rs`) hold rows recorded from `nvim --headless -u NONE` by a script that feeds each group of keys from a timer (`feedkeys(keys, 'nt')`: no typeahead left, so Neovim draws the preview) and reads the grid with a `<Cmd>call Rec()` mapping-free key (`screenstring()`, `screenattr()`, the attributes told apart by highlighting `Search`, `IncSearch`, `Substitute` with distinct colours first). The test replays each group with `feed_keys` (all of it in the typeahead, as Neovim's timer) and compares `screen()` rows (`{}` `Search`, `{!}` `IncSearch`, `{=}` `Substitute`) and the state left after it. Re-record by hand when the cases change.

`draw` (`editor/screen.rs`) is checked against a small terminal emulator in `editor/tests.rs` (`Term`: the cursor and its relative moves, CR, LF, BS, text with wide chars, `EL`, `ED`, `ECH`, the scroll region, the left and right margins that stay when the mode is turned off like WezTerm's, `S`/`T`/`L`/`M`, the background of each cell): `draw_scrolls_rows_the_terminal_shows_like_the_frame` draws a long sequence of scrolls, edits, undo, folds and window moves with the margins on and off, for several window layouts and options, and after every frame the emulated screen must be the frame's text; `draw_scrolls_one_window_and_the_numbers_apart` and `draw_scrolls_instead_of_writing_the_rows_again` check how many bytes a scroll takes, `draw_writes_only_the_rows_that_changed` that an unchanged frame writes nothing, `deleted_and_inserted_lines_and_folds_scroll_the_rows_below` that a deleted, opened or undone line and a fold scroll the rows below (the emulator checks the screen at every step); `editor/redraw.rs` tests the scroll found from row keys and the combining of edits. `rows_the_frame_says_are_the_same_are_the_same_cells` sends the same frames to two screens, one that builds and compares every row (`Shown::no_skip`) and one that skips the rows the frame says are the terminal's own, and compares their cells after each frame and the emulated screen with the frame; `rows_a_frame_calls_the_same_hold_only_for_the_frame_drawn_before_it` is the case of a frame laid out and not drawn. Three mutations were checked by hand to fail them: no cursor-line exception, no check of the frame the flags are against, no forgetting of the hashes after a frame with a message or menu over the windows. The columns `fill` copies from the screen are not compared again by `draw` (`runs`): the same test counts them (`screen::UNCOMPARED`) and `runs_do_not_compare_the_columns_that_were_copied_but_the_ones_next_to_them` (`editor/screen.rs`) puts a difference next to each end of a copied range; skipping a whole row with a copied run fails the first, a range one column late or early fails the second. `settling_after_each_key_leaves_the_view_that_a_frame_after_each_key_leaves` feeds the same keys and setups to two editors, one that draws a frame after every key and one that calls `Editor::settle` (and draws every 3rd key, or never until a message needs it): after each key their views (top line, `skipcol`, left column, cursor, rows, the `w_valid` flags, `w_botline`, `w_cline_row`, `w_virtcol`) are equal, and after each frame their rows and their emulated screens are (the undo message's age is taken out); it counts the keys settled (over 1 500), and a `settle` that does nothing fails it. `a_big_paste_is_repeated_and_recorded_as_a_small_one_is` pastes the same big text kept as a reference and as keys (`paste_state.ref_min`) and compares the text after `.`, a count, `u`, `@a` and the register, for Insert, Normal, a count, Visual and `cw`, and a recording with two big pastes (the table must keep the first when the second is made). `a_frame_is_needed_where_it_decides_what_the_screen_shows` checks `can_settle` state by state (command line, search, message of three rows, bell, `'statuscolumn'`, clipboard text). The TUI has its own tests (`editor/tui/tests.rs`: the bytes of each function against what Neovim's `tui.c` sends for it, from the built-in xterm entry so that they do not depend on the machine's terminfo; `editor/tui/caps.rs`: the patching of the entries). The escapes are not checked against a real terminal (`tools/pty_check.py` only covers the terminal side of the editor).

`crates/rim/src/editor/script/golden.rs` runs every script of `script/cases/*.vim` through `Editor` and compares what it prints with the output Neovim printed for it (`*.golden`, recorded by `python3 -I tools/vimscript_oracle.py`, which needs `nvim`; `cargo test` does not). `KNOWN` there lists the cases that still differ and only shrinks; `RIM_GOLDEN_SHOW=1` shows every difference. The corpora: `range`, `typed`, `cmd`, `bar`, `let`, `funcs`, `expr`, `args` (every builtin with one wrong-typed argument per position), `mixed` (two together), `triple` (three together), `extreme` (extreme valid values), `double` (two extreme values together) `try`/`try2` (exceptions: catch patterns, finally with pending break/continue/return/finish, errors converted to `Vim(cmd):E...`, `E605`, `abort` functions, `:silent!`) and `edge` (every builtin with wrong-typed arguments, literals, operators, `:let` targets, `:echo*`; written to find differences, all of which are fixed or documented). A case must not depend on rim's option defaults, on the print order of a Dict with several keys, or on a command that ends the oracle's Neovim (`:x`). Nor on the platform: the goldens must hold on macOS and Linux, so a case prints no home directory, user name, `/tmp` path or root's home (substitute `HOMEDIR`, or compare with the expanded name), names no file that differs from another only by case (`'fileignorecase'` and the file system of macOS fold it), sorts no glob result whose order depends on case folding (`[` against letters), runs `sort` only as `LC_ALL=C sort`, prints no error of `/bin/sh` itself (`bash` as `sh` adds `line 1:`), and turns no NaN into a Number (`float2nr()`: C leaves it undefined, x86 and ARM differ). See [../reference/vimscript.md](../reference/vimscript.md).

Cases must give the same output on every machine the goldens may be recorded on (Linux and macOS): no home directory, user name, shell or `PATH` entry in the output (`substitute(.., escape($HOME, '\\.'), 'HOMEDIR', 'g')`, `fnamemodify($HOME, ':t')` as `HOMENAME`, `escape(&shell, ..)` as `DEFSHELL`, `/bin/echo` for a command), no file names that differ only in case (`'fileignorecase'` is on on macOS, as in Neovim), no `strptime()` of an empty format (glibc and the BSD libc differ). To fix one case, edit it and record only that script with `run_case` of `tools/vimscript_oracle.py`, then splice its section into the `.golden`: a whole-corpus run on another machine would put that machine's differences into the other cases.

Writing cases: functions that take a pattern (`split()`, `matchstr()`...) use Rust regex syntax, not Vim's (`'\zs'` fails), so build the expected values from List literals. rim has no `getwinvar()` nor `strtrans()`, and an error message with a control char shows `^G` where Neovim writes the raw byte. Under `feedkeys(..., 'x')` Neovim leaves screen artifacts after `Ctrl-R =` and `q::q`: use `silent call feedkeys` or a unit test in `editor/tests.rs`.

## Conventions

- Panic tests match on the message fragments `out of bounds`, `invalid range`, `char boundary`, `larger than 4 GiB`, `invalid piece split`, `empty chunk`.
- Tests that need several pieces must avoid piece extension: insert at the front (`insert(0, ..)`) or build from separate texts. Appending at the end extends one piece.
- Every test that builds trees goes through `tree::check` (directly or via `assert_tree`/`assert_same`).
- Seeds are fixed: a failure reproduces exactly.

## SIMD paths on other architectures

The development machine is aarch64, so the x86_64 `mask64` (SSE2) is run by cross-compiling the test binary and executing it under emulation (Colima/Docker, QEMU):

```sh
RUSTFLAGS="-C linker=rust-lld -C linker-flavor=ld.lld -C link-self-contained=yes" \
  cargo test -p piece-tree --lib --release --no-run --target x86_64-unknown-linux-musl --target-dir <dir under $HOME>
docker run --rm --platform linux/amd64 -v <dir with the test binary>:/b alpine /b/<test binary>
```

The directory must be under `$HOME` (the VM does not see `/private/tmp`). The emulator reports SSE2 only. On a native x86_64 Linux host the plain `cargo test -p piece-tree` runs the SSE2 `mask64` directly (done on an Intel i5-8365U, W4). An AVX2 `mask64` was tried there and rejected (D16); a future AVX-512 one needs a host with AVX-512BW: the lane test and the differential tests exercise whatever `mask64` is compiled in.

## Differential corpora and threads

`golden.rs` runs the cases of the `fold*` corpora on every core (`run_shard`: thread `k` takes the cases `k, k + n, ...`; each case makes its own `Editor`), which brings the 3600-case `foldts3` to about 30 s. The other corpora run in one thread: their cases share the environment variables (`edge` sets `$VAR`), the working directory (`CWD_CORPORA`) or files of the process, and parallel runs of them were not stable. `tools/vimscript_oracle.py` records the cases on every core too.

## The `splices` corpus

`splices.vim` (600 cases) compares the splices each edit sends to `on_bytes` (`SignOp` carries the byte sizes, `Buffer::apply_sign_op` logs them under `cfg(test)` in `SPLICE_LOG`). A case sets its text up, has a line `"attach`, then edits; the oracle replaces that line with a `lua` call to `nvim_buf_attach` and prints the nine numbers of each callback (start row/col/byte, old row/col/byte, new row/col/byte); rim sources the case in two parts and prints its log. `merge_splices` (golden.rs) first joins the touching deletes inside a line (the autoindent taken away char by char), which a parse cannot tell apart; inserts are compared as they are (a run of chars from the typeahead is one splice, `Editor::held_splice`). Where `Document` trims an edit differently from the splice the command reports (a join, the whole indent `set_indent` replaces, a Visual block delete: same text, other start column), the command sets `Editor::splice_as` (start byte, bytes taken, bytes put) before the edit and `signs_follow` reports that. All 600 cases match.

`RIM_GOLDEN_ONLY=<n>` runs only case `n` of a corpus (to look at one with prints); `RIM_GOLDEN_RUNTIME=<dir>` makes the editor of the golden tests load the grammars installed in `<dir>/grammars` (with their `queries/`) instead of the built-in ones, to tell a difference of the grammar from one of the editor.
