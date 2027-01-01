# Key mappings

`:map` and its family, a port of Neovim's `mapping.c` (the table, `do_map`, `showmap`, `replace_termcodes`) and of the mapping part of `getchar.c` (`handle_mapping`, the timeout of `vgetorpeek`, `flush_buffers(FLUSH_MINIMAL)`, `save_typeahead`). Code: `crates/rim/src/editor/mapping.rs` and `getchar.rs`.

## Commands

`:map` `:noremap` `:unmap` `:mapclear` with the modes of `get_map_mode`: no letter is Normal, Visual (`x` and `s`) and Operator-pending (`:map!`: Insert and Command-line), `n` `v` `x` `s` `o` `i` `c` `l` `t` give one. Only the four bare names take a `!`. Arguments in front of the left side, in any order: `<buffer>` `<nowait>` `<silent>` `<special>` `<script>` `<expr>` `<unique>`. Errors: `E31` (`:unmap` of nothing), `E227`, `E225` (`<unique>`), `E474`, `E477`, `E223`.

- The left side is read by `replace_termcodes`: `<C-A>`, `<S-F1>`, `<M-a>`, `<Leader>` and `<LocalLeader>` (`g:mapleader`, `g:maplocalleader`, a backslash when empty or unset), `<lt>`, `<Bar>`, `<SID>`, `<Plug>`, `<Nop>`, Ctrl-V and (without `B` in `'cpoptions'`) a backslash take the next char plain; `<` in `'cpoptions'` turns the names off, `<special>` turns them on again. A key that has a simplified form (`<C-a>` is `^A`) is stored twice, as Neovim does: the name as typed first, a hidden twin (`m_simplified`) for the byte the terminal sends.
- `:unmap` has no right side; trailing blanks belong to the left side. When the left side matches nothing it is tried as a right side (`:map a b` then `:unmap b`).
- A listing (`:map`, `:nmap {lhs}`, `:map <buffer>`) is `showmap`: the modes of `map_mode_to_chars`, the left side padded to 12 cells, `*` (noremap) or `&` (`<script>`), `@` for a `<buffer>` one, the right side (`<Nop>` when empty; a space at either end is `<Space>`). The mappings are in 256 lists by the first byte of the left side, a new one at the head of its list (`MAP_HASH`: Insert and Command-line modes hash on the other half), the ones of the buffer first, so the order is Neovim's. With `'verbose'` each has its `Last set from`. A listing selects the mappings whose left side starts like the argument, or the other way round.

## Typeahead

`Editor::key` is the one entry. With no mapping defined and nothing waiting it goes straight to `key_exec` (two empty checks). Else the key goes to `tb` and `drain` asks `match_front` what the head of it is, as `handle_mapping` does:

- the mode comes from `get_real_state`: Normal, Visual, Operator-pending (`parse::op_pending`), Insert, Command-line (also `/`, `?` and `=`); no mapping while a command waits for a char (`f`, `r`, `m`, `"`, `g`, `z`, `di`..., `Ctrl-V` or `Ctrl-K` in Insert mode) or in the `:s///c` prompt, and `0` that goes on a count is not mapped (`no_zero_mapping`);
- the mappings of the buffer, then the global ones, in list order; the longest full match wins; a mapping that is only started waits for the rest unless the full match found before it is `<nowait>`; with `'timeout'` (default) it waits `'timeoutlen'` ms (`Editor::map_wait`, taken by `poll_timeout`; `timed_out` runs the keys as they are), without it for the next key;
- a key flagged no-remap (the right side of `:noremap`, `.`, `:normal!`, `feedkeys(.., 'n')`) is not mapped; a `<script>` one only by `<SNR>` mappings; a right side that starts with `<Plug>` is always mapped; a right side that starts with its left side does not map that start again (`:map a ax`);
- more than `'maxmapdepth'` mappings without a key reaching a command is `E223`, and the keys a mapping put there go (`flush_mapped`; the keys typed stay), as for any error (`flush_typeahead`);
- `<expr>` evaluates the right side (`eval_text`) and maps what it gives; `<Cmd>` runs the keys up to `<CR>` as an Ex command without leaving the mode; a `<Plug>` or `<SNR>` no mapping took is `nv_error`; `<Nop>` is an empty right side;
- the keys of `:normal`, `feedkeys(.., 'x')` and a register `@q` are put in `tb` together (`feed_keys`) so a mapping sees the keys after its first one; the typeahead that waits is put aside while they run (`tb_save`) and comes after them (`tb_restore`); `:normal` gives up a mapping that is only started when its keys end, and ends a command line with `Ctrl-C`; `.` runs its keys with no mapping;
- `q` records the keys a mapping takes (they were typed) and not the ones it makes; `.` repeats what ran, the keys of the mapping; `key_typed` is false for the keys a mapping made; in a macro, a mapping or `:normal` an `<Esc>` on the command line runs it (`c_<Esc>`).

`v:count`, `v:count1` and `v:prevcount` are set for each Normal mode command (`set_vcount`), which `:<C-U>...` mappings use.

## Abbreviations

`:abbreviate`, `:iabbrev`, `:cabbrev`, `:noreabbrev`, `:inoreabbrev`, `:cnoreabbrev`, `:unabbreviate`, `:iunabbrev`, `:cunabbrev`, `:abclear`, `:iabclear`, `:cabclear` are `do_map` with `is_abbrev`: the same arguments, listing (`No abbreviation found`, `E24`, `E224`, `E226`), one list (`first_abbr`: the newest first) in `Editor::abbrs` and `Buffer::abbrs`, a left side with no blank, control char or special key, and, when it ends in a keyword char, all the others of one kind (full-id, end-id), else any (non-id). `check_abbr` is `Editor::abbreviate`: a key that ends a word (a char that is no keyword one, `<Esc>`, `<CR>`, `<Tab>`, `Ctrl+O` in Insert mode; `<CR>` and `Ctrl+]` on the command line too) with an abbreviation before it, which has to be typed in this insert (arrow keys that moved the cursor start it again): `<BS>` for each char of it, the right side (`<expr>` evaluated with `v:char`), the key; a non-id abbreviation only takes a key that is no char; `Ctrl+]` expands and is not typed (not after `Ctrl+X` in Insert mode, where it is the completion of tags). The answer of `inputlist()` (`prompt_for_input`, also the default `vim.ui.select()` of `:tselect`) is not mapped (`no_mapping`: `InputLine::no_mapping`, `map_state`). The keys put there are not abbreviated again (`no_abbr`).

## Language mappings

`:lmap` and `:lnoremap` are used in Insert mode, on the command line and for the char a command waits for (`f`, `r`...) while `'iminsert'` is 1 (`'imsearch'` for a search; a `:` line starts without them), before the other mappings; `Ctrl+^` turns them on and off when any exist. Only for typed keys.

## Functions

`maparg()`, `mapcheck()`, `hasmapto()`, `maplist()` and `mapset()` (`script/mapfuncs.rs`), also for abbreviations. A mapping keeps what they give: the right side as typed (`orig_rhs`), `silent`, `sid` and `lnum` (a restored mapping keeps its own), `desc`.

## Defaults

Neovim's mappings that are no Lua are there at the start, as any other (`:mapclear` takes them away): `Y`, `&` (`:&&<CR>`), `<C-L>` (it also clears the `nvim.multicursor` namespace, as in Neovim 0.13), `<C-W>` and `<C-U>` in Insert mode, and `@` in Visual mode (a macro on each line of a linewise selection: an `<expr>` mapping that calls `getcharstr()`), with their `desc`; Neovim 0.13 dropped the Visual `Q` one. `:mkexrc` leaves out the twins of simplified keys (`m_simplified`). The Lua ones are not there.

## Options

`'timeout'` (`to`, on), `'timeoutlen'` (`tm`, 1000), `'ttimeout'` (on), `'ttimeoutlen'` (`ttm`, 50: how long a lone `ESC` waits to be the start of a key, see Input), `'maxmapdepth'` (`mmd`, 1000), `'iminsert'` (`imi`, 0 or 1) and `'imsearch'` (`ims`, -1 to 1).

## Input

The terminal's bytes are parsed by `termina` (`input.rs`) into the key and mouse events the editor takes (`keys.rs`: `termina`'s types under the names the editor uses), and are read in the loop of `evloop.rs` (calloop). The parser has no clock: it keeps a sequence that may go on, and the loop gives it up (`Input::flush`) when `Editor::keycode_wait` passes with nothing more: a lone `ESC` is then the key `Esc`, and `ESC` followed by a key within the time is `Alt`. The wait is Vim's: with `'ttimeout'` `'ttimeoutlen'` (`'timeoutlen'` when negative), else with `'timeout'` `'timeoutlen'`, with neither for ever. A mapping that is only started waits `'timeoutlen'` as before (`map_wait`); both are deadlines of the same wait (`poll_timeout`).

A mouse event is a key too (`Editor::mouse`, as `check_mouse`/`handle_mouse_event` put a mouse key in the input buffer): `<LeftMouse>`, `<LeftDrag>`, `<LeftRelease>`, the middle and right ones, `<MouseMove>` travel as `F` keys of numbers no terminal has (`getchar::MOUSE_KEY` + 16 per click count + the place in `MOUSE_NAMES`), the wheel as the wheel keys of `parse.rs`, and go through the typeahead and the mappings. The place of the event stays with the editor (`mouse_in`, Neovim's `mouse_row`/`mouse_col`) and the command the key reaches takes it (`Editor::mouse_key_exec` at the head of `key_exec`): the event itself when the key is the one of the event, else one of the key's kind and modifiers at its place (`:nmap <RightMouse> <LeftMouse>` clicks where the right button was pressed). A mouse key with no event (`feedkeys()`, `:normal`, a mapping's second mouse key) acts at the last place of the mouse (`Editor::mouse_place`: the last event or `nvim_input_mouse()`, before any the top left cell of grid 0, which is on the command line until the message grid exists), which it leaves as it is; the wheel keys scroll the window there (`wheel_key`, the one path of typed and given wheel keys). A string keeps the click count of a key (`"\<2-LeftMouse>"`: `mkey_char` puts it above the four modifiers, `key_bytes` writes `MOD_MASK_2CLICK`...). Corpus `mousekeys` (`tools/mousekeys_cases.py`).

The click count is found when the event comes in, as `check_multiclick` of `os/input.c` does (`mouse::MultiClick` in `Editor::mouse`): a press of the same button with the same modifiers at the same cell within 'mousetime' of the one before counts one more, up to four (then one again); a drag at the cell of the event before is dropped. The count is in the key (`<2-LeftMouse>`, `<S-3-LeftMouse>`...), so it can be mapped, and the command takes it from the key. While the pop-up menu of the right button is open a `<Cmd>` of a mapping is ignored and its keys go to the menu, as the loop of `pum_show_popupmenu` reads them with `vgetc()`. `editor/mousemap.cases` (56, recorded in a pty by `python3 -I tools/mouse_oracle.py crates/rim/src/editor/mousemap.cases map`, replayed by `mouse_mappings_do_what_neovim_does`) has the mapped keys, the counts and 'mousetime'.

The tty is a descriptor of the loop (`Generic`) when the poller of the platform takes it. kqueue does not take a tty opened by name (what `rim -` has: stdin is the text), so there, and with `RIM_INPUT_THREAD=1` on any platform, `tty.rs` reads it in a thread that waits with `select(2)` and sends the bytes through a channel; it is put on hold while `query_terminal` reads the answer of the terminal (OSC 52, modes), so the answer is not taken as keys. `tools/input_check.py` tries both ways in a pty. SIGWINCH wakes the loop through a pipe (`signal-hook`).

## `:sleep`

`:sleep [N][m]` runs the loop (`Editor::do_sleep`, `sleeper` in `evloop.rs`) for N seconds (default 1; `m`: milliseconds): the screen is drawn first, so what a script echoed is seen, what is scheduled runs (the folds of `'foldmethod'` `syntax`), `CTRL-C` ends it and is taken, and the keys typed meanwhile stay in the queue and are run after it. As in Neovim (checked in a pty: `:sleep 3` and `CTRL-C` after 0.3 s is back after 0.6 s; a `x` typed during `:sleep 1500m` is run after it). A script with no loop (the unit tests) does not wait.

## `getchar()` and the command line

`getchar()`, `getcharstr()` and `getcharmod()` give the next key with no mapping (`Editor::get_key`): the keys of the `:normal` or macro that runs (`rest`), the typeahead of a started mapping (`tb`), what `feedkeys()` queued, then the terminal. `getchar()` waits for the terminal with the loop of `evloop.rs` run nested (`key_reader`: it draws the screen first, so what a script echoed is seen, and it ends a lone `ESC` after `'ttimeoutlen'`); `getchar(-1)` waits too, `getchar(0)` takes what there is, `getchar(1)` (any other Number since 0.13) looks at it and gives its first byte as Neovim's `vpeekc()` does (128 for a key that is no char). Inside `:normal` nothing is waited for: the keys that are out are `<Esc>`. A key that is no char is a String, as `"\<F5>"` is, and `getcharmod()` has its Shift 2, Ctrl 4, Alt 8. `getcmdline()`, `getcmdpos()` and `getcmdtype()` tell about the command line being edited (`<expr>` mappings, `c_CTRL-R_=`), and are empty or 0 when none is; `getcmdtype()` is `-` for the lines of `:append`/`:insert` and of a here document typed at the prompt. `getcmdwintype()` is the type of the open command-line window (empty without one). `reg_recorded()` is the last register `q` recorded, wherever the `q` came from (a `:normal` or a mapping ends a recording too); `reg_recording()` the one being recorded.

A mapping that calls a function of its script has `<SNR>` in its keys (`:call <SID>F()<CR>`): on a command line and in Insert mode a `<Plug>` or `<SNR>` no mapping took is typed as its name, as Neovim does; in the other modes it is an error key and the rest of the mapping goes. `:call <SID>F()` and `:call <SNR>1_F()` are the function (they were `E129`).

## Text lock and queued keys

While an `<expr>` mapping (or abbreviation) is evaluated the text and the windows may not change (`scripts.textlock`): the commands that would are `E565` (the list is the one Neovim gave when each was tried), `:normal` is `E523`, `setline()` and `append()` `E565`; the cursor stays. A List or Dictionary the expression gives is the text of `string()`, a Funcref or Blob an error. The keys `feedkeys()` queued without `x` run when the key that is running is done, or at the end of the `:normal` that queued them (`run_feedq`).

## Strings

A key that is no char is a char of a private use plane in a string (`"\<F5>"`, `"\<M-a>"`, `"\<C-Left>"`; `getchar.rs` `mkey_char`/`char_mkey`; the cursor keys and the wheel have the ones `parse.rs` has had), so `:normal`, `feedkeys()` and `<expr>` can give any key, `<Plug>`, `<Cmd>`, `<SNR>` and `<Ignore>` too (they travel as `F` keys of numbers no terminal has). `:echo` shows them as the bytes Neovim has (`<80>k5`); `len()` still counts the char.

## Tests

`cases/map.vim` (the commands, the listings and their order, 788 cases), `cases/mapx.vim` (the keys they run: `:normal`, `feedkeys()`, every mode, `<expr>`, `<Cmd>`, `<Plug>`, textlock, special keys, recursion, partial matches, `<nowait>`, counts, registers, `.`; about 440 cases), `cases/mapfunc.vim` (the functions, 96), `cases/abbr.vim` (125) and `cases/abbrx.vim` (what typing does with abbreviations, about 700; the listings through `execute()`, where `showmap` adds a line break to the first row of a silent listing, and the messages of `E114`/`E115`, which keep the blanks after the quote), `cases/lmapx.vim` (about 550) and `cases/getchar.vim` (the key and command line functions, 113) are recorded from Neovim. They start with `mapclear | mapclear!` (and `abclear`) because of the default mappings. `getchar.rs` has unit tests for what a script cannot show: the timeout of a mapping that is only started, `'notimeout'`, `q` recording, the conversion of terminal keys.

## Not the same as Neovim

`shortcut:` comments say where in the code. `nvim_set_keymap()` and the Lua `desc`/`callback` of a mapping do not exist (no Lua, no API). `<silent>` hides the command line the mapping types (`cmd_silent`, `TKey::silent`), as Neovim does. Select mode is used by `:smap` and `:vmap` (typed text replaces the area before a mapping can see the key only when no mapping takes it, as in Neovim); Terminal mode does not exist, so `:tmap` is stored and listed and never used. `:lmap` is used in a search only through `'imsearch'`/`'iminsert'` (a `:` line starts without it). The keys `:normal` takes cannot hold the bytes of `K_SPECIAL`: they are the chars above. An `<expr>` error inside `:normal` names the command it was in.
