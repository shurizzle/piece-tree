//! Regex search over a [`Text`] without copying it, through `regex-cursor`.

use std::{ops::Range, ptr, time::Instant};

use regex_cursor::{
    Cursor, Input,
    engines::meta,
    regex_automata::{Anchored, util::interpolate},
};
use triomphe::Arc;

use crate::chunk::{Chunk, MAX_ADD_BYTES, count_lf};
use crate::document::Edit;
use crate::eol::normalize;
use crate::text::Text;

/// The byte ranges of the groups of one match: index 0 is the whole match, `None` a group that took no part in it.
pub type Groups = Vec<Option<Range<usize>>>;

/// What replaces a match: a template (`$n`, `${name}`, `$$` expanded) or the text a function makes of its groups.
pub(crate) enum Rep<'a> {
    Template(&'a str),
    By(&'a mut dyn FnMut(&Groups) -> String),
}
use crate::tree::{self, Node, Piece};

/// A pattern that failed to compile, with `regex`'s error message.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct RegexError(String);

impl std::fmt::Display for RegexError {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str(&self.0)
    }
}

impl std::error::Error for RegexError {}

/// A compiled regex for searching a [`Text`] (`regex-cursor`'s meta regex,
/// with the vendored prefilter fix; see `vendor/regex-cursor/PATCHES.md`), the
/// longest match it can make when there is one (`maximum_len` of its syntax), and
/// whether a match can hold a `\n` (it can go on past the end of its line).
pub struct Regex(meta::Regex, Option<usize>, bool);

/// Whether a match of `h` can hold a `\n`.
fn has_newline(h: &regex_syntax::hir::Hir) -> bool {
    use regex_syntax::hir::{Class, HirKind};
    match h.kind() {
        HirKind::Empty | HirKind::Look(_) => false,
        HirKind::Literal(l) => l.0.contains(&b'\n'),
        HirKind::Class(Class::Unicode(c)) => c
            .ranges()
            .iter()
            .any(|r| r.start() <= '\n' && '\n' <= r.end()),
        HirKind::Class(Class::Bytes(c)) => c
            .ranges()
            .iter()
            .any(|r| r.start() <= b'\n' && b'\n' <= r.end()),
        HirKind::Repetition(r) => has_newline(&r.sub),
        HirKind::Capture(c) => has_newline(&c.sub),
        HirKind::Concat(v) | HirKind::Alternation(v) => v.iter().any(has_newline),
    }
}

impl Regex {
    pub fn new(pattern: &str) -> Result<Regex, RegexError> {
        // The meta engine parses with the default syntax too; its properties are not public.
        let hir = regex_syntax::parse(pattern).ok();
        let max_len = hir.as_ref().and_then(|h| h.properties().maximum_len());
        let lines = hir.as_ref().is_none_or(has_newline);
        meta::Regex::builder()
            .build(pattern)
            .map(|re| Regex(re, max_len, lines))
            // regex-cursor's error type is not nameable (private module), so keep its
            // message, including the causes where the details (e.g. the parse error) live.
            .map_err(|e| {
                let mut msg = e.to_string();
                let mut cause = std::error::Error::source(&e);
                while let Some(c) = cause {
                    msg.push_str(": ");
                    msg.push_str(&c.to_string());
                    cause = c.source();
                }
                RegexError(msg)
            })
    }
}

/// Walks a [`Text`]'s pieces in both directions, for `regex-cursor`.
///
/// Pieces never split a code point, so the cursor is UTF-8 aware and every
/// regex feature (Unicode word boundaries, empty matches) is supported.
#[derive(Clone)]
pub struct TextCursor<'a> {
    /// Nodes from the root down to the current piece.
    path: Vec<&'a Node>,
    chunk: &'a [u8],
    /// Offset of `chunk` in the text.
    offset: usize,
    len: usize,
}

impl<'a> TextCursor<'a> {
    /// Cursor on the piece containing byte `off`; the last piece for `off == len`.
    fn at(text: &'a Text, off: usize) -> Self {
        // The path never holds more than one node per level.
        let path = Vec::with_capacity(tree::height(text.root()).into());
        let mut c = TextCursor {
            path,
            chunk: &[],
            offset: 0,
            len: text.len(),
        };
        let (mut t, mut off) = (text.root(), off);
        while let Some(n) = t.as_deref() {
            c.path.push(n);
            let ll = tree::len(&n.left);
            if off < ll {
                t = &n.left;
                continue;
            }
            off -= ll;
            c.offset += ll;
            if off < n.piece.len() || n.right.is_none() {
                c.chunk = n.piece.text().as_bytes();
                break;
            }
            off -= n.piece.len();
            c.offset += n.piece.len();
            t = &n.right;
        }
        c
    }

    fn current(&self) -> &'a Node {
        self.path
            .last()
            .expect("a non-empty text has a current piece")
    }

    /// Pushes `n` and then its spine towards `left` (true) or right.
    fn descend(&mut self, mut n: &'a Node, left: bool) {
        loop {
            self.path.push(n);
            match if left {
                n.left.as_deref()
            } else {
                n.right.as_deref()
            } {
                Some(next) => n = next,
                None => break,
            }
        }
    }

    /// Climbs until arriving from a left child (`from_left`) or a right child.
    fn climb(&mut self, from_left: bool) {
        loop {
            let child = self.path.pop().expect("climbing from a piece");
            let parent = self.current();
            let is_left = parent.left.as_deref().is_some_and(|l| ptr::eq(l, child));
            if is_left == from_left {
                break;
            }
        }
    }
}

impl Cursor for TextCursor<'_> {
    fn chunk(&self) -> &[u8] {
        self.chunk
    }

    fn advance(&mut self) -> bool {
        if self.offset + self.chunk.len() >= self.len {
            return false;
        }
        match self.current().right.as_deref() {
            Some(right) => self.descend(right, true),
            None => self.climb(true),
        }
        self.offset += self.chunk.len();
        self.chunk = self.current().piece.text().as_bytes();
        true
    }

    fn backtrack(&mut self) -> bool {
        if self.offset == 0 {
            return false;
        }
        match self.current().left.as_deref() {
            Some(left) => self.descend(left, false),
            None => self.climb(false),
        }
        self.chunk = self.current().piece.text().as_bytes();
        self.offset -= self.chunk.len();
        true
    }

    fn total_bytes(&self) -> Option<usize> {
        Some(self.len)
    }

    fn offset(&self) -> usize {
        self.offset
    }

    fn utf8_aware(&self) -> bool {
        true
    }
}

/// A search given a deadline ran past it before it knew its answer.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct TimedOut;

impl std::fmt::Display for TimedOut {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.write_str("search timed out")
    }
}

impl std::error::Error for TimedOut {}

/// Bytes a search reads between two looks at the clock: about 0.1-0.3 ms of a regex scan.
const WINDOW: usize = 256 * 1024;

/// The time `find_iter_in` gives the anchored searches of each start of its range, before it searches with no end.
const ANCHORED_TIME: std::time::Duration = std::time::Duration::from_millis(1);

/// A [`TextCursor`] that gives its pieces in windows of at most `window` bytes and ends the text
/// early once `deadline` has passed, so a search stops on time even inside one huge piece (a
/// loaded file is one). Window `k` of a piece is `bound(k)..bound(k + 1)`, cut on char boundaries.
struct Until<'a> {
    inner: TextCursor<'a>,
    window: usize,
    k: usize,
    /// Window `k`: `bound(k)..bound(k + 1)` of the current piece.
    lo: usize,
    hi: usize,
    deadline: Instant,
    timed_out: bool,
}

impl<'a> Until<'a> {
    fn at(text: &'a Text, off: usize, window: usize, deadline: Instant) -> Self {
        // Four bytes hold any char, so no window is empty.
        debug_assert!(window >= 4, "window {window} below a char");
        let inner = TextCursor::at(text, off);
        let (rel, len) = (off - inner.offset, inner.chunk.len());
        let mut c = Until {
            inner,
            window,
            k: 0,
            lo: 0,
            hi: 0,
            deadline,
            timed_out: false,
        };
        let mut k = if rel == len {
            len.saturating_sub(1) / window
        } else {
            rel / window
        };
        // `rel` is a boundary below `(k + 1) * window`, so at most the first char of the next window.
        if rel < len && c.bound(k + 1) == rel {
            k += 1;
        }
        c.set(k);
        c
    }

    fn set(&mut self, k: usize) {
        (self.k, self.lo, self.hi) = (k, self.bound(k), self.bound(k + 1));
    }

    /// Start of window `k` of the current piece: the char boundary at or below `k * window`.
    fn bound(&self, k: usize) -> usize {
        let chunk = self.inner.chunk;
        let mut i = (k * self.window).min(chunk.len());
        // Continuation bytes are 0b10xx_xxxx; a piece never ends inside a char.
        while i < chunk.len() && (chunk[i] as i8) < -64 {
            i -= 1;
        }
        i
    }

    fn expired(&mut self) -> bool {
        self.timed_out = Instant::now() >= self.deadline;
        self.timed_out
    }
}

impl Cursor for Until<'_> {
    fn chunk(&self) -> &[u8] {
        &self.inner.chunk[self.lo..self.hi]
    }

    fn advance(&mut self) -> bool {
        if self.expired() {
            return false;
        }
        if self.hi < self.inner.chunk.len() {
            self.set(self.k + 1);
            return true;
        }
        let moved = self.inner.advance();
        if moved {
            self.set(0);
        }
        moved
    }

    fn backtrack(&mut self) -> bool {
        if self.k > 0 {
            self.set(self.k - 1);
            return true;
        }
        let moved = self.inner.backtrack();
        if moved {
            self.set(self.inner.chunk.len().saturating_sub(1) / self.window);
        }
        moved
    }

    fn total_bytes(&self) -> Option<usize> {
        self.inner.total_bytes()
    }

    fn offset(&self) -> usize {
        self.inner.offset + self.lo
    }

    fn utf8_aware(&self) -> bool {
        true
    }
}

impl Text {
    /// Cursor on the first piece.
    pub fn cursor(&self) -> TextCursor<'_> {
        TextCursor::at(self, 0)
    }

    /// Cursor on the piece containing byte `off`.
    pub fn cursor_at(&self, off: usize) -> TextCursor<'_> {
        assert!(off <= self.len(), "offset {off} out of bounds");
        TextCursor::at(self, off)
    }

    /// Byte ranges of all non-overlapping leftmost matches.
    pub fn find_iter<'a>(&'a self, re: &'a Regex) -> impl Iterator<Item = Range<usize>> + 'a {
        re.0.find_iter(Input::new(self.cursor())).map(|m| m.range())
    }

    /// First match starting at or after `off` ("find next"), with the text
    /// before `off` still visible to look-behind assertions such as `\b`.
    pub fn find_from(&self, re: &Regex, off: usize) -> Option<Range<usize>> {
        re.0.find(Input::new(self.cursor_at(off)).range(off..))
            .map(|m| m.range())
    }

    /// Matches starting in `range`: leftmost, non-overlapping, searched from `range.start` with
    /// the text around still visible to look-around (`\b`, `^`). A match may end past
    /// `range.end`. For highlighting the visible part of a text.
    ///
    /// The text read is about the range, not the text after it, as Neovim's highlight searches the lines it
    /// draws (`next_search_hl`), and the matches are those of a search with no end: a pattern whose
    /// matches are at most `n` bytes long is searched up to `range.end + n`; one whose matches cannot
    /// hold a `\n` (`.*`, `\w+`) up to the end of the line `range.end` is in; one that can go on over
    /// lines with no end (`\s+`, `(?s).*`) first to that line end too: a match found there starts after
    /// any other, so a search with no end from the range's start stops by it, and when none is found each
    /// start of the range is tried by an anchored search, as Vim tries each column, for 1 ms: a pattern
    /// whose anchored searches read far (`[\s\S]*?x`) is then searched with no end from the range's start.
    pub fn find_iter_in<'a>(
        &'a self,
        re: &'a Regex,
        range: Range<usize>,
    ) -> impl Iterator<Item = Range<usize>> + 'a {
        self.find_iter_in_core(re, range, ANCHORED_TIME, None, WINDOW, true)
            .map_while(Result::ok)
    }

    /// [`Text::find_iter_in`] for a highlight that has until `deadline` (Neovim's `'redrawtime'` in
    /// `next_search_hl`): once it passed between two matches the iteration ends; a search that runs past
    /// it gives `Err(TimedOut)` and ends it (the clock is read every 256 KiB of text a search reads).
    pub fn find_iter_in_until<'a>(
        &'a self,
        re: &'a Regex,
        range: Range<usize>,
        deadline: Instant,
    ) -> impl Iterator<Item = Result<Range<usize>, TimedOut>> + 'a {
        self.find_iter_in_core(re, range, ANCHORED_TIME, Some(deadline), WINDOW, true)
    }

    /// `find_iter_in` with the time the anchored searches of a start each are given in all.
    #[cfg(test)]
    pub(crate) fn find_iter_in_for<'a>(
        &'a self,
        re: &'a Regex,
        range: Range<usize>,
        budget: std::time::Duration,
    ) -> impl Iterator<Item = Range<usize>> + 'a {
        self.find_iter_in_core(re, range, budget, None, WINDOW, true)
            .map_while(Result::ok)
    }

    /// The searches read `window` bytes between two looks at the clock; `between`: the deadline is looked at between two searches
    /// too (the tests leave it out to reach a search that times out).
    #[allow(clippy::too_many_arguments)]
    pub(crate) fn find_iter_in_core<'a>(
        &'a self,
        re: &'a Regex,
        range: Range<usize>,
        budget: std::time::Duration,
        deadline: Option<Instant>,
        window: usize,
        between: bool,
    ) -> impl Iterator<Item = Result<Range<usize>, TimedOut>> + 'a {
        assert!(
            range.start <= range.end && range.end <= self.len(),
            "invalid range {range:?}"
        );
        let end = range.end;
        let line_end = if end < self.len() {
            self.line_end(self.offset_to_line(end))
        } else {
            end
        };
        let bound = match re.1 {
            Some(n) => self.ceil_char_boundary(end.saturating_add(n).min(self.len())),
            None => line_end,
        };
        let past = move || between && deadline.is_some_and(|d| Instant::now() >= d);
        // (These searches end by the line of `range.end` or the longest match past it: the deadline is looked at between them.)
        let bounded = (re.1.is_some() || !re.2).then(|| {
            re.0.find_iter(Input::new(self.cursor_at(range.start)).range(range.start..bound))
                .map(|m| m.range())
                .take_while(move |m| m.start < end && !past())
                .map(Ok)
        });
        let find =
            move |at: usize, anchored: bool, to: usize| -> Result<Option<Range<usize>>, TimedOut> {
                let anchored = if anchored {
                    Anchored::Yes
                } else {
                    Anchored::No
                };
                let Some(d) = deadline else {
                    let mut input = Input::new(self.cursor_at(at)).range(at..to);
                    input.set_anchored(anchored);
                    return Ok(re.0.find(input).map(|m| m.range()));
                };
                let mut cursor = Until::at(self, at, window, d);
                let mut input = Input::new(&mut cursor).range(at..to);
                input.set_anchored(anchored);
                let m = re.0.find(input).map(|m| m.range());
                if cursor.timed_out {
                    Err(TimedOut)
                } else {
                    Ok(m)
                }
            };
        let (mut at, mut last_end) = (range.start, None);
        let anchored_until = Instant::now() + budget;
        let lines = bounded.is_none().then(|| {
            std::iter::from_fn(move || {
                let mut step = || -> Result<Option<Range<usize>>, TimedOut> {
                    while at < end && !past() {
                        let m = match find(at, false, line_end)? {
                            // (A match that starts before the near one, or the near one.)
                            Some(near) if near.start < end => {
                                find(at, false, self.len())?.unwrap_or(near)
                            }
                            // No match starts in the range and ends by the line end: one that goes past it, from the leftmost start,
                            // while the time lasts; then the search with no end.
                            _ => {
                                let mut s = at;
                                loop {
                                    if s >= end {
                                        return Ok(None);
                                    }
                                    if Instant::now() > anchored_until {
                                        match find(at, false, self.len())? {
                                            Some(m) if m.start < end => break m,
                                            _ => return Ok(None),
                                        }
                                    }
                                    if let Some(m) = find(s, true, self.len())? {
                                        break m;
                                    }
                                    s = self.ceil_char_boundary(s + 1);
                                }
                            }
                        };
                        // As `find_iter`: an empty match where the last match ended is skipped, and the search goes on after an empty one
                        // (it starts before `end`, so a char follows it).
                        let next = |off: usize| self.ceil_char_boundary(off + 1);
                        if m.is_empty() && last_end == Some(m.start) {
                            at = next(m.start);
                            continue;
                        }
                        (at, last_end) =
                            (if m.is_empty() { next(m.end) } else { m.end }, Some(m.end));
                        return Ok(Some(m));
                    }
                    Ok(None)
                };
                let r = step().transpose();
                // A search that timed out ends the iteration.
                if matches!(r, Some(Err(_))) {
                    at = end;
                }
                r
            })
        });
        bounded
            .into_iter()
            .flatten()
            .chain(lines.into_iter().flatten())
    }

    /// The match starting at the largest position before `off` where [`Text::find_from`] finds
    /// one starting right there ("find previous"; overlapping starts count, as in vim's `?`).
    ///
    /// Scans backward in windows that double from 4 KiB, enumerating the match starts inside
    /// each, so a match near `off` costs about its window. Worst case (few matches, none after
    /// `off`) is O(n log n).
    pub fn rfind_before(&self, re: &Regex, off: usize) -> Option<Range<usize>> {
        assert!(off <= self.len(), "offset {off} out of bounds");
        let (mut hi, mut w) = (off, 4096);
        while hi > 0 {
            let lo = self.floor_char_boundary(hi.saturating_sub(w));
            let (mut best, mut p) = (None, lo);
            while let Some(m) = self.find_from(re, p).filter(|m| m.start < hi) {
                // `m.start < hi <= len`, so a boundary follows it.
                p = self.ceil_char_boundary(m.start + 1);
                best = Some(m);
            }
            if best.is_some() {
                return best;
            }
            (hi, w) = (lo, w * 2);
        }
        None
    }

    /// [`Text::find_from`] that gives up once `deadline` has passed, as vim's incsearch does
    /// (`sa_tm`). The clock is read every 256 KiB of text scanned, so it stops that much late at most;
    /// a match found before the deadline is returned even when the deadline has passed since.
    pub fn find_from_until(
        &self,
        re: &Regex,
        off: usize,
        deadline: Instant,
    ) -> Result<Option<Range<usize>>, TimedOut> {
        self.find_from_in_windows(re, off, deadline, WINDOW)
    }

    /// [`Text::rfind_before`] that gives up once `deadline` has passed (see [`Text::find_from_until`]).
    pub fn rfind_before_until(
        &self,
        re: &Regex,
        off: usize,
        deadline: Instant,
    ) -> Result<Option<Range<usize>>, TimedOut> {
        self.rfind_with(off, |p| self.find_from_until(re, p, deadline))
    }

    fn find_from_in_windows(
        &self,
        re: &Regex,
        off: usize,
        deadline: Instant,
        window: usize,
    ) -> Result<Option<Range<usize>>, TimedOut> {
        assert!(off <= self.len(), "offset {off} out of bounds");
        let mut cursor = Until::at(self, off, window, deadline);
        let m =
            re.0.find(Input::new(&mut cursor).range(off..))
                .map(|m| m.range());
        // A text cut short can fake a match at its end (`$`): only a whole search answers.
        if cursor.timed_out {
            Err(TimedOut)
        } else {
            Ok(m)
        }
    }

    /// The loop of [`Text::rfind_before`] over a forward search that can time out. A copy, not shared with
    /// `rfind_before`, so the hot path keeps its code (and its numbers in the comparison tables).
    fn rfind_with(
        &self,
        off: usize,
        mut find: impl FnMut(usize) -> Result<Option<Range<usize>>, TimedOut>,
    ) -> Result<Option<Range<usize>>, TimedOut> {
        assert!(off <= self.len(), "offset {off} out of bounds");
        let (mut hi, mut w) = (off, 4096);
        while hi > 0 {
            let lo = self.floor_char_boundary(hi.saturating_sub(w));
            let (mut best, mut p) = (None, lo);
            while let Some(m) = find(p)?.filter(|m| m.start < hi) {
                // `m.start < hi <= len`, so a boundary follows it.
                p = self.ceil_char_boundary(m.start + 1);
                best = Some(m);
            }
            if best.is_some() {
                return Ok(best);
            }
            (hi, w) = (lo, w * 2);
        }
        Ok(None)
    }

    /// The first match at or after `off` and its replacement `rep` expanded as in
    /// [`Text::replace_all`] (normalized to `\n`). For confirming substitutions one by one.
    pub fn replacement_at(
        &self,
        re: &Regex,
        off: usize,
        rep: &str,
    ) -> Option<(Range<usize>, String)> {
        assert!(off <= self.len(), "offset {off} out of bounds");
        let mut caps = re.0.create_captures();
        re.0.search_captures(Input::new(self.cursor_at(off)).range(off..), &mut caps);
        let m = caps.get_match()?.range();
        let mut out = String::new();
        self.expand(&caps, &normalize(rep), &mut out);
        Some((m, out))
    }

    /// Appends `rep` with `$n`/`${name}`/`$$` expanded from `caps` to `out`.
    fn expand(
        &self,
        caps: &regex_cursor::regex_automata::util::captures::Captures,
        rep: &str,
        out: &mut String,
    ) {
        interpolate::string(
            rep,
            |i, dst| {
                if let Some(span) = caps.get_group(i) {
                    self.push_range(span.range(), dst);
                }
            },
            |name| {
                caps.pattern()
                    .and_then(|pid| caps.group_info().to_index(pid, name))
            },
            out,
        );
    }

    /// Replaces every match with `rep`, expanding `$n`, `${name}` and `$$` like
    /// `regex::Regex::replace_all`. Returns the new text and the match count;
    /// with no match, the same version.
    ///
    /// The new tree is built in one go from the untouched pieces and the
    /// replacement pieces, rather than by one edit per match.
    pub fn replace_all(&self, re: &Regex, rep: &str) -> (Text, usize) {
        self.replace_matching(re, rep, |_| true)
    }

    /// Like [`Text::replace_all`], but only for the matches `keep` accepts. `keep` sees
    /// every match in order, by byte range; rejected matches stay as they are and
    /// do not count. This is what an editor's ranged or first-per-line substitute needs.
    pub fn replace_matching(
        &self,
        re: &Regex,
        rep: &str,
        keep: impl FnMut(Range<usize>) -> bool,
    ) -> (Text, usize) {
        let (text, edits) = self.replace_matching_edits(re, rep, 0, keep);
        (text, edits.len())
    }

    /// [`Text::replace_matching`] with one [`Edit`] per replaced match, in order (each start is
    /// in the text left by the previous replacements), the matches searched from `from` (the text
    /// before it still visible to look-behind assertions, as [`Text::captures_from`]).
    pub(crate) fn replace_matching_edits(
        &self,
        re: &Regex,
        rep: &str,
        from: usize,
        mut keep: impl FnMut(Range<usize>) -> bool,
    ) -> (Text, Vec<Edit>) {
        let rep = normalize(rep);
        // All replacement texts, concatenated; each match maps to a range of it.
        let mut out = String::new();
        let mut edits: Vec<(Range<usize>, Range<usize>)> = Vec::new();
        if memchr::memchr(b'$', rep.as_bytes()).is_none() {
            out.push_str(&rep);
            edits.extend(
                re.0.find_iter(Input::new(self.cursor_at(from)).range(from..))
                    .map(|m| m.range())
                    .filter(|m| keep(m.clone()))
                    .map(|m| (m, 0..rep.len())),
            );
        } else {
            for caps in
                re.0.captures_iter(Input::new(self.cursor_at(from)).range(from..))
            {
                let m = caps
                    .get_match()
                    .expect("yielded captures always match")
                    .range();
                if !keep(m.clone()) {
                    continue;
                }
                let start = out.len();
                self.expand(&caps, &rep, &mut out);
                edits.push((m, start..out.len()));
            }
        }
        if edits.is_empty() {
            return (self.clone(), Vec::new());
        }
        let (buf, add) = self.store_replacements(out);
        let root = self.rebuilt(buf.as_ref(), &edits, 0, self.len());
        let changes = Text::edits_of(&edits);
        (Text::from_parts(root, add), changes)
    }

    /// What `rep` becomes for a match whose `groups` (byte ranges in this text, as [`Text::captures_from`] gives them) `re` found:
    /// `$n`, `${name}` and `$$` expanded like [`Text::replace_all`], a group that took part in no match or does not exist empty.
    pub fn expand_groups(&self, re: &Regex, groups: &Groups, rep: &str) -> String {
        let mut out = String::new();
        interpolate::string(
            &normalize(rep),
            |i, dst| {
                if let Some(Some(r)) = groups.get(i) {
                    self.push_range(r.clone(), dst);
                }
            },
            |name| {
                re.0.group_info()
                    .to_index(regex_cursor::regex_automata::PatternID::ZERO, name)
            },
            &mut out,
        );
        out
    }

    /// The groups of each non-overlapping leftmost match starting at or after `off`, with the text before `off` still
    /// visible to look-behind assertions (as [`Text::find_from`]).
    pub fn captures_from<'a>(
        &'a self,
        re: &'a Regex,
        off: usize,
    ) -> impl Iterator<Item = Groups> + 'a {
        assert!(off <= self.len(), "offset {off} out of bounds");
        re.0.captures_iter(Input::new(self.cursor_at(off)).range(off..))
            .map(|caps| {
                (0..caps.group_len())
                    .map(|i| caps.get_group(i).map(|s| s.range()))
                    .collect()
            })
    }

    /// [`Text::replace_matching_edits`] with the replacement of each match the text `rep` makes of its groups, taken as it is.
    pub(crate) fn replace_edits_by(
        &self,
        re: &Regex,
        rep: &mut dyn FnMut(&Groups) -> String,
        from: usize,
        keep: &mut dyn FnMut(Range<usize>) -> bool,
    ) -> (Text, Vec<Edit>) {
        let mut out = String::new();
        let mut edits: Vec<(Range<usize>, Range<usize>)> = Vec::new();
        for groups in self.captures_from(re, from) {
            let m = groups[0].clone().expect("the whole match is always there");
            if !keep(m.clone()) {
                continue;
            }
            let start = out.len();
            out.push_str(&normalize(&rep(&groups)));
            edits.push((m, start..out.len()));
        }
        if edits.is_empty() {
            return (self.clone(), Vec::new());
        }
        let (buf, add) = self.store_replacements(out);
        let root = self.rebuilt(buf.as_ref(), &edits, 0, self.len());
        let changes = Text::edits_of(&edits);
        (Text::from_parts(root, add), changes)
    }

    /// Stores the concatenated replacements once; returns their piece (if any)
    /// and the add chunk the new text should use.
    pub(crate) fn store_replacements(&self, out: String) -> (Option<Piece>, Option<Arc<Chunk>>) {
        if out.is_empty() {
            (None, self.add_chunk().cloned())
        } else if out.len() > MAX_ADD_BYTES {
            (
                Some(Piece::whole(Chunk::from_string(out))),
                self.add_chunk().cloned(),
            )
        } else {
            let lf = count_lf(&out);
            let (piece, add) = Piece::store(self.add_chunk(), &out, lf);
            (Some(piece), add.or_else(|| self.add_chunk().cloned()))
        }
    }
}

#[cfg(test)]
mod tests;
