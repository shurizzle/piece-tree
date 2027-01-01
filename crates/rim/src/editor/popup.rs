//! The pop-up menu (`pum_show_popupmenu` of `popupmenu.c`, `do_popup` of `mouse.c`): the `PopUp` menu of the mode, drawn at the pointer and
//! taking the keys and the mouse until it is closed. Neovim reads its events in a loop of its own; here the menu is a state that
//! `Editor::key` and `Editor::mouse` give their events to first.

use super::{
    Editor, Mode, VKind,
    menu::{self, Menu},
};
use crate::keys::{KeyCode, KeyEvent, KeyModifiers, MouseButton, MouseEvent, MouseEventKind};

/// `pum_position_at_mouse(20)`: the width of the menu that is worth putting at the pointer when it would not fit.
const MIN_WIDTH: usize = 20;

/// A menu that is open.
#[derive(Clone, Debug)]
pub(super) struct Popup {
    /// The `PopUp` menu: what it does is taken from it when an item is chosen.
    pub menu: Menu,
    /// The mode it was opened in, as the bit of `menu.rs`.
    pub mode: u32,
    /// What each row says; a separator is empty.
    pub items: Vec<String>,
    /// The row that is selected (`pum_selected`).
    pub sel: Option<usize>,
    /// The first row and column of the text (`pum_row`, `pum_col`).
    pub row: usize,
    pub col: usize,
    /// How many rows are shown (`pum_height`) and how wide the text is (`pum_width`).
    pub height: usize,
    pub width: usize,
    /// The columns of the whole menu, the space before the text included (`pum_left_col`, `pum_right_col`).
    pub left: usize,
    pub right: usize,
    /// In a `'rightleft'` window the menu is drawn from its right edge, the text of an item turned round, and the space before the text is on
    /// the right.
    pub rl: bool,
    pub extra_space: bool,
}

impl Popup {
    /// `pum_select_mouse_pos`: the row under the pointer is selected; a separator keeps what was selected, outside the menu nothing is.
    fn select_at(&mut self, x: usize, y: usize) {
        if x < self.left || x >= self.right || y < self.row || y >= self.row + self.height {
            self.sel = None;
        } else if !self.items[y - self.row].is_empty() {
            self.sel = Some(y - self.row);
        }
    }

    /// The keys `k`, Up and the wheel: the previous row that is not a separator.
    fn up(&mut self) {
        let mut sel = self.sel.map_or(-1, |s| s as i64);
        while sel > 0 {
            sel -= 1;
            if !self.items[sel as usize].is_empty() {
                break;
            }
        }
        self.sel = usize::try_from(sel).ok();
    }

    /// The keys `j`, Down and the wheel: the next one.
    fn down(&mut self) {
        let mut sel = self.sel.map_or(-1, |s| s as i64);
        while sel < self.items.len() as i64 - 1 {
            sel += 1;
            if !self.items[sel as usize].is_empty() {
                break;
            }
        }
        self.sel = usize::try_from(sel).ok();
    }
}

impl Editor {
    /// Whether the terminal has to tell where the pointer is without a button pressed: 'mousemoveevent', or an open menu that follows
    /// it (`pum_show_popupmenu` pretends 'mousemoveevent' is set while it is open).
    // shortcut: `<MouseMove>` goes through the mappings but no mode acts on it ('mousemoveevent' only asks for the moves), upgrade
    // with the `<MouseMove>` of `nv_mouse`/`ins_mouse` and the menus
    pub fn mouse_motion_wanted(&self) -> bool {
        self.popup.is_some() || self.buf.opts.mousemoveevent
    }

    /// `show_popupmenu`: opens the `PopUp` menu of the mode at the cell `(x, y)` of the screen.
    pub(super) fn show_popupmenu(&mut self, x: usize, y: usize) -> Result<(), String> {
        let Some(mode_idx) = self.menu_mode() else {
            return Ok(());
        };
        let chars = ["n", "v", "s", "o", "i", "c", "tl", "t"][mode_idx];
        // `apply_autocmds(EVENT_MENUPOPUP, mode, ..)`: Neovim's default autocommand, then the user's.
        self.menu_popup_event();
        let buf = self.buf.id;
        self.apply_autocmds(
            super::script::auevents::EVENT_MENUPOPUP,
            Some(chars),
            None,
            false,
            Some(buf),
        );
        let Some(menu) = self
            .menus
            .root
            .iter()
            .find(|m| m.name.starts_with("PopUp") && m.name[5..].starts_with(chars))
            .filter(|m| !m.children.is_empty())
        else {
            return Ok(());
        };
        self.open_popup(menu.clone(), 1 << mode_idx, x, y)
    }

    /// `:popup` (`ex_popup`): the menu of the name, at the cursor, or with `!` at the pointer.
    pub(super) fn ex_popup(&mut self, bang: bool, arg: &str) -> Result<(), String> {
        let menu = self.menus.find_submenu(arg)?.clone();
        let Some(mode_idx) = self.menu_mode() else {
            return Ok(());
        };
        let (x, y) = if bang {
            (
                self.mouse_cell.0.min(self.cols.saturating_sub(1)),
                self.mouse_cell.1.min(self.term_rows.saturating_sub(1)),
            )
        } else {
            self.cursor_screen_cell()
        };
        self.open_popup(menu, 1 << mode_idx, x, y)
    }

    /// `pum_show_popupmenu`: the rows the menu has in the mode, and where they go.
    fn open_popup(&mut self, menu: Menu, mode: u32, x: usize, y: usize) -> Result<(), String> {
        let items: Vec<String> = menu
            .children
            .iter()
            .filter_map(|m| {
                if menu::is_separator(&m.dname) {
                    Some(String::new())
                } else if m.modes & m.enabled & mode != 0 {
                    Some(m.dname.clone())
                } else {
                    None
                }
            })
            .collect();
        if items.is_empty() {
            return Err("E328: Menu only exists in another mode".into());
        }
        let size = items.len();
        let base = items
            .iter()
            .map(|s| super::render::str_width(s))
            .max()
            .unwrap_or(0);
        // `pum_position_at_mouse`: below the pointer when there is room, else above it.
        let (max_row, max_col) = (self.term_rows, self.cols);
        let mut height = size;
        let (row, above) = if max_row.saturating_sub(y) > size || max_row.saturating_sub(y) > y {
            let row = y + 1;
            height = height.min(max_row.saturating_sub(row));
            (row, false)
        } else if size > y {
            height = y;
            (0, true)
        } else {
            (y - size, true)
        };
        let _ = above;
        let rl = self.win.opts.rightleft;
        if rl {
            // `pum_position_at_mouse` with `pum_rl`: `col` is the right edge; the menu goes left of it.
            let col = if x + 1 >= base || x + 1 > MIN_WIDTH {
                x
            } else {
                base.min(MIN_WIDTH) - 1
            };
            let width = (col + 1).min(base + 1);
            // `pum_redraw`: a blank on the right of the text unless the menu ends at the right edge of the window.
            let win_end = self
                .win_rects()
                .iter()
                .find(|(id, _)| *id == self.win.id)
                .map_or(max_col, |(_, r)| r.x + r.w);
            let extra_space = col + 1 < win_end;
            let left = col + 1 - width;
            let right = left + width + usize::from(extra_space);
            self.popup = Some(Popup {
                menu,
                mode,
                items,
                sel: None,
                row,
                col,
                height,
                width,
                left,
                right,
                rl,
                extra_space,
            });
            return Ok(());
        }
        let col = if max_col.saturating_sub(x) >= base || max_col.saturating_sub(x) > MIN_WIDTH {
            x
        } else {
            max_col.saturating_sub(base.min(MIN_WIDTH))
        };
        let width = max_col.saturating_sub(col).min(base + 1);
        // A space before the text, unless it is in the first column.
        let left = col.saturating_sub(usize::from(col > 0));
        let right = left + width + usize::from(col > 0);
        self.popup = Some(Popup {
            menu,
            mode,
            items,
            sel: None,
            row,
            col,
            height,
            width,
            left,
            right,
            rl,
            extra_space: col > 0,
        });
        Ok(())
    }

    /// Where the cursor is on the screen: the column and the row.
    fn cursor_screen_cell(&self) -> (usize, usize) {
        let rects = self.win_rects();
        let (x, y) = rects
            .iter()
            .find(|(id, _)| *id == self.win.id)
            .map_or((0, 0), |(_, r)| (r.x, r.y));
        (
            x + self.win.wcol,
            (y as isize + self.win.wrow).max(0) as usize,
        )
    }

    /// `pum_execute_menu`: the item that is selected does what it does in the mode; the menu is closed first.
    fn popup_execute(&mut self) {
        let Some(p) = self.popup.take() else { return };
        let Some(sel) = p.sel else { return };
        // The row is the one of the items that are there in the mode: the separators too, as in the loop of `pum_show_popupmenu`.
        if let Some(m) = p
            .menu
            .children
            .iter()
            .filter(|m| m.modes & m.enabled & p.mode != 0)
            .nth(sel)
        {
            let m = m.clone();
            if let Err(e) = self.execute_menu(&m, None, true, None) {
                self.error(e);
            }
        }
    }

    /// A key while the menu is open: Esc and Ctrl-C close it, Enter chooses, `j`, `k` and the arrows move. True when it was used.
    pub(super) fn popup_key(&mut self, key: KeyEvent) -> bool {
        let Some(p) = self.popup.as_mut() else {
            return false;
        };
        let ctrl = key.modifiers.contains(KeyModifiers::CONTROL);
        match key.code {
            KeyCode::Escape => self.popup = None,
            KeyCode::Char('c') if ctrl => self.popup = None,
            KeyCode::Enter => self.popup_execute(),
            KeyCode::Char('j' | 'm') if ctrl => self.popup_execute(),
            KeyCode::Char('k') | KeyCode::Up if !ctrl => p.up(),
            KeyCode::Char('j') | KeyCode::Down if !ctrl => p.down(),
            _ => {}
        }
        true
    }

    /// A mouse event while the menu is open. False when it is not for the menu (a right button press moves it: the event goes on).
    pub(super) fn popup_mouse(&mut self, ev: MouseEvent) -> bool {
        let (x, y) = (usize::from(ev.column), usize::from(ev.row));
        let Some(p) = self.popup.as_mut() else {
            return false;
        };
        match ev.kind {
            MouseEventKind::Down(MouseButton::Right) => {
                self.popup = None;
                return false;
            }
            MouseEventKind::Drag(MouseButton::Left | MouseButton::Right)
            | MouseEventKind::Moved => p.select_at(x, y),
            MouseEventKind::Down(MouseButton::Left) | MouseEventKind::Up(MouseButton::Right) => {
                p.select_at(x, y);
                if p.sel.is_some() {
                    self.popup_execute();
                } else if ev.kind == MouseEventKind::Down(MouseButton::Left) {
                    self.popup = None;
                }
            }
            MouseEventKind::ScrollUp => p.up(),
            MouseEventKind::ScrollDown => p.down(),
            _ => {}
        }
        true
    }

    /// `do_popup`: the right button with a pop-up `'mousemodel'`. `popup_setpos` first puts the cursor under the pointer, or stops Visual mode, unless
    /// the pointer is in the area.
    pub(super) fn do_popup(&mut self, x: usize, y: usize) {
        let flag = match self.menu_mode() {
            Some(1) => 'v',
            Some(4) => 'i',
            Some(5) => 'c',
            _ => 'n',
        };
        if !self.mouse_allows(flag) {
            return;
        }
        if self.buf.opts.mousemodel == "popup_setpos" {
            let at = self.locate_text(x, y);
            let stop = match (&self.mode, at) {
                (Mode::Visual(kind), Some((id, pos))) if id == self.win.id => {
                    let (cur, vis) = ((self.win.line, self.win.col), self.anchor);
                    if *kind == VKind::Line {
                        (cur.0 <= vis.0 && (pos.0 < cur.0 || vis.0 < pos.0))
                            || (vis.0 < cur.0 && (pos.0 < vis.0 || cur.0 < pos.0))
                    } else if (cur <= vis && (pos < cur || vis < pos))
                        || (vis < cur && (pos < vis || cur < pos))
                    {
                        true
                    } else if *kind == VKind::Block {
                        let (left, right) =
                            self.getvcols((cur, self.win.coladd), (vis, self.anchor_add));
                        let vcol = self.mouse_vcol(x, y);
                        vcol < left || vcol > right
                    } else {
                        false
                    }
                }
                (Mode::Visual(_), _) => true,
                _ => true,
            };
            if stop {
                self.jump_to_mouse(x, y);
            }
        }
        if let Err(e) = self.show_popupmenu(x, y) {
            self.error(e);
        }
    }

    /// `jump_to_mouse(MOUSE_MAY_STOP_VIS)`: the cursor goes under the pointer (in its window) and Visual mode ends.
    fn jump_to_mouse(&mut self, x: usize, y: usize) {
        let Some((id, _)) = self.locate_text(x, y) else {
            self.end_visual_mode();
            return;
        };
        if id != self.win.id {
            self.end_visual_mode();
            self.win_enter(id);
            self.enforce_win_size();
        }
        if let Some((line, col)) = self.mouse_text_pos(x, y) {
            self.end_visual_mode();
            (self.win.line, self.win.col) = (line, col);
            if self.mode == Mode::Insert {
                self.win.col = col.min(self.line_chars(line));
            } else {
                self.clamp_normal();
            }
            // The column wanted is the cell under the pointer, even where the line ends before it (`w_curswant` of `jump_to_mouse`).
            (self.win.want_col, self.win.want_set) = (self.mouse_vcol(x, y), false);
        }
    }

    /// The window the pointer is in when it is on its text, and the position it is on there.
    fn locate_text(&self, x: usize, y: usize) -> Option<(usize, super::Pos)> {
        let (id, r, part) = self.locate(x, y)?;
        if !matches!(part, super::mouse::Part::Text) {
            return None;
        }
        if id == self.win.id {
            let row = y as isize - (r.y + self.above_of(id).max(0) as usize) as isize;
            return Some((id, self.pos_at_row(x.saturating_sub(r.x), row)));
        }
        // Another window: its text is not laid out here, the start of its line is close enough to tell it is not in an area.
        Some((id, (0, 0)))
    }
}
