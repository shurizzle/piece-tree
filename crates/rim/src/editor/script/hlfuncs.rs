//! Highlight and match builtins of `eval/funcs.c`, `highlight_group.c` and `match.c`: `hlID()`, `hlexists()`,
//! `synIDattr()`, `synIDtrans()`, and the `:syntax` ones (`synID()`, `synstack()`, `synconcealed()`), which find nothing:
//! rim colors with tree-sitter, and Neovim's tree-sitter highlights are not `:syntax` items either; the matches of a window
//! (`matchadd()`, `matchaddpos()`, `:match`, `getmatches()`...).

use std::rc::Rc;

use piece_tree::Regex;

use super::{
    Value,
    funcs::{int, tv_get_lnum},
    value::DictMap,
};
use crate::editor::Editor;

/// `syn_name2id`: a name from `@` is made when it is not there (`syn_check_group`).
fn syn_name2id(e: &mut Editor, name: &str) -> i64 {
    if name.starts_with('@') {
        return match e.hl_groups.syn_check_group_pub(name) {
            Ok(id) => id as i64,
            Err(m) => {
                e.error(m);
                0
            }
        };
    }
    e.hl_groups.name2id_pub(name) as i64
}

/// `hlID({name})`, `highlightID()`.
pub(super) fn f_hlid(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.tv_str(&a[0]);
    int(syn_name2id(e, &name))
}

/// `hlexists({name})`, `highlight_exists()`.
pub(super) fn f_hlexists(e: &mut Editor, a: &[Value]) -> Value {
    let name = e.tv_str(&a[0]);
    int(i64::from(syn_name2id(e, &name) > 0))
}

/// `synIDattr({synID}, {what} [, {mode}])`: empty for an attribute that is not set.
pub(super) fn f_synidattr(e: &mut Editor, a: &[Value]) -> Value {
    // `(int)tv_get_number`.
    let id = i64::from(e.nr(&a[0]) as i32);
    let what = e.tv_str(&a[1]);
    // `ui_rgb_attached()`: rim's terminal takes RGB colors with 'termguicolors'.
    let rgb = e.buf.opts.termguicolors;
    let modec = match a.get(2) {
        Some(v) => e
            .tv_str(v)
            .bytes()
            .next()
            .map(|c| c.to_ascii_lowercase())
            .filter(|c| matches!(c, b'c' | b'g'))
            .unwrap_or_default(),
        None if rgb => b'g',
        None => b'c',
    };
    Value::Str(
        e.hl_groups
            .syn_id_attr(id, &what, modec, rgb)
            .unwrap_or_default()
            .into(),
    )
}

/// `synIDtrans({synID})`: the group a group is drawn as.
pub(super) fn f_synidtrans(e: &mut Editor, a: &[Value]) -> Value {
    let id = e.nr(&a[0]) as i32;
    int(if id > 0 {
        e.hl_groups.final_id_pub(id as usize) as i64
    } else {
        0
    })
}

/// `synID({lnum}, {col}, {trans})`: no `:syntax` item anywhere.
pub(super) fn f_synid(e: &mut Editor, a: &[Value]) -> Value {
    tv_get_lnum(e, &a[0]);
    e.nr(&a[1]);
    e.nr_chk(&a[2]);
    int(0)
}

/// `synstack({lnum}, {col})`: an empty List inside the text, a null one (printed `[]`) outside.
pub(super) fn f_synstack(e: &mut Editor, a: &[Value]) -> Value {
    tv_get_lnum(e, &a[0]);
    e.nr(&a[1]);
    Value::list(Vec::new())
}

/// `synconcealed({lnum}, {col})`: 'conceallevel' is always 0 in rim.
pub(super) fn f_synconcealed(e: &mut Editor, a: &[Value]) -> Value {
    tv_get_lnum(e, &a[0]);
    e.nr(&a[1]);
    Value::list(vec![int(0), Value::Str("".into()), int(0)])
}

// ---- window matches (`match.c`) -----------------------------------------------------------------

/// `matchitem_T`: a pattern or positions highlighted in a window, drawn in the order of `priority`.
#[derive(Clone)]
pub(in crate::editor) struct MatchItem {
    pub id: i64,
    pub priority: i64,
    pub pattern: Option<String>,
    /// The pattern compiled for the 'iskeyword', 'isident' and 'isfname' it was last drawn with.
    pub re: std::cell::RefCell<Option<MatchRe>>,
    pub hlg_id: usize,
    /// `mit_pos_array`: (line, byte column from 1 or 0 for the whole line, length) with as many slots as the List had; a
    /// position that was skipped leaves its slot as it was (zeros, or the line when its column was negative).
    pub pos: Vec<(i64, i64, i64)>,
    pub conceal: Option<char>,
}

/// A compiled match pattern and the options its classes were taken from.
#[derive(Clone)]
pub(in crate::editor) struct MatchRe {
    isk: String,
    isi: String,
    isf: String,
    re: Option<Rc<Regex>>,
}

impl MatchItem {
    /// The regex of the pattern as `prepare_search_hl` compiles it for the window's buffer (`rex.reg_buf`): `\k`, `\i`, `\f`
    /// follow the options of the buffer at draw time; recompiled only when one of them changed. None for positions or a
    /// pattern the options make invalid.
    pub fn regex(&self, o: &crate::editor::options::Options) -> Option<Rc<Regex>> {
        let pat = self.pattern.as_deref()?;
        let mut c = self.re.borrow_mut();
        if let Some(c) = c
            .as_ref()
            .filter(|c| c.isk == o.iskeyword && c.isi == o.isident && c.isf == o.isfname)
        {
            return c.re.clone();
        }
        let re = compile_match(pat, o).map(Rc::new);
        *c = Some(MatchRe {
            isk: o.iskeyword.clone(),
            isi: o.isident.clone(),
            isf: o.isfname.clone(),
            re: re.clone(),
        });
        re
    }
}

// shortcut: the pattern is a Rust regex, as for `/` and `match()`; when rim has Vim's regexp engine, use it here
fn compile_match(pat: &str, o: &crate::editor::options::Options) -> Option<Regex> {
    Regex::new(&crate::editor::search::vim_classes(pat, true, false, o)).ok()
}

/// `w_next_match_id` starts here: the numbers below are the user's.
pub(in crate::editor) const FIRST_MATCH_ID: i64 = 1000;

impl Editor {
    /// The window `id` to change, wherever it is.
    fn window_mut(&mut self, id: usize) -> Option<&mut crate::editor::windows::Window> {
        if self.win.id == id {
            Some(&mut self.win)
        } else {
            self.windows.iter_mut().find(|w| w.id == id)
        }
    }

    /// `match_add`: the id of the new match, -1 after an error (given) or for an empty group or pattern.
    #[allow(clippy::too_many_arguments)]
    pub(in crate::editor) fn match_add(
        &mut self,
        win: usize,
        grp: &str,
        pat: Option<&str>,
        prio: i64,
        id: i64,
        pos_list: Option<&[Value]>,
        conceal: Option<&str>,
    ) -> i64 {
        if grp.is_empty() || pat.is_some_and(str::is_empty) {
            return -1;
        }
        if id < -1 || id == 0 {
            self.error(format!(
                "E799: Invalid ID: {id} (must be greater than or equal to 1)"
            ));
            return -1;
        }
        let Some(w) = self.window_mut(win) else {
            return -1;
        };
        // The next id moves on also when the match then fails.
        let id = if id == -1 {
            w.next_match_id += 1;
            w.next_match_id - 1
        } else {
            if w.matches.iter().any(|m| m.id == id) {
                self.error(format!("E801: ID already taken: {id}"));
                return -1;
            }
            w.next_match_id = w.next_match_id.max(id + 100);
            id
        };
        let hlg_id = match self.hl_groups.syn_check_group_pub(grp) {
            Ok(n) => n,
            Err(m) => {
                self.error(m);
                return -1;
            }
        };
        // Checked here for `E475`; drawing compiles it again for the buffer the window shows then (`MatchItem::regex`).
        let bopts = self
            .buffer(self.win_buf(win))
            .map_or(&self.buf.opts, |b| &b.opts);
        let mut re = None;
        if let Some(p) = pat {
            let Some(r) = compile_match(p, bopts) else {
                self.error(format!("E475: Invalid argument: {p}"));
                return -1;
            };
            re = Some(MatchRe {
                isk: bopts.iskeyword.clone(),
                isi: bopts.isident.clone(),
                isf: bopts.isfname.clone(),
                re: Some(Rc::new(r)),
            });
        }
        let mut pos = vec![(0, 0, 0); pos_list.map_or(0, <[Value]>::len)];
        let mut i = 0;
        for (idx, item) in pos_list.unwrap_or_default().iter().enumerate() {
            match item {
                Value::List(l) => {
                    let sub: Vec<Value> = l.borrow().iter().cloned().collect();
                    let Some(first) = sub.first() else {
                        self.error(format!("E5030: Empty list at position {idx}"));
                        return -1;
                    };
                    // `(linenr_T)`, `(colnr_T)`: 32 bits.
                    let Some(lnum) = self.nr_chk(first) else {
                        return -1;
                    };
                    let lnum = i64::from(lnum as i32);
                    if lnum <= 0 {
                        continue;
                    }
                    pos[i].0 = lnum;
                    let (mut col, mut len) = (0, 1);
                    if let Some(c) = sub.get(1) {
                        let Some(c) = self.nr_chk(c) else { return -1 };
                        col = i64::from(c as i32);
                        if col < 0 {
                            continue;
                        }
                        if let Some(l) = sub.get(2) {
                            // The length is checked before the error, as in C.
                            let n = self.nr_chk(l);
                            len = i64::from(n.unwrap_or(-1) as i32);
                            if len < 0 && n.is_some() {
                                continue;
                            }
                            if n.is_none() {
                                return -1;
                            }
                        }
                    }
                    (pos[i].1, pos[i].2) = (col, len);
                }
                Value::Int(n) => {
                    if *n <= 0 {
                        continue;
                    }
                    pos[i] = (i64::from(*n as i32), 0, 0);
                }
                _ => {
                    self.error(format!("E5031: List or number required at position {idx}"));
                    return -1;
                }
            }
            i += 1;
        }
        let m = MatchItem {
            id,
            priority: prio,
            pattern: pat.map(str::to_string),
            re: re.into(),
            hlg_id,
            pos,
            conceal: conceal.and_then(|c| c.chars().next()),
        };
        let w = self.window_mut(win).expect("the window was found above");
        // After the matches of the same or a lower priority.
        let at = w
            .matches
            .iter()
            .position(|c| prio < c.priority)
            .unwrap_or(w.matches.len());
        w.matches.insert(at, m);
        id
    }

    /// `match_delete`: 0 when it was there, else -1 (with a message when `perr`).
    pub(in crate::editor) fn match_delete(&mut self, win: usize, id: i64, perr: bool) -> i64 {
        if id < 1 {
            if perr {
                self.error(format!(
                    "E802: Invalid ID: {id} (must be greater than or equal to 1)"
                ));
            }
            return -1;
        }
        let Some(w) = self.window_mut(win) else {
            return -1;
        };
        match w.matches.iter().position(|m| m.id == id) {
            Some(i) => {
                w.matches.remove(i);
                0
            }
            None => {
                if perr {
                    self.error(format!("E803: ID not found: {id}"));
                }
                -1
            }
        }
    }

    /// `ex_match`: `:[N]match {group} /{pattern}/`, `:[N]match none`, `:[N]match`. What follows the pattern was split off
    /// already (`match_arg_end`).
    pub(in crate::editor) fn ex_match(&mut self, id: usize, arg: &str) -> Result<(), String> {
        if id > 3 {
            return Err("E476: Invalid command".into());
        }
        let win = self.win.id;
        self.match_delete(win, id as i64, false);
        let end = match_arg_end(arg);
        if end <= 4
            && !arg[end..]
                .trim_start_matches([' ', '\t'])
                .starts_with(|c: char| !matches!(c, '|' | '"' | '\n'))
        {
            // No argument, or `none`.
            return Ok(());
        }
        let g_end = arg.find([' ', '\t']).unwrap_or(arg.len());
        let p = arg.len() - arg[g_end..].trim_start_matches([' ', '\t']).len();
        let Some(delim) = arg[p..].bytes().next() else {
            return Err(format!("E475: Invalid argument: {arg}"));
        };
        let after = arg
            .get(end + 1..)
            .unwrap_or("")
            .trim_start_matches([' ', '\t']);
        if end < arg.len() && !(after.is_empty() || after.starts_with(['|', '"', '\n'])) {
            // `eap->errmsg`: `do_one_cmd` adds the command line when it is not typed.
            let mut m = format!("E488: Trailing characters: {}", &arg[end..]);
            if self.scripts.verbose {
                m = format!("{m}: {}", self.scripts.cmdlinep.trim_start());
            }
            self.error(m);
            return Ok(());
        }
        if arg.as_bytes().get(end) != Some(&delim) {
            return Err(format!("E475: Invalid argument: {}", &arg[p..]));
        }
        let pat = arg[p + 1..end].to_string();
        self.match_add(win, &arg[..g_end], Some(&pat), 10, id as i64, None, None);
        Ok(())
    }
}

/// Where `ex_match` stops reading its argument: after `none`, or at the delimiter that ends the pattern.
pub(super) fn match_arg_end(arg: &str) -> usize {
    let ends = |s: &str| s.is_empty() || s.starts_with(['|', '"', '\n']);
    if ends(arg) {
        return 0;
    }
    if arg.len() >= 4
        && arg.is_char_boundary(4)
        && arg[..4].eq_ignore_ascii_case("none")
        && (arg[4..].starts_with([' ', '\t']) || ends(&arg[4..]))
    {
        return 4;
    }
    let g_end = arg.find([' ', '\t']).unwrap_or(arg.len());
    let p = arg.len() - arg[g_end..].trim_start_matches([' ', '\t']).len();
    match arg[p..].bytes().next() {
        Some(delim) => super::cmdline::skip_regexp(arg, p + 1, delim),
        None => arg.len(),
    }
}

/// `get_optional_window`: the window of argument `idx`, the current one when it is not there; None after `E957`.
fn get_optional_window(e: &mut Editor, a: &[Value], idx: usize) -> Option<usize> {
    let Some(v) = a.get(idx) else {
        return Some(e.win.id);
    };
    let w = super::funcs::find_win_by_nr_or_id(e, v);
    if w.is_none() {
        e.error("E957: Invalid window number");
    }
    w
}

/// `matchadd_dict_arg`: the `conceal` and `window` of the last argument; Err after an error.
fn matchadd_dict_arg(e: &mut Editor, v: &Value, win: &mut usize) -> Result<Option<String>, ()> {
    let Value::Dict(d) = v else {
        e.error("E715: Dictionary required");
        return Err(());
    };
    let (conceal, window) = {
        let d = d.borrow();
        (d.get("conceal").cloned(), d.get("window").cloned())
    };
    let conceal = conceal.map(|c| e.tv_str(&c));
    if let Some(w) = window {
        match super::funcs::find_win_by_nr_or_id(e, &w) {
            Some(w) => *win = w,
            None => {
                e.error("E957: Invalid window number");
                return Err(());
            }
        }
    }
    Ok(conceal)
}

/// The priority, id, conceal char and window of `matchadd()` and `matchaddpos()` (arguments 3 to 5); None after an error.
fn match_opts(e: &mut Editor, a: &[Value]) -> Option<(i64, i64, Option<String>, usize)> {
    let (mut prio, mut id, mut conceal, mut win) = (10, -1, None, e.win.id);
    let mut error = false;
    if let Some(v) = a.get(2) {
        prio = e.nr_chk(v).map_or_else(
            || {
                error = true;
                -1
            },
            |n| i64::from(n as i32),
        );
        if let Some(v) = a.get(3) {
            id = e.nr_chk(v).map_or_else(
                || {
                    error = true;
                    -1
                },
                |n| i64::from(n as i32),
            );
            if let Some(v) = a.get(4) {
                conceal = matchadd_dict_arg(e, v, &mut win).ok()?;
            }
        }
    }
    (!error).then_some((prio, id, conceal, win))
}

/// `matchadd({group}, {pattern} [, {priority} [, {id} [, {dict}]]])`.
pub(super) fn f_matchadd(e: &mut Editor, a: &[Value]) -> Value {
    let (Some(grp), Some(pat)) = (e.str_chk(&a[0]), e.str_chk(&a[1])) else {
        return int(-1);
    };
    let Some((prio, id, conceal, win)) = match_opts(e, a) else {
        return int(-1);
    };
    if (1..=3).contains(&id) {
        e.error(format!("E798: ID is reserved for \":match\": {id}"));
        return int(-1);
    }
    int(e.match_add(win, &grp, Some(&pat), prio, id, None, conceal.as_deref()))
}

/// `matchaddpos({group}, {pos} [, {priority} [, {id} [, {dict}]]])`.
pub(super) fn f_matchaddpos(e: &mut Editor, a: &[Value]) -> Value {
    let Some(grp) = e.str_chk(&a[0]) else {
        return int(-1);
    };
    let Value::List(l) = &a[1] else {
        e.error("E686: Argument of matchaddpos() must be a List");
        return int(-1);
    };
    let items: Vec<Value> = l.borrow().iter().cloned().collect();
    if items.is_empty() {
        return int(-1);
    }
    let Some((prio, id, conceal, win)) = match_opts(e, a) else {
        return int(-1);
    };
    // Only 1 and 2: `:3match` is free for this one (as in C).
    if id == 1 || id == 2 {
        e.error(format!("E798: ID is reserved for \"match\": {id}"));
        return int(-1);
    }
    int(e.match_add(win, &grp, None, prio, id, Some(&items), conceal.as_deref()))
}

/// `matchdelete({id} [, {win}])`.
pub(super) fn f_matchdelete(e: &mut Editor, a: &[Value]) -> Value {
    let Some(win) = get_optional_window(e, a, 1) else {
        return int(-1);
    };
    let id = i64::from(e.nr(&a[0]) as i32);
    int(e.match_delete(win, id, true))
}

/// `clearmatches([{win}])`.
pub(super) fn f_clearmatches(e: &mut Editor, a: &[Value]) -> Value {
    if let Some(win) = get_optional_window(e, a, 0)
        && let Some(w) = e.window_mut(win)
    {
        w.matches.clear();
    }
    int(0)
}

/// `getmatches([{win}])`.
pub(super) fn f_getmatches(e: &mut Editor, a: &[Value]) -> Value {
    let Some(win) = get_optional_window(e, a, 0) else {
        return Value::list(Vec::new());
    };
    let matches = e
        .window_by_id(win)
        .map(|w| w.matches.clone())
        .unwrap_or_default();
    let mut out = Vec::new();
    for m in matches {
        let mut d = DictMap::new();
        match &m.pattern {
            None => {
                for (i, &(lnum, col, len)) in m.pos.iter().enumerate() {
                    if lnum == 0 {
                        break;
                    }
                    let mut l = vec![int(lnum)];
                    if col > 0 {
                        l.extend([int(col), int(len)]);
                    }
                    d.insert(
                        crate::rc::format(format_args!("pos{}", i + 1)),
                        Value::list(l),
                    );
                }
            }
            Some(p) => {
                d.insert("pattern".into(), Value::Str(p.as_str().into()));
            }
        }
        let group = e
            .hl_groups
            .group_name(m.hlg_id as i64)
            .unwrap_or("")
            .to_string();
        d.insert("group".into(), Value::Str(group.into()));
        d.insert("priority".into(), int(m.priority));
        d.insert("id".into(), int(m.id));
        if let Some(c) = m.conceal.filter(|&c| c != '\0') {
            d.insert("conceal".into(), Value::Str(c.to_string().into()));
        }
        out.push(Value::dict(d));
    }
    Value::list(out)
}

/// `setmatches({list} [, {win}])`: 0 when every match was added again, else -1.
pub(super) fn f_setmatches(e: &mut Editor, a: &[Value]) -> Value {
    let win = get_optional_window(e, a, 1);
    let Value::List(l) = &a[0] else {
        e.error("E714: List required");
        return int(-1);
    };
    let Some(win) = win else { return int(-1) };
    let items: Vec<Value> = l.borrow().iter().cloned().collect();
    let mut dicts = Vec::new();
    for (idx, item) in items.iter().enumerate() {
        let Value::Dict(d) = item else {
            e.error(format!(
                "E474: List item {idx} is either not a dictionary or an empty one"
            ));
            return int(-1);
        };
        let b = d.borrow();
        if !(b.contains_key("group")
            && (b.contains_key("pattern") || b.contains_key("pos1"))
            && b.contains_key("priority")
            && b.contains_key("id"))
        {
            drop(b);
            e.error(format!(
                "E474: List item {idx} is missing one of the required keys"
            ));
            return int(-1);
        }
        dicts.push(d.clone());
    }
    if let Some(w) = e.window_mut(win) {
        w.matches.clear();
    }
    let mut failed = false;
    for d in dicts {
        let get = |k: &str| d.borrow().get(k).cloned();
        let mut pos = None;
        if get("pattern").is_none() {
            let mut s = Vec::new();
            for i in 1..9 {
                match get(&format!("pos{i}")) {
                    Some(v @ Value::List(_)) => s.push(v),
                    // `return` with the matches cleared and -1.
                    Some(_) => return int(-1),
                    None => break,
                }
            }
            pos = Some(s);
        }
        // `tv_dict_get_string_buf` and `tv_dict_get_number`: a missing key is empty or 0.
        let group = get("group").map(|v| e.tv_str(&v)).unwrap_or_default();
        let priority = get("priority").map_or(0, |v| i64::from(e.nr(&v) as i32));
        let id = get("id").map_or(0, |v| i64::from(e.nr(&v) as i32));
        let conceal = get("conceal").map(|v| e.tv_str(&v));
        let r = match pos {
            None => {
                let pat = get("pattern").map(|v| e.tv_str(&v)).unwrap_or_default();
                e.match_add(
                    win,
                    &group,
                    Some(&pat),
                    priority,
                    id,
                    None,
                    conceal.as_deref(),
                )
            }
            Some(s) => e.match_add(
                win,
                &group,
                None,
                priority,
                id,
                Some(&s),
                conceal.as_deref(),
            ),
        };
        failed |= r != id;
    }
    int(if failed { -1 } else { 0 })
}

/// `matcharg({nr})`: the group and pattern of `:{nr}match`.
pub(super) fn f_matcharg(e: &mut Editor, a: &[Value]) -> Value {
    let id = i64::from(e.nr(&a[0]) as i32);
    if !(1..=3).contains(&id) {
        return Value::list(Vec::new());
    }
    let m = e.win.matches.iter().find(|m| m.id == id).cloned();
    let (g, p) = match m {
        Some(m) => (
            e.hl_groups
                .group_name(m.hlg_id as i64)
                .unwrap_or("")
                .to_string(),
            m.pattern.unwrap_or_default(),
        ),
        None => (String::new(), String::new()),
    };
    Value::list(vec![Value::Str(g.into()), Value::Str(p.into())])
}

// ---- matchstrlist(), matchbufline() -----------------------------------------------------------------

/// `get_matches_in_str`: every match of `re` in `s` as a Dictionary (`idx` or `lnum`, `byteidx`, `text`, `submatches`).
fn get_matches_in_str(
    s: &str,
    re: &Regex,
    out: &mut Vec<Value>,
    idx: i64,
    submatches: bool,
    matchbuf: bool,
) {
    let t = piece_tree::Text::from(s);
    let mut start = 0;
    while let Some(m) = t.find_from(re, start) {
        let mut d = DictMap::new();
        d.insert(if matchbuf { "lnum" } else { "idx" }.into(), int(idx));
        d.insert("byteidx".into(), int(m.start as i64));
        d.insert("text".into(), Value::Str(s[m.clone()].into()));
        if submatches {
            // `\1` to `\9`: a group that did not take part is an empty String.
            let groups = (1..10).map(|i| {
                Value::Str(
                    t.replacement_at(re, m.start, &format!("${{{i}}}"))
                        .map_or_else(String::new, |(_, g)| g)
                        .into(),
                )
            });
            d.insert("submatches".into(), Value::list(groups.collect()));
        }
        out.push(Value::dict(d));
        // An empty match where the last one ended stops it.
        if m.end >= s.len() || m.end <= m.start {
            break;
        }
        start = m.end;
    }
}

/// The `submatches` item of the options of `matchstrlist()` and `matchbufline()`: Err after `E475`.
fn submatches_opt(e: &mut Editor, v: Option<&Value>) -> Result<bool, ()> {
    let Some(Value::Dict(d)) = v else {
        return Ok(false);
    };
    let item = d.borrow().get("submatches").cloned();
    match item {
        None => Ok(false),
        Some(Value::Bool(b)) => Ok(b),
        Some(_) => {
            e.error("E475: Invalid value for argument submatches");
            Err(())
        }
    }
}

/// The pattern of `matchstrlist()` and `matchbufline()` with 'ignorecase' (not 'smartcase'); None when it does not compile.
// shortcut: a Rust regex, as for `match()`; when rim has Vim's regexp engine, use it here
fn ic_regex(e: &Editor, pat: &str) -> Option<Regex> {
    Regex::new(&crate::editor::search::with_case(
        pat,
        e.buf.opts.ignorecase,
        &e.buf.opts,
    ))
    .ok()
}

/// `matchstrlist({list}, {pattern} [, {dict}])`.
pub(super) fn f_matchstrlist(e: &mut Editor, a: &[Value]) -> Value {
    if !e.check_arg(matches!(a[0], Value::List(_)), "E1211: List", 0)
        || !e.check_arg(matches!(a[1], Value::Str(_)), "E1174: String", 1)
        || !a
            .get(2)
            .is_none_or(|v| e.check_arg(matches!(v, Value::Dict(_)), "E1206: Dictionary", 2))
    {
        return Value::list(Vec::new());
    }
    let Value::List(l) = &a[0] else {
        unreachable!("checked above")
    };
    let items: Vec<Value> = l.borrow().iter().cloned().collect();
    let pat = e.tv_str(&a[1]);
    let Some(re) = ic_regex(e, &pat) else {
        return Value::list(Vec::new());
    };
    let Ok(submatches) = submatches_opt(e, a.get(2)) else {
        return Value::list(Vec::new());
    };
    let mut out = Vec::new();
    for (idx, item) in items.iter().enumerate() {
        if let Value::Str(s) = item {
            get_matches_in_str(s, &re, &mut out, idx as i64, submatches, false);
        }
    }
    Value::list(out)
}

/// `matchbufline({buf}, {pattern}, {lnum}, {end} [, {dict}])`.
pub(super) fn f_matchbufline(e: &mut Editor, a: &[Value]) -> Value {
    let empty = || Value::list(Vec::new());
    let str_or_nr = |v: &Value| matches!(v, Value::Str(_) | Value::Int(_));
    if !e.check_arg(str_or_nr(&a[0]), "E1220: String or Number", 0)
        || !e.check_arg(matches!(a[1], Value::Str(_)), "E1174: String", 1)
        || !e.check_arg(str_or_nr(&a[2]), "E1220: String or Number", 2)
        || !e.check_arg(str_or_nr(&a[3]), "E1220: String or Number", 3)
        || !a
            .get(4)
            .is_none_or(|v| e.check_arg(matches!(v, Value::Dict(_)), "E1206: Dictionary", 4))
    {
        return empty();
    }
    let prev = e.scripts.emsg_count;
    let Some(buf) = e.tv_get_buf_emsg(&a[0]) else {
        if e.scripts.emsg_count == prev {
            let name = e.tv_str(&a[0]);
            e.error(format!("E158: Invalid buffer name: {name}"));
        }
        return empty();
    };
    if e.buffer(buf).is_none_or(|b| b.unloaded) {
        e.error("E681: Buffer is not loaded");
        return empty();
    }
    let pat = e.tv_str(&a[1]);
    let before = e.scripts.emsg_count;
    let slnum = super::bufline::tv_get_lnum_buf(e, &a[2], Some(buf));
    if e.scripts.emsg_count > before {
        return empty();
    }
    if slnum < 1 {
        e.error("E475: Invalid value for argument lnum");
        return empty();
    }
    let elnum = super::bufline::tv_get_lnum_buf(e, &a[3], Some(buf));
    if e.scripts.emsg_count > before {
        return empty();
    }
    if elnum < 1 || elnum < slnum {
        e.error("E475: Invalid value for argument end_lnum");
        return empty();
    }
    let Ok(submatches) = submatches_opt(e, a.get(4)) else {
        return empty();
    };
    let Some(re) = ic_regex(e, &pat) else {
        return empty();
    };
    let text = e.buffer(buf).expect("checked above").doc.text().clone();
    let elnum = elnum.min(text.line_count() as i64);
    let mut out = Vec::new();
    for l in slnum..=elnum {
        get_matches_in_str(
            &text.line(l as usize - 1),
            &re,
            &mut out,
            l,
            submatches,
            true,
        );
    }
    Value::list(out)
}
