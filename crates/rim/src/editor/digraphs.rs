//! Digraphs (`Ctrl+K {a}{b}`): two characters typed for one, as in vim (RFC1345 mnemonics).

mod table;

use table::DIGRAPHS;

/// A digraph: its two chars (bytes, as `digr_T` keeps them) and the char it stands for (`result`).
pub(super) type Digr = (u8, u8, u32);

/// `getexactdigraph`: the user digraphs first, then the table; `char2` when there is none (or it was deleted with 0), `char2` with
/// the high bit for a space and a char when `meta_char`.
fn getexactdigraph(user: &[Digr], char1: u32, char2: u32, meta_char: bool) -> u32 {
    let find = |t: &[Digr]| {
        t.iter()
            .find(|&&(a, b, _)| (u32::from(a), u32::from(b)) == (char1, char2))
            .map(|d| d.2)
    };
    match find(user)
        .filter(|&r| r != 0)
        .or_else(|| find(DIGRAPHS))
        .unwrap_or(0)
    {
        0 if char1 == u32::from(b' ') && meta_char => char2 | 0x80,
        0 => char2,
        r => r,
    }
}

/// `digraph_get`: `char1 char2`, else `char2 char1`.
pub(super) fn digraph_get(user: &[Digr], char1: u32, char2: u32, meta_char: bool) -> u32 {
    let r = getexactdigraph(user, char1, char2, meta_char);
    if r != char2 || char1 == char2 {
        return r;
    }
    match getexactdigraph(user, char2, char1, meta_char) {
        r if r == char1 => char2,
        r => r,
    }
}

/// What `Ctrl+K a b` types (`get_digraph`): `digraph_get` with the meta char; `b` when the result is no char.
pub(super) fn typed(user: &[Digr], a: char, b: char) -> char {
    char::from_u32(digraph_get(user, a as u32, b as u32, true)).unwrap_or(b)
}

/// `registerdigraph`: a digraph defined again gets the new result in its place.
pub(super) fn register(user: &mut Vec<Digr>, char1: u32, char2: u32, n: u32) {
    let (a, b) = (char1 as u8, char2 as u8);
    match user
        .iter_mut()
        .find(|d| (u32::from(d.0), u32::from(d.1)) == (char1, char2))
    {
        Some(d) => d.2 = n,
        None => user.push((a, b, n)),
    }
}

/// The digraphs `:digraphs` and `digraph_getlist()` list (`listdigraphs`, `digraph_getlist_common`): with `all` each entry of the
/// table that still gives a char of its own, then the user ones.
pub(super) fn list(user: &[Digr], all: bool) -> Vec<Digr> {
    let mut out = Vec::new();
    if all {
        for &(a, b, _) in DIGRAPHS {
            let r = getexactdigraph(user, u32::from(a), u32::from(b), false);
            if r != 0 && r != u32::from(b) {
                out.push((a, b, r));
            }
        }
    }
    out.extend_from_slice(user);
    out
}

/// The headers of `:digraphs!` (`header_table`): where each block of results starts.
const HEADERS: &[(u32, &str)] = &[
    (0xa1, "Latin supplement"),
    (0x0386, "Greek and Coptic"),
    (0x0401, "Cyrillic"),
    (0x05d0, "Hebrew"),
    (0x060c, "Arabic"),
    (0x1e02, "Latin extended"),
    (0x1f00, "Greek extended"),
    (0x2002, "Punctuation"),
    (0x2070, "Super- and subscripts"),
    (0x20a4, "Currency"),
    (0x2103, "Other"),
    (0x2160, "Roman numbers"),
    (0x2190, "Arrows"),
    (0x2200, "Mathematical operators"),
    (0x2302, "Technical"),
    (0x2423, "Other"),
    (0x2500, "Box drawing"),
    (0x2580, "Block elements"),
    (0x25a0, "Geometric shapes"),
    (0x2605, "Symbols"),
    (0x2713, "Dingbats"),
    (0x3000, "CJK symbols and punctuation"),
    (0x3041, "Hiragana"),
    (0x30a1, "Katakana"),
    (0x3105, "Bopomofo"),
    (0x3220, "Other"),
    (0xfffffff, ""),
];

/// A row of the `listdigraphs` output: a header or a row of cells.
#[derive(Default)]
struct Row {
    text: String,
    header: bool,
    has_cell: bool,
    first_cell: usize,
}

/// The text of a listing as the message rows get it: `msg_col` counts the cells.
struct Out {
    rows: Vec<Row>,
    col: usize,
}

impl Out {
    fn new() -> Self {
        Self {
            rows: vec![Row::default()],
            col: 0,
        }
    }

    /// `msg_outtrans`.
    fn puts(&mut self, s: &str) {
        let t = super::messages::trans(s, false);
        self.col += super::graphemes::count_cells(&t);
        self.rows
            .last_mut()
            .expect("a listing always has a row")
            .text
            .push_str(&t);
    }

    fn newline(&mut self) {
        self.rows.push(Row::default());
        self.col = 0;
    }

    /// `digraph_header`.
    fn header(&mut self, msg: &str) {
        if self.col > 0 {
            self.newline();
        }
        self.puts(msg);
        self.rows
            .last_mut()
            .expect("a listing always has a row")
            .header = true;
        self.newline();
    }

    /// `printdigraph`: `ab c  NNN` in columns of 13, with the header of the block a result starts when `previous` is given.
    fn digraph(&mut self, (a, b, r): Digr, previous: Option<&mut u32>, columns: usize) {
        const LIST_WIDTH: usize = 13;
        if r == 0 {
            return;
        }
        if let Some(previous) = previous {
            if let Some(i) = (0..HEADERS.len() - 1)
                .find(|&i| *previous < HEADERS[i].0 && r >= HEADERS[i].0 && r < HEADERS[i + 1].0)
            {
                self.header(HEADERS[i].1);
            }
            *previous = r;
        }
        if self.col > columns.saturating_sub(LIST_WIDTH) {
            self.newline();
        }
        if !self.col.is_multiple_of(LIST_WIDTH) {
            let to = (self.col / LIST_WIDTH + 1) * LIST_WIDTH;
            let pad = " ".repeat(to - self.col);
            self.rows
                .last_mut()
                .expect("a listing always has a row")
                .text
                .push_str(&pad);
            self.col = to;
        }
        self.puts(&format!("{}{} ", char::from(a), char::from(b)));
        let c = char::from_u32(r).unwrap_or('\u{fffd}');
        // A space to draw a composing char on.
        let composing = r >= 128 && super::graphemes::count(&format!(" {c}")) == 1;
        self.puts(&format!("{}{c}", if composing { " " } else { "" }));
        // `char2cells`: the cells of the char as a message shows it (`^I` for a Tab), a composing one is 1.
        let cells =
            super::graphemes::count_cells(&super::messages::trans(&c.to_string(), false)).max(1);
        self.puts(&format!("{} {r:3}", if cells == 1 { " " } else { "" }));
        let row = self.rows.last_mut().expect("a listing always has a row");
        if !row.has_cell {
            row.has_cell = true;
            row.first_cell = row.text.len();
        }
    }
}

/// `listdigraphs`: every digraph of the table that gives a char of its own, then the user ones; with `use_headers` (`:digraphs!`)
/// the name of each block. Returns the text and, per row, what `printdigraph` writes to a redirection after `q` at `-- More --`
/// (its cell, or for a header the cell of the digraph below it).
pub(super) fn listdigraphs(
    user: &[Digr],
    use_headers: bool,
    columns: usize,
) -> (String, Vec<String>) {
    let mut out = Out::new();
    let mut previous = 0u32;
    for &(a, b, _) in DIGRAPHS {
        let r = getexactdigraph(user, u32::from(a), u32::from(b), false);
        if r != 0 && r != u32::from(b) {
            out.digraph((a, b, r), use_headers.then_some(&mut previous), columns);
        }
    }
    for (i, &d) in user.iter().enumerate() {
        if i == 0 && use_headers {
            out.header("Custom");
        }
        out.digraph(d, None, columns);
    }
    let tails = out
        .rows
        .iter()
        .enumerate()
        .map(|(i, row)| {
            if row.header {
                let next = out.rows.get(i + 1).map_or("", |n| &n.text[..n.first_cell]);
                format!("{}\n{next}", row.text)
            } else {
                row.text[..row.first_cell].to_string()
            }
        })
        .collect();
    let text = out
        .rows
        .into_iter()
        .map(|r| r.text)
        .collect::<Vec<_>>()
        .join("\n");
    (text, tails)
}

/// `check_digraph_chars_valid`.
pub(super) fn check_chars(char1: u32, char2: u32) -> Result<(), String> {
    if char2 == 0 {
        return Err(format!(
            "E1214: Digraph must be just two characters: {}",
            char::from_u32(char1).unwrap_or('\u{fffd}')
        ));
    }
    if char1 == 0x1b || char2 == 0x1b {
        return Err("E104: Escape not allowed in digraph".into());
    }
    Ok(())
}

/// `putdigraph`: `{c1}{c2} {number} ...` (bytes, decimal numbers).
pub(super) fn putdigraph(user: &mut Vec<Digr>, s: &str) -> Result<(), String> {
    let s = s.as_bytes();
    let mut i = 0;
    let white = |i: &mut usize| {
        while s.get(*i).is_some_and(|&c| c == b' ' || c == b'\t') {
            *i += 1;
        }
    };
    loop {
        white(&mut i);
        let Some(&char1) = s.get(i) else {
            return Ok(());
        };
        let char2 = s.get(i + 1).copied().unwrap_or(0);
        i += if char2 == 0 { 1 } else { 2 };
        check_chars(u32::from(char1), u32::from(char2))?;
        white(&mut i);
        if !s.get(i).is_some_and(u8::is_ascii_digit) {
            return Err("E39: Number expected".into());
        }
        let mut n: u32 = 0;
        while let Some(d) = s.get(i).filter(|c| c.is_ascii_digit()) {
            n = n.saturating_mul(10).saturating_add(u32::from(d - b'0'));
            i += 1;
        }
        register(user, u32::from(char1), u32::from(char2), n);
    }
}

// ---- digraph_get(), digraph_getlist(), digraph_set(), digraph_setlist() ------------------------

use super::{
    Editor,
    script::{Value, funcs::int},
};

const E1216: &str = "E1216: digraph_setlist() argument must be a list of lists with two items";

/// `digraph_getlist_appendpair`: `[chars, result]`.
fn pair((a, b, r): Digr) -> Value {
    // shortcut: a char of the pair above 0x7f (a byte of `digraph_set()`) is read as Latin-1, Neovim's String holds the raw byte; upgrade
    // when Strings can hold any bytes
    let chars: String = [char::from(a), char::from(b)].into_iter().collect();
    // `utf_char2bytes` of 0 is the end of the string.
    let result = char::from_u32(r)
        .filter(|&c| c != '\0')
        .map(String::from)
        .unwrap_or_default();
    Value::list(vec![
        Value::Str(chars.as_str().into()),
        Value::Str(result.as_str().into()),
    ])
}

impl Editor {
    /// `get_digraph_chars`: exactly two chars (`E1214`), valid ones.
    fn get_digraph_chars(&mut self, v: &Value) -> Option<(u32, u32)> {
        let s = self.str_chk(v);
        let mut chars = s.as_deref().unwrap_or("").chars();
        if let (Some(a), Some(b), None) = (chars.next(), chars.next(), chars.next()) {
            return match check_chars(a as u32, b as u32) {
                Ok(()) => Some((a as u32, b as u32)),
                Err(m) => {
                    self.error(m);
                    None
                }
            };
        }
        self.error(format!(
            "E1214: Digraph must be just two characters: {}",
            s.as_deref().unwrap_or("[NULL]")
        ));
        None
    }

    /// `digraph_set_common`.
    fn digraph_set_common(&mut self, chars: &Value, digraph: &Value) -> bool {
        let Some((a, b)) = self.get_digraph_chars(chars) else {
            return false;
        };
        let Some(d) = self.str_chk(digraph) else {
            return false;
        };
        let mut it = d.chars();
        let n = it.next().map_or(0, |c| c as u32);
        if it.next().is_some() {
            self.error(format!("E1215: Digraph must be one character: {d}"));
            return false;
        }
        register(&mut self.user_digraphs, a, b, n);
        true
    }
}

pub(in crate::editor) fn f_digraph_get(e: &mut Editor, a: &[Value]) -> Value {
    let Some(s) = e.str_chk(&a[0]) else {
        return Value::Str("".into());
    };
    let &[c1, c2] = s.as_bytes() else {
        e.error(format!("E1214: Digraph must be just two characters: {s}"));
        return Value::Str("".into());
    };
    let code = digraph_get(&e.user_digraphs, u32::from(c1), u32::from(c2), false);
    Value::Str(
        char::from_u32(code)
            .map(String::from)
            .unwrap_or_default()
            .as_str()
            .into(),
    )
}

pub(in crate::editor) fn f_digraph_getlist(e: &mut Editor, a: &[Value]) -> Value {
    if !e.check_opt_bool_arg(a, 0) {
        return int(0);
    }
    let all = a.first().is_some_and(|v| e.tv_bool(v));
    Value::list(list(&e.user_digraphs, all).into_iter().map(pair).collect())
}

pub(in crate::editor) fn f_digraph_set(e: &mut Editor, a: &[Value]) -> Value {
    Value::Bool(e.digraph_set_common(&a[0], &a[1]))
}

pub(in crate::editor) fn f_digraph_setlist(e: &mut Editor, a: &[Value]) -> Value {
    let Value::List(l) = &a[0] else {
        e.error(E1216);
        return Value::Bool(false);
    };
    let items: Vec<Value> = l.borrow().iter().cloned().collect();
    for item in items {
        let pair: Option<Vec<Value>> = match &item {
            Value::List(p) if p.borrow().len() == 2 => Some(p.borrow().iter().cloned().collect()),
            _ => None,
        };
        let Some(p) = pair else {
            e.error(E1216);
            return Value::Bool(false);
        };
        if !e.digraph_set_common(&p[0], &p[1]) {
            return Value::Bool(false);
        }
    }
    Value::Bool(true)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn table_is_looked_up_both_ways_and_user_digraphs_win() {
        assert!(DIGRAPHS.len() > 1300);
        for (a, b, c, want) in [
            ('e', ':', 'ë', 'ë'),
            ('E', 'u', '€', '€'),
            ('a', '!', 'à', 'à'),
            ('-', '>', '→', '→'),
            ('a', '*', 'α', 'α'),
            ('1', '2', '½', '½'),
        ] {
            assert_eq!((typed(&[], a, b), typed(&[], b, a)), (c, c), "{a}{b}");
            assert_eq!(typed(&[], a, b), want);
        }
        assert_eq!(typed(&[], 'Z', 'Q'), 'Q', "unknown: the second character");
        assert_eq!(
            typed(&[], ' ', 'a'),
            '\u{e1}',
            "a space and a character: the high bit"
        );
        assert_eq!(typed(&[], ' ', '€'), '€');
        // A user digraph wins over the table; defined again it keeps its place; 0 deletes it.
        let mut user = Vec::new();
        register(&mut user, 'e' as u32, ':' as u32, 'X' as u32);
        register(&mut user, 'a' as u32, 'b' as u32, 'Z' as u32);
        register(&mut user, 'e' as u32, ':' as u32, 'Y' as u32);
        assert_eq!(user, [(b'e', b':', 'Y' as u32), (b'a', b'b', 'Z' as u32)]);
        assert_eq!(typed(&user, 'e', ':'), 'Y');
        assert_eq!(list(&user, false), user);
        assert!(!list(&user, true).contains(&(b'e', b':', 'ë' as u32)));
        register(&mut user, 'e' as u32, ':' as u32, 0);
        assert_eq!(typed(&user, 'e', ':'), 'ë');
        assert_eq!(
            putdigraph(&mut user, "xy 65 zw"),
            Err("E39: Number expected".into())
        );
        assert_eq!(typed(&user, 'x', 'y'), 'A');
    }
}
