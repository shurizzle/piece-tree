# Benchmarks

Sources: `crates/piece-tree/benches/bench.rs` (`harness = false`, `std::time::Instant`) and `crates/piece-tree/examples/profile.rs` (long loops for the profiler).

```sh
cargo bench -p piece-tree
cargo build --release -p piece-tree --example profile
samply record target/release/examples/profile typing    # typing | backspace | paste | edits | read
```

Build settings: `[profile.release]` and `[profile.bench]` use `lto = "fat"`, `codegen-units = 1`, `debug = "line-tables-only"`. A local, untracked `.cargo/config.toml` adds `-C target-cpu=native`. samply needs `kernel.perf_event_paranoid <= 1`.

## Methodology

- Each scenario runs 7 times (seeds 1..=7) and prints the **minimum** and the median ns/op.
- Read scenarios loop for milliseconds (50 passes over all lines, 1000 windows): single passes of ~0.2 ms swung by ±40%.
- **A/B**: copy the crate to a scratch directory before a change, then alternate `cargo bench` between the two copies 3–4 times and keep each scenario's minimum. A change is kept only if it beats the noise (about ±8% on this machine).
- **Build both sides the same way.** A workspace member and a standalone copy of identical code measured `line()` at 12.6 vs 10.2 ns: code placement changes with paths and crate layout. Compare two standalone copies, never the repo against a copy.

## Scenarios

| Scenario | What it measures | Unit |
|---|---|---|
| `load 50MB` | `Text::from(&str)` on ~50 MB of source-like text (copies) | ns per byte |
| `load 50MB owned` | `Text::from(String)` (takes over the buffer) | ns per byte |
| `Document load 50MB` | `Document::from_string`: line ending detection + owned load | ns per byte |
| `line() random, loaded` | 100 000 random `line(i)` on the loaded text (one piece) | ns per call |
| `typing 10k chars in 1MB` | 10 000 single-char inserts at a moving cursor mid-file, `\n` every 40 | ns per keystroke |
| `line() all, after typing` | every line of the typed text, 50 passes | ns per line |
| `line() 10x50 windows, typed` | 1000 random viewports of 50 lines | ns per line |
| `backspace 10k` | 10 000 single-char deletes over the typed region | ns per delete |
| `offset_to_line random, typed` | 100 000 offsets around the typed region | ns per call |
| `paste mid-piece 1k on 10MB` | 1000 inserts of `"paste\n"` inside existing pieces | ns per insert |
| `random edits 1k+1k on 10MB` | 1000 inserts + 1000 whole-line deletes at random lines | ns per edit |
| `line() all, after edits` | every line after the random edits (~3000 pieces) | ns per line |

## Terminal input of `rim` (`termina` + `calloop` against the loop that crossterm read)

`tools/feel_check.py`: the time from a flood of input to the frame that shows its end, in a pty (40 x 120), `master` at `6a52530` built in a copy against the working tree, both `--release`, min of 5 runs, a file of 200 000 lines, macOS (Apple M1 Pro).

| Case | crossterm loop | `termina` + `calloop` |
|---|---|---|
| `j` x 4000 held | 220 ms | 215 ms |
| `i` and 3000 chars typed | 208 ms | 206 ms |
| paste of 1 MiB (one write; `ESC` and the marker cost 150 ms of it) | 443 ms | 452 ms |
| `:%s/line/LINE/g` with three resizes | 155 ms | 154 ms |

Kept: all four are inside the noise (+-8%). **Found and fixed on the way:** the loop drew a frame for every read (4 KiB) that made no event, which a paste does 256 times: the paste took 510 ms against 440 (alternating, 7 runs each); a read that makes no event (`Input::has_events`) now skips the frame, 470 against 445. **Rejected:** none tried. What is not measured: a held key with `'ttimeoutlen'` pending, and the tty thread (`RIM_INPUT_THREAD=1`), which only runs for `rim -` on macOS.

## `rim` against Neovim, end to end in a pty (2026-12-04)

`python3 -I tools/feel_check.py rim=target/release/rim "nvim=nvim --clean -n"`: the same cases as above plus four more, each binary in its own pty (40 x 120, `TERM=xterm-256color`, no user config), reading the same file of 200 000 lines (12 MB); the time from the first byte sent to the frame that shows the end of the case (a marker command `:echo "DO"."NE"` for the others, the last typed or pasted character for typing and paste), min of 5 runs, `--release`, macOS (Apple M1 Pro), Neovim 0.12.7 (Homebrew), rim at `b4b773e` for the wall times (typing, movement, paste), and at the commit that keeps a big paste as a reference, on top of it, for the CPU per paste. "Before" is rim with one frame and one `write` per event; "after" is rim with `Editor::settle` while input waits and the paste held (`rim.md`, "Frames while input waits").

| Case | rim before | rim after | Neovim |
|---|---|---|---|
| `j` x 4000 held | 189 ms | 18 ms | 461 ms |
| `Ctrl-E` x 2000 | 76 ms | 9 ms | 229 ms |
| `/line 199999` (a match at the end of the file) | 4 ms | 4 ms | 45 ms |
| `G` `gg` x 50 | 26 ms | 1 ms | 36 ms |
| `i` and 3000 chars typed (to the frame with the last one) | 137 ms | 35 ms | 75 ms |
| paste of 1 MiB (one write, to the frame with its last character) | 110 ms | 82 ms | 77 ms |
| `:%s/line/LINE/g` with three resizes | 164 ms | 152 ms | 229 ms |

- **Before**: rim was faster than Neovim where the work is moving and drawing and slower in typing (137 against 81 ms) and paste. Typing made one frame and one `write` for every key: 3000 keys came in 5 reads and rim made 3006 writes (535 KB, 178 bytes each); in-process the 3000 keys cost 104 ms (`Editor::key` 26, `frame` 59, `draw` 19: 35 µs a key), more than the 81 ms Neovim takes in all, which writes to the terminal when it is about to wait for input.
- **Kept, typing and movement**: while input waits, and for no more than 30 ms, the loop calls `Editor::settle` (the layout of the screen and, for the current window, `window_layout`: its size, `update_topline`, `validate_cursor`, `comp_botline`) instead of `frame` and `draw`. Typing is 4 times faster (35 ms, 2 times faster than Neovim; 4 writes), a held key 10 times, a scroll flood 5 times, `G gg` 26 times. The state is the same: after `j` x 4000 the line is 4001, after `Ctrl-E` x 2000 the top line is 2001, after the typing `col('$')` is 3064 (checked in the pty).
- **Kept, the command line and search settle too** (2026-12-04): `Editor::can_settle` no longer asks for Normal, Insert or Visual mode; it says no only while a wildmenu or a list of matches is shown (`wild_draw` keeps `menu_hit` for the mouse). The view after each key is checked by `settling_after_each_key_leaves_the_view_that_a_frame_after_each_key_leaves` with `/`, `?`, `:s///c`, `:set <Tab>` and `Ctrl-R =` keys added to `frame_inputs`. Removing the wildmenu guard does not fail that test (the rows depend on the last state only); it stays for the mouse positions. `feel_check.py`, case `type 3000 on the command line` (`:let g:a = "xxx…"`, 3000 chars): 191 ms before, 10 ms now, Neovim 164 ms.
- **Kept, incsearch waits for the last key** (2026-12-04): rim searched at every key of a typed pattern (1800 keys on 200 000 lines: no end in 25 s). Neovim leaves the search for the last key (`may_do_incsearch_highlighting`: `if (char_avail()) { incsearch_postponed = true; return; }`). `Editor::set_input_waiting` (set by the loop before each event: bytes on the tty or parsed events) and the typeahead make `char_avail`; `line_changed` returns early while the line is still the search line, and `frame` makes the preview when none waits. `feel_check.py`, case `incsearch typed x1800` (`/` + `line 1` x300, 0.3 s, Esc, 0.15 s, `DONE`; the pauses are in both): rim 451 ms, Neovim 453 ms. Test: `incsearch_of_a_pattern_typed_in_a_row_is_made_for_the_last_key` (it fails with the early return removed).
- **Not done**: Neovim's 500 ms limit on the incsearch search (`limitations.md`).

- **Full `feel_check` table** (2026-12-04, Apple M1 Pro, release, 40 x 120 pty, min of 5; `now` is the working tree after `2f81920`, `before` is `0ccdef1`, `nvim --clean -n`). The cases `incsearch, no match`, `:%s`, `:g`, `:%norm`, `x u ^R` and the two incsearch ones have no pause of the harness in their time. `paste 1 MiB` varies with the load of the machine (76-241 ms over the runs of this day); `now` against `before` there is noise, not a change.

| case | now | before | nvim |
|---|---|---|---|
| hold j x4000 | 15 ms | 16 ms | 482 ms |
| scroll ^E x2000 | 9 ms | 9 ms | 238 ms |
| /line 199999 | 2 ms | 4 ms | 46 ms |
| G gg x50 | 1 ms | 1 ms | 37 ms |
| type 3000 chars | 20 ms | 20 ms | 88 ms |
| paste 1 MiB | 241 ms | 199 ms | 361 ms |
| %s + resize | 158 ms | 161 ms | 237 ms |
| type 3000 on the command line | 8 ms | 148 ms | 156 ms |
| incsearch, no match, x1800 | 7 ms | 2743 ms | 94 ms |
| incsearch, /line 19999 | 2 ms | 4 ms | 1 ms |
| :%s/of the/OF THE/g | 160 ms | 165 ms | 251 ms |
| :g/9$/d | 5 ms | 6 ms | 28 ms |
| :%norm Ax | 5464 ms | 5417 ms | 24719 ms |
| x2000 u2000 ^R2000 | 117 ms | 126 ms | 380 ms |
| wrap 2MB line: type 300 at start | 53 ms | 53 ms | 38 ms |
| wrap 2MB line: type 40, one at a time | 14 ms | 14 ms | 143 ms |
| wrap 2MB line: x at start, 40 one by one | 10 ms | 11 ms | 523 ms |
| wrap 2MB line: $ 0 x40 | 25 ms | 26 ms | 1256 ms |
| wrap 50KB x200: x at start x100 | 4 ms | 4 ms | 257 ms |
| wrap 50KB x200: j x150 | 3 ms | 4 ms | 129 ms |
| wrap 50KB x200: ^E x300 | 6 ms | 6 ms | 119 ms |

- **Kept, the rows of a huge line are counted on its head** (2026-12-04): `wrap 2MB line: type 300 at start` was the one case behind Neovim (53 ms against 38). A `sample` of `settle` after each key (a `#[ignore]` bench, 300 `x` at the start of a 2 MB line, 180 µs a key) showed three passes over the line in `Editor::height_to`, from `curs_columns` and `comp_botline`: the copy `Text::line`, the `memcmp` of `Layout::sync` against the cached copy and the copy of its tail (memmove 598, memcmp 330 of ~1100 busy samples). `height_to(n, cap)` needs the first `cap` rows only: from `HEAD_LINE` (256 KB) it lays out a head of `(cap + 1) * width * 4 + 256` bytes (doubled while it has too few rows, the whole line at the worst) when the cached layout does not describe this version of the line. 19 µs a key in the bench, **6 ms against 52** in `feel_check` (Neovim 39); the other long cases did not move (the cache is asked first, so `$ 0 x40` stays at 25 ms). Test: `rows_of_a_long_line_counted_on_its_head_are_those_of_the_whole_line` (whole-line layout against `height_to` with no cached rows for either, the cursor line and two others, caps 0 to `usize::MAX`, tabs, wide chars, combining marks, ZWJ sequences, lines that are one part; it fails when either head branch answers wrong). The "+1 row" that keeps a cut cluster from making the last row has no mutation that fails: it stays as a guard.
- **Rejected, same change**: the head for every line from 8 KB (`LONG_LINE`): `wrap 50KB x200: j x150` 3 -> 5 ms and `^E x300` 5 -> 7, because each call of a frame laid the head out again where the cached layout answered the later ones; `$ 0 x40` 25 -> 141 ms when the head was the whole line and the layout was not kept. A line of 8-256 KB goes the old way. Measuring the length of every line of a frame by two descents of the text (`line_to_offset`, `line_end`) to decide: `:%norm Ax` 5.4 -> 6.2 s; the cursor line and the top line are measured that way (an edited line spans pieces and reading it copies it), the others are read with `Text::line`, free when the line is in one piece. Looking only at the cursor and top line was wrong too: `comp_botline` also asks for the huge line below a window-high cursor line (it is cut to the window, so the next line is probed), 23 instead of 6 ms.
- **Paste, what was wrong with the measure.** The case started its clock before `i` and a 200 ms pause: every paste number above 200 ms in this section's earlier versions (517, 376, 333, 314 ms) had 200 ms of harness in it; the paste itself took ~110 ms for rim. `enter_insert` is the setup now. **The floor** is a C reader in the same pty that only reads and discards 1 MiB: **72 ms (min), 77-84 (median)**, whatever the buffer (4096 or 64 KiB), the wake-up (blocking `read`, `kqueue`, `select`, `poll`) or the writes (4096 bytes or one): the pty gives a reader **at most ~1 KiB a read** (1026 reads for 1 MiB, all between 512 and 1023 bytes), so a larger buffer or a `readv` ring cannot reduce the reads. Neovim takes 72-80 ms (min), 81-94 (median): at the floor. No editor can be much faster than that here.
- **Paste, what rim did over the floor (in order, each step measured against the one before).** (1) `input_waiting` called `poll` with no wait after every event, 435 of ~600 non-idle samples in a `sample` of 8 pastes; `FIONREAD` instead: 110 → 102 ms (median 124 → 108). (2) A frame after every 1 KiB read, because the loop is faster than the writer: no frame while a paste is in progress (`Input::pasting`, up to `MAX_SKIP` 30 ms, and the loop never waits longer than that for input after leaving a frame out: a paste that stops half way is drawn): 108 → 103. (3) `paste_text` for every 1 KiB piece (10 µs each, 1024 pieces): the pieces are held and given in 64 KiB (`PasteHold`): 103 → 90, and the `settle`, `set_mouse` and `set_motion` of each piece are not made: 90 → 89. Rim is **at Neovim's time (77-82 ms against 77-80) and ~8 ms from the floor (68-73)**; the last run of the table puts rim 5 ms behind Neovim, inside the noise between runs of this harness (±8 ms). CPU, from `wait4` of a killed process (paste minus an idle session): rim 16 ms of user time and 18 of system, Neovim 1 and 17: the system time is the same (the reads), the user time is what the editor does with the text.
- **CPU, measured properly.** The first CPU numbers (rim 16 user against Neovim's 1) were a min of 5 runs of a 1 ms clock, minus an idle session that includes loading the 12 MB file: noise. `cpu2.py`-style: 10 pastes in one session, `wait4` of the killed child, idle session subtracted, median of 5 sessions, per paste: **rim 24.1 ms (user 6.4), Neovim 20.7 (user 2.4)**; the system part is the same (18 ms: the reads). A `sample` at 1 ms over 17 pastes put the rest of rim's user time in `paste_text` (2.5 ms: `edit_insert` 0.8, the string copies), `Shared::feed` (1.3: a copy and two UTF-8 passes per 1 KiB read, `Instant::now` per read), the frames (1), and **`paste_keys`: the paste kept for `.` and `q` as one `KeyEvent` per char, 12 MB for 1 MiB, 1.3-2.8 ms to build and as much again to copy when the insert ends**.
- **CPU, kept (each against the one before)**: no copy of the bytes of a read when nothing was held over, one UTF-8 validation per piece (`String::from_utf8_lossy` after `from_utf8` did two), `Instant::now` only when a read has an `ESC`, no `replace` of `\r` when there is none, `paste_keys` with the capacity it needs, and the stored text keeping its capacity: 24.7 → 24.4 ms per paste (user 6.6 → 6.1). **A paste of 1 KiB or more is kept for `.`, `q` and a recording as `[START, REF, id, END]` with its text in a table (`PasteState::refs`), expanded to keys only when `.` or a macro uses it** (`Editor::expand_pastes`; a smaller paste is as before): **21.1 ms per paste (user 4.3)**, Neovim's 20.7 (2.4). Test: `a_big_paste_is_repeated_and_recorded_as_a_small_one_is` runs the same paste with the reference and as keys (`ref_min`) for `i`, `A`, `O`, Normal, a count, `v`, `V`, `cw`, with `.`, a count and `u`, and a recording with two big pastes, and the results are equal; a reference id that is not skipped, a table that drops what is still used (only found by the recording with two pastes), and a missing expansion fail it. The 2 ms of user time left over Neovim are the frames, the status line and `edit_insert`.
- **Rejected / not worth it**: reading more per turn (a drain loop of `FIONREAD` + `read` after the first read) and joining the pieces that wait in the queue: no change (102 against 102 ms), the queue is empty at each turn because rim is faster than the writer; a bigger read buffer or `readv`: the kernel gives ~1 KiB. The wall time cannot go lower than the floor; what is left to take out is ~10 ms of user CPU (frames at the end, `Input::feed`, the loop turn per read).
- Test: `settling_after_each_key_leaves_the_view_that_a_frame_after_each_key_leaves`, `a_frame_is_needed_where_it_decides_what_the_screen_shows` (`can_settle`), `a_paste_given_in_big_pieces_is_the_paste_given_in_the_pieces_it_came_in` (text, cursor, undo, redo and `.` equal for `i`, `A`, `O`, Visual and `:`; a middle piece sent as a first one fails it).
- Not measured: a held key at 30 Hz (nothing waits, so a frame each, as before), and the time to the first frame of a flood (at most one frame later than before). Not compared: start-up (rim waits up to 1 s for the answer to its OSC 11 query, which this pty never gives), memory, and the editing of a file with long lines.
- **Found on the way:** `nvim` has to run with `-n` (a killed run leaves a swap file and the next one waits for an answer to `E325`).

## `rim` against Neovim on long lines with `wrap` (2026-12-04)

`ONLY=long python3 -I tools/feel_check.py rim=target/release/rim "nvim=nvim --clean -n"`: `:set wrap`, two files in the same pty as above (40 x 120): `huge.txt`, 3 lines of 2 MB (6 MB), and `wide.txt`, 200 lines of 50 KB (10 MB); min of 5 runs, release, M1 Pro, Neovim 0.12.7. "One at a time" sends a key, waits for the screen to answer it and sends the next (what typing is); the other cases send all the keys in one write.

| Case | rim before | rim after | Neovim |
|---|---|---|---|
| type 300 chars at the start of a 2 MB line (one write) | 2323 ms | 56 ms | 39 ms |
| type 40 chars at the start of a 2 MB line, **one at a time** | | 16 ms | 142 ms |
| `x` at the start of a 2 MB line, 40 times, **one at a time** | | 12 ms | 510 ms |
| `$` `0` x 40 on a 2 MB line | 60 ms | 26 ms | 1236 ms |
| `x` at the start of a 50 KB line + `j`, 100 times (200 lines) | 24 ms | 4 ms | 250 ms |
| `j` x 150 through 50 KB lines | 6 ms | 4 ms | 125 ms |
| `Ctrl-E` x 300 through 50 KB lines | 10 ms | 6 ms | 119 ms |

- **Where Neovim is slow, and where it is not.** A flood of typed keys is not slow in Neovim: it does not draw while keys wait, so 300 keys at the start of the line are one redraw (39 ms, 1 KB written); the first version of this case, which looked like a rim win, measured nothing. What is slow is each key drawn on its own: **3.5 ms a key to type, 13 ms a key for `x`**, and moving along the line (`$`, `0`: 31 ms a key). rim does those in 0.4, 0.3 and 0.7 ms, 9 to 40 times faster.
- **Before this change rim was 60 times slower than Neovim in the flood** (2323 against 39 ms: 7.7 ms a key). A `sample` and an in-process loop (`Editor::key` 343 µs, `settle` 150 µs a key) found four scans of the whole line at every key, none needed: `changed_common` measured the length of the top line (`linetabsize`) whatever `top_sub` was, though `reset` uses it only when the top line is cut (`needs_len`); `Editor::edit` copied the line to find the column of the edit (`col_of` over 2 MB) and again for each `before.line(l).len()` (`line_end` is O(log n)); `vcols_at` copied it for the cursor cell and `spans` found the end of its ASCII run. Now the start of the line is read (`render::edit_col`, `Editor::line_head`: the clusters that hold the column and four more, doubled when a cluster is long). `Editor::key` 343 → 10 µs; one flood 2323 → 56 ms.
- **What is left over Neovim in the flood (56 against 39 ms)**: `settle` still costs ~175 µs a key, a copy of the line in `Layout::sync` / `Text::line` (a line that spans pieces is copied whole: limitations.md, "Long lines are read with `slice`"). Neovim does none of it while keys wait.
- Tests: `the_cursor_cells_of_a_long_line_are_those_of_its_whole_text` (`vcols_at` and `line_head` against the whole line for tabs, wide chars, combining marks, emoji, lines of clusters of 61 bytes; `edit_col` against `col_of`), checked by hand to fail with a head without its margin and an edit column without the char after it.

## `rim` after the port of Neovim's text layout (2026-12-14)

`python3 -I tools/feel_check.py before=<copy>/rim now=target/release/rim "nvim=nvim --clean -n"`: "before" is `dcf0121` (before `d8b73ef` and `f74201f`) built in a worktree, "now" the working tree on `f74201f`, both `--release`, min of 7 runs, M1 Pro, load average ~3, Neovim 0.13.0 (Homebrew). `HEAD` is `f74201f` without the changes below (min of 9, load 3-10).

| case | before | `HEAD` | now | nvim |
|---|---|---|---|---|
| hold j x4000 | 17 ms | 33 ms | 25 ms | 264 ms |
| scroll ^E x2000 | 9 ms | 12 ms | 10 ms | 126 ms |
| :%norm Ax | 5473 ms | 6159 ms | 5248 ms | over 25 s |
| x2000 u2000 ^R2000 | 125 ms | 165 ms | 151 ms | 59 ms |

The other cases did not move (inside ±8%). Neovim 0.13 is much faster than 0.12.7 above in `type 3000 chars` (3 ms against 88) and `x2000 u2000 ^R2000` (59 against 380): rim is now behind it there.

- **Found** (`sample` of rim in the pty with the case in a loop, callees per iteration against `before`): `window_layout` clears `VALID_CROW` before `comp_botline`, so `settle` counts the rows of every line of the window from the top line at each key (as `win_update` does), where it counted from the cursor row; `settle` went from 0.6 to 12 samples an iteration of `j` x4000, all of it in `Editor::height_to` of short lines (`Rows::new`, `Rows::height_to`, `Layouts::cached`, `wrap_w_any`).
- **Kept**: `Editor::height_to` answers one row for a line that is not the cursor or top line, has no inline virtual text, is printable ASCII and is shorter than the first row (not as long: the `eol` of 'list' takes a cell), without laying it out. `hold j` 33 → 25 ms, `^E` 12 → 10, `:%norm Ax` 6.2 → 5.2 s. `arabic_shape_row` looks for the lead bytes `0xD8`/`0xD9` (`memchr2`, exactly U+0600..=U+067F) instead of decoding every char of every row of each frame: part of `x u ^R` 165 → 151 ms. Test: `rows_of_a_short_ascii_line_are_those_of_its_layout` (lines of 0-90 chars at width 40, a Tab, a control char, with `list`, `eol`, 'showbreak', 'breakindent', `cpoptions` `n` with a number column and `nowrap`; it fails with `<=` for `<`).
- **Left after this step**: `hold j` 8 ms over `before`: ~36 ns a line for the checks of `height_to` (`Layouts::cached`, `wrap_w_any`, `inline_of`), times 40 lines a key. `x u ^R` 26 ms over: each `u` and `^R` makes a frame (its message), so the status line is built 4000 times an iteration, 8.6 → 14 µs a build.
- **Second step** (A/B against `33b09e6` built in a worktree, min of 7, load ~3; `prev` is `33b09e6`):

| case | before | prev | now |
|---|---|---|---|
| hold j x4000 | 18 ms | 24 ms | 21 ms |
| scroll ^E x2000 | 9 ms | 11 ms | 8 ms |
| :%norm Ax | 5307 ms | 5198 ms | 4967 ms |
| x2000 u2000 ^R2000 | 125 ms | 150 ms | 132 ms |

- **Kept, second step**: (1) the short-line test of `height_to` comes first, for a line that is not the cursor or the top line and that no slot of `Layouts` holds (`Layouts::holds`): it reads the line and answers before `wrap_w`, `tabs()` and the look in the cache (the first row is `win.text_w` wide; a line some slot holds still asks the cache first, so an edited huge line is not copied); `j` 24 → 22 ms, `:%norm` 5.2 → 4.9 s. (2) `options::long` looks the name up in a map made once (`LazyLock<HashMap>`) instead of scanning the 169 entries of `NAMES`: the default 'statusline' asks it for every `&opt` at every build, `eval_stl_expr` had doubled (7.6 → 18 samples an iteration) as options were added. (3) `graphemes::transstr` for the pieces of a status line: printable ASCII copied as it is, no `String` per char. (4) The two `highlight::Ui` of a frame (the color plane shown and the other) are kept in `Editor::ui_cache` while the highlight `generation` and `Env` stay. (2)-(4) together: `x u ^R` 150 → 132 ms. Tests: `the_long_name_of_an_option_is_the_one_of_the_first_entry_that_has_it` (the map against the scan for every name, the aliases and unknown names).
- **Left**: `hold j` ~3 ms over `before`: the cursor and the top line, which change at each key of a held `j` at the bottom of the window, go through `Layouts::cached`/`sync` and are laid out (kept out of the short-line test: their length is measured without reading them, an edited huge line spans pieces). `x u ^R` ~7 ms over: the other color plane of the status line (`stl_spans_of` made again in full, its text dropped) and the count from the top line in `window_rows_once`.
- **Fixed on the way** (debug builds panicked, release was wrong in silence): `redraw::style_words` added 2 to `Style::group()`, which is `u64::MAX` for the styles that carry two highlights (`Dual`, `Virt`, `VisualOver`, `DecorUnder`, `DecorVisual`, `DecorOver`): in release they all hashed as `CurrentNumber`, so a row whose only change was such a style could be taken for the one the terminal had. They hash their kind, both highlights (with `blend`, which the words left out) and what they are over now; `rows_hash_alike_only_when_their_spans_are_alike` has them. And `in_left_text` in `window_rows_once` (`render.rs`) subtracted the heads of the rows in between past zero: the wrap made the test false in release, which the corpora say is right (true fails `virtinline`); `checked_sub` says so without the wrap. The 10 corpora that panicked in debug (`conceal`, `conceallines`, `display`, `extmark`, `linebreak`, `rightleft`, `showbreak`, `tsconceal`, `virtinline`, `virttext`) pass.

## `rim` against Neovim 0.13 (2026-12-14)

`RUNS=9 python3 -I tools/feel_check.py rim=target/release/rim "nvim=nvim --clean -n"`, working tree on `33b09e6`, M1 Pro, Neovim 0.13.0 (Homebrew; much faster than 0.12.7 above at typing and undo). Before this section Neovim was ahead in five cases; the "before" column is `33b09e6` (min of 21 runs for the short ones, `tools/feel_check.py` rounds to the ms).

| case | before | now | nvim |
|---|---|---|---|
| hold j x4000 | 22 ms | 11 ms | 264 ms |
| scroll ^E x2000 | 8 ms | 4 ms | 123 ms |
| type 3000 chars | 23 ms (12.6 min of 21) | 3 ms (2.69) | 3 ms (2.83) |
| type 3000 on the command line | 7 ms | 1 ms | 5 ms |
| incsearch, no match, x1800 | 6 ms | 1 ms | 3 ms |
| incsearch, /line 19999 | 2 ms (1.84) | 0 ms | 1 ms (1.05) |
| x2000 u2000 ^R2000 | 135 ms | 45 ms | 55 ms |
| :%norm Ax | 5062 ms | 4099 ms | 24869 ms |
| paste 1 MiB | 76 ms | 106 ms | 152 ms |

The other cases (and the long lines with `wrap`) are where they were or better; `paste 1 MiB` moves with the load of the machine (76-241 ms over a day, earlier in this file), Neovim's moved the same way in this run.

- **Kept, each measured against the step before (min of 7-21 runs)**:
  - `keep_msg` no longer needs a frame: `settle` forgets it as `update_screen` does. Each `u` and `^R` gives a message, so each one drew a frame: `x u ^R` 135 → 53 ms.
  - Clusters of ASCII without a CR are a byte each: `graphemes::count`, `byte_of` and `locate` answer in one vectorized pass (`ascii_clusters`) where `spans` laid the run out; `cell_range_inl` answers a cell a byte for printable ASCII up to the char after the column (`printable_ascii`, 32 bytes at a time with no early exit). `type 3000` 19 → 13 ms.
  - The size of the terminal is read after a SIGWINCH or a stop, not at each turn of the loop (an `ioctl` a key): ~1 ms of 13.
  - On the command line `settle` returns when nothing it reads changed (`cmd_settled`: `getcmdline` lays nothing out at a key; later the options count, `opt_tick`, and the window count were added to what it compares): `type 3000 on the command line` 7 → 1 ms, incsearch 6 → 3.
  - In Insert mode `settle` is `insert_check` (`update_topline`, `validate_cursor`) while the screen and the window are those of the last layout and the cursor line ends above the last row: 12 → 8.7 ms. `common_prefix` finds the first byte that differs eight at a time (`Layouts::sync` of the cursor line): 8.7 → 5.7.
  - The ASCII start of the cursor line is kept across the edits of typing (`ascii_head`, followed in `map_marks`): `offset_of`, `pos_of`, `vcols_at` and the rows of the cursor line answer without reading it (a line in several pieces was copied by each): 5.1 → 2.7 ms (Neovim 2.8). Its first measure of a line is vectorized (`head_lens`): byte by byte it took `wrap 50KB x200: j x150` from 3 to 10 ms and `^E x300` from 6 to 16.
  - `Text::find_iter_in` searches a pattern with a longest match (`maximum_len` of its syntax, `regex-syntax`) only up to `range.end` plus that length, exactly (no match that starts in the range ends past it), and a pattern with none to the end as before: the highlight of `/line 19999` read the 12 MB to their end at each frame (0.5 ms). (A first version stopped 1 MiB past the range and made matches whole with an anchored search: it could miss a long match, replaced.) Then (same day) a pattern with no longest match reads about the range too: one whose matches cannot hold a `\n` up to the end of the line of `range.end`; one that goes over lines first to that line end, then with no end from the range's start when a match was found there (it stops by it), else an anchored search at each start of the range for 1 ms and the search with no end after. `find_iter_in` on 40 lines in the middle of 12 MB, release, against the single search with no end: `zz.*qq` 221 µs → 0.3, `\s+x` 12.7 ms → 0.14, `\s+\S*zzz` 12.5 ms → 0.15, `zz\s*qq` 227 → 130 µs, `(?s)zz.*qq` 222 → 155, `q\n+z` 227 → 129; `[\s\S]*?zzz` 12.2 → 24.7 ms (an anchored search reads to the end once, then the search with no end: kept, at most about twice; an anchored search for each start with no time limit took minutes, rejected). Then (same day) the highlights have Neovim's `'redrawtime'` (`find_iter_in_until`, `hl_deadline`): such a pattern stops at 2 s as in Neovim, which turns 'hlsearch' off; the feel_check cases with search did not move (incsearch no match 1.01 ms, `/line 19999` 0.30, `:%s` 173, Neovim 2.83, 1.02, 238). Spans that end inside the text found a bug of regex-cursor (`get_chunk_end` underflows: `vendor/regex-cursor/PATCHES.md`). The cross-library tables were run again on macOS (`comparison-tables.md`; the harness has no `find_iter_in` case, every row moved inside the noise); `comparison-tables-linux.md` was not re-run.
  - The screen is drawn before a search for 'incsearch' (`ui_flush` in Neovim's `may_do_incsearch_highlighting`): a pattern with no match took 5-9 ms to show its last char, the time of the search over the whole text; Neovim shows it first and searches after. `/Q` 5.4 → 0.35 ms (Neovim 0.7).
- **Done after** (same day): `insert_check`'s `mincol` scroll is ported (`insert_check_view`): the layout that the Insert settle made for a cursor line at the last row is gone; the view between frames is Neovim's with keys waiting, the frame makes it the drawn one. `window_shape` adds the width of the columns before the text to what the Insert settle compares (a version that laid the screen out at each key to compare the window's rectangle cost typing 14%, rejected). `type 3000` 2.90 ms against 2.81 for `d3a6d33` (noise) and Neovim's 3.17. Kept as ports with no case that fails without them: `update_topline` in `insert_check_view` (`validate_cursor` calls it too) and the size of a Tab in the `mincol` test.
- Tests: `keys_typed_in_insert_mode_and_settled_leave_the_screen_a_frame_after_each_key_leaves`, `the_start_of_the_cursor_line_kept_across_edits_is_what_the_line_has`, `offsets_and_columns_read_in_place_are_those_of_the_line_read_whole`, `cursor_cells_of_ascii_text_are_those_of_its_clusters`, `ascii_text_is_cut_into_clusters_as_unicode_segmentation_cuts_it`, `printable_ascii_is_a_space_to_a_tilde_in_every_place`, `the_common_prefix_is_where_the_first_byte_differs`, and in the library `find_iter_in_matches_regex_in_a_range` and `a_span_that_ends_inside_a_piece_reads_no_chunk_past_it`. Each guard was checked by a mutation that fails one of them (the `+1`/`+2` of the ASCII prefixes, the CR and the newline, each branch of `ascii_head_follow`, the `eol` cell, the last-row check, the bound of `find_iter_in` without the longest match).

## Regex search (`search.rs`)

Load average ~2, minimum of 7 runs. "regex+copy" is `regex::Regex` on `Text::to_string()`, copy included: what a caller would do without the cursor.

| Scenario | `Text` (cursor) | regex+copy | |
|---|---|---|---|
| `find_iter` literal `value_12345`, 10 MB (1 piece) | 87 µs/MB | 219 µs/MB | 2.5x faster |
| same, after 2000 random edits (~3000 pieces) | 109 µs/MB | 423 µs/MB | 3.9x faster |
| `find_iter` `\bvalue_\d+5\b`, 10 MB | 1.11 ms/MB | 0.89 ms/MB | 1.24x slower |
| same, after edits | 1.10 ms/MB | 1.29 ms/MB | 1.17x faster |
| `replace_all` `compute\((\d+)` → literal, ~170k matches | 0.52 µs/match | — | |
| same → `calc($1` | 1.31 µs/match | — | |

**Rejected**: disabling auto prefilters (the first workaround for the regex-cursor bug). `\bvalue_\d+5\b` took 49 ms/MB (45x slower) and the literal search 0.47 ms/MB (5.4x slower). Replaced by the vendored fix (decisions D14).

**Kept, no regression**: `replace_all` delegating to `replace_matching(re, rep, |_| true)` (the filter for editor substitutes). A/B against a standalone copy of the previous version, both built in `bench`, 3 alternating runs each, min of 7: literal 355/428/433 ns/match before vs 403/395/406 after, `$1` 1206/1181/1217 vs 1127/1247/1198. Differences are inside the run-to-run noise (±15%).

## Comparison with other implementations

Same scenarios run over four libraries in one binary, same profile (fat LTO, `codegen-units = 1`), same allocator, on an Apple M1 Pro (load average 8-18, results repeat within ~3% for the same binary; one binary per corpus; the 3-run spreads are under "Noise of the cross-library harness"). Harness: a separate repository ([`piece-tree-bench`](https://github.com/shurizzle/piece-tree-bench), not part of this workspace; published under GPL-3.0-or-later because it vendors Zed's GPL `rope`, see its `LICENSE`, `NOTICE.md` and `README.md`; `tools/run.sh` and `tools/tables.py` regenerate [comparison-tables.md](comparison-tables.md)). Libraries: piece-tree (this tree), ropey 1.6.1, ropey 2.0.0-beta.1, and Zed's `Rope` on top of its `sum_tree` (commit `77228009dd267dcf8ab9a20eef5802b2a8ea4afa`, tests and tracing stripped). Last full run: after the SIMD newline scan (D16), the batch API (D17) and the `#[inline(never)]` fix, system allocator.

How each scenario is measured:
- Every library works with byte offsets. ropey 1.x indexes by char, so it pays `byte_to_char` on every edit, as an editor working in bytes would.
- "`line()`" is the sum of the lengths of the chunks the library hands out for the line (no text copy). SumTree needs two point-to-offset descents for it, the others one.
- "typing, clone per key" keeps every intermediate version alive (clone before each key), the cost of an undo history.
- "batch 1k edits": about 1000 sorted line inserts and deletes in offsets of the original text. piece-tree applies them with `Text::apply_edits`, Zed in one cursor pass (its `Buffer::edit` pattern), ropey one at a time from the last edit to the first.
- Corpora: synthetic source-like lines; Rust sources read once from `~/.cargo/registry/src` (about 64 MB, wrapped when shorter than the 50 MB load needs); CJK-heavy lines (3-byte chars).
- Values are ns per operation, minimum of 7 runs; load rows are ns per byte and printed with one decimal, so "0.1 = 0.1" hides differences (the load A/B below has the real numbers). A tie is within 5%. The cross-library check (same text after every edit scenario) is `ok` on all three corpora.

**Synthetic source-like text**

| Scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | Best |
|---|---:|---:|---:|---:|---|
| load 50MB from &str (per byte) | **0.1** | 0.3 | 0.2 | 0.3 | piece-tree (2.00x) |
| load 50MB from String (per byte) | **0.1** | 0.4 | 0.2 | 0.3 | piece-tree (2.00x) |
| line() random, loaded | **31** | 487 | 697 | 657 | piece-tree (15.67x) |
| typing 10k chars in 1MB | 61 | 142 | **47** | 11 478 | ropey 2 beta (1.29x) |
| typing 10k, clone per key | **61** | 751 | 518 | 15 296 | piece-tree (8.43x) |
| line() all, after typing | **5.5** | 197 | 223 | 166 | piece-tree (30.27x) |
| line() 10x50 windows, typed | **5.6** | 205 | 242 | 190 | piece-tree (33.96x) |
| backspace 10k | **51** | 180 | 74 | 12 527 | piece-tree (1.46x) |
| offset_to_line random, typed | **12** | 110 | 65 | 42 | piece-tree (3.41x) |
| paste mid-piece 1k on 10MB | 745 | 1 002 | **702** | 18 975 | ropey 2 beta (1.06x) |
| random edits 1k+1k on 10MB | **673** | 880 | 720 | 17 079 | piece-tree (1.07x) |
| line() all, after edits | **18** | 207 | 248 | 192 | piece-tree (10.58x) |
| batch 1k edits, one pass, 10MB | **93** | 653 | 535 | 5 628 | piece-tree (5.78x) |

**Rust sources from the cargo registry**

| Scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | Best |
|---|---:|---:|---:|---:|---|
| load 50MB from &str (per byte) | **0.1** | 0.3 | 0.2 | 0.3 | piece-tree (2.00x) |
| load 50MB from String (per byte) | **0.1** | 0.3 | **0.1** | 0.4 | piece-tree = ropey 2 beta (tie) |
| line() random, loaded | **29** | 440 | 677 | 640 | piece-tree (15.38x) |
| typing 10k chars in 1MB | 59 | 132 | **51** | 10 248 | ropey 2 beta (1.16x) |
| typing 10k, clone per key | **60** | 706 | 510 | 13 782 | piece-tree (8.51x) |
| line() all, after typing | **5.4** | 181 | 222 | 168 | piece-tree (31.13x) |
| line() 10x50 windows, typed | **5.6** | 188 | 239 | 194 | piece-tree (33.50x) |
| backspace 10k | **51** | 188 | 83 | 11 132 | piece-tree (1.63x) |
| offset_to_line random, typed | **12** | 101 | 64 | 46 | piece-tree (3.75x) |
| paste mid-piece 1k on 10MB | **657** | 997 | **680** | 18 493 | piece-tree = ropey 2 beta (tie) |
| random edits 1k+1k on 10MB | 640 | 836 | **573** | 17 332 | ropey 2 beta (1.12x) |
| line() all, after edits | **17** | 192 | 240 | 174 | piece-tree (10.35x) |
| batch 1k edits, one pass, 10MB | **98** | 660 | 478 | 5 874 | piece-tree (4.87x) |

**CJK-heavy text**

| Scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree (Zed rope) | Best |
|---|---:|---:|---:|---:|---|
| load 50MB from &str (per byte) | **0.1** | 0.3 | 0.2 | 0.3 | piece-tree (2.00x) |
| load 50MB from String (per byte) | **0.1** | 0.3 | **0.1** | 0.3 | piece-tree = ropey 2 beta (tie) |
| line() random, loaded | **27** | 464 | 692 | 647 | piece-tree (16.92x) |
| typing 10k chars in 1MB | 61 | 133 | **46** | 10 595 | ropey 2 beta (1.31x) |
| typing 10k, clone per key | **57** | 629 | 489 | 14 270 | piece-tree (8.63x) |
| line() all, after typing | **5.7** | 202 | 231 | 181 | piece-tree (31.72x) |
| line() 10x50 windows, typed | **5.9** | 207 | 249 | 202 | piece-tree (34.31x) |
| backspace 10k | **52** | 181 | 80 | 11 589 | piece-tree (1.52x) |
| offset_to_line random, typed | **12** | 104 | 67 | 44 | piece-tree (3.68x) |
| paste mid-piece 1k on 10MB | **664** | 998 | 716 | 18 772 | piece-tree (1.08x) |
| random edits 1k+1k on 10MB | **640** | 919 | 698 | 17 862 | piece-tree (1.09x) |
| line() all, after edits | **20** | 216 | 242 | 212 | piece-tree (10.56x) |
| batch 1k edits, one pass, 10MB | **89** | 689 | 427 | 6 117 | piece-tree (4.78x) |

Wins or ties over the 39 rows (13 scenarios x 3 corpora): piece-tree 34, ropey 2 beta 8, ropey 1.x 0, SumTree 0.

Where piece-tree does not win: typing (ropey 2 beta 1.16-1.31x faster: it mutates in place, piece-tree copies a path per key), paste on the synthetic text (1.06x) and random edits on the Rust sources (1.12x). SumTree edits cost 5.6-19 us each in every scenario, also in one cursor pass: its profile (macOS `sample`) shows real work in `Cursor::slice`, `append` and memmove, not a vendoring mistake. With mimalloc as the global allocator of the whole harness the picture changes (see "Allocator" below).

## Results, round 2 (profile-driven)

Fair A/B, both sides standalone copies, minimum of 4 alternating runs, load average ~2. "Before" is the state at the end of round 1.

| Scenario | Before | After | Speedup |
|---|---|---|---|
| load 50MB owned | 1.0 ns/B (copy) | 0.3 ns/B | 3.3x |
| Document load 50MB | 1.6 ns/B | 0.5 ns/B | 3.2x |
| typing | 420 ns | 222 ns | 1.9x |
| backspace | 456 ns | 136 ns | 3.4x |
| paste mid-piece | 1912 ns | 1093 ns | 1.75x |
| random edits | 2395 ns | 1113 ns | 2.15x |
| reads (`line`, `offset_to_line`, load by copy) | — | — | unchanged within noise |

### Per step (each against the previous step)

| Step | typing | backspace | paste | edits | Kept |
|---|---|---|---|---|---|
| 1. Path-copy insert/extend/delete instead of split + join | 1.61x | 3.15x | 1.46x | 2.05x | yes |
| 2. `triomphe::Arc` (no weak count) for nodes and chunks | 1.25x | 1.21x | 1.18x | 1.21x | yes |
| 3. Owned load (`From<String>`), `memchr2` line ending detection | — | — | — | — | yes (load 3.3x, Document load 3.4x) |
| 4. mimalloc as global allocator (bench, rim) | 0.99x | 1.08x | 0.98x | 0.96x | **no** at the time; measured again later: 0.71-0.80x, see "Allocator" below (D18) |
| 5. Lock-free chunk reservation (`AtomicU64`), boundary checks folded into piece asserts | 1.17x | 1.15x | 1.07x | 1.14x | yes |
| `#[inline]` on the read path | reads ±5%, no consistent sign | | | | **no** |
| Contiguous single allocation for `Chunk::exact(&str)` | reads unchanged | | | | **no** |

### Profiles (samply, `typing`)

| Before round 2 | Share | After round 2 | Share |
|---|---|---|---|
| `tree::expose` | 34% | `Arc<Node>::drop_slow` | 25% |
| `Arc<Node>::drop_slow` | 15% | `tree::extend_at` | 24% |
| `tree::node` | 11% | `tree::node` | 11% |
| `free` | 8% | `Chunk::try_append` | 11% |
| `Text::insert` | 7% | `Text::insert` | 9% |
| `malloc` | 4% | `malloc` + `free` | 5% |

- Total samples for the same work halved (900 → 449).
- `drop_slow` is the benchmark freeing the previous version after every keystroke. In `rim` old versions stay in the undo stack, so that cost does not occur per keystroke.
- Allocation was ~5% of the profile then, which is why mimalloc and a node pool did not look worth it. Later profiles show ~55% on paste and random edits (see "Allocator" below, D18).

## Results, round 1

Machine load average ~2, minimum of two back-to-back runs.
- **Baseline**: one `Buffer` per insert, `Piece` without `nl_first`, `line()` in 3 descents, per-byte newline scan.
- **Final**: `nl_first`, single-descent `line()`, memchr newline scan, append-only chunks with piece extension.

| Scenario | Baseline | Final | Speedup |
|---|---|---|---|
| load 50MB | 1.0 ns/B | 0.9 ns/B | 1.1x |
| `line()` random, loaded | 280 ns | 65 ns | 4.3x |
| typing | 1330 ns | 449 ns | 3.0x |
| pieces after typing | 10 002 | 8 | — |
| `line()` all, after typing | 217 ns | 10.7 ns | 20x |
| `line()` windows, typed | 181 ns | 11.2 ns | 16x |
| random edits | 2626 ns | 2256 ns | 1.2x |
| `line()` all, after edits | 161 ns | 23 ns | 7x |

Where the round 1 gains come from:
- **`nl_first`** makes `nth_newline` O(1) and limits `lf_before` to the piece's own newlines.
- **Single-descent `line()`** answers lines inside one piece with one walk and a borrowed slice.
- **Piece extension** keeps a typing session in one piece per chunk.
- **Exact chunks** scan large inserts once with memchr.

## Undo tree and edit log (`document.rs`)

New scenario `Document typing 10k chars in 1MB`: the typing loop through `Document::insert`, one version per key (the worst case: editors group a whole insert session into one version). Six alternating runs, min of 7 each, standalone copies built the same way, load average ~5:

| Variant | min ns/key over 6 runs |
|---|---|
| before (two `Vec<Text>` stacks) | 243 261 270 273 274 293 |
| undo tree + flat edit log + timestamp (kept) | 298 301 306 309 362 364 |
| same without the timestamp (diagnostic only) | 220 236 262 275 309 655 |

**Kept**: the tree with timestamps, ~+15% per ungrouped key. The difference is all `Instant::now()` (measured alone: ~22 ns); the tree and the log cost nothing measurable. Time travel (`earlier_time`) needs the stamp.

**Rejected**: a `Vec<Edit>` per version (first version): one allocation per key, ~+30%. Replaced by the flat log.

## Char metrics cache (tried and removed, D15)

A/B against a standalone copy of `fa02467` (before the undo tree, char metrics and search work), both built the same way, `cargo bench -p piece-tree`, min of 7 runs, ns/op. The corpus has a `✓` on every line.

**Attempt: `chars` cached in every `Piece` and `Node`, plus a char index (chars before every N bytes) in sealed chunks. Rejected.**

| Scenario | v1 (1 KiB blocks) | v4 (best: `Node` 64 B, 256-byte blocks) |
|---|---|---|
| load 50MB (per byte) | +100% | +100% |
| paste mid-piece 1k on 10MB | +37% | +12% |
| random edits 1k+1k on 10MB | +65% | +20% |
| replace_all literal (per match) | +126% | +32% |
| backspace 10k | +431% | +5% |

- v1 → v2: an all-ASCII piece (`chars == len`) skips the scan in `chars_before` (backspace +431% → +11%).
- v3: `Node` back to 64 bytes (`height` in `Piece`'s padding, `u32` totals, which limited a text to 4 Gi lines and chars).
- v4: blocks 1024 → 256 bytes (index 1.6% of the text).
- Same bench on an ASCII-only corpus (the shortcut applies): paste +17%, random edits +23%, `replace_all` +8%/+5%, load +100%. So the scan explained most of `replace_all` and the index pass all of the load cost, but a floor of +17..23% on edits remained.
- samply profile of `edits` (1787 → 2088 samples, +17%): `Piece::chars_before` 0 → 159 (53% of the increase), `tree::node` 57 → 131 (25%: totals, `height`, overflow check, `Piece` 24 → 32 bytes), the rest unresolved addresses.

**Result of removing it** (char conversions scan, no cache; `chunk.rs`/`tree.rs` back to their `fa02467` form):

| Scenario | `fa02467` | now | |
|---|---|---|---|
| load 50MB (per byte), owned, Document | 0.2 / 0.2 / 0.3 | 0.2 / 0.2 / 0.3 | +0% |
| typing 10k chars in 1MB | 65.5 | 65.7 | +0% |
| backspace 10k | 56.3 | 54.3 | -4% |
| paste mid-piece 1k on 10MB | 752.1 | 627.0 | -17% |
| random edits 1k+1k on 10MB | 778.4 | 613.4 | -21% |
| replace_all literal / $1 (per match) | 168.9 / 578.9 | 157.4 / 571.2 | -7% / -1% |
| line()/offset_to_line/find_iter scenarios | | | -27% to +3% |

The gains over `fa02467` (paste, edits, `line() random`) are within what code placement alone moves in this setup (see Methodology); the point is that no scenario is slower. What is lost: column conversions are O(line length) and global char conversions O(n).

## SIMD newline index (`newlines.rs`, D16)

A/B, both sides the same example (`Text::from(String)` of 50 MB, min of 7 loads per run), built against a standalone copy of the tree before the change and against the working tree after it, 5 alternating runs each, aarch64 (Apple M1 Pro), min over the runs. "exp avg N": line lengths exponentially distributed with mean N, like real text.

| Corpus | before (ns/B) | after (ns/B) | speedup |
|---|---|---|---|
| Rust sources (a newline every ~34 B) | 0.385 | 0.106 | 3.6x |
| synthetic (59 B) | 0.180 | 0.101 | 1.8x |
| CJK (89 B) | 0.112 | 0.064 | 1.75x |
| exp avg 100 | 0.223 | 0.123 | 1.8x |
| exp avg 200 | 0.127 | 0.084 | 1.5x |
| exp avg 400 | 0.079 | 0.060 | 1.3x |
| exp avg 1000 | 0.050 | 0.042 | 1.19x |
| exp avg 5000 | 0.035 | 0.034 | 1.03x |
| one line, no newline | 0.033 | 0.034 | 0.97x (noise: 0.034-0.036 over the runs) |

Edits are unchanged (harness, synthetic: typing 69, backspace 57, paste 661, random edits 653 ns, as before within noise).

Prototype, newline offsets only (ns/B, 32 MB texts, same output asserted against `memchr`), exponentially distributed lines unless noted:

| Mean line | `memchr_iter` + `collect` (before) | `memchr` portable code | NEON 64 B mask, no skip | SWAR 64 B mask, no skip | NEON + empty-block skip (kept) | SWAR + skip (kept) |
|---|---|---|---|---|---|---|
| 16 B | 0.825 | 1.039 | 0.065 | 0.139 | 0.093 | 0.162 |
| 34 B (Rust sources) | 0.373 | 0.426 | 0.061 | 0.139 | 0.074 | 0.135 |
| 64 B | 0.287 | 0.290 | 0.059 | 0.136 | 0.102 | 0.166 |
| 128 B | 0.172 | 0.167 | 0.061 | 0.134 | 0.096 | 0.153 |
| 256 B | 0.093 | 0.105 | 0.061 | 0.134 | 0.057 | 0.100 |
| 512 B | 0.054 | 0.078 | 0.061 | 0.139 | 0.038 | 0.076 |
| 1000 B | 0.035 | 0.063 | 0.059 | 0.139 | 0.028 | 0.061 |
| one line | 0.017 | 0.046 | 0.060 | 0.135 | 0.017 | 0.042 |

(The "no skip" columns are fixed cost per block; the skip columns are the whole function, `Vec` growth included. Without the skip the mask scan loses to `memchr` on long lines, which is why the first design needed a heuristic.) Other prototype results: `memchr_iter().count()` 0.024 ns/B; preallocating the `Vec` (exact count or `len / 32`) 0.388/0.355 against 0.368, **no** gain; 16-byte NEON mask with a `while mask != 0` loop 0.232 against 0.067, **no**.

**Rejected: choosing the scan by sampled mean line length.** Built and tested first (mask below a threshold, `memchr_iter` above). Calibrated on lines of equal length it gave thresholds of ~160 B (NEON) and ~32-64 B (SWAR); with exponentially distributed lengths the crossovers are ~450 B and ~190 B, because equal lengths make the per-hit iterators' branches predictable. Dropped when the early-out version proved never slower than `memchr_iter` at any length. **Lesson**: calibrate on line-length distributions of real text, not on equal-length lines.

**`Chunk::try_append` (add chunk, W8a).** It kept `memchr_iter` (12 ns per newline) because the SIMD flatten writes junk slots past the real ones, which would land in another writer's reservation. Now it uses `newlines::positions_callback`, a scan that calls back once per hit, and writes each offset straight into its reserved slot (guarded by `k < lf`): no temporary buffer, no junk, no size threshold. Scratch program `examples/paste.rs` of the harness (`Text::insert` of N bytes with exponential line lengths of the given mean at random offsets of a 10 MB text, ns per paste, min of 6 alternating rounds), HEAD against the new code:

| paste | mean 8 | mean 20 | mean 60 | mean 400 |
|---|---|---|---|---|
| 256 B | 1047 -> 961 | 938 -> 945 | 908 -> 938 | 890 -> 919 |
| 1 KiB | 1484 -> 898 (0.61x) | 1055 -> 835 (0.79x) | 837 -> 816 | 750 -> 792 |
| 4 KiB | 4471 -> 1581 (0.35x) | 2814 -> 1229 (0.44x) | 1389 -> 921 (0.66x) | 874 -> 845 |
| 64 KiB | 67057 -> 19583 (0.29x) | 44868 -> 15435 (0.34x) | 20921 -> 11919 (0.57x) | 7525 -> 5995 (0.80x) |

Rows of 256 B and sparse text move by +-6% in both directions (code placement, same as the other rows without newline work). Hot paths of the A/B (`edits` example, 12 alternating rounds, min / median): paste 594 / 601 -> 609 / 615, random edits 603 / 619 -> 621 / 643, typing 60.9 -> 60.2, backspace 52.1 -> 51.4, `line()` 4.0 -> 4.0: +2-3%, inside the noise of two binaries.

Rejected in W8a: (1) **temporary buffer + copy** (`positions` into a `Vec`, then copy with the base added): needs a size threshold because the allocation costs +5-8% at 256 B (kept at 1024 B, `SIMD_SCAN_MIN`); at 64 KiB it is faster than the callback (mean 20: 10.0 against 15.4 us) but slower at 1-4 KiB (1.04-1.22x of the callback), and the threshold is a heuristic. (2) **`positions` built on the callback** (so that one scan serves both): Rust sources 0.103 -> 0.171 ns/B (+66%), exponential line lengths of mean 100 +9%, equal-length lines (synthetic) 0.098 -> 0.063 and CJK 0.064 -> 0.042 (the loop over set bits predicts well there): `flatten`'s 8 unconditional writes are what keeps irregular text fast (module doc of `newlines.rs`), so `positions` keeps it. The callback pays that misprediction once per block, which is why it loses to the buffer only on big, dense pastes (64 KiB with a line every 20 bytes).

Both scans share one block loop (`blocks_by`, the sink gets `(mask, base)`): `positions` passes `push_block` (`flatten`), `positions_callback` a loop per hit. A/B of that refactor against the version with two block loops, 5 alternating rounds, min: load 0.102-0.034 ns/B on every density row, 1.00x (Rust sources 0.99x); paste 0.94-1.00x (noise).

**Char counting and `char_to_offset` (W8c).** Scratch program `examples/chars2.rs` of the harness (50 MB text of one loaded chunk, ns per byte, min of 4 alternating runs x 9 reps; "edited" = the same text after 1000 inserts, ~1000 pieces of 50 KB). Reference points: `chars().count()` on a `&str` 0.040 (the old `char_count`), `str_indices::chars::count` 0.017 (2.4x; the SIMD counter does pay, a first reading that it was not needed was wrong).

| | HEAD (before) | now |
|---|---|---|
| `char_count` (and `offset_to_char`) | 0.040 | 0.017 |
| `char_to_offset`, last char: ASCII / mixed / CJK | 0.081 / 0.082 / 0.082 | 0.017 / 0.022 / 0.034 |
| `char_to_offset`, middle char (per total byte) | 0.060 / 0.061 / 0.061 | 0.008 / 0.011 / 0.017 |
| `char_to_offset`, last char, edited text | 0.043 / 0.043 / 0.042 | 0.032 / 0.032 / 0.031 |

`char_to_offset` was the one that mattered: it counted the whole chunk (`c.chars().count()`) to decide whether the target was in it and then walked chars through the target chunk (0.72 / 0.85 / 1.02 ns/B before the first W8c step). It now asks `str_indices::chars::to_byte_idx(chunk, left)` first: a result below `chunk.len()` is the answer (one SIMD scan up to the target); `chunk.len()` means the char is not in the chunk (or is the one just past it), so the chunk is skipped by `chars::count`. Counting, skipping and the lookup all use `str_indices` (`count_chars`, `to_byte_idx` in `text.rs`; plain std under Miri, which does not implement the NEON intrinsic `vaddlvq_u8` it needs). The per-line functions (`line_char_len`, `line_col_to_offset`, `offset_to_line_col`) use `count_chars` too: on strings of 4-40 B the two counters are within ~1-1.4 ns of each other (noise), from 100 B up `str_indices` takes 0.7x, 0.3x from 400 B (scratch `chars3.rs`).

**Rejected / reworked in W8c**, ns/B on the last char (ASCII / mixed / CJK), same program:
1. First W8c step: skip the chunk in blocks of `CHAR_SKIP_BLOCK` (4096 B) counted with `chars().count()`, walking chars only in the last block, but after counting the whole chunk (a second scan): 0.081 / 0.083 / 0.083, 9-12x better than the 0.72-1.02 before but 2x the cost of one count. Block sizes of 1 KiB to 256 KiB gave the same time, which hid the cause (the leading full count) at first.
2. Same loop in one pass (no leading count): 0.042 / 0.043 / 0.043.
3. One-pass block loop with `str_indices` (`count` per 4096 B block, `to_byte_idx` in the target block): 0.017 / 0.018 / 0.017, the best everywhere (middle 0.009, edited 0.018); 256 B blocks 0.021-0.047, 1-64 KiB 0.017-0.025. **Not kept**: it needs a constant and a loop for a gain of 0-0.017 ns/B (at most ~1 ms per call on 50 MB, only on CJK and on texts of many pieces) over the 5-line version below.
4. `count` of each chunk, then `to_byte_idx` in the target chunk: 0.033 / 0.039 / 0.052 (two scans of the target chunk, and `to_byte_idx` is slower than `count`, 3x on CJK).
5. **Kept**: `to_byte_idx` first, `count` only for chunks that do not hold the char: 0.017 / 0.022 / 0.034 (CJK is 2x the block loop because `to_byte_idx` scans slower than `count` there), edited text 0.032 against 0.018 (each skipped piece is scanned by `to_byte_idx` and then counted). Edited text with ~1000 pieces of 50 KB gains nothing over HEAD from the first W8c steps (0.043 in every variant); a text with a few huge pieces keeps the full gain.

## Batch edits (`Text::apply_edits`, D17)

Scratch program, 10 MB synthetic text, min over 15 reps of a whole batch and 3 runs, ns per edit. "One by one": `delete` + `insert` from the last edit to the first; `apply_edits`: the batch API. Edits are line inserts and line deletes at random lines ("scattered") or inside a 200-line window ("clustered"). Single piece: the freshly loaded text; fragmented: 4437 pieces after 3000 random edits.

| Shape | edits | one by one | `apply_edits` | speedup |
|---|---|---|---|---|
| single piece, scattered | 1 | 291 | 333 | 0.87x |
| | 2 | 188 | 229 | 0.82x |
| | 4 | 219 | 146 | 1.50x |
| | 8 | 224 | 120 | 1.87x |
| | 16 | 253 | 109 | 2.32x |
| | 32 | 271 | 96 | 2.82x |
| | 128 | 372 | 93 | 4.00x |
| | 997 | 417 | 92 | 4.53x |
| | 4925 | 448 | 87 | 5.15x |
| fragmented, scattered | 1-32 | 411-500 | 419-500 | 0.96-1.00x |
| | 128 | 469 | 514 | 0.91x |
| | 997 | 512 | 302 | 1.70x |
| | 4925 | 548 | 145 | 3.78x |
| single piece, clustered | 4 / 15 / 51 | 198 / 233 / 251 | 125 / 106 / 83 | 1.58x / 2.20x / 3.02x |
| fragmented, clustered | 4 / 6 / 8 / 12 / 15 / 51 | 427 / 417 / 417 / 424 / 439 / 419 | 438 / 340 / 302 / 243 / 208 / 114 | 0.97x / 1.23x / 1.38x / 1.74x / 2.11x / 3.68x |

Below 3 edits it is the sparse path plus the fixed cost of validating, normalizing and storing the replacements (~40 ns per edit at 1-2 edits): use `insert`/`delete` there. The 0.91x row is the bounded count walk of D17 (1280 pieces visited, ~7 ns each); it is the worst band (the 128-edit row is 525 -> 514 against the version before the clustered path: no change).

**Clustered batches (W2).** The 4437-piece rows "fragmented, clustered" took the sparse path and gained nothing (1.0x). Now, when the batch is sparse and has at least `CLUSTER_MIN_EDITS` (6) edits, `Text::rebuilt_cluster` rebuilds only the span from the first to the last edit (`rebuilt` over `[lo, hi)`), and joins it with the untouched left and right parts obtained by `split`. A/B against a standalone copy of the previous version, same example built the same way, 8 alternating rounds, min, ns per edit (`apply_edits`, previous -> new): 6 edits 424 -> 340 (1.25x), 8 edits 427 -> 302 (1.4x), 12 edits 434 -> 243 (1.8x), 15 edits 442 -> 208 (2.1x), 51 edits 428 -> 114 (3.8x); 4 edits 438 -> 438 (below the minimum, same path). Single piece and scattered rows unchanged (0.96-1.04x; rows that never reach the new code move by up to 8% between builds: code placement). Hot paths, same A/B, 12 alternating rounds, min / median: paste 637 / 662 -> 605 / 619, random edits 651 / 682 -> 618 / 633, typing 60.9 -> 60.9, backspace 52.2 -> 52.2, `line()` 4.0 -> 4.0 (no regression).

**Rejected / reworked in W2** (each step measured against the previous version of the same A/B):
1. The span rebuild tried on every sparse batch with only a piece limit, cloning pieces: scattered batches on the fragmented text became +40-60% slower (417-438 -> 547-703 ns at 4-128 edits), because a failed attempt clones up to `edits * 10` pieces (an atomic increment each) for nothing, much more than the ~7 ns per piece of a count.
2. Adding the O(1) density estimate (`span * min_pieces <= budget * len`) removed it except at 128 edits (+27%).
3. Adding a count walk that clones nothing (`tree::has_at_most_in`) before the rebuild brought that to +10% (574 against 521), and left 4 clustered edits at +10% (469 against 427): there the attempt succeeds, but two splits and two `join2` cost about four path copies, so the span rebuild only breaks even.
4. Kept: a minimum of 6 edits for the clustered path (break-even between 4 and 6; 4 edits +12%, 6 edits -20%) and an O(1) rejection of spans over half of the text (they would hold about the pieces `rebuild_wins` has just rejected). Both slowdowns are gone (4 clustered edits 1.00x, 128 scattered edits 0.98x).

## Noise of the cross-library harness (3 runs per cell)

The same harness binary run 3 times per corpus (synthetic, Rust sources, CJK), alternating the system-allocator and the mimalloc build, on the M1 Pro with a quiet machine (load ~2). Spread = (max / min - 1) over the 3 runs of one cell, on the per-run minimum. Reads, loads and typing: 1-10% for piece-tree, 1-9% for the others. Edit rows are noisier: paste 2-9%, random edits 2-11% for piece-tree, up to 52% (ropey 1.x), 27% (ropey 2 beta, CJK) and 12% (SumTree); "typing, clone per key" up to 20% (mimalloc). What the repeats establish (min of the 3 minima, ns/op, piece-tree against the best other):

| Row | system allocator (synthetic / Rust / CJK) | mimalloc (synthetic / Rust / CJK) |
|---|---|---|
| typing 10k in 1 MB | 59.3 / 59.2 / 59.2 against ropey 2 beta 47.0 / 50.9 / 45.7: **ropey 2 ahead by 1.16-1.30x**, established (spreads <= 8%) | 50.7 / 50.7 / 50.5 against 48.2 / 50.8 / 45.2: tie on Rust, ropey 2 ahead by 1.05x and 1.12x (within the spreads of 3-7%) |
| paste mid-piece 1k | 660 / 661 / 631 against 663 / 648 / 666: tie | 442 / 451 / 436 against 587 / 600 / 568: **piece-tree ahead by 1.3x**, established |
| random edits 1k+1k | 631 / 643 / 615 against 578 / 570 / 572: ropey 2 ahead by 1.07-1.13x, at the edge of the spreads (4-27%) | 424 / 431 / 417 against 585 / 561 / 559: **piece-tree ahead by 1.3x**, established |
| backspace | 51 / 51 / 51 against 74 / 83 / 77 | 39 / 40 / 39 against 74 / 83 / 77 |

So the typing gap against ropey 2 beta is real with the system allocator and mostly closes with mimalloc (D18); the paste and random-edit differences with the system allocator are not established (ropey 2 is at most 13% ahead on random edits, a tie on paste), and with mimalloc piece-tree is clearly ahead. The full tables of the earlier single runs stay valid.

## Rerun after the clustered batches, the add-chunk scan and `char_to_offset` (W2, W8a, W8c)

The cross-library harness again, 3 runs per corpus and allocator (the same procedure as the noise section above), against those 3-run minima. Reads, `line()`, `offset_to_line`, load and the batch row: 0.95-1.04x, unchanged. The edit rows (typing, backspace, paste, random edits) came out 0-5% slower with the system allocator and up to +10% on the CJK corpus (paste 631 -> 694, random edits 615 -> 676), with mimalloc 0-5%. The ranking does not change: ropey 2 beta stays ahead on typing with the system allocator (1.18-1.37x) and on random edits (1.10-1.18x), piece-tree stays ahead with mimalloc on paste (1.22-1.26x) and random edits (1.26-1.34x), and by 1.4-34x everywhere else.

Is the drift real? Two binaries built from different code differ 5-10% by placement alone, and another process was building during that run, so it was checked with the A/B that controls both: the `edits` example of the harness, 15 alternating rounds of three standalone builds (HEAD, the current code, and the current code with the newline scan of `try_append` moved into an `#[inline(never)]` method), min / median in ns:

| | HEAD | current | `#[inline(never)]` scan |
|---|---|---|---|
| paste | 621.8 / 649.8 | 620.7 / 674.2 | 631.2 / 682.6 |
| random edits | 639.2 / 660.9 | 645.1 / 664.1 | 634.4 / 682.0 |
| typing | 62.1 / 62.3 | 60.8 / 61.8 | 57.6 / 60.0 |
| backspace | 53.1 / 53.3 | 53.2 / 53.4 | 53.1 / 53.9 |
| `line()` | 4.1 / 4.2 | 4.1 / 4.2 | 4.0 / 4.1 |

The current code is within 1% of HEAD on every row on the minima (the medians of paste are 4% higher, 650 -> 674, with a spread between rounds of the same size), so no regression is established: a small real cost of 1-4% on paste cannot be excluded, the harness drift being mostly placement and load. **Rejected: `#[inline(never)]` on the scan.** It does not move the edit rows (paste and random edits within 2%, typing 57.6 against 60.8 is a single-binary placement effect that the medians do not confirm), and the paste rows with newlines are 1-6% slower (256 B - 64 KiB, 1.00-1.06x of the inlined version): the scan is cheap enough that the call costs more than the code growth. The same attribute fixed the batch code (round 5, above) because that code is large; this one is not.

## Typing in place (`Text::insert_mut`, D19)

The full tables of the last cross-library run (every row, four libraries, both allocators, three corpora) are in [comparison-tables.md](comparison-tables.md).

Goal: bring typing (59 ns with the system allocator, 50 with mimalloc) to ropey 2 beta's 47 ns.

**Profile first** (macOS `sample`, system allocator, a typing loop of the harness, 4303 samples): `_xzm_free_tc` 908, `_xzm_malloc_tc` 763, `malloc_zone_malloc` 473, `free` 260 and the two stubs 124: **59% allocator**. Then `tree::extend_at` 510 (12%), `tree::node` 472 (11%), the `Arc<Node>` drop 281 (6.5%), `Text::insert` 180 (4%, `normalize` and `count_lf` inlined), `Chunk::try_append` 172 (4%), `memmove` 53. So the two micro-optimizations of the plan (a scalar short-string path in `Text::insert`, a cheaper `try_append`) had at most ~8% to give, and were **not built**. The cost is the path copy: 2-3 nodes allocated and as many freed per key.

**Estimate** (the W1 prototype, `piece-tree-bench/w1proto`, AVL copied from `tree.rs`): on the harness tree (3 pieces) the typing path copy is 21 ns and growing the piece in place when the path is unshared is 2 ns (3000 pieces: 250 -> 20 ns, 30000: 307 -> 27 ns; mimalloc 21 -> 2, 204 -> 20, 254 -> 27).

**Implemented**: `Text::insert_mut` (in place when every node of the path has one owner, otherwise `insert`), `Document::insert` uses it inside an open group. Scratch program `examples/typing_mut.rs` of the harness (10k keys into a 1 MB text, `Text` value cloned from the loaded one, min of 80 reps, ns per key, 3 runs identical to 0.1-0.3):

| | system | mimalloc |
|---|---|---|
| `Text::insert` (path copy) | 60.9-62.2 | 51.4-51.5 |
| `Text::insert_mut` | 13.2 | 13.1 |
| `Document::insert`, no group (a version per key; the 1 MB setup is inside the timing of both `Document` rows) | 105 | 96 |
| `Document::insert`, in a group | 28 | 29 |

Cross-library harness (3 runs per corpus and allocator, the typing row now uses `insert_mut` for piece-tree through `Buffer::type_key`; the "clone per key" row keeps `insert`), piece-tree before -> after against the best other library of the same run:

| Corpus / allocator | typing before -> after | best other | lead after |
|---|---|---|---|
| synthetic / system | 62.2 -> 12.8 | ropey 2 beta 51.6 | 4.0x |
| synthetic / mimalloc | 52.5 -> 12.6 | ropey 2 beta 47.1 | 3.7x |
| Rust / system | 61.0 -> 12.8 | ropey 2 beta 58.5 | 4.6x |
| Rust / mimalloc | 50.9 -> 13.0 | ropey 2 beta 52.4 | 4.0x |
| CJK / system | 61.3 -> 13.1 | ropey 2 beta 51.7 | 3.9x |
| CJK / mimalloc | 51.1 -> 13.0 | ropey 2 beta 45.5 | 3.5x |

Before this change ropey 2 beta led typing by 1.18-1.37x with the system allocator (rerun above) and by 1.03-1.12x with mimalloc. The other rows did not move beyond the noise of two binaries (backspace 0.97-1.02x, paste 0.92-1.02x, random edits 0.95-1.02x, `line()` 0.93-0.98x, "clone per key" 0.96-1.12x: that row uses `insert`, whose code did not change, and its 3-run spread was 2-20% before). A/B against a standalone copy of HEAD, `edits` example, 15 alternating rounds, min / median: paste 599 / 647 -> 598 / 630, random edits 620 / 664 -> 618 / 642, typing through `insert` 60.4 / 60.5 -> 60.4 / 60.5, backspace 52.2 -> 51.5, `line()` 3.9 -> 3.9: no regression, `insert` is untouched.

Not helped by design: a version per key. `Document` without a group, and the "clone per key" scenario, keep the old version alive, so the path is copied (the new code only adds a refused `Arc::get_mut` at the root, inside the noise).

## Insert and delete in place (D20)

Implemented after the estimate below: `Text::insert_mut` for every insert, `Text::delete_mut`, `Document::insert` / `delete` / `splice` inside a group. A/B against a standalone copy of HEAD built the same way (HEAD = the typing change of D19), harness examples `edits` (persistent API, in both) and `edits_mut` (the in-place API, new code only; same scenarios), alternating runs, min / median in ns per operation:

| Row | system: HEAD | system: persistent API now | system: in place | mimalloc: HEAD | mimalloc: in place |
|---|---|---|---|---|---|
| paste 1k on 10 MB | 610.7 / 653.4 | 621.4 / 640.0 | **330.0 / 347.4** (-46%) | 455.2 / 461.2 | **315.5 / 328.1** (-31%) |
| random edits 1k+1k | 611.0 / 639.4 | 611.2 / 643.2 | **315.5 / 343.0** (-48%) | 436.4 / 440.5 | **304.2 / 314.4** (-30%) |
| typing 10k | 60.4 / 60.5 | 60.5 / 61.4 | 13.4 / 13.8 | 49.5 / 49.5 | 13.4 / 13.8 |
| backspace 10k | 51.6 / 52.3 | 52.2 / 52.4 | **19.5 / 20.1** (-62%) | 38.6 / 39.8 | **19.7 / 20.1** (-49%) |
| `line()` | 3.9 / 4.0 | 3.9 / 3.9 | 3.8 / 3.8 | 3.9 / 3.9 | 3.8 / 3.8 |

15 rounds with the system allocator, 12 with mimalloc. The persistent API (`insert`, `delete`) did not move: `Text::insert` and `delete` are untouched. Cross-library (`tools/run.sh`, 3 runs per corpus and allocator; the harness adapter now calls `insert_mut` / `delete_mut` for piece-tree, and `Text::insert` for the "clone per key" row, where every version is kept), piece-tree before -> after, and the lead over the best other library after (all in `comparison-tables.md`):

| Row | synthetic sys | Rust sys | CJK sys | synthetic mimalloc | Rust mimalloc | CJK mimalloc |
|---|---|---|---|---|---|---|
| paste mid-piece 1k | 687 -> 341 (ropey 2 beta 678, 1.99x) | 634 -> 357 (667, 1.87x) | 659 -> 322 (659, 2.05x) | 449 -> 326 (597, 1.83x) | 467 -> 324 (561, 1.73x) | 454 -> 309 (567, 1.84x) |
| random edits 1k+1k | 644 -> 329 (606, 1.84x) | 674 -> 323 (574, 1.78x) | 642 -> 308 (588, 1.91x) | 430 -> 304 (595, 1.96x) | 447 -> 301 (596, 1.98x) | 437 -> 294 (574, 1.95x) |
| backspace 10k | 53.0 -> 19.9 (76, 3.83x) | 53.7 -> 20.3 (87, 4.29x) | 54.4 -> 19.9 (79, 3.95x) | 39.4 -> 20.1 (74, 3.68x) | 40.7 -> 19.9 (85, 4.28x) | 39.6 -> 19.9 (77, 3.87x) |
| typing 10k (D19) | 12.8 -> 14.0 (48, 3.46x) | 12.8 -> 13.6 (52, 3.83x) | 13.1 -> 13.6 (45, 3.32x) | 12.6 -> 13.9 (48, 3.44x) | 13.0 -> 13.5 (51, 3.77x) | 13.0 -> 13.5 (45, 3.35x) |
| typing, clone per key | 67.5 -> 68.1 | 66.4 -> 61.7 | 65.9 -> 64.3 | 50.9 -> 50.9 | 48.7 -> 49.0 | 57.6 -> 55.1 |

Reads and the batch row did not move (`line()` 0.96-1.06x, batch 1k 0.98-1.03x). Typing is 4-10% slower in the harness than in the previous run (12.8 -> 14.0) while the isolated A/B above shows 13.4 for both versions: code placement of two different binaries.

The estimate below projected paste ~385 / ~275 ns and random edits ~330 / ~275 ns (system / mimalloc), backspace -25%: the system allocator did better than projected (330 and 316), mimalloc about 13% worse (316 and 304), backspace much better (it never allocates: a suffix trim only shrinks a piece).

## One edit API: `insert` / `delete` in place (D21)

`Text::delete` (the former `delete_mut`) now handles ranges that span pieces or equal one inside `tree::delete_mut`, without the persistent fallback. A/B against a standalone copy of HEAD (before D21) built the same way, harness examples `edits_mut` (in-place API, no version kept) and `edits_shared` (every version kept: `kept.push(t.clone())` then the in-place call, and the persistent API with the old version pushed; 500 deletes of 20 lines after 200 pastes for `wide-delete`), alternating runs, min ns per operation, 15 rounds (final code; the table is the last run):

| Row | system: HEAD | system: now | mimalloc: HEAD | mimalloc: now |
|---|---|---|---|---|
| `wide-delete`, clone + in place | 759.1 | 700.2 (-7.8%) | 603.8 | 574.0 (-4.9%) |
| paste, clone + in place | 677.6 | 648.3 (-4.3%) | 537.1 | 509.2 (-5.2%) |
| edits, clone + in place | 678.3 | 654.2 (-3.6%) | 526.7 | 511.4 (-2.9%) |
| typing, clone + in place (10k keys, every version kept) | 77.5 | 78.3 (+1.0%) | 66.3 | 61.3 (-7.5%) |
| paste, no version kept | 339.6 | 340.9 (+0.4%) | 328.5 | 327.3 (-0.4%) |
| random edits, no version kept | 326.0 | 326.7 (+0.2%) | 305.1 | 303.3 (-0.6%) |
| backspace, no version kept | 19.9 | 19.4 (-2.5%) | 19.9 | 19.3 (-3.0%) |
| typing, no version kept | 12.4 | 12.8 (+3.2%) | 12.4 | 12.8 (+3.2%) |
| `line()` | 3.8 | 3.7 | 3.9 | 3.7 |

Kept: clone + in place on shared nodes is faster than HEAD's own in place call (3-8%: the path of a delete that spans pieces is no longer cloned and then redone, and the typing fallback no longer normalizes twice). Against HEAD's **persistent** API, which D21 removes (every version kept, min of 12 rounds, system / mimalloc): paste 683.3 -> 646.5 / 549.3 -> 509.2 (-5.4% / -7.3%), edits 650.5 -> 652.0 / 520.1 -> 510.8 (+0.2% / -1.8%), `wide-delete` 718.0 -> 700.2 / 595.3 -> 569.7 (-2.5% / -4.3%), **typing 76.2 -> 78.0 / 58.1 -> 61.3 (+2.4% / +5.5%)**: a version per key costs the `clone()`, the refused `get_mut` at the root and the copying `extend_at`, 1.8-3.2 ns per key on top of the 60-80 ns. That row is the price of one API; not recovered.

Rejected: a `fix_mut` that checked `abs_diff > 2` for `join` and then called `rebalance_mut`, which reads the heights again. Backspace went from 19.9 to 20.6 ns (+3.5%, 20 alternating rounds, 19.9-20.9 against 20.5-21.5, both allocators): the extra read costs on every level of a 20 ns operation. Kept: one `match` on the height difference (0 or 1: nothing; 2: `rebalance_mut`; more: `join`), `#[inline(always)]`: 19.4 ns, 20 rounds.

Typing without a kept version is 0.4 ns (3.2%) slower, in both allocators. The typing path (`tree::extend_in_place`) is unchanged; what changed in `Text::insert` is the arm for a shared path, which used the persistent `insert_small` and now is `extend_shared`. Tried to get it back: the arm out of line (`#[inline(never)]`, 12.8), the same with `#[cold]` (12.8), `insert_small` restored as it was (12.6, 15 rounds): none returns to 12.4, so it is taken as code placement of two binaries (the same size as the placement effects recorded above, 4-10%). Not fixed, left on record.

Cross-library run (`tools/run.sh`, 3 runs per corpus and allocator, Apple M1 Pro; the harness adapter now calls `insert` / `delete`, and "clone per key" is `clone()` + `insert`), synthetic corpus, piece-tree before -> after, with the best other library of the same run: typing 12.3 -> 13.1 (system; ropey 2 beta 47.3 -> 49.0, 3.74x ahead), 12.8 -> 13.0 (mimalloc); clone per key 63.3 -> 68.3 (+8%; ropey 2 beta 501 -> 476) and 50.1 -> 46.6 (-7%) mimalloc; backspace 19.5 -> 19.9 and 19.5 -> 19.6; paste 331 -> 352 (system) and 324 -> 330 (mimalloc); random edits 309 -> 318. The three other libraries also moved +2-5% between the two runs (the machine, not the code), so read the "lead" column (system): paste 1.99x -> 2.01x, random edits 1.86x -> 1.91x, typing 3.85x -> 3.74x, backspace 3.80x -> 3.84x, clone per key 7.92x -> 6.96x. The Linux x86_64 table (`comparison-tables-linux.md`) was **not re-run**.

## Pieces reshaped in place (D22)

A/B against a standalone copy of HEAD (`ba08bd9`), both built in `bench`, 3 alternating runs of `cargo bench`, minimum of the 3 mins (ns per op, Apple M1 Pro, system allocator, the machine was not idle: the same binary spread 342-429 on paste). Two rows are new in `bench.rs`: `offset_to_line random, loaded` and `delete across pieces 1k, edited`.

| Scenario | HEAD | D22 | |
|---|---|---|---|
| backspace 10k | 19.4 | 17.1 | -11.9% (17.1 in all 3 runs) |
| paste mid-piece 1k on 10MB | 363.0 | 347.6 | -4.2% (noise) |
| random edits 1k+1k on 10MB | 331.9 | 316.6 | -4.6% (noise) |
| delete across pieces 1k, edited | 471.4 / 488.7 | 454.1 | -4..-7% (two HEAD runs) |
| typing, `offset_to_line`, `line()`, `chunks_in`, `lines_in`, batches | | | within 1-2% |

`compact edited` read +17% in the first A/B and -20% when repeated: noise of that row (it is mostly allocation), not the change. Wall time of the `profile` example (8 alternating rounds, min): paste -0.9%, edits -1.6%.

Cross-library run after the change (`tools/run.sh`, 3 runs per corpus and allocator, Apple M1 Pro, `comparison-tables.md` regenerated), synthetic corpus, system allocator, piece-tree before -> after (best of 3, previous run -> this one): backspace 19.9 -> 16.8, paste 352 -> 337, random edits 318 -> 314, typing 13.1 -> 12.7, `offset_to_line` typed 12.6 -> 12.2. The other libraries moved -3..-5% between the two runs (the machine), so only backspace is a gain beyond it; paste and edits are within the noise. The Linux x86_64 tables (`comparison-tables-linux.md`) were **not** re-run.

**Kept**: `Piece::trim`, `Piece::split_off` (one clone per split, none per trim), the `0` / `len` exits of `lf_before`, `store` returning the add chunk only when new. Backspace is the only row clearly above the noise; the others go the same way.

**Rejected**: `Node` at 56 bytes (`height` in the top 8 bits of a `u64` with `lf`), so that the node and its `Arc` header are exactly 64 bytes instead of 72 (the 80-byte class of the allocators). Tests passed, `tree::check` asserted the size. Alternating A/B: paste 374.5 vs 342.0 (+9.5%) and edits 355.5 vs 313.8 (+13%) in the cache-friendly min, but the HEAD runs alone spread 342-429; the wall-time loop of the `profile` example (8 alternating rounds) gave paste +1.7% and edits +2.8% against HEAD (step before: -0.9% / -1.6%), reads unchanged. No row improved, so the shifts and masks are not paid back by the smaller allocation on this machine; not kept. Might change on a machine with a 64-byte-class allocator (mimalloc): untried.

**Rejected, second batch of D22**:
- Totals by delta (`edit_child`: read the child's height, `len` and `lf` before and after the recursion, adjust the node's totals, and only if the child's height changed run `update` and the rebalancing, so the sibling is not read on most levels of `insert_mut` / `delete_mut`). Tests passed. Alternating wall time of the `profile` example (10 rounds, min), against HEAD: paste +10.8%, random edits +10.3% (step 1 alone: +0.3% / -0.1%). The extra reads and the closure around the recursion cost more than the sibling reads they avoid: the tree of ~3000 pieces is in cache, so the sibling is not a miss. Not kept.
- Reusing the allocation of a uniquely owned node in `expose` / `node` (`split`, `join`, `join2`): **built as a prototype and rejected**. A thread-local pool of 64 emptied nodes (`ArrayVec`, a cloned dummy `Piece` left in each hollow node; `expose` pushes, `node` pops), 196 tests passing, 3 alternating `cargo bench` runs against HEAD with the system allocator (where it has the most to win): delete across pieces 409 -> 401 ns (-2%, runs 518 / 467 / 401), paste 334.5 -> 334.6, random edits 301.8 -> 305.0. Nothing beats the noise, so the pool is not kept. Before building it the upper bound was estimated as follows: The upper bound is the allocator share of the row it could help (delete across pieces, one row): `wide-delete` of the harness runs 718 ns with the system allocator and 595 with mimalloc (rim's allocator), so malloc and free are at most ~17% of it with the allocator rim uses, and a safe version needs a dummy `Piece` in the hollow node (clone and drop of a shared `Arc`, which takes back part of that). Below the noise of the row; written down so it is not estimated again.

### Short inserts and the reservation order (D22, third batch)

Alternating `cargo bench` (3-4 rounds, min), standalone copies, system allocator, against the tree after the first batch of D22:

| Variant | typing | `Document` typing | paste | random edits | Kept |
|---|---|---|---|---|---|
| `Chunk::try_append`: byte loop for newline offsets when the text has at most 16 bytes (`SHORT_SCAN`) | 12.7 -> 12.4 (-2.4%) | 111.0 -> 110.5 | 343.1 -> 329.2 (-4.0%) | 320.4 -> 302.6 (-5.6%) | **yes** |
| `Text::insert`: one scalar pass for `\r` and the `\n` count on texts of at most 16 bytes, instead of the two `memchr` calls | 12.7 / 12.9 -> 13.0 / 13.9 | +0.7% | 347.7 -> 347.8 | 314.4 -> 317.0 | no |
| `try_update(Relaxed, Relaxed)` instead of `AcqRel` / `Acquire` on the reservation of `Chunk::fill` | 12.7 -> 12.7 | 109.7 -> 107.9 | 339.7 -> 337.4 | 312.2 -> 307.9 | no |

Cross-library run after this batch (`tools/run.sh`, 3 runs per corpus and allocator, `comparison-tables.md` regenerated), synthetic corpus, system allocator, previous run -> this one (best of 3, worst in parentheses): typing 12.7 (13.0) -> 12.4 (12.5), backspace 16.8 -> 17.1, random edits 314 -> 311 (317 -> 358), **paste 337 (347) -> 373 (439)**. The paste row is worse in this run although the standalone A/B above (same code, 4 alternating rounds) has it 4% faster: its three runs spread 373-439 (the previous run 337-347), ropey 2 beta's paste moved 656 -> 664, so the disturbance is in piece-tree's runs of this one, or in code placement of the harness binary (4-10% between builds of the same code, see the noise section). **Rerun** (same code, `comparison-tables.md` is this run): paste 331 (338), lead 2.00x, so the 373 (439) was a disturbed run. This run, synthetic, system allocator: typing 12.3 (12.6), backspace 17.0 (17.1), paste 331 (338), random edits 310 (313); mimalloc: typing 12.4, backspace 16.8, paste 315 (328), random edits 293 (301). Linux x86_64 tables not re-run.

Backspace in that run went 16.8 -> 17.1, although neither change is on its path (`delete_mut` -> `Piece::trim` never calls `try_append`). Checked: the two harness binaries (`sys`, before and after) run alternately 4 times each, backspace min per run: before 16.8, 17.1, 16.8, 17.3; after 17.1, 17.4, 17.1, 17.1. The ranges overlap (the old binary alone spans 0.5 ns), the standalone `cargo bench` A/B has it identical (16.8 against 16.8), and `delete_mut` sits at an address 0x80 bytes further in the new binary while `Piece::trim` is at the same one. Read as code placement, not as a cost of the change.

The two changes together measured typing 12.7 -> 12.1 (-4.7%): all of it comes from the newline loop (the typing row has a `\n` every 40 keys, and a block scan pads 64 bytes for one hit; paste and edits insert a line each). The scalar `\r` pass is no faster than two `memchr` calls on 1 byte and slightly slower on the typing row. `Relaxed` is not faster on the M1 (`casal` against `cas` makes no visible difference in a 13 ns key), and it would need a new argument in the `SAFETY` comments: not worth the risk for nothing. Miri passes on the `chunk` tests with the new loop.

## rim: frames while input waits (2026-12-02)

Profile of the editor (release, `sample` on macOS, a pty driving the keys; the library is not the cost): on a 214 000 line Rust file (10 MB) 71% of the busy samples are tree-sitter and `piece_tree` is 0.3% (46 samples of 14481); on 4 000 lines the editor is 97% idle and `piece_tree` does not appear. The cost of an edit is the incremental reparse that `render` asks for (`sync_syntax`, 87% of the samples of a typing run), and it grows with the file, measured as busy time per edit over a mixed typing run (insert, `o`, `5dd`): 4 000 lines 2.9 ms, 17 800 3.7, 71 000 12, 214 000 43 ms; edits at the end of the file cost half (21 ms): the parse follows the items after the edit. Everything is inside `ts_parser_parse` (`ts_subtree_summarize_children`, `ts_subtree_compress`, `reusable_node_advance`): not a rim defect, tree-sitter on a file with very many top-level items.

**Kept**: a frame drawn while input waits does not parse (`Editor::set_defer_parse`, `syntax_lines`, `Syntax::line_colors_stale`; syntax.md). Same file and same keys, old release binary against new, busy ms per iteration (a 60-key run, one key every 5 ms, `sample`):

| Run | 214 000 lines | 71 000 lines |
|---|---|---|
| a character repeated (`y`) | 558 -> 481 (-14%) | 190 -> 151 (-20%) |
| Enter repeated, then `60u` | 530 -> 533 (0%) | 185 -> 176 (-5%) |

The gain is real but modest: typing a character is an edit of ~9 ms even in the big file, and the run also has frames that must parse (the first key, the one 100 ms later, the `Esc`, the undo). A burst written to the pty in one `write` gave -8% / -5% only, because the first version used `event::poll(Duration::ZERO)`, which never saw the bytes waiting (even with a 40 ms frame and a key every 5 ms): `poll(2 ms)` did. The kernel check (`rustix::event::poll` on stdin with a zero timeout) is what makes it work; it applies when stdin is the tty, not for `rim -` (a tty opened by name: `poll` reports it ready at once on macOS).

**Not done**: the parse itself (a debounce of the frame, a limit of time for the parse with `progress_callback`, or a cheaper edit for the repeat of top-level items): the profile says where the time is, none was tried.

## Estimate for in-place insert and delete (throwaway prototype)

Question: D19 made typing 4x cheaper by editing the nodes of an unshared version in place. Does the same apply to the remaining edit rows (paste, random edits, backspace), where ropey 2 beta is still ahead with the system allocator (1.04x on paste, 1.10-1.18x on random edits)? Prototype in the same crate as the W1 estimate (`piece-tree-bench/w1proto`, `w1proto inplace`, outside the workspace): the AVL of `tree.rs` against the same AVL edited with `Arc::make_mut` along the path (a node with one owner is changed in place, a shared one is cloned, so a partly shared version needs no separate path), with rotations done in place and the cached `height`/`len`/`lf` fixed on the way back. Operations: insert of a piece in the middle of another (`insert_at` against `insert_mut`), delete of 40 bytes inside one piece (`delete_in` against `delete_mut`; deleting a whole piece or a range that spans pieces falls back to the persistent code), and deleting the last byte of a piece (backspace). The in-place trees were checked against the persistent ones for 4000 random inserts and deletes on trees of 0, 40 and 3000 pieces: same pieces in the same order, AVL balance and totals valid at every step, and versions kept before the edits unchanged. Same `Piece` and `Arc` as the library, min of 3 runs of 30 rounds of 512 ops, ns per op, persistent -> in place:

| pieces | paste, system | paste, mimalloc | edits (insert + delete, average), system | edits, mimalloc | backspace, system | backspace, mimalloc |
|---|---|---|---|---|---|---|
| 1 | 355 -> 134 | 267 -> 122 | 382 -> 122 | 257 -> 115 | 21 -> 9 | 20 -> 10 |
| 1000 | 468 -> 166 | 333 -> 158 | 461 -> 153 | 304 -> 147 | 214 -> 46 | 173 -> 45 |
| 3000 | 508 -> 208 | 368 -> 191 | 499 -> 182 | 333 -> 175 | 253 -> 55 | 213 -> 55 |
| 30000 | 618 -> 297 | 463 -> 281 | 576 -> 280 | 421 -> 255 | 328 -> 75 | 329 -> 71 |

When every version is kept (a clone per operation, so every node on the path is shared) the new code is not slower: paste at 1 / 1000 / 3000 / 30000 pieces, persistent -> make_mut, system: 268 -> 245, 314 -> 294, 342 -> 324, 416 -> 405 (mimalloc 205 -> 202, 267 -> 242, 294 -> 264, 375 -> 337).

**Projection to the library rows** (the fixed part of an operation that no tree change touches is taken as the real row minus the prototype's persistent time on a tree of the harness size, ~2000 pieces after 1000 pastes: ~200 ns with the system allocator and ~100 ns with mimalloc for paste, ~165 and ~110 ns for random edits; it is added to the in-place time at the same size):

| Row | now (system / mimalloc) | projected | best other now | lead |
|---|---|---|---|---|
| paste mid-piece 1k | 687 / 449 | ~385 / ~275 (-44% / -39%) | ropey 2 beta 664 / 593 | ~1.7x / ~2.2x (from 0.97x / 1.3x) |
| random edits 1k+1k | 644 / 430 | ~330 / ~275 (-49% / -36%) | ropey 2 beta 581 / 588 | ~1.8x / ~2.1x (from 0.90x / 1.4x) |
| backspace | 53 / 39 | ~41 / ~29 (-23% / -26%) | ropey 2 beta 74 / 90 | 1.8x / 3.1x |

Why it works: the path copy of ~12 nodes (an allocation and a free each, plus the `Arc` traffic of their children) becomes the two allocations of the new pieces (one for a delete); the walk, the rotations and the totals stay. It is allocator-independent, like D19: the gain is smaller with mimalloc only because the baseline is cheaper.

What the prototype does not include: the real insert has the chunk side (`Piece::store`, `try_append`, the newline index) and the char-boundary asserts of `Piece::split`/`sub`, the whole-piece and cross-piece deletes (`delete_range`: `split` + `join2`) would still be persistent, and the same needs a `Text::delete_mut` and `Document` wiring inside groups. The gain only exists while the previous version is not kept (the harness pattern `t = t.insert(..)`, the editor inside a group); with kept versions the code is as fast as the persistent one (table above), not faster.

## Estimate for wide leaves (W1, throwaway prototype)

Question: how much would a B-tree-like tree (several pieces per node, `Arc` per node, path copying) gain over the binary AVL of `tree.rs`? Prototype outside the workspace (`piece-tree-bench/w1proto`, a standalone crate, not part of the library): the same 24-byte `Piece` with an `Arc<Chunk>`, the same `triomphe::Arc`, the AVL copied from `tree.rs` (`node`, `join`, `insert_at`, `extend_at`) against a persistent B-tree with up to `L` pieces per leaf and `F` children per inner node (insert and the typing extension only). Built the same way (fat LTO), system allocator and mimalloc, min of 3 runs of 40 rounds. "Insert" = `t = t.insert(random offset, piece)` dropping the previous version each step (the paste scenario); "typing" = growing one piece by one byte per key (`extend_at`, no structural change); "lookup" = `lf_before` at a random offset. The AVL of the prototype reproduces the library (3000 pieces: 511 ns against 660 ns of the real paste, the rest being the chunk append and the line-feed counts), which fixes the part that a tree change cannot touch at about 120 ns (system) and 80 ns (mimalloc) per paste.

Best shape, `L = 8, F = 8` (about 5.5 pieces per leaf when random inserts fill it), ns, AVL -> wide:

| | pieces | system allocator | mimalloc |
|---|---|---|---|
| insert | 1 (a loaded text) | 365 -> 240 (-34%) | 269 -> 199 (-26%) |
| | 1000 | 433 -> 281 (-35%) | 325 -> 235 (-28%) |
| | 3000 | 511 -> 341 (-33%) | 363 -> 270 (-26%) |
| | 30000 | 627 -> 419 (-33%) | 480 -> 321 (-33%) |
| typing | 3 (1 MB text) | 21 -> 40 (**+90%**) | 21 -> 40 (**+90%**) |
| | 1000 | 210 -> 188 (-10%) | 161 -> 171 (+6%) |
| | 3000 | 249 -> 232 (-7%) | 209 -> 210 (0%) |
| | 30000 | 314 -> 271 (-14%) | 271 -> 276 (+2%) |
| lookup | 1000 | 35 -> 26 (-25%) | 36 -> 26 (-27%) |
| | 3000 | 52.5 -> 33.7 (-36%) | 52.4 -> 34.0 (-35%) |
| | 30000 | 106 -> 59 (-44%) | 104 -> 59 (-43%) |

Other shapes: `L = 4, F = 4` gains less on insert (-10% to -14% at 3000 pieces) and adds more nodes; `L = 16` (either `F`) is no better than the AVL on insert (-14% to +10% at 3000 pieces, depending on `F` and the allocator) and clearly worse on typing (+8% to +55% on fragmented trees, 2.7x on a 3-piece tree): copying 16 pieces costs 16 atomic increments. A wide node is also smaller per piece: 240 bytes for 8 slots (about 44 bytes per stored piece at the observed fill) against 72 bytes per AVL node.

Reading of the numbers:
- **Paste and random edits**: the path copy gets 26-35% cheaper (4 allocations instead of ~14). Subtracting the untouched part, the end-to-end paste would go from about 660 to 485 ns (-27%) with the system allocator and from about 443 to 350 ns (-21%) with mimalloc, i.e. from a tie with ropey 2 beta to 1.4x ahead (system) and from 1.3x to 1.7x ahead (mimalloc). Random edits (insert plus delete) are expected to follow, but delete is not prototyped.
- **Typing gets worse in the harness scenario**: on the 1 MB text the tree has 3 pieces, the AVL path copy is two small nodes (21 ns) and a wide leaf costs 40 ns (its 8 slots are copied and initialized): typing 59 -> about 78 ns (system) and 51 -> about 70 ns (mimalloc), against ropey 2 beta's 47: the gap would grow from 1.16-1.30x to 1.5-1.7x. In a fragmented text typing gains 0-14%. A real implementation could narrow it (a smaller first leaf, an in-place path for unshared nodes) but not by a measured amount.
- **Reads** are 25-44% faster, which does not matter much: `line()` is already 10-34x ahead.

What the prototype does not include and what would eat part of the gain: delete with merge/borrow of underfull nodes, `split` and `join` of two B-trees of different heights (the AVL `join` is the base of `delete_range`, `apply_edits`, the clustered batch of D17), `from_pieces`, `pieces_in`, and the piece-count bounds of D17 (`min_pieces`, `max_pieces`, `has_at_most`), which are defined on the AVL height. The prototype's own overheads (a scratch array of 20 slots per node) were reduced for `extend` but not for `insert`, so the insert gain is, if anything, understated.

## Allocator: mimalloc against the system allocator (D18)

Harness feature `mimalloc` (`cargo run --release --features mimalloc`): `mimalloc::MiMalloc` as the global allocator of the whole binary, so all four libraries get it. Measured first on macOS (Apple M1 Pro), before the in-place edits (D19, D20); Linux x86_64 with glibc is in "Linux x86_64: allocator and newline scan (W4, W5)" below. Profiles (macOS `sample`) before the change: 294 of 519 samples in `malloc`/`free` for random edits, 618 of 1157 for paste.

piece-tree alone, `edits` scratch program, 10 alternating rounds, ns/op, min / median:

| | system | mimalloc | min ratio |
|---|---|---|---|
| paste 1k on 10 MB | 582 / 637 | 440 / 454 | 0.76 |
| random edits 1k+1k | 617 / 652 | 436 / 457 | 0.71 |
| typing 10k | 60.8 / 61.0 | 48.7 / 48.9 | 0.80 |
| backspace 10k | 52.1 / 52.2 | 38.5 / 38.8 | 0.74 |
| `line()` all | 4.1 / 4.1 | 4.1 / 4.1 | 1.00 |

Effect on each library over the non-load rows of the full harness (mimalloc / system, one binary per allocator and corpus, min of 7 per row): piece-tree 0.54 / 0.86 / 1.06 (min / median / max), ropey 1.x 0.58 / 0.95 / 1.07, ropey 2 beta 0.52 / 0.97 / 1.05, SumTree 0.78 / 0.91 / 1.03. The cross-library text check is `ok` in all six runs.

Full comparison under mimalloc (same method as "Comparison with other implementations"; the system allocator tables are there):

**Synthetic (mimalloc)**

| Scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree | Best |
|---|---:|---:|---:|---:|---|
| load 50MB from &str (per byte) | **0.1** | 0.3 | 0.2 | 0.2 | piece-tree (2.00x) |
| load 50MB from String (per byte) | **0.1** | 0.3 | 0.2 | 0.2 | piece-tree (2.00x) |
| line() random, loaded | **30** | 517 | 799 | 688 | piece-tree (17.11x) |
| typing 10k chars in 1MB | 53 | 134 | **47** | 10 700 | ropey 2 beta (1.11x) |
| typing 10k, clone per key | **51** | 477 | 299 | 13 171 | piece-tree (5.82x) |
| line() all, after typing | **5.6** | 188 | 221 | 168 | piece-tree (30.05x) |
| line() 10x50 windows, typed | **5.7** | 196 | 243 | 195 | piece-tree (34.25x) |
| backspace 10k | **40** | 178 | 74 | 11 685 | piece-tree (1.85x) |
| offset_to_line random, typed | **12** | 113 | 66 | 38 | piece-tree (3.07x) |
| paste mid-piece 1k on 10MB | **549** | 1 008 | 600 | 17 873 | piece-tree (1.09x) |
| random edits 1k+1k on 10MB | **450** | 991 | 677 | 18 743 | piece-tree (1.50x) |
| line() all, after edits | **18** | 193 | 241 | 194 | piece-tree (10.47x) |
| batch 1k edits, one pass, 10MB | **79** | 684 | 446 | 5 312 | piece-tree (5.68x) |

**Rust sources (mimalloc)**

| Scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree | Best |
|---|---:|---:|---:|---:|---|
| load 50MB from &str (per byte) | **0.1** | 0.3 | 0.2 | 0.2 | piece-tree (2.00x) |
| load 50MB from String (per byte) | **0.1** | 0.3 | 0.2 | 0.2 | piece-tree (2.00x) |
| line() random, loaded | **35** | 506 | 778 | 598 | piece-tree (14.36x) |
| typing 10k chars in 1MB | **51** | 135 | **51** | 9 172 | piece-tree = ropey 2 beta (tie) |
| typing 10k, clone per key | **48** | 417 | 274 | 11 743 | piece-tree (5.76x) |
| line() all, after typing | **5.7** | 174 | 219 | 167 | piece-tree (29.37x) |
| line() 10x50 windows, typed | **5.8** | 179 | 245 | 191 | piece-tree (30.83x) |
| backspace 10k | **41** | 180 | 84 | 10 172 | piece-tree (2.07x) |
| offset_to_line random, typed | **12** | 101 | 67 | 41 | piece-tree (3.33x) |
| paste mid-piece 1k on 10MB | **472** | 873 | 679 | 18 478 | piece-tree (1.44x) |
| random edits 1k+1k on 10MB | **450** | 908 | 695 | 18 264 | piece-tree (1.54x) |
| line() all, after edits | **17** | 180 | 234 | 174 | piece-tree (10.10x) |
| batch 1k edits, one pass, 10MB | **84** | 603 | 465 | 5 390 | piece-tree (5.55x) |

**CJK (mimalloc)**

| Scenario | piece-tree | ropey 1.x | ropey 2 beta | SumTree | Best |
|---|---:|---:|---:|---:|---|
| load 50MB from &str (per byte) | **0.1** | 0.3 | 0.2 | 0.2 | piece-tree (2.00x) |
| load 50MB from String (per byte) | **0.1** | 0.3 | 0.2 | 0.2 | piece-tree (2.00x) |
| line() random, loaded | **32** | 529 | 766 | 686 | piece-tree (16.44x) |
| typing 10k chars in 1MB | 51 | 131 | **45** | 9 444 | ropey 2 beta (1.12x) |
| typing 10k, clone per key | **58** | 451 | 254 | 11 919 | piece-tree (4.40x) |
| line() all, after typing | **5.5** | 189 | 223 | 178 | piece-tree (32.45x) |
| line() 10x50 windows, typed | **5.8** | 192 | 244 | 203 | piece-tree (33.10x) |
| backspace 10k | **39** | 172 | 77 | 10 403 | piece-tree (1.96x) |
| offset_to_line random, typed | **12** | 104 | 65 | 38 | piece-tree (3.25x) |
| paste mid-piece 1k on 10MB | **441** | 907 | 654 | 17 668 | piece-tree (1.48x) |
| random edits 1k+1k on 10MB | **427** | 925 | 662 | 19 261 | piece-tree (1.55x) |
| line() all, after edits | **20** | 201 | 233 | 206 | piece-tree (10.07x) |
| batch 1k edits, one pass, 10MB | **73** | 613 | 522 | 5 386 | piece-tree (7.16x) |

Wins or ties over the 39 rows with mimalloc: piece-tree 37, ropey 2 beta 3, ropey 1.x 0, SumTree 0 (33 / 10 / 0 / 0 with the system allocator). Adopted by rim (application decision, D18); `cargo bench -p piece-tree` and the examples stay on the system allocator.

## Linux x86_64: allocator and newline scan (W4, W5)

Host: Intel Core i5-8365U (Whiskey Lake laptop, 4 cores / 8 threads, AVX2, no AVX-512), Linux 7.3 (CachyOS), glibc 2.44, intel_pstate governor `performance`, turbo on, on AC power, nothing else running. The first native run of the library suite on x86_64 (before: SSE2 under QEMU only) passes: 174 tests debug, 173 release (`cargo test -p piece-tree`, `--release`).

**Cross-library** (`tools/run.sh`, 3 runs per corpus and allocator, HEAD `cc38c5b`, harness built without `target-cpu=native`, so the SSE2 newline scan): full tables in [comparison-tables-linux.md](comparison-tables-linux.md); the macOS tables were not re-run. Sanity check `ok` in all 18 runs. piece-tree is best in 36 of 39 rows with glibc (the 3 others are "load 50MB from &str", where ropey 2 beta is 1.5x faster: 0.4 against 0.6 ns/B) and 39 of 39 with mimalloc. Absolute times are about 1.5-2x the M1 ones (edits) and 2x (loads, `line()`), the ranking is the same.

**Allocator** (mimalloc / glibc, piece-tree, min over the 3 runs, ns/op, synthetic / Rust / CJK):

| row | glibc | mimalloc | macOS after D20 (system / mimalloc, synthetic) |
|---|---|---|---|
| typing 10k chars in 1MB | 30 / 30 / 30 | 26 / 26 / 27 | 14 / 14 |
| typing 10k, clone per key | 130 / 128 / 145 | 158 / 141 / 164 | 68 / 51 |
| backspace 10k | 42 / 42 / 45 | 47 / 40 / 43 | 20 / 20 |
| paste mid-piece 1k on 10MB | 528 / 553 / 564 | 496 / 493 / 510 | 341 / 326 |
| random edits 1k+1k on 10MB | 508 / 487 / 489 | 466 / 450 / 496 | 329 / 304 |
| batch 1k edits, one pass | 188 / 168 / 158 | 154 / 146 / 138 | 90 / 78 |

Over the non-load rows the mimalloc/glibc ratio of piece-tree is 0.82 / 0.95 / 1.22 (min / median / max; macOS after D20: 0.75 / 0.98 / 1.06), ropey 1.x 0.71 / 0.97 / 1.16, ropey 2 beta 0.87 / 1.02 / 1.22, SumTree 0.90 / 1.02 / 1.15. Reading: with the in-place edits (D19, D20) allocation is no longer the cost it was when D18 measured -20..-29%; on glibc mimalloc is worth -6..-13% on paste, random edits, typing and the batch (mostly within the 10% noise of these rows), and the "clone per key" row, the one that still allocates a path per key, is 10-22% *slower* with mimalloc. glibc is not a slow allocator for this workload, so a node pool (W7) has no case on Linux.

**Load with the SSE2 scan** (`examples/load.rs`, `Text::from(String)` of 50 MB, min of 7 per run, 5 alternating runs, portable build): Rust sources 0.263 ns/B, synthetic 0.286, CJK 0.246, exponential lines of mean 100/200/400/1000/5000: 0.277/0.234/0.205/0.188/0.192, one line 0.188 (M1 NEON: 0.106 / 0.101 / 0.064, ..., 0.034). The floor (~0.19 ns/B on a text without newlines) is the copy-free load itself (normalization check and chunk setup), not the scan.

**AVX2 newline mask (W5, rejected)**: `mask64_avx2` (two `_mm256_cmpeq_epi8`, OR + one `_mm256_movemask_epi8` early out, two movemasks combined into the `u64`), the whole scan compiled under `#[target_feature(enable = "avx2")]` (`positions_avx2`, `each_avx2`, so the mask is inlined, checked in the disassembly) and chosen once per scan with `is_x86_feature_detected!("avx2")`. It passed the lane and differential tests (both the AVX2 and the SSE2 arm). A/B against a standalone copy of HEAD, `examples/load.rs`, 5 alternating rounds, min (ns/B), new / old:

| corpus | portable build (runtime dispatch) | `target-cpu=native` (AVX2 static) |
|---|---|---|
| Rust sources | 0.336 / 0.263 = 1.28x | 0.277 / 0.263 = 1.05x |
| synthetic | 0.316 / 0.286 = 1.10x | 0.284 / 0.287 = 0.99x |
| CJK | 0.293 / 0.246 = 1.19x | 0.243 / 0.245 = 0.99x |
| exp avg 100 | 1.12x | 0.94x |
| exp avg 200 / 400 | 1.06x / 1.05x | 1.01x / 0.99x |
| exp avg 1000 / 5000 | 0.99x / 0.98x | 0.98x / 1.02x |
| one line | 0.95x | 0.96x |

With the whole build on AVX2 the wider compare is worth nothing (the flatten step, not the mask, is the cost, as D16 expected); behind runtime dispatch it is up to 28% slower on dense text. Not established why (the mask is inlined; candidates: the `target_feature` function's different code for `flatten` and the `Vec` growth around non-AVX calls such as `reserve`, or AVX/SSE transitions). Pastes of 256 B-64 KiB (`examples/paste.rs`, 3 rounds, `positions_callback`) moved 0.77-1.19x in both builds with no consistent sign. Code removed; AVX-512BW not tried (no host with it).

**SSE4.2 string compare (rejected)**: `mask64_sse42` with `_mm_cmpestrm` (explicit lengths: the implicit-length `pcmpistrm` stops at the first 0 byte, i.e. the zero-padded tail and NULs in the text), mode `_SIDD_UBYTE_OPS | _SIDD_CMP_EQUAL_ANY | _SIDD_BIT_MASK`, needle `\n` of length 1, four 16-byte lanes read with `_mm_cvtsi128_si32`; whole scan under `#[target_feature(enable = "sse4.2")]` (mask inlined, 16 `pcmpestrm` in the binary, no call), dispatch once per scan. Lane and differential tests passed. A/B against the same HEAD copy, 5 alternating rounds (load) and 3 (paste), min, new / old:

| corpus | portable (runtime dispatch) | `target-cpu=native` |
|---|---|---|
| Rust sources | 0.349 / 0.263 = 1.33x | 0.340 / 0.267 = 1.27x |
| synthetic | 1.30x | 1.15x |
| CJK | 1.27x | 1.28x |
| exp avg 100 / 200 / 400 | 1.23x / 1.36x / 1.47x | 1.37x / 1.43x / 1.49x |
| exp avg 1000 / 5000 | 1.35x / 1.25x | 1.47x / 1.51x |
| one line | 1.29x | 1.37x |

Pastes (`positions_callback`): 0.95-1.05x at 256 B, 1.06-1.79x from 1 KiB up. Slower everywhere, also on sparse text, as the instruction costs predict: `pcmpestrm` is 8 uops with a throughput of one per 4 cycles on Skylake-class cores, against 1 uop for `pcmpeqb` (two or three per cycle) plus 1 for `pmovmskb`; it only pays for needle sets of 2-16 bytes or substring compares. The `_SIDD_UNIT_MASK` + `pmovmskb` variant was not built (the plan was to try it only within 10% of SSE2). Code removed.

## rim end to end: mimalloc against glibc (W8d)

Same Linux host as above. Two standalone copies of HEAD (`fdd7e9c`) built the same way (`cargo test --release -p rim`, no `target-cpu=native`), one as committed (mimalloc global allocator), one with the `#[global_allocator]` lines removed; the same ignored test in both (not in the repo): a 10 MB text of source-like lines, the editor driven through `Editor::key` with a 100x50 `frame` after every key, cursor around line 50000; 5 alternating rounds, min of 5 repetitions per scenario, µs per key (median of the rounds in parentheses):

| scenario | glibc | mimalloc | min ratio |
|---|---:|---:|---:|
| load 10 MB (`read_doc`, ns/B) | 0.6 (0.6) | 0.6 (0.6) | 1.01 |
| typing 10k keys (insert mode) | 48.7 (53.3) | 40.9 (43.2) | 0.84 |
| backspace 5k | 99.9 (104.0) | 85.7 (88.9) | 0.86 |
| `x` 5k (one undo step each) | 93.8 (95.5) | 86.4 (90.4) | 0.92 |
| `dd` 2k | 92.7 (99.0) | 86.2 (93.6) | 0.93 |
| `100yy`, then 200x `50jp` | 95.6 (97.2) | 85.9 (89.3) | 0.90 |
| 1k `x`, then 1k `u` + 1k Ctrl-R | 103.2 (108.3) | 92.4 (94.0) | 0.90 |
| `j`/`k` scroll 10k | 104.9 (106.7) | 88.4 (93.2) | 0.84 |
| `:%s/value/v/g` (one command, µs) | 3 085 (3 107) | 2 898 (3 013) | 0.94 |

mimalloc is 6-16% faster on every key-driven row (min and median agree), load unchanged: rim keeps it. The gain is the same with and without an edit (`j`/`k` scroll -16%), so it comes from the per-key work around the text: a key costs ~90-100 µs here, two to three orders of magnitude more than the library edit itself (13-500 ns, `comparison-tables-linux.md`), so the frame (layout and render of 100x50 cells, gutter, scrolling), not the piece tree, is what an editor user waits for. Not profiled further here.

## Editor frame with `wrap` (`rim`, `render.rs`)

Release build, 100×50 screen, one run of 200 (10 for the huge line) per cell, temporary ignored test (removed); per-iteration time of `frame` alone and of key + `frame`. Compared with `nowrap` on the same build; there is no copy of the previous version because `wrap` did not exist.

| Scenario | `wrap` frame | `nowrap` frame | `wrap` `gj`+frame | `wrap` `L`,`Ctrl-D`+frame |
|---|---|---|---|---|
| 100k lines × 120 ASCII, cursor mid-file | 44 µs | 62 µs | 44 µs | 46 µs |
| 1 line × 2 MB ASCII | 157 µs | 86 µs | 467 µs | 525 µs |

Steps, kept and **rejected**:

- First version: the cursor line was split into rows 3–4 times per frame, each with a width lookup per char. 1 × 2 MB: `wrap` frame 10.3 ms (`nowrap` 6.4 ms), `gj`+frame 20 ms. **Rejected** as too slow for huge lines.
- Cursor line laid out once per frame (`cur_segs`, no repeated `Text::line`): `wrap` 3.5 ms, `nowrap` 86 µs (the old `nowrap` cost came from the repeated copies too). Kept.
- ASCII fast path in `segments` (`str::is_ascii` + `memchr` for tabs, rows are fixed-size chunks): `wrap` 157 µs, 65× faster than the first version. Kept. Non-ASCII lines still pay one width lookup per char per frame (about 3.5 ms for 2 MB), see [limitations](../reference/limitations.md).

### `segments` on mixed (non-ASCII or tab) lines

`segments` alone, release, 2 MB line, text width 100, mean of 10, against the plain per-char loop (`naive`, the layout before the run skipping) in the same binary:

| Line | `segments` | `naive` |
|---|---|---|
| one accent in 2 MB of ASCII | 0.33 ms | 2.7 ms |
| accent every 1000 chars | 0.48 ms | 2.7 ms |
| accent every 8 chars | 3.7 ms | 3.0 ms |
| tab every 8 chars | 3.0 ms | 2.7 ms |
| pure CJK | 5.3 ms | 5.1 ms |

Steps, kept and **rejected**:

- Skip ASCII runs of up to 64 bytes, retry every 16 bytes after a failure, per-char `str` slicing in the loop: sparse 4-5x faster but dense text 2-3x **slower** (accent every 8 chars 9.5 ms, CJK 11 ms). **Rejected.**
- Same with a `Chars` iterator and exponential backoff on failed checks: dense text 5-6 ms. **Rejected**, the loop around the iterator was the cost.
- Failed checks double a window laid out by the plain `char_indices` loop (16 bytes up to 4 KiB): the table above. Kept; dense mixed text stays within 20% of the plain loop.

These are the costs of laying a whole line out; since the lazy layout below a frame only pays them for a line prefix, once.

### Lazy rows kept for the cursor line (`layout.rs`)

Release, 100×50 screen, cursor at char 500000 of a single 2 MB line, mean of 20 per cell (temporary ignored test, removed). Key + `frame` unless noted; the previous layout re-laid the cursor line out on every frame.

| Line | frame, same text | `gj` + frame | `Ctrl-D` + frame | insert `x` only | insert `x` + frame |
|---|---|---|---|---|---|
| 2 MB CJK (6 MB) | 50 µs | 233 µs | 244 µs | 1.77 ms | 2.04 ms |
| 2 MB ASCII | 65 µs | 141 µs | 145 µs | 0.44 ms | 0.60 ms |
| 2 MB accent every 8 chars | 72 µs | 159 µs | 158 µs | 0.61 ms | 0.82 ms |

Before (whole line laid out every frame, ASCII fast paths included): CJK frame 10.9 ms and 44 ms with `gj`, ASCII frame 157 µs, accent every 8 chars 9.5 ms. The first jump to the cursor (cold) lays out its prefix once: CJK 2.3 ms, ASCII 0.29 ms, accent 0.98 ms. What remains of the insert cost is the editor's insert path, which the frame does not touch (frame share: 0.27, 0.16 and 0.21 ms).

Steps, kept and **rejected**:

- Rows laid out lazily (`Rows`), cursor line cached with a byte comparison of the old and new line each frame: steady frame CJK 617 µs, ASCII 283 µs. Kept as the base.
- Skip the comparison when the slice address and length are unchanged, holding the `Text` so the address is not reused: steady 52 µs. **Rejected** for the next step, which does not rely on addresses.
- Cache keyed by `Text::ptr_eq` and line number, one `Text::line` read per frame after an edit instead of 3-4: insert + frame CJK 2.74 ms to 2.04 ms. Kept.

### Position conversions, `hlsearch` and Visual on huge lines (`rim`, `Text::line_col_to_offset`)

Release, a single 2 MB line (CJK: 6 MB), cursor at char 500000 after a few typed chars (several pieces), mean of 20 per cell (temporary ignored test, removed).

| Operation | CJK before | CJK after | ASCII before | ASCII after |
|---|---|---|---|---|
| `Text::line_col_to_offset` | 1.68 ms | 0.14 ms | 385 µs | 42 µs |
| `l` (key only) | 480 µs | 0.27 µs | 179 µs | 0.09 µs |
| `h` (key only) | 292 µs | 0.06 µs | 120 µs | 0.05 µs |
| `x` in Normal | 4.02 ms | 0.73 ms | 1.07 ms | 0.27 ms |
| typed char in Insert | 1.78 ms | 0.29 ms | 449 µs | 103 µs |
| typed char + frame | 2.08 ms | 0.55 ms | 595 µs | 245 µs |
| `v` then `l` + frame | 800 µs | 134 µs | 375 µs | 224 µs |

Steps, kept and **rejected**:

- `line_col_to_offset` used `char_indices().nth(col)`; `str_indices::chars::to_byte_idx` (already a house choice, see AGENTS.md) does the lookup with SIMD. Kept; it was the largest share of every edit.
- `Editor::line_chars` keeps its last answer per text version (`Text::ptr_eq`, line): motions, clamps and the Visual selection ask for the same count several times per key. Kept; `l`/`h` no longer scan the line.
- `visible_matches` converted every match with `offset_to_line_col`, which counts chars from the line start: quadratic on a line with many matches (250 000 matches in 2 MB: 20 frames did not finish in 60 s). Now the column of each match is counted from the previous one, and the highlight lookup per char is a binary search instead of a scan of the line's matches. The result is kept while the text version, pattern and lines are the same (`matches_in`). Kept; a miss with 330 000 matches costs about 20 ms, a hit nothing.
- **Not done**: restricting the matches to the displayed window. Matches must be enumerated from the line start to stay exactly as vim finds them (a match depends on the text after it), so a miss still costs the whole line.

## Editor on huge lines: A/B against HEAD (`rim`, library `Text` conversions)

Supersedes the single-run workspace tables of the three editor sections above (kept for the steps they record). Both sides are standalone copies built the same way (`cargo test --release -p rim`), the same ignored test in both (removed from the repo afterwards), 3 alternating runs, minimum of 5 repetitions per cell, µs, 100×50 screen, one 2.1 M-char line (`"abcdef ghijk, lm(no) "` or `"日本語 テスト、漢字(abc) "` repeated), cursor at char 500000 after a few typed chars (several pieces). "Before" is HEAD (`679cdb5`: no wrap, per-char `Vec<char>` scans); "after" has wrap on (default), so its frame also lays rows out.

| Operation | ASCII key before → after | ASCII frame before → after | CJK key before → after | CJK frame before → after |
|---|---|---|---|---|
| `w` | 1830 → 87 | 2031 → 66 | 2622 → 203 | 2971 → 60 |
| `b` | 2830 → 93 | 2028 → 66 | 3344 → 235 | 2973 → 60 |
| `e` | 1791 → 87 | 2023 → 66 | 2546 → 205 | 2938 → 61 |
| `fz` (not found) | 1921 → 92 | 2036 → 66 | 2280 → 211 | 2995 → 60 |
| `%` | 2274 → 252 | 2000 → 66 | 3873 → 564 | 2932 → 61 |
| `x` | 1070 → 107 | 1990 → 166 | 2654 → 223 | 2953 → 297 |
| `dw` | 2624 → 188 | 2024 → 191 | 4949 → 428 | 2977 → 305 |
| `diw` | 3111 → 225 | 2030 → 169 | 6618 → 481 | 2965 → 237 |
| `ciwx<Esc>` | 3628 → 263 | 2006 → 181 | 7734 → 569 | 2964 → 254 |
| `yiw` | 3119 → 192 | 2031 → 66 | 6607 → 431 | 2957 → 60 |
| `l` / `h` | 183 / 123 → 0.0 | 1998 → 66 | 305 / 200 → 0.0 | 3027 → 60 |
| `ix` (typed char) | 510 → 43 | 1994 → 195 | 1273 → 93 | 2945 → 311 |
| `ixyz<Esc>` | 1439 → 146 | 1985 → 188 | 3741 → 309 | 2946 → 316 |
| `u` | 150 → 36 | 1917 → 104 | 257 → 61 | 2903 → 127 |
| `vlld` | 1873 → 193 | 1987 → 179 | 4497 → 418 | 2956 → 300 |
| `$` | 186 → 0.1 | 7854 → 301 | 307 → 0.1 | 8876 → 2235 |

`hlsearch` on 10 000 matches in one 200 KB line (`*` on a word, then a frame): key 410 → 59 µs, frame 29 543 → 1 002 µs (HEAD converted every match from the line start, quadratic; 250 000 matches in 2 MB did not finish a frame in 60 s). Library, `Text::line_col_to_offset` (standalone copies, 5 alternating runs, min of 9, ns): 2 MB ASCII 1 piece at col 1000 694 → 52, mid-line 702 946 → 12 242, line end 1 432 744 → 48 708; the same text in about 100 pieces at col 1000 40 612 → 623, mid-line 743 977 → 26 235; 6 MB CJK in 100 pieces at col 1000 92 998 → 727, line end 5 056 594 → 129 419 (`str_indices::chars::to_byte_idx` instead of `char_indices().nth`, and the pieces read in place instead of copied by `slice`).

What did not get faster: `$`/`A` on the 2.1 M-char CJK line still lays out its whole prefix once (2.2 ms, down from 8.9 ms with no layout kept), and `yy`/`p` copy the line.

## Compaction (M6: `Text::compact`, `Document::compact`)

New scenario in `cargo bench -p piece-tree`, Linux x86_64 (load average ~4 during the run), min of 7: the 10 MB text after the 1000+1000 random edits (2974 pieces) compacted into 64 KiB chunks (`compact(64 << 10)`, what rim's `:compact` and the idle compaction use), then the same reads and searches on the result.

| Scenario | Edited (2974 pieces) | Compacted (174 pieces) |
|---|---|---|
| `compact` (per piece of the input) | 1325 ns (3.9 ms for the text) | |
| `line()` all lines (per line) | 25.1 ns | 15.3 ns (-39%) |
| `find_iter` literal (per MB) | 90.2 µs | 83.8 µs (-7%) |
| `find_iter` regex (per MB) | 1004 µs | 998 µs (same) |

The cost is the copy of the merged runs: a run of one piece (longer than `max`, or alone between two such) stays shared, so compacting a text that is already compact is a walk and returns the same version. Reads gain from fewer descents and longer borrowed slices; the regex scan was already chunk-streaming and does not change. Not a hot-path change (no existing scenario's code moved; `Chunk::heap_bytes` and `Piece::chunk` are new accessors only), so the cross-library tables were not re-run.

## Code cleanup: one-pass loads, SIMD line-ending detection, fewer temporaries

Changes: `LineEnding::detect` on the `\n`/`\r` block masks (`newlines::eol_counts`) instead of `memchr2_iter` with per-hit work; `normalize` in one pass into one allocation, `normalize_owned` compacting in the `String`'s own buffer, `push_normalized` straight into the batch buffer; `Chunk::exact` copying and indexing in one pass (`copy_positions`), and a large insert taking over the copy `normalize` already made; `Text::compact` copying the pieces' newline offsets (`Chunk::concat`) instead of rescanning; `floor_char_boundary` and `rfind_before`'s next boundary in one descent; `Document::splice`'s no-op check compared in place (`range_eq`); capture groups appended without a `Cow`; char counts and `write_to`/`Display` walking with `collect` (no heap stack); `Text::slice` allocating once per multi-piece range; `tree::has_at_most` folded into `has_at_most_in`.

A/B against a standalone copy of the previous working tree, both built as their own crates (fat LTO, `codegen-units = 1`), Linux x86_64 (i5-8365U, glibc, SSE2 build), alternating runs, load average 2-3 (a desktop session running), min over 4 rounds of min of 7. Load rows ns/B on 50 MB of Rust sources from the cargo registry (the CRLF rows: the same text with `\r\n`); the edit rows on that text cut to 10 MB with 3000 random inserts:

| Row | before | after |
|---|---:|---:|
| `LineEnding::detect`, LF text | 0.415 | 0.141 (-66%) |
| `LineEnding::detect`, CRLF text | 0.590 | 0.173 (-71%) |
| `Text::from(&str)` | 0.725 | 0.606 (-16%) |
| `Text::from(String)` | 0.304 | 0.315 (same code, noise) |
| `Document::new`, LF | 1.131 | 0.764 (-32%) |
| `Document::new`, CRLF | 3.282 | 1.275 (-61%) |
| `Document::from_string`, CRLF | 2.824 | 1.119 (-60%) |
| `compact(64 KiB)`, 3000 pieces (ns/B) | 0.407 | 0.229 (-44%) |
| `Document::splice` no-op over 200 pieces (ns/B) | 0.108 | 0.060 (-44%) |
| `rfind_before("fn ")`, random offsets (µs) | 4.02 | 2.85 (-29%) |
| `floor_char_boundary`, random (ns) | 122.8 | 115.1 (-6%, noise) |
| `char_count` (ns/B) | 0.102 | 0.089 (noise) |

Hot paths (1 MB text, 10k keys; 1000 pastes of 1 KiB and a 1000-insert batch on 10 MB), min over 8 rounds of min of 15, ns per op:

| Row | before | after |
|---|---:|---:|
| typing, `insert_mut` | 28.0 | 29.1 |
| typing, `insert` (persistent) | 146.7 | 141.7 |
| paste, `insert_mut` | 702.3 | 686.3 |
| paste, `insert` | 1062.0 | 1056.6 |
| `apply_edits`, 1000 inserts | 228.9 | 197.8 |

Within the noise, after two fixes found by this A/B: (1) splitting `Text::insert` into `insert` + `insert_small` (so the `Shared` arm of `insert_mut` reuses the normalized text and its `lf`) made persistent typing ~15% slower until `insert_small` was `#[inline(always)]`, and the one-pass normalizer inlined into every insert until its `\r` branch moved to a `#[cold]` function; (2) `push_normalized` built a `memchr_iter` for every batch replacement (+7% on the batch) until it got a `memchr` fast path for text without `\r`.

**Normalization on block masks (follow-up)**: `push_normalized` and `normalize_owned` still walked `memchr_iter(b'\r')` / a restarted `memchr`, with a short copy per line. Replaced by `newlines::normalize_append` / `normalize_in_place` (block masks, constant 64-byte stores). A/B against the `memchr_iter` build, same harness, load average ~1, min over 5 rounds, ns/B: `Document::new` CRLF 1.203 -> 0.974 (-19%), `Document::from_string` CRLF 1.012 -> 0.757 (-25%); LF loads and `detect` unchanged (0.56-0.60, 0.29-0.31, 0.15-0.17: noise). Overall against the code before this section: `Document::new` CRLF 3.28 -> 0.97 (-70%), `from_string` CRLF 2.82 -> 0.76 (-73%).

Not taken: fusing `count_lf` with `try_append`'s scan for pastes up to 64 KiB (the count is needed before the atomic reservation; the text is in cache). Cross-library tables: not re-run with this change (the host was not idle); `comparison-tables-linux.md` and `comparison-tables.md` are from the previous runs.

## Grapheme columns on huge lines (M8, `rim`)

Cursor columns became grapheme clusters (`editor/graphemes.rs`). Before, column ↔ byte conversions were the library's SIMD char conversions (`Text::line_col_to_offset`, `chars_in`, no copy); clusters need a scan the library cannot do. No library code changed, so the cross-library tables were not re-run.

Release, both sides standalone copies built the same way (`cargo test --release -p rim`, HEAD `820d8d0` exported with `git archive`), the same temporary ignored test in both (removed afterwards), 100×50 screen, one 2.1 M-char line (`"abcdef ghijk, lm(no) "`, `"日本語 テスト、漢字(abc) "` or `"abcdefé "` repeated), cursor at column 500000 after typing `xyz` there (several pieces); minimum of 3 alternating runs × 5 repetitions, µs, on a desktop with a browser running (cells move by up to 2× between runs). "cold" is `500000|` + frame on a fresh editor (first jump: the index is built and the prefix laid out).

| Operation | ASCII before → after | CJK before → after | accent before → after |
|---|---|---|---|
| `w` | 232 → 311 | 670 → 619 | 345 → 369 |
| `b` | 255 → 309 | 727 → 610 | 439 → 379 |
| `x` | 397 → 12 | 1119 → 21 | 493 → 14 |
| `i` + char | 178 → 13 | 463 → 22 | 223 → 16 |
| `i` + char + frame | 702 → 452 | 1875 → 1376 | 941 → 793 |
| frame, same text | 139 → 70 | 125 → 108 | 160 → 122 |
| `vl` + frame | 138 → 94 | 120 → 118 | 160 → 161 |
| cold `500000\|` + frame | 521 → 1067 | 2162 → 4996 | 1572 → 2951 |

Edits are 10–50× faster: the `LineIndex` answers a conversion from one 4 KiB window and is updated around the edit, where the library's conversions scanned the line prefix each time. Frames are as fast or faster. `w`/`b` are dominated by `Text::line` copying the 2 MB line (it spans pieces) on both sides. The first jump into a huge line pays one classification pass to build the index (`run_end`, about 0.15 ns/byte on ideographs, 0.3 on kana, against 0.08 for `str_indices::chars::count`); kept, once per line.

Steps, kept and **rejected**:

- Conversions by scanning `Text::line` with a per-cluster span iterator, no index: CJK `x` 34 ms, `i` + char 12 ms, accent `x` 46 ms. **Rejected** (the index below).
- `LineIndex` per long line (checkpoints every 4 KiB, rescan from the checkpoint before an edit to the first old checkpoint found again as a boundary): CJK `x` 75 µs. Kept.
- The rescan cut ASCII runs only at their end, so a window inside one long ASCII run never ended and the rescan went to the line end (ASCII `x` 700 µs); cutting a run at the trusted margin: 10 µs. Kept.
- `fwd`/`bwd`, finds, `%`, `*` and objects found their start byte by scanning the line from 0: CJK `w` 10 ms; through the index: 0.6 ms. Kept.
- Frame: a `String` per drawn cell and a width pass over every row even with one window: CJK frame 260 → 134 µs. Kept.
- Spans as runs of simple chars of any width, counted in bulk: cold CJK 46 → 16 ms. Then fixed-stride loops per char width (ideographs 0.75 ns/char, kana ~4 ns). Superseded by the next step.
- `graphemes::iter` keeps the current run and returns its chars from their lead bytes; `row_spans` walks runs and decodes each char once (`Glyph`): steady frame loop (3000 frames) CJK 140 → ~120 µs, accent ~175 → ~150, against HEAD ~138 / ~180. Kept.
- `simple` as a byte predicate (`complex(c0, c1, c2)`, no decode) and `run_end` testing 32 positions at once: a `match` version did not vectorize (count 5–6 ms on CJK); written with `&`/`|` only it did, but checking every block exactly cost 0.27 ns/byte everywhere (ideographs 0.8 → 1.6 ms). Three tiers per block (lead byte alone, then E2/E3 exactly, then the full check): ideographs 0.8 ms, kana 2 ms, ASCII 0.3 ms per 2–6 MB. Kept; cold CJK 9 → 5 ms.
- Layout of a run from its lead bytes (`lead_cell`: ASCII 1 cell, U+4000–U+9FFF but the hexagrams and U+B000–U+CFFF 2 cells, checked against `cell_width` for every char) and `run_end` directly instead of the counted spans: layout to column 500000 equal to HEAD (~2.7 ms both). A version that sent kana through `graphemes::next` + `width` per char: 27 ms. **Rejected**: a char inside a run is decoded once instead.
- The block tiers moved into `maybe_lead`/`maybe_char` so a test can check them against `complex` exhaustively: the same machine code but one `vpcmpeqb` fewer (a duplicated `\r` test), A/B of two standalone copies pinned to one core (`taskset`), 10–20 alternating rounds: cold jump CJK −3%, kana +0.4%, accent +3% (noise); ASCII looked +10% inlined, but with `run_end` kept out of line both sides measure the same (min 263 against 255 µs), so it is code placement. Kept.

## rim: the Tab model, block operators and Insert mode against the last commit (2026-11-27)

A copy of `HEAD` (9775ae4) and the working tree, both `cargo test --release -p rim` with the same harness (an ignored test: 20000 lines of `line N<Tab>some text here and there M`, min of 7 runs, `ed_new` (190 us) taken off the operations; frames of 120x40 at line 10000; nothing else running; Apple M1 Pro). The working tree holds what is not committed: the Tab model in cells (`Cells`, `Tabs`, `curswant` in cells), the Visual block operators of Neovim (`editor/block.rs`), the cell-wise block highlight, the Insert-mode arrow keys. The harness is not kept in the tree.

| scenario | HEAD | tree, first | tree, now |
|---|---|---|---|
| frame, Normal, 200 frames | 8.8 ms | 13.2 ms | 13.2 ms |
| frame, Visual block, 200 frames | 13.6 ms | 14.4 ms | 14.4 ms |
| typing 3000 chars in one line | 3.3 ms | 25.2 ms | 4.6 ms |
| block `d`, 5000 lines | 6.6 ms | 5.4 ms | 5.3 ms |
| block `I`, 2000 lines | 1.6 ms | 1.6 ms | 1.5 ms |
| block `y` + `p`, 2000 lines | 1.2 ms | 1.0 ms | 0.9 ms |
| block `>`, 2000 lines | 1.0 ms | 1.7 ms | 1.6 ms |

- **Kept: `curswant` taken when used in Insert mode.** `update_curswant` read the line up to the cursor at every key (`cell_range`, `byte_of`: O(column)), so typing in a long line was quadratic: 25 ms for 3000 chars. In Insert mode it is now taken only by `move_vertical` (Neovim sets `w_set_curswant` and takes the value when a command uses it). 25.2 to 4.6 ms.
- **Still slower than HEAD, not fixed:** the Normal frame (+50%: `Cells` and `row_spans` lay out every char of a line with a Tab, where HEAD had the plain ASCII path), typing in a long line (+40%: what else a key does per char, not profiled) and the block shift (`shift_block` builds the new line with `String`s). The block operators are otherwise as fast as HEAD's or faster. Profile with samply before changing any of them.


## `b_last_used`: a clock read after every Normal mode key (rim)

`Editor::key` stores the time in `b_last_used` after each key in Normal mode, as Neovim's `normal_redraw` does at every pass of its
loop (`:ls t` sorts by it). Kept: it is the rule of the C code, and it costs little. `cargo test --release -p rim -- --ignored
--nocapture key_clock_cost`, min of 7 runs of 200000 keys on the Apple M1 Pro: **1073 ns per Normal key, 23 ns for the clock read**
(`SystemTime::now`), 2.1 % of a key. Rejected: reading the clock once per frame (a coarse tick): it would save those 23 ns but a
key typed between two frames would be stamped with the time of the last frame, and `:ls t` of two buffers used inside one frame
would tie where Neovim does not. No A/B against a copy of the previous commit was needed: the call is the only difference and its
cost is measured on its own.

## rim: scanning text into clusters after `^A` and `<80>` became 2 and 4 cells (2026-11-28)

`complex`/`maybe_lead`/`maybe_char` (graphemes.rs) now call the control bytes (below 0x20 but Tab, 0x7f), U+0080-U+009F (lead C2, second
byte below A0) and U+200B-U+200F, U+202A-U+202E, U+2060-U+206F "not simple", so each is a cluster of its own with `transchar`'s width.
`cargo test --release -p rim -- --ignored --nocapture grapheme_scan_cost`, min of 7 runs, Apple M1 Pro, ns per char
(`graphemes::cells` over 160 KB of text), the old predicates against the new ones:

| text | before | after |
|---|---|---|
| ASCII | 3.0 | 3.0 |
| Latin (é, 2-byte lead C3) | 3.8 | 3.8 |
| Latin-1 punctuation (£ ° ¿, lead C2) | 3.6 | 4.85 |
| CJK | 8.7 | 8.9 |

Kept: ASCII, Latin and CJK are the same within noise. Text with U+00A0-U+00BF pays 1.2 ns per char because C2 can no longer be in the "never
complex" lead set of tier 1 (its second byte decides), so a block holding one goes to tier 2. Rejected: nothing else was tried; narrowing
tier 1 to `C2 80-9F` needs the second byte and loses the single compare.

## `chunks_in` / `lines_in`: path kept inline (2026-11-28)
Standalone copy of the previous version (`ChunksIn` with a `Vec<(&Node, usize)>` allocated per call) against the working tree, same bench file (`cargo bench -p piece-tree`, new cases on the fragmented text of "random edits 1k+1k on 10MB", min of 7 runs, binaries run alternately, two rounds). ns per operation.

| scenario | previous | `SmallVec<[&Node; 32]>` | `ArrayVec<&Node, 64>` |
|---|---|---|---|
| `chunks_in` 1 line (random) | 232.6 / 232.0 | 212.6 / 211.6 | 242.5 / 220.1 (previous in that run: 273.5 / 263.9) |
| `lines_in` 50-line windows | 15.5 / 15.4 | 16.3 / 15.1 | 16.9 / 15.9 (previous: 17.1 / 16.2) |
| `chunks_in` 256 KB range | 740.8 / 715.8 | 1090.4 / 1050.0 | 631.7 / 584.6 (previous: 734.6 / 726.2) |

- **Kept: `ArrayVec<&Node, 64>`, nodes only.** No allocation per call, and the offset per entry is gone (a part starts where the previous one ended: one `pos`). 11-17% faster on one line, 14-20% faster on a long range, the windows within noise. `MAX_HEIGHT` is safe: a strict AVL tree of 64 levels needs ~2.7e13 nodes.
- **Rejected: `SmallVec<[&Node; 32]>`.** Equal to `ArrayVec` on one line (-9%) but 45% slower on the long range: every push and pop checks whether the vector spilled to the heap, which a part costs more than the saved allocation.
- `Chunks` (`chunks()`) is unchanged, so the comparison tables are not rerun (`chunks_in` is not in the cross-library harness).

## rim: the tree-sitter folds (2026-11-30)

A timed release run (`cargo test --release -p rim`, a temporary ignored test, since removed): a 25000-line Markdown file (sections of paragraphs), 300 `Gox<Esc>` edits, each followed by `sync_syntax` and `run_scheduled`, Apple M1 Pro.

| variant | 300 edits |
|---|---|
| `'foldmethod'` `manual` (highlight tree only) | 14.6 s |
| `syntax` with a second parser and tree for the folds (first version) | 28.5 s |
| `syntax` with the buffer's own tree, parsed with the line break after the text (kept) | 14.3 s |

The second parse was a real cost (95 ms per edit, the markdown block parser re-parses to the end of a list or a section); sharing the tree removed it. Rejected: a parser of its own for the fold tree (same 100 ms: the cost is the parse, not the parser state). On one 20000-item list the parse of an edit takes 40-100 ms with either tree (the whole list is rebuilt), as Neovim's does.

### The fold tree follows the splices of `on_bytes` (2026-12-01)

The fold copy of the tree used to be edited by `fold_tree_edit`, which rebuilt Neovim's edits from the text diff and a set of hints (`line_del`, `line_add`, `line_join`). It is now edited by the splices of `on_bytes` themselves (`Syntax::splice`, the ones the signs follow; `By` in `sign.rs` carries their bytes). A/B against a standalone copy of the commit before (`git worktree` of HEAD, own target dir, both `cargo test --release -p rim`, temporary ignored test, runs interleaved, min of 5), Apple M1 Pro, per edit `sync_syntax` + `run_scheduled`:

| scenario | before | after |
|---|---|---|
| Markdown 10000 sections (36000 lines), `Gox<Esc>` at 300 places, total per edit | 44.7 ms | 44.8 ms |
| same, `sync_syntax` + `run_scheduled` only | 36.0 ms | 36.0 ms |
| C 22500 lines, `ox<Esc>` at 300 places, total per edit | 4.7 ms | 4.8 ms |
| Markdown, 300 edits then `u` 300 times and `CTRL-R` 300 times, per undo/redo step | 55.0 ms | 55.4 ms |

Equal within the noise. Rejected: **one tree edited by the `X\n` splices of Neovim** (no copy, no merged edit): `sync` 30 -> 66 ms per edit on the Markdown buffer (parse 20 -> 49 ms: tree-sitter takes a line added as `X\n` from the start of the next row about twice as slow as `\nX` after the row above, and a Markdown root has thousands of children that every edit copies and summarizes); touching splices merged into one edit before applying them did not help (the cost is the shape). Rejected: rotating those splices back to `\nX` for the one tree (parse 26 ms) because `changed_ranges` then differs from Neovim's: 2 cases of `foldts2` fail. Kept: the buffer's tree edited by the merged text-diff edit (cheap parse), and the fold copy edited by the splices (what Neovim's own tree is) for `changed_ranges`.

## rim: redraw writes only what changed, locals only where drawn (2026-12-01)

Release build, 100×50 screen, the text of `render.rs` eight times over (480 KB, 9 000 lines) as Rust with syntax on, cursor at line 5000, `Editor::key` then `frame` then `draw` into a `Vec<u8>` (temporary ignored test, removed), mean of 40 rounds. Before: HEAD (`bb1c577`); frame and `draw` are µs, bytes are written by `draw` per frame.

| Scenario | frame before → after | `draw` before → after | bytes/frame before → after |
|---|---|---|---|
| `j`/`k` (relative numbers: every gutter changes) | 80 → 78 µs | 54 → 22 µs | 10 291 → 2 328 |
| type a char in Insert | 1 327 → 955 µs | 56 → 12 µs | 10 218 → 209 |
| `x` | 3 578 → 2 035 µs | 56 → 13 µs | 10 115 → 204 |
| Visual `vllhh` | 78 → 75 µs | 53 → 7 µs | 10 260 → 160 |
| `Ctrl-E`/`Ctrl-Y` (A/B, 3 alternating runs of HEAD and the change, min) | 379 → 274 µs | not measured | 10 273 → 9 896 |
| `Ctrl-D`/`Ctrl-U` (same) | 412 → 289 µs | not measured | 10 066 → 8 690 |
| `x`, same A/B | 3 238 → 1 466 µs | | |

- Before, every frame rewrote all rows (`MoveTo`, clear, every span with its reset and colors): 10 KB per key whatever changed, which a terminal has to parse and paint. Now `draw` keeps the rows it wrote (`Shown`), skips the rows that did not change, and in a changed row skips the spans that both versions share at its start and (when the width between is the same) at its end. The CPU of `draw` was never the cost (55 µs); the bytes are. Kept.
- First version of the locals change made scrolling slower (frame 0.4 → 1.0 ms: the references were resolved again for each new window). **Rejected as it was**; kept with the resolved range padded by twice its length on each side (`refs_in`), which scrolls within it hit. That alone left scrolling 45% slower than HEAD (570 against 390 µs): `colors` asked the highlight query for every definition a use points to (29 distinct ones in a window, ~9 µs each, a `QueryCursor` from the root) on every pass. Their colors are now kept per parse, highlight groups and `Env` (`Syntax::defs`), which also took the work out of HEAD's path: scroll 390 → 275 µs.
- Edit: `syntax_lines` after one inserted char 2.7 → 1.7 ms. `locals` was 0.4 ms of splitting the tree, 0.5 ms of hashing and cache lookup and 1.7 ms resolving every reference of the file; the references are now resolved only for the nodes that meet the drawn bytes, and the hash no longer copies each node's text (`Text::slice`). What remains is the split and the hash (SipHash over the 480 KB, ~0.5 ms): a faster hasher, or reusing the chunks of the untouched nodes, is not done.
- Not done: `event::poll` to skip the frames of keys already waiting (a frame changes state, `update_topline` among it, which the golden corpora compare with Neovim's), a terminal scroll region for `Ctrl-E`, and the cell grid instead of `Span` strings. Grapheme splitting is not in the profile: `frame` of a cursor move is 78 µs for 50 rows.
- `comparison-tables*.md` are not regenerated: the library did not change.

### Scrolling by the terminal (same day)

Same text and screen; `draw` alone, 20 rounds, min of the shapes below. Before: HEAD of the section above (rows that differ written, no scroll).

| Scenario (`ed` has `number` and `relativenumber`) | bytes/frame before → after | `draw` µs |
|---|---|---|
| `^E`/`^Y` | 9 896 → 196 | 69 → 12 |
| `^E`/`^Y` with `nonu nornu` | ~9 900 → 209 | → 11 |
| `^D`/`^U` | 8 690 → 6 191 | 65 → 45 |
| `j`×20 at the bottom | ~2 300 → 2 077 (700 with `nornu`) | → 30 |

- `^D`/`^U` move 25 of 50 rows: the 25 that come in are new coloured text, which is what is left.
- With `'relativenumber'` the number column of every row changes at a scroll, so rows are compared without it and written again after the terminal moved them (~35 bytes a row). **Rejected first**: comparing whole rows found no scroll at all with the default `ed` options.
- **Rejected**: trying every shift `1..h` in both directions: 60 µs per frame whenever many rows changed and none moved (`j`/`k` with `rnu`: `draw` 22 → 82 µs). Shifts now come from the first, middle and last row whose text is not where it was; the first two only missed `^Y` (the rows at the top are the new ones). `draw` for `j`/`k` back to 8-23 µs.
- The earlier mystery of "num+rnu" rows with the same bytes as "nonum" was this: `ed()` already sets `number` and `relativenumber`.

### Cells instead of spans, and scrolling a range of columns (same day)

`draw` now compares a grid of cells (`screen.rs`) instead of rows of spans, and can have the terminal scroll a range of columns (`DECSLRM`) as well as whole rows. Same text and screen (100×50, `render.rs` ×8, Rust syntax, cursor at line 5000), `draw` alone, mean of 40 rounds of the keys of each row, release; "before" is the span version of the two sections above (bytes from its own runs; `draw` µs were measured on the same harness). `margins` is what the terminal answers at start (`probe_margins`); the benchmark has no terminal, and the correctness of the escapes is checked by an emulator in the tests, which is exactly what a real terminal can differ from.

| Scenario | bytes/frame before → after | `draw` µs before → after |
|---|---|---|
| type a char in Insert | 209 → 111 | 12 → 21 |
| `x` | 204 → 49 | 13 → 21 |
| `^E`/`^Y` (default options, `nu rnu`) | 196 → 194 | 12 → 44 |
| `^D`/`^U` | 6 191 → 4 692 | 45 → 62-79 |
| `j`/`k` | 1 780 → 979 (1 043 with margins) | 23 → 28 |
| `j`/`k`, `nonu nornu` | 417 → 574 | 7 → 23 |
| `:vsplit`, `^E` in one window, no margins | not measured (two windows never scrolled) → 3 800 | → 90 |
| `:vsplit`, `^E` in one window, margins | → 251 | → 79 |

- Bytes: typing and `x` write half or a quarter of what they did (the diff is per cell, and a blank tail is one `EL`). A scroll in one of two windows is now 15 times smaller with margins (251 against 3 800 B), and still done without them whenever it saves more than rewriting the other window costs. `j`/`k` with `'relativenumber'` halved; **`j`/`k` without numbers got worse** (417 → 574 B): the cursor line's rows are written whole when its background moves, and the cell version writes each style change as `Reset` + colors where the span version did the same per span, so the gap is the cursor row padding; **not chased**.
- Time: `draw` costs about 20 µs on every frame now (building the grid from the spans and comparing 5 000 cells), against 7-12 µs for the span version that skipped identical rows by comparing `Vec<Span>`. The frame itself is 65-2 000 µs, so it is the bytes that count; **open**: build the grid straight from the layout instead of from spans (the handoff's cell grid), and price scrolls cheaper (`cost` runs the diff of a row for every shift of every rectangle: `^E` is 44 µs, 69 with margins, of which the planning is most; the in-place price is kept per rectangle already).
- Rejected on the way: pricing a row by the cells that match (equal non-blank cells + 12): text lines that differ in a digit (`line 3` / `line 0`) match 5 cells in place, so no scroll ever won (the test document was one of those); the price is now the bytes of the runs the diff would write.
- The number column of a window scrolls apart from its text only where the numbers are a shift of the old ones: lines that wrap break that (a wrapped line has a number on its first row only), which is most of what is left of `j`/`k` in the benchmark text (long Rust lines in 100 columns).
- The second window on the same buffer re-highlights the whole screen each frame (`Syntax::line_colors` keeps one range): `frame` is 1 200 µs with `:vsplit` against 70-220 with one window. Not `draw`; it is item 6 of the handoff and matters more now.

### The TUI of Neovim, ported (same day)

`draw` now tells a port of Neovim's TUI (`tui.rs`, `tui/caps.rs`) which cells changed and which rectangles moved, instead of writing runs itself. Same text, screen and harness as the section above (100×50, `render.rs` ×8, Rust syntax, cursor at line 5000, mean of 40 rounds, release); before = the cell-grid version of that section. Margins: the terminal said yes (`set_margins(true)`), as asked at start by `probe_modes`.

| Scenario | bytes/frame before → after | `draw` µs before → after |
|---|---|---|
| type a char in Insert | 111 → 52 | 21 → 20 |
| `x` (nothing left to delete after the first) | 49 → 0 | 21 → 16 |
| `^E`/`^Y` (default options, `nu rnu`) | 194 → 164 | 44-69 → 46-69 |
| `^D`/`^U` | 4 692 → 3 412 (3 325 with margins) | 62-79 → 105 |
| `j`/`k` | 979 → 903 (848 with margins) | 28 → 42 |
| `j`/`k`, `nonu nornu` | 574 → 462 | 23 → 29 |
| `:vsplit`, `^E` in one window, no margins | 3 800 → 3 504 | 90 → 134 |
| `:vsplit`, `^E` in one window, margins | 251 → 258 | 79 → 73 |
| `:vsplit`, `^D`/`^U`, margins | 3 242 → 2 828 | 97-119 → 164 |

- Bytes: down in every row but one, from what the TUI does that the runs did not: only the SGR that differs from the terminal's state (`update_attrs`), the cheapest cursor move (a `LF` or `CUF` instead of a `cup`), `EL`/`ECH`/`ED` for blank tails, and no write at all of a frame that changed nothing (the cursor move and its shape are written only when they change).
- Time: `draw` got slower for the frames that write much (`^D` 62-79 → 105 µs, `:vsplit` 90 → 134): each capability is expanded by the `terminfo` crate, which parses its format string at every call (a `cup` and the colors of every run), and `plan` still compares cells (65 µs on a frame with several windows). **Open**: precompile the templates of the capabilities used with parameters (`cup`, `setaf`, `setab`, `cuf`...), and drop `plan` when the editor says what it scrolled (phase 2 of the plan).
- **Rejected**: a `HashMap` for the ids of attributes (`Tui::attr_id`): `draw` 20 → 27 µs for typing. The table has tens of entries, and a linear search from the end beats hashing each span.
- Not a measure of speed in a terminal: the terminal parses fewer bytes; the 52 B of typing against the 10 000 B of the first version is what it sees.

### The editor says what scrolled (same day)

`redraw.rs`: the windows and the buffer's log of edits tell `draw` which rectangle scrolled by how many rows, so the cell-comparing `plan` is gone. Same harness (100×50, `render.rs` ×8, Rust syntax, mean of 40 rounds, release, cursor at line 5010), `draw` alone; before = the TUI section above. New rows: `dd` (`ddjjdd`) and `O` (`Oab<Esc>jj`).

| Scenario | bytes/frame before → after | `draw` µs before → after |
|---|---|---|
| `^E`/`^Y` (default options) | 164 → 238 | 46 → 26 |
| `^E`/`^Y`, `nonu nornu` | 129 → 189 | 44 → 23 |
| `^D`/`^U` | 3 412 → 3 569 | 105 → 100 |
| `j`/`k` | 903 → 764 | 42 → 43 |
| `dd`, `O` | not measured (the rows below were written) → 393, 331 | → 34, 30 |
| `:vsplit`, `^E`, margins | 258 → 218 | 73 → 50 |
| `:vsplit`, `^E`, no margins | 3 504 → 4 644 | 134 → 130 |

- `plan` is gone (20-65 µs a frame), and `draw` of a scroll is half. Bytes of `^E` are a little more (the whole window, gutter included, scrolls, and the digits that changed are written: Neovim's way); `:vsplit` without margins writes more (the region of the window is invalid and drawn again from the grid, as Neovim's TUI does, not the cells that changed); WezTerm answers yes for margins.
- `frame` is now the cost: 340-440 µs for `^E`, 1.0-1.5 ms after an edit (tree-sitter), 1.4-2.6 ms with `:vsplit` (the second window on the same buffer draws the same highlights again). **Open**: the rest of `win_update`.

### Colors and locals kept per line and per window (same day)

`Syntax::line_colors` kept the colors of the last range of lines asked for, and `refs_in` the references of the last range of bytes, so a scroll, or a second window on the buffer asking other lines, missed every frame. Now each line is kept (`LineColors`: a `HashMap` of lines, 4096 at most, by parse, groups and `Env`) and 4 ranges of references (`LocalsCache::resolved`). `Editor::frame` alone, release, 100×50, `render.rs` ×8 with Rust syntax, cursor at line 5010, mean of 40 rounds; before = the section above.

| Scenario | `frame` µs before → after |
|---|---|
| `^E`/`^Y` | 350 → 80 |
| `j`/`k` | 77 → 80 |
| `^E` in the other of two windows | not measured → 84 |
| `:vsplit`, `^E`/`^Y` | 1 450-1 790 → 153 |
| `:vsplit`, `j`/`k` | 1 430-1 620 → 161 |
| `:vsplit` and `:split` (3 windows), `^E` | not measured → 181 |
| `:vsplit`, type a char | 2 100-2 900 → 1 285 |
| type a char (one window) | 960-1 300 → 1 007 |

- A scroll highlights only the lines that come in, in one query per run; the second window no longer evicts the first one. What is left of the 1 ms of an edit is tree-sitter (the parse, then the locals of the nodes the edit changed: handoff, item 4).

### Rows built by runs of style (same day)

Where `Editor::frame` spends its time (a temporary `Instant` for each phase of `window_rows_once`, release, 100×50, `render.rs` ×8 with Rust syntax; `^E`: 87 µs, `j`/`k`: 96 µs): `row_spans` 58-63 µs, the number column 3, `row_signs` 1, `syntax_lines` 1-2, the layout of the rows 3-4. A cache of rows (Neovim's `w_lines`/`UPD_*`) would save at most the 60 µs of `row_spans` and needs every input of a row (text, colors, matches, selection, signs, folds, number, options) to invalidate it: **not done**. The cost was the per-cluster work of `row_spans` (a `graphemes::cells` step, the style closure and a `String` push for each char), so a row of printable ASCII is now built by runs of one style (`ascii_row_spans`, `style_run`), checked against the per-cluster build on 20 000 random rows.

| Scenario | `frame` µs before → after |
|---|---|
| `^E`/`^Y` | 80 → 37 |
| `j`/`k` | 80 → 39 |
| Visual `vlllhhh` | not measured → 36 |
| `:vsplit`, `^E`/`^Y` | 153 → 105 |
| `:vsplit`, `j`/`k` | 161 → 105 |

- What is left of a `:vsplit` frame is more than twice the single window's although each window is half as wide: the other window is drawn through `with_window` (it swaps the buffer and the window in and out) and its rows are laid out again; not looked at.
- `frame` is now a few tens of µs for what moves the cursor or scrolls; an edit costs ~1 ms, all of it tree-sitter (handoff, item 4).

### The edit path of tree-sitter (same day)

After an edit the locals of the whole file were queried again: the chunk cache missed for nearly every node, because it was keyed by `Node::id`, which is the address of the node in its parent's children array, and an edit makes the parser copy that array along the path to the edit, so every sibling of the path got a new id (the root has hundreds of children). Now the key is the kind, length, xxh3 hash of the text (the pieces streamed, no copy) and shape of the node; the outer scopes of a node are shared by its siblings (`Rc<[Range]>`), the comment kinds are looked up once per kind, `resolve` stops past the bytes drawn, and the colors of the definitions drawn come from the capture that was already made. `Editor::frame` after one edit, release, 100×50, `piece-tree/src/tree.rs` ×22 (500 KB of Rust, a file that does not change with the code), cursor at line 2010, mean per key of 80 rounds; before = a copy of `HEAD` (`679a8e2`) built the same way.

| Keys | `frame` µs before → after |
|---|---|
| `ix<Esc>` | 979 → 529 |
| `x` ×8 | 955 → 261 |
| `ddp` | 1 589 → 846 |
| `oab<Esc>` | 1 517 → 962 |
| `^E`/`^Y` | 200 → 31 |

Per `x` (200 in a row, the phases timed by a temporary `Instant`, µs): the hash of the nodes 1 944 → 72, `refs_in` 2 111 → 196, `line_colors` 2 174 → 252, the parse 632 (unchanged), the split of the tree 109 → 95. **Rejected**: foldhash over `Text::slice` (the node's text contiguous): 2 ms a frame once the text is fragmented by many edits (a node across pieces is copied); an xxh3 stream over the pieces costs nothing.
- What is left is the parse (~500 µs, tree-sitter's own: the root has hundreds of children and its array is rebuilt and balanced), then the split of the tree (~100 µs) and the highlight query of the visible bytes (~50 µs).
- A benchmark trap met on the way: the first text was `render.rs` ×8, a file that changed with the work; a stray `ab` typed at line 5010 of a later version made the parser's error recovery take the whole file (65 000 children at the root, 25-60 ms a parse) and looked like a regression of the code. The benchmarks of the edit path use a file that is not edited.

### The rows of the last frame drawn again (same day)

`redraw.rs` already maps the rows of a window's last frame to the rows it shows now; the text of a row (what `row_spans` made) is now kept in it and used again when the line, its colors (the same `Rc` from `Syntax::line_colors`) and its matches are the same. `Editor::frame` alone, release, 100×50, `piece-tree/src/tree.rs` ×22 with Rust syntax, cursor at line 2010, mean of 80 rounds; before = the section "Rows built by runs of style" on the same file.

| Scenario | `frame` µs before → after |
|---|---|
| `^E`/`^Y` | 36 → 30 |
| `j`/`k` | 38 → 31 |
| Visual `vlllhhh` | 36 → 31 |
| `:vsplit`, `^E`/`^Y` | 105 → 92 |
| `:vsplit`, `j`/`k` | 105 → 98 |

- As the measure said before building it, the saving is small: a row of text costs 12 µs of the 36 µs of a frame since it is built by runs of style, so a cache of rows saves about a third of that and its clone of the spans takes some back. It is kept because a row of text is the one part of a frame that grows with the window (a 200-row terminal) and because the test that compares the frames with and without it covers many more cases of what a row depends on than the golden corpora do.
- What is left of a frame: `window_rows` 30 µs (row text 12 before this, number column 3, layout 3, the rest `update_topline` and the scroll state), and with `:vsplit` the status line of the other window, **22 µs** (`build_stl_str_hl` each frame), more than its rows (15 µs); the assembly of the frame (grid, sort, flatten) ~35 µs with two windows. **Open**: a status line kept while what it shows is the same, and the assembly of the frame.

### The status line and the assembly of the frame (same day)

A sampling profile of a `:vsplit` frame (macOS `sample`, 3 s) showed ~400 samples in `open`, `stat`, `fstat`, `fcntl` and `close`, nearly all under `Buffer::path_name` → `shorten_fname` → `std::env::current_dir()`: `getcwd` opens the directory on macOS, and the status line (`%f`) did it for each window at each frame: **63% of the status line**, not the Vimscript expressions of the default format (3.5 µs a window). The directory is now asked once (`buffers::cwd`). Then the status line is kept per window as Neovim does (`StlCache`). `Editor::frame` alone, release, 100×50, `piece-tree/src/tree.rs` ×22 with Rust syntax (a file that does not change), cursor at line 2010, mean of 80 rounds of `^E`/`^Y` (`j`/`k` the same within 3 µs); before = the section above.

| Windows | `frame` µs before → after | status line (current / other window) µs |
|---|---|---|
| 1 (no status line) | 30 → 26 | - |
| 2 (`:vsplit`) | 104 → 58 | 25 / 23 → 10 / 1 |
| 3 (`:vsplit` and `:split`) | 122 → 57 | 25 / 45 → 10 / 1 each |

Steps, kept and **rejected**:
- `getcwd` once: a window's status line 23 → 8 µs (of which the two expressions of the default format 3.5). Kept; it was the largest single cost found by the profile and not the one the plan assumed.
- The status line kept per window (`StlCache`): the window that is not current 8 → 1 µs; the current one is made again when its cursor moves (as in Neovim, for the ruler), 10 µs. The first key compared `Options` as they are: it missed at every frame because `Options` holds the height and 'scroll' of whichever window of the buffer was looked at last (a scratch that changes with the order of the windows); those two fields are now left out of the comparison. Kept.
- Assembly: a row with one segment (a window with nothing beside it) is moved, not copied (`flatten` 4-7 → 0-3 µs), the segments of a row have a capacity, and `Tui::attr_id` remembers the last attributes it was asked for (~1 µs). Kept.
- Not done: the padding of the rows of a window with several (`str_width` of each span, 4-5 µs), `Ui::new` (1 µs) and `fill` (~17 µs of `draw`: it writes ~5 000 cells, what the grid costs; skipping the rows that did not change needs the editor to say which, i.e. the `UPD_*` flags that the section on the rows of the last frame left out).

### Rows that did not change are not built (same day)

`frame()` hashes the spans of each row of each window and says which rows the terminal already has in their place (after the scrolls); `draw` copies those cells instead of building them (`fill`) and comparing them. `tree.rs` ×22 with Rust syntax, 100×50, release, cursor at line 2010, mean of 80 rounds, `draw` alone and `frame` alone in µs; the same build with and without the flags (`Shown::no_skip`). `ed()` has `number` and `relativenumber`, as the user's setup.

| Scenario | `draw` all rows → skipping | `frame` (with the hashes) |
|---|---|---|
| `^E`/`^Y` | 17 → 7 | 26 → 30 |
| `j`/`k` (relative numbers: every row changes) | 45 → 43 | 26 → 30 |
| Visual `vlllhhh` | 14 → 5 | 26 → 29 |
| `:vsplit`, Visual | 22 → 5 | 61 → 63 |
| `:vsplit`, `^E` (no margins) | 119 → 103 | 61 → 65 |
| `:vsplit` and `:split`, `^E` | 72 → 55 | 63 → 60 |
| `:vsplit` and `:split`, `j`/`k` | 40 → 30 | 62 → 62 |

- Kept: `draw` is 8-17 µs cheaper wherever rows stay as they are (a scroll, a selection, a cursor that moves inside a line, typing in a window beside another one), and the hashes cost ~3 µs of `frame` in every frame. With `relativenumber` a `j`/`k` changes the number column of every row, so no row is skipped and the frame is 3 µs dearer: **a net loss of ~3 µs for the most common movement with that option**. Rows whose text is the same but whose number column changed could be skipped for the text part only; not done.
- **Rejected on the way**: hashing the spans with xxh3 through `#[derive(Hash)]` (a `write` for each field): 4 µs of `frame`; a word-at-a-time mix with the style in two words (`row_hash`): ~3 µs. A constant hash gives 26 µs, which is what the frame would cost with no flags.
- Not a measure of what the terminal sees: the bytes are the same with and without the flags (a skipped row is one the comparison would have found equal).

### `rnu` and the capability strings (same day)

The first version of the skipped rows lost ~3 µs for `j`/`k` with `'relativenumber'` (every number changes, so no row was skipped). Two changes: the gutter and the text of a row are hashed apart, and when only the gutter changed the text cells are copied (`Same::Text`, `SkipRun`: the spans and columns after the number column); and a sampling profile of that loop showed the capability strings (`Caps::format` + the crate's `expansion::parse` + the allocations around them) as much as `draw` itself, so they are compiled once to a small program (`tui/expand.rs`) with the crate as the oracle in the tests. Same harness (`tree.rs` ×22, 100×50, release, mean of 80 rounds, `ed()` has `number` and `relativenumber`), `draw` and `frame` in µs:

| Scenario | `draw` all rows → skipping | `frame` | before this step (`draw`) |
|---|---|---|---|
| `j`/`k` | 31 → 23 | 33 | 46 → 39 |
| `:vsplit`, `j`/`k` | 37 → 22 | 65 | 52 → 37 |
| `^E`/`^Y` | 17 → 6 | 32 | 17 → 7 |
| Visual | 14 → 5 | 31 | 14 → 5 |
| `:vsplit`, Visual | 23 → 5 | 66 | 22 → 5 |

- `j`/`k` with `rnu` was `frame` 26 + `draw` 45 = 71 µs before the skipped rows, and is 33 + 23 = **56 µs** now (-21%); the compiled programs alone took `draw` of the same loop from 46 to 31 µs with every row built.
- The crate and the specification differ in three places and the programs follow the specification (as Neovim's `terminfo_fmt` does): `%2d` pads with spaces (the crate with zeros), `%c` is one byte (the crate makes a UTF-8 char above 127) and `%!` of zero is 1 (the crate gives 0). The tests compare the other strings (the ones of the TUI, the `sgr` of xterm with nine parameters, an else-if chain, and the strings of the entries of the machine's database where there is one) with the crate on many parameters.
- Checked by hand to fail the tests: the gutter taken as the same when only the text is; the width of the gutter not compared (a new test: `a_number_column_of_another_width_does_not_leave_the_text_of_the_rows_before`).



### Copied columns are not compared, one `Drawn::index` (2026-12-03)

With `relativenumber` a `j`/`k` changes the gutter of every row and `fill` copies the text cells from the screen (`Same::Text`), but `draw` then compared those cells again with the screen, column by column (`runs`), though they are equal by construction. `runs` takes the `SkipRun` columns of the row (`Frame::skips`, the ones `fill` copied) and goes past them. `window_rows_once` also built `Drawn::index` (a `HashMap` of one entry per screen row) twice per window and frame, once for the rows used again and once for the scroll; it is built once now. Same text and screen as above (`tree.rs` ×22, Rust syntax, 100×50, release, `frame` and `draw` timed apart, min of 9 rounds of 1600 keys, the three runs of each side alternated against a worktree of `HEAD`):

| Scenario | `draw` before → after | `frame` before → after |
|---|---|---|
| `j`/`k` with `rnu` | 23.1 → 14.9 | 34.0 → 32.8 |
| `j`/`k`, no numbers | 8.9 → 8.8 | 30.3 → 29.4 |
| `^E`/`^Y` | 6.3 → 6.2 | 33.1 → 32.4 |
| `:vsplit`, `j`/`k` | 22.4 → 16.5 | 74.5 → 69.4 |
| `:vsplit` and `:split`, `j`/`k` | 17.1 → 14.1 | 75.7 → 70.9 |
| `x` (the parse dominates) | 4.9 → 4.8 | 483 → 497 (noise) |

- Kept: `j`/`k` with `rnu` is 33 + 15 = **48 µs** (56 before), `:vsplit` 86 µs (97). Where the rows are skipped or none is copied nothing moves.
- Where the 23 µs went (`Instant`s around the phases, then removed): `fill` 3.4, the comparison with the screen ~6, `raw_line` ~5, the rest (scrolls, `flush`) ~6. The `fill` of ~17 µs the handoff had is for frames whose rows are not skipped, not for `rnu`.
- Tests: `rows_the_frame_says_are_the_same_are_the_same_cells` counts the columns not compared (`screen::UNCOMPARED`, over 100 000) and `runs_do_not_compare_the_columns_that_were_copied_but_the_ones_next_to_them` puts a difference in the cell next to each end of a copied range. Checked by hand to fail: skipping every column of a row with a copied run (the differential test), a range that ends one column late or starts one early (the unit test); the differential test alone does not see the last two, because the cell next to a copied range is the same in all its scenarios.
- **Rejected:** removing the padding of a window beside another (`" ".repeat` and `str_width` of every span in `frame()`): the next window's segment starts where the spans of this one end, so the padding is what puts it there, and `str_width` already has an ASCII path; it is 4-5 µs and would need a span that says "n blank cells" (`Style` change in every consumer). `cursor_goto` sending `CR` and then `cup` stays as Neovim's. Not touched: the status line and `window_rows` outside the rows (~10 µs each; no hot spot in the `sample` of `j`/`k`: `draw` 17%, `memmove`, `malloc`/`free`, SipHash of the `Drawn::index` map next).

### Locals queried only up to the window (2026-12-04)

`local_chunks` split and hashed the whole file though `resolve` stops at the end of the bytes drawn. It takes `upto` now: only the nodes that start before it are split, hashed and queried (`split` stops at the first child past it). `Syntax::refs_in` asks for the end of the range it resolves and, when a later range reaches past what the chunks hold, makes them again with `upto` at least doubled (a scroll down a big file pays a few times, not at every screen). The chunk cache is cleaned (`retain(seen)`) only when it holds more than `2 × seen + 64` entries: a prefix does not see the tail, and dropping it would query it again at the next extension. Injection layers pass the end of their range. Release, 100×50, `piece-tree/src/tree.rs` ×22 (500 KB of Rust), cursor at line 2010, best of 5 rounds of 20 iterations, A/B against a worktree of `HEAD` (`5561256`), two alternated runs:

| Scenario | before | after |
|---|---|---|
| `ix<Esc>` (µs, `feed` + `frame` + `draw`) | 2227-2250 | 1830-1937 |
| `^E` | 65-66 | 65-66 |
| `jjjjkkkk` | 56-57 | 56-57 |
| `^E` ×10 | 185-187 | 194-198 |

- `ix<Esc>` is 14-18% faster; the scrolls do not change, and ten `^E` in a row cost ~4% more (the chunks are made again past `upto` now and then).
- Test: `chunks_up_to_a_byte_resolve_the_references_before_it_as_all_of_them_do`.
- Profile after the change (`sample`, `ix<Esc>`, 2537 samples a frame): `ts_parser_parse` 55% (C), `highlight` 33% (`captured` ~12%, `local_chunks` ~12%, `resolve` ~7%), the rest of `window_rows_once` ~12%. `split` fell from ~10% to ~3-4% of a frame. `captured` is 210 of its 223 samples inside `ts_query_cursor_next_capture` (C): our `sort_by_key` and `fill` are ~5.
- **Rejected:** keeping the colors of the lines an edit did not touch (`changed_ranges` plus a remap of the lines an edit moves), to skip the highlight query on the 50 lines of the window after each edit. At most ~12% of a frame (~220 µs of 1.9 ms), and a wrong color (a string or comment spanning lines, a node outside the changed ranges) is a visible bug in a core feature. Not worth the risk.

## Small costs of an edit frame (not measured, removed by construction)

Four allocations or repeated walks seen in the profile of an edit frame, each ~3% or less, were removed without a new A/B (no number to claim; the `^E`/`j`/`k` frames are the same code path):

- `Editor::ensure_syntax` compared the grammar name through a `String` made at every frame; it compares the `&str` and allocates only when the grammar changes.
- `Lang::capture_styles` looked up every capture name in the highlight groups at each `highlight` call; the result is kept in the `Lang` for the last highlight generation and `Env`.
- `row_signs` collected the signs of a row into a `Vec` even when there were none; it allocates after the first hit.
- A closed-fold check and `fold_info` of the same line were two descents of the fold tree in `window_rows`; `fold_and_info` does both in one (`FoldState::has_folding` already returned both).

Left: `rel_lnum` with folds (O(distance to the cursor), as `get_cursor_rel_lnum`) and the scan of all signs of a buffer per row (no index; a buffer with many signs would need one).

## Chunks of the injected layers are kept

`Syntax::highlight` ran `local_chunks` with an empty `ChunkCache` for each layer at each call, so every scroll and every frame after an edit queried the locals of all the layers again. They are kept now by grammar (`Syntax::layer_chunks`, same key as the main tree's: kind, length, xxh3 of the text), cleared past 4096 chunks of a grammar. Test: `injections_highlight_fenced_code_and_inline_text` (a second highlight adds no chunk). Measured (release, 200 Markdown sections each with a Rust fence, `highlight` of 3 KB windows at 200 places, the cache kept against emptied before each call, two rounds each): 645-662 µs against 844-861 µs a call, ~23% less. A Rust file has no layers: nothing changes for it.

## Parse budget and styles of ASCII lines

- **Kept: a parse budget of 8 ms a frame** (`Syntax::sync_within`, `parse_until`, `Editor::parse_budget`). Not a speed gain: it bounds a frame when the parse is long (error recovery of a broken 500 KB file took 25-60 ms a parse), drawing from the edited tree and resuming in the next frame. Ordinary parses (~500 µs for 500 KB of Rust) never meet it. Tests: `a_parse_out_of_time_is_resumed_by_the_next_frame` (budget zero; its mutation without `Parser::reset` in `Syntax::edit` fails: a parser resumed over edited text gives another tree).
- **Kept: ASCII lines take their styles byte by byte** (`line_styles`): no grapheme walk when `line.is_ascii()` (a cluster is a byte; a line never holds `\r\n`). 2000 lines of Rust, release, 3 rounds: 634-1047 µs against 103-130 µs (~6x; per line 0.33 µs to 0.05 µs, so ~14 µs less in a frame after an edit with 50 lines). Test: `line_styles_are_per_cluster_and_the_ascii_path_gives_the_same`.
- **Not done:** styles per cluster straight from the captures (`captured` still allocates `range.len()` styles first): `captured_with` was ~12% of an edit frame, almost all in `ts_query_cursor_next_capture`, not in the allocation.

## `Drawn::index` as a sorted vector (2026-12-04)

- **Rejected:** `Drawn::index` (one entry per screen row, SipHash `HashMap<RowKey, usize>`, next in the `sample` of `j`/`k`) as a `Vec<((line, sub), row)>` sorted by key (stable sort, `dedup_by_key` keeps the first row, `binary_search_by_key` to look up). Same text and screen as above (`tree.rs` ×22, Rust syntax, 100×50, release, `rnu`), `frame` alone, min of 9 rounds of 1600 keys, 3 runs of each side alternated against a worktree of `HEAD`: `jjjjkkkk` 32.3-32.5 µs against 32.8-33.1, `^E`/`^Y` 32.4-32.9 against 32.3-32.6, `:vsplit` `jjjjkkkk` 60.6-61.3 against 60.8-61.5, `:vsplit` `^E`/`^Y` 62.3-62.8 against 62.8-64.0. At most 0.7 µs (~1-2%), inside the noise between runs: not kept. All 709 tests passed with it.

## The gutter scrolled alone with `'relativenumber'` (2026-12-04)

- **Kept:** with a terminal that has left and right margins (`DECSLRM`), a window whose cursor moved `d` rows without the text scrolling has its gutter columns scrolled by `d` (`redraw::gutter_shift` votes the shift from the gutter hashes and the cursor row of the last frame; `PaneRect::gutter_shift`; `draw` calls `grid_scroll` on the gutter columns and `rotate`s them). `same_rows` takes the shift: a row is `Same::All` when its gutter is the one that was `d` rows above, `Same::Text` when only the text is. Without margins nothing changes (flags and `draw` agree through `Tui::scrolls_columns`; `draw` clears the flags of a pane it cannot scroll). Neovim does not do this.
- Same text and screen as above (`tree.rs` ×22, Rust syntax, 100×50, release, `rnu`, `jjjjkkkk`, min of 9 rounds of 1600 keys, 3 runs of each side alternated against a worktree of `HEAD`):

| `j`/`k` with `rnu` | `draw` µs | bytes/frame | `frame` µs |
|---|---|---|---|
| one window, margins | 14.3-14.5 → 11.8-11.9 | 1 036 → 853 | no change |
| `:vsplit nowrap`, margins | 14.9 → 8.2-8.6 | 776 → 439 | no change |
| one window, no margins | 14.4-14.5 → 14.4-14.6 | 1 036 → 1 036 | no change |
| `:vsplit` (wrapped lines), margins | 15.8-16.1 → 15.9-16.1 | 1 054 → 1 054 | no change |

- The last row: in a window of 50 columns lines wrap, a `j` moves the cursor by 2 rows over a wrapped line and the continuation rows have no number, so the shift does not hold (`moved` does not beat `stayed`) and nothing is scrolled: as before.
- Checked by hand to fail `a_gutter_scrolled_alone_leaves_the_screen_the_frame_says`: the flags made without the shift, and the terminal scrolled one row too many. `a_gutter_that_moved_with_the_cursor_is_found_and_its_rows_are_the_same_after_it` holds the unit logic.

## `rim`: tree-sitter captures and extmarks by priority (2026-12-18)

The colors of the highlighter kept by priority (`Syntax::highlight_bands`, `LineBands`) so that an extmark's `hl_group` goes between captures by `priority_internal`. In-process A/B, a temporary `#[ignore]` test against a worktree of the commit before (same profile, `fastdev`, alternating, 5 runs of each, every run the min of 7): an `Editor` of 120 x 50 with 'syntax' on pages down 60 times (`Ctrl+F` and a frame), over `editor/ex.rs` (Rust), the same with an extmark `hl_group` of priority 105 on every line (1 800 marks), and a Markdown file of 400 sections with a Rust code block each (injected layers). Apple M1 Pro.

| Case | before (median, min) | after (median, min) |
|---|---|---|
| Rust | 28.85, 27.78 ms | 29.09, 28.26 ms |
| Rust, a mark on every line | 357, 353 ms | 261, 256 ms |
| Markdown with injections | 10.91, 10.48 ms | 11.02, 10.92 ms |

- Kept: Rust and Markdown inside the noise (the runs of one build spread over ±3%); the marks 27% faster (`line_marks`: the marks of each visible line found once, where the frame went over every mark of the buffer for each line, twice).
- The steps that got there, each measured: the first version kept a band per tree and per priority, the bands of the injected layers as long as the whole range (8 MB a layer for 256 KiB): Markdown +5%, the marks +7%. Then the bands of a layer were kept from where they start (`SpanBands`), and the lines of each band found once (`band_lines`; the first try scanned every band for every line): Markdown still +5%. The bands of one priority are one for a line (a mark is never between them): Markdown even. One band over the whole line is read as it is and `LineBands` is `None` for the main tree at priority 100: Rust +1% (noise). A layer of the priority of a band of the main tree is combined into it (`highlight_bands`), as the layers were before.

## rim: conceal-aware 'wrap' (Neovim 0.13 reflow of extmark-conceal)

`ONLY=long python3 -I tools/feel_check.py <now> <before>`: "before" is `9b7bf98` (before the reflow) built `--release` in a worktree, "now" the working tree on `9526f4a` plus the fixes of the `linebreak`/`showbreak` Tab at a row start; M1 Pro, one run of the script (its min of runs), nothing else running.

| case | now | before |
|---|---|---|
| wrap 2MB line: type 300 at start | 143 ms | 125 ms |
| wrap 2MB line: type 40, one at a time | 40 ms | 51 ms |
| wrap 2MB line: x at start, 40 one by one | 16 ms | 17 ms |
| wrap 2MB line: $ 0 x40 | 2 ms | 2 ms |
| wrap 50KB x200: x at start x100 | 39 ms | 38 ms |
| wrap 50KB x200: j x150 | 45 ms | 49 ms |
| wrap 50KB x200: ^E x300 | 84 ms | 83 ms |

Kept. Without 'conceallevel' (these cases) the new code costs `line_has_extconceal` (two option reads) per line laid out and one branch per cluster in `Cells::place`. Two typing cases moved in opposite directions, by 14% and 22%; with no profile, the 14% on "type 300 at start" is taken as noise. The tree-sitter conceal of a line is cached per parse (`Syntax::conceals`); a line with extmark-conceal skips the ASCII fast paths of `Rows` and rebuilds its rows at each edit. The cross-library tables were not re-run: the library is untouched.
