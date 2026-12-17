# Going to a file

`crates/rim/src/editor/gotofile.rs` ports `nv_gotofile` of `normal.c`, `wingotofile` of `window.c` and the names they take
(`grab_file_name`, `file_name_in_line`, `find_file_name_in_path`, `eval_includeexpr` of `file_search.c`); `:find` and `:sfind`
are `ex_find` in `ex.rs`. Compared with Neovim by the corpus `gotofile` (`tools/gotofile_cases.py`, 301 cases in a directory of
their own, all match).

- `gf`, `gF` (the line number after the name: `name:20`, `name(20)`, `name line 20`), `[f`, `]f`, the count (the `count`th file of
  'path'), their Visual forms (the text of the area, one line), `CTRL-W f`, `CTRL-W F`, `CTRL-W Ctrl+F` (a new window; 'switchbuf'
  `useopen`/`usetab` jump to a window that has the buffer). The name under the cursor follows 'isfname', a URL (`file:/x`) is kept
  as it is, `E446`/`E447` when there is none or it is not found; a modified buffer without 'hidden' is `E37`; 'winfixbuf' is
  `E1513`. The jump list keeps the position left.
- 'includeexpr' (buffer): evaluated with `v:fname` (textlock, the local variables of a caller hidden), in the sandbox when it was set
  from a modeline or in the sandbox; its result is looked for in 'path' with 'suffixesadd'.
- `:find` and `:sfind` (`:find!`, a count, the range of `:sfind` as the size): the file in 'path', or with 'findfunc' (global-local,
  a function name or a lambda) the `count`th name its List gives (`E345`, `E347`, `E1514`); the completion of `:find` is
  `uniquefy_paths` over 'path', or what 'findfunc' gives with `cmdcomplete` true.
- 'switchbuf' (`useopen`, `usetab`, `split`, `vsplit`, `newtab`, `uselast`; `E474`): `:sbuffer`, `CTRL-W f`, the tag commands.
- 'modelineexpr': without it a modeline may not set the expression options ('includeexpr', 'foldexpr', 'formatexpr',
  'indentexpr', 'statusline'... `E992`); a modeline that sets one marks it insecure.

Shortcuts: no 'autowrite' before the buffer is left, no `RESET_BINDING` ('scrollbind'), `;` and `**N` of 'path' as Neovim keeps
them ([limitations.md](limitations.md)). `CTRL-W gf`/`gF` open a tab page ([tabpages.md](tabpages.md)).
