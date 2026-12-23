//! Queries run on a tree: highlight captures, locals, the text a predicate reads.

use std::{
    cmp::Reverse,
    collections::{HashMap, HashSet},
    iter,
    ops::Range,
    rc::Rc,
};

use piece_tree::{ChunksIn, Text};
use tree_sitter::{Node, QueryCursor, StreamingIterator, TextProvider, Tree};
use xxhash_rust::xxh3::Xxh3;

use super::{
    SynColor,
    lang::{Lang, LocalKind},
};

// shortcut: locals are resolved again for the whole text when the node holding an edit is huge, and the first time (5 ms for 100 KB of Rust), so they stop past 1 MiB; when that matters
const MAX_LOCALS: usize = 1 << 20;

/// Text of nodes for query predicates (`#eq?`, `#match?`).
pub(super) struct Nodes<'a>(pub(super) &'a Text);

impl<'a> TextProvider<&'a [u8]> for Nodes<'a> {
    // The node's text is read in place, piece by piece: no copy for a node that spans pieces.
    type I = iter::Map<ChunksIn<'a>, fn(&'a str) -> &'a [u8]>;

    fn text(&mut self, node: Node) -> Self::I {
        // The fold tree has a line break past the text.
        let r = node.byte_range();
        let end = r.end.min(self.0.len());
        self.0
            .chunks_in(r.start.min(end)..end)
            .map(str::as_bytes as fn(&'a str) -> &'a [u8])
    }
}

/// [`Nodes`] for a tree the text has moved on from (an edited tree whose edits were not parsed yet): `Tree::edit` shifts the ranges
/// of the nodes, it does not make them the nodes of the new text, so one may end inside a char there; its text is cut at the chars.
pub(super) struct StaleNodes<'a>(pub(super) &'a Text);

impl<'a> TextProvider<&'a [u8]> for StaleNodes<'a> {
    type I = iter::Map<ChunksIn<'a>, fn(&'a str) -> &'a [u8]>;

    fn text(&mut self, node: Node) -> Self::I {
        let r = node.byte_range();
        let end = self.0.floor_char_boundary(r.end);
        self.0
            .chunks_in(self.0.floor_char_boundary(r.start).min(end)..end)
            .map(str::as_bytes as fn(&'a str) -> &'a [u8])
    }
}

/// The color of the definitions looked at, by their byte range (a query each: it is not asked again while nothing changes).
pub(super) type DefColors = HashMap<Range<usize>, Option<SynColor>>;

/// Resolved local references: (use, definition) byte ranges, sorted by use.
pub(super) type Refs = Vec<(Range<usize>, Range<usize>)>;

/// The locals of one node of a tree, positions relative to its start.
pub(super) struct Chunk {
    len: usize,
    /// Sorted outermost first.
    scopes: Vec<Range<usize>>,
    defs: Vec<(Range<usize>, String)>,
    refs: Vec<(Range<usize>, String)>,
}

/// Chunks already queried, by the kind, length, text hash and shape of the node: only what an edit changed is queried again.
pub(super) type ChunkCache = HashMap<(u16, usize, u64, u32, usize), Rc<Chunk>>;

/// Nodes at most this long are queried as one chunk; a longer one (an `impl` block) is split into its children.
pub(super) const CHUNK_MAX: usize = 4096;

/// The locals of `node` alone, whose text is `src`.
fn chunk_locals(lang: &Lang, node: Node, src: &str, text: &Text) -> Chunk {
    let mut chunk = Chunk {
        len: src.len(),
        scopes: Vec::new(),
        defs: Vec::new(),
        refs: Vec::new(),
    };
    let Some(q) = &lang.locals else { return chunk };
    let base = node.start_byte();
    let mut cursor = QueryCursor::new();
    let mut it = cursor.matches(q, node, Nodes(text));
    while let Some(m) = it.next() {
        for c in m.captures() {
            let r = c.node.start_byte() - base..c.node.end_byte() - base;
            match lang.local_kinds[c.index as usize] {
                LocalKind::Scope => chunk.scopes.push(r),
                LocalKind::Definition => chunk.defs.push((r.clone(), src[r].to_string())),
                LocalKind::Reference => chunk.refs.push((r.clone(), src[r].to_string())),
                LocalKind::None => {}
            }
        }
    }
    chunk
}

/// Whether the query makes `node` itself a scope (a query over its first byte meets it as the root of the match).
fn is_scope(lang: &Lang, node: Node, text: &Text) -> bool {
    let Some(q) = &lang.locals else { return false };
    let mut cursor = QueryCursor::new();
    cursor.set_byte_range(node.start_byte()..node.start_byte() + 1);
    let mut it = cursor.matches(q, node, Nodes(text));
    while let Some(m) = it.next() {
        if m.captures().iter().any(|c| {
            lang.local_kinds[c.index as usize] == LocalKind::Scope
                && c.node.byte_range() == node.byte_range()
        }) {
            return true;
        }
    }
    false
}

/// Whether nodes of each kind are comments, found out once for each kind (0: not known, 1: yes, 2: no).
type CommentKinds = Vec<u8>;

fn is_comment(kinds: &mut CommentKinds, node: Node) -> bool {
    let id = usize::from(node.kind_id());
    if kinds.len() <= id {
        kinds.resize(id + 1, 0);
    }
    if kinds[id] == 0 {
        kinds[id] = if node.kind().contains("comment") {
            1
        } else {
            2
        };
    }
    kinds[id] == 1
}

/// Splits the subtree of `node` into the nodes queried on their own, each with the scopes of the long nodes above it (shared by the
/// nodes of one parent: no copy for each).
fn split<'t>(
    lang: &Lang,
    node: Node<'t>,
    outer: &Rc<[Range<usize>]>,
    text: &Text,
    (max, upto): (usize, usize),
    kinds: &mut CommentKinds,
    out: &mut Vec<(Node<'t>, Rc<[Range<usize>]>)>,
) {
    let mut walk = node.walk();
    for child in node.children(&mut walk) {
        let r = child.byte_range();
        // Children are in order: nothing after this one starts before `upto` either.
        if r.start >= upto {
            break;
        }
        // Punctuation and comments (a long block has thousands, doc comments with children) hold no definition or use.
        if r.is_empty()
            || (child.child_count() == 0 && !child.is_named())
            || is_comment(kinds, child)
        {
            continue;
        }
        if r.len() <= max || child.child_count() == 0 {
            out.push((child, outer.clone()));
            continue;
        }
        let outer: Rc<[Range<usize>]> = if is_scope(lang, child, text) {
            outer.iter().cloned().chain([r]).collect()
        } else {
            outer.clone()
        };
        split(lang, child, &outer, text, (max, upto), kinds, out);
    }
}

/// Resolved references of `tree` as (reference, definition) byte ranges sorted by reference (`locals.scm`): the
/// definition of the same name in the nearest enclosing scope that starts before the reference. The tree is split
/// into nodes of at most `max` bytes queried on their own (`cache` keeps the results, so only what an edit changed is queried again);
/// a definition whose scope reaches out of its node is visible in the nodes after it.
#[cfg(test)]
pub(super) fn locals(
    lang: &Lang,
    tree: &Tree,
    text: &Text,
    cache: &mut ChunkCache,
    max: usize,
) -> Refs {
    resolve(
        &local_chunks(lang, tree, text, cache, max, usize::MAX),
        &(0..usize::MAX),
    )
}

/// The nodes of `tree` queried on their own, each with the scopes of the long nodes above it: what `resolve` needs, valid for one parse.
pub(super) type Chunks = Vec<(usize, Rc<[Range<usize>]>, Rc<Chunk>)>;

/// The chunks of `tree` (see `locals`) for the nodes that start before `upto`; only what an edit changed is queried again.
pub(super) fn local_chunks(
    lang: &Lang,
    tree: &Tree,
    text: &Text,
    cache: &mut ChunkCache,
    max: usize,
    upto: usize,
) -> Chunks {
    let root = tree.root_node();
    if lang.locals.is_none() || root.byte_range().len() > MAX_LOCALS {
        return Vec::new();
    }
    let mut nodes = Vec::new();
    let top: Rc<[Range<usize>]> = if is_scope(lang, root, text) {
        Rc::from(vec![root.byte_range()])
    } else {
        Rc::from(Vec::new())
    };
    split(
        lang,
        root,
        &top,
        text,
        (max, upto),
        &mut CommentKinds::new(),
        &mut nodes,
    );
    let (mut seen, mut chunks) = (HashSet::new(), Vec::new());
    for (node, outer) in nodes {
        let r = node.byte_range();
        // The pieces of the text are fed as they are: xxh3 gives the same hash wherever the text is cut, and a node across pieces is not
        // copied for a hit.
        let mut hash = Xxh3::new();
        text.chunks_in(r.clone())
            .for_each(|c| hash.update(c.as_bytes()));
        // Not `node.id()`: it is the address of the node in its parent's children, which an edit copies, so it changes for all of them.
        let key = (
            node.kind_id(),
            r.len(),
            hash.digest(),
            node.child_count(),
            node.descendant_count(),
        );
        seen.insert(key);
        let chunk = cache
            .entry(key)
            .or_insert_with(|| Rc::new(chunk_locals(lang, node, &text.slice(r.clone()), text)))
            .clone();
        chunks.push((r.start, outer, chunk));
    }
    // A prefix does not see the tail: dropping what it did not see would query the tail again at every scroll, so only a cache that
    // holds mostly stale entries (the old text of edited nodes) is cleaned.
    if cache.len() > 2 * seen.len() + 64 {
        cache.retain(|k, _| seen.contains(k));
    }
    chunks
}

/// Resolved references of `chunks` as (reference, definition) byte ranges sorted by reference, for the references in the chunks that
/// meet `want`: the definitions of all the chunks are looked at (one may be far above its use), the uses only where they are drawn.
pub(super) fn resolve(chunks: &Chunks, want: &Range<usize>) -> Refs {
    type Def = (Range<usize>, Option<Range<usize>>);
    // Scope length (none is the widest), then the later definition.
    type Rank = (usize, Reverse<usize>);
    // Definitions the nodes after see, by name: those whose scope is not inside their own node.
    let mut visible: HashMap<&str, Vec<Def>> = HashMap::new();
    let mut out: Refs = Vec::new();
    for (base, outer, c) in chunks {
        // Nothing after what is drawn is seen by it: neither its uses nor the definitions it hands on.
        if *base >= want.end {
            break;
        }
        let abs = |r: &Range<usize>| base + r.start..base + r.end;
        let mut scopes: Vec<Range<usize>> = c
            .scopes
            .iter()
            .map(abs)
            .chain(outer.iter().cloned())
            .collect();
        scopes.sort_by_key(|s| (s.start, Reverse(s.end)));
        scopes.dedup();
        // The innermost scope holding `r`: the nearest one before it that reaches past its end.
        let scope_of = |r: &Range<usize>| {
            let i = scopes.partition_point(|s| s.start <= r.start);
            scopes[..i].iter().rev().find(|s| s.end >= r.end).cloned()
        };
        let mut local: HashMap<&str, Vec<Def>> = HashMap::new();
        for (r, name) in &c.defs {
            let r = abs(r);
            local
                .entry(name.as_str())
                .or_default()
                .push((r.clone(), scope_of(&r)));
        }
        // Uses outside what is drawn are not resolved: most of the cost of an edit in a big file.
        let shown = *base < want.end && want.start < base + c.len;
        for (r, name) in c.refs.iter().filter(|_| shown) {
            let r = abs(r);
            // The smaller scope wins (none is the widest), then the later definition.
            let mut best: Option<(Rank, Range<usize>)> = None;
            for (d, scope) in local
                .get(name.as_str())
                .into_iter()
                .chain(visible.get(name.as_str()))
                .flatten()
            {
                if *d != r
                    && d.start <= r.start
                    && scope
                        .as_ref()
                        .is_none_or(|s| s.start <= r.start && r.end <= s.end)
                {
                    let key = (
                        scope.as_ref().map_or(usize::MAX, |s| s.len()),
                        Reverse(d.start),
                    );
                    if best.as_ref().is_none_or(|(k, _)| key < *k) {
                        best = Some((key, d.clone()));
                    }
                }
            }
            if let Some((_, def)) = best {
                out.push((r, def));
            }
        }
        let own = *base..base + c.len;
        for (name, defs) in local {
            visible
                .entry(name)
                .or_default()
                .extend(defs.into_iter().filter(|(_, s)| {
                    s.as_ref()
                        .is_none_or(|s| s.start < own.start || own.end < s.end)
                }));
        }
    }
    out.sort_by_key(|(r, _)| r.start);
    out
}

/// Colors of the bytes of `range` from `lang`'s queries on `tree`: highlights, then the uses of a local
/// definition (`refs`, from `locals`) in its color.
/// The color of each definition asked for, which `defs` keeps for the caller as long as the tree and the colors stay the same.
/// The colors come by `priority` (see [`captured_bands`]); a use of a definition takes the color of its bytes in every band, in the top one.
pub(super) fn colors(
    lang: &Lang,
    tree: &Tree,
    text: &Text,
    range: Range<usize>,
    cols: &[Option<SynColor>],
    refs: &[(Range<usize>, Range<usize>)],
    defs: &mut DefColors,
) -> Bands {
    let mut bands = captured_bands(lang, tree, text, range.clone(), cols);
    let base = flatten(&bands, range.len());
    let first = refs.partition_point(|(r, _)| r.end <= range.start);
    for (r, def) in refs[first..]
        .iter()
        .take_while(|(r, _)| r.start < range.end)
    {
        // The color of a definition is the color its first byte has: it is in `base` when it is among the bytes drawn.
        let c = *defs.entry(def.clone()).or_insert_with(|| {
            if def.start >= range.start && def.start < range.end {
                base[def.start - range.start]
            } else {
                captured(lang, tree, text, def.clone(), cols)
                    .first()
                    .copied()
                    .flatten()
            }
        });
        if let Some(c) = c {
            let span = r.start.max(range.start) - range.start..r.end.min(range.end) - range.start;
            if bands.is_empty() {
                bands.push((TS_PRIORITY, vec![None; range.len()]));
            }
            let top = bands.len() - 1;
            for (k, (_, b)) in bands.iter_mut().enumerate() {
                b[span.clone()].fill(if k == top { Some(c) } else { None });
            }
        }
    }
    bands
}

/// `vim.hl.priorities.treesitter`: the `priority` of a capture that sets none.
pub(super) const TS_PRIORITY: i64 = 100;

/// The colors of the bytes of a range by `priority`, the lowest first: each band combines the captures of that priority in the order
/// the query gives them.
pub(super) type Bands = Vec<(i64, Vec<Option<SynColor>>)>;

/// The bands combined, the lower under the higher (`decor_redraw_col`).
pub(super) fn flatten(bands: &[(i64, Vec<Option<SynColor>>)], len: usize) -> Vec<Option<SynColor>> {
    if let [(_, one)] = bands {
        return one.clone();
    }
    let mut out: Vec<Option<SynColor>> = vec![None; len];
    for (_, b) in bands {
        for (o, c) in out.iter_mut().zip(b) {
            if let Some((c0, c1)) = *c {
                *o = Some(o.map_or((c0, c1), |(o0, o1)| (o0.combine_gui(c0), o1.combine(c1))));
            }
        }
    }
    out
}

/// Highlight captures over `range`, combined as `decor_redraw_col` combines the ranges of the highlighter (`hl_combine_attr`): by
/// `priority` (100, `vim.hl.priorities.treesitter`, unless the pattern or the capture sets one; `@nospell` one more), then in the order
/// the query gives them.
pub(super) fn captured(
    lang: &Lang,
    tree: &Tree,
    text: &Text,
    range: Range<usize>,
    cols: &[Option<SynColor>],
) -> Vec<Option<SynColor>> {
    flatten(
        &captured_bands(lang, tree, text, range.clone(), cols),
        range.len(),
    )
}

/// [`captured`] by `priority`.
pub(super) fn captured_bands(
    lang: &Lang,
    tree: &Tree,
    text: &Text,
    range: Range<usize>,
    cols: &[Option<SynColor>],
) -> Bands {
    captured_with(lang, tree, range, cols, Nodes(text))
}

/// [`captured_bands`] on a tree the text has moved on from (see [`StaleNodes`]).
pub(super) fn captured_stale(
    lang: &Lang,
    tree: &Tree,
    text: &Text,
    range: Range<usize>,
    cols: &[Option<SynColor>],
) -> Bands {
    captured_with(lang, tree, range, cols, StaleNodes(text))
}

fn captured_with<'t>(
    lang: &Lang,
    tree: &Tree,
    range: Range<usize>,
    cols: &[Option<SynColor>],
    text: impl TextProvider<&'t [u8]>,
) -> Bands {
    let mut bands: Bands = Vec::new();
    let mut cursor = QueryCursor::new();
    cursor.set_byte_range(range.clone());
    let mut caps = Vec::new();
    let names = lang.highlights.capture_names();
    let mut it = cursor.captures(&lang.highlights, tree.root_node(), text);
    while let Some((m, i)) = it.next() {
        let c = m.captures()[*i];
        if let Some(col) = cols[c.index as usize] {
            let (pat, own) = &lang.priorities[m.pattern_index];
            let pri = pat
                .or_else(|| own.iter().find(|(id, _)| *id == c.index).map(|(_, p)| *p))
                .unwrap_or(TS_PRIORITY)
                + i64::from(names[c.index as usize] == "nospell");
            caps.push((c.node.byte_range(), pri, col));
        }
    }
    // (A stable sort: the same priority keeps the order of the query.)
    caps.sort_by_key(|(_, p, _)| *p);
    for (r, pri, (c0, c1)) in caps {
        if bands.last().is_none_or(|(p, _)| *p != pri) {
            bands.push((pri, vec![None; range.len()]));
        }
        let out = &mut bands.last_mut().expect("just pushed").1;
        // Clamped at both ends: the ranges of a stale tree may reach past the bytes asked for.
        let (from, to) = (
            r.start.clamp(range.start, range.end),
            r.end.clamp(range.start, range.end),
        );
        for o in &mut out[from - range.start..to.max(from) - range.start] {
            *o = Some(o.map_or((c0, c1), |(o0, o1)| (o0.combine_gui(c0), o1.combine(c1))));
        }
    }
    bands
}

/// The ranges the highlight query conceals over `range`, from `(#set! conceal "x")` (the char is the first of the value, none for `""`),
/// with the index of the pattern: a later one wins where they overlap. A property with a capture (`(#set! @cap conceal "x")`) is for that
/// capture, one without for every capture of the pattern whose name does not start with `_`.
pub(super) fn conceals(
    lang: &Lang,
    tree: &Tree,
    text: &Text,
    range: Range<usize>,
) -> Vec<(Range<usize>, Option<char>, usize, String)> {
    let q = &lang.highlights;
    let conc: Vec<Option<(Option<usize>, Option<char>)>> = (0..q.pattern_count())
        .map(|p| {
            q.property_settings(p)
                .iter()
                .find(|s| &*s.key == "conceal")
                .map(|s| {
                    (
                        s.capture_id,
                        s.value.as_deref().and_then(|v| v.chars().next()),
                    )
                })
        })
        .collect();
    if conc.iter().all(Option::is_none) {
        return Vec::new();
    }
    let mut out = Vec::new();
    let mut cursor = QueryCursor::new();
    cursor.set_byte_range(range.clone());
    let mut it = cursor.matches(q, tree.root_node(), Nodes(text));
    while let Some(m) = it.next() {
        let Some((cap, ch)) = conc[m.pattern_index] else {
            continue;
        };
        for c in m.captures() {
            if cap.is_some_and(|id| id != c.index as usize)
                || (cap.is_none() && q.capture_names()[c.index as usize].starts_with('_'))
            {
                continue;
            }
            let r = c.node.byte_range();
            // (The start is kept: only the first line of a capture shows its replacement.)
            let to = r.end.min(range.end);
            if r.start < to && to > range.start {
                out.push((
                    r.start..to,
                    ch,
                    m.pattern_index,
                    q.capture_names()[c.index as usize].to_string(),
                ));
            }
        }
    }
    out
}
