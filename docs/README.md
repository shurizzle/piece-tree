# Knowledge base

One topic per file. Fetch only what the task needs.

| File | Read when |
|---|---|
| [background/articles.md](background/articles.md) | You need the origin of the design: summaries of DaCamara's and VS Code's articles |
| [design/decisions.md](design/decisions.md) | You wonder *why* something is the way it is (AVL vs RB, LF normalization, totals, chunks and piece extension, u32, `unsafe`) |
| [design/data-structures.md](design/data-structures.md) | You touch `Chunk`, `Piece`, `Node`, `Text`; invariants and complexity table |
| [design/algorithms.md](design/algorithms.md) | You touch `join`, `split`, `join2`, path copying, the insert path, or the query descents |
| [design/line-endings.md](design/line-endings.md) | You touch `LineEnding`, detection tie rules, normalization, output conversion |
| [reference/library-api.md](reference/library-api.md) | You use or extend the public API of `piece-tree` (signatures, panics, costs) |
| [reference/search.md](reference/search.md) | You search or replace with regexes in a `Text`/`Document` |
| [reference/rim.md](reference/rim.md) | You work on the editor: modes, keys, buffers, windows, registers, macros, marks, jump and change lists, text objects, search, command-line history and completion, `:set` and the init file, grapheme columns, clipboard, `.`, undo grouping, rendering, background saving, reloading |
| [reference/vimscript.md](reference/vimscript.md) | You touch the scripting language of `rim`: values, variables, `:let`, `:echo`, `:execute`, expression syntax, builtin functions, what is not done yet |
| [reference/folds.md](reference/folds.md) | You touch folds in `rim`: `fold.rs`/`foldops.rs`, the `z` commands, `:fold*`, the options, how the editor follows `fold.c`, what is not ported yet |
| [reference/mappings.md](reference/mappings.md) | You touch `:map` and its family, the typeahead (`getchar.rs`), `'timeout'`/`'timeoutlen'`, or how keys are looked up in mappings: what follows `mapping.c` and `getchar.c`, what is not the same |
| [reference/menus.md](reference/menus.md) | You touch `:menu` and its relatives, `:emenu`, `:popup`, `menu_get()`, `menu_info()`, the pop-up menu of the right button, the default `PopUp` items, or `CTRL-\ CTRL-N/G/O` |
| [reference/tags.md](reference/tags.md) | You touch tags in `rim` (`editor/tag.rs`): tags files, 'tags', 'tagcase', 'tagfunc', tag stack, `:tag` family, `Ctrl+]`, `taglist()`, tag completion |
| [reference/gotofile.md](reference/gotofile.md) | You touch `gf`, `gF`, `CTRL-W f`, `:find`, `:sfind`, 'includeexpr', 'findfunc', 'switchbuf', 'modelineexpr' (`editor/gotofile.rs`) |
| [reference/quickfix.md](reference/quickfix.md) | You touch quickfix or location lists: 'errorformat', `:cexpr` and its family, `:make`, `:grep`, `:vimgrep`, `:cdo`, the list windows (`:copen`), `getqflist()`/`setqflist()` (`editor/quickfix.rs`, `editor/qfwin.rs`) |
| [reference/tabpages.md](reference/tabpages.md) | You touch tab pages in `rim` (`editor/tabpage.rs`): `:tabnew` and its family, `:tab {cmd}`, the tab pages line and its mouse, 'showtabline', 'tabline', the `Tab*` events, the tab page builtins and API |
| [reference/scrollbind.md](reference/scrollbind.md) | You touch 'scrollbind', 'cursorbind', 'scrollopt', `:syncbind` (`editor/bind.rs`), the places that reset the binding, `:view`/`:sview`, `CTRL-W ^` |
| [reference/swap.md](reference/swap.md) | You touch swap files: `editor/swap.rs` (`memline.c`, `memfile.c`), the block 0 and block layout, naming (`makeswapname`/`findswapname`), the ATTENTION prompt and `SwapExists`, `:preserve`, `:swapname`, `swapname()`, `swapinfo()`, `E768`, what is not ported yet |
| [reference/autowrite.md](reference/autowrite.md) | You touch 'autowrite', 'autowriteall', 'write', 'writeany', 'confirm', `:confirm`, what happens to a changed buffer a command leaves (`check_changed`, `can_abandon`, `dialog_changed`), the checks of `:write`, `:wnext`, `:drop` (`editor/autowrite.rs`) |
| [reference/checktime.md](reference/checktime.md) | You touch the file timestamps: `:checktime`, 'autoread', `FileChangedShell`, `buf_reload`, the `:w` check of a changed file (`editor/timestamp.rs`) |
| [reference/diff.md](reference/diff.md) | You touch diff mode: `editor/diff.rs` (`diff.c`, `linematch.c`), the xdiff port (`editor/xdiff.rs`), their oracles, what is not ported yet |
| [reference/signs.md](reference/signs.md) | You touch `:sign`, the `sign_*()` functions or the sign column: how signs follow the text, 'signcolumn', what is not the same as Neovim |
| [reference/statusline.md](reference/statusline.md) | You touch 'statusline', 'winbar', 'ruler', 'rulerformat', 'statuscolumn', `nvim_eval_statusline()` or `editor/stl.rs`: format engine, status line, winbar, ruler, width rules, clicks |
| [reference/autocmd.md](reference/autocmd.md) | You touch `:autocmd`, `:augroup`, `:doautocmd`, the events and where they fire (`script/autocmd.rs`, `auevents.rs`), `'eventignore'`, `<afile>`/`<abuf>`/`<amatch>` |
| [reference/syntax.md](reference/syntax.md) | You touch tree-sitter highlighting or the `f`/`c`/`a` text objects: built-in grammars, runtime layout, `tools/grammars.sh`, capture colors, locals, injections, edit sync |
| [reference/limitations.md](reference/limitations.md) | Known shortcuts, risks and the roadmap |
| [guides/testing.md](guides/testing.md) | You add or change tests, check coverage, or run Miri |
| [guides/porting-neovim.md](guides/porting-neovim.md) | You port or check a Neovim behaviour in `rim`: the oracle (Neovim 0.12.7), the method (random corpora, pty oracles, emitters of `win_line`), where the layout code is, which seeds were checked, what is not a port (Neovim bugs `rim` does not copy are in `reference/limitations.md`) |
| [guides/benchmarks.md](guides/benchmarks.md) | You change performance-sensitive code or need the numbers |
| [guides/rendering.md](guides/rendering.md) | You touch how `rim` draws: `frame`/`draw`, `redraw.rs`, `screen.rs`, the TUI port, skipped rows, the gutter scroll, `settle`; how to measure it and what was tried |
| [guides/comparison-tables.md](guides/comparison-tables.md) | You want the full cross-library tables (every row, four libraries, both allocators, three corpora) of the last run |
| [guides/comparison-tables-linux.md](guides/comparison-tables-linux.md) | The same tables measured on Linux x86_64 (glibc, Intel laptop, W4) |
