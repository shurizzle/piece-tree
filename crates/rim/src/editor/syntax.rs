//! Syntax highlighting and text objects from tree-sitter grammars loaded at run time.
//!
//! A grammar is a dynamic library `grammars/<name>.so|dylib` exporting `tree_sitter_<name>`, with
//! `queries/<name>/highlights.scm` and optionally `textobjects.scm` next to it (helix names:
//! `@function.inside`, `@function.around`, `@class.*`, `@parameter.*`). A line
//! `; inherits: a,b` (among the leading comments) prepends the queries of `a` and `b`. `locals.scm` (`@local.scope`,
//! `@local.definition`, `@local.reference`) colors a use like its definition; `injections.scm`
//! (`@injection.content`, `@injection.language`, `#set! injection.language|combined|include-children`)
//! parses a region with another grammar; `folds.scm` (`@fold`, `#trim!`) gives the folds of 'foldmethod' `syntax` (`syntax/folds.rs`).
//! The common grammars are also built in (`builtin.rs`).

#[cfg(all(test, not(feature = "grammars")))]
compile_error!("the tests use every built-in grammar: run them with the default features");

mod folds;
mod lang;
mod layers;
mod query;

use std::{
    cell::RefCell,
    collections::{HashMap, HashSet},
    iter, mem,
    ops::Range,
    rc::Rc,
    slice,
    time::{Duration, Instant},
};

use piece_tree::{Edit, RegexCursor, Text, TextCursor};
use std::ops::ControlFlow;

use tree_sitter::{InputEdit, ParseOptions, Parser, Point, QueryCursor, StreamingIterator, Tree};

#[cfg(test)]
pub(super) use lang::known_capture;
pub(super) use lang::{Lang, Queries};
use layers::{Layer, build, discover};
use query::{CHUNK_MAX, ChunkCache, Chunks, DefColors, Nodes, Refs, colors, local_chunks, resolve};

use super::{
    Editor, builtin, filetype, graphemes,
    highlight::{self as hl, Env, Highlights},
    layout::LONG_LINE,
    sign,
};

/// Bytes highlighted at most per frame: the rest of a huge visible region stays plain.
// shortcut: lines over `LONG_LINE` bytes and text past this many visible bytes are not highlighted, when they matter
const MAX_HL: usize = 1 << 18;

fn point(text: &Text, off: usize) -> Point {
    let row = text.offset_to_line(off);
    Point {
        row,
        column: off - text.line_to_offset(row),
    }
}

/// Hands the parser the bytes of a `Text` from any offset on, one piece at a time and without copying.
pub(super) struct Reader<'t> {
    text: &'t Text,
    cur: TextCursor<'t>,
    /// A line break after the last byte, as Neovim parses a buffer (every line ends with one).
    newline: bool,
}

impl<'t> Reader<'t> {
    pub(super) fn new(text: &'t Text) -> Self {
        Reader {
            text,
            cur: text.cursor_at(0),
            newline: false,
        }
    }

    /// As `new`, with a line break after the text.
    pub(super) fn with_newline(text: &'t Text) -> Self {
        Reader {
            newline: true,
            ..Reader::new(text)
        }
    }

    /// The rest of the piece holding `byte`; empty from the end of the text on.
    pub(super) fn read(&mut self, byte: usize) -> &'t [u8] {
        if byte >= self.text.len() {
            return if self.newline && byte == self.text.len() {
                b"\n"
            } else {
                &[]
            };
        }
        if byte < self.cur.offset() || byte >= self.cur.offset() + self.cur.chunk().len() {
            self.cur = self.text.cursor_at(byte);
        }
        let rest = &self.cur.chunk()[byte - self.cur.offset()..];
        // SAFETY: `rest` lies in the bytes of a piece of `*self.text`, not in the cursor: the cursor only points at the
        // piece. Pieces never change (a chunk only grows past its published end) and `text` is borrowed for `'t`, so
        // the bytes stay valid and unchanged for `'t`, however the cursor moves later. The borrow checker only ties
        // `rest` to `self.cur`, which the next call replaces.
        unsafe { slice::from_raw_parts(rest.as_ptr(), rest.len()) }
    }
}

/// Parses `text` into `parser`'s language (its included ranges), reusing `old` if edited to match.
fn parse(parser: &mut Parser, text: &Text, old: Option<&Tree>) -> Option<Tree> {
    // A line break after the last line, as Neovim parses a buffer (every line ends with one): the trees of the folds are this one's.
    parse_with(parser, Reader::with_newline(text), old)
}

/// `parse` over a prepared reader.
fn parse_with(parser: &mut Parser, mut reader: Reader, old: Option<&Tree>) -> Option<Tree> {
    parser.parse_with_options(&mut |byte, _| reader.read(byte), old, None)
}

/// [`parse`] that gives up at `deadline`: the second value is true when it did (no tree then; the parser resumes where it stopped at
/// its next call over the same text, so an edit must `reset` it).
fn parse_until(
    parser: &mut Parser,
    text: &Text,
    old: Option<&Tree>,
    deadline: Instant,
) -> (Option<Tree>, bool) {
    let mut reader = Reader::with_newline(text);
    let mut halted = false;
    let mut stop = |_: &_| {
        halted = Instant::now() >= deadline;
        if halted {
            ControlFlow::Break(())
        } else {
            ControlFlow::Continue(())
        }
    };
    let tree = parser.parse_with_options(
        &mut |byte, _| reader.read(byte),
        old,
        Some(ParseOptions::new().progress_callback(&mut stop)),
    );
    (tree, halted)
}

/// The syntax tree of one buffer, kept in step with its text.
pub(super) struct Syntax {
    pub lang: Rc<Lang>,
    parser: Parser,
    tree: Option<Tree>,
    /// The version `tree` describes (or will once reparsed).
    text: Text,
    stale: bool,
    /// A parse gave up at its deadline (`sync_within`): the parser holds its state, to resume over the same text.
    halted: bool,
    /// Regions parsed with other grammars, parents before the layers they contain.
    layers: Vec<Layer>,
    next_layer: usize,
    /// Bytes changed since the last sync, in the text now: where injections are found again.
    dirty: Vec<Range<usize>>,
    /// The layers cannot be updated from `dirty`: the text changed some other way.
    full: bool,
    /// Parses so far, and the resolved locals of the main tree as of that one.
    version: usize,
    refs: RefCell<Option<LocalsCache>>,
    /// The colors of the definitions the uses were painted with, for one parse, set of highlight groups and `Env`.
    defs: RefCell<(usize, u64, Env, DefColors)>,
    /// Locals of the top-level nodes of the main tree already queried.
    chunks: RefCell<ChunkCache>,
    /// The same for the injected layers, by grammar: a layer is made again after an edit, its chunks are keyed by their text and stay.
    layer_chunks: RefCell<HashMap<String, ChunkCache>>,
    /// The colors last asked for per line, while nothing they depend on changes (most frames only move the cursor).
    frame: RefCell<Option<LineColors>>,
    /// The cache of the fold levels (`folds.rs`), once a window asks for them.
    fold: Option<folds::FoldInfo>,
    /// The last answer of `conceals`, for the parse, the text and the range it was asked for: the layout asks for the conceal of a line at
    /// each key.
    conc: RefCell<Option<ConcCache>>,
}

type ConcCache = (
    usize,
    Text,
    Range<usize>,
    Vec<(Range<usize>, Option<char>, String)>,
);

/// The locals of one parse: the queried chunks, and the references resolved for the ranges of bytes drawn (scrolling resolves the new ones
/// only; each window of the buffer has its own).
struct LocalsCache {
    version: usize,
    chunks: Rc<Chunks>,
    /// The chunks hold the nodes that start before this byte.
    upto: usize,
    /// Ranges resolved with what they gave, the last used last.
    resolved: Vec<(Range<usize>, Rc<Refs>)>,
}

/// Ranges of bytes whose references are kept: a few windows of one buffer.
const MAX_RESOLVED: usize = 4;

/// The colors of a capture in the plane drawn and in the other one ('termguicolors' on or off): `screenattr()` tells the second apart.
pub(super) type SynColor = (hl::Style, hl::Style);

/// The styles of the clusters of a line.
pub(super) type LineStyles = Rc<[Option<SynColor>]>;

/// The colors of the bytes of a range by the key of [`Syntax::highlight_bands`], lowest first: the key, where the band starts in the
/// range, the colors from there.
pub(super) type SpanBands = Vec<(i64, usize, Vec<Option<SynColor>>)>;

/// The styles of the clusters of a line by priority, lowest first, with the key of a capture of that priority (`priority << 16 | 1`: over a
/// mark of its priority); `None` for `vim.hl.priorities.treesitter` alone (the styles of the line themselves), or none.
pub(super) type LineBands = Option<Rc<[(i64, LineStyles)]>>;

/// The key of a capture of the main tree without a `priority`.
pub(super) const MAIN_KEY: i64 = query::TS_PRIORITY << 16 | 1;

/// `priority_internal` of a range of the highlighter: `priority << 16` and its `_subpriority` (a mark of the buffer has 0).
pub(super) fn band_key(priority: i64, sub: i64) -> i64 {
    (priority << 16) + sub
}

/// Styles per cluster of the lines drawn, for one parse, set of highlight groups and `Env`: each line once, whichever window or scroll asks.
struct LineColors {
    version: usize,
    generation: u64,
    env: Env,
    lines: HashMap<usize, (LineStyles, LineBands)>,
}

/// Lines whose styles are kept before the cache starts again.
/// Time an incremental parse may take in a frame before the frame is drawn from the edited tree.
pub(super) const PARSE_BUDGET: Duration = Duration::from_millis(8);
/// Chunks kept for the layers of one grammar.
const MAX_LAYER_CHUNKS: usize = 4096;
const MAX_LINES: usize = 4096;

impl Syntax {
    pub fn new(lang: Rc<Lang>) -> Self {
        let mut parser = Parser::new();
        // A grammar built for another tree-sitter ABI is refused: parsing then yields no tree and the text stays plain.
        let _ = parser.set_language(&lang.language);
        Syntax {
            lang,
            parser,
            tree: None,
            text: Text::new(),
            stale: true,
            halted: false,
            layers: Vec::new(),
            next_layer: 0,
            dirty: Vec::new(),
            full: true,
            version: 0,
            refs: RefCell::new(None),
            defs: RefCell::new((
                0,
                0,
                Env {
                    light: false,
                    gui: false,
                },
                DefColors::new(),
            )),
            chunks: RefCell::default(),
            layer_chunks: RefCell::default(),
            frame: RefCell::new(None),
            fold: None,
            conc: RefCell::new(None),
        }
    }

    /// Tells the tree that `edits` (one `Document` call) turned `before` into `after`. This is the edit the text diff gives, the one that
    /// parses cheaply: tree-sitter takes a line added as `\nX` after the row above about twice as fast as the `X\n` Neovim sends.
    pub fn edit(&mut self, before: &Text, edits: &[Edit], after: &Text) {
        let Some(first) = edits.first() else { return };
        // The changed region as (start, end in the old text, end in the new one), grown by each edit in turn.
        let (mut start, mut old_end, mut new_end) = (
            first.start,
            first.start + first.old_len,
            first.start + first.new_len,
        );
        for e in &edits[1..] {
            let e_end = e.start + e.old_len;
            if e_end <= new_end {
                new_end = new_end + e.new_len - e.old_len;
            } else {
                old_end += e_end - new_end;
                new_end = e.start + e.new_len;
            }
            start = start.min(e.start);
        }
        let ie = InputEdit {
            start_byte: start,
            old_end_byte: old_end,
            new_end_byte: new_end,
            start_position: point(before, start),
            old_end_position: point(before, old_end),
            new_end_position: point(after, new_end),
        };
        if mem::take(&mut self.halted) {
            self.parser.reset();
        }
        if self.tree.is_none() || !self.text.ptr_eq(before) {
            return;
        }
        self.apply_edit(&ie);
        self.text = after.clone();
    }

    /// `LanguageTree:_on_bytes`, for the tree of the folds: the text from `start` (row, column) of extent `old` (rows, columns; bytes
    /// `by.old`) became one of extent `new` (`by.new` bytes). The offsets are those of a buffer with a line break after its last line,
    /// which is the text the tree is parsed from. `changed_ranges` of the next parse is taken against this tree, edited as Neovim edits its own.
    pub(super) fn splice(
        &mut self,
        start: (usize, usize),
        old: (usize, usize),
        new: (usize, usize),
        by: sign::By,
    ) {
        let end = |ext: (usize, usize)| {
            if ext.0 == 0 {
                Point {
                    row: start.0,
                    column: start.1 + ext.1,
                }
            } else {
                Point {
                    row: start.0 + ext.0,
                    column: ext.1,
                }
            }
        };
        let ie = InputEdit {
            start_byte: by.start,
            old_end_byte: by.start + by.old,
            new_end_byte: by.start + by.new,
            start_position: Point {
                row: start.0,
                column: start.1,
            },
            old_end_position: end(old),
            new_end_position: end(new),
        };
        if let Some(tree) = self.fold.as_mut().and_then(|i| i.tree.as_mut()) {
            tree.edit(&ie);
        }
    }

    /// The edit goes to the tree and the injected layers.
    fn apply_edit(&mut self, ie: &InputEdit) {
        let Some(tree) = self.tree.as_mut() else {
            return;
        };
        tree.edit(ie);
        self.stale = true;
        if self.lang.injections.is_none() {
            return;
        }
        let (start, old_end, new_end) = (ie.start_byte, ie.old_end_byte, ie.new_end_byte);
        // A layer wholly before the edit stays as it is, one wholly after it moves, one touching it is rebuilt.
        let shift = |b: usize| b + new_end - old_end;
        for d in &mut self.dirty {
            if d.start > old_end {
                *d = shift(d.start)..shift(d.end);
            } else if d.end >= start {
                *d = d.start.min(start)..shift(d.end.max(old_end));
            }
        }
        self.dirty.push(start..new_end);
        for l in &mut self.layers {
            if l.dirty {
                // Dropped at the next sync, its tree is the old tree of the parse that replaces it: every edit reaches it.
                l.tree.edit(ie);
            } else if l.ranges.last().is_some_and(|r| r.end < start) {
                // Wholly before the edit: nothing moves.
            } else if l.ranges.first().is_some_and(|r| r.start > old_end) {
                l.tree.edit(ie);
                l.ranges
                    .iter_mut()
                    .for_each(|r| *r = shift(r.start)..shift(r.end));
            } else {
                l.tree.edit(ie);
                l.dirty = true;
            }
        }
    }

    /// Parses `text` if the tree is not up to date: incrementally after `edit`, whole after any other change;
    /// the injected layers are brought up to date with grammars from `resolve`.
    pub fn sync(&mut self, text: &Text, resolve: &mut dyn FnMut(&str) -> Option<Rc<Lang>>) {
        self.sync_within(text, resolve, None);
    }

    /// [`Syntax::sync`] that gives up an incremental parse after `budget`: false then, with the tree as the edits left it (draw from it
    /// with `line_colors_stale`) and the parse to be resumed by the next call. A first parse, and one without a budget, always finish.
    pub fn sync_within(
        &mut self,
        text: &Text,
        resolve: &mut dyn FnMut(&str) -> Option<Rc<Lang>>,
        budget: Option<Duration>,
    ) -> bool {
        if !self.text.ptr_eq(text) {
            self.text = text.clone();
            (self.tree, self.stale, self.full) = (None, true, true);
            if mem::take(&mut self.halted) {
                self.parser.reset();
            }
        }
        if !self.stale && self.tree.is_some() {
            return true;
        }
        let tree = match budget.filter(|_| self.tree.is_some()) {
            Some(b) => {
                let (tree, halted) = parse_until(
                    &mut self.parser,
                    text,
                    self.tree.as_ref(),
                    super::undo::limit_after(b),
                );
                if halted {
                    self.halted = true;
                    return false;
                }
                tree
            }
            None => parse(&mut self.parser, text, self.tree.as_ref()),
        };
        self.halted = false;
        let old = self.tree.take();
        // `on_changedtree`: what the parse changed against the tree of the last parse, edited as Neovim edits its own; the first parse
        // changes everything, and so does one whose old tree is not the text any more.
        if let (Some(info), Some(t)) = (self.fold.as_mut(), &tree) {
            let all = |t: &Tree| {
                let r = t.root_node().range();
                vec![(
                    r.start_point.row as i64,
                    r.end_point.row as i64,
                    r.end_point.column,
                )]
            };
            let sound = |o: &Tree| {
                o.root_node().end_byte() == text.len() + 1
                    && o.root_node().end_position().row == text.line_count()
            };
            let batch = match &info.tree {
                Some(o) if sound(o) => o
                    .changed_ranges(t)
                    .map(|r| {
                        (
                            r.start_point.row as i64,
                            r.end_point.row as i64,
                            r.end_point.column,
                        )
                    })
                    .collect(),
                _ => all(t),
            };
            info.tree = Some(t.clone());
            info.changes.push(batch);
        }
        self.stale = tree.is_none();
        self.version += 1;
        let mut dirty = mem::take(&mut self.dirty);
        match (&tree, &old) {
            _ if self.lang.injections.is_none() => {}
            (Some(t), Some(o)) if !self.full => {
                dirty.extend(o.changed_ranges(t).map(|r| r.start_byte..r.end_byte));
                self.refresh_layers(t, text, resolve, dirty);
            }
            (Some(t), _) => self.rebuild_layers(t, text, resolve),
            (None, _) => self.layers.clear(),
        }
        self.full = false;
        self.tree = tree;
        true
    }

    /// Finds the injections of `tree` again and parses them all.
    fn rebuild_layers(
        &mut self,
        tree: &Tree,
        text: &Text,
        resolve: &mut dyn FnMut(&str) -> Option<Rc<Lang>>,
    ) {
        self.layers.clear();
        build(
            discover(&self.lang, tree, text, None),
            0,
            text,
            resolve,
            0,
            &mut self.next_layer,
            &mut self.layers,
            &mut Vec::new(),
        );
    }

    /// Updates the layers after edits that changed the bytes `dirty`: the injections met there are found again, the
    /// layers they replace (and what is injected in these) dropped. Layers elsewhere were kept by `edit`.
    fn refresh_layers(
        &mut self,
        tree: &Tree,
        text: &Text,
        resolve: &mut dyn FnMut(&str) -> Option<Rc<Lang>>,
        mut dirty: Vec<Range<usize>>,
    ) {
        // A byte of margin makes edits next to a node count as touching it.
        dirty.sort_by_key(|r| r.start);
        let mut cut: Vec<Range<usize>> = Vec::new();
        for r in dirty
            .into_iter()
            .map(|r| r.start.saturating_sub(1)..r.end + 1)
        {
            match cut.last_mut() {
                Some(l) if r.start <= l.end => l.end = l.end.max(r.end),
                _ => cut.push(r),
            }
        }
        let found = discover(&self.lang, tree, text, Some(&cut));
        let meets = |r: &Range<usize>, cut: &[Range<usize>]| {
            cut.iter().any(|c| r.start < c.end && c.start < r.end)
        };
        // Combined layers gather regions from all over the text.
        if found.iter().any(|f| f.combined)
            || self
                .layers
                .iter()
                .any(|l| l.combined && l.ranges.iter().any(|r| meets(r, &cut)))
        {
            return self.rebuild_layers(tree, text, resolve);
        }
        cut.extend(found.iter().map(|f| f.span.clone()));
        let (mut gone, mut reuse) = (HashSet::new(), Vec::new());
        for l in mem::take(&mut self.layers) {
            if l.dirty || gone.contains(&l.host) || l.ranges.iter().any(|r| meets(r, &cut)) {
                gone.insert(l.id);
                if l.host == 0 {
                    reuse.push((l.lang.name.clone(), l.tree));
                }
            } else {
                self.layers.push(l);
            }
        }
        build(
            found,
            0,
            text,
            resolve,
            0,
            &mut self.next_layer,
            &mut self.layers,
            &mut reuse,
        );
    }

    /// The resolved references of the main tree for `range`, kept while the parse and the range stay inside what was resolved.
    fn refs_in(&self, tree: &Tree, text: &Text, range: &Range<usize>) -> Rc<Refs> {
        let mut slot = self.refs.borrow_mut();
        if let Some(c) = slot.as_mut().filter(|c| c.version == self.version)
            && let Some(i) = c
                .resolved
                .iter()
                .position(|(w, _)| w.start <= range.start && range.end <= w.end)
        {
            // The last one used goes last, so the oldest is the one dropped.
            let hit = c.resolved.remove(i);
            let refs = hit.1.clone();
            c.resolved.push(hit);
            return refs;
        }
        // Twice the range on each side: scrolling a few screens stays inside what was resolved.
        let pad = range.len() * 2;
        let want = range.start.saturating_sub(pad)..range.end.saturating_add(pad);
        let (mut chunks, mut resolved, mut upto) = match slot.take() {
            Some(c) if c.version == self.version => (Some(c.chunks), c.resolved, c.upto),
            _ => (None, Vec::new(), 0),
        };
        if chunks.is_none() || upto < want.end {
            // Doubling: a scroll down a big file queries the chunks a few times, not at every screen.
            upto = want.end.max(upto.saturating_mul(2));
            chunks = Some(Rc::new(local_chunks(
                &self.lang,
                tree,
                text,
                &mut self.chunks.borrow_mut(),
                CHUNK_MAX,
                upto,
            )));
        }
        let chunks = chunks.expect("set above");
        let refs = Rc::new(resolve(&chunks, &want));
        if resolved.len() >= MAX_RESOLVED {
            resolved.remove(0);
        }
        resolved.push((want, refs.clone()));
        *slot = Some(LocalsCache {
            version: self.version,
            chunks,
            upto,
            resolved,
        });
        refs
    }

    /// Style of each byte of `range` (a synced tree): the bands of [`Syntax::highlight_bands`] combined.
    #[cfg(test)]
    pub fn highlight(
        &self,
        text: &Text,
        range: Range<usize>,
        hl: &Highlights,
        env: Env,
    ) -> Vec<Option<SynColor>> {
        let mut out: Vec<Option<SynColor>> = vec![None; range.len()];
        for (_, at, b) in self.highlight_bands(text, range, hl, env) {
            for (o, c) in out[at..].iter_mut().zip(b) {
                if let Some((c0, c1)) = c {
                    *o = Some(o.map_or((c0, c1), |(o0, o1)| (o0.combine_gui(c0), o1.combine(c1))));
                }
            }
        }
        out
    }

    /// The colors of each byte of `range` (a synced tree) by the key the highlighter's ranges are sorted by (`priority_internal`: the
    /// `priority` of the capture, then the tree, `_subpriority`: 1 for the main one, the injected layers after it), lowest first.
    pub fn highlight_bands(
        &self,
        text: &Text,
        range: Range<usize>,
        hl: &Highlights,
        env: Env,
    ) -> SpanBands {
        let Some(tree) = &self.tree else {
            return Vec::new();
        };
        let refs = self.refs_in(tree, text, &range);
        let mut defs = self.defs.borrow_mut();
        if (defs.0, defs.1, defs.2) != (self.version, hl.generation(), env) {
            *defs = (self.version, hl.generation(), env, DefColors::new());
        }
        let mut out: SpanBands = colors(
            &self.lang,
            tree,
            text,
            range.clone(),
            &self.lang.capture_styles(hl, env),
            &refs,
            &mut defs.3,
        )
        .into_iter()
        .map(|(p, b)| (band_key(p, 1), 0, b))
        .collect();
        drop(defs);
        for (j, l) in self.layers.iter().enumerate() {
            let (Some(first), Some(last)) = (l.ranges.first(), l.ranges.last()) else {
                continue;
            };
            let r = first.start.max(range.start)..last.end.min(range.end);
            if r.start >= r.end {
                continue;
            }
            let at = r.start - range.start;
            let mut caches = self.layer_chunks.borrow_mut();
            let cache = caches.entry(l.lang.name.clone()).or_default();
            // shortcut: no pruning of stale entries, the whole cache goes past a size, when layers of a huge file need a finer one
            if cache.len() > MAX_LAYER_CHUNKS {
                cache.clear();
            }
            let refs = resolve(
                &local_chunks(&l.lang, &l.tree, text, cache, CHUNK_MAX, r.end),
                &r,
            );
            drop(caches);
            for (p, b) in colors(
                &l.lang,
                &l.tree,
                text,
                r,
                &l.lang.capture_styles(hl, env),
                &refs,
                &mut DefColors::new(),
            ) {
                // Over the band of the main tree of its priority, where it is (a mark is never between them): no band of its own.
                match out
                    .iter_mut()
                    .find(|(k, from, _)| *k == band_key(p, 1) && *from == 0)
                {
                    Some((_, _, main)) => {
                        for (o, c) in main[at..].iter_mut().zip(b) {
                            if let Some((c0, c1)) = c {
                                *o = Some(o.map_or((c0, c1), |(o0, o1)| {
                                    (o0.combine_gui(c0), o1.combine(c1))
                                }));
                            }
                        }
                    }
                    None => out.push((band_key(p, j as i64 + 2), at, b)),
                }
            }
        }
        // (A stable sort: a layer over its parent at the same priority.)
        out.sort_by_key(|(k, _, _)| *k);
        out
    }

    /// The ranges the queries conceal over `range` (`(#set! conceal "x")`): the char of each, and the order they apply in (later wins).
    pub fn conceals(
        &self,
        text: &Text,
        range: Range<usize>,
    ) -> Vec<(Range<usize>, Option<char>, String)> {
        let Some(tree) = &self.tree else {
            return Vec::new();
        };
        if let Some((v, t, r, out)) = &*self.conc.borrow()
            && *v == self.version
            && t.ptr_eq(text)
            && *r == range
        {
            return out.clone();
        }
        let mut all: Vec<(Range<usize>, Option<char>, usize, String)> =
            query::conceals(&self.lang, tree, text, range.clone());
        for l in &self.layers {
            let (Some(first), Some(last)) = (l.ranges.first(), l.ranges.last()) else {
                continue;
            };
            let r = first.start.max(range.start)..last.end.min(range.end);
            if r.start < r.end {
                all.extend(query::conceals(&l.lang, &l.tree, text, r));
            }
        }
        all.sort_by_key(|(r, _, p, _)| (*p, r.start));
        let out: Vec<_> = all.into_iter().map(|(r, c, _, n)| (r, c, n)).collect();
        *self.conc.borrow_mut() = Some((self.version, text.clone(), range, out.clone()));
        out
    }

    /// Styles per cluster of each of `lines` (empty for a line not highlighted), each line kept while the text, the highlight groups and
    /// the `Env` stay as they are: a window that scrolls, or another one on the same buffer, asks only for the lines nobody did.
    #[cfg(test)]
    pub fn line_colors(
        &self,
        text: &Text,
        lines: Range<usize>,
        hl: &Highlights,
        env: Env,
    ) -> Rc<Vec<LineStyles>> {
        Rc::new(
            self.line_entries(text, lines, hl, env)
                .into_iter()
                .map(|(c, _)| c)
                .collect(),
        )
    }

    /// [`Syntax::line_colors`] and the bands they combine.
    pub fn line_entries(
        &self,
        text: &Text,
        lines: Range<usize>,
        hl: &Highlights,
        env: Env,
    ) -> Vec<(LineStyles, LineBands)> {
        let mut cache = self.frame.borrow_mut();
        let stamp = (self.version, hl.generation(), env);
        let c = cache.get_or_insert_with(|| LineColors {
            version: stamp.0,
            generation: stamp.1,
            env,
            lines: HashMap::new(),
        });
        if (c.version, c.generation, c.env) != stamp || c.lines.len() > MAX_LINES {
            *c = LineColors {
                version: stamp.0,
                generation: stamp.1,
                env,
                lines: HashMap::new(),
            };
        }
        // The runs of lines nobody asked for yet are highlighted together.
        let mut l = lines.start;
        while l < lines.end {
            if c.lines.contains_key(&l) {
                l += 1;
                continue;
            }
            let run_end = (l..lines.end)
                .find(|k| c.lines.contains_key(k))
                .unwrap_or(lines.end);
            let start = text.line_to_offset(l);
            let end = text.line_end(run_end - 1).min(start + MAX_HL);
            let bands = self.highlight_bands(text, start..end, hl, env);
            let at = band_lines(text, start, l..run_end, &bands);
            for k in l..run_end {
                c.lines
                    .insert(k, line_entry(text, k, start, &bands, reach(&at, k - l)));
            }
            l = run_end;
        }
        lines.map(|k| c.lines[&k].clone()).collect()
    }

    /// Whether the tree can be drawn from as the edits left it, without a parse: it exists, it has edits not parsed yet, and it follows `text`.
    pub fn deferrable(&self, text: &Text) -> bool {
        self.stale && self.tree.is_some() && self.text.ptr_eq(text)
    }

    /// [`Syntax::line_colors`] from the tree as `edit` left it, not parsed again: the captures only (no locals, no injected layers) over
    /// the shifted nodes, which are right away from the edits and approximate at them. Nothing is kept: the lines of the cache are those
    /// of the last parse. A frame drawn while more keys wait, so that the parse (the cost of an edit in a big file) runs once for them.
    #[cfg(test)]
    pub fn line_colors_stale(
        &self,
        text: &Text,
        lines: Range<usize>,
        hl: &Highlights,
        env: Env,
    ) -> Rc<Vec<LineStyles>> {
        Rc::new(
            self.line_entries_stale(text, lines, hl, env)
                .into_iter()
                .map(|(c, _)| c)
                .collect(),
        )
    }

    /// [`Syntax::line_colors_stale`] and the bands they combine.
    pub fn line_entries_stale(
        &self,
        text: &Text,
        lines: Range<usize>,
        hl: &Highlights,
        env: Env,
    ) -> Vec<(LineStyles, LineBands)> {
        *self.frame.borrow_mut() = None;
        let Some(tree) = &self.tree else {
            return lines
                .map(|_| (LineStyles::default(), LineBands::default()))
                .collect();
        };
        let start = text.line_to_offset(lines.start);
        let end = text.line_end(lines.end - 1).min(start + MAX_HL);
        let bands: SpanBands = query::captured_stale(
            &self.lang,
            tree,
            text,
            start..end,
            &self.lang.capture_styles(hl, env),
        )
        .into_iter()
        .map(|(p, b)| (band_key(p, 1), 0, b))
        .collect();
        let at = band_lines(text, start, lines.clone(), &bands);
        lines
            .clone()
            .map(|k| line_entry(text, k, start, &bands, reach(&at, k - lines.start)))
            .collect()
    }

    /// The `n`th smallest `kind` object (`function`, `class`, `parameter`) holding byte `off`, from the main tree and
    /// the layers holding it (the captures of a match joined into one); a parameter `around` takes its comma.
    pub fn object(
        &self,
        text: &Text,
        kind: &str,
        around: bool,
        off: usize,
        n: usize,
    ) -> Option<Range<usize>> {
        let name = format!("{kind}.{}", if around { "around" } else { "inside" });
        let trees = iter::once((&*self.lang, self.tree.as_ref()?)).chain(
            self.layers
                .iter()
                .filter(|l| l.ranges.iter().any(|r| r.start <= off && off < r.end))
                .map(|l| (&*l.lang, &l.tree)),
        );
        let mut found = Vec::new();
        for (lang, tree) in trees {
            let Some(query) = &lang.objects else { continue };
            let Some(idx) = query.capture_index_for_name(&name) else {
                continue;
            };
            let mut cursor = QueryCursor::new();
            let mut it = cursor.matches(query, tree.root_node(), Nodes(text));
            while let Some(m) = it.next() {
                // The captures of one match are one object (a quantified `item: _+ @function.inside`), as helix and nvim-treesitter join them.
                let r = m
                    .captures()
                    .iter()
                    .filter(|c| c.index == idx)
                    .map(|c| c.node.byte_range())
                    .reduce(|a, b| a.start.min(b.start)..a.end.max(b.end));
                found.extend(r.filter(|r| r.start <= off && off < r.end));
            }
        }
        found.sort_by_key(|r| (r.len(), r.start));
        found.dedup();
        let r = found.into_iter().nth(n - 1)?;
        Some(if around && kind == "parameter" {
            with_comma(text, r)
        } else {
            r
        })
    }
}

/// `r` (a list item) with the comma after it and the blanks that follow, or the comma before it for the last one.
fn with_comma(text: &Text, r: Range<usize>) -> Range<usize> {
    let len = text.len();
    let after = text.slice(r.end..text.floor_char_boundary((r.end + 256).min(len)));
    let rest = after.trim_start();
    if let Some(tail) = rest.strip_prefix(',') {
        let end = r.end + after.len() - tail.len()
            + (tail.len() - tail.trim_start_matches([' ', '\t']).len());
        return r.start..end;
    }
    let before = text.slice(text.floor_char_boundary(r.start.saturating_sub(256))..r.start);
    let head = before.trim_end();
    match head.strip_suffix(',') {
        Some(h) => r.start - (before.len() - h.len())..r.end,
        None => r,
    }
}

/// The styles per cluster of line `k` and its bands, from `bands`, the styles of the bytes of the text from `start` by key.
/// The bands that reach each of `lines` (indices into `bands`, in their order): an injected layer reaches a few lines only. Empty for
/// one band from the start of the range: it reaches them all.
fn band_lines(
    text: &Text,
    start: usize,
    lines: Range<usize>,
    bands: &[(i64, usize, Vec<Option<SynColor>>)],
) -> Vec<Vec<usize>> {
    // (One band from the start, the main tree's: every line has it, no list (`reach`).)
    if let [(_, 0, _)] = bands {
        return Vec::new();
    }
    let mut out: Vec<Vec<usize>> = vec![Vec::new(); lines.len()];
    for (j, (_, at, b)) in bands.iter().enumerate() {
        let (first, last) = (
            text.offset_to_line(start + at),
            text.offset_to_line(start + at + b.len().saturating_sub(1)),
        );
        for l in first.max(lines.start)..(last + 1).min(lines.end) {
            out[l - lines.start].push(j);
        }
    }
    out
}

/// The bands of [`band_lines`] that reach line `i` of its range.
fn reach(at: &[Vec<usize>], i: usize) -> &[usize] {
    at.get(i).map_or(&[0], Vec::as_slice)
}

fn line_entry(
    text: &Text,
    k: usize,
    start: usize,
    bands: &[(i64, usize, Vec<Option<SynColor>>)],
    reach: &[usize],
) -> (LineStyles, LineBands) {
    let (a, z) = (text.line_to_offset(k) - start, text.line_end(k) - start);
    // One band over the whole line (a tree without injections, all its captures of one priority): its styles.
    if let [j] = reach {
        let (key, at, b) = &bands[*j];
        if *at <= a && at + b.len() >= z {
            let styles = line_styles(text, k, start + at, b);
            let pri = key >> 16;
            let bands = (pri != query::TS_PRIORITY && styles.iter().any(Option::is_some))
                .then(|| Rc::from([((pri << 16) | 1, styles.clone())]));
            return (styles, bands);
        }
    }
    let reach: Vec<&(i64, usize, Vec<Option<SynColor>>)> = reach
        .iter()
        .map(|&j| &bands[j])
        .filter(|(_, at, b)| *at < z.max(a + 1) && at + b.len() > a)
        .collect();
    // The bands of one priority are kept as one: a mark is never between them (its key is `priority << 16`, a tree's has 1 and up).
    let mut per: Vec<(i64, LineStyles)> = Vec::new();
    let mut i = 0;
    while i < reach.len() {
        let pri = reach[i].0 >> 16;
        let n = reach[i..].iter().take_while(|b| b.0 >> 16 == pri).count();
        let group = &reach[i..i + n];
        i += n;
        let styles = match group {
            // A band that holds the whole line is read where it is.
            [(_, at, b)] if *at <= a && at + b.len() >= z => line_styles(text, k, start + at, b),
            _ => {
                // The bytes of the line, from its start, the bands combined in their order.
                let mut bytes: Vec<Option<SynColor>> = vec![None; z - a];
                for (_, at, b) in group {
                    for (x, o) in bytes.iter_mut().enumerate() {
                        if let Some((c0, c1)) = (a + x)
                            .checked_sub(*at)
                            .and_then(|j| b.get(j).copied().flatten())
                        {
                            *o =
                                Some(o.map_or((c0, c1), |(o0, o1)| {
                                    (o0.combine_gui(c0), o1.combine(c1))
                                }));
                        }
                    }
                }
                line_styles(text, k, a + start, &bytes)
            }
        };
        if styles.iter().any(Option::is_some) {
            per.push(((pri << 16) | 1, styles));
        }
    }
    // One band is the colors themselves; more are combined, the lower under the higher (`decor_redraw_col`).
    let colors = match &per[..] {
        [] => line_styles(text, k, start, &[]),
        [(_, one)] => one.clone(),
        _ => {
            let mut out: Vec<Option<SynColor>> =
                vec![None; per.iter().map(|(_, l)| l.len()).max().unwrap_or(0)];
            for (_, l) in &per {
                for (o, c) in out.iter_mut().zip(l.iter()) {
                    if let Some((c0, c1)) = *c {
                        *o = Some(
                            o.map_or((c0, c1), |(o0, o1)| (o0.combine_gui(c0), o1.combine(c1))),
                        );
                    }
                }
            }
            out.into()
        }
    };
    let bands = match &per[..] {
        [] | [(MAIN_KEY, _)] => None,
        _ => Some(per.into()),
    };
    (colors, bands)
}

/// The styles per cluster of line `k`, from `bytes`, the styles of the bytes of the text from `start`.
fn line_styles(text: &Text, k: usize, start: usize, bytes: &[Option<SynColor>]) -> LineStyles {
    let at = text.line_to_offset(k);
    if text.line_end(k) - at > LONG_LINE {
        return Rc::from(Vec::new());
    }
    let line = text.line(k);
    let mut b = at - start;
    // An ASCII line has a cluster in each byte (a line break is not part of the line): no need to find the clusters.
    if line.is_ascii() {
        return (b..b + line.len())
            .map(|i| bytes.get(i).copied().flatten())
            .collect();
    }
    graphemes::iter(&line)
        .map(|g| {
            let color = bytes.get(b).copied().flatten();
            b += g.len();
            color
        })
        .collect()
}

/// `colors/default.vim` of Neovim's runtime (without the part for the syntax that rim has not).
const DEFAULT_SCHEME: &str = "hi clear\nlet colors_name = 'default'\n";

impl Editor {
    /// Points the current buffer's syntax at its filetype's grammar (loading it once) and brings the tree up to date.
    pub(super) fn sync_syntax(&mut self) {
        self.ensure_syntax();
        if let Some(mut s) = self.buf.syntax.take() {
            s.sync(&self.buf.doc.text().clone(), &mut |n| self.lang(n));
            self.buf.syntax = Some(s);
        }
    }

    /// `TSHighlighter._on_conceal` parses the row a layout asks the conceal of: a tree not parsed yet (before the first draw, or after a
    /// change that is not an edit) is parsed before the rows of the lines are counted. An edited tree is used as the edits left it.
    pub(super) fn sync_syntax_for_conceal(&mut self) {
        if !(self.syntax_on && self.win.opts.wrap && self.win.opts.conceallevel > 0) {
            return;
        }
        self.ensure_syntax();
        if self
            .buf
            .syntax
            .as_ref()
            .is_some_and(|s| s.tree.is_none() || !s.text.ptr_eq(self.buf.doc.text()))
        {
            self.sync_syntax();
        }
    }

    /// The buffer's `Syntax` for its filetype, without parsing: the fold cache only reads it (and the text may be a temporary one
    /// while the folds are worked out in steps, which a parse would take for an edit it did not see).
    fn ensure_syntax(&mut self) {
        if !self.syntax_on {
            self.buf.syntax = None;
            return;
        }
        let want = filetype::grammar(&self.buf.opts.filetype);
        if self.buf.syntax.as_ref().is_none_or(|s| s.lang.name != want) {
            let want = want.to_string();
            self.buf.syntax = if want.is_empty() {
                None
            } else {
                self.lang(&want).map(Syntax::new)
            };
        }
    }

    /// The highlights query of the built-in grammar `name` replaced by `query` (what `vim.treesitter.query.set()` does): the corpus `tsconceal`
    /// gives rim the query Neovim is given.
    #[cfg(test)]
    /// With `injections`, its injections query is that one (`vim.treesitter.query.set(name, 'injections', ...)`).
    pub(super) fn set_highlights_query(
        &mut self,
        name: &str,
        query: &str,
        injections: &str,
    ) -> Result<(), String> {
        let base = super::builtin::lang(name).ok_or_else(|| format!("no grammar {name}"))??;
        let lang = Lang::new(
            name,
            base.language.clone(),
            &Queries {
                highlights: query,
                injections,
                ..Default::default()
            },
        )?;
        self.langs.insert(name.into(), Some(Rc::new(lang)));
        Ok(())
    }

    /// Grammar `name`, loaded on first use; a failure shows once and the grammar stays off.
    fn lang(&mut self, name: &str) -> Option<Rc<Lang>> {
        if !self.langs.contains_key(name) {
            // An installed grammar wins over the built-in one; a broken one is reported and replaced by it.
            let mut loaded = None;
            match self.runtime.as_deref().map(|dir| Lang::load(dir, name)) {
                Some(Ok(l)) => loaded = l,
                Some(Err(e)) => self.error(e),
                None => {}
            }
            if loaded.is_none() {
                match builtin::lang(name) {
                    Some(Ok(l)) => loaded = Some(l),
                    Some(Err(e)) => self.error(e),
                    None => {}
                }
            }
            let loaded = loaded.map(Rc::new);
            self.langs.insert(name.into(), loaded);
        }
        self.langs[name].clone()
    }

    /// Styles per cluster column for each of `lines`, empty for a line not highlighted, and the bands they combine.
    pub(super) fn syntax_lines(&mut self, lines: Range<usize>) -> Vec<(LineStyles, LineBands)> {
        if self.defer_parse && self.syntax_on {
            // More keys wait (`set_defer_parse`): draw from the edited tree and parse once the input stops.
            self.ensure_syntax();
            let text = self.buf.doc.text();
            if let Some(syn) = self.buf.syntax.as_ref().filter(|s| s.deferrable(text)) {
                return syn.line_entries_stale(text, lines, &self.hl_groups, self.buf.opts.env());
            }
        }
        self.ensure_syntax();
        if let Some(mut s) = self.buf.syntax.take() {
            let budget = self.parse_budget;
            let done = s.sync_within(&self.buf.doc.text().clone(), &mut |n| self.lang(n), budget);
            self.buf.syntax = Some(s);
            if !done {
                // Out of time: draw from the edited tree and come back for the rest of the parse when nothing else waits (`poll_timeout`).
                self.parse_pending = true;
                let text = self.buf.doc.text();
                if let Some(syn) = &self.buf.syntax {
                    return syn.line_entries_stale(
                        text,
                        lines,
                        &self.hl_groups,
                        self.buf.opts.env(),
                    );
                }
            }
        }
        match &self.buf.syntax {
            Some(syn) => syn.line_entries(
                self.buf.doc.text(),
                lines,
                &self.hl_groups,
                self.buf.opts.env(),
            ),
            None => Vec::new(),
        }
    }

    /// `foldexpr` of the line (from 1) as `vim.treesitter.foldexpr()` gives it: the level and whether a fold starts there;
    /// level 0 without a grammar or a `folds.scm`.
    pub(super) fn syntax_foldexpr(&mut self, lnum: i64) -> (i64, bool) {
        self.ensure_syntax();
        // `M.foldexpr`: the first call makes the cache, which is filled from the event loop; it only reads it.
        // The buffer that never had a line (`line2byte(1) <= 0`) has nothing to compute yet.
        let empty = !self.buf.chunks;
        let Some(syn) = &mut self.buf.syntax else {
            return (0, false);
        };
        let info = syn.fold.get_or_insert_with(|| folds::FoldInfo::new(empty));
        info.levels
            .get((lnum - 1) as usize)
            .copied()
            .unwrap_or((0, false))
    }

    /// The scheduled callbacks of `_fold.lua` (`vim.schedule` in `on_bytes` and `on_changedtree`), which Neovim runs from its event loop:
    /// while it waits for a key and in `:sleep`. Returns whether a fold may have changed (the screen is drawn again).
    // shortcut: only the current buffer's levels are brought up to date, the others when they are current, when that matters
    pub fn run_scheduled(&mut self) -> bool {
        // `deferred_events` is a queue of the main loop too.
        let au = self.run_deferred_au();
        let folds = self.run_scheduled_folds();
        let timers = self.run_timers();
        let jobs = self.run_jobs();
        folds || au || timers || jobs
    }

    fn run_scheduled_folds(&mut self) -> bool {
        let Some(info) = self.buf.syntax.as_ref().and_then(|s| s.fold.as_ref()) else {
            return false;
        };
        let (init, bytes) = (info.init_pending, info.on_bytes_range);
        if !init && bytes.is_none() {
            return false;
        }
        self.sync_syntax();
        let (minlines, nestmax) = (self.win.opts.fold.minlines, self.win.opts.fold.nestmax);
        let text = self.buf.doc.text().clone();
        let fresh = !self.buf.chunks;
        let Some(syn) = self.buf.syntax.as_mut() else {
            return false;
        };
        let Some(info) = syn.fold.as_mut() else {
            return false;
        };
        info.init_pending = false;
        info.on_bytes_range = None;
        // The first computation is the whole buffer; an edit's is its rows, from `foldminlines` above them.
        let work = if init {
            Some((0, text.line_count() as i64))
        } else {
            bytes.map(|(s, e)| ((s - minlines).max(0), e))
        };
        let cfg = folds::FoldCfg {
            minlines,
            nestmax,
            fresh,
        };
        let first = syn.fold_parse_work(&text, work, cfg);
        if let Some((s, e)) = first {
            self.fold_tree_foldupdate(s, e);
        }
        let second = self
            .buf
            .syntax
            .as_mut()
            .map(|syn| syn.fold_parse_changes(&text, cfg))
            .unwrap_or_default();
        for (s, e) in second {
            self.fold_tree_foldupdate(s, e);
        }
        true
    }

    /// `do_sleep`: the event loop runs for `msec` milliseconds, so the scheduled callbacks run, the screen shows what was echoed, and
    /// `CTRL-C` ends it. The keys typed meanwhile are for after it.
    // shortcut: a script with no loop (the tests) does not wait
    pub(super) fn do_sleep(&mut self, msec: i64) {
        self.run_scheduled();
        let dur = std::time::Duration::from_millis(msec.max(0) as u64);
        if let Some(mut sleep) = self.sleeper.take() {
            sleep(self, dur);
            self.sleeper = Some(sleep);
        } else if self.has_jobs() {
            // Wait for real time while the job threads run (no loop to wake): the events are drained
            // every millisecond.
            let end = std::time::Instant::now() + dur;
            loop {
                self.run_scheduled();
                if !self.has_jobs() {
                    break;
                }
                let left = end.saturating_duration_since(std::time::Instant::now());
                if left.is_zero() {
                    break;
                }
                std::thread::sleep(left.min(std::time::Duration::from_millis(1)));
            }
            self.advance_timers(dur);
        } else {
            self.advance_timers(dur);
        }
    }

    /// `FoldInfo:foldupdate`: the folds of the rows `srow..erow` are worked out in the windows of the buffer, or when Insert mode ends.
    fn fold_tree_foldupdate(&mut self, srow: i64, erow: i64) {
        let Some(info) = self.buf.syntax.as_mut().and_then(|s| s.fold.as_mut()) else {
            return;
        };
        match &mut info.foldupdate_range {
            Some(r) => folds::edit_range(r, srow, erow, erow),
            None => info.foldupdate_range = Some((srow, erow)),
        }
        if matches!(self.mode, super::Mode::Insert) {
            // `foldUpdate()` is guarded in Insert mode: `InsertLeave` does it (once).
            info.insert_leave = true;
            return;
        }
        self.do_foldupdate();
    }

    /// `InsertLeave` of `_fold.lua` is registered: it fires once.
    pub(super) fn take_insert_leave(&mut self) -> bool {
        self.buf
            .syntax
            .as_mut()
            .and_then(|s| s.fold.as_mut())
            .is_some_and(|i| std::mem::take(&mut i.insert_leave))
    }

    /// `FoldInfo:do_foldupdate`: `vim._foldupdate` in every window of the buffer with 'foldmethod' syntax.
    pub(super) fn do_foldupdate(&mut self) {
        let Some(info) = self.buf.syntax.as_mut().and_then(|s| s.fold.as_mut()) else {
            return;
        };
        // Nothing to do when another update already took the range.
        let Some((srow, erow)) = info.foldupdate_range.take() else {
            return;
        };
        let (top, bot) = (srow + 1, erow);
        if top > bot {
            return;
        }
        let id = self.buf.id;
        let ids: Vec<usize> = self
            .windows
            .iter()
            .chain([&self.win])
            .filter(|w| w.buf == id && w.opts.fold.is_syntax())
            .map(|w| w.id)
            .collect();
        for wid in ids {
            self.with_window(wid, |e| {
                Self::fold_update_win(&mut e.win, top, bot, false);
                e.fold_update_iems(top, bot);
            });
        }
    }

    /// The window's folds went to 'foldmethod' `syntax`: `M.foldexpr` is called at once (`foldUpdateAll` evaluates it), which makes its cache
    /// while the buffer is as it is now.
    pub(super) fn syntax_fold_touch(&mut self) {
        self.syntax_foldexpr(1);
    }

    /// 'foldminlines' or 'foldnestmax' changed: the levels are made again (`OptionSet` of `_fold.lua`).
    pub(super) fn syntax_fold_reset(&mut self) {
        if let Some(i) = self.buf.syntax.as_mut().and_then(|s| s.fold.as_mut()) {
            *i = folds::FoldInfo::new(false);
        }
    }

    /// Text object `f`, `c` or `a` at the cursor; `None` without a grammar, queries or a match.
    pub(super) fn syntax_object(&self, around: bool, obj: char, n: usize) -> Option<Range<usize>> {
        let kind = match obj {
            'f' => "function",
            'c' => "class",
            'a' => "parameter",
            _ => return None,
        };
        self.buf.syntax.as_ref().filter(|_| self.syntax_on)?.object(
            self.buf.doc.text(),
            kind,
            around,
            self.offset(),
            n,
        )
    }

    /// `:highlight`: sets, links, clears or shows highlight groups (see `Highlights::command`).
    pub(super) fn highlight_cmd(&mut self, args: &str, bang: bool) -> Result<(), String> {
        let sourcing = self.estack_sfile().is_some();
        let (sid, lnum) = self.current_sctx();
        // With 'verbose' a group also says where it was set (`last_set_msg`).
        let names = if self.buf.opts.verbose > 0 {
            self.script_names()
        } else {
            Default::default()
        };
        let verbose = (self.buf.opts.verbose > 0).then_some(&names);
        self.hl_groups.filter = self.scripts.cmod_filter.clone();
        let shown = self
            .hl_groups
            .command(args, bang, self.cols, sourcing, (sid, lnum), verbose);
        self.hl_groups.filter = None;
        // `:highlight clear` ends the color scheme.
        if self.hl_groups.take_colors_cleared() {
            self.do_unlet("g:colors_name", true);
        }
        // `:highlight Normal ctermbg=` sets 'background' when it was not set (and says what it is: a light or a dark color).
        if let Some(dark) = self.hl_groups.take_background_request()
            && !self.bg_was_set
        {
            self.set_background(if dark {
                crate::editor::Background::Dark
            } else {
                crate::editor::Background::Light
            });
        }
        let shown = shown?;
        // With 'verbosefile' where a group was set is not shown (`msg_silent`), the file has it where it comes.
        let sets = self.hl_groups.take_verbose_out();
        if !shown.is_empty() {
            if self.buf.opts.verbosefile.is_empty() {
                self.info_rows_paged(shown[1..].to_string(), true, super::messages::AfterQ::Stop);
                self.msgs.hi_seq = self.msgs.seq;
            } else {
                let mut on_screen = shown.clone();
                for seg in &sets {
                    on_screen = on_screen.replacen(seg, "", 1);
                }
                self.info_rows_split(shown, on_screen);
            }
        }
        Ok(())
    }

    /// `g:colors_name`: the color scheme in use.
    fn colors_name(&self) -> Option<String> {
        match self.lookup_var("g:colors_name") {
            Some(super::script::Value::Str(s)) => Some(s.to_string()),
            Some(v) => Some(v.text()),
            None => None,
        }
    }

    /// `load_colors`: sources `colors/{name}.vim` of the runtime directory; false when there is none. A color scheme that sets
    /// 'background' loads the colors again: that call is answered at once.
    // shortcut: no `.lua` color schemes (no Lua), no 'runtimepath' beyond the one directory, when they exist
    pub(super) fn load_colors(&mut self, name: &str) -> bool {
        if self.loading_colors {
            return true;
        }
        // The first one in 'runtimepath' (a directory of rim's own after them).
        let dirs: Vec<std::path::PathBuf> = self
            .buf
            .opts
            .runtimepath
            .split(',')
            .filter(|d| !d.is_empty())
            .map(std::path::PathBuf::from)
            .chain(self.runtime.clone())
            .collect();
        let found = dirs
            .iter()
            .map(|d| d.join("colors").join(format!("{name}.vim")))
            .find(|p| p.is_file());
        // The `default` scheme is what Neovim's runtime has in `colors/default.vim`.
        // `load_colors`: `ColorSchemePre` before the search, `ColorScheme` when a scheme was sourced.
        let fname = self.buf.path_name();
        let buf = self.buf.id;
        self.apply_autocmds(
            super::script::auevents::EVENT_COLORSCHEMEPRE,
            Some(name),
            fname.as_deref(),
            false,
            Some(buf),
        );
        if found.is_none() && name != "default" {
            return false;
        }
        self.loading_colors = true;
        match found {
            Some(path) => {
                let _ = self.source_file(&path);
            }
            None => {
                self.source_string("colors/default.vim", DEFAULT_SCHEME);
            }
        }
        self.loading_colors = false;
        let buf = self.buf.id;
        self.apply_autocmds(
            super::script::auevents::EVENT_COLORSCHEME,
            Some(name),
            fname.as_deref(),
            false,
            Some(buf),
        );
        true
    }

    /// The names `:colorscheme` completes: the `colors/*.vim` of each directory of `'runtimepath'` and of rim's runtime directory, and `default`.
    pub(super) fn color_scheme_names(&self) -> Vec<String> {
        let dirs: Vec<std::path::PathBuf> = self
            .buf
            .opts
            .runtimepath
            .split(',')
            .filter(|d| !d.is_empty())
            .map(std::path::PathBuf::from)
            .chain(self.runtime.clone())
            .collect();
        let mut names: Vec<String> = vec!["default".into()];
        for d in dirs {
            for e in std::fs::read_dir(d.join("colors"))
                .into_iter()
                .flatten()
                .flatten()
            {
                let p = e.path();
                if p.extension().is_some_and(|x| x == "vim")
                    && let Some(stem) = p.file_stem()
                {
                    names.push(stem.to_string_lossy().into_owned());
                }
            }
        }
        names.sort();
        names.dedup();
        names
    }

    /// `init_highlight`: the color scheme when `g:colors_name` names one that loads, else the defaults.
    pub(super) fn init_highlight(&mut self, both: bool, reset: bool) {
        if let Some(name) = self.colors_name()
            && self.load_colors(&name)
        {
            return;
        }
        self.hl_groups.init_builtin(both, reset);
    }

    /// `did_set_background`: the colors of the other background; a color scheme that put 'background' back is given up.
    pub(super) fn did_set_background(&mut self) {
        let light = self.buf.opts.background == crate::editor::Background::Light;
        if self.hl_groups.is_light() == light {
            return;
        }
        self.hl_groups.set_light(light);
        self.init_highlight(false, false);
        let now = self.buf.opts.background == crate::editor::Background::Light;
        if now != light && self.colors_name().is_some() {
            // The color scheme set 'background' back: not what was asked. It goes, and the colors are set again.
            self.do_unlet("g:colors_name", true);
            let bg = if light {
                crate::editor::Background::Light
            } else {
                crate::editor::Background::Dark
            };
            self.buf.opts.background = bg;
            self.global_opts.background = bg;
            self.hl_groups.set_light(light);
            self.init_highlight(false, false);
        }
    }

    /// `:colorscheme [name]`: the name of the color scheme, or loads one.
    pub(super) fn colorscheme_cmd(&mut self, arg: &str) -> Result<(), String> {
        let arg = arg.trim();
        if arg.is_empty() {
            let name = self.colors_name().unwrap_or_else(|| "default".into());
            self.info(name);
        } else if !self.load_colors(arg) {
            return Err(format!("E185: Cannot find color scheme '{arg}'"));
        }
        Ok(())
    }

    /// `:syntax [on|off]`: switches syntax highlighting and the `f`/`c`/`a` objects, or says which it is.
    pub(super) fn syntax_cmd(&mut self, arg: &str) -> Result<(), String> {
        match arg.trim() {
            "" => self.info(format!(
                "syntax {}",
                if self.syntax_on { "on" } else { "off" }
            )),
            "on" => self.syntax_on = true,
            "off" => {
                // The trees of buffers not shown go too, not when they are next shown.
                self.syntax_on = false;
                self.buf.syntax = None;
                self.buffers.iter_mut().for_each(|b| b.syntax = None);
            }
            // `ex_syntax` names the subcommand: the first word.
            other => {
                return Err(format!(
                    "E410: Invalid :syntax subcommand: {}",
                    other.split_whitespace().next().unwrap_or(other)
                ));
            }
        }
        Ok(())
    }
}

#[cfg(test)]
pub(super) mod tests;
