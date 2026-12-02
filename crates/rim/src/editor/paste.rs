//! Bracketed paste (`vim.paste` of Neovim's runtime, in one piece): the text goes in as it is, with no mappings, abbreviations,
//! 'autoindent' or 'textwidth', as a single change.

use super::{Editor, Mode, VKind, Reg, RegKind};
use std::mem;
use crate::keys::{KeyCode, KeyEvent};

impl Editor {
    /// What the terminal pasted. Command line: its first line, control characters as typed after `Ctrl+V`. Insert and Replace mode:
    /// the text at the cursor, which ends after it. Normal mode: put after the cursor, as `p` of characters, ending on its last
    /// character. Visual mode: the selection is deleted first and the text takes its place. Any other mode ignores it.
    pub fn paste_text(&mut self, text: &str) {
        if self.msgs.hint {
            self.msgs.clear();
        }
        // `readfile()`-style lines: `\r\n` and `\r` end one too; the text of a final newline makes a last empty line.
        let text = text.replace("\r\n", "\n").replace('\r', "\n");
        match self.mode {
            Mode::Command(_) | Mode::Search(_) | Mode::Expr(_) => {
                let first = text.split('\n').next().unwrap_or("");
                if !first.is_empty() {
                    self.line_insert(first);
                }
            }
            Mode::Insert => self.paste_insert(&text),
            Mode::Normal => self.paste_put(&text, true),
            Mode::Visual(kind) => {
                let (a, b) = (self.anchor, (self.win.line, self.win.col));
                let start = a.min(b);
                self.key(KeyEvent::from(KeyCode::Char('d')));
                if !matches!(self.mode, Mode::Normal) {
                    return;
                }
                if kind == VKind::Line && self.win.line < start.0 {
                    // The lines were the last ones: a new empty line to take the text.
                    self.paste_reg(Reg { text: "\n".into(), kind: RegKind::Line }, true, 1);
                }
                let after = kind != VKind::Line && self.win.col < start.1;
                self.paste_put(&text, after);
            }
            Mode::Confirm => {}
        }
    }

    fn paste_insert(&mut self, text: &str) {
        if self.replacing.is_some() {
            // `vim.paste` in Replace mode: the line from the cursor on takes the text, which overwrites as many bytes as it has (newlines
            // not counted) and splits the line where it has line breaks; the cursor stays.
            if mem::take(&mut self.ins_need_undo) {
                self.u_save_cursor();
            }
            let (off, end) = (self.offset(), self.line_end_offset(self.win.line));
            let mut stop = (off + text.replace('\n', "").len()).min(end);
            while !self.buf.doc.text().is_char_boundary(stop) {
                stop += 1;
            }
            self.edit_replace(off..stop, text);
        } else {
            self.insert(text);
        }
    }

    /// `nvim_put(lines, 'c', after, false)` and then the cursor on the last character put.
    fn paste_put(&mut self, text: &str, after: bool) {
        if text.is_empty() {
            return;
        }
        self.paste_reg(Reg { text: text.into(), kind: RegKind::Char }, after, 1);
        if let Some(m) = self.mark_get(']') {
            let off = self.mark_offset(m);
            (self.win.line, self.win.col) = self.pos_of(off);
            self.win.want_set = true;
            self.clamp_normal();
        }
    }
}
