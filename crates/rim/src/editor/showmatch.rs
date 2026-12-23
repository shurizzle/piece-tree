//! `'showmatch'`: a closing bracket typed in Insert or Replace mode briefly moves the cursor to its match (`showmatch()` of `search.c`,
//! called by `ins_char_bytes` of `change.c`).

use super::{Editor, Mode};

impl Editor {
    /// `showmatch(c)`: `c` was just typed at byte offset `at`. When it closes a pair of 'matchpairs' and the match is on the screen, the
    /// cursor goes there for 'matchtime' tenths of a second, in the cursor shape of `sm`, with 'scrolloff' and 'sidescrolloff' at 0.
    pub(super) fn showmatch(&mut self, c: char, at: usize) {
        if self.mode != Mode::Insert || !self.buf.opts.showmatch {
            return;
        }
        // Only the closing char of a pair counts.
        let Some(open) = self.buf.opts.matchpairs.split(',').find_map(|p| {
            let mut chars = p.chars();
            let (open, _, close) = (chars.next()?, chars.next()?, chars.next()?);
            // With 'rightleft' the first char of a pair is the one that closes it.
            if self.win.opts.rightleft {
                (open == c).then_some(open)
            } else {
                (close == c).then_some(open)
            }
        }) else {
            return;
        };
        let _ = open;
        let here = self.pos_of(at);
        let Some((ml, mc, _)) = self.findmatch_at(here.0, self.line_byte(here.0, here.1)) else {
            // No match: beep.
            return self.vim_beep("showmatch");
        };
        let m = (ml, self.line_col(ml, mc));
        // Only a match that is on the screen is shown.
        self.comp_botline();
        if m.0 < self.win.top || m.0 as isize + 1 >= self.win.view.botline {
            return;
        }
        if !self.win.opts.wrap {
            let vcol = self.vcols_at(m).0;
            if vcol < self.win.left || vcol >= self.win.left + self.win.text_w {
                return;
            }
        }
        let saved = (self.win.line, self.win.col, self.win.want_set);
        self.showing_match = true;
        (self.win.line, self.win.col) = m;
        // A pause, unless 'cpoptions' has `m` (always) or a key is waiting.
        let tenths = self.buf.opts.matchtime.max(0) * 100;
        if self.buf.opts.cpoptions.contains('m') {
            self.do_sleep(tenths + 8);
        } else if self.peek_key.is_none() && self.rest.is_empty() {
            self.do_sleep(tenths + 9);
        }
        self.showing_match = false;
        (self.win.line, self.win.col, self.win.want_set) = saved;
    }
}
