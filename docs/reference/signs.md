# Signs and the sign column

Signs are Neovim's extmarks with `sign_text`: `:sign` and the `sign_*()` functions (`sign.c`) in `crates/rim/src/editor/sign.rs`, and the
'signcolumn' of the window. There is no `nvim_buf_set_extmark()`; a sign is only made by `:sign place` and `sign_place()`.

## What a sign is

A sign placed in a buffer is a mark with a group (namespace, none for the global one), an id (the next number of the group when 0 is
asked), a priority (the one given, else the one of the definition, else 10), a position (row and byte column; the column is 0 until a
join moves the mark) and a copy of the text and the highlight groups of its definition (a redefinition updates the copies; `sign_undefine()`
keeps them, and the name is then shown as `[Deleted]`). The marks of a buffer are kept in the order of Neovim's mark tree: by position, and
an older mark before a newer one at the same position. `getbufinfo()` has the `signs` of the buffer in that order; `sign_getplaced()`
and the listing sort them by line, priority, id and age (`sign_row_cmp`, `sign_item_cmp`). A sign without text and without any group is
placed but not seen by `sign_getplaced()` and the listing (`mt_decor_sign`). A `text=` with a char that is not printable or past the two
cells gives `E239` before writing that char (`init_sign_text`): the chars before it stay in the definition, nothing else changes.

## Signs follow the text

A sign has right gravity, and goes with the line it is on:

- an edit is a splice (`marktree_splice`): a mark after the changed text moves, one inside it goes to the end of the new text, one at its
  start moves with the text;
- a delete removes the signs on the lines it deletes (`extmark_splice_delete`: the marks from the start of the text to the row the old
  text ends on, `no_undo` and `invalidate`);
- whole lines that are deleted, opened below a line (`o`, `:t`, `p`, `append()`, `setline()` past the end: `Editor::marks_below`), put
  above one or replaced by others (`:sort`, which also counts a line put where another one was, even of the same text) are
  `extmark_adjust` calls, not the net change of the text: the splices of `Editor::signs_follow` say how rim turns each edit of
  `Document` into one (the same cases as `adjust_marks` for the marks; a delete of the lines through the end, a join and a delete of the
  only empty line are told apart by `marks_dellines`);
- a line changed for a few chars (`x`, `r`, `J`) is the splice of the middle only, and a text of the same length (`gU`, `~`) one splice for
  each char that changed (`swapchar`);
- `:move` moves the signs with the lines (`extmark_move_region`: `SignOp::Move`);
- the splices of a change are kept in its undo header (`uh_extmark`: `Header::signs`); an undo applies them backwards, a redo forwards, so
  that a sign deleted with its line is not brought back (`no_undo`).
  Before a delete the header also gets `SignOp::SavePos` for each key of an extmark the delete takes along (`extmark_splice_delete`); an undo
  puts those keys back where they were and makes an invalidated mark valid again (`extmark_setraw`), a redo does nothing with them.
  `nvim_buf_set_extmark()` inside an open undo block (`!synced`) records an explicit set too (Neovim 0.13): a mark it moves gets both positions
  (undo puts the old one back, redo the new one), a mark it creates gets the position of each key for the redo only (undo leaves it to the
  splices); a redo revives a mark the undo invalidated.

Unloading a buffer keeps its signs; wiping it takes them.

## The sign column

'signcolumn' is a window option (`auto`, `auto:1`..`auto:9`, `auto:1-2`..`auto:8-9`, `yes`, `yes:1`..`yes:9`, `no`, `number`;
`check_signcolumn`). The width is `w_scwidth`: `no` and `number` (with 'number' or 'relativenumber') none, `yes[:N]` N, `auto` one when any
sign of the buffer has text, `auto:N` as many as the most signs with text on a line of the buffer (at most N), `auto:M-N` the same, at
least M. The width is `w_scwidth`, which is kept by the window: 'signcolumn' sets it from its limits (`check_signcolumn`, also when 'number' or 'relativenumber' change, a buffer is entered or a window is split), and drawing the window works it out from the signs of the buffer (`win_redraw_signcols`); `getwininfo()` `textoff` and the layout read what is there, so between two redraws a sign placed does not widen the column, as in Neovim. It sits between the fold column and the number column. `number` draws the first sign of the line in the number column
(two cells and the blank), which is then at least two cells wide while the buffer has a sign with text.

A line shows its signs with text side by side, the highest priority first, each over `SignColumn` (`CursorLineSign` on the cursor line
with 'cursorline'); on the cursor line the `culhl` group of the first sign replaces `texthl`. The `numhl` group of the first sign that has one
combines with the number, `linehl` with the whole line to the end of the window. A wrapped line shows its signs on the first row only. A
closed fold shows the signs of its first line.

The picture has no oracle: the Neovim in the tests is headless and draws nothing, so the width and the cells are covered by unit tests
(`sign_column_follows_signcolumn`, `sign_in_the_number_column_and_highlights`) and the rest by the corpora `sign` (the commands and
functions, 506 cases) and `signedit` (the signs through 700 sequences of edits, undo, redo, `:move`, `:sort`, `:s` with line breaks, joins, Visual block operators, `:g` with `:normal`, deletes of the whole buffer; all matching, over several seeds).
