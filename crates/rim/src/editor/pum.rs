//! The pop-up menu of Insert mode completion (`popupmenu.c`): where it goes and how big it is (`pum_display`; `pum_getpos()`, the
//! `CompleteChanged` event and `pumvisible()` read what it worked out) and how it is drawn (`pum_redraw`: `compl_pum_draw`).
//!
//! shortcut: only the menu of Insert mode (the command line one has `wild.rs`), without `'pumborder'`, `'pumblend'`,
//! `'pummaxwidth'`, `'rightleft'`, `'completeitemalign'`, the `hlgroup`s of an item (`abbr_hlgroup`, `kind_hlgroup`), the preview
//! window of `'completeopt'` `preview`/`popup` and a menu of an external UI, when someone needs them: `docs/reference/limitations.md`

use super::{
    Editor, Mode, graphemes,
    render::{Span, Style, str_width},
    script::Value,
};

/// `pumitem_T`: what one item shows.
#[derive(Clone, Debug, Default)]
pub(super) struct PumItem {
    pub text: String,
    pub kind: Option<String>,
    pub extra: Option<String>,
    /// The text of the preview window of 'completeopt' `preview` and `popup`, which rim does not have.
    #[allow(dead_code)]
    pub info: Option<String>,
}

/// The `static` variables of `popupmenu.c`.
#[derive(Clone, Debug, Default)]
pub(super) struct Pum {
    /// `pum_is_visible`.
    pub visible: bool,
    pub items: Vec<PumItem>,
    /// `pum_size`, `pum_selected`, `pum_first`.
    pub size: i32,
    pub selected: i32,
    pub first: i32,
    /// `pum_height`, `pum_width`, `pum_base_width`, `pum_kind_width`, `pum_extra_width`.
    pub height: i32,
    pub width: i32,
    pub base_width: i32,
    pub kind_width: i32,
    pub extra_width: i32,
    /// `pum_scrollbar`: 1 when there is one.
    pub scrollbar: i32,
    /// `pum_row`, `pum_col`: the top left cell.
    pub row: i32,
    pub col: i32,
    /// `pum_above`: the menu is above the cursor line.
    pub above: bool,
}

/// `PUM_DEF_HEIGHT`.
const PUM_DEF_HEIGHT: i32 = 10;

/// `vim_strsize`: a control char, a Tab too, is two cells (`^I`).
fn cells(s: &str) -> i32 {
    let w: usize = s.chars().map(|c| if c == '\t' { 2 } else { graphemes::transchar(c).map_or_else(|| char_cells(c), |t| t.len()) }).sum();
    i32::try_from(w).unwrap_or(i32::MAX)
}

impl Editor {
    /// `pum_visible`.
    pub(super) fn pum_visible(&self) -> bool {
        self.pum.visible
    }

    /// `pum_undisplay`: the menu goes away.
    pub(super) fn pum_undisplay(&mut self) {
        self.pum.visible = false;
        self.pum.items.clear();
    }

    /// `pum_clear`: the first item shown is the first one.
    pub(super) fn pum_clear(&mut self) {
        self.pum.first = 0;
    }

    /// `pum_compute_size`: the widest text, kind and extra.
    fn pum_compute_size(&mut self) {
        let p = &mut self.pum;
        (p.base_width, p.kind_width, p.extra_width) = (0, 0, 0);
        for it in &p.items {
            p.base_width = p.base_width.max(cells(&it.text));
            if let Some(k) = &it.kind {
                p.kind_width = p.kind_width.max(cells(k) + 1);
            }
            if let Some(x) = &it.extra {
                p.extra_width = p.extra_width.max(cells(x) + 1);
            }
        }
    }

    /// `pum_compute_vertical_placement` for a window: `pum_row` and `pum_height`.
    fn pum_compute_vertical_placement(&mut self, size: i32, pum_win_row: i32, above_row: i32, below_row: i32) {
        let p_ph = i32::try_from(self.buf.opts.pumheight).unwrap_or(0);
        let cmdline_row = self.screen.h as i32;
        // Figure out the size and position of the pum.
        let mut height = size.min(PUM_DEF_HEIGHT);
        if p_ph > 0 && height > p_ph {
            height = p_ph;
        }
        let row;
        // Put the pum below "pum_win_row" if possible. If there are few lines decide on where there is more room.
        if pum_win_row + 2 >= below_row - height && pum_win_row - above_row > (below_row - above_row) / 2 {
            // pum above "pum_win_row"
            self.pum.above = true;
            // Leave two lines of context if possible.
            let context_lines = 2.min(self.win.wrow as i32 - self.win.view.cline_row as i32);
            let (mut r, mut h);
            if pum_win_row >= size + context_lines {
                r = pum_win_row - size - context_lines;
                h = size;
            } else {
                r = 0;
                h = pum_win_row - context_lines;
            }
            if p_ph > 0 && h > p_ph {
                r += h - p_ph;
                h = p_ph;
            }
            (row, height) = (r, h);
        } else {
            // pum below "pum_win_row"
            self.pum.above = false;
            // Leave three lines of context if possible.
            self.validate_cheight();
            let cline_visible_offset = (self.win.view.cline_row + self.win.view.cline_height - self.win.wrow) as i32;
            let context_lines = 3.min(cline_visible_offset);
            row = pum_win_row + context_lines;
            height = (below_row - row).min(size);
            if p_ph > 0 && height > p_ph {
                height = p_ph;
            }
        }
        let _ = cmdline_row;
        // If there is a preview window above avoid drawing over it: there is none here.
        (self.pum.row, self.pum.height) = (row, height);
    }

    /// `set_pum_width_aligned_with_cursor`: `pum_width` for `width`, true when it fits in `available`.
    fn set_pum_width_aligned_with_cursor(&mut self, mut width: i32, available: i32) -> bool {
        let p_pw = i32::try_from(self.buf.opts.pumwidth).unwrap_or(15);
        let mut end_padding = true;
        if width < p_pw {
            width = p_pw;
            end_padding = false;
        }
        self.pum.width = width + i32::from(end_padding && width >= p_pw);
        available >= self.pum.width
    }

    /// `pum_compute_horizontal_placement`: `pum_col` and `pum_width`.
    fn pum_compute_horizontal_placement(&mut self, cursor_col: i32) {
        let p_pw = i32::try_from(self.buf.opts.pumwidth).unwrap_or(15);
        let max_col = (self.screen.w as i32).max(0);
        let desired = self.pum.base_width + self.pum.kind_width + self.pum.extra_width;
        let mut available = max_col - cursor_col - self.pum.scrollbar;
        // Align pum with "cursor_col".
        self.pum.col = cursor_col;
        if self.set_pum_width_aligned_with_cursor(desired, available) {
            return;
        }
        // Show the pum truncated, provided it is at least as wide as 'pum_width'.
        if available > p_pw {
            self.pum.width = available;
            return;
        }
        // Truncated pum is no longer aligned with "cursor_col".
        available += cursor_col;
        if available > p_pw {
            // Truncate beyond 'pum_width'.
            self.pum.width = p_pw + 1;
            self.pum.col = max_col - self.pum.width - self.pum.scrollbar;
            return;
        }
        // Not enough room anywhere, use what we have.
        self.pum.col = 0;
        self.pum.width = max_col - self.pum.scrollbar;
    }

    /// `pum_set_selected` without the preview window: the first item that is shown follows the selected one. False: the window
    /// was not resized.
    fn pum_set_selected(&mut self, n: i32) -> bool {
        let p = &mut self.pum;
        let mut context = p.height / 2;
        p.selected = n;
        let scroll_offset = p.selected - p.height;
        if p.selected >= 0 && p.selected < p.size {
            if p.first > p.selected - 4 {
                // scroll down; when we did a jump it's probably a PageUp then scroll a whole page
                if p.first > p.selected - 2 {
                    p.first -= p.height - 2;
                    if p.first < 0 {
                        p.first = 0;
                    } else if p.first > p.selected {
                        p.first = p.selected;
                    }
                } else {
                    p.first = p.selected;
                }
            } else if p.first < scroll_offset + 5 {
                // scroll up; when we did a jump it's probably a PageDown then scroll a whole page
                if p.first < scroll_offset + 3 {
                    p.first = (p.first + p.height - 2).max(scroll_offset + 1);
                } else {
                    p.first = scroll_offset + 1;
                }
            }
            // Give a few lines of context when possible.
            context = context.min(3);
            if p.height > 2 {
                if p.first > p.selected - context {
                    // scroll down
                    p.first = (p.selected - context).max(0);
                } else if p.first < p.selected + context - p.height + 1 {
                    // up
                    p.first = p.selected + context - p.height + 1;
                }
            }
            // adjust for the number of lines displayed
            p.first = p.first.min(p.size - p.height);
        }
        false
    }

    /// `pum_display` for Insert mode: the menu with `items`, `selected` is the one that is selected (-1: none), under the start
    /// of the text that is completed (`col`, a byte of the cursor line).
    pub(super) fn pum_display(&mut self, items: Vec<PumItem>, selected: i32, col: usize) {
        // `pum_call_update_screen`: the window shows the cursor where the match put it (it scrolls when the line got longer) before the
        // cell of the start of the completed text is looked at.
        self.changed_window_setting();
        self.update_topline();
        self.validate_cursor();
        // The cell of the start of the completed text (the cursor goes there while the menu is placed).
        let keep = self.win.col;
        let line_col = self.line_col(self.win.line, col.min(self.buf.doc.text().line(self.win.line).len()));
        self.set_col(line_col);
        self.validate_cursor();
        let (wrow, wcol) = (self.win.wrow as i32, self.win.wcol as i32);
        let rect = self.win_rects().into_iter().find(|(id, _)| *id == self.win.id).map(|(_, r)| r);
        let (wx, wy) = rect.map_or((0, 0), |r| (r.x as i32, r.y as i32));
        let view_height = self.win.rows as i32;
        // Mark the pum as visible already here.
        self.pum.visible = true;
        let (pum_win_row, cursor_col) = (wrow + wy, wcol + wx);
        let (above_row, below_row) = (0, (self.screen.h as i32).max(wy + view_height));
        let size = i32::try_from(items.len()).unwrap_or(i32::MAX);
        // Figure out the vertical size and position of the pum.
        self.pum_compute_vertical_placement(size, pum_win_row, above_row, below_row);
        // don't display when we only have room for one line
        if self.pum.height < 1 || (self.pum.height == 1 && size > 1) {
            self.set_col(keep);
            self.validate_cursor();
            return;
        }
        self.pum.items = items;
        // Set "pum_size" before returning so that pum_set_event_info() gets the correct size.
        self.pum.size = size;
        self.pum_compute_size();
        // if there are more items than room we need a scrollbar
        self.pum.scrollbar = i32::from(self.pum.height < size);
        // Figure out the horizontal size and position of the pum.
        self.pum_compute_horizontal_placement(cursor_col);
        self.pum_set_selected(selected);
        // `pum_redraw` keeps the first item it shows inside the list.
        self.pum.first = self.pum.first.min((self.pum.size - self.pum.height).max(0));
        self.set_col(keep);
        self.validate_cursor();
    }

    /// `pum_set_event_info`: what `pum_getpos()` and `v:event` of `CompleteChanged` tell about the menu.
    pub(super) fn pum_event_info(&self) -> Vec<(&'static str, Value)> {
        if !self.pum.visible {
            return Vec::new();
        }
        let p = &self.pum;
        vec![
            ("height", Value::Float(f64::from(p.height))),
            ("width", Value::Float(f64::from(p.width))),
            ("row", Value::Float(f64::from(p.row))),
            ("col", Value::Float(f64::from(p.col))),
            ("size", Value::Int(i64::from(p.size))),
            ("scrollbar", Value::Bool(p.scrollbar != 0)),
        ]
    }

    /// `pum_redraw` for Insert mode: the rows of the menu as `(screen row, column, spans)`, to lay over the screen.
    pub(super) fn compl_pum_draw(&self) -> Vec<(usize, usize, Vec<Span>)> {
        let p = &self.pum;
        if !p.visible || !matches!(self.mode, Mode::Insert) || p.height < 1 {
            return Vec::new();
        }
        let (width, height, size) = (p.width.max(0) as usize, p.height as usize, p.size.max(1) as usize);
        // The column left of the menu is a blank when there is room, the scrollbar is one more column on the right.
        let col_off = usize::from(p.col > 0);
        let scroll_range = (size - height.min(size)) as i64;
        let first = i64::from(p.first).min(scroll_range).max(0);
        let (thumb_pos, thumb_height) = if p.scrollbar != 0 && scroll_range > 0 {
            let th = (height * height / size).max(1) as i64;
            ((first * (height as i64 - th) + scroll_range / 2) / scroll_range, th)
        } else {
            (0, 1)
        };
        // `pum_compute_text_attrs`: the leader inside the word, unless the match groups look like the plain ones.
        let env = self.buf.opts.env();
        let leader = self.compl.leader_or_orig();

        let plain = |g: &str| self.hl_groups.style(g, env);
        let matching = !leader.is_empty() && (plain("PmenuMatch") != plain("Pmenu") || plain("PmenuMatchSel") != plain("PmenuSel"));
        let mut out = Vec::new();
        for i in 0..height {
            let idx = first as usize + i;
            let Some(item) = p.items.get(idx) else { break };
            let sel = i64::from(p.selected) == idx as i64;
            let (word, kind, extra) = if sel { (Style::PmenuSel, Style::PmenuKindSel, Style::PmenuExtraSel) } else { (Style::Pmenu, Style::PmenuKind, Style::PmenuExtra) };
            let mut row = Cells::default();
            if col_off == 1 {
                row.put(" ", word);
            }
            let parts: [(Option<&str>, Style); 3] = [(Some(item.text.as_str()), word), (item.kind.as_deref(), kind), (item.extra.as_deref(), extra)];
            let (base, kind_w, extra_w) = (p.base_width.max(0) as usize, p.kind_width.max(0) as usize, p.extra_width.max(0) as usize);
            let _ = extra_w;
            let (mut totwidth, mut need_trunc, mut orig) = (0usize, false, word);
            for (j, (text, style)) in parts.iter().enumerate() {
                orig = *style;
                let next_isempty = j + 1 >= 3 || parts[j + 1].0.is_none();
                if let Some(text) = text {
                    let mut segs = text.split('\t').peekable();
                    while let Some(seg) = segs.next() {
                        // The text up to a char that does not fit after `totwidth` (only the first part has no room problem).
                        let mut take = String::new();
                        let mut cut = false;
                        for c in seg.chars() {
                            if totwidth + char_cells(c) > width {
                                cut = true;
                                break;
                            }
                            take.push(c);
                        }
                        let st: String = take.chars().map(|c| graphemes::transchar(c).unwrap_or_else(|| c.to_string())).collect();
                        let cells = str_width(&st);
                        let pad = if next_isempty { 0 } else { 2 };
                        if (width as i64 - totwidth as i64) < (cells + pad) as i64 {
                            need_trunc = true;
                        }
                        // The leader is looked for in the whole text; what is cut off the end is not drawn.
                        let marks = if j == 0 && matching { Some(match_styles(&st, sel, leader)) } else { None };
                        let avail = if need_trunc { width.saturating_sub(totwidth) } else { usize::MAX };
                        let mut shown = 0;
                        for (n, c) in st.chars().enumerate() {
                            let gw = char_cells(c);
                            if shown + gw > avail {
                                break;
                            }
                            shown += gw;
                            row.put(&c.to_string(), marks.as_ref().map_or(*style, |m| m[n]));
                        }
                        if cut || segs.peek().is_none() {
                            break;
                        }
                        // A Tab is two spaces.
                        row.put("  ", *style);
                        totwidth += 2;
                    }
                }
                let n = if j > 0 { kind_w + 1 } else { 1 };
                if j == 2 || (next_isempty && (j == 1 || (j == 0 && parts[2].0.is_none()))) || base + n >= width {
                    break;
                }
                row.fill_to(col_off + base + n, orig);
                totwidth = base + n;
            }
            row.fill_to(col_off + width, orig);
            row.clip(col_off + width);
            if need_trunc {
                row.truncate_mark(if sel { Style::PmenuSelRaw } else { Style::Pmenu });
            }
            if p.scrollbar != 0 {
                let thumb = (i as i64) >= thumb_pos && (i as i64) < thumb_pos + thumb_height;
                row.put(" ", if thumb { Style::PmenuThumb } else { Style::PmenuSbar });
            }
            out.push((p.row.max(0) as usize + i, (p.col.max(0) as usize).saturating_sub(col_off), row.spans()));
        }
        out
    }
}

fn char_cells(c: char) -> usize {
    use unicode_width::UnicodeWidthChar;
    c.width().unwrap_or(1)
}

/// `pum_compute_text_attrs`: the style of each char of `text`, the first case-insensitive occurrence of `leader` over `PmenuMatch`.
/// `matched_len` counts down per char from the length of the leader in bytes, as in Neovim.
fn match_styles(text: &str, sel: bool, leader: &str) -> Vec<Style> {
    let (plain, hit) = if sel { (Style::PmenuSel, Style::PmenuMatchSel) } else { (Style::Pmenu, Style::PmenuMatch) };
    let chars: Vec<char> = text.chars().collect();
    let lead: Vec<char> = leader.chars().collect();
    let mut matched: i64 = -1;
    let mut out = Vec::with_capacity(chars.len());
    for i in 0..chars.len() {
        if matched < 0 && chars.len() - i >= lead.len() && lead.iter().zip(&chars[i..]).all(|(a, b)| a.to_lowercase().eq(b.to_lowercase())) {
            matched = leader.len() as i64;
        }
        out.push(if matched > 0 {
            matched -= 1;
            hit
        } else {
            plain
        });
    }
    out
}

/// The cells of one row of the menu, left to right: a char and the style it is drawn with.
#[derive(Default)]
struct Cells(Vec<(String, Style)>);

impl Cells {
    fn width(&self) -> usize {
        self.0.iter().map(|(s, _)| str_width(s)).sum()
    }

    fn put(&mut self, text: &str, style: Style) {
        for g in graphemes::iter(text) {
            self.0.push((g.to_string(), style));
        }
    }

    /// `grid_line_fill`: blanks up to column `to`.
    fn fill_to(&mut self, to: usize, style: Style) {
        for _ in self.width()..to {
            self.0.push((" ".into(), style));
        }
    }

    /// Cells past column `end` are not part of the row (a Tab is drawn two spaces wide at the end of a text that is cut).
    fn clip(&mut self, end: usize) {
        let mut w = 0;
        let mut keep = 0;
        for (i, (s, st)) in self.0.iter().enumerate() {
            let cw = str_width(s);
            if w + cw > end {
                // A wide char that does not fit is a blank.
                if w < end {
                    self.0[i] = (" ".into(), *st);
                    keep = i + 1;
                }
                break;
            }
            w += cw;
            keep = i + 1;
        }
        self.0.truncate(keep);
    }

    /// The `>` of 'fillchars' `trunc` in the last cell; a wide char cut by it becomes a blank.
    fn truncate_mark(&mut self, style: Style) {
        if let Some((s, st)) = self.0.pop()
            && str_width(&s) == 2
        {
            self.0.push((" ".into(), st));
        }
        self.0.push((">".into(), style));
    }

    fn spans(self) -> Vec<Span> {
        let mut out: Vec<Span> = Vec::new();
        for (s, style) in self.0 {
            match out.last_mut() {
                Some(l) if l.style == style => l.text.push_str(&s),
                _ => out.push(Span { style, text: s }),
            }
        }
        out
    }
}
