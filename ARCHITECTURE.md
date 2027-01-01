# Architecture

A text buffer for editors that combines two published designs:

- **Persistent piece tree** (Cameron DaCamara, *fredbuf*): edits return a new immutable tree that shares structure with the old one, so undo/redo and snapshots are just root pointers.
- **Per-buffer line break cache** (VS Code text buffer, 2018): each chunk of text stores the offsets of its `\n`, so line queries never scan text.

The tree is a **join-based AVL** instead of a red-black tree. Edits are one persistent path copy (`join` doubles as the rebalancer), and range deletes across pieces use `split` + `join2`, so there are no red-black delete cases. Text lives in **append-only chunks**; typing extends the last piece instead of creating one per keystroke. See [docs/design/decisions.md](docs/design/decisions.md).

## Workspace

```
Cargo.toml                 workspace (resolver 3, edition 2024)
crates/
  piece-tree/              library (memchr, str_indices, triomphe, regex-cursor), 100% test coverage
    src/
      lib.rs               public re-exports + crate docs (doctest)
      chunk.rs             Chunk: append-only bytes + newline cache, one allocation (unsafe)
      chunk/tests.rs
      newlines.rs          SIMD newline offsets for owned chunks (NEON / SSE2 / portable SWAR, unsafe)
      tree.rs              Piece, Node, join/split (persistent AVL)
      tree/tests.rs
      text.rs              Text: immutable value, public queries and edits
      text/tests.rs
      eol.rs               LineEnding, detection, normalization (+ tests)
      document.rs          Document: undo tree of Text versions, groups, edit log, output EOL
      document/tests.rs
      search.rs            Regex, TextCursor, find_iter/find_from(_until)/find_iter_in/rfind_before(_until)/replacement_at/replace_all/replace_matching
      search/tests.rs
      test_util.rs         deterministic LCG and random text (cfg(test))
    benches/bench.rs       benchmarks (harness = false)
    examples/profile.rs    long single-scenario loops for samply
  rim/                 minimal vim-like terminal editor (termina (the parser of the terminal's input), calloop (the event loop), rustix (termios, select, poll), dumpster (cycle-collecting `Gc` for Vimscript Lists and Dictionaries), stacker (grows the stack for nested `:source`/`:execute`), tree-sitter + libloading + the grammar crates of the common languages (cargo features `lang-*`), unicode-width, unicode-segmentation, memchr, str_indices, base64, rustix on unix, mimalloc as global allocator)
    src/main.rs            CLI (`-d`, `-i` ShaDa, `-p[N]` tab pages, files), background detection (`detect_background`, `E1568`, mode 2031), terminal guard, OSC 52 and mode queries
    src/evloop.rs          the event loop (calloop: the tty, SIGWINCH, a ping when a write ends, the deadlines of the editor, of its timers (`Editor::timer_wait`, `Editor::run_timers`) and of a lone `ESC`, and the job events woken through `Editor::set_waker` (`Editor::run_jobs`); `Editor::idle` after 1 s without events; `key_reader`: the nested wait of `getchar()`; while input waits it calls `Editor::settle` instead of drawing a frame, for at most `MAX_SKIP`)
    src/input.rs           the bytes of the terminal parsed by `termina` into key and mouse events, and cut into the pieces of a bracketed paste (`tui/input.c`: phases 1, 2, 3 or -1) and the replies of the terminal (`TermResponse`, mode reports, theme updates); `Input::flush` after `'ttimeoutlen'`
    src/keys.rs            the key and mouse types (termina's) under the names the editor uses
    src/term.rs            the tty, raw mode, the size of the window (termios)
    src/tty.rs             the thread that reads the tty where the poller cannot take it (`select(2)`, on hold during a terminal query)
    src/editor.rs          Editor state, modes, edits, undo (`editor/undo.rs`: headers and entries of Neovim's `undo.c` over `Document` versions; `editor/cmdatom.rs`: the origin of the user action for `uh_cursor`), operators, `:s`, save/reload (+ editor/tests.rs)
    src/editor/            virttext.rs (virtual text and lines of extmarks), diff.rs + diff/update.rs + diff/linematch.rs (diff mode: `diff.c`, `linematch.c`, `nvim -d`; docs/reference/diff.md), xdiff.rs (port of `src/xdiff`, the line diff of diff mode), script/extmarkapi.rs (extmark API: `nvim_buf_set_extmark()` and relatives, marks follow edits), topline.rs (`move.c`: `update_topline`, `curs_columns`, scrolling, the `w_valid` flags, the wheel), frames.rs (`window.c`: the frame tree of the layout), buffers.rs (Buffer, :e/:b/:ls, 'hidden'/'bufhidden' and unloaded buffers, background :w), bufdel.rs (`:bd`/`:bw`/`:bun`: `do_bufdel`, `close_buffer`, `empty_curbuf`), arglist.rs (the argument lists, global and per window: `:args`, `:arglocal`, `:next`, `:argadd`, `##`), session.rs (`:mkview`, `:loadview`), stl.rs (`statusline.c`: `build_stl_str_hl`, the status line, 'winbar', the ruler, the 'statuscolumn' build and click regions, `nvim_eval_statusline()`), sign.rs (`:sign`, `sign_*()`, the sign column; docs/reference/signs.md), script/expand.rs (`ExpandOne`: wildcards, braces, backticks, `'wildignore'`, `'suffixes'`), windows.rs (Window, Split layout, Ctrl+W), float.rs (floating windows: `nvim_open_win()` and its relatives, the place and layers of a float, drawn over the windows by `render.rs`), autowrite.rs ('autowrite', 'confirm': what a command does with a changed buffer it leaves; docs/reference/autowrite.md), timestamp.rs (`fileio.c`: the file times of the buffers, `:checktime`, 'autoread', `FileChangedShell`, `buf_reload`, the `:w` check of a file changed since it was read; docs/reference/checktime.md), bind.rs ('scrollbind', 'cursorbind', `:syncbind`: the bound windows follow after each Normal mode command and Insert mode key; docs/reference/scrollbind.md), tabpage.rs (tab pages: `TabPage` keeps the layout of the tab pages that are not current, `swap_tab` exchanges it, the tab pages line and its mouse, `api/tabpage.c`; docs/reference/tabpages.md), parse.rs (grammar, keys ↔ register text), graphemes.rs (cluster columns and widths, `Wrap` = `width1`/`width2` of a wrapping window with 'showbreak', 'linebreak' and 'breakindent' (`charsize_regular`), LineIndex of long lines), keymap.rs + keymaps.rs (`'keymap'`, `:loadkeymap`, the UTF-8 keymaps of Neovim's runtime), arabic.rs (Arabic shaping), flp.rs ('formatlistpat': a Vim pattern for a list header turned into a `regex` one), block.rs (Visual block operators), fold.rs + foldops.rs + fold_iems.rs (folds: the tree, the commands, the methods indent/expr/marker), bufarg.rs (a buffer named by an argument: `tv_get_buf`, `buflist_findpat`), motion.rs, objects.rs, search.rs (regex search via piece-tree), ex.rs (ex ranges, `:` dispatcher, line commands, `:g`/`:normal` line marks), substitute.rs (:s arguments), registers.rs, options.rs (:set), highlight.rs (:highlight groups and defaults), filetype.rs (detection by name), modeline.rs (modelines, port of `chk_modeline`), syntax.rs + syntax/ (tree-sitter grammars loaded at run time: `lang.rs` grammar and queries, `layers.rs` injections, `query.rs` highlight and locals; highlighting, `f`/`c`/`a` objects), mapping.rs (the tables of `:map` and `:abbreviate` and their commands: `do_map`, `showmap`, `replace_termcodes`, the default mappings) + getchar.rs (the typeahead: `handle_mapping`, `check_abbr`, the timeout, `:normal`/macro keys put aside, the chars of special keys in strings) + script/mapfuncs.rs (`maparg()`, `mapset()`...), builtin.rs + queries/ (grammars linked in as fallback), layout.rs (lazy wrap rows, kept for the cursor line), conceal.rs ('conceallevel': the runs of a `Conceal` window match, `conceal_flow` = the loop of `win_line` with its `boguscols`, `conceal_cursor_line`), drawflow.rs (the rows `win_line` draws for a line with 'linebreak' Tabs and 'showbreak' in a narrow window: the loop of `drawline.c` as an emitter), messages.rs (message kinds, history, hit-enter), cmdline.rs (the `:`/`/`/`?` line: cursor editing, history, completion), cmdwin.rs (command-line window), wild.rs (completion: candidates, `wildmode`, menu state), script.rs + script/ (Vimscript, `evalvars.rs` is `%`/`#`/`<cword>` and `:p :h :t`... in file names; tested against Neovim's recorded output by `script/golden.rs` over `script/cases/*.vim` (about 86170 cases; the golden files are re-recorded by `tools/vimscript_oracle.py`), window ids start at 1000 as Neovim's (`FIRST_WIN_ID`), `Editor::finish_start` ends `has('vim_starting')`: statements, values, `typval.rs` (conversions), `expr.rs` (`eval.c`) and `lval.rs` (lvalues), function table; `Editor::ask_yesno` (a y/n question in `Mode::Confirm` that runs a command line on `y`; `inputfuncs::ask_yesno` waits for the answer, for `check_mtime`), `'shortmess'` and `msg_strtrunc` in `messages.rs`; `cmdline.rs`/`docmd.rs`/`cstack.rs`/`exceptions.rs`/`range.rs` port Neovim's `do_one_cmd`/`do_cmdline`/cstack/`parse_cmd_address` (`exnames.rs`: its command table); `usercmd.rs` the user commands (`usercmd.c`, the `nvim_*_user_command()` API); `cmdexpand.rs` `getcompletion()` and the lists of `-complete` (`cmdexpand.c`); `autocmd.rs` + `auevents.rs` the autocommands (`autocmd.c`; `autocmdapi.rs` `api/autocmd.c`; docs/reference/autocmd.md); `docmd.rs` also has `message_filtered` (`:filter`) and `check_secure` (`:sandbox`); `cases/` + `golden.rs` compare with recorded Neovim output; expression register), `script/timers.rs` (the timers: `timer_start()`, `timer_stop()`, `timer_stopall()`, `timer_pause()`, `timer_info()`, the callbacks run from the event loop and `state()` `c`; corpus `timer`), `script/jobs.rs` (jobs and channels: `jobstart()`, `jobwait()`, `jobstop()`, `chansend()`, `chanclose()`, `wait()`, `nvim_get_chan_info()`: pipes/ptys read by a poll thread per job, callbacks from the event loop; corpus `job`), digraphs.rs (+ generated `table.rs`), literal.rs (`Ctrl+V` codes), mouse.rs (clicks, drags, wheel), `Split` with sized children for `:resize` (windows.rs), render.rs (Frame), intro.rs (the intro screen and `:intro`: `intro_message`), screen.rs (`draw`: the grid of what the terminal shows and what a frame changes in it), redraw.rs (what scrolled: the rows each window showed, the buffer's log of replaced lines), tui.rs + tui/caps.rs (the terminal side, a port of Neovim's TUI: `UGrid`, `raw_line`, `grid_scroll`, terminfo), ttydetect.rs (`TermResponse` and the 'background' of `detect_background` in `_core/defaults.lua`)
        fold.rs + foldops.rs   (`fold.c`: the fold tree of a window, the `z` commands, `:fold*`, folds in the window rows; see docs/reference/folds.md)
vendor/regex-cursor/       upstream regex-cursor 0.1.5 + documented fix (PATCHES.md)
docs/                      detailed knowledge base, see docs/README.md
```

## Layers

```
rim (TUI)  ──uses──▶  Document  ──owns──▶  undo tree of Text versions + edit log
                                               │  Text = { root, add chunk }
                                               ▼
                                     Tree = Option<Arc<Node>>   (persistent AVL)
                                               │ each node holds one
                                               ▼
                                     Piece { Arc<Chunk>, start, len, lf, nl_first }
                                               │
                                               ▼
                                     Chunk { bytes | newline offsets }  (append-only)
```

| Layer | Responsibility | Mutability |
|---|---|---|
| `Chunk` | text bytes and their `\n` offsets (one allocation, or a `String`'s buffer taken over) | append-only: completed ranges immutable, new ranges reserved atomically |
| `Piece` | a published byte range of a chunk, its `\n` count and first newline index | value |
| `Node`/`Tree` | balanced ordering of pieces, subtree totals (`len`, `lf`, `height`) | immutable, shared via `Arc` |
| `Text` | public API: byte offsets, lines, slices, chunks; holds the current add chunk | immutable value, `Clone` is O(1) |
| `Document` | undo tree, groups, edit log, output line ending, writing | mutable wrapper |
| `rim` | buffers, windows, cursor, rendering, keys, file I/O (`:w` synchronous, as in Neovim) | application |

## Core invariants

1. Text inside the tree contains **no `\r`**: all input passes through `eol::normalize`.
2. Every piece is **non-empty**.
3. AVL balance: `|height(left) - height(right)| <= 1` at every node. So the height is below `tree::MAX_HEIGHT` (64) for any text that fits in memory; `ChunksIn` relies on it (its inline path panics, never reads out of bounds, if a tree were taller).
4. Node `len` and `lf` are **totals of the whole subtree** (not left-only as in VS Code); pieces cache their own `lf`. Chars are not cached: char conversions scan (see D15).
5. Public offsets are **bytes** and must be on UTF-8 char boundaries (asserted).
6. **No version is ever observable as changed.** `Text::insert` and `Text::delete` edit `self` in place (a version kept needs `clone()` first, O(1)); `apply_edits` and the replace functions return a new `Text`. The in-place paths only change a node that `Arc::get_mut` / `Arc::make_mut` shows has a single owner and clone a shared one before touching it, so a clone, an undo state or a snapshot keeps its content (D19, D20).
7. **Soundness**: a piece only covers published chunk bytes and newline slots, and its ends are char boundaries. `Piece::text` relies on it (`from_utf8_unchecked`); `Piece::split` asserts it.
8. **A file's last line break is not a line of the buffer.** `read_doc` takes it out (the kind stays in `Document::eol`, `'endofline'` says whether the file had one); a write puts exactly one back unless `'fixendofline'` is off and `'endofline'` with it (`'binary'` works the same way), and a buffer without lines (`ML_EMPTY`: never filled, or its last line deleted) writes nothing.

`tree::check` (test only) verifies 2–4 on every tree a test produces. Miri checks 7 (see [docs/guides/testing.md](docs/guides/testing.md)). 8 is the editor's: the tests of `rim` check it (`docs/reference/rim.md`, Tests).

## Edit flow

`Text::insert(&mut self, off, s)`: assert `off <= len`, normalize `s`, then:
- `s` > 64 KiB: one exact chunk (copied and newline-indexed in one pass, or the normalized copy taken over), inserted with `tree::insert_mut`;
- else, if the piece ending at `off` ends at the reserved end of the add chunk: append there and **extend that piece** (`tree::extend_in_place`; a shared node on the path sends it to the copying `extend_at`);
- else append to the add chunk (or a new, larger one) and insert a new piece (`tree::insert_mut`: AVL insert with `Arc::make_mut` along the path).

`Text::delete(&mut self, a..b)` is `tree::delete_mut`: inside one piece the piece is trimmed or cut in place; otherwise the subtree that holds the range is split at `a` and `b` and the sides are joined (`split`, `join2`).

Char boundaries are asserted where a piece is cut (`Piece::split`/`sub`). Old versions stay valid because chunks never change completed ranges. Details: [docs/design/algorithms.md](docs/design/algorithms.md).

## Where to go next

- Knowledge index: [docs/README.md](docs/README.md)
- Agent instructions: [AGENTS.md](AGENTS.md)

- C indenting (`get_c_indent`): `crates/rim/src/editor/indent_c.rs`, called from `indent.rs`.

- Insert-mode C indenting (`in_cinkeys`, `do_c_expr_indent`, `fixthisline`, `cindent()`): `crates/rim/src/editor/indent_c.rs` + hooks in `editor.rs`/`insexpand.rs`/`textformat.rs`.
