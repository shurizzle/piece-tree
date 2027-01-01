# Porting Neovim behaviour into `rim`

How the Neovim 0.13.0 behaviour of `rim` was ported and checked, where the code is, what the random corpora recorded and which seeds were checked. The code and the corpora are the source of truth; [limitations](../reference/limitations.md) has the exact conditions of each known gap and the list of Neovim bugs `rim` does not copy.

## The oracle

- Neovim **0.13.0**. Never record with the `nvim` on the PATH (Homebrew moves on its own). The oracle tools read `NVIM=<path>` and `VIMRUNTIME=<runtime>` (a build from source does not find its runtime alone); build 0.13.0 from the source tag when the binary is missing. `tools/vimscript_oracle.py` and the screen and pty oracles (`tools/*_oracle.py`, through `tools/oracle_nvim.py`) refuse any other version.
- Golden headers say which build recorded them (all 0.13.0): `head -1 crates/rim/src/editor/script/cases/*.golden | sort | uniq -c`.
- The parsers of the oracle are rim's: `tools/oracle_parsers.sh <neovim build dir>` compiles the c, lua, markdown and markdown_inline grammars of the crates in `Cargo.lock` into `<dir>/lib/nvim/parser` (Neovim's own kept as `<name>.so.orig`). The grammars stay at their latest versions; a corpus compares rim with Neovim over the same grammar, not Neovim's bundled one. After updating a grammar crate, run it again and record the tree-sitter corpora again (`foldts*`, `tsconceal`, `tshl`), keeping the cases whose only change is a clock (`0 seconds ago`). vim stays Neovim's (0.8.1): the crate is older (0.4.0) and Neovim's queries need its nodes.
- Keep the binary used for the goldens a plain build: when an instrumented build (`fprintf` in `drawline.c`) is needed, keep the original as `nvim.orig` and put it back afterwards.

## Method

1. A corpus of random cases is generated (`tools/wrap_cases.py <mode>`: `showbreak`, `rightleft`, `listchars`, `display`, `linebreak`, `arabic`, `conceal`, `extmark`, `conceallines`, `select`, `virttext`, `virtlines`, `virtinline`, `tsconceal`) and recorded from Neovim (`tools/vimscript_oracle.py <file.vim>`). `script/golden.rs` compares it (`RIM_GOLDEN_SHOW=1 cargo test --release -p rim <name>_cases` prints the differences). Other seeds are checked by changing the `random.Random(<seed>)` of the generator and recording into a scratch directory, never into the committed corpus.
2. Pty corpora where a headless Neovim differs from a terminal: `tools/visual_oracle.py` (`visual.cases`), `tools/inline_mouse_oracle.py` (`inline_mouse.cases`), `tools/conceal_oracle.py` (`conceal.cases`), `tools/mouse_oracle.py` (`mouse.cases`; with `map`, `mousemap.cases`), `tools/mousepos_oracle.py`, `tools/conceal_mouse_oracle.py` (`conceal_mouse.cases`). `inline_mouse.cases` has clicks, drags and Alt-drags on lines with inline virtual text and virtual lines: `mode()`, `getpos('v')`, `getpos('.')`, the column wanted, `getmousepos()`, `line('w0')` and `topfill`; the test is `clicks_on_inline_text_go_where_neovim_puts_them`. Its setup ends with `redraw!`: Neovim keeps `w_leftcol` and the rows of a frame drawn before the marks otherwise.
3. For layout problems: read the function of `drawline.c`, `plines.c` or `move.c` that decides, write it as a small Python emitter, check it against Neovim on a few hundred random cases (0 differences), then port it to Rust. `drawflow.rs` and `conceal.rs` (`conceal_flow`) are such ports of the loop of `win_line`. When the source does not settle a rule, probe a plain Neovim in a headless script (`screenstring()`, `screenattr()`, `winsaveview()`) with one variable changed at a time; an instrumented build (`fprintf` in `win_line`, `handle_inline_virtual_text`, `curs_rows`...) is the last resort.
4. Never guess: if Neovim does something odd, record it and port it, unless it is a plain bug. A rule that Neovim itself marks (`TODO`, "ugly", "hack") or that two of its own functions disagree on (the cursor from `charsize_regular`, the drawing from `win_line`) is a candidate: read the source, show the contradiction, then document it under "Neovim bugs not copied" of `limitations.md` and list the cases in `NEOVIM_BUGS` of `golden.rs` (not in `KNOWN`, which is work left for rim).
5. The generators end every step with `redraw!`: after some jumps or after the Visual area ends, Neovim's incremental `:redraw` leaves rows as an earlier frame drew them.

Pitfalls: never rewrite a file with `open(p,'w').write(open(p).read())` (it empties it); `:set` trims trailing blanks of a value as Neovim does; after a long edit session run the whole suite, the corpora catch layout regressions in other options; a test inserted between an attribute and its function takes the attribute (Miri `ignore` lines).

## Where the code is

| What | File |
|---|---|
| Hidden text ('conceallevel'): runs, `conceal_flow`, cursor line, clicks | `crates/rim/src/editor/conceal.rs`, hooks in `render.rs` (`cflow`, `conc_row_spans`), `syntax/query.rs` (`conceals`) |
| Rows of 'linebreak' Tabs with 'showbreak' (the loop of `win_line`), `Sizer` = `charsize_regular` | `drawflow.rs` |
| Wide chars and 'showbreak' in narrow windows, `Cell.chead`, `sbr_cursor_extra` | `graphemes.rs`, `render.rs` (`stuck_*`) |
| `w_botline`, the top line after a line that does not fit | `topline.rs`, `render.rs` (`old_botline`, `stuck_scrolled`) |
| `gk`/`gj` with 'showbreak' | `motion.rs` (`screengo`) |
| Inline virtual text at the end of a 'nowrap' line left of the window | `render.rs` (`eol_v`) |
| Clicks and drags: filler rows, rows below the last line, scroll past the edge | `mouse.rs` (`comp_row`, `pos_at`, `mouse_vcol_rel`, `mouse_scroll_past_edge`, `mouse_extend`) |

## What the corpora recorded

- Extmarks (`script/extmarkapi.rs`): `hl_group`, `conceal`, `virt_text` (all positions, `hl_mode`), `virt_lines`, `conceal_lines`, undo of marks.
- Tree-sitter conceal (`(#set! conceal "x")`): corpus `tsconceal` (Lua grammar, the query of `cases/tsconceal.scm`).
- Select mode: corpus `select`.
- `w_lines` keeps the rows the draw made of a line with hidden text, and the draw of the cursor line sets `w_cline_row` (`save_wlines`, `render.rs`). `winline()` and `curs_rows` read the `w_lines` of the last redraw on purpose: a cache that is valid until the window is drawn again.
- A block operator runs with 'linebreak' off (`Editor::block_wrap`).
- A press with Alt or Shift is the right button with `MOUSE_FOCUS`: the current window is kept whatever window is under the pointer, and a pointer below or above its rows scrolls it (`mouse_extend`, `mouse_scroll_past_edge`; the filler rows of virtual lines count in the scroll).
- A press below the last line of a 'nowrap' window takes the number column off after adding `w_leftcol`, with no lower bound (`mouse_comp_pos`); a press on a filler or virtual line row is a row of the line it is drawn above, at a column a window width to the left for each row up (0.13: the filler rows are taken off after the line is found), and one on a virtual line put below a line goes to that line (`virt_below`); a drag onto the cell of the press that is past the end of the line starts no Visual area; Alt or Shift presses on a status line start no area and their drags move no cursor (`mouse_on_status`); a drag onto the status row of the window is a row below its text and scrolls.
- The list Tab after hidden text: the cells of a Tab that are the `tab` of 'listchars' are `n_attr` of `win_line` (`list_cells` in `conceal.rs`).
- The inline text at the end of a line that ends left of a 'nowrap' window follows the start of `win_line`: the walk to `w_leftcol` counts the text too, so the cells still to skip come after it (Normal mode: the text starts at `e + width`), and with the Visual area the text is drawn whole from the first cell.
- `win_linetabsize` counts the inline text at the end of the line (`linetabsize` in `motion.rs`: `gj` goes down to a row that has only that text).
- 0.13 `win_find_nr`: a window number counts only the windows that have one (`win_has_winnr`), so `winbufnr(2)`, `winwidth(2)`, `win_screenpos(2)` skip a hidden or unfocusable float as `win_getid(2)` does (`find_win_by_nr_tp`).
- 0.13 `nv_optrans` runs the `dl` of `x` (and `X`, `D`, `C`, `s`, `S`, `Y`, `&`) inside the command (`exec_stuffed`), before `mb_check_adjust_col`: a `coladd` of 1 on a wide char reaches the operator.
- A diff window with 'scrollbind' and 'foldmethod' `diff` opens the folds of the others at the matching line when Insert mode starts (`setManualFold` → `diff_lnum_win`, which brings invalid diffs up to date); `diff_set_topline` leaves the top line valid; an empty buffer's `update_topline` asks no diffs.

## Seeds checked

The committed seed of each corpus passes (with the `NEOVIM_BUGS` list of `golden.rs`: `conceal` 44 and 60, `tsconceal` 17 cases, `virtinline` 378, `valid` 319: the bugs of "Neovim bugs not copied"). Other seeds, in scratch:

| Corpus | Seeds | Differences |
|---|---|---|
| `conceal` | 170-174, 176 | 1-8 per seed, every one at a line where the rules `rim` does not copy would fire (a wide char hidden or replaced at the last cell); with those rules switched on `rim` matched Neovim on all of them (checked by line of text, not by cell) |
| `tsconceal` | 241-243 (of the first batch, seed 240) | 17-24 per seed, the same |
| `virtinline` | 230-236 | case 211 of seed 232 (the `combine` leftover) and case 84 of seed 232 (the Tab after inline text, see `limitations.md`) |
| `inline_mouse.cases` | 190-194 | 0 |

## Not done

- Out of scope on request: Lua (`:lua`, Lua callbacks, `nvim_set_keymap()`, the `preview` of user commands), `:syntax` conceal, `E544` for non-UTF-8 keymaps, `:scriptencoding` conversion.
- The search for Neovim bugs that `rim` copied was by keywords in comments and in the Neovim sources (`TODO`, "ugly", "hack"), not a line by line read of the whole diff: another one may be left.
