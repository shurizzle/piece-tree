//! The builtins that read and write the lines of a buffer: ports of `eval/buffer.c` (`set_buffer_lines`,
//! `get_buffer_lines`, `change_other_buffer_prepare`).

use super::{
    Value,
    funcs::{int, tv_get_lnum},
};
use crate::editor::Editor;

/// `tv_get_lnum_buf`: `$` is the last line of `buf`, anything else a Number.
pub(super) fn tv_get_lnum_buf(e: &mut Editor, v: &Value, buf: Option<usize>) -> i64 {
    if let (Value::Str(s), Some(b)) = (v, buf)
        && &**s == "$"
    {
        return e.buffer(b).map_or(0, |b| b.doc.text().line_count() as i64);
    }
    i64::from(e.nr_chk(v).unwrap_or(-1) as i32)
}

/// The mark that stands for the place a buffer without a window remembers (`with_buffer`).
const REMEMBER: char = '\u{1}';

impl Editor {
    /// `one_adjust_nodel` of the remembered place for lines `first..=last` (0-based) that go (`delta` is none: a deleted range, the
    /// place goes to the line before it) or for lines added before `first` (`delta` lines).
    fn adjust_remember(&mut self, first: usize, last: usize, delta: Option<isize>, after: isize) {
        let Some(m) = self.buf.marks.get_mut(&REMEMBER) else {
            return;
        };
        if m.line >= first && m.line <= last {
            m.line = match delta {
                None => {
                    // The place of a line that is gone is the one before it, at the start of the line.
                    m.col = 0;
                    first.saturating_sub(1)
                }
                Some(d) => m.line.saturating_add_signed(d),
            };
        } else if after != 0 && m.line > last {
            m.line = m.line.saturating_add_signed(after);
        }
    }

    /// The autocommand window, made the first time it is needed (`win_alloc_aucmd_win`).
    pub(in crate::editor) fn aucmd_win_get(&mut self) -> usize {
        if let Some(a) = self.aucmd_win {
            return a;
        }
        self.qf_aucmd_win_alloc();
        self.next_win += 1;
        *self.aucmd_win.insert(self.next_win)
    }

    /// `change_other_buffer_prepare` / `_restore` around `f` (`aucmd_prepbuf` / `aucmd_restbuf`): the buffer is the current one
    /// while it runs, in a window that shows it, else in the autocommand window, so marks, the undo header and the cursor of that
    /// buffer follow the change.
    pub(in crate::editor) fn with_buffer<R>(
        &mut self,
        id: usize,
        f: impl FnOnce(&mut Self) -> R,
    ) -> R {
        if id == self.buf.id {
            return f(self);
        }
        // A window of the current tab page that shows it (`FOR_ALL_WINDOWS_IN_TAB(wp, curtab)`).
        // `ctx_switch`: `_ctx_did_chdir` starts again; `ctx_restore` adds the outer one back.
        let outer_did_chdir = std::mem::take(&mut self.ctx_did_chdir);
        if let Some(w) = self.win_list().into_iter().find(|&w| self.win_buf(w) == id) {
            // 'autochdir' overrides `:bcd` (`ctx_switch_win`).
            let entered = if self.buf.opts.autochdir {
                None
            } else {
                self.bufcwd_enter(id)
            };
            let r = self.with_window(w, f);
            // `ctx_dirs_restore` without a kept directory: the global directory comes back unless a directory was changed.
            if !self.ctx_did_chdir
                && let Some((_, saved, _)) = &entered
            {
                self.globaldir = saved.clone();
            }
            self.bufcwd_leave(&entered);
            // `ctx_restore`: the restored context's own directory after an explicit change.
            if self.ctx_did_chdir {
                self.update_cwd(true);
            }
            self.ctx_did_chdir |= outer_did_chdir;
            return r;
        }
        let aw = self.aucmd_win_get();
        // The window starts at the first line with the options of the current window (`aucmd_prepbuf`).
        let mut w = crate::editor::windows::Window::new(aw, id);
        (w.opts, w.all_opts) = (self.win.opts.clone(), self.win.all_opts.clone());
        // `win_alloc_aucmd_win`: `RESET_BINDING`.
        (w.opts.scrollbind, w.opts.cursorbind) = (false, false);
        self.windows.push(w);
        // `aucmd_prepbuf`: no local directory of the tab page and no global one while it runs, so entering it changes nothing.
        let saved_dirs = (self.tp_localdir.take(), self.globaldir.take());
        // 'autochdir' overrides `:bcd` (`ctx_switch_win`).
        let entered = if self.buf.opts.autochdir {
            None
        } else {
            self.bufcwd_enter(id)
        };
        let mut aw_localdir = false;
        let r = self.with_window(aw, |e| {
            // The place the buffer remembers for a window follows the edits as a mark does and is read back from it.
            let (l0, c0) = e.pos_of(e.buf.doc.text().floor_char_boundary(e.buf.last));
            // A buffer no window has been in remembers no place (line 0): it stays so.
            let remembered = e.buf.wininfo.first().is_some_and(|w| w.lnum > 0);
            if remembered {
                e.put_mark(REMEMBER, l0, c0);
            }
            let r = f(e);
            // The autocommands went to another window (`:split`, `CTRL-W w`): back to this one, which is restored from.
            if e.win.id != aw && e.windows.iter().any(|w| w.id == aw) {
                e.park_and_take(aw);
            }
            aw_localdir = e.win.localdir.is_some();
            let m = e.buf.marks.remove(&REMEMBER);
            if remembered && e.buf.id == id {
                let line = m
                    .map_or(e.line_count() - 1, |m| m.line)
                    .min(e.line_count() - 1);
                // `check_cursor_col`: a column past the end of the line goes to its last char.
                let col = m.map_or(0, |m| e.buf.doc.text().line(line).len().min(m.col));
                let (col, n) = (
                    e.pos_of(e.buf.doc.text().line_to_offset(line) + col).1,
                    e.line_chars(line),
                );
                e.buf.last = e.offset_of((line, col.min(n.saturating_sub(1))));
            }
            r
        });
        self.windows.retain(|w| w.id != aw);
        // `ctx_localdirs_restore` with `persist`: a tab page directory set while it ran stays; the directory entered is left, then
        // the one of the context in effect is applied after a change or a `:lcd` of the autocommand window.
        let did_chdir = self.ctx_did_chdir;
        let (saved_tp, saved_global) = saved_dirs;
        if self.tp_localdir.is_none() {
            self.tp_localdir = saved_tp;
        }
        self.bufcwd_leave(&entered);
        if did_chdir || aw_localdir {
            self.update_cwd(true);
        }
        // The global directory a change made while it ran (the directory before the switch, `post_chdir`) is kept.
        if !(did_chdir && saved_global.is_none() && self.globaldir.is_some()) {
            self.globaldir = saved_global;
        }
        self.ctx_did_chdir |= outer_did_chdir;
        r
    }

    /// `ctx_bufcwd_enter`: the `:bcd` directory of buffer `id` is entered while it is the current one in a switched context, without
    /// `DirChanged`. Gives what `bufcwd_leave` needs: the directory before, the global one and the one entered.
    fn bufcwd_enter(&mut self, id: usize) -> Option<(String, Option<String>, String)> {
        let dir = self.buffer(id)?.localdir.clone()?;
        let cwd = crate::editor::buffers::cwd()?;
        if cwd == dir {
            return None;
        }
        let saved = self.globaldir.clone();
        if self.globaldir.is_none() {
            self.globaldir = Some(cwd.clone());
        }
        let _ = std::env::set_current_dir(&dir);
        crate::editor::buffers::forget_cwd();
        self.shorten_fnames();
        Some((cwd, saved, dir))
    }

    /// The end of `ctx_bufcwd_enter` (`ctx_dirs_restore`, `ctx_localdirs_restore`): back to the directory before, unless a directory
    /// was changed while switched (`_ctx_did_chdir`) and the process is not in the one entered.
    fn bufcwd_leave(&mut self, entered: &Option<(String, Option<String>, String)>) {
        let Some((cwd, _, dir)) = entered else { return };
        if self.ctx_did_chdir && crate::editor::buffers::cwd().as_deref() != Some(dir.as_str()) {
            return;
        }
        let _ = std::env::set_current_dir(cwd);
        crate::editor::buffers::forget_cwd();
        self.shorten_fnames();
    }

    /// `set_buffer_lines`: sets (or appends after) line `lnum` of `buf` to `lines`; 0 is OK, 1 is FAIL.
    pub(in crate::editor) fn set_buffer_lines(
        &mut self,
        buf: usize,
        lnum_arg: i64,
        append: bool,
        lines: &Value,
    ) -> i64 {
        let lnum = lnum_arg + i64::from(append);
        let Some(b) = self.buffer(buf) else { return 1 };
        if (buf != self.buf.id && b.unloaded) || lnum < 1 {
            return 1;
        }
        let items: Vec<Value> = match lines {
            Value::List(l) => {
                let v = l.borrow().iter().cloned().collect::<Vec<_>>();
                if v.is_empty() {
                    // Nothing to append always succeeds.
                    return 0;
                }
                v
            }
            v => vec![v.clone()],
        };
        let one = !matches!(lines, Value::List(_));
        // `typval_tostring(tv, false)`: a String as it is, anything else as `string()` shows it.
        let strings: Vec<String> = items
            .iter()
            .map(|v| match v {
                Value::Str(s) => s.to_string(),
                v => v.encode(super::value::Enc::String).0,
            })
            // A line break in a String is stored as the NUL of the buffer (`ml_replace` takes NL for NUL).
            .map(|s| s.replace('\n', "\0"))
            .collect();
        self.with_buffer(buf, |e| {
            let append_lnum = if append {
                lnum as usize - 1
            } else {
                e.line_count()
            };
            let (mut lnum, mut ret, mut added) = (lnum, 1, 0usize);
            let (tick0, mut replaced) = (e.buf.changedtick, 0u64);
            // The lines that go below the last one are put in together: `appended_lines_mark` is called once for all of them.
            let mut pending: Vec<&str> = Vec::new();
            let mut first_idx = 0;
            for line in &strings {
                ret = 1;
                if lnum > (e.line_count() + added) as i64 + 1 {
                    break;
                }
                let idx = lnum as usize - 1;
                if !append && lnum <= e.line_count() as i64 {
                    // An existing line is replaced.
                    if e.u_savecommon(idx, idx + 2, idx + 2) {
                        let start = e.buf.doc.text().line_to_offset(idx);
                        let end = e.line_end_offset(idx);
                        e.edit_replace(start..end, line);
                        // `ml_replace` clears `ML_EMPTY`, even when the new line is empty.
                        e.buf.undo.empty = false;
                        // `changed_bytes(lnum, 0)`.
                        e.set_dot(start);
                        replaced += 1;
                        if e.win.line == idx {
                            e.clamp_normal();
                        }
                        ret = 0;
                    }
                } else if added > 0 || e.u_save(idx, idx + 1) {
                    if added == 0 {
                        first_idx = idx;
                    }
                    added += 1;
                    pending.push(line);
                    ret = 0;
                }
                if one {
                    break;
                }
                lnum += 1;
            }
            if !pending.is_empty() {
                if first_idx >= e.line_count() {
                    let end = e.buf.doc.text().len();
                    // `appended_lines_mark`: lines below the last one.
                    e.marks_below = true;
                    e.edit_insert(end, &format!("\n{}", pending.join("\n")));
                    e.marks_below = false;
                } else {
                    let start = e.buf.doc.text().line_to_offset(first_idx);
                    e.edit_insert(start, &format!("{}\n", pending.join("\n")));
                }
            }
            // `inserted_bytes` counts once per replaced line, `appended_lines_mark` once for all the appended ones.
            e.buf.changedtick = tick0 + replaced + u64::from(added > 0);
            if added > 0 {
                // `appended_lines_mark` moved the marks; a cursor below the new lines goes with the text.
                let first = lnum_arg.max(0) as usize + usize::from(!append);
                let at = if append {
                    lnum_arg as usize
                } else {
                    first.saturating_sub(1)
                };
                // `appended_lines_mark` -> `changed_lines(append_lnum + 1, 0, ..)`.
                let off = e
                    .buf
                    .doc
                    .text()
                    .line_to_offset(append_lnum.min(e.line_count() - 1));
                e.set_dot(off);
                if e.win.line >= at && append {
                    e.win.line += added;
                }
                // `mark_adjust` also moves the cursor lines the buffer remembers for the windows that left it.
                if append {
                    e.adjust_remember(append_lnum, usize::MAX, Some(added as isize), 0);
                }
                e.clamp_normal();
            }
            ret
        })
    }

    /// `get_buffer_lines`: lines `start..=end` of `buf` as a List, or line `start` as a String.
    fn get_buffer_lines(&self, buf: Option<usize>, start: i64, end: i64, retlist: bool) -> Value {
        let empty = || {
            if retlist {
                Value::list(Vec::new())
            } else {
                Value::Str(String::new().into())
            }
        };
        let Some(b) = buf.and_then(|b| self.buffer(b)).filter(|b| !b.unloaded) else {
            return empty();
        };
        if start < 0 || end < start {
            return empty();
        }
        let text = b.doc.text();
        let count = text.line_count() as i64;
        // A NUL of the buffer is a line break to a script.
        let line = |n: i64| text.line(n as usize - 1).replace('\0', "\n");
        if retlist {
            let (s, en) = (start.max(1), end.min(count));
            return Value::list((s..=en).map(|n| Value::Str(line(n).into())).collect());
        }
        if (1..=count).contains(&start) {
            Value::Str(line(start).into())
        } else {
            empty()
        }
    }
}

pub(super) fn f_setline(e: &mut Editor, a: &[Value]) -> Value {
    if e.scripts.textlock > 0 {
        e.error("E565: Not allowed to change text or change window");
        return int(1);
    }
    let before = e.scripts.emsg_count;
    let lnum = tv_get_lnum(e, &a[0]);
    if e.scripts.emsg_count != before {
        return int(1);
    }
    let id = e.buf.id;
    int(e.set_buffer_lines(id, lnum, false, &a[1]))
}

pub(super) fn f_append(e: &mut Editor, a: &[Value]) -> Value {
    if e.scripts.textlock > 0 {
        e.error("E565: Not allowed to change text or change window");
        return int(1);
    }
    let before = e.scripts.emsg_count;
    let lnum = tv_get_lnum(e, &a[0]);
    if e.scripts.emsg_count != before {
        return int(1);
    }
    let id = e.buf.id;
    int(e.set_buffer_lines(id, lnum, true, &a[1]))
}

/// `buf_set_append_line`.
fn buf_set_append_line(e: &mut Editor, a: &[Value], append: bool) -> Value {
    let before = e.scripts.emsg_count;
    let Some(buf) = e.tv_get_buf(&a[0]) else {
        return int(1);
    };
    let lnum = tv_get_lnum_buf(e, &a[1], Some(buf));
    if e.scripts.emsg_count != before {
        return int(1);
    }
    int(e.set_buffer_lines(buf, lnum, append, &a[2]))
}

pub(super) fn f_setbufline(e: &mut Editor, a: &[Value]) -> Value {
    buf_set_append_line(e, a, false)
}

pub(super) fn f_appendbufline(e: &mut Editor, a: &[Value]) -> Value {
    buf_set_append_line(e, a, true)
}

/// `tv_get_buf_from_arg`: the type is checked (an error is given), the buffer is looked up without messages.
fn buf_from_arg(e: &mut Editor, v: &Value) -> Option<usize> {
    if !super::funcs::check_str_or_nr(e, v) {
        return None;
    }
    e.tv_get_buf(v)
}

fn getbufline(e: &mut Editor, a: &[Value], retlist: bool) -> Value {
    let before = e.scripts.emsg_count;
    let buf = buf_from_arg(e, &a[0]);
    // Without a buffer the lines are not looked at (an empty result).
    let (mut lnum, mut end) = (1, 1);
    if buf.is_some() {
        lnum = tv_get_lnum_buf(e, &a[1], buf);
        if e.scripts.emsg_count != before {
            return int(0);
        }
        end = match a.get(2) {
            None => lnum,
            Some(v) => tv_get_lnum_buf(e, v, buf),
        };
    }
    e.get_buffer_lines(buf, lnum, end, retlist)
}

pub(super) fn f_getbufline(e: &mut Editor, a: &[Value]) -> Value {
    getbufline(e, a, true)
}

pub(super) fn f_getbufoneline(e: &mut Editor, a: &[Value]) -> Value {
    getbufline(e, a, false)
}

/// `deletebufline(buf, first [, last])`: 0 when the lines are gone.
pub(super) fn f_deletebufline(e: &mut Editor, a: &[Value]) -> Value {
    let before = e.scripts.emsg_count;
    let Some(buf) = e.tv_get_buf(&a[0]) else {
        return int(1);
    };
    let first = tv_get_lnum_buf(e, &a[1], Some(buf));
    if e.scripts.emsg_count != before {
        return int(1);
    }
    let last = match a.get(2) {
        None => first,
        Some(v) => tv_get_lnum_buf(e, v, Some(buf)),
    };
    let Some(b) = e.buffer(buf) else {
        return int(1);
    };
    let count = b.doc.text().line_count() as i64;
    if (buf != e.buf.id && b.unloaded) || first < 1 || first > count || last < first {
        return int(1);
    }
    let last = last.min(count);
    e.with_buffer(buf, |e| {
        let (f, l) = (first as usize - 1, last as usize - 1);
        // `u_save(first - 1, last + 1)`.
        if !e.u_save(f, l + 2) {
            return int(1);
        }
        let all = l + 1 >= e.line_count();
        let start = e.buf.doc.text().line_to_offset(f);
        let end = if all {
            e.buf.doc.text().len()
        } else {
            e.buf.doc.text().line_to_offset(l + 1)
        };
        // Deleting through the last line takes the line break before the first one with it.
        let start = if all && f > 0 {
            e.buf.doc.text().line_end(f - 1)
        } else {
            start
        };
        let emptied = start == end && all && f == 0;
        e.edit_delete(start..end);
        if emptied {
            e.sign_empty_line_deleted();
        }
        let n = l - f + 1;
        // `deleted_lines_mark`: `'.` on the first line gone; the remembered place moves as a mark that is not deleted.
        e.adjust_remember(f, l, None, -(n as isize));
        if all && f == 0 {
            // `ml_delete` of the last line leaves the buffer `ML_EMPTY`: an undo counts the lines it brings back.
            e.buf.undo.empty = true;
        }
        // `changed_lines(first, 0, ..)`: the line `first` even when the lines that were below it are gone.
        e.put_mark('.', f, 0);
        e.add_change();
        e.dot_set = true;
        if e.win.line > l {
            e.win.line -= n;
        } else if e.win.line > f {
            e.win.line = f;
        }
        let lines = e.line_count();
        e.win.line = e.win.line.min(lines - 1);
        e.clamp_normal();
        int(0)
    })
}
