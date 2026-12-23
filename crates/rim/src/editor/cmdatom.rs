//! `input_cmdatom.c`: the user action in progress (`composite.open`, `composite.origin`), which `u_savecommon` reads for the
//! cursor an undo gives back (`atom_origin_pos`).
// shortcut: only the origin of the action is ported, not the atoms themselves nor the `CmdAtom` event (multicursor and
// `CmdAtom` autocommands need them), port `atom_capture_cmd`/`atom_push_raw` when rim fires `CmdAtom`.

use super::{Editor, Mode};

/// `CmdOrigin`: the buffer, the cursor and `b:changedtick` when the action began.
#[derive(Clone, Copy, Debug)]
pub(super) struct Origin {
    buf: usize,
    pos: (usize, usize),
    tick: u64,
}

impl Editor {
    /// `normal_execute` around `f`: a frame of a command of Normal mode (Visual and Operator-pending too); the toplevel one
    /// opens the action and resolves it at its end. A command line or an Insert session runs inside the frame that started it.
    pub(in crate::editor) fn atom_frame<R>(&mut self, f: impl FnOnce(&mut Self) -> R) -> R {
        let top = self.atom_depth == 0;
        if top && matches!(self.mode, Mode::Normal | Mode::Visual(_)) {
            self.atom_cmd_start();
        }
        self.atom_depth += 1;
        let r = f(self);
        self.atom_depth -= 1;
        if top {
            self.atom_cmd_end();
        }
        r
    }

    /// `atom_cmd_start` of a toplevel frame: the first command of an action opens it at the state before it.
    fn atom_cmd_start(&mut self) {
        if self.atom.is_none() {
            self.atom = Some(Origin {
                buf: self.buf.id,
                pos: (self.win.line, self.win.col),
                tick: self.buf.changedtick,
            });
        }
    }

    /// `atom_cmd_end` of a toplevel frame: the action is resolved when no key of a mapping or `:normal` waits
    /// (`typebuf_typed`), no operator is pending, Visual mode is off and Insert mode will not resume (`restart_edit`).
    fn atom_cmd_end(&mut self) {
        let typebuf_typed =
            !self.tb.iter().any(|t| t.mapped) && !(self.rest_mapped && !self.rest.is_empty());
        if typebuf_typed
            && self.mode == Mode::Normal
            && self.pending.is_empty()
            && self.insert_one.is_none()
        {
            self.atom = None;
        }
    }

    /// `atom_composite_abort`: a flush of a mapping's keys voids the action.
    pub(super) fn atom_abort(&mut self) {
        self.atom = None;
    }

    /// `atom_origin_pos`: where the action began when it is still in progress in this buffer and nothing changed it yet.
    pub(super) fn atom_origin_pos(&self) -> Option<(usize, usize)> {
        self.atom
            .filter(|o| o.buf == self.buf.id && o.tick == self.buf.changedtick)
            .map(|o| o.pos)
    }
}
