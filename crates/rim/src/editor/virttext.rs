//! Virtual text of extmarks (`virt_text` of `nvim_buf_set_extmark()`): `draw_virt_text` and `draw_virt_text_item` of `drawline.c`.
//!
//! The text goes over the cells of the rows of its line after they are made: after the last row (`eol`, `eol_right_align`), on the row of
//! the mark (`overlay`, `right_align`, `win_col`). It takes no cell of the text, so the rows of a line do not change.

use super::{
    graphemes, highlight as hl,
    render::{Span, Style, str_width, take_cols},
    script::extmarkapi::{Extmark, VPos},
};

/// A chunk made ready to draw: its text and its colors (the group it names, in both color planes).
#[derive(Clone)]
pub(super) struct VtChunk {
    pub text: String,
    pub style: Option<(hl::Style, hl::Style)>,
}

/// One virtual text of a line.
pub(super) struct VtItem {
    pos: VPos,
    col: i64,
    hl_mode: u8,
    repeat: bool,
    /// `virt_text_hide`.
    hide: bool,
    /// Where the mark is in the line (byte).
    pub byte: usize,
    width: usize,
    chunks: Vec<VtChunk>,
    /// `item->draw_col`: None is not set yet (-1), Some(None) deactivated (`INT_MIN`).
    draw: Option<Option<usize>>,
}

/// Where a row of a line is, for the items to find their cells.
pub(super) struct VtRow<'a> {
    /// The byte the next row starts at (`usize::MAX` for the last row).
    pub end_byte: usize,
    /// On the first row the line is drawn from, the byte the drawing starts at (past what 'nowrap' or 'smoothscroll' scrolled away).
    pub start_byte: usize,
    pub last: bool,
    /// The window width and the cells of the gutter.
    pub w: usize,
    pub gutter: usize,
    /// The cell of the cluster that starts at a byte of this row, when it is drawn here.
    pub cell_of: &'a dyn Fn(usize) -> Option<usize>,
    pub tabs: graphemes::Tabs<'a>,
    /// For `hl_mode` `blend`: the groups in the color plane drawn and in the other one, and whether the one drawn is the RGB one.
    pub ui: Option<(&'a hl::Ui, &'a hl::Ui, bool)>,
    /// Whether the row has the background of 'cursorline' (under the cells that are not virtual text).
    pub cul: bool,
}

impl super::Editor {
    /// The virtual texts of line `n` that go over the cells, by priority.
    pub(super) fn virt_text_items(&self, n: usize) -> Vec<VtItem> {
        self.vt_items(n, false)
    }

    /// The inline virtual text of line `n`, in the order its marks are drawn (`virt_text_pos` `inline`).
    pub(super) fn inline_items(&self, n: usize) -> Vec<VtItem> {
        self.vt_items(n, true)
    }

    /// The cells the inline virtual text of line `n` adds, for the char layout (`Tabs::inl`); none for the commonest case, a line without any.
    pub(super) fn inline_of(&self, n: usize) -> Vec<graphemes::Inl> {
        if !self.buf.extmarks.iter().any(|m| {
            m.row == n && !m.invalid && m.vt.as_ref().is_some_and(|t| t.pos == VPos::Inline)
        }) {
            return Vec::new();
        }
        let mut marks: Vec<&Extmark> = self
            .buf
            .extmarks
            .iter()
            .filter(|m| {
                m.row == n && !m.invalid && m.vt.as_ref().is_some_and(|t| t.pos == VPos::Inline)
            })
            .collect();
        marks.sort_by_key(|m| m.col);
        let line = self.buf.doc.text().line(n);
        let mut out: Vec<graphemes::Inl> = Vec::new();
        for m in marks {
            let Some(t) = m.vt.as_ref() else { continue };
            // (A Tab in inline text is the two cells of `^I`.)
            let width: usize = t
                .chunks
                .iter()
                .filter_map(|c| c.text.as_ref())
                .map(|s| {
                    s.chars()
                        .map(|ch| {
                            if ch == '\t' {
                                2
                            } else {
                                graphemes::width(ch.encode_utf8(&mut [0; 4]), 1)
                            }
                        })
                        .sum::<usize>()
                })
                .sum();
            let byte = m.col.min(line.len());
            let (left, right) = if m.right_gravity {
                (0, width)
            } else {
                (width, 0)
            };
            match out.last_mut() {
                Some(l) if l.byte == byte => {
                    l.left += left;
                    l.right += right;
                }
                _ => out.push(graphemes::Inl { byte, left, right }),
            }
        }
        out
    }

    fn vt_items(&self, n: usize, inline: bool) -> Vec<VtItem> {
        let mut marks: Vec<&Extmark> = self
            .buf
            .extmarks
            .iter()
            .filter(|m| {
                m.row == n
                    && !m.invalid
                    && m.vt
                        .as_ref()
                        .is_some_and(|t| (t.pos == VPos::Inline) == inline)
            })
            .collect();
        marks.sort_by_key(|m| (m.priority, m.ord[0]));
        let line = self.buf.doc.text().line(n);
        marks
            .into_iter()
            .filter_map(|m| {
                let t = m.vt.as_ref()?;
                let mut chunks = Vec::new();
                // A chunk without text only adds its group to the next one.
                let mut pending: Option<(hl::Style, hl::Style)> = None;
                for c in &t.chunks {
                    let own = (c.hl >= 0).then(|| {
                        let both = |e| {
                            if c.hl > 0 {
                                self.hl_groups.style_of_id(c.hl as usize, e)
                            } else {
                                hl::Style::default()
                            }
                        };
                        let env = self.buf.opts.env();
                        (
                            both(env),
                            both(hl::Env {
                                gui: !env.gui,
                                ..env
                            }),
                        )
                    });
                    let merged = match (pending.take(), own) {
                        (Some(a), Some(b)) => Some((a.0.combine_gui(b.0), a.1.combine_gui(b.1))),
                        (a, b) => a.or(b),
                    };
                    match &c.text {
                        None => pending = merged,
                        Some(text) => chunks.push(VtChunk {
                            text: text.clone(),
                            style: merged,
                        }),
                    }
                }
                let width = chunks
                    .iter()
                    .map(|c| {
                        c.text
                            .chars()
                            .map(|ch| {
                                if ch == '\t' {
                                    if inline { 2 } else { 1 }
                                } else {
                                    graphemes::width(ch.encode_utf8(&mut [0; 4]), 1)
                                }
                            })
                            .sum::<usize>()
                    })
                    .sum();
                Some(VtItem {
                    pos: t.pos,
                    col: t.col,
                    hl_mode: t.hl_mode,
                    repeat: t.repeat,
                    hide: t.hide,
                    byte: m.col.min(line.len()),
                    width,
                    chunks,
                    draw: None,
                })
            })
            .collect()
    }
}

/// The style a cell of `spans` has, as the pair of colors of both planes, and whether there is a cell (the text of the row goes that far).
fn pair_at(spans: &[Span], col: usize) -> ((hl::Style, hl::Style), bool) {
    let mut x = 0;
    for s in spans {
        let end = x + str_width(&s.text);
        if col < end {
            let pair = match s.style {
                Style::Syntax(st) => (st, st),
                Style::Code(a, b) => (a, b),
                Style::Dual(a, b)
                | Style::Virt(a, b)
                | Style::VisualOver(a, b)
                | Style::DecorUnder(a, b, _)
                | Style::DecorVisual(a, b, _) => (a, b),
                _ => (hl::Style::default(), hl::Style::default()),
            };
            return (pair, !matches!(s.style, Style::Virt(..)));
        }
        x = end;
    }
    ((hl::Style::default(), hl::Style::default()), false)
}

/// The style of the cell `col` of `spans`.
fn cell_style(spans: &[Span], col: usize) -> Option<Style> {
    let mut x = 0;
    for s in spans {
        x += str_width(&s.text);
        if col < x {
            return Some(s.style);
        }
    }
    None
}

/// Whether the cell `col` of `spans` is the one of another virtual text.
fn over_virt(spans: &[Span], col: usize) -> bool {
    let mut x = 0;
    for s in spans {
        x += str_width(&s.text);
        if col < x {
            return matches!(s.style, Style::Virt(..));
        }
    }
    false
}

/// `draw_virt_text_item`: the chunks from cell `col` of `spans`, up to the window edge. Returns the cell after the last one drawn.
fn draw_item(spans: &mut Vec<Span>, item: &VtItem, col: usize, row: &VtRow) -> usize {
    let mut pieces: Vec<(String, Style)> = Vec::new();
    let mut at = col;
    'chunks: for c in &item.chunks {
        for g in graphemes::iter(&c.text) {
            if at >= row.w {
                break 'chunks;
            }
            let maxcells = row.w - at;
            let is_tab = g == "\t";
            let cells = if is_tab {
                row.tabs.pad(at.saturating_sub(row.gutter)).min(maxcells)
            } else {
                graphemes::width(g, 1)
            };
            // `combine` goes over what the cell had (the background of 'cursorline' too, when the text of the row is there); `replace` has nothing of it.
            let own = c
                .style
                .unwrap_or((hl::Style::default(), hl::Style::default()));
            // `hl_blend_attrs`: a group with `blend` mixes with the cell under it, and a blank of it shows the char there; without one it replaces.
            if let (3, Some((ui, alt, gui))) = (item.hl_mode, row.ui)
                && own.0.blend > 0
                && !is_tab
            {
                let under = cell_style(spans, at).unwrap_or(Style::Plain);
                let (mut b0, mut b1) = (
                    super::screen::plane(under, ui, false),
                    super::screen::plane(under, alt, true),
                );
                // (The cell under it has the background of 'cursorline' as `screen.rs` `resolve` gives it.)
                if row.cul && !matches!(under, Style::Virt(..) | Style::NonTextEdge) {
                    let over = b0.bg.is_none();
                    b0.bg = b0.bg.or(ui.cursor_line.bg);
                    b1.bg = if over {
                        alt.cursor_line.bg.or(b1.bg)
                    } else {
                        b1.bg.or(alt.cursor_line.bg)
                    };
                }
                let ratio = i32::from(own.0.blend);
                let through = g == " ";
                let blend = |b, f, rgb, ui: &hl::Ui| {
                    super::pum::blend_plane(ratio, b, f, through, rgb, ui.normal)
                };
                // (`Virt`: what is drawn is all there is, 'cursorline' does not go over it.)
                let style = Style::Virt(blend(b0, own.0, gui, ui), blend(b1, own.1, !gui, alt));
                // (The char under a blank stays; a wide one cut by it is a blank.)
                let text = if through {
                    let t: String = take_cols(spans, at, at + 1)
                        .into_iter()
                        .map(|s| s.text)
                        .collect();
                    if t.is_empty() { " ".into() } else { t }
                } else {
                    g.to_string()
                };
                if cells > maxcells {
                    pieces.push((" ".into(), style));
                    at += 1;
                    break 'chunks;
                }
                pieces.push((text, style));
                at += cells;
                continue;
            }
            let style = if item.hl_mode == 3 {
                Style::Virt(own.0, own.1)
            } else if item.hl_mode >= 2
                && c.style.is_none()
                && matches!(
                    cell_style(spans, at),
                    Some(
                        Style::NonText | Style::NonTextEdge | Style::SpecialKey | Style::Whitespace
                    )
                )
            {
                // A chunk without a group over the cells of a char of 'listchars' leaves them as they are (`combine` of nothing).
                cell_style(spans, at).unwrap_or(Style::Plain)
            } else if item.hl_mode >= 2 {
                let ((a, b), _) = pair_at(spans, at);
                let (a, b) = if c.style.is_some() {
                    (a.combine_gui(own.0), b.combine_gui(own.1))
                } else {
                    (a, b)
                };
                // (Over another virtual text, the cell has no background of 'cursorline' to combine with: it stays `Virt`.)
                if over_virt(spans, at) {
                    Style::Virt(a, b)
                } else {
                    Style::Dual(a, b)
                }
            } else {
                Style::Virt(own.0, own.1)
            };
            // A double-width char that does not fit the last cell is a blank there.
            if !is_tab && cells > maxcells {
                pieces.push((" ".into(), style));
                at += 1;
                break 'chunks;
            }
            pieces.push((
                if is_tab {
                    " ".repeat(cells)
                } else {
                    g.to_string()
                },
                style,
            ));
            at += cells;
        }
    }
    if at > col {
        let mut out = take_cols(spans, 0, col);
        let have: usize = out.iter().map(|s| str_width(&s.text)).sum();
        if have < col {
            out.push(Span {
                style: Style::Plain,
                text: " ".repeat(col - have),
            });
        }
        out.extend(pieces.into_iter().map(|(text, style)| Span { style, text }));
        out.extend(take_cols(spans, at, usize::MAX));
        *spans = out;
    }
    at
}

/// Inline virtual text over the blanks `row_spans` left for it: the glyphs of `item`, the first at absolute virtual column `start`, that
/// are in the row showing the columns `lo..hi` (its cell 0 is cell `base` of `spans`). A wide glyph a row edge cuts is a blank.
#[derive(Clone, Copy)]
pub(super) struct InlinePaint {
    /// Absolute virtual column of the first glyph, and the columns `lo..hi` of the row, whose cell 0 is cell `base` of the spans.
    pub start: usize,
    pub lo: usize,
    pub hi: usize,
    pub base: usize,
    pub wrap: graphemes::Wrap,
    /// What the char before the text has, and whether a window match covers it.
    pub base_style: Style,
    pub from_match: bool,
}

impl VtItem {
    /// `hl_mode` `blend`.
    pub(super) fn blends(&self) -> bool {
        self.hl_mode == 3
    }

    /// The cells of the text (a Tab is the two of `^I`).
    pub(super) fn width(&self) -> usize {
        self.chunks
            .iter()
            .map(|c| {
                graphemes::iter(&c.text)
                    .map(|g| if g == "\t" { 2 } else { graphemes::width(g, 1) })
                    .sum::<usize>()
            })
            .sum()
    }
}

pub(super) fn paint_inline(spans: &mut Vec<Span>, item: &VtItem, p: &InlinePaint) {
    let InlinePaint {
        start,
        lo,
        hi,
        base,
        wrap: w,
        base_style,
        from_match,
    } = *p;
    let mut pieces: Vec<(String, Style)> = Vec::new();
    let mut first: Option<usize> = None;
    let mut v = start;
    for c in item.chunks.iter() {
        for g in graphemes::iter(&c.text) {
            let (g, cw) = if g == "\t" {
                ("^I", 2)
            } else {
                (g, graphemes::width(g, 1))
            };
            // The glyph goes where the drawing is: a row after the first starts with the cells of 'showbreak' and 'breakindent'.
            if !w.is_none() {
                let r = w.row_of(v);
                if r > 0 && v < w.row_start(r) + w.head() {
                    v = w.row_start(r) + w.head();
                }
                // A wide glyph that does not fit the cells left of the row goes to the next one (the cell it leaves is a `>`).
                if cw == 2 && v + 2 > w.row_start(r) + w.row_width(r) {
                    v = w.row_start(r + 1) + w.head();
                }
            }
            let (s, e) = (v.max(lo), (v + cw).min(hi));
            if s < e {
                let col = base + (s - lo);
                first.get_or_insert(col);
                let style = if item.hl_mode >= 2 {
                    // The text drawn before the char continues what the char before it had; a window match keeps its colors: the chunk is
                    // not combined over it (`search_attr_from_match`). (Neovim also gives a chunk of a `combine` text the match of an earlier replace text, a leftover
                    // of `saved_search_attr_from_match` that rim does not copy.)
                    match (c.style, base_style) {
                        (Some(own), _) if from_match => {
                            let _ = own;
                            base_style
                        }
                        (Some(own), Style::Plain) => Style::Dual(own.0, own.1),
                        (Some(own), Style::Code(a, b)) => {
                            Style::Dual(a.combine_gui(own.0), b.combine_gui(own.1))
                        }
                        (Some(own), Style::Dual(a, b)) => {
                            Style::Dual(a.combine_gui(own.0), b.combine_gui(own.1))
                        }
                        _ => base_style,
                    }
                } else {
                    // (A replaced text keeps the colors of the line, 'cursorline' too, but not a match or the Visual area.)
                    c.style
                        .map_or(Style::Plain, |own| Style::Dual(own.0, own.1))
                };
                pieces.push((
                    if (s, e) != (v, v + cw) {
                        " ".repeat(e - s)
                    } else {
                        g.to_string()
                    },
                    style,
                ));
            }
            v += cw;
        }
    }
    let Some(col) = first else { return };
    let n: usize = pieces.iter().map(|(t, _)| str_width(t)).sum();
    let mut out = take_cols(spans, 0, col);
    let have: usize = out.iter().map(|s| str_width(&s.text)).sum();
    if have < col {
        out.push(Span {
            style: Style::Plain,
            text: " ".repeat(col - have),
        });
    }
    out.extend(pieces.into_iter().map(|(text, style)| Span { style, text }));
    out.extend(take_cols(spans, col + n, usize::MAX));
    *spans = out;
}

/// The virtual column each inline item of a line starts at: the cells of its char (the first of them is its own), after the items before it
/// at that char.
pub(super) fn inline_starts(
    line: &str,
    items: &[VtItem],
    tabs: graphemes::Tabs,
    w: graphemes::Wrap,
) -> Vec<usize> {
    let all: Vec<graphemes::Cell> = graphemes::cells(line, 0, 0, tabs, w, usize::MAX).collect();
    // Per byte, the column the next item starts at: after the cells of the ones before it and the 'showbreak' cells of the rows they went over.
    let mut next: Vec<(usize, usize)> = Vec::new();
    items
        .iter()
        .map(|it| {
            let first = match all.iter().find(|c| c.a == it.byte) {
                Some(c) => c.start(),
                None => all.last().map_or(0, |c| c.end()),
            };
            let at = next.iter().find(|t| t.0 == it.byte).map_or(first, |t| t.1);
            let (_, mid) = w.sbr_extra(at, it.width);
            let after = at + it.width + mid;
            match next.iter_mut().find(|t| t.0 == it.byte) {
                Some(t) => t.1 = after,
                None => next.push((it.byte, after)),
            }
            at
        })
        .collect()
}

/// `draw_virt_text` for one row of a line: the items that are active now and have no place yet get one, and are drawn.
pub(super) fn draw_virt_row(
    spans: &mut Vec<Span>,
    items: &mut [VtItem],
    eol_col: &mut Option<usize>,
    row: &VtRow,
) {
    let do_eol = row.last;
    if do_eol && eol_col.is_none() {
        // `decor_redraw_eol`: the cell after the text, and one more (`eol_skip`).
        *eol_col = Some(spans.iter().map(|s| str_width(&s.text)).sum::<usize>() + 1);
    }
    let mut right_pos = row.w as i64;
    let mut total_eol_right = 0usize;
    for i in 0..items.len() {
        // The marks the drawing has reached: the ones in the bytes of the rows so far (all of them at the end of the line).
        if !(row.last || items[i].byte < row.end_byte) {
            continue;
        }
        if items[i].draw.is_none() {
            let pos = items[i].pos;
            let eol_now = eol_col.filter(|_| do_eol);
            let set: Option<Option<usize>> = match pos {
                VPos::EolRightAlign if eol_now.is_some() => {
                    let eol = eol_now.unwrap_or(0);
                    let mut offset = 0;
                    let right_pos = right_pos.max(0) as usize;
                    if total_eol_right == 0 {
                        for it in &items[i..] {
                            if it.draw.is_none()
                                && it.pos == VPos::EolRightAlign
                                && (row.last || it.byte < row.end_byte)
                            {
                                total_eol_right += it.width + 1;
                            }
                        }
                        total_eol_right = total_eol_right.saturating_sub(1);
                        if total_eol_right as i64 <= right_pos as i64 - eol as i64 {
                            offset = right_pos - total_eol_right - eol;
                        }
                    }
                    Some(Some(eol + offset))
                }
                VPos::RightAlign => {
                    right_pos -= items[i].width as i64;
                    // (A text wider than the window starts left of it: not drawn.)
                    Some(usize::try_from(right_pos).ok())
                }
                VPos::Eol if eol_now.is_some() => Some(eol_now),
                VPos::WinCol => Some(Some((row.gutter as i64 + items[i].col).max(0) as usize)),
                // (`decor_init_draw_col`: on a char the window does not show, at the first cell drawn, or not at all with `virt_text_hide`.)
                VPos::Overlay if items[i].byte < row.start_byte => Some(
                    (!items[i].hide)
                        .then(|| (row.cell_of)(row.start_byte))
                        .flatten(),
                ),
                VPos::Overlay => (row.cell_of)(items[i].byte).map(Some),
                _ => None,
            };
            if let Some(d) = set {
                // Out of the window: not drawn at all.
                items[i].draw = Some(d.filter(|&c| c < row.w));
            }
        }
        let Some(Some(col)) = items[i].draw else {
            continue;
        };
        let end = draw_item(spans, &items[i], col, row);
        if do_eol && matches!(items[i].pos, VPos::Eol | VPos::EolRightAlign) {
            *eol_col = Some(end + 1);
        }
        if !items[i].repeat {
            items[i].draw = Some(None);
        }
    }
}

/// One virtual line of a mark (`kVTIsLines`): its chunks and how it is drawn.
pub(super) struct VtLine {
    pub chunks: Vec<VtChunk>,
    pub leftcol: bool,
    pub scroll: bool,
    /// Of a mark of the line above (not `virt_lines_above`): `n_virt_below`.
    pub below: bool,
}

impl super::Editor {
    /// `decor_virt_lines(wp, lnum, lnum + 1, ..)` of line `n` (from 0): the virtual lines drawn above it, those of the marks above it that
    /// ask for `virt_lines_above` and those of the marks of the line before it that do not. None for a line a fold or a mark hides.
    pub(super) fn virt_fill(&self, n: usize) -> Vec<VtLine> {
        if self.buf.extmarks.iter().all(|m| m.vl.is_none())
            || (n < self.line_count()
                && (self.has_folding(n as i64 + 1).is_some() || self.decor_conceal_line(n, false)))
        {
            return Vec::new();
        }
        let mut marks: Vec<&Extmark> = self
            .buf
            .extmarks
            .iter()
            .filter(|m| {
                !m.invalid
                    && m.vl
                        .as_ref()
                        .is_some_and(|l| if l.above { m.row == n } else { m.row + 1 == n })
            })
            .collect();
        marks.sort_by_key(|m| m.ord[0]);
        let env = self.buf.opts.env();
        marks
            .into_iter()
            .flat_map(|m| {
                let l = m.vl.as_ref();
                l.into_iter()
                    .flat_map(move |l| l.lines.iter().map(move |c| (l, c)))
            })
            .map(|(l, c)| {
                let mut chunks = Vec::new();
                let mut pending: Option<(hl::Style, hl::Style)> = None;
                for ch in c {
                    let own = (ch.hl >= 0).then(|| {
                        let g = |e| {
                            if ch.hl > 0 {
                                self.hl_groups.style_of_id(ch.hl as usize, e)
                            } else {
                                hl::Style::default()
                            }
                        };
                        (
                            g(env),
                            g(hl::Env {
                                gui: !env.gui,
                                ..env
                            }),
                        )
                    });
                    let merged = match (pending.take(), own) {
                        (Some(a), Some(b)) => Some((a.0.combine_gui(b.0), a.1.combine_gui(b.1))),
                        (a, b) => a.or(b),
                    };
                    match &ch.text {
                        None => pending = merged,
                        Some(text) => chunks.push(VtChunk {
                            text: text.clone(),
                            style: merged,
                        }),
                    }
                }
                VtLine {
                    chunks,
                    leftcol: l.leftcol,
                    scroll: l.scroll,
                    below: !l.above,
                }
            })
            .collect()
    }

    /// How many virtual lines go above line `n` (`win_get_fill`).
    pub(super) fn virt_fill_count(&self, n: usize) -> usize {
        if self.buf.extmarks.iter().all(|m| m.vl.is_none()) {
            return 0;
        }
        self.virt_fill(n).len()
    }

    /// `decor_virt_lines(.., &num_below, ..)`: how many of the virtual lines above line `n` (from 0) belong below the line before it.
    pub(super) fn virt_below_count(&self, n: usize) -> usize {
        if n == 0 || self.virt_fill_count(n) == 0 {
            return 0;
        }
        self.buf
            .extmarks
            .iter()
            .filter(|m| !m.invalid && m.row + 1 == n)
            .filter_map(|m| m.vl.as_ref())
            .filter(|l| !l.above)
            .map(|l| l.lines.len())
            .sum()
    }

    /// The row of a virtual line: blanks to the text column (the first one with `virt_lines_leftcol`), then its chunks up to the window edge.
    /// `gut` is the columns left of the text (`render.rs` `filler_gutter`), none when the line starts in the first column.
    pub(super) fn virt_line_row(
        &self,
        line: &VtLine,
        w: usize,
        gutter: usize,
        gut: Option<Vec<Span>>,
        tabs: graphemes::Tabs,
    ) -> Vec<Span> {
        let start = if line.leftcol { 0 } else { gutter };
        let mut spans = gut.unwrap_or_default();
        let skip = if line.scroll { self.win.left } else { 0 };
        let mut chunks = line.chunks.clone();
        // `skip_cells` of a 'nowrap' window scrolled right: the cells left of the window are not drawn.
        let mut todo = skip;
        for c in &mut chunks {
            let mut kept = String::new();
            for g in graphemes::iter(&c.text) {
                let cw = if g == "\t" { 1 } else { graphemes::width(g, 1) };
                if todo >= cw.max(1) {
                    todo -= cw.max(1);
                } else {
                    todo = 0;
                    kept.push_str(g);
                }
            }
            c.text = kept;
        }
        let item = VtItem {
            pos: VPos::Eol,
            col: 0,
            hl_mode: 1,
            repeat: false,
            hide: false,
            byte: 0,
            width: 0,
            chunks,
            draw: None,
        };
        let row = VtRow {
            end_byte: usize::MAX,
            start_byte: 0,
            last: true,
            w,
            gutter: start,
            cell_of: &|_| None,
            tabs,
            ui: None,
            cul: false,
        };
        draw_item(&mut spans, &item, start, &row);
        spans
    }
}
