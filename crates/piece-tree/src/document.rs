use std::{
    fmt,
    io::{self, Write},
    mem,
    ops::Range,
    time::{Duration, Instant},
};

use crate::{
    LineEnding, Regex, Text,
    search::{Groups, Rep},
};

/// One change between two versions: `old_len` bytes at `start` became `new_len` bytes.
///
/// A list of edits applies in order: each `start` is an offset in the text left by the
/// previous edits.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Edit {
    pub start: usize,
    pub old_len: usize,
    pub new_len: usize,
}

impl Edit {
    /// The edit that undoes this one.
    pub fn inverse(self) -> Edit {
        Edit {
            start: self.start,
            old_len: self.new_len,
            new_len: self.old_len,
        }
    }

    /// Where offset `off` of the old text ends up: before the edit it stays, after it shifts,
    /// inside a replaced range it moves to the range start. An insertion at `off` pushes it.
    pub fn map(self, off: usize) -> usize {
        if off < self.start {
            off
        } else if off >= self.start + self.old_len {
            off - self.old_len + self.new_len
        } else {
            self.start
        }
    }
}

/// Maps `off` through `edits` in order (see [`Edit::map`]).
pub fn map_offset(edits: &[Edit], off: usize) -> usize {
    edits.iter().fold(off, |o, e| e.map(o))
}

/// What [`Document::versions`] reports about one version.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Version {
    pub seq: usize,
    /// The version it was made from (the root reports itself).
    pub parent: usize,
    /// Number of edits from the parent.
    pub edits: usize,
    /// Whether no version was made from it (a branch tip).
    pub leaf: bool,
    pub time: Instant,
}

/// A replacement planned by [`Document::plan_replace`].
pub struct Replacement {
    base: Text,
    next: Text,
    edits: Vec<Edit>,
}

impl Replacement {
    /// One [`Edit`] per replaced match, in order (each start is in the text left by the previous ones).
    pub fn edits(&self) -> &[Edit] {
        &self.edits
    }

    /// The text after the replacement.
    pub fn text(&self) -> &Text {
        &self.next
    }
}

/// A version in the history tree.
struct State {
    text: Text,
    /// Index of the version this one was made from; the root points to itself.
    parent: usize,
    /// Edits from the parent's text to this one, as a range of `Document::log`.
    edits: Range<usize>,
    /// Child that `redo` goes to: the last one created or left by `undo`.
    redo: Option<usize>,
    time: Instant,
}

/// A [`Text`] with an undo tree and an output line ending.
///
/// Every effective edit (or every group of edits, see [`Document::begin_group`]) makes a new
/// version. Versions form a tree: editing after an undo starts a branch and keeps the old one,
/// reachable with [`Document::goto`], [`Document::earlier`] and [`Document::later`]. A version's
/// number ([`Document::seq`]) is its creation order, 0 being the loaded text. Moving between
/// versions only swaps roots; [`Document::last_edits`] says how offsets moved.
pub struct Document {
    eol: LineEnding,
    states: Vec<State>,
    cur: usize,
    /// Open [`Document::begin_group`] calls, and the version the open group writes into.
    depth: usize,
    group: Option<usize>,
    /// Every version's edits, back to back. The open group's version is always the newest, so its
    /// edits are the tail and can grow in place.
    log: Vec<Edit>,
    last: Vec<Edit>,
}

impl Document {
    /// Loads `s`, detecting its line ending and normalizing it internally to `\n`.
    pub fn new(s: &str) -> Self {
        Self::with_text(Text::from(s), LineEnding::detect(s))
    }

    /// Like [`Document::new`], taking over `s`'s buffer when possible (no copy of large files).
    pub fn from_string(s: String) -> Self {
        let eol = LineEnding::detect(&s);
        Self::with_text(Text::from(s), eol)
    }

    fn with_text(text: Text, eol: LineEnding) -> Self {
        let root = State {
            text,
            parent: 0,
            edits: 0..0,
            redo: None,
            time: Instant::now(),
        };
        Self {
            eol,
            states: vec![root],
            cur: 0,
            depth: 0,
            group: None,
            log: Vec::new(),
            last: Vec::new(),
        }
    }

    pub fn text(&self) -> &Text {
        &self.states[self.cur].text
    }

    /// Puts `text` in place of the current version's text, without making a version or recording an edit, and returns the
    /// text it replaces. For a caller that shows another text for a moment (an editor's `:s` expression reads the lines it
    /// has substituted so far) and puts the returned one back before any edit or history move: they assume the version's text.
    pub fn swap_text(&mut self, text: Text) -> Text {
        std::mem::replace(&mut self.states[self.cur].text, text)
    }

    pub fn eol(&self) -> LineEnding {
        self.eol
    }

    pub fn set_eol(&mut self, eol: LineEnding) {
        self.eol = eol;
    }

    pub fn insert(&mut self, off: usize, s: &str) {
        let edit = Edit {
            start: off,
            old_len: 0,
            new_len: s.len(),
        };
        if let Some(text) = self.group_text() {
            let len = text.len();
            text.insert(off, s);
            let changed = text.len() != len;
            self.record_in_group(edit, changed);
            return;
        }
        let mut next = self.text().clone();
        next.insert(off, s);
        self.apply(next, &[edit]);
    }

    pub fn delete(&mut self, range: Range<usize>) {
        let edit = Edit {
            start: range.start,
            old_len: range.len(),
            new_len: 0,
        };
        if let Some(text) = self.group_text() {
            let len = text.len();
            text.delete(range);
            let changed = text.len() != len;
            self.record_in_group(edit, changed);
            return;
        }
        let mut next = self.text().clone();
        next.delete(range);
        self.apply(next, &[edit]);
    }

    /// Replaces `range` with `s` as one change (one version, one [`Edit`]).
    pub fn splice(&mut self, range: Range<usize>, s: &str) {
        if self.text().range_eq(range.clone(), s) {
            // Same content (e.g. replacing a word with itself): not a change.
            self.last.clear();
            return;
        }
        let edit = Edit {
            start: range.start,
            old_len: range.len(),
            new_len: s.len(),
        };
        if let Some(text) = self.group_text() {
            text.delete(range.clone());
            text.insert(range.start, s);
            self.record_in_group(edit, true);
            return;
        }
        let mut next = self.text().clone();
        next.delete(range.clone());
        next.insert(range.start, s);
        self.apply(next, &[edit]);
    }

    /// The current version when an open group already owns it (the history keeps only the group's
    /// first version), so an edit may change it in place; a clone held elsewhere just makes the
    /// in-place calls copy the shared nodes.
    fn group_text(&mut self) -> Option<&mut Text> {
        (self.depth > 0 && self.group == Some(self.cur)).then(|| &mut self.states[self.cur].text)
    }

    /// [`Document::apply`] for an edit made in place on the group's version.
    fn record_in_group(&mut self, edit: Edit, changed: bool) {
        self.last.clear();
        if changed {
            self.last.push(edit);
            self.log.push(edit);
            self.states[self.cur].edits.end = self.log.len();
        }
    }

    /// [`Text::apply_edits`] as one change (one version, one undo step). [`Document::last_edits`]
    /// lists one [`Edit`] per effective edit; with nothing to change there is no version.
    pub fn apply_edits(&mut self, edits: &[(Range<usize>, &str)]) {
        let (next, spans) = self.text().apply_edits_spans(edits);
        self.apply(next, &Text::edits_of(&spans));
    }

    /// Records `next` (with the edits that produced it) as a new version, or into the open group.
    fn apply(&mut self, next: Text, edits: &[Edit]) {
        self.last.clear();
        if next.ptr_eq(self.text()) {
            return;
        }
        self.last.extend_from_slice(edits);
        self.log.extend_from_slice(edits);
        if self.depth > 0 && self.group == Some(self.cur) {
            let s = &mut self.states[self.cur];
            s.text = next;
            s.edits.end = self.log.len();
            return;
        }
        let id = self.states.len();
        self.states[self.cur].redo = Some(id);
        let edits = self.log.len() - edits.len()..self.log.len();
        self.states.push(State {
            text: next,
            parent: self.cur,
            edits,
            redo: None,
            time: Instant::now(),
        });
        self.cur = id;
        if self.depth > 0 {
            self.group = Some(id);
        }
    }

    /// Makes a version with the current text and no edits, so a change that turns out to be none
    /// still has a number and an undo step (an editor's undo header is made before its text is
    /// known to differ). Inside an open group the group owns it, as if its first edit had made it.
    pub fn new_version(&mut self) {
        self.last.clear();
        let id = self.states.len();
        let text = self.text().clone();
        self.states[self.cur].redo = Some(id);
        let at = self.log.len();
        self.states.push(State {
            text,
            parent: self.cur,
            edits: at..at,
            redo: None,
            time: Instant::now(),
        });
        self.cur = id;
        if self.depth > 0 {
            self.group = Some(id);
        }
    }

    /// Opens a group on the current version, so the next edits go into it instead of making a version (an editor's `:undojoin`).
    /// Returns false, changing nothing, unless the current version is the newest one: only that one can grow in place.
    pub fn reopen_group(&mut self) -> bool {
        self.last.clear();
        if self.cur + 1 != self.states.len() || self.cur == 0 {
            return false;
        }
        self.depth = 1;
        self.group = Some(self.cur);
        true
    }

    /// Starts a group: until the matching [`Document::end_group`], effective edits make a single
    /// version (one undo step). Groups nest; only the outermost one counts. Moving in the history
    /// closes every open group.
    pub fn begin_group(&mut self) {
        self.last.clear();
        if self.depth == 0 {
            self.group = None;
        }
        self.depth += 1;
    }

    /// Ends a group; returns true when the outermost group made a version.
    pub fn end_group(&mut self) -> bool {
        self.last.clear();
        self.depth = self.depth.saturating_sub(1);
        self.depth == 0 && self.group.take().is_some()
    }

    /// Runs `f` inside a group.
    pub fn group<R>(&mut self, f: impl FnOnce(&mut Self) -> R) -> R {
        self.begin_group();
        let r = f(self);
        self.end_group();
        r
    }

    /// [`Text::replace_all`] as a single undo step; returns the match count.
    pub fn replace_all(&mut self, re: &Regex, rep: &str) -> usize {
        self.replace_matching(re, rep, |_| true)
    }

    /// [`Text::replace_matching`] as a single undo step; returns the replaced count.
    /// [`Document::last_edits`] lists one edit per replaced match.
    pub fn replace_matching(
        &mut self,
        re: &Regex,
        rep: &str,
        keep: impl FnMut(Range<usize>) -> bool,
    ) -> usize {
        let (next, edits) = self.text().replace_matching_edits(re, rep, 0, keep);
        let n = edits.len();
        self.apply(next, &edits);
        n
    }

    /// What [`Document::replace_matching`] would do, without doing it, for a caller that has to
    /// prepare (an editor saves undo information line by line before the text changes). The matches are searched from `from`
    /// (the text before it still visible to look-behind assertions): a match that starts before it cannot take one after it
    /// (an editor's `:s` over a range searches from the first line of the range).
    pub fn plan_replace(
        &self,
        re: &Regex,
        rep: &str,
        from: usize,
        keep: impl FnMut(Range<usize>) -> bool,
    ) -> Replacement {
        let (next, edits) = self.text().replace_matching_edits(re, rep, from, keep);
        Replacement {
            base: self.text().clone(),
            next,
            edits,
        }
    }

    /// [`Document::plan_replace`] where the last line ends with a line break that is not in the text: a match can
    /// take it (a `\n` at the end of the last line, as Vim's `:s` does). The edit that takes it is cut short by
    /// one byte, so it ends at the end of the text.
    pub fn plan_replace_eol(
        &self,
        re: &Regex,
        rep: &str,
        from: usize,
        mut keep: impl FnMut(Range<usize>) -> bool,
    ) -> Replacement {
        self.plan_eol(re, Rep::Template(rep), from, &mut keep)
    }

    /// [`Document::plan_replace`] with the replacement of each match the text `rep` makes of its groups (byte ranges in
    /// the text, see [`Groups`]), taken as it is: no `$` is expanded.
    pub fn plan_replace_by(
        &self,
        re: &Regex,
        mut rep: impl FnMut(&Groups) -> String,
        from: usize,
        mut keep: impl FnMut(Range<usize>) -> bool,
    ) -> Replacement {
        let (next, edits) = self.text().replace_edits_by(re, &mut rep, from, &mut keep);
        Replacement {
            base: self.text().clone(),
            next,
            edits,
        }
    }

    /// [`Document::plan_replace_eol`] with the replacements of [`Document::plan_replace_by`]; the groups are in the text with
    /// the line break after it.
    pub fn plan_replace_eol_by(
        &self,
        re: &Regex,
        mut rep: impl FnMut(&Groups) -> String,
        from: usize,
        mut keep: impl FnMut(Range<usize>) -> bool,
    ) -> Replacement {
        self.plan_eol(re, Rep::By(&mut rep), from, &mut keep)
    }

    /// `plan_replace_eol` without the generic closure: one instantiation, so every branch is counted once.
    fn plan_eol(
        &self,
        re: &Regex,
        rep: Rep<'_>,
        from: usize,
        keep: &mut dyn FnMut(Range<usize>) -> bool,
    ) -> Replacement {
        let base = self.text().clone();
        // An empty match after the line break is past the end of the text.
        let end = base.len();
        let mut padded = base.clone();
        padded.insert(end, "\n");
        let (mut next, mut edits) = match rep {
            Rep::Template(rep) => {
                padded.replace_matching_edits(re, rep, from, |m| m.start <= end && keep(m))
            }
            Rep::By(rep) => {
                padded.replace_edits_by(re, rep, from, &mut |m| m.start <= end && keep(m))
            }
        };
        // A match that reaches the end of the text took the line break; the edits are in the text left by the ones before.
        match edits.last_mut() {
            Some(e) if e.old_len > 0 && e.start + e.new_len == next.len() => e.old_len -= 1,
            _ => next.delete(next.len() - 1..next.len()),
        }
        Replacement { base, next, edits }
    }

    /// Does what [`Document::plan_replace`] planned; returns the replaced count. The text must be the one it was planned for.
    pub fn apply_replacement(&mut self, plan: Replacement) -> usize {
        assert!(
            plan.base.ptr_eq(self.text()),
            "the text changed after the replacement was planned"
        );
        let n = plan.edits.len();
        self.apply(plan.next, &plan.edits);
        n
    }

    /// Edits that the last call made to the current text: an edit's own change, or the path
    /// of a history move. Empty when the last call changed nothing (including
    /// `begin_group`/`end_group`), so mapping positions after every call never applies an
    /// edit twice. Use [`map_offset`] to keep positions such as marks in place.
    pub fn last_edits(&self) -> &[Edit] {
        &self.last
    }

    /// Number of the current version (0 is the loaded text).
    pub fn seq(&self) -> usize {
        self.cur
    }

    /// Number of versions, current or not.
    pub fn history_len(&self) -> usize {
        self.states.len()
    }

    /// Every version in creation order, for undo-tree views (vim `:undolist` lists the leaves).
    pub fn versions(&self) -> impl Iterator<Item = Version> + '_ {
        // Children are created after their parent, so a version is a parent iff a later one says so.
        let mut parent_of_some = vec![false; self.states.len()];
        for s in &self.states[1..] {
            parent_of_some[s.parent] = true;
        }
        self.states.iter().enumerate().map(move |(seq, s)| Version {
            seq,
            parent: s.parent,
            edits: s.edits.len(),
            leaf: !parent_of_some[seq],
            time: s.time,
        })
    }

    /// Goes to the parent version. Returns false at the root.
    pub fn undo(&mut self) -> bool {
        if self.cur == 0 {
            self.close_groups();
            self.last.clear();
            return false;
        }
        self.goto(self.states[self.cur].parent)
    }

    /// Goes to the child version last created or left by `undo`. Returns false without one.
    pub fn redo(&mut self) -> bool {
        match self.states[self.cur].redo {
            Some(child) => self.goto(child),
            None => {
                self.close_groups();
                self.last.clear();
                false
            }
        }
    }

    /// Goes `n` versions back in creation order, across branches (vim `g-`, `:earlier`).
    pub fn earlier(&mut self, n: usize) -> bool {
        self.goto(self.cur.saturating_sub(n))
    }

    /// Goes `n` versions forward in creation order (vim `g+`, `:later`).
    pub fn later(&mut self, n: usize) -> bool {
        self.goto(self.cur.saturating_add(n).min(self.states.len() - 1))
    }

    /// Goes to the newest version made at least `d` before the current one (vim `:earlier 10s`).
    pub fn earlier_time(&mut self, d: Duration) -> bool {
        let now = self.states[self.cur].time;
        let target = self.states[..self.cur]
            .iter()
            .rposition(|s| now.duration_since(s.time) >= d)
            .unwrap_or(0);
        self.goto(target)
    }

    /// Goes to the oldest version made at least `d` after the current one, or the newest.
    pub fn later_time(&mut self, d: Duration) -> bool {
        let now = self.states[self.cur].time;
        let last = self.states.len() - 1;
        let target = (self.cur..=last)
            .find(|&i| self.states[i].time.duration_since(now) >= d)
            .unwrap_or(last);
        self.goto(target)
    }

    /// Goes to version `seq` (clamped to the newest), through the closest common ancestor.
    /// Returns false when it is already the current one.
    pub fn goto(&mut self, seq: usize) -> bool {
        self.close_groups();
        self.last.clear();
        let target = seq.min(self.states.len() - 1);
        if target == self.cur {
            return false;
        }
        // Children always have larger indexes than their parent, so climbing from the larger
        // index finds the common ancestor.
        let (mut up, mut down) = (self.cur, target);
        let mut path = Vec::new();
        while up != down {
            if up > down {
                self.last.extend(
                    self.log[self.states[up].edits.clone()]
                        .iter()
                        .rev()
                        .map(|e| e.inverse()),
                );
                let p = self.states[up].parent;
                self.states[p].redo = Some(up);
                up = p;
            } else {
                path.push(down);
                down = self.states[down].parent;
            }
        }
        for &s in path.iter().rev() {
            self.last
                .extend_from_slice(&self.log[self.states[s].edits.clone()]);
            let p = self.states[s].parent;
            self.states[p].redo = Some(s);
        }
        self.cur = target;
        true
    }

    /// Replaces the current version's text with [`Text::compact`]`(max)`: same content, fewer
    /// pieces. History is kept, and other versions keep their own pieces (and chunks) until
    /// [`Document::drop_history_before`]. [`Document::last_edits`] is empty: no offset moves.
    pub fn compact(&mut self, max: usize) {
        self.last.clear();
        let text = self.text().compact(max);
        self.states[self.cur].text = text;
    }

    /// Forgets every version that is neither `seq` nor made from it (its ancestors and their
    /// other branches), so their texts and the chunks only they use are freed. `seq` becomes
    /// version 0 and the others are renumbered in creation order. Returns false, changing
    /// nothing, when `seq` does not exist or the current version is not `seq` or made from it.
    /// Closes open groups.
    pub fn drop_history_before(&mut self, seq: usize) -> bool {
        const DROPPED: usize = usize::MAX;
        let n = self.states.len();
        if seq >= n {
            return false;
        }
        let mut id = vec![DROPPED; n];
        id[seq] = 0;
        let mut next = 1;
        // Children come after their parent, so one pass in creation order finds the subtree.
        for i in seq + 1..n {
            if id[self.states[i].parent] != DROPPED {
                id[i] = next;
                next += 1;
            }
        }
        if id[self.cur] == DROPPED {
            return false;
        }
        self.close_groups();
        self.last.clear();
        let old_log = mem::take(&mut self.log);
        let states = mem::take(&mut self.states);
        for (i, mut s) in states
            .into_iter()
            .enumerate()
            .filter(|&(i, _)| id[i] != DROPPED)
        {
            let start = self.log.len();
            if i != seq {
                self.log.extend_from_slice(&old_log[s.edits.clone()]);
            }
            s.edits = start..self.log.len();
            s.parent = if i == seq { 0 } else { id[s.parent] };
            // A redo child is made from this version, so it is kept too.
            s.redo = s.redo.map(|r| id[r]);
            self.states.push(s);
        }
        self.cur = id[self.cur];
        true
    }

    fn close_groups(&mut self) {
        self.depth = 0;
        self.group = None;
    }

    /// Writes the text with `\n` converted to the document's line ending.
    pub fn write_to(&self, w: impl Write) -> io::Result<()> {
        self.text().write_to(w, self.eol)
    }
}

/// The text with `\n` converted to the document's line ending, as `write_to` writes it.
impl fmt::Display for Document {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        self.text().try_for_each_eol(self.eol, |s| f.write_str(s))
    }
}

#[cfg(test)]
mod tests;
