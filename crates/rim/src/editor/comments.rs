//! 'comments' and 'formatoptions': `get_leader_len`, `get_last_leader_offset` (`change.c`), `skip_comment` (`ops.c`) and the parts of
//! `copy_option_part` they use.

use super::Editor;

/// A comment leader found by `get_leader_len`: its length, and where the flags of the part of 'comments' that matched start.
pub(super) struct Leader {
    pub len: usize,
    pub flags: Option<usize>,
}

fn white(c: u8) -> bool {
    c == b' ' || c == b'\t'
}

/// The parts of an option value that `copy_option_part(.., ",")` gives, with the offset each starts at (`COM_MAX_LEN` is 50).
pub(super) fn option_parts(list: &str) -> Vec<(usize, Vec<u8>)> {
    let b = list.as_bytes();
    let (mut p, mut out) = (0, Vec::new());
    while p < b.len() {
        let (start, mut buf) = (p, Vec::new());
        if b[p] == b'.' {
            buf.push(b'.');
            p += 1;
        }
        while p < b.len() && b[p] != b',' {
            // A backslash before a separator is skipped.
            if b[p] == b'\\' && b.get(p + 1) == Some(&b',') {
                p += 1;
            }
            if buf.len() < 49 {
                buf.push(b[p]);
            }
            p += 1;
        }
        // `skip_to_option_part`.
        if b.get(p) == Some(&b',') {
            p += 1;
        }
        while b.get(p) == Some(&b' ') {
            p += 1;
        }
        out.push((start, buf));
    }
    out
}

/// A part split at its colon: the flags, and the string (`None` without a colon: the part is ignored).
pub(super) fn split_part(part: &[u8]) -> (Vec<u8>, Option<Vec<u8>>) {
    match part.iter().position(|&c| c == b':') {
        Some(c) => (part[..c].to_vec(), Some(part[c + 1..].to_vec())),
        None => (part.to_vec(), None),
    }
}

impl Editor {
    /// `has_format_option`: none with 'paste'.
    pub(super) fn has_format_option(&self, c: char) -> bool {
        !self.buf.opts.paste && self.buf.opts.formatoptions.contains(c)
    }

    /// `get_leader_len`: the length of the comment leader `line` starts with (after blanks), 0 when it is no comment.
    pub(super) fn get_leader_len(&self, line: &str, backward: bool, include_space: bool) -> Leader {
        let l = line.as_bytes();
        let at = |i: usize| l.get(i).copied().unwrap_or(0);
        let parts = option_parts(&self.buf.opts.comments);
        let mut i = 0;
        while white(at(i)) {
            i += 1;
        }
        let (mut result, mut got_com, mut middle_match_len) = (0, false, 0);
        let (mut flags, mut saved_flags): (Option<usize>, Option<usize>) = (None, None);
        // `part_buf` after the last part looked at: its flags, or the whole part without a colon.
        let mut last: Vec<u8> = Vec::new();
        while at(i) != 0 {
            let mut found_one = false;
            for (start, part) in &parts {
                if !got_com {
                    flags = Some(*start);
                }
                let (pf, string) = split_part(part);
                last = pf.clone();
                let Some(mut string) = string else { continue };
                // After a middle match only the middle and end parts count.
                if middle_match_len != 0 && !pf.contains(&b'm') && !pf.contains(&b'e') {
                    break;
                }
                // A nested comment was found: only nested ones go on.
                if got_com && !pf.contains(&b'n') {
                    continue;
                }
                if backward && pf.contains(&b'O') {
                    continue;
                }
                // A string that starts with white space needs some before it.
                if string.first().is_some_and(|&c| white(c)) {
                    if i == 0 || !white(at(i - 1)) {
                        continue;
                    }
                    while string.first().is_some_and(|&c| white(c)) {
                        string.remove(0);
                    }
                }
                let mut j = 0;
                while j < string.len() && string[j] == at(i + j) {
                    j += 1;
                }
                if j < string.len() {
                    continue;
                }
                // The 'b' flag needs a blank or the end of the line after the string.
                if pf.contains(&b'b') && !white(at(i + j)) && at(i + j) != 0 {
                    continue;
                }
                // A middle part can be a substring of the end part: keep looking.
                if pf.contains(&b'm') {
                    if middle_match_len == 0 {
                        middle_match_len = j;
                        saved_flags = Some(*start);
                    }
                    continue;
                }
                if middle_match_len != 0 && j > middle_match_len {
                    middle_match_len = 0;
                }
                if middle_match_len == 0 {
                    i += j;
                }
                found_one = true;
                break;
            }
            if middle_match_len != 0 {
                if !got_com {
                    flags = saved_flags;
                }
                i += middle_match_len;
                found_one = true;
            }
            if !found_one {
                break;
            }
            result = i;
            while white(at(i)) {
                i += 1;
            }
            if include_space {
                result = i;
            }
            // A comment that does not nest ends the search.
            got_com = true;
            if !last.contains(&b'n') {
                break;
            }
        }
        Leader { len: result, flags }
    }

    /// `get_last_leader_offset`: where the last comment leader of `line` starts, and the start of its flags in 'comments'. With
    /// `skip_first` a leader with the `f` flag is ignored, unless it is part of a three-piece comment.
    pub(super) fn get_last_leader_offset(
        &self,
        line: &str,
        skip_first: bool,
    ) -> Option<(usize, usize)> {
        let l = line.as_bytes();
        let at = |i: i64| {
            if i >= 0 {
                l.get(i as usize).copied().unwrap_or(0)
            } else {
                0
            }
        };
        let parts = option_parts(&self.buf.opts.comments);
        let (mut result, mut lower, mut i) = (None, 0i64, l.len() as i64);
        loop {
            i -= 1;
            if i < lower {
                break;
            }
            let mut found: Option<(usize, Vec<u8>, Vec<u8>)> = None;
            for (start, part) in &parts {
                let (pf, string) = split_part(part);
                let Some(com_leader) = string else { continue };
                if skip_first && pf.contains(&b'f') && !pf.iter().any(|c| b"sme".contains(c)) {
                    continue;
                }
                let mut string = com_leader.clone();
                if string.first().is_some_and(|&c| white(c)) {
                    if i == 0 || !white(at(i - 1)) {
                        continue;
                    }
                    while string.first().is_some_and(|&c| white(c)) {
                        string.remove(0);
                    }
                }
                let mut j = 0;
                while j < string.len() && string[j] == at(i + j as i64) {
                    j += 1;
                }
                if j < string.len() {
                    continue;
                }
                if pf.contains(&b'b') && !white(at(i + j as i64)) && at(i + j as i64) != 0 {
                    continue;
                }
                // A middle part only counts when only blanks come before it.
                if pf.contains(&b'm') {
                    let mut j = 0;
                    while j <= i && white(at(j)) {
                        j += 1;
                    }
                    if j < i {
                        continue;
                    }
                }
                found = Some((*start, pf, com_leader));
                break;
            }
            let Some((com_flags, pf, com_leader)) = found else {
                continue;
            };
            result = Some((i as usize, com_flags));
            if pf.contains(&b'n') {
                continue;
            }
            lower = i;
            // The leader may be a substring of another one: do not look in the middle of that.
            let com_leader: Vec<u8> = com_leader
                .iter()
                .copied()
                .skip_while(|&c| white(c))
                .collect();
            let len1 = com_leader.len() as i64;
            for (start, part) in &parts {
                if *start == com_flags {
                    continue;
                }
                let Some(string) = split_part(part).1 else {
                    continue;
                };
                let string: Vec<u8> = string.iter().copied().skip_while(|&c| white(c)).collect();
                let len2 = string.len() as i64;
                if len2 == 0 {
                    continue;
                }
                let mut off = if len2 > i { i } else { len2 };
                while off > 0 && off + len1 > len2 {
                    off -= 1;
                    if string[off as usize..] == com_leader[..(len2 - off) as usize] {
                        lower = lower.min(i - off);
                    }
                }
            }
        }
        result
    }

    /// `skip_comment`: the length of the comment leader to skip when `process` (0 when the line is no comment or starts with the end of one),
    /// and whether the line ends in a comment that is not closed. `skip_first`: a leader with the `f` flag is no unclosed comment.
    pub(super) fn skip_comment(
        &self,
        line: &str,
        process: bool,
        include_space: bool,
        skip_first: bool,
    ) -> (usize, bool) {
        let com = self.buf.opts.comments.as_bytes();
        // The flags of a part up to `COM_END` or the colon: whether the first of them is the end.
        let ends_comment = |from: usize| {
            com[from..]
                .iter()
                .find(|&&c| c == b'e' || c == b':')
                .copied()
        };
        let is_comment = self
            .get_last_leader_offset(line, skip_first)
            .is_some_and(|(_, fl)| ends_comment(fl) != Some(b'e'));
        if !process {
            return (0, is_comment);
        }
        let lead = self.get_leader_len(line, false, include_space);
        let (Some(fl), true) = (lead.flags, lead.len != 0) else {
            return (0, is_comment);
        };
        // The end part of a three-part comment is not removed, nor a leader with the `f` flag (it starts a new item) unless it is
        // part of a three-piece comment.
        let flags = &com[fl..com[fl..]
            .iter()
            .position(|&c| c == b'e' || c == b':')
            .map_or(com.len(), |n| fl + n)];
        let (first, three_piece) = (
            flags.contains(&b'f'),
            flags.iter().any(|&c| c == b's' || c == b'm'),
        );
        (
            if ends_comment(fl) == Some(b'e') || (first && !three_piece) {
                0
            } else {
                lead.len
            },
            is_comment,
        )
    }
}
