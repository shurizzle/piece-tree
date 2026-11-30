//! The mouse (`mouse`, `mousescroll`): clicks and drags in windows, on status rows and bars between
//! windows, the wheel, double and triple clicks, and the completion menu.

use std::time::{Duration, Instant};

use crossterm::event::{MouseButton, MouseEvent, MouseEventKind};

use super::{
    Editor, Mode, Pos, VKind, graphemes,
    objects::Obj,

    windows::Rect,
};

/// Clicks this close in time, on one cell, count as a double (triple) click.
const MULTI_CLICK: Duration = Duration::from_millis(500);

/// What a pressed button is doing while it moves.
#[derive(Clone, Copy, Debug)]
pub(super) enum Drag {
    /// Selecting in a window: its text area and where the press was.
    Select { id: usize, rect: Rect, anchor: Pos },
    /// Moving the status row of a window (its height), or the bar to the right of it (its width).
    Height(usize),
    Width(usize),
}

/// Whether `flags` (`mouse`) let the mouse work in the mode `mode` stands for (`a` is all).
pub(super) fn allows(flags: &str, mode: char) -> bool {
    flags.contains('a') || flags.contains(mode)
}

/// `mousescroll`: `ver:N,hor:N`, either alone.
pub(super) fn parse_scroll(s: &str) -> Option<(usize, usize)> {
    let (mut ver, mut hor) = (3, 6);
    for item in s.split(',') {
        let (k, n) = item.split_once(':')?;
        let n: usize = n.parse().ok()?;
        match k {
            "ver" => ver = n,
            "hor" => hor = n,
            _ => return None,
        }
    }
    Some((ver, hor))
}

/// The cluster of `seg` (laid out from virtual column `vcol0`) drawn at virtual column `cell` (past the end of it: the
/// cluster count).
fn col_at_cell(seg: &str, vcol0: usize, cell: usize, tabs: graphemes::Tabs, w: graphemes::Wrap) -> usize {
    graphemes::col_at_vcol(seg, vcol0, tabs, w, cell)
}

impl Editor {
    pub fn mouse_enabled(&self) -> bool {
        !self.buf.opts.mouse.is_empty()
    }

    fn mouse_allows(&self, mode: char) -> bool {
        allows(&self.buf.opts.mouse, mode)
    }

    /// Text rows of a window of area `r` (without its status row).
    fn text_rows(&self, r: Rect, windows: usize) -> usize {
        let _ = windows;
        r.h.saturating_sub(1).max(1)
    }

    /// The line and cluster at `x` cells from the left of the current window and `row` rows from
    /// its top.
    fn pos_at(&self, x: usize, row: usize) -> Pos {
        let gutter = self.gutter();
        let cell = x.saturating_sub(gutter);
        let tabs = self.buf.opts.tabs();
        let (line, k) = self.step_rows(self.win.top, self.skip_rows(), true, row);
        if self.win.opts.wrap {
            let col = self.with_rows(line, |text, rows| {
                let (start, seg) = rows.row(text, k);
                let w = self.wrap_w();
                start + col_at_cell(seg, rows.row_vcol(k), w.row_start(k) + cell, tabs, w)
            });
            (line, col)
        } else {
            let text = self.buf.doc.text().line(line);
            (line, col_at_cell(&text, 0, cell + self.win.left, tabs, graphemes::Wrap::NONE))
        }
    }

    /// A mouse event; `now` is when it came (for double clicks).
    pub fn mouse(&mut self, ev: MouseEvent, now: Instant) {
        if self.msgs.hint {
            self.msgs.clear();
        }
        let (x, y) = (usize::from(ev.column), usize::from(ev.row));
        match ev.kind {
            MouseEventKind::Down(MouseButton::Left) => self.mouse_down(x, y, now),
            MouseEventKind::Drag(MouseButton::Left) => self.mouse_drag(x, y),
            MouseEventKind::Up(MouseButton::Left) => self.drag = None,
            MouseEventKind::ScrollUp | MouseEventKind::ScrollDown | MouseEventKind::ScrollLeft | MouseEventKind::ScrollRight => self.mouse_scroll(ev.kind, ev.modifiers.intersects(crossterm::event::KeyModifiers::SHIFT | crossterm::event::KeyModifiers::CONTROL), x, y),
            _ => {}
        }
    }

    /// What is under the cell: a window's text, its status row, or the bar after it.
    fn locate(&self, x: usize, y: usize) -> Option<(usize, Rect, Part)> {
        let rects = self.win_rects();
        let n = rects.len();
        for &(id, r) in &rects {
            let status = self.below_of(id) == 1 && self.buf.opts.laststatus != 3;
            let text = self.text_rows(r, n);
            if (r.x..r.x + r.w).contains(&x) {
                if (r.y..r.y + text).contains(&y) {
                    return Some((id, r, Part::Text));
                }
                if status && y == r.y + r.h - 1 {
                    return Some((id, r, Part::Status));
                }
            }
            if x == r.x + r.w && (r.y..r.y + r.h).contains(&y) && rects.iter().any(|(_, o)| o.x > r.x + r.w - 1 && o.x == x + 1) {
                return Some((id, r, Part::Bar));
            }
        }
        None
    }

    fn mouse_down(&mut self, x: usize, y: usize, now: Instant) {
        // A message waiting for a key (hit-enter, the pager): a click answers it.
        if self.msgs.hit_enter {
            if self.mouse_allows('r') {
                self.msgs.clear();
            }
            return;
        }
        match self.mode {
            Mode::Command(_) if self.mouse_allows('c') => return self.mouse_menu_or_line(x, y),
            Mode::Normal | Mode::Visual(_) | Mode::Insert => {}
            _ => return,
        }
        let flag = match self.mode {
            Mode::Insert => 'i',
            Mode::Visual(_) => 'v',
            _ => 'n',
        };
        if !self.mouse_allows(flag) {
            return;
        }
        match self.locate(x, y) {
            Some((id, r, Part::Text)) => self.click_text(id, r, x, y, now),
            // A click on a `%@func@` region of the status line runs the function; anywhere else it grabs the line to move it.
            Some((id, r, Part::Status)) => {
                let def = if id == self.win.id { self.win.stl_click_defs.get(x - r.x).cloned() } else { self.with_window(id, |e| e.win.stl_click_defs.get(x - r.x).cloned()) };
                match def.filter(|d| d.kind == 3) {
                    Some(d) => self.call_click_def_func(&d, 1),
                    None => self.drag = Some(Drag::Height(id)),
                }
            }
            Some((id, _, Part::Bar)) => self.drag = Some(Drag::Width(id)),
            None => {}
        }
    }

    /// A click in the 'statuscolumn' of the current window at column `cx` and row `cy` (`do_mouse` with `MOUSE_STATUSCOL`): the click function
    /// of the cell is called, after the cursor went to the line; a `%C` item with a fold in it opens or closes it. True when the click was
    /// dealt with.
    fn click_statuscol(&mut self, r: Rect, cx: usize, cy: usize, count: usize, same_win: bool, off: usize) -> bool {
        let (line, _) = self.pos_at(self.gutter(), cy);
        let fdc = self.fdc_count().min(r.w.saturating_sub(1));
        // The fold column items: the cells of the click that are in one, and what is there.
        let fold_cell = self.stc_out(line as i64 + 1, 0, off, fdc).and_then(|(out, stcp)| {
            let rec = out.hl.iter().find(|h| h.item == b'C')?;
            let start = super::stl::cells_of_pub(&out.text.as_bytes()[..rec.start.min(out.text.len())]);
            let i = cx.checked_sub(start).filter(|&i| i < fdc)?;
            stcp.fold_cells.chars().nth(i)
        });
        let func = self.win.stc_click_defs.get(cx).filter(|d| d.kind == 3).cloned();
        if let Some(mark) = fold_cell.filter(|&c| c != ' ') {
            let saved = (self.win.line, self.win.col);
            self.win.line = line;
            if mark == self.fillchar_pub("foldclose", '+') {
                self.open_fold(line as i64 + 1, 1);
            } else {
                self.close_fold(line as i64 + 1, 1);
            }
            if same_win {
                (self.win.line, self.win.col) = saved;
            }
            self.fold_adjust_cursor();
        } else {
            // `jump_to_mouse` put the cursor on the line.
            (self.win.line, self.win.want_set) = (line, true);
            self.win.col = 0;
            self.clamp_normal();
        }
        if let Some(d) = func {
            self.call_click_def_func(&d, count);
        }
        true
    }

    /// `call_click_def_func`: the function of a `%@func@` region gets the number of the region, the click count, the button and the
    /// modifiers.
    fn call_click_def_func(&mut self, d: &super::stl::ClickDef, count: usize) {
        use super::script::Value;
        let args = vec![Value::Int(i64::from(d.tabnr)), Value::Int(count as i64), Value::Str("l".into()), Value::Str("    ".into())];
        if let Some(name) = &d.func
            && let Err(m) = self.call_named(name, args, None)
        {
            self.error(m);
        }
    }

    fn click_text(&mut self, id: usize, r: Rect, x: usize, y: usize, now: Instant) {
        let count = match self.click {
            Some((t, cx, cy, n)) if (cx, cy) == (x, y) && now.duration_since(t) < MULTI_CLICK => n % 3 + 1,
            _ => 1,
        };
        self.click = Some((now, x, y, count));
        if matches!(self.mode, Mode::Visual(_)) {
            self.mode = Mode::Normal;
        }
        let same_win = id == self.win.id;
        if id != self.win.id {
            self.win_enter(id);
            self.enforce_win_size();
        }
        // A click in the 'statuscolumn': a click function runs, a fold column item opens or closes the fold.
        if !self.win.opts.fold.statuscolumn.is_empty() {
            let off = self.lead_cols() + self.num_cols(self.line_count(), self.win.rows);
            if x - r.x < off && self.click_statuscol(r, x - r.x, y - r.y, count, same_win, off) {
                return;
            }
        }
        // A click in the fold column: `+` opens the fold, any other mark closes it, a blank is a plain click (`MOUSE_FOLD_OPEN`/`_CLOSE`).
        let fdc = self.fdc_count().min(r.w.saturating_sub(1));
        if self.win.opts.fold.statuscolumn.is_empty() && x - r.x < fdc {
            let (line, _) = self.pos_at(self.gutter(), y - r.y);
            let mark = self.fold_column_text(line as i64 + 1, fdc).chars().nth(x - r.x);
            if let Some(mark) = mark.filter(|&c| c != ' ') {
                let saved = (self.win.line, self.win.col);
                self.win.line = line;
                if mark == '+' {
                    self.open_fold(line as i64 + 1, 1);
                } else {
                    self.close_fold(line as i64 + 1, 1);
                }
                // The cursor stays where it was when the window is the same.
                if same_win {
                    (self.win.line, self.win.col) = saved;
                }
                self.fold_adjust_cursor();
                return;
            }
        }
        let (line, col) = self.pos_at(x - r.x, y - r.y);
        (self.win.line, self.win.col, self.win.want_set) = (line, col, true);
        if self.mode == Mode::Insert {
            self.win.col = col.min(self.line_chars(line));
        } else {
            self.clamp_normal();
        }
        let pos = (self.win.line, self.win.col);
        match count {
            2 if self.mode != Mode::Insert => {
                if let Some(Obj::Chars(range)) = self.text_object(false, 'w', 1) {
                    self.anchor = self.pos_of(range.start);
                    (self.win.line, self.win.col) = self.pos_of(range.end.saturating_sub(1).max(range.start));
                    self.win.want_set = true;
                    self.mode = Mode::Visual(VKind::Char);
                }
            }
            3 if self.mode != Mode::Insert => {
                self.anchor = (pos.0, 0);
                self.mode = Mode::Visual(VKind::Line);
            }
            _ => {}
        }
        self.drag = Some(Drag::Select { id, rect: r, anchor: if count == 1 { pos } else { self.anchor } });
    }

    fn mouse_drag(&mut self, x: usize, y: usize) {
        match self.drag {
            Some(Drag::Select { id, rect, anchor }) if self.win.id == id => {
                let text = self.text_rows(rect, self.window_ids().len());
                let (cx, cy) = (x.clamp(rect.x, rect.x + rect.w - 1), y.clamp(rect.y, rect.y + text - 1));
                let (mut line, col) = self.pos_at(cx - rect.x, cy - rect.y);
                // Past the top or bottom edge the selection goes on a line.
                if y < rect.y {
                    line = line.saturating_sub(1);
                } else if y >= rect.y + text {
                    line = (line + 1).min(self.line_count() - 1);
                }
                let col = col.min(self.line_chars(line));
                if self.mode == Mode::Normal && (line, col) != anchor && self.mouse_allows('n') {
                    (self.anchor, self.mode) = (anchor, Mode::Visual(VKind::Char));
                }
                if matches!(self.mode, Mode::Visual(_)) {
                    (self.win.line, self.win.col, self.win.want_set) = (line, col, true);
                }
            }
            Some(Drag::Height(id)) => {
                if let Some(&(_, r)) = self.win_rects().iter().find(|(i, _)| *i == id) {
                    self.resize_win(id, false, (y + 1).saturating_sub(r.y));
                }
            }
            Some(Drag::Width(id)) => {
                if let Some(&(_, r)) = self.win_rects().iter().find(|(i, _)| *i == id) {
                    self.resize_win(id, true, x.saturating_sub(r.x));
                }
            }
            _ => {}
        }
    }

    /// Resizes window `id` to `target` rows (`width` false) or columns.
    fn resize_win(&mut self, id: usize, width: bool, target: usize) {
        let status = usize::from(!width && true);
        self.win_set_size(id, width, target.saturating_sub(status));
    }

    fn mouse_scroll(&mut self, kind: MouseEventKind, fast: bool, x: usize, y: usize) {
        // The wheel over the completion menu moves its selection.
        if self.wild.as_ref().is_some_and(|w| w.menu) {
            if self.mouse_allows('c') && self.menu_hit.iter().any(|h| h.0 == y && (h.1..h.2).contains(&x)) {
                self.wild_cycle(kind == MouseEventKind::ScrollUp);
                self.wild_apply();
            }
            return;
        }
        let flag = match self.mode {
            Mode::Insert => 'i',
            Mode::Visual(_) => 'v',
            Mode::Normal => 'n',
            _ => return,
        };
        if !self.mouse_allows(flag) {
            return;
        }
        let Some((id, _, _)) = self.locate(x, y) else { return };
        self.wheel_at(id, kind, fast);
    }

    /// A click in command-line mode: on a menu item it completes with it, in the line it puts the cursor there.
    fn mouse_menu_or_line(&mut self, x: usize, y: usize) {
        if self.wild.as_ref().is_some_and(|w| w.menu)
            && let Some(&(_, _, _, idx)) = self.menu_hit.iter().find(|h| h.0 == y && (h.1..h.2).contains(&x))
        {
            if let Some(w) = &mut self.wild {
                w.sel = Some(idx);
            }
            self.wild_apply();
            self.wild = None;
            return;
        }
        // The cursor goes where it was clicked, in the line (its first row when it wraps).
        if y >= self.screen.h {
            self.wild = None;
            let line = self.line_buf().clone();
            let (mut at, mut cell) = (0, 1);
            for g in graphemes::iter(&line) {
                let w = graphemes::width(g, 1);
                if cell + w > x {
                    break;
                }
                cell += w;
                at += g.len();
            }
            self.line_pos = at;
        }
    }
}

/// The part of a window a cell belongs to.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Part {
    Text,
    Status,
    Bar,
}
