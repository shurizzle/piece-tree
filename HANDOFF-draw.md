# rim rendering: handoff (2026-12-04)

Where the redraw/render rewrite is, how to measure it, and what is left. The numbers and the kept/rejected steps are in [docs/guides/benchmarks.md](docs/guides/benchmarks.md) (the sections from "rim: redraw writes only what changed" to "Rows that did not change are not built"); this file is the map and the plan.

## State

- `cargo clippy --workspace --all-targets` is clean and `cargo test -p rim` passed in full (609) before the last change (the cursor shapes of Replace, operator pending and the command line, `parse::op_pending`, with their tests and docs): that change is **uncommitted** and the full suite was **not** run after it (only the tests it touched). Run it first. The rest is committed by the user (last commit `6d8eeae`); nothing was pushed. Check `git status` before anything.
- `tools/pty_check.py` passes (its mouse check now looks for `?1002h/l`, its status check for `1,1`). The whole engine was tried by hand in **WezTerm** after the margins fix (`:vsplit`, `^E`, `j`/`k` with `rnu`); the later changes (editor-driven scrolls, caches, status line cache, skipped rows, partial skips with `rnu`, `smkx`/bracketed paste/mouse written by rim, `'guicursor'` shapes, `Se` on exit) were tried by the user by hand on 2026-12-03 and work: start, cursor shape per mode (bar in Insert, block in Visual and `:`), arrows, paste in Normal/Insert/Visual/`:` (no extra indent), mouse on and off, clean exit. Not tried: tmux/screen (the `Ss`/`Se` and `smkx` of their entries), Apple Terminal, Linux. With `mouse=` the wheel still moves the cursor: it is the terminal's alternate scroll (arrows), as in Neovim.
- Two tests compared a frame with one made a moment later and failed at times on the clock (`N seconds ago` of the undo message); they normalize it now (`age_free`, and the last row in `rows_drawn_again_…`). Do the same for any new differential test that shows an undo message.
- The user wants rim's rendering to **copy Neovim** (its TUI, its redraw triggers); where Neovim does not do better, do not invent. Staleness of untracked state in a status line (`%{g:x}`) was decided **as Neovim** (shows at the next marked redraw or `:redrawstatus`).

## What was done, by area

**Terminal side: a port of Neovim's TUI (v0.12.6).** Parameter strings are compiled by `editor/tui/expand.rs` (follows terminfo where the crate differs: `%2d` pads with spaces, `%c` is a byte, `%!` of 0 is 1). `editor/tui.rs` is `tui/tui.c` + `ugrid.c` (`UGrid`, `update_attrs`, `cursor_goto`, `print_cell`, `clear_region`, `set/reset_scroll_region`, `grid_scroll`, `raw_line`, `invalidate`, `flush`, `flush_buf`); `editor/tui/caps.rs` is `terminfo_start`, `patch_terminfo_bugs` and `augment_terminfo` over the `terminfo` crate (database by `$TERM`, built-in xterm entry as fallback, `Env` for the terminal-specific patches); `main::probe_modes` asks DECRQM 69 (left and right margins) and 2026 (synchronized output) with DA1 as the sentinel, 300 ms, not on Apple Terminal (`RIM_MARGINS=0|1` forces the margins). **WezTerm keeps the margins when `?69l` is sent**: Neovim's `reset_scroll_region` sends `CSI 1;W s` first and so does `tui.rs`; the emulator `Term` of the tests keeps the margins when the mode is off (`Term::sticky`) and the differential test fails without it.

**Glue: `screen.rs`.** `draw(&Frame, &mut Shown, out)`: `Shown` is the cell grid of what the terminal shows (Neovim's default grid) plus the `Tui`; `draw` makes the cells of the frame (`fill`), tells the TUI the scrolls (`grid_scroll`) and the lines that changed (`raw_line`, by `runs` with a gap of 4), and flushes. `Shown::no_skip` (test hook) builds and compares every row.

**The editor says what scrolled (`editor/redraw.rs`).** Each window keeps `Drawn` (a `(line, sub-row)` key per screen row, the buffer, the text, the log position, geometry, `TextRow`s); each buffer keeps a `ChangeLog` of the lines its edits replaced (`change_of` combines the edits of one call, up to 128); `Drawn::index`/`scroll_from` vote the distance the rows that stayed moved by, and `frame()` puts it in `PaneRect::scroll`. A wrong hint is harmless: `draw` still compares the frame with the grid, like Neovim's `grid_put_linebuf`.

**Rows.** `row_spans` builds a row of printable ASCII by runs of one style (`style_run`, `ascii_row_spans`); the text of a row is kept per window (`TextRow`) and used again when its line, colors (`Rc::ptr_eq` of `LineStyles`) and matches are the same. **Unchanged rows are not built by `draw`**: `frame()` hashes the spans of each row (`redraw::row_hash`), `redraw::same_rows` says which rows the terminal already has in their place after the scrolls, `Frame::same`; valid only for the frame drawn right after the one the flags were made against (`Frame::seq`/`base_seq` against `Shown::drawn_seq`), for a quiet frame (a command line, a message or a menu over the windows makes every window forget its hashes), and when the screen was not cleared and the colors did not change in that `draw`; rows on the cursor line are never skipped. The gutter and the text of a row are hashed apart: a row of which only the number column changed (**`'relativenumber'` on every `j`/`k`; the user uses `rnu`**) copies its text cells (`Same::Text`, `Frame::skips`, `SkipRun`), so `j`/`k` with `rnu` is 56 µs of frame + draw instead of 71.

**Terminal modes, cursor and paste.** `TerminalGuard` writes `Caps::enter_leave` (`smcup`, `smkx`, `?2004h` in; `?2004l`, `cnorm`, `Se`, `rmkx`, `rmcup` out); the mouse is `?1002h?1006h` (`mouse_out` in `main.rs`, as `tui_mouse_on`); crossterm only reads the input (feature `bracketed-paste`). `Event::Paste` → `Editor::paste_text` (`editor/paste.rs`, `vim.paste` in one call: Insert at the cursor, Normal as charwise `p` ending on the last char, Visual replaces the selection, `:` takes the first line; checked against `nvim --headless`). `'guicursor'` (`editor/cursor.rs`, `parse_shape_opt`): `Frame::shape` is the `DECSCUSR` number of the mode (`n v i r c ci cr o`, picked in `frame()` as `cursor_get_mode_idx`; the command line is a block at its end and a bar inside the text, as Neovim), `Tui::set_cursor_shape`. `&t_Co`, `&term`, `&ttytype` and every `t_xx` are read (`eval_option`, `get_tty_option`); `:let` of them does nothing.

**Status line.** The cost was `getcwd` (`shorten_fname` → `current_dir()`: macOS opens the directory), now `buffers::cwd` (per thread, asked again by `:cd` and by a new `Editor`). Each window keeps its last status line (`StlCache`, `stl.rs`) and makes it again when something it shows changed (a snapshot compare: format, width, buffer id/`changedtick`/name/modified, cursor, `top`/`botline`, mode, Visual anchor, pending keys, recording, all options, highlight generation). Neovim has **no** cache of the result: it marks a window (`w_redr_status`) and makes the line again (read in `drawscreen.c`; the files of the triggers were partly summarized by an agent, `grep -nE "redraw_buf_status_later|status_redraw_all|status_redraw_curbuf|redraw_statuslines|w_redr_status|kOptFlagRedrStat"` on a checkout would confirm). `:redrawstatus` is for the windows of the current buffer, with `!` all (`Editor::redraw_status`); `:redraw` all.

**tree-sitter.** Locals resolved only for the bytes drawn (`resolve(chunks, want)`, ranges kept per window: `LocalsCache::resolved`), colors kept per line (`LineColors`: each line once for every window and scroll), the chunk cache keyed by kind, length, xxh3 of the text (streamed) and shape instead of `Node::id` (the address of the slot in the parent's children, which an edit changes for all siblings), `resolve` stops past the drawn bytes, definition colors from the base capture.

## Numbers (release, 100×50; see `benchmarks.md` for each)

| | start | now |
|---|---|---|
| bytes per key (type a char, `x`, Visual) | ~10 000 | 50-110 |
| bytes for `^E` | 9 900 | ~130 |
| `frame`, 1 window, `^E`/`j`/`k` | 350 (with colors, per scroll) | 26-30 µs |
| `frame`, 2-3 windows | ~1 500 | 57-65 µs |
| `frame` after an edit, 500 KB of Rust | 979-1 589 | 529-846 µs (the parse is ~500 µs) |
| `draw`, `^E` / Visual / `j`k` with `rnu` | 46-69 / 14 / 45 | 6 / 5 / 23 µs |

## Left to do

Nothing here is blocking; the rendering engine is at the point where more work gives little. In order of value:

1. **Small gaps in what was added**:
   - focus reporting is on (`?1004h`, `InEvent::Focus`, `Editor::focus`) but runs nothing: rim has no autocommands;
   - `'guicursor'`: `ve`, `sm`, `t` are not read (no `'selection'`, showmatch flash or terminal buffers), nor percentages, highlight groups and blink timings (blinking is on when `blinkon` is not 0);
   - no streamed paste phases (Replace mode paste now splices lines as `vim.paste`; `:let &t_Co`/`&term` do nothing in headless Neovim too, so rim is the same);
   - `Ctrl-Z`/`:stop`/`:suspend` and `:!cmd` (on a pipe, as Neovim) exist (2026-12-03, `TerminalGuard::suspend`, `Editor::take_host_request`, `tools/pty_check.py`); `:{range}!cmd` (a filter, `do_filter`) does not. Not tried by hand in a real terminal, tmux or screen.
2. **Costs seen and left**: `window_rows` outside the rows ~10 µs (`update_topline`, the scroll state), the status line of the current window ~10 µs (made again when the cursor moves, as in Neovim), the padding of the rows of a window beside another (4-5 µs), `fill` in `draw` (~17 µs when rows are not skipped: ~5 000 cells), `cursor_goto` sends `CR` and then `cup` to column 0 on the same row (copied from Neovim). A gutter that scrolls apart from the text with `'relativenumber'` was asked for once; Neovim writes the digits that changed instead, and rim copies the text cells of such rows (`Same::Text`).

## Not worth it (measured or checked)

- Keeping line colors across edits (`captured` is ~12% of an edit frame, all in `ts_query_cursor_next_capture`): a wrong color is a visible bug for at most ~220 µs; rejected, see benchmarks.md "Locals queried only up to the window".
- Grapheme splitting (`graphemes.rs`: SIMD-friendly runs, ASCII/CJK fast paths, lazy `Rows`): not in any profile.
- A cache of whole rows of Neovim's kind (`UPD_*`, `w_lines`, a `ScreenGrid` per window): the rows are 12 µs of a 36 µs frame, so it saves at most the gutter and the layout (~10 µs) for the price of tracking every input of a row; the text of the row and the skipped rows took the part that pays.
- `HashMap` for `Tui::attr_id` (SipHash on tens of entries is slower than the search; an ultimo-usato memo is what stayed).
- foldhash over `Text::slice` for the chunk hash (copies a node across pieces: 2 ms a frame once the text is fragmented).
- Padding the resolved range of the locals more than 2x: no difference.
- One frame per queued event in `main.rs` (a frame is 30-100 µs; rim keeps up with key repeat and a paste is one event). Skipping frames would need the per-command `update_topline`/`validate_cursor`/`comp_botline` of the current window split out of `frame()` (as `redraw_cmd` does), because the golden corpora compare the scroll position after each command. Only if a profile of a real burst (mouse wheel, `:normal` from a mapping) shows frames.

## How to measure, and traps met

- A temporary `#[ignore = "benchmark"]` test in `editor/tests.rs`, run with `cargo test --release -p rim -- --ignored --nocapture <name>` (remove it after). Text: **`include_str!("../../../piece-tree/src/tree.rs").repeat(22)`** (500 KB of Rust that does not change with the work), `ed(&src)`, `feed(&mut e, ":syntax on\n:set ft=rust\n2000G10j")`, `e.frame(100, 50)` first; per key time `feed`, `e.frame`, `draw` into a `Vec<u8>` with one `Shown`; scenarios `^E`/`^Y`, `jjjjkkkk`, `ix<Esc>`, `x`, `ddp`, `oab<Esc>`, `vlllhhh<Esc>`, with `:vsplit` and `:vsplit` + `:split`. `ed()` sets `number` and `relativenumber`; use `:set nonu nornu` for the plain case; `Shown::set_margins(true)` prices a terminal with `DECSLRM`.
- **Do not use `render.rs` (or any file the work edits) as the benchmark text**: a stray `ab` typed at line 5010 of a later version made the parser's error recovery take the whole file (65 000 root children, 25-60 ms a parse) and looked like a regression of the code.
- A/B against a clean copy: `git worktree add <scratchpad>/base HEAD`, append the same test, alternate runs; remove the worktree after (`git worktree remove --force`). **Never `git stash` to get a baseline**: the work is uncommitted and a stash of some files takes all of it (it was popped at once, nothing lost, but it is not safe).
- Profiling: `cargo test --release -p rim --no-run`, run the test binary in a loop test, `sample <pid> 3 -file out.txt` (macOS), read "Sort by top of stack". It found `getcwd` in the status line and the `Node::id` cache misses; per-phase `Instant`s in a `thread_local` are the other tool (restore the file afterwards).
- `cp` is an interactive alias here: use `command cp -f`, or a loop of mutation checks blocks on the prompt.
- The Neovim sources: `https://raw.githubusercontent.com/neovim/neovim/v0.12.6/src/nvim/` (`tui/tui.c`, `tui/ugrid.c`, `tui/terminfo.c`, `drawscreen.c`, `statusline.c`); download with `curl -fsSL` into a scratch directory. The local runtime docs are in `/opt/homebrew/Cellar/neovim/0.12.6/share/nvim/runtime/doc/` and `nvim --headless --clean -c '…'` answers option questions.

## Rules to remember

- Docs change with the code (`AGENTS.md`): `docs/reference/rim.md` (Rendering), `statusline.md`, `syntax.md`, `limitations.md`, `testing.md`, `benchmarks.md` with the kept **and rejected** attempts, `ARCHITECTURE.md` if the shape of `Frame`/`Shown`/modules changes. A new `unsafe` needs a Miri-reaching test (none was added). Library coverage stays 100% (`piece-tree` did not change).
- A hint that `draw` corrects (a scroll) can be wrong and harmless; a flag that makes `draw` skip work (`Frame::same`) cannot: it needs the differential test, a counter that proves it is used, and a mutation that makes the test fail.
- Tests that call `draw` need a `Shown` (`Shown::default()` is an xterm; `Caps::builtin_for(&Env{..})` for another terminal). The tests of this work: `draw_*`, `rows_drawn_again_from_the_last_frame_are_the_rows_made_from_scratch`, `rows_the_frame_says_are_the_same_are_the_same_cells`, `rows_a_frame_calls_the_same_hold_only_for_the_frame_drawn_before_it`, `status_lines_kept_from_the_last_frame_are_the_ones_made_from_scratch`, `redrawstatus_makes_the_status_lines_of_the_current_buffer_and_with_a_bang_all`, `deleted_and_inserted_lines_and_folds_scroll_the_rows_below`, `editor/redraw.rs`, `editor/tui/tests.rs`, `editor/tui/caps.rs`, `an_edit_keeps_the_chunks_of_the_nodes_it_did_not_touch`.
- Never commit, amend, push or rewrite history without asking.
