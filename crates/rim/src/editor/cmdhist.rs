//! The command-line history: a port of `cmdhist.c`. Neovim keeps each history in a circular array of 'history' slots
//! whose empty slots end every walk; here each one is a `Vec`, oldest first, which is the same sequence with the holes
//! left out (an add past 'history' entries drops the oldest, a delete closes the gap).

/// `HIST_CMD`, `HIST_SEARCH`, `HIST_EXPR`, `HIST_INPUT`, `HIST_DEBUG`.
pub(super) const HIST_CMD: usize = 0;
pub(super) const HIST_SEARCH: usize = 1;
pub(super) const HIST_EXPR: usize = 2;
pub(super) const HIST_INPUT: usize = 3;
pub(super) const HIST_DEBUG: usize = 4;
const HIST_COUNT: usize = 5;

/// `history_names`.
const HISTORY_NAMES: [&str; HIST_COUNT] = ["cmd", "search", "expr", "input", "debug"];

/// `histentry_T`.
#[derive(Clone, Debug, PartialEq)]
pub(super) struct HistEntry {
    /// `hisnum`: the number of the entry, which grows with each one added to its history.
    pub num: i64,
    pub text: String,
    /// The separator a search was typed with (`/` or `?`), NUL for the others.
    pub(super) sep: char,
    /// Time the entry was added.
    pub timestamp: i64,
    /// Additional data from a ShaDa file.
    pub additional: super::buffers::AdditionalData,
}

#[derive(Debug, Default)]
pub(super) struct History {
    lists: [Vec<HistEntry>; HIST_COUNT],
    /// `hisnum`: the number of the newest entry of each history.
    hisnum: [i64; HIST_COUNT],
    /// `hislen`: the size of the tables, 'history' as of the last `init_history` (0 until the first one).
    hislen: usize,
    /// `hisidx` is on an empty slot: `del_history_idx` took the last entry, and `get_history_idx` gives the 0 of the slot.
    emptied: [bool; HIST_COUNT],
    /// `ccline.cmdfirstc`: the type of the last command line that was not nested, which stays after it ends.
    pub firstc: Option<char>,
    /// `last_maptick`: the `maptick` of the newest search added from keys, which the next search of the same keys replaces.
    last_maptick: Option<u64>,
}

/// `hist_char2type`.
pub(super) fn hist_char2type(c: char) -> Option<usize> {
    match c {
        ':' => Some(HIST_CMD),
        '=' => Some(HIST_EXPR),
        '@' => Some(HIST_INPUT),
        '>' => Some(HIST_DEBUG),
        '\0' | '/' | '?' => Some(HIST_SEARCH),
        _ => None,
    }
}

/// `get_histtype(name, len, false)`: a prefix of a name, or one of `:=@>?/`; an empty name is the history of the command
/// line being typed (`firstc`, NUL outside one: the search history).
pub(super) fn get_histtype(name: &str, firstc: Option<char>) -> Option<usize> {
    if name.is_empty() {
        return hist_char2type(firstc.unwrap_or('\0'));
    }
    if let Some(i) = HISTORY_NAMES
        .iter()
        .position(|n| n.len() >= name.len() && n[..name.len()].eq_ignore_ascii_case(name))
    {
        return Some(i);
    }
    let mut chars = name.chars();
    match (chars.next(), chars.next()) {
        (Some(c), None) if ":=@>?/".contains(c) => hist_char2type(c),
        _ => None,
    }
}

impl History {
    /// The entries of history `t`, oldest first.
    pub fn list(&self, t: usize) -> &[HistEntry] {
        &self.lists[t]
    }

    /// `init_history`: the tables take the size 'history' has now, keeping the newest entries.
    pub fn init(&mut self, p_hi: usize) {
        if p_hi == self.hislen {
            return;
        }
        for l in &mut self.lists {
            if l.len() > p_hi {
                l.drain(..l.len() - p_hi);
            }
        }
        self.hislen = p_hi;
        self.emptied = [false; HIST_COUNT];
    }

    /// `in_history(type, str, true, sep)`: the newest entry with that text (and separator, for a search) goes to the
    /// end with a new number.
    fn in_history(&mut self, t: usize, s: &str, sep: char) -> bool {
        let l = &mut self.lists[t];
        let Some(i) = l
            .iter()
            .rposition(|h| h.text == s && (t != HIST_SEARCH || h.sep == sep))
        else {
            return false;
        };
        let mut h = l.remove(i);
        self.hisnum[t] += 1;
        h.num = self.hisnum[t];
        h.timestamp = crate::editor::undo::now();
        h.additional = Default::default();
        l.push(h);
        true
    }

    /// `add_to_history`: an entry already there is moved to the end instead. `in_map` is the `maptick` of the keys that
    /// add it: a search replaces the one added before since no key was typed (the searches of one mapping or `:normal`).
    pub fn add(&mut self, t: usize, s: &str, sep: char, in_map: Option<u64>) {
        if self.hislen == 0 {
            return;
        }
        if t == HIST_SEARCH && in_map.is_some() {
            // `hisidx >= 0`: also the empty slot `del_history_idx` left.
            if in_map == self.last_maptick && (!self.lists[t].is_empty() || self.emptied[t]) {
                self.lists[t].pop();
                self.hisnum[t] -= 1;
            }
            self.last_maptick = None;
        }
        if self.in_history(t, s, sep) {
            return;
        }
        let l = &mut self.lists[t];
        if l.len() == self.hislen {
            l.remove(0);
        }
        self.hisnum[t] += 1;
        l.push(HistEntry {
            num: self.hisnum[t],
            text: s.to_string(),
            sep,
            timestamp: crate::editor::undo::now(),
            additional: Default::default(),
        });
        if t == HIST_SEARCH && in_map.is_some() {
            self.last_maptick = in_map;
        }
    }

    /// `get_history_idx`: the number of the newest entry, -1 for none.
    pub fn newest(&self, t: usize) -> i64 {
        if self.hislen == 0 {
            return -1;
        }
        self.lists[t]
            .last()
            .map_or(if self.emptied[t] { 0 } else { -1 }, |h| h.num)
    }

    /// `calc_hist_idx`: the entry with number `num` (> 0), or the one `-num` from the newest (< 0).
    pub fn calc_idx(&self, t: usize, num: i64) -> Option<usize> {
        let l = &self.lists[t];
        if self.hislen == 0 || l.is_empty() || num == 0 {
            return None;
        }
        if num > 0 {
            return l.iter().position(|h| h.num == num);
        }
        // A slot past the entries is empty.
        let back = usize::try_from(-num).ok().filter(|&b| b <= self.hislen)?;
        l.len().checked_sub(back)
    }

    /// `clr_history`.
    pub fn clear(&mut self, t: usize) -> bool {
        if self.hislen == 0 {
            return false;
        }
        self.lists[t].clear();
        self.hisnum[t] = 0;
        self.emptied[t] = false;
        true
    }

    /// `del_history_entry`: every entry `matches` takes goes.
    pub fn del_matching(&mut self, t: usize, mut matches: impl FnMut(&str) -> bool) -> bool {
        let l = &mut self.lists[t];
        let before = l.len();
        l.retain(|h| !matches(&h.text));
        self.emptied[t] = false;
        l.len() != before
    }

    /// `del_history_idx`.
    pub fn del_idx(&mut self, t: usize, num: i64) -> bool {
        let Some(i) = self.calc_idx(t, num) else {
            return false;
        };
        // The newest search goes: the next one of the same keys does not replace another.
        if t == HIST_SEARCH && i + 1 == self.lists[t].len() {
            self.last_maptick = None;
        }
        self.lists[t].remove(i);
        self.emptied[t] = self.lists[t].is_empty();
        true
    }

    /// Whether history `t` can be searched for entries to delete (`del_history_entry` returns false at once otherwise).
    pub fn has_entries(&self, t: usize) -> bool {
        self.hislen != 0 && !self.lists[t].is_empty()
    }
    /// The size of the tables (`hislen`), 0 until 'history' has been applied.
    pub fn capacity(&self) -> usize {
        self.hislen
    }

    /// The name of history `t` (`history_names`).
    pub fn name(t: usize) -> &'static str {
        HISTORY_NAMES[t]
    }

    /// The entries of history `t` with their timestamps, oldest first (`hist_iter`).
    pub fn entries(&self, t: usize) -> Vec<HistEntry> {
        self.lists[t].clone()
    }

    /// `hms_to_he_array`: history `t` becomes `entries`, numbered from 1.
    pub fn install(&mut self, t: usize, mut entries: Vec<HistEntry>) {
        for (i, e) in entries.iter_mut().enumerate() {
            e.num = i as i64 + 1;
        }
        self.hisnum[t] = entries.len() as i64;
        self.lists[t] = entries;
        self.emptied[t] = false;
    }

    /// `HIST_COUNT`.
    pub const fn count() -> usize {
        HIST_COUNT
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn texts(h: &History, t: usize) -> Vec<(i64, &str)> {
        h.list(t).iter().map(|e| (e.num, e.text.as_str())).collect()
    }

    #[cfg_attr(
        miri,
        ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
    )]
    #[test]
    fn entries_move_to_the_end_and_the_oldest_go_first() {
        let mut h = History::default();
        h.add(HIST_CMD, "a", '\0', None);
        assert!(
            texts(&h, HIST_CMD).is_empty(),
            "no table before init_history"
        );
        h.init(3);
        for s in ["a", "b", "c", "a", "d"] {
            h.add(HIST_CMD, s, '\0', None);
        }
        assert_eq!(texts(&h, HIST_CMD), [(3, "c"), (4, "a"), (5, "d")]);
        assert_eq!(
            (
                h.calc_idx(HIST_CMD, -1),
                h.calc_idx(HIST_CMD, -3),
                h.calc_idx(HIST_CMD, -4),
                h.calc_idx(HIST_CMD, 4)
            ),
            (Some(2), Some(0), None, Some(1))
        );
        // A search is the same entry only with the same separator.
        h.add(HIST_SEARCH, "x", '/', None);
        h.add(HIST_SEARCH, "x", '?', None);
        assert_eq!(texts(&h, HIST_SEARCH), [(1, "x"), (2, "x")]);
        // Searches of the same keys replace each other.
        h.add(HIST_SEARCH, "y", '/', Some(7));
        h.add(HIST_SEARCH, "z", '/', Some(7));
        h.add(HIST_SEARCH, "w", '/', Some(8));
        assert_eq!(texts(&h, HIST_SEARCH), [(2, "x"), (3, "z"), (4, "w")]);
        h.init(1);
        assert_eq!(texts(&h, HIST_CMD), [(5, "d")]);
        // The slot of the newest entry stays, empty: its number is 0.
        assert!(h.del_idx(HIST_CMD, 5) && h.newest(HIST_CMD) == 0);
        h.add(HIST_CMD, "e", '\0', None);
        assert_eq!(texts(&h, HIST_CMD), [(6, "e")]);
        assert!(h.del_matching(HIST_CMD, |s| s == "e") && h.newest(HIST_CMD) == -1);
        assert_eq!(
            (
                get_histtype("SE", None),
                get_histtype("", None),
                get_histtype("", Some(':')),
                get_histtype("x", None)
            ),
            (Some(HIST_SEARCH), Some(HIST_SEARCH), Some(HIST_CMD), None)
        );
    }
}
