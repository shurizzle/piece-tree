//! `current_tagblock` (`it`, `at`) of `textobject.c`, with `do_searchpair` for the two patterns it uses worked out by hand: the regex of
//! Vim (`\_s`, `\_[^>]\{-}`, `$`) is written for the `regex` crate and tried at each `<` of the text.
// shortcut: the whole text is scanned for tags on each use (O(n)), upgrade to a window around the cursor when a large file needs it

use regex::Regex;

use super::{Editor, Pos};

/// What the object found: the start, the end (where the cursor goes in Visual mode) and whether the end is inclusive (an operator).
pub(super) struct Tag {
    pub start: Pos,
    pub end: Pos,
    pub inclusive: bool,
}

impl Editor {
    /// The char at `p`, NUL at the end of its line.
    fn gch(&self, p: Pos) -> char {
        if p.1 < self.line_chars(p.0) {
            self.char_at(p)
        } else {
            '\0'
        }
    }

    /// `in_html_tag`: the cursor is on a `<aaa>` (`end_tag`: `</aaa>`) tag; `<aaa/>` does not count.
    fn in_html_tag(&self, cursor: Pos, end_tag: bool) -> bool {
        let line = self.buf.doc.text().line(cursor.0);
        let b = line.as_bytes();
        let at = |i: usize| b.get(i).copied().unwrap_or(0);
        let mut p = self.line_byte(cursor.0, cursor.1);
        while p > 0 {
            // Find the `<` under or before the cursor, but not past a `>`.
            if at(p) == b'<' {
                break;
            }
            p = line[..p].char_indices().next_back().map_or(0, |(i, _)| i);
            if at(p) == b'>' {
                break;
            }
        }
        if at(p) != b'<' {
            return false;
        }
        let mut pos = (cursor.0, self.line_col(cursor.0, p));
        p += 1;
        if end_tag {
            return at(p) == b'/';
        }
        if at(p) == b'/' {
            return false;
        }
        // The matching `>` is not preceded by `/`.
        let mut lc = '\0';
        loop {
            if self.inc_cur(&mut pos) < 0 {
                return false;
            }
            let c = self.gch(pos);
            if c == '>' {
                break;
            }
            lc = c;
        }
        lc != '/'
    }

    /// `do_searchpair("<[^ \t>/!]\+\%(\_s\_[^>]\{-}[^/]>\|$\|\_s\=>\)", "", "</[^>]*>", BACKWARD, ...)`: the start of the unclosed tag before
    /// byte `from`.
    fn tag_back(text: &str, from: usize) -> Option<usize> {
        let start = Regex::new(r"\A<[^ \t>/!\n]+(?:[ \t\n][^>]*?[^/\n]>|(?m:$)|[ \t\n]?>)")
            .expect("a valid pattern");
        let end = Regex::new(r"\A</[^>\n]*>").expect("a valid pattern");
        let (mut nest, mut i) = (1, from);
        while let Some(k) = memchr::memrchr(b'<', &text.as_bytes()[..i]) {
            i = k;
            if start.is_match(&text[k..]) {
                nest -= 1;
                if nest == 0 {
                    return Some(k);
                }
            } else if end.is_match(&text[k..]) {
                nest += 1;
            }
        }
        None
    }

    /// `do_searchpair("<aaa\>\%(\_s\_[^>]\{-}\_[^/]>\|\_s\?>\)\c", "", "</aaa>\c", FORWARD, ...)`: the `</aaa>` that closes the tag
    /// whose name starts at byte `from`.
    fn tag_fwd(text: &str, from: usize, name: &str) -> Option<usize> {
        let n = regex::escape(name);
        let start = Regex::new(&format!(r"(?i)\A<{n}\b(?:[ \t\n][^>]*?[^/]>|[ \t\n]?>)")).ok()?;
        let end = Regex::new(&format!(r"(?i)\A</{n}>")).ok()?;
        let (mut nest, mut i) = (1, from + 1);
        while let Some(k) = memchr::memchr(b'<', &text.as_bytes()[i.min(text.len())..]) {
            let k = i + k;
            if start.is_match(&text[k..]) {
                nest += 1;
            } else if end.is_match(&text[k..]) {
                nest -= 1;
                if nest == 0 {
                    return Some(k);
                }
            }
            i = k + 1;
        }
        None
    }

    /// `current_tagblock`: from `cur`, with the Visual anchor `vis` when Visual mode is active.
    pub(super) fn current_tagblock(
        &self,
        cur: Pos,
        vis: Option<Pos>,
        count_arg: usize,
        include: bool,
    ) -> Result<Tag, ()> {
        let text = self
            .buf
            .doc
            .text()
            .slice(0..self.buf.doc.text().len())
            .into_owned();
        let excl = self.sel_exclusive();
        let (mut count, mut do_include, mut is_inclusive) = (count_arg, include, true);
        let mut cursor = cur;
        let (mut old_end, mut old_start) = (cur, cur);
        if vis.is_none() || excl {
            self.decl(&mut old_end);
        }
        // If we start on `<aaa>` select that block.
        if vis.is_none_or(|v| v == cursor) {
            // Ignore the indent.
            while self.in_indent_at(cursor, 1) {
                if self.inc_cur(&mut cursor) != 0 {
                    break;
                }
            }
            if self.in_html_tag(cursor, false) {
                // On a start tag: move to its `>`.
                while self.gch(cursor) != '>' {
                    if self.inc_cur(&mut cursor) < 0 {
                        break;
                    }
                }
            } else if self.in_html_tag(cursor, true) {
                // On an end tag: move to just before it.
                while self.gch(cursor) != '<' {
                    if self.dec_cur(&mut cursor) < 0 {
                        break;
                    }
                }
                self.dec_cur(&mut cursor);
                old_end = cursor;
            }
        } else if let Some(v) = vis.filter(|v| *v < cursor) {
            old_start = v;
            cursor = v;
        } else if let Some(v) = vis {
            old_end = v;
        }
        loop {
            // Search backwards for the unclosed `<aaa>`: its position is `start_pos`.
            for _ in 0..count {
                let from = self.offset_of(cursor);
                let Some(k) = Self::tag_back(&text, from) else {
                    return Err(());
                };
                cursor = self.pos_of(k);
            }
            let mut start_pos = cursor;
            // Search for the matching `</aaa>`: first isolate the `aaa`.
            self.inc_cur(&mut cursor);
            let line = self.buf.doc.text().line(cursor.0);
            let b0 = self.line_byte(cursor.0, cursor.1);
            // The name ends at a `>`, a blank, a Tab or the end of the line.
            let name: String = line[b0.min(line.len())..]
                .chars()
                .take_while(|c| !matches!(c, '>' | ' ' | '\t'))
                .collect();
            if name.is_empty() {
                return Err(());
            }
            let found = Self::tag_fwd(&text, self.offset_of(cursor), &name);
            let Some(k) = found else {
                // Can't find the other end: maybe an HTML tag without a matching end; search backwards for another starting tag.
                count = 1;
                cursor = start_pos;
                continue;
            };
            cursor = self.pos_of(k);
            if cursor < old_end {
                // The end is before the previous end: try the next starting tag backwards.
                count = 1;
                cursor = start_pos;
                continue;
            }
            if do_include {
                // Include up to the `>`.
                while self.gch(cursor) != '>' {
                    if self.inc_cur(&mut cursor) < 0 {
                        break;
                    }
                }
            } else {
                // Exclude the `<` of the end tag. When the closing tag is on a new line, do not decrement the cursor, but make the
                // operation exclusive, so that the line break is selected.
                let c = self.gch(cursor);
                if c == '<' && vis.is_none() && cursor.1 == 0 {
                    is_inclusive = false;
                } else if c == '<' {
                    self.dec_cur(&mut cursor);
                }
            }
            let end_pos = cursor;
            if !do_include {
                // Exclude the start tag, but skip over `>` when it appears in quotes.
                let mut in_quotes = false;
                cursor = start_pos;
                while self.inc_cur(&mut cursor) >= 0 {
                    let c = self.gch(cursor);
                    if c == '>' && !in_quotes {
                        self.inc_cur(&mut cursor);
                        start_pos = cursor;
                        break;
                    } else if c == '"' || c == '\'' {
                        in_quotes = !in_quotes;
                    }
                }
                cursor = end_pos;
                // In Visual mode with the same text as before: include the tags and try again.
                if vis.is_some() && start_pos == old_start && end_pos == old_end {
                    do_include = true;
                    cursor = old_start;
                    count = count_arg;
                    continue;
                }
            }
            if vis.is_some() {
                // The end before the start: there is no text between the tags, select the char under the cursor.
                if end_pos < start_pos {
                    cursor = start_pos;
                } else if excl {
                    self.inc_cur(&mut cursor);
                }
                return Ok(Tag {
                    start: start_pos,
                    end: cursor,
                    inclusive: true,
                });
            }
            if end_pos < start_pos {
                // No text between the tags: an empty area.
                return Ok(Tag {
                    start: start_pos,
                    end: start_pos,
                    inclusive: false,
                });
            }
            return Ok(Tag {
                start: start_pos,
                end: end_pos,
                inclusive: is_inclusive,
            });
        }
    }
}
