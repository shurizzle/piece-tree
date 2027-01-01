//! The mouse (`mouse`, `mousescroll`): clicks and drags in windows, on status rows and bars between
//! windows, the wheel, double and triple clicks, and the completion menu.

use std::time::{Duration, Instant};

use crate::keys::{MouseButton, MouseEvent, MouseEventKind};

use super::script::value::Value;

use super::parse::{Parse, parse};
use super::{Editor, Mode, Pos, VKind, graphemes, windows::Rect};

/// The state of `check_multiclick` (`orig_num_clicks`, `orig_mouse_code`, `orig_mouse_row`/`_col`, `orig_mouse_time`).
#[derive(Default)]
pub(super) struct MultiClick {
    clicks: u8,
    code: Option<crate::keys::KeyCode>,
    cell: (u16, u16),
    time: Option<Instant>,
}

/// What a pressed button is doing while it moves.
#[derive(Clone, Copy, Debug)]
pub(super) enum Drag {
    /// Selecting in a window: its text area and where the press was.
    Select {
        id: usize,
        rect: Rect,
        anchor: Pos,
        clicks: usize,
        orig: Pos,
        cell: (usize, usize),
    },
    /// Moving the status row of a window (its height), or the bar to the right of it (its width).
    Height(usize),
    Width(usize),
    /// `X1Mouse`/`X2Mouse` held down in a window: its drags and release move the cursor there (`MOUSE_FOCUS`).
    Jump {
        id: usize,
        rect: Rect,
    },
}

/// `nvim_input_mouse({button}, {action}, {modifier}, {grid}, {row}, {col})`: the pointer is at the cell now (`getmousepos()`),
/// the event itself waits in the typeahead for the editor to read input (`input_enqueue_mouse`).
pub(in crate::editor) fn f_nvim_input_mouse(e: &mut Editor, a: &[Value]) -> Value {
    use crate::keys::KeyModifiers;
    let err = |e: &mut Editor, m: &str| -> Value {
        e.error(format!("E5555: API call: {m}"));
        Value::None
    };
    let text = |v: &Value| match v {
        Value::Str(s) => Some(s.to_string()),
        _ => None,
    };
    let (Some(button), Some(action)) = (text(&a[0]), text(&a[1])) else {
        return err(
            e,
            "Wrong type for argument 1 or 2 when calling nvim_input_mouse, expecting String",
        );
    };
    let modifier = text(&a[2]).unwrap_or_default();
    let (Value::Int(row), Value::Int(col)) = (&a[4], &a[5]) else {
        return err(
            e,
            "Wrong type for argument 5 or 6 when calling nvim_input_mouse, expecting Integer",
        );
    };
    let mut mods = KeyModifiers::NONE;
    for c in modifier.chars() {
        match c {
            'c' | 'C' => mods |= KeyModifiers::CONTROL,
            's' | 'S' => mods |= KeyModifiers::SHIFT,
            'a' | 'A' => mods |= KeyModifiers::ALT,
            '-' => {}
            _ => return err(e, "invalid modifier"),
        }
    }
    // shortcut: `grid` is ignored (the screen is grid 1 and rim has no `ui-multigrid`), upgrade with a multigrid UI.
    // `X1Mouse`, `X2Mouse` have no event kind: their key, with its clicks (`check_multiclick`), goes to the typeahead.
    let x = match button.as_str() {
        "x1" => Some(9),
        "x2" => Some(12),
        _ => None,
    };
    if let Some(x) = x {
        let Some(off) = ["press", "drag", "release"]
            .iter()
            .position(|&a| a == action)
        else {
            return err(e, "invalid button or action");
        };
        let (Ok(c), Ok(r)) = (u16::try_from(*col), u16::try_from(*row)) else {
            return Value::None;
        };
        e.mouse_cell = (usize::from(c), usize::from(r));
        let code = crate::keys::KeyCode::Function(super::getchar::MOUSE_KEY + x + off as u8);
        let Some(n) = e.multiclick(code, (c, r), Instant::now()) else {
            return Value::None;
        };
        let code = crate::keys::KeyCode::Function(
            super::getchar::MOUSE_KEY + x + off as u8 + 16 * (n - 1),
        );
        e.pending_input
            .push_back(crate::input::InEvent::Key(crate::keys::KeyEvent::new(
                code, mods,
            )));
        return Value::None;
    }
    let kind = match (button.as_str(), action.as_str()) {
        ("left", "press") => Some(MouseEventKind::Down(MouseButton::Left)),
        ("left", "drag") => Some(MouseEventKind::Drag(MouseButton::Left)),
        ("left", "release") => Some(MouseEventKind::Up(MouseButton::Left)),
        ("middle", "press") => Some(MouseEventKind::Down(MouseButton::Middle)),
        ("middle", "drag") => Some(MouseEventKind::Drag(MouseButton::Middle)),
        ("middle", "release") => Some(MouseEventKind::Up(MouseButton::Middle)),
        ("right", "press") => Some(MouseEventKind::Down(MouseButton::Right)),
        ("right", "drag") => Some(MouseEventKind::Drag(MouseButton::Right)),
        ("right", "release") => Some(MouseEventKind::Up(MouseButton::Right)),
        ("wheel", "up") => Some(MouseEventKind::ScrollUp),
        ("wheel", "down") => Some(MouseEventKind::ScrollDown),
        ("wheel", "left") => Some(MouseEventKind::ScrollLeft),
        ("wheel", "right") => Some(MouseEventKind::ScrollRight),
        ("move", _) => Some(MouseEventKind::Moved),
        _ => None,
    };
    let Some(kind) = kind else {
        return err(e, "invalid button or action");
    };
    let (x, y) = (
        usize::try_from(*col)
            .unwrap_or(usize::MAX)
            .min(u16::MAX as usize),
        usize::try_from(*row)
            .unwrap_or(usize::MAX)
            .min(u16::MAX as usize),
    );
    e.mouse_cell = (x, y);
    if x != usize::MAX && y != usize::MAX {
        e.pending_input
            .push_back(crate::input::InEvent::Mouse(MouseEvent {
                kind,
                column: x as u16,
                row: y as u16,
                modifiers: mods,
            }));
    }
    Value::None
}

/// Whether `flags` (`mouse`) let the mouse work in the mode `mode` stands for (`a` is all).
pub(super) fn allows(flags: &str, mode: char) -> bool {
    flags.contains('a') || flags.contains(mode)
}

/// `mousescroll`: `ver:N,hor:N`, either alone.
pub(super) fn parse_scroll(s: &str) -> Option<(usize, usize)> {
    // `did_set_mousescroll`: the last of each direction, a missing one is its default.
    let n = |k: &str, d: usize| super::options::opt_key_num(s, k).map_or(d, |n| n as usize);
    Some((n("ver", 3), n("hor", 6)))
}

/// The cluster of `seg` (laid out from virtual column `vcol0`) drawn at virtual column `cell` (past the end of it: the
/// cluster count).
fn col_at_cell(
    seg: &str,
    vcol0: usize,
    cell: usize,
    tabs: graphemes::Tabs,
    w: graphemes::Wrap,
) -> usize {
    graphemes::col_at_vcol(seg, vcol0, tabs, w, cell)
}

impl Editor {
    /// `vim_strchr(p_slm, 'm')` for `may_start_select('o')`: 'selectmode' has `mouse`.
    fn mouse_select(&self) -> bool {
        self.buf.opts.selectmode.split(',').any(|m| m == "mouse")
    }
}

impl Editor {
    pub fn mouse_enabled(&self) -> bool {
        !self.buf.opts.mouse.is_empty()
    }

    pub(super) fn mouse_allows(&self, mode: char) -> bool {
        allows(&self.buf.opts.mouse, mode)
    }

    /// Text rows of window `id` of area `r` (without its winbar and status row).
    fn text_rows(&self, id: usize, r: Rect) -> usize {
        r.h.saturating_sub(1 + self.above_of(id) as usize).max(1)
    }

    /// The line and cluster at `x` cells from the left of the current window and `row` rows from
    /// its top.
    pub(super) fn pos_at(&self, x: usize, row: usize) -> Pos {
        let gutter = self.gutter();
        let x = self.rl_x(x);
        let cell = x.saturating_sub(gutter);
        let (line, k, below) = self.comp_row(row);
        // A filler row above the line (`mouse_comp_pos` makes the row negative): the cells before the line, so the column of the first row less what the rows before it hold.
        let (k, cell, left) = if k < 0 {
            (
                0,
                (cell as isize
                    + k * self.win.text_w as isize
                    + if self.win.opts.wrap {
                        0
                    } else {
                        self.win.left as isize
                    })
                .max(0) as usize,
                0,
            )
        } else {
            (k as usize, cell, self.win.left)
        };
        // Hidden text moves the cells: the click goes to the char that is drawn in the cell.
        // (A click below the last line is not on a drawn row: its cells have no vcol, and the column is the one of the cell.)
        let on_text = !below;
        if on_text
            && let Some(col) =
                self.conceal_click(line, if self.win.opts.wrap { k } else { 0 }, cell)
        {
            return (line, col);
        }
        // (A click below the last line is on its first row: `mouse_comp_pos` does not add the rows past the end to the column.)
        let k = if on_text { k } else { 0 };
        let inl = self.inline_of(line);
        let tabs = graphemes::Tabs {
            inl: &inl,
            ..self.buf.opts.tabs()
        };
        if self.win.opts.wrap {
            let col = self.with_rows(line, |text, rows| {
                // A row of a line whose layout is cached is laid out only as far as it was asked for.
                rows.ensure(text, k);
                let (start, _) = rows.row(text, k);
                let w = self.wrap_w();
                start
                    + graphemes::col_at_vcol_from(
                        text,
                        rows.row_byte(k),
                        rows.row_vcol(k),
                        tabs,
                        w,
                        w.row_start(k) + cell,
                    )
            });
            (line, col)
        } else {
            let text = self.buf.doc.text().line(line);
            // Below the last line `mouse_comp_pos` takes the number column off after adding `w_leftcol`, with no lower bound before: a press in it is left of the cell.
            let vcell = if below {
                (x as isize - gutter as isize + left as isize).max(0) as usize
            } else {
                cell + left
            };
            (
                line,
                col_at_cell(&text, 0, vcell, tabs, graphemes::Wrap::NONE),
            )
        }
    }

    /// A mouse event; `now` is when it came (for double clicks).
    /// The keys of `nvim_input()` and the events of `nvim_input_mouse()` nothing has read: the next time the editor reads input.
    pub fn pop_pending_input(&mut self) -> Option<crate::input::InEvent> {
        self.pending_input.pop_front()
    }

    /// `input_enqueue`: keys from the terminal or `nvim_input()` set `v:useractive` to the time they came.
    pub fn user_active(&mut self) {
        let t = std::time::SystemTime::now()
            .duration_since(std::time::UNIX_EPOCH)
            .map_or(0, |d| i64::try_from(d.as_nanos()).unwrap_or(i64::MAX));
        self.vim_vars
            .borrow_mut()
            .insert("useractive".into(), Value::Int(t));
    }

    /// A mouse event read as a key (`getchar()`, `input()`): its place becomes `mouse_row`/`mouse_col` and its clicks are counted
    /// (`check_multiclick`); `None` for a drag on the cell of the event before. A peek changes nothing.
    pub fn mouse_input_key(&mut self, ev: MouseEvent, peek: bool) -> Option<crate::keys::KeyEvent> {
        if peek {
            return Some(mouse_key(ev, 1));
        }
        let clicks = self.check_multiclick(ev, Instant::now())?;
        self.mouse_cell = (usize::from(ev.column), usize::from(ev.row));
        Some(mouse_key(ev, clicks))
    }

    /// `getchar_common`: `v:mouse_win`, `v:mouse_winid`, `v:mouse_lnum` and `v:mouse_col` are 0, or for a mouse key the window at
    /// the last place of the mouse, the line and the virtual column there (`mouse_find_win_inner`, `mouse_comp_pos`).
    pub(super) fn set_mouse_vars(&mut self, key: Option<crate::keys::KeyEvent>) {
        let mut vars = (0, 0, 0, 0);
        if key.is_some_and(is_mouse_key)
            && let Some((id, row, col)) = self.mouse_find_win_inner()
        {
            let (lnum, vcol) = self.with_window(id, |e| {
                let row = row.max(0) as usize;
                (e.pos_at(col, row).0, e.mouse_vcol_rel(col, row))
            });
            let nr = self
                .win_list()
                .iter()
                .position(|&w| w == id)
                .map_or(0, |n| n + 1);
            vars = (nr as i64, id as i64, lnum as i64 + 1, vcol as i64 + 1);
        }
        self.set_vim_var_nr("mouse_win", vars.0);
        self.set_vim_var_nr("mouse_winid", vars.1);
        self.set_vim_var_nr("mouse_lnum", vars.2);
        self.set_vim_var_nr("mouse_col", vars.3);
    }

    /// `mouse_find_win_inner` at the last place of the mouse: the window, the row relative to its text and the column relative to
    /// its left edge. Below the windows (the command line) it is the window at the bottom of that column: the frames give the
    /// rows left to their last child.
    fn mouse_find_win_inner(&self) -> Option<(usize, isize, usize)> {
        let (x, y) = self.mouse_place();
        if let Some((id, _, row, col)) = self.float_at(x, y) {
            return Some((id, row, col.max(0) as usize));
        }
        let (id, r) = match self.locate(x, y) {
            Some((id, r, _)) => (id, r),
            None => self
                .win_rects()
                .into_iter()
                .filter(|(_, r)| (r.x..=r.x + r.w).contains(&x) && y >= r.y + r.h)
                .max_by_key(|(_, r)| r.y)?,
        };
        let row = y as isize - (r.y + self.above_of(id).max(0) as usize) as isize;
        Some((id, row, x.saturating_sub(r.x)))
    }

    /// As in Neovim the event is a key that goes through the typeahead and the mappings; the place stays with the editor
    /// (`mouse_row`, `mouse_col`) for the command the key reaches (`mouse_key_exec`). False when it asks to quit.
    pub fn mouse(&mut self, ev: MouseEvent, now: Instant) -> bool {
        let Some(clicks) = self.check_multiclick(ev, now) else {
            return true;
        };
        let key = mouse_key(ev, clicks);
        self.mouse_in = Some((ev, key));
        self.key(key)
    }

    /// `check_multiclick` of `os/input.c`: the clicks of the key (1 to 4; a press of the same key on the same cell within
    /// 'mousetime' counts one more, drags and releases keep the count). `None` drops a drag on the cell of the event before.
    fn check_multiclick(&mut self, ev: MouseEvent, now: Instant) -> Option<u8> {
        if is_scroll(ev.kind) {
            return Some(1);
        }
        self.multiclick(mouse_key(ev, 1).code, (ev.column, ev.row), now)
    }

    /// `check_multiclick` of the code of a one-click mouse key that is no wheel key (X1 and X2 included).
    fn multiclick(
        &mut self,
        code: crate::keys::KeyCode,
        cell: (u16, u16),
        now: Instant,
    ) -> Option<u8> {
        let i = match code {
            crate::keys::KeyCode::Function(n) => (n - super::getchar::MOUSE_KEY) % 16,
            _ => return Some(1),
        };
        let (click, drag) = (i < 15 && i % 3 == 0, i < 15 && i % 3 == 1);
        let mousetime = self.mousetime();
        let c = &mut self.click;
        let no_move = c.cell == cell;
        match () {
            () if drag && no_move => return None,
            () if click => {
                let within = c.time.is_some_and(|t| now.duration_since(t) < mousetime);
                c.clicks = if c.code == Some(code) && no_move && within && c.clicks != 4 {
                    c.clicks + 1
                } else {
                    1
                };
                (c.code, c.time) = (Some(code), Some(now));
            }
            // The pointer moved: the next press starts a new count.
            _ if !no_move => c.code = Some(code),
            _ => {}
        }
        c.cell = cell;
        Some(if i == 15 { 1 } else { c.clicks.max(1) })
    }

    /// A mouse key that reached a command: the event it came from, or, when a mapping gave another mouse key, one of that key at
    /// the place of the event. False when the key is no mouse key (or a wheel key given with no event: `wheel_key`).
    pub(super) fn mouse_key_exec(&mut self, key: crate::keys::KeyEvent) -> bool {
        let Some((kind, modifiers, clicks)) = mouse_kind(key) else {
            return false;
        };
        // `normal_get_additional_char`: the char a command waits for (`f`, `r`, `m`, `'`, `q`, `@`, `z`, `CTRL-W`...) is the
        // mouse key, which none of them takes: `clearopbeep`. An operator takes it as a motion, a count or register as a command.
        // `ins_ctrl_v`, `ins_digraph`, `ins_reg`: the key Insert mode waits for is the mouse key (`insert_pending_key`).
        if self.insert_pending.is_some() && matches!(self.mode, Mode::Insert) {
            return false;
        }
        // `getcmdline` takes the key itself, whatever 'mouse' says (a terminal reports no mouse in a mode it leaves out: `setmouse`).
        // (The wheel over the completion menu moves its selection: `cmdline_mousescroll`, in `mouse_scroll`.)
        let menu_wheel = kind.is_some_and(is_scroll) && self.wild.as_ref().is_some_and(|w| w.menu);
        if self.cmdline_type().is_some() && self.line_pending.is_none() && !menu_wheel {
            if let Some((ev, _)) = self.mouse_in.take() {
                if !self.mouse_allows('c') {
                    return true;
                }
                let (x, y) = (usize::from(ev.column), usize::from(ev.row));
                self.mouse_cell = (x, y);
                // A click on an item of the completion menu takes it.
                if ev.kind == MouseEventKind::Down(MouseButton::Left)
                    && self.wild.as_ref().is_some_and(|w| w.menu)
                {
                    self.mouse_menu(x, y);
                    return true;
                }
            }
            let (button, press) = match kind {
                Some(MouseEventKind::Down(b)) => (Some(b), 0),
                Some(MouseEventKind::Drag(b)) => (Some(b), 1),
                Some(MouseEventKind::Up(b)) => (Some(b), 2),
                _ => (None, 0),
            };
            let button = button.map(|b| match b {
                MouseButton::Left => 0,
                MouseButton::Middle => 1,
                MouseButton::Right => 2,
            });
            self.cmdline_mouse(button, press);
            return true;
        }
        // `nv_g_cmd`: `g<LeftMouse>` is a click and `CTRL-]`, `g` and any other button is the button with Ctrl.
        let mut modifiers = modifiers;
        let mut ctrl_g = false;
        let mut visual_op = None;
        if matches!(self.mode, Mode::Normal | Mode::Visual(_)) && !self.pending.is_empty() {
            let p = super::parse::strip_counts(&self.npending());
            let rest = match p.strip_prefix('"') {
                Some(r) => r.chars().skip(1).collect::<String>(),
                None => p.clone(),
            };
            if super::parse::op_pending(&self.npending()) {
                // `do_mouse` with `oap` and a multiple click: the Visual area of the click (a word, a block, lines) is what the
                // operator then works on (`do_pending_operator` with `VIsual_active`); a click into another window drops it.
                if clicks > 1
                    && modifiers.is_empty()
                    && kind == Some(MouseEventKind::Down(MouseButton::Left))
                {
                    visual_op = Some((p.clone(), self.win.id));
                    self.pending.clear();
                } else if self.mouse_op(key, kind, clicks) {
                    return true;
                }
            }
            if rest == "g" && kind.is_some_and(|k| !is_scroll(k)) {
                self.pending.clear();
                modifiers |= crate::keys::KeyModifiers::CONTROL;
                ctrl_g = true;
            } else if !self.pending.is_empty()
                && !rest.is_empty()
                && rest != "g"
                && !super::parse::op_pending(&self.npending())
            {
                // `normal_get_additional_char`: the char a command waits for (`f`, `r`, `m`, `'`, `q`, `@`, `z`, `CTRL-W`...) is the
                // mouse key, which none of them takes: `clearopbeep`. An operator takes it as a motion, a count or register as a
                // command.
                self.pending.clear();
                // `nv_gomark` (`getmark` finds no mark) and `do_execreg` (`transchar` of a `K_SPECIAL` key: its `KS_EXTRA`).
                if rest.ends_with(['\'', '`']) {
                    self.error("E78: Unknown mark");
                } else if rest == "@" {
                    self.error("E354: Invalid register name: '~@<fd>'");
                } else {
                    self.win.want_set |= kind.is_some_and(is_scroll);
                    self.beep_flush();
                }
                return true;
            }
        }
        // `X1Mouse`, `X2Mouse`: `jump_to_mouse` and nothing else (`do_mouse`).
        if let Some(press) = x_button(key) {
            if let Some((ev, _)) = self.mouse_in.take() {
                self.mouse_cell = (usize::from(ev.column), usize::from(ev.row));
            }
            self.mouse_x(press);
            return true;
        }
        let Some((ev, got)) = self.mouse_in.take() else {
            // A key given by a command (`feedkeys()`, `:normal`, a second key of a mapping) acts at the last place (`mouse_row`,
            // `mouse_col`), which `do_mouse` leaves as it is.
            let Some(kind) = kind else {
                return true;
            };
            // The wheel is `nv_mousescroll` of `key_exec` (`wheel_key`).
            if is_scroll(kind) {
                return false;
            }
            let (cell, (x, y)) = (self.mouse_cell, self.mouse_place());
            let ev = MouseEvent {
                kind,
                modifiers,
                column: x as u16,
                row: y as u16,
            };
            if !(self.popup.is_some() && self.popup_mouse(ev)) {
                self.mouse_event(ev, clicks);
            }
            self.mouse_cell = cell;
            self.mouse_visual_op(visual_op);
            return true;
        };
        let ev = match kind {
            _ if got == key && !ctrl_g => ev,
            Some(kind) => MouseEvent {
                kind,
                modifiers,
                ..ev
            },
            // `X1Mouse`... do nothing.
            None => return true,
        };
        // An open pop-up menu takes the event (a right button press closes it and goes on to open it again).
        if self.popup.is_some() && self.popup_mouse(ev) {
            return true;
        }
        self.mouse_event(ev, clicks);
        self.mouse_visual_op(visual_op);
        true
    }

    /// The operator a multiple click was the motion of, on the Visual area the click made in the window of the operator.
    fn mouse_visual_op(&mut self, op: Option<(String, usize)>) {
        if let Some((keys, id)) = op
            && id == self.win.id
            && matches!(self.mode, Mode::Visual(_))
        {
            for c in keys.chars() {
                self.key_exec(super::parse::char_key(c));
            }
        }
    }

    /// A press of `X1Mouse` or `X2Mouse` (`press` 0) moves the cursor where the mouse is, into that window; their drags and release
    /// (`press` 1, 2) move it in the window of the press (`MOUSE_FOCUS|MOUSE_DID_MOVE`). No Visual mode starts or ends.
    fn mouse_x(&mut self, press: u8) {
        if !matches!(self.mode, Mode::Normal | Mode::Visual(_) | Mode::Insert) {
            return;
        }
        self.vis_void = true;
        let (x, y) = self.mouse_place();
        let (id, rect) = if press == 0 {
            let Some((id, r, Part::Text)) = self.locate(x, y) else {
                self.drag = None;
                return;
            };
            if id != self.win.id {
                self.win_enter(id);
                self.enforce_win_size();
            }
            let above = self.above_of(id) as usize;
            let rect = Rect {
                y: r.y + above,
                h: self.text_rows(id, r).max(1),
                ..r
            };
            self.drag = Some(Drag::Jump { id, rect });
            (id, rect)
        } else {
            match self.drag {
                Some(Drag::Jump { id, rect }) if id == self.win.id => (id, rect),
                _ => return,
            }
        };
        if press == 2 {
            self.drag = None;
        }
        let _ = id;
        let cy = y.clamp(rect.y, rect.y + rect.h - 1);
        let (line, col) = self.pos_at(x.saturating_sub(rect.x), cy - rect.y);
        (self.win.line, self.win.col, self.win.want_set) = (line, col, true);
        self.mouse_want(x.max(rect.x), cy);
        if self.mode == Mode::Insert {
            self.win.col = col.min(self.line_chars(line));
        } else {
            self.clamp_normal();
        }
    }

    /// A mouse key as the motion of an operator (`d<LeftMouse>`, `do_mouse` with `oap`): a click in the window is an exclusive
    /// charwise motion to the cell (inclusive past the end of the line: `jump_to_mouse`), the middle button is `clearopbeep`, a click
    /// in another window drops the operator and goes on as a plain click. False for the keys that go on as they are.
    fn mouse_op(
        &mut self,
        key: crate::keys::KeyEvent,
        kind: Option<MouseEventKind>,
        clicks: usize,
    ) -> bool {
        let press = match kind {
            Some(MouseEventKind::Down(b)) => Some(b),
            None => x_button(key).filter(|&p| p == 0).map(|_| MouseButton::Left),
            _ => None,
        };
        let Some(button) = press else {
            return false;
        };
        if !key.modifiers.is_empty() || clicks > 1 {
            return false;
        }
        if button == MouseButton::Middle {
            self.pending.clear();
            self.beep_flush();
            return true;
        }
        let (x, y) = self.mouse_place();
        let Some((id, r, Part::Text)) = self.locate(x, y) else {
            return false;
        };
        if id != self.win.id {
            // `clearop`: the click goes to the other window.
            self.pending.clear();
            return false;
        }
        let Parse::Cmd(cmd) = parse(&format!("{}l", self.npending())) else {
            return false;
        };
        let Some(op) = cmd.op else {
            return false;
        };
        self.pending.clear();
        let above = self.above_of(id) as usize;
        let text_y = y as isize - (r.y + above) as isize;
        let (line, col) = self.pos_at_row(x.saturating_sub(r.x), text_y);
        let len = self.line_chars(line);
        let past = col >= len;
        let to = (line, if past { len.saturating_sub(1) } else { col });
        let from = (self.win.line, self.win.col);
        let kind = if past {
            super::Kind::Inclusive
        } else {
            super::Kind::Exclusive
        };
        self.cur_reg = cmd.reg;
        if cmd.force == Some('\x16') {
            self.force_block(op, from, to, cmd.count.unwrap_or(1), !past, false);
            self.end_command();
            return true;
        }
        let kind = Self::forced_kind(cmd.force, kind);
        let (from, to, kind) = if kind == super::Kind::Exclusive {
            self.exclusive_rule(from, to, kind)
        } else {
            (from, to, kind)
        };
        let kind = self.delete_rule(op, from, to, kind);
        self.operate_pending(op, from, to, kind);
        self.end_command();
        true
    }

    /// `clicks`: the count the key carries (`MOD_MASK_2CLICK`...).
    fn mouse_event(&mut self, ev: MouseEvent, clicks: usize) {
        // `kKeyMouse`: a Visual session the mouse touched cannot be replayed by `.`.
        self.vis_void = true;
        if self.msgs.hint {
            self.msgs.clear();
        }
        let (x, y) = (usize::from(ev.column), usize::from(ev.row));
        // `jump_to_mouse` ignores an event at the cell of the one before (`prev_row`, `prev_col`).
        (self.mouse_prev, self.mouse_cell) = (self.mouse_cell, (x, y));
        if self.tabline_mouse(ev, x, y, clicks) {
            return;
        }
        let mods = ev.modifiers;
        let (shift, alt) = (
            mods.contains(crate::keys::KeyModifiers::SHIFT),
            mods.contains(crate::keys::KeyModifiers::ALT),
        );
        // With a pop-up 'mousemodel' a Shift or Alt left button is the right one (`do_mouse`): it extends the area.
        let popup = self.buf.opts.mousemodel != "extend";
        // `do_mouse`: with a modifier, drags, releases, multiple clicks and the middle button are ignored, but for the extend
        // buttons (Shift or Alt left with a pop-up model, Alt right with `extend`).
        {
            use crate::keys::KeyModifiers as M;
            let left = matches!(
                ev.kind,
                MouseEventKind::Down(MouseButton::Left)
                    | MouseEventKind::Drag(MouseButton::Left)
                    | MouseEventKind::Up(MouseButton::Left)
            );
            let right = matches!(
                ev.kind,
                MouseEventKind::Down(MouseButton::Right)
                    | MouseEventKind::Drag(MouseButton::Right)
                    | MouseEventKind::Up(MouseButton::Right)
            );
            if mods.intersects(M::SHIFT | M::CONTROL | M::ALT | M::META)
                && !is_scroll(ev.kind)
                && (!matches!(ev.kind, MouseEventKind::Down(_))
                    || clicks > 1
                    || ev.kind == MouseEventKind::Down(MouseButton::Middle))
                && !((shift || alt) && popup && left)
                && !(alt && !popup && right)
            {
                return;
            }
        }
        match ev.kind {
            MouseEventKind::Down(MouseButton::Left) if popup && (shift || alt) => {
                self.mouse_extend(x, y, true, alt, clicks)
            }
            MouseEventKind::Drag(MouseButton::Left) if popup && (shift || alt) => {
                self.mouse_extend(x, y, false, alt, clicks)
            }
            // Shift-click searches for the word under the pointer (`*`).
            // Ctrl-click jumps to the tag under the pointer (`Ctrl+]`), Ctrl-right-click pops the tag stack (`Ctrl+T`); with Ctrl nothing
            // else works (a drag, a release, another button).
            // shortcut: Ctrl-click is `Ctrl+]` as before 0.13, whose `do_mouse` toggles a cursor there (`mc_toggle`); upgrade when rim
            // has multicursor.
            MouseEventKind::Down(MouseButton::Left)
                if mods.contains(crate::keys::KeyModifiers::CONTROL) =>
            {
                self.mouse_star(x, y, '\x1d')
            }
            MouseEventKind::Down(MouseButton::Right)
                if mods.contains(crate::keys::KeyModifiers::CONTROL) =>
            {
                self.mouse_star(x, y, '\x14')
            }
            _ if mods.contains(crate::keys::KeyModifiers::CONTROL)
                && !matches!(
                    ev.kind,
                    MouseEventKind::ScrollUp
                        | MouseEventKind::ScrollDown
                        | MouseEventKind::ScrollLeft
                        | MouseEventKind::ScrollRight
                ) => {}
            MouseEventKind::Down(MouseButton::Left) if shift => self.mouse_star(x, y, '*'),
            MouseEventKind::Down(MouseButton::Right) if shift => self.mouse_star(x, y, '#'),
            MouseEventKind::Down(MouseButton::Left) => self.mouse_down(x, y, clicks),
            MouseEventKind::Drag(MouseButton::Left) => self.mouse_drag(x, y),
            MouseEventKind::Up(MouseButton::Left) => self.drag = None,
            MouseEventKind::Down(MouseButton::Right) => {
                self.mouse_right(x, y, true, alt, mods, clicks)
            }
            MouseEventKind::Drag(MouseButton::Right) => {
                self.mouse_right(x, y, false, alt, mods, clicks)
            }
            MouseEventKind::Down(MouseButton::Middle) => self.mouse_middle(x, y),
            MouseEventKind::ScrollUp
            | MouseEventKind::ScrollDown
            | MouseEventKind::ScrollLeft
            | MouseEventKind::ScrollRight => self.mouse_scroll(
                ev.kind,
                ev.modifiers.intersects(
                    crate::keys::KeyModifiers::SHIFT | crate::keys::KeyModifiers::CONTROL,
                ),
                x,
                y,
            ),
            _ => {}
        }
    }

    /// The topmost float under a cell (`ui_comp_mouse_focus`): visible, with the mouse enabled (`win_config.mouse`), inside its
    /// border; the cell relative to its text's top left (`row` negative on the top border or the winbar, `col` left of the border).
    fn float_at(&self, x: usize, y: usize) -> Option<(usize, super::float::Geom, isize, isize)> {
        // Without a UI the compositor has no float grids (`ui_comp_mouse_focus` finds only the default grid).
        if !self.ui_active {
            return None;
        }
        let (xi, yi) = (x as i64, y as i64);
        for id in self.floats_on_screen().into_iter().rev() {
            let Some(w) = self.window_by_id(id) else {
                continue;
            };
            let Some(g) = w.float else { continue };
            if !w.config.mouse {
                continue;
            }
            let (oh, ow) = g.outer(self.status_height(id));
            if yi < g.row || yi >= g.row + oh as i64 || xi < g.col || xi >= g.col + ow as i64 {
                continue;
            }
            let above = self.above_of(id) as i64;
            return Some((
                id,
                g,
                (yi - g.row - g.adj[0] as i64 - above) as isize,
                (xi - g.col - g.adj[3] as i64) as isize,
            ));
        }
        None
    }

    /// The rectangle of float `id` as `locate` gives a window of the layout: `x` its text's left, `y` its top above the winbar
    /// (`y + above_of` is the first text row), `h` its text and its winbar and one status row, so `h - above - 1` is its text.
    fn float_rect(&self, id: usize) -> Option<Rect> {
        let g = self.window_by_id(id)?.float?;
        let above = self.above_of(id).max(0) as usize;
        let view_h = g.height.saturating_sub(above);
        let x = (g.col + g.adj[3] as i64).max(0) as usize;
        let y = (g.row + g.adj[0] as i64).max(0) as usize;
        Some(Rect {
            x,
            y,
            w: g.width,
            h: view_h + above + 1,
        })
    }

    /// Whether the cell is on the status line of the float under it (not its bottom border): the right button does not open the
    /// pop-up menu there (`get_fpos_of_mouse` gives `IN_STATUS_LINE`).
    fn on_float_status(&self, x: usize, y: usize) -> bool {
        let Some((id, g, row, _)) = self.float_at(x, y) else {
            return false;
        };
        let above = self.above_of(id).max(0) as usize;
        let view_h = g.height.saturating_sub(above) as isize;
        let status = self.status_height(id) as isize;
        row >= view_h && row < view_h + status
    }

    /// `mouse_comp_pos` of the current window for a row relative to its text that may be above it (a float's top border).
    pub(super) fn pos_at_row(&self, x: usize, row: isize) -> Pos {
        if row < 0 {
            (self.win.top, 0)
        } else {
            self.pos_at(x, row as usize)
        }
    }

    /// What is under the cell: a window's text, its status row, or the bar after it.
    pub(super) fn locate(&self, x: usize, y: usize) -> Option<(usize, Rect, Part)> {
        if let Some((id, _, row, _)) = self.float_at(x, y) {
            let r = self.float_rect(id)?;
            let above = self.above_of(id);
            // A float's top border is above its winbar; a click there is in the window (its first line), not on the bar.
            if row < 0 && row + above >= 0 {
                return Some((id, r, Part::Winbar));
            }
            return Some((id, r, Part::Text));
        }
        let rects = self.win_rects();
        for &(id, r) in &rects {
            let status = self.below_of(id) == 1 && self.buf.opts.laststatus != 3;
            let above = self.above_of(id) as usize;
            let text = self.text_rows(id, r);
            let text_y = r.y + above;
            if (r.x..r.x + r.w).contains(&x) {
                if (text_y..text_y + text).contains(&y) {
                    return Some((id, r, Part::Text));
                }
                if above > 0 && (r.y..text_y).contains(&y) {
                    return Some((id, r, Part::Winbar));
                }
                if status && y == r.y + r.h - 1 {
                    return Some((id, r, Part::Status));
                }
            }
            if x == r.x + r.w
                && (r.y..r.y + r.h).contains(&y)
                && rects
                    .iter()
                    .any(|(_, o)| o.x > r.x + r.w - 1 && o.x == x + 1)
            {
                return Some((id, r, Part::Bar));
            }
        }
        None
    }

    fn mouse_down(&mut self, x: usize, y: usize, clicks: usize) {
        // A message waiting for a key (hit-enter, the pager): a click answers it.
        if self.msgs.hit_enter {
            if self.mouse_allows('r') {
                self.msgs.clear();
            }
            return;
        }
        match self.mode {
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
            Some((id, r, Part::Text)) => self.click_text(id, r, x, y, clicks),
            Some((id, r, Part::Winbar)) => {
                let at = x.checked_sub(r.x);
                let def = if id == self.win.id {
                    at.and_then(|i| self.win.winbar_click_defs.get(i).cloned())
                } else {
                    at.and_then(|i| {
                        self.with_window(id, |e| e.win.winbar_click_defs.get(i).cloned())
                    })
                };
                if let Some(d) = def.filter(|d| d.kind == 3) {
                    self.call_click_def_func(&d, 1);
                }
            }
            // A click on a `%@func@` region of the status line runs the function; anywhere else it grabs the line to move it.
            Some((id, r, Part::Status)) => {
                let def = if id == self.win.id {
                    self.win.stl_click_defs.get(x - r.x).cloned()
                } else {
                    self.with_window(id, |e| e.win.stl_click_defs.get(x - r.x).cloned())
                };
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
    fn click_statuscol(
        &mut self,
        r: Rect,
        cx: usize,
        cy: usize,
        count: usize,
        same_win: bool,
        off: usize,
    ) -> bool {
        let (line, _) = self.pos_at(self.gutter(), cy);
        let fdc = self.fdc_count().min(r.w.saturating_sub(1));
        // The fold column items: the cells of the click that are in one, and what is there.
        let fold_cell = self
            .stc_out(line as i64 + 1, 0, off, fdc)
            .and_then(|(out, stcp)| {
                let rec = out.hl.iter().find(|h| h.item == b'C')?;
                let start =
                    super::stl::cells_of_pub(&out.text.as_bytes()[..rec.start.min(out.text.len())]);
                let i = cx.checked_sub(start).filter(|&i| i < fdc)?;
                stcp.fold_cells.chars().nth(i)
            });
        let func = self
            .win
            .stc_click_defs
            .get(cx)
            .filter(|d| d.kind == 3)
            .cloned();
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

    /// `call_click_def_func` of a press of the left button without modifiers.
    fn call_click_def_func(&mut self, d: &super::stl::ClickDef, count: usize) {
        self.call_click_def_func_with(d, count, MouseButton::Left, crate::keys::KeyModifiers::NONE);
    }

    /// `call_click_def_func`: the function of a `%@func@` region gets the number of the region, the click count, the button and the
    /// modifiers.
    fn call_click_def_func_with(
        &mut self,
        d: &super::stl::ClickDef,
        count: usize,
        button: MouseButton,
        mods: crate::keys::KeyModifiers,
    ) {
        use super::script::Value;
        use crate::keys::KeyModifiers as M;
        let b = match button {
            MouseButton::Left => "l",
            MouseButton::Right => "r",
            MouseButton::Middle => "m",
        };
        let m: String = [
            (M::SHIFT, 's'),
            (M::CONTROL, 'c'),
            (M::ALT, 'a'),
            (M::META, 'm'),
        ]
        .iter()
        .map(|&(f, c)| if mods.contains(f) { c } else { ' ' })
        .collect();
        let args = vec![
            Value::Int(i64::from(d.tabnr)),
            Value::Int(count as i64),
            Value::Str(b.into()),
            Value::Str(m.as_str().into()),
        ];
        if let Some(name) = &d.func
            && let Err(m) = self.call_named(name, args, None)
        {
            self.error(m);
        }
    }

    /// The part of `do_mouse` for the tab pages line: a click on a label goes to its tab page (a double click opens a new one there),
    /// the middle button or the `X` closes one, a `%@func@` region runs its function, a drag that started on the line moves the current
    /// tab page. True when the event is taken (or dropped as `do_mouse` drops it).
    fn tabline_mouse(&mut self, ev: MouseEvent, x: usize, y: usize, count: usize) -> bool {
        use crate::keys::KeyModifiers as M;
        let mods = ev.modifiers;
        let any_mod = mods.intersects(M::SHIFT | M::CONTROL | M::ALT | M::META);
        match ev.kind {
            // A release ends a press on the line.
            MouseEventKind::Up(_) => std::mem::take(&mut self.in_tab_line),
            // A drag with a modifier is dropped before; one of the middle button is nothing.
            MouseEventKind::Drag(b) if self.in_tab_line && !any_mod && b != MouseButton::Middle => {
                self.move_tab_to_mouse(x);
                true
            }
            MouseEventKind::Down(b) if y == 0 && self.tl_h > 0 && !self.msgs.hit_enter => {
                let flag = match self.mode {
                    Mode::Insert => 'i',
                    Mode::Visual(_) => 'v',
                    Mode::Normal => 'n',
                    _ => return false,
                };
                if !self.mouse_allows(flag) {
                    return false;
                }
                // CTRL right mouse button does CTRL-T (elsewhere); CTRL only works with left mouse button.
                if mods.contains(M::CONTROL) && b != MouseButton::Left {
                    return false;
                }
                let popup = self.buf.opts.mousemodel != "extend";
                if any_mod
                    && (count > 1 || b == MouseButton::Middle)
                    && !(mods.intersects(M::SHIFT | M::ALT) && popup && b == MouseButton::Left)
                    && !(mods.contains(M::ALT) && !popup && b == MouseButton::Right)
                {
                    return true;
                }
                // The middle button puts text in Visual and Insert mode before the line is looked at.
                if b == MouseButton::Middle && self.mode != Mode::Normal {
                    return false;
                }
                if x >= self.cols {
                    return true;
                }
                let Some(def) = self.tab_click_defs.get(x).cloned() else {
                    return true;
                };
                self.in_tab_line = true;
                let tabnr = i64::from(def.tabnr);
                match def.kind {
                    1 if b != MouseButton::Middle => {
                        if count == 2 {
                            // double click opens new page
                            self.end_visual_mode();
                            self.tabpage_new();
                            self.tabpage_move(if tabnr == 0 { 9999 } else { tabnr - 1 });
                        } else {
                            // Go to specified tab page, or next one if not clicking on a label.
                            let old = self.win.id;
                            self.goto_tabpage(tabnr);
                            // It's like clicking on the status line of a window.
                            if self.win.id != old {
                                self.end_visual_mode();
                            }
                        }
                    }
                    1 | 2 => self.mouse_tab_close(tabnr),
                    3 => self.call_click_def_func_with(&def, count, b, mods),
                    _ => {}
                }
                true
            }
            _ => false,
        }
    }

    /// `move_tab_to_mouse`: the current tab page goes where the pointer is on the line, or to the end when no label is there.
    fn move_tab_to_mouse(&mut self, x: usize) {
        let tabnr = self.tab_click_defs.get(x).map_or(0, |d| i64::from(d.tabnr));
        if tabnr <= 0 {
            self.tabpage_move(9999);
        } else if tabnr < self.cur_tabnr() as i64 {
            self.tabpage_move(tabnr - 1);
        } else {
            self.tabpage_move(tabnr);
        }
    }

    /// `mouse_tab_close`: the tab page `c1` (999: the current one) is closed, the last one never.
    fn mouse_tab_close(&mut self, c1: i64) {
        let tp = if c1 == 999 {
            Some(self.cur_tab)
        } else {
            self.find_tabpage(c1)
        };
        match tp {
            Some(i) if i == self.cur_tab => {
                if self.tabs.len() > 1 {
                    self.tabpage_close(false);
                }
            }
            Some(i) => self.tabpage_close_other(i, false),
            None => {}
        }
    }

    /// 'mousetime' (`os/input.c`: a negative value is a huge one as unsigned).
    fn mousetime(&self) -> Duration {
        Duration::from_nanos((self.buf.opts.mousetime as u64).wrapping_mul(1_000_000))
    }

    fn click_text(&mut self, id: usize, r: Rect, x: usize, y: usize, count: usize) {
        if matches!(self.mode, Mode::Visual(_)) {
            self.mode = Mode::Normal;
        }
        let same_win = id == self.win.id;
        if id != self.win.id {
            self.win_enter(id);
            self.enforce_win_size();
        }
        // A click in the 'statuscolumn': a click function runs, a fold column item opens or closes the fold.
        let above = self.above_of(id) as usize;
        let (rx, text_y) = (x.saturating_sub(r.x), y as isize - (r.y + above) as isize);
        if !self.win.opts.fold.statuscolumn.is_empty() {
            let off = self.lead_cols() + self.num_cols(self.line_count(), self.win.rows);
            if text_y >= 0
                && rx < off
                && self.click_statuscol(r, rx, text_y as usize, count, same_win, off)
            {
                return;
            }
        }
        // A click in the fold column: `+` opens the fold, any other mark closes it, a blank is a plain click (`MOUSE_FOLD_OPEN`/`_CLOSE`).
        let fdc = self.fdc_count().min(r.w.saturating_sub(1));
        if self.win.opts.fold.statuscolumn.is_empty() && text_y >= 0 && rx < fdc {
            let (line, _) = self.pos_at(self.gutter(), text_y as usize);
            let mark = self.fold_column_text(line as i64 + 1, fdc).chars().nth(rx);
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
        let (line, col) = self.pos_at_row(rx, text_y);
        (self.win.line, self.win.col, self.win.want_set) = (line, col, true);
        if text_y < 0 {
            (self.win.want_col, self.win.want_set) = (0, false);
        } else {
            self.mouse_want(x, y);
        }
        if self.mode == Mode::Insert {
            self.win.col = col.min(self.line_chars(line));
        } else {
            self.clamp_normal();
        }
        // A double click in a quickfix window jumps to the error under the pointer.
        if count == 2 && self.buf.opts.bt_quickfix() {
            self.qf_mouse_jump();
            self.drag = None;
            return;
        }
        let pos = (self.win.line, self.win.col);
        if count > 1 && self.mode != Mode::Insert {
            self.multi_click(count, false);
        }
        let trect = Rect {
            y: r.y + above,
            h: r.h.saturating_sub(above).saturating_sub(1).max(1),
            ..r
        };
        self.drag = Some(Drag::Select {
            id,
            rect: trect,
            anchor: if count == 1 { pos } else { self.anchor },
            clicks: count,
            orig: self.mouse_orig,
            cell: (x, y),
        });
    }

    /// The right button (`do_mouse`): with `'mousemodel'` extend it extends the Visual area; with the pop-up models a press opens the menu
    /// (`do_popup`) and the other events do nothing.
    fn mouse_right(
        &mut self,
        x: usize,
        y: usize,
        click: bool,
        alt: bool,
        mods: crate::keys::KeyModifiers,
        clicks: usize,
    ) {
        // `get_fpos_of_mouse` gives `IN_STATUS_LINE` on the status line of a float: no pop-up menu, and the pointer is taken
        // relative to the current window by the keep-focus branch of `jump_to_mouse`.
        if self.on_float_status(x, y) {
            return self.mouse_right_float_status(x, y, click, alt);
        }
        if self.buf.opts.mousemodel == "extend" {
            return self.mouse_extend(x, y, click, alt, clicks);
        }
        match self.locate(x, y) {
            Some((_, _, Part::Text)) if click => self.do_popup(x, y),
            Some((id, r, Part::Winbar)) if click => {
                let at = x.checked_sub(r.x);
                let def = if id == self.win.id {
                    at.and_then(|i| self.win.winbar_click_defs.get(i).cloned())
                } else {
                    at.and_then(|i| {
                        self.with_window(id, |e| e.win.winbar_click_defs.get(i).cloned())
                    })
                };
                if let Some(d) = def.filter(|d| d.kind == 3) {
                    self.call_click_def_func_with(&d, 1, MouseButton::Right, mods);
                }
            }
            _ => {}
        }
    }

    /// `mouse_comp_pos`: a column of a 'rightleft' window is counted from its right edge.
    fn rl_x(&self, x: usize) -> usize {
        if self.win.opts.rightleft {
            (self.win.text_w + self.gutter())
                .saturating_sub(1)
                .saturating_sub(x)
        } else {
            x
        }
    }

    /// `jump_to_mouse`: the column wanted is the cell of the pointer (`w_curswant = col`), not the one of the char it landed on.
    pub(super) fn mouse_want(&mut self, x: usize, y: usize) {
        if let Some((id, r, Part::Text)) = self.locate(x, y)
            && id == self.win.id
        {
            let row = y as isize - (r.y + self.above_of(id).max(0) as usize) as isize;
            let col = if row < 0 {
                0
            } else {
                self.mouse_vcol_rel(x.saturating_sub(r.x), row as usize)
            };
            (self.win.want_col, self.win.want_set) = (col, false);
        }
    }

    /// The virtual column (the cell) under the pointer, in the current window.
    pub(super) fn mouse_vcol(&self, x: usize, y: usize) -> usize {
        let Some((id, r, _)) = self.locate(x, y) else {
            return 0;
        };
        let row = y as isize - (r.y + self.above_of(id).max(0) as usize) as isize;
        if row < 0 {
            0
        } else {
            self.mouse_vcol_rel(x.saturating_sub(r.x), row as usize)
        }
    }

    /// `jump_to_mouse` with `MOUSE_FOCUS`: a pointer above or below the rows of the window scrolls it by the rows outside (`w_topline`), and the
    /// row used is the first or the last one. `row` is relative to the top of the window text, `rows` its height; returns the row to use.
    pub(super) fn mouse_scroll_past_edge(&mut self, row: isize, rows: usize) -> usize {
        let nl = self.line_count() as isize;
        if row < 0 {
            let (mut count, mut first) = (0isize, true);
            while self.win.top > 0 {
                let t = self.win.top as isize + 1;
                // The filler lines of the top line that were scrolled off come back one row at a time (`w_topfill`).
                count += if self.win.topfill < self.win_fill(t) as i64 {
                    1
                } else {
                    self.plines(t - 1) + self.win_fill(t - 1)
                };
                if !first && count > -row {
                    break;
                }
                first = false;
                let start = self.has_folding(t as i64).map_or(t as i64, |(f, _)| f) as isize;
                self.win.top = (start - 1) as usize;
                if self.win.topfill < self.win_fill(start) as i64 {
                    self.win.topfill += 1;
                } else {
                    self.win.top = (start as usize).saturating_sub(2);
                    self.win.topfill = 0;
                }
            }
            self.mouse_scrolled();
            return 0;
        }
        if row >= rows as isize {
            let (mut count, mut first) = (0isize, true);
            while (self.win.top as isize) + 1 < nl {
                let t = self.win.top as isize + 1;
                count += if self.win.topfill > 0 {
                    1
                } else {
                    self.plines(t) + self.win_fill(t)
                };
                if !first && count > row - rows as isize + 1 {
                    break;
                }
                first = false;
                if self.win.topfill > 0 {
                    self.win.topfill -= 1;
                } else {
                    let end = self.has_folding(t as i64).map_or(t as i64, |(_, l)| l);
                    if end as isize >= nl {
                        break;
                    }
                    self.win.top = end as usize;
                    self.win.topfill = self.win_fill(end as isize + 1) as i64;
                }
            }
            self.mouse_scrolled();
            return rows.saturating_sub(1);
        }
        row as usize
    }

    /// The window was scrolled by a pointer outside it: the rows above the cursor and the top row are not the ones it had.
    fn mouse_scrolled(&mut self) {
        self.win.top_sub = 0;
        self.check_topfill(false);
        self.win.view.valid &= !(super::topline::VALID_WROW
            | super::topline::VALID_CROW
            | super::topline::VALID_BOTLINE
            | super::topline::VALID_BOTLINE_AP);
    }

    /// `mouse_vcol` for the cell `x` of the current window and its row `row` (the cell may be past the right edge of the window, in a drag).
    pub(super) fn mouse_vcol_rel(&self, x: usize, row: usize) -> usize {
        let cell = self.rl_x(x).saturating_sub(self.gutter());
        let (_, k, below) = self.comp_row(row);
        if k < 0 {
            return (cell as isize
                + k * self.win.text_w as isize
                + if self.win.opts.wrap {
                    0
                } else {
                    self.win.left as isize
                })
            .max(0) as usize;
        }
        if !self.win.opts.wrap {
            if below {
                return (self.rl_x(x) as isize - self.gutter() as isize + self.win.left as isize)
                    .max(0) as usize;
            }
            return cell + self.win.left;
        }
        // (A click below the last line is on its first row.)
        self.wrap_w().row_start(if below { 0 } else { k as usize }) + cell
    }

    /// Whether any extmark has virtual lines.
    fn has_virt_fill(&self) -> bool {
        self.buf.extmarks.iter().any(|m| m.vl.is_some())
    }

    /// `mouse_comp_pos`: the line under the window row `row`, the row of that line (negative on one of the filler lines above it) and whether the
    /// row is below the last line.
    fn comp_row(&self, row: usize) -> (usize, isize, bool) {
        if !self.has_virt_fill() {
            let (line, k) = self.step_rows(self.win.top, self.skip_rows(), true, row);
            let below = row > 0
                && (line, k) == self.step_rows(self.win.top, self.skip_rows(), true, row - 1);
            return (line, k as isize, below);
        }
        let (mut r, mut line, mut first, mut below) = (row as isize, self.win.top, true, false);
        let fill_of = |line: usize, first: bool| {
            if first {
                self.win.topfill as isize
            } else {
                self.win_fill(line as isize + 1)
            }
        };
        while r > 0 {
            // The filler lines are not part of the rows of the line, but a row on them is a row of the line.
            let fill = fill_of(line, first);
            let (n, last, folded) = self.plines_full(line as i64 + 1, false);
            let mut count = n as isize
                - if folded {
                    0
                } else {
                    self.fill_rows(line as isize + 1)
                };
            if first {
                count -= self.skip_rows() as isize;
            }
            if count + fill > r {
                break;
            }
            if last as usize >= self.line_count() {
                below = true;
                break;
            }
            r -= count + fill;
            line = last as usize;
            first = false;
        }
        if below {
            return (line, 0, true);
        }
        let fill = fill_of(line, first);
        // A "below" virtual line goes to the line above it, not to the one it is drawn with.
        if line > 0
            && r + self.win_fill(line as isize + 1) - fill < self.virt_below_count(line) as isize
        {
            return (line - 1, r - fill, false);
        }
        r -= fill;
        (
            line,
            r + if first { self.skip_rows() as isize } else { 0 },
            false,
        )
    }

    /// `mouse_col`, `mouse_row` as `mouse_find_win` takes them: before any mouse event the top left cell of grid 0, which is
    /// `msg_grid.handle` until it gets one: `mouse_find_grid_win` adds `msg_grid_pos` (Rows - 'cmdheight') to the row, which lands
    /// on the command line.
    pub(super) fn mouse_place(&self) -> (usize, usize) {
        if self.mouse_cell.0 != usize::MAX {
            self.mouse_cell
        } else if self.msgs.grid {
            (0, 0)
        } else {
            (0, self.term_rows.saturating_sub(self.buf.opts.cmdheight))
        }
    }

    /// `getmousepos()`: where the pointer was at the last mouse event (none yet: the top left cell), the window there and the text
    /// position under it (`mouse_find_win_inner`, `mouse_comp_pos`, `vcol2col`).
    pub(super) fn getmousepos(&mut self) -> [(&'static str, i64); 8] {
        let (x, at) = self.mouse_place();
        let y = if self.mouse_cell.0 == usize::MAX {
            0
        } else {
            at
        };
        let (mut winid, mut winrow, mut wincol, mut line, mut column, mut coladd) =
            (0, 0, 0, 0, 0, 0);
        if let Some((id, g, row, col)) = self.float_at(x, at) {
            let status = self.status_height(id) as isize;
            // `mouse_find_win_inner` gives the row relative to the text; the border and the winbar are added back for `winrow`.
            if row < g.height as isize + status + g.adj[2] as isize {
                (winid, winrow, wincol) = (id as i64, at as i64 - g.row + 1, x as i64 - g.col + 1);
                if row >= 0 && (row as usize) < g.height && col >= 0 && (col as usize) < g.width {
                    let (lnum, byte, add) = self.with_window(id, |e| {
                        let (r, c) = (row as usize, col as usize);
                        let lnum = e.pos_at_row(c, r as isize).0;
                        let vcol = e.mouse_vcol_rel(c, r);
                        let (byte, add) = e.mouse_col_at(lnum, vcol);
                        (lnum, byte, add)
                    });
                    (line, column, coladd) = (lnum as i64 + 1, byte as i64 + 1, add as i64);
                }
            }
        } else if let Some((id, r, part)) = self.locate(x, at) {
            let (row, col) = (at - r.y, x.saturating_sub(r.x));
            (winid, winrow, wincol) = (id as i64, row as i64 + 1, col as i64 + 1);
            if part == Part::Text {
                let trow = row - self.above_of(id) as usize;
                let (lnum, byte, add) = self.with_window(id, |e| {
                    let lnum = e.pos_at(col, trow).0;
                    let vcol = e.mouse_vcol(x, at);
                    let (byte, add) = e.mouse_col_at(lnum, vcol);
                    (lnum, byte, add)
                });
                (line, column, coladd) = (lnum as i64 + 1, byte as i64 + 1, add as i64);
            }
        }
        [
            ("screenrow", y as i64 + 1),
            ("screencol", x as i64 + 1),
            ("winid", winid),
            ("winrow", winrow),
            ("wincol", wincol),
            ("line", line),
            ("column", column),
            ("coladd", coladd),
        ]
    }

    /// `vcol2col`: the byte of the char whose cells hold virtual column `vcol` of line `lnum` (the inline text before it is part of
    /// its cells), and the cells into it as `coladd`; past the end the NUL.
    fn mouse_col_at(&self, lnum: usize, vcol: usize) -> (usize, usize) {
        // (The pointer is on a displayed vcol: `disp_vcol2vcol` of `mouse_comp_pos`.)
        let vcol = self.disp_vcol2vcol(lnum, vcol);
        let text = self.buf.doc.text().line(lnum);
        let inl = self.inline_of(lnum);
        let tabs = graphemes::Tabs {
            inl: &inl,
            ..self.buf.opts.tabs()
        };
        let w = self.wrap_w();
        match graphemes::cells(&text, 0, 0, tabs, w, usize::MAX).find(|c| c.end() > vcol) {
            Some(c) => (c.a, vcol - c.vcol),
            None => {
                let end = graphemes::cells(&text, 0, 0, tabs, w, usize::MAX)
                    .last()
                    .map_or(0, |c| c.end());
                (text.len(), vcol - end)
            }
        }
    }

    /// The position under the pointer when it is in the text of the current window.
    pub(super) fn mouse_text_pos(&self, x: usize, y: usize) -> Option<Pos> {
        match self.locate(x, y) {
            Some((id, r, Part::Text)) if id == self.win.id => {
                let row = y as isize - (r.y + self.above_of(id).max(0) as usize) as isize;
                Some(self.pos_at_row(x.saturating_sub(r.x), row))
            }
            _ => None,
        }
    }

    /// The text cell of the current window on the screen (`grid_adjust` of its grid: `w_winrow + w_winrow_off`, `w_wincol +
    /// w_wincol_off`), and the rows of its text (`w_view_height`).
    fn cur_text_origin(&self) -> (usize, usize, usize) {
        if let Some(g) = self.window_by_id(self.win.id).and_then(|w| w.float) {
            let above = self.above_of(self.win.id).max(0) as i64;
            let x = (g.col + g.adj[3] as i64).max(0) as usize;
            let y = (g.row + g.adj[0] as i64 + above).max(0) as usize;
            return (x, y, g.height.saturating_sub(above as usize).max(1));
        }
        let r = self
            .win_rects()
            .into_iter()
            .find(|(id, _)| *id == self.win.id)
            .map(|(_, r)| r);
        match r {
            Some(r) => (
                r.x,
                r.y + self.above_of(self.win.id).max(0) as usize,
                self.win.rows.max(1),
            ),
            None => (0, 0, self.win.rows.max(1)),
        }
    }

    /// `do_mouse`/`jump_to_mouse` of the right button on the status line of a float: the pop-up menu does not open and the
    /// pointer is taken relative to the current window (its border and window bar left out), which scrolls if the cell is above
    /// or below, then moves its cursor under the pointer; a Visual area starts at the old cursor (when `'mouse'` has `v`) or
    /// changes its closest side or block corner (`start_visual`/`end_visual` of `do_mouse`), as with the right button elsewhere.
    fn mouse_right_float_status(&mut self, x: usize, y: usize, click: bool, alt: bool) {
        if !matches!(self.mode, Mode::Normal | Mode::Visual(_) | Mode::Insert) {
            return;
        }
        let old_active = matches!(self.mode, Mode::Visual(_));
        let insert = self.mode == Mode::Insert;
        let can_visual = self.mouse_allows('v');
        if old_active && !can_visual {
            return;
        }
        // A drag after the press only goes on with the area that press started (`got_click` and `VIsual_active`).
        if !click && !old_active {
            return;
        }
        let old = (self.win.line, self.win.col);
        let area = (click && old_active).then(|| super::sorted(self.anchor, old));
        let (tx, ty, rows) = self.cur_text_origin();
        let row = self.mouse_scroll_past_edge(y as isize - ty as isize, rows);
        let rx = (x as isize - tx as isize).max(0) as usize;
        let (line, _) = self.pos_at(rx, row);
        let wcol = self.mouse_vcol_rel(rx, row);
        let kind = (click && !old_active && can_visual).then_some(if alt {
            VKind::Block
        } else {
            VKind::Char
        });
        // `jump_to_mouse` starts Visual mode before `coladvance`, so its `one_more` applies to the column under the pointer.
        // (In Insert mode it starts Visual too, while the state is still Insert; `do_mouse` then stuffs `Ctrl+O`, which leaves
        // Insert with the area active.)
        if let Some(kind) = kind.filter(|_| !insert) {
            (self.anchor, self.mode) = (old, Mode::Visual(kind));
            self.select = self.mouse_select();
        }
        self.win.line = line;
        let (col, coladd) = self.coladvance_pos(line, wcol);
        (self.win.col, self.win.coladd) = (col, coladd);
        (self.win.want_col, self.win.want_set) = (wcol, false);
        if let Some((start, end)) = area {
            self.adjust_visual_after_jump(start, end, rx, row, alt);
        }
        if insert && let Some(kind) = kind {
            self.anchor = old;
            self.select = self.mouse_select();
            self.ins_ctrl_o(None, Some(kind));
        }
    }

    /// The `do_mouse` side of a right button that moved a Visual area's cursor: `start_visual`/`end_visual` are the sorted ends
    /// before the move; the side closest to the new cursor moves (or the corner of a block in the pointer's quarter).
    fn adjust_visual_after_jump(&mut self, start: Pos, end: Pos, rx: usize, ry: usize, alt: bool) {
        if alt {
            self.mode = Mode::Visual(VKind::Block);
        }
        let cursor = (self.win.line, self.win.col);
        if self.mode == Mode::Visual(VKind::Block) {
            // In block mode the area is divided in four: the corner in the quarter of the pointer is the one that moves.
            let (left, right) = self.getvcols((start, 0), (end, 0));
            // `w_curswant` is the column of the pointer (a cell of a wide char, not the start of the char).
            let vcol = self.mouse_vcol_rel(rx, ry);
            let want_col = if vcol > (left + right) / 2 {
                left
            } else {
                right
            };
            let want_line = if cursor.0 >= (start.0 + end.0) / 2 {
                start.0
            } else {
                end.0
            };
            self.set_anchor((want_line, self.coladvance(want_line, want_col)));
        } else if cursor < start {
            // Before the area: the start moves; after it: the end; inside it: the closest side.
            self.set_anchor(end);
        } else if end < cursor {
            self.set_anchor(start);
        } else if end.0 == start.0 {
            self.anchor = if cursor.1 - start.1 > end.1 - cursor.1 {
                start
            } else {
                end
            };
        } else {
            let diff =
                (cursor.0 as isize - start.0 as isize) - (end.0 as isize - cursor.0 as isize);
            self.anchor = match diff.cmp(&0) {
                std::cmp::Ordering::Greater => start,
                std::cmp::Ordering::Less => end,
                std::cmp::Ordering::Equal if cursor.1 < (start.1 + end.1) / 2 => end,
                std::cmp::Ordering::Equal => start,
            };
        }
    }

    /// Extending the Visual area to the pointer (`do_mouse` with the right button, `jump_to_mouse` with `MOUSE_MAY_VIS`): Visual mode
    /// starts at the old cursor; a click in an area changes the closest side (or the closest corner of a block).
    fn mouse_extend(&mut self, x: usize, y: usize, click: bool, alt: bool, clicks: usize) {
        let insert = matches!(self.mode, Mode::Insert);
        let flag = if insert {
            'i'
        } else if matches!(self.mode, Mode::Visual(_)) {
            'v'
        } else {
            'n'
        };
        if !matches!(self.mode, Mode::Normal | Mode::Visual(_) | Mode::Insert)
            || !self.mouse_allows(flag)
        {
            return;
        }
        if click {
            self.mouse_on_status = false;
        } else if self.mouse_on_status {
            return;
        }
        // The pointer may be outside the window (past its right edge, in another window, below its text): `jump_to_mouse` with `MOUSE_FOCUS` keeps the
        // window and its cell goes on as a position of this window.
        let cur = self
            .win_rects()
            .into_iter()
            .find(|(i, _)| *i == self.win.id)
            .map(|(_, r)| r)
            .or_else(|| self.float_rect(self.win.id));
        let cur_id = cur.map_or(self.win.id, |_| self.win.id);
        let above = self.above_of(cur_id) as usize;
        let (rx, ry) = match (self.locate(x, y), cur) {
            (Some((id, r, Part::Text)), Some(_)) if id == self.win.id && self.is_float(id) => {
                let rows = self.text_rows(id, r);
                let row = self.mouse_scroll_past_edge(y as isize - (r.y + above) as isize, rows);
                (x.saturating_sub(r.x), row)
            }
            (Some((id, r, Part::Text)), _) if id == self.win.id => (x - r.x, y - r.y - above),
            // (A drag onto the status row of this window is a row below its text: it scrolls.)
            (Some((id, _, Part::Status)), Some(r))
                if !click && id == self.win.id && !self.mouse_on_status =>
            {
                let rows = self.text_rows(id, r);
                (
                    x.saturating_sub(r.x),
                    r.y + above
                        + self.mouse_scroll_past_edge(y as isize - (r.y + above) as isize, rows)
                        - (r.y + above),
                )
            }
            (Some((_, _, Part::Status | Part::Winbar)), _) => {
                self.mouse_on_status = click;
                return;
            }
            (_, Some(r)) => {
                let rows = self.text_rows(cur_id, r);
                (
                    x.saturating_sub(r.x),
                    r.y + above
                        + self.mouse_scroll_past_edge(y as isize - (r.y + above) as isize, rows)
                        - (r.y + above),
                )
            }
            _ => return,
        };
        let (line, col) = self.pos_at(rx, ry);
        let old = (self.win.line, self.win.col);
        let area = (click && matches!(self.mode, Mode::Visual(_)))
            .then(|| super::sorted(self.anchor, old));
        // The cursor goes to the pointer; past the end of the line on the last char unless Visual mode may be there.
        let len = self.line_chars(line);
        let past = self.buf.opts.selection != super::options::Selection::Old;
        (self.win.line, self.win.col, self.win.want_set) = (
            line,
            col.min(if past { len } else { len.saturating_sub(1) }),
            true,
        );
        (self.win.want_col, self.win.want_set) = (self.mouse_vcol_rel(rx, ry), false);
        let cursor = (self.win.line, self.win.col);
        let can_visual = self.mouse_allows('v');
        if (self.mode == Mode::Normal || insert)
            && can_visual
            && (cursor != old || (x, y) != self.mouse_prev)
        {
            let kind = if alt { VKind::Block } else { VKind::Char };
            // `may_start_select('o')`: a drag starts Select mode when 'selectmode' has `mouse`.
            self.anchor = old;
            self.select = self.mouse_select();
            if insert {
                self.ins_ctrl_o(None, Some(kind));
            } else {
                // (With Alt the area is a block: `do_mouse` at the end.)
                self.mode = Mode::Visual(kind);
            }
        }
        if let Some((start, end)) = area {
            self.adjust_visual_after_jump(start, end, rx, ry, alt);
        }
        // `do_mouse`: the extend button with a count goes on to the multiple click branch (Visual mode by word, line, block).
        if click && clicks > 1 && self.mode != Mode::Insert && can_visual {
            self.multi_click(clicks, alt);
        }
    }

    /// The middle button (`do_mouse`): the register of the command (`*` when there is a clipboard, `eval_has_provider`, else the
    /// unnamed one) is put before the pointer (after it past the end of the line, or past the last line for a linewise one), `count`
    /// times, the cursor after the text; `.` repeats it as `P`/`p`. In Visual mode the area is yanked first, in Select mode the
    /// clipboard replaces it; in Insert mode the register is put at the cursor (`CTRL-R CTRL-O`), in Replace mode a charwise one is
    /// typed over the text (`insert_reg`).
    fn mouse_middle(&mut self, x: usize, y: usize) {
        let flag = match self.mode {
            Mode::Visual(_) => 'v',
            Mode::Insert => 'i',
            _ => 'n',
        };
        if !self.mouse_allows(flag) {
            return;
        }
        let (reg, count) = match parse(&format!("{}l", self.npending())) {
            Parse::Cmd(c) => (c.reg, c.count.unwrap_or(1)),
            _ => (None, 1),
        };
        self.pending.clear();
        let run = |ed: &mut Self, keys: &[char]| {
            for &c in keys {
                ed.key_exec(super::parse::char_key(c));
            }
        };
        let clip = self.clipboard_reader.is_some().then_some('*');
        if self.mode == Mode::Insert {
            let r = clip.unwrap_or('"');
            let charwise = self.reg(r).is_none_or(|g| g.kind != super::RegKind::Line);
            let how = if self.replacing.is_some() && charwise {
                '\x12'
            } else {
                '\x0f'
            };
            return run(self, &['\x12', how, r]);
        }
        // In Visual mode the area is yanked, and the click goes on in Normal mode (`stuffcharReadbuff('y')`, then the click again);
        // in Select mode the clipboard replaces the area (`CTRL-G`, `"+p`).
        let reg = if matches!(self.mode, Mode::Visual(_)) {
            if self.select {
                return run(self, &['\x07', '"', '+', 'p']);
            }
            if let Some(r) = reg {
                run(self, &['"', r]);
            }
            run(self, &['y']);
            (None, 1)
        } else {
            (reg, count)
        };
        let (reg, count) = reg;
        if self.mode != Mode::Normal || !self.mouse_allows('n') {
            return;
        }
        let Some((line, col)) = self.mouse_text_pos(x, y) else {
            return;
        };
        let len = self.line_chars(line);
        let past_eol = col >= len && len > 0;
        let past_bottom = self.mouse_past_bottom(x, y, line);
        (self.win.line, self.win.col, self.win.want_set) =
            (line, col.min(len.saturating_sub(1)), true);
        self.mouse_want(x, y);
        let reg = reg.or(clip);
        let linewise = self
            .reg(match reg {
                Some('.' | '%' | '#' | ':' | '/') => '0',
                r => r.unwrap_or('"'),
            })
            .is_some_and(|g| g.kind == super::RegKind::Line);
        let after = if linewise { past_bottom } else { past_eol };
        // `get_yank_register` of a register that is no yank register (`.`, `%`, `:`...): register 0, whose emptiness is reported
        // with the name given.
        let special = reg.filter(|c| matches!(c, '.' | '%' | '#' | ':' | '/'));
        if let Some(c) = special
            && self.reg('0').is_none_or(|g| g.text.is_empty())
        {
            self.error(format!("E353: Nothing in register {c}"));
        } else {
            self.cur_reg = if special.is_some() { Some('0') } else { reg };
            self.put_cursend = true;
            self.paste(after, count);
            self.cur_reg = None;
            self.put_cursend = false;
            self.clamp_normal();
        }
        // `prep_redo`: `.` is `"{reg}{count}P` (or `p`).
        let mut tail: Vec<crate::keys::KeyEvent> = Vec::new();
        if let Some(r) = reg {
            tail.extend(['"', r].map(super::parse::char_key));
        }
        tail.push(super::parse::char_key(if after { 'p' } else { 'P' }));
        self.last_change = Some(super::LastChange {
            vis: None,
            count: Some(count),
            cmd: String::new(),
            tail,
        });
    }

    /// `mouse_past_bottom` of `jump_to_mouse`: the cell is below the last line of the buffer in the window.
    fn mouse_past_bottom(&self, x: usize, y: usize, line: usize) -> bool {
        line + 1 == self.line_count()
            && y > 0
            && self.mouse_text_pos(0, y) == self.mouse_text_pos(0, y - 1)
            && self.mouse_text_pos(x, y).is_some()
    }

    /// Shift-click: the word under the pointer is searched for (`*`, `#`).
    fn mouse_star(&mut self, x: usize, y: usize, key: char) {
        let flag = match self.mode {
            Mode::Visual(_) => 'v',
            Mode::Insert => 'i',
            _ => 'n',
        };
        if !matches!(self.mode, Mode::Normal | Mode::Visual(_) | Mode::Insert)
            || !self.mouse_allows(flag)
        {
            return;
        }
        let insert = self.mode == Mode::Insert;
        // `do_mouse`: Ctrl-right-click pops the tag stack before the pointer moves anything.
        if key != '\x14' {
            if !self.mouse_star_move(x, y, insert) {
                return;
            }
            // Ctrl-click in a quickfix window jumps to the error under the pointer.
            if key == '\x1d' && self.buf.opts.bt_quickfix() {
                return self.qf_mouse_jump();
            }
        }
        // In Insert mode the command is one `Ctrl+O` away (`stuffcharReadbuff(Ctrl_O)`).
        if insert {
            self.key_exec(crate::keys::KeyEvent::new(
                crate::keys::KeyCode::Char('o'),
                crate::keys::KeyModifiers::CONTROL,
            ));
        }
        self.key_exec(crate::keys::KeyEvent::from(crate::keys::KeyCode::Char(key)));
    }

    /// `jump_to_mouse` of a Shift- or Ctrl-click: the window and the cell under the pointer; false off the text.
    fn mouse_star_move(&mut self, x: usize, y: usize, insert: bool) -> bool {
        // `jump_to_mouse` first goes to the window under the pointer (leaving Visual mode).
        if let Some((id, _, Part::Text)) = self.locate(x, y)
            && id != self.win.id
        {
            if matches!(self.mode, Mode::Visual(_)) {
                self.mode = Mode::Normal;
            }
            self.win_enter(id);
            self.enforce_win_size();
        }
        let Some((line, col)) = self.mouse_text_pos(x, y) else {
            return false;
        };
        let len = self.line_chars(line);
        (self.win.line, self.win.col, self.win.want_set) = (
            line,
            col.min(if self.visual_past() || insert {
                len
            } else {
                len.saturating_sub(1)
            }),
            true,
        );
        self.mouse_want(x, y);
        true
    }

    /// `do_mouse`: `do_cmdline_cmd(".cc")` in a quickfix window, `.ll` in a location list window.
    fn qf_mouse_jump(&mut self) {
        let cmd = if self.win.llist_ref.is_none() {
            ".cc"
        } else {
            ".ll"
        };
        self.do_cmdline(Some(cmd.into()), false, false, false);
    }

    /// `get_mouse_class` of the char at `p`: 0 blank, 1 the punctuation that goes together (`->`, `+=`...), 2 a word char, more for the
    /// multibyte ones, else the code of the char.
    fn mouse_class(&self, p: Pos) -> u32 {
        if p.1 >= self.line_chars(p.0) {
            return 0;
        }
        let c = self.char_at(p);
        let kw = &self.buf.opts.kw;
        match c {
            _ if !c.is_ascii() => super::wordclass::class(c, kw),
            ' ' | '\t' => 0,
            c if super::wordclass::iswordc(c, kw) => 2,
            '-' | '+' | '*' | '/' | '%' | '<' | '>' | '&' | '|' | '^' | '!' | '=' => 1,
            c => c as u32,
        }
    }

    /// `find_start_of_word`: back to the start of the word `p` is in.
    fn find_start_of_word(&self, p: &mut Pos) {
        let class = self.mouse_class(*p);
        while p.1 > 0 && self.mouse_class((p.0, p.1 - 1)) == class {
            p.1 -= 1;
        }
    }

    /// `find_end_of_word`: forward to the end of the word `p` is in; with 'selection' exclusive just after it.
    fn find_end_of_word(&self, p: &mut Pos) {
        if self.sel_exclusive() && p.1 > 0 {
            p.1 -= 1;
        }
        let class = self.mouse_class(*p);
        while p.1 < self.line_chars(p.0) {
            let next = (p.0, p.1 + 1);
            if self.mouse_class(next) != class {
                if self.sel_exclusive() {
                    p.1 = next.1;
                }
                break;
            }
            p.1 = next.1;
        }
    }

    /// The word part of a double click or of a drag after one (`do_mouse`): the area goes from the start of the word at the start to
    /// the end of the word at the cursor.
    fn mouse_extend_word(&mut self, orig: Pos) {
        let mut cur = (self.win.line, self.win.col);
        let mut vis = self.anchor;
        if cur < orig {
            self.find_start_of_word(&mut cur);
            self.find_end_of_word(&mut vis);
        } else {
            self.find_start_of_word(&mut vis);
            if self.sel_exclusive() && cur.1 < self.line_chars(cur.0) {
                cur.1 += 1;
            }
            self.find_end_of_word(&mut cur);
        }
        self.set_anchor(vis);
        (self.win.line, self.win.col) = cur;
        self.win.want_set = true;
    }

    /// A double, triple or quadruple click: Visual mode by word (or by the match of a bracket), by line, by block (`do_mouse`).
    fn multi_click(&mut self, count: usize, alt: bool) {
        if !matches!(self.mode, Mode::Visual(_)) {
            self.set_anchor((self.win.line, self.win.col));
            self.select = self.mouse_select();
        }
        self.mouse_orig = self.anchor;
        self.mode = Mode::Visual(match count {
            // (A double click with Alt is blockwise.)
            2 if alt => VKind::Block,
            2 => VKind::Char,
            3 => VKind::Line,
            _ => VKind::Block,
        });
        if count == 2 {
            // If the character under the cursor (skipping white space) is not a word character, try finding a match and select a
            // (), {}, [], #if/#endif, etc. block.
            let mut end = (self.win.line, self.win.col);
            while matches!(self.gch_at(end), ' ' | '\t') && self.inc_cur(&mut end) >= 0 {}
            let cursor = (self.win.line, self.win.col);
            // (`vim_iswordc`: a word char of 'iskeyword'.)
            let wordc = end.1 < self.line_chars(end.0)
                && super::wordclass::iswordc(self.char_at(end), &self.buf.opts.kw);
            let found = if !alt && !wordc && cursor == self.anchor {
                self.findmatch_cursor()
            } else {
                None
            };
            match found {
                Some((p, linewise)) => {
                    (self.win.line, self.win.col) = p;
                    if linewise {
                        self.mode = Mode::Visual(VKind::Line);
                    } else if self.sel_exclusive() {
                        if p < self.anchor {
                            self.anchor.1 += 1;
                        } else {
                            self.win.col += 1;
                        }
                    }
                }
                // Not found, or a word: extend to include the word.
                None => self.mouse_extend_word(self.mouse_orig),
            }
        }
        self.win.want_set = true;
    }

    /// The char at `p`, NUL at the end of its line.
    fn gch_at(&self, p: Pos) -> char {
        if p.1 < self.line_chars(p.0) {
            self.char_at(p)
        } else {
            '\0'
        }
    }

    fn mouse_drag(&mut self, x: usize, y: usize) {
        match self.drag {
            Some(Drag::Select {
                id,
                rect,
                anchor,
                clicks,
                orig,
                cell,
            }) if self.win.id == id => {
                let text = rect.h;
                // (The pointer may be past the right edge of the window: its cell goes on as a column of the text, `jump_to_mouse`.)
                let (cx, cy) = (
                    x.max(rect.x),
                    rect.y + self.mouse_scroll_past_edge(y as isize - rect.y as isize, text),
                );
                let (line, col) = self.pos_at(cx - rect.x, cy - rect.y);
                // With 'selection' old the cursor is not past the last char (`jump_to_mouse`).
                let past = usize::from(self.buf.opts.selection != super::options::Selection::Old);
                let col = col.min((self.line_chars(line) + past).saturating_sub(1));
                // (A drag to another cell starts Visual mode even when the cursor stays, past the end of the line.)
                // (The press put the cursor on a char of the line: a pointer past its end on the cell of the press is the same place.)
                let moved = (line, col.min(self.line_chars(line).saturating_sub(1))) != anchor;
                let insert = self.mode == Mode::Insert;
                let can_visual = self.mouse_allows('v');
                let start_visual = if self.mode == Mode::Normal {
                    (moved || (x, y) != cell) && self.mouse_allows('n')
                } else if insert {
                    (moved || (x, y) != cell) && can_visual && self.mouse_allows('i')
                } else {
                    false
                };
                if start_visual {
                    // `jump_to_mouse` starts the area at the cursor before the drag (`old_cursor`), in Insert mode too; `do_mouse`
                    // then stuffs `Ctrl+O`, which leaves Insert with the area active.
                    self.anchor = if insert {
                        (self.win.line, self.win.col)
                    } else {
                        anchor
                    };
                    self.select = self.mouse_select();
                    if !insert {
                        self.mode = Mode::Visual(VKind::Char);
                    }
                }
                if matches!(self.mode, Mode::Visual(_)) || insert {
                    (self.win.line, self.win.col, self.win.want_set) = (line, col, true);
                    (self.win.want_col, self.win.want_set) =
                        (self.mouse_vcol_rel(cx - rect.x, cy - rect.y), false);
                    // After a double click a drag goes on by words.
                    if clicks == 2 && matches!(self.mode, Mode::Visual(_)) {
                        self.mouse_extend_word(orig);
                    }
                }
                if start_visual && insert {
                    self.ins_ctrl_o(None, Some(VKind::Char));
                    if clicks == 2 {
                        self.mouse_extend_word(orig);
                    }
                }
            }
            // `jump_to_mouse`: the status row or the separator moves to the row or column of the mouse (`win_drag_status_line`,
            // `win_drag_vsep_line`).
            Some(Drag::Height(id)) => {
                if let Some(&(_, r)) = self.win_rects().iter().find(|(i, _)| *i == id) {
                    let status = r.y + r.h - 1;
                    self.win_drag(id, false, y as isize - status as isize);
                }
            }
            Some(Drag::Width(id)) => {
                if let Some(&(_, r)) = self.win_rects().iter().find(|(i, _)| *i == id) {
                    self.win_drag(id, true, x as isize - (r.x + r.w) as isize);
                }
            }
            _ => {}
        }
    }

    fn mouse_scroll(&mut self, kind: MouseEventKind, fast: bool, x: usize, y: usize) {
        // The wheel over the completion menu moves its selection.
        if self.wild.as_ref().is_some_and(|w| w.menu) {
            if self.mouse_allows('c')
                && self
                    .menu_hit
                    .iter()
                    .any(|h| h.0 == y && (h.1..h.2).contains(&x))
            {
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
        // The place is `mouse_cell` now (`mouse_event`).
        let n = [
            MouseEventKind::ScrollUp,
            MouseEventKind::ScrollDown,
            MouseEventKind::ScrollLeft,
            MouseEventKind::ScrollRight,
        ]
        .iter()
        .position(|&k| k == kind)
        .unwrap_or(0) as u8;
        self.wheel_key(n + if fast { 4 } else { 0 });
    }

    /// A click on an item of the completion menu of the command line completes with it.
    fn mouse_menu(&mut self, x: usize, y: usize) {
        if self.wild.as_ref().is_some_and(|w| w.menu)
            && let Some(&(_, _, _, idx)) = self
                .menu_hit
                .iter()
                .find(|h| h.0 == y && (h.1..h.2).contains(&x))
        {
            if let Some(w) = &mut self.wild {
                w.sel = Some(idx);
            }
            self.wild_apply();
            self.wild = None;
        }
    }
}

/// The part of a window a cell belongs to.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(super) enum Part {
    Text,
    Winbar,
    Status,
    Bar,
}

fn is_scroll(k: MouseEventKind) -> bool {
    matches!(
        k,
        MouseEventKind::ScrollUp
            | MouseEventKind::ScrollDown
            | MouseEventKind::ScrollLeft
            | MouseEventKind::ScrollRight
    )
}

/// `nvim_input()` (`input_enqueue`): the keys go to the input buffer, read after the typeahead. An invalid `<...>` is skipped, an
/// incomplete one stops the parse; a mouse key may be followed by `<col,row>` (its place, clamped to the screen); its clicks are
/// counted (`handle_mouse_event`). A `Ctrl-C` drops what is queued up to it and interrupts (`process_ctrl_c`). Returns the bytes
/// taken.
pub(in crate::editor) fn f_nvim_input(e: &mut Editor, a: &[Value]) -> Value {
    use super::mapping::MKey;
    let Value::Str(keys) = &a[0] else {
        e.error(
            "E5555: API call: Wrong type for argument 1 when calling nvim_input, expecting String",
        );
        return Value::Int(0);
    };
    let keys = keys.to_string();
    if !keys.is_empty() {
        e.user_active();
    }
    e.vim_suspend_resume(false);
    let old = e.pending_input.len();
    let mut p = 0;
    while p < keys.len() {
        let rest = &keys[p..];
        if let Ok(Some((code, mut mods, len))) = super::script::parse_key_name(rest, false) {
            p += len;
            let Some(mut key) = super::getchar::event_of(MKey { code, mods }) else {
                continue;
            };
            if let Some((kind, ..)) = mouse_kind(key) {
                // `<col,row>`: the place of the mouse.
                let t = &keys[p..];
                if let Some(end) = t.strip_prefix('<').and_then(|t| t.find('>'))
                    && let Some((c, r)) = t[1..=end].split_once(',')
                    && let (Ok(c), Ok(r)) =
                        (c.trim_start().parse::<i64>(), r.trim_start().parse::<i64>())
                {
                    if c >= 0 && r >= 0 {
                        let c = (c as usize).min(e.screen.w.saturating_sub(1));
                        let r = (r as usize).min(e.term_rows.saturating_sub(1));
                        e.mouse_cell = (c, r);
                    }
                    p += end + 2;
                }
                if !matches!(
                    kind,
                    Some(
                        MouseEventKind::ScrollUp
                            | MouseEventKind::ScrollDown
                            | MouseEventKind::ScrollLeft
                            | MouseEventKind::ScrollRight
                    )
                ) {
                    let (x, y) = e.mouse_place();
                    let one = super::getchar::event_of(MKey {
                        code,
                        mods: mods & !0x60,
                    })
                    .map_or(key.code, |k| k.code);
                    let Some(n) = e.multiclick(one, (x as u16, y as u16), Instant::now()) else {
                        continue;
                    };
                    mods |= u32::from(n - 1) << 5;
                    key = super::getchar::event_of(MKey { code, mods }).unwrap_or(key);
                }
            }
            e.pending_input.push_back(crate::input::InEvent::Key(key));
            continue;
        }
        if rest.starts_with('<') {
            // Invalid: skipped up to the `>`; incomplete: not taken.
            match rest.find('>') {
                Some(i) => p += i + 1,
                None => break,
            }
            continue;
        }
        let c = rest.chars().next().expect("not at the end");
        e.pending_input
            .push_back(crate::input::InEvent::Key(super::parse::char_key(c)));
        p += c.len_utf8();
    }
    // `process_ctrl_c`: the last Ctrl-C among the new keys.
    let is_ctrl_c = |k: &crate::input::InEvent| {
        matches!(k, crate::input::InEvent::Key(k) if matches!(k.code, crate::keys::KeyCode::Char('c' | 'C'))
            && k.modifiers == crate::keys::KeyModifiers::CONTROL)
    };
    if let Some(i) = (old..e.pending_input.len())
        .rev()
        .find(|&i| is_ctrl_c(&e.pending_input[i]))
    {
        e.pending_input.drain(..=i);
        e.got_int = true;
    }
    Value::Int(p as i64)
}

/// `is_mouse_key`: a button, drag, release, move or wheel key.
/// The screen row of a left button press that `key` is (`K_LEFTMOUSE` of `getcmdline` for a number prompt: `mouse_row`).
impl Editor {
    pub(super) fn left_click_row(&self, key: crate::keys::KeyEvent) -> Option<usize> {
        match mouse_kind(key)? {
            (Some(MouseEventKind::Down(MouseButton::Left)), _, _) => Some(self.mouse_place().1),
            _ => None,
        }
    }
}

pub(super) fn is_mouse_key(key: crate::keys::KeyEvent) -> bool {
    mouse_kind(key).is_some()
}

/// `K_MOUSEMOVE`.
pub(super) fn is_mouse_move(key: crate::keys::KeyEvent) -> bool {
    matches!(mouse_kind(key), Some((Some(MouseEventKind::Moved), ..)))
}

/// The key of a mouse event (`<LeftMouse>`, `<S-ScrollWheelUp>`, `<MouseMove>`...): a wheel key of `parse.rs` or a `MOUSE_KEY` one.
fn mouse_key(ev: MouseEvent, clicks: u8) -> crate::keys::KeyEvent {
    use super::getchar::MOUSE_KEY;
    use crate::keys::{KeyCode, KeyEvent, KeyModifiers as M};
    let wheel = |d: u8| {
        let m = if ev.modifiers.contains(M::SHIFT) {
            1
        } else if ev.modifiers.contains(M::CONTROL) {
            2
        } else {
            0
        };
        KeyEvent::new(
            KeyCode::Function(super::parse::WHEEL_KEY + 4 * m + d),
            ev.modifiers & M::ALT,
        )
    };
    let button = |b: MouseButton| match b {
        MouseButton::Left => 0,
        MouseButton::Middle => 3,
        MouseButton::Right => 6,
    };
    let n = match ev.kind {
        MouseEventKind::ScrollUp => return wheel(0),
        MouseEventKind::ScrollDown => return wheel(1),
        MouseEventKind::ScrollLeft => return wheel(2),
        MouseEventKind::ScrollRight => return wheel(3),
        MouseEventKind::Down(b) => button(b),
        MouseEventKind::Drag(b) => button(b) + 1,
        MouseEventKind::Up(b) => button(b) + 2,
        MouseEventKind::Moved => 15,
    } + 16 * (clicks - 1);
    KeyEvent::new(
        KeyCode::Function(MOUSE_KEY + n),
        ev.modifiers & (M::SHIFT | M::CONTROL | M::ALT | M::META),
    )
}

/// `X1Mouse`, `X2Mouse` and their drags and releases: 0 for a press, 1 a drag, 2 a release.
fn x_button(key: crate::keys::KeyEvent) -> Option<u8> {
    let crate::keys::KeyCode::Function(n) = key.code else {
        return None;
    };
    let n = n.checked_sub(super::getchar::MOUSE_KEY)?;
    (n < 64 && (9..15).contains(&(n % 16))).then(|| (n % 16 - 9) % 3)
}

/// The event kind, modifiers and clicks of a mouse key; `None` for a kind with no event (`X1Mouse`...).
fn mouse_kind(
    key: crate::keys::KeyEvent,
) -> Option<(Option<MouseEventKind>, crate::keys::KeyModifiers, usize)> {
    use super::getchar::MOUSE_KEY;
    use super::parse::WHEEL_KEY;
    use crate::keys::{KeyCode, KeyModifiers as M};
    let KeyCode::Function(n) = key.code else {
        return None;
    };
    if (WHEEL_KEY..WHEEL_KEY + 12).contains(&n) {
        let i = n - WHEEL_KEY;
        let kind = [
            MouseEventKind::ScrollUp,
            MouseEventKind::ScrollDown,
            MouseEventKind::ScrollLeft,
            MouseEventKind::ScrollRight,
        ][usize::from(i % 4)];
        let mods = [M::NONE, M::SHIFT, M::CONTROL][usize::from(i / 4)];
        return Some((Some(kind), key.modifiers | mods, 1));
    }
    if !(MOUSE_KEY..MOUSE_KEY + 64).contains(&n) {
        return None;
    }
    let b = [MouseButton::Left, MouseButton::Middle, MouseButton::Right];
    let i = usize::from((n - MOUSE_KEY) % 16);
    let kind = match i {
        15 => Some(MouseEventKind::Moved),
        0..=8 => Some([
            MouseEventKind::Down,
            MouseEventKind::Drag,
            MouseEventKind::Up,
        ][i % 3](b[i / 3])),
        _ => None,
    };
    Some((kind, key.modifiers, usize::from((n - MOUSE_KEY) / 16) + 1))
}
