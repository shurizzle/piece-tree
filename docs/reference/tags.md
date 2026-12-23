# Tags

`crates/rim/src/editor/tag.rs` is a port of Neovim's `tag.c`; the tags files of 'tags' are found by `next_tagfname` of
`script/filesearch.rs` (`get_tagfname`: each entry of 'tags' through `vim_findfile`, `;` up, `**` down, `./` the directory of the
current file, one visited list per file name as `ff_get_visited_list`). Compared with Neovim by the corpus `tag`
(`tools/tag_cases.py`, 350 cases in a directory of their own, all match) and by `ctrl_d_lists_tags_with_their_kind_and_file`,
`ctrl_click_jumps_to_a_tag_and_ctrl_right_click_pops_one` in `tests.rs`.

## Finding tags

`find_tags` is Neovim's state machine over each file (`findtags_in_file`, `findtags_get_all_tags`): the header lines
(`!_TAG_FILE_SORTED` 0, 1, 2 (folded case), `!_TAG_FILE_ENCODING`), a binary search in a sorted file ('tagbsearch'; `E431` and
`Before byte N` for a bad format, `E432` and a linear search for an unsorted one), 'taglength', 'tagrelative' (the file name of a
match is relative to the tags file), 'tagcase' (`followic`, `followscs`, `ignore`, `match`, `smart`; global-local), the priorities
of the matches (`MT_ST_CUR`, `MT_GL_CUR`, `MT_GL_OTH`, `MT_ST_OTH`, `MT_IC_*`, `MT_RE`: static, current file, case), at most
`TAG_MANY` for the completions, `E433: No tags file`, `E426: Tag not found`. A pattern (`:tag /pat`, `taglist()`, `:tselect /pat`)
is a Rust regex with `\<`, `\>`, `\k`, `\i` of Vim's syntax read (`tag_regex`); the search command of a tags line is a Vim pattern
without 'magic', translated by `nomagic_regex` (`\(`, `\*`, `\/`, `^`, `$`).

'tagfunc' (`findtags_apply_tfu`): called with the pattern, the flags (`c` at the cursor, `i` Insert completion, `r` a regexp) and
`{'buf_ffname': ...}`; `v:null` falls back to the files, a List of Dictionaries is the matches (`name`, `filename`, `cmd`, `kind`,
`user_data`, the other keys extra fields), anything else `E987`/`E986`; a "cmd" that is neither a line number nor one `/pat/`/`?pat?` with nothing after it is a generic Ex command, stored with a `|` terminator (dropped again by `jumpto_tag`), and one with a Tab, CR or NL is `E987` (`tagfunc_cmd_kind`, 9.2.0848); it may not change the tag stack (`E986` from
`settagstack()`, `E1299` when the window closes, `tfu_in_use`).

## The tag stack

`do_tag` keeps the tag stack of each window (`Window::tagstack`, `TAGSTACKSIZE` 20; copied by a split, adjusted by
`mark_adjust`, cut when a buffer is wiped): `:tag {name}` and `Ctrl+]` push, `:pop`/`Ctrl+T` (`E555`, `E73`), `:tag` (`E556`),
`:tnext`, `:tNext`/`:tprevious`, `:tfirst`/`:trewind`, `:tlast` (`E425`, `E428`), the count of each; `tag 2 of 3`, `tag 1 of 3 or
more`, `  Using tag with different case!` and the second of pause after them when the jump has a message; 'tagstack' off stops
the pushes; a missing file is `E429` and the next match is tried (`NOTAGFILE`). `:tags` lists the stack (`# TO tag FROM line in
file/text`, `>` at the current entry). `gettagstack()` and `settagstack()` (`r`, `a`, `t`; `E1206`, `E1174`, `E962`, `E714`)
read and write it.

`jumpto_tag`: the file through `getfile` (`E37` for a modified buffer, `:tag!` drops the changes; 'hidden' keeps the buffer),
then the command of the tag: a line number, or a search without 'magic' and with 'wrapscan' from the start of the buffer, again
ignoring case, then the guesses `^name\s*(` and `^[#a-zA-Z_].*\<name\s*(` of a C function (`E434`, `E435`); an Ex command runs
in the sandbox with `secure` (`E12`). 'cpoptions' `t` keeps the search pattern for `n`. The view (`mark_view_restore`) and the
folds ('foldopen' `tag`) follow.

## Commands and keys

`:tag`, `:tselect`, `:tjump`, `:stag`, `:stselect`, `:stjump` (a split, `:vertical` too; 'switchbuf' `useopen`, `vsplit`),
`:ptag`, `:ptselect`, `:ptjump`, `:ptnext`... and `:ppop` (the preview window, 'previewheight'), `:ltag`. `:tselect` and an
ambiguous `:tjump` hand the matches to `vim.ui.select()` (`select_tag_match`, `select_tag` of `vim._core.tag`; the default
picker is `script::ui_select`, `inputlist()` of `Select a tag:` and `N: {item}` rows: `>` at the current match, priority, kind
padded to 4 cells, name padded to the longest plus 2 (at least 18), file), roll back the pending tag stack change, and the
answer queues `<Cmd>[mods] {N}tag {name}<CR>` (`stag` for `:stselect`/`:stjump`; `feedkeys(…, 'in')`) in the typeahead.
`Ctrl+]` (with a count, in Visual mode the area), `g]`, `g Ctrl+]`, `CTRL-W ]`, `CTRL-W Ctrl+]`, `CTRL-W }` (preview),
`CTRL-W g]`, `CTRL-W g Ctrl+]`, `CTRL-W g}` (`nv_ident`, `do_nv_ident`: the identifier under the cursor, `E349`), Ctrl-click
and Ctrl-right-click.

## Completion

The command line completes tag names after the tag commands (`EXPAND_TAGS`; a backslash before `\`, `|` and `"`), and with
`tagfile` in 'wildoptions' (the default) `Ctrl+D` lists `tagname kind file` (`EXPAND_TAGS_LISTFILES`, `wild::listfiles_rows`).
`getcompletion(pat, 'tag')` and `'tag_listfiles'` give the names. Insert mode `Ctrl+X Ctrl+]` and the `]`/`t` items of 'complete'
are `get_next_tag_completion` (the pattern of the keyword completion, 'ignorecase' and 'smartcase'; 'showfulltag' shows the
declaration). `Ctrl+]` after `Ctrl+X` is not an abbreviation trigger.

`:ltag` puts the matches in a new location list of the window and jumps to the first ([quickfix.md](quickfix.md)).

Shortcuts: [limitations.md](limitations.md) (no help tags, only Latin-1 of
`!_TAG_FILE_ENCODING`, the order of the extra fields of `taglist()`).
