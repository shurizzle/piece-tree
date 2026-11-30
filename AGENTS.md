# AGENTS.md

Instructions for coding agents working in this repository.

## Orientation

1. Read [ARCHITECTURE.md](ARCHITECTURE.md) first (short).
2. Fetch only the doc you need from [docs/README.md](docs/README.md); it maps each topic to one file.
3. Code is the source of truth; if a doc disagrees with code, fix the doc in the same change.

## Commands

```sh
cargo test -p piece-tree                       # library tests (~3 s debug)
cargo test --release -p piece-tree             # same tests, optimized
cargo clippy --workspace --all-targets         # must be clean
cargo +nightly-2026-11-20 llvm-cov -p piece-tree --lib --branch --show-missing-lines   # coverage
cargo +nightly-2026-11-20 miri test -p piece-tree --lib   # unsafe checks (~4 min)
cargo +nightly-2026-11-20 miri test -p rim                # rim's unsafe: the reader_*, rc and env_is_set_and_removed tests run (~15 s)
cargo bench -p piece-tree                      # benchmarks, min of 7 runs
cargo build --release -p piece-tree --example profile && samply record target/release/examples/profile typing   # profile
cargo run -p rim -- [file | -]...
cargo build --release -p rim --no-default-features --features lang-rust,lang-markdown   # only those built-in grammars (tests need the default features)
python3 -I tools/pty_check.py target/debug/rim      # terminal side in a real pty: mouse reporting, clipboard read
python3 -I tools/digraphs.py <neovim>/src/nvim/digraph.c > crates/rim/src/editor/digraphs/table.rs   # regenerate the digraph table
python3 -I tools/keycodes.py <neovim>/src/nvim > crates/rim/src/editor/script/keytable.rs   # regenerate the key names and modifier table
python3 -I tools/highlight.py <neovim> [nvim] > crates/rim/src/editor/hltable.rs   # regenerate the highlight groups, their init commands and the color names
python3 -I tools/viewopts.py [nvim] > crates/rim/src/editor/viewopts.rs   # regenerate what `:mkview` writes for the local options of a fresh buffer
tools/grammars.sh [dir] [lang...]            # build tree-sitter grammars + queries for rim (default ~/.config/rim)
cargo test -p rim                          # editor tests (keys, frames, submodule units)
python3 -I tools/golden_summ.py out.txt [N]   # shortest failing sequences of a corpus (`RIM_GOLDEN_SHOW=1 cargo test -p rim <name>_cases > out.txt 2>&1`)
python3 -I tools/vimscript_oracle.py       # re-record Neovim's output for crates/rim/src/editor/script/cases/*.vim (needs nvim; only when cases change)
```

## Rules

- **Always update the docs with every change.** Any addition or change to code, behavior, API, tests, commands, limits or design updates the affected files in `docs/`, `ARCHITECTURE.md` and this file **in the same change**. New topics get their own file under `docs/` and a row in `docs/README.md`. A change without its doc update is incomplete.
- **Library coverage stays at 100%** of lines, functions and branches (`--branch`). New code ships with tests in the same change. The only accepted residue is per-instantiation regions of generic `?` paths (see [docs/guides/testing.md](docs/guides/testing.md)).
- **Dependencies are welcome** when they are the best tool. House choices: `parking_lot` for every `Mutex`/`RwLock` (never `std::sync` locks), `memchr` for byte searches, `str_indices` for char counting and char-to-byte lookups. Reach for `aho-corasick` for multi-pattern search, and similar well-known crates, instead of hand-rolling. Test randomness currently uses `test_util::Rng` (fixed seeds).
- Keep the invariants listed in ARCHITECTURE.md. Any new tree-producing code must be exercised under `tree::check`.
- Never break persistence: `Piece` and `Node` have no interior mutability; a `Chunk` only ever writes past its published end, under its lock. The in-place edits (`tree::extend_in_place`, `tree::insert_mut`, `tree::delete_mut`, behind `Text::insert_mut` / `delete_mut`) go through `Arc::get_mut` (typing: the chunk is appended to only after the whole path is known to be unique) or `Arc::make_mut` (a shared node is cloned, never changed); a new in-place operation needs a differential test against the persistent one with versions kept alive.
- **`unsafe`** is allowed for performance (it lives in `chunk.rs`, `newlines.rs`, one `from_utf8_unchecked` in `eol.rs::normalize_owned`, and in rim the grammar loading of `editor/syntax/lang.rs`, the copy-free parse callback of `editor/syntax.rs` `set_env` of `editor/script.rs`, `strcoll` of `editor/collate.rs`, `localtime_r`/`strftime` of `editor/undo.rs` and `rc.rs`). Every `unsafe` block and `unsafe impl` has a `// SAFETY:` comment; every `unsafe fn` has a `# Safety` section. Any change touching `unsafe` code or the invariant it relies on must pass Miri.
- In `rim`, every test is `#[cfg_attr(miri, ignore = "…")]` except the ones that reach its `unsafe` (`reader_*` in `editor/syntax/tests.rs`, `rc::tests` in `rc.rs`, `env_is_set_and_removed` in `editor/script.rs`); a new `unsafe` in `rim` gets such a test, one that needs foreign code (`dlopen`, C) says so in its ignore reason.
- Under Miri, only tests that reach `unsafe` in a way no other Miri test does run: oracle tests of safe logic (regex, batch strategies, char metrics, history) are `#[cfg_attr(miri, ignore = "<reason>")]` with the reason naming what covers their `unsafe` part, and heavy tests that do reach it are scaled (see testing.md). In coverage-counted files (`src/*.rs`), scale with `#[cfg(miri)]`/`#[cfg(not(miri))]` consts, not `if cfg!(miri)`, which leaves a dead region.
- **Keep [docs/guides/comparison-tables.md](docs/guides/comparison-tables.md) current.** Every change that can move performance (hot-path library code, `unsafe`/SIMD, the allocator, profiles, dependencies, the harness) ends with a fresh cross-library run and the regenerated file **in the same change**, next to the A/B numbers in `benchmarks.md`: in the [`piece-tree-bench`](https://github.com/shurizzle/piece-tree-bench) repository run `PIECE_TREE_PATH=<this checkout>/crates/piece-tree tools/run.sh <dir>` (it measures the working tree, committed or not; without the variable it measures the GitHub revision pinned in the harness's `Cargo.lock`) with nothing else running (3 runs per corpus and allocator, ~25 minutes), then `python3 -I tools/tables.py <dir> <path of the file>`. A run on Linux x86_64 goes to [docs/guides/comparison-tables-linux.md](docs/guides/comparison-tables-linux.md) instead, with the host as third argument of `tables.py` (it defaults to the Apple M1 Pro); refresh whichever platform you measured on and say in `benchmarks.md` which one was not re-run. Never edit the tables by hand; a change whose numbers are not in the file is incomplete.
- Performance claims need numbers: A/B against a standalone copy of the previous version built the same way (never the workspace against a copy: code placement alone moved reads by 20%), keep a change only if it beats the noise, and record kept **and rejected** attempts in [docs/guides/benchmarks.md](docs/guides/benchmarks.md). Profile with samply before guessing.
- `vendor/regex-cursor` is upstream 0.1.5 plus the patches listed in its `PATCHES.md`, wired in with `[patch.crates-io]`. Keep the diff minimal and documented, never lint or reformat it, and drop it once upstream has the fix.
- Release and bench profiles use fat LTO and `codegen-units = 1`. `-C target-cpu=native` lives only in the untracked `.cargo/config.toml`; never commit it.
- Public APIs take **byte offsets** and assert char boundaries and bounds with messages containing `out of bounds`, `invalid range` or `char boundary` (tests match on them).
- English only in code, comments and docs.
- Known limits use the comment form `// shortcut: <limit>, <when to upgrade>`; list new ones in [docs/reference/limitations.md](docs/reference/limitations.md).
- Comments explain *why*, not *what*.
- Test modules for large files live in `src/<module>/tests.rs`; small modules keep inline `#[cfg(test)] mod tests`.
- Differential tests assert O(n) model checks per step: keep step counts moderate (see testing guide) so the suite stays under a few seconds.
- Do not commit, push or rewrite history without explicit approval from the user.

## Layout cheat sheet

| Need | File |
|---|---|
| Chunk storage, `unsafe` | `crates/piece-tree/src/chunk.rs` |
| SIMD newline index, `unsafe` | `crates/piece-tree/src/newlines.rs` |
| Pieces, balancing, split/join | `crates/piece-tree/src/tree.rs` |
| Public text API | `crates/piece-tree/src/text.rs` |
| Line endings | `crates/piece-tree/src/eol.rs` |
| Undo/redo, writing | `crates/piece-tree/src/document.rs` (versions; the editor's undo steps, entries and messages: `crates/rim/src/editor/undo.rs`) |
| Regex search/replace | `crates/piece-tree/src/search.rs` |
| Benchmarks | `crates/piece-tree/benches/bench.rs` |
| Editor | `crates/rim/src/editor.rs` + `editor/*.rs` (`comments.rs` 'comments'/'formatoptions': `get_leader_len`, `get_last_leader_offset`, `skip_comment`; buffers and background save, `bufdel.rs` `:bdelete`/`:bwipeout`/`:bunload` (`do_bufdel`, `close_buffer`, `empty_curbuf`), `arglist.rs` the argument list (`:args`, `:next`, `##`), `script/expand.rs` `ExpandOne` and wildcards, `script/bufline.rs` and `script/bufinfo.rs` (`setline`, `getbufline`, `getbufinfo`, `getwininfo`, `getbufvar`...), windows and split layout, messages (kinds, history, hit-enter), command line (cursor editing, history, completion), command-line window, mouse, expressions, digraphs, grammar, modelines (`modeline.rs`), word classes (`wordclass.rs`: `utf_class`, `words.rs`: `fwd_word`/`end_word`/`bck_word`/`bckend_word`), Visual block operators (`block.rs`: `block_prep` and the block branches of `ops.c`/`register.c`), grapheme columns and line indexes, motions, objects, search, ex ranges and line commands, `:s`, registers, options, highlight groups (`:highlight`), Vimscript (`script.rs` statements, variables, `:let`, `:echo`, `:execute`; `script/` values, `typval.rs` (conversions), `expr.rs` (`eval.c`), `lval.rs` (lvalues, `:let` targets), `funcs.rs` function table, `printf.rs`, and ports of Neovim: `cmdline.rs` where commands end, `docmd.rs` `do_cmdline`/`do_one_cmd`/`:source`, `cstack.rs` blocks and loops, `heredoc.rs` here documents, `evalvars.rs` `%`/`#`/`<cword>`... in file names and the modifiers `:p :h :t :r :e :~ :. :s` (`eval_vars`, `modify_fname`, `expand_filename`), `sentence.rs` the motions `(`, `)`, `{`, `}` and `current_sent`, `objects.rs` `current_word`/`current_par`/`current_block` (`textobject.c`), `topline.rs` the top line of a window and the cursor cell (`update_topline`, `scroll_cursor_*`, `curs_columns`, `cursor_correct`, `scroll_redraw`, `pagescroll`, `H`/`M`/`L`, `zt`/`zz`/`zb` of `move.c` and `normal.c`), `windows.rs` `Split::win_equal` (`win_equal_rec` of `window.c`), `frames.rs` the frame tree (`frame_setheight`, `frame_new_height`, `winframe_remove`, `command_height`...), `changemarks.rs` `'[`, `']`, `'.` and file marks, `append.rs` `:append`/`:insert`/`:change`, `userfunc.rs` user functions (`:function`, calls, `:return`), `range.rs` line ranges, `exnames.rs` the command table of Neovim, `keycodes.rs` + `keytable.rs` key names and numbers (`<F1>`, `<S-Tab>`; generated by `tools/keycodes.py`), `options.rs` `:set` (`do_set`, `stropt_get_newval`, `showoptions`); file names (`~`/`~user`/`$VAR` in `expand_env`, `E79`), the last line break of a file (`read_doc`, `ML_EMPTY`, `'endofline'`/`'fixendofline'`/`'binary'`, `:e` that reads again the file it holds); `cases/*.vim` + `*.golden` + `golden.rs` the differential tests (about 119000 cases in 160 corpora: `abort`, `append`, `append.typed`, `args`, `bar`, `bigword`, `block`, `block2`, `block3`, `bufarg`, `call`, `call.typed`, `call2`, `callname`, `cmd`, `const`, `const.typed`, `curswant`, `cwempty`, `defer`, `dictfunc`, `double`, `edge`, `excur`, `execute`, `expr`, `extreme`, `fmarks`, `fname`, `funcref`, `funcs`, `function`, `function.typed`, `heredoc`, `heredoc.typed`, `insarrow.typed`, `lambda`, `let`, `limits`, `linecmd`, `lock`, `lock2`, `jumps`, `marks`, `marks2`, `mixed`, `motions`, `normcur`, `putdot.typed`, `range`, `smarttab`, `sort`, `sortretab`, `subg`, `tabs`, `triple`, `try`, `try2`, `trycall`, `typed.typed`, `valid`, `vartabstop`, `visual2`, `winmarks`, `winview`, `topline`, `layout`, `saveview`, `scroll`, `page`, `sidescroll`, `editview`, `scrolljump`, `inactive`, `countins`, `wheel`, `splitmove`, `cmdheight0`, `smoothscroll`, `wordclass`, `cpon`, `lastst`, `lastst3`, `undo`, `undo2`, `undo.typed`, `typedstate.typed`, `undoline`, `undolevels`, `undoflags`, `undosub`, `buffers`, `evalvars`, `evalvars2`, `buffuncs`, `buffers2`, `buffers3`, `buffers4`, `hidden`, `bufdel`, `windows`, `expandone`, `arglist`, `evalvars3`, `cmdarg`, `bufopts`, `escapes`, `readerr`, `bufline`, `bufinfo`, `tick`, `nul`, `bufvaropts`, `wincell`, `sfname`, `bufwin`, `match`, `changelist`, `setreg`, `setlocal`, `file`, `transchar`, `set`, `buftype`, `winfix`, `gscreen`, `wrapkeys`, `fold`, `fold2`, `fold3`, `fold4`, `fold5`, `fold6`, `fold7`, `fold8`, `fold9`, `fold10`, `foldmark`, `comments`, `lineops`, `sol`, `force`, `visfold`, `vput`, `diffput`, `objects`, `fcs`, `fdtlist`, `blob`, `blob2`, `blob3`, `blobargs`, `winargs`, `morefuncs`, `highlight`, `system`, `mpjson`, `colors`, `verbose`, `mkview`, `arglocal`, `sign`, `signedit`, `argidx`, `textoff`; a new builtin gets its cases in `funcs.vim`; the generated corpora are plain files now, add the new function to them by hand); Vimscript must match Neovim's source, never guesses), layout (wrap rows), render; CLI/terminal, init file and OSC 52 query in `main.rs`) |
| Signs | `crates/rim/src/editor/sign.rs` (`:sign`, `sign_*()`, the splices of the signs and their undo, the sign column spans; `docs/reference/signs.md`) |
| Views | `crates/rim/src/editor/session.rs` (`:mkview`, `:loadview`, `put_view`, `put_folds`, `makeset` over `viewopts.rs`, `:doautocmd`/`:doautoall`) |
| Folds | `crates/rim/src/editor/fold.rs` (the tree, `fold.c`), `foldops.rs` (the editor side) and `fold_iems.rs` (`foldUpdateIEMS`: indent, expr, marker); see `docs/reference/folds.md` |
| Reference counting, `unsafe` | `crates/rim/src/rc.rs` (the string of Vimscript values, `RcStr` in `editor/script/value.rs`, is `Rc<str>` of this module; `rc::format` builds one from format arguments; `Rc::<str>::from_utf8_lossy` decodes bytes; `Rc<T, A>`: `std::rc::Rc` without `Weak`, one strong count, `Rc<str>` in the same allocation; `RcString<A>`: the full stable API of `String`, growable, becoming an `Rc<str>` without copying its text) |
