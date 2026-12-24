//! The extmark functions of the API, ported from Neovim's `api/extmark.c`: `nvim_create_namespace()`, `nvim_get_namespaces()`,
//! `nvim_buf_set_extmark()`, `nvim_buf_get_extmarks()`, `nvim_buf_get_extmark_by_id()`, `nvim_buf_del_extmark()` and
//! `nvim_buf_clear_namespace()`, with the marks kept per buffer in the order of Neovim's mark tree.
//!
//! A mark follows the text with the rule of `marktree_splice` (`Buffer::extmarks_splice`: the same splices the signs get, see `sign.rs`): left
//! gravity stays at the start of an insert, right gravity goes after it, what was inside a deleted text collapses to its start.
//!
//! shortcut: virtual text and lines, signs, `spell`, `url`, `ui_watched`, `scoped` and the decoration providers are checked and dropped (a mark
//! with them is a mark without), `undo_restore` marks are not put back by an undo (they follow the splices that undo makes), `hl_group` colors
//! are combined with the syntax colors in the plane of the colors shown, upgrade with the drawing of those.

use super::usercmd::{api_bool, api_err, find_buffer, keydict};
use super::value::{DictMap, Value};
use crate::editor::Editor;

/// `DECOR_PRIORITY_BASE`.
pub(in crate::editor) const PRIORITY_BASE: i64 = 4096;

/// One chunk of virtual text (`VirtTextChunk`): `text` None is a group that only combines with the next chunk (an Array of groups), `hl` -1 is none.
#[derive(Clone, Debug, PartialEq)]
pub(in crate::editor) struct VChunk {
    pub text: Option<String>,
    pub hl: i64,
}

/// `VirtTextPos`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub(in crate::editor) enum VPos {
    Eol,
    EolRightAlign,
    Inline,
    Overlay,
    RightAlign,
    WinCol,
}

impl VPos {
    pub(in crate::editor) fn name(self) -> &'static str {
        [
            "eol",
            "eol_right_align",
            "inline",
            "overlay",
            "right_align",
            "win_col",
        ][self as usize]
    }
}

/// `DecorVirtText` of a text: where it goes and how it is drawn.
#[derive(Clone, Debug)]
pub(in crate::editor) struct VirtText {
    pub chunks: Vec<VChunk>,
    pub pos: VPos,
    /// `virt_text_win_col`.
    pub col: i64,
    pub hide: bool,
    pub repeat: bool,
    /// `HlMode`: 0 unknown (drawn as replace), 1 replace, 2 combine, 3 blend.
    pub hl_mode: u8,
}

/// `DecorVirtText` of virtual lines.
#[derive(Clone, Debug)]
pub(in crate::editor) struct VirtLines {
    pub lines: Vec<Vec<VChunk>>,
    pub above: bool,
    pub leftcol: bool,
    pub scroll: bool,
}

/// A mark: its start and its end when it is a range (`MTKey` and its pair).
#[derive(Clone, Debug)]
pub(in crate::editor) struct Extmark {
    pub ns: u32,
    pub id: u32,
    pub row: usize,
    pub col: usize,
    pub end: Option<(usize, usize)>,
    pub right_gravity: bool,
    pub end_right_gravity: bool,
    /// `hl_group`: its group number, 0 for none; the name it was given as is `hl_name`.
    pub hl: usize,
    pub hl_eol: bool,
    pub priority: i64,
    /// `conceal`: `Some(None)` is a mark that conceals without a char.
    pub conceal: Option<Option<char>>,
    pub conceal_lines: bool,
    pub no_undo: bool,
    pub invalidate: bool,
    /// `MT_FLAG_INVALID`: the whole range of an `invalidate` mark was deleted; it is kept and not drawn.
    pub invalid: bool,
    pub vt: Option<VirtText>,
    pub vl: Option<VirtLines>,
    /// Where its start and end keys are among the keys of the buffer (`marktree.c` keeps them in one sorted array): equal keys stay in this order.
    pub ord: [u32; 2],
}

/// The keys of `Dict(set_extmark)`.
const SET_KEYS: &[&str] = &[
    "id",
    "end_line",
    "end_row",
    "end_col",
    "hl_group",
    "virt_text",
    "virt_text_pos",
    "virt_text_win_col",
    "virt_text_hide",
    "virt_text_repeat_linebreak",
    "hl_eol",
    "hl_mode",
    "invalidate",
    "ephemeral",
    "priority",
    "right_gravity",
    "end_right_gravity",
    "virt_lines",
    "virt_lines_above",
    "virt_lines_leftcol",
    "virt_lines_overflow",
    "strict",
    "sign_text",
    "sign_hl_group",
    "number_hl_group",
    "line_hl_group",
    "cursorline_hl_group",
    "conceal",
    "conceal_lines",
    "spell",
    "ui_watched",
    "undo_restore",
    "url",
    "scoped",
    "_subpriority",
];

const MAXCOL: i64 = 0x7fff_ffff;

fn get<'a>(o: &'a [(String, Value)], k: &str) -> Option<&'a Value> {
    o.iter().find(|(n, _)| n == k).map(|(_, v)| v)
}

/// The type name `api_typename` gives.
fn typename(v: &Value) -> &'static str {
    match v {
        Value::Int(_) => "Integer",
        Value::Float(_) => "Float",
        Value::Str(_) => "String",
        Value::Bool(_) => "Boolean",
        Value::List(_) => "Array",
        Value::Dict(_) => "Dict",
        _ => "nil",
    }
}

fn int_of(v: &Value) -> Option<i64> {
    match v {
        Value::Int(n) => Some(*n),
        _ => None,
    }
}

/// A key that has to be an Integer, a String or a Boolean.
fn typed(o: &[(String, Value)]) -> Result<(), String> {
    for (k, v) in o {
        let want = match k.as_str() {
            "id"
            | "end_line"
            | "end_row"
            | "end_col"
            | "virt_text_win_col"
            | "priority"
            | "_subpriority"
            | "sign_hl_group"
            | "number_hl_group"
            | "line_hl_group"
            | "cursorline_hl_group" => "Integer",
            "virt_text_pos"
            | "hl_mode"
            | "virt_lines_overflow"
            | "sign_text"
            | "conceal"
            | "conceal_lines"
            | "url" => "String",
            "virt_text" | "virt_lines" => "Array",
            "hl_group" => "",
            _ => "Boolean",
        };
        let ok = match want {
            "Integer" => matches!(v, Value::Int(_)),
            "Array" => matches!(v, Value::List(_)),
            "String" => matches!(v, Value::Str(_)),
            "Boolean" => api_bool(k, v).is_ok(),
            _ => true,
        };
        if !ok {
            return Err(format!(
                "Invalid '{k}': expected {want}, got {}",
                typename(v)
            ));
        }
    }
    Ok(())
}

impl Editor {
    /// `ml_get_buf_len` of the line `row` (from 0) of buffer `b`.
    fn line_bytes(&self, b: usize, row: usize) -> i64 {
        self.buffer(b).map_or(0, |bf| bf.doc.text().line(row).len()) as i64
    }

    /// `ns_initialized`.
    fn ns_ok(&self, ns: i64) -> bool {
        ns >= 1 && ns < i64::from(self.ext_next_ns)
    }

    /// `object_to_hl_id`: a group by name or by number, 0 for none.
    pub(in crate::editor) fn hl_id_of(&mut self, v: &Value, what: &str) -> Result<usize, String> {
        match v {
            Value::Str(s) if s.is_empty() => Ok(0),
            Value::Str(s) => self.hl_groups.syn_check_group_pub(s),
            Value::Int(n) => Ok(usize::try_from(*n)
                .ok()
                .filter(|n| self.hl_groups.group_name(*n as i64).is_some())
                .unwrap_or(0)),
            _ => Err(format!("Invalid 'hl_group': '{what}'")),
        }
    }

    /// `hl_group_name`.
    fn hl_name_of(&self, id: usize, name: bool) -> Value {
        if name {
            Value::Str(self.hl_groups.group_name(id as i64).unwrap_or("").into())
        } else {
            Value::Int(id as i64)
        }
    }

    /// `parse_virt_text`: the chunks `[text]` or `[text, hl]` (`hl` a group or an Array of them).
    pub(in crate::editor) fn parse_extmark_virt_text(
        &mut self,
        v: &Value,
    ) -> Result<Vec<VChunk>, String> {
        let Value::List(l) = v else {
            return Err(format!(
                "Invalid 'virt_text': expected Array, got {}",
                typename(v)
            ));
        };
        let items: Vec<Value> = l.borrow().iter().cloned().collect();
        let mut out = Vec::new();
        for c in items {
            let Value::List(chunk) = &c else {
                return Err(format!(
                    "Invalid 'chunk': expected Array, got {}",
                    typename(&c)
                ));
            };
            let parts: Vec<Value> = chunk.borrow().iter().cloned().collect();
            let (true, Some(Value::Str(text))) = ((1..=2).contains(&parts.len()), parts.first())
            else {
                return Err("Invalid chunk: expected Array with 1 or 2 Strings".into());
            };
            let mut hl = -1i64;
            if let Some(h) = parts.get(1) {
                if let Value::List(arr) = h {
                    let arr: Vec<Value> = arr.borrow().iter().cloned().collect();
                    for (j, g) in arr.iter().enumerate() {
                        hl = self.hl_id_of(g, "virt_text highlight")? as i64;
                        if j + 1 < arr.len() {
                            out.push(VChunk { text: None, hl });
                        }
                    }
                } else {
                    hl = self.hl_id_of(h, "virt_text highlight")? as i64;
                }
            }
            // `transstr(str, false)`: control characters as `^X`, a Tab stays.
            let text: String = text
                .chars()
                .map(|c| {
                    if c == '\t' {
                        "\t".to_string()
                    } else {
                        super::super::graphemes::transchar(c).unwrap_or_else(|| c.to_string())
                    }
                })
                .collect();
            out.push(VChunk {
                text: Some(text),
                hl,
            });
        }
        Ok(out)
    }

    fn set_extmark(&mut self, a: &[Value]) -> Result<i64, String> {
        let (
            Some(Value::Int(h)),
            Some(Value::Int(ns)),
            Some(Value::Int(line)),
            Some(Value::Int(col)),
        ) = (a.first(), a.get(1), a.get(2), a.get(3))
        else {
            return Err("Wrong type for an argument when calling nvim_buf_set_extmark".into());
        };
        let b = find_buffer(self, *h)?;
        if !self.ns_ok(*ns) {
            return Err(format!("Invalid 'ns_id': {ns}"));
        }
        let o = keydict(&a[4], SET_KEYS).map_err(|m| if m.is_empty() { "Wrong type for argument 5 when calling nvim_buf_set_extmark, expecting Dict(set_extmark) *".to_string() } else { m })?;
        typed(&o)?;
        let ns = *ns as u32;
        let mut id = 0u32;
        if let Some(v) = get(&o, "id") {
            let n = int_of(v).unwrap_or(0);
            if n <= 0 {
                return Err("Invalid 'id': expected positive Integer".into());
            }
            id = n as u32;
        }
        let strict = get(&o, "strict").is_none_or(|v| api_bool("strict", v).unwrap_or(true));
        let count = self.buffer(b).map_or(0, |bf| bf.doc.text().line_count()) as i64;
        let mut line2 = -1i64;
        let mut did_end_line = false;
        let mut end_row = get(&o, "end_row").and_then(int_of);
        if let Some(v) = get(&o, "end_line") {
            if get(&o, "end_row").is_some() {
                return Err("cannot use both 'end_row' and 'end_line'".into());
            }
            end_row = int_of(v);
            did_end_line = true;
        }
        if let Some(val) = end_row {
            if !(val >= 0 && !(val > count && strict)) {
                return Err("Invalid 'end_row': out of range".into());
            }
            line2 = val;
        }
        let mut col2 = -1i64;
        if let Some(v) = get(&o, "end_col") {
            let val = int_of(v).unwrap_or(0);
            if !(-1..=MAXCOL).contains(&val) {
                return Err("Invalid 'end_col': out of range".into());
            }
            col2 = if val == -1 { MAXCOL } else { val };
        }
        let mut hl = 0;
        if let Some(v) = get(&o, "hl_group") {
            // (An Array is the groups to combine: the first one is used, shortcut.)
            hl = match v {
                Value::List(l) => {
                    let first = l.borrow().iter().next().cloned();
                    match first {
                        Some(f) => self.hl_id_of(&f, "hl_group item")?,
                        None => 0,
                    }
                }
                v => self.hl_id_of(v, "hl_group")?,
            };
        }
        let mut conceal = None;
        if let Some(Value::Str(s)) = get(&o, "conceal") {
            conceal = Some(match s.chars().next() {
                None => None,
                Some(c) if !c.is_control() => Some(c),
                Some(_) => return Err("conceal char has to be printable".into()),
            });
        }
        let mut conceal_lines = false;
        if let Some(Value::Str(s)) = get(&o, "conceal_lines") {
            if !s.is_empty() {
                return Err("conceal_lines has to be an empty string".into());
            }
            conceal_lines = true;
        }
        let mut vt = None;
        if let Some(v) = get(&o, "virt_text") {
            let chunks = self.parse_extmark_virt_text(v)?;
            if !chunks.is_empty() {
                vt = Some(VirtText {
                    chunks,
                    pos: VPos::Eol,
                    col: 0,
                    hide: false,
                    repeat: false,
                    hl_mode: 0,
                });
            }
        }
        let pos_given = if let Some(Value::Str(s)) = get(&o, "virt_text_pos") {
            Some(match &**s {
                "eol" => VPos::Eol,
                "overlay" => VPos::Overlay,
                "right_align" => VPos::RightAlign,
                "eol_right_align" => VPos::EolRightAlign,
                "inline" => VPos::Inline,
                other => return Err(format!("Invalid 'virt_text_pos': '{other}'")),
            })
        } else {
            None
        };
        let win_col = get(&o, "virt_text_win_col").and_then(int_of);
        let hide = get(&o, "virt_text_hide")
            .is_some_and(|v| api_bool("virt_text_hide", v).unwrap_or(false));
        let repeat = get(&o, "virt_text_repeat_linebreak")
            .is_some_and(|v| api_bool("virt_text_repeat_linebreak", v).unwrap_or(false));
        let mut hl_mode = 0u8;
        if let Some(Value::Str(s)) = get(&o, "hl_mode") {
            hl_mode = match &**s {
                "replace" => 1,
                "combine" => 2,
                "blend" if pos_given == Some(VPos::Inline) && win_col.is_none() => {
                    return Err("cannot use 'blend' hl_mode with inline virtual text".into());
                }
                "blend" => 3,
                other => return Err(format!("Invalid 'hl_mode': '{other}'")),
            };
        }
        if let Some(t) = &mut vt {
            t.pos = pos_given.unwrap_or(VPos::Eol);
            if let Some(c) = win_col {
                t.col = c;
                t.pos = VPos::WinCol;
            }
            (t.hide, t.repeat, t.hl_mode) = (hide, repeat, hl_mode);
        }
        let mut vl = None;
        // (`virt_lines_overflow` is looked at before the lines are.)
        let scroll = match get(&o, "virt_lines_overflow") {
            Some(Value::Str(s)) if &**s == "scroll" => true,
            Some(Value::Str(s)) if &**s != "trunc" => {
                return Err(format!("Invalid 'virt_lines_overflow': '{s}'"));
            }
            _ => false,
        };
        if let Some(v) = get(&o, "virt_lines") {
            let Value::List(l) = v else {
                return Err(format!(
                    "Invalid 'virt_lines': expected Array, got {}",
                    typename(v)
                ));
            };
            let items: Vec<Value> = l.borrow().iter().cloned().collect();
            let mut lines = Vec::new();
            for it in &items {
                if !matches!(it, Value::List(_)) {
                    return Err(format!(
                        "Invalid 'virt_text_line': expected Array, got {}",
                        typename(it)
                    ));
                }
                lines.push(self.parse_extmark_virt_text(it)?);
            }
            let flag = |k: &str| get(&o, k).is_some_and(|v| api_bool(k, v).unwrap_or(false));
            if !lines.is_empty() {
                vl = Some(VirtLines {
                    lines,
                    above: flag("virt_lines_above"),
                    leftcol: flag("virt_lines_leftcol"),
                    scroll,
                });
            }
        }
        let right_gravity =
            get(&o, "right_gravity").is_none_or(|v| api_bool("right_gravity", v).unwrap_or(true));
        let end_right_gravity = get(&o, "end_right_gravity")
            .is_some_and(|v| api_bool("end_right_gravity", v).unwrap_or(false));
        if line2 == -1 && col2 == -1 && get(&o, "end_right_gravity").is_some() {
            return Err("cannot set end_right_gravity without end_row or end_col".into());
        }
        let ephemeral =
            get(&o, "ephemeral").is_some_and(|v| api_bool("ephemeral", v).unwrap_or(false));
        let mut priority = PRIORITY_BASE;
        if let Some(v) = get(&o, "priority") {
            let p = int_of(v).unwrap_or(0);
            if !(0..=65535).contains(&p) {
                return Err("Invalid 'priority': out of range".into());
            }
            priority = p;
        }
        // `VALIDATE_RANGE((line >= 0), "line")`, then the clamps of the line and the column.
        let mut line = *line;
        if line < 0 {
            return Err("Invalid 'line': out of range".into());
        }
        let mut len = 0i64;
        if line > count {
            if strict {
                return Err("Invalid 'line': out of range".into());
            }
            line = count;
        } else if line < count {
            len = if ephemeral {
                MAXCOL
            } else {
                self.line_bytes(b, line as usize)
            };
        }
        let mut col = *col;
        if col == -1 {
            col = len;
        } else if col > len {
            if strict {
                return Err("Invalid 'col': out of range".into());
            }
            col = len;
        } else if col < -1 {
            return Err("Invalid 'col': out of range".into());
        }
        if col2 >= 0 {
            if line2 >= 0 && line2 < count {
                len = if ephemeral {
                    MAXCOL
                } else {
                    self.line_bytes(b, line2 as usize)
                };
            } else if line2 == count {
                len = 0;
            } else {
                line2 = line;
            }
            if col2 > len {
                if strict {
                    return Err("Invalid 'end_col': out of range".into());
                }
                col2 = len;
            }
        } else if line2 >= 0 {
            col2 = 0;
        }
        let _ = did_end_line;
        if ephemeral {
            return Err("cannot set emphemeral mark outside of a decoration provider".into());
        }
        let mark = Extmark {
            ns,
            id: 0,
            row: line as usize,
            col: col as usize,
            end: (line2 >= 0).then_some((line2 as usize, col2.max(0) as usize)),
            right_gravity,
            end_right_gravity,
            hl,
            hl_eol: get(&o, "hl_eol").is_some_and(|v| api_bool("hl_eol", v).unwrap_or(false)),
            priority,
            conceal,
            conceal_lines,
            no_undo: !get(&o, "undo_restore")
                .is_none_or(|v| api_bool("undo_restore", v).unwrap_or(true)),
            invalidate: get(&o, "invalidate")
                .is_some_and(|v| api_bool("invalidate", v).unwrap_or(false)),
            invalid: false,
            ord: [0; 2],
            vt,
            vl,
        };
        let before = self.conceal_lines_sig(b);
        let buf = self.buffer_mut(b).ok_or("Invalid buffer id")?;
        let id = buf.extmark_set(mark, id);
        self.conceal_lines_changed(b, before);
        Ok(i64::from(id))
    }

    /// The marks with `conceal_lines`, virtual lines or inline virtual text of a buffer (the ones that change the rows of a window), as a number that changes when one is added, moved or removed.
    fn conceal_lines_sig(&self, b: usize) -> u64 {
        self.buffer(b).map_or(0, |buf| {
            buf.extmarks
                .iter()
                .filter(|m| {
                    (m.conceal_lines
                        || m.vl.is_some()
                        || m.vt.as_ref().is_some_and(|t| t.pos == VPos::Inline))
                        && !m.invalid
                })
                .fold(0u64, |h, m| {
                    h.wrapping_mul(1_000_003).wrapping_add(
                        ((m.row as u64) << 20)
                            ^ m.col as u64
                            ^ m.end
                                .map_or(0, |e| ((e.0 as u64) << 40) ^ ((e.1 as u64) << 10))
                            ^ m.vl.as_ref().map_or(0, |l| {
                                (l.lines.len() as u64) << 50 ^ u64::from(l.above) << 60
                            })
                            ^ m.vt
                                .as_ref()
                                .filter(|t| t.pos == VPos::Inline)
                                .map_or(0, |t| {
                                    t.chunks
                                        .iter()
                                        .filter_map(|c| c.text.as_ref())
                                        .map(|s| s.len() as u64)
                                        .sum::<u64>()
                                        << 45
                                }),
                    )
                })
        })
    }

    /// `decor_redraw_sh`: a mark that conceals lines changes the rows of the windows of its buffer (shortcut: the current window only).
    fn conceal_lines_changed(&mut self, b: usize, before: u64) {
        if before != self.conceal_lines_sig(b) && self.buf.id == b {
            self.changed_window_setting();
        }
    }

    /// `extmark_to_array`.
    fn extmark_array(&self, m: &Extmark, with_id: bool, details: bool, hl_name: bool) -> Value {
        let mut out = Vec::new();
        if with_id {
            out.push(Value::Int(i64::from(m.id)));
        }
        out.push(Value::Int(m.row as i64));
        out.push(Value::Int(m.col as i64));
        if details {
            let mut d = DictMap::new();
            let mut put = |k: &str, v: Value| {
                d.insert(k.into(), v);
            };
            put("ns_id", Value::Int(i64::from(m.ns)));
            put("right_gravity", Value::Bool(m.right_gravity));
            if let Some((r, c)) = m.end {
                put("end_row", Value::Int(r as i64));
                put("end_col", Value::Int(c as i64));
                put("end_right_gravity", Value::Bool(m.end_right_gravity));
            }
            if m.no_undo {
                put("undo_restore", Value::Bool(false));
            }
            if m.invalidate {
                put("invalidate", Value::Bool(true));
            }
            if m.invalid {
                put("invalid", Value::Bool(true));
            }
            if m.hl != 0 {
                put("hl_group", self.hl_name_of(m.hl, hl_name));
                put("hl_eol", Value::Bool(m.hl_eol));
            }
            if let Some(c) = m.conceal {
                put(
                    "conceal",
                    Value::Str(c.map(String::from).unwrap_or_default().as_str().into()),
                );
            }
            if m.conceal_lines {
                put("conceal_lines", Value::Str("".into()));
            }
            if let Some(t) = &m.vt {
                if t.hl_mode != 0 {
                    put(
                        "hl_mode",
                        Value::Str(["", "replace", "combine", "blend"][t.hl_mode as usize].into()),
                    );
                }
                put("virt_text", self.virt_text_array(&t.chunks, hl_name));
                put("virt_text_hide", Value::Bool(t.hide));
                put("virt_text_repeat_linebreak", Value::Bool(t.repeat));
                if t.pos == VPos::WinCol {
                    put("virt_text_win_col", Value::Int(t.col));
                }
                put("virt_text_pos", Value::Str(t.pos.name().into()));
            }
            if let Some(l) = &m.vl {
                put(
                    "virt_lines",
                    Value::list(
                        l.lines
                            .iter()
                            .map(|c| self.virt_text_array(c, hl_name))
                            .collect(),
                    ),
                );
                put("virt_lines_above", Value::Bool(l.above));
                put("virt_lines_leftcol", Value::Bool(l.leftcol));
                put(
                    "virt_lines_overflow",
                    Value::Str(if l.scroll { "scroll" } else { "trunc" }.into()),
                );
            }
            if m.hl != 0 || m.vt.is_some() || m.vl.is_some() {
                put("priority", Value::Int(m.priority));
            }
            out.push(Value::dict(d));
        }
        Value::list(out)
    }

    /// `virt_text_to_array`.
    pub(in crate::editor) fn virt_text_array(&self, chunks: &[VChunk], hl_name: bool) -> Value {
        let mut out = Vec::new();
        let mut i = 0;
        while i < chunks.len() {
            let mut j = i;
            while j < chunks.len() && chunks[j].text.is_none() {
                j += 1;
            }
            let mut hls: Vec<Value> = chunks[i..j.min(chunks.len())]
                .iter()
                .filter(|c| c.hl >= 0)
                .map(|c| self.hl_name_of(c.hl as usize, hl_name))
                .collect();
            let Some(last) = chunks.get(j) else { break };
            let mut chunk = vec![Value::Str(
                last.text.clone().unwrap_or_default().as_str().into(),
            )];
            if !hls.is_empty() {
                if last.hl >= 0 {
                    hls.push(self.hl_name_of(last.hl as usize, hl_name));
                }
                chunk.push(Value::list(hls));
            } else if last.hl >= 0 {
                chunk.push(self.hl_name_of(last.hl as usize, hl_name));
            }
            out.push(Value::list(chunk));
            i = j + 1;
        }
        Value::list(out)
    }

    /// `extmark_get_index_from_obj`.
    fn ext_index(&self, b: usize, ns: i64, v: &Value) -> Result<(i64, i64), String> {
        match v {
            Value::Int(0) => Ok((0, 0)),
            Value::Int(-1) => Ok((i64::from(i32::MAX), MAXCOL)),
            Value::Int(n) if *n < 0 => Err(format!("Invalid mark id: {n}")),
            Value::Int(n) => {
                let buf = self.buffer(b).ok_or("Invalid buffer id")?;
                let m = buf
                    .extmarks
                    .iter()
                    .find(|m| i64::from(m.id) == *n && i64::from(m.ns) == ns)
                    .ok_or_else(|| format!("Invalid mark id (not found): {n}"))?;
                Ok((m.row as i64, m.col as i64))
            }
            Value::List(l) => {
                let l = l.borrow();
                let items: Vec<&Value> = l.iter().collect();
                match items.as_slice() {
                    [Value::Int(r), Value::Int(c)] => Ok((
                        if *r >= 0 { *r } else { i64::from(i32::MAX) },
                        if *c >= 0 { *c } else { MAXCOL },
                    )),
                    _ => Err("Invalid mark position: expected 2 Integer items".into()),
                }
            }
            _ => Err("Invalid mark position: expected mark id Integer or 2-item Array".into()),
        }
    }

    fn get_extmarks(&mut self, a: &[Value]) -> Result<Value, String> {
        let (Some(Value::Int(h)), Some(Value::Int(ns))) = (a.first(), a.get(1)) else {
            return Err("Wrong type for an argument when calling nvim_buf_get_extmarks".into());
        };
        let b = find_buffer(self, *h)?;
        if *ns != -1 && !self.ns_ok(*ns) {
            return Err(format!("Invalid 'ns_id': {ns}"));
        }
        let o = keydict(&a[4], &["details", "hl_name", "limit", "overlap", "type"]).map_err(|m| if m.is_empty() { "Wrong type for argument 5 when calling nvim_buf_get_extmarks, expecting Dict(get_extmarks) *".to_string() } else { m })?;
        let details = get(&o, "details").is_some_and(|v| api_bool("details", v).unwrap_or(false));
        let hl_name = get(&o, "hl_name").is_none_or(|v| api_bool("hl_name", v).unwrap_or(true));
        let ty = match get(&o, "type") {
            Some(Value::Str(s))
                if matches!(&**s, "sign" | "virt_text" | "virt_lines" | "highlight") =>
            {
                Some(s.to_string())
            }
            Some(Value::Str(s)) => {
                return Err(format!(
                    "Invalid 'type': expected sign, virt_text, virt_lines or highlight, got '{s}'"
                ));
            }
            _ => None,
        };
        let mut limit = get(&o, "limit").and_then(int_of).unwrap_or(-1);
        if limit == 0 {
            return Ok(Value::list(Vec::new()));
        } else if limit < 0 {
            limit = i64::MAX;
        }
        let (mut l, mut u) = (
            self.ext_index(b, *ns, &a[2])?,
            self.ext_index(b, *ns, &a[3])?,
        );
        let rv_limit = limit;
        let reverse = l > u;
        if reverse {
            std::mem::swap(&mut l, &mut u);
            limit = i64::MAX;
        }
        let overlap = get(&o, "overlap").is_some_and(|v| api_bool("overlap", v).unwrap_or(false));
        let buf = self.buffer(b).ok_or("Invalid buffer id")?;
        let mut marks: Vec<&Extmark> = buf
            .extmarks
            .iter()
            .filter(|m| *ns == -1 || i64::from(m.ns) == *ns)
            .filter(|m| {
                let p = (m.row as i64, m.col as i64);
                let inside = p >= l && p <= u;
                let overlaps =
                    overlap && m.end.is_some_and(|e| p < l && (e.0 as i64, e.1 as i64) > l);
                inside || overlaps
            })
            .filter(|m| match ty.as_deref() {
                Some("highlight") => m.hl != 0 || m.conceal.is_some() || m.conceal_lines,
                Some("virt_text") => m.vt.is_some(),
                Some("virt_lines") => m.vl.is_some(),
                Some(_) => false,
                None => true,
            })
            .collect();
        let rank: std::collections::HashMap<(u32, u32), usize> = buf
            .ext_keys()
            .iter()
            .filter(|k| !k.end)
            .enumerate()
            .map(|(i, k)| ((buf.extmarks[k.mark].ns, buf.extmarks[k.mark].id), i))
            .collect();
        marks.sort_by_key(|m| rank[&(m.ns, m.id)]);
        marks.truncate(usize::try_from(limit).unwrap_or(usize::MAX));
        let mut out: Vec<Value> = marks
            .iter()
            .map(|m| self.extmark_array(m, true, details, hl_name))
            .collect();
        if reverse {
            out.reverse();
        }
        out.truncate(usize::try_from(rv_limit).unwrap_or(usize::MAX));
        Ok(Value::list(out))
    }
}

/// `nvim_create_namespace({name})`.
pub(in crate::editor) fn f_nvim_create_namespace(e: &mut Editor, a: &[Value]) -> Value {
    let Some(Value::Str(name)) = a.first() else {
        return api_err(
            e,
            "Wrong type for argument 1 when calling nvim_create_namespace, expecting String",
        );
    };
    if !name.is_empty()
        && let Some((_, id)) = e.ext_ns.iter().find(|(n, _)| n == &**name)
    {
        return Value::Int(i64::from(*id));
    }
    let id = e.ext_next_ns;
    e.ext_next_ns += 1;
    if !name.is_empty() {
        e.ext_ns.push((name.to_string(), id));
    }
    Value::Int(i64::from(id))
}

/// `nvim_get_namespaces()`.
pub(in crate::editor) fn f_nvim_get_namespaces(e: &mut Editor, _: &[Value]) -> Value {
    Value::dict(
        e.ext_ns
            .iter()
            .map(|(n, id)| (n.as_str().into(), Value::Int(i64::from(*id))))
            .collect(),
    )
}

/// `nvim_buf_set_extmark({buf}, {ns_id}, {line}, {col}, {opts})`.
pub(in crate::editor) fn f_nvim_buf_set_extmark(e: &mut Editor, a: &[Value]) -> Value {
    match e.set_extmark(a) {
        Ok(id) => Value::Int(id),
        Err(m) => api_err(e, m),
    }
}

/// `nvim_buf_get_extmarks({buf}, {ns_id}, {start}, {end}, {opts})`.
pub(in crate::editor) fn f_nvim_buf_get_extmarks(e: &mut Editor, a: &[Value]) -> Value {
    e.get_extmarks(a).unwrap_or_else(|m| api_err(e, m))
}

/// `nvim_buf_get_extmark_by_id({buf}, {ns_id}, {id}, {opts})`.
pub(in crate::editor) fn f_nvim_buf_get_extmark_by_id(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| -> Result<Value, String> {
        let (Some(Value::Int(h)), Some(Value::Int(ns)), Some(Value::Int(id))) =
            (a.first(), a.get(1), a.get(2))
        else {
            return Err(
                "Wrong type for an argument when calling nvim_buf_get_extmark_by_id".into(),
            );
        };
        let b = find_buffer(e, *h)?;
        if !e.ns_ok(*ns) {
            return Err(format!("Invalid 'ns_id': {ns}"));
        }
        let o = keydict(&a[3], &["details", "hl_name"]).map_err(|m| if m.is_empty() { "Wrong type for argument 4 when calling nvim_buf_get_extmark_by_id, expecting Dict(get_extmark) *".to_string() } else { m })?;
        let details = get(&o, "details").is_some_and(|v| api_bool("details", v).unwrap_or(false));
        let hl_name = get(&o, "hl_name").is_none_or(|v| api_bool("hl_name", v).unwrap_or(true));
        let buf = e.buffer(b).ok_or("Invalid buffer id")?;
        Ok(
            match buf
                .extmarks
                .iter()
                .find(|m| i64::from(m.ns) == *ns && i64::from(m.id) == *id)
            {
                Some(m) => e.extmark_array(m, false, details, hl_name),
                None => Value::list(Vec::new()),
            },
        )
    })();
    r.unwrap_or_else(|m| api_err(e, m))
}

/// `nvim_buf_del_extmark({buf}, {ns_id}, {id})`.
pub(in crate::editor) fn f_nvim_buf_del_extmark(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| -> Result<bool, String> {
        let (Some(Value::Int(h)), Some(Value::Int(ns)), Some(Value::Int(id))) =
            (a.first(), a.get(1), a.get(2))
        else {
            return Err("Wrong type for an argument when calling nvim_buf_del_extmark".into());
        };
        let b = find_buffer(e, *h)?;
        if !e.ns_ok(*ns) {
            return Err(format!("Invalid 'ns_id': {ns}"));
        }
        let before = e.conceal_lines_sig(b);
        let buf = e.buffer_mut(b).ok_or("Invalid buffer id")?;
        let n = buf.extmarks.len();
        buf.extmarks
            .retain(|m| !(i64::from(m.ns) == *ns && i64::from(m.id) == *id));
        let removed = buf.extmarks.len() != n;
        e.conceal_lines_changed(b, before);
        Ok(removed)
    })();
    match r {
        Ok(b) => Value::Bool(b),
        Err(m) => {
            api_err(e, m);
            Value::Bool(false)
        }
    }
}

/// `nvim_buf_clear_namespace({buf}, {ns_id}, {line_start}, {line_end})`.
pub(in crate::editor) fn f_nvim_buf_clear_namespace(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| -> Result<(), String> {
        let (
            Some(Value::Int(h)),
            Some(Value::Int(ns)),
            Some(Value::Int(start)),
            Some(Value::Int(end)),
        ) = (a.first(), a.get(1), a.get(2), a.get(3))
        else {
            return Err("Wrong type for an argument when calling nvim_buf_clear_namespace".into());
        };
        let b = find_buffer(e, *h)?;
        if !(*start >= 0 && *start < i64::from(i32::MAX)) {
            return Err("Invalid line number: out of range".into());
        }
        let end = if *end < 0 || *end > i64::from(i32::MAX) {
            i64::from(i32::MAX)
        } else {
            *end
        };
        let before = e.conceal_lines_sig(b);
        let buf = e.buffer_mut(b).ok_or("Invalid buffer id")?;
        // (`extmark_clear` walks every key: a mark goes when its start or its end is in the rows.)
        let inside = |r: usize| (r as i64) >= *start && (r as i64) < end;
        buf.extmarks.retain(|m| {
            !((*ns <= 0 || i64::from(m.ns) == *ns)
                && (inside(m.row) || m.end.is_some_and(|e| inside(e.0))))
        });
        e.conceal_lines_changed(b, before);
        Ok(())
    })();
    if let Err(m) = r {
        api_err(e, m);
    }
    Value::None
}

impl crate::editor::buffers::Buffer {
    /// `extmark_set`: a new mark (id 0: the next of its namespace), or the one with that id moved and changed.
    pub(in crate::editor) fn extmark_set(&mut self, mut mark: Extmark, id: u32) -> u32 {
        let last = self.ext_ids.entry(mark.ns).or_insert(0);
        let id = if id == 0 {
            *last += 1;
            *last
        } else {
            *last = (*last).max(id);
            id
        };
        mark.id = id;
        // Inside an open undo block an explicit set is recorded: replaying the splices around it reproduces only the shifts they caused.
        let open = (!mark.no_undo && !self.undo.synced)
            .then(|| self.undo.curhead.or(self.undo.newhead))
            .flatten();
        let ns = mark.ns;
        let save = |b: &mut Self, end: bool, undo: Option<(usize, usize)>, redo: (usize, usize)| {
            if let Some(h) = open.and_then(|h| b.undo.headers.get_mut(h)) {
                h.signs.push(crate::editor::sign::SignOp::SavePos {
                    ns,
                    id,
                    end,
                    undo,
                    redo: Some(redo),
                    invalidated: false,
                });
            }
        };
        let created = !self.extmarks.iter().any(|m| m.ns == mark.ns && m.id == id);
        if let Some(i) = self
            .extmarks
            .iter()
            .position(|m| m.ns == mark.ns && m.id == id)
        {
            let old = &self.extmarks[i];
            if (old.row, old.col) != (mark.row, mark.col) {
                let undo = (old.row, old.col);
                save(self, false, Some(undo), (mark.row, mark.col));
            }
            let old = &self.extmarks[i];
            // An unpaired mark that stays where it is is revised in place: its key keeps its place, whatever its gravity says now.
            if old.end.is_none() && mark.end.is_none() && (old.row, old.col) == (mark.row, mark.col)
            {
                mark.ord = old.ord;
                self.extmarks[i] = mark;
                return id;
            }
            self.extmarks.remove(i);
        }
        let mut keys = self.ext_keys();
        self.extmarks.push(mark);
        let m = self.extmarks.len() - 1;
        let (end, row, col) = (
            self.extmarks[m].end,
            self.extmarks[m].row,
            self.extmarks[m].col,
        );
        let right = self.extmarks[m].right_gravity;
        put_key(
            &mut keys,
            Key {
                mark: m,
                end: false,
                pos: (row, col),
                right,
            },
        );
        if let Some(pos) = end {
            put_key(
                &mut keys,
                Key {
                    mark: m,
                    end: true,
                    pos,
                    right: self.extmarks[m].end_right_gravity,
                },
            );
        }
        self.ext_store(&keys);
        // Created there: undo leaves it to the splices (it did not exist before the edit), redo puts it back where it was set.
        if created {
            save(self, false, None, (row, col));
            if let Some(pos) = end {
                save(self, true, None, pos);
            }
        }
        id
    }

    /// The keys of the marks in the order of `marktree.c`'s sorted array: by position, then the flags `key_cmp` looks at, then where each
    /// key was put. Indexes in `extmarks` change when one is removed: callers use the result at once.
    pub(in crate::editor) fn ext_keys(&self) -> Vec<Key> {
        let mut keys: Vec<(u32, Key)> = Vec::with_capacity(self.extmarks.len() * 2);
        for (i, m) in self.extmarks.iter().enumerate() {
            keys.push((
                m.ord[0],
                Key {
                    mark: i,
                    end: false,
                    pos: (m.row, m.col),
                    right: m.right_gravity,
                },
            ));
            if let Some(pos) = m.end {
                keys.push((
                    m.ord[1],
                    Key {
                        mark: i,
                        end: true,
                        pos,
                        right: m.end_right_gravity,
                    },
                ));
            }
        }
        keys.sort_by_key(|(ord, _)| *ord);
        keys.into_iter().map(|(_, k)| k).collect()
    }

    /// `extmark_splice_delete` with the undo vector: the keys a delete from `l` to `u` takes along, to be put back by an undo.
    pub(in crate::editor) fn ext_savepos(
        &self,
        l: (usize, usize),
        u: (usize, usize),
    ) -> Vec<crate::editor::sign::SignOp> {
        let keys = self.ext_keys();
        let first = lower_bound(&keys, |k| k.pos < l);
        let mut out = Vec::new();
        for k in &keys[first..] {
            if k.pos.0 > u.0 {
                break;
            }
            let m = &self.extmarks[k.mark];
            let mut copy = true;
            if k.pos.0 == l.0 && (k.pos.1 as i64 - i64::from(!k.right)) < l.1 as i64 {
                copy = false;
            } else if k.pos.0 == u.0 {
                if k.pos.1 > u.1 + 1 {
                    break;
                } else if k.pos.1 + usize::from(k.right) > u.1 {
                    copy = false;
                }
            }
            let mut invalidated = false;
            if !m.invalid && m.invalidate && !k.end {
                let s = (m.row, m.col);
                if m.end.map_or(s.0 < u.0, |e| s >= l && e <= u) {
                    copy = true;
                    invalidated = true;
                }
            }
            if copy && !m.no_undo {
                out.push(crate::editor::sign::SignOp::SavePos {
                    ns: m.ns,
                    id: m.id,
                    end: k.end,
                    undo: Some(k.pos),
                    redo: None,
                    invalidated,
                });
            }
        }
        out
    }

    /// `extmark_setraw`: a key goes back to a position (`marktree_move`: it keeps its place when it is the same), and the mark is valid again
    /// when it was invalidated by the delete.
    pub(in crate::editor) fn ext_setraw(
        &mut self,
        ns: u32,
        id: u32,
        end: bool,
        pos: (usize, usize),
        invalid: bool,
    ) {
        let Some(mi) = self.extmarks.iter().position(|m| m.ns == ns && m.id == id) else {
            return;
        };
        if end && self.extmarks[mi].end.is_none() {
            return;
        }
        let mut keys = self.ext_keys();
        let Some(at) = keys.iter().position(|k| k.mark == mi && k.end == end) else {
            return;
        };
        let moved = keys[at].pos != pos;
        if !moved && !invalid {
            return;
        }
        if moved {
            let mut key = keys[at];
            key.pos = pos;
            // (`marktree_getp_aux` over the array that still holds the key at its old place.)
            let mut new_i = lower_bound(&keys, |o| (o.pos, o.flags()) < (pos, key.flags()));
            if new_i > at {
                new_i -= 1;
            }
            keys.remove(at);
            keys.insert(new_i, key);
        }
        if invalid {
            self.extmarks[mi].invalid = false;
        }
        self.ext_store(&keys);
    }

    /// The positions and the order of `keys` go back to the marks.
    fn ext_store(&mut self, keys: &[Key]) {
        for (i, k) in keys.iter().enumerate() {
            let m = &mut self.extmarks[k.mark];
            if k.end {
                m.end = Some(k.pos);
                m.ord[1] = i as u32;
            } else {
                (m.row, m.col) = k.pos;
                m.ord[0] = i as u32;
            }
        }
    }

    /// `marktree_splice`: the marks follow the text from `start` with `old` rows and columns of extent replaced by one with `new`, over the
    /// array of keys (the tree of Neovim is one leaf up to 19 of them: keys of one position swap places as it does there).
    // shortcut: the order of keys with the same position and flags is the one of a single leaf, when more than 19 keys, upgrade by a tree.
    pub(in crate::editor) fn extmarks_splice(
        &mut self,
        start: (usize, usize),
        old: (usize, usize),
        new: (usize, usize),
    ) {
        if self.extmarks.is_empty() {
            return;
        }
        let deleting = old != (0, 0);
        let end_of = |s: (usize, usize), ext: (usize, usize)| {
            if ext.0 == 0 {
                (s.0, s.1 + ext.1)
            } else {
                (s.0 + ext.0, ext.1)
            }
        };
        let (old_end, new_end) = (end_of(start, old), end_of(start, new));
        // `extmark_splice_delete`: an `invalidate` mark that loses all of its range (or its row, when it is a point) is marked invalid.
        for m in &mut self.extmarks {
            let s = (m.row, m.col);
            // (The walk over the keys stops at the first one past `old_end` plus one column: a mark that starts beyond is not looked at.)
            let reached = s.0 < old_end.0 || (s.0 == old_end.0 && s.1 <= old_end.1 + 1);
            if m.invalidate
                && !m.invalid
                && deleting
                && s >= start
                && reached
                && m.end.map_or(s.0 < old_end.0, |e| e <= old_end)
            {
                m.invalid = true;
            }
        }
        // (A mark that is not restored by undo is deleted instead.)
        self.extmarks.retain(|m| !(m.invalid && m.no_undo));
        let mut keys = self.ext_keys();
        splice_keys(
            &mut keys,
            start,
            old_end,
            new_end,
            deleting,
            old.0 == 0 && new.0 == 0,
        );
        self.ext_store(&keys);
    }

    /// `marktree_move_region` for whole lines: the marks of the `n` rows from `start` go to `new_row` (counted without them).
    pub(in crate::editor) fn extmarks_move(&mut self, start: usize, n: usize, new_row: usize) {
        if self.extmarks.is_empty() {
            return;
        }
        let keys = self.ext_keys();
        let end = (start + n, 0);
        let first = lower_bound(&keys, |k| (k.pos, k.flags()) < ((start, 0), RIGHT));
        let len = keys[first..]
            .iter()
            .take_while(|k| k.pos < end || (k.pos == end && !k.right))
            .count();
        let mut saved: Vec<Key> = keys[first..first + len].to_vec();
        let mut rest = keys;
        rest.drain(first..first + len);
        splice_keys(&mut rest, (start, 0), end, (start, 0), true, false);
        splice_keys(
            &mut rest,
            (new_row, 0),
            (new_row, 0),
            (new_row + n, 0),
            false,
            false,
        );
        for k in &mut saved {
            k.pos.0 = new_row + (k.pos.0 - start);
            put_key(&mut rest, *k);
        }
        self.ext_store(&rest);
    }
}

/// `MT_FLAG_RIGHT_GRAVITY`, `MT_FLAG_END` and `MT_FLAG_REAL` as `key_cmp` compares them.
const RIGHT: u32 = 1 << 14;

/// A key of `marktree.c`: the start or the end of a mark.
#[derive(Clone, Copy, Debug)]
pub(in crate::editor) struct Key {
    pub mark: usize,
    pub end: bool,
    pub pos: (usize, usize),
    pub right: bool,
}

impl Key {
    fn flags(&self) -> u32 {
        1 | (u32::from(self.end) << 1) | if self.right { RIGHT } else { 0 }
    }
}

/// The first key that is not less than the one looked for: the bisection of `marktree_getp_aux`, which finds the same place as any other only
/// while the array is sorted (the swaps of `marktree_splice` leave keys of one position out of order).
fn lower_bound(keys: &[Key], less: impl Fn(&Key) -> bool) -> usize {
    let (mut begin, mut end) = (0, keys.len());
    while begin < end {
        let mid = (begin + end) >> 1;
        if less(&keys[mid]) {
            begin = mid + 1;
        } else {
            end = mid;
        }
    }
    begin
}

/// `marktree_put_key`: after the first key equal to it, else where it sorts (`marktree_getp_aux` + 1).
fn put_key(keys: &mut Vec<Key>, k: Key) {
    let at = (k.pos, k.flags());
    let mut i = lower_bound(keys, |o| (o.pos, o.flags()) < at);
    if keys.get(i).is_some_and(|o| (o.pos, o.flags()) == at) {
        i += 1;
    }
    keys.insert(i, k);
}

/// The body of `marktree_splice` over the sorted array (`old_end` and `new_end` are absolute).
fn splice_keys(
    keys: &mut [Key],
    start: (usize, usize),
    old_end: (usize, usize),
    new_end: (usize, usize),
    mut may_delete: bool,
    same_line: bool,
) {
    // `marktree_itr_get_ext(start, last = false, gravity = true)`: the first key after `start`, or at it with right gravity.
    let first = lower_bound(keys, |k| (k.pos, k.flags()) < (start, RIGHT));
    let n = keys.len();
    let mut itr = first;
    if itr >= n {
        return;
    }
    let mut enditr = 0usize;
    if may_delete {
        let ipos = keys[itr].pos;
        if old_end > ipos || (old_end == ipos && !keys[itr].right) {
            // `marktree_itr_get_ext(old_end, last = true, gravity = true)`: the last key before `old_end` (or at it without right gravity).
            enditr = lower_bound(keys, |k| (k.pos, k.flags()) < (old_end, RIGHT)).saturating_sub(1);
        } else {
            may_delete = false;
        }
    }
    let mut past_right = false;
    if may_delete {
        while itr < n && !past_right {
            if keys[itr].pos > old_end {
                break;
            }
            if keys[itr].right {
                while itr != enditr && keys[enditr].right {
                    enditr -= 1;
                }
                if !keys[enditr].right {
                    // `swap_keys`: the keys change places, the places keep their positions.
                    let (p1, p2) = (keys[itr].pos, keys[enditr].pos);
                    keys.swap(itr, enditr);
                    keys[itr].pos = p1;
                    keys[enditr].pos = p2;
                } else {
                    break;
                }
            }
            if itr == enditr {
                past_right = true;
            }
            keys[itr].pos = start;
            itr += 1;
        }
        // What is left before the end of the old text goes to the end of the new one.
        while itr < n && keys[itr].pos < old_end {
            keys[itr].pos = new_end;
            itr += 1;
        }
    }
    while itr < n {
        let k = &mut keys[itr];
        if k.pos.0 == old_end.0 {
            k.pos.1 = k.pos.1 + new_end.1 - old_end.1;
        } else if same_line {
            break;
        }
        k.pos.0 = k.pos.0 + new_end.0 - old_end.0;
        itr += 1;
    }
}

/// `nvim_buf_set_mark({buf}, {name}, {line}, {col}, {opts})`: `set_mark` of `api/private/helpers.c` over `setmark_pos`; line 0
/// deletes the mark.
pub(in crate::editor) fn f_nvim_buf_set_mark(e: &mut Editor, a: &[Value]) -> Value {
    let r = (|| -> Result<bool, String> {
        let (
            Some(Value::Int(h)),
            Some(Value::Str(name)),
            Some(Value::Int(line)),
            Some(Value::Int(col)),
        ) = (a.first(), a.get(1), a.get(2), a.get(3))
        else {
            return Err("Wrong type for an argument when calling nvim_buf_set_mark".into());
        };
        let b = find_buffer(e, *h)?;
        let mut chars = name.chars();
        let (Some(c), None) = (chars.next(), chars.next()) else {
            return Err(format!(
                "Invalid mark name (must be a single char): '{name}'"
            ));
        };
        let deleting = *line == 0;
        let col = if deleting { 0 } else { *col };
        if !deleting {
            if col > i64::from(i32::MAX) {
                return Err("Invalid 'column': out of range".into());
            }
            let count = e.buffer(b).map_or(0, |buf| buf.doc.text().line_count()) as i64;
            if *line < 1 || *line > count {
                return Err("Invalid 'line': out of range".into());
            }
        }
        let mk = crate::editor::buffers::Mark {
            line: (*line - 1).max(0) as usize,
            col: col.max(0) as usize,
            coladd: 0,
        };
        if e.set_mark_pos(c, mk, deleting, b) {
            Ok(true)
        } else if deleting {
            Err(format!("Failed to delete named mark: {c}"))
        } else {
            Err(format!("Failed to set named mark: {c}"))
        }
    })();
    match r {
        Ok(b) => Value::Bool(b),
        Err(m) => {
            api_err(e, m);
            Value::Bool(false)
        }
    }
}
