# rim redraw performance: handoff (2026-12-01)

State of the redraw/render optimization work and what is left. Numbers and the kept/rejected steps of the work already done are in [docs/guides/benchmarks.md](docs/guides/benchmarks.md) ("rim: redraw writes only what changed, locals only where drawn"); this file is the plan for the rest.

## State

Uncommitted in the working tree (nothing was committed or pushed): `editor/screen.rs` (new), `render.rs`, `syntax.rs`, `syntax/query.rs`, `editor.rs`, `editor/windows.rs`, `main.rs`, tests, `docs/reference/{rim,syntax}.md`, `docs/guides/benchmarks.md`. `cargo test -p rim` (552) and `cargo clippy --workspace --all-targets` are clean. `tools/pty_check.py` was **not** run on a real terminal.

Done:

- `draw` diffs a grid of cells against `Shown` (what the terminal shows), writes only the runs that differ, scrolls rectangles (rows, or column ranges with `DECSLRM`), synchronized update, cursor hide/shape only when needed. Typing, `x`, Visual: ~10 KB → 50-110 B per frame; `^E`: 9.9 KB → 0.2 KB.
- `locals` split into `local_chunks` + `resolve(chunks, want)`: references resolved only for the drawn bytes (range padded 2x each side, `Syntax::refs_in`/`LocalsCache`), node hash streams `Text::chunks_in` instead of `Text::slice`, definition colors kept per parse/groups/`Env` (`Syntax::defs`). `x` frame 3.2 → 1.5 ms, scroll 390 → 275 µs.

## How to measure (the harness was removed from the repo)

Temporary `#[ignore = "benchmark"]` test in `editor/tests.rs`, run with `cargo test --release -p rim -- --ignored --nocapture <name>`:

- Text: `include_str!("render.rs").repeat(8)` (480 KB), `ed(&src)`, `feed(&mut e, ":syntax on\n:set ft=rust\n5000G")`, `e.frame(100, 50)` first.
- Per key: time `feed`, `e.frame(100, 50)`, then `draw(&f, &mut shown, &mut Vec)` with one `Shown` kept across keys (`shown.margins = true` to price a terminal with `DECSLRM`); report µs and `sink.len()` per frame. Scenarios: `jjjjkkkk`, `^E`/`^Y`, `ix<Esc>`, `x`, `vllhh<Esc>`, `^D`/`^U`.
- A/B against HEAD: `git worktree add <scratchpad>/base HEAD`, append the same test, alternate base/mine 3 times, take the min. There is no `.cargo/config.toml` here, so builds are the same.
- Per-phase timing: temporary `Instant`s + `eprintln!` in `Syntax::highlight`, `query::locals/colors`; restore the file afterwards.
- `ed()` already sets `number` and `relativenumber`: the "num+rnu" and "nonum" rows of the first run were the same case. Use `:set nonu nornu` for the plain one.

## Left to do, by expected impact

1. ~~Row shifts in `draw` (scroll)~~ **Done**, then redone as a cell grid with scrolls of column ranges (`editor/screen.rs`: `Grid`/`Cell`, `runs`, `cost`, `plan`, `evaluate`, `Writer::scroll`; `DECSLRM` used only with `RIM_MARGINS=1` (`main::margins_wanted`): **it broke WezTerm** (it answers `CSI ?69$p` yes, then clears past the margin and wipes the other window; a screenshot of two windows with `rnu` showed stale cursorline-coloured blocks and cut text), so the startup probe was removed; `Term` emulator and `draw_scrolls_*` tests in `editor/tests.rs`; numbers in `benchmarks.md`). **Not tried on a real terminal**: run rim in WezTerm and Ghostty (`:vsplit`, `^E` in one window, `j`/`k` with `rnu`) without margins to check the full-row scroll, then with `RIM_MARGINS=1` in terminals known to honor `IL`/`DL` inside margins (xterm, foot, iTerm2?), and note the result in `limitations.md`. Left from it: `draw` costs ~20 µs a frame (grid build + compare; was 7-12): build the grid from the layout, not from spans; `plan` is 20-60 µs on a scroll (`cost` per row per shift); the number column of wrapped lines is not a shift; the cursor line's row is written whole when its background moves (`jk` without numbers 417 → 574 B); the second window on one buffer re-highlights each frame (item 6, `frame` 1.2 ms with `:vsplit`).
2. **Everything that writes to the terminal outside `draw` must call `invalidate_screen()`**, or the diff shows stale rows. Today only `:redraw` does. Audit: `read_clipboard` (OSC 52 query), anything that leaves the alternate screen (suspend, shell commands that show output, `:!`), `Event::Resize` (handled by size in `render`), `set_mouse` (does not touch the screen). `CTRL-L` is not bound to a redraw in `Editor::key`: check what Neovim does and bind it.
3. **Main loop (`main.rs:87-115`): one frame per event.** With a paste or key repeat a frame is built per key. Drain `event::poll(Duration::ZERO)` before `render`, capped at a few ms. `frame()` mutates state (`update_topline`, `comp_botline`), and the golden corpora compare with Neovim, so skipping frames must not skip those updates: only the build of `Frame` + `draw` can be skipped, not `window_rows`' state changes. Also cache `terminal::size()` (an ioctl per frame) from `Event::Resize`.
4. **Edit path of tree-sitter (`x` is still 1.5 ms against 78 µs for a move).** Per edit `local_chunks` still costs: tree split ~0.4 ms, SipHash of 480 KB ~0.5 ms (use `foldhash`, already in `Cargo.lock` as 0.2.0, or skip the hash for nodes whose `id` and byte range are unchanged and the tree reported no change there with `changed_ranges`), `HashMap` rebuild in `resolve` for the definitions. Idea: keep the chunks per version incrementally (only nodes in the edit's changed range are re-split and re-queried); keep `visible` (definitions seen by later nodes) per chunk.
5. **Layers (injections) have no cache**: `Syntax::highlight` runs `local_chunks` with `ChunkCache::new()` for each layer on every call (markdown, HTML). Keep a `ChunkCache` and a `LocalsCache` per layer, keyed by layer id + version.
6. **Colors are per byte, then per cluster, whole window or nothing.** `captured` makes `vec![None; range.len()]` (12 B/byte, up to `MAX_HL` 256 KiB), `line_colors` converts it to a `Vec` per cluster per line and caches it only for the exact same `lines` range, so scrolling one line recomputes the whole window. Better: per-line cache keyed by (version, generation, env) that computes only new lines (`QueryCursor::set_byte_range` over the missing range), and colors as `(Range, Style)` spans per line with `partition_point` lookup in `style_at` (as `matches` already does).
7. **O(h²) and O(n·rows) per frame.** `rel_lnum` with folds is O(distance to cursor) per row (one `has_folding` per step): make it incremental over the rows of the frame. `row_signs` scans all signs of the buffer per row: index signs by row (sorted `Vec` + `partition_point`). `has_folding` and `fold_info` are two tree descents for the same line, but `Fold::has_folding` already returns both (`fold.rs:212`).
8. **Frame allocations** (`render.rs`): a `String` per `Span`, a `Vec` per row, `grid` → sort → flatten in `frame()`, `format!`/`repeat` for the gutter per row, `fillchar()` scanning `'fillchars'` 3-4 times per row, `str_width` recomputed (cursorline padding, linehl, multiple windows), `transchar` called twice per cluster in `row_spans` (and it allocates a `String`). A reusable cell grid (`Vec<Cell>` kept between frames, diffed directly) would remove most of it and make `Shown` cheaper (no `Span` clones: `shown.rows[y] = spans.clone()` copies every changed row today). Profile first; after items 1-6 this may be small.
9. **Small**: `ensure_syntax` allocates `filetype::grammar(..).to_string()` every frame; `capture_styles` does a string lookup per capture on every `highlight` call (cache by `generation`/`env` next to `Syntax::defs`); the parse is synchronous with no budget (`Parser::set_timeout_micros`/progress callback) on huge files or the first parse.

## Not worth it (measured or checked)

- Grapheme splitting: `graphemes.rs` already has SIMD-friendly runs, ASCII/CJK fast paths and lazy `Rows`; a cursor-move frame is 78 µs for 50 rows. Not in any profile.
- CPU of `draw` itself: 55 µs before the diff. The cost was the bytes the terminal had to parse.
- Padding the resolved range more than 2x: 2x and 40x gave the same scroll time (all hits).

## Rules to remember when continuing

- Docs change with the code (`AGENTS.md`): `docs/reference/rim.md` (rendering), `docs/reference/syntax.md`, `benchmarks.md` with kept **and rejected** attempts, `ARCHITECTURE.md` if `Frame`/`Shown` change shape. A new `unsafe` needs a Miri-reaching test (none was added so far).
- Library coverage stays 100% (`piece-tree` did not change, so `comparison-tables*.md` are not regenerated).
- Tests that call `draw` need a `Shown` (`Shown::default()` for a first frame); tests of the diff and the scrolls are `draw_writes_only_the_rows_that_changed`, `draw_scrolls_*` and `margin_reply_is_read_once_the_attributes_answer` in `editor/tests.rs`.
- Never commit without asking.
