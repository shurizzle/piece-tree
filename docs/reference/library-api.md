# `piece-tree` public API

Exports: `Text`, `Chunks`, `Document`, `LineEnding`, `Regex`, `RegexError`, `Groups` (the byte ranges of the groups of one match), `TextCursor`, `RegexCursor` (re-export of `regex_cursor::Cursor`, the trait `TextCursor` implements: `chunk`, `advance`, `offset`). All offsets are **bytes**.

## `Text`

Immutable. Edits return a new `Text`; `self` is unchanged. `Send + Sync`; `Clone` is two `Arc` increments. Versions derived from each other share an append-only add chunk, so typing at the same spot keeps extending one piece.

| Method | Returns | Panics | Notes |
|---|---|---|---|
| `new()` / `default()` | empty text | — | |
| `From<&str>` | text | — | input normalized to `\n`; copies |
| `From<String>` | text | — | same, but a large text without `\r` keeps the `String`'s buffer (no copy) |
| `len()` | bytes | — | O(1) |
| `is_empty()` | bool | — | |
| `line_count()` | `\n` count + 1 | — | empty text has 1 line |
| `ptr_eq(&other)` | same version? | — | identity, not content equality |
| `insert(&mut self, off, &str)` | `()` | `out of bounds`, `char boundary` | normalizes input; empty input changes nothing; extends the previous piece when typing contiguously. In place: the nodes of the path that no other version shares are edited where they are, a shared node is cloned alone, so an unshared value allocates only the new pieces (typing 13 ns per key against 61, paste 330 ns against 611); clones taken before the call are never affected ([decisions.md](../design/decisions.md) D19, D20) |
| `delete(&mut self, Range)` | `()` | `invalid range` (start > end), `out of bounds`, `char boundary` | empty range changes nothing. In place, same sharing rules: a range inside one piece edits the path in place (backspace 19.5 ns against 52); a range that spans pieces or equals one is split out of its subtree and the sides joined. To keep the old version, `clone()` first (O(1)) |
| `apply_edits(&[(Range, &str)])` | `Text` | `invalid range` (reversed, unsorted or overlapping ranges), `out of bounds`, `char boundary` | many edits in one pass; ranges are offsets of *this* text, sorted by start and not overlapping (an edit may start where the previous ends; inserts at one offset apply in order); no effective edit → same version ([algorithms.md](../design/algorithms.md)) |
| `offset_to_line(off)` | 0-based line | `out of bounds` (off > len) | offset at a `\n` → line it ends |
| `line_to_offset(line)` | start byte | `out of bounds` (line ≥ line_count) | |
| `line(i)` | `Cow<str>` without `\n` | `out of bounds` | one descent and borrowed if the line is inside one piece |
| `char_count()` | chars | — | O(n) |
| `offset_to_char(off)` / `char_to_offset(ch)` | char index / byte offset | `out of bounds`, `char boundary` | O(n) scan of the pieces up to the offset |
| `line_end(line)` | byte offset of the line's `\n` (or the end) | `out of bounds` | |
| `line_char_len(line)` | chars in the line | `out of bounds` | O(line length), reads the pieces in place (no copy) |
| `chars_in(Range<usize>)` | chars in a byte range (char boundaries) | `invalid range` | O(range length), no copy, no allocation |
| `line_col_to_offset(line, col)` / `offset_to_line_col(off)` | char columns ↔ bytes | `out of bounds` (line, or col > line length), `char boundary` | O(line length), no copy |
| `is_char_boundary(off)` / `floor_char_boundary(off)` | bool / boundary at or before `off` (clamped) | — | |
| `slice(Range)` | `Cow<str>` | `invalid range` (reversed or end > len), `char boundary` (from `str`) | borrowed if in one piece |
| `chunks()` | `Chunks<'_>` iterator of `&str` | — | one item per piece, in order (contiguous typing yields one piece) |
| `chunks_in(Range)` | `ChunksIn<'_>` iterator of `&str` | `invalid range`, `char boundary` (checked when called) | the parts of the pieces overlapping the range, in order, always borrowed, never empty; one O(height) descent then O(1) per part |
| `lines_in(Range)` | `LinesIn<'_>` iterator of `Cow<str>` | same as `chunks_in` | the lines of the range without `\n`, exactly `slice(range).split('\n')` (empty range: one `""`; trailing `\n`: last empty line); borrowed unless the line spans pieces, so only those allocate |
| `write_to(impl Write, LineEnding)` | `io::Result<()>` | — | writes with `\n` converted to the ending; propagates writer errors. A clone is a snapshot: write it on another thread while the original is edited (rim's background `:w`) |
| `piece_count()` / `chunk_count()` | pieces (tree nodes) / distinct chunks referenced, the add chunk included | — | O(pieces) walks |
| `memory_bytes()` | approximate heap bytes kept alive: chunks at capacity plus tree nodes | — | O(pieces); versions share both, so a sum over versions overcounts |
| `compact(max)` | `Text` | — | runs of consecutive pieces copied into new owned chunks of at most `max` bytes (longer pieces stay shared, balanced rebuild); same content, `self` and other versions untouched; returns `self` (same version) when no run has two pieces; O(pieces + bytes copied) |
| `Display` / `to_string()` | full text | — | |
| `find_iter`, `find_from`, `find_from_until`, `find_iter_in`, `find_iter_in_until`, `rfind_before`, `rfind_before_until`, `replacement_at`, `captures_from`, `expand_groups`, `replace_all`, `replace_matching`, `cursor`, `cursor_at` | — | `out of bounds` (`find_from`/`find_from_until`/`rfind_before`/`rfind_before_until`/`replacement_at`/`captures_from`/`cursor_at`), `invalid range` (`find_iter_in`, `find_iter_in_until`) | regex search; the `_until` ones take a deadline and give `Err(TimedOut)` past it; see [search.md](search.md) |

## `Document`

| Method | Notes |
|---|---|
| `new(&str)` | detects `LineEnding`, normalizes text, empty history |
| `from_string(String)` | same, taking over the buffer of large files (no copy) |
| `text() -> &Text` | current version |
| `swap_text(Text) -> Text` | puts another text in place of the current version's, with no version and no edit, and returns the one it replaced; the caller puts that back before any edit or history move (rim shows the lines `:s` has substituted so far to a `\=` expression) |
| `eol()` / `set_eol(LineEnding)` | output ending; changing it is not an undo step |
| `insert(off, &str)` / `delete(Range)` | same panics as `Text`; an effective edit makes a new version (a child of the current one); no-ops do nothing. Inside an open group `insert`, `delete` and `splice` edit the group's version in place (`Text::insert` / `delete`), about 3.7x cheaper per key than a version per key |
| `splice(Range, &str)` | replace a range as one edit; same content is not a change |
| `apply_edits(&[(Range, &str)])` | `Text::apply_edits` as one change: one version, one undo step; `last_edits` has one edit per effective edit (each start in the text left by the previous ones); nothing to change → no version |
| `begin_group()` / `end_group() -> bool` / `group(f)` | edits in a group make one version; nestable (outermost counts); `end_group` says whether it made one; any history move closes open groups |
| `undo() -> bool` / `redo() -> bool` | to the parent / the child last created or left; false at the ends |
| `earlier(n)` / `later(n)` | `n` versions back/forward in creation order, across branches (vim `g-`/`g+`) |
| `earlier_time(Duration)` / `later_time(Duration)` | by timestamp (vim `:earlier 10s`) |
| `goto(seq) -> bool` | to version `seq` (clamped), through the common ancestor |
| `seq()` / `history_len()` / `versions()` | current version number, count, and `Version { seq, parent, edits, leaf, time }` for each |
| `last_edits() -> &[Edit]` | edits made by the last call (an edit, or a history move's path); empty after a no-op, including group calls |
| `replace_all(&Regex, &str) -> usize` | regex replace as one undo step ([search.md](search.md)) |
| `replace_matching(&Regex, &str, keep) -> usize` | same, only the matches `keep(range)` accepts; `last_edits` has one edit per replaced match |
| `plan_replace(&Regex, &str, from, keep) -> Replacement` / `apply_replacement(Replacement) -> usize` | `replace_matching` in two steps, for a caller that must prepare before the text changes (rim saves undo lines first): `Replacement::edits()`/`text()` show the result, planning changes nothing; applying a plan made for another text panics. The matches are searched from byte `from` (the text before it visible to look-behind assertions), so a match that starts before it cannot take one after it (rim's `:s` searches from the first line of its range) |
| `plan_replace_eol(&Regex, &str, from, keep) -> Replacement` | `plan_replace` where the last line ends with a line break the text does not hold: a match may take it (Vim's `:s` with `\n` at the end of the last line). The edit that takes it ends at the end of the text; an empty match after it is dropped |
| `plan_replace_by(&Regex, rep, from, keep)` / `plan_replace_eol_by(&Regex, rep, from, keep) -> Replacement` | `plan_replace` / `plan_replace_eol` with the replacement of each match the `String` that `rep(&Groups)` makes of its groups (byte ranges in the text searched, `None` for a group that took no part), taken as it is (no `$`), its line endings normalized; for replacements computed per match (rim's `\=`) |
| `reopen_group() -> bool` | opens a group on the current version when it is the newest one (an editor's `:undojoin`): the next edits grow it instead of making a version |
| `new_version()` | a version equal to the current text with no edits (an editor's undo step is made before the text is known to differ); inside a group the group owns it |
| `compact(max)` | the current version's text becomes `Text::compact(max)` (same content; `last_edits` empty); history kept, other versions keep their own pieces |
| `drop_history_before(seq) -> bool` | forgets every version that is neither `seq` nor made from it, freeing their texts and the chunks only they use; `seq` becomes version 0, the rest renumbered in creation order; false (no change) when `seq` does not exist or the current version is not in its subtree; closes open groups |
| `write_to(impl Write) -> io::Result<()>` | `Text::write_to` with `eol()`; propagates writer errors |
| `Display` / `to_string()` | the text with `eol()` line endings, the same bytes as `write_to` (for I/O use `write_to`) |

## `Edit`, `map_offset`

`Edit { start, old_len, new_len }`: one change; a list applies in order, each start in the text left by the previous ones. `Edit::inverse()` undoes it; `Edit::map(off)` and `map_offset(&[Edit], off)` move a position through changes (before: unchanged; after: shifted; inside a replaced range: to its start; an insertion at `off` pushes it).

## `LineEnding`

`Lf` (default), `Cr`, `CrLf`; `detect(&str)`, `as_str()`, `Display`, `FromStr`. See [../design/line-endings.md](../design/line-endings.md).

## Example

The crate-level doctest in `crates/piece-tree/src/lib.rs` shows load, insert, snapshot, undo and CRLF output.
