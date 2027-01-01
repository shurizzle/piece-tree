use piece_tree::LineEnding;

use super::{highlight as hl, registers::*, render::*, *};

pub(super) fn ed(s: &str) -> Editor {
    let mut e = Editor::new(Document::new(s), PathBuf::from("/nonexistent/rim-test"));
    // The colors of the tests are rim's own from before it followed Neovim's: what a group does to the screen is what they look at.
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e
}

/// Feeds keys; `\x1b` is Esc, `\n` Enter, `\x7f` Backspace, `\t` Tab (Ctrl+I), another control
/// char its Ctrl+letter (`\x04` Ctrl+D), `\x1e` Ctrl+^.
/// Returns false if the editor asked to quit.
/// A command that waits for a key (`:s///c`) reads the rest of `keys`, as it would read the terminal; then the reader of the test, if any.
pub(super) fn feed(e: &mut Editor, keys: &str) -> bool {
    feed_with(e, keys, None)
}

/// `feed`, with `settle` at `size` between keys as the main loop does when input waits (`Editor::settle`).
fn feed_with(e: &mut Editor, keys: &str, size: Option<(usize, usize)>) -> bool {
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let queue: Rc<RefCell<VecDeque<KeyEvent>>> = Rc::new(RefCell::new(
        keys.chars()
            .map(|c| match c {
                '\x1b' => KeyCode::Escape.into(),
                '\n' => KeyCode::Enter.into(),
                '\x7f' => KeyCode::Backspace.into(),
                '\x01'..='\x1a' | '\x1e' => char_key(c),
                c => KeyCode::Char(c).into(),
            })
            .collect(),
    ));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p) = (queue.clone(), prev.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        got.or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    let mut ok = true;
    loop {
        let Some(k) = queue.borrow_mut().pop_front() else {
            break;
        };
        if !e.key(k) {
            ok = false;
            break;
        }
        if let Some((w, h)) = size
            && !queue.borrow().is_empty()
        {
            e.settle(w, h);
        }
    }
    e.key_reader = prev.borrow_mut().take();
    ok
}

/// `f` of the editor when it waits for a key after `keys` (a command that asks, as `:s///c`); then Esc answers.
fn at_wait<T: 'static>(
    e: &mut Editor,
    keys: &str,
    f: impl FnOnce(&mut Editor) -> T + 'static,
) -> T {
    use std::{cell::RefCell, rc::Rc};
    let got: Rc<RefCell<Option<T>>> = Rc::default();
    let (g, mut f) = (got.clone(), Some(f));
    let prev = e.key_reader.replace(Box::new(move |e, _, peek| {
        if !peek && let Some(f) = f.take() {
            *g.borrow_mut() = Some(f(e));
        }
        Some(KeyCode::Escape.into())
    }));
    feed(e, keys);
    e.key_reader = prev;
    got.borrow_mut()
        .take()
        .expect("the editor waited for a key")
}

fn text(e: &Editor) -> String {
    let t = e.buf.doc.text();
    t.slice(0..t.len()).into_owned()
}

fn run(s: &str, keys: &str) -> Editor {
    let mut e = ed(s);
    assert!(feed(&mut e, keys));
    e
}

fn pos(e: &Editor) -> Pos {
    (e.win.line, e.win.col)
}

/// Unnamed register as `(text, linewise)`.
fn reg(e: &Editor) -> (String, bool) {
    e.regs.peek('"').map_or_else(Default::default, |r| {
        (r.text.clone(), r.kind == RegKind::Line)
    })
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn gutter_fits_the_widest_number() {
    let mut o = crate::editor::options::WinOpts {
        number: true,
        numberwidth: 1,
        ..Default::default()
    };
    assert_eq!(
        [1, 9, 10, 999, 1000].map(|n| gutter_width(&o, n, 9, false)),
        [2, 2, 3, 4, 5]
    );
    // 'numberwidth' is the least: 4 leaves room for 999.
    o.numberwidth = 4;
    assert_eq!(
        [1, 9, 10, 999, 1000].map(|n| gutter_width(&o, n, 9, false)),
        [4, 4, 4, 4, 5]
    );
    // 'relativenumber' alone counts the rows of the window.
    (o.number, o.relativenumber, o.numberwidth) = (false, true, 1);
    assert_eq!(gutter_width(&o, 5000, 22, false), 3);
    o.relativenumber = false;
    assert_eq!(gutter_width(&o, 5000, 22, false), 0);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn line_numbers_are_relative_except_the_cursor_line() {
    assert_eq!(line_number(4, 4, true, true), 5);
    assert_eq!(line_number(1, 4, true, true), 3);
    assert_eq!(line_number(9, 4, true, true), 5);
    assert_eq!(line_number(0, 0, true, true), 1);
    assert_eq!(line_number(1, 4, true, false), 2);
    assert_eq!(line_number(4, 4, false, true), 0);
    assert_eq!(line_number(1, 4, false, true), 3);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn word_motions_cross_lines_and_stop_on_empty_lines() {
    let s = "foo.bar  baz\n\n  qux";
    let mut e = ed(s);
    let mut got = vec![];
    for _ in 0..6 {
        feed(&mut e, "w");
        got.push(pos(&e));
    }
    assert_eq!(got, [(0, 3), (0, 4), (0, 9), (1, 0), (2, 2), (2, 4)]);
    let mut got = vec![];
    for _ in 0..6 {
        feed(&mut e, "b");
        got.push(pos(&e));
    }
    assert_eq!(got, [(2, 2), (1, 0), (0, 9), (0, 4), (0, 3), (0, 0)]);
    assert_eq!(pos(&run(s, "e")), (0, 2));
    assert_eq!(pos(&run(s, "3e")), (0, 6));
    assert_eq!(pos(&run(s, "4e")), (0, 11));
    assert_eq!(pos(&run(s, "9e")), (2, 4));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn line_motions() {
    let s = "  ab\ncdef\nx";
    assert_eq!(pos(&run(s, "$")), (0, 3));
    assert_eq!(pos(&run(s, "$^")), (0, 2));
    assert_eq!(pos(&run(s, "$0")), (0, 0));
    assert_eq!(pos(&run(s, "G")), (2, 0));
    // 'startofline' is off: `gg` keeps the column.
    assert_eq!(pos(&run(s, "Ggg")), (0, 0));
    assert_eq!(pos(&run(s, "llGgg")), (0, 2));
    assert_eq!(pos(&run(s, "2G")), (1, 0));
    assert_eq!(pos(&run(s, "9l")), (0, 3));
    assert_eq!(pos(&run(s, "lllh")), (0, 2));
    // `$` sticks to the line end across vertical moves; `j` keeps the column.
    assert_eq!(pos(&run(s, "$j")), (1, 3));
    assert_eq!(pos(&run(s, "$jj")), (2, 0));
    assert_eq!(pos(&run(s, "llljj")), (2, 0));
    assert_eq!(pos(&run(s, "llljjk")), (1, 3));
    let mut e = ed(&"x\n".repeat(20));
    e.win.rows = 10;
    e.comp_scroll();
    feed(&mut e, "\x04");
    assert_eq!(e.win.line, 5);
    feed(&mut e, "\x15\x15");
    assert_eq!(e.win.line, 0);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn operators_with_motions() {
    assert_eq!(text(&run("foo bar baz", "dw")), "bar baz");
    assert_eq!(text(&run("foo bar baz", "d2w")), "baz");
    assert_eq!(text(&run("foo bar baz", "wde")), "foo  baz");
    assert_eq!(text(&run("foo bar baz", "$db")), "foo bar z");
    assert_eq!(text(&run("foo bar baz", "wd$")), "foo ");
    assert_eq!(text(&run("foo bar baz", "wD")), "foo ");
    assert_eq!(text(&run("foo bar baz", "$d0")), "z");
    assert_eq!(text(&run("abc", "2x")), "c");
    assert_eq!(text(&run("abc", "l9x")), "a");
    // `dw` on a line's last word does not join lines, unless the count runs past the text.
    assert_eq!(text(&run("foo bar\nbaz", "wdw")), "foo \nbaz");
    assert_eq!(text(&run("foo bar\nbaz", "2dw")), "\nbaz");
    assert_eq!(text(&run("foo bar\nbaz", "3dw")), "");
    assert_eq!(text(&run("a\nb\nc\nd", "jdj")), "a\nd");
    assert_eq!(text(&run("a\nb\nc\nd", "jdG")), "a");
    assert_eq!(text(&run("a\nb\nc\nd", "Gdgg")), "");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn linewise_delete_yank_and_paste() {
    let e = run("a\nb\nc", "ddp");
    assert_eq!(text(&e), "b\na\nc");
    assert_eq!(pos(&e), (1, 0));
    assert_eq!(text(&run("a\nb\nc", "jddkP")), "b\na\nc");
    assert_eq!(text(&run("a\nb\nc", "2ddp")), "c\na\nb");
    let e = run("a\nb", "jdd");
    assert_eq!(text(&e), "a");
    assert_eq!(pos(&e), (0, 0));
    assert_eq!(text(&run("a\nb", "yyjp")), "a\nb\na");
    assert_eq!(text(&run("a\nb", "yy3p")), "a\na\na\na\nb");
    assert_eq!(text(&run("x", "dd")), "");
    assert_eq!(text(&run("x", "p")), "x");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn charwise_yank_and_paste() {
    let e = run("foo bar", "ywP");
    assert_eq!(text(&e), "foo foo bar");
    assert_eq!(pos(&e), (0, 3));
    assert_eq!(text(&run("ab", "xp")), "ba");
    assert_eq!(text(&run("ab", "x$p")), "ba");
    assert_eq!(text(&run("ab", "yl2P")), "aaab");
    // Paste after on an empty line goes at its start.
    assert_eq!(text(&run("ab\n", "ylj$p")), "ab\na");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn change_enters_insert_mode() {
    let e = run("foo bar", "cwxy\x1b");
    assert_eq!(text(&e), "xy bar");
    assert_eq!((pos(&e), &e.mode), ((0, 1), &Mode::Normal));
    assert_eq!(text(&run("foo bar baz", "c2wx\x1b")), "x baz");
    assert_eq!(text(&run("foo  bar", "lllcwx\x1b")), "fooxbar");
    assert_eq!(text(&run("a b", "lCx\x1b")), "ax");
    // Autoindent: `cc` keeps the indent.
    assert_eq!(text(&run("  a\nb", "ccx\x1b")), "  x\nb");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn insert_commands() {
    assert_eq!(text(&run("ab", "ix\x1b")), "xab");
    assert_eq!(text(&run("ab", "ax\x1b")), "axb");
    assert_eq!(text(&run("  ab", "$Ix\x1b")), "  xab");
    assert_eq!(text(&run("ab", "Ax\x1b")), "abx");
    assert_eq!(text(&run("a\nb", "ox\x1b")), "a\nx\nb");
    assert_eq!(text(&run("a\nb", "jOx\x1b")), "a\nx\nb");
    assert_eq!(text(&run("ab", "Ax\ny\x1b")), "abx\ny");
    assert_eq!(text(&run("ab", "A\x7f\x7fc\x1b")), "c");
    let e = run("ab", "A\x1b");
    assert_eq!((pos(&e), &e.mode), ((0, 1), &Mode::Normal));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn join_lines() {
    let e = run("a\n  b\nc", "J");
    assert_eq!(text(&e), "a b\nc");
    assert_eq!(pos(&e), (0, 1));
    assert_eq!(text(&run("a\nb\nc", "3J")), "a b c");
    assert_eq!(text(&run("a\n\nc", "J")), "a\nc");
    assert_eq!(text(&run("\nb", "J")), "b");
    assert_eq!(text(&run("a", "J")), "a");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn undo_groups_whole_commands_and_insert_sessions() {
    let mut e = run("", "ihello\nworld\x1b");
    feed(&mut e, "u");
    assert_eq!(text(&e), "");
    feed(&mut e, "\x12");
    assert_eq!(text(&e), "hello\nworld");
    let mut e = run("foo bar", "cwxy\x1b");
    feed(&mut e, "u");
    assert_eq!(text(&e), "foo bar");
    let mut e = run("a\nb\nc", "3J");
    feed(&mut e, "u");
    assert_eq!(text(&e), "a\nb\nc");
    let mut e = run("abc", "xxx");
    feed(&mut e, "2u");
    assert_eq!(text(&e), "bc");
    // A count that runs out is not an error (`u_doit` only says why when the first step fails): the summary of what was undone.
    feed(&mut e, "5u");
    assert_eq!(text(&e), "abc");
    assert!(e.msg().starts_with("1 change; before #1  "), "{}", e.msg());
    feed(&mut e, "5u");
    assert_eq!(
        (text(&e).as_str(), e.msg()),
        ("abc", "Already at oldest change")
    );
    feed(&mut e, "9\x12");
    assert_eq!(text(&e), "");
    feed(&mut e, "\x12");
    assert_eq!(
        (text(&e).as_str(), e.msg()),
        ("", "Already at newest change")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn new_edit_clears_redo_and_motions_add_no_groups() {
    let mut e = run("", "ia\x1bib\x1bu");
    assert_eq!(text(&e), "a");
    feed(&mut e, "ix\x1b\x12");
    assert_eq!(text(&e), "xa");
    // Esc without edits and pure motions do not push empty groups.
    feed(&mut e, "i\x1bwwbu");
    assert_eq!(text(&e), "a");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn undo_clamps_the_cursor() {
    let mut e = run("ab", "Acdef\x1b");
    assert_eq!(pos(&e), (0, 5));
    feed(&mut e, "u");
    // Undo puts the cursor where the action began (`uh_cursor = atom_origin_pos`, Neovim 0.13): before `A`.
    assert_eq!(pos(&e), (0, 0));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn quit_commands() {
    let mut e = ed("a");
    assert!(!feed(&mut e, ":q\n"));
    let mut e = ed("a");
    assert!(!feed(&mut e, ":x\n"));
    let mut e = run("a", "x:q\n");
    assert_eq!(
        e.msg(),
        "E37: No write since last change\nE162: No write since last change for buffer \"/nonexistent/rim-test\""
    );
    assert!(!feed(&mut e, ":q!\n"));
    // The save target does not exist: write-and-quit stays open.
    let mut e = run("a", "x:wq\n");
    // `filemess` of `buf_write` (the file message scrolls while exiting), then `E212` below it.
    assert_eq!(
        e.msg(),
        "\"/nonexistent/rim-test\"\nE212: Can't open file for writing: no such file or directory"
    );
    assert!(feed(&mut e, ":x\n:w\n"));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn save_writes_and_cleans() {
    let dir = env_dir();
    let path = dir.join("save.txt");
    let mut e = Editor::new(Document::new("a\nb"), path.clone());
    assert!(!feed(&mut e, "dd:wq\n"));
    assert_eq!(fs::read_to_string(&path).unwrap(), "b\n");
    let mut e = Editor::new(Document::new("a"), path.clone());
    feed(&mut e, "x:w\n");
    assert!(!e.is_dirty());
    assert!(!feed(&mut e, ":q\n"));
    fs::remove_dir_all(dir).unwrap();
}

fn env_dir() -> PathBuf {
    let dir = std::env::temp_dir().join(format!("rim-test-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    dir
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_editing_and_goto() {
    let e = run("a\nb\nc", ":3\n");
    assert_eq!((pos(&e), &e.mode), ((2, 0), &Mode::Normal));
    assert_eq!(run("a\nb\nc", ":99\n").win.line, 2);
    assert_eq!(run("a", ":foo\n").msg(), "E492: Not an editor command: foo");
    assert_eq!(run("a\nb", ":x\x7f2\n").win.line, 1);
    assert_eq!(run("a", ":\x7f").mode, Mode::Normal);
    assert_eq!(run("a", ":q\x1b").mode, Mode::Normal);
    assert_eq!(run("a", ":\n").mode, Mode::Normal);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn search_wraps_and_repeats() {
    let s = "foo\nbar foo\nfoo";
    let mut e = run(s, "/foo\n");
    assert_eq!(pos(&e), (1, 4));
    feed(&mut e, "n");
    assert_eq!(pos(&e), (2, 0));
    feed(&mut e, "n");
    assert_eq!(
        (pos(&e), e.msg()),
        ((0, 0), "/foo                                       W [1/3]")
    );
    feed(&mut e, "N");
    assert_eq!(
        (pos(&e), e.msg()),
        ((2, 0), "?foo                                       W [3/3]")
    );
    // Empty pattern reuses the last one.
    feed(&mut e, "gg/\n");
    assert_eq!(pos(&e), (1, 4));
    assert_eq!(text(&run(s, "/bar\nggdn")), "bar foo\nfoo");
    assert_eq!(run(s, "/zzz\n").msg(), "E486: Pattern not found: zzz");
    assert_eq!(run(s, "n").msg(), "E35: No previous regular expression");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn esc_and_unknown_keys_cancel_pending() {
    let e = run("a\nb", "d\x1bj");
    assert_eq!((text(&e).as_str(), e.win.line), ("a\nb", 1));
    assert_eq!(text(&run("a\nb", "dzj")), "a\nb");
    assert_eq!(run("a", "3").pending, "3");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn find_char_motions() {
    let s = "a,b,c,d";
    assert_eq!(pos(&run(s, "f,")), (0, 1));
    assert_eq!(pos(&run(s, "2f,")), (0, 3));
    assert_eq!(pos(&run(s, "f,;")), (0, 3));
    assert_eq!(pos(&run(s, "f,;;,")), (0, 3));
    assert_eq!(pos(&run(s, "fz")), (0, 0));
    assert_eq!(pos(&run(s, ";")), (0, 0));
    // `t` stops before the match; a repeat skips the adjacent one.
    assert_eq!(pos(&run(s, "t,")), (0, 0));
    assert_eq!(pos(&run(s, "t,;")), (0, 2));
    assert_eq!(pos(&run(s, "$F,")), (0, 5));
    assert_eq!(pos(&run(s, "$T,")), (0, 6));
    assert_eq!(pos(&run(s, "$T,;")), (0, 4));
    assert_eq!(pos(&run(s, "$T,,")), (0, 6));
    assert_eq!(pos(&run(s, "T,")), (0, 0));
    assert_eq!(text(&run(s, "dt,")), ",b,c,d");
    assert_eq!(text(&run(s, "df,")), "b,c,d");
    assert_eq!(text(&run(s, "d2f,")), "c,d");
    assert_eq!(text(&run(s, "$dF,")), "a,b,cd");
    assert_eq!(text(&run(s, "dfz")), s);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn replace_toggle_case_and_shift() {
    let e = run("abc", "2rx");
    assert_eq!((text(&e).as_str(), pos(&e)), ("xxc", (0, 1)));
    assert_eq!(text(&run("abc", "rx")), "xbc");
    assert_eq!(text(&run("abc", "5rx")), "abc");
    assert_eq!(run("abc", "r").pending, "r");
    let e = run("aBc", "~");
    assert_eq!((text(&e).as_str(), pos(&e)), ("ABc", (0, 1)));
    assert_eq!(text(&run("aBc", "9~")), "AbC");
    assert_eq!(text(&run("a\nb", ">>")), "    a\nb");
    assert_eq!(text(&run("a\nb", "2>>")), "    a\n    b");
    assert_eq!(text(&run("a\n\nb", ">G")), "    a\n\n    b");
    let e = run("      a", "<<");
    // 'nostartofline': the cursor goes back to the column it had.
    assert_eq!((text(&e).as_str(), pos(&e)), ("  a", (0, 0)));
    assert_eq!(text(&run("\ta", "<<")), "a");
    // The indent is rewritten: a tab goes to the next stop (2 spaces and a Tab are 4 columns, with the space 5).
    assert_eq!(text(&run("  \t a", "<<")), " a");
    // shiftwidth, and noexpandtab writing tabs then spaces.
    assert_eq!(text(&run("a", ":set sw=2\n>>")), "  a");
    assert_eq!(text(&run("  a", ":set noet\n>>")), "\t  a");
    assert_eq!(text(&run("\t\t a", ":set noet sw=3\n<<")), "\t  a");
    // Each is one undo step.
    assert_eq!(text(&run("a\nb", "2>>u")), "a\nb");
    assert_eq!(text(&run("abc", "3~u")), "abc");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn counted_inserts_repeat_the_typed_text() {
    assert_eq!(text(&run("", "3ix\x1b")), "xxx");
    assert_eq!(text(&run("z", "2Aab\x1b")), "zabab");
    assert_eq!(text(&run("a", "3ox\x1b")), "a\nx\nx\nx");
    assert_eq!(text(&run("a", "2Ox\x1b")), "x\nx\na");
    assert_eq!(text(&run("", "2ia\nb\x1b")), "a\nba\nb");
    assert_eq!(text(&run("", "3ix\x1bu")), "");
    // The count applies only to the insert it was given to.
    assert_eq!(text(&run("", "3ix\x1bay\x1b")), "xxxy");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn dot_repeats_the_last_change() {
    assert_eq!(text(&run("a b c d", "dw.")), "c d");
    assert_eq!(text(&run("abcdefg", "3x.")), "g");
    assert_eq!(text(&run("foo bar", "cwX\x1bw.")), "X X");
    assert_eq!(text(&run("a\nb", "A!\x1bj.")), "a!\nb!");
    assert_eq!(text(&run("a\nb\nc\nd", "dd2.")), "d");
    assert_eq!(text(&run("", "ihi\x1b.")), "hhii");
    assert_eq!(text(&run("", "2ix\x1b.")), "xxxx");
    assert_eq!(text(&run("abcdef", "vld.")), "ef");
    // Motions, yanks and undo do not replace the change; each replay is one undo step.
    assert_eq!(text(&run("abc", "xl.")), "b");
    assert_eq!(text(&run("abc", "xu.")), "bc");
    assert_eq!(text(&run("abc", "xyl.")), "c");
    assert_eq!(text(&run("abcd", "x.u")), "bcd");
    assert_eq!(text(&run("abc", ".")), "abc");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn visual_mode_operators() {
    let e = run("abcd", "lvld");
    assert_eq!(
        (text(&e).as_str(), &reg(&e), &e.mode),
        ("ad", &("bc".to_string(), false), &Mode::Normal)
    );
    assert_eq!(text(&run("ab\ncd", "vjd")), "d");
    assert_eq!(text(&run("abcd", "llvhhd")), "d");
    assert_eq!(text(&run("a\nb\nc", "Vjd")), "c");
    assert_eq!(text(&run("a\nb\nc", "jVkd")), "c");
    assert_eq!(text(&run("a\nb", "Vyp")), "a\na\nb");
    let e = run("abc", "lvly");
    assert_eq!((pos(&e), reg(&e).0.as_str()), ((0, 1), "bc"));
    let e = run("abc", "vlcX\x1b");
    assert_eq!(text(&e), "Xc");
    assert_eq!(text(&run("abc", "vlsX\x1b")), "Xc");
    assert_eq!(text(&run("abc", "vlx")), "c");
    assert_eq!(text(&run("a\nb\nc", "VjcX\x1b")), "X\nc");
    assert_eq!(text(&run("a\n\nb", "jvd")), "a\nb");
    assert_eq!(text(&run("aBc", "v$~")), "AbC");
    assert_eq!(text(&run("a\nB", "Vj~")), "A\nb");
    assert_eq!(text(&run("a\nb\nc", "VjJ")), "a b\nc");
    assert_eq!(text(&run("a\nb\nc", "vJ")), "a b\nc");
    assert_eq!(text(&run("a\nb", "Vj>")), "    a\n    b");
    assert_eq!(text(&run("a\nb", "Vj2>")), "        a\n        b");
    assert_eq!(text(&run("  a", "v<")), "a");
    // Motions with counts and arguments move the cursor end.
    assert_eq!(text(&run("a,b,c", "v2f,d")), "c");
    assert_eq!(text(&run("a b c", "v2wd")), "");
    // One undo step per visual operation.
    assert_eq!(text(&run("abcd", "vlldu")), "abcd");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn visual_mode_switching() {
    assert_eq!(run("a", "v").mode, Mode::Visual(VKind::Char));
    assert_eq!(run("a", "vV").mode, Mode::Visual(VKind::Line));
    assert_eq!(run("a", "Vv").mode, Mode::Visual(VKind::Char));
    assert_eq!(run("a", "vv").mode, Mode::Normal);
    assert_eq!(run("a", "VV").mode, Mode::Normal);
    assert_eq!(run("a", "v\x1b").mode, Mode::Normal);
    let e = run("abcd", "lvllo");
    assert_eq!(
        (pos(&e), e.anchor, &e.mode),
        ((0, 1), (0, 3), &Mode::Visual(VKind::Char))
    );
    // Unknown keys and Esc cancel a pending motion.
    let e = run("abc", "vZl");
    assert_eq!((pos(&e), e.pending.as_str()), ((0, 1), ""));
    assert_eq!(run("abc", "vg\x1b").pending, "");
    assert_eq!(run("abc", "vf").pending, "f");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn diff_mode_start_opens_a_window_for_each_file_as_nvim_d() {
    let dir = temp_dir("diffstart");
    for (n, t) in [
        ("a", "one\ntwo\nthree\n"),
        ("b", "one\nTWO\nthree\nfour\n"),
        ("c", "one\nthree\n"),
    ] {
        fs::write(dir.join(n), t).unwrap();
    }
    let mut args = ["a", "b", "c"].map(|n| dir.join(n)).into_iter();
    let mut stdin = || Ok(String::new());
    let mut e = Editor::start(&mut args, &mut stdin).unwrap();
    e.set_size(80, 24);
    e.diff_mode_init();
    assert!(e.win.opts.diff, "'diff' is set before the init file");
    e.open_rest(args, &mut stdin).unwrap();
    e.diff_mode_windows();
    e.finish_start();
    // `nvim --clean -d a b c` (80x24).
    let v = e.eval("map(range(1,winnr('$')), {_,w->[winbufnr(w), fnamemodify(bufname(winbufnr(w)), ':t'), winwidth(w), winheight(w), getwinvar(w,'&diff'), getwinvar(w,'&fdm'), win_screenpos(w)]}) + [winnr(), argidx()]").unwrap();
    assert_eq!(
        v.echo(),
        "[[1, 'a', 26, 22, 1, 'diff', [1, 1]], [2, 'b', 26, 22, 1, 'diff', [1, 28]], [3, 'c', 26, 22, 1, 'diff', [1, 55]], 1, 0]"
    );
    fs::remove_dir_all(dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn dash_p_opens_tab_pages_like_nvim() {
    let dir = temp_dir("dashp");
    let files: Vec<PathBuf> = ["a", "b", "c"].iter().map(|n| dir.join(n)).collect();
    for (p, text) in files.iter().zip(["a\n", "b\n", "c\n"]) {
        fs::write(p, text).unwrap();
    }
    let start = |count: i64, args: &[PathBuf]| {
        let mut it = args.iter().cloned();
        let mut stdin = || Ok(String::new());
        let mut e = Editor::start(&mut it, &mut stdin).unwrap();
        e.set_size(80, 24);
        e.set_start_tabs(count);
        e.open_rest(it, &mut stdin).unwrap();
        e
    };
    // The tab pages in order: buffer number, file name, argument index, listed, loaded.
    let state = |e: &mut Editor| -> Vec<(usize, String, usize, bool, bool)> {
        let n = e
            .eval("tabpagenr('$')")
            .unwrap()
            .echo()
            .parse::<usize>()
            .unwrap();
        feed(e, ":tabfirst\n");
        let mut out = Vec::new();
        for i in 0..n {
            let name = e
                .buf
                .path
                .as_ref()
                .and_then(|p| p.file_name())
                .map(|s| s.to_string_lossy().into_owned())
                .unwrap_or_default();
            out.push((e.buf.id, name, e.win.arg_idx, e.buf.listed, !e.buf.unloaded));
            if i + 1 < n {
                feed(e, ":tabnext\n");
            }
        }
        out
    };
    // `-p a b c`: one loaded tab page for each file; the current tab page is the first one.
    let mut e = start(3, &files);
    assert_eq!(
        (e.tabs.len() as i64, e.eval("tabpagenr()").unwrap().echo()),
        (3, "1".to_string())
    );
    assert_eq!(
        state(&mut e),
        vec![
            (1, "a".to_string(), 0, true, true),
            (2, "b".to_string(), 1, true, true),
            (3, "c".to_string(), 2, true, true),
        ]
    );
    assert_eq!(e.eval("len(getbufinfo())").unwrap().echo(), "3");
    // `-p2 a b c`: two tab pages, the third file a hidden buffer.
    let mut e = start(2, &files);
    assert_eq!(
        (e.tabs.len() as i64, e.eval("tabpagenr()").unwrap().echo()),
        (2, "1".to_string())
    );
    assert_eq!(
        state(&mut e),
        vec![
            (1, "a".to_string(), 0, true, true),
            (2, "b".to_string(), 1, true, true)
        ]
    );
    assert!(
        e.buffers
            .iter()
            .any(|b| b.id == 3 && b.unloaded && b.listed),
        "the third file is a hidden buffer"
    );
    // `-p5 a b`: the other tab pages get empty listed buffers, numbered after the argument buffers.
    let mut e = start(5, &[files[0].clone(), files[1].clone()]);
    assert_eq!(
        (e.tabs.len() as i64, e.eval("tabpagenr()").unwrap().echo()),
        (5, "1".to_string())
    );
    assert_eq!(
        state(&mut e),
        vec![
            (1, "a".to_string(), 0, true, true),
            (2, "b".to_string(), 1, true, true),
            (3, String::new(), 2, true, true),
            (4, String::new(), 3, true, true),
            (5, String::new(), 4, true, true),
        ]
    );
    // `-p1`: one tab page, the other files hidden and unloaded.
    let mut e = start(1, &files);
    assert_eq!(
        (e.tabs.len() as i64, e.eval("tabpagenr()").unwrap().echo()),
        (1, "1".to_string())
    );
    assert_eq!(state(&mut e), vec![(1, "a".to_string(), 0, true, true)]);
    assert!(
        e.buffers.iter().all(|b| b.unloaded && b.listed),
        "the other files are hidden and unloaded"
    );
    // 'tabpagemax' limits the tab pages; the files not opened stay hidden.
    let mut it = files.iter().cloned();
    let mut stdin = || Ok(String::new());
    let mut e = Editor::start(&mut it, &mut stdin).unwrap();
    e.set_size(80, 24);
    e.buf.opts.tabpagemax = 2;
    e.set_start_tabs(4);
    e.open_rest(it, &mut stdin).unwrap();
    assert_eq!(e.tabs.len(), 2);
    assert_eq!(e.eval("tabpagenr()").unwrap().echo(), "1");
    assert_eq!(
        state(&mut e),
        vec![
            (1, "a".to_string(), 0, true, true),
            (2, "b".to_string(), 1, true, true)
        ]
    );
    fs::remove_dir_all(dir).unwrap();
}

/// A directory with a short path: a message naming a file in it does not wrap at 80 columns whatever the machine's temp dir is (a
/// wrapped message waits for a key, `msg_end`).
fn short_temp_dir(name: &str) -> PathBuf {
    let dir = PathBuf::from(format!("/tmp/rim-{name}-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    dir
}

fn temp_dir(name: &str) -> PathBuf {
    let dir = std::env::temp_dir().join(format!("rim-{name}-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    dir
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn shell_and_stop_autowrite_changed_buffers() {
    // `autowrite_all` before `:!` (without a range), `:stop` (not `:stop!`) and `Ctrl+Z`.
    let dir = temp_dir("autowrite");
    let path = dir.join("f.txt");
    for (keys, written) in [
        (":!true\n", true),
        (":set noaw\n:!true\n", false),
        (":stop!\n", false),
        (":stop\n", true),
        ("\x1a", true),
    ] {
        fs::write(&path, "one\n").unwrap();
        let mut e = Editor::open(path.clone()).unwrap();
        feed(&mut e, ":set aw\nx");
        feed(&mut e, keys);
        assert_eq!(
            fs::read_to_string(&path).unwrap() == "ne\n",
            written,
            "{keys:?}"
        );
    }
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn write_asks_when_the_file_changed_since_it_was_read() {
    // `check_mtime` asks with `ask_yesno`, which waits for a key in headless Neovim: these are the rules of `bufwrite.c`.
    let dir = temp_dir("checkmtime");
    let path = dir.join("f.txt");
    let set_time = |secs: u64| {
        let t = std::time::UNIX_EPOCH + std::time::Duration::from_secs(secs);
        fs::File::options()
            .write(true)
            .open(&path)
            .unwrap()
            .set_modified(t)
            .unwrap();
    };
    for (keys, written) in [
        ("n", false),
        ("\\<Esc>", false),
        ("\\<C-C>", false),
        ("zy", true),
    ] {
        fs::write(&path, "one\n").unwrap();
        set_time(1_600_000_000);
        let mut e = Editor::open(path.clone()).unwrap();
        feed(&mut e, "x");
        fs::write(&path, "other\n").unwrap();
        set_time(1_600_000_100);
        feed(&mut e, &format!(":call feedkeys(\"{keys}\", 't') | w\n"));
        assert_eq!(
            fs::read_to_string(&path).unwrap() == "ne\n",
            written,
            "{keys:?}"
        );
        assert!(
            e.eval_text("execute('messages')")
                .unwrap()
                .contains("WARNING: The file has been changed since reading it!!!"),
            "{keys:?}"
        );
        // `:w!` does not ask.
        fs::write(&path, "other\n").unwrap();
        set_time(1_600_000_200);
        feed(&mut e, "x:w!\n");
        assert_eq!(fs::read_to_string(&path).unwrap(), "e\n", "{keys:?}");
    }
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn reload_from_disk() {
    let dir = temp_dir("reload");
    let path = dir.join("f.txt");
    fs::write(&path, "one\r\ntwo").unwrap();
    let mut e = Editor::open(path.clone()).unwrap();
    feed(&mut e, "jdd:e\n");
    assert_eq!(
        (text(&e).as_str(), e.msg()),
        ("one", "E37: No write since last change (add ! to override)")
    );
    feed(&mut e, ":e!\n");
    assert_eq!(
        (text(&e).as_str(), e.is_dirty(), e.msg()),
        ("one\ntwo", false, "")
    );
    assert_eq!(pos(&e), (0, 0));
    // The reload is an undo step of its own (`'undoreload'`): undone, the buffer is modified again.
    feed(&mut e, "u");
    assert_eq!((text(&e).as_str(), e.is_dirty()), ("one", true));
    assert!(
        e.msg().starts_with("1 line less; before #2  "),
        "{}",
        e.msg()
    );
    feed(&mut e, "\x12");
    assert_eq!((text(&e).as_str(), e.is_dirty()), ("one\ntwo", false));
    fs::write(&path, "x").unwrap();
    feed(&mut e, ":e\n");
    assert_eq!(text(&e), "x");
    fs::remove_dir_all(&dir).unwrap();
    feed(&mut e, ":e!\n");
    assert_eq!(text(&e), "");
    let mut e = Editor::open(dir.join("missing-dir/f")).unwrap();
    fs::create_dir_all(dir.join("missing-dir/f")).unwrap();
    feed(&mut e, ":e!\n");
    // A directory reads as an empty buffer too.
    assert_eq!(text(&e), "");
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg(unix)]
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn save_keeps_permissions_and_symlinks() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    use std::os::unix::fs::{PermissionsExt, symlink};
    let dir = temp_dir("perm");
    let path = dir.join("f.txt");
    fs::write(&path, "a").unwrap();
    fs::set_permissions(&path, fs::Permissions::from_mode(0o640)).unwrap();
    let link = dir.join("link.txt");
    symlink(&path, &link).unwrap();
    let mut e = Editor::open(link.clone()).unwrap();
    feed(&mut e, "rb:w\n");
    assert_eq!(
        e.msg(),
        format!(
            "\"{}\" 1L, {}B written",
            link.display(),
            fs::metadata(&path).unwrap().len()
        )
    );
    assert!(
        fs::symlink_metadata(&link)
            .unwrap()
            .file_type()
            .is_symlink()
    );
    assert_eq!(fs::read_to_string(&path).unwrap(), "b\n");
    assert_eq!(
        fs::metadata(&path).unwrap().permissions().mode() & 0o777,
        0o640
    );
    fs::remove_dir_all(&dir).unwrap();
}

/// Frame rows as text: reversed spans in `[...]`, search matches in `{...}`, the 'incsearch' match and the one the cursor is in
/// (`IncSearch`, `CurSearch`) in `{!...}`, the 'inccommand' changes in `{=...}`, trailing blanks trimmed.
fn screen(f: &Frame) -> Vec<String> {
    f.rows
        .iter()
        .map(|spans| {
            let row: String = spans
                .iter()
                .map(|s| match s.style {
                    Style::Reverse
                    | Style::Over(super::render::Under::Reverse, _)
                    | Style::Status => format!("[{}]", s.text),
                    Style::Match => format!("{{{}}}", s.text),
                    Style::IncSearch | Style::CurSearch => format!("{{!{}}}", s.text),
                    Style::Substitute => format!("{{={}}}", s.text),
                    _ => s.text.clone(),
                })
                .collect();
            row.trim_end().to_string()
        })
        .collect()
}

fn snapshot(s: &str, keys: &str, w: usize, h: usize) -> (Vec<String>, (usize, usize), bool) {
    let mut e = run(s, keys);
    let f = e.frame(w, h);
    (
        screen(&f),
        f.cursor,
        f.cursor_style.map(|s| s.ss) == Some(6),
    )
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn frame_shows_relative_numbers_status_and_cursor() {
    let (rows, cursor, bar) = snapshot("a\nbc\nd", "jl", 58, 5);
    assert_eq!(rows[..4], ["1 a", "2 bc", "1 d", "~"]);
    assert_eq!(rows[4], format!("{}2,2            All", " ".repeat(40)));
    assert_eq!((cursor, bar), ((3, 1), false));
    let (rows, _, bar) = snapshot("a", "ix", 30, 2);
    assert_eq!(
        (rows[1].as_str(), bar),
        ("-- INSERT --   1,2         All", true)
    );
    // `laststatus=2`: the status row of the window carries the file and the position, the ruler leaves the message row.
    let (rows, _, _) = snapshot("a\nbc\nd", "jl:set ls=2\n", 58, 5);
    assert!(
        rows[3].starts_with("/nonexistent/rim-test") && rows[3].ends_with("2,2            All"),
        "{:?}",
        rows[3]
    );
    // The line typed stays on the message row (Neovim).
    assert_eq!(rows[4], ":set ls=2");
    assert!(snapshot("a", "V", 20, 2).0[1].starts_with("-- VISUAL LINE --"));
    assert!(snapshot("a", "2d", 80, 2).0[1].contains("2d "));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn frame_scrolls_vertically() {
    let s: String = (1..=20).map(|i| format!("l{i}\n")).collect();
    let (rows, cursor, _) = snapshot(&s, "10j", 20, 4);
    // A jump far from the window puts the cursor line in the middle (`scroll_cursor_halfway`; Neovim: `w0` is 10).
    assert_eq!(rows[..3], [" 1 l10", "11 l11", " 1 l12"]);
    assert_eq!(cursor, (3, 1));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn frame_highlights_the_visual_selection() {
    // 0.13 (9.2.1114): the char under the cursor is in the area too.
    assert_eq!(snapshot("abcd", "lvl", 20, 2).0[0], "1 a[bc]d");
    assert_eq!(
        snapshot("ab\ncd", "lvj", 20, 3).0[..2],
        ["1 a[b]", "2 [cd]"]
    );
    assert_eq!(
        snapshot("a\n\nb", "jV", 20, 4).0[..3],
        ["1 a", "2 [ ]", "1 b"]
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn frame_renders_wide_chars_tabs_and_controls() {
    // A control char is drawn as `^A`, two cells (`transchar`).
    assert_eq!(snapshot("\tx\x01", "", 20, 2).0[0], "1     x^A");
    assert_eq!(
        snapshot("a\x7fb\u{85}c\u{200b}d", "", 30, 2).0[0],
        "1 a^?b<85>c<200b>d"
    );
    assert!(!snapshot("\tx", "l", 20, 2).2);
    assert_eq!(snapshot("\tx", "l", 20, 2).1, (6, 0));
    // Text area of 4 cells: the cursor char is always fully visible; a cut wide char shows as a space.
    let (rows, cursor, _) = snapshot("日本語abc", ":set nowrap\n", 6, 2);
    assert_eq!((rows[0].as_str(), cursor), ("1 日本", (2, 0)));
    let (rows, cursor, _) = snapshot("日本語abc", ":set nowrap\nll", 6, 2);
    assert_eq!((rows[0].as_str(), cursor), ("1 本語", (4, 0)));
    let (rows, cursor, _) = snapshot("日本語abc", ":set nowrap\nlll", 6, 2);
    assert_eq!((rows[0].as_str(), cursor), ("1 語ab", (4, 0)));
    // Combining marks take no cell.
    assert_eq!(snapshot("e\u{301}x", "", 20, 2).0[0], "1 e\u{301}x");
    assert_eq!(snapshot("e\u{301}x", "ll", 20, 2).1, (3, 0));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn grapheme_clusters_are_one_column() {
    // e + combining acute, a family emoji (ZWJ sequence), a flag (two regional indicators).
    let (acute, family, flag) = (
        "e\u{301}",
        "\u{1f468}\u{200d}\u{1f469}\u{200d}\u{1f467}",
        "\u{1f1ee}\u{1f1f9}",
    );
    let line = format!("a{acute}{family}{flag}b");
    let e = run(&line, "l");
    assert_eq!(pos(&e), (0, 1));
    assert_eq!(pos(&run(&line, "$")), (0, 4));
    assert_eq!(pos(&run(&line, "3l")), (0, 3));
    assert_eq!(pos(&run(&line, "$h")), (0, 3));
    assert_eq!(pos(&run(&line, "fb")), (0, 4));
    assert_eq!(pos(&run(&line, "$Fe")), (0, 1));
    // `x`, `r` and `~` take whole clusters; `ga` shows the first char.
    assert_eq!(text(&run(&line, "lx")), format!("a{family}{flag}b"));
    assert_eq!(text(&run(&line, "llx")), format!("a{acute}{flag}b"));
    assert_eq!(text(&run(&line, "lrz")), format!("az{family}{flag}b"));
    assert_eq!(text(&run(&line, "l~")), format!("aE\u{301}{family}{flag}b"));
    assert_eq!(text(&run(&line, "l2x")), format!("a{flag}b"));
    assert_eq!(text(&run(&line, "lvlld")), "ab");
    assert_eq!(reg(&run(&line, "lyl")).0, acute);
    // Insert: a typed combining mark joins the cluster before it; Backspace and Delete take a cluster.
    let e = run("ab", "a\u{301}");
    assert_eq!((text(&e), pos(&e)), ("a\u{301}b".into(), (0, 1)));
    assert_eq!(
        text(&run(&line, "A\x7f\x7f\x1b")),
        format!("a{acute}{family}")
    );
    assert_eq!(text(&run(&line, "li\x1b\x1bi\u{1b}")), line);
    let e = run(&line, "li");
    let mut e = e;
    e.key(KeyCode::Delete.into());
    assert_eq!(text(&e), format!("a{family}{flag}b"));
    // Words: a combining mark stays inside its word.
    assert_eq!(pos(&run("cafe\u{301} x", "w")), (0, 5));
    assert_eq!(pos(&run("x cafe\u{301}", "$b")), (0, 2));
    assert_eq!(pos(&run("x cafe\u{301}", "e")), (0, 5));
    assert_eq!(reg(&run("cafe\u{301} x", "yiw")).0, "cafe\u{301}");
    // Screen: each cluster draws as one glyph of its width.
    let (rows, cursor, _) = snapshot(&line, "$", 20, 2);
    assert_eq!(
        (rows[0].as_str(), cursor),
        (format!("1 a{acute}{family}{flag}b").as_str(), (8, 0))
    );
    assert_eq!(snapshot(&line, "ll", 20, 2).1, (4, 0));
    // A lone combining mark is drawn on a space and takes a cell.
    let (rows, cursor, _) = snapshot("\u{301}x", "l", 20, 2);
    assert_eq!((rows[0].as_str(), cursor), ("1  \u{301}x", (3, 0)));
    // Search highlights and Visual cover whole clusters.
    assert_eq!(
        snapshot(&line, "/\u{301}\n", 80, 2).0[0],
        format!("1 a{{{acute}}}{family}{flag}b")
    );
    assert_eq!(
        snapshot(&line, "lvl", 20, 2).0[0],
        format!("1 a[{acute}{family}]{flag}b")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn options_list_case_hlsearch_and_scrolloff() {
    // list: a tab is `>` then spaces (the default 'listchars' has no `eol`); a selected line end is a reversed blank.
    assert_eq!(
        snapshot("a\tb\nc", ":set list nonu nornu\n", 20, 3).0[..2],
        ["a>  b", "c"]
    );
    assert_eq!(
        snapshot("ab\nc", ":set list nonu nornu\nV", 20, 3).0[0],
        "[ab]"
    );
    assert_eq!(
        snapshot("a\tb\nc", ":set list lcs=eol:$,tab:>- nonu nornu\n", 20, 3).0[..2],
        ["a>--b$", "c$"]
    );
    // (Checked against Neovim 0.13: `a` and `b` have one attribute, the `$` another.)
    assert_eq!(
        snapshot("ab\nc", ":set list lcs=eol:$ nonu nornu\nV", 20, 3).0[0],
        "[ab][$]"
    );
    // ignorecase, smartcase: `/`, `n`, `:s`, `:g`, `*`.
    assert_eq!(pos(&run("x Ab ab", ":set ic\n/ab\n")), (0, 2));
    assert_eq!(pos(&run("x ab Ab", ":set ic scs\n/Ab\n")), (0, 5));
    assert_eq!(pos(&run("x Ab ab", ":set ic scs\n/ab\n")), (0, 2));
    assert_eq!(pos(&run("x Ab ab", ":set ic\n/ab\nn")), (0, 5));
    assert_eq!(text(&run("Ab ab", ":set ic\n:s/ab/x/g\n")), "x x");
    assert_eq!(
        text(&run("Xc\nxb\nxa", ":set ic\n:sort /x/\n")),
        "xa\nxb\nXc"
    );
    assert_eq!(text(&run("Xc\nxb\nxa", ":sort /x/\n")), "Xc\nxa\nxb");
    assert_eq!(text(&run("Ab\nab\nc", ":set ic\n:g/ab/d\n")), "c");
    assert_eq!(pos(&run("Foo x foo", ":set ic scs\n*")), (0, 6));
    assert_eq!(pos(&run("foo x Foo", ":set noic\n*")), (0, 0));
    // nohlsearch: no highlight after a search; noincsearch: no preview while typing.
    assert_eq!(
        snapshot("ab ab", ":set nohls nonu nornu\n/b\n", 80, 2).0[0],
        "ab ab"
    );
    let (rows, ..) = snapshot("ab\nxb", ":set nois nonu nornu\n/x", 20, 3);
    assert_eq!(rows[1], "xb");
    let e = run("ab\nxb", ":set nois\n/x");
    assert_eq!(pos(&e), (0, 0));
    // scrolloff: lines kept below and above the cursor; H and L stop that far from the edges.
    let lines: String = (0..30).map(|i| format!("{i}\n")).collect();
    let mut e = run(&lines, ":set so=2 nonu nornu\n");
    e.frame(10, 7);
    feed(&mut e, "4j");
    assert_eq!(screen(&e.frame(10, 7))[0], "1");
    feed(&mut e, "j");
    assert_eq!(e.frame(10, 7).cursor, (0, 3));
    feed(&mut e, "Lk");
    e.frame(10, 7);
    feed(&mut e, "H");
    assert_eq!(e.win.line, e.win.top + 2);
    feed(&mut e, "gg");
    assert_eq!(screen(&e.frame(10, 7))[0], "0");
    feed(&mut e, "L");
    assert_eq!(e.win.line, 3);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn jump_and_change_lists() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    // Ctrl+O back through the jumps, Ctrl+I (Tab) forward again.
    let mut e = run("0\n1\n2\n3\n4", "Ggg");
    feed(&mut e, "\x0f");
    assert_eq!(pos(&e), (4, 0));
    feed(&mut e, "\x0f");
    assert_eq!(pos(&e), (4, 0));
    feed(&mut e, "\t");
    assert_eq!(pos(&e), (0, 0));
    // Entries follow edits: a line inserted above moves them.
    let mut e = run("a\nb\nc\nd", "3Ggg");
    feed(&mut e, "Ox\x1b\x0f");
    assert_eq!(pos(&e), (3, 0));
    // A jump into another buffer switches back to it.
    let dir = std::env::temp_dir().join(format!("rim-jumps-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let other = dir.join("o.txt");
    fs::write(&other, "o1\no2\no3").unwrap();
    let mut e = run("a\nb", "G");
    feed(&mut e, &format!(":e {}\nG\x0f", other.display()));
    assert_eq!((e.buf.id, pos(&e)), (2, (0, 0)));
    fs::remove_dir_all(&dir).unwrap();
    // g; and g, walk the changes, newest first; a change on the same line replaces the entry.
    let mut e = run("a\nb\nc\nd", "x3Gxlx");
    feed(&mut e, "ggg;");
    assert_eq!(e.win.line, 2);
    feed(&mut e, "g;");
    assert_eq!(e.win.line, 0);
    feed(&mut e, "g;");
    assert_eq!((e.win.line, e.msg()), (0, "E662: At start of changelist"));
    feed(&mut e, "g,");
    assert_eq!(e.win.line, 2);
    feed(&mut e, "g,");
    assert_eq!(e.msg(), "E663: At end of changelist");
    assert_eq!(run("a", "g;").msg(), "E664: Changelist is empty");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn gv_gi_gj_gp_and_bracket_p() {
    // gv: the last selection again; an edit before it in the line does not move its columns (Neovim's `b_visual` is a line and a column).
    let e = run("abc def", "lvl\x1b$0iXY\x1bgv");
    assert_eq!(
        (e.mode == Mode::Visual(VKind::Char), e.anchor, pos(&e)),
        (true, (0, 1), (0, 2))
    );
    assert_eq!(run("ab\ncd", "Vj\x1bgggvd").buf.doc.text().len(), 0);
    // `nv_gv_cmd` only beeps: no message.
    assert_eq!(run("a", "gv").msg(), "");
    // gi: Insert where it was last left.
    assert_eq!(text(&run("abc", "Ax\x1b0giy\x1b")), "abcxy");
    // gJ: join without touching blanks.
    assert_eq!(text(&run("a\n  b\nc", "3gJ")), "a  bc");
    // gp/gP: the cursor goes just after the pasted text.
    let e = run("a\nb", "yygp");
    assert_eq!((text(&e), pos(&e)), ("a\na\nb".into(), (2, 0)));
    let e = run("ab", "ylgp");
    assert_eq!((text(&e), pos(&e)), ("aab".into(), (0, 2)));
    let e = run("ab", "lylgP");
    assert_eq!((text(&e), pos(&e)), ("abb".into(), (0, 2)));
    // ]p: a linewise paste takes the cursor line's indent.
    assert_eq!(text(&run("x\n    y", "yyj]p")), "x\n    y\n    x");
    assert_eq!(
        text(&run("  a\n    b\nc", "2yyG]p")),
        "  a\n    b\nc\na\n  b"
    );
    assert_eq!(
        text(&run("\ta\n  b", ":set noet ts=2\nyyj]p")),
        "\ta\n  b\n\ta"
    );
    assert_eq!(text(&run("ab", "yl]p")), "aab");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn replace_mode() {
    assert_eq!(text(&run("abc", "Rxy\x1b")), "xyc");
    assert_eq!(text(&run("abc", "Rxyzw\x1b")), "xyzw");
    // Backspace puts back what was typed over, and removes what was added.
    assert_eq!(text(&run("abc", "Rxyz\x7f\x7f\x1b")), "xbc");
    assert_eq!(text(&run("ab", "Rxyz\x7f\x7f\x7f\x7f\x1b")), "ab");
    // Clusters are replaced whole; counts and `.` repeat; one undo step.
    assert_eq!(text(&run("e\u{301}x", "Ra\x1b")), "ax");
    assert_eq!(text(&run("abcdef", "2Rxy\x1b")), "xyxyef");
    assert_eq!(text(&run("abcd", "Rx\x1bl.")), "xxcd");
    assert_eq!(text(&run("abc", "Rxy\x1bu")), "abc");
    // The cursor is the underline of `r` in 'guicursor' (`hor20`, steady), not the bar of Insert.
    let mut e = run("abc", "R");
    let f = e.frame(40, 2);
    assert!(screen(&f)[1].contains("REPLACE") && f.cursor_style.map(|s| s.ss) == Some(4));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn scroll_lines_and_pages() {
    let lines: String = (0..30).map(|i| format!("{i}\n")).collect();
    let mut e = run(&lines, ":set nonu nornu\n");
    let top = |e: &mut Editor| screen(&e.frame(10, 7))[0].clone();
    assert_eq!(top(&mut e), "0");
    // Ctrl+E scrolls a line down, pulling the cursor along when it would leave the screen.
    feed(&mut e, "\x05");
    assert_eq!((top(&mut e), e.win.line), ("1".into(), 1));
    feed(&mut e, "3\x05");
    assert_eq!((top(&mut e), e.win.line), ("4".into(), 4));
    // Ctrl+Y scrolls up; the cursor stays while it is on screen.
    feed(&mut e, "\x19");
    assert_eq!((top(&mut e), e.win.line), ("3".into(), 4));
    feed(&mut e, "5\x19");
    assert_eq!((top(&mut e), e.win.line), ("0".into(), 4));
    // Ctrl+F/Ctrl+B: a page is the screen minus two lines.
    feed(&mut e, "\x06");
    assert_eq!((top(&mut e), e.win.line), ("4".into(), 4));
    feed(&mut e, "\x06");
    assert_eq!((top(&mut e), e.win.line), ("8".into(), 8));
    feed(&mut e, "\x02");
    assert_eq!((top(&mut e), e.win.line), ("4".into(), 9));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn insert_mode_ctrl_keys() {
    // Ctrl+W: the word before the cursor, then blanks and the word; at the line start, the line break.
    assert_eq!(text(&run("foo bar", "A\x17\x1b")), "foo ");
    assert_eq!(text(&run("foo bar  ", "A\x17\x1b")), "foo ");
    assert_eq!(text(&run("foo.bar", "A\x17\x17\x1b")), "foo");
    assert_eq!(text(&run("a\nb", "jI\x17\x1b")), "ab");
    // Ctrl+U: back to the indent, then to the line start.
    assert_eq!(text(&run("  ab cd", "A\x15\x1b")), "  ");
    assert_eq!(text(&run("  ab", "A\x15\x15\x1b")), "");
    // Ctrl+R x: a register's text; Ctrl+V: the next key as itself.
    assert_eq!(text(&run("ab", "yiwA \x12\"\x1b")), "ab ab");
    assert_eq!(text(&run("ab", "yyA\x120\x1b")), "abab\n");
    assert_eq!(text(&run("", ":set et\ni\x16\tx\x16\x01\x1b")), "\tx\x01");
    // Ctrl+O: one Normal command, then Insert again at the cursor (also past the line end).
    let e = run("abc\ndef", "A\x0fjx");
    assert_eq!(
        (text(&e), e.mode == Mode::Insert),
        ("abc\ndefx".into(), true)
    );
    let e = run("abc", "A\x0fzzx");
    assert_eq!(text(&e), "abcx");
    let e = run("abc", "A\x0f:s/a/z/\nq\x1b");
    // `:s` leaves the cursor at the line start, as in vim.
    assert_eq!(text(&e), "qzbc");
    // A count is dropped after Ctrl+O; Ctrl+W replays with one.
    assert_eq!(text(&run("", "3iab\x0f0x\x1b")), "xab");
    assert_eq!(text(&run("", "2ix y\x17\x1b")), "x x ");
}

/// The texts of history `t` (0 commands, 1 searches), oldest first.
fn hist(e: &Editor, t: usize) -> Vec<String> {
    e.history.list(t).iter().map(|h| h.text.clone()).collect()
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_history_completion_and_registers() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let line = |e: &Editor| match &e.mode {
        Mode::Command(s) | Mode::Search(s) => s.clone(),
        _ => panic!("not on the command line"),
    };
    let (up, down) = (KeyEvent::from(KeyCode::Up), KeyEvent::from(KeyCode::Down));
    // Up/Down walk the history, newest first, matching what was typed; past the newest, the typed text.
    let mut e = run("a", ":set ts=2\n:set nu\n:noh\n:se");
    e.key(up);
    assert_eq!(line(&e), "set nu");
    e.key(up);
    assert_eq!(line(&e), "set ts=2");
    e.key(up);
    assert_eq!(line(&e), "set ts=2");
    e.key(down);
    assert_eq!(line(&e), "set nu");
    e.key(down);
    assert_eq!(line(&e), "se");
    // Searches have their own history; a repeat is kept once.
    let mut e = run("ab", "/a\n/b\n/b\n:noh\n/");
    e.key(up);
    assert_eq!(line(&e), "b");
    e.key(up);
    assert_eq!(line(&e), "a");
    e.key(KeyCode::Enter.into());
    // `in_history`: the repeat moves to the end.
    assert_eq!(hist(&e, 1), ["b", "a"]);
    // Tab completes command names, cycling; Shift+Tab goes back.
    let mut e = run("a", ":und");
    feed(&mut e, "\t");
    assert_eq!(line(&e), "undo");
    feed(&mut e, "\t");
    assert_eq!(line(&e), "undojoin");
    e.key(KeyCode::BackTab.into());
    assert_eq!(line(&e), "undo");
    feed(&mut e, "\n");
    assert_eq!(e.msg(), "Already at oldest change");
    // File names after `:e`.
    let dir = std::env::temp_dir().join(format!("rim-cmdline-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    fs::write(dir.join("only.txt"), "x").unwrap();
    let mut e = run("a", &format!(":e {}/o", dir.display()));
    feed(&mut e, "\t");
    assert_eq!(line(&e), format!("e {}/only.txt", dir.display()));
    fs::remove_dir_all(&dir).unwrap();
    // Ctrl+R x inserts a register (without the line break of a linewise one).
    let mut e = run("foo bar", "yiwyy:s/\x12\"");
    assert_eq!(line(&e), "s/foo bar");
    feed(&mut e, "\x7f\x7f\x7f\x7f/x/\n");
    assert_eq!(text(&e), "x bar");
    let e = run("foo", "yiw/\x12\"");
    assert_eq!(line(&e), "foo");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn init_file_sets_options() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = std::env::temp_dir().join(format!("rim-init-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let dir = fs::canonicalize(&dir).unwrap();
    let path = dir.join("init");
    let mut e = ed("a");
    e.load_init(&path);
    assert_eq!(
        (e.msg(), e.buf.opts.tabstop),
        ("i insert | Esc normal | :w save | :q quit", 4)
    );
    fs::write(&path, "\" comment\n\nset noet sw=2\n:se ts=8\n  set list\n").unwrap();
    e.load_init(&path);
    let o = &e.buf.opts;
    assert_eq!(
        (o.expandtab, o.shiftwidth, o.tabstop, o.list),
        (false, 2, 8, true)
    );
    fs::write(&path, "syntax off\n").unwrap();
    e.load_init(&path);
    assert!(!e.syntax_on);
    fs::write(&path, "syn on\nsyntax maybe\nfrob x y").unwrap();
    e.msgs.redir = Some(String::new());
    e.load_init(&path);
    assert!(e.syntax_on);
    assert_eq!(
        e.msgs.redir.take().unwrap(),
        format!(
            "\nError in {}:\nline    2:\nE410: Invalid :syntax subcommand: maybe\nline    3:\nE492: Not an editor command: frob x y",
            path.display()
        )
    );
    // Errors name their lines; the other lines still apply.
    fs::write(&path, "set nu\nfrob x y\nset foo\nset rnu!").unwrap();
    let mut e = ed("a");
    e.msgs.redir = Some(String::new());
    e.load_init(&path);
    assert_eq!(
        e.msgs.redir.take().unwrap(),
        format!(
            "\nError in {}:\nline    2:\nE492: Not an editor command: frob x y\nline    3:\nE518: Unknown option: foo",
            path.display()
        )
    );
    assert!(!e.win.opts.relativenumber);
    // A buffer opened later shows with the window's options.
    let other = dir.join("b.txt");
    e.open_more(other).unwrap();
    feed(&mut e, ":b2\n");
    assert!(e.buffers.len() == 1 && !e.win.opts.relativenumber);
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn frame_wraps_long_lines() {
    // Text area of 4 cells: rows break on cell width, a wide char that does not fit starts the next row.
    let (rows, cursor, _) = snapshot("abcdefghij\nx", "", 6, 5);
    assert_eq!(rows[..4], ["1 abcd", "  efgh", "  ij", "1 x"]);
    assert_eq!(cursor, (2, 0));
    let (rows, cursor, _) = snapshot("abcdefghij\nx", "7l", 6, 5);
    assert_eq!((rows[1].as_str(), cursor), ("  efgh", (5, 1)));
    let (rows, cursor, _) = snapshot("abc日本", "", 6, 3);
    assert_eq!(
        (rows[..2].to_vec(), cursor),
        (["1 abc>", "  日本"].map(String::from).to_vec(), (2, 0))
    );
    // Selected line break stays on the last row; an empty line is one row; the cursor line pads one row.
    assert_eq!(
        snapshot("abcde\nf", "V", 6, 4).0[..3],
        ["1 [abcd]", "  [e]", "1 f"]
    );
    assert_eq!(snapshot("\nf", "", 6, 3).0[..2], ["1", "1 f"]);
    // Scrolls by screen rows: the cursor line must fit.
    let (rows, cursor, _) = snapshot("a\nbcdefgh\nk", "G", 6, 4);
    assert_eq!(
        (rows[..3].to_vec(), cursor),
        (
            ["1 bcde", "  fgh", "3 k"].map(String::from).to_vec(),
            (2, 2)
        )
    );
    // A cursor line taller than the screen shows its first rows.
    assert_eq!(
        snapshot("a\nbcdefghij", "j", 6, 3).0[..2],
        ["2 bcde", "  fghi"]
    );
    // Cursor at the end of a full row stays on screen.
    assert_eq!(snapshot("abcd", "A", 6, 3).1, (5, 0));
    // nowrap: sideways scroll again.
    // Far off: the cursor goes in the middle (`curs_columns`, recorded in `cases/sidescroll.vim`).
    assert_eq!(snapshot("abcdefghij", ":set nowrap\n$", 6, 3).0[0], "1 hij");
    assert_eq!(
        snapshot("abcdefghij", ":set nowrap\n:set wrap\n$", 6, 4).0[2],
        "  ij"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn wrap_screen_rows_motions_and_scroll() {
    let w = |s: &str, keys: &str, h: usize| {
        let mut e = ed(s);
        e.frame(6, h); // text area of 4 cells
        feed(&mut e, keys);
        e
    };
    // gj/gk walk screen rows, keep the screen column through short rows, and cross lines.
    let e = w("abcdefghij\nxy\nklmnopqr", "lgj", 8);
    assert_eq!(pos(&e), (0, 5));
    assert_eq!(pos(&w("abcdefghij\nxy", "lgjgj", 8)), (0, 9));
    assert_eq!(pos(&w("abcdefghij\nxy\nklmnopqr", "llllllgjgj", 8)), (1, 1));
    assert_eq!(
        pos(&w("abcdefghij\nxy\nklmnopqr", "llllllgjgjgj", 8)),
        (2, 2)
    );
    assert_eq!(
        pos(&w("abcdefghij\nxy\nklmnopqr", "llllllgjgjgjgk", 8)),
        (1, 1)
    );
    assert_eq!(pos(&w("abcdefghij\nxy\nklmnopqr", "G$gk", 8)), (2, 3));
    assert_eq!(pos(&w("abcdefghij\nxy\nklmnopqr", "G$2gk", 8)), (1, 1));
    assert_eq!(pos(&w("abcdefghij\nxy\nklmnopqr", "G99gj", 8)), (2, 4));
    assert_eq!(pos(&w("abcdefghij\nxy", "99gk", 8)), (0, 0));
    assert_eq!(pos(&w("abcdefghij\nxy", "jgk", 8)), (0, 8));
    assert_eq!(text(&w("abcdefghij", "ldgj", 8)), "afghij");
    // Without wrap gj is j.
    assert_eq!(pos(&w("abcdefghij\nxy", ":set nowrap\ngj", 8)), (1, 0));
    // H/M/L count rows: lines take 3, 1, 2, 1, 1 rows; L is the last line shown whole.
    let s = "abcdefghij\nx\nklmnopqr\nz\nw";
    assert_eq!(pos(&w(s, "L", 8)).0, 3);
    assert_eq!(pos(&w(s, "L", 7)).0, 2);
    assert_eq!(pos(&w(s, "M", 8)).0, 1);
    // Ctrl-D (`pagescroll`): the window scrolls half a screen of rows without showing more of the end of the text, the line
    // that is partly shown goes too, and the cursor moves as many rows as were asked.
    for (keys, line) in [("\x04", 2), ("\x04\x04", 4), ("G\x15", 2)] {
        assert_eq!(pos(&w(s, keys, 7)).0, line, "{keys:?}");
    }
    // A cursor line taller than the screen scrolls inside itself.
    let mut e = w("abcdefghijklmnop", "$", 3);
    // (`<<<` marks the skipped part, after the digits of the number, which stay with both 'number' and 'relativenumber': `w_skipcol` is not 0.)
    assert_eq!(screen(&e.frame(6, 3))[..2], ["1<<<kl", "  mnop"]);
    assert_eq!(e.frame(6, 3).cursor, (5, 1));
    feed(&mut e, "0");
    assert_eq!(screen(&e.frame(6, 3))[..2], ["1 abcd", "  efgh"]);
    // cursorline covers every row of the cursor line.
    let mut e = w("abcdefghij\nx", "", 5);
    assert_eq!(e.frame(6, 5).cursor_line, Some(0..3));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn tabs_go_to_the_next_stop_and_over_the_edge_of_a_wrapped_row() {
    use crate::keys::{MouseButton as B, MouseEvent, MouseEventKind as K};
    use std::time::Instant;
    // A Tab ends at the next multiple of 'tabstop', not `tabstop` cells on: `a` + Tab is 4 cells at ts=4, so `b` is in cell 4.
    let (rows, ..) = snapshot("a\tb", ":set ts=4 list nonu nornu\n", 20, 2);
    assert_eq!(rows[0], "a>  b");
    // With 4 text cells and ts=8 the Tab in "abc\td" starts in the last cell of row 0, fills row 1 and ends there (checked
    // against Neovim: the text area of 8 cells shows `a`, a Tab to the edge, then the rest of the line on the next row).
    let (rows, cursor, _) = snapshot("abc\td", ":set ts=8 list\n3l", 6, 4);
    assert_eq!(rows[..3], ["1 abc>", "", "  d"]);
    // The cursor on a Tab is on its first cell with `list`, and in Normal mode without it on its last: row 1, last cell.
    assert_eq!(cursor, (5, 0));
    assert_eq!(snapshot("abc\td", ":set ts=8\n3l", 6, 4).1, (5, 1));
    let (_, cursor, _) = snapshot("abc\td", ":set ts=8 list\nA", 6, 4);
    assert_eq!(cursor, (3, 2));
    // A click on the rest of the Tab over the edge puts the cursor on the Tab.
    let mut e = run("abc\td", ":set ts=8\n");
    e.frame(6, 4);
    for kind in [K::Down(B::Left), K::Up(B::Left)] {
        e.mouse(
            MouseEvent {
                kind,
                column: 3,
                row: 1,
                modifiers: KeyModifiers::NONE,
            },
            Instant::now(),
        );
    }
    assert_eq!(pos(&e), (0, 3));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn smarttab_softtabstop_and_varsofttabstop_in_insert_mode() {
    // 'smarttab': a Tab in the indent is a 'shiftwidth', and Backspace there goes back to the previous one.
    let setup = ":set sw=4 ts=8 et sta\n";
    assert_eq!(text(&run("x", &format!("{setup}I\t\ty\x1b"))), "        yx");
    assert_eq!(text(&run("x", &format!("{setup}I\t\t\x7fy\x1b"))), "    yx");
    // Without 'expandtab' the blanks are turned into Tabs where they fit.
    assert_eq!(
        text(&run("x", ":set sw=4 ts=8 noet sta\nI\t\ty\x1b")),
        "\tyx"
    );
    // 'softtabstop' works after text too; a negative value is 'shiftwidth'.
    assert_eq!(
        text(&run("ab", ":set ts=8 sw=4 et nosta sts=-1\nA\tx\x1b")),
        "ab  x"
    );
    assert_eq!(
        text(&run("ab", ":set ts=8 sw=4 et nosta sts=-1\nA\t\t\x7fx\x1b")),
        "ab  x"
    );
    // `varsofttabstop` is a list.
    assert_eq!(
        text(&run("ab", ":set ts=8 et nosta vsts=2,4\nA\t\tx\x1b")),
        "ab        x"
    );
    // Typed one key at a time, a space is `inserted_space`: Backspace deletes it alone (from a macro or `:normal` a run of
    // printable chars is taken from the typeahead at once, and only its first char counts).
    assert_eq!(
        text(&run("abc", ":set ts=8 sw=4 et nosta sts=4\nAx  \x7f\x1b")),
        "abcx "
    );
    let mut e = ed("abc");
    feed(&mut e, ":set ts=8 sw=4 et nosta sts=4\n");
    e.command("normal! Ax  \x7f");
    assert_eq!(text(&e), "abcx");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn vartabstop_sets_the_stops_drawn_clicked_and_retabbed() {
    use crate::keys::{MouseButton as B, MouseEvent, MouseEventKind as K};
    use std::time::Instant;
    // Stops at 2, 6 and then every 4: `a` + Tab fills 1 cell, `b` + Tab fills 3.
    let (rows, ..) = snapshot("a\tb\tc", ":set vts=2,4 list nonu nornu\n", 20, 2);
    assert_eq!(rows[0], "a>b>  c");
    // A click on the third cell of the second Tab (cells 3 to 5) puts the cursor on it.
    let mut e = run("a\tb\tc", ":set vts=2,4 nonu nornu\n");
    e.frame(20, 3);
    for kind in [K::Down(B::Left), K::Up(B::Left)] {
        e.mouse(
            MouseEvent {
                kind,
                column: 5,
                row: 0,
                modifiers: KeyModifiers::NONE,
            },
            Instant::now(),
        );
    }
    assert_eq!(pos(&e), (0, 3));
    // `:retab` with a list: the widths are measured with the stops now, the new text is made for the ones given, and a
    // list in use (or more than one stop) is kept as 'vartabstop'; one stop and no list is the new 'tabstop'.
    let e = run("\tx", ":set ts=8 et\n:retab 4,8\n");
    assert_eq!(
        (
            text(&e).as_str(),
            e.buf.opts.vartabstop.as_str(),
            e.buf.opts.tabstop
        ),
        ("        x", "4,8", 8)
    );
    let e = run("\tx", ":set ts=8 noet\n:retab 4\n");
    assert_eq!(
        (
            text(&e).as_str(),
            e.buf.opts.vartabstop.as_str(),
            e.buf.opts.tabstop
        ),
        ("\t\tx", "", 4)
    );
    let e = run("\t\tx", ":set vts=2,4 noet\n:retab 3\n");
    assert_eq!(
        (text(&e).as_str(), e.buf.opts.vartabstop.as_str()),
        ("\t\tx", "3")
    );
    // A bad list gives the message of `tabstop_set`, then the one of the option.
    let e = run("a", ":set vts=4,\n");
    assert_eq!(e.msg(), "E475: Invalid argument: 4,: vts=4,");
    assert_eq!(e.buf.opts.vartabstop, "");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn wrapped_rows_with_visual_mode_tabs_wide_chars_and_cursorline() {
    let w = |s: &str, keys: &str| {
        let mut e = ed(s);
        e.frame(6, 8); // text area of 4 cells
        feed(&mut e, keys);
        e
    };
    // gj/gk over a tab (3 cells after `a`, up to the stop at 4) and wide chars (2 cells) keep the screen column.
    assert_eq!(
        [
            pos(&w("a\tbcdefg", "gj")),
            pos(&w("a\tbcdefg", "gjgj")),
            pos(&w("a\tbcdefg", "gjgjgj"))
        ],
        [(0, 2), (0, 6), (0, 6)]
    );
    assert_eq!(
        [
            pos(&w("日本語日本語", "lgj")),
            pos(&w("日本語日本語", "lgjgj")),
            pos(&w("日本語日本語", "lgjgjgk"))
        ],
        [(0, 3), (0, 5), (0, 3)]
    );
    // gj extends a Visual selection by rows, drawn on every row it covers.
    let mut e = w("abcdefghij", "vgj");
    assert_eq!(pos(&e), (0, 4));
    assert_eq!(
        screen(&e.frame(6, 8))[..3],
        ["1 [abcd]", "  [e]fgh", "  ij"]
    );
    // Operators with gj: exclusive, so `ygjP` pastes the rows' chars before the cursor row's column.
    assert_eq!(text(&w("abcdefghij", "ygjP")), "abcdabcdefghij");
    assert_eq!(text(&w("日本語日本語", "lcgjX")), "日X日本語");
    // Block selection with wrap: the columns on every line, `$` to the end of each line.
    let mut e = w("abcdefghij\nklmnopqrst", "\x16jl");
    assert_eq!(
        screen(&e.frame(6, 8))[..6],
        ["1 [ab]cd", "  efgh", "  ij", "2 [kl]mn", "  opqr", "  st"]
    );
    let mut e = w("abcdefghij\nklmno", "\x16j$");
    assert_eq!(
        screen(&e.frame(6, 8))[..5],
        ["1 [abcd]", "  [efgh]", "  [ij]", "2 [klmn]", "  [o]"]
    );
    // The cursorline background is set on every span of the text of every row of the cursor line (not the number column), and on no other.
    let mut e = w("abcdefghij\nx", "");
    let f = e.frame(6, 6);
    let mut out = Vec::new();
    draw(&f, &mut Shown::default(), &mut out).unwrap();
    let out = String::from_utf8(out).unwrap();
    assert_eq!(f.cursor_line, Some(0..3));
    let mut term = Term::new(6, 6);
    term.write(&out);
    assert!(
        term.bgs[..3]
            .iter()
            .all(|r| *r == [0, 0, 236, 236, 236, 236])
            && term.bgs[3..].iter().flatten().all(|&b| b != 236),
        "{:?}",
        term.bgs
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn frame_shows_the_command_line() {
    let (rows, cursor, bar) = snapshot("a", ":wq", 20, 3);
    assert_eq!((rows[2].as_str(), cursor, bar), (":wq", (3, 2), false));
    let (rows, cursor, _) = snapshot("a", "/日本", 20, 2);
    assert_eq!((rows[1].as_str(), cursor), ("/日本", (5, 1)));
    assert_eq!(snapshot("a", ":abcdef", 4, 2).1, (3, 1));
    assert_eq!(fit("a\tb", 5), "a^Ib ");
    assert_eq!(fit("日本", 3), "日 ");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn draw_emits_text_and_cursor_shape() {
    let mut e = run("hello", "");
    let mut out = Vec::new();
    draw(&e.frame(20, 2), &mut Shown::default(), &mut out).unwrap();
    let out = String::from_utf8(out).unwrap();
    assert!(out.contains("hello") && out.contains("\x1b[2 q"), "{out:?}");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn cursor_line_is_padded_and_drawn_on_its_background() {
    let mut e = run("a\nb日\nc", "j");
    let f = e.frame(10, 4);
    assert_eq!(f.cursor_line, Some(1..2));
    let row: String = f.rows[1].iter().map(|s| s.text.as_str()).collect();
    assert_eq!(row, "2 b日     ");
    assert_eq!(
        f.rows[0]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>(),
        "1 a"
    );
    let mut out = Vec::new();
    draw(&f, &mut Shown::default(), &mut out).unwrap();
    let out = String::from_utf8(out).unwrap();
    // Every cell of the text of the cursor row, and only those, gets the background (the number has its own colors).
    let mut term = Term::new(10, 4);
    term.write(&out);
    assert_eq!(
        term.bgs[1],
        [0, 0, 236, 236, 236, 236, 236, 236, 236, 236],
        "{out:?}"
    );
    assert!(
        term.bgs[0].iter().chain(&term.bgs[2]).all(|&b| b != 236),
        "{out:?}"
    );
    // Line numbers: orange on the cursor line, grey elsewhere.
    assert_eq!(f.rows[1][0].style, Style::CurrentNumber);
    assert_eq!(f.rows[0][0].style, Style::Number);
    assert_eq!(out.matches("\x1b[38;5;214m").count(), 1);
    assert_eq!(out.matches("\x1b[38;5;243m").count(), 2);
    let mut e = run(&"x\n".repeat(10), "8j");
    assert_eq!(e.frame(10, 4).cursor_line, Some(1..2));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn word_objects() {
    let s = "foo bar.baz  qux";
    assert_eq!(text(&run(s, "wdiw")), "foo .baz  qux");
    // No trailing blanks before `.`: the leading ones go.
    assert_eq!(text(&run(s, "wdaw")), "foo.baz  qux");
    assert_eq!(text(&run(s, "daw")), "bar.baz  qux");
    // Last word: no trailing blanks, so the leading ones go.
    assert_eq!(text(&run(s, "$daw")), "foo bar.baz");
    assert_eq!(text(&run(s, "wdiW")), "foo   qux");
    assert_eq!(text(&run(s, "d3iw")), ".baz  qux");
    assert_eq!(text(&run(s, "d2aw")), ".baz  qux");
    // On blanks: `iw` is the blanks, `aw` adds the next word.
    assert_eq!(text(&run(s, "4whdiw")), "foo bar.bazqux");
    assert_eq!(text(&run(s, "4whdaw")), "foo bar.baz");
    assert_eq!(text(&run("foo.bar", "daw")), ".bar");
    assert_eq!(text(&run("a\n\nb", "jdiw")), "a\n\nb");
    let e = run(s, "wciwX\x1bww.");
    assert_eq!(text(&e), "foo X.X  qux");
    assert_eq!(reg(&run(s, "wyiw")).0, "bar");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn quote_objects() {
    let s = r#"say "hi there" 'x' now"#;
    assert_eq!(text(&run(s, r#"fhdi""#)), r#"say "" 'x' now"#);
    assert_eq!(text(&run(s, r#"fhda""#)), "say 'x' now");
    // Before the first quote: the next pair.
    assert_eq!(text(&run(s, r#"di""#)), r#"say "" 'x' now"#);
    assert_eq!(text(&run(s, "di'")), r#"say "hi there" '' now"#);
    assert_eq!(text(&run(s, "$di'")), s);
    assert_eq!(text(&run(r#""a""#, r#"ci"X"#)), r#""X""#);
    assert_eq!(text(&run("`a`", "da`")), "");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn bracket_objects() {
    let s = "f(a, (b), c)";
    assert_eq!(text(&run(s, "fbdi(")), "f(a, (), c)");
    assert_eq!(text(&run(s, "fbda(")), "f(a, , c)");
    assert_eq!(text(&run(s, "fb2di(")), "f()");
    assert_eq!(text(&run(s, "fbdib")), "f(a, (), c)");
    assert_eq!(text(&run(s, "fbdi)")), "f(a, (), c)");
    // On a bracket: that pair.
    assert_eq!(text(&run(s, "f(di(")), "f()");
    assert_eq!(text(&run(s, "$di(")), "f()");
    // Not inside any pair: the next one forward.
    assert_eq!(text(&run(s, "di(")), "f()");
    assert_eq!(text(&run(s, "fbdi[")), s);
    assert_eq!(text(&run("[a] {b} <c>", "di[wdi{wdi<")), "[] {} <>");
    assert_eq!(text(&run("{b}", "diB")), "{}");
    assert_eq!(text(&run("()", "ci(X\x1b")), "(X)");
    // Brackets alone at the block edges: the inner lines, linewise.
    let block = "fn f() {\n    a;\n    b;\n}";
    let e = run(block, "jdi{");
    assert_eq!(
        (text(&e).as_str(), &reg(&e)),
        ("fn f() {\n}", &("    a;\n    b;\n".to_string(), true))
    );
    assert_eq!(text(&run(block, "jda{")), "fn f() ");
    assert_eq!(text(&run("{a\nb}", "di{")), "{}");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn paragraph_objects() {
    let s = "a\nb\n\n\nc\nd\n\ne";
    assert_eq!(text(&run(s, "dip")), "\n\nc\nd\n\ne");
    assert_eq!(text(&run(s, "dap")), "c\nd\n\ne");
    assert_eq!(text(&run(s, "jjdip")), "a\nb\nc\nd\n\ne");
    assert_eq!(text(&run(s, "jjdap")), "a\nb\n\ne");
    assert_eq!(text(&run(s, "d2ip")), "c\nd\n\ne");
    // At the end there are no following blanks: the preceding ones go.
    assert_eq!(text(&run(s, "Gdap")), "a\nb\n\n\nc\nd");
    assert_eq!(text(&run("a\n  \nb", "dip")), "  \nb");
    assert_eq!(reg(&run(s, "yip")), ("a\nb\n".to_string(), true));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn visual_text_objects() {
    let e = run("a\nb\n\nc", "vip");
    assert_eq!(
        (&e.mode, e.anchor, pos(&e)),
        (&Mode::Visual(VKind::Line), (0, 0), (1, 0))
    );
    assert_eq!(text(&run("a\nb\n\nc", "vipd")), "\nc");
    assert_eq!(text(&run("a\nb\n\nc", "vapd")), "c");
    let e = run("f(abc)", "fbvi(");
    assert_eq!(
        (e.anchor, pos(&e), &e.mode),
        ((0, 2), (0, 4), &Mode::Visual(VKind::Char))
    );
    assert_eq!(text(&run("f(abc)", "fbVa(d")), "f");
    assert_eq!(text(&run("foo bar", "v2iwd")), "bar");
    assert_eq!(text(&run("foo bar", "viwc!\x1b")), "! bar");
    // Empty or missing objects leave the selection alone.
    let e = run("()", "vi(");
    assert_eq!(
        (e.anchor, pos(&e), e.pending.as_str()),
        ((0, 0), (0, 0), "")
    );
    assert_eq!(run("abc", "viz").mode, Mode::Visual(VKind::Char));
    assert_eq!(run("abc", "vi").pending, "i");
    assert_eq!(text(&run("a b c", "viwd.")), "b c");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn bracket_match_and_percent() {
    assert_eq!(pos(&run("f(a[b]c)", "%")), (0, 7));
    assert_eq!(pos(&run("f(a[b]c)", "$%")), (0, 1));
    assert_eq!(pos(&run("f(a[b]c)", "fb%")), (0, 3));
    assert_eq!(pos(&run("{\n a\n}", "%")), (2, 0));
    assert_eq!(pos(&run("a(b", "%")), (0, 0));
    assert_eq!(pos(&run("abc", "%")), (0, 0));
    assert_eq!(text(&run("x(a)y", "ld%")), "xy");
    let s = "a\nb\nc\nd";
    assert_eq!(run(s, "50%").win.line, 1);
    assert_eq!(run(s, "100%").win.line, 3);
    assert_eq!(run(s, "1%").win.line, 0);
    assert_eq!(run(s, "500%").win.line, 3);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn star_and_hash_search_whole_words() {
    let s = "foo food foo\nfoo";
    let mut e = run(s, "*");
    assert_eq!(pos(&e), (0, 9));
    feed(&mut e, "*");
    assert_eq!(pos(&e), (1, 0));
    feed(&mut e, "*");
    assert_eq!(
        (pos(&e), e.msg()),
        (
            (0, 0),
            "/\\<foo\\>                                   W [1/3]"
        )
    );
    feed(&mut e, "#");
    assert_eq!(
        (pos(&e), e.msg()),
        (
            (1, 0),
            "?\\<foo\\>                                   W [3/3]"
        )
    );
    feed(&mut e, "n"); // follows the last direction (backward)
    assert_eq!(pos(&e), (0, 9));
    assert_eq!(pos(&run(s, "ll2*")), (1, 0));
    // From blanks: the next word in the line.
    assert_eq!(pos(&run("  foo x foo", "*")), (0, 8));
    // No identifier: the non-blank text, as it is (checked against Neovim: `/\.\.`); blanks only: E348.
    let e = run("  ..", "*");
    assert_eq!(
        (pos(&e), e.msg()),
        (
            (0, 2),
            "/\\.\\.                                      W [1/1]"
        )
    );
    assert_eq!(run("   ", "*").msg(), "E348: No string under cursor");
    assert_eq!(text(&run("a b a", "d*")), "a");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn search_across_chunks() {
    let mut doc = Document::new("cd");
    doc.insert(0, "cdab");
    doc.insert(0, "xab");
    let mut e = Editor::new(doc, PathBuf::from("/nonexistent/x"));
    feed(&mut e, "/bc\n");
    assert_eq!(pos(&e), (0, 2));
    feed(&mut e, "n");
    assert_eq!(pos(&e), (0, 6));
    feed(&mut e, "N");
    assert_eq!(pos(&e), (0, 2));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn hlsearch_and_incsearch() {
    let s = "abc abc\nx";
    // Typing previews the match from where `/` started and highlights the typed pattern; the cursor is left at the end of the match
    // (`may_do_incsearch_highlighting`, for `Ctrl+R Ctrl+W`).
    let mut e = run(s, "/bc");
    assert_eq!(pos(&e), (0, 3));
    assert_eq!(screen(&e.frame(20, 3))[0], "1 a{!bc} a{bc}");
    feed(&mut e, "z");
    assert_eq!(pos(&e), (0, 0));
    feed(&mut e, "\x7f\n");
    assert_eq!((pos(&e), &e.mode), ((0, 1), &Mode::Normal));
    // hlsearch stays until `:noh`, and comes back with `n`.
    assert_eq!(screen(&e.frame(20, 3))[0], "1 a{!bc} a{bc}");
    feed(&mut e, ":noh\n");
    assert_eq!(screen(&e.frame(20, 3))[0], "1 abc abc");
    feed(&mut e, "n");
    assert_eq!(
        (pos(&e), screen(&e.frame(20, 3))[0].as_str()),
        ((0, 5), "1 a{bc} a{!bc}")
    );
    // Esc and Backspace on an empty pattern go back to the origin.
    assert_eq!(pos(&run(s, "w/b\x1b")), (0, 4));
    let e = run(s, "w/b\x7f\x7f");
    assert_eq!((pos(&e), &e.mode), ((0, 4), &Mode::Normal));
    // The selection draws over matches; whole-word matches for `*`.
    let f = run("ab ab", "/b\nv").frame(80, 2);
    // 0.13 (9.2.1114): the cursor char is in the area, drawn over the `CurSearch` match.
    assert_eq!(screen(&f)[0], "1 ab a{b}");
    assert!(
        matches!(
            f.rows[0][2].style,
            Style::DecorVisual(_, _, super::render::Under::CurSearch)
        ),
        "{:?}",
        f.rows[0][2].style
    );
    assert_eq!(
        screen(&run("ab abc ab", "*").frame(80, 2))[0],
        "1 {ab} abc {!ab}"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn backward_search_and_offsets() {
    let s = "ab cd\nab cd\nab";
    // `?` goes backward, `n` keeps going that way and `N` reverses.
    let mut e = run(s, "G$?cd\n");
    assert_eq!(pos(&e), (1, 3));
    feed(&mut e, "n");
    assert_eq!(pos(&e), (0, 3));
    feed(&mut e, "N");
    assert_eq!(pos(&e), (1, 3));
    // Wrapping backward.
    let e = run(s, "?cd\n");
    assert_eq!(
        (pos(&e), e.msg()),
        ((1, 3), "?cd                                        W [2/2]")
    );
    // Offsets: end, start, lines; `//` reuses the pattern with a new offset.
    assert_eq!(pos(&run(s, "/cd/e\n")), (0, 4));
    assert_eq!(pos(&run(s, "/cd/s+1\n")), (0, 4));
    assert_eq!(pos(&run(s, "/cd/b-1\n")), (0, 2));
    assert_eq!(pos(&run(s, "/cd/+1\n")), (1, 0));
    assert_eq!(pos(&run(s, "/cd/e-1\n")), (0, 3));
    // `SEARCH_END`: the match under the cursor counts, its end is after it (recorded from Neovim).
    let mut e = run(s, "/cd\n//e\n");
    assert_eq!(pos(&e), (0, 4));
    // `n` reapplies the offset.
    feed(&mut e, "n");
    assert_eq!(pos(&e), (1, 4));
    // What follows the offset is ignored (`do_search`).
    let e = run(s, "/cd/x\n");
    let plain = run(s, "/cd\n");
    assert_eq!((pos(&e), e.msg()), (pos(&plain), plain.msg()));
    // An escaped delimiter belongs to the pattern.
    assert_eq!(pos(&run("a/b\nc", "/a\\/b\n")), (0, 0));
    assert_eq!(pos(&run("a/b\nc/b", "j/\\/b\n")), (1, 1));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn multi_line_matches_are_highlighted() {
    let mut e = run("ab\ncd", "/b\\nc\n");
    assert_eq!(screen(&e.frame(80, 3))[..2], ["1 a{!b}", "1 {!c}d"]);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn confirm_evaluates_an_expression_only_for_the_matches_replaced() {
    // `\=` is shown as typed; the expression runs when the answer is `y`, on the line of the match, not for `n`.
    let mut e = ed("a b a\na");
    let msg = at_wait(
        &mut e,
        ":let g:n = 0\n:%s/a/\\=line('.') . submatch(0) . execute('let g:n += 1')/gc\n",
        |e| e.msg().to_string(),
    );
    assert_eq!(
        msg,
        "replace with \\=line('.') . submatch(0) . execute('let g:n += 1')? (y)es/(n)o/(a)ll/(q)uit/(l)ast/scroll up(^E)/down(^Y)"
    );
    // (No 'inccommand': its preview evaluates the expression too, as Neovim's does.)
    let mut e = run(
        "a b a\na",
        ":set icm=\n:let g:l = []\n:%s/a/\\=line('.') . submatch(0) . execute('call add(g:l, line(\".\"))')/gc\nyny",
    );
    assert_eq!(text(&e), "1a b a\n2a");
    feed(&mut e, ":call append('$', string(g:l))\n");
    assert_eq!(text(&e), "1a b a\n2a\n[1, 2]");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn substitute_confirm_moves_cursorbind_windows_to_each_match() {
    // `do_sub`: `do_check_cursorbind` before each question.
    let mut e = run(
        "a\nb\nc x\nd\ne y",
        ":split\n:windo set crb\n:%s/[xy]/z/c\n",
    );
    assert_eq!(
        script(&mut e, &["echo getcurpos(win_getid(2))[1:2]"]),
        "[3, 3]"
    );
    feed(&mut e, "n");
    assert_eq!(
        script(&mut e, &["echo getcurpos(win_getid(2))[1:2]"]),
        "[5, 3]"
    );
}

#[test]
fn substitute_confirm_count_and_repeat() {
    let s = "aa aa\nb\naa";
    // Count only.
    let e = run(s, ":%s/a/x/gn\n");
    assert_eq!((text(&e).as_str(), e.msg()), (s, "6 matches on 2 lines"));
    assert_eq!(run(s, ":s/q/x/n\n").msg(), "E486: Pattern not found: q");
    // Confirm without a match ends at once: back in Normal, keys work.
    let mut e = run(s, ":2s/a/x/gc\n");
    assert_eq!(
        (&e.mode, e.msg()),
        (&Mode::Normal, "E486: Pattern not found: a")
    );
    feed(&mut e, "G");
    assert_eq!(pos(&e).0, 2);
    // Confirm: y n a q l, one undo step, per-line without `g`.
    let mut e = ed(s);
    let asked = at_wait(&mut e, ":%s/a/x/c\n", |e| (pos(e), e.msg().to_string()));
    assert_eq!(
        asked,
        (
            (0, 0),
            "replace with x? (y)es/(n)o/(a)ll/(q)uit/(l)ast/scroll up(^E)/down(^Y)".to_string()
        )
    );
    let mut e = ed(s);
    assert_eq!(at_wait(&mut e, ":%s/a/x/c\ny", |e| pos(e)), (2, 0));
    let mut e = run(s, ":%s/a/x/c\nyn");
    assert_eq!(
        (text(&e).as_str(), &e.mode),
        ("xa aa\nb\naa", &Mode::Normal)
    );
    assert_eq!(e.msg(), "");
    feed(&mut e, "u");
    assert_eq!(text(&e), s);
    // Other keys are ignored.
    assert!(at_wait(&mut ed(s), ":%s/a/x/gc\nynz", |e| e.mode == Mode::Confirm));
    let mut e = run(s, ":%s/a/x/gc\nynza");
    assert_eq!(
        (text(&e).as_str(), e.msg()),
        ("xa xx\nb\nxx", "5 substitutions on 2 lines")
    );
    feed(&mut e, "u");
    assert_eq!(text(&e), s);
    assert_eq!(text(&run(s, ":%s/a/x/gc\nl")), "xa aa\nb\naa");
    assert_eq!(text(&run(s, ":%s/a/x/gc\ny\x1b")), "xa aa\nb\naa");
    assert_eq!(text(&run(s, ":%s/a/x/gc\nq")), s);
    // The match being asked about is drawn as `IncSearch` (`highlight_match`), the others as matches.
    let sc = |e: &mut Editor| {
        screen(&e.frame(100, 3))[..2]
            .iter()
            .map(|l| l.trim_end().to_string())
            .collect::<Vec<_>>()
    };
    assert_eq!(
        at_wait(&mut ed("ab ab\ncd"), ":%s/b\\ncd|b/X/gc\n", sc),
        ["1 a{!b} a{b}", "1 {cd}"]
    );
    assert_eq!(
        at_wait(&mut ed("ab ab\ncd"), ":%s/b\\ncd|b/X/gc\ny", sc),
        ["1 aX a{!b }", "1 {!cd}"]
    );
    assert_eq!(run(s, ":s/q/x/c\n").msg(), "E486: Pattern not found: q");
    // Empty matches advance; replacements that grow the text keep the range.
    assert_eq!(text(&run("ab", ":s/x*/-/gc\nyyy")), "-a-b-");
    assert_eq!(text(&run("ab\ncd", ":1,1s/b/XYZ/gc\ny")), "aXYZ\ncd");
    // `&`, `:&`, `:&&`, `g&`.
    assert_eq!(
        run(s, "&").msg(),
        "E33: No previous substitute regular expression"
    );
    let mut e = run(s, ":s/a/x/g\n");
    assert_eq!(text(&e), "xx xx\nb\naa");
    // The default mapping of `&` is `:&&<CR>`: the flags stay.
    feed(&mut e, "G&");
    assert_eq!(text(&e), "xx xx\nb\nxx");
    feed(&mut e, ":&&\n");
    assert_eq!(text(&e), "xx xx\nb\nxx");
    let mut e = run("aa\naa\naa", ":s/a/x/g\nj:&\n");
    assert_eq!(text(&e), "xx\nxa\naa");
    feed(&mut e, "g&");
    assert_eq!(text(&e), "xx\nxx\nxa");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn gn_selects_the_match() {
    let s = "foo bar foo bar foo";
    assert_eq!(run(s, "gn").msg(), "E35: No previous regular expression");
    assert_eq!(text(&run(s, "/foo\ngg0dgn")), " bar foo bar foo");
    // On the match, it is that match; `gN` goes backward.
    assert_eq!(text(&run(s, "/foo\ngg0wwdgn")), "foo bar  bar foo");
    assert_eq!(text(&run(s, "/bar\n$dgN")), "foo bar foo  foo");
    assert_eq!(text(&run(s, "/foo\ngg0cgnX\x1b")), "X bar foo bar foo");
    // `.` repeats `cgn` on the next match.
    assert_eq!(text(&run(s, "/foo\nggcgnX\x1b..")), "X bar X bar X");
    assert_eq!(pos(&run(s, "/bar\ngg0gn")), (0, 6));
    assert_eq!(run(s, "/bar\ngg0gn").mode, Mode::Visual(VKind::Char));
    assert_eq!(run(s, "/zzz\ngn").msg(), "E486: Pattern not found: zzz");
    // In Visual, `gn` extends to the next match's end, `gN` to the previous match's start.
    let e = run(s, "/bar\ngg0vgnd");
    assert_eq!(
        (text(&e).as_str(), &e.mode),
        (" foo bar foo", &Mode::Normal)
    );
    assert_eq!(text(&run(s, "/bar\ngg0vgngnd")), " foo");
    assert_eq!(text(&run(s, "/foo\n$vgNd")), "foo bar foo bar ");
    assert_eq!(text(&run(s, "/foo\n$vgNgNd")), "foo bar ");
}

fn lines(n: usize) -> String {
    (1..=n)
        .map(|i| format!("l{i}"))
        .collect::<Vec<_>>()
        .join("\n")
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn screen_line_motions_and_scrolling() {
    let mut e = ed(&lines(20));
    e.frame(10, 6);
    let mut at = |keys: &str| {
        feed(&mut e, keys);
        e.win.line
    };
    assert_eq!(at("L"), 4);
    assert_eq!(at("H"), 0);
    assert_eq!(at("M"), 2);
    assert_eq!(at("3H"), 2);
    assert_eq!(at("2L"), 3);
    assert_eq!(at("9L"), 0);
    let mut e = ed(&lines(3));
    e.frame(10, 6);
    feed(&mut e, "dL");
    assert_eq!(text(&e), "");
    // zt/zz/zb put the cursor line at the top, middle, bottom.
    let mut e = ed(&lines(20));
    let top = |e: &mut Editor| screen(&e.frame(10, 6))[0].clone();
    feed(&mut e, "10G");
    // A far jump centres the cursor line (Neovim: `w0` is 8).
    assert_eq!(top(&mut e), " 2 l8");
    feed(&mut e, "zt");
    assert_eq!(top(&mut e), "10 l10");
    feed(&mut e, "zz");
    assert_eq!(top(&mut e), " 2 l8");
    feed(&mut e, "zb");
    assert_eq!(top(&mut e), " 4 l6");
    feed(&mut e, "zx");
    assert_eq!(top(&mut e), " 4 l6");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn marks() {
    let s = "abc\ndef\nghi";
    assert_eq!(pos(&run(s, "jlmaG'a")), (1, 0));
    assert_eq!(pos(&run(s, "jlmaG`a")), (1, 1));
    assert_eq!(text(&run("a\nb\nc\nd", "jmaGd'a")), "a");
    assert_eq!(text(&run("abcd", "lmal$d`a")), "ad");
    // Marks follow edits.
    assert_eq!(pos(&run(s, "jjmaggOx\x1b'a")), (3, 0));
    assert_eq!(pos(&run(s, "jlmaggix\x1bj`a")), (1, 1));
    assert_eq!(pos(&run(s, "jlmaggdd`a")), (0, 1));
    // A mark in lines that go is deleted (`mark_adjust`), so `` `a `` fails and the cursor stays.
    assert_eq!(pos(&run(s, "jlmakdj`a")), (0, 1));
    // `''` and `` `` `` go back to where the last jump started.
    assert_eq!(pos(&run(s, "lG''")), (0, 0));
    assert_eq!(pos(&run(s, "lG``")), (0, 1));
    assert_eq!(pos(&run(s, "G''''")), (2, 0));
    assert_eq!(pos(&run(s, "/h\n``")), (0, 0));
    assert_eq!(pos(&run(s, ":3\n''")), (0, 0));
    assert_eq!(run(s, "'z").msg(), "E20: Mark not set");
    assert_eq!(run(s, "m!").msg(), "");
    // Undo and redo move marks back with the text.
    assert_eq!(pos(&run("日本\nx", "jmaggddu`a")), (1, 0));
    assert_eq!(pos(&run("日本\nx", "jmaggddu\x12`a")), (0, 0));
    // `:s` moves them through each replacement.
    assert_eq!(pos(&run("aaa\nbx", "j$ma:%s/a/zz/g\n`a")), (1, 1));
    assert_eq!(pos(&run("a b c", "$ma:s/a b/q/\n`a")), (0, 2));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn undo_puts_the_cursor_on_the_change() {
    let e = run("a\nb\nc\nd", "Gddggu");
    assert_eq!(pos(&e), (3, 0));
    let e = run("abc def", "wdwgg0u");
    assert_eq!(pos(&e), (0, 4));
    let e = run("abc def", "wdw0u\x12");
    assert_eq!(pos(&e), (0, 3));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn case_operators() {
    assert_eq!(text(&run("Foo Bar", "guiw")), "foo Bar");
    assert_eq!(text(&run("Foo Bar", "gUw")), "FOO Bar");
    // `swapchar`: one char for one char; a titlecase char has an upper case, so it counts as lower case.
    assert_eq!(text(&run("ßﬀᾳİǅẞa", "gUU")), "ẞﬀᾼİǄẞA");
    assert_eq!(text(&run("ßﬀᾳİǅẞa", "guu")), "ßﬀᾳiǅßa");
    assert_eq!(text(&run("ßﬀᾳİǅẞa", "g~~")), "ẞﬀᾼiǄßA");
    assert_eq!(text(&run("Foo Bar", "gUU")), "FOO BAR");
    assert_eq!(text(&run("Foo Bar", "gUgU")), "FOO BAR");
    assert_eq!(text(&run("Foo Bar", "g~~")), "fOO bAR");
    assert_eq!(text(&run("Foo Bar", "wgu$")), "Foo bar");
    assert_eq!(text(&run("a\nb\nc", "2gUU")), "A\nB\nc");
    assert_eq!(text(&run("a\nb\nc", "gUj")), "A\nB\nc");
    let e = run("Foo Bar", "wg~iw");
    assert_eq!((text(&e).as_str(), pos(&e)), ("Foo bAR", (0, 4)));
    assert_eq!(text(&run("abc", "vlU")), "ABc");
    assert_eq!(text(&run("ABC", "vlu")), "abC");
    assert_eq!(text(&run("ABC\nD", "Vu")), "abc\nD");
    assert_eq!(text(&run("Foo", "g~~u")), "Foo");
    assert_eq!(text(&run("ab cd", "gUiww.")), "AB CD");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn rot13_operator_matches_neovim() {
    // Expected texts recorded from `nvim --headless --clean`.
    let src = "Hello, Wörld z\nab";
    assert_eq!(text(&run(src, "g?iw")), "Uryyb, Wörld z\nab");
    assert_eq!(text(&run(src, "g??")), "Uryyb, Jöeyq m\nab");
    assert_eq!(text(&run(src, "g?g?")), "Uryyb, Jöeyq m\nab");
    assert_eq!(text(&run(src, "wg?iw")), "Hello, Wörld z\nab");
    assert_eq!(text(&run(src, "g?iww.")), "Uryyb, Wörld z\nab");
    assert_eq!(text(&run(src, "vlg?")), "Urllo, Wörld z\nab");
    assert_eq!(text(&run(src, "Vg?")), "Uryyb, Jöeyq m\nab");
    assert_eq!(text(&run("ab\ncd", "\x16jg?")), "nb\npd");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn increment_and_decrement() {
    let e = run("x 9 y", "\x01");
    assert_eq!((text(&e).as_str(), pos(&e)), ("x 10 y", (0, 3)));
    assert_eq!(text(&run("a-3", "5\x18")), "a-8");
    assert_eq!(text(&run("a-3", "l5\x01")), "a2");
    assert_eq!(text(&run("12 34", "l\x01")), "13 34");
    assert_eq!(text(&run("12 34", "lll\x18")), "12 33");
    // Leading zeros keep the width when 'nrformats' has no `octal`.
    assert_eq!(text(&run("007", "3\x01")), "010");
    assert_eq!(text(&run("abc", "\x01")), "abc");
    assert_eq!(text(&run("1 x", "ll\x01")), "1 x");
    // `do_addsub` works on the unsigned value: past the largest Number is no error.
    assert_eq!(
        text(&run("9223372036854775807", "\x01")),
        "9223372036854775808"
    );
    assert_eq!(text(&run("0x0f", "\x01")), "0x10");
    assert_eq!(text(&run("0b101", "\x18")), "0b100");
    assert_eq!(text(&run("-3", "5\x01")), "2");
    assert_eq!(text(&run("1", "\x01u")), "1");
    assert_eq!(text(&run("1", "\x01.")), "3");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn autoindent() {
    assert_eq!(text(&run("  a", "ob\x1b")), "  a\n  b");
    assert_eq!(text(&run("  a", "Ob\x1b")), "  b\n  a");
    assert_eq!(text(&run("  a", "A\nb\x1b")), "  a\n  b");
    // The indent is made again (`set_indent`): with 'expandtab' (the unit tests' default) a Tab becomes spaces.
    assert_eq!(text(&run("\ta", "ob\x1b")), "\ta\n    b");
    // An indent left unused is removed.
    assert_eq!(text(&run("  a", "o\x1b")), "  a\n");
    assert_eq!(text(&run("  a", "A\n\nb\x1b")), "  a\n\n  b");
    // Only the indent before the cursor is copied, and the blanks the new line starts with go (`open_line`, 'autoindent').
    assert_eq!(text(&run("  ab", "0li\n\x1b")), " \n ab");
    assert_eq!(text(&run("a   b", "li\n\x1b")), "a\nb");
    assert_eq!(text(&run("  a", "3ox\x1b")), "  a\n  x\n  x\n  x");
    assert_eq!(text(&run("  a\nb", "Sx\x1b")), "  x\nb");
    assert_eq!(pos(&run("  a", "o\x1b")), (1, 0));
    // Typing keeps the indent.
    assert_eq!(text(&run("  a", "o \x1b")), "  a\n   ");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn dot_count_replaces_the_original() {
    assert_eq!(text(&run("a\nb\nc\nd\ne", "2dd3.")), "");
    assert_eq!(text(&run("a\nb\nc\nd\ne", "2dd.")), "e");
    assert_eq!(text(&run("a b c d e f g", "d2w3.")), "f g");
    assert_eq!(text(&run("abcdef", "x3.")), "ef");
    assert_eq!(text(&run("", "ix\x1b3.")), "xxxx");
    assert_eq!(text(&run("a\nb", "\"ayyj\"Ayy\"ap.")), "a\nb\na\na\nb\nb");
    // Each replay is one undo step.
    assert_eq!(text(&run("a\nb\nc", "dd2.u")), "b\nc");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn named_numbered_and_clipboard_registers() {
    assert_eq!(text(&run("a\nb", "\"ayyj\"ap")), "a\nb\na");
    assert_eq!(text(&run("a\nb", "\"ayyj\"Ayy\"ap")), "a\nb\na\nb");
    assert_eq!(text(&run("a\nb", "yyjdd\"0p")), "a\na");
    assert_eq!(text(&run("a\nb\nc", "dddd\"2p")), "c\na");
    assert_eq!(text(&run("ab", "\"bx\"bp")), "ba");
    assert_eq!(text(&run("ab", "\"bxp")), "ba");
    assert_eq!(text(&run("ab", "vl\"ay$\"aP")), "aabb");
    assert_eq!(run("a", "\"zp").msg(), "E353: Nothing in register z");
    // An invalid register cancels the prefix; the next key runs alone.
    assert_eq!(text(&run("ab", "\"!x")), "b");
    assert_eq!(text(&run("ab", "v\"!x")), "b");
    // `"+` goes to the system clipboard (OSC 52) on the next draw, once.
    let mut e = run("abc", "\"+yy");
    let f = e.frame(20, 2);
    assert_eq!(f.clipboard.as_deref(), Some("abc\n"));
    let mut out = Vec::new();
    draw(&f, &mut Shown::default(), &mut out).unwrap();
    assert!(String::from_utf8(out).unwrap().contains(&osc52("abc\n")));
    assert_eq!(e.frame(20, 2).clipboard, None);
    // No terminal is no clipboard provider: `get_yank_register` falls back to the register last written, after its message.
    let n = run("abc", "\"+yy\"*p");
    assert_eq!(text(&n), "abc\nabc");
    assert!(n.msg().starts_with("clipboard: No provider. "));
    // Reading asks the terminal; without an answer nothing is pasted (no copy of the editor's own).
    e.set_clipboard_reader(|| None);
    feed(&mut e, "\"*p");
    assert_eq!(
        (text(&e).as_str(), e.msg()),
        (
            "abc",
            // One fetch, then `do_put`'s own error, as after a provider's `emsg`.
            "Clipboard read failed: the terminal did not answer OSC 52\nE353: Nothing in register *"
        )
    );
    e.set_clipboard_reader(|| Some("x\ny".into()));
    feed(&mut e, "\"+p");
    assert_eq!(text(&e), "ax\nybc");
    e.set_clipboard_reader(|| Some("line\n".into()));
    feed(&mut e, "gg\"*P");
    assert_eq!(text(&e), "line\nax\nybc");
    // Ctrl+R + in Insert mode and on the command line, `@+` as a macro.
    feed(&mut e, "A\x12+\x1b:\x12+");
    assert!(e.mode == Mode::Command("line".into()));
    feed(&mut e, "\x1b");
    assert_eq!(text(&e), "lineline\n\nax\nybc");
    e.set_clipboard_reader(|| Some("dd".into()));
    feed(&mut e, "gg@+");
    assert_eq!(text(&e), "\nax\nybc");
    // `do_put` fetches the clipboard once (`get_yank_register`), twice when there is a `TextPutPre`; `TextPutPost` and a
    // Visual put (`nv_put` copies only the unnamed, numbered and small delete registers) add none.
    let reads = std::rc::Rc::new(std::cell::Cell::new(0));
    let r = reads.clone();
    let mut e = run("a", "");
    e.set_clipboard_reader(move || {
        r.set(r.get() + 1);
        Some("x".into())
    });
    let count = |e: &mut Editor, keys: &str| {
        reads.set(0);
        feed(e, keys);
        reads.get()
    };
    assert_eq!(count(&mut e, ":au TextPutPost * let g:n = 1\r\"+p"), 1);
    assert_eq!(count(&mut e, "v\"+p"), 1);
    assert_eq!(count(&mut e, ":put +\r"), 1);
    assert_eq!(count(&mut e, ":au TextPutPre * let g:n = 1\r\"+p"), 2);
    assert_eq!(count(&mut e, "v\"*p"), 2);
    assert_eq!(count(&mut e, ":put *\r"), 2);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn macros() {
    assert_eq!(text(&run("1\n2\n3", "qaA!\x1bjq2@a")), "1!\n2!\n3!");
    assert_eq!(text(&run("a\nb\nc", "qaA!\x1bjq@a@@")), "a!\nb!\nc!");
    assert!(screen(&run("a", "qb").frame(100, 2))[1].contains("recording @b"));
    assert!(!screen(&run("a", "qbq").frame(100, 2))[1].contains("recording"));
    // `'showmode'` is for the mode text: the recording shows without it, as in Neovim (`do_mode || reg_recording != 0`).
    let mut e = run("a", ":set noshowmode\n");
    feed(&mut e, "qb");
    assert!(screen(&e.frame(100, 2))[1].contains("recording @b"));
    feed(&mut e, "i");
    assert!(screen(&e.frame(100, 2))[1].starts_with("recording @b"));
    // Command line and search keys are recorded too.
    assert_eq!(text(&run("x\ny\nx", "qa/x\nrzq@a")), "z\ny\nz");
    // A macro calling itself stops at the depth limit.
    assert_eq!(run("a", "qa@aq@a").msg(), "Macro recursion too deep");
    assert_eq!(run("a", "qaix\x1b@aq@a").msg(), "Macro recursion too deep");
    assert_eq!(run("a", "q1").msg(), "Invalid register name");
    assert_eq!(run("a", "@z").msg(), "");
    assert_eq!(run("a", "@@").msg(), "E748: No previously used register");
    // A quit inside a macro quits. Recorded while dirty, `:q` was refused with the hit-enter prompt at once: the `q` is consumed by
    // `wait_return` (not recorded), `u` undoes the `x` and recording goes on (`reg_recording()` is still `a`); the quit runs after.
    let mut e = ed("a");
    assert!(feed(&mut e, "xqa:q\nqu"));
    assert_eq!((e.recording, text(&e).as_str()), (Some('a'), "a"));
    feed(&mut e, "q");
    assert!(!feed(&mut e, "@a"));
    // Changes inside a macro still feed `.`.
    assert_eq!(text(&run("abc", "qaxq@a.")), "");
    // Macros are register text: pasted, yanked into and edited, appended with `qA`, recorded keys
    // (Esc, Enter, Ctrl keys) kept as their chars; `"` is left alone.
    let e = run("x", "yiwqaA!\x1bq\"ap");
    assert_eq!(text(&e), "x!A!\x1b");
    assert_eq!(e.regs.peek('"').map(|r| r.text.as_str()), Some("x"));
    assert_eq!(text(&run("1\n2\nA!\x1bj", "G\"ay$gg@a")), "1!\n2\nA!\x1bj");
    assert_eq!(text(&run("a\nb\nc", "qaA!\x1bqqAjq@a")), "a!\nb!\nc");
    assert_eq!(text(&run("ab", "qa\x01q\"ap")), "a\x01b");
    assert_eq!(text(&run("a1 b", "qa\x01q@a")), "a3 b");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn visual_block_in_screen_columns() {
    // A tab (cells 1-3 at ts=4: up to the stop) and wide chars keep the block straight on screen (checked against Neovim).
    let e = run("a\tb\nabcdefgh", "ll\x16jd");
    assert_eq!(text(&e), "a\t\nabcdfgh");
    assert_eq!(e.regs.peek('"').map(|r| r.text.as_str()), Some("b\ne"));
    assert_eq!(text(&run("a\tb\nabcdefgh", "jllll\x16kd")), "a\t\nabcdfgh");
    assert_eq!(text(&run("日本語\nabcdef", "l\x16jd")), "日語\nabef");
    assert_eq!(
        text(&run("a\tb\nabcdefgh", "j5l\x16kIX\x1b")),
        "a\tbX\nabcdeXfgh"
    );
    // The column wanted is cell 1: on 日 (cells 0-1) in the second line (checked against Neovim).
    assert_eq!(text(&run("ab\n日本", "l\x16jAX\x1b")), "abX\n日X本");
    assert_eq!(
        snapshot("日本語\nabcdef", ":set nonu nornu\nl\x16j", 20, 3).0[..2],
        ["日[本]語", "ab[cd]ef"]
    );
    // A block pastes at the cursor's screen column, padding short lines.
    assert_eq!(
        text(&run("ab\ncd\n\tx\ny", "\x16jly2jlP")),
        "ab\ncd\n\tabx\ny   cd"
    );
    // Visual r over a block of wide chars.
    assert_eq!(text(&run("日本\nabcd", "\x16jrx")), "xx本\nxxcd");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn visual_block_delete_yank_paste() {
    let e = run("abc\ndef\nghi", "l\x16jld");
    assert_eq!((text(&e).as_str(), pos(&e)), ("a\nd\nghi", (0, 0)));
    assert_eq!(
        e.regs.peek('"'),
        Some(&Reg {
            text: "bc\nef".into(),
            kind: RegKind::Block(1)
        })
    );
    assert_eq!(text(&run("ab\ncd", "\x16jy$p")), "aba\ncdc");
    assert_eq!(text(&run("ab\ncd", "\x16jyP")), "aab\nccd");
    assert_eq!(text(&run("a\nb\nq", "\x16jyGp")), "a\nb\nqa\n b");
    assert_eq!(text(&run("a\nb\nq", "\x16jyG2p")), "a\nb\nqaa\n bb");
    assert_eq!(text(&run("ab\nabcd", "\x16j$d")), "\n");
    assert_eq!(text(&run("abc\nd\nabc", "ll\x16jjx")), "ab\nd\nab");
    assert_eq!(text(&run("abc\ndef", "l\x16jlyu")), "abc\ndef");
    assert_eq!(text(&run("abc\ndef", "l\x16jldu")), "abc\ndef");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn visual_block_insert_append_change() {
    assert_eq!(text(&run("ab\ncd\nef", "l\x16jjIX\x1b")), "aXb\ncXd\neXf");
    // The column wanted is kept: on a short line the cursor is past its end (Visual mode), so the block is there (checked against Neovim).
    assert_eq!(text(&run("ab\ncd\ne", "l\x16jjIX\x1b")), "aXb\ncXd\neX");
    // `I` skips lines shorter than the column, `A` pads them.
    assert_eq!(text(&run("ab\n\ncd", "l\x16jjIX\x1b")), "aXb\n\ncXd");
    assert_eq!(text(&run("abc\nd", "ll\x16jAX\x1b")), "abcX\nd  X");
    assert_eq!(text(&run("ab\nabcd", "\x16j$AX\x1b")), "abX\nabcdX");
    assert_eq!(text(&run("abc\ndef", "l\x16jcX\x1b")), "aXc\ndXf");
    assert_eq!(text(&run("abc\ndef", "l\x16jsX\x1b")), "aXc\ndXf");
    // A line break typed in the block insert is not copied.
    assert_eq!(text(&run("ab\ncd", "\x16jIX\nY\x1b")), "X\nYab\ncd");
    let e = run("ab\ncd", "l\x16jIXY\x1b");
    assert_eq!(
        (text(&e).as_str(), pos(&e), &e.mode),
        ("aXYb\ncXYd", (0, 1), &Mode::Normal)
    );
    // One undo step for the whole block.
    assert_eq!(text(&run("ab\ncd", "l\x16jIX\x1bu")), "ab\ncd");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn visual_block_other_operators_and_render() {
    assert_eq!(text(&run("abc\ndef", "l\x16jrx")), "axc\ndxf");
    assert_eq!(text(&run("abc\ndef", "l\x16jU")), "aBc\ndEf");
    assert_eq!(text(&run("ABC\nDEF", "l\x16ju")), "AbC\nDeF");
    assert_eq!(text(&run("abc\ndef", "l\x16j~")), "aBc\ndEf");
    assert_eq!(text(&run("a\nb", "\x16j>")), "    a\n    b");
    assert_eq!(text(&run("a\nb", "\x16jJ")), "a b");
    let mut e = run("abc\ndef", "l\x16jl");
    let rows = screen(&e.frame(20, 3));
    assert_eq!(rows[..2], ["1 a[bc]", "2 d[ef]"]);
    assert!(rows[2].starts_with("-- VISUAL BLOCK --"));
    assert_eq!(run("a", "\x16v").mode, Mode::Visual(VKind::Char));
    assert_eq!(run("a", "v\x16").mode, Mode::Visual(VKind::Block));
    assert_eq!(run("a", "\x16\x16").mode, Mode::Normal);
    let e = run("abcd\nefgh", "ll\x16jlo");
    assert_eq!((e.anchor, pos(&e)), ((1, 3), (0, 2)));
    assert_eq!(text(&run("abcd\nefgh", "ll\x16jlold")), "abc\nefg");
    assert_eq!(
        screen(&run("ab\nabcd", "\x16j$").frame(20, 3))[..2],
        ["1 [ab]", "2 [abcd]"]
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn visual_replace_and_insert() {
    assert_eq!(text(&run("abc\nd", "vjrx")), "xxx\nx");
    assert_eq!(text(&run("ab\ncd", "Vrx")), "xx\ncd");
    assert_eq!(run("ab", "vr").pending, "r");
    // Checked in Neovim: `I` and `A` make the area linewise (`v_visop`), so `I` goes to column 0.
    assert_eq!(text(&run("abc", "lvlIX\x1b")), "Xabc");
    assert_eq!(text(&run("abc", "$vAX\x1b")), "abXc");
    assert_eq!(text(&run("a\nb", "vjAX\x1b")), "a\nXb");
    assert_eq!(text(&run("abc", "lvAX\x1b")), "abXc");
    assert_eq!(text(&run("  ab\nc", "VIX\x1b")), "X  ab\nc");
    assert_eq!(text(&run("ab\nc", "VAX\x1b")), "Xab\nc");
}

/// The editor starts as Neovim does: no numbers, no cursor line, Tab is a Tab of eight columns, a status row for the only window.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_defaults_are_neovims() {
    use super::options::{Options, WinOpts};
    let mut e = ed("\tx\ny");
    let defaults = Options::default();
    let win = WinOpts::load(&defaults, None, None);
    (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
        (defaults.clone(), defaults, win.clone(), win);
    let f = e.frame(20, 4);
    assert_eq!(screen(&f)[..3], ["        x", "y", "< 1,1-8          All"]);
    assert_eq!(f.cursor_line, None);
    // Tab inserts a Tab (after the indent 'autoindent' copies).
    feed(&mut e, "A\x1bo\t\x1b");
    assert_eq!(text(&e), "\tx\n\t\t\ny");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn set_options() {
    let rows = |e: &mut Editor| screen(&e.frame(20, 3))[..2].to_vec();
    let mut e = run("a\nb", ":set nonu nornu\n");
    assert_eq!(rows(&mut e), ["a", "b"]);
    feed(&mut e, ":set nu\n");
    assert_eq!(rows(&mut e), ["1 a", "2 b"]);
    feed(&mut e, ":set nonu rnu\n");
    assert_eq!(rows(&mut e), ["0 a", "1 b"]);
    feed(&mut e, ":set nocul\n");
    assert_eq!(e.frame(20, 3).cursor_line, None);
    feed(&mut e, ":set ts?\n");
    assert_eq!(e.msg(), "  tabstop=4");
    feed(&mut e, ":set foo\n");
    // (Typed at the hit-enter prompt of the message before: that one stays above, `wait_return` with `:`.)
    assert_eq!(e.msg(), "  tabstop=4\nE518: Unknown option: foo");
    // A bare `:set` lists the options that are not at their default, in columns of 20.
    // The default of 'scroll' is 0, so the window's value is listed.
    assert_eq!(
        run("a", ":set all&\n:set\n").msg(),
        "--- Options ---\n  scroll=11"
    );
    assert_eq!(
        run("a", ":set all&\n:set ts=3 sw=5 ic\n:set\n").msg(),
        format!(
            "--- Options ---\n{:<20}{:<20}{:<20}{}",
            "  ignorecase", "  scroll=11", "  shiftwidth=5", "  tabstop=3"
        )
    );
    // `:setlocal` and `:setglobal` have a title of their own and skip what has no local value (`ignorecase`); an unset local
    // value is listed when it is not the default: empty (`completeopt=`, `statusline=`), -1 (`scrolloff=-1`), `--` for a flag
    // (`--autoread`), as in Neovim 0.13. (Neovim lists 'backupcopy', 'lispwords', 'fsync' and `undolevels=-123456`
    // too: rim has no such options, nor a local 'undolevels'.)
    assert_eq!(
        run("a", ":set all&\n:set ts=3 sw=5 ic\n:setlocal\n").msg(),
        "--- Local option values ---\n\
         --autocomplete        grepprg=            scroll=11           statusline=\n\
         --autoread            keywordprg=         scrolloff=-1        tabstop=3\n  \
         completeopt=        listchars=          scrolloffpad=-1     tagcase=\n  \
         errorformat=        makeprg=            shiftwidth=5        tags=\n  \
         grepformat=         path=               sidescrolloff=-1"
    );
    assert_eq!(
        run("a", ":set all&\n:set ts=3 sw=5 ic\n:setglobal\n").msg(),
        format!(
            "--- Global option values ---\n{:<20}{}",
            "  shiftwidth=5", "  tabstop=3"
        )
    );
    // tabstop: display, Tab key and shifts.
    let mut e = run("\tx", ":set ts=2\n");
    assert_eq!(screen(&e.frame(20, 2))[0], "1   x");
    feed(&mut e, "o\t\x1b>>");
    assert_eq!(text(&e), "\tx\n      ");
    // noexpandtab: Tab inserts a tab.
    assert_eq!(text(&run("x", ":set noet\nA\t\x1b")), "x\t");
    // Colors: highlight groups per background, changed by `:highlight`.
    let draw_out = |keys: &str| {
        let mut e = run("a", keys);
        let mut out = Vec::new();
        // A terminal with extended underlines (WezTerm), so that an undercurl is not a plain underline.
        let env = super::tui::caps::Env {
            term: "xterm-256color".into(),
            term_program: Some("WezTerm".into()),
            term_program_version: Some("20240203-110809-5046fc22".into()),
            ..Default::default()
        };
        draw(
            &e.frame(10, 2),
            &mut Shown::new(super::tui::caps::Caps::builtin_for(&env)),
            &mut out,
        )
        .unwrap();
        String::from_utf8(out).unwrap()
    };
    assert!(draw_out("").contains("\x1b[48;5;236m"));
    // The groups of Neovim have no terminal color for the cursor line, and `:hi clear` brings them back.
    assert!(!draw_out(":hi clear\n").contains("48;5;236"));
    let both = draw_out(":hi CursorLine ctermbg=17\n:hi CursorLineNr ctermfg=18\n");
    assert!(both.contains("\x1b[38;5;18m") && both.contains("\x1b[48;5;17m"));
    // Attributes, truecolor and `Normal`.
    assert!(draw_out(":hi CursorLineNr cterm=italic,underline\n").contains("\x1b[3m"));
    for (attrs, code) in [
        ("bold", "1m"),
        ("italic", "3m"),
        ("underline", "4m"),
        ("undercurl", "4:3m"),
        ("strikethrough", "9m"),
        ("reverse", "7m"),
    ] {
        assert!(
            draw_out(&format!(":hi CursorLineNr cterm=NONE,{attrs}\n"))
                .contains(&format!("\x1b[{code}")),
            "{attrs}"
        );
    }
    assert!(draw_out(":hi CursorLineNr guifg=#102030\n").contains("\x1b[38;5;214m"));
    assert!(draw_out(":hi CursorLineNr guifg=#102030\n:set tgc\n").contains("\x1b[38;2;16;32;48m"));
    // The cells a row is cleared to take `Normal`'s background.
    let out = draw_out(":hi Normal ctermbg=17\n");
    let mut term = Term::new(10, 2);
    term.write(&out);
    assert_eq!(term.bgs[1], [17; 10], "{out:?}");
    assert!(
        draw_out(":hi clear\n:hi link CursorLine NONE\n")
            .find("48;5;236")
            .is_none()
    );
    // The defaults per background (`init_highlight`): the user's groups keep what they were given.
    let mut h = hl::Highlights::default();
    let search = |h: &hl::Highlights| {
        h.style(
            "Search",
            hl::Env {
                light: false,
                gui: false,
            },
        )
        .map(|s| (s.fg, s.bg))
    };
    assert_eq!(
        search(&h),
        Some((Some(hl::Color::Ansi(0)), Some(hl::Color::Ansi(11))))
    );
    h.set_background(true);
    assert_eq!(
        search(&h),
        Some((Some(hl::Color::Ansi(15)), Some(hl::Color::Ansi(3))))
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn sentence_objects() {
    let s = "Hi there. How are you?  Fine.";
    assert_eq!(text(&run(s, "fHdis")), "Hi there.   Fine.");
    assert_eq!(text(&run(s, "fHdas")), "Hi there. Fine.");
    // Last sentence: no trailing blanks, the leading ones go.
    assert_eq!(text(&run(s, "$das")), "Hi there. How are you?");
    assert_eq!(text(&run(s, "d2is")), "How are you?  Fine.");
    assert_eq!(text(&run(s, "d2as")), "Fine.");
    // On blanks: `is` is the blanks, `as` adds the next sentence.
    assert_eq!(text(&run(s, "f?ldis")), "Hi there. How are you?Fine.");
    assert_eq!(text(&run(s, "f?ldas")), "Hi there. How are you?");
    // Sentences cross lines but stop at paragraph ends.
    assert_eq!(text(&run("a b\nc. d\n\ne", "dis")), " d\n\ne");
    assert_eq!(text(&run("a\n\nb", "jdis")), "a\nb");
    assert_eq!(text(&run("(Yes!) No", "dis")), " No");
    assert_eq!(text(&run("x", "cisy\x1b")), "y");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn tag_objects() {
    let s = "<a><b>x</b> y</a>";
    assert_eq!(text(&run(s, "fxdit")), "<a><b></b> y</a>");
    assert_eq!(text(&run(s, "fxdat")), "<a> y</a>");
    assert_eq!(text(&run(s, "fxd2it")), "<a></a>");
    assert_eq!(text(&run(s, "fydit")), "<a></a>");
    // On a tag: that element.
    assert_eq!(text(&run(s, "fbdit")), "<a><b></b> y</a>");
    assert_eq!(text(&run(s, "fxd3it")), s);
    assert_eq!(text(&run("<p>\n  t\n</p>", "jdit")), "<p></p>");
    assert_eq!(text(&run("x", "dit")), "x");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn escaped_quotes_and_visual_growth() {
    assert_eq!(
        text(&run(r#"say "a \"b\" c" ok"#, "fadi\"")),
        r#"say "" ok"#
    );
    assert_eq!(text(&run(r#"x "\\" y"#, "di\"")), r#"x "" y"#);
    let s = "f(a(bc)d)";
    let sel = |keys: &str| {
        let e = run(s, keys);
        (e.anchor, pos(&e))
    };
    assert_eq!(sel("fbvi("), ((0, 4), (0, 5)));
    assert_eq!(sel("fbvi(i("), ((0, 2), (0, 7)));
    assert_eq!(text(&run(s, "fbvi(i(d")), "f()");
    assert_eq!(sel("fbva(a("), ((0, 1), (0, 8)));
    assert_eq!(sel("fbvi(i(i("), ((0, 2), (0, 7)));
    assert_eq!(text(&run("<a><b>xy</b></a>", "fxvititd")), "<a></a>");
    // A word grows by the next object, and a one-char selection is not grown (it is just the cursor).
    assert_eq!(sel("fbviwiw"), ((0, 4), (0, 6)));
    assert_eq!(sel("f(lvi("), ((0, 2), (0, 7)));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn regex_search() {
    let s = "a1 b22\nc333 a";
    let mut e = run(s, concat!(r"/\d+", "\n"));
    assert_eq!(pos(&e), (0, 1));
    feed(&mut e, "n");
    assert_eq!(pos(&e), (0, 4));
    // 'cpoptions' `c` (`searchit`): the match the cursor is on is passed over from its end; without `c`, from one char after its start.
    feed(&mut e, "n");
    assert_eq!(pos(&e), (1, 1));
    feed(&mut e, ":set cpo-=c\ngg05|n");
    assert_eq!(pos(&e), (0, 5));
    feed(&mut e, ":set cpo&\n");
    // (Backward the matches of the line are taken from its start, from the end of each: the last is `333`.)
    feed(&mut e, "gg0N");
    assert_eq!(
        (pos(&e), e.msg()),
        (
            (1, 1),
            "?\\d+                                       W [3/3]"
        )
    );
    feed(&mut e, "G$n");
    assert_eq!(
        (pos(&e), e.msg()),
        (
            (0, 1),
            "/\\d+                                       W [1/3]"
        )
    );
    assert_eq!(pos(&run(s, "/(?i)C\n")), (1, 0));
    assert_eq!(pos(&run(s, "/^a\n")), (0, 0));
    assert_eq!(pos(&run(s, "w/^a\n")), (0, 0));
    assert_eq!(pos(&run(s, "/a$\n")), (1, 5));
    // Search from an empty line looks past its line break.
    assert_eq!(pos(&run("x\n\ny", "j/y\n")), (2, 0));
    // An invalid pattern keeps the last search.
    let mut e = run(s, "/b\n/(\n");
    assert!(e.msg().starts_with("Invalid pattern: "), "{}", e.msg());
    feed(&mut e, "gg");
    feed(&mut e, "n");
    assert_eq!(pos(&e), (0, 3));
    // incsearch: an incomplete pattern previews nothing.
    let mut e = run(s, "/c");
    assert_eq!(
        (pos(&e), screen(&e.frame(20, 3))[1].as_str()),
        ((1, 1), "2 {!c}333 a")
    );
    feed(&mut e, "(");
    assert_eq!(
        (pos(&e), screen(&e.frame(20, 3))[1].as_str()),
        ((0, 0), "1 c333 a")
    );
    // Highlights: regex matches, empty ones ignored.
    assert_eq!(
        screen(&run(s, concat!(r"/\d+", "\n")).frame(80, 3))[0],
        "1 a{!1} b{22}"
    );
    assert_eq!(screen(&run(s, "/x*\n").frame(80, 3))[0], "1 a1 b22");
    // `*` searches `\<word\>` (the pattern as Neovim writes it); punctuation around the word does not matter.
    let e = run("(foo) foo_x foo.", "l*");
    assert_eq!(
        (pos(&e), e.last_search.as_ref().unwrap().pat.as_str()),
        ((0, 12), r"\<foo\>")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn substitute_lines_and_flags() {
    let s = "a a\na a\na a";
    assert_eq!(text(&run(s, ":s/a/b/\n")), "b a\na a\na a");
    assert_eq!(text(&run(s, ":s/a/b/g\n")), "b b\na a\na a");
    assert_eq!(text(&run(s, ":substitute/a/b/\n")), "b a\na a\na a");
    assert_eq!(text(&run(s, ":su/a/b/\n")), "b a\na a\na a");
    assert_eq!(text(&run(s, ":%s/a/b/\n")), "b a\nb a\nb a");
    assert_eq!(text(&run(s, ":%s/a/b/g\n")), "b b\nb b\nb b");
    assert_eq!(text(&run(s, ":2,3s/a/b/\n")), "a a\nb a\nb a");
    assert_eq!(text(&run(s, "j:.,$s/a/b/\n")), "a a\nb a\nb a");
    assert_eq!(text(&run(s, ":3,2s/a/b/\ny")), "a a\nb a\nb a");
    assert_eq!(text(&run(s, "jma:'as/a/b/\n")), "a a\nb a\na a");
    assert_eq!(text(&run(s, ":.+1s/a/b/\n")), "a a\nb a\na a");
    assert_eq!(text(&run("Ab", ":s/a/x/i\n")), "xb");
    assert_eq!(text(&run("Ab", ":s/a/x/I\n")), "Ab");
    assert_eq!(
        text(&run("k=v", concat!(r":s/(\w)=(\w)/\2=\1/", "\n"))),
        "v=k"
    );
    assert_eq!(text(&run("a,b", concat!(r":s/,/\r/", "\n"))), "a\nb");
    assert_eq!(text(&run("ab", concat!(r":s/b/$1&/", "\n"))), "a$1b");
    // A line opened above a line that starts with a char of two bytes.
    assert_eq!(text(&run("éb", concat!(r":s/^/\rX/", "\n"))), "\nXéb");
    assert_eq!(text(&run("a\nb", concat!(r":%s/\n//", "\n"))), "ab");
    assert_eq!(text(&run("ab", ":s/$/!/\n")), "ab!");
    // An empty pattern reuses the last search; `:s` sets it.
    assert_eq!(text(&run("xa a", "/a\n:s//b/g\n")), "xb b");
    let e = run("a b a", ":s/a/c/\nn");
    assert_eq!(pos(&e), (0, 4));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn substitute_cursor_messages_and_undo() {
    let s = "x\n  a\na\nb";
    let mut e = run(s, ":%s/a/z/g\n");
    assert_eq!(
        (text(&e).as_str(), pos(&e), e.msg()),
        ("x\n  z\nz\nb", (2, 0), "")
    );
    feed(&mut e, "u");
    assert_eq!(text(&e), s);
    feed(&mut e, "\x12");
    assert_eq!(text(&e), "x\n  z\nz\nb");
    // Reported only over 'report' substitutions (2): `:s/a/b/g` of two matches says nothing, of three it does when typed.
    assert_eq!(run("aaa", ":s/a/b/g\n").msg(), "3 substitutions on 1 line");
    assert_eq!(run("aa", ":s/a/b/g\n").msg(), "");
    assert_eq!(run("a", ":s/a/b/\n").msg(), "");
    // The cursor goes where the last substitution ends, past the line breaks it added.
    assert_eq!(pos(&run("a,b\nc,d", concat!(r":%s/,/\r/", "\n"))), (3, 0));
    let e = run(s, ":%s/q/z/\n");
    assert_eq!(
        (text(&e).as_str(), e.msg()),
        (s, "E486: Pattern not found: q")
    );
    assert_eq!(
        run(s, ":%s/(/z/\n").msg().split(':').next(),
        Some("Invalid pattern")
    );
    assert_eq!(
        run(s, ":s//z/\n").msg(),
        "E35: No previous regular expression\nE476: Invalid command"
    );
    assert_eq!(run(s, ":9s/a/z/\n").msg(), "E16: Invalid range");
    // Line 0 counts as line 1 (vim).
    assert_eq!(text(&run(s, ":0s/a/z/\n")), text(&run(s, ":1s/a/z/\n")));
    assert_eq!(run(s, ":'qs/a/z/\n").msg(), "E20: Mark not set");
    assert_eq!(run(s, ":s/a/z/q\n").msg(), "E488: Trailing characters: q");
    // `.` does not repeat it: it repeats the `x` before.
    assert_eq!(text(&run("a a a", "x:s/a/z/\nw.")), " z ");
    // Undo after a substitute and a normal edit: separate steps.
    assert_eq!(text(&run("ab", ":s/a/z/\nxu")), "zb");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn substitute_on_a_visual_selection() {
    let s = "a\na\na\na";
    let mut e = run(s, "jVj:");
    assert_eq!(e.mode, Mode::Command("'<,'>".into()));
    feed(&mut e, "s/a/b/\n");
    assert_eq!(text(&e), "a\nb\nb\na");
    assert_eq!(text(&run(s, "jvj:s/a/b/\n")), "a\nb\nb\na");
    // The marks stay for later commands.
    assert_eq!(text(&run(s, "Vj\x1bG:'<,'>s/a/c/\n")), "c\nc\na\na");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn undo_time_travel_by_time_matches_neovim() {
    // Recorded from Neovim with 1.1 s between the changes (`earlier 1s`, `later 2s`, ...): the changes #2, #3 and #4 were one
    // second apart. The times are set here so the test does not sleep.
    let mut e = run("a\nb\nc", "xjxjx");
    let base = crate::editor::undo::now() - 100;
    for (i, h) in e.buf.undo.headers.iter_mut().enumerate().skip(1) {
        h.time = base + i as i64;
    }
    e.buf.undo.time_cur = e.buf.undo.headers[3].time + 1;
    let state = |e: &Editor| (text(e), e.buf.undo.seq_cur);
    assert_eq!(state(&e), ("\n\n".into(), 3));
    for (cmd, want) in [
        (":earlier 1s\n", ("\n\nc", 2)),
        (":earlier 1s\n", ("\nb\nc", 1)),
        (":later 2s\n", ("\n\n", 3)),
        (":earlier 10s\n", ("a\nb\nc", 0)),
        (":later 10s\n", ("\n\n", 3)),
        (":earlier 1m\n", ("a\nb\nc", 0)),
        (":earlier 1s\n", ("a\nb\nc", 0)),
        (":later 1h\n", ("\n\n", 3)),
    ] {
        feed(&mut e, cmd);
        assert_eq!(state(&e), (want.0.to_string(), want.1), "{cmd:?}");
    }
    // A duration or a count that does not parse.
    for bad in [":earlier 3x\n", ":later 1sx\n"] {
        feed(&mut e, bad);
        assert!(
            e.msg().starts_with("E475: Invalid argument: "),
            "{bad:?}: {}",
            e.msg()
        );
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn undo_file_writes_and_undolist() {
    // `:earlier 1f`: the changes since the last write count as one step back (`u_update_save_nr` marks the change a write ends).
    let mut e = run("a", "Ab\x1b");
    e.buf.undo.update_save_nr();
    feed(&mut e, "Ac\x1b");
    feed(&mut e, ":earlier 1f\n");
    assert_eq!((text(&e).as_str(), e.buf.undo.seq_cur), ("ab", 1));
    feed(&mut e, ":earlier 1f\n");
    assert_eq!((text(&e).as_str(), e.buf.undo.seq_cur), ("a", 0));
    feed(&mut e, ":later 1f\n");
    assert_eq!((text(&e).as_str(), e.buf.undo.seq_cur), ("ab", 1));
    feed(&mut e, ":later 5f\n");
    assert_eq!((text(&e).as_str(), e.buf.undo.seq_cur), ("abc", 2));
    // The list: a column for each of number, changes, time, and the write.
    feed(&mut e, ":undolist\n");
    let m = e.msg();
    assert!(
        m.starts_with("number changes  when               saved\n     2       2  "),
        "{m}"
    );
    // Nothing to undo in a new buffer.
    let e = run("a", ":undolist\n");
    assert_eq!(e.msg(), "Nothing to undo");
    // `:undo!` forgets the branch it leaves; `:undojoin` is refused after an undo.
    let mut e = run("a", "Ab\x1bAc\x1b:undo!\n");
    assert_eq!(text(&e), "ab");
    feed(&mut e, "u:undojoin\n");
    assert!(e.msg().starts_with("E790"), "{}", e.msg());
    // `:undojoin` makes the next change part of the last step.
    let mut e = run("a", "Ab\x1b:undojoin | normal Ac\n");
    feed(&mut e, "u");
    assert_eq!(text(&e), "a");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn char_info_and_byte_motions() {
    let s = "ab é\nfoo bar\n";
    let e = run(s, "j\x07");
    assert_eq!(e.msg(), "\"/nonexistent/rim-test\" 3 lines --66%--");
    assert_eq!(
        run(s, "x\x07").msg(),
        "\"/nonexistent/rim-test\" [Modified] 3 lines --33%--"
    );
    let e = run(s, "jw\x07".replace('\x07', "g\x07").as_str());
    assert_eq!(
        e.msg(),
        "Col 5 of 7; Line 2 of 3; Word 4 of 4; Char 10 of 13; Byte 11 of 14"
    );
    assert_eq!(
        run(s, "g\x07").msg(),
        "Col 1 of 4; Line 1 of 3; Word 1 of 4; Char 1 of 13; Byte 1 of 14"
    );
    assert_eq!(run(s, "$ga").msg(), "<é> 233, Hex 00e9, Oct 351");
    assert_eq!(run(s, "$g8").msg(), "c3 a9");
    assert_eq!(run(s, "Gga").msg(), "NUL");
    // Byte motions land on the char containing the byte.
    assert_eq!(pos(&run(s, "5go")), (0, 3));
    assert_eq!(pos(&run(s, "6go")), (0, 3));
    assert_eq!(pos(&run(s, "7go")), (1, 0));
    assert_eq!(pos(&run(s, "8go")), (1, 1));
    assert_eq!(pos(&run(s, "Ggo")), (0, 0));
    assert_eq!(pos(&run(s, "999go")), (2, 0));
    assert_eq!(text(&run(s, "d4go")), "é\nfoo bar\n");
    assert_eq!(pos(&run(s, ":goto 9\n")), (1, 2));
    assert_eq!(pos(&run(s, "j$:go\n")), (0, 0));
    assert_eq!(run(s, ":goto x\n").msg(), "E488: Trailing characters: x");
    // Column motion.
    assert_eq!(pos(&run(s, "j4|")), (1, 3));
    assert_eq!(pos(&run(s, "j99|")), (1, 6));
    assert_eq!(pos(&run(s, "j$|")), (1, 0));
    assert_eq!(text(&run(s, "j$d3|")), "ab é\nfor\n");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn segments_fast_path_matches_the_generic_one() {
    use super::{graphemes::Tabs, layout::segments};
    // Same rows with and without the ASCII fast path (a trailing non-ASCII char forces the generic one).
    for (line, w) in [
        ("", 4),
        ("abc", 4),
        ("abcd", 4),
        ("abcde", 4),
        ("abcdefgh", 4),
        ("abcdefghi", 1),
        ("abc", usize::MAX),
    ] {
        let fast = segments(line, w.into(), Tabs::every(4));
        let padded = format!("{line}é");
        let slow = segments(&padded, w.into(), Tabs::every(4));
        let strip = |v: &[(usize, &str)]| {
            v.iter()
                .map(|&(i, s)| (i, s.trim_end_matches('é').to_string()))
                .collect::<Vec<_>>()
        };
        let mut want = strip(&slow);
        if want.last().is_some_and(|(_, s)| s.is_empty()) && want.len() > 1 {
            want.pop();
        }
        assert_eq!(strip(&fast), want, "{line:?} {w}");
    }
    // Random mixed text (ASCII runs, tabs, wide, combining and control chars) against the plain per-cluster layout.
    // Neovim's layout, kept apart from `Rows`: a virtual column that runs on over the line, a Tab up to its stop, a
    // filler cell before a wide char that would start in the last cell of a row, and each row holds the clusters
    // with a cell in it.
    let naive = |line: &str, w: usize, ts: usize| {
        let mut cl = Vec::new();
        let mut v = 0usize;
        for (i, (b, g)) in
            unicode_segmentation::UnicodeSegmentation::grapheme_indices(line, true).enumerate()
        {
            let cw = if g == "\t" {
                ts - v % ts
            } else {
                graphemes::width(g, ts)
            };
            // `^A` is two ASCII cells and is not moved to the next row: only a wide char is.
            let cells = if cw == 2
                && g != "\t"
                && !g.starts_with(|c: char| c.is_ascii_control())
                && w != usize::MAX
                && v % w == w - 1
            {
                3
            } else {
                cw
            };
            cl.push((i, b, b + g.len(), v, cells));
            v += cells;
        }
        let rows = if w == usize::MAX || cl.is_empty() {
            1
        } else {
            (v - 1) / w + 1
        };
        (0..rows)
            .map(|k| {
                let mine: Vec<_> = cl
                    .iter()
                    .filter(|c| w == usize::MAX || (c.3 < (k + 1) * w && c.3 + c.4 > k * w))
                    .collect();
                match (mine.first(), mine.last()) {
                    (Some(f), Some(l)) => (f.0, line[f.1..l.2].to_string()),
                    _ => (0, String::new()),
                }
            })
            .collect::<Vec<_>>()
    };
    let mut seed = 0x2545_F491_4F6C_DD1Du64;
    let mut next = |n: u64| {
        seed = seed
            .wrapping_mul(6364136223846793005)
            .wrapping_add(1442695040888963407);
        (seed >> 33) % n
    };
    for _ in 0..2000 {
        let len = next(300);
        let line: String = (0..len)
            .map(|_| {
                let range = if next(2) == 0 { 8 } else { 3 };
                ['a', 'b', ' ', 'é', '日', '\u{301}', '\t', '\x01'][next(range) as usize]
            })
            .collect();
        let (w, ts) = (
            [1, 2, 3, 7, 20, 100, usize::MAX][next(7) as usize],
            1 + next(8) as usize,
        );
        let got: Vec<_> = segments(&line, w.into(), Tabs::every(ts))
            .into_iter()
            .map(|(i, s)| (i, s.to_string()))
            .collect();
        assert_eq!(got, naive(&line, w, ts), "{line:?} w={w} ts={ts}");
    }
    // A Tab goes to the next stop: after `a` it takes 3 cells and ends the row.
    assert_eq!(
        segments("a\tb", 4.into(), Tabs::every(4)),
        [(0, "a\t"), (2, "b")]
    );
    // One that does not fit is in both rows; a wide char at the edge leaves a filler and is in both too.
    assert_eq!(
        segments("abc\td", 4.into(), Tabs::every(8)),
        [(0, "abc\t"), (3, "\t"), (4, "d")]
    );
    assert_eq!(
        segments("ab\u{65e5}", 3.into(), Tabs::every(4)),
        [(0, "ab\u{65e5}"), (2, "\u{65e5}")]
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn layout_kept_across_edits_matches_a_fresh_one() {
    use super::{
        graphemes::Tabs,
        layout::{Layout, segments},
    };
    let mut seed = 0x9E37_79B9_7F4A_7C15u64;
    let mut next = |n: u64| {
        seed = seed
            .wrapping_mul(6364136223846793005)
            .wrapping_add(1442695040888963407);
        (seed >> 33) % n
    };
    let alphabet = ['a', 'b', ' ', 'é', '日', '\u{301}', '\t', '\x01'];
    for _ in 0..3000 {
        let len = next(300);
        let mut line: String = (0..len)
            .map(|_| {
                let range = if next(2) == 0 { 8 } else { 3 };
                alphabet[next(range) as usize]
            })
            .collect();
        let (w, ts) = (
            [1, 2, 3, 7, 20, 100][next(6) as usize],
            1 + next(8) as usize,
        );
        let mut layout = Layout::default();
        for _ in 0..6 {
            // Lay out part of the line, as a frame would, then edit it.
            let (l, rows) = layout.sync(&line, &Text::new(), 0, w.into(), Tabs::every(ts));
            assert_eq!(l, line);
            match next(3) {
                0 => rows.ensure(l, next(8) as usize),
                1 => drop(rows.row_of(l, next(300) as usize)),
                _ => drop(rows.height_to(l, 1 + next(8) as usize)),
            }
            let at = line
                .char_indices()
                .map(|(b, _)| b)
                .chain([line.len()])
                .nth(next(line.chars().count() as u64 + 1) as usize)
                .unwrap();
            if next(2) == 0 && at < line.len() {
                line.remove(at);
            } else {
                line.insert(at, alphabet[next(8) as usize]);
            }
        }
        let (l, rows) = layout.sync(&line, &Text::new(), 0, w.into(), Tabs::every(ts));
        rows.extend(l, |_| false);
        let got: Vec<_> = (0..rows.len()).map(|k| rows.row(l, k)).collect();
        assert_eq!(
            got,
            segments(&line, w.into(), Tabs::every(ts)),
            "{line:?} w={w} ts={ts}"
        );
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn typing_in_a_wrapped_line_updates_the_screen() {
    // Same screen as laying the edited line out from scratch, after edits before and after the cursor row.
    let line = "abcdefghij日本語klmnopqrst".repeat(20);
    let mut e = ed(&line);
    e.frame(10, 5);
    feed(&mut e, "40lix\x1b");
    e.frame(10, 5);
    feed(&mut e, "0iy日\x1b$");
    e.frame(10, 5);
    feed(&mut e, "0");
    let kept = screen(&e.frame(10, 5));
    let fresh = screen(&ed(&text(&e)).frame(10, 5));
    // The fresh editor still shows the startup hint on the message row.
    assert_eq!(kept[..4], fresh[..4]);
    assert_eq!(kept[0], "1 y日abcde");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn highlight_cache_follows_text_pattern_and_view() {
    let mut e = run("ab ab ab\nxb", "/b\n");
    assert_eq!(
        screen(&e.frame(80, 4))[..2],
        ["1 a{!b} a{b} a{b}", "1 x{b}"]
    );
    // Same text and view: served from the cache; an edit, a new pattern and a smaller view are not. (The count of the search is wider
    // than the smaller view: it goes first.)
    e.msgs.clear();
    assert_eq!(
        screen(&e.frame(20, 4))[..2],
        ["1 a{!b} a{b} a{b}", "1 x{b}"]
    );
    feed(&mut e, "0x");
    assert_eq!(screen(&e.frame(20, 4))[..2], ["1 {!b} a{b} a{b}", "1 x{b}"]);
    feed(&mut e, "/x\n");
    // (The match the cursor is in is `CurSearch` on any line.)
    assert_eq!(screen(&e.frame(20, 4))[..2], ["1 b ab ab", "2 {!x}b"]);
    assert_eq!(screen(&e.frame(20, 2))[0], "2 {!x}b");
    // Many matches on one line, with wide chars before them: columns stay exact.
    let mut e = run(&"日a".repeat(1000), "/a\n");
    e.msgs.clear();
    assert_eq!(screen(&e.frame(12, 2))[0], "1 日{!a}日{a}日{a}>");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn lazy_char_iterators_match_the_plain_ones() {
    let mut seed = 0xD1B5_4A32_D192_ED03u64;
    let mut next = |n: u64| {
        seed = seed
            .wrapping_mul(6364136223846793005)
            .wrapping_add(1442695040888963407);
        (seed >> 33) % n
    };
    for _ in 0..300 {
        let len = next(40);
        let text: String = (0..len)
            .map(|_| {
                let range = if next(3) == 0 { 8 } else { 5 };
                ['a', 'é', '\n', '日', ' ', '🦀', '\n', 'b'][next(range) as usize]
            })
            .collect();
        let e = ed(&text);
        let lines: Vec<Vec<char>> = text.split('\n').map(|l| l.chars().collect()).collect();
        let all: Vec<(Pos, char)> = lines
            .iter()
            .enumerate()
            .flat_map(|(l, cs)| {
                cs.iter()
                    .copied()
                    .chain((l + 1 < lines.len()).then_some('\n'))
                    .enumerate()
                    .map(move |(c, ch)| ((l, c), ch))
            })
            .collect();
        for (l, cs) in lines.iter().enumerate() {
            // Every column of the line, its end (the `\n`) included.
            for c in 0..=cs.len() {
                // The last line has no `\n`, so its end is not a char: the rest is then empty or the whole line.
                let want_fwd: Vec<_> = all.iter().filter(|&&(p, _)| p >= (l, c)).copied().collect();
                assert_eq!(
                    e.fwd((l, c)).collect::<Vec<_>>(),
                    want_fwd,
                    "fwd {text:?} {l},{c}"
                );
                let want_bwd: Vec<_> = all
                    .iter()
                    .filter(|&&(p, _)| p <= (l, c))
                    .rev()
                    .copied()
                    .collect();
                assert_eq!(
                    e.bwd((l, c)).collect::<Vec<_>>(),
                    want_bwd,
                    "bwd {text:?} {l},{c}"
                );
            }
        }
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn line_scans_count_chars_not_bytes() {
    // f/t/F/T, `%`, `*`, Ctrl-A, `iw`, `i"` after multi-byte chars (columns are chars, scans are bytes).
    assert_eq!(pos(&run("日日é(a)", "%")), (0, 5));
    assert_eq!(pos(&run("日é🦀xéx", "fx")), (0, 3));
    assert_eq!(pos(&run("日é🦀xéx", "2fx")), (0, 5));
    assert_eq!(pos(&run("日é🦀xéx", "$Fx")), (0, 3));
    assert_eq!(pos(&run("日é🦀xéx", "tx")), (0, 2));
    assert_eq!(pos(&run("日é🦀xéx", "$Tx")), (0, 4));
    assert_eq!(pos(&run("日é🦀xéx", "$2Fx;")), (0, 5 - 2));
    assert_eq!(pos(&run("日é foo é foo", "w*")), (0, 7));
    assert_eq!(text(&run("日é 9 é", "\x01")), "日é 10 é");
    assert_eq!(text(&run("日é -9", "$\x01")), "日é -8");
    assert_eq!(text(&run("日 é foo bár x", "wwdiw")), "日 é  bár x");
    assert_eq!(text(&run("日 é foo bár x", "wwdaw")), "日 é bár x");
    assert_eq!(text(&run("日 \"é\" x \"y\"", "fédi\"")), "日 \"\" x \"y\"");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn cached_layouts_match_fresh_ones_over_random_sessions() {
    // Two editors make their frames at different instants: the age of an undo state (`3 seconds ago`) must not tell them apart.
    undo::freeze_clock(1_000_000);
    let mut seed = 0x1405_7B7E_F767_814Fu64;
    let mut next = |n: u64| {
        seed = seed
            .wrapping_mul(6364136223846793005)
            .wrapping_add(1442695040888963407);
        (seed >> 33) % n
    };
    // Several huge lines (kept in the cache), wide chars and tabs, short lines between them.
    let long = |c: &str| format!("{}\t日本{}", c.repeat(5000), c.repeat(3000));
    let text = format!("{}\nab\n{}\n\n{}\nz\n", long("a b"), long("é"), long("x"));
    let keys = [
        "j",
        "k",
        "gj",
        "gk",
        "G",
        "gg",
        "$",
        "0",
        "w",
        "b",
        "l",
        "h",
        "\x04",
        "\x15",
        "3gj",
        "2gk",
        "x",
        "ixy\x1b",
        "u",
        "zz",
        "zt",
        "zb",
        "dd",
        "A!\x1b",
        "H",
        "L",
        "M",
        ":set nowrap\n",
        ":set wrap\n",
    ];
    for round in 0..10 {
        // The same session twice, one editor forgetting every cache before each frame.
        let (mut kept, mut fresh) = (ed(&text), ed(&text));
        let (mut w, mut h) = (14 + next(30) as usize, 4 + next(5) as usize);
        let mut done = String::new();
        for _ in 0..25 {
            if next(6) == 0 {
                // A resize: the cached rows are for another width.
                (w, h) = (14 + next(30) as usize, 4 + next(5) as usize);
            }
            let k = keys[next(keys.len() as u64) as usize];
            done.push_str(k);
            feed(&mut kept, k);
            feed(&mut fresh, k);
            *fresh.win.layout.borrow_mut() = Default::default();
            fresh.buf.cols.borrow_mut().clear();
            *fresh.win.match_cache.borrow_mut() = None;
            let want = screen(&fresh.frame(w, h));
            assert_eq!(
                screen(&kept.frame(w, h)),
                want,
                "round {round} keys {done:?} size {w}x{h}"
            );
            assert_eq!(
                (kept.win.line, kept.win.col, kept.win.top, kept.win.top_sub),
                (
                    fresh.win.line,
                    fresh.win.col,
                    fresh.win.top,
                    fresh.win.top_sub
                ),
                "{done:?}"
            );
        }
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn wide_fast_path_agrees_with_unicode_width() {
    use unicode_width::UnicodeWidthChar;
    for c in ('\u{4E00}'..='\u{9FFF}')
        .chain('\u{3041}'..='\u{3096}')
        .chain('\u{30A1}'..='\u{30FA}')
        .chain('\u{AC00}'..='\u{D7A3}')
        .chain('\0'..='\u{7F}')
    {
        let slow = if c == '\t' {
            4
        } else if c.is_ascii_control() {
            2
        } else if c.is_control() {
            1
        } else {
            c.width().unwrap_or(1)
        };
        assert_eq!(super::render::cell_width(c, 4), slow, "{c:?}");
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn first_non_blank_reads_past_long_indents() {
    // Longer than one window, with 3-byte blanks that a window edge could split.
    let indent = format!("{}{}\t", " ".repeat(300), "\u{3000}".repeat(200));
    let e = run(&format!("{indent}x\n  y\n{indent}\n\nz"), "");
    assert_eq!(e.first_non_blank(0), 501);
    assert_eq!(
        (
            e.first_non_blank(1),
            e.first_non_blank(2),
            e.first_non_blank(3),
            e.first_non_blank(4)
        ),
        (2, 501, 0, 0)
    );
    assert_eq!(pos(&run(&format!("{indent}x"), "$0^")), (0, 501));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ex_addresses() {
    let s = "a\nb\nc\nd\ne";
    assert_eq!(text(&run(s, ":2,3d\n")), "a\nd\ne");
    assert_eq!(text(&run(s, ":2;+1d\n")), "a\nd\ne");
    assert_eq!(text(&run(s, ":2,+1d\n")), "a\nc\nd\ne");
    assert_eq!(text(&run(s, ":$d\n")), "a\nb\nc\nd");
    assert_eq!(text(&run(s, ":/c/d\n")), "a\nb\nd\ne");
    assert_eq!(text(&run(s, ":?d?d\n")), "a\nb\nc\ne");
    assert_eq!(text(&run(s, ":/b/;/d/d\n")), "a\ne");
    assert_eq!(text(&run(s, "/c\n:\\/d\n")), "a\nb\nd\ne");
    assert_eq!(text(&run(s, ":s/d/x/\n:\\&d\n")), "a\nb\nc\ne");
    assert_eq!(run(s, ":/zz/d\n").msg(), "E486: Pattern not found: zz");
    assert_eq!(
        run(s, ":\\/d\n").msg(),
        "E35: No previous regular expression"
    );
    assert_eq!(run(s, ":9d\n").msg(), "E16: Invalid range");
    // `/pat/` sets the last search; `^` matches at line starts.
    let e = run("xa\na", ":/^a/\n");
    assert_eq!(
        (e.win.line, e.last_search.as_ref().map(|s| s.pat.as_str())),
        (1, Some("^a"))
    );
    assert_eq!(pos(&run(s, ":'q\n")), (0, 0));
    assert_eq!(run(s, ":'q\n").msg(), "E20: Mark not set");
    // 'number' is on by default, and `:print` shows the number then (`print_line`).
    assert_eq!(run(s, ":3|\n").msg(), "  3 c", ":3| shows line 3");
    assert_eq!(run(s, ":set nonumber|3|\n").msg(), "c");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ex_delete_yank_move_copy() {
    let s = "a\nb\nc\nd\ne";
    let e = run(s, ":2,3d\n");
    assert_eq!((reg(&e), pos(&e)), (("b\nc\n".into(), true), (1, 0)));
    let e = run(s, ":2d x 2\n");
    assert_eq!(
        (text(&e).as_str(), e.regs.peek('x').map(|r| r.text.as_str())),
        ("a\nd\ne", Some("b\nc\n"))
    );
    assert_eq!(run(s, ":d %\n").msg(), "E488: Trailing characters: %");
    let e = run(s, "j:3,4y\n");
    assert_eq!(
        (text(&e).as_str(), reg(&e), pos(&e)),
        (s, ("c\nd\n".into(), true), (1, 0))
    );
    let e = run(s, ":2,3m0\n");
    assert_eq!((text(&e).as_str(), e.win.line), ("b\nc\na\nd\ne", 1));
    let e = run(s, ":1m$\n");
    assert_eq!((text(&e).as_str(), e.win.line), ("b\nc\nd\ne\na", 4));
    let e = run(s, ":1m2\n");
    assert_eq!((text(&e).as_str(), e.win.line), ("b\na\nc\nd\ne", 1));
    assert_eq!(text(&run(s, ":2,3m1\n")), s);
    assert_eq!(
        run(s, ":1,2m1\n").msg(),
        "E134: Cannot move a range of lines into itself"
    );
    assert_eq!(run(s, ":m\n").msg(), "E16: Invalid range");
    let e = run(s, ":1t.\n");
    assert_eq!((text(&e).as_str(), e.win.line), ("a\na\nb\nc\nd\ne", 1));
    let e = run(s, ":1,2t$\n");
    assert_eq!((text(&e).as_str(), e.win.line), ("a\nb\nc\nd\ne\na\nb", 6));
    let e = run(s, ":3co0\n");
    assert_eq!((text(&e).as_str(), e.win.line), ("c\na\nb\nc\nd\ne", 0));
    // One undo step each; `.` does not repeat them.
    assert_eq!(text(&run(s, ":2,3m0\nu")), s);
    assert_eq!(text(&run("ab\nc\nd", "x:3d\n.")), "b\n");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ex_shift_join_print() {
    let e = run("a\nb\nc", ":>> 2\n");
    assert_eq!(
        (text(&e).as_str(), e.win.line),
        ("        a\n        b\nc", 1)
    );
    assert_eq!(text(&run("        a", ":<\n")), "    a");
    assert_eq!(run("a", ":> 0\n").msg(), "E939: Positive count required");
    let s = "a\n  b\nc";
    assert_eq!(text(&run(s, ":j\n")), "a b\nc");
    assert_eq!(text(&run(s, ":1,3j\n")), "a b c");
    assert_eq!(text(&run(s, ":j!\n")), "a  b\nc");
    assert_eq!(text(&run(s, ":j 3\n")), "a b c");
    assert_eq!(text(&run(s, ":3j\n")), s);
    let e = run("a\nb\nc", ":2p\n");
    assert_eq!((e.msg(), e.win.line), ("  2 b", 1));
    assert_eq!(run("a\nb\nc", ":set nonumber|2p\n").msg(), "b");
    assert_eq!(run("a\nb\nc", ":2nu\n").msg(), "  2 b");
    assert_eq!(run("a\nb\nc", ":set nonumber|2#\n").msg(), "  2 b");
    assert_eq!(run("a\nb\nc", ":=\n").msg(), "3");
    assert_eq!(run("a\nb\nc", "j:.=\n").msg(), "2");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ex_normal() {
    let e = run("a\nb", ":%norm Ax\n");
    assert_eq!(text(&e), "ax\nbx");
    assert_eq!(text(&run("a\nb", ":%norm Ax\nu")), "a\nb");
    assert_eq!(text(&run("abc", ":norm 2x\n")), "c");
    // An unfinished insert ends as with Esc, still one undo step.
    let e = run("abc", ":norm ix\n");
    assert_eq!((text(&e).as_str(), &e.mode), ("xabc", &Mode::Normal));
    assert_eq!(text(&run("abc", ":norm ix\nu")), "abc");
    // The cursor goes to each line number of the range, as `ex_normal` does: after the first `dd` line 3 is the old line 4.
    assert_eq!(text(&run("a\nb\nc\nd", ":2,3norm dd\n")), "a\nc");
    assert_eq!(text(&run("a\nb\nc\nd", ":2,3norm jdd\n")), "a\nb\nd");
    assert_eq!(run("a", ":norm\n").msg(), "E471: Argument required");
    // Not recorded by `q`.
    let e = run("a\nb", "qq:norm Ax\nq");
    assert_eq!(
        e.regs.peek('q').map(|r| r.text.as_str()),
        Some(":norm Ax\r")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ex_global() {
    let s = "a\nb\nab\nc";
    assert_eq!(text(&run(s, ":g/b/d\n")), "a\nc");
    assert_eq!(text(&run(s, ":v/b/d\n")), "b\nab");
    assert_eq!(text(&run(s, ":g!/b/d\n")), "b\nab");
    assert_eq!(text(&run(s, ":2,3g/a/d\n")), "a\nb\nc");
    assert_eq!(text(&run("a\nb\nc", ":g/^/m0\n")), "c\nb\na");
    assert_eq!(text(&run("a\nb\nc\nd", ":g/./j\n")), "a b\nc d");
    assert_eq!(text(&run("a\nb\na", ":g/a/s/a/x/\n")), "x\nb\nx");
    assert_eq!(text(&run("a\nb\na", ":g/a/s/a/x/\nu")), "a\nb\na");
    assert_eq!(text(&run("a\nb\na", ":g/a/norm Ax\n")), "ax\nb\nax");
    assert_eq!(text(&run("a\nb\na", ":g/a/t.\n")), "a\na\nb\na\na");
    let e = run(s, ":g/b\n");
    // Every matching line is printed, below each other, as `:g/b` does in Neovim.
    assert_eq!((e.msg(), e.win.line), ("  2 b\n  3 ab", 2));
    assert_eq!(run(s, ":set nonumber|g/b\n").msg(), "b\nab");
    assert_eq!(run(s, ":g/zz/d\n").msg(), "Pattern not found: zz");
    assert_eq!(run(s, ":v/./d\n").msg(), "Pattern found in every line: .");
    assert_eq!(
        run(s, ":g\n").msg(),
        "E148: Regular expression missing from global"
    );
    // The first error ends the `:global` (`emsg` makes `global_busy` 2), as in Neovim.
    assert_eq!(
        run(s, ":g/a/1g/b/d\n").msg(),
        "E147: Cannot do :global recursive with a range"
    );
    // Without a range the nested `:global` works on the cursor line.
    assert_eq!(text(&run("ab\na\nb", ":g/a/g/b/d\n")), "a\nb");
    assert_eq!(
        run(s, ":g/a/s/a/x/c\n").msg(),
        "The c flag cannot be used here"
    );
    assert!(!feed(&mut ed(s), ":g/a/q!\n"));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ex_sort() {
    let s = "c\na\nB\nb";
    assert_eq!(text(&run(s, ":sort\n")), "B\na\nb\nc");
    assert_eq!(text(&run(s, ":sort i\n")), "a\nB\nb\nc");
    assert_eq!(text(&run(s, ":sort!\n")), "c\nb\na\nB");
    assert_eq!(text(&run(s, ":2,3sort\n")), "c\nB\na\nb");
    assert_eq!(text(&run("b\na\nb\nA", ":sort u\n")), "A\na\nb");
    assert_eq!(text(&run("b\na\nB\nA", ":sort ui\n")), "a\nb");
    assert_eq!(text(&run("x10\nx9\ny\n-3", ":sort n\n")), "y\n-3\nx9\nx10");
    let s = "x,b\ny,a\nz";
    assert_eq!(text(&run(s, ":sort /,/\n")), "z\ny,a\nx,b");
    assert_eq!(text(&run(s, ":sort /\\w,/ r\n")), "z\nx,b\ny,a");
    assert_eq!(text(&run(s, ":sort! /,/\n")), "x,b\ny,a\nz");
    assert_eq!(run(s, ":sort z\n").msg(), "E475: Invalid argument: z");
    assert_eq!(text(&run(s, ":sort\nu")), s);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn the_file_messages_of_a_read_overwrite_their_row_as_neovim() {
    // Neovim 0.13.0 (`tools/nvim_ui.py`, 40x8): `:echo 'x' | r in` and `:r in` leave one row, `"in" [dos] 2L, 6B` (`readfile` and
    // `filemess` turn `msg_scroll` off: each file message is written over the row of the one before).
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = short_temp_dir("read-msg");
    let input = dir.join("in");
    fs::write(&input, "1\r\n2\r\n").unwrap();
    let want = format!("\"{}\" [dos] 2L, 6B", input.display());
    let mut e = ed("a\nb\nc");
    feed(&mut e, &format!(":echo 'x' | r {}\n", input.display()));
    assert_eq!(e.msg(), want);
    feed(&mut e, &format!(":r {}\n", input.display()));
    assert_eq!(e.msg(), want);
    let _ = fs::remove_dir_all(&dir);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ex_read_write_saveas() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = short_temp_dir("ex-files");
    let (input, out, own) = (dir.join("in"), dir.join("out"), dir.join("own"));
    fs::write(&input, "1\r\n2\r\n").unwrap();
    let _ = fs::remove_file(&out);
    let mut e = Editor::new(Document::new("a\nb\nc"), own.clone());
    feed(&mut e, &format!(":r {}\n", input.display()));
    assert_eq!((text(&e).as_str(), pos(&e)), ("a\n1\n2\nb\nc", (1, 0)));
    feed(&mut e, &format!(":0r {}\n", input.display()));
    assert_eq!(text(&e), "1\n2\na\n1\n2\nb\nc");
    feed(&mut e, "u");
    assert_eq!(text(&e), "a\n1\n2\nb\nc");
    feed(&mut e, ":r /nonexistent/rim\n");
    assert!(
        e.msg()
            .starts_with("E484: Can't open file /nonexistent/rim"),
        "{}",
        e.msg()
    );
    let mut e = Editor::new(Document::new("a\nb\nc"), own.clone());
    feed(&mut e, &format!(":2,3w {}\n", out.display()));
    assert_eq!(fs::read_to_string(&out).unwrap(), "b\nc\n");
    feed(&mut e, &format!(":1w {}\n", out.display()));
    // The written message of `:2,3w` is one row over its file message ('shortmess' `o`): no prompt, a new command line clears it.
    assert_eq!(e.msg(), "E13: File exists (add ! to override)");
    feed(&mut e, &format!(":1w! {}\n", out.display()));
    assert_eq!(fs::read_to_string(&out).unwrap(), "a\n");
    feed(&mut e, &format!(":w >> {}\n", out.display()));
    assert_eq!(fs::read_to_string(&out).unwrap(), "a\na\nb\nc\n");
    feed(&mut e, ":2w\n");
    assert_eq!(e.msg(), "E140: Use ! to write partial buffer");
    feed(&mut e, ":2w!\n");
    assert_eq!(fs::read_to_string(&own).unwrap(), "b\n");
    // Line endings follow the document's.
    let mut e = Editor::new(Document::new("a\r\nb"), own.clone());
    feed(&mut e, &format!(":w! {}\n", out.display()));
    assert_eq!(fs::read_to_string(&out).unwrap(), "a\r\nb\r\n");
    // `:sav` edits the new file from now on.
    let new = dir.join("new");
    let _ = fs::remove_file(&new);
    let mut e = Editor::new(Document::new("x"), own.clone());
    feed(&mut e, "ay\x1b");
    feed(&mut e, &format!(":sav {}\n", out.display()));
    assert_eq!(e.msg(), "E13: File exists (add ! to override)");
    feed(&mut e, &format!(":sav {}\n", new.display()));
    assert_eq!(
        (
            fs::read_to_string(&new).unwrap().as_str(),
            e.buf.path.as_deref(),
            e.is_dirty()
        ),
        ("xy\n", Some(new.as_path()), false)
    );
    feed(&mut e, ":sav\n");
    assert_eq!(e.msg(), "E471: Argument required");
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ex_retab_and_fileformat() {
    let e = run("\tx", ":retab 8\n");
    assert_eq!((text(&e).as_str(), e.buf.opts.tabstop), ("    x", 8));
    assert_eq!(text(&run("        x", ":set noet\n:ret!\n")), "\t\tx");
    // expandtab: tabs become spaces, `!` changes nothing more.
    assert_eq!(text(&run("\tx  \ty", ":ret!\n")), "    x   y");
    assert_eq!(run("x", ":retab 0\n").msg(), "");
    let mut e = ed("a\nb");
    feed(&mut e, ":set ff=dos\n");
    assert_eq!((e.buf.doc.eol(), e.is_dirty()), (LineEnding::CrLf, true));
    feed(&mut e, ":set ff?\n");
    assert_eq!(e.msg(), "  fileformat=dos");
    feed(&mut e, ":set ff=mac nu\n");
    assert_eq!((e.buf.doc.eol(), e.win.opts.number), (LineEnding::Cr, true));
    feed(&mut e, ":set ff=unix fileformat\n");
    assert_eq!((e.msg(), e.is_dirty()), ("  fileformat=unix", false));
    assert_eq!(
        run("a", ":set ff=xx\n").msg(),
        "E474: Invalid value 'xx', expected one of: unix, dos, mac: ff=xx"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn version_cmd() {
    let mut e = run("a", "");
    for cmd in [":version\n", ":ve\n"] {
        feed(&mut e, cmd);
        assert_eq!(e.msg(), concat!("rim ", env!("CARGO_PKG_VERSION")));
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn stats_compact_and_idle() {
    // `x` on every other char: one piece per kept char.
    let mut e = run("abcdefgh", "xlxlxlx");
    assert_eq!(text(&e), "bdfh");
    feed(&mut e, ":stats\n");
    let pieces = e.buf.doc.text().piece_count();
    assert!(pieces > 1);
    assert!(
        e.msg().starts_with(&format!("{pieces} pieces, ")),
        "{}",
        e.msg()
    );
    assert!(
        e.msg().ends_with("4 bytes, 4 chars, 1 lines, 5 versions"),
        "{}",
        e.msg()
    );
    feed(&mut e, ":compact\n");
    // (Typed at the hit-enter prompt of the message before: that one stays above, `wait_return` with `:`.)
    assert_eq!(
        (
            e.msg().rsplit('\n').next().unwrap_or("").to_string(),
            text(&e)
        ),
        (format!("{pieces} pieces -> 1"), "bdfh".into())
    );
    // History is kept. (`u` at the hit-enter prompt does nothing: Enter first.)
    feed(&mut e, "\nu");
    assert_eq!(text(&e), "bdfgh");
    // A clean buffer stays clean.
    let mut e = run("ab", "x");
    e.buf.modified = false;
    feed(&mut e, ":compact\n");
    assert!(!e.is_dirty());
    // Idle compaction: only past `compactat`, only in Normal mode.
    let mut e = run("abcdefgh", "xlxlxlx:set compactat=100\n");
    e.idle();
    assert_eq!(e.buf.doc.text().piece_count(), pieces);
    feed(&mut e, ":set compactat=2\ni");
    e.idle();
    assert_eq!(e.buf.doc.text().piece_count(), pieces);
    feed(&mut e, "\x1b");
    e.idle();
    assert_eq!(e.buf.doc.text().piece_count(), 1);
    feed(&mut e, ":set compactat=0\n:set compactat?\n");
    assert_eq!(e.msg(), "  compactat=0");
    assert_eq!(
        run("a", ":set compactat=x\n").msg(),
        "E521: Number required after =: compactat=x"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn filetype_detected_and_set() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = temp_dir("filetype");
    let (a, b, c) = (dir.join("a.rs"), dir.join("b.py"), dir.join("c"));
    for f in [&a, &b, &c] {
        fs::write(f, "x").unwrap();
    }
    let mut e = Editor::open(a).unwrap();
    assert_eq!(e.buf.opts.filetype, "rust");
    feed(&mut e, &format!(":e {}\n:set ft?\n", b.display()));
    assert_eq!(e.msg(), "  filetype=python");
    feed(&mut e, ":set ft=foo\n:set ft?\n");
    assert_eq!(e.msg(), "  filetype=foo");
    // A new buffer detects its own type instead of inheriting the current one.
    feed(&mut e, &format!(":e {}\n:set ft?\n", c.display()));
    assert_eq!(e.msg(), "  filetype=");
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn buffers_switch_list_and_delete() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = temp_dir("buffers");
    let (a, b) = (dir.join("a.txt"), dir.join("b.txt"));
    fs::write(&a, "a1\na2").unwrap();
    fs::write(&b, "b1\nb2\nb3").unwrap();
    let mut e = Editor::open(a.clone()).unwrap();
    feed(&mut e, &format!("jmx:e {}\n", b.display()));
    assert_eq!((text(&e).as_str(), e.buf.id), ("b1\nb2\nb3", 2));
    // A modified buffer can be left (hidden); each keeps its cursor and marks.
    feed(&mut e, "Gdd\x1e");
    assert_eq!(
        (
            text(&e).as_str(),
            pos(&e),
            e.buf.marks.get(&'x').map(|m| (m.line, m.col))
        ),
        ("a1\na2", (1, 0), Some((1, 0)))
    );
    feed(&mut e, ":ls\n");
    assert_eq!(
        e.msg(),
        format!(
            "  1 %a   \"{}\" line 2\n  2 #h + \"{}\" line 2",
            a.display(),
            b.display()
        )
    );
    feed(&mut e, &format!(":e {}\n", a.display()));
    assert_eq!(
        (e.buf.id, e.buffers.len()),
        (1, 1),
        "the same file is not loaded twice"
    );
    feed(&mut e, ":bn\n");
    assert_eq!(
        (e.buf.id, text(&e).as_str(), pos(&e)),
        (2, "b1\nb2", (1, 0))
    );
    feed(&mut e, ":bp\n");
    assert_eq!(e.buf.id, 1);
    feed(&mut e, ":bn 3\n");
    assert_eq!(e.buf.id, 2);
    feed(&mut e, ":b 1\n");
    assert_eq!(e.buf.id, 1);
    feed(&mut e, ":b\n");
    assert_eq!(e.buf.id, 1);
    for (cmd, msg) in [
        (":b 9", "E86: Buffer 9 does not exist"),
        (":b zzz", "E94: No matching buffer for zzz"),
        (":bn x", "E488: Trailing characters: x"),
        (":bd x", "E93: More than one match for x"),
        (":bd 9", "E516: No buffers were deleted"),
        (
            ":bd 2",
            "E89: No write since last change for buffer 2 (add ! to override)",
        ),
    ] {
        feed(&mut e, &format!("{cmd}\n"));
        assert_eq!(e.msg(), msg, "{cmd}");
    }
    // The last window refuses to quit while a hidden buffer is modified.
    feed(&mut e, ":q\n");
    // (Typed at the hit-enter prompt of the message before: that one stays above, `wait_return` with `:`.)
    assert_eq!(
        e.msg(),
        format!(
            "E89: No write since last change for buffer 2 (add ! to override)\nE37: No write since last change\nE162: No write since last change for buffer \"{}\"",
            b.display()
        )
    );
    assert!(feed(&mut e, ":qa\n"));
    feed(&mut e, ":b 2\n:bd!\n");
    // The buffer is deleted, not wiped: it stays as an unlisted one and is the alternate file.
    assert_eq!((e.buf.id, e.buffers.len(), e.win.alt), (1, 1, Some(2)));
    // The last buffer goes and an empty one without a file takes its place.
    feed(&mut e, ":bd\n");
    assert_eq!(
        (
            e.buf.id,
            e.buf.path.is_none(),
            e.buffers.len(),
            text(&e).as_str()
        ),
        (3, true, 2, "")
    );
    // The window left buffer 1, which is its alternate file.
    feed(&mut e, "\x1e");
    assert_eq!(e.buf.id, 1);
    feed(&mut e, "\x1e");
    feed(&mut e, ":e /nonexistent/dir/x\n");
    assert_eq!(e.buf.id, 3, "a missing file is a new empty buffer");
    // A directory is an empty buffer (`readfile`), and 'shortmess' `F` keeps the message back.
    feed(&mut e, ":e /\n");
    assert_eq!(
        (text(&e).as_str(), e.buf.path.as_deref()),
        ("", Some(std::path::Path::new("/")))
    );
    // `:bd` of another buffer moves the windows showing it.
    feed(&mut e, ":e /nonexistent/dir/y\n:sp\n:b 3\n:bd 5\n");
    assert_eq!((e.buf.id, e.window_ids().len()), (3, 1));
    assert!(!feed(&mut e, ":qa!\n"));
    fs::remove_dir_all(dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn windows_split_move_and_close() {
    let mut e = ed("one\ntwo\nthree");
    e.buf.opts.winwidth = 1;
    feed(&mut e, "jj:sp\n");
    assert_eq!((e.window_ids(), pos(&e)), (vec![1001, 1000], (2, 0)));
    // An edit above it in one window moves the cursor of the other one.
    feed(&mut e, "ggOzero\x1b");
    let f = e.frame(20, 9);
    assert_eq!(
        screen(&f),
        [
            "1 zero",
            "1 one",
            "2 two",
            "< 1,4            Top",
            "3 zero",
            "2 one",
            "1 two",
            "< 4,1            Top",
            "",
        ]
    );
    // A window that is not the current one keeps its top line (`mark_adjust` moves it), the cursor line may be out of it.
    assert_eq!(f.cursor, (5, 0));
    feed(&mut e, "\x17j");
    assert_eq!((e.win.id, pos(&e)), (1000, (3, 0)));
    feed(&mut e, "\x17k\x17k");
    assert_eq!(e.win.id, 1001, "no window above");
    feed(&mut e, ":vs\n");
    assert_eq!(e.window_ids(), [1002, 1001, 1000]);
    let f = e.frame(21, 7);
    // Recorded with Neovim (`lines=7`): the windows of the top row have 3 rows, the bottom one 1.
    assert_eq!(
        screen(&f)[..3],
        ["1 zero    │1 zero", "1 one     │1 one", "2 two     │2 two"]
    );
    assert_eq!(f.cursor_cols, 2..10);
    feed(&mut e, "\x17l");
    assert_eq!(e.win.id, 1001);
    feed(&mut e, "\x17h3\x17w");
    assert_eq!(e.win.id, 1000, "a count picks the window");
    feed(&mut e, "\x17w");
    assert_eq!(e.win.id, 1002, "w wraps around");
    feed(&mut e, "\x17c");
    assert_eq!((e.window_ids(), e.win.id), (vec![1001, 1000], 1001));
    feed(&mut e, "\x17s\x17v\x17x");
    assert_eq!(e.window_ids().len(), 4);
    feed(&mut e, "\x17o");
    assert_eq!(e.window_ids(), [e.win.id]);
    feed(&mut e, ":clo\n");
    assert_eq!(e.msg(), "E444: Cannot close last window");
    feed(&mut e, ":sp\n:on\n");
    assert_eq!(e.window_ids().len(), 1);
    // `:q` closes a window, the last one quits.
    feed(&mut e, ":sp\n");
    assert!(feed(&mut e, ":q\n"));
    assert_eq!(e.window_ids().len(), 1);
    assert!(!feed(&mut e, ":q!\n"));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn insert_mode_survives_drawing_other_windows() {
    let mut e = ed("ab");
    feed(&mut e, ":vs\nA");
    e.frame(20, 4);
    feed(&mut e, "c");
    assert_eq!(text(&e), "abc");
}

/// Values recorded from Neovim 0.13.0: `u_unchanged` after a write or a reload (`UH_CHANGED`), `'undoreload'` and
/// `u_find_first_changed`.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn modified_flag_after_write_and_reload_matches_neovim() {
    let dir = short_temp_dir("modflag");
    let path = dir.join("f.txt");
    fs::write(&path, "l1\nl2\nl3\nl4\nl5\n").unwrap();
    let mut e = Editor::open(path.clone()).unwrap();
    // A write clears the flag and every header: undoing the change makes the buffer modified, redoing it clears it again.
    feed(&mut e, "jjx:w\n");
    assert!(!e.is_dirty());
    feed(&mut e, "u");
    assert_eq!((text(&e).lines().nth(2), e.is_dirty()), (Some("l3"), true));
    feed(&mut e, "\x12");
    assert_eq!((text(&e).lines().nth(2), e.is_dirty()), (Some("3"), false));
    // The steps made after the write count from it: undoing the first of them is back to what was written.
    feed(&mut e, "x:w\nix\x1bu");
    assert!(!e.is_dirty(), "undone to the text of the write");
    feed(&mut e, "u");
    assert!(e.is_dirty());
    feed(&mut e, "\x12\x12");
    assert!(e.is_dirty());
    feed(&mut e, ":w\n");
    assert!(!e.is_dirty());
    // A reload is an undo step, and undoing it modifies the buffer; the cursor goes to the first line that differs.
    feed(&mut e, "2Gx4G:e!\n");
    assert_eq!((text(&e).lines().nth(1), e.is_dirty()), (Some("l2"), false));
    feed(&mut e, "u");
    assert_eq!(
        (text(&e).lines().nth(1), e.is_dirty(), pos(&e)),
        (Some("2"), true, (1, 0))
    );
    feed(&mut e, "\x12");
    assert_eq!((e.is_dirty(), pos(&e)), (false, (1, 0)));
    // Lines added at the end: the cursor goes to the first one that is not there any more.
    feed(&mut e, "1G$Go\x1b:e!\n");
    assert_eq!(e.line_count(), 5);
    feed(&mut e, "u");
    assert_eq!((e.line_count(), pos(&e)), (6, (4, 0)));
    // `'undoreload'`: the reload is saved when the buffer has at most that many lines (-1: always), else it cannot be undone.
    for (ur, lines, undone) in [(0, 5, false), (-1, 5, true), (5, 5, true), (4, 5, false)] {
        feed(&mut e, &format!(":e!\n:set ur={ur}\nGx:e!\nu"));
        assert_eq!(
            (
                e.line_count(),
                text(&e).lines().nth(lines - 1).map(str::to_string),
                e.is_dirty()
            ),
            (5, Some(if undone { "5" } else { "l5" }.into()), undone),
            "undoreload={ur}"
        );
    }
    // `'modified'` and `'fileformat'`: `:set nomodified` forgets the line ending, undo flags stay.
    feed(&mut e, ":e!\n:set ff=dos\n");
    assert!(e.is_dirty());
    feed(&mut e, ":set invmodified\n");
    assert!(
        e.is_dirty(),
        "the flag is inverted, the changed line ending still shows"
    );
    feed(&mut e, ":set nomodified\n");
    assert!(!e.is_dirty());
    // `file_ff_differs`: a changed `'endofline'` counts only when the last line break is written as it is.
    feed(&mut e, ":e!\n:set noeol\n");
    assert!(!e.is_dirty());
    feed(&mut e, ":set nofixeol\n");
    assert!(e.is_dirty());
    feed(&mut e, ":set eol\n");
    assert!(!e.is_dirty());
    feed(&mut e, ":set noeol bin\n");
    assert!(e.is_dirty());
    feed(&mut e, ":set nomod\n");
    assert!(!e.is_dirty());
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_write_then_edits_keep_the_buffer_modified() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = temp_dir("writeedit");
    let (path, other) = (dir.join("f.txt"), dir.join("g.txt"));
    let mut e = Editor::new(Document::new("a"), path.clone());
    feed(&mut e, "rb:w\nic\x1b");
    assert_eq!(
        fs::read_to_string(&path).unwrap(),
        "b\n",
        "the text of `:w`, not the later edit"
    );
    assert!(
        e.is_dirty(),
        "edits made after the write keep the buffer modified"
    );
    // `:wqa` writes every modified buffer, then quits.
    feed(&mut e, &format!(":e {}\nix\x1b", other.display()));
    assert!(!feed(&mut e, ":wqa\n"));
    assert_eq!(
        (
            fs::read_to_string(&path).unwrap().as_str(),
            fs::read_to_string(&other).unwrap().as_str()
        ),
        ("cb\n", "x\n")
    );
    fs::remove_dir_all(dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn reload_clamps_a_parked_window_cursor() {
    let dir = temp_dir("repro");
    let path = dir.join("f.txt");
    fs::write(&path, "aé").unwrap();
    let mut e = Editor::open(path.clone()).unwrap();
    feed(&mut e, "$:sp\n");
    fs::write(&path, "éé").unwrap();
    feed(&mut e, ":e!\n");
    e.frame(20, 8);
    feed(&mut e, "\x17j");
    assert_eq!(pos(&e), (0, 0), "byte 1 was inside the new first char");
    fs::remove_dir_all(dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn writes_and_their_messages() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = short_temp_dir("writemsg");
    let (a, b) = (dir.join("a.txt"), dir.join("b.txt"));
    let mut e = Editor::new(Document::new("a"), a.clone());
    e.open_more(b.clone()).unwrap();
    e.open_more(a.clone()).unwrap();
    assert_eq!(e.buffers.len(), 1, "a file already loaded is skipped");
    // `:bd` and `:e` right after `:w` find the buffer written.
    feed(&mut e, ":b 2\nix\x1b:w\n:bd\n");
    assert_eq!((e.buf.id, e.buffers.len()), (1, 1), "{}", e.msg());
    feed(&mut e, "x:w\n");
    assert!(
        e.msg().starts_with(&format!("\"{}\" ", a.display())) && e.msg().ends_with("B written"),
        "{}",
        e.msg()
    );
    feed(&mut e, ":e\n");
    assert!(!e.is_dirty(), "{}", e.msg());
    // The message of a later command replaces the one of the write.
    feed(&mut e, "ix\x1b:w\n:ls\n");
    assert!(e.msg().starts_with("  1 %a"), "{}", e.msg());
    feed(&mut e, ":w\n");
    assert!(
        e.msg().starts_with(&format!("\"{}\" ", a.display())) && e.msg().ends_with("B written"),
        "{}",
        e.msg()
    );
    assert!(
        e.open_more(dir.join("no/such/dir")).is_ok(),
        "a missing file is an empty buffer"
    );
    assert!(
        e.open_more(dir.clone()).is_ok(),
        "a directory is entered later, as an empty buffer"
    );
    fs::remove_dir_all(dir).unwrap();
}

/// Frame rows with syntax colors as `<color:text>`.
fn colored(f: &Frame) -> Vec<String> {
    f.rows
        .iter()
        .map(|spans| {
            spans
                .iter()
                .map(|s| {
                    if let Style::Code(
                        hl::Style {
                            fg: Some(hl::Color::Ansi(c)),
                            ..
                        },
                        _,
                    ) = s.style
                    {
                        format!("<{c}:{}>", s.text)
                    } else {
                        s.text.clone()
                    }
                })
                .collect::<String>()
                .trim_end()
                .to_string()
        })
        .collect()
}

/// A frame drawn while input waits (`set_defer_parse`) does not parse: it is colored from the edited tree, and the next one parses.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn frame_with_input_waiting_does_not_parse() {
    let mut e = ed("fn a() {\n    1\n}\nfn b() {}\n");
    e.buf.opts.filetype = "rust".into();
    e.frame(30, 8);
    let stale = |e: &Editor| e.buf.syntax.as_ref().unwrap().deferrable(e.buf.doc.text());
    assert!(!stale(&e));
    feed(&mut e, "ofn é() { 2 }\x1b");
    e.set_defer_parse(true);
    let deferred = colored(&e.frame(30, 8));
    assert!(stale(&e), "nothing parsed it");
    assert!(
        deferred.iter().any(|r| r.contains('<')),
        "still colored: {deferred:?}"
    );
    e.set_defer_parse(false);
    let full = colored(&e.frame(30, 8));
    assert!(!stale(&e), "the frame without the flag parsed");
    assert_eq!(deferred.len(), full.len());
    // Syntax off, or no tree yet: the flag changes nothing.
    feed(&mut e, ":syntax off\n");
    e.set_defer_parse(true);
    assert!(colored(&e.frame(30, 8)).iter().all(|r| !r.contains('<')));
    feed(&mut e, ":syntax on\n");
    assert!(
        colored(&e.frame(30, 8)).iter().any(|r| r.contains('<')),
        "no tree yet: parsed even with the flag"
    );
}

/// A frame whose parse runs out of time (`parse_budget`) is drawn from the edited tree and says so (`poll_timeout` is zero); the next one
/// resumes the parse and draws what a frame that never ran out of time draws.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_parse_out_of_time_is_resumed_by_the_next_frame() {
    let src: String = (0..400)
        .map(|i| format!("fn f{i}(a: u8) -> u8 {{ let b = a + {i}; b }}\n"))
        .collect();
    let run = |budget: Option<std::time::Duration>| {
        let mut e = ed(&src);
        e.buf.opts.filetype = "rust".into();
        e.frame(60, 8);
        if let Some(b) = budget {
            e.parse_budget = Some(b);
        }
        feed(&mut e, "ofn é() { 2 }\x1b");
        let first = colored(&e.frame(60, 8));
        (e, first)
    };
    let (mut slow, first) = run(Some(std::time::Duration::ZERO));
    assert!(slow.parse_pending && slow.poll_timeout(None) == Some(std::time::Duration::ZERO));
    assert!(
        slow.buf
            .syntax
            .as_ref()
            .unwrap()
            .deferrable(slow.buf.doc.text()),
        "nothing parsed it yet"
    );
    assert!(
        first.iter().any(|r| r.contains('<')),
        "still colored: {first:?}"
    );
    // An edit while it waits starts the parse again from the edited tree.
    feed(&mut slow, "ox\x1b");
    slow.parse_budget = None;
    let done = colored(&slow.frame(60, 8));
    assert!(!slow.parse_pending && slow.poll_timeout(None).is_none());
    let (mut fast, _) = run(None);
    feed(&mut fast, "ox\x1b");
    assert_eq!(done, colored(&fast.frame(60, 8)));
    // Resumed without an edit in between.
    let (mut slow, _) = run(Some(std::time::Duration::ZERO));
    slow.parse_budget = None;
    let (mut fast, _) = run(None);
    assert_eq!(colored(&slow.frame(60, 8)), colored(&fast.frame(60, 8)));
    assert!(!slow.parse_pending);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn syntax_off_and_on() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let mut e = ed("fn a() {\n    1\n}\nfn b() {}\n");
    e.buf.opts.filetype = "rust".into();
    let plain = |e: &mut Editor| colored(&e.frame(30, 8)).iter().all(|r| !r.contains('<'));
    assert!(!plain(&mut e) && e.buf.syntax.is_some());
    feed(&mut e, ":syntax\n");
    assert_eq!(e.msg(), "syntax on");
    feed(&mut e, ":syntax off\n:syn\n");
    assert_eq!(e.msg(), "syntax off");
    // Nothing is colored or kept, and the objects do nothing.
    assert!(plain(&mut e) && e.buf.syntax.is_none());
    // Also in a buffer that is not shown.
    e.buf.opts.filetype = "rust".into();
    let other = std::env::temp_dir().join(format!("rim-syntax-off-{}.rs", std::process::id()));
    fs::write(&other, "fn z() {}\n").unwrap();
    feed(&mut e, ":syn on\n");
    feed(&mut e, &format!(":e {}\n", other.display()));
    e.frame(30, 4);
    assert!(e.buf.syntax.is_some());
    feed(&mut e, "\x1e:syn off\n");
    assert!(e.buffers.iter().all(|b| b.syntax.is_none()) && e.buf.syntax.is_none());
    fs::remove_file(&other).unwrap();
    feed(&mut e, "jdif");
    assert_eq!(text(&e), "fn a() {\n    1\n}\nfn b() {}\n");
    // On again: the tree is rebuilt from the filetype.
    feed(&mut e, ":syn on\n");
    assert!(!plain(&mut e) && e.buf.syntax.is_some());
    feed(&mut e, "dif");
    assert_eq!(text(&e), "fn a() \nfn b() {}\n");
    feed(&mut e, ":syntax maybe\n");
    assert_eq!(e.msg(), "E410: Invalid :syntax subcommand: maybe");
    assert!(e.syntax_on);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn syntax_off_reaches_every_window() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let other = std::env::temp_dir().join(format!("rim-syntax-win-{}.rs", std::process::id()));
    fs::write(&other, "fn z() {}\n").unwrap();
    let mut e = ed("fn a() {}\n");
    e.buf.opts.filetype = "rust".into();
    feed(&mut e, &format!(":sp\n:e {}\n", other.display()));
    let colored_rows = |e: &mut Editor| {
        colored(&e.frame(40, 12))
            .iter()
            .filter(|r| r.contains("<176:fn>"))
            .count()
    };
    assert_eq!(colored_rows(&mut e), 2, "both windows are colored");
    feed(&mut e, ":syntax off\n");
    assert_eq!(colored_rows(&mut e), 0);
    feed(&mut e, ":syntax on\n");
    assert_eq!(colored_rows(&mut e), 2);
    fs::remove_file(&other).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn colorscheme_names_are_completed_and_loaded() {
    let dir = std::env::temp_dir().join(format!("rim-colors-{}", std::process::id()));
    fs::create_dir_all(dir.join("colors")).unwrap();
    for (n, text) in [
        ("zeta.vim", "hi Zed ctermfg=3\nlet g:colors_name = 'zeta'\n"),
        ("alpha.vim", "let g:colors_name = 'alpha'\n"),
        ("beta.lua", ""),
    ] {
        fs::write(dir.join("colors").join(n), text).unwrap();
    }
    let mut e = ed("x");
    e.set_runtime(dir.clone());
    // `default` is there without a file, `.lua` ones are not (no Lua), the names are sorted.
    assert_eq!(
        e.candidates("colorscheme ").map(|c| c.items),
        Some(vec!["alpha".to_string(), "default".into(), "zeta".into()])
    );
    assert_eq!(
        e.candidates("colo z").map(|c| (c.start, c.items)),
        Some((5, vec!["zeta".to_string()]))
    );
    feed(&mut e, ":colorscheme zeta\n:colorscheme\n");
    assert_eq!(e.msg(), "zeta");
    feed(&mut e, ":hi Zed\n");
    assert_eq!(e.msg(), "Zed            xxx ctermfg=3");
    // `default` has no file: it clears the groups and names itself.
    feed(&mut e, ":colorscheme default\n:colorscheme\n");
    assert_eq!(e.msg(), "default");
    feed(&mut e, ":hi Zed\n");
    assert_eq!(e.msg(), "Zed            xxx cleared");
    feed(&mut e, ":colorscheme nosuch\n");
    assert_eq!(e.msg(), "E185: Cannot find color scheme 'nosuch'");
    // `:verbose` and 'verbose' (a typed command has no script to name).
    feed(&mut e, ":verbose hi Zed\n");
    assert_eq!(e.msg(), "Zed            xxx cleared");
    feed(&mut e, ":3verbose set verbose?\n:set verbose?\n");
    assert_eq!(e.msg(), "  verbose=0");
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn highlight_command_reports_and_validates() {
    let mut e = ed("fn a() {}");
    assert_eq!(
        e.candidates("hig").map(|c| (c.start, c.items)),
        Some((0, vec!["highlight".into()]))
    );
    assert_eq!(
        e.candidates("hi").map(|c| (c.start, c.items)),
        Some((0, vec!["highlight".into()]))
    );
    e.buf.opts.filetype = "rust".into();
    // A group that is not there is made (a capture too, `syn_check_group`).
    feed(&mut e, ":hi @keywrod ctermfg=5\n:hi @keywrod\n");
    assert_eq!(e.msg(), "@keywrod       xxx ctermfg=5");
    feed(&mut e, ":hi @keyword ctermfg=5\n:hi @keyword\n");
    assert_eq!(e.msg(), "@keyword       xxx ctermfg=5");
    feed(&mut e, ":highlight Foo ctermfg=x\n");
    assert_eq!(
        e.msg(),
        "E421: Color name or number not recognized: ctermfg=x"
    );
    feed(&mut e, ":hi NoSuchGroup\n");
    // (Typed at the hit-enter prompt of the message before: that one stays above, `wait_return` with `:`.)
    assert_eq!(
        e.msg(),
        "E421: Color name or number not recognized: ctermfg=x\nE411: Highlight group not found: NoSuchGroup"
    );
    feed(&mut e, ":hi link Foo @keyword\n:hi Foo\n");
    assert_eq!(e.msg(), "Foo            xxx links to @keyword");
    feed(&mut e, ":hi clear\n:hi @keyword\n");
    assert_eq!(e.msg(), "@keyword       xxx links to Keyword");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn syntax_colors_text_and_objects() {
    let mut e = ed("fn a() {\n    1\n}\nfn b() {\n    \"s\"\n}\n");
    // No filetype: plain.
    assert_eq!(colored(&e.frame(30, 8))[0], "1 fn a() {");
    e.buf.opts.filetype = "rust".into();
    assert_eq!(
        colored(&e.frame(30, 8))[..2],
        ["1 <176:fn> <75:a>() {", "1     <14:1>"]
    );
    // The user's groups win over the defaults, and `:hi clear` brings the groups of Neovim back (a function name has a terminal color, a keyword has not).
    feed(
        &mut e,
        ":hi @keyword ctermfg=5\n:hi @function ctermfg=NONE\n",
    );
    assert_eq!(colored(&e.frame(30, 8))[0], "1 <5:fn> a() {");
    feed(&mut e, ":hi clear\n");
    assert_eq!(colored(&e.frame(30, 8))[0], "1 fn <14:a>() {");
    // Edits keep the colors right without a full reparse of the line.
    feed(
        &mut e,
        ":hi @keyword ctermfg=176\n:hi @comment ctermfg=244\n",
    );
    feed(&mut e, "ggA // c\x1b");
    assert_eq!(
        colored(&e.frame(30, 8))[0],
        "1 <176:fn> <14:a>() { <244:// c>"
    );
    feed(&mut e, "u");
    assert_eq!(colored(&e.frame(30, 8))[0], "1 <176:fn> <14:a>() {");
    // Text objects.
    feed(&mut e, "jdif");
    // `inside` is the body block, braces included (helix queries).
    assert_eq!(text(&e), "fn a() \nfn b() {\n    \"s\"\n}\n");
    feed(&mut e, "2Gvafd");
    assert_eq!(text(&e), "fn a() \n\n");
    feed(&mut e, "ggcia");
    assert_eq!(text(&e), "fn a() \n\n");
    // Another filetype drops the colors again.
    feed(&mut e, ":set ft=foo\n");
    assert_eq!(colored(&e.frame(30, 4))[0], "1 fn a()");
    assert!(e.buf.syntax.is_none());
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn messages_have_a_kind_and_survive_motions() {
    use super::messages::Level;
    let mut e = run("a\nb", ":foo\n");
    assert_eq!(
        (e.msg(), e.msgs.level()),
        ("E492: Not an editor command: foo", Level::Error)
    );
    feed(&mut e, "j");
    assert_eq!(e.msg(), "E492: Not an editor command: foo");
    feed(&mut e, "i");
    assert_eq!(e.msg(), "");
    feed(&mut e, "\x1b/zzz\n");
    assert_eq!(e.msg(), "E486: Pattern not found: zzz");
    feed(&mut e, ":");
    assert_eq!(e.msg(), "");
    // (With `S` in 'shortmess' the wrap is a warning, without it the count says it.)
    let e = run("a\nb", ":set shm+=S\nG/a\n");
    assert_eq!(e.msgs.level(), Level::Warning);
    assert_eq!(run("a", ":=\n").msgs.level(), Level::Info);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn multi_row_messages_wait_for_a_key() {
    let mut e = run("a\nb", ":foo\n:bar\n:messages\n");
    assert_eq!(
        e.msg(),
        "E492: Not an editor command: foo\nE492: Not an editor command: bar"
    );
    let f = e.frame(40, 6);
    assert_eq!(
        screen(&f)[3..],
        [
            "E492: Not an editor command: foo",
            "E492: Not an editor command: bar",
            "Press ENTER or type command to continue"
        ]
    );
    assert_eq!(f.cursor.1, 5);
    // Enter only dismisses; the message was not added to the history again.
    feed(&mut e, "\n");
    assert_eq!((e.msg(), e.win.line), ("", 0));
    // Any other key dismisses and runs.
    feed(&mut e, ":messages\nj");
    assert_eq!((e.msg(), e.win.line), ("", 1));
    feed(&mut e, ":messages\n:");
    // `:` at the prompt: the messages stay above the command line (`wait_return`).
    assert_eq!(
        (e.msg(), &e.mode),
        (
            "E492: Not an editor command: foo\nE492: Not an editor command: bar",
            &Mode::Command(String::new())
        )
    );
    // An empty history shows nothing (`ex_messages`).
    feed(&mut e, "\x1b:messages clear\n:messages\n");
    assert_eq!(e.msg(), "");
    assert!(e.command("messages x") && e.msg() == "E474: Invalid argument");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn messagesopt_sets_history_and_prompt() {
    let mut e = run("a", ":set mopt?\n");
    assert_eq!(e.msg(), "  messagesopt=hit-enter,history:500,progress:c");
    feed(
        &mut e,
        ":set mopt=hit-enter,wait:50,history:2\n:set mopt?\n",
    );
    assert_eq!(e.msg(), "  messagesopt=hit-enter,wait:50,history:2");
    // (0.13's errors of a dict option.)
    for (bad, err) in [
        ("history:3", "Invalid argument"),
        ("wait:x", "'wait' requires a number"),
        ("hit-enter,history:10001", "Invalid argument"),
        ("foo", "Unknown item 'foo'"),
    ] {
        feed(&mut e, &format!(":set mopt={bad}\n"));
        // (Typed at the hit-enter prompt of the message before: that one stays above, `wait_return` with `:`.)
        assert_eq!(
            e.msg().rsplit('\n').next(),
            Some(format!("E474: {err}: mopt={bad}").as_str())
        );
    }
    feed(&mut e, ":foo1\n:foo2\n:foo3\n");
    assert_eq!(e.msgs.list().0.lines().count(), 2);
    // Without `hit-enter` the rows show without a prompt and any key runs.
    feed(&mut e, ":set mopt=wait:0,history:500\n:messages\n");
    let f = e.frame(40, 6);
    assert_eq!(
        screen(&f)[4..],
        [
            "E492: Not an editor command: foo2",
            "E492: Not an editor command: foo3"
        ]
    );
    feed(&mut e, "\n");
    assert_eq!(e.msg(), "");
    // `wait:N`: the message goes away by itself once N ms passed (`main` polls for `message_wait`).
    feed(&mut e, ":set mopt=wait:9000,history:500\n:messages\n");
    e.frame(40, 6);
    assert!(
        e.message_wait()
            .is_some_and(|d| d > std::time::Duration::from_secs(5))
            && !e.expire_message()
    );
    feed(&mut e, ":set mopt=wait:0,history:500\n:messages\n");
    assert_eq!(e.message_wait(), None);
    e.frame(40, 6);
    assert!(
        e.expire_message()
            && e.msg().is_empty()
            && e.message_wait().is_none()
            && !e.expire_message()
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn laststatus_showmode_and_showcmd() {
    let mut e = ed("a\nb\nc");
    e.frame(30, 8);
    feed(&mut e, ":sp\n");
    let rows = screen(&e.frame(30, 8));
    // Recorded with Neovim (`lines=8 ls=1`, `:sp`): the new window has 3 rows, the old one 2; the 0.13 default 'statusline' has one
    // space between the name and the ruler.
    // The window got a status row: the line typed is cleared from the column the shown command had before (`msg_clr_eos_force`).
    assert!(
        rows[3].starts_with("<t/rim-test") && rows[7] == ":s",
        "{rows:?}"
    );
    feed(&mut e, ":set ls=0\n");
    // 'laststatus' 0: only the window at the bottom has no status row (`last_status_rec`).
    let rows = screen(&e.frame(30, 8));
    assert_eq!(
        rows[..7].iter().filter(|r| r.contains("rim-test")).count(),
        1,
        "{rows:?}"
    );
    assert!(!rows[6].contains("rim-test"), "{rows:?}");
    // The ruler is in the message row for the window without a status row.
    feed(&mut e, "\x17j2d");
    let last = screen(&e.frame(40, 4)).pop().unwrap();
    assert!(
        last.contains("2d") && last.ends_with("1,1            Top"),
        "{last}"
    );
    feed(&mut e, "\x1bvj");
    assert!(screen(&e.frame(40, 4))[3].starts_with("-- VISUAL --"));
    feed(&mut e, "\x1b:set nosmd nosc\nqa");
    let last = screen(&e.frame(40, 4)).pop().unwrap();
    // The recording shows without 'showmode' (Neovim: `recording @a` and the ruler on the last row).
    assert!(
        last.starts_with("recording @a") && last.ends_with("2,1            50%"),
        "{last}"
    );
    feed(&mut e, ":set smd\n");
    assert_eq!(screen(&e.frame(40, 4))[3].find("recording @a"), Some(0));
    feed(&mut e, ":set ls=3\n");
    assert_eq!(e.msg(), "");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn macros_and_ex_normal_treat_hit_enter_like_typing() {
    // The Enter after `:messages` only dismisses while recording, so it does while replaying.
    let mut e = run("a\nb\nc", ":foo\n:bar\nqa:messages\n\nq");
    assert_eq!(e.win.line, 0);
    feed(&mut e, "@a");
    // `wait_return` reads the Enter at the prompt with recording off: `a` has the `:messages` line alone, and replaying it
    // ends on the message (the prompt waits for a key).
    assert_eq!(
        (e.win.line, e.msg()),
        (
            0,
            "E492: Not an editor command: foo\nE492: Not an editor command: bar"
        )
    );
    // `:normal` has no screen: its keys are never eaten.
    let e = run("a\nb\nc", ":foo\n:bar\n:messages\n\n:normal j\n");
    assert_eq!(e.win.line, 1);
    let e = run("a\nb\nc", ":foo\n:bar\n:messages\n:g/b/normal x\n");
    assert_eq!(text(&e), "a\n\nc");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn screen_options_hold_for_every_buffer() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = std::env::temp_dir().join(format!("rim-global-opts-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let b = dir.join("b.txt");
    fs::write(&b, "b").unwrap();
    let mut e = ed("a");
    feed(
        &mut e,
        &format!(
            ":set ls=2\n:e {}\n:set ls=0 nosmd mopt=wait:7,history:9\n:b1\n",
            b.display()
        ),
    );
    let o = &e.buf.opts;
    assert_eq!(
        (
            e.buf.id,
            o.laststatus,
            o.showmode,
            o.msg_wait,
            o.msg_history
        ),
        (1, 0, false, Some(7), 9)
    );
    // The buffer keeps what the window had in it when it left (`window_options_follow_the_window` has the new-buffer case).
    feed(&mut e, ":set nonu\n:b2\n");
    assert!(e.win.opts.number);
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn poll_timeout_follows_the_message_deadline() {
    use std::time::Duration;
    let s = Duration::from_secs;
    let mut e = run("a", ":foo\n:bar\n");
    // No expiring message: the base period, or none at all.
    assert_eq!(
        (e.poll_timeout(None), e.poll_timeout(Some(s(1)))),
        (None, Some(s(1)))
    );
    feed(&mut e, ":set mopt=wait:5000,history:500\n:messages\n");
    e.frame(40, 6);
    let t = e.poll_timeout(None).unwrap();
    assert!(t > s(4) && t <= s(5));
    // The shorter of the two wins.
    assert_eq!(
        e.poll_timeout(Some(Duration::from_millis(50))),
        Some(Duration::from_millis(50))
    );
    assert!(e.poll_timeout(Some(s(60))).unwrap() <= s(5));
    // Not over yet: the idle work runs, the message stays.
    assert!(e.timed_out() && !e.msg().is_empty());
    // Over: the message goes, nothing else runs, and there is nothing left to wait for.
    e.msgs.deadline = Some(std::time::Instant::now());
    assert!(!e.timed_out() && e.msg().is_empty());
    assert_eq!(e.poll_timeout(None), None);
}

fn press(e: &mut Editor, code: KeyCode) {
    e.key(code.into());
}

fn press_mod(e: &mut Editor, code: KeyCode, m: KeyModifiers) {
    e.key(KeyEvent::new(code, m));
}

/// The command or search line and its cursor.
fn line(e: &Editor) -> (String, usize) {
    match &e.mode {
        Mode::Command(s) | Mode::Search(s) => (s.clone(), e.line_pos),
        m => panic!("not on the command line: {m:?}"),
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_cursor_keys() {
    let mut e = ed("a");
    feed(&mut e, ":abc def");
    press(&mut e, KeyCode::Left);
    press(&mut e, KeyCode::Left);
    assert_eq!(line(&e), ("abc def".into(), 5));
    feed(&mut e, "X");
    assert_eq!(line(&e), ("abc dXef".into(), 6));
    press(&mut e, KeyCode::Home);
    feed(&mut e, "1");
    press(&mut e, KeyCode::End);
    feed(&mut e, "2");
    assert_eq!(line(&e), ("1abc dXef2".into(), 10));
    // Ctrl+B / Ctrl+E, and the arrows stop at the ends.
    feed(&mut e, "\x02");
    assert_eq!(line(&e).1, 0);
    press(&mut e, KeyCode::Left);
    assert_eq!(line(&e).1, 0);
    feed(&mut e, "\x05");
    press(&mut e, KeyCode::Right);
    assert_eq!(line(&e).1, 10);
    // Words: Ctrl/Shift+Left/Right jump over blank separated words.
    press_mod(&mut e, KeyCode::Left, KeyModifiers::CONTROL);
    assert_eq!(line(&e).1, 5);
    press_mod(&mut e, KeyCode::Left, KeyModifiers::SHIFT);
    assert_eq!(line(&e).1, 0);
    press_mod(&mut e, KeyCode::Right, KeyModifiers::SHIFT);
    assert_eq!(line(&e).1, 5);
    press_mod(&mut e, KeyCode::Right, KeyModifiers::CONTROL);
    assert_eq!(line(&e).1, 10);
    // Grapheme clusters are one step.
    let mut e = ed("a");
    feed(&mut e, ":e\u{301}x");
    press(&mut e, KeyCode::Left);
    press(&mut e, KeyCode::Left);
    assert_eq!(line(&e).1, 0);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_deleting_keys() {
    let mut e = ed("a");
    feed(&mut e, ":one two three");
    for _ in 0..6 {
        press(&mut e, KeyCode::Left);
    }
    // Backspace and Ctrl+H delete before the cursor, Delete at it.
    press(&mut e, KeyCode::Backspace);
    assert_eq!(line(&e), ("one tw three".into(), 6));
    feed(&mut e, "\x08");
    assert_eq!(line(&e), ("one t three".into(), 5));
    press(&mut e, KeyCode::Delete);
    assert_eq!(line(&e), ("one tthree".into(), 5));
    // Ctrl+W: the word before the cursor; Ctrl+U: everything before it.
    feed(&mut e, "\x17");
    assert_eq!(line(&e), ("one three".into(), 4));
    feed(&mut e, "\x15");
    assert_eq!(line(&e), ("three".into(), 0));
    // Backspace at the start does nothing; Delete at the end takes the last char.
    press(&mut e, KeyCode::Backspace);
    assert_eq!(line(&e), ("three".into(), 0));
    press(&mut e, KeyCode::End);
    press(&mut e, KeyCode::Delete);
    assert_eq!(line(&e), ("thre".into(), 4));
    // Empty line: Backspace, Ctrl+H and Delete leave; Ctrl+W and Ctrl+U do not.
    feed(&mut e, "\x15\x17\x15");
    assert_eq!(line(&e), (String::new(), 0));
    press(&mut e, KeyCode::Delete);
    assert_eq!(e.mode, Mode::Normal);
    feed(&mut e, ":\x08");
    assert_eq!(e.mode, Mode::Normal);
    feed(&mut e, ":x\x03");
    assert_eq!(e.mode, Mode::Normal);
    feed(&mut e, ":h");
    assert_eq!(line(&e), ("h".into(), 1), "a plain h is text");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_insert_overstrike_and_literal() {
    let mut e = ed("a");
    feed(&mut e, ":abcd");
    press(&mut e, KeyCode::Home);
    press(&mut e, KeyCode::Insert);
    feed(&mut e, "XY");
    assert_eq!(line(&e), ("XYcd".into(), 2));
    press(&mut e, KeyCode::End);
    feed(&mut e, "Z");
    assert_eq!(line(&e), ("XYcdZ".into(), 5));
    press(&mut e, KeyCode::Insert);
    press(&mut e, KeyCode::Home);
    feed(&mut e, "_");
    assert_eq!(line(&e), ("_XYcdZ".into(), 1));
    // Ctrl+V and Ctrl+Q: the next key as typed.
    feed(&mut e, "\x16\x01\x11\x1b");
    assert_eq!(line(&e).0, "_\x01\x1bXYcdZ");
    feed(&mut e, "\x16\t\x16");
    press(&mut e, KeyCode::Enter);
    assert_eq!(line(&e).0, "_\x01\x1b\t\rXYcdZ");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_registers_and_text_under_cursor() {
    let mut e = ed("foo-bar baz\nsecond");
    feed(&mut e, "ywj:a\x12\"b");
    assert_eq!(line(&e), ("afoob".into(), 5));
    let mut e = ed("foo-bar baz\nsecond");
    feed(&mut e, "w:x\x12\x17");
    assert_eq!(
        line(&e),
        ("xbar".into(), 4),
        "Ctrl+R Ctrl+W: the word under the cursor"
    );
    press(&mut e, KeyCode::Home);
    press(&mut e, KeyCode::Right);
    feed(&mut e, "\x12\x01");
    assert_eq!(
        line(&e),
        ("xfoo-barbar".into(), 8),
        "Ctrl+R Ctrl+A: the WORD"
    );
    feed(&mut e, "\x12\x0c");
    assert_eq!(line(&e).0, "xfoo-barfoo-bar bazbar");
    // Ctrl+R Ctrl+R and Ctrl+R Ctrl+O take a register like a plain Ctrl+R.
    feed(&mut e, "\x15\x12\x12\"\x12\x0f0");
    assert_eq!(line(&e).0, "bar");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_history_and_completion_at_the_cursor() {
    let mut e = ed("a");
    feed(&mut e, ":set nu\n:s/a/b/\n:set list\n:");
    // Up and Down keep to the entries starting with the typed text; Shift+Up, PageUp and Ctrl+P do not.
    feed(&mut e, "se");
    press(&mut e, KeyCode::Up);
    assert_eq!(line(&e), ("set list".into(), 8));
    press(&mut e, KeyCode::Up);
    assert_eq!(line(&e).0, "set nu");
    press(&mut e, KeyCode::Down);
    press(&mut e, KeyCode::Down);
    assert_eq!(
        line(&e),
        ("se".into(), 2),
        "past the newest entry: what was typed"
    );
    press_mod(&mut e, KeyCode::Up, KeyModifiers::SHIFT);
    assert_eq!(line(&e).0, "set list");
    press(&mut e, KeyCode::PageUp);
    assert_eq!(line(&e).0, "s/a/b/");
    feed(&mut e, "\x10");
    assert_eq!(line(&e).0, "set nu");
    feed(&mut e, "\x0e");
    assert_eq!(line(&e).0, "s/a/b/");
    press(&mut e, KeyCode::PageDown);
    press(&mut e, KeyCode::PageDown);
    assert_eq!(line(&e).0, "se");
    // Tab completes the word before the cursor and keeps what follows it; Ctrl+N and Ctrl+P cycle.
    feed(&mut e, "\x15sy :x");
    press(&mut e, KeyCode::Left);
    press(&mut e, KeyCode::Left);
    press(&mut e, KeyCode::Left);
    press(&mut e, KeyCode::Left);
    press(&mut e, KeyCode::Left);
    assert_eq!(line(&e), ("sy :x".into(), 0));
    press(&mut e, KeyCode::Right);
    press(&mut e, KeyCode::Right);
    press(&mut e, KeyCode::Tab);
    assert_eq!(line(&e), ("syntax :x".into(), 6));
    press(&mut e, KeyCode::Tab);
    assert_eq!(line(&e).0, "syntax :x", "a single candidate");
    feed(&mut e, "\x15s");
    press(&mut e, KeyCode::Tab);
    let first = line(&e).0;
    press(&mut e, KeyCode::Tab);
    assert_ne!(line(&e).0, first);
    feed(&mut e, "\x10");
    assert_eq!(line(&e).0, first, "Ctrl+P goes back through the candidates");
    feed(&mut e, "\x0e");
    assert_ne!(line(&e).0, first);
    press(&mut e, KeyCode::BackTab);
    assert_eq!(line(&e).0, first);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn search_line_edits_at_the_cursor_with_incsearch() {
    let mut e = ed("one\ntwo\nthree");
    feed(&mut e, "/tx");
    press(&mut e, KeyCode::Left);
    press(&mut e, KeyCode::Backspace);
    feed(&mut e, "h");
    assert_eq!(line(&e), ("hx".into(), 1));
    press(&mut e, KeyCode::Delete);
    assert_eq!(
        (line(&e).0.as_str(), e.win.line),
        ("h", 2),
        "incsearch previews after each edit"
    );
    press(&mut e, KeyCode::Home);
    feed(&mut e, "t");
    press(&mut e, KeyCode::Enter);
    assert_eq!((&e.mode, e.win.line), (&Mode::Normal, 2));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn frame_wraps_the_command_line_and_puts_the_cursor_on_it() {
    // The cursor follows the line cursor.
    let (rows, cursor, bar) = snapshot("a", ":abc", 20, 4);
    assert_eq!((rows[3].as_str(), cursor, bar), (":abc", (4, 3), false));
    let mut e = ed("a");
    feed(&mut e, ":abcd");
    press(&mut e, KeyCode::Left);
    press(&mut e, KeyCode::Left);
    let f = e.frame(20, 4);
    assert_eq!((screen(&f)[3].as_str(), f.cursor), (":abcd", (3, 3)));
    // A line wider than the screen takes the rows above the last one.
    let mut e = ed("a\nb\nc");
    feed(&mut e, ":0123456789abcdefghij");
    let f = e.frame(10, 5);
    assert_eq!(screen(&f)[2..], [":012345678", "9abcdefghi", "j"]);
    assert_eq!(f.cursor, (1, 4));
    // Exactly full row: the cursor starts the next one.
    let mut e = ed("a");
    feed(&mut e, ":012345678");
    let f = e.frame(10, 4);
    assert_eq!(
        (screen(&f)[2..].to_vec(), f.cursor),
        (vec![":012345678".to_string(), String::new()], (0, 3))
    );
    // And in the middle of the text.
    for _ in 0..9 {
        press(&mut e, KeyCode::Left);
    }
    assert_eq!(
        e.frame(10, 4).cursor,
        (1, 3),
        "the row of the line is back to one"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn buffers_without_a_file() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = std::env::temp_dir().join(format!("rim-noname-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let (a, b) = (dir.join("a.txt"), dir.join("b.rs"));
    let mut e = Editor::with_path(Document::new(""), None);
    assert_eq!((e.buf.name().as_str(), e.is_dirty()), ("[No Name]", false));
    // Nothing to write to, and `:r`/`:e!` have no file either.
    for cmd in [":w\n", ":r\n", ":wq\n"] {
        feed(&mut e, cmd);
        assert_eq!(e.msg(), "E32: No file name", "{cmd:?}");
    }
    feed(&mut e, "ix\x1b:e!\n");
    assert_eq!(e.msg(), "E32: No file name");
    assert!(e.is_dirty());
    assert!(feed(&mut e, ":q\n"), "a modified buffer stays");
    // `:w file` names the buffer and writes it, unless the file exists.
    fs::write(&b, "old").unwrap();
    feed(&mut e, &format!(":w {}\n", b.display()));
    // (Typed at the hit-enter prompt of the message before: that one stays above, `wait_return` with `:`.)
    assert_eq!(
        (e.msg(), e.buf.path.is_none()),
        (
            "E37: No write since last change\nE162: No write since last change for buffer \"[No Name]\"\nE13: File exists (add ! to override)",
            true
        )
    );
    feed(&mut e, &format!(":w {}\n", a.display()));
    assert_eq!(
        (
            e.buf.path.as_deref(),
            fs::read_to_string(&a).unwrap().as_str(),
            e.is_dirty()
        ),
        (Some(a.as_path()), "x\n", false)
    );
    // `:e file` from an empty unnamed buffer reuses it; from another one it adds a buffer.
    let mut e = Editor::with_path(Document::new(""), None);
    feed(&mut e, &format!(":e {}\n", b.display()));
    assert_eq!(
        (
            e.buf.id,
            e.buffers.len(),
            e.buf.opts.filetype.as_str(),
            text(&e).as_str()
        ),
        (1, 0, "rust", "old")
    );
    // `:enew` is another buffer without a file; `:ls` lists it.
    feed(&mut e, ":enew\n");
    assert_eq!(
        (e.buf.id, e.buf.name().as_str(), text(&e).as_str()),
        (2, "[No Name]", "")
    );
    feed(&mut e, ":ls\n");
    // `:ls` pads a line to column 40 with at least one space: the padding follows the length of the temporary path.
    let first = format!("  1 #h   \"{}\"", b.display());
    let pad = " ".repeat(40usize.saturating_sub(first.len()).max(1));
    assert_eq!(
        e.msg(),
        format!("{first}{pad}line 1\n  2 %a   \"[No Name]\"                    line 1")
    );
    // `:new` and `:vnew` split first.
    feed(&mut e, ":new\n");
    assert_eq!((e.window_ids().len(), e.buf.id), (2, 3));
    feed(&mut e, ":vnew\n");
    assert_eq!((e.window_ids().len(), e.buf.id), (3, 4));
    // buftype=nofile: never modified, not written, `:q` does not ask.
    let mut e = ed("a");
    feed(&mut e, ":set bt=nofile\nix\x1b:w\n");
    assert_eq!(
        (e.is_dirty(), e.msg()),
        (false, "E382: Cannot write, 'buftype' option is set")
    );
    feed(&mut e, ":set bt?\n");
    assert_eq!(e.msg(), "  buftype=nofile");
    feed(&mut e, ":set bt=foo\n");
    assert_eq!(
        e.msg(),
        "E474: Invalid value 'foo', expected one of: , acwrite, help, nofile, nowrite, quickfix, terminal, prompt: bt=foo"
    );
    assert!(!feed(&mut e, ":q\n"));
    // The window status shows `[No Name]`.
    let mut e = Editor::with_path(Document::new(""), None);
    feed(&mut e, ":set ls=2\n");
    assert!(screen(&e.frame(30, 4))[2].starts_with("[No Name]"));
    fs::remove_dir_all(dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn start_with_no_file_or_stdin() {
    let dir = std::env::temp_dir().join(format!("rim-start-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let f = dir.join("f.txt");
    fs::write(&f, "file").unwrap();
    let mut reads = 0;
    let mut stdin = || {
        reads += 1;
        Ok(format!("in{reads}\n"))
    };
    let start = |args: Vec<PathBuf>, stdin: &mut dyn FnMut() -> io::Result<String>| {
        let mut args = args.into_iter();
        let mut e = Editor::start(&mut args, &mut || stdin())?;
        e.open_rest(args, &mut || stdin())?;
        io::Result::Ok(e)
    };
    // No argument: an empty buffer without a file.
    let e = start(vec![], &mut stdin).unwrap();
    assert_eq!(
        (e.buf.name().as_str(), text(&e).as_str(), e.is_dirty()),
        ("[No Name]", "", false)
    );
    // `-`: the text of stdin, modified, without a file; `:w` has no name for it.
    let mut e = start(vec!["-".into()], &mut stdin).unwrap();
    assert_eq!(
        (e.buf.name().as_str(), text(&e).as_str(), e.is_dirty()),
        ("[No Name]", "in1\n", true)
    );
    feed(&mut e, ":w\n");
    assert_eq!(e.msg(), "E32: No file name");
    // Files and `-` in any order: the first is shown, the others are hidden buffers.
    let e = start(vec![f.clone(), "-".into(), f.clone()], &mut stdin).unwrap();
    assert_eq!(
        (e.buf.id, text(&e).as_str(), e.buffers.len()),
        (1, "file", 1),
        "the same file twice is one buffer"
    );
    assert_eq!(
        (
            e.buffers[0].name().as_str(),
            e.buffers[0].is_dirty(),
            e.buffers[0].doc.text().len()
        ),
        ("[No Name]", true, 4)
    );
    // A missing file is the error of `open`, as before.
    assert!(
        start(vec![dir.join("a").join("b")], &mut stdin).is_ok(),
        "a missing file is a new empty buffer"
    );
    let mut failing = || Err(io::Error::other("no stdin"));
    assert!(start(vec!["-".into()], &mut failing).is_err());
    fs::remove_dir_all(dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_window_opens_with_the_history_and_the_typed_line() {
    let mut e = ed("a\nb");
    e.set_size(20, 10);
    feed(&mut e, ":set cwh=3\n:foo\n:set nu\n:ab\x06");
    assert_eq!(
        (&e.mode, e.cmdwin.is_some(), e.window_ids().len()),
        (&Mode::Normal, true, 2)
    );
    assert_eq!(
        (
            text(&e).as_str(),
            e.win.line,
            e.buf.name().as_str(),
            e.buf.is_dirty()
        ),
        ("set cwh=3\nfoo\nset nu\nab", 3, "[Command Line]", false)
    );
    // The window sits at the bottom, `cmdwinheight` rows and its status row.
    let rows = screen(&e.frame(20, 10));
    assert_eq!(rows[4], "< 1,1            All");
    // 'statuscolumn' `%#NonText#:` takes the place of the numbers ('numberwidth' wide).
    assert_eq!(
        rows[5..9],
        [":foo", ":set nu", ":ab", "< 4,2            Bot"].map(String::from)
    );
    assert_eq!(e.frame(20, 10).cursor, (2, 7));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_window_is_at_the_bottom_whatever_the_layout_and_gives_it_back() {
    // `botright {cwh}new`: the window takes the whole width and 'cmdwinheight' rows, the windows above make room. Sizes as
    // `nvim --clean` 0.13 (70x24) has them at `CmdwinEnter`, then after `Ctrl+C` (none: as before; the sizes are not saved and
    // restored): (height, width, first row) of each window.
    type Dims = (usize, usize, usize);
    type Case<'a> = (&'a str, &'a [Dims], Option<&'a [Dims]>);
    let cases: [Case; 6] = [
        ("", &[(14, 70, 1), (7, 70, 16)], None),
        (
            ":split\n",
            &[(11, 70, 1), (2, 70, 13), (7, 70, 16)],
            Some(&[(10, 70, 1), (11, 70, 12)]),
        ),
        (
            ":vsplit\n:split\n",
            &[(11, 35, 1), (2, 35, 13), (14, 34, 1), (7, 70, 16)],
            None,
        ),
        (":vsplit\n", &[(14, 35, 1), (14, 34, 1), (7, 70, 16)], None),
        (
            ":split\n:split\n",
            &[(5, 70, 1), (5, 70, 7), (2, 70, 13), (7, 70, 16)],
            Some(&[(7, 70, 1), (6, 70, 9), (7, 70, 16)]),
        ),
        (
            ":split\n:split\n:split\n",
            &[
                (4, 70, 1),
                (3, 70, 6),
                (3, 70, 10),
                (1, 70, 14),
                (7, 70, 16),
            ],
            Some(&[(5, 70, 1), (5, 70, 7), (4, 70, 13), (5, 70, 18)]),
        ),
    ];
    let dims = |e: &mut Editor| {
        e.frame(70, 24);
        e.win_rects()
            .iter()
            .map(|(_, r)| (r.h - 1, r.w, r.y + 1))
            .collect::<Vec<_>>()
    };
    for (setup, want, after) in cases {
        let mut e = ed(&lines(100));
        e.set_size(70, 24);
        feed(&mut e, setup);
        let before = dims(&mut e);
        feed(&mut e, "q:");
        assert_eq!(dims(&mut e), want, "{setup:?}");
        feed(&mut e, "\x03\x1b");
        assert_eq!(
            (e.cmdwin.is_none(), dims(&mut e)),
            (true, after.map_or_else(|| before.clone(), <[Dims]>::to_vec)),
            "{setup:?} closed"
        );
        // The terminal gets smaller while it is open: every window is on the screen after it.
        feed(&mut e, "q:");
        e.frame(70, 14);
        feed(&mut e, "\x03");
        e.frame(70, 14);
        // A single window has no status row of its own: it covers the row of the command line too.
        let end = if e.window_ids().len() == 1 { 14 } else { 13 };
        assert!(
            e.win_rects().iter().all(|(_, r)| r.y + r.h <= end),
            "{setup:?} resized {:?}",
            e.win_rects()
        );
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn incsearch_and_inccommand_screens_as_neovim() {
    // Recorded from Neovim (24x8, `nonumber noruler noshowcmd laststatus=1`), each group of keys fed by a timer so that the previews
    // are drawn: `S` the rows of the screen while the line is typed (`{}` `Search`, `{!}` `IncSearch`, `{=}` `Substitute`, `[]` the
    // status lines), `P` what is left once it is done: `undotree().seq_last`, `@/`, the cursor, `winnr('$')`, the lines of
    // `[Preview]`, `v:errmsg`, the length of the change list (not the jump list: how many keys of a group Neovim previews, each
    // leaving its `setpcmark()`, depends on the timing), 'inccommand' and the text.
    let cases: &[(&[&str], &[&str])] = &[
        (
            &["/foo", "R", "\x1b", "P"],
            &[
                "S ['{foo} 1', 'bar', '{!foo} 2', '{foo} 3', 'x{foo}', '{foo} 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 0, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["/foo", "R", "\x07", "R", "\x1b", "P"],
            &[
                "S ['{foo} 1', 'bar', '{!foo} 2', '{foo} 3', 'x{foo}', '{foo} 6', '[~]']",
                "S ['{foo} 1', 'bar', '{foo} 2', '{!foo} 3', 'x{foo}', '{foo} 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 0, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set nohls\n", "/foo", "R", "\x1b", "P"],
            &[
                "S ['foo 1', 'bar', '{!foo} 2', 'foo 3', 'xfoo', 'foo 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 0, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":3,4g/foo", "R", "\x1b", "P"],
            &[
                "S ['foo 1', 'bar', '{!foo} 2', '{foo} 3', 'xfoo', 'foo 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 0, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set nohls\n", ":3,4g/foo", "R", "\x1b", "P"],
            &[
                "S ['foo 1', 'bar', '{!foo} 2', 'foo 3', 'xfoo', 'foo 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 0, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["3/foo", "R", "\n", "P"],
            &[
                "S ['{foo} 1', 'bar', '{foo} 2', '{foo} 3', 'x{!foo}', '{foo} 6', '[~]']",
                "P [0, 'foo', 5, 2, 1, [], '', 0, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":s/foo", "R", "\x1b", "P"],
            &[
                "S ['{=foo} 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 0, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":%s/o/0", "R", "\x1b", "P"],
            &[
                "S ['f{=0}o 1', 'bar', 'f{=0}o 2', 'f{=0}o 3', 'xf{=0}o', 'f{=0}o 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 1, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":%s/o/0/g", "R", "\x1b", "P"],
            &[
                "S ['f{=00} 1', 'bar', 'f{=00} 2', 'f{=00} 3', 'xf{=00}', 'f{=00} 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 1, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":%s/o/0/g", "R", "\n", "P"],
            &[
                "S ['f{=00} 1', 'bar', 'f{=00} 2', 'f{=00} 3', 'xf{=00}', 'f{=00} 6', '[~]']",
                "P [1, 'o', 6, 1, 1, [], '', 1, 'nosplit', ['f00 1', 'bar', 'f00 2', 'f00 3', 'xf00', 'f00 6']]",
            ],
        ),
        (
            &[":%s/o/0/gn", "R", "\x1b", "P"],
            &[
                "S ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 0, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":3,4s/foo/X", "R", "\x1b", "P"],
            &[
                "S ['foo 1', 'bar', '{=X} 2', '{=X} 3', 'xfoo', 'foo 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 1, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":4,3s/foo/X", "R", "\x1b", "P"],
            &[
                "S ['foo 1', 'bar', '{=X} 2', '{=X} 3', 'xfoo', 'foo 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 1, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":%s/zz", "R", "\x1b", "P"],
            &[
                "S ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6', '[~]']",
                "P [0, '', 1, 1, 1, [], 'E486: Pattern not found: zz', 0, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":%s/zz/y", "R", "\x1b", "P"],
            &[
                "S ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6', '[~]']",
                "P [0, '', 1, 1, 1, [], 'E486: Pattern not found: zz', 0, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":%s/o\\n/Y", "R", "\x1b", "P"],
            &[
                "S ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfo{=Y}foo 6', '[~]', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 1, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":%s/2/\\r/", "R", "\x1b", "P"],
            &[
                "S ['foo 1', 'bar', 'foo', '', 'foo 3', 'xfoo', 'foo 6']",
                "P [0, '', 1, 1, 1, [], '', 1, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set icm=\n", ":3,4s/foo", "R", "\x1b", "P"],
            &[
                "S ['foo 1', 'bar', '{!foo} 2', '{foo} 3', 'xfoo', 'foo 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 0, '', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set icm=split\n", ":%s/o/0", "R", "\x1b", "P"],
            &[
                "S ['f{=0}o 1', '[t.txt [+]]', '|1| f{=0}o 1', '|3| f{=0}o 2', '|4| f{=0}o 3', '|5| xf{=0}o', '[[Preview]]']",
                "P [0, '', 1, 1, 1, ['|1| f0o 1', '|3| f0o 2', '|4| f0o 3', '|5| xf0o', '|6| f0o 6'], '', 1, 'split', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set icm=split\n", ":s/o/0", "R", "\x1b", "P"],
            &[
                "S ['f{=0}o 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6', '[~]']",
                "P [0, '', 1, 1, 1, [''], '', 1, 'split', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set icm=split\n", ":%s/zz", "R", "\x1b", "P"],
            &[
                "S ['foo 1', '[t.txt]', '', '[~]', '[~]', '[~]', '[[Preview]]']",
                "P [0, '', 1, 1, 1, [''], 'E486: Pattern not found: zz', 0, 'split', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set icm=split\n", ":%s/oo\\n/Y", "R", "\x1b", "P"],
            &[
                "S ['xf{=Y}foo 6', '[t.txt [+]]', '|5| xf{=Y}foo 6', '[~]', '[~]', '[~]', '[[Preview]]']",
                "P [0, '', 1, 1, 1, ['|5| xfYfoo 6'], '', 1, 'split', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set icm=split\n", ":%s/o/0/n", "R", "\x1b", "P"],
            &[
                "S ['foo 1', '[t.txt]', '', '[~]', '[~]', '[~]', '[[Preview]]']",
                "P [0, '', 1, 1, 1, [''], '', 0, 'split', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set icm=split\n", ":%s/o/0", "R", "\n", "P"],
            &[
                "S ['f{=0}o 1', '[t.txt [+]]', '|1| f{=0}o 1', '|3| f{=0}o 2', '|4| f{=0}o 3', '|5| xf{=0}o', '[[Preview]]']",
                "P [1, 'o', 6, 1, 1, ['|1| f0o 1', '|3| f0o 2', '|4| f0o 3', '|5| xf0o', '|6| f0o 6'], '', 1, 'split', ['f0o 1', 'bar', 'f0o 2', 'f0o 3', 'xf0o', 'f0o 6']]",
            ],
        ),
        (
            &[":set icm=split\n", "4G:%s/foo", "R", "\x1b", "P"],
            &[
                "S ['{=foo} 3', '[t.txt]', '|1| {=foo} 1', '|3| {=foo} 2', '|4| {=foo} 3', '|5| x{=foo}', '[[Preview]]']",
                "P [0, '', 4, 1, 1, ['|1| foo 1', '|3| foo 2', '|4| foo 3', '|5| xfoo', '|6| foo 6'], '', 0, 'split', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["5G", ":%s/foo/F", "R", "\x1b", "P"],
            &[
                "S ['{=F} 1', 'bar', '{=F} 2', '{=F} 3', 'x{=F}', '{=F} 6', '[~]']",
                "P [0, '', 5, 1, 1, [], '', 1, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":%s/o/0/c", "R", "\x1b", "P"],
            &[
                "S ['f{=0}o 1', 'bar', 'f{=0}o 2', 'f{=0}o 3', 'xf{=0}o', 'f{=0}o 6', '[~]']",
                "P [0, '', 1, 1, 1, [], '', 1, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":s/foo/X/\n", ":%s//Y", "R", "\x1b", ":&&\n", "P"],
            &[
                "S ['X 1', 'bar', '{=Y} 2', '{=Y} 3', 'x{=Y}', '{=Y} 6', '[~]']",
                "P [1, 'foo', 1, 1, 1, [], 'E486: Pattern not found: foo', 2, 'nosplit', ['X 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set icm=split cwh=2\n", ":%s/o/\\r/", "R", "\x1b", "P"],
            &[
                "S ['f', 'o 1', 'bar', '[t.txt [+]]', '|1| f', '|2|{= }o 1', '[[Preview]]']",
                "P [0, '', 1, 1, 1, ['|1| f', '|2| o 1', '|4| f', '|5| o 2', '|6| f', '|7| o 3'], '', 1, 'split', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[
                ":set icm=split cwh=2\n",
                ":%s/o/\\=nr2char(13)/",
                "R",
                "\x1b",
                "P",
            ],
            &[
                "S ['f', 'o 1', 'bar', '[t.txt [+]]', '|1| f', '|2|{= }o 1', '[[Preview]]']",
                "P [0, '', 1, 1, 1, ['|1| f', '|2| o 1', '|4| f', '|5| o 2', '|6| f', '|7| o 3'], '', 1, 'split', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set icm=split cwh=1\n", ":%s/\\d\\n", "R", "\x1b", "P"],
            &[
                "S ['foo {=1}', 'bar', 'foo {=2}', 'foo {=3}', '[t.txt]', '|1| foo {=1}', '[[Preview]]']",
                "P [0, '', 1, 1, 1, ['|1| foo 1', '|2| bar', '|3| foo 2', '|4| foo 3', '|5| xfoo', '|6| foo 6', '|7| '], '', 0, 'split', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set icm=split cwh=1\n", ":%s/\\d\\n/X/", "R", "\x1b", "P"],
            &[
                "S ['foo {=X}bar', 'foo {=X}foo {=X}xfoo', 'foo {=X}', '[~]', '[t.txt [+]]', '|1| foo {=X}bar', '[[Preview]]']",
                "P [0, '', 1, 1, 1, ['|1| foo Xbar', '|2| foo Xfoo Xxfoo', '|3| foo X'], '', 1, 'split', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set icm=split cwh=1\n", ":%s/o/\\r/g", "R", "\x1b", "P"],
            &[
                "S ['f', '', ' 1', 'bar', '[t.txt [+]]', '|1| f', '[[Preview]]']",
                "P [0, '', 1, 1, 1, ['|1| f', '|2| ', '|3|  1', '|5| f', '|6| ', '|7|  2'], '', 1, 'split', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &[":set nomodifiable\n", ":%s/o/0", "R", "\x1b", "P"],
            &[
                "S ['f{!o}{o} 1', 'bar', 'f{oo} 2', 'f{oo} 3', 'xf{oo}', 'f{oo} 6', '[~]']",
                "P [0, '', 1, 1, 1, [], 'E21: Cannot make changes, ''modifiable'' is off', 0, 'nosplit', ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
    ];
    // Neovim reads the state from a timer callback, not from typed keys: at 24 columns the report of `:%s` and E486 wrap and leave
    // a hit-enter prompt up, and the timer still reads it there (recorded through `tools/nvim_ui.py` at 24x8: `mode(1)` is `r`,
    // the screen ends with `Press ENTER or type command to continue`). So the readout is evaluated, not typed.
    let state = "string([undotree().seq_last, @/, line('.'), col('.'), winnr('$'), get(map(filter(range(1, bufnr('$')), 'bufname(v:val) ==# \"[Preview]\"'), 'getbufline(v:val, 1, \"$\")'), 0, []), v:errmsg, len(getchangelist()[0]), &icm, getline(1, '$')])";
    let quote = |s: &str| format!("'{}'", s.replace('\'', "''"));
    // A status line is a whole row in `[]` in Neovim's, its own spans in rim's; `[~]` is the `EndOfBuffer` row of both.
    let status = regex::Regex::new(r"'\[(\[?[^~].*?)\]'").unwrap();
    let mut failed = Vec::new();
    for (steps, want) in cases {
        // The buffer of Neovim is the file `t.txt`, read with `:edit` (no undo step, empty change list).
        let mut e = Editor::new(
            Document::new("foo 1\nbar\nfoo 2\nfoo 3\nxfoo\nfoo 6"),
            PathBuf::from("t.txt"),
        );
        e.hl_groups = super::highlight::Highlights::test_palette(false);
        feed(&mut e, ":set nonu nornu noru nosc ls=1\n");
        // Neovim has drawn the screen before the keys come.
        e.frame(24, 8);
        let mut got = Vec::new();
        for step in *steps {
            match *step {
                "R" => {
                    let rows: Vec<String> = screen(&e.frame(24, 8))
                        .into_iter()
                        .take(7)
                        .map(|r| {
                            // The blanks a status line ends with, inside its brackets.
                            let t = r.trim_end();
                            if t == "~" {
                                return quote("[~]");
                            }
                            let t = match t.strip_suffix([']', '}']) {
                                Some(head) => format!("{}{}", head.trim_end(), &t[t.len() - 1..]),
                                None => t.to_string(),
                            };
                            quote(&t)
                        })
                        .collect();
                    got.push(format!("S [{}]", rows.join(", ")));
                }
                "P" => {
                    let got_state = e.eval_to_string(state).expect("the readout evaluates");
                    got.push(format!("P {got_state}"));
                }
                // One timer of Neovim: the keys are in the typeahead together, the preview is of the last.
                k => {
                    e.feed_keys(&parse::text_keys(k), true, false);
                }
            }
        }
        let want: Vec<String> = want
            .iter()
            .map(|w| status.replace_all(w, "'$1'").into_owned())
            .collect();
        if got != want {
            failed.push(format!("{steps:?}\n  want {want:?}\n  got  {got:?}"));
        }
    }
    assert!(
        failed.is_empty(),
        "{} of {} cases differ:\n{}",
        failed.len(),
        cases.len(),
        failed.join("\n")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn incsearch_previews_search_and_command_lines_as_neovim() {
    // Recorded from Neovim: each group of keys fed by a timer (no typeahead, so the preview is made), `R` the command line and the
    // cursor then, `P` the cursor and the text once the line is done. A `:s` line shows the preview of 'inccommand' instead (none here),
    // `:g`, `:sort`, `:vimgrep` search from the cursor, `3/` goes three matches, `Ctrl+G`/`Ctrl+T` move the match (from the cursor when no
    // preview was made), Esc after a preview goes back, the command runs from `search_start`.
    let cases: &[(&[&str], &[&str])] = &[
        (
            &["K:s/foo", "R", "K\x1b", "P"],
            &[
                "['s/foo', 1, 1]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:3,4s/foo", "R", "K\x07", "R", "K\x07", "R", "K/X\n", "P"],
            &[
                "['3,4s/foo', 1, 1]",
                "['3,4s/foo', 1, 4]",
                "['3,4s/foo', 3, 4]",
                "['done', 4, 1, ['foo 1', 'bar', 'X 2', 'X 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:g/foo", "R", "K\x07", "R", "K\x1b", "P"],
            &[
                "['g/foo', 3, 4]",
                "['g/foo', 4, 4]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:g/foo", "R", "K\x07", "R", "K/s/o/0/\n", "P"],
            &[
                "['g/foo', 3, 4]",
                "['g/foo', 4, 4]",
                "['done', 6, 1, ['f0o 1', 'bar', 'f0o 2', 'f0o 3', 'xf0o', 'f0o 6']]",
            ],
        ),
        (
            &["K3/foo", "R", "K\x07", "R", "K\n", "P"],
            &[
                "['foo', 5, 5]",
                "['foo', 3, 4]",
                "['done', 5, 2, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:%s/zzz", "R", "K\x1b", "P"],
            &[
                "['%s/zzz', 1, 1]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:sort /foo", "R", "K\x1b", "P"],
            &[
                "['sort /foo', 3, 4]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:5,6s/foo", "R", "K\x14", "R", "K\x1b", "P"],
            &[
                "['5,6s/foo', 1, 1]",
                "['5,6s/foo', 6, 4]",
                "['done', 6, 4, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K/foo", "R", "K\x1b", "K:s//", "R", "K\x1b", "P"],
            &[
                "['foo', 3, 4]",
                "['s//', 1, 1]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K/foo/e", "R", "K\n", "P"],
            &[
                "['foo/e', 1, 4]",
                "['done', 1, 3, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:s/foo/bar", "R", "K\x1b", "P"],
            &[
                "['s/foo/bar', 1, 1]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:2s/foo", "R", "K\x1b", "P"],
            &[
                "['2s/foo', 1, 1]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:vimgrep foo", "R", "K\x1b", "P"],
            &[
                "['vimgrep foo', 3, 4]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:g!/foo", "R", "K\x1b", "P"],
            &[
                "['g!/foo', 3, 4]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:s/foo\\|", "R", "K\x1b", "P"],
            &[
                "['s/foo\\|', 1, 1]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K?foo", "R", "K\x07", "R", "K\n", "P"],
            &[
                "['foo', 6, 4]",
                "['foo', 1, 4]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:5s/foo", "R", "K\x07", "R", "K\x1b", "P"],
            &[
                "['5s/foo', 1, 1]",
                "['5s/foo', 1, 4]",
                "['done', 1, 4, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:5,6s/oo", "R", "K\x07", "R", "K\x1b", "P"],
            &[
                "['5,6s/oo', 1, 1]",
                "['5,6s/oo', 1, 4]",
                "['done', 1, 4, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:%s/oo", "R", "K\x07", "R", "K\x1b", "P"],
            &[
                "['%s/oo', 1, 1]",
                "['%s/oo', 1, 4]",
                "['done', 1, 4, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:2,3s/oo", "R", "K\x1b", "P"],
            &[
                "['2,3s/oo', 1, 1]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K:g/oo", "R", "K\x1b", "P"],
            &[
                "['g/oo', 1, 4]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
        (
            &["K/oo", "R", "K\x1b", "P"],
            &[
                "['oo', 1, 4]",
                "['done', 1, 1, ['foo 1', 'bar', 'foo 2', 'foo 3', 'xfoo', 'foo 6']]",
            ],
        ),
    ];
    for (steps, want) in cases {
        let mut e = ed("foo 1\nbar\nfoo 2\nfoo 3\nxfoo\nfoo 6\n");
        let mut got = Vec::new();
        for step in *steps {
            match *step {
                "R" => {
                    let (Mode::Command(t) | Mode::Search(t)) = &e.mode else {
                        panic!("{steps:?}: not on a line")
                    };
                    got.push(format!("['{t}', {}, {}]", e.win.line + 1, e.win.col + 1));
                }
                "P" => {
                    let lines: Vec<String> = text(&e).lines().map(|l| format!("'{l}'")).collect();
                    got.push(format!(
                        "['done', {}, {}, [{}]]",
                        e.win.line + 1,
                        e.win.col + 1,
                        lines.join(", ")
                    ));
                }
                k => {
                    feed(&mut e, &k[1..]);
                }
            }
        }
        assert_eq!(got, *want, "{steps:?}");
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn incsearch_past_its_time_limit_previews_nothing_and_enter_still_finds_the_match() {
    // `sa_tm` of `may_do_incsearch_highlighting`: a search that ran out of time is "not found"; Enter searches without a limit.
    let text = format!("{}zzz\n", "-\n".repeat(300_000));
    let mut e = ed(&text);
    e.incsearch_limit = std::time::Duration::ZERO;
    feed(&mut e, "/zzz");
    assert_eq!((e.win.line, e.inc_search.is_some()), (0, true));
    feed(&mut e, "\n");
    assert_eq!(e.win.line, 300_000);
    let mut e = ed(&text);
    feed(&mut e, "/zzz");
    assert_eq!(
        e.win.line, 300_000,
        "within the default limit the preview finds it"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn incsearch_of_a_pattern_typed_in_a_row_is_made_for_the_last_key() {
    // `may_do_incsearch_highlighting`: while a key waits the preview is left for the last one, and a frame makes it when none waits.
    let text: String = (0..2000).map(|i| format!("line {i}\n")).collect();
    let view = |e: &Editor| {
        (
            e.win.line,
            e.win.col,
            e.inc_search.as_ref().map(|s| s.pat.clone()),
            e.win.top,
        )
    };
    let mut each = ed(&text);
    feed(&mut each, "/line 19");
    let want = view(&each);
    assert_eq!(want.0, 19);
    // All the keys but the last wait for another: nothing was searched, the cursor is where `/` began.
    let mut e = ed(&text);
    e.set_input_waiting(true);
    feed(&mut e, "/line 19");
    assert_eq!(
        (e.win.line, e.inc_search.is_none(), e.incsearch_postponed),
        (0, true, true)
    );
    e.set_input_waiting(false);
    feed(&mut e, "5");
    assert_eq!((e.win.line, e.incsearch_postponed), (195, false));
    // Keys that stop with the search left: a frame makes it.
    let mut e = ed(&text);
    e.set_input_waiting(true);
    feed(&mut e, "/line 19");
    e.set_input_waiting(false);
    e.frame(70, 24);
    assert_eq!(view(&e), want);
    // Esc while keys wait goes back at once, with no preview left.
    let mut e = ed(&text);
    e.set_input_waiting(true);
    feed(&mut e, "/line 19\x1b");
    assert_eq!(
        (e.win.line, e.inc_search.is_none(), &e.mode),
        (0, true, &Mode::Normal)
    );
    // The typeahead is input waiting too: a whole string fed as one gives the same view as the keys one by one.
    let mut e = ed(&text);
    e.feed_keys(&parse::text_keys("/line 19"), true, false);
    assert_eq!(view(&e), want);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_window_runs_the_edited_line_and_keeps_the_history() {
    let mut e = ed("aaa");
    feed(&mut e, ":s/a/b/\n:\x06");
    assert_eq!((text(&e).as_str(), e.win.line), ("s/a/b/\n", 1));
    // Enter in Normal mode runs the line under the cursor: here the history entry, with an edit.
    feed(&mut e, "kAg\x1b\n");
    assert_eq!(
        (
            e.cmdwin.is_none(),
            e.buffers.len(),
            text(&e).as_str(),
            e.window_ids().len()
        ),
        (true, 0, "bbb", 1)
    );
    assert_eq!(
        hist(&e, 0),
        ["s/a/b/", "s/a/b/g"],
        "the edit did not change the entry"
    );
    // Insert mode too, on the typed line.
    feed(&mut e, ":\x06iset nu\n");
    assert_eq!(
        (
            e.cmdwin.is_none(),
            e.mode == Mode::Normal,
            e.win.opts.number
        ),
        (true, true, true)
    );
    feed(&mut e, ":\x06iset nonu\n");
    assert!(!e.win.opts.number);
    assert_eq!(hist(&e, 0).last().map(String::as_str), Some("set nonu"));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_window_leaves_with_ctrl_c_quit_and_ctrl_w_c() {
    let mut e = ed("a");
    feed(&mut e, ":abc\x06\x03");
    assert_eq!(
        (line(&e), e.cmdwin.is_none(), e.window_ids().len()),
        (("abc".into(), 3), true, 1)
    );
    feed(&mut e, "\x1b");
    // Insert mode too, and the line edited in the window comes back.
    feed(&mut e, ":ab\x06A!\x03");
    assert_eq!(line(&e).0, "ab!");
    feed(&mut e, "\x1b:x\x06:q\n");
    assert_eq!(
        (
            e.cmdwin.is_none(),
            e.buffers.len(),
            e.window_ids().len(),
            &e.mode
        ),
        (true, 0, 1, &Mode::Normal)
    );
    feed(&mut e, ":x\x06\x17c");
    assert_eq!((e.cmdwin.is_none(), e.buffers.len()), (true, 0));
    feed(&mut e, ":x\x06:clo\n");
    assert!(e.cmdwin.is_none());
    // `:q` out of it quits as usual.
    assert!(!feed(&mut e, ":q\n"));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_window_is_a_plain_window_but_opens_once() {
    let mut e = ed("a");
    feed(&mut e, "q:");
    assert!(e.cmdwin.is_some());
    // 0.13: no `E11`; only a second window in the same tab page is refused (`E1292`, `Ctrl+F` beeps).
    feed(&mut e, "q:");
    assert_eq!((e.msg(), e.window_ids().len()), (super::cmdwin::E1292, 2));
    feed(&mut e, ":\x06\x1b");
    assert_eq!(
        (e.cmdwin.is_some(), e.window_ids().len(), &e.mode),
        (true, 2, &Mode::Normal)
    );
    feed(&mut e, "\x17w");
    assert_eq!(
        (
            e.cmdwin.is_some(),
            e.buf.id == e.cmdwin.as_ref().unwrap().buf
        ),
        (true, false),
        "another window can be entered"
    );
    feed(&mut e, "\x17w");
    // Other commands work on the history buffer, which never counts as modified.
    feed(&mut e, "ifoo\x1b:s/foo/bar/\n");
    assert_eq!((text(&e).as_str(), e.is_dirty()), ("bar", false));
    feed(&mut e, ":w\n");
    assert_eq!(e.msg(), "E382: Cannot write, 'buftype' option is set");
    feed(&mut e, ":ls\n");
    assert_eq!(
        e.msg(),
        "  1 #a   \"/nonexistent/rim-test\"        line 1\n  2 %a   \"[Command Line]\"               line 1",
        "the history buffer is listed"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_window_has_buffer_local_autocommands() {
    // Recorded from `nvim --clean` 0.13: the `WinClosed` and `BufWinLeave` callbacks of `cmdwin.lua` are listed after the ones
    // defined before them, and go with the window.
    let mut e = ed("");
    script(
        &mut e,
        &[
            "let g:o = []",
            "au WinClosed * echo 1",
            "au CmdwinEnter * let g:o += split(execute('au WinClosed'), \"\\n\", 1) + split(execute('au BufWinLeave'), \"\\n\", 1)",
        ],
    );
    feed(&mut e, "q:");
    let b = e.buf.id;
    assert_eq!(
        script(&mut e, &["echo g:o"]),
        format!(
            "['', '--- Autocommands ---', 'WinClosed', '    *         echo 1', '    <buffer={b}>', '              <Lua 197: vim/_core/cmdwin:119>', \
             '', '--- Autocommands ---', 'BufWinLeave', '    <buffer={b}>', '              <Lua 198: vim/_core/cmdwin:138>']"
        )
    );
    feed(&mut e, ":q\n");
    assert_eq!(
        (
            e.cmdwin.is_none(),
            script(&mut e, &["echo execute('au BufWinLeave')"]).as_str()
        ),
        (true, "\n--- Autocommands ---")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_window_from_visual_mode_and_with_a_count() {
    // Recorded from Neovim 0.13: Visual `q:` starts the line with `'<,'>`, cursor on `>`; Visual mode ends; `q/` has no range.
    let mut e = ed("a\nb\nc");
    feed(&mut e, "Vjq:");
    assert_eq!(
        (&e.mode, text(&e).as_str(), e.win.col, e.window_ids().len()),
        (&Mode::Normal, "'<,'>", 4, 2)
    );
    feed(&mut e, "\n");
    assert_eq!(
        (
            e.window_ids().len(),
            e.history
                .list(super::cmdhist::HIST_CMD)
                .last()
                .map(|h| h.text.to_string())
        ),
        (1, Some("'<,'>".into()))
    );
    feed(&mut e, "vq/");
    assert_eq!(
        (&e.mode, text(&e).as_str(), e.win.col, e.window_ids().len()),
        (&Mode::Normal, "", 0, 2)
    );
    feed(&mut e, ":q\n");
    // `[count]q:` is `:exmode`: the `[Ex mode]` window in Insert mode (recorded from Neovim 0.13).
    e.msgs.clear();
    feed(&mut e, "3q:");
    let name = e.buf.name();
    assert_eq!(
        (
            e.window_ids().len(),
            &e.mode,
            text(&e).as_str(),
            name.as_str()
        ),
        (2, &Mode::Insert, "'<,'>\nq\n", "[Ex mode]")
    );
    assert_eq!(
        script(&mut e, &["echo execute('messages')"]).trim_start(),
        "Entering Ex mode.  Type \"visual\" to go to Normal mode."
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn dash_e_starts_ex_mode_on_the_last_line() {
    // `main()` with `-e`: the cursor on the last line, then `:exmode` before the main loop; `1` prints the first line.
    let mut e = ed("a\nb\nc");
    e.exmode_start_cursor();
    e.run_cmdline("exmode");
    assert_eq!(
        (e.buf.name(), e.window_ids().len()),
        ("[Ex mode]".to_string(), 2)
    );
    // The `i` of `M.open` waits in the typeahead: Insert mode starts with the first key.
    feed(&mut e, "\n");
    assert_eq!(e.mode, Mode::Insert);
    assert_eq!(text(&e), "\n\" E501: At end-of-file\n");
    feed(&mut e, "1\nvisual\n");
    assert_eq!(
        (e.window_ids().len(), e.win.line, &e.mode),
        (1, 0, &Mode::Normal)
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn nvim_parse_cmd_as_ex_mode_reads_it() {
    // Checked against `nvim_parse_cmd()` of Neovim 0.13: `cmd`, `#args > 0`, or the error.
    let mut e = ed("a\nb\nc");
    let cases: &[(&str, Option<(&str, bool)>)] = &[
        ("2", Some(("", false))),
        ("  ", Some(("", false))),
        ("", None),
        ("\"x", None),
        ("silent", Some(("", false))),
        ("silent vi foo", Some(("visual", true))),
        ("vi", Some(("visual", false))),
        ("vi | echo 1", Some(("visual", false))),
        ("1,2vi", None),
        ("q!", Some(("quit", false))),
        ("echo! 1", None),
        ("nosuch", None),
        ("2\"c", None),
        ("/b/d", Some(("delete", false))),
        ("dl", Some(("delete", false))),
        ("a", Some(("append", false))),
    ];
    for (line, want) in cases {
        assert_eq!(
            e.nvim_parse_cmd(line),
            want.map(|(c, a)| (c.to_string(), a)),
            "{line:?}"
        );
    }
    assert_eq!((e.win.line, e.last_search.is_none()), (0, true));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn command_line_window_for_searches() {
    let mut e = ed("one\ntwo\nthree\ntwo");
    feed(&mut e, "/two\n/three\ngg");
    feed(&mut e, "q/");
    assert_eq!(
        (
            text(&e).as_str(),
            e.win.line,
            e.cmdwin.as_ref().map(|c| c.kind)
        ),
        ("two\nthree\n", 2, Some('/'))
    );
    // The line under the cursor is searched for from where the search started.
    feed(&mut e, "k\n");
    assert_eq!(
        (
            e.cmdwin.is_none(),
            e.win.line,
            hist(&e, 1).last().map(String::as_str)
        ),
        (true, 2, Some("three"))
    );
    feed(&mut e, "gg?x\x06");
    assert_eq!(e.cmdwin.as_ref().map(|c| c.kind), Some('?'));
    assert_eq!((text(&e).as_str(), e.win.line), ("two\nthree\nx", 2));
    feed(&mut e, "\x03");
    assert_eq!((line(&e), e.search_back), (("x".into(), 1), true));
    feed(&mut e, "\x1bG");
    // `q?` searches backward.
    // (The `x` given up with Esc is in the history as well: `getcmdline_int` puts the line there before it looks at `gotesc`.)
    feed(&mut e, "q?kk\n");
    assert_eq!(
        (e.win.line, e.msg()),
        (2, "?three                                       [1/1]")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn windows_resize_with_keys_and_commands() {
    let mut e = ed(&lines(30));
    // The default `winwidth` of 20 would widen windows on a screen this narrow.
    e.buf.opts.winwidth = 1;
    let sizes = |e: &mut Editor, w: usize| {
        e.frame(w, 21);
        e.frame_rects()
            .iter()
            .map(|(_, r)| (r.w, r.h))
            .collect::<Vec<_>>()
    };
    feed(&mut e, ":sp\n");
    assert_eq!(sizes(&mut e, 30), [(30, 10), (30, 10)]);
    feed(&mut e, "\x17+");
    assert_eq!(sizes(&mut e, 30), [(30, 11), (30, 9)]);
    feed(&mut e, "3\x17-");
    assert_eq!(sizes(&mut e, 30), [(30, 8), (30, 12)]);
    // A height leaves out the status row.
    feed(&mut e, ":resize 5\n");
    assert_eq!(sizes(&mut e, 30), [(30, 6), (30, 14)]);
    feed(&mut e, ":res +2\n");
    assert_eq!(sizes(&mut e, 30), [(30, 8), (30, 12)]);
    feed(&mut e, ":res -1\n");
    assert_eq!(sizes(&mut e, 30), [(30, 7), (30, 13)]);
    feed(&mut e, "\x17_");
    assert_eq!(sizes(&mut e, 30), [(30, 18), (30, 2)]);
    feed(&mut e, "\x17=");
    assert_eq!(sizes(&mut e, 30), [(30, 10), (30, 10)]);
    feed(&mut e, "7\x17_");
    assert_eq!(sizes(&mut e, 30), [(30, 8), (30, 12)]);
    // `atol`: no digits is 0, the fewest rows there can be ('winminheight' and the status row).
    feed(&mut e, ":res x\n");
    assert_eq!(e.msg(), "");
    assert_eq!(sizes(&mut e, 30), [(30, 2), (30, 18)]);
    // A split or a close evens the sizes out again.
    feed(&mut e, ":sp\n");
    assert_eq!(
        sizes(&mut e, 30).iter().map(|s| s.1).collect::<Vec<_>>(),
        [7, 7, 6]
    );
    feed(&mut e, "\x17c");
    assert_eq!(sizes(&mut e, 30), [(30, 10), (30, 10)]);
    // Widths: `:vsplit` in the top window, then `Ctrl+W >`, `<`, `|` and `:vertical resize`.
    feed(&mut e, ":vs\n");
    assert_eq!(sizes(&mut e, 31)[..2], [(15, 10), (15, 10)]);
    feed(&mut e, "4\x17>");
    assert_eq!(sizes(&mut e, 31)[..2], [(19, 10), (11, 10)]);
    feed(&mut e, "2\x17<");
    assert_eq!(sizes(&mut e, 31)[..2], [(17, 10), (13, 10)]);
    feed(&mut e, ":vert res 6\n");
    assert_eq!(sizes(&mut e, 31)[..2], [(6, 10), (24, 10)]);
    feed(&mut e, "\x17|");
    assert_eq!(sizes(&mut e, 31)[..2], [(29, 10), (1, 10)]);
    feed(&mut e, ":vertical new\n");
    assert_eq!(e.window_ids().len(), 4);
    // A resize that cannot happen does nothing.
    let mut one = ed("a");
    feed(&mut one, "\x17+:res 3\n:vert res 3\n");
    assert_eq!(sizes(&mut one, 30), [(30, 20)]);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn winfixheight_winfixwidth_and_cmdwinheight_resize_open_windows() {
    let mut e = ed(&lines(30));
    e.set_size(30, 21);
    let heights = |e: &mut Editor| {
        e.frame(30, 21);
        e.win_rects().iter().map(|(_, r)| r.h).collect::<Vec<_>>()
    };
    feed(&mut e, ":sp\n:set wfh?\n");
    assert_eq!(e.msg(), "nowinfixheight");
    heights(&mut e);
    feed(&mut e, ":set wfh\n:set winfixheight?\n");
    assert_eq!(e.msg(), "  winfixheight");
    // The fixed window keeps its 10 rows when another one is split off.
    feed(&mut e, ":sp\n");
    assert_eq!(heights(&mut e), [5, 10, 5]);
    feed(&mut e, "\x17j:set nowfh\n:set wfh?\n");
    assert_eq!(e.msg(), "nowinfixheight");
    feed(&mut e, ":set invwfh\n:set wfh!\n:set wfh?\n");
    assert_eq!(e.msg(), "nowinfixheight");
    heights(&mut e);
    feed(&mut e, ":set wfw\n:set wfw?\n");
    assert_eq!(e.msg(), "  winfixwidth");
    // `'cmdwinheight'` is the height of a command-line window when it opens; setting it later changes nothing (`win_split(p_cwh)`).
    let mut e = ed("a");
    e.set_size(30, 21);
    feed(&mut e, "q:");
    heights(&mut e);
    assert_eq!(e.win_rects().last().map(|(_, r)| r.h), Some(8));
    feed(&mut e, ":set cwh=3\n");
    heights(&mut e);
    assert_eq!(e.win_rects().last().map(|(_, r)| r.h), Some(8));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn pager_shows_tall_messages_a_page_at_a_time() {
    let mut e = ed("text");
    let long = (1..=20)
        .map(|i| format!("l{i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let page = |e: &mut Editor| {
        let rows = screen(&e.frame(40, 8));
        (rows[0].clone(), rows[6].clone(), rows[7].clone())
    };
    let more = "-- More --".to_string();
    e.info(long.clone());
    assert_eq!(page(&mut e), ("l1".into(), "l7".into(), more.clone()));
    // Space, f, PageDown and Ctrl+F: a page on, up to the last one.
    for (i, key) in [KeyCode::Char(' '), KeyCode::PageDown]
        .into_iter()
        .enumerate()
    {
        press(&mut e, key);
        assert_eq!(page(&mut e).0, ["l8", "l14"][i]);
    }
    assert_eq!(
        page(&mut e).2,
        "Press ENTER or type command to continue",
        "the last page asks for Enter"
    );
    // Back: b, PageUp, Ctrl+B a page, u and d half of it, k and j, Up and Down a line, g and G the ends.
    press(&mut e, KeyCode::Char('b'));
    assert_eq!(page(&mut e).0, "l7");
    press(&mut e, KeyCode::PageUp);
    assert_eq!(page(&mut e).0, "l1");
    press(&mut e, KeyCode::Char('d'));
    assert_eq!(page(&mut e).0, "l4");
    press(&mut e, KeyCode::Char('u'));
    assert_eq!(page(&mut e).0, "l1");
    press(&mut e, KeyCode::Char('j'));
    press(&mut e, KeyCode::Down);
    press(&mut e, KeyCode::Enter);
    assert_eq!(page(&mut e).0, "l4");
    press(&mut e, KeyCode::Char('k'));
    press(&mut e, KeyCode::Up);
    assert_eq!(page(&mut e).0, "l2");
    press(&mut e, KeyCode::Char('G'));
    assert_eq!(page(&mut e).0, "l14");
    press(&mut e, KeyCode::Char('g'));
    assert_eq!(page(&mut e).0, "l1");
    feed(&mut e, "\x06");
    assert_eq!(page(&mut e).0, "l8");
    feed(&mut e, "\x02");
    assert_eq!(page(&mut e).0, "l1");
    // Keys that do nothing before the end are ignored, and none of them reaches the editor.
    feed(&mut e, "xyz");
    assert_eq!((text(&e).as_str(), page(&mut e).0.as_str()), ("text", "l1"));
    // q and Esc stop; so does Ctrl+C.
    for stop in [KeyCode::Char('q'), KeyCode::Escape] {
        press(&mut e, stop);
        assert_eq!(e.msg(), "");
        e.info(long.clone());
        page(&mut e);
    }
    feed(&mut e, "\x03");
    assert_eq!(e.msg(), "");
    // `:` starts a command line at once; on the last page any other key dismisses and runs.
    e.info(long.clone());
    page(&mut e);
    feed(&mut e, ":");
    assert_eq!((e.msg(), &e.mode), ("", &Mode::Command(String::new())));
    feed(&mut e, "\x1b");
    e.info(long.clone());
    page(&mut e);
    press(&mut e, KeyCode::Char('G'));
    page(&mut e);
    feed(&mut e, "x");
    assert_eq!((text(&e).as_str(), e.msg()), ("ext", ""));
    // `nomore`: the last rows, no pager.
    feed(&mut e, ":set nomore\n");
    e.info(long.clone());
    let rows = screen(&e.frame(40, 8));
    assert_eq!(
        (rows[0].as_str(), rows[6].as_str(), rows[7].as_str()),
        ("l14", "l20", "Press ENTER or type command to continue")
    );
    feed(&mut e, "\n:set more?\n");
    assert_eq!(e.msg(), "nomore");
    // A message that fits is not paged.
    e.info("a\nb");
    let rows = screen(&e.frame(40, 8));
    assert_eq!(
        rows[5..],
        ["a", "b", "Press ENTER or type command to continue"].map(String::from)
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ctrl_v_codes_and_ctrl_k_digraphs_in_insert_and_on_the_command_line() {
    // Insert: decimal, hex, unicode and octal codes; the key that ends a code is typed as usual.
    let mut e = ed("");
    feed(
        &mut e,
        "i\x16065\x16x42\x16u20ac\x16U0001F600\x16o103\x16233",
    );
    assert_eq!(text(&e), "AB€😀Cé");
    feed(&mut e, "\x1635z\x16xg\x16\x16");
    assert_eq!(text(&e), "AB€😀Cé#zxg\u{16}");
    // A code cut short by Enter or Esc still counts; Tab, Esc and Enter after Ctrl+V are literal.
    let mut e = ed("");
    feed(&mut e, "i\x1665\n\x16\t\x16\x1b");
    assert_eq!(text(&e), "A\n\t\x1b");
    // Digraphs: a pair, the pair reversed, a space and a character (high bit), an unknown pair.
    let mut e = ed("");
    feed(&mut e, "i\x0be:\x0b:e\x0bEu\x0b a\x0bZQ\x0b->");
    assert_eq!(text(&e), "ëë€\u{e1}Q→");
    // Esc cancels one, and the count of an insert repeats it.
    feed(&mut e, "\x0b\x1bx\x1b");
    assert_eq!(text(&e), "ëë€\u{e1}Q→x");
    let mut e = ed("");
    feed(&mut e, "3i\x0ba!\x1b");
    assert_eq!(text(&e), "ààà");
    // Replace mode types over.
    let mut e = ed("abc");
    feed(&mut e, "R\x0be:\x16x41\x1b");
    assert_eq!(text(&e), "ëAc");
    // The command line takes both, wherever the cursor is.
    let mut e = ed("a");
    feed(&mut e, ":x\x0be:\x16u20ac\x16065y");
    assert_eq!(line(&e).0, "xë€Ay");
    press(&mut e, KeyCode::Home);
    feed(&mut e, "\x0bEu");
    assert_eq!(line(&e), ("€xë€Ay".into(), 3));
    feed(&mut e, "\x1b/\x0bo:\x16120");
    assert_eq!(line(&e).0, "öx");
    // A code that ends at a key handled by the line, here Enter, runs the line.
    feed(&mut e, "\x15\x1665\n");
    assert_eq!(e.mode, Mode::Normal);
    // `:digraphs` defines and lists.
    feed(&mut e, ":dig e: 120 ab 9786\n");
    assert_eq!(e.msg(), "");
    feed(&mut e, "i\x0be:\x0bab\x1b");
    assert_eq!(text(&e), "x☺a");
    feed(&mut e, ":dig\n");
    let (eu, ex, ab) = (
        e.msg().find("Eu €  8364").unwrap(),
        e.msg().rfind("e: x  120").unwrap(),
        e.msg().find("ab ☺  9786").unwrap(),
    );
    assert!(
        eu < ex && ex < ab,
        "user digraphs come last, in their order"
    );
    assert!(
        e.msg().find("e: x  120") < Some(eu) && !e.msg().contains("e: ë"),
        "the table entry shows what the user digraph gives"
    );
    assert!(e.msg().lines().count() > 200 && e.msg().contains("Eu €  8364"));
    for (cmd, msg) in [
        (":dig abc 1\n", "E39: Number expected"),
        (":dig ab\n", "E39: Number expected"),
        (":dig a\n", "E1214: Digraph must be just two characters: a"),
        (":dig a\x16\x1b 1\n", "E104: Escape not allowed in digraph"),
    ] {
        feed(&mut e, cmd);
        // (Typed at the hit-enter prompt of the message before: that one stays above, `wait_return` with `:`.)
        assert_eq!(e.msg().rsplit('\n').next(), Some(msg));
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn expressions_evaluate_like_vim() {
    let mut e = ed("one\ntwo\nthree");
    feed(&mut e, "\"ayyj$");
    let mut ev = |src: &str| {
        // An error a function gives does not fail the expression (`emsg()`): it is what the redirection got.
        e.msgs.redir = Some(String::new());
        let v = e.eval_text(src);
        let errs = e.msgs.redir.take().unwrap_or_default();
        match v {
            Err(m) => format!("!{m}"),
            Ok(_) if !errs.is_empty() => {
                format!("!{}", errs.trim_start_matches('\n').replace('\n', " | "))
            }
            Ok(v) => v,
        }
    };
    let table: &[(&str, &str)] = &[
        // Arithmetic, with vim's division by zero and truncation.
        ("1+2*3", "7"),
        ("(1+2)*3", "9"),
        ("10/3", "3"),
        ("10%3", "1"),
        ("-7/2", "-3"),
        ("7/0", "9223372036854775807"),
        ("-7/0", "-9223372036854775807"),
        ("0/0", "-9223372036854775808"),
        ("5%0", "0"),
        ("0x1f+0b11+010", "42"),
        ("1 - -2", "3"),
        ("+3", "3"),
        // Floats.
        ("1.5+1", "2.5"),
        ("10/4.0", "2.5"),
        ("1.0/3", "0.333333"),
        ("1/3.0*3", "1.0"),
        ("2.0*3", "6.0"),
        ("1.0e3", "1000.0"),
        ("1.5e10", "1.5e10"),
        ("-2.5", "-2.5"),
        ("1.5%2", "!E804: Cannot use '%' with Float"),
        // Strings and their numbers.
        ("'a'.'b'", "ab"),
        ("'a' . 1", "a1"),
        ("'a'..'b'", "ab"),
        ("'it''s'", "it's"),
        ("\"a\\tb\"", "a\tb"),
        ("\"\\x41\\u20ac\\101\"", "A€A"),
        ("\"12abc\"+1", "13"),
        ("'abc'+1", "1"),
        ("'0x1f'+0", "31"),
        ("'-5'+0", "-5"),
        ("'abc'[1]", "b"),
        ("'abcdef'[2:3]", "cd"),
        ("'abc'[1:]", "bc"),
        ("'abc'[:1]", "ab"),
        ("'abc'[9]", ""),
        // Comparisons and logic.
        ("1==1", "1"),
        ("'a'==#'A'", "0"),
        ("'a'==?'A'", "1"),
        ("'abc'=~'b'", "1"),
        ("'abc'!~'x'", "1"),
        ("'abc'=~#'B'", "0"),
        ("'abc'=~?'B'", "1"),
        ("2>1", "1"),
        ("'b'>'a'", "1"),
        ("1<=1", "1"),
        ("1!=1", "0"),
        ("'10'<9", "0"),
        ("1.5>1", "1"),
        ("1&&0", "0"),
        ("0||2", "1"),
        ("!0", "1"),
        ("!5", "0"),
        ("-(3)", "-3"),
        ("1?'y':'n'", "y"),
        ("0?1:2", "2"),
        ("0?1:0?2:3", "3"),
        ("v:true+v:false", "1"),
        ("[1]==[1]", "1"),
        ("[1]!=[2]", "1"),
        // Lists.
        ("[1,2,3]", "1\n2\n3"),
        ("[1,2]+[3]", "1\n2\n3"),
        ("[1,2,3][1]", "2"),
        ("[1,2,3][-1]", "3"),
        ("[1,2,3][1:]", "2\n3"),
        ("[1,2,3][:1]", "1\n2"),
        ("[1,2,3][2:1]", ""),
        ("[1,2,3][5]", "!E684: List index out of range: 5"),
        ("[]", ""),
        // Errors.
        ("1+", "!E15: Invalid expression: \"1+\""),
        ("(1", "!E110: Missing ')'"),
        ("1 2", "!E488: Trailing characters: 2"),
        ("'abc", "!E115: Missing quote: 'abc"),
        ("\"abc", "!E114: Missing quote: \"abc"),
        ("[1", "!E696: Missing comma in List: "),
        ("[1,", "!E697: Missing end of List ']': "),
        ("{'a' 1}", "!E720: Missing colon in Dictionary: 1}"),
        ("{'a': 1", "!E722: Missing comma in Dictionary: "),
        ("{'a': 1,", "!E723: Missing end of Dictionary '}': "),
        ("1 ? 2", "!E109: Missing ':' after '?'"),
        ("[1][0", "!E111: Missing ']'"),
        ("len(1", "!E116: Invalid arguments for function len"),
        ("len(1 2)", "!E116: Invalid arguments for function len"),
        ("1 +* 2", "!E15: Invalid expression: \"* 2\""),
        ("#{", "!E723: Missing end of Dictionary '}': "),
        ("#{: 1}", "!E15: Invalid expression: \"#{: 1}\""),
        ("[1,]", "1"),
        ("3 ~ 4", "!E488: Trailing characters: ~ 4"),
        ("x->", "!E121: Undefined variable: x"),
        ("@", ""),
        ("foo(1)", "!E117: Unknown function: foo"),
        ("abs()", "!E119: Not enough arguments for function: abs"),
        ("abs(1,2)", "!E118: Too many arguments for function: abs"),
        ("[1]+1", "!E745: Using a List as a Number"),
        ("'a'.[1]", "!E730: Using a List as a String"),
        ("&nosuch", "!E113: Unknown option: nosuch"),
        ("[1]<2", "!E691: Can only compare List with List"),
        ("[1]<[2]", "!E692: Invalid operation for List"),
        // Registers, options, the text.
        ("@a", "one\n"),
        ("getreg('a')", "one\n"),
        ("&tabstop", "4"),
        ("&ts", "4"),
        ("&number", "1"),
        ("&ic", "0"),
        ("&background", "dark"),
        ("&filetype", ""),
        ("&expandtab+1", "2"),
        ("line('.')", "2"),
        ("line('$')", "3"),
        ("col('.')", "3"),
        ("col('$')", "4"),
        ("getline(3)", "three"),
        ("getline('.')", "two"),
        ("getline('$')", "three"),
        ("getline(9)", ""),
        // Numbers.
        ("abs(-3)", "3"),
        ("abs(-2.5)", "2.5"),
        ("min([3,1,2])", "1"),
        ("max([3,1,2])", "3"),
        ("round(2.5)", "3.0"),
        ("floor(2.7)", "2.0"),
        ("ceil(2.1)", "3.0"),
        ("sqrt(16)", "4.0"),
        ("pow(2,10)", "1024.0"),
        ("exp(0)", "1.0"),
        ("log10(1000)", "3.0"),
        ("float2nr(3.9)", "3"),
        ("str2nr('12')", "12"),
        ("str2nr('ff',16)", "255"),
        ("str2nr('0x1f',16)", "31"),
        ("str2nr('11',2)", "3"),
        ("str2float('1.5abc')", "1.5"),
        ("string('a')", "'a'"),
        ("string([1,'a''b'])", "[1, 'a''b']"),
        ("string(1.5)", "1.5"),
        ("string(7)", "7"),
        // Strings.
        ("len('héllo')", "6"),
        ("strlen('héllo')", "6"),
        ("strchars('héllo')", "5"),
        ("strcharlen(\"e\\u0301x\")", "2"),
        ("len([1,2])", "2"),
        ("toupper('aé')", "AÉ"),
        ("tolower('AÉ')", "aé"),
        // `mb_toupper`/`mb_tolower` are utf8proc's simple mappings.
        ("toupper('ßﬀᾳİǅ')", "ẞﬀᾼİǄ"),
        ("tolower('İẞǅ')", "ißǆ"),
        ("repeat('ab',3)", "ababab"),
        ("repeat([1],2)", "1\n1"),
        ("join([1,2,3],'-')", "1-2-3"),
        ("join(['a','b'])", "a b"),
        ("split('a b  c')", "a\nb\nc"),
        ("split('a,b,,c',',')", "a\nb\n\nc"),
        ("split('a,b,,c',',',1)", "a\nb\n\nc"),
        ("split('a1b22c','\\d+')", "a\nb\nc"),
        ("range(4)", "0\n1\n2\n3"),
        ("range(2,4)", "2\n3\n4"),
        ("range(0,10,5)", "0\n5\n10"),
        ("range(3,1,-1)", "3\n2\n1"),
        ("range(1,2,0)", "!E726: Stride is zero"),
        ("reverse([1,2,3])", "3\n2\n1"),
        ("reverse('abc')", "cba"),
        ("sort(['b','a','c'])", "a\nb\nc"),
        ("sort([10,9,100])", "10\n100\n9"),
        ("add([1],2)", "1\n2"),
        ("index([1,2,3],2)", "1"),
        ("index([1],5)", "-1"),
        ("get([1,2],1)", "2"),
        ("get([1,2],5,'x')", "x"),
        ("get([1,2],5)", "0"),
        ("empty('')", "1"),
        ("empty([1])", "0"),
        ("empty(0)", "1"),
        ("strpart('abcdef',2,3)", "cde"),
        ("strpart('abc',1)", "bc"),
        ("stridx('hello','l')", "2"),
        ("stridx('hello','l',3)", "3"),
        ("strridx('hello','l')", "3"),
        ("stridx('a','z')", "-1"),
        ("char2nr('A')", "65"),
        ("nr2char(8364)", "€"),
        ("escape('a.b','.')", "a\\.b"),
        ("tr('abc','ab','xy')", "xyc"),
        ("tr('a','ab','x')", "x"),
        ("matchstr('foo123bar','\\d+')", "123"),
        ("matchstr('foo','\\d+')", ""),
        ("substitute('foo bar','o','0','g')", "f00 bar"),
        ("substitute('foo bar','o','0','')", "f0o bar"),
        ("substitute('a b','(\\w) (\\w)','\\2 \\1','')", "b a"),
        ("trim('  x  ')", "x"),
        ("trim('xxaxx','x')", "a"),
        ("copy([1])", "1"),
        // printf.
        ("printf('%d-%s',5,'a')", "5-a"),
        ("printf('%05d',42)", "00042"),
        ("printf('%-5d|',42)", "42   |"),
        ("printf('%5.2f',3.14159)", " 3.14"),
        ("printf('%x %X %o %b',255,255,8,5)", "ff FF 10 101"),
        ("printf('%#x %#o %#b',255,8,5)", "0xff 010 0b101"),
        ("printf('%+d % d',5,5)", "+5  5"),
        ("printf('%c',65)", "A"),
        ("printf('%.3s',[1])", "[1]"),
        ("printf('%.3s','abcdef')", "abc"),
        ("printf('%5s|%-5s|','a','b')", "    a|b    |"),
        ("printf('%e',1500.0)", "1.500000e+03"),
        ("printf('%E',0.00015)", "1.500000E-04"),
        ("printf('%g',0.0001)", "1.0e-4"),
        ("printf('%g',1.0e-5)", "1.0e-5"),
        ("printf('%g',100000.0)", "100000.0"),
        ("printf('%g',1.0e6)", "1000000.0"),
        ("printf('%%')", "%"),
        ("printf('%3d',-5)", " -5"),
        ("printf('%03d',-5)", "-05"),
        ("printf('%08.3f',3.14159)", "0003.142"),
        ("printf('%.3d',5)", "005"),
        ("printf('%u',-1)", "18446744073709551615"),
        ("printf('%ld',5)", "5"),
        // The errors of `printf()` are in the golden cases of funcs.vim.
    ];
    let bad: Vec<String> = table
        .iter()
        .filter_map(|(src, want)| {
            let got = ev(src);
            (got != *want).then(|| format!("{src}\n   want {want:?}\n   got  {got:?}"))
        })
        .collect();
    assert!(bad.is_empty(), "{}", bad.join("\n"));
    // `ignorecase` decides the plain string comparison, `#` and `?` do not care about it.
    e.buf.opts.ignorecase = true;
    assert_eq!(
        (
            e.eval_text("'a'=='A'").unwrap(),
            e.eval_text("'a'==#'A'").unwrap(),
            e.eval_text("'abc'=~'B'").unwrap()
        ),
        ("1".into(), "0".into(), "1".into())
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn expression_register_from_the_command_line_insert_mode_and_normal_mode() {
    // Command line: the value goes at the cursor, and the cursor after it.
    let mut e = ed("a");
    feed(&mut e, ":xy");
    press(&mut e, KeyCode::Left);
    feed(&mut e, "\x12=6*7\n");
    assert_eq!(line(&e), ("x42y".into(), 3));
    // The search line too; a list is its items, each ended by a NL (`typval2string`).
    feed(&mut e, "\x1b/p\x12=[1,2]\n");
    assert_eq!(line(&e), ("p1\n2\n".into(), 5));
    feed(&mut e, "\x1b");
    // Esc and an error give the line back unchanged; the error stays on the screen.
    feed(&mut e, ":a\x12=1\x1b");
    assert_eq!(line(&e), ("a".into(), 1));
    feed(&mut e, "\x12=1+\n");
    assert_eq!(
        (line(&e), e.msg()),
        (("a".into(), 1), "E15: Invalid expression: \"1+\"")
    );
    feed(&mut e, "\x1b");
    // Insert: typed at the cursor, a repeated insert types the value again.
    let mut e = ed("");
    feed(&mut e, "ia\x12=1+2\nb\x1b");
    assert_eq!(text(&e), "a3b");
    let mut e = ed("");
    feed(&mut e, "3i\x12=7\n\x1b");
    assert_eq!(text(&e), "777");
    feed(&mut e, "ix\x12=[1,2]\n\x1b");
    assert_eq!(text(&e), "77x1\n2\n7");
    let mut e = ed("");
    feed(&mut e, "i\x12=1+\n");
    assert_eq!(
        (e.mode == Mode::Insert, e.msg(), text(&e).as_str()),
        (true, "=1+\nE15: Invalid expression: \"1+\"", "")
    );
    feed(&mut e, "\x12=1\x1bx\x1b");
    assert_eq!(text(&e), "x");
    // Normal: `"=` sets the register of the next command.
    let mut e = ed("");
    feed(&mut e, "\"=5*5\np");
    assert_eq!(text(&e), "25");
    feed(&mut e, "\"=@=.'!'\nP");
    // `@=` is the expression itself (`kGRegExprSrc`), recorded from Neovim 0.13.
    assert_eq!(text(&e), "2@=.'!'!5");
    // Enter keeps the expression (`set_expr_line`): it fails when a put evaluates it, recorded from Neovim 0.13.
    feed(&mut e, "\"=1+\n");
    assert_eq!((e.msg(), e.pending.as_str()), ("", "\"="));
    feed(&mut e, "\x1b\"=\np");
    assert_eq!(e.msg(), "E15: Invalid expression: \"1+\"");
    feed(&mut e, "\"=2\x1bx");
    assert_eq!(
        text(&e),
        "2@=.'!'5",
        "Esc cancelled the register: `x` ran without it"
    );
    // The expressions have a history of their own (Up), apart from the command line's.
    feed(&mut e, ":zzz\n:\x12=");
    press(&mut e, KeyCode::Up);
    // (`"=2` that Esc gave up is the newest entry.)
    assert!(matches!(&e.mode, Mode::Expr(s) if s == "2"), "{:?}", e.mode);
    feed(&mut e, "\x1b\x1b");
    assert_eq!(e.mode, Mode::Normal);
    // A frame shows the `=` prompt and the cursor in it.
    feed(&mut e, "i\x12=12");
    let f = e.frame(20, 5);
    assert_eq!((screen(&f)[4].as_str(), f.cursor), ("=12", (3, 4)));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn completion_sources() {
    let dir = std::env::temp_dir().join(format!("rim-wild-{}", std::process::id()));
    fs::create_dir_all(dir.join("sub")).unwrap();
    for f in ["ab.txt", "ac.rs", "AD.txt", ".hidden"] {
        fs::write(dir.join(f), "").unwrap();
    }
    let d = dir.display();
    let mut e = ed("a");
    // 'fileignorecase' is on by default on macOS; these cases are about 'wildignorecase'.
    feed(&mut e, ":set nofic\n");
    let cand = |e: &Editor, l: &str| e.candidates(l).map(|c| (c.start, c.items));
    let v = |xs: &[&str]| xs.iter().map(|s| s.to_string()).collect::<Vec<_>>();
    // Command names, and nothing where no command takes an argument.
    assert_eq!(cand(&e, "sp"), Some((0, v(&["split"]))));
    assert_eq!(cand(&e, "%so").map(|c| c.1), Some(v(&["sort", "source"])));
    assert_eq!(cand(&e, "b").map(|c| c.1.len()), Some(7));
    // An empty line completes the command names, as `getcompletion('', 'cmdline')` of Neovim does.
    assert!(
        cand(&e, "").is_some_and(|c| c.1.len() > 50),
        "{:?}",
        cand(&e, "").map(|c| c.1.len())
    );
    assert!(cand(&e, "normal x").is_none(), "{:?}", cand(&e, "normal x"));
    assert!(
        cand(&e, "s/a").is_some_and(|c| c.1.is_empty()),
        "{:?}",
        cand(&e, "s/a")
    );
    // Files: sorted, directories end in `/`, hidden ones after a dot, `wildignore`, `wildignorecase`.
    assert_eq!(
        cand(&e, &format!("e {d}/a")),
        Some((2, vec![format!("{d}/ab.txt"), format!("{d}/ac.rs")]))
    );
    assert_eq!(
        cand(&e, &format!("w! {d}/s")).map(|c| c.1),
        Some(vec![format!("{d}/sub/")])
    );
    assert_eq!(
        cand(&e, &format!("e {d}/.")).map(|c| c.1),
        Some(vec![format!("{d}/.hidden")])
    );
    assert_eq!(cand(&e, &format!("e {d}/")).map(|c| c.1.len()), Some(4));
    feed(&mut e, ":set wig=*.txt\n");
    assert_eq!(
        cand(&e, &format!("e {d}/a")).map(|c| c.1),
        Some(vec![format!("{d}/ac.rs")])
    );
    feed(&mut e, ":set wig=\n:set wic\n");
    assert_eq!(cand(&e, &format!("e {d}/a")).map(|c| c.1.len()), Some(3));
    feed(&mut e, ":set nowic\n");
    // `~` and `$VAR` in the directory are read, and kept in what is completed.
    assert!(
        cand(&e, "e $HOME/")
            .is_some_and(|c| !c.1.is_empty() && c.1.iter().all(|i| i.starts_with("$HOME/")))
    );
    assert!(
        cand(&e, "e ~/")
            .is_some_and(|c| !c.1.is_empty() && c.1.iter().all(|i| i.starts_with("~/")))
    );
    // Options: names, `no` and `inv` forms, values, and the part after a comma.
    assert_eq!(
        cand(&e, "set nu").map(|c| c.1),
        Some(v(&["number", "numberwidth"]))
    );
    assert!(
        cand(&e, "set nonu").unwrap().1 == v(&["nonumber"])
            && cand(&e, "set invw")
                .unwrap()
                .1
                .contains(&"invwrap".to_string())
    );
    assert_eq!(cand(&e, "set bg="), Some((7, v(&["dark", "light"]))));
    // The lists are Neovim's (recorded, `cmdlinecomp`).
    assert_eq!(cand(&e, "set wim=lo").map(|c| c.1), Some(v(&["longest"])));
    assert_eq!(
        cand(&e, "set wim=full,l"),
        Some((13, v(&["longest", "list", "lastused"])))
    );
    assert_eq!(cand(&e, "set ft=rus").map(|c| c.1), Some(v(&["rust"])));
    assert_eq!(
        cand(&e, "set winfixh").map(|c| c.1),
        Some(v(&["winfixheight"]))
    );
    assert!(cand(&e, "set zzz=").unwrap().1.is_empty());
    // Highlight groups, their keys, colors and attributes.
    assert_eq!(cand(&e, "hi Sear").map(|c| c.1), Some(v(&["Search"])));
    assert_eq!(cand(&e, "hi cl").map(|c| c.1), Some(v(&["clear"])));
    assert_eq!(cand(&e, "hi default li").map(|c| c.1), Some(v(&["link"])));
    assert_eq!(
        cand(&e, "hi link Normal Sea").map(|c| c.1),
        Some(v(&["Search"]))
    );
    assert_eq!(
        cand(&e, "hi Search ct").map(|c| c.1),
        Some(v(&["ctermfg=", "ctermbg=", "cterm="]))
    );
    assert_eq!(
        cand(&e, "hi Search ctermfg=Dark").map(|c| (c.0, c.1.contains(&"DarkBlue".to_string()))),
        Some((18, true))
    );
    assert_eq!(
        cand(&e, "hi Search gui=bold,un").map(|c| (c.0, c.1)),
        Some((
            19,
            v(&[
                "underline",
                "undercurl",
                "underdouble",
                "underdotted",
                "underdashed"
            ])
        ))
    );
    // Buffers by a part of their name, `:syntax`, `:messages`, `:vertical`.
    feed(&mut e, &format!(":e {d}/ab.txt\n"));
    assert_eq!(
        cand(&e, "b ab.t").map(|c| c.1),
        Some(vec![format!("{d}/ab.txt")])
    );
    assert!(cand(&e, "bd rim-test").unwrap().1.len() == 1);
    assert_eq!(cand(&e, "syntax o").map(|c| c.1), Some(v(&["on", "off"])));
    assert_eq!(cand(&e, "messages c").map(|c| c.1), Some(v(&["clear"])));
    // `:vertical` takes a command: its names complete, as in Neovim (`getcompletion('vertical r', 'cmdline')`).
    assert_eq!(
        cand(&e, "vertical r").map(|c| c.1),
        Some(v(&["read", "redo", "retab"]))
    );
    // Fuzzy matching, best first.
    feed(&mut e, ":set wop=fuzzy\n");
    assert_eq!(
        cand(&e, "sytx").map(|c| c.1.first().cloned()),
        Some(Some("syntax".into()))
    );
    assert_eq!(
        cand(&e, &format!("e {d}/at")).map(|c| c.1.contains(&format!("{d}/ab.txt"))),
        Some(true)
    );
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn wildmode_full_menu_and_keys() {
    let mut e = ed("a\nb");
    let tab = |e: &mut Editor| press(e, KeyCode::Tab);
    feed(&mut e, ":s");
    tab(&mut e);
    assert_eq!(line(&e), ("saveas".into(), 6));
    let f = e.frame(40, 12);
    // The popup above the command line, from the column of the word.
    assert_eq!(
        screen(&f)[3..11],
        [
            "~ saveas",
            "~ set",
            "~ sort",
            "~ source",
            "~ split",
            "~ stats",
            "~ substitute",
            "~ syntax"
        ]
        .map(String::from)
    );
    assert_eq!((screen(&f)[11].as_str(), f.cursor), (":saveas", (7, 11)));
    // More Tabs go on, after the last one the typed word, then the first again; Shift+Tab goes back.
    for want in [
        "set",
        "sort",
        "source",
        "split",
        "stats",
        "substitute",
        "syntax",
        "s",
        "saveas",
    ] {
        tab(&mut e);
        assert_eq!(line(&e).0, want);
    }
    press(&mut e, KeyCode::BackTab);
    assert_eq!(line(&e).0, "s");
    press(&mut e, KeyCode::BackTab);
    assert_eq!(line(&e).0, "syntax");
    // `Ctrl+N`, `Ctrl+P`, Up and Down move through the candidates while the menu is up.
    feed(&mut e, "\x0e");
    assert_eq!(line(&e).0, "s");
    feed(&mut e, "\x10");
    assert_eq!(line(&e).0, "syntax");
    press(&mut e, KeyCode::Up);
    assert_eq!(line(&e).0, "substitute");
    press(&mut e, KeyCode::Down);
    assert_eq!(line(&e).0, "syntax");
    // `Ctrl+E` gives the typed word back and ends the completion; `Ctrl+Y` keeps the candidate.
    feed(&mut e, "\x05");
    assert_eq!((line(&e), e.wild.is_none()), (("s".into(), 1), true));
    tab(&mut e);
    tab(&mut e);
    feed(&mut e, "\x19");
    assert_eq!((line(&e).0.as_str(), e.wild.is_none()), ("set", true));
    // Any other key keeps it and goes on: typed after the word, or the key of a command.
    feed(&mut e, "\x15s");
    tab(&mut e);
    feed(&mut e, "x");
    assert_eq!(line(&e), ("saveasx".into(), 7));
    // Enter runs what the line shows.
    feed(&mut e, "\x15se");
    tab(&mut e);
    feed(&mut e, "\n");
    assert_eq!(e.mode, Mode::Normal);
    assert!(e.msg().starts_with(":set\n--- Options ---"), "{}", e.msg());
    // A single match is the completion: no menu, and the next Tab starts again.
    feed(&mut e, ":sor");
    tab(&mut e);
    assert_eq!((line(&e).0.as_str(), e.wild.is_none()), ("sort", true));
    // The text after the cursor stays, and the word before it is the one completed.
    feed(&mut e, "\x15s :x");
    for _ in 0..3 {
        press(&mut e, KeyCode::Left);
    }
    tab(&mut e);
    assert_eq!(line(&e), ("saveas :x".into(), 6));
    // Up and Down walk the history without a menu, and with `nowildmenu` too.
    feed(&mut e, "\x1b:set nowmnu\n:s");
    tab(&mut e);
    assert!(e.wild.as_ref().is_some_and(|w| !w.menu));
    feed(&mut e, "\x1b");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn wildmode_steps_lists_and_keys_of_the_command_line() {
    let mut e = ed("a");
    let tab = |e: &mut Editor| press(e, KeyCode::Tab);
    // `longest,full`: the common start, then the candidates one by one.
    feed(&mut e, ":set wim=longest,full\n:und");
    tab(&mut e);
    assert_eq!(
        (line(&e).0.as_str(), e.wild.as_ref().map(|w| w.menu)),
        ("undo", Some(false))
    );
    tab(&mut e);
    assert_eq!(
        (line(&e).0.as_str(), e.wild.as_ref().map(|w| w.menu)),
        ("undo", Some(true))
    );
    tab(&mut e);
    assert_eq!(line(&e).0, "undojoin");
    // `longest:full` starts the menu with the first press.
    feed(&mut e, "\x1b:set wim=longest:full\n:und");
    tab(&mut e);
    assert_eq!(
        (line(&e).0.as_str(), e.wild.as_ref().map(|w| w.menu)),
        ("undo", Some(true))
    );
    // `list`: the first press lists, the next complete.
    feed(&mut e, "\x1b:set wim=list,full\n:s");
    tab(&mut e);
    assert_eq!(
        (line(&e).0.as_str(), e.wild.as_ref().map(|w| w.list)),
        ("s", Some(true))
    );
    let rows = screen(&e.frame(40, 8));
    assert_eq!(
        rows[4..7],
        [
            "saveas      set         sort",
            "source      split       stats",
            "substitute  syntax"
        ]
        .map(String::from)
    );
    assert_eq!(rows[3], "~");
    tab(&mut e);
    assert_eq!(line(&e).0, "saveas");
    // `list:longest`.
    feed(&mut e, "\x1b:set wim=list:longest\n:und");
    tab(&mut e);
    assert_eq!(
        (line(&e).0.as_str(), e.wild.as_ref().map(|w| w.list)),
        ("undo", Some(true))
    );
    assert_eq!(screen(&e.frame(40, 8))[6], "undo      undojoin  undolist");
    // The empty entry only completes the first match.
    feed(&mut e, "\x1b:set wim=\n:s");
    tab(&mut e);
    tab(&mut e);
    assert_eq!(line(&e).0, "saveas");
    // `Ctrl+D` lists, `Ctrl+A` inserts every match, `Ctrl+L` the longest start.
    feed(&mut e, "\x15s\x04");
    assert_eq!(
        (line(&e).0.as_str(), e.wild.as_ref().map(|w| w.list)),
        ("s", Some(true))
    );
    feed(&mut e, "\x15s\x01");
    assert_eq!(
        line(&e).0,
        "saveas set sort source split stats substitute syntax"
    );
    feed(&mut e, "\x15und\x0c");
    assert_eq!(line(&e).0, "undo");
    feed(&mut e, "\x15sor\x0c");
    assert_eq!(line(&e).0, "sort");
    // Fuzzy.
    feed(&mut e, "\x1b:set wim=full wop=fuzzy\n:sytx");
    tab(&mut e);
    assert_eq!(line(&e).0, "syntax");
    // `wildoptions` without `pum`: one row above the command line.
    feed(&mut e, "\x1b:set wop=\n:s");
    tab(&mut e);
    let rows = screen(&e.frame(70, 8));
    let plain = |r: &str| r.replace(['[', ']'], "").trim_end().to_string();
    assert_eq!(
        plain(&rows[6]),
        "  saveas  set  sort  source  split  stats  substitute  syntax"
    );
    tab(&mut e);
    assert_eq!(line(&e).0, "set");
    // Not enough room: scrolled to the selected one, with markers.
    for _ in 0..5 {
        tab(&mut e);
    }
    let rows = screen(&e.frame(24, 8));
    assert_eq!(plain(&rows[6]), "< stats  substitute  >");
    feed(&mut e, "\x1b");
    // `wildchar`: another key completes and Tab types itself; `wildcharm` also in a macro.
    feed(&mut e, ":set wc=<C-Z> wcm=<C-X>\n:s\t");
    assert_eq!(line(&e).0, "s\t");
    press(&mut e, KeyCode::Backspace);
    feed(&mut e, "\x1a");
    assert_eq!(line(&e).0, "saveas");
    feed(&mut e, "\x15s\x18");
    assert_eq!(line(&e).0, "saveas");
    feed(&mut e, "\x1b");
    e.regs.set_macro('b', ":s\x18".into());
    feed(&mut e, "@b");
    assert_eq!(line(&e).0, "saveas", "wildcharm completes in a macro");
    feed(&mut e, "\x1b:set wc=<C-O> wcm=\n");
    e.regs.set_macro('c', ":s\x0f".into());
    feed(&mut e, "@c");
    assert_eq!(
        line(&e).0,
        "s\x0f",
        "wildchar does not in a macro: it is typed as it is"
    );
    // `Ctrl_Z` completes anywhere, as 'wildcharm' (Neovim 0.13.0 gives `sNext` with the default 'wildmode').
    feed(&mut e, "\x1b");
    e.regs.set_macro('c', ":s\x1a".into());
    feed(&mut e, "@c");
    assert_eq!(line(&e).0, "saveas", "Ctrl-Z completes in a macro");
    // Back to 80 columns: at 24 the errors below wrap and wait at a hit-enter prompt, as Neovim's do.
    e.set_size(80, 24);
    feed(&mut e, "\x1b:set wc=bad\n");
    assert_eq!(e.msg(), "E521: Number required after =: wc=bad");
    feed(&mut e, ":set wim=a,b,c,d,e\n");
    assert_eq!(e.msg(), "E474: Invalid argument: wim=a,b,c,d,e");
    feed(&mut e, ":set wop=popup\n");
    assert_eq!(
        e.msg(),
        "E474: Invalid value 'popup', expected one of: fuzzy, tagfile, pum, exacttext: wop=popup"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn lines_and_columns_resize_the_screen_and_ask_the_terminal() {
    let mut e = ed("a\nb");
    e.set_size(80, 24);
    e.frame(80, 24);
    feed(&mut e, ":set lines=30 columns=100\n");
    // A terminal is asked (`CSI 8 ; rows ; columns t`) and the screen has the size at once.
    assert_eq!(e.resize_request, Some((100, 30)));
    assert_eq!(
        (e.buf.opts.lines, e.buf.opts.columns, e.term_rows, e.cols),
        (30, 100, 30, 100)
    );
    feed(&mut e, ":set columns=5\n");
    assert_eq!(e.msg(), "E594: Need at least 12 columns: columns=5");
    feed(&mut e, ":set lines=99999 columns=99999\n");
    assert_eq!((e.buf.opts.lines, e.buf.opts.columns), (1000, 10000));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn insert_completion_menu_and_mode_message() {
    // What Neovim shows (checked against 0.13.0 by the `compl5` corpus for the menu; the message is `ins_compl_show_statusmsg`).
    let mut e = ed("alpha alpine alps\nal");
    e.frame(50, 8);
    feed(&mut e, "G$a\x0e");
    let f = e.frame(50, 8);
    // The menu is below the cursor line, from the cell of the start of the word, one blank to its left; the selected item has its own
    // style and the leader is over the match style.
    assert_eq!(
        screen(&f)[2..5],
        ["~ alpha", "~ alpine", "~ alps"].map(String::from)
    );
    // The first cell is the blank before the menu; `al` of each word is the leader, `pha` the rest.
    let cells = |row: &[Span]| {
        row.iter()
            .skip(1)
            .map(|s| (s.text.clone(), s.style))
            .collect::<Vec<_>>()
    };
    assert_eq!(
        cells(&f.rows[2])[..2],
        [
            (" ".to_string(), Style::PmenuSel),
            ("al".to_string(), Style::PmenuMatchSel)
        ]
    );
    assert_eq!(
        cells(&f.rows[3])[..2],
        [
            (" ".to_string(), Style::Pmenu),
            ("al".to_string(), Style::PmenuMatch)
        ]
    );
    // The mode row says which completion it is and how far along (`'showmode'`).
    let last = f.rows.last().unwrap();
    assert_eq!(last[0].text, "-- Keyword completion (^N^P) ");
    assert_eq!(
        (last[0].style, last[1].text.as_str(), last[1].style),
        (Style::ModeMsg, "match 1 of 3", Style::Question)
    );
    // Back at the original text is a warning, no match is an error.
    feed(&mut e, "\x10");
    let f = e.frame(50, 8);
    assert_eq!(f.rows.last().unwrap()[1].text, "Back at original");
    assert_eq!(f.rows.last().unwrap()[1].style, Style::WarningMsg);
    // The keys of the menu move in it without putting the match in the text.
    feed(&mut e, "\x0e");
    press(&mut e, KeyCode::Down);
    let f = e.frame(50, 8);
    assert_eq!(text(&e), "alpha alpine alps\nalpha");
    assert_eq!(cells(&f.rows[3])[0], (" ".to_string(), Style::PmenuSel));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn preinserted_text_is_drawn_with_preinsert() {
    // `ins_compl_col_range_attr`: what 'completeopt' `preinsert` put after the cursor has the group `PreInsert` (a link to `Added`).
    let mut e = ed("foobar\nfo");
    script(&mut e, &["set cot=menuone,preinsert"]);
    feed(&mut e, "G$a\x0e");
    assert_eq!(text(&e), "foobar\nfoobar");
    assert_eq!(e.win.col, 2);
    let f = e.frame(30, 8);
    let added = e.both_planes(|env| e.hl_groups.style("Added", env).unwrap_or_default());
    let rows: Vec<Vec<(String, Style)>> = f
        .rows
        .iter()
        .map(|r| r.iter().map(|s| (s.text.clone(), s.style)).collect())
        .collect();
    assert!(
        rows.iter()
            .any(|r| r.iter().any(|(t, s)| t.starts_with("obar") && *s == added)),
        "{rows:?}"
    );
    // `ComplMatchIns` sets nothing by default: the text of a match is drawn as text.
    feed(&mut e, "\x1bcc\x1bifo\x0e");
    script(&mut e, &["set cot=menuone"]);
    let f = e.frame(30, 8);
    assert!(f.rows.iter().flatten().all(|s| s.style != added));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ctrl_x_modes_name_themselves_on_the_mode_row() {
    // `showmode()` with `edit_submode` (a headless Neovim does not draw it: the `compl6` corpus checks the rest of these keys).
    let mode_row = |e: &mut Editor, w: usize| {
        e.frame(w, 8)
            .rows
            .last()
            .unwrap()
            .iter()
            .map(|s| s.text.clone())
            .collect::<String>()
    };
    let mut e = ed("one\ntwo\nthree\no");
    script(&mut e, &["set noru nosc"]);
    feed(&mut e, "G$a\x18");
    assert_eq!(
        mode_row(&mut e, 50).trim_end(),
        "-- ^X mode (^]^D^E^F^I^K^L^N^O^P^Rs^U^V^Y)"
    );
    // Too narrow for the name: only the dashes.
    assert_eq!(mode_row(&mut e, 30).trim_end(), "--");
    feed(&mut e, "\x0c");
    assert_eq!(
        mode_row(&mut e, 60).trim_end(),
        "-- Whole line completion (^L^N^P) The only match"
    );
    assert_eq!(text(&e), "one\ntwo\nthree\none");
    // Ctrl+X Ctrl+L again adds the line after the one completed.
    feed(&mut e, "\x18\x0c");
    assert_eq!(
        mode_row(&mut e, 60).trim_end(),
        "-- Adding Whole line completion (^L^N^P) The only match"
    );
    assert_eq!(text(&e), "one\ntwo\nthree\none\ntwo");
    // Narrower: the message stays, the name goes.
    assert_eq!(mode_row(&mut e, 40).trim_end(), "-- The only match");
    feed(&mut e, "\x1b");
    let mut e = ed("a\nb\nc\nd\ne\nf\ng\nh\ni\nj\nk\nl");
    script(&mut e, &["set noru nosc"]);
    feed(&mut e, "Go\x18\x19");
    assert_eq!(
        mode_row(&mut e, 50).trim_end(),
        "-- (insert) Scroll (^E/^Y)"
    );
    feed(&mut e, "\x1b0o\x18\x0e");
    // Ctrl+X Ctrl+N looks in the current buffer only; no word of two chars here.
    assert_eq!(
        mode_row(&mut e, 80).trim_end(),
        "-- Keyword Local completion (^N^P) Pattern not found"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn popup_menu_scrolls_clamps_and_keeps_a_width() {
    let mut e = ed("a\nb");
    let tab = |e: &mut Editor| press(e, KeyCode::Tab);
    feed(&mut e, ":set ph=3 pw=12\n:s");
    tab(&mut e);
    let rows = screen(&e.frame(30, 10));
    assert_eq!(
        rows[6..9],
        ["~ saveas", "~ set", "~ sort"].map(String::from)
    );
    // The selection leaves the window: it scrolls, one row at a time.
    for _ in 0..3 {
        tab(&mut e);
    }
    assert_eq!(line(&e).0, "source");
    let f = e.frame(30, 10);
    assert_eq!(
        screen(&f)[6..9],
        ["~ set", "~ sort", "~ source"].map(String::from)
    );
    // The scroll bar column has its thumb where the window is among the items: one of four rows down is still the first row of three.
    let bar: Vec<Style> = f.rows[6..9]
        .iter()
        .map(|r| {
            r.iter()
                .map(|s| s.style)
                .find(|st| matches!(st, Style::PmenuThumb | Style::PmenuSbar))
                .unwrap()
        })
        .collect();
    assert_eq!(bar, [Style::PmenuThumb, Style::PmenuSbar, Style::PmenuSbar]);
    // The width is at least `pumwidth` and a long item widens it; the selected row has its own style.
    let row = &f.rows[8];
    assert_eq!(
        (row[1].style, row[1].text.chars().count()),
        (Style::PmenuSel, 12)
    );
    // A screen too narrow for it: the popup moves left to fit, and a tiny one shows what it can.
    feed(&mut e, "\x1b:set ph=0\n:set\t");
    feed(&mut e, "\x15s");
    tab(&mut e);
    let f = e.frame(10, 12);
    assert!(
        f.rows
            .iter()
            .all(|r| r.iter().map(|s| s.text.chars().count()).sum::<usize>() <= 10)
    );
    let f = e.frame(3, 3);
    assert_eq!(f.rows.len(), 3);
    // The popup draws over the text without breaking wide characters.
    let mut e = ed("日本語日本語");
    feed(&mut e, ":s");
    tab(&mut e);
    let f = e.frame(14, 6);
    assert!(f.rows.iter().all(|r| {
        r.iter()
            .map(|s| unicode_width::UnicodeWidthStr::width(s.text.as_str()))
            .sum::<usize>()
            <= 14
    }));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn buffer_by_name() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = std::env::temp_dir().join(format!("rim-bname-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let (a, b) = (dir.join("alpha.txt"), dir.join("alps.txt"));
    fs::write(&a, "a").unwrap();
    fs::write(&b, "b").unwrap();
    let mut e = Editor::open(a.clone()).unwrap();
    e.open_more(b.clone()).unwrap();
    feed(&mut e, ":b alps\n");
    assert_eq!(e.buf.id, 2);
    feed(&mut e, ":b alp\n");
    assert_eq!(e.msg(), "E93: More than one match for alp");
    // 'fileignorecase' is on only where file names ignore case.
    feed(&mut e, ":b ALPHA\n");
    if cfg!(any(target_os = "macos", windows)) {
        assert_eq!(e.buf.id, 1);
    } else {
        assert_eq!(
            (e.buf.id, e.msg()),
            (2, "E94: No matching buffer for ALPHA")
        );
    }
    feed(&mut e, &format!(":b {}\n", b.display()));
    assert_eq!(e.buf.id, 2);
    feed(&mut e, ":b nothing\n");
    assert_eq!(e.msg(), "E94: No matching buffer for nothing");
    fs::remove_dir_all(dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn equalalways_winheight_winwidth_and_the_least_sizes() {
    let narrow = |e: &mut Editor| e.buf.opts.winwidth = 1;
    let sizes = |e: &mut Editor, w: usize| {
        e.frame(w, 21);
        e.frame_rects()
            .iter()
            .map(|(_, r)| (r.w, r.h))
            .collect::<Vec<_>>()
    };
    // `noequalalways`: a split takes half of the window it splits, the others keep their size.
    let mut e = ed(&lines(30));
    narrow(&mut e);
    sizes(&mut e, 31);
    feed(&mut e, ":set noea\n:sp\n");
    assert_eq!(sizes(&mut e, 31), [(31, 10), (31, 10)]);
    feed(&mut e, ":sp\n");
    assert_eq!(sizes(&mut e, 31), [(31, 5), (31, 5), (31, 10)]);
    // Closing gives the room to the next window, the previous one for the last.
    feed(&mut e, "\x17c");
    assert_eq!(sizes(&mut e, 31), [(31, 10), (31, 10)]);
    feed(&mut e, "\x17j\x17c");
    assert_eq!(sizes(&mut e, 31), [(31, 20)]);
    feed(&mut e, ":vs\n");
    assert_eq!(sizes(&mut e, 31), [(15, 20), (15, 20)]);
    feed(&mut e, ":vs\n:set ea?\n");
    assert_eq!(e.msg(), "noequalalways");
    assert_eq!(sizes(&mut e, 31), [(7, 20), (7, 20), (15, 20)]);
    feed(&mut e, "\x17c");
    assert_eq!(sizes(&mut e, 31), [(15, 20), (15, 20)]);
    feed(&mut e, ":set ea\n:vs\n");
    assert_eq!(
        sizes(&mut e, 31).iter().map(|s| s.0).collect::<Vec<_>>(),
        [10, 10, 9]
    );
    // `winheight` and `winwidth` grow the window that is entered when others can give.
    let mut e = ed(&lines(30));
    sizes(&mut e, 40);
    feed(&mut e, ":set wh=12\n:sp\n:sp\n");
    // The window a split enters gets its 12 rows and the status row; the others give (recorded with Neovim: [13, 4, 3]).
    assert_eq!(sizes(&mut e, 40), [(40, 13), (40, 4), (40, 3)]);
    feed(&mut e, "\x17j");
    assert_eq!(sizes(&mut e, 40)[1].1, 13, "12 rows and the status row");
    feed(&mut e, "\x17j");
    assert_eq!(sizes(&mut e, 40)[2].1, 13);
    let mut e = ed(&lines(30));
    sizes(&mut e, 60);
    feed(&mut e, ":set wiw=40\n:vs\n");
    assert_eq!(
        sizes(&mut e, 60)[..2],
        [(40, 20), (19, 20)],
        "the window the split enters gets 40 columns"
    );
    feed(&mut e, "\x17l");
    assert_eq!(sizes(&mut e, 60)[..2], [(19, 20), (40, 20)]);
    // `winminheight` and `winminwidth` are what the others keep when one is made as big as it can be.
    let mut e = ed(&lines(30));
    narrow(&mut e);
    sizes(&mut e, 31);
    feed(&mut e, ":set wh=3 wmh=3\n:sp\n\x17_");
    assert_eq!(sizes(&mut e, 31), [(31, 16), (31, 4)]);
    feed(&mut e, ":set wmh=1 wiw=5 wmw=5\n:vs\n\x17|");
    // Neovim: a vertical split evens only the widths out, the heights stay (recorded: [[25,16],[5,16],[31,4]]).
    assert_eq!(sizes(&mut e, 31)[..2], [(25, 16), (5, 16)]);
    feed(&mut e, ":set wh=0\n");
    assert_eq!(e.msg(), "E487: Argument must be positive: wh=0");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn cedit_lastused_and_globs() {
    // `cedit` is the key of the command-line window, and may be none.
    let mut e = ed("a");
    feed(&mut e, ":set cedit=<C-G>\n:x\x06");
    assert!(e.cmdwin.is_none());
    feed(&mut e, "\x07");
    assert!(e.cmdwin.is_some());
    feed(&mut e, "\x03\x1b:set cedit=\n:x\x07");
    assert!(e.cmdwin.is_none());
    feed(&mut e, "\x1b:set cedit=bad\n");
    assert_eq!(e.msg(), "E474: Invalid argument: cedit=bad");
    feed(&mut e, ":set cedit?\n");
    assert_eq!(e.msg(), "  cedit=");
    // `lastused`: the buffers most recently left first, the current one on top.
    let dir = std::env::temp_dir().join(format!("rim-lastused-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let names = ["a.txt", "b.txt", "c.txt"].map(|n| dir.join(n));
    for n in &names {
        fs::write(n, "x").unwrap();
    }
    let mut e = Editor::open(names[0].clone()).unwrap();
    e.open_more(names[1].clone()).unwrap();
    e.open_more(names[2].clone()).unwrap();
    feed(&mut e, ":b 2\n:b 3\n:b 2\n");
    let order = |e: &Editor| {
        e.candidates("b ")
            .unwrap()
            .items
            .iter()
            .map(|n| n.rsplit('/').next().unwrap().to_string())
            .collect::<Vec<_>>()
    };
    assert_eq!(order(&e), ["a.txt", "b.txt", "c.txt"]);
    feed(&mut e, ":set wim=lastused\n");
    assert_eq!(order(&e), ["b.txt", "c.txt", "a.txt"]);
    feed(&mut e, ":b 1\n");
    assert_eq!(order(&e), ["a.txt", "b.txt", "c.txt"]);
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_click_in_a_rightleft_window_counts_from_its_right_edge() {
    use crate::keys::{MouseButton as B, MouseEvent, MouseEventKind as K};
    let ev = |kind, x: u16, y: u16| MouseEvent {
        kind,
        column: x,
        row: y,
        modifiers: KeyModifiers::NONE,
    };
    let mut e = ed("hello world\nsecond line");
    feed(&mut e, ":set rl nonu nornu\n");
    e.frame(30, 8);
    // `mouse_comp_pos`: the first char is at the right edge.
    let t = std::time::Instant::now();
    e.mouse(ev(K::Down(B::Left), 29, 0), t);
    e.mouse(ev(K::Up(B::Left), 29, 0), t);
    assert_eq!(pos(&e), (0, 0));
    e.mouse(
        ev(K::Down(B::Left), 25, 1),
        t + std::time::Duration::from_secs(2),
    );
    e.mouse(
        ev(K::Up(B::Left), 25, 1),
        t + std::time::Duration::from_secs(2),
    );
    assert_eq!(pos(&e), (1, 4));
    // The row is drawn from the right: what is typed shows there, and the cursor is mirrored with it.
    let f = e.frame(30, 8);
    assert_eq!(screen(&f)[0], format!("{}dlrow olleh", " ".repeat(19)));
    assert_eq!(e.frame(30, 8).cursor.0, 25);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn mouse_clicks_drags_wheel_and_windows() {
    use crate::keys::{MouseButton as B, MouseEvent, MouseEventKind as K};
    use std::time::{Duration, Instant};
    let t0 = Instant::now();
    let ev = |kind, x: u16, y: u16| MouseEvent {
        kind,
        column: x,
        row: y,
        modifiers: KeyModifiers::NONE,
    };
    let click = |e: &mut Editor, x, y, at: u64| {
        e.mouse(ev(K::Down(B::Left), x, y), t0 + Duration::from_millis(at));
        e.mouse(ev(K::Up(B::Left), x, y), t0 + Duration::from_millis(at));
    };
    let mut e = ed("hello world\nsecond line\nthird");
    e.frame(30, 8);
    // A click puts the cursor on the cell: past the gutter ("1 " is 2 cells wide here), past the end on the last char.
    click(&mut e, 2 + 4, 1, 0);
    assert_eq!(pos(&e), (1, 4));
    click(&mut e, 29, 0, 1000);
    assert_eq!(pos(&e), (0, 10));
    // Double click: the word; triple: the line.
    click(&mut e, 2 + 7, 0, 2000);
    click(&mut e, 2 + 7, 0, 2100);
    assert_eq!(
        (&e.mode, e.anchor, pos(&e)),
        (&Mode::Visual(VKind::Char), (0, 6), (0, 10))
    );
    e.mouse(ev(K::Down(B::Left), 9, 0), t0 + Duration::from_millis(2200));
    assert_eq!(
        (&e.mode, e.anchor.1, pos(&e).0),
        (&Mode::Visual(VKind::Line), 7, 0)
    );
    feed(&mut e, "\x1b");
    // Drag: selects characters; a plain click leaves Visual again.
    e.mouse(ev(K::Down(B::Left), 3, 0), t0 + Duration::from_millis(5000));
    e.mouse(ev(K::Drag(B::Left), 8, 1), t0 + Duration::from_millis(5001));
    e.mouse(ev(K::Up(B::Left), 8, 1), t0 + Duration::from_millis(5002));
    assert_eq!(
        (&e.mode, e.anchor, pos(&e)),
        (&Mode::Visual(VKind::Char), (0, 1), (1, 6))
    );
    click(&mut e, 5, 2, 9000);
    assert_eq!((&e.mode, pos(&e)), (&Mode::Normal, (2, 3)));
    // Insert mode: the click may land past the line end; `mouse` off does nothing.
    feed(&mut e, "i");
    click(&mut e, 29, 0, 12000);
    assert_eq!((&e.mode, pos(&e)), (&Mode::Insert, (0, 11)));
    feed(&mut e, "\x1b:set mouse=\n");
    click(&mut e, 4, 2, 15000);
    assert_eq!(pos(&e).0, 0);
    assert!(!e.mouse_enabled());
    feed(&mut e, ":set mouse=a\n:set mouse?\n");
    assert_eq!((e.msg(), e.mouse_enabled()), ("  mouse=a", true));
    feed(&mut e, ":set mouse=z\n");
    // (Typed at the hit-enter prompt of the message before: that one stays above, `wait_return` with `:`.)
    assert_eq!(e.msg(), "  mouse=a\nE539: Illegal character <z>: mouse=z");
    // The wheel scrolls `mousescroll` lines, and the cursor stays on screen.
    let mut e = ed(&lines(30));
    e.frame(30, 8);
    e.mouse(ev(K::ScrollDown, 5, 2), t0);
    assert_eq!(e.win.top, 3);
    e.mouse(ev(K::ScrollUp, 5, 2), t0);
    assert_eq!(e.win.top, 0);
    feed(&mut e, ":set mousescroll=ver:1\n");
    e.mouse(ev(K::ScrollDown, 5, 2), t0);
    assert_eq!(e.win.top, 1);
    feed(&mut e, ":set mousescroll=bad\n");
    assert_eq!(e.msg(), "E474: Unknown item 'bad': mousescroll=bad");
    // Windows: a click in another window enters it; the wheel scrolls the one under it.
    let mut e = ed(&lines(30));
    e.set_size(31, 8);
    feed(&mut e, ":vs\n");
    e.frame(31, 8);
    assert_eq!(e.window_ids().len(), 2);
    let other = e.window_ids()[1];
    // The window entered has 'winwidth' columns (20): the other one starts at column 21.
    click(&mut e, 25, 2, 0);
    assert_eq!((e.win.id, pos(&e).0), (other, 2));
    let first = e.window_ids()[0];
    e.mouse(ev(K::ScrollDown, 3, 2), t0);
    assert_eq!(e.with_window(first, |e| e.win.top), 3);
    assert_eq!(e.win.top, 0);
    // Dragging the bar between side by side windows, and a status row, resizes them.
    feed(&mut e, ":set ls=2\n");
    e.frame(31, 8);
    e.mouse(ev(K::Down(B::Left), 15, 2), t0);
    e.mouse(ev(K::Drag(B::Left), 10, 2), t0);
    e.mouse(ev(K::Up(B::Left), 10, 2), t0);
    assert!(e.frame(31, 8).cursor.0 > 10);
    assert_eq!(
        e.win_rects().iter().map(|(_, r)| r.w).collect::<Vec<_>>(),
        [10, 20]
    );
    // The drag left Visual mode, where `:` brings `'<,'>`, which `:split` does not take (E16, as in Neovim).
    feed(&mut e, "\x1b:sp\n");
    e.frame(31, 8);
    let top = e.win_rects()[1].1;
    let status_row = (top.y + top.h - 1) as u16;
    e.mouse(ev(K::Down(B::Left), 20, status_row), t0);
    e.mouse(ev(K::Drag(B::Left), 20, status_row + 1), t0);
    e.mouse(ev(K::Up(B::Left), 20, status_row + 1), t0);
    e.frame(31, 8);
    assert_eq!(e.win_rects()[1].1.h, top.h + 1);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn mouse_over_a_float_its_status_line_and_its_window_bar() {
    use crate::keys::{KeyModifiers, MouseButton as B, MouseEvent, MouseEventKind as K};
    use std::time::Instant;
    let ev = |kind, x: u16, y: u16| MouseEvent {
        kind,
        column: x,
        row: y,
        modifiers: KeyModifiers::NONE,
    };
    let click = |e: &mut Editor, x, y| {
        let t = Instant::now();
        e.mouse(ev(K::Down(B::Left), x, y), t);
        e.mouse(ev(K::Up(B::Left), x, y), t);
    };
    let mut e = ed("one\ntwo\nthree\nfour\nfive\nsix\nseven\neight\nnine\nten");
    let _ = e.frame(40, 12);
    script(
        &mut e,
        &[
            "set mouse=a nonu norelativenumber nosc laststatus=2",
            "let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 20})",
            "call win_execute(w, 'setlocal winbar=BAR statusline=%l:%c')",
        ],
    );
    let _ = e.frame(40, 12);
    let w = e.floats[0];
    // A click on the text enters the float and puts the cursor there; getmousepos() counts its border and window bar.
    click(&mut e, 11, 3);
    let _ = e.frame(40, 12);
    assert_eq!(e.win.id, w);
    assert_eq!((e.win.line, e.win.col), (0, 1));
    assert_eq!(
        script(
            &mut e,
            &[
                "echo json_encode([getmousepos().winid, getmousepos().winrow, getmousepos().wincol, getmousepos().line, getmousepos().column])"
            ]
        ),
        format!("[{w}, 2, 2, 1, 2]")
    );
    // screenrow() and screencol() are the cells in the float's grid, not on the screen.
    assert_eq!(
        script(
            &mut e,
            &[
                "echo json_encode([screenrow(), screencol(), screenpos(win_getid(), 1, 1).row, screenpos(win_getid(), 1, 1).col])"
            ]
        ),
        "[2, 2, 4, 11]"
    );
    // The status line under the text keeps its row when 'laststatus' changes.
    assert_eq!(
        script(&mut e, &["echo getwininfo(w)[0].status_height"]),
        "1"
    );
    script(&mut e, &["set laststatus=0"]);
    assert_eq!(
        script(&mut e, &["echo getwininfo(w)[0].status_height"]),
        "0"
    );
    script(&mut e, &["set laststatus=3"]);
    assert_eq!(
        script(&mut e, &["echo getwininfo(w)[0].status_height"]),
        "0"
    );
    script(&mut e, &["set laststatus=1"]);
    assert_eq!(
        script(&mut e, &["echo getwininfo(w)[0].status_height"]),
        "1"
    );
    let _ = e.frame(40, 12);
    // A right click on the status line of the current float opens no pop-up menu: the pointer is below its text, so it
    // scrolls by one row and a Visual area starts in it; a wheel over it scrolls the float.
    let top = e.with_window(w, |e| e.win.top);
    e.mouse(ev(K::Down(B::Right), 11, 7), Instant::now());
    assert!(e.popup.is_none());
    assert_eq!(e.with_window(w, |e| e.win.top), top + 1);
    assert!(matches!(e.mode, Mode::Visual(VKind::Char)));
    e.mouse(ev(K::ScrollDown, 11, 7), Instant::now());
    assert!(e.with_window(w, |e| e.win.top) > top + 1);
    // A click on the window bar runs its `%@func@` without entering the float.
    script(
        &mut e,
        &[
            "let g:clicked = []",
            "function! Cb(...) abort\n  call add(g:clicked, 1)\nendfunction",
        ],
    );
    script(&mut e, &["call win_execute(w, 'setlocal winbar=x%@Cb@yy')"]);
    let _ = e.frame(40, 12);
    click(&mut e, 1, 0);
    click(&mut e, 11, 2);
    assert_ne!(e.win.id, w);
    assert_eq!(
        script(&mut e, &["echo g:clicked nvim_win_get_height(w)"]),
        "[1] 5"
    );
    // A float that cannot be focused lets the click through to the window under it.
    script(
        &mut e,
        &[
            "call nvim_win_set_config(w, {'relative': 'editor', 'row': 2, 'col': 10, 'focusable': v:false})",
        ],
    );
    let _ = e.frame(40, 12);
    click(&mut e, 11, 3);
    assert_eq!(
        script(&mut e, &["echo getmousepos().winid win_getid()"]),
        "1000 1000"
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn right_click_on_a_float_status_line_goes_to_the_current_window() {
    use crate::keys::{KeyModifiers, MouseButton as B, MouseEvent, MouseEventKind as K};
    use std::time::Instant;
    let ev = |kind, x: u16, y: u16| MouseEvent {
        kind,
        column: x,
        row: y,
        modifiers: KeyModifiers::NONE,
    };
    let click = |e: &mut Editor, kind, x, y| e.mouse(ev(kind, x, y), Instant::now());
    let text: String = (1..=20)
        .map(|i| format!("L{i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let mut e = ed(&text);
    let _ = e.frame(60, 12);
    script(
        &mut e,
        &[
            "set mouse=a nonu norelativenumber nosc laststatus=2 hidden",
            "let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 5, 'width': 30})",
            "call win_execute(w, 'setlocal winbar=BAR statusline=STAT')",
        ],
    );
    let _ = e.frame(60, 12);
    // The pointer is taken relative to the current window (row 7 of its text, column 11), which is below its rows: it
    // scrolls like a drag past its edge; a Visual area starts at the old cursor, the cursor past the end of the line.
    click(&mut e, K::Down(B::Right), 11, 7);
    assert_eq!(
        script(&mut e, &["echo mode() getpos('.')[1:2] getpos('v')[1:2]"]),
        "v [8, 3] [1, 1]"
    );
    // A drag after the press keeps the anchor and moves the cursor.
    click(&mut e, K::Drag(B::Right), 10, 7);
    assert_eq!(
        script(&mut e, &["echo mode() getpos('.')[1:2] getpos('v')[1:2]"]),
        "v [8, 3] [1, 1]"
    );
    // In Visual mode the closer side of the area moves: an anchor at line 9, the cursor at line 1, a click at line 8.
    feed(&mut e, "\x1b");
    script(&mut e, &["call cursor(9, 1)"]);
    let _ = feed(&mut e, "vgg");
    click(&mut e, K::Down(B::Right), 11, 7);
    assert_eq!(
        script(&mut e, &["echo mode() getpos('.')[1:2] getpos('v')[1:2]"]),
        "v [8, 3] [1, 1]"
    );
    // `'mouse'` without `v`: no Visual mode, the cursor on the last char of the line.
    feed(&mut e, "\x1b");
    script(&mut e, &["set mouse=n", "call cursor(1, 1)"]);
    click(&mut e, K::Down(B::Right), 11, 7);
    assert_eq!(
        script(&mut e, &["echo mode() getpos('.')[1:2]"]),
        "n [8, 2]"
    );
    // A drag without a press is nothing; a Visual area with `'mouse'` without `v` is left alone.
    feed(&mut e, "\x1b");
    script(&mut e, &["set mouse=a", "call cursor(1, 1)"]);
    click(&mut e, K::Drag(B::Right), 11, 7);
    assert_eq!(
        script(&mut e, &["echo mode() getpos('.')[1:2]"]),
        "n [1, 1]"
    );
    feed(&mut e, "v");
    script(&mut e, &["set mouse=n"]);
    click(&mut e, K::Down(B::Right), 11, 7);
    assert_eq!(
        script(&mut e, &["echo mode() getpos('.')[1:2]"]),
        "v [1, 1]"
    );
    // In Insert mode the right click moves the cursor (past the end of the line); with no `v` in `'mouse'` no Visual area.
    feed(&mut e, "\x1b");
    script(&mut e, &["set mouse=i", "call cursor(1, 1)"]);
    let _ = feed(&mut e, "i");
    click(&mut e, K::Down(B::Right), 11, 7);
    assert_eq!(
        script(&mut e, &["echo mode() getpos('.')[1:2]"]),
        "i [8, 3]"
    );
    // A right click in command-line mode is nothing here.
    feed(&mut e, "\x1b:");
    click(&mut e, K::Down(B::Right), 11, 7);
    assert!(matches!(e.mode, Mode::Command(_)));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn mouse_in_hit_enter_and_the_completion_menu() {
    use crate::keys::{MouseButton as B, MouseEvent, MouseEventKind as K};
    use std::time::Instant;
    let ev = |kind, x: u16, y: u16| MouseEvent {
        kind,
        column: x,
        row: y,
        modifiers: KeyModifiers::NONE,
    };
    let mut e = ed("a");
    // A click answers the hit-enter prompt, when `mouse` has `r`.
    e.info("one\ntwo");
    e.frame(30, 8);
    e.mouse(ev(K::Down(B::Left), 3, 3), Instant::now());
    assert_eq!(
        e.msg(),
        "two\none".split('\n').rev().collect::<Vec<_>>().join("\n"),
        "not without `r`"
    );
    feed(&mut e, ":set mouse=nvir\n");
    e.info("one\ntwo");
    e.frame(30, 8);
    e.mouse(ev(K::Down(B::Left), 3, 3), Instant::now());
    assert_eq!(e.msg(), "");
    // The command line: a click moves the cursor in it.
    feed(&mut e, ":set mouse=a\n:abcdef");
    e.frame(30, 8);
    e.mouse(ev(K::Down(B::Left), 3, 7), Instant::now());
    assert_eq!(line(&e), ("abcdef".into(), 2));
    // The menu: a click on an item completes with it, the wheel moves the selection.
    press(&mut e, KeyCode::End);
    feed(&mut e, "\x15s");
    press(&mut e, KeyCode::Tab);
    let f = e.frame(30, 12);
    let row = f
        .rows
        .iter()
        .position(|r| r.iter().any(|s| s.text.contains("split")))
        .unwrap();
    e.mouse(ev(K::ScrollDown, 4, row as u16), Instant::now());
    assert_eq!(line(&e).0, "set");
    e.mouse(ev(K::ScrollUp, 4, row as u16), Instant::now());
    assert_eq!(line(&e).0, "saveas");
    e.frame(30, 12);
    e.mouse(ev(K::Down(B::Left), 4, row as u16), Instant::now());
    assert_eq!((line(&e).0.as_str(), e.wild.is_none()), ("split", true));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn winheight_applies_to_every_way_of_entering_a_window() {
    let heights = |e: &mut Editor| {
        e.frame(40, 21);
        e.win_rects().iter().map(|(_, r)| r.h).collect::<Vec<_>>()
    };
    let mut e = ed(&lines(30));
    heights(&mut e);
    feed(&mut e, ":sp\n:sp\n:set wh=12\n");
    // Recorded with Neovim (20 rows): the window that is current is made 12 rows high now, the others give what they can.
    assert_eq!(heights(&mut e), [13, 2, 5]);
    // `:q` leaves the window: the one entered gets its rows.
    feed(&mut e, ":q\n");
    assert!(heights(&mut e)[0] >= 13 || heights(&mut e).len() == 2);
    let h = heights(&mut e);
    assert_eq!(h.iter().sum::<usize>(), 20);
    assert!(h[0] >= 13, "{h:?}");
    // The command line window, left with Enter, too.
    let mut e = ed(&lines(30));
    heights(&mut e);
    feed(&mut e, ":sp\n:set wh=12\n");
    feed(&mut e, "q:\x1b");
    feed(&mut e, ":q\n");
    assert!(heights(&mut e)[0] >= 13);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn fuzzy_completion_orders_by_score_and_drags_clamp_at_the_minimum() {
    use crate::keys::{MouseButton as B, MouseEvent, MouseEventKind as K};
    // The better match comes first: a start of word beats letters spread out.
    let mut e = ed("a");
    feed(&mut e, ":set wop=fuzzy\n");
    let items = |e: &Editor, l: &str| e.candidates(l).map(|c| c.items).unwrap_or_default();
    let got = items(&e, "undl");
    assert_eq!(got.first().map(String::as_str), Some("undolist"), "{got:?}");
    let got = items(&e, "set tw");
    assert!(
        !got.is_empty() && got.iter().all(|o| o.chars().any(|c| c == 'w')),
        "{got:?}"
    );
    let got = items(&e, "set smc");
    assert_eq!(
        got.first().map(String::as_str),
        Some("smartcase"),
        "{got:?}"
    );
    assert!(items(&e, "qqqq").is_empty());
    // A drag of a status row to the far end or past the top stops at the least size.
    let ev = |kind, x: u16, y: u16| MouseEvent {
        kind,
        column: x,
        row: y,
        modifiers: KeyModifiers::NONE,
    };
    let t = std::time::Instant::now();
    let mut e = ed(&lines(30));
    e.frame(31, 21);
    feed(&mut e, ":set ls=2\n:sp\n");
    e.frame(31, 21);
    let first = e.win_rects()[0].1;
    let status = (first.y + first.h - 1) as u16;
    e.mouse(ev(K::Down(B::Left), 3, status), t);
    e.mouse(ev(K::Drag(B::Left), 3, 200), t);
    e.mouse(ev(K::Up(B::Left), 3, 200), t);
    e.frame(31, 21);
    let r = e.win_rects();
    assert_eq!(
        (r[0].1.h, r[1].1.h),
        (18, 2),
        "the other window keeps two rows"
    );
    e.mouse(ev(K::Down(B::Left), 3, 17), t);
    e.mouse(ev(K::Drag(B::Left), 3, 0), t);
    e.mouse(ev(K::Up(B::Left), 3, 0), t);
    e.frame(31, 21);
    assert_eq!(e.win_rects()[0].1.h, 2, "and so does the one dragged up");
    // A drag that starts on a text cell and a click with nothing under it do not resize.
    let before = e.win_rects();
    e.mouse(ev(K::Drag(B::Left), 3, 10), t);
    e.mouse(ev(K::Down(B::Left), 3, 60), t);
    assert_eq!(e.win_rects(), before);
}

/// Runs the command lines and returns the message the last one left.
pub(super) fn script(e: &mut Editor, cmds: &[&str]) -> String {
    for c in cmds {
        // A command that says nothing must not show the message of the one before.
        e.msgs.clear();
        e.command(c);
    }
    e.msg().to_string()
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn let_sets_variables_in_their_scopes() {
    let mut e = ed("a");
    assert_eq!(
        script(&mut e, &["let x = 1", "let g:y = 'a'", "echo x g:y"]),
        "1 a"
    );
    assert_eq!(script(&mut e, &["let x += 4", "echo x"]), "5");
    assert_eq!(
        script(
            &mut e,
            &[
                "let x -= 1",
                "let x *= 6",
                "let x /= 4",
                "let x %= 4",
                "echo x"
            ]
        ),
        "2"
    );
    assert_eq!(
        script(
            &mut e,
            &["let s = 'a'", "let s .= 'b'", "let s ..= 'c'", "echo s"]
        ),
        "abc"
    );
    assert_eq!(
        script(&mut e, &["let x = 1 + 2", "let y = x * 2", "echo y"]),
        "6"
    );
    // `b:` goes with the buffer, `w:` with the window, `v:` is read-only.
    assert_eq!(
        script(&mut e, &["let b:v = 2", "let w:v = 3", "echo b:v w:v"]),
        "2 3"
    );
    assert_eq!(
        script(&mut e, &["enew", "echo b:v"]),
        "E121: Undefined variable: b:v"
    );
    assert_eq!(
        script(&mut e, &["let v:x = 1"]),
        "E461: Illegal variable name: v:x"
    );
    assert_eq!(
        script(&mut e, &["echo nosuch"]),
        "E121: Undefined variable: nosuch"
    );
    // Showing: one variable, or all the global ones.
    assert_eq!(script(&mut e, &["let x"]), format!("{:<22}#3", "x"));
    assert_eq!(script(&mut e, &["let s"]), format!("{:<23}abc", "s"));
    assert!(script(&mut e, &["let"]).starts_with("s "));
    // Expressions see them.
    assert_eq!(e.eval_text("x + 1").unwrap(), "4");
    assert!(script(&mut e, &["let x"]).contains("#3"));
    assert_eq!(
        script(&mut e, &["unlet x", "echo x"]),
        "E121: Undefined variable: x"
    );
    assert_eq!(
        script(&mut e, &["unlet x"]),
        "E108: No such variable: \"x\""
    );
    assert_eq!(
        script(&mut e, &["unlet! x s", "echo s"]),
        "E121: Undefined variable: s"
    );
    assert_eq!(
        script(
            &mut e,
            &[
                "echo exists('s') exists('g:s') exists('&ts') exists('*len') exists('$HOME') exists('@a') exists('nosuch')"
            ]
        ),
        "0 0 1 1 1 0 0"
    );
    assert_eq!(script(&mut e, &["unlet"]), "E471: Argument required");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn lists_and_dictionaries_are_shared_by_reference() {
    let mut e = ed("a");
    assert_eq!(
        script(
            &mut e,
            &["let a = [1, 2]", "let b = a", "call add(b, 3)", "echo a"]
        ),
        "[1, 2, 3]"
    );
    assert_eq!(
        script(&mut e, &["let c = copy(a)", "call add(c, 4)", "echo a c"]),
        "[1, 2, 3] [1, 2, 3, 4]"
    );
    assert_eq!(
        script(&mut e, &["echo a is b a is c a == [1, 2, 3] a isnot c"]),
        "1 0 1 1"
    );
    assert_eq!(
        script(&mut e, &["let a[0] = 9", "let a[-1] = 8", "echo b"]),
        "[9, 2, 8]"
    );
    assert_eq!(
        script(&mut e, &["let a[1:2] = [7, 6]", "echo a"]),
        "[9, 7, 6]"
    );
    assert_eq!(
        script(&mut e, &["let a[1:2] = [7]"]),
        "E711: List value has not enough items"
    );
    assert_eq!(
        script(&mut e, &["let a[1:1] = [7, 8]"]),
        "E710: List value has more items than target"
    );
    assert_eq!(
        script(&mut e, &["let a[5] = 1"]),
        "E684: List index out of range: 5"
    );
    assert_eq!(script(&mut e, &["let a += [1]", "echo b"]), "[9, 7, 6, 1]");
    assert_eq!(script(&mut e, &["let [p, q] = [1, 2]", "echo p q"]), "1 2");
    assert_eq!(
        script(&mut e, &["let [h; t] = [1, 2, 3]", "echo h t"]),
        "1 [2, 3]"
    );
    assert_eq!(
        script(&mut e, &["let [h, i] = [1]"]),
        "E688: More targets than List items"
    );
    assert_eq!(
        script(&mut e, &["let [h] = [1, 2]"]),
        "E687: Less targets than List items"
    );
    assert_eq!(script(&mut e, &["let [h] = 1"]), "E714: List required");
    assert_eq!(
        script(
            &mut e,
            &[
                "let d = {'a': 1, 'b': 2}",
                "let e2 = d",
                "let e2.c = 3",
                "echo d"
            ]
        ),
        "{'a': 1, 'b': 2, 'c': 3}"
    );
    assert_eq!(script(&mut e, &["echo d.a d['b'] d.c"]), "1 2 3");
    assert_eq!(
        script(&mut e, &["let d['a'] += 10", "let d.b .= 'x'", "echo d"]),
        "{'a': 11, 'b': '2x', 'c': 3}"
    );
    assert_eq!(
        script(&mut e, &["echo d.zz"]),
        "E716: Key not present in Dictionary: \"zz\""
    );
    assert_eq!(
        script(&mut e, &["echo #{x: 1, y-z: 'q', 3: 4}"]),
        "{'3': 4, 'x': 1, 'y-z': 'q'}"
    );
    assert_eq!(
        script(&mut e, &["echo {'a': 1} == {'a': 1} {'a': 1} != {'a': 2}"]),
        "1 1"
    );
    assert_eq!(
        script(&mut e, &["echo {} < {}"]),
        "E736: Invalid operation for Dictionary"
    );
    assert_eq!(
        script(&mut e, &["echo {} == 1"]),
        "E735: Can only compare Dictionary with Dictionary"
    );
    assert_eq!(
        script(&mut e, &["echo {} + 1"]),
        "E728: Using a Dictionary as a Number"
    );
    assert_eq!(
        script(&mut e, &["echo {} . 'a'"]),
        "E731: Using a Dictionary as a String"
    );
    // `.` is a concatenation unless the left side is a Dictionary.
    assert_eq!(
        script(&mut e, &["let k = 'v'", "let t = 'a' . k", "echo t"]),
        "av"
    );
    assert_eq!(script(&mut e, &["let t = 'a'", "echo t.k"]), "av");
    assert_eq!(
        script(&mut e, &["unlet d.a", "unlet d['b']", "echo d"]),
        "{'c': 3}"
    );
    assert_eq!(
        script(&mut e, &["unlet d.a"]),
        "E716: Key not present in Dictionary: \"a\""
    );
    assert_eq!(script(&mut e, &["unlet! d.a"]), "");
    assert_eq!(
        script(
            &mut e,
            &[
                "let l = [1, 2, 3, 4]",
                "unlet l[0]",
                "unlet l[1:2]",
                "echo l"
            ]
        ),
        "[2]"
    );
    assert_eq!(
        script(&mut e, &["unlet l[3]"]),
        "E684: List index out of range: 3"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn cycles_print_and_copy() {
    let mut e = ed("a");
    assert_eq!(
        script(&mut e, &["let a = []", "call add(a, a)", "echo a"]),
        "[[...@0]]"
    );
    assert_eq!(
        script(&mut e, &["let d = {}", "let d.me = d", "echo d"]),
        "{'me': {...@0}}"
    );
    assert_eq!(
        script(&mut e, &["let b = deepcopy(a)", "echo b is b[0] b is a"]),
        "1 0"
    );
    assert_eq!(
        script(&mut e, &["echo deepcopy(a, 1)"]),
        "E698: Variable nested too deep for making a copy\n[]"
    );
    assert_eq!(
        script(
            &mut e,
            &[
                "let x = [[1], [1]]",
                "let y = deepcopy(x)",
                "call add(y[0], 2)",
                "echo x y"
            ]
        ),
        "[[1], [1]] [[1, 2], [1]]"
    );
    // Nothing keeps a cycle alive once its names are gone; collecting it must not touch the rest.
    assert_eq!(
        script(&mut e, &["unlet a d", "echo garbagecollect()", "echo b"]),
        "[[...@0]]"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn let_alone_lists_every_scope_in_order() {
    let mut e = ed("a");
    let out = script(
        &mut e,
        &[
            "let g:a = 1",
            "let b:x = 2",
            "let w:y = 3",
            "let t:z = 4",
            "let",
        ],
    );
    let rows: Vec<&str> = out.lines().collect();
    let at = |prefix: &str| {
        rows.iter()
            .position(|r| r.starts_with(prefix))
            .unwrap_or(usize::MAX)
    };
    // `list_glob_vars`, `list_buf_vars`, `list_win_vars`, `list_tab_vars`, then `list_vim_vars` (a typed line has no `s:`).
    assert!(
        at("a ") < at("b:x")
            && at("b:x") < at("w:y")
            && at("w:y") < at("t:z")
            && at("t:z") < at("v:version"),
        "{out}"
    );
    assert!(
        rows.iter()
            .any(|r| r.starts_with("v:version") && r.ends_with("#801")),
        "{out}"
    );
    // A `v:` String that was never set is not listed.
    assert_eq!(at("v:errmsg"), usize::MAX, "{out}");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn let_sets_options_and_registers() {
    let mut e = ed("a");
    assert_eq!(
        script(&mut e, &["let &ts = 8", "echo &ts &l:tabstop &g:tabstop"]),
        "8 8 8"
    );
    assert_eq!(
        script(
            &mut e,
            &["let &et = 1", "echo &expandtab", "let &et = 0", "echo &et"]
        ),
        "0"
    );
    assert_eq!(script(&mut e, &["let &ts += 1", "echo &ts"]), "9");
    assert_eq!(
        script(&mut e, &["let &nosuch = 1"]),
        "E355: Unknown option: nosuch"
    );
    assert_eq!(script(&mut e, &["let @a = 'hi'", "echo @a"]), "hi");
    assert_eq!(
        e.regs.peek('a').map(|r| r.kind),
        Some(super::registers::RegKind::Char)
    );
    script(&mut e, &["let @b = \"x\\n\"", "let @b .= 'y'"]);
    assert_eq!(
        e.regs.peek('b').map(|r| (r.text.clone(), r.kind)),
        Some(("x\ny".into(), super::registers::RegKind::Char))
    );
    assert_eq!(
        script(&mut e, &["let @\u{1} = 'x'"]),
        "E354: Invalid register name: '^A'"
    );
    assert_eq!(
        script(
            &mut e,
            &[
                "let $RIM_LET_TEST = 'x'",
                "echo $RIM_LET_TEST exists('$RIM_LET_TEST')"
            ]
        ),
        "x 1"
    );
    assert_eq!(
        script(&mut e, &["let $RIM_LET_TEST .= 'y'", "echo $RIM_LET_TEST"]),
        "xy"
    );
    assert_eq!(
        script(
            &mut e,
            &["unlet $RIM_LET_TEST", "echo exists('$RIM_LET_TEST')"]
        ),
        "0"
    );
    assert_eq!(
        script(&mut e, &["let 1 = 2"]),
        "E121: Undefined variable: 1\nE488: Trailing characters: = 2"
    );
}

/// The message row translates control characters (`msg_outtrans` for `:echomsg`, `msg_multiline` for the
/// others) and `:messages` shows the remembered raw text in the multiline form.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn messages_translate_control_characters() {
    let mut e = ed("x");
    e.command("echomsg \"a\\nb\\tc\\x08d\\re\\x7f\"");
    assert_eq!(e.msg(), "a^@b^Ic^Hd^Me^?");
    assert!(!e.msgs.hit_enter);
    e.command("echo \"a\\tb\\x08c\\x07\"");
    assert_eq!(e.msg(), "a\tb^Hc");
    e.command("echo \"a\\nb\"");
    assert_eq!(e.msg(), "a\nb");
    assert!(e.msgs.hit_enter);
    e.msgs.clear_history();
    e.command("echomsg \"a\\nb\\tc\\x08\"");
    assert_eq!(e.msgs.list().0, "a\nb\tc^H");
}

/// `get_mode` gives `r` while `wait_return` waits (`MODE_HITRETURN`): a timer that fires at the hit-enter prompt reads it, one after
/// a message that fits its row does not. Recorded through `tools/nvim_ui.py` at 40x8 (a timer of 50 ms, or of 600 ms with `G`
/// typed at `-- More --`, then Enter): `['r', 'r', 'r']`, `['n', 'n', 'n']`, `['r', 'r', 'r']`.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_timer_at_the_hit_enter_prompt_reads_mode_r() {
    let cases: &[(&str, &[&str], &str)] = &[
        (
            ":call timer_start(50, 'F') | echo \"a\\nb\"\n",
            &[],
            "['r', 'r', 'r']",
        ),
        (
            ":call timer_start(50, 'F') | echo 'a'\n",
            &[],
            "['n', 'n', 'n']",
        ),
        (
            ":call timer_start(600, 'F') | echo join(range(40), \"\\n\")\n",
            &["G"],
            "['r', 'r', 'r']",
        ),
    ];
    for (cmd, keys, want) in cases {
        let mut e = ed("x");
        e.command("let g:log = []");
        e.command("func F(t)\nlet g:log += [mode(1), nvim_get_mode().mode, mode()]\nendfunc");
        e.frame(40, 8);
        feed(&mut e, cmd);
        e.frame(40, 8);
        for k in *keys {
            feed(&mut e, k);
            e.frame(40, 8);
        }
        e.advance_timers(std::time::Duration::from_millis(600));
        feed(&mut e, "\n");
        assert_eq!(e.eval_to_string("string(g:log)").unwrap(), *want, "{cmd}");
    }
}

/// The messages of one typed command line go below each other and wait for a key (`msg_scroll`), the next
/// command line starts again.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn messages_of_a_command_line_stack_and_wait_for_a_key() {
    let mut e = ed("x");
    e.command("echom \"ciao\" | echom \"ciao\" | echom \"ciao\"");
    assert_eq!((e.msg(), e.msgs.hit_enter), ("ciao\nciao\nciao", true));
    assert_eq!(e.msgs.list().0, "ciao\nciao\nciao");
    e.command("echo 1");
    assert_eq!((e.msg(), e.msgs.hit_enter), ("1", false));
    e.command("echo 1 | echo 2 | echon 3 | echon 4 | echo 5");
    assert_eq!((e.msg(), e.msgs.hit_enter), ("1\n234\n5", true));
    e.command("echom 'a' | echo 'b' | echoerr 'c'");
    // Each message keeps its own colour.
    assert_eq!(e.msg(), "a\nb\nc");
    let lv = |i| e.msgs.line_level(i);
    assert_eq!(
        (lv(0), lv(1), lv(2)),
        (
            super::messages::Level::Info,
            super::messages::Level::Info,
            super::messages::Level::Error
        )
    );
    // An empty `:echo` shows nothing new, and clears the row only when nothing was shown before.
    e.command("echo 'x' | echo");
    assert_eq!(e.msg(), "x");
    e.command("echo");
    assert_eq!(e.msg(), "");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn echo_execute_and_call() {
    let mut e = ed("one\ntwo");
    assert_eq!(
        script(&mut e, &["echo 'a' 1 ([1, 'b']) 1.5"]),
        "a 1 [1, 'b'] 1.5"
    );
    assert_eq!(script(&mut e, &["echon 'a' 1"]), "a1");
    assert_eq!(script(&mut e, &["echo"]), "");
    assert_eq!(
        script(&mut e, &["echo 1 +"]),
        "E15: Invalid expression: \"1 +\""
    );
    // `:echo` stays out of `:messages`, `:echomsg` and `:echoerr` do not.
    e.msgs.clear_history();
    script(&mut e, &["echo 'plain'", "echon 'plain'"]);
    assert_eq!(e.msgs.list().0, "");
    script(&mut e, &["echomsg 'kept' 2"]);
    assert_eq!(
        (e.msgs.list().0, e.msgs.level()),
        ("kept 2".into(), super::messages::Level::Info)
    );
    script(&mut e, &["echoerr 'bad'"]);
    assert_eq!(
        (e.msg(), e.msgs.level()),
        ("bad", super::messages::Level::Error)
    );
    assert_eq!(e.msgs.list().0, "kept 2\nbad");
    // `:execute` runs the text of its values as a command.
    assert_eq!(script(&mut e, &["execute 'let z = ' . 5", "echo z"]), "5");
    assert_eq!(script(&mut e, &["execute 'let' 'w = 1'", "echo w"]), "1");
    assert_eq!(
        script(&mut e, &["execute 'nosuchcmd'"]),
        "E492: Not an editor command: nosuchcmd"
    );
    assert_eq!(
        script(&mut e, &["execute [1]"]),
        "E730: Using a List as a String"
    );
    assert!(!e.command("execute 'quit'"));
    // `:call` evaluates a function call and drops the value.
    let mut e = ed("a");
    assert_eq!(
        script(
            &mut e,
            &["let l = []", "call add(l, 1)", "call add(l, 2)", "echo l"]
        ),
        "[1, 2]"
    );
    assert_eq!(script(&mut e, &["call 5"]), "E129: Function name required");
    assert_eq!(
        script(&mut e, &["call nosuch()"]),
        "E117: Unknown function: nosuch"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn container_functions_and_value_kinds() {
    let mut e = ed("a");
    let mut ev = |src: &str| {
        // An error a function gives does not fail the expression (`emsg()`): it is what the redirection got.
        e.msgs.redir = Some(String::new());
        let v = e.eval_text(src);
        let errs = e.msgs.redir.take().unwrap_or_default();
        match v {
            Err(m) => format!("!{m}"),
            Ok(_) if !errs.is_empty() => {
                format!("!{}", errs.trim_start_matches('\n').replace('\n', " | "))
            }
            Ok(v) => v,
        }
    };
    let table: &[(&str, &str)] = &[
        ("string(v:true)", "v:true"),
        ("string(v:false)", "v:false"),
        ("string(v:null)", "v:null"),
        ("v:true+1", "2"),
        ("v:null+1", "1"),
        ("v:true == 1", "1"),
        ("v:false is 0", "0"),
        ("v:true is v:true", "1"),
        ("1 is 1", "1"),
        ("1 is '1'", "0"),
        ("'a' is 'a'", "1"),
        ("1.5 is 1.5", "1"),
        ("'a' isnot# 'A'", "1"),
        ("[1] is [1]", "0"),
        ("map([], 'x')", ""),
        ("type(1).type('')", "01"),
        ("type([])", "3"),
        ("type({})", "4"),
        ("type(1.0)", "5"),
        ("type(v:true)", "6"),
        ("type(v:null)", "7"),
        ("len({'a': 1})", "1"),
        ("empty({})", "1"),
        ("empty({'a': 1})", "0"),
        ("empty(v:null)", "1"),
        ("empty(v:false)", "1"),
        ("empty(v:true)", "0"),
        ("sort(keys({'b': 1, 'a': 2}))", "a\nb"),
        ("sort(values({'b': 1, 'a': 2}))", "1\n2"),
        (
            "string(sort(items({'b': 1, 'a': 2})))",
            "[['a', 2], ['b', 1]]",
        ),
        ("keys([])", "!E1206: Dictionary required for argument 1"),
        ("has_key({'a': 1}, 'a')", "1"),
        ("has_key({'a': 1}, 'b')", "0"),
        (
            "has_key([], 'b')",
            "!E1206: Dictionary required for argument 1",
        ),
        ("get({'a': 1}, 'a')", "1"),
        ("get({'a': 1}, 'b', 'd')", "d"),
        ("get({'a': 1}, 'b')", "0"),
        (
            "get(1, 2)",
            "!E896: Argument of get() must be a List, Dictionary or Blob",
        ),
        ("min({'a': 3, 'b': 1})", "1"),
        ("max({'a': 3, 'b': 1})", "3"),
        (
            "min(1)",
            "!E712: Argument of min() must be a List or Dictionary",
        ),
        ("string(remove([1, 2, 3], 1))", "2"),
        ("string(remove([1, 2, 3], -1))", "3"),
        ("string(remove([1, 2, 3, 4], 1, 2))", "[2, 3]"),
        ("remove([1], 5)", "!E684: List index out of range: 5"),
        ("remove([1, 2, 3], 2, 1)", "!E16: Invalid range"),
        ("remove({'a': 1}, 'a')", "1"),
        (
            "remove({'a': 1}, 'b')",
            "!E716: Key not present in Dictionary: \"b\"",
        ),
        (
            "remove(1, 1)",
            "!E896: Argument of remove() must be a List, Dictionary or Blob",
        ),
        ("string(insert([2, 3], 1))", "[1, 2, 3]"),
        ("string(insert([1, 3], 2, 1))", "[1, 2, 3]"),
        ("string(insert([1], 2, -1))", "[2, 1]"),
        ("string(insert([1], 2, 1))", "[1, 2]"),
        ("insert([1], 2, 5)", "!E684: List index out of range: 5"),
        (
            "insert(1, 2)",
            "!E899: Argument of insert() must be a List or Blob",
        ),
        ("add(1, 2)", "!E897: List or Blob required"),
        ("string(extend([1], [2, 3]))", "[1, 2, 3]"),
        ("string(extend([1, 4], [2, 3], 1))", "[1, 2, 3, 4]"),
        (
            "string(extend({'a': 1}, {'a': 2, 'b': 3}))",
            "{'a': 2, 'b': 3}",
        ),
        (
            "string(extend({'a': 1}, {'a': 2, 'b': 3}, 'keep'))",
            "{'a': 1, 'b': 3}",
        ),
        (
            "extend({'a': 1}, {'a': 2}, 'error')",
            "!E737: Key already exists: a",
        ),
        ("extend({}, {}, 'x')", "!E475: Invalid argument: x"),
        (
            "extend([1], {})",
            "!E712: Argument of extend() must be a List or Dictionary",
        ),
        (
            "extend({}, [1])",
            "!E712: Argument of extend() must be a List or Dictionary",
        ),
        (
            "extend(1, 1)",
            "!E712: Argument of extend() must be a List or Dictionary",
        ),
        ("count([1, 2, 1], 1)", "2"),
        ("count(['a', 'A'], 'a')", "1"),
        ("count(['a', 'A'], 'a', 1)", "2"),
        ("count({'x': 1, 'y': 1}, 1)", "2"),
        ("count('abab', 'ab')", "2"),
        ("count('aA', 'a', 1)", "2"),
        ("count('abc', '')", "0"),
        (
            "count(1, 1)",
            "!E706: Argument of count() must be a List, String or Dictionary",
        ),
        ("string(uniq([1, 1, 2, 2, 1]))", "[1, 2, 1]"),
        ("string(flatten([1, [2, [3]]]))", "[1, 2, 3]"),
        ("string(flatten([1, [2, [3]]], 1))", "[1, 2, [3]]"),
        (
            "flatten([], -1)",
            "!E900: maxdepth must be non-negative number",
        ),
        ("flatten(1)", "!E686: Argument of flatten() must be a List"),
        ("uniq(1)", "!E686: Argument of uniq() must be a List"),
        ("string(reverse([1, 2]))", "[2, 1]"),
        ("string(sort([3, 10, 2]))", "[10, 2, 3]"),
        ("string(copy({'a': [1]}))", "{'a': [1]}"),
        ("eval('1 + 2')", "3"),
        (
            "eval('[')",
            "!E697: Missing end of List ']':  | E15: Invalid expression: \"[\"",
        ),
        ("has('float')", "1"),
        ("has('nosuch')", "0"),
        ("string({'a': 'it''s'})", "{'a': 'it''s'}"),
        ("[1, 2]->len()", "2"),
        ("'abc'->toupper()", "ABC"),
        ("[3, 1]->sort()->string()", "[1, 3]"),
        ("{'a': 1}->keys()->string()", "['a']"),
        ("printf('%s %s', [1], {'a': 1})", "[1] {'a': 1}"),
        ("$HOME != ''", "1"),
        ("&l:ts", "4"),
        ("&g:ts", "4"),
    ];
    let bad: Vec<String> = table
        .iter()
        .filter_map(|(src, want)| {
            let got = ev(src);
            (got != *want).then(|| format!("{src}\n   want {want:?}\n   got  {got:?}"))
        })
        .collect();
    assert!(bad.is_empty(), "{}", bad.join("\n"));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn cyclic_values_never_overflow_or_panic() {
    let mut e = ed("a");
    script(
        &mut e,
        &[
            "let a = []",
            "call add(a, a)",
            "let b = []",
            "call add(b, b)",
            "let d = {}",
            "let d.me = d",
            "let f = {}",
            "let f.me = f",
        ],
    );
    // Equal by identity, else compared down to a limit that falls, and taken as equal (`tv_equal`).
    assert_eq!(script(&mut e, &["echo a == a d == d"]), "1 1");
    assert_eq!(script(&mut e, &["echo a == b"]), "1");
    assert_eq!(script(&mut e, &["echo d == f"]), "1");
    assert_eq!(script(&mut e, &["echo sort(a)"]), "[[...@0]]");
    assert_eq!(script(&mut e, &["let a[0] = 1", "echo a"]), "[1]");
    assert_eq!(
        script(
            &mut e,
            &[
                "let l = [1, 2]",
                "call extend(l, l)",
                "call extend(l, l, 1)",
                "let l[0:1] = l[0:1]",
                "echo l"
            ]
        ),
        "[1, 1, 2, 1, 2, 2, 1, 2]"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn dot_is_a_member_only_without_blanks_and_a_bracket_always_subscripts() {
    let mut e = ed("a");
    script(
        &mut e,
        &["let d = {'a': 1}", "let a = 'x'", "let l = [5, 6]"],
    );
    assert_eq!(script(&mut e, &["echo d.a"]), "1");
    assert_eq!(
        script(&mut e, &["echo d . a"]),
        "E731: Using a Dictionary as a String"
    );
    assert_eq!(
        script(&mut e, &["echo d .a"]),
        "E731: Using a Dictionary as a String"
    );
    // A blank before "[" makes it a new item of `:echo` (`handle_subscript`).
    assert_eq!(script(&mut e, &["echo l [1]"]), "[5, 6] [1]");
    assert_eq!(
        script(&mut e, &["echo 'a' ."]),
        "E15: Invalid expression: \"'a' .\""
    );
    assert_eq!(script(&mut e, &["echo 'a'.a"]), "ax");
    assert_eq!(script(&mut e, &["echo 'a'. a"]), "ax");
    assert_eq!(script(&mut e, &["echo {'k': [1, 2]}.k[1]"]), "2");
    assert_eq!(script(&mut e, &["echo len(d.a . 'xy')"]), "3");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn let_option_takes_its_value_whole() {
    let mut e = ed("a");
    assert_eq!(
        script(&mut e, &["let &wildignore = '*.o *.a'", "echo &wildignore"]),
        "*.o *.a"
    );
    assert_eq!(script(&mut e, &["let &ts = 99"]), "");
}

/// Writes `text` to a file of a fresh directory and returns the editor with `cmds` run, then the file path.
fn with_script(name: &str, text: &str) -> (Editor, std::path::PathBuf, std::path::PathBuf) {
    let dir = std::env::temp_dir().join(format!("rim-script-{name}-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    // Sourced files are named by their real directory.
    let dir = fs::canonicalize(&dir).unwrap();
    let path = dir.join("s.vim");
    fs::write(&path, text).unwrap();
    (ed("a"), path, dir)
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn bar_joins_commands_and_blocks_run_on_the_command_line() {
    let mut e = ed("a");
    assert_eq!(script(&mut e, &["let x = 1 | let y = x + 1 | echo y"]), "2");
    assert_eq!(
        script(
            &mut e,
            &["if x == 1 | echo 'one' | else | echo 'other' | endif"]
        ),
        "one"
    );
    assert_eq!(
        script(
            &mut e,
            &["if x == 2 | echo 'two' | elseif x == 1 | echo 'one' | else | echo 'other' | endif"]
        ),
        "one"
    );
    assert_eq!(
        script(
            &mut e,
            &["if 0 | echo 1 | elseif 0 | echo 2 | else | echo 3 | endif"]
        ),
        "3"
    );
    assert_eq!(
        script(
            &mut e,
            &["let n = 0 | while n < 3 | let n += 1 | endwhile | echo n"]
        ),
        "3"
    );
    assert_eq!(
        script(
            &mut e,
            &["let t = 0 | for i in [1, 2, 3] | let t += i | endfor | echo t"]
        ),
        "6"
    );
    assert_eq!(
        script(
            &mut e,
            &["let t = 0 | for [a, b] in [[1, 2], [3, 4]] | let t += a * b | endfor | echo t"]
        ),
        "14"
    );
    assert_eq!(
        script(
            &mut e,
            &[
                "let t = 0 | for i in range(10) | if i == 2 | continue | endif | if i == 5 | break | endif | let t += i | endfor | echo t"
            ]
        ),
        "8"
    );
    // The loop keeps a pointer to the next item: one added while the last one runs is not visited,
    // one added before it is.
    assert_eq!(
        script(
            &mut e,
            &["let l = [1] | for i in l | if i < 3 | call add(l, i + 1) | endif | endfor | echo l"]
        ),
        "[1, 2]"
    );
    assert_eq!(
        script(
            &mut e,
            &[
                "let l = [1, 2] | for i in l | if i < 3 | call add(l, i + 2) | endif | endfor | echo l"
            ]
        ),
        "[1, 2, 3, 4]"
    );
    // Nested loops: `break` leaves the inner one.
    assert_eq!(
        script(
            &mut e,
            &[
                "let c = 0 | for i in [1, 2] | for j in [1, 2, 3] | if j == 2 | break | endif | let c += 1 | endfor | endfor | echo c"
            ]
        ),
        "2"
    );
    // A typed `:echo` does not join the previous message; `normal` and `:g` keep their bars.
    assert_eq!(script(&mut e, &["echo 'a'", "echo 'b'"]), "b");
    assert_eq!(
        script(&mut e, &["echo 'a' | echo 'b' | echon 'c'"]),
        "a\nbc"
    );
    script(&mut e, &["normal ix|y"]);
    assert_eq!(e.buf.doc.text().line(0), "x|ya");
    // Comments.
    assert_eq!(
        script(&mut e, &["let z = 5 \" set to five | echo 1", "echo z"]),
        "5"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn block_errors_have_vims_messages() {
    let mut e = ed("a");
    for (cmd, want) in [
        ("endif", "E580: :endif without :if"),
        ("else", "E581: :else without :if"),
        ("elseif 1", "E582: :elseif without :if"),
        ("endwhile", "E588: :endwhile without :while"),
        ("endfor", "E588: :endfor without :for"),
        ("break", "E587: :break without :while or :for"),
        ("continue", "E586: :continue without :while or :for"),
        ("finish", "E168: :finish used outside of a sourced file"),
        ("if 0 | else | else | endif", "E583: Multiple :else"),
        (
            "if 0 | else | elseif 1 | endif",
            "E584: :elseif after :else",
        ),
        ("for i [1] | endfor", "E690: Missing \"in\" after :for"),
        (
            "for i in 1 | endfor",
            "E1098: String, List or Blob required",
        ),
        ("if nosuch | endif", "E121: Undefined variable: nosuch"),
        (
            "source /nonexistent/x.vim",
            "E484: Can't open file /nonexistent/x.vim",
        ),
    ] {
        assert_eq!(script(&mut e, &[cmd]), want, "{cmd}");
    }
    // An error in a condition makes it false, and the body is skipped.
    // The error ends the line: what follows on it is skipped.
    assert_eq!(
        script(
            &mut e,
            &["let r = 0 | if nosuch | let r = 1 | endif | echo r"]
        ),
        "E121: Undefined variable: nosuch"
    );
    assert_eq!(script(&mut e, &["echo r"]), "0");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn source_runs_a_file_with_continuations_blocks_and_script_variables() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let (mut e, path, dir) = with_script(
        "ok",
        "\" a script\nlet s:n = 0\nlet g:out = []\nfor i in range(3)\n  let s:n += i\n  call add(g:out,\n\\   s:n)\nendfor\nlet g:total = s:n\nif g:total == 3\n  let g:flag = 'yes'\nendif\nfinish\nlet g:flag = 'no'\n",
    );
    e.command(&format!("source {}", path.display()));
    assert_eq!(e.msg(), "i insert | Esc normal | :w save | :q quit");
    assert_eq!(
        script(&mut e, &["echo g:out g:total g:flag"]),
        "[0, 1, 3] 3 yes"
    );
    // `s:` belongs to the file: the command line does not see it, another file has its own.
    assert_eq!(
        script(&mut e, &["echo s:n"]),
        "E121: Undefined variable: s:n"
    );
    let other = dir.join("t.vim");
    fs::write(
        &other,
        "let g:seen = exists('s:n')\nlet s:n = 'other'\nlet g:n2 = s:n\n",
    )
    .unwrap();
    e.command(&format!("so {}", other.display()));
    assert_eq!(script(&mut e, &["echo g:seen g:n2"]), "0 other");
    // Sourcing the first file again finds its `s:` variables.
    fs::write(&path, "let g:again = s:n\n").unwrap();
    e.command(&format!("source {}", path.display()));
    assert_eq!(script(&mut e, &["echo g:again"]), "3");
    // `:source` from a script, then the rest of the first one.
    fs::write(&other, "let g:inner = 1\n").unwrap();
    fs::write(
        &path,
        format!("source {}\nlet g:outer = g:inner + 1\n", other.display()),
    )
    .unwrap();
    e.command(&format!("source {}", path.display()));
    assert_eq!(script(&mut e, &["echo g:inner g:outer"]), "1 2");
    // A file that sources itself stops at the recursion limit.
    fs::write(&path, format!("source {}\n", path.display())).unwrap();
    e.command(&format!("source {}", path.display()));
    assert!(
        e.msg().contains("E169: Command too recursive"),
        "{}",
        e.msg()
    );
    // `:quit` in a script quits the editor.
    fs::write(&path, "let g:q = 1\nquit\nlet g:q = 2\n").unwrap();
    assert!(!e.command(&format!("source {}", path.display())));
    assert_eq!(script(&mut e, &["echo g:q"]), "1");
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn script_errors_name_the_file_and_the_line_and_the_rest_runs() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let (mut e, path, dir) = with_script(
        "err",
        "let g:a = 1\nlet g:b = nosuch\nif 1\n  let g:c = 3\n  echo 1 +\nlet g:x = 1\nendif\nlet g:d = 4\nendif\n",
    );
    e.msgs.redir = Some(String::new());
    e.command(&format!("source {}", path.display()));
    let p = path.display();
    // The error in the block skips the rest of the block; the header comes once per file.
    assert_eq!(
        e.msgs.redir.take().unwrap(),
        format!(
            "\nError in {p}:\nline    2:\nE121: Undefined variable: nosuch\nline    5:\nE15: Invalid expression: \"1 +\"\nline    9:\nE580: :endif without :if: endif"
        )
    );
    assert_eq!(
        script(&mut e, &["echo g:a g:c g:d exists('g:x')"]),
        "1 3 4 0"
    );
    // An error of a nested file names the chain.
    let inner = dir.join("i.vim");
    fs::write(&inner, "\nlet x = nosuch2\n").unwrap();
    fs::write(&path, format!("let g:a = 1\nsource {}\n", inner.display())).unwrap();
    e.msgs.redir = Some(String::new());
    e.command(&format!("source {}", path.display()));
    assert_eq!(
        e.msgs.redir.take().unwrap(),
        format!(
            "\nError in {p}[2]..{}:\nline    2:\nE121: Undefined variable: nosuch2",
            inner.display()
        )
    );
    // A block left open at the end of a file.
    fs::write(&path, "if 1\nlet g:e = 1\n").unwrap();
    e.msgs.redir = Some(String::new());
    e.command(&format!("source {}", path.display()));
    assert_eq!(
        e.msgs.redir.take().unwrap(),
        format!("\nError in {p}:\nline    3:\nE171: Missing :endif")
    );
    assert_eq!(script(&mut e, &["echo g:e"]), "1");
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn source_runs_the_lines_of_the_buffer_and_expands_the_environment() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    // `:source` without a file runs the buffer (a range of it); errors give the buffer and the line.
    let mut e = ed("let g:z = 5\necho g:z\necho nosuch\necho 'last'");
    e.msgs.redir = Some(String::new());
    e.command("source");
    assert_eq!(
        e.msgs.redir.take().unwrap(),
        format!(
            "\n5\nError in {}:\nline    3:\nE121: Undefined variable: nosuch\nlast",
            e.buf.path.as_ref().unwrap().display()
        )
    );
    e.msgs.redir = Some(String::new());
    e.command("2,3source");
    // The same file and line as the last error: neither is named again.
    assert_eq!(
        e.msgs.redir.take().unwrap(),
        "\n5\nE121: Undefined variable: nosuch"
    );
    // A range and a file name do not go together; `$VAR` and `~` in the name are expanded.
    assert_eq!(script(&mut e, &["1source x"]), "E481: No range allowed");
    let dir = std::env::temp_dir().join(format!("rim-source-env-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    fs::write(dir.join("s.vim"), "let g:viaenv = 1\n").unwrap();
    // SAFETY: the test thread is the only one using the environment (the editor's save thread never reads it).
    unsafe { std::env::set_var("RIM_SOURCE_DIR", &dir) };
    assert_eq!(
        script(&mut e, &["source $RIM_SOURCE_DIR/s.vim", "echo g:viaenv"]),
        "1"
    );
    assert_eq!(
        script(&mut e, &["source ${RIM_SOURCE_DIR}/s.vim | echo 2"]),
        "2"
    );
    assert_eq!(
        script(&mut e, &["source $RIM_NOT_SET_AT_ALL/s.vim"]),
        "E484: Can't open file /s.vim"
    );
    assert_eq!(
        script(&mut e, &[&format!("source {}", dir.display())]),
        format!(
            "Cannot source a directory: \"{0}\"\nE484: Can't open file {0}",
            dir.display()
        )
    );
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "`getpwnam` is libc code Miri cannot run; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn file_commands_expand_home_and_the_environment() {
    // `expand_filename()`: `~` at the start, `$VAR`/`${VAR}` anywhere; what is not set stays as written.
    let home = std::env::var("HOME").unwrap();
    assert_eq!(super::script::expand_env("~/x"), format!("{home}/x"));
    assert_eq!(super::script::expand_env("~/"), format!("{home}/"));
    assert_eq!(super::script::expand_env("a/~/x"), "a/~/x");
    assert_eq!(
        super::script::expand_env("~rim_no_such_user_at_all/x"),
        "~rim_no_such_user_at_all/x"
    );
    // `~user` is that user's home directory (`os_get_userdir`), the current user's here.
    // SAFETY: `getpwuid` returns a static entry for the current user; the name is copied at once.
    let me = unsafe {
        let pw = libc::getpwuid(libc::getuid());
        assert!(!pw.is_null());
        std::ffi::CStr::from_ptr((*pw).pw_name)
            .to_str()
            .unwrap()
            .to_string()
    };
    assert_eq!(
        super::script::expand_env(&format!("~{me}/x")),
        format!("{home}/x")
    );
    assert_eq!(
        super::script::expand_env(&format!("a~{me}/x")),
        format!("a~{me}/x")
    );
    assert_eq!(super::script::expand_env(r"\$HOME/x"), "$HOME/x");
    // An unset or empty `$VAR` is removed; a `${VAR}` one stays as written (as Neovim does).
    assert_eq!(super::script::expand_env("$RIM_NOT_SET_AT_ALL/x"), "/x");
    assert_eq!(
        super::script::expand_env("${RIM_NOT_SET_AT_ALL}/x"),
        "${RIM_NOT_SET_AT_ALL}/x"
    );
    // SAFETY: the test thread is the only one using the environment (the editor's save thread never reads it).
    unsafe { std::env::set_var("RIM_FNAME_EMPTY", "") };
    assert_eq!(super::script::expand_env("$RIM_FNAME_EMPTY/x"), "/x");
    assert_eq!(
        super::script::expand_env("${RIM_FNAME_EMPTY}/x"),
        "${RIM_FNAME_EMPTY}/x"
    );
    let dir = std::env::temp_dir().join(format!("rim-fname-env-{}", std::process::id()));
    let _ = fs::remove_dir_all(&dir);
    fs::create_dir_all(&dir).unwrap();
    fs::write(dir.join("a.txt"), "one\ntwo\n").unwrap();
    // SAFETY: the test thread is the only one using the environment (the editor's save thread never reads it).
    unsafe { std::env::set_var("RIM_FNAME_DIR", &dir) };
    let a = dir.join("a.txt");
    // `:e` loads it and keeps the expanded path, as Neovim does (`expand('%')` is absolute).
    let mut e = ed("x");
    script(&mut e, &["e $RIM_FNAME_DIR/a.txt"]);
    assert_eq!(
        (text(&e), e.buf.path.as_deref()),
        ("one\ntwo".to_string(), Some(a.as_path()))
    );
    script(&mut e, &["e ${RIM_FNAME_DIR}/a.txt"]);
    assert_eq!(e.buf.path.as_deref(), Some(a.as_path()));
    // `:sp` goes through the same door.
    script(&mut e, &["sp $RIM_FNAME_DIR/a.txt"]);
    assert_eq!(text(&e), "one\ntwo");
    // `:r` inserts the file below the cursor line.
    let mut r = ed("x");
    script(&mut r, &["r $RIM_FNAME_DIR/a.txt"]);
    assert_eq!(text(&r), "x\none\ntwo");
    // `:w file` and `:sav file`: the buffer's own file is left alone by `:w`.
    script(&mut e, &["w $RIM_FNAME_DIR/out.txt"]);
    assert_eq!(
        fs::read_to_string(dir.join("out.txt")).unwrap(),
        "one\ntwo\n"
    );
    assert_eq!(e.buf.path.as_deref(), Some(a.as_path()));
    script(&mut e, &["sav $RIM_FNAME_DIR/out2.txt"]);
    assert_eq!(e.buf.path.as_deref(), Some(dir.join("out2.txt").as_path()));
    assert_eq!(
        fs::read_to_string(dir.join("out2.txt")).unwrap(),
        "one\ntwo\n"
    );
    // `\$` keeps a `$` that is part of the name.
    let mut esc = ed("");
    let _cwd = super::script::golden::CWD_LOCK.read();
    script(&mut esc, &[r"e \$RIM_FNAME_DIR/a.txt"]);
    let want = std::env::current_dir()
        .unwrap()
        .join(r"$RIM_FNAME_DIR/a.txt");
    assert_eq!(esc.buf.path.as_deref(), Some(want.as_path()));
    assert_eq!(text(&esc), "");
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn names_under_the_home_directory_show_as_tilde() {
    // `home_replace`: the home directory, and only it, becomes `~`.
    let home = std::env::var("HOME").unwrap();
    assert_eq!(short_name(&home, &home), "~");
    assert_eq!(short_name(&format!("{home}/a/b"), &home), "~/a/b");
    assert_eq!(
        short_name(&format!("{home}2/a"), &home),
        format!("{home}2/a")
    );
    assert_eq!(short_name("/tmp/a", &home), "/tmp/a");
    assert_eq!(short_name("[No Name]", &home), "[No Name]");
    assert_eq!(short_name("/tmp/a", ""), "/tmp/a");
    // The listing and `Ctrl+G` both go through it; the buffer keeps the full path.
    let mut e = ed("");
    script(&mut e, &[&format!("e {home}/.rim-short-name-probe")]);
    assert_eq!(
        e.buf.path.as_deref(),
        Some(PathBuf::from(format!("{home}/.rim-short-name-probe")).as_path())
    );
    script(&mut e, &["ls"]);
    assert!(
        e.msg().contains("\"~/.rim-short-name-probe\""),
        "{}",
        e.msg()
    );
    // The message of `Ctrl+G` is cut to the room the ruler leaves (`msg_trunc`): the whole text has the name.
    feed(&mut e, "\x07");
    assert!(
        e.file_info_whole()
            .starts_with("\"~/.rim-short-name-probe\" [New]"),
        "{}",
        e.file_info_whole()
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn write_and_quit_takes_a_file_name() {
    let dir = std::env::temp_dir().join(format!("rim-wq-{}", std::process::id()));
    let _ = fs::remove_dir_all(&dir);
    fs::create_dir_all(&dir).unwrap();
    // SAFETY: the test thread is the only one using the environment (the editor's save thread never reads it).
    unsafe { std::env::set_var("RIM_WQ_DIR", &dir) };
    // `:wq file`: always writes there (the buffer had no name, so it takes it) and quits.
    let mut e = ed("x");
    assert!(!feed(&mut e, ":wq $RIM_WQ_DIR/one.txt\n"));
    assert_eq!(fs::read_to_string(dir.join("one.txt")).unwrap(), "x\n");
    // The same file again without `!` is refused (`E13`) and the editor stays open.
    let mut e = ed("y");
    assert!(feed(&mut e, ":wq $RIM_WQ_DIR/one.txt\n"));
    assert_eq!(e.msg(), "E13: File exists (add ! to override)");
    assert_eq!(fs::read_to_string(dir.join("one.txt")).unwrap(), "x\n");
    // `:x file` writes only a changed buffer; an unmodified one just quits, leaving no file.
    let mut e = ed("");
    assert!(!feed(&mut e, ":x $RIM_WQ_DIR/two.txt\n"));
    assert!(!dir.join("two.txt").exists());
    let mut e = ed("");
    e.command("enew");
    assert!(feed(&mut e, "iz\x1b"));
    assert!(!feed(&mut e, ":x $RIM_WQ_DIR/three.txt\n"));
    assert_eq!(fs::read_to_string(dir.join("three.txt")).unwrap(), "z\n");
    // `!` overwrites.
    let mut e = ed("w");
    assert!(!feed(&mut e, ":wq! $RIM_WQ_DIR/three.txt\n"));
    assert_eq!(fs::read_to_string(dir.join("three.txt")).unwrap(), "w\n");
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader*_tests of syntax/tests.rs"
)]
#[test]
fn file_info_is_given_unless_shortmess_has_f() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = std::env::temp_dir().join(format!("rim-shortmess-f-{}", std::process::id()));
    let _ = fs::remove_dir_all(&dir);
    fs::create_dir_all(&dir).unwrap();
    let a = dir.join("a.txt");
    let b = dir.join("b.txt");
    fs::write(&a, "one\ntwo\n").unwrap();
    fs::write(&b, "one\ntwo\n").unwrap();
    let mut e = ed("");
    // `readfile`'s `silent` is `'shortmess'` `F` for `:e`, which Neovim's default has: editing says nothing. `ex_read` passes
    // `silent` false: `:r` always gives its message.
    script(&mut e, &[&format!("e {}", a.display())]);
    assert_eq!(e.msg(), "");
    script(&mut e, &[&format!("r {}", a.display())]);
    assert!(e.msg().ends_with("a.txt\" 2L, 8B"), "{}", e.msg());
    // Without it `:e` gives the message of `readfile`.
    e.command("set shortmess-=F");
    script(&mut e, &[&format!("e {}", b.display())]);
    assert!(
        e.msg().contains("b.txt\"") && e.msg().ends_with("2L, 8B"),
        "{}",
        e.msg()
    );
    script(&mut e, &[&format!("r {}", a.display())]);
    assert!(e.msg().ends_with("2L, 8B"), "{}", e.msg());
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_file_ending_with_a_newline_has_no_extra_line() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = std::env::temp_dir().join(format!("rim-final-eol-{}", std::process::id()));
    let _ = fs::remove_dir_all(&dir);
    fs::create_dir_all(&dir).unwrap();
    let read = |n: &str| fs::read_to_string(dir.join(n)).unwrap();
    let mut e = ed("");
    // The final line break of the file is `'eol'`, not a line: `line('$')` is Neovim's.
    fs::write(dir.join("a"), "one\ntwo\n").unwrap();
    script(&mut e, &[&format!("e {}", dir.join("a").display())]);
    assert_eq!(text(&e), "one\ntwo");
    assert_eq!(script(&mut e, &["echo line('$')"]), "2");
    // A file without one is the same buffer, and a write gives it back (`'fixendofline'` is on).
    fs::write(dir.join("b"), "one\ntwo").unwrap();
    script(&mut e, &[&format!("e {}", dir.join("b").display())]);
    assert_eq!(text(&e), "one\ntwo");
    assert_eq!(script(&mut e, &["echo line('$')"]), "2");
    script(&mut e, &[&format!("w {}", dir.join("c").display())]);
    assert_eq!(read("c"), "one\ntwo\n");
    // An empty file is one empty line and writes nothing (`ML_EMPTY`); a file of a single line break is
    // not empty and keeps it.
    fs::write(dir.join("d"), "").unwrap();
    fs::write(dir.join("e"), "\n").unwrap();
    for (name, out) in [("d", ""), ("e", "\n")] {
        script(&mut e, &[&format!("e {}", dir.join(name).display())]);
        assert_eq!(script(&mut e, &["echo line('$')"]), "1");
        script(
            &mut e,
            &[&format!("w {}", dir.join(format!("{name}2")).display())],
        );
        assert_eq!(read(&format!("{name}2")), out);
    }
    // A buffer emptied by an edit writes nothing, on the first write and on the next one.
    fs::write(dir.join("h"), "a\n").unwrap();
    script(&mut e, &[&format!("e {}", dir.join("h").display())]);
    script(&mut e, &["normal! dd"]);
    script(&mut e, &[&format!("w {}", dir.join("i").display())]);
    assert_eq!(read("i"), "");
    script(&mut e, &[&format!("w {}", dir.join("j").display())]);
    assert_eq!(read("j"), "");
    // A range is written with one line break after each of its lines; one empty line keeps its break,
    // a range of an empty buffer writes nothing.
    fs::write(dir.join("f"), "a\nb\nc\n").unwrap();
    script(&mut e, &[&format!("e {}", dir.join("f").display())]);
    script(&mut e, &[&format!("1,2w {}", dir.join("g").display())]);
    assert_eq!(read("g"), "a\nb\n");
    fs::write(dir.join("k"), "\n").unwrap();
    script(&mut e, &[&format!("e {}", dir.join("k").display())]);
    script(&mut e, &[&format!("1w {}", dir.join("k1").display())]);
    assert_eq!(read("k1"), "\n");
    let mut v = ed("");
    script(&mut v, &[&format!("1w {}", dir.join("k2").display())]);
    assert_eq!(read("k2"), "");
    // `'endofline'`, `'fixendofline'` and `'binary'`: the last line break of a write, as `bufwrite.c`.
    fs::write(dir.join("n"), "x").unwrap();
    script(&mut e, &[&format!("e {}", dir.join("n").display())]);
    assert_eq!(script(&mut e, &["set eol?"]), "noendofline");
    script(&mut e, &[&format!("w {}", dir.join("n1").display())]);
    assert_eq!(read("n1"), "x\n", "'fixendofline' adds the break");
    script(&mut e, &["set nofixeol"]);
    script(&mut e, &[&format!("w {}", dir.join("n2").display())]);
    assert_eq!(read("n2"), "x");
    script(&mut e, &["set eol"]);
    script(&mut e, &[&format!("w {}", dir.join("n3").display())]);
    assert_eq!(read("n3"), "x\n", "'endofline' brings it back");
    // `'binary'`: no break on its own, and `'expandtab'`/`'modeline'` off until it is reset.
    script(&mut e, &["set bin"]);
    assert_eq!(
        script(&mut e, &["set eol? fixeol? bin? et? ml?"]),
        "  endofline\nnofixendofline\n  binary\nnoexpandtab\nnomodeline"
    );
    // `'binary'` does not change `'endofline'`: with it on the break is still written.
    script(&mut e, &[&format!("w {}", dir.join("n4").display())]);
    assert_eq!(read("n4"), "x\n");
    script(&mut e, &["set noeol"]);
    script(&mut e, &[&format!("w {}", dir.join("n5").display())]);
    assert_eq!(read("n5"), "x");
    script(&mut e, &["set nobin"]);
    assert_eq!(
        script(&mut e, &["set bin? et? ml?"]),
        "nobinary\n  expandtab\n  modeline"
    );
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn editing_the_file_the_buffer_holds_reads_it_again() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = std::env::temp_dir().join(format!("rim-e-again-{}", std::process::id()));
    let _ = fs::remove_dir_all(&dir);
    fs::create_dir_all(&dir).unwrap();
    let (a, b) = (dir.join("a.txt"), dir.join("b.txt"));
    fs::write(&a, "one\n").unwrap();
    fs::write(&b, "two\n").unwrap();
    let mut e = Editor::open(a.clone()).unwrap();
    // A clean buffer: `:e` reads the file again.
    fs::write(&a, "three\n").unwrap();
    script(&mut e, &[&format!("e {}", a.display())]);
    assert_eq!(text(&e), "three");
    // Modified: `E37` without `!`, the file on disk with it.
    feed(&mut e, "ix\x1b");
    assert_eq!(
        script(&mut e, &[&format!("e {}", a.display())]),
        "E37: No write since last change (add ! to override)"
    );
    script(&mut e, &[&format!("e! {}", a.display())]);
    assert_eq!(text(&e), "three");
    // A buffer that already holds the file is only switched to.
    feed(&mut e, "iY\x1b");
    script(&mut e, &[&format!("e {}", b.display())]);
    assert_eq!(text(&e), "two");
    script(&mut e, &[&format!("e {}", a.display())]);
    assert_eq!(
        text(&e),
        "Ythree",
        "no re-read for a buffer that already holds it"
    );
    // `:sp` does not read it again either (Neovim keeps the modified buffer, no error).
    script(&mut e, &[&format!("sp {}", a.display())]);
    assert_eq!((text(&e), e.msg()), ("Ythree".to_string(), ""));
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn editing_a_missing_user_directory_is_e79() {
    let mut e = ed("");
    // `:e`/`:sp` expand wildcards: a `~user` that does not exist gives Neovim's `E79`.
    assert_eq!(
        script(&mut e, &["e ~rim_no_such_user_at_all/x"]),
        "E79: Cannot expand wildcards"
    );
    assert_eq!(
        script(&mut e, &["sp ~rim_no_such_user_at_all/x"]),
        "E79: Cannot expand wildcards"
    );
    assert_eq!(
        e.buf.path.as_deref(),
        Some(PathBuf::from("/nonexistent/rim-test").as_path())
    );
    // Neovim's expansion clears the row first (`msg_putchar('\n')`): a redirection gets the blank line.
    e.msgs.redir = Some(String::new());
    e.command("e ~rim_no_such_user_at_all/x");
    assert_eq!(
        e.msgs.redir.take().unwrap(),
        "\n\nE79: Cannot expand wildcards\n"
    );
    assert_eq!(e.msg(), "E79: Cannot expand wildcards");
    // A plain message, not an error: nothing in the history, `did_emsg` untouched (the line goes on).
    e.msgs.redir = Some(String::new());
    e.command("e ~rim_no_such_user_at_all/x | echo 'after'");
    assert_eq!(
        e.msgs.redir.take().unwrap(),
        "\n\nE79: Cannot expand wildcards\n\nafter"
    );
    // `:r` and `:w` take the name as written instead.
    assert_eq!(
        script(&mut e, &["r ~rim_no_such_user_at_all/x"]),
        "E484: Can't open file ~rim_no_such_user_at_all/x"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn silent_hides_messages_and_silent_bang_hides_errors() {
    let mut e = ed("a");
    // `:silent` shows nothing on the message row, but a redirection gets it.
    e.msgs.clear();
    e.msgs.redir = Some(String::new());
    e.command("silent echo 'quiet'");
    let redir = e.msgs.redir.take().unwrap();
    assert_eq!((e.msg(), redir.as_str()), ("", "\nquiet"));
    e.command("echo 'loud'");
    assert_eq!(e.msg(), "loud");
    // An error switches messages back on; `:silent!` hides it, writes it to the redirection and lets the line go on.
    e.command("silent echo nosuch");
    assert_eq!(e.msg(), "E121: Undefined variable: nosuch");
    e.command("echo 'clear'");
    e.msgs.redir = Some(String::new());
    e.command("silent! echo nosuch | echo 'went on'");
    let redir = e.msgs.redir.take().unwrap();
    assert_eq!(
        (e.msg(), redir.as_str()),
        ("went on", "\nE121: Undefined variable: nosuch\nwent on")
    );
    // `:unsilent` undoes `:silent`; a count of modifiers nests.
    e.command("silent unsilent echo 'back'");
    assert_eq!(e.msg(), "back");
    // After a command the state is as before.
    e.command("silent set ts=3");
    e.command("echo 'again'");
    assert_eq!(e.msg(), "again");
}

#[cfg(unix)]
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn source_names_the_real_directory_of_the_file() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let base = fs::canonicalize(std::env::temp_dir())
        .unwrap()
        .join(format!("rim-fixfname-{}", std::process::id()));
    fs::create_dir_all(base.join("real")).unwrap();
    std::os::unix::fs::symlink(base.join("real"), base.join("link")).unwrap();
    fs::write(base.join("real/s.vim"), "echo nosuch\n").unwrap();
    let mut e = ed("");
    e.msgs.redir = Some(String::new());
    // The directory goes by its real name (`..` and links resolved); the file name stays as written.
    e.command(&format!("source {}/link/../link/s.vim", base.display()));
    assert_eq!(
        e.msgs.redir.take().unwrap(),
        format!(
            "\nError in {}/real/s.vim:\nline    1:\nE121: Undefined variable: nosuch",
            base.display()
        )
    );
    fs::remove_dir_all(&base).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ranges_follow_get_address() {
    let mut e = ed("a\nb\nc\nd\ne\nf");
    let lines = |e: &Editor| text(e);
    // Several addresses: the last two count; `;` moves the cursor for the next; a number after one is added.
    e.command("1,2,4d");
    assert_eq!(lines(&e), "a\ne\nf");
    let mut e = ed("a\nb\nc\nd\ne\nf");
    e.command("/c/;+1d");
    assert_eq!(lines(&e), "a\nb\ne\nf");
    // What lies between the range and the command name is skipped (`find_excmd_after_range`).
    e.command("2.d");
    assert_eq!(lines(&e), "a\ne\nf");
    // A line offset after a pattern stays inside the text.
    let mut e = ed("x\ny\nz");
    e.command("/z/+5d");
    assert_eq!(lines(&e), "x\ny");
    // Errors: backwards range in a script, too far, a mark or pattern that is not there.
    let mut e = ed("a\nb\nc");
    for (cmd, want) in [
        ("9d", "E16: Invalid range"),
        ("'zd", "E20: Mark not set"),
        ("/zz/d", "E486: Pattern not found: zz"),
        ("\\xd", "E10: \\ should be followed by /, ? or &"),
        ("3echo 1", "E481: No range allowed"),
    ] {
        e.command(cmd);
        assert_eq!(e.msg(), want, "{cmd}");
    }
    // A range with no command goes to the line, clamped (`ex_range_without_command`).
    e.command("99");
    assert_eq!(e.win.line, 2);
    e.command("1");
    assert_eq!(e.win.line, 0);
}

/// `^` and `$` are line anchors in `:s`, `:g` and the searches.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn line_anchors_in_substitute() {
    assert_eq!(text(&run("ab\ncd", ":s/b$/!/\n")), "a!\ncd");
    assert_eq!(text(&run("ab\ncd", ":s/$/!/\n")), "ab!\ncd");
    assert_eq!(text(&run("ab\ncd", ":2s/^/>/\n")), "ab\n>cd");
    assert_eq!(text(&run("ab\ncd", ":%s/$/!/\n")), "ab!\ncd!");
    assert_eq!(text(&run("ab\ncd", ":g/./s/$/!/\n")), "ab!\ncd!");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn backwards_range_asks_before_swapping() {
    let s = "a\nb\nc\nd";
    // `y` swaps and runs the command, the rest of the line with it (checked against Neovim 0.12.6).
    // The command waits for the answer (`ask_yesno`).
    let asked = at_wait(&mut ed(s), ":3,2d | let g:rest = 1\n", |e| {
        (e.msg().to_string(), text(e))
    });
    assert_eq!(
        asked,
        (
            "Backwards range given, OK to swap (y/n)?".to_string(),
            s.to_string()
        )
    );
    let mut e = run(s, ":3,2d | let g:rest = 1\ny");
    assert_eq!(
        (text(&e).as_str(), &e.mode, e.msg()),
        (
            "a\nd",
            &Mode::Normal,
            "Backwards range given, OK to swap (y/n)?y"
        )
    );
    assert_eq!(e.eval_text("g:rest").unwrap(), "1");
    feed(&mut e, "u");
    assert_eq!(text(&e), s);
    // `n`, Esc and Ctrl+C refuse; the rest of the line is dropped too; other keys ask again.
    for no in ["n", "\x1b", "\x03"] {
        let q = "Backwards range given, OK to swap (y/n)?";
        assert_eq!(
            at_wait(&mut ed(s), ":3,2d | let g:rest = 1\nz", |e| e
                .msg()
                .to_string()),
            format!("{q}z\n{q}")
        );
        let mut e = run(s, &format!(":3,2d | let g:rest = 1\nz{no}"));
        assert_eq!((text(&e).as_str(), &e.mode), (s, &Mode::Normal));
        assert!(e.eval_text("exists('g:rest')").unwrap() == "0");
    }
    // `:silent` swaps without asking, `:global` does not swap, a forward range does not ask.
    assert_eq!(text(&run(s, ":silent 3,2d\n")), "a\nd");
    assert_eq!(run(s, ":2,3d\n").mode, Mode::Normal);
    // The prompt is not part of a typed `:if`, `:execute` is an error (E493), as in Neovim.
    let e = run(s, ":exe '3,2d'\n");
    assert_eq!(
        (&e.mode, e.msg()),
        (&Mode::Normal, "E493: Backwards range given: 3,2d")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn long_messages_are_cut_to_the_row() {
    let long = format!("{}{}{}", "x".repeat(40), "y".repeat(100), "z".repeat(40));
    let mut e = ed("a");
    e.buf.opts.laststatus = 2;
    // A Normal mode message: `msg_strtrunc` cuts the middle, 80 columns less the showcmd column and one (as Neovim's 68 cells).
    e.info(long.clone());
    assert_eq!(e.msg(), format!("{}...{}", "x".repeat(32), "z".repeat(33)));
    // Without `T`, or with `showcmd` off (more room), or in a command line (`msg_scroll`: it scrolls instead), it is not.
    e.buf.opts.shortmess = "lt".into();
    e.info(long.clone());
    assert_eq!(e.msg(), long);
    e.buf.opts.shortmess = "ltToOCF".into();
    e.buf.opts.showcmd = false;
    e.info(long.clone());
    assert_eq!(e.msg(), format!("{}...{}", "x".repeat(38), "z".repeat(38)));
    e.buf.opts.showcmd = true;
    e.msgs.scroll = true;
    e.info(long.clone());
    assert_eq!(e.msg(), long);
    e.msgs.scroll = false;
    // `g Ctrl+G` is shown whole, a short message untouched, clusters are never split (a wide char counts 2, a family emoji 2).
    e.info("short");
    assert_eq!(e.msg(), "short");
    e.info("あ".repeat(60));
    assert_eq!(e.msg().chars().filter(|&c| c == 'あ').count() * 2 + 3, 67);
    let family = "👨‍👩‍👧‍👦".repeat(40);
    e.info(family.clone());
    assert!(e.msg().contains("...") && e.msg().matches("👨‍👩‍👧‍👦").count() > 10);
    // `Ctrl+G` loses the start of a long name (`shortmess` `t`), a typed `:file` too.
    let mut e = Editor::new(
        Document::new("a"),
        PathBuf::from(format!("/{}/file.txt", "d".repeat(100))),
    );
    e.buf.opts.laststatus = 2;
    feed(&mut e, "\x07");
    let m = e.msg().to_string();
    assert!(
        m.starts_with('<') && m.ends_with("1 line --100%--") && m.chars().count() <= 68,
        "{m}"
    );
    e.buf.opts.shortmess = "lT".into();
    feed(&mut e, "\x07");
    // With `T` the middle goes instead.
    assert!(
        e.msg().starts_with('"') && e.msg().contains("...") && e.msg().chars().count() == 68,
        "{}",
        e.msg()
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn shortmess_is_a_flag_list() {
    let mut e = ed("a");
    assert_eq!(script(&mut e, &["echo &shm"]), "ltToOCF");
    assert_eq!(script(&mut e, &["set shm+=Tl", "echo &shm"]), "toOCFTl");
    assert_eq!(script(&mut e, &["set shm=a", "echo &shortmess"]), "a");
    assert!(e.buf.opts.shortmess('l') && e.buf.opts.shortmess('a') && !e.buf.opts.shortmess('T'));
    assert_eq!(
        script(&mut e, &["set shm=Zl"]),
        "E539: Illegal character <Z>: shm=Zl"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn redir_collects_messages_into_a_variable() {
    // Expected values come from Neovim 0.13.0 (`:redir` closes the oracle's own redirection, so what they print is not in a golden case: `cases/execute.vim` has the closing).
    let mut e = ed("a");
    assert_eq!(
        script(
            &mut e,
            &[
                "redir => out",
                "echo 1",
                "echo 'two'",
                "redir END",
                "echo string(out)"
            ]
        ),
        "'\n1\ntwo'"
    );
    assert_eq!(
        script(
            &mut e,
            &[
                "redir => out",
                "echo 1",
                "redir END",
                "redir =>> out",
                "echon 'x'",
                "redir END",
                "echo string(out)"
            ]
        ),
        "'\n1x'"
    );
    assert_eq!(
        script(
            &mut e,
            &[
                "let d = {'k': 'a'}",
                "redir => d.k",
                "echo 'b'",
                "redir END",
                "echo d"
            ]
        ),
        "{'k': '\nb'}"
    );
    assert_eq!(
        script(
            &mut e,
            &[
                "redir => out",
                "echo 1",
                "redir => out2",
                "echo 2",
                "redir END",
                "echo string(out) string(out2)"
            ]
        ),
        "'\n1' '\n2'"
    );
    assert_eq!(
        script(&mut e, &["redir => out", "redir END", "echo string(out)"]),
        "''"
    );
    assert_eq!(
        script(
            &mut e,
            &["redir => out | echo 'a' | redir END | echo string(out)"]
        ),
        "a\n'\na'"
    );
    assert_eq!(script(&mut e, &["redir END", "echo 'ok'"]), "ok");
    assert_eq!(script(&mut e, &["redir => 1x"]), "E474: Invalid argument");
    assert_eq!(
        script(&mut e, &["redir => out extra"]),
        "E488: Trailing characters:  extra"
    );
    assert_eq!(
        script(&mut e, &["redir => nosuch[0]"]),
        "E121: Undefined variable: nosuch\nE475: Invalid argument: nosuch[0]"
    );
    assert_eq!(
        script(&mut e, &["redir foo"]),
        "E475: Invalid argument: foo"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_typed_unknown_command_is_named_after_its_modifiers() {
    // Recorded from Neovim 0.13.0 (typed with `feedkeys()`): E492 names `after_modifier`, the text after the blanks, colons and
    // modifiers; a range stays.
    for (line, want) in [
        ("::zzq", "zzq"),
        ("  zzq", "zzq"),
        ("silent zzq", "zzq"),
        ("vert zzq", "zzq"),
        ("3zzq", "3zzq"),
        (": : zzq|echo 1", "zzq|echo 1"),
    ] {
        let mut e = ed("a");
        feed(&mut e, &format!(":{line}\n"));
        assert_eq!(
            e.msg(),
            format!("E492: Not an editor command: {want}"),
            "{line:?}"
        );
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn redir_to_registers_and_files() {
    // Expected values come from Neovim 0.13.0.
    let mut e = ed("a");
    assert_eq!(
        script(
            &mut e,
            &[
                "redir @a",
                "echo 1",
                "echo 'two'",
                "redir END",
                "echo string(@a)"
            ]
        ),
        "'\n1\ntwo'"
    );
    assert_eq!(
        script(
            &mut e,
            &[
                "let @a = 'old'",
                "redir @a>>",
                "echon 'x'",
                "redir END",
                "echo string(@a)"
            ]
        ),
        "'oldx'"
    );
    assert_eq!(
        script(
            &mut e,
            &[
                "let @a = 'old'",
                "redir @A",
                "echo 'x'",
                "redir END",
                "echo string(@a)"
            ]
        ),
        "'old\nx'"
    );
    assert_eq!(
        script(
            &mut e,
            &["let @a = 'old'", "redir @a", "redir END", "echo string(@a)"]
        ),
        "''"
    );
    assert_eq!(script(&mut e, &["redir @_"]), "E475: Invalid argument: @_");
    assert_eq!(
        script(&mut e, &["redir @a x"]),
        "E475: Invalid argument: @a x"
    );
    assert_eq!(script(&mut e, &["redir @"]), "");
    let dir = std::env::temp_dir().join(format!("rim-redir-{}", std::process::id()));
    std::fs::create_dir_all(&dir).unwrap();
    let f = dir.join("out.txt");
    let p = f.display().to_string();
    script(
        &mut e,
        &[&format!("redir > {p}"), "echo 'f'", "echo 'g'", "redir END"],
    );
    assert_eq!(std::fs::read_to_string(&f).unwrap(), "\nf\ng");
    assert_eq!(
        script(&mut e, &[&format!("redir > {p}")]),
        format!("E189: \"{p}\" exists (add ! to override)")
    );
    script(
        &mut e,
        &[&format!("redir! > {p}"), "echo 'again'", "redir END"],
    );
    assert_eq!(std::fs::read_to_string(&f).unwrap(), "\nagain");
    script(
        &mut e,
        &[&format!("redir >> {p}"), "echo 'app'", "redir END"],
    );
    assert_eq!(std::fs::read_to_string(&f).unwrap(), "\nagain\napp");
    let d = dir.display().to_string();
    assert_eq!(
        script(&mut e, &[&format!("redir > {d}")]),
        format!("E17: \"{d}\" is a directory")
    );
    assert_eq!(
        script(&mut e, &["redir > /nonexistent/dir/x"]),
        "E190: Cannot open \"/nonexistent/dir/x\" for writing"
    );
    std::fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn host_variables_are_set() {
    let mut e = ed("a");
    assert_eq!(
        script(&mut e, &["echo v:progname v:startreason"]),
        "rim normal"
    );
    assert_eq!(
        script(&mut e, &["echo type(v:argv) len(v:argv) > 0"]),
        "3 1"
    );
    #[cfg(not(miri))]
    assert_eq!(
        script(&mut e, &["echo v:starttime > 0 v:progpath != ''"]),
        "1 1"
    );
    // The locale is the one of the environment, `C` without one.
    assert_eq!(script(&mut e, &["echo v:lang != ''"]), "1");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_jump_list_starts_with_the_first_position() {
    // `main()` calls `setpcmark()` once the first buffer is entered: `Ctrl+O` after a move that is no jump goes back there.
    let mut e = ed("a\nb\nc\nd");
    e.finish_start();
    feed(&mut e, "3j\x0f");
    assert_eq!((e.win.line, e.win.col), (0, 0));
    // Still on the first line the entry is a phantom jump (`cleanup_jumplist`): `Ctrl+O` finds nothing.
    let mut e = ed("a\nb");
    e.finish_start();
    feed(&mut e, "\x0f");
    assert_eq!((e.win.line, e.win.col), (0, 0));
    assert_eq!(e.eval_text("len(getjumplist()[0])").unwrap(), "0");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn vim_starting_is_true_until_the_start_is_finished() {
    let mut e = ed("");
    assert_eq!(e.eval_text("has('vim_starting')").unwrap(), "1");
    e.finish_start();
    assert_eq!(e.eval_text("has('vim_starting')").unwrap(), "0");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_typed_here_document_reads_the_lines_typed_next() {
    let mut e = ed("");
    // Not typed (`Editor::command`, a mapping): nothing to read the lines from.
    e.msgs.redir = Some(String::new());
    e.command("let x =<< END");
    assert!(
        e.msgs
            .redir
            .take()
            .unwrap()
            .contains("E991: Cannot use =<< here")
    );
    // Typed: the command line opens again, without the `:`, for each line up to the marker.
    feed(&mut e, ":let x =<< trim END\n");
    assert_eq!(e.mode, Mode::Command(String::new()));
    assert!(!screen(&e.frame(40, 8)).last().unwrap().contains(':'));
    feed(&mut e, "  one\n");
    assert_eq!(e.mode, Mode::Command(String::new()), "still waiting");
    feed(&mut e, "  two\nEND\n");
    assert_eq!(e.mode, Mode::Normal);
    assert_eq!(e.eval_text("string(x)").unwrap(), "['one', 'two']");
    // Esc: the end marker is missing, the lines so far are assigned.
    e.msgs.redir = Some(String::new());
    feed(&mut e, ":let y =<< END\nabc\n\x1b");
    assert_eq!(e.mode, Mode::Normal);
    assert!(
        e.msgs
            .redir
            .take()
            .unwrap()
            .contains("E990: Missing end marker 'END'")
    );
    assert_eq!(e.eval_text("string(y)").unwrap(), "['abc']");
    // A here document inside the argument works anywhere.
    e.command("execute \"let z =<< END\\nl1\\nEND\"");
    assert_eq!(e.eval_text("string(z)").unwrap(), "['l1']");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_typed_append_reads_its_lines_from_the_prompt() {
    let mut e = ed("");
    feed(&mut e, ":append\n");
    assert_eq!(
        e.mode,
        Mode::Command(String::new()),
        "the lines are typed next, without the `:`"
    );
    assert!(!screen(&e.frame(40, 8)).last().unwrap().contains(':'));
    // Autoindent: the next line starts with the indent of the one before.
    feed(&mut e, "  a\n");
    assert_eq!(e.mode, Mode::Command("  ".into()));
    feed(&mut e, "b\n.\n");
    assert_eq!(e.mode, Mode::Normal);
    assert_eq!(
        e.eval_text("string(getline(1, '$'))").unwrap(),
        "['  a', '  b']"
    );
    assert_eq!(e.eval_text("line('.')").unwrap(), "2");
    // Esc ends the text, what was typed stays.
    feed(&mut e, ":insert\nc\n\x1b");
    assert_eq!(e.mode, Mode::Normal);
    assert_eq!(
        e.eval_text("string(getline(1, '$'))").unwrap(),
        "['  a', '  c', '  b']"
    );
}

#[cfg_attr(miri, ignore = "reads a file")]
#[test]
fn quitting_inside_a_function_runs_the_deferred_calls_and_nothing_else() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    // Recorded from Neovim (`:source` of this file with `redir` on): the deferred calls of every running function run at
    // once, the innermost first and each one's last first; the `:finally` and what follows the `:qa!` do not.
    let script = "function E(...)\n  echo 'E' a:000\nendfunction\nfunction Inner()\n  defer E('inner1')\n  defer E('inner2')\n  echo 'in inner'\n  qa!\n  echo 'NOT'\nendfunction\nfunction F()\n  defer E('outer')\n  try\n    call Inner()\n  finally\n    echo 'finally'\n  endtry\n  echo 'NOT after'\nendfunction\ncall F()\necho 'NOT top'\n";
    let dir = temp_dir("defer-quit");
    let file = dir.join("q.vim");
    std::fs::write(&file, script).unwrap();
    let mut e = ed("");
    e.msgs.redir = Some(String::new());
    assert!(!e.command(&format!("source {}", file.display())), "quits");
    assert_eq!(
        e.msgs.redir.take().unwrap(),
        "\nin inner\nE ['inner2']\nE ['inner1']\nE ['outer']"
    );
    // Quitting from a deferred call: the ones that are left still run, the rest of that function does not.
    let script = "function E(...)\n  echo 'E' a:000\nendfunction\nfunction Q()\n  echo 'Q'\n  qa!\n  echo 'NOTQ'\nendfunction\nfunction F()\n  defer E('last')\n  defer Q()\n  defer E('first')\nendfunction\ncall F()\necho 'NOT'\n";
    std::fs::write(&file, script).unwrap();
    let mut e = ed("");
    e.msgs.redir = Some(String::new());
    assert!(!e.command(&format!("source {}", file.display())), "quits");
    assert_eq!(e.msgs.redir.take().unwrap(), "\nE ['first']\nQ\nE ['last']");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn cquit_sets_the_exit_value_that_the_deferred_calls_see() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    // Recorded from Neovim (`nvim --headless -S` of this script, the exit status of the process): `:cquit` skips `QuitPre`, its
    // count is the exit value (1 without one), seen by the deferred calls and `VimLeavePre` in `v:exiting`.
    let script = "func D()\n  echo 'defer' v:exiting v:exitreason\nendfunc\nfunc F()\n  defer D()\n  CMD\nendfunc\nau VimLeavePre * echo 'leave' v:exiting\nau QuitPre * echo 'QuitPre'\necho 'start' v:exiting\ncall F()\n";
    let dir = temp_dir("cquit");
    let file = dir.join("q.vim");
    for (cmd, status, out) in [
        ("cquit 3", 3, "\nstart v:null\ndefer 3 quit\nleave 3"),
        ("cquit", 1, "\nstart v:null\ndefer 1 quit\nleave 1"),
        ("0cquit", 0, "\nstart v:null\ndefer 0 quit\nleave 0"),
        ("quit", 0, "\nstart v:null\nQuitPre\ndefer 0 quit\nleave 0"),
    ] {
        std::fs::write(&file, script.replace("CMD", cmd)).unwrap();
        let mut e = ed("");
        e.msgs.redir = Some(String::new());
        assert!(
            !e.command(&format!("source {}", file.display())),
            "{cmd} quits"
        );
        e.getout();
        assert_eq!(e.msgs.redir.take().unwrap(), out, "{cmd}");
        assert_eq!(e.exit_status(), status, "{cmd}");
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_typed_function_reads_its_body_from_the_prompt() {
    let mut e = ed("");
    feed(&mut e, ":function! Foo(a)\n");
    assert_eq!(
        e.mode,
        Mode::Command(String::new()),
        "the body is typed next"
    );
    feed(&mut e, "  echo a:a\n  if 1\n    echo 2\n  endif\n");
    assert_eq!(e.mode, Mode::Command(String::new()));
    feed(&mut e, "endfunction\n");
    assert_eq!(e.mode, Mode::Normal);
    assert!(e.scripts.funcs.contains_key("Foo"));
    // A function that exists is refused before its body is typed.
    e.msgs.redir = Some(String::new());
    feed(&mut e, ":function Foo()\n");
    assert_eq!(e.mode, Mode::Normal);
    assert!(
        e.msgs
            .redir
            .take()
            .unwrap()
            .contains("E122: Function Foo already exists, add ! to replace it")
    );
    // Esc: the end is missing and nothing is defined.
    e.msgs.redir = Some(String::new());
    feed(&mut e, ":function Bar()\n  echo 1\n\x1b");
    assert_eq!(e.mode, Mode::Normal);
    assert!(
        e.msgs
            .redir
            .take()
            .unwrap()
            .contains("E126: Missing :endfunction")
    );
    assert!(!e.scripts.funcs.contains_key("Bar"));
}

/// Every case was recorded in `nvim --headless -u NONE` (v0.13.0) with `&ts &sw &et &ml &mls` read after loading the file
/// (Neovim's defaults ts=8 sw=8 noet are set first), and the error shown by `:messages`.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn modelines_match_neovim() {
    #[rustfmt::skip]
    type Case = (&'static str, (usize, usize, u8, u8, usize), Option<&'static str>);
    let cases: &[Case] = &[
        ("# vim: set ts=3 sw=5 et:", (3, 5, 1, 1, 5), None),
        ("// vim: ts=3 sw=5", (3, 5, 0, 1, 5), None),
        ("x vim:ts=3:sw=5:", (3, 5, 0, 1, 5), None),
        ("ex: ts=3", (8, 8, 0, 1, 5), None),
        (" ex: ts=3", (3, 8, 0, 1, 5), None),
        ("vi: ts=3", (3, 8, 0, 1, 5), None),
        ("Vim: ts=3", (8, 8, 0, 1, 5), None),
        ("Vim: set ts=3:", (3, 8, 0, 1, 5), None),
        ("vim>800: ts=3", (3, 8, 0, 1, 5), None),
        ("vim>801: ts=3", (8, 8, 0, 1, 5), None),
        ("vim>900: ts=3", (8, 8, 0, 1, 5), None),
        ("vim801: ts=3", (3, 8, 0, 1, 5), None),
        ("vim802: ts=3", (8, 8, 0, 1, 5), None),
        ("vim<802: ts=3", (3, 8, 0, 1, 5), None),
        ("vim<801: ts=3", (8, 8, 0, 1, 5), None),
        ("vim=801: ts=3", (3, 8, 0, 1, 5), None),
        ("vim=802: ts=3", (8, 8, 0, 1, 5), None),
        ("vim: set ts=3 sw=5", (8, 8, 0, 1, 5), None),
        ("vim: set ts=3 sw=5 : sw=9", (3, 5, 0, 1, 5), None),
        ("vim: ts=3:sw=5", (3, 5, 0, 1, 5), None),
        (
            "vim: ts=3\\:sw=5",
            (8, 8, 0, 1, 5),
            Some("Error in modelines:\nline    1:\nE521: Number required after =: ts=3:sw=5"),
        ),
        (
            "vim: set foo=1:",
            (8, 8, 0, 1, 5),
            Some("Error in modelines:\nline    1:\nE518: Unknown option: foo=1"),
        ),
        (
            "vim: ts=3 foo=1 sw=5",
            (3, 8, 0, 1, 5),
            Some("Error in modelines:\nline    1:\nE518: Unknown option: foo=1 "),
        ),
        (
            "vim: ts=3 sw=x sw=5",
            (3, 8, 0, 1, 5),
            Some("Error in modelines:\nline    1:\nE521: Number required after =: sw=x "),
        ),
        ("vim: set noml: ", (8, 8, 0, 0, 5), None),
        ("foo\nvim: ts=3\nbar", (3, 8, 0, 1, 5), None),
        ("vim: ts=3 noet sw=5 et", (3, 5, 1, 1, 5), None),
        (
            "vim: all",
            (8, 8, 0, 1, 5),
            Some("Error in modelines:\nline    1:\nE518: Unknown option: all"),
        ),
        ("vim: ts?", (8, 8, 0, 1, 5), None),
        ("vim: set ts=3 sw=5:: et:", (3, 5, 0, 1, 5), None),
        ("vim: ::ts=3", (3, 8, 0, 1, 5), None),
        ("avim: ts=3", (8, 8, 0, 1, 5), None),
        ("vim:ts=3", (3, 8, 0, 1, 5), None),
        (
            "vim: ml=0 ts=3",
            (8, 8, 0, 1, 5),
            Some("Error in modelines:\nline    1:\nE474: Invalid argument: ml=0 "),
        ),
        ("vim: mls=1\nvim: ts=3", (3, 8, 0, 1, 1), None),
        ("vim: ts=3\n\n\n\n\n\n\n\nvim: sw=5", (3, 5, 0, 1, 5), None),
        ("a\nb\nc\nd\ne\nf\ng\nvim: sw=5", (8, 5, 0, 1, 5), None),
        ("vim: ts=3\nvim: noml\nvim: sw=5", (3, 8, 0, 0, 5), None),
        ("vim: noml\nvim: sw=5", (8, 8, 0, 0, 5), None),
        ("vim: ts=3 ml sw=5", (3, 5, 0, 1, 5), None),
        (
            "vim: sw=5\nvim: foo\nvim: ts=3",
            (8, 5, 0, 1, 5),
            Some("Error in modelines:\nline    2:\nE518: Unknown option: foo"),
        ),
        ("vim-1: ts=3", (8, 8, 0, 1, 5), None),
        ("vim+800: ts=3", (8, 8, 0, 1, 5), None),
        ("vim>+800: ts=3", (3, 8, 0, 1, 5), None),
        ("vim> 800: ts=3", (3, 8, 0, 1, 5), None),
        ("vim99999999999999999999: ts=3", (8, 8, 0, 1, 5), None),
    ];
    for &(text, want, err) in cases {
        let mut e = ed(text);
        (
            e.buf.opts.tabstop,
            e.buf.opts.shiftwidth,
            e.buf.opts.expandtab,
        ) = (8, 8, false);
        e.finish_start();
        let o = &e.buf.opts;
        let got = (
            o.tabstop,
            o.shiftwidth,
            u8::from(o.expandtab),
            u8::from(o.modeline),
            o.modelines as usize,
        );
        assert_eq!(got, want, "{text:?}");
        if let Some(err) = err {
            assert_eq!(e.msg(), err, "{text:?}");
        }
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn modelines_of_a_buffer_are_read_when_it_is_first_shown() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = temp_dir("modeline");
    let (a, b) = (dir.join("a.txt"), dir.join("b.txt"));
    fs::write(&a, "a").unwrap();
    fs::write(&b, "vim: ts=3\n").unwrap();
    let mut e = Editor::open(a).unwrap();
    e.open_more(b.clone()).unwrap();
    e.finish_start();
    assert_ne!(e.buf.opts.tabstop, 3);
    feed(&mut e, &format!(":e {}\n", b.display()));
    assert_eq!(e.buf.opts.tabstop, 3);
    // `:e!` reads the modelines again.
    feed(&mut e, ":set ts=6\n:e!\n");
    assert_eq!(e.buf.opts.tabstop, 3);
    fs::remove_dir_all(&dir).unwrap();
}

/// Recorded in `nvim --headless -u NONE` (v0.13.0): `fileformat` is an ordinary string option.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn fileformat_is_an_option() {
    for (cmd, want) in [
        (":set noff\n", "E474: Invalid argument: noff"),
        (
            ":set ff=foo\n",
            "E474: Invalid value 'foo', expected one of: unix, dos, mac: ff=foo",
        ),
        (
            ":set ff+=dos\n",
            "E474: Invalid value 'unixdos', expected one of: unix, dos, mac: ff+=dos",
        ),
        (
            ":set ff=dos\n:set ff-=dos\n",
            "E474: Invalid value '', expected one of: unix, dos, mac: ff-=dos",
        ),
        (
            ":set ff=dos\n:set ff^=mac\n",
            "E474: Invalid value 'macdos', expected one of: unix, dos, mac: ff^=mac",
        ),
        (":set invff\n", "E474: Invalid argument: invff"),
        (":set ff=dos\n:set ff&\n:set ff?\n", "  fileformat=unix"),
        (":set ff:dos\n:set ff?\n", "  fileformat=dos"),
        (":set fileformat=dos fileformat?\n", "  fileformat=dos"),
        (
            ":set ff=dos ts=3\n:set ff? ts?\n",
            "  fileformat=dos\n  tabstop=3",
        ),
        (":set ff=dos\n:echo &ff\n", "dos"),
        (":let &ff = 'mac'\n:set ff?\n", "  fileformat=mac"),
        (
            ":echo exists('&ff') exists('+ff') &fileformat\n",
            "1 1 unix",
        ),
    ] {
        let mut e = ed("a");
        feed(&mut e, cmd);
        assert_eq!(e.msg(), want, "{cmd:?}");
    }
    let mut e = ed("a");
    feed(&mut e, ":let &ff = 'dos'\n");
    assert_eq!(e.buf.doc.eol(), LineEnding::CrLf);
    feed(&mut e, ":let &ff .= 'x'\n");
    assert_eq!(
        e.msg(),
        "E474: Invalid value 'dosx', expected one of: unix, dos, mac"
    );
}

/// Recorded in `nvim --headless -u NONE` (v0.13.0) for `ts` and the buffers: A has `vim: ts=3 ft=foo`, B and C are plain
/// (the file types are rim's detection by name).
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn modelines_stay_in_their_buffer() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = temp_dir("modeline-local");
    let (a, b, c) = (dir.join("A.txt"), dir.join("B.txt"), dir.join("C.txt"));
    fs::write(&a, "vim: ts=3 ft=foo\n").unwrap();
    fs::write(&b, "b\n").unwrap();
    fs::write(&c, "c\n").unwrap();
    let mut e = Editor::open(a).unwrap();
    e.buf.opts.tabstop = 8;
    e.global_opts.tabstop = 8;
    e.finish_start();
    assert_eq!(
        (e.buf.opts.tabstop, e.buf.opts.filetype.as_str()),
        (3, "foo")
    );
    feed(&mut e, &format!(":e {}\n", b.display()));
    assert_eq!(
        (e.buf.opts.tabstop, e.buf.opts.filetype.as_str()),
        (8, "text")
    );
    // `:set` changes the global value too: the next new buffer gets it, the other ones keep theirs.
    feed(&mut e, &format!(":set ts=5\n:e {}\n", c.display()));
    assert_eq!(e.buf.opts.tabstop, 5);
    feed(&mut e, ":b2\n");
    assert_eq!(e.buf.opts.tabstop, 5);
    feed(&mut e, ":b1\n");
    assert_eq!(
        (e.buf.opts.tabstop, e.buf.opts.filetype.as_str()),
        (3, "foo")
    );
    // `buftype` and `filetype` never become global.
    feed(
        &mut e,
        &format!(
            ":set bt=nofile ft=bar\n:e {}\n",
            dir.join("D.txt").display()
        ),
    );
    assert_eq!(
        (e.buf.opts.buftype.as_str(), e.buf.opts.filetype.as_str()),
        ("", "text")
    );
    fs::remove_dir_all(&dir).unwrap();
}

/// Recorded in `nvim --headless -u NONE` (v0.13.0): options of global scope are shared by every buffer, even when a
/// modeline sets them.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn options_of_global_scope_are_shared() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = temp_dir("modeline-global");
    let (a, b) = (dir.join("A.txt"), dir.join("B.txt"));
    fs::write(&a, "vim: ic\n").unwrap();
    fs::write(&b, "b\n").unwrap();
    let mut e = Editor::open(a).unwrap();
    e.finish_start();
    assert!(e.buf.opts.ignorecase);
    feed(&mut e, &format!(":e {}\n", b.display()));
    assert!(e.buf.opts.ignorecase);
    feed(&mut e, ":set noic\n:b1\n");
    assert!(!e.buf.opts.ignorecase);
    fs::remove_dir_all(&dir).unwrap();
}

/// The window-local options a window has now: `(number, scrolloff)`, the second as `&scrolloff` gives it.
fn win_nu_so(e: &Editor) -> (bool, usize) {
    (
        e.win.opts.number,
        e.win.opts.scrolloff.unwrap_or(e.global_opts.scrolloff),
    )
}

/// Every expected value was recorded in `nvim --headless --cmd 'set nu' -u NONE`: A is `a`, B `vim: nonu`, S
/// `vim: nonu so=7`; C and D are plain.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn window_options_follow_the_window() {
    // The messages name files relative to the current directory, which the corpora of `CWD_CORPORA` change.
    let _cwd = super::script::golden::CWD_LOCK.read();
    let dir = temp_dir("winopts");
    let f = |n: &str, t: &str| {
        let p = dir.join(n);
        fs::write(&p, t).unwrap();
        p
    };
    let (a, b, c, d, s) = (
        f("A.txt", "a\n"),
        f("B.txt", "vim: nonu\n"),
        f("C.txt", "c\n"),
        f("D.txt", "d\n"),
        f("S.txt", "vim: nonu so=7\n"),
    );
    let open = |p: &PathBuf| {
        let mut e = Editor::open(p.clone()).unwrap();
        e.finish_start();
        e
    };
    let nu = |e: &Editor| e.win.opts.number;
    // `:set` in one window leaves the other one alone.
    let mut e = open(&a);
    feed(&mut e, ":sp\n:set nonu\n");
    assert!(!nu(&e));
    feed(&mut e, "\x17w");
    assert!(nu(&e));
    // The buffer a window leaves keeps the options it had there, a new one gets the window's global values.
    let mut e = open(&a);
    feed(&mut e, &format!(":e {}\n:set nonu\n", c.display()));
    assert!(!nu(&e));
    feed(&mut e, ":b1\n");
    assert!(nu(&e));
    feed(&mut e, ":b2\n");
    assert!(!nu(&e));
    feed(&mut e, &format!(":e {}\n", d.display()));
    assert!(!nu(&e));
    // A closed window leaves its options to the buffer; a global value `:set` wrote later is not used for it.
    let mut e = open(&a);
    feed(&mut e, &format!(":sp {}\n", b.display()));
    assert!(!nu(&e));
    feed(&mut e, ":q\n:b2\n");
    assert!(!nu(&e));
    feed(&mut e, &format!(":e {}\n", c.display()));
    assert!(nu(&e));
    // A buffer that another window shows is entered with that window's values.
    let mut e = open(&a);
    feed(&mut e, &format!(":sp {}\n\x17w:b2\n", b.display()));
    assert!(!nu(&e));
    feed(&mut e, &format!(":e {}\n:b2\n", c.display()));
    assert!(!nu(&e));
    let mut e = open(&a);
    feed(&mut e, &format!(":sp {}\n:set nu\n\x17w:b2\n", b.display()));
    assert!(nu(&e));
    // A modeline sets the window's own `scrolloff`; `:set scrolloff` sets the global one and clears the window's.
    let mut e = open(&s);
    assert_eq!(win_nu_so(&e), (false, 7));
    feed(&mut e, ":sp\n");
    assert_eq!(win_nu_so(&e), (false, 7));
    feed(&mut e, ":set so=2\n");
    assert_eq!(win_nu_so(&e).1, 2);
    feed(&mut e, "\x17w");
    assert_eq!(win_nu_so(&e).1, 7);
    feed(&mut e, ":set nu\n");
    assert!(nu(&e));
    feed(&mut e, &format!(":e {}\n", a.display()));
    assert_eq!(win_nu_so(&e), (true, 2));
    feed(&mut e, ":b1\n");
    assert_eq!(win_nu_so(&e), (true, 7));
    let mut e = open(&s);
    feed(&mut e, &format!(":sp {}\n", c.display()));
    assert_eq!(win_nu_so(&e), (true, 0));
    feed(&mut e, "\x17w");
    assert_eq!(win_nu_so(&e), (false, 7));
    feed(&mut e, ":b2\n");
    assert_eq!(win_nu_so(&e), (true, 0));
    feed(&mut e, ":b1\n");
    assert_eq!(win_nu_so(&e), (false, 7));
    // `&number` and `&scrolloff` read the window's values.
    feed(&mut e, ":echo &nu &so\n");
    assert_eq!(e.msg(), "0 7");
    fs::remove_dir_all(&dir).unwrap();
}

/// The cells a Visual block highlights, recorded from Neovim 0.13.0 with `screenattr()` (`tools/block_highlight_probe.vim`, 336
/// cases: `ts` 4 and 8, seven start columns, four heights, six widths, over Tabs, wide chars, an empty and a short line).
/// A line is `ts`, keys, the six rows as `X` (highlighted) and `.`; the cell of the cursor (`?`) is not compared: the
/// cursor is drawn over it (0.13 reports the second cell of a wide char under the cursor, 0.12 did not).
#[cfg_attr(
    miri,
    ignore = "safe editor logic; compares frames with recorded output"
)]
#[test]
fn block_highlight_matches_neovim() {
    use unicode_width::UnicodeWidthChar;
    let probe = include_str!("script/cases/blockhl.tsv");
    let text = "abc\tdef\na\tb\tc\n日本語abc\nx\n\n\t\tz";
    let mut bad = Vec::new();
    for line in probe.lines() {
        let mut f = line.split('\t');
        let (ts, keys) = (f.next().unwrap(), f.next().unwrap());
        let want: Vec<&str> = f.next().unwrap().split('|').collect();
        let (rows, _, _) = snapshot(text, &format!(":set ts={ts} nonu nornu\n{keys}"), 40, 8);
        for (n, (r, w)) in rows.iter().zip(&want).enumerate() {
            let (mut x, mut on, mut got) = (0, false, vec!['.'; 24]);
            for ch in r.chars() {
                match ch {
                    '[' => on = true,
                    ']' => on = false,
                    c => {
                        let cw = c.width().unwrap_or(1);
                        (0..cw)
                            .filter(|k| on && x + k < 24)
                            .for_each(|k| got[x + k] = 'X');
                        x += cw;
                    }
                }
            }
            let wc: Vec<char> = w.chars().collect();
            if !wc.iter().zip(&got).all(|(&w, &g)| w == '?' || w == g) {
                bad.push(format!(
                    "ts={ts} keys={keys:?} row {n}: nvim {} rim {}",
                    want[n],
                    got.iter().collect::<String>()
                ));
            }
        }
    }
    assert!(
        bad.is_empty(),
        "{} rows differ:\n{}",
        bad.len(),
        bad.join("\n")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_typed_ctrl_c_copies_nothing_to_the_other_lines_of_a_block() {
    // Fed through `:normal`, Ctrl-C is an Esc (checked against Neovim, `block3.vim`); typed, it is an interrupt (`got_int`):
    // the count is dropped and `op_insert`, `op_change` copy nothing.
    assert_eq!(
        text(&run("ab\ncd\nef", "l\x16jj3IX\x1b")),
        "aXXXb\ncXXXd\neXXXf"
    );
    assert_eq!(text(&run("ab\ncd\nef", "l\x16jj3IX\x03")), "aXb\ncd\nef");
    assert_eq!(text(&run("abc\ndef", "l\x16jcX\x03")), "aXc\ndf");
    assert_eq!(text(&run("ab\ncd\nef", "l\x16jjAX\x03")), "abX\ncd\nef");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn insert_mode_arrows_stop_at_the_line_ends_and_end_the_repeat() {
    // `ins_left` and `ins_right` do not wrap ('whichwrap' is `b,s`); a cursor key that moves ends the repeat of a count.
    let right = KeyEvent::from(KeyCode::Right);
    let mut e = ed("ab\ncd");
    assert!(feed(&mut e, "A"));
    e.key(right);
    assert_eq!(pos(&e), (0, 2));
    let mut e = ed("ab");
    assert!(feed(&mut e, "3iX"));
    e.key(right);
    assert!(feed(&mut e, "Y\x1b"));
    assert_eq!(text(&e), "XaYb");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn star_takes_the_word_of_one_class() {
    // `find_ident_at_pos`: a word ends where the class of its chars changes (checked against Neovim: `日本語` and `abc` are two).
    let word = |s: &str, keys: &str| run(s, keys).word_under_cursor();
    assert_eq!(word("日本語abc x", ""), Some(("日本語".into(), 0, true)));
    assert_eq!(word("日本語abc x", "3l"), Some(("abc".into(), 3, true)));
    assert_eq!(word("  +++ x", ""), Some(("x".into(), 6, true)));
    assert_eq!(word("  +++", ""), Some(("+++".into(), 2, false)));
    assert_eq!(word("   ", ""), None);
}

#[cfg_attr(miri, ignore = "safe editor logic")]
#[test]
fn freed_undo_headers_let_go_of_their_document_versions() {
    // Every `x` is a step of its own (a typed key in Normal mode syncs): with 'undolevels' 3 only the last four stay.
    let mut e = run(
        &"abcdefghijklmnopqrstuvwxyz".repeat(2),
        ":set undolevels=3\n",
    );
    for _ in 0..40 {
        feed(&mut e, "x");
    }
    assert!(
        e.buf.doc.history_len() <= 6,
        "{} versions kept",
        e.buf.doc.history_len()
    );
    let after = text(&e);
    // `u_savecommon` frees before it adds: 'undolevels' + 1 steps. They undo through the renumbered versions, redo goes back,
    // and there is no fifth.
    feed(&mut e, "uuuu");
    assert_eq!(text(&e).len(), after.len() + 4);
    feed(&mut e, "u");
    assert_eq!(text(&e).len(), after.len() + 4);
    feed(&mut e, "\x12\x12\x12\x12");
    assert_eq!(text(&e), after);
    // A branch made after an undo is kept as well while it is one of the newest steps.
    feed(&mut e, "uuiZ\x1b");
    feed(&mut e, "uu");
    feed(&mut e, "\x12\x12");
    assert!(e.buf.doc.history_len() <= 8);
    // No undo at all keeps the current version and the one an edit has just made.
    feed(&mut e, ":set undolevels=-1\n");
    for _ in 0..5 {
        feed(&mut e, "x");
    }
    assert!(
        e.buf.doc.history_len() <= 2,
        "{} versions kept",
        e.buf.doc.history_len()
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn confirm_sees_the_line_break_after_the_last_line() {
    // Values recorded from Neovim 0.13.0: the break after the last line is a match of `\n`, asked about last.
    for (keys, want) in [
        ("yy", "a-b-"),
        ("yn", "a-b"),
        ("ny", "a\nb-"),
        ("a", "a-b-"),
        ("yq", "a-b"),
        ("yl", "a-b-"),
    ] {
        let mut e = ed("a\nb");
        feed(&mut e, &format!(":%s/\\n/-/gc\n{keys}"));
        assert_eq!(text(&e), want, "{keys}");
    }
}

#[cfg_attr(
    miri,
    ignore = "reads the current directory and the file system; safe editor logic"
)]
#[test]
fn file_name_modifiers_know_the_current_directory_and_the_home() {
    let _cwd = super::script::golden::CWD_LOCK.read();
    let mut e = ed("");
    e.buf.path = None;
    let cwd = std::env::current_dir()
        .unwrap()
        .to_string_lossy()
        .into_owned();
    // `:p` of a relative name (`path_to_absolute`), `:.` takes the directory away again, `:~` makes the home directory `~`.
    assert_eq!(
        script(&mut e, &["echo fnamemodify('x/y', ':p')"]),
        format!("{cwd}/x/y")
    );
    assert_eq!(script(&mut e, &["echo fnamemodify('x/y', ':p:.')"]), "x/y");
    assert_eq!(script(&mut e, &["echo fnamemodify('x/y', ':.')"]), "x/y");
    assert_eq!(
        script(&mut e, &["echo fnamemodify('', ':p')"]),
        format!("{cwd}/").replace("//", "/")
    );
    // The current directory itself, as a directory, ends in a separator.
    assert_eq!(
        script(&mut e, &["echo fnamemodify('.', ':p')"]),
        format!("{cwd}/")
    );
    assert_eq!(script(&mut e, &["echo fnamemodify('.', ':p:h')"]), cwd);
    let home = std::env::var("HOME").unwrap_or_default();
    if !home.is_empty() && home != "/" {
        assert_eq!(
            script(&mut e, &[&format!("echo fnamemodify('{home}/x', ':~')")]),
            "~/x"
        );
        assert_eq!(
            script(&mut e, &["echo fnamemodify('~/x', ':p')"]),
            format!("{home}/x")
        );
    }
    // `%:p` of a buffer without a name is the directory, `%:p:h` its parent.
    assert_eq!(script(&mut e, &["echo expand('%:p')"]), "");
    assert_eq!(script(&mut e, &["echo expand('%:p:h')"]), cwd);
}

#[cfg_attr(miri, ignore = "reads files; safe editor logic")]
#[test]
fn an_unreadable_file_is_reported_when_it_is_entered() {
    use std::os::unix::fs::PermissionsExt;
    let dir = temp_dir("unreadable");
    fs::write(dir.join("ok"), "x\n").unwrap();
    fs::write(dir.join("no"), "secret\n").unwrap();
    fs::set_permissions(dir.join("no"), fs::Permissions::from_mode(0o000)).unwrap();
    // Root reads anything: nothing to see then.
    if fs::read_to_string(dir.join("no")).is_ok() {
        return;
    }
    // As a second file it is not read at the start; entering it says `[Permission Denied]` and makes the buffer 'readonly'.
    let mut e = Editor::open(dir.join("ok")).unwrap();
    e.open_more(dir.join("no")).unwrap();
    script(&mut e, &["bnext"]);
    assert!(e.msg().ends_with("[Permission Denied]"), "{}", e.msg());
    assert_eq!(script(&mut e, &["echo &readonly"]), "1");
    // As the first file it is an empty buffer too, not an error.
    let e = Editor::open(dir.join("no")).unwrap();
    assert!(
        e.buf.opts.readonly && e.msg().ends_with("[Permission Denied]"),
        "{}",
        e.msg()
    );
    // A directory is an empty buffer; `shortmess` without `F` says so.
    let mut e = Editor::open(dir.clone()).unwrap();
    assert_eq!(text(&e), "");
    script(&mut e, &["set shortmess-=F", "e ."]);
    assert!(e.msg().contains("is a directory"), "{}", e.msg());
    fs::set_permissions(dir.join("no"), fs::Permissions::from_mode(0o644)).unwrap();
}

/// Cost of the clock read after every Normal mode key (`b_last_used`, `normal_redraw`); run it with
/// `cargo test --release -p rim -- --ignored --nocapture key_clock_cost` (numbers in docs/guides/benchmarks.md).
#[ignore = "benchmark"]
#[test]
fn key_clock_cost() {
    use std::time::Instant;
    let text = "the quick brown fox jumps over the lazy dog\n".repeat(200);
    let keys = ["l", "w", "j", "h", "b", "k", "e", "0", "$", "x", "u"];
    let (mut best_key, mut best_now) = (f64::MAX, f64::MAX);
    for _ in 0..7 {
        let mut e = ed(&text);
        let n = 200_000usize;
        let t = Instant::now();
        for i in 0..n {
            feed(&mut e, keys[i % keys.len()]);
        }
        best_key = best_key.min(t.elapsed().as_nanos() as f64 / n as f64);
        let t = Instant::now();
        let mut sum = 0i64;
        for _ in 0..n {
            sum = sum.wrapping_add(undo::now());
        }
        std::hint::black_box(sum);
        best_now = best_now.min(t.elapsed().as_nanos() as f64 / n as f64);
    }
    println!(
        "per Normal key: {best_key:.0} ns; one clock read: {best_now:.0} ns ({:.1}% of a key)",
        best_now / best_key * 100.0
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn matchlist_gives_the_groups_of_the_pattern() {
    // The groups cannot be recorded against Neovim (its `\(` is not the `(` of Rust's dialect): one test of its own.
    let mut e = ed("");
    assert_eq!(
        script(&mut e, &["echo matchlist('foobar', '(foo)(bar)')"]),
        "['foobar', 'foo', 'bar', '', '', '', '', '', '', '']"
    );
    assert_eq!(
        script(&mut e, &["echo matchlist('xay', 'a(b)?')"]),
        "['a', '', '', '', '', '', '', '', '', '']"
    );
    assert_eq!(
        script(&mut e, &["echo matchstrpos('xaby', '(a)b')"]),
        "['ab', 1, 3]"
    );
    assert_eq!(
        script(&mut e, &["echo matchstrpos(['x', 'ab'], 'b')"]),
        "['b', 1, 1, 2]"
    );
}

/// Cost of scanning text into clusters (`graphemes::cells`) after `complex` learned the chars drawn as `^A` and `<80>`; run with
/// `cargo test --release -p rim -- --ignored --nocapture grapheme_scan_cost` (numbers in docs/guides/benchmarks.md).
#[ignore = "benchmark"]
#[test]
fn grapheme_scan_cost() {
    use std::time::Instant;
    let texts = [
        (
            "ASCII",
            "the quick brown fox jumps over the lazy dog ".repeat(2000),
        ),
        (
            "Latin-1 (C2 leads: £ ° ¿)",
            "the £ quick ° brown ¿ fox jumps over the lazy dog ".repeat(2000),
        ),
        (
            "Latin (é)",
            "thé quick browñ fox jumps över thé lazy dog ".repeat(2000),
        ),
        (
            "CJK",
            "日本語のテキストです。これは長い行です。".repeat(2000),
        ),
    ];
    for (name, t) in &texts {
        let mut best = f64::MAX;
        for _ in 0..7 {
            let start = Instant::now();
            let mut cells = 0usize;
            for _ in 0..20 {
                cells += graphemes::cells(
                    t,
                    0,
                    0,
                    graphemes::Tabs::every(8),
                    graphemes::Wrap::NONE,
                    usize::MAX,
                )
                .map(|c| c.cells)
                .sum::<usize>();
            }
            std::hint::black_box(cells);
            best = best.min(start.elapsed().as_nanos() as f64 / (20 * t.chars().count()) as f64);
        }
        println!("{name}: {best:.2} ns per char");
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_size_of_the_terminal_is_known_before_the_first_frame() {
    // The init file runs in a window of the real size: `50G` puts the cursor line in the middle of it.
    let mut e = ed(&lines(100));
    e.set_size(40, 12);
    feed(&mut e, "50G");
    e.update_topline();
    assert_eq!(e.win.top, 44);
    let f = e.frame(40, 12);
    assert_eq!(e.win.top, 44);
    drop(f);
}

#[cfg_attr(miri, ignore = "safe editor logic")]
#[test]
fn horizontal_wheel_shift_wheel_and_scroll_options() {
    use crate::keys::{MouseEvent, MouseEventKind as K};
    let t0 = std::time::Instant::now();
    let wheel = |e: &mut Editor, kind, mods| {
        e.mouse(
            MouseEvent {
                kind,
                column: 5,
                row: 2,
                modifiers: mods,
            },
            t0,
        )
    };
    // A window that does not wrap: the wheel to the right scrolls `mousescroll` hor columns, Shift a whole window width.
    let mut e = ed(&"x".repeat(200));
    e.frame(30, 8);
    feed(&mut e, ":set nowrap nonumber\n");
    e.frame(30, 8);
    wheel(&mut e, K::ScrollRight, KeyModifiers::NONE);
    assert_eq!(e.win.left, 6);
    wheel(&mut e, K::ScrollRight, KeyModifiers::SHIFT);
    // `w_view_width`: the whole width of the window, the number column too.
    assert_eq!(e.win.left, 6 + 30);
    wheel(&mut e, K::ScrollLeft, KeyModifiers::NONE);
    assert_eq!(e.win.left, 30);
    // `zh`/`zl` keep the cursor in what is shown; `zs`/`ze` put it at the edges.
    // The keys run one after the other: the window is not redrawn between them, so `zl` goes on from the column it had.
    feed(&mut e, "0zl");
    assert_eq!(e.win.left, 31);
    // Shift+wheel in Normal mode is a page (`pagescroll`), Ctrl the same.
    let mut e = ed(&lines(100));
    e.frame(30, 12);
    wheel(&mut e, K::ScrollDown, KeyModifiers::SHIFT);
    assert!(e.win.top >= 9, "a page, got {}", e.win.top);
    // 'window' and 'scroll' are what `CTRL-F` and `CTRL-D` use.
    let mut e = ed(&lines(100));
    e.frame(30, 12);
    feed(&mut e, ":set scroll=2\n\x04");
    assert_eq!(e.win.line, 2);
    feed(&mut e, ":set window=5\n\x06");
    assert_eq!(e.win.top, 2 + 3);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn cpo_n_wrapped_rows_start_under_the_number() {
    let mut e = ed("abcdefghijklmnopqrstuvwxyz\nxy");
    feed(&mut e, ":set number numberwidth=2 cpoptions+=n\n");
    let f = e.frame(9, 6);
    // `win_col_off2`: the first row has the text width, the rows after it the whole window.
    assert_eq!(
        screen(&f)[..5],
        ["1 abcdefg", "hijklmnop", "qrstuvwxy", "z", "1 xy"]
    );
    // `p` is the 16th cell: the 9th of the second row, which has no number column.
    feed(&mut e, "15l");
    let f = e.frame(9, 6);
    assert_eq!(f.cursor, (8, 1));
    // `gj` adds `width2` to the column wanted (`nv_screengo`): it is a column of the whole line, so on the screen it moves
    // right by the width of the number column.
    feed(&mut e, "0gj");
    assert_eq!(pos(&e), (0, 9));
    feed(&mut e, "gj");
    assert_eq!(pos(&e), (0, 18));
    feed(&mut e, "gkgk");
    assert_eq!(pos(&e), (0, 0));
    // Without 'cpoptions' `n` every row has the text width.
    feed(&mut e, ":set cpoptions-=n\n");
    let f = e.frame(9, 6);
    assert_eq!(screen(&f)[..3], ["1 abcdefg", "  hijklmn", "  opqrstu"]);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn wrap_rows_and_borders() {
    use super::graphemes::Wrap;
    let w = Wrap::new(7, 9);
    assert_eq!(
        [
            w.row_of(0),
            w.row_of(6),
            w.row_of(7),
            w.row_of(15),
            w.row_of(16)
        ],
        [0, 0, 1, 1, 2]
    );
    assert_eq!([w.row_start(0), w.row_start(1), w.row_start(2)], [0, 7, 16]);
    assert_eq!(
        [
            w.at_border(5),
            w.at_border(6),
            w.at_border(7),
            w.at_border(15),
            w.at_border(16)
        ],
        [false, true, false, true, false]
    );
    assert!(!Wrap::NONE.at_border(usize::MAX - 1) && Wrap::NONE.is_none());
    assert_eq!((w.row_width(0), w.row_width(3)), (7, 9));
    assert_eq!(Wrap::from(4), Wrap::new(4, 4));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_fixed_height_window_split_with_laststatus_1_uses_every_row() {
    let mut e = ed("a\nb");
    feed(&mut e, ":set laststatus=1 winfixheight\n");
    e.frame(80, 24);
    feed(&mut e, ":new\n");
    e.frame(80, 24);
    // Recorded with Neovim 0.13.0 (`lines=24 ls=1`, `:set wfh`, `:new`): 11 and 10 text rows and the status rows; 0.12 left a row
    // over (`oldwin_height` lost the status row twice).
    let text = |e: &Editor| {
        e.win_rects()
            .iter()
            .map(|(_, r)| r.h - 1)
            .collect::<Vec<_>>()
    };
    let heights: Vec<usize> = text(&e);
    assert_eq!(heights, [11, 10]);
    feed(&mut e, ":close\n");
    e.frame(80, 24);
    assert_eq!(text(&e), [23]);
    // A height that is not the one of the top frame is made of its rows (`frame_new_height` with `set_ch`): the command line gets one.
    feed(&mut e, ":resize 22\n");
    e.frame(80, 24);
    assert_eq!((text(&e), e.buf.opts.cmdheight), (vec![22], 2));
    feed(&mut e, ":resize 23\n");
    e.frame(80, 24);
    assert_eq!((text(&e), e.buf.opts.cmdheight), (vec![23], 1));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn laststatus_without_room_keeps_the_layout() {
    let mut e = ed("a\nb");
    feed(&mut e, ":set laststatus=0 winminheight=0\n");
    e.frame(80, 8);
    feed(&mut e, ":resize 3\n");
    e.frame(80, 8);
    feed(&mut e, ":sp\n");
    e.frame(80, 8);
    let text = |e: &Editor| {
        e.win_rects()
            .iter()
            .map(|(_, r)| r.h - 1)
            .collect::<Vec<_>>()
    };
    assert_eq!(text(&e), [1, 1]);
    // Neovim: `E36: Not enough room` for the status row of the bottom window, which keeps its size.
    feed(&mut e, ":set laststatus=2\n");
    assert_eq!(text(&e), [1, 1]);
    // Closing a window gives the other the rows: its text and its status row.
    feed(&mut e, ":close\n");
    e.frame(80, 8);
    assert_eq!(text(&e), [2]);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn laststatus_3_draws_separators_and_one_status_line() {
    let mut e = ed("a\nb");
    feed(&mut e, ":set laststatus=3\n:sp\n");
    let rows = screen(&e.frame(60, 8));
    // Two windows: the one above has a horizontal separator instead of its status row, the one below none, and the single status
    // line of the current window is the last row of the windows (`global_stl_height`), with the ruler in it.
    assert!(
        rows[3].chars().all(|c| c == '─') && rows[3].chars().count() == 60,
        "{rows:?}"
    );
    assert!(
        rows[6].contains("nonexistent") && rows[6].contains("1,1"),
        "{rows:?}"
    );
    assert_eq!(
        rows.iter().filter(|r| r.contains("nonexistent")).count(),
        1,
        "{rows:?}"
    );
    assert!(!rows[7].contains("1,1"), "{rows:?}");
    // Side by side: the vertical separator covers the text rows only and the global line is below both.
    feed(&mut e, ":only\n:vs\n");
    let rows = screen(&e.frame(60, 8));
    assert!(rows[..6].iter().all(|r| r.contains('│')), "{rows:?}");
    assert!(
        !rows[6].contains('│') && rows[6].contains("nonexistent"),
        "{rows:?}"
    );
    // The separators that meet get a joining character.
    feed(&mut e, ":wincmd l\n:sp\n");
    let rows = screen(&e.frame(60, 8));
    assert!(
        rows.iter().any(|r| r.contains('┤') || r.contains('├')),
        "{rows:?}"
    );
    // `:set laststatus=2` goes back to a status row for each window.
    feed(&mut e, ":set laststatus=2\n");
    let rows = screen(&e.frame(60, 8));
    assert!(
        rows.iter().filter(|r| r.contains("rim-test")).count() >= 2,
        "{rows:?}"
    );
    assert!(!rows.iter().any(|r| r.contains('─')), "{rows:?}");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn foldtext_list_chunks_are_drawn_with_their_groups() {
    let mut e = run("one\n  two\nthree\nfour", "jzfj");
    script(
        &mut e,
        &[
            "set ts=8",
            "highlight Mine ctermfg=1 cterm=bold",
            "let &fdt = '[[\"ab\", \"Mine\"], [\"c\\td\"], [\"e\", [\"Mine\", \"Comment\"]]]'",
        ],
    );
    let f = e.frame(20, 5);
    let spans: Vec<(&str, Style)> = f.rows[1][1..]
        .iter()
        .map(|s| (s.text.as_str(), s.style))
        .collect();
    let Style::Syntax(mine) = spans[0].1 else {
        panic!("{spans:?}")
    };
    assert_eq!(mine.fg, Some(crate::editor::highlight::Color::Ansi(1)));
    assert_eq!(&spans[0].0, &"ab");
    // A Tab pads from the start of the text (`tabstop_padding(vcol)`), the plain chunk keeps `Folded` underneath.
    assert_eq!(spans[1].0, "c     d");
    assert!(matches!(spans[1].1, Style::Syntax(_)));
    assert_eq!(spans.last().unwrap().1, Style::Folded);
    assert_eq!(
        f.rows[1]
            .iter()
            .map(|s| s.text.chars().count())
            .sum::<usize>(),
        20
    );
    // A group by its number, one that is not there is no highlight.
    let mine = e.hl_groups.check_group("Mine");
    script(
        &mut e,
        &[&format!("let &fdt = '[[\"n\", {mine}], [\"m\", 9999]]'")],
    );
    let f = e.frame(20, 5);
    let Style::Syntax(by_number) = f.rows[1][1].style else {
        panic!("{:?}", f.rows[1])
    };
    assert_eq!(by_number.fg, Some(crate::editor::highlight::Color::Ansi(1)));
    assert_eq!(f.rows[1][2].text, "m");
    // An invalid chunk is an error: the default text.
    script(&mut e, &["let &fdt = '[[1.5]]'"]);
    let f = e.frame(30, 5);
    assert_eq!(
        f.rows[1]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
            .trim_end_matches('\u{b7}'),
        "2 +--  2 lines folded "
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn closed_fold_is_one_row_of_text_and_fill() {
    let mut e = run("one\n  two\nthree\nfour", "jzfj");
    let f = e.frame(20, 5);
    let row = |i: usize| {
        f.rows[i]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
    };
    assert_eq!(row(0), "1 one");
    assert_eq!(row(1), "2 +--  2 lines: two\u{b7}");
    assert_eq!(f.rows[1][1].style, Style::Folded);
    assert_eq!(row(2), "1 four");
    assert_eq!(f.cursor, (2, 1));
    // The text may be wider than the window: it is cut.
    let f = e.frame(8, 5);
    assert_eq!(
        f.rows[1]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>(),
        "2 +--  2"
    );
    // A custom 'foldtext', and the fold opened again.
    script(&mut e, &["let &fdt = 'v:folddashes . v:foldstart'"]);
    let f = e.frame(12, 5);
    assert_eq!(
        f.rows[1]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>(),
        "2 -2\u{b7}\u{b7}\u{b7}\u{b7}\u{b7}\u{b7}\u{b7}\u{b7}"
    );
    script(&mut e, &["normal! zo"]);
    let f = e.frame(12, 5);
    assert_eq!(
        f.rows[1]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
            .trim_end(),
        "2   two"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn fold_column_marks_the_folds_and_a_click_opens_or_closes_them() {
    let mut e = ed("a\nb\nc\nd\ne\nf");
    script(&mut e, &["set nonu nornu fdc=3", "2,4fold", "normal! zR"]);
    let f = e.frame(10, 8);
    let row = |i: usize| {
        f.rows[i]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
    };
    assert_eq!(row(0).trim_end(), "   a");
    assert_eq!(row(1).trim_end(), "-  b");
    assert_eq!(row(2).trim_end(), "\u{2502}  c");
    assert_eq!(row(3).trim_end(), "\u{2502}  d");
    assert_eq!(row(4).trim_end(), "   e");
    assert_eq!(f.rows[1][0].style, Style::FoldColumn);
    // 'cursorline' draws the fold column of the cursor line with `CursorLineFold`.
    script(&mut e, &["set cul", "normal! 2G"]);
    let f = e.frame(10, 8);
    assert_eq!(f.rows[1][0].style, Style::CursorFoldColumn);
    assert_eq!(f.rows[2][0].style, Style::FoldColumn);
    script(&mut e, &["set nocul", "normal! 1G"]);
    // A click on the `-` closes the fold, a click on the `+` opens it; the cursor stays.
    use crate::keys::{KeyModifiers, MouseButton, MouseEvent, MouseEventKind};
    let click = |e: &mut Editor| {
        e.mouse(
            MouseEvent {
                kind: MouseEventKind::Down(MouseButton::Left),
                column: 0,
                row: 1,
                modifiers: KeyModifiers::NONE,
            },
            std::time::Instant::now(),
        )
    };
    click(&mut e);
    assert_eq!(e.has_folding(2), Some((2, 4)));
    let f = e.frame(10, 8);
    assert_eq!(
        f.rows[1]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
            .chars()
            .next(),
        Some('+')
    );
    assert_eq!((e.win.line, e.win.col), (0, 0));
    click(&mut e);
    assert_eq!(e.has_folding(2), None);
    // 'foldcolumn' auto:N is as deep as the folds, at most N.
    script(&mut e, &["set fdc=auto:5"]);
    assert_eq!(e.fdc_count(), 1);
    script(&mut e, &["3,3fold", "set fdc=auto:1"]);
    assert_eq!(e.fdc_count(), 1);
    script(&mut e, &["set fdc=0"]);
    assert_eq!(e.fdc_count(), 0);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn fillchars_set_the_fold_chars() {
    let mut e = ed("one\ntwo\nthree");
    script(&mut e, &["set nonu nornu fdc=1", "2,3fold"]);
    assert_eq!(script(&mut e, &["set fcs?"]), "  fillchars=");
    script(
        &mut e,
        &["set fcs=fold:=,foldclose:>,foldopen:v,foldsep:\\|"],
    );
    let f = e.frame(24, 5);
    let row = |i: usize| {
        f.rows[i]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
    };
    assert_eq!(row(1), ">+--  2 lines: two======");
    script(&mut e, &["normal! 2Gzo"]);
    let f = e.frame(10, 5);
    assert_eq!(
        f.rows[1]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
            .chars()
            .next(),
        Some('v')
    );
    assert_eq!(
        f.rows[2]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
            .chars()
            .next(),
        Some('|')
    );
    assert_eq!(
        script(&mut e, &["set fcs=fold:xy"]),
        "E1511: Wrong number of characters for field \"fold\": fcs=fold:xy"
    );
    assert_eq!(
        script(&mut e, &["set fcs=fold:"]),
        "E1511: Wrong number of characters for field \"fold\": fcs=fold:"
    );
    assert_eq!(
        script(&mut e, &["set fcs=nope:x"]),
        "E474: Invalid argument: fcs=nope:x"
    );
    assert_eq!(
        script(&mut e, &["set fcs=fold:\u{65e5}"]),
        "E1512: Wrong character width for field \"fold\": fcs=fold:\u{65e5}"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn fillchars_is_global_local() {
    let mut e = ed("one\ntwo\nthree");
    script(
        &mut e,
        &[
            "set nonu nornu fdc=0",
            "2,3fold",
            "set fcs=fold:=",
            "setlocal fcs=fold:-",
        ],
    );
    let row = |e: &mut Editor| {
        e.frame(24, 5).rows[1]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
    };
    assert_eq!(row(&mut e), "+--  2 lines: two-------");
    // `:set` leaves the window on the global value again; a refused value changes nothing.
    script(&mut e, &["setlocal fcs=fold:-", "set fcs=fold:x"]);
    assert_eq!(row(&mut e), "+--  2 lines: twoxxxxxxx");
    script(&mut e, &["set fcs=fold:=", "setlocal fcs=fold:-"]);
    assert!(script(&mut e, &["setlocal"]).contains("fillchars=fold:-"));
    assert!(script(&mut e, &["setglobal"]).contains("fillchars=fold:="));
    script(&mut e, &["setlocal fcs=fold:-"]);
    assert!(script(&mut e, &["set fcs=fold:xy"]).starts_with("E1511"));
    script(&mut e, &["redraw"]);
    assert_eq!(row(&mut e), "+--  2 lines: two-------");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn rows_past_the_last_line_show_eob_at_column_zero() {
    let mut e = ed("one\ntwo");
    script(&mut e, &["set nu fdc=2 scl=yes"]);
    let row = |e: &mut Editor, n: usize| e.frame(24, 5).rows[n].clone();
    // The whole row has the style of the `~` (the cells after it are cleared with it).
    let pad = |c: &str, w: usize| {
        vec![Span {
            style: Style::EndOfBuffer,
            text: format!("{c}{}", " ".repeat(w - 1)),
        }]
    };
    assert_eq!(row(&mut e, 2), pad("~", 24));
    script(&mut e, &["set fcs=eob:\\ "]);
    assert_eq!(row(&mut e, 2), pad(" ", 24));
    script(&mut e, &["setlocal fcs=eob:x"]);
    assert_eq!(row(&mut e, 3), pad("x", 24));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn written_message_is_neovims() {
    use super::ex::written_msg;
    use piece_tree::LineEnding::{Cr, CrLf, Lf};
    assert_eq!(
        written_msg("f", false, Lf, false, 2, 4),
        "\"f\" 2L, 4B written"
    );
    assert_eq!(
        written_msg("f", true, CrLf, false, 2, 6),
        "\"f\" [New][dos] 2L, 6B written"
    );
    assert_eq!(
        written_msg("f", false, Cr, true, 0, 0),
        "\"f\" [noeol][mac] 0L, 0B written"
    );
}

#[cfg_attr(miri, ignore = "writes files; safe editor logic")]
#[test]
fn silent_write_says_nothing_when_it_ends() {
    let dir = temp_dir("silentw");
    let path = dir.join("f.txt");
    fs::write(&path, "a\n").unwrap();
    let mut e = Editor::open(path).unwrap();
    e.msgs.clear();
    feed(&mut e, "x:silent w\n");
    assert_eq!(e.msg(), "");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn setcellwidths_changes_the_rows_of_a_line() {
    let mut e = ed(&format!("{}\nend", "\u{2600}".repeat(15)));
    script(&mut e, &["set nonu nornu wrap"]);
    let end_row =
        |e: &mut Editor| (0..5).find(|&i| sign_row(&e.frame(10, 6), i).starts_with("end"));
    // One cell each: 15 cells are two rows of 10; two cells each, three rows. The rows kept from the last frame are laid out again.
    assert_eq!(end_row(&mut e), Some(2));
    script(&mut e, &["call setcellwidths([[0x2600, 0x2600, 2]])"]);
    assert_eq!(end_row(&mut e), Some(3));
    script(&mut e, &["call setcellwidths([])"]);
    assert_eq!(end_row(&mut e), Some(2));
}

fn sign_row(f: &super::render::Frame, i: usize) -> String {
    f.rows[i]
        .iter()
        .map(|s| s.text.as_str())
        .collect::<String>()
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn sign_column_follows_signcolumn() {
    let mut e = ed("one\ntwo\nthree");
    script(
        &mut e,
        &[
            "set nonu nornu",
            "sign define a text=A texthl=Todo",
            "sign define b text=B",
        ],
    );
    // `auto`: no column without a sign.
    assert_eq!(sign_row(&e.frame(12, 6), 0).trim_end(), "one");
    script(&mut e, &["sign place 1 line=2 name=a buffer=1"]);
    let f = e.frame(12, 6);
    assert_eq!(sign_row(&f, 0).trim_end(), "  one");
    assert_eq!(sign_row(&f, 1).trim_end(), "A two");
    // `no` hides it, `yes` keeps it without signs, `yes:2` is two signs wide.
    script(&mut e, &["set scl=no"]);
    assert_eq!(sign_row(&e.frame(12, 6), 1).trim_end(), "two");
    script(&mut e, &["sign unplace *", "set scl=yes"]);
    assert_eq!(sign_row(&e.frame(12, 6), 0).trim_end(), "  one");
    script(&mut e, &["set scl=yes:2"]);
    assert_eq!(sign_row(&e.frame(12, 6), 0).trim_end(), "    one");
    // `auto:3` grows with the signs of a line, the highest priority first.
    script(
        &mut e,
        &[
            "set scl=auto:3",
            "sign place 1 line=3 name=a priority=5 buffer=1",
            "sign place 2 line=3 name=b priority=20 buffer=1",
        ],
    );
    let f = e.frame(12, 6);
    assert_eq!(sign_row(&f, 0).trim_end(), "    one");
    assert_eq!(sign_row(&f, 2).trim_end(), "B A three");
    script(&mut e, &["set scl=auto:1-3"]);
    assert_eq!(sign_row(&e.frame(12, 6), 0).trim_end(), "    one");
    // A refused value changes nothing.
    assert!(script(&mut e, &["set scl=auto:3-1"]).contains("E474"));
    assert!(script(&mut e, &["set scl=maybe"]).contains("E474"));
    assert_eq!(e.win.opts.fold.signcolumn, "auto:1-3");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn sign_in_the_number_column_and_highlights() {
    let mut e = ed("one\ntwo\nthree");
    script(
        &mut e,
        &[
            "set nu nornu scl=number",
            "sign define a text=A texthl=Todo numhl=Search linehl=Visual",
            "sign place 1 line=2 name=a buffer=1",
        ],
    );
    let f = e.frame(14, 6);
    assert_eq!(sign_row(&f, 0).trim_end(), " 1 one");
    assert_eq!(sign_row(&f, 1).trim_end(), "A  two");
    assert_eq!(sign_row(&f, 2).trim_end(), " 3 three");
    // 'linehl' goes over the text of the line, and to the end of the window.
    assert!(matches!(
        f.rows[1].last().map(|s| s.style),
        Some(super::render::Style::Dual(..))
    ));
    // `auto` keeps the number column and puts the sign column before it.
    script(&mut e, &["set scl=auto"]);
    assert_eq!(sign_row(&e.frame(14, 6), 1).trim_end(), "A 2 two");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn statuscolumn_replaces_the_columns_before_the_text() {
    let mut e = ed("one\ntwo\nthree\nfour");
    script(&mut e, &["set nu nornu nuw=4", "let &stc = '%l |'"]);
    let f = e.frame(14, 8);
    // 'numberwidth' cells to start with, the format is wider than that: the column grows to hold it.
    assert_eq!(sign_row(&f, 0).trim_end(), " 1 |one");
    assert_eq!(sign_row(&f, 3).trim_end(), " 4 |four");
    // `%=` pushes to the right in the width the column has.
    script(&mut e, &["let &stc = '%=%l|'"]);
    assert_eq!(sign_row(&e.frame(14, 8), 1).trim_end(), "  2|two");
    // `%{v:virtnum}` is 0 for the line itself.
    script(&mut e, &["let &stc = '%{v:virtnum}|%l|'"]);
    assert_eq!(sign_row(&e.frame(14, 8), 0).trim_end(), "0|1|one");
    // An error in the format puts the option back to its default.
    script(&mut e, &["let &stc = '%{1+}'"]);
    let f = e.frame(14, 8);
    assert_eq!(sign_row(&f, 0).trim_end(), "  1 one");
    assert!(e.win.opts.fold.statuscolumn.is_empty());
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn statuscolumn_wraps_and_numbers_the_screen_rows() {
    let mut e = ed("a long line that wraps over rows\nb");
    script(
        &mut e,
        &["set nu nornu wrap", "let &stc = '%{v:virtnum}:%l|'"],
    );
    let f = e.frame(18, 8);
    let rows: Vec<String> = (0..4).map(|i| sign_row(&f, i)).collect();
    assert!(rows[0].starts_with("0:1|a long"), "{rows:?}");
    assert!(rows[1].starts_with("1:|"), "{rows:?}");
    assert!(rows[2].starts_with("2:|"), "{rows:?}");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn statuscolumn_draws_the_sign_and_fold_columns() {
    let mut e = ed("one\ntwo\nthree\nfour\nfive");
    script(
        &mut e,
        &[
            "set nu nornu nuw=4 fdc=1 scl=yes",
            "sign define a text=A texthl=Todo",
            "sign place 1 line=2 name=a buffer=1",
            "2,3fold",
            "let &stc = '%C%s%=%l '",
        ],
    );
    let f = e.frame(24, 8);
    assert_eq!(sign_row(&f, 0).trim_end(), "     1 one");
    assert!(
        sign_row(&f, 1).starts_with("+A   2 +--"),
        "{:?}",
        sign_row(&f, 1)
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn a_click_in_the_statuscolumn_runs_its_function_and_toggles_folds() {
    use crate::keys::{KeyModifiers, MouseButton, MouseEvent, MouseEventKind};
    let mut e = ed("one\ntwo\nthree\nfour\nfive");
    script(
        &mut e,
        &[
            "set nu nornu nuw=4 fdc=1",
            "let g:clicks = []",
            "function! Cb(minwid, clicks, button, mods) abort\n  call add(g:clicks, [a:minwid, a:clicks, a:button, a:mods, line('.')])\nendfunction",
            "let &stc = '%C%@Cb@%l%T '",
            "2,3fold",
        ],
    );
    // Wide enough that `echo g:clicks` fits one row: a wrapped one would wait at a hit-enter prompt that eats the next click.
    let _ = e.frame(30, 8);
    let click = |e: &mut Editor, col: u16, row: u16| {
        e.mouse(
            MouseEvent {
                kind: MouseEventKind::Down(MouseButton::Left),
                column: col,
                row,
                modifiers: KeyModifiers::NONE,
            },
            std::time::Instant::now(),
        )
    };
    // A click on the number runs the function with the cursor on the line (row 3 is line 5: the fold of 2 and 3 is one row).
    click(&mut e, 3, 3);
    assert_eq!(
        script(&mut e, &["echo g:clicks"]),
        "[[0, 1, 'l', '    ', 5]]"
    );
    // A click on the `+` of the fold column opens the fold (no function there: the `%C` item is outside the click region).
    click(&mut e, 0, 1);
    assert_eq!(e.has_folding(2), None);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn the_status_line_follows_statusline_and_its_groups() {
    let mut e = ed("a\nbc");
    script(&mut e, &["set ls=2", "let &stl = 'a%#Error#b%*c%=%l'"]);
    let f = e.frame(12, 4);
    let row = &f.rows[2];
    let text: Vec<&str> = row.iter().map(|s| s.text.as_str()).collect();
    assert_eq!(text, ["a", "b", "c        1"], "{row:?}");
    // `%#Error#` has its own colors, `%*` goes back to the ones of the status line.
    assert_ne!(row[1].style, row[0].style);
    assert_eq!(row[2].style, row[0].style);
    // An empty global 'statusline' is the default again, an error in the format empties it.
    script(&mut e, &["set stl="]);
    assert!(sign_row(&e.frame(30, 4), 2).contains("rim-test"));
    script(&mut e, &["let &stl = '%{1}'", "let &stl = '%{1+}'"]);
    let _ = e.frame(30, 4);
    assert!(e.global_opts.statusline.is_empty());
    // (The error runs into the shown command and waits for a key.)
    e.msgs.clear();
    assert_eq!(sign_row(&e.frame(30, 4), 2).trim_end(), "");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn winbar_draws_on_top_and_takes_a_row() {
    let mut e = ed("a\nb\nc");
    script(&mut e, &["set nonu nornu", "set winbar=W"]);
    let rows = screen(&e.frame(10, 5));
    assert_eq!(&rows[..4], ["W", "a", "b", "c"]);
    let info = script(
        &mut e,
        &["echo winheight(0) getwininfo(win_getid())[0].winbar &winbar &l:winbar"],
    );
    assert_eq!(info, "3 1 W ");
    script(&mut e, &["setlocal winbar=L"]);
    let rows = screen(&e.frame(12, 5));
    assert_eq!(rows[0], "L");
    // A split gives both windows the global bar.
    let _ = e.frame(10, 8);
    let _ = script(&mut e, &["set winbar=G", "split"]);
    let rows = screen(&e.frame(10, 8));
    assert_eq!(rows[0], "G");
    assert_eq!(rows[4], "G");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn winbar_heights_match_neovim_and_float_uses_only_its_local_value() {
    let mut e = ed("x");
    let _ = e.frame(80, 24);
    script(&mut e, &["set winbar=G", "split"]);
    let info = script(
        &mut e,
        &[
            "echo winheight(0) winheight(1) winheight(2) getwininfo()[0].winbar getwininfo()[1].winbar",
        ],
    );
    assert_eq!(info, "10 10 9 1 1");
    // A float does not take the global value; its own enables the bar and its config height includes it.
    let mut e = ed("x");
    script(
        &mut e,
        &[
            "set winbar=G",
            "let w = nvim_open_win(0, 0, {'relative': 'editor', 'row': 2, 'col': 10, 'height': 7, 'width': 30})",
        ],
    );
    assert_eq!(
        script(
            &mut e,
            &["echo getwininfo(w)[0].height getwininfo(w)[0].winbar"]
        ),
        "7 0"
    );
    script(&mut e, &["call win_execute(w, 'setlocal winbar=bar')"]);
    assert_eq!(
        script(
            &mut e,
            &["echo getwininfo(w)[0].height getwininfo(w)[0].winbar"]
        ),
        "6 1"
    );
    let rows = screen(&e.frame(40, 12));
    assert!(rows[2].contains("bar"), "{rows:?}");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn winbar_local_values_equalize_and_lack_of_room_is_e36() {
    let mut e = ed("x");
    let _ = e.frame(60, 13);
    script(
        &mut e,
        &[
            "set equalalways | set winbar= | setlocal winbar=a | split",
            "setlocal winbar= | split",
            "setlocal winbar=b | split",
        ],
    );
    let got = script(
        &mut e,
        &["echo string(map(getwininfo(), {_,d->[d.winid, d.winnr, d.height, d.winbar]}))"],
    );
    assert_eq!(
        got,
        "[[1003, 1, 1, 1], [1002, 2, 1, 1], [1001, 3, 2, 0], [1000, 4, 1, 1]]"
    );
    // No room for a window bar: E36 and the first window keeps none.
    let mut e = ed("x");
    let _ = e.frame(60, 13);
    script(
        &mut e,
        &["set winbar= | split | split | split | split | split"],
    );
    assert_eq!(script(&mut e, &["set winbar=test"]), "E36: Not enough room");
    assert_eq!(
        script(&mut e, &["echo &winbar getwininfo()[0].winbar"]),
        "test 0"
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn winbar_shows_variable_at_next_redraw_and_clicks_its_func() {
    let mut e = ed("a\nb");
    script(&mut e, &["let g:x = 'one'", "set winbar=%{g:x}"]);
    let shown =
        |e: &mut Editor| -> bool { screen(&e.frame(20, 6)).iter().any(|r| r.starts_with("one")) };
    assert!(shown(&mut e));
    script(&mut e, &["let g:x = 'two'"]);
    assert!(shown(&mut e));
    script(&mut e, &["redrawstatus"]);
    assert!(!shown(&mut e));
    let rows = screen(&e.frame(20, 6));
    assert!(rows.iter().any(|r| r.starts_with("two")), "{rows:?}");
    // `%@func@` in the window bar runs the function.
    use crate::keys::{KeyModifiers, MouseButton, MouseEvent, MouseEventKind};
    let mut e = ed("a\nb");
    script(
        &mut e,
        &[
            "let g:clicks = []",
            "function! Cb(minwid, clicks, button, mods) abort\n  call add(g:clicks, [a:minwid, a:clicks, a:button, a:mods])\nendfunction",
            "set winbar=x%@Cb@yy",
        ],
    );
    let _ = e.frame(20, 6);
    e.mouse(
        MouseEvent {
            kind: MouseEventKind::Down(MouseButton::Left),
            column: 1,
            row: 0,
            modifiers: KeyModifiers::NONE,
        },
        std::time::Instant::now(),
    );
    assert_eq!(script(&mut e, &["echo g:clicks"]), "[[0, 1, 'l', '    ']]");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn each_window_has_its_own_status_line_fill_and_format() {
    let mut e = ed("a\nb\nc");
    script(
        &mut e,
        &[
            "set stl=G",
            "set fcs=stl:=,stlnc:-",
            "split",
            "setlocal stl=L",
        ],
    );
    let f = e.frame(10, 8);
    // The current window is the upper one (`L`, `=` fill); the other one follows the global value with the `-` fill.
    assert_eq!(sign_row(&f, 3), "L=========");
    assert_eq!(sign_row(&f, 6), "G---------");
    // `:set` on a window with its own value gives it back to the global one.
    script(&mut e, &["set stl=H"]);
    let f = e.frame(10, 8);
    assert_eq!(
        (sign_row(&f, 3).as_str(), sign_row(&f, 6).as_str()),
        ("H=========", "H---------")
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn the_ruler_is_on_the_message_row_without_a_status_line() {
    let mut e = ed("");
    e.msgs.clear();
    // An empty line is column 0, and the buffer has no line.
    let row = screen(&e.frame(30, 3)).pop().unwrap();
    assert_eq!(row, format!("{}0,0-1       All", " ".repeat(15)), "{row:?}");
    // A Tab is one char but several cells: both columns.
    let mut e = ed("\tx");
    feed(&mut e, "l");
    let row = screen(&e.frame(30, 3)).pop().unwrap();
    assert!(row.contains("1,2-5"), "{row:?}");
    // 'rulerformat' is drawn from `ru_col`, the width of a leading `%99(` sets it.
    script(&mut e, &["set ruf=%l/%L"]);
    let row = screen(&e.frame(30, 3)).pop().unwrap();
    assert_eq!(row.trim(), "1/1");
    script(&mut e, &["set ruf=%25(%l/%L%)"]);
    assert_eq!(e.buf.opts.ru_wid, 25);
    // 'noruler': nothing; with a status line the ruler is part of it.
    script(&mut e, &["set noruler"]);
    assert_eq!(screen(&e.frame(30, 3)).pop().unwrap().trim(), "");
    script(&mut e, &["set ruler ls=2", "set ruf="]);
    let rows = screen(&e.frame(30, 4));
    assert!(rows[2].ends_with("1,2-5          All"), "{rows:?}");
    assert_eq!(rows[3], "");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn showcmdloc_says_where_the_pending_keys_are() {
    let mut e = run("a\nb\nc", "2d");
    // 'showcmdloc' "last": left of the ruler on the message row, `sc_col` from the right edge.
    let row = screen(&e.frame(40, 3)).pop().unwrap();
    assert_eq!(row.find("2d"), Some(40 - 28), "{row:?}");
    let mut e = ed("a\nb\nc");
    script(&mut e, &["set ls=2", "set sloc=statusline"]);
    feed(&mut e, "2d");
    let rows = screen(&e.frame(40, 4));
    assert!(
        rows[2].contains("2d") && !rows[3].contains("2d"),
        "{rows:?}"
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn a_click_in_the_status_line_runs_its_function() {
    use crate::keys::{KeyModifiers, MouseButton, MouseEvent, MouseEventKind};
    let mut e = ed("a\nb\nc");
    script(
        &mut e,
        &[
            "set ls=2",
            "let g:clicks = []",
            "function! Cb(minwid, clicks, button, mods) abort\n  call add(g:clicks, [a:minwid, a:clicks, a:button, a:mods])\nendfunction",
            "let &stl = 'x%@Cb@yy%Tz'",
        ],
    );
    let _ = e.frame(20, 6);
    let click = |e: &mut Editor, col: u16, row: u16| {
        e.mouse(
            MouseEvent {
                kind: MouseEventKind::Down(MouseButton::Left),
                column: col,
                row,
                modifiers: KeyModifiers::NONE,
            },
            std::time::Instant::now(),
        )
    };
    click(&mut e, 1, 4);
    click(&mut e, 0, 4);
    click(&mut e, 3, 4);
    assert_eq!(script(&mut e, &["echo g:clicks"]), "[[0, 1, 'l', '    ']]");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn the_xxx_of_a_highlight_listing_has_the_colors_of_its_group() {
    use super::render::Style;
    let mut e = ed("a");
    script(&mut e, &["set tgc", "hi Foo guifg=#ff0000"]);
    // The screen of the frame below: the prompt is decided at its width when the command ends.
    e.set_size(60, 3);
    feed(&mut e, ":hi Foo\n");
    // (It runs into the shown command: the row above the hit-enter prompt, as in Neovim.)
    let f = e.frame(60, 3);
    let row = &f.rows[f.rows.len() - 2];
    let xxx = row.iter().find(|s| s.text == "xxx").expect("xxx span");
    assert!(
        matches!(xxx.style, Style::Syntax(st) if st.fg.is_some()),
        "{row:?}"
    );
    // Another message is not a listing.
    feed(&mut e, ":echo 'Foo   xxx'\n");
    let row = e.frame(60, 3).rows.pop().unwrap();
    assert!(
        row.iter().all(|s| !matches!(s.style, Style::Syntax(_))),
        "{row:?}"
    );
}

#[cfg_attr(miri, ignore = "runs a shell; safe editor logic")]
#[test]
fn read_bang_puts_the_output_of_a_command_below_the_line() {
    let mut e = ed("a\nb\n  c");
    feed(&mut e, ":r !printf 'x\\n  y\\nz'\n");
    assert_eq!(text(&e), "a\nx\n  y\nz\nb\n  c");
    // The cursor is on the last new line; `'[` and `']` are the new lines.
    assert_eq!((e.win.line, e.win.col), (3, 0));
    assert_eq!(e.buf.marks.get(&'[').map(|m| (m.line, m.col)), Some((1, 0)));
    assert_eq!(e.buf.marks.get(&']').map(|m| (m.line, m.col)), Some((3, 0)));
    assert_eq!(e.msg(), "3 more lines");
    // `:0r!`, no space, standard error too, the status in `v:shell_error`.
    feed(&mut e, ":0r!echo top; echo err >&2; exit 3\n");
    assert_eq!(
        text(&e).lines().take(3).collect::<Vec<_>>(),
        ["top", "err", "a"]
    );
    assert_eq!(e.msg(), "shell returned 3");
    // A `!` is the previous command, `\\!` is a `!`; `%` is the file name.
    feed(&mut e, ":$r !echo a\\!b !\n");
    assert_eq!(
        text(&e).lines().rev().take(2).collect::<Vec<_>>(),
        ["err", "a!b echo top"]
    );
    // One undo step.
    feed(&mut e, "u");
    assert_eq!(text(&e).lines().last(), Some("  c"));
    // Nothing to run, nothing done; no previous command is an error.
    let mut e = ed("a");
    feed(&mut e, ":r !\n");
    assert_eq!(text(&e), "a");
    feed(&mut e, ":r !!\n");
    assert_eq!(e.msg(), "E34: No previous command");
}

/// The tree-sitter folds are a cache the event loop brings up to date (`_fold.lua`): an edit that adds lines leaves them stale until
/// `:sleep` (or the idle loop) runs the scheduled callbacks; Insert mode defers the update to `InsertLeave`, which `CTRL-C` does not give.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn syntax_folds_follow_the_event_loop() {
    let mut e = ed("int f() {\n  y();\n}\nint g() {\n  z();\n}\n");
    script(&mut e, &["set ft=c fdm=syntax"]);
    // The first computation is scheduled: `foldexpr` gives 0 until it ran.
    assert_eq!(script(&mut e, &["echo foldlevel(2)"]), "0");
    assert!(e.run_scheduled());
    assert_eq!(script(&mut e, &["echo foldlevel(2)"]), "1");
    // Nothing is scheduled any more.
    assert!(!e.run_scheduled());
    // An added line has no level until the callbacks ran.
    assert!(feed(&mut e, "2Go// x\x1b"));
    assert_eq!(script(&mut e, &["echo foldlevel(3)"]), "1");
    script(&mut e, &["sleep 1m"]);
    assert_eq!(script(&mut e, &["echo foldlevel(1) foldlevel(5)"]), "1 1");
    // `CTRL-C` does not give `InsertLeave`: the update waits for the next one.
    assert!(feed(&mut e, "5GOx\x03"));
    assert!(e.run_scheduled());
    assert!(feed(&mut e, "ix\x1b"));
    // `:sleep` takes seconds or, with `m`, milliseconds.
    assert_eq!(script(&mut e, &["sleep 1x"]), "E475: Invalid argument: x");
    // 'foldminlines' remakes the cache once the start is over.
    script(&mut e, &["set foldminlines=2"]);
    assert!(!e.run_scheduled());
    e.scripts.started = true;
    script(&mut e, &["set foldminlines=3"]);
    assert!(e.run_scheduled());
}

/// A closed fold takes one row for many lines: the lines below it, past `top + rows`, are still colored.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn syntax_colors_lines_below_a_closed_fold() {
    let mut e = ed(&"fn a() {}\n".repeat(50));
    e.buf.opts.filetype = "rust".into();
    feed(&mut e, ":1,40fold\n");
    let rows = colored(&e.frame(30, 4));
    assert!(rows[0].contains("+--") && rows[1].contains('<'), "{rows:?}");
}

/// A window that is not the current one is drawn with its own `w_botline`, which a fold closed since its last frame made stale.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn syntax_colors_lines_below_a_closed_fold_in_another_window() {
    let mut e = ed(&"fn a() {}\n".repeat(50));
    e.buf.opts.filetype = "rust".into();
    e.frame(30, 12);
    feed(&mut e, ":sp\n:1,40fold\n\x17p");
    let rows = colored(&e.frame(30, 12));
    let fold = rows
        .iter()
        .position(|r| r.contains("+--"))
        .expect("a closed fold is shown");
    assert!(rows[fold + 1].contains('<'), "{rows:?}");
}

fn drawn(e: &mut Editor, shown: &mut Shown, w: usize, h: usize) -> String {
    let mut out = Vec::new();
    draw(&e.frame(w, h), shown, &mut out).unwrap();
    String::from_utf8(out).unwrap()
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn draw_writes_only_the_rows_that_changed() {
    let mut e = ed("aa\nbb\ncc\ndd\nee");
    let mut shown = Shown::default();
    let first = drawn(&mut e, &mut shown, 20, 6);
    assert!(
        ["aa", "bb", "cc", "dd", "ee"]
            .iter()
            .all(|t| first.contains(t))
    );
    // Nothing changed: the cursor is placed and no row is written, not even cleared.
    let again = drawn(&mut e, &mut shown, 20, 6);
    assert!(
        !again.contains("bb") && !again.contains("\x1b[K"),
        "{again:?}"
    );
    // One row changed: only it is written, and the cursor is hidden while it is.
    feed(&mut e, "x");
    let edit = drawn(&mut e, &mut shown, 20, 6);
    assert!(
        edit.contains("\x1b[?25l")
            && !edit.contains("bb")
            && !edit.contains("ee")
            && !edit.contains("cc"),
        "{edit:?}"
    );
    // The shape of the cursor is written when it changes.
    assert!(!edit.contains("\x1b[2 q") || !drawn(&mut e, &mut shown, 20, 6).contains("\x1b[2 q"));
    // `:redraw` and a new screen size write everything again.
    e.shown = shown;
    e.invalidate_screen();
    let mut shown = std::mem::take(&mut e.shown);
    assert!(drawn(&mut e, &mut shown, 20, 6).contains("ee"));
    let mut fresh = Shown::default();
    assert!(drawn(&mut e, &mut fresh, 20, 6).contains("ee"));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn screen_builtins_read_the_last_frame_drawn() {
    let mut e = ed("a\u{3042}e\u{301}");
    // Nothing drawn yet: no cell is known.
    assert_eq!(
        script(
            &mut e,
            &["echo screenchar(1, 1) screenattr(1, 1) screenchars(1, 1) screenstring(1, 1)"]
        ),
        "-1 -1 [] "
    );
    e.command("set nonumber norelativenumber");
    let mut shown = std::mem::take(&mut e.shown);
    drawn(&mut e, &mut shown, 20, 6);
    e.shown = shown;
    let cells = [
        "echo screenchar(1, 1) screenchar(1, 2) screenchar(1, 3) screenchar(1, 4)",
        "echo screenchars(1, 3) screenchars(1, 4)",
    ];
    assert_eq!(script(&mut e, &cells[..1]), "97 12354 0 101");
    assert_eq!(script(&mut e, &cells[1..]), "[0] [101, 769]");
    assert_eq!(
        script(
            &mut e,
            &[
                "echo screenstring(1, 2) screenstring(1, 3) .. '|' screenstring(1, 4) screenstring(2, 1)"
            ]
        ),
        "\u{3042} | e\u{301} ~"
    );
    // The `~` of NonText has other attributes than the text.
    assert_eq!(
        script(
            &mut e,
            &["echo screenattr(1, 1) == screenattr(1, 2) screenattr(1, 1) != screenattr(2, 1)"]
        ),
        "1 1"
    );
    assert_eq!(
        script(
            &mut e,
            &[
                "echo screenchar(0, 1) screenattr(1, 21) screenchars(7, 1) screenstring(1, 0) .. '|'"
            ]
        ),
        "-1 -1 [] |"
    );
    // `:redraw` forgets the screen until the next frame.
    e.invalidate_screen();
    assert_eq!(script(&mut e, &["echo screenchar(1, 1)"]), "-1");
}

/// The part of a terminal `draw` writes to: the cursor, text (wide chars take two cells), `K`, the scroll region, the left and right
/// margins, `S`/`T`/`L`/`M`; the rest (colors, modes) is skipped.
struct Term {
    cells: Vec<Vec<char>>,
    /// The `48;5;N` background each cell was written with (0: none).
    bgs: Vec<Vec<u16>>,
    bg: u16,
    cursor: (usize, usize),
    region: (usize, usize),
    margins: (usize, usize),
    lrm: bool,
    /// The margins stay when the mode is turned off, and then clip what is written (what WezTerm does, it seems).
    sticky: bool,
}

impl Term {
    fn new(w: usize, h: usize) -> Term {
        Term {
            cells: vec![vec![' '; w]; h],
            bgs: vec![vec![0; w]; h],
            bg: 0,
            cursor: (0, 0),
            region: (0, h - 1),
            margins: (0, w - 1),
            lrm: false,
            sticky: false,
        }
    }

    fn write(&mut self, bytes: &str) {
        use unicode_width::UnicodeWidthChar;
        let (w, h) = (self.cells[0].len(), self.cells.len());
        let mut chars = bytes.chars().peekable();
        while let Some(c) = chars.next() {
            // Controls: carriage return, line feed, backspace.
            if c == '\r' || c == '\n' || c == '\x08' {
                match c {
                    '\r' => self.cursor.0 = 0,
                    '\n' => self.cursor.1 = (self.cursor.1 + 1).min(h - 1),
                    _ => self.cursor.0 = self.cursor.0.saturating_sub(1),
                }
                continue;
            }
            if c != '\x1b' {
                let (x, y) = self.cursor;
                let cw = c.width().unwrap_or(1).max(1);
                if x < w && x <= self.margins.1 {
                    self.cells[y][x] = c;
                    self.bgs[y][x] = self.bg;
                    if cw == 2 && x + 1 < w {
                        self.cells[y][x + 1] = '\0';
                        self.bgs[y][x + 1] = self.bg;
                    }
                }
                self.cursor.0 += cw;
                continue;
            }
            match chars.next() {
                Some('[') => {}
                // Select a character set: `ESC ( B`.
                Some('(') => {
                    chars.next();
                    continue;
                }
                // OSC: up to BEL.
                Some(']') => {
                    chars.by_ref().find(|&c| c == '\x07');
                    continue;
                }
                other => panic!("escape {other:?}"),
            }
            let mut params = String::new();
            let fin = loop {
                let c = chars.next().expect("unfinished escape");
                if c.is_ascii_alphabetic() {
                    break c;
                }
                params.push(c);
            };
            let private = params.starts_with('?');
            let nums: Vec<usize> = params
                .trim_start_matches('?')
                .split(';')
                .filter_map(|p| p.trim().parse().ok())
                .collect();
            let n = nums.first().copied().unwrap_or(1);
            match fin {
                'H' => {
                    self.cursor = (
                        nums.get(1).copied().unwrap_or(1) - 1,
                        nums.first().copied().unwrap_or(1) - 1,
                    )
                }
                'A' => self.cursor.1 = self.cursor.1.saturating_sub(n),
                'B' => self.cursor.1 = (self.cursor.1 + n).min(h - 1),
                'C' => self.cursor.0 = (self.cursor.0 + n).min(w - 1),
                'D' => self.cursor.0 = self.cursor.0.saturating_sub(n),
                'X' => {
                    let (x, y) = self.cursor;
                    let to = (x + n).min(self.margins.1 + 1);
                    self.cells[y][x..to].fill(' ');
                    self.bgs[y][x..to].fill(self.bg);
                }
                'J' => {
                    let (x, y) = self.cursor;
                    let all = nums.first() == Some(&2);
                    for yy in if all { 0 } else { y }..h {
                        let from = if yy == y && !all { x } else { 0 };
                        self.cells[yy][from..].fill(' ');
                        self.bgs[yy][from..].fill(self.bg);
                    }
                }
                'K' => {
                    let (x, y) = self.cursor;
                    let to = self.margins.1 + 1;
                    self.cells[y][x.min(to)..to].fill(' ');
                    self.bgs[y][x.min(to)..to].fill(self.bg);
                }
                'r' => {
                    self.region = if nums.len() == 2 {
                        (nums[0] - 1, nums[1] - 1)
                    } else {
                        (0, h - 1)
                    };
                    self.cursor = (0, 0);
                }
                // DECSLRM, only with the mode on.
                's' if self.lrm => {
                    self.margins = if nums.len() == 2 {
                        (nums[0] - 1, nums[1] - 1)
                    } else {
                        (0, w - 1)
                    };
                    self.cursor = (0, 0);
                }
                'h' | 'l' if private && params == "?69" => {
                    self.lrm = fin == 'h';
                    if !self.lrm && !self.sticky {
                        self.margins = (0, w - 1);
                    }
                }
                'S' | 'T' | 'L' | 'M' => {
                    // Scroll up and down move the region; insert and delete line the lines from the cursor's down, only with the
                    // cursor inside the margins.
                    let (top, bottom) = self.region;
                    let (l, r) = if self.lrm { self.margins } else { (0, w - 1) };
                    let top = if matches!(fin, 'L' | 'M') {
                        let (x, y) = self.cursor;
                        if !(top..=bottom).contains(&y) || !(l..=r).contains(&x) {
                            continue;
                        }
                        y
                    } else {
                        top
                    };
                    let n = n.min(bottom + 1 - top);
                    let up = matches!(fin, 'S' | 'M');
                    for x in l..=r {
                        let mut col: Vec<(char, u16)> = (top..=bottom)
                            .map(|y| (self.cells[y][x], self.bgs[y][x]))
                            .collect();
                        if up {
                            col.rotate_left(n);
                            let len = col.len();
                            col[len - n..].fill((' ', self.bg));
                        } else {
                            col.rotate_right(n);
                            col[..n].fill((' ', self.bg));
                        }
                        for (k, y) in (top..=bottom).enumerate() {
                            (self.cells[y][x], self.bgs[y][x]) = col[k];
                        }
                    }
                }
                // The background (`0` and `49` clear it); the rest of the colors and attributes are skipped.
                'm' => {
                    if params.starts_with("48:") {
                        self.bg = 1000;
                        continue;
                    }
                    if params.starts_with("38:") {
                        continue;
                    }
                    let all: Vec<usize> =
                        params.split(';').map(|p| p.parse().unwrap_or(0)).collect();
                    let mut i = 0;
                    while i < all.len() {
                        match all[i] {
                            0 | 49 => self.bg = 0,
                            48 if all.get(i + 1) == Some(&5) => {
                                (self.bg, i) = (all[i + 2] as u16, i + 2)
                            }
                            48 => (self.bg, i) = (1000, i + 4),
                            38 if all.get(i + 1) == Some(&5) => i += 2,
                            38 => i += 4,
                            _ => {}
                        }
                        i += 1;
                    }
                }
                // Cursor visibility, shape, synchronized update.
                'h' | 'l' | 'q' => {}
                other => panic!("CSI {params:?} {other}"),
            }
        }
    }

    fn rows(&self) -> Vec<String> {
        self.cells
            .iter()
            .map(|r| {
                r.iter()
                    .filter(|&&c| c != '\0')
                    .collect::<String>()
                    .trim_end()
                    .to_string()
            })
            .collect()
    }
}

fn frame_rows(f: &Frame) -> Vec<String> {
    f.rows
        .iter()
        .map(|r| {
            r.iter()
                .map(|s| s.text.as_str())
                .collect::<String>()
                .trim_end()
                .to_string()
        })
        .collect()
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn draw_scrolls_rows_the_terminal_shows_like_the_frame() {
    let text: String = (0..300)
        .map(|i| {
            format!(
                "line {i} {}{}\n",
                "x".repeat(i % 17),
                if i % 7 == 0 { "日本語\tz" } else { "" }
            )
        })
        .collect();
    for margins in [false, true] {
        for setup in [
            "",
            ":set nonu nornu\n",
            ":set nu nornu\n",
            ":set nu nornu cursorline\n",
            ":set nu nornu\n:vsplit\n",
            ":set nornu\n:split\n",
            ":set nonu nornu nowrap\n",
            ":vsplit\n:vsplit\n",
        ] {
            let mut e = ed(&text);
            feed(&mut e, setup);
            let (mut term, mut shown) = (Term::new(60, 20), Shown::default());
            term.sticky = true;
            shown.set_margins(margins);
            let (mut scrolled, mut by_columns) = (0, 0);
            let keys = [
                "\x05",
                "\x05",
                "\x05",
                "\x19",
                "\x04",
                "\x15",
                "\x06",
                "\x02",
                "j",
                "j",
                "G",
                "k",
                "k",
                "gg",
                "10j",
                "3dd",
                "ix\x1b",
                "5Oab\x1b",
                "u",
                "\x12",
                "zfj",
                "zo",
                "\x17w\x05",
                "\x17w\x05",
                "\x17p\x19",
                "\x17w3j",
                "\x17w\x04",
            ];
            for k in keys.iter().cycle().take(keys.len() * 8) {
                feed(&mut e, k);
                let f = e.frame(60, 20);
                let mut out = Vec::new();
                draw(&f, &mut shown, &mut out).unwrap();
                let out = String::from_utf8(out).unwrap();
                scrolled += usize::from(out.contains("\x1b[r"));
                by_columns += usize::from(out.contains("\x1b[?69h"));
                term.write(&out);
                assert_eq!(
                    term.rows(),
                    frame_rows(&f),
                    "margins {margins}, setup {setup:?} after {k:?}"
                );
            }
            // The terminal scrolls whole rows or, with margins, the columns of a window (a window beside another one without
            // margins is invalid and drawn again from the grid, as Neovim's TUI does).
            assert!(
                scrolled > 5 || (setup.contains("vsplit") && !margins),
                "margins {margins}, setup {setup:?}: {scrolled} scrolls"
            );
            assert!(
                !(by_columns > 0 && !margins)
                    && !(margins && setup.contains("vsplit") && by_columns == 0),
                "margins {margins}, setup {setup:?}: {by_columns} scrolls of columns"
            );
        }
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn draw_scrolls_instead_of_writing_the_rows_again() {
    let text: String = (0..300).map(|i| format!("line {i}\n")).collect();
    let mut e = ed(&text);
    feed(&mut e, ":set nonu nornu\n");
    let mut shown = Shown::default();
    let first = drawn(&mut e, &mut shown, 40, 20);
    assert!(first.contains("line 18"));
    feed(&mut e, "\x05\x05\x05");
    let scroll = drawn(&mut e, &mut shown, 40, 20);
    // The rows that stay on the screen are not written: only the 3 new ones, the status row and the cursor.
    assert!(
        scroll.contains("\x1b[3M") && scroll.contains("line 20"),
        "{scroll:?}"
    );
    assert!(
        !scroll.contains("line 10") && scroll.len() < 400,
        "{scroll:?}"
    );
    feed(&mut e, "\x19\x19");
    let back = drawn(&mut e, &mut shown, 40, 20);
    assert!(back.contains("\x1b[2L") && back.len() < 400, "{back:?}");
    // With 'relativenumber' the number column of every row is written again, the text is not.
    feed(&mut e, ":set nu rnu\n");
    let _ = drawn(&mut e, &mut shown, 40, 20);
    feed(&mut e, "\x05\x05\x05");
    let rel = drawn(&mut e, &mut shown, 40, 20);
    assert!(
        rel.contains("\x1b[3M") && rel.contains("line 20") && !rel.contains("line 10"),
        "{rel:?}"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn draw_scrolls_one_window_alone() {
    // Rows that share little with one another, as lines of code do.
    let text: String = (0..300)
        .map(|i| {
            format!(
                "{}\n",
                (0..4)
                    .map(|k| format!("w{:x}", (i * 7919 + k * 104_729) % 65_521))
                    .collect::<Vec<_>>()
                    .join(" ")
            )
        })
        .collect();
    let mut bytes = [0; 2];
    for (k, margins) in [false, true].into_iter().enumerate() {
        let mut e = ed(&text);
        feed(&mut e, ":set nonu nornu\n:vsplit\n");
        let mut shown = Shown::default();
        shown.set_margins(margins);
        let _ = drawn(&mut e, &mut shown, 40, 20);
        feed(&mut e, "\x05\x05\x05");
        let out = drawn(&mut e, &mut shown, 40, 20);
        bytes[k] = out.len();
        assert_eq!(
            out.contains("\x1b[?69h"),
            margins,
            "margins {margins}: {out:?}"
        );
    }
    // The window that stays is written again only when the terminal cannot scroll the columns of the other one alone.
    assert!(bytes[1] + 150 < bytes[0], "{bytes:?}");
    // With 'relativenumber' the numbers of every row change and are written, the text stays where it is.
    let mut e = ed(&text);
    feed(&mut e, ":set nu rnu nocursorline\n8G");
    let mut shown = Shown::default();
    let _ = drawn(&mut e, &mut shown, 40, 20);
    feed(&mut e, "j");
    let out = drawn(&mut e, &mut shown, 40, 20);
    assert!(
        !out.contains("\x1b[?69h") && !out.contains(&text[..4]),
        "{out:?}"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn bg_reply_is_read_once_the_status_answers() {
    use crate::editor::Background::{Dark, Light};
    let reply = crate::editor::parse_bg_reply;
    assert_eq!(
        reply(b"\x1b]11;rgb:ffff/ffff/ffff\x07\x1b[0n"),
        Some(Some(Light))
    );
    assert_eq!(
        reply(b"\x1b]11;rgb:1c1c/1c1c/1c1c\x1b\\\x1b[0n"),
        Some(Some(Dark))
    );
    // One to four digits a component, and an alpha that counts for nothing.
    assert_eq!(reply(b"\x1b]11;rgba:f/e/d/0\x07\x1b[0n"), Some(Some(Light)));
    assert_eq!(reply(b"\x1b]11;rgb:7f/7f/7f\x07\x1b[0n"), Some(Some(Dark)));
    assert_eq!(reply(b"\x1b]11;rgb:80/80/80\x07\x1b[0n"), Some(Some(Light)));
    // What `parseosc11` does not take.
    for bad in [
        &b"\x1b]11;rgb:fffff/0/0\x07\x1b[0n"[..],
        b"\x1b]11;rgb:f/f\x07\x1b[0n",
        b"\x1b]11;rgba:f/f/f\x07\x1b[0n",
        b"\x1b]11;rgb:g/0/0\x07\x1b[0n",
        b"\x1b]11;rgb://0\x07\x1b[0n",
        b"\x1b]11;#ffffff\x07\x1b[0n",
        b"\x1b[0n",
    ] {
        assert_eq!(reply(bad), Some(None), "{bad:?}");
    }
    // The status is not in yet.
    assert_eq!(reply(b"\x1b]11;rgb:ffff/ffff/ffff\x07"), None);
    assert_eq!(reply(b""), None);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn mode_reply_is_read_once_the_attributes_answer() {
    let reply = crate::editor::parse_mode_reply;
    assert_eq!(
        reply(b"\x1b[?69;2$y\x1b[?2026;2$y\x1b[?62;4c"),
        Some((true, true))
    );
    assert_eq!(
        reply(b"\x1b[?69;1$y\x1b[?2026;0$y\x1b[?1;2c"),
        Some((true, false))
    );
    assert_eq!(reply(b"\x1b[?69;3$y\x1b[?62c"), Some((true, false)));
    assert_eq!(
        reply(b"\x1b[?69;0$y\x1b[?2026;2$y\x1b[?62c"),
        Some((false, true))
    );
    assert_eq!(
        reply(b"\x1b[?69;4$y\x1b[?2026;4$y\x1b[?62c"),
        Some((false, false))
    );
    // No answer to the first requests: only the last one is.
    assert_eq!(reply(b"\x1b[?62;4c"), Some((false, false)));
    // The attributes are not in yet.
    assert_eq!(reply(b"\x1b[?69;2$y"), None);
    assert_eq!(reply(b"\x1b[?69;2$"), None);
    assert_eq!(reply(b"junk"), None);
    assert_eq!(reply(b""), None);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn deleted_and_inserted_lines_and_folds_scroll_the_rows_below() {
    // Rows that share little with one another, as lines of code do.
    let text: String = (0..300)
        .map(|i| {
            format!(
                "{}\n",
                (0..5)
                    .map(|k| format!("w{:x}", (i * 7919 + k * 104_729) % 65_521))
                    .collect::<Vec<_>>()
                    .join(" ")
            )
        })
        .collect();
    let mut e = ed(&text);
    feed(&mut e, ":set nonu nornu\n10G");
    let (mut shown, mut term) = (Shown::default(), Term::new(60, 24));
    let mut step = |e: &mut Editor, keys: &str| {
        feed(e, keys);
        let f = e.frame(60, 24);
        let mut out = Vec::new();
        draw(&f, &mut shown, &mut out).unwrap();
        let out = String::from_utf8(out).unwrap();
        term.write(&out);
        assert_eq!(term.rows(), frame_rows(&f), "after {keys:?}");
        out
    };
    let _ = step(&mut e, "");
    // A line deleted in the middle of the window: the rows below move up, one row is new.
    let out = step(&mut e, "5jdd");
    assert!(out.contains("\x1b[M") && out.len() < 400, "{out:?}");
    // Several lines.
    let out = step(&mut e, "3dd");
    assert!(out.contains("\x1b[3M") && out.len() < 400, "{out:?}");
    // Lines opened: the rows below move down.
    let out = step(&mut e, "2Oab cd ef\x1b");
    assert!(out.contains("\x1b[2L") && out.len() < 500, "{out:?}");
    // Undo gives them back: the same rows move the other way.
    let out = step(&mut e, "u");
    assert!(out.contains("\x1b[2M") && out.len() < 500, "{out:?}");
    // A fold closed and opened.
    let out = step(&mut e, "zfjzo");
    assert!(out.len() < 800, "{out:?}");
    let out = step(&mut e, "zc");
    assert!(out.contains("\x1b[M") && out.len() < 400, "{out:?}");
}

#[cfg_attr(
    miri,
    ignore = "oracle test of safe logic: row_spans has no unsafe, which the reader_* tests of syntax/tests.rs cover for the parse"
)]
#[test]
fn ascii_rows_by_runs_equal_rows_by_clusters() {
    let mut seed = 0x2545_f491_4f6c_dd1d_u64;
    let mut next = |n: usize| {
        seed ^= seed << 13;
        seed ^= seed >> 7;
        seed ^= seed << 17;
        (seed % n as u64) as usize
    };
    let style = |k: usize| {
        (
            hl::Style {
                fg: Some(hl::Color::Ansi(k as u8)),
                ..Default::default()
            },
            hl::Style {
                bg: Some(hl::Color::Ansi(k as u8)),
                ..Default::default()
            },
        )
    };
    let tabs = graphemes::Tabs {
        ts: 8,
        vts: &[],
        ctrl: false,
        eol: false,
        inl: &[],
        conc: &[],
    };
    for _ in 0..20_000 {
        let len = next(60);
        let line: String = (0..len)
            .map(|_| char::from(0x20 + next(0x5f) as u8))
            .collect();
        // Runs of syntax styles, some of no style, over some or all of the line.
        let mut syntax: Vec<Option<(hl::Style, hl::Style)>> = Vec::new();
        while syntax.len() < next(len + 3) {
            let (k, n) = (next(4), 1 + next(8));
            syntax.extend(std::iter::repeat_n(
                if k == 0 { None } else { Some(style(k)) },
                n,
            ));
        }
        let sel = if next(3) == 0 {
            let a = next(len + 2);
            a..a + next(len + 2)
        } else {
            0..0
        };
        let mut matches: Vec<(std::ops::Range<usize>, Style)> = Vec::new();
        let mut at = 0;
        while next(3) != 0 && at < len + 2 {
            let start = at + next(10);
            let end = start + 1 + next(6);
            matches.push((
                start..end,
                [Style::Match, Style::IncSearch, Style::Substitute][next(3)],
            ));
            at = end;
        }
        let (vcol0, left, width, last) = (next(12), next(10), 1 + next(70), next(2) == 0);
        let style_at = |i: usize, _: usize, _: usize| {
            if sel.contains(&i) {
                super::render::visual_over(
                    syntax.get(i).copied().flatten(),
                    matches
                        .get(matches.partition_point(|(r, _)| r.end <= i))
                        .filter(|(r, _)| r.start <= i)
                        .map(|(_, s)| *s),
                    None,
                )
            } else if let Some((_, s)) = matches
                .get(matches.partition_point(|(r, _)| r.end <= i))
                .filter(|(r, _)| r.start <= i)
            {
                super::render::over_syntax(syntax.get(i).copied().flatten(), *s)
            } else {
                syntax
                    .get(i)
                    .copied()
                    .flatten()
                    .map_or(Style::Plain, |(a, b)| Style::Code(a, b))
            }
        };
        let runs = |i: usize| style_run(i, &sel, &matches, &syntax, None, false);
        let by_clusters = row_spans(
            &line,
            &line,
            0,
            vcol0,
            style_at,
            &|_, _, st| st,
            None,
            left,
            width,
            tabs,
            graphemes::Wrap::NONE,
            last,
            None,
            false,
            None,
        );
        let by_runs = row_spans(
            &line,
            &line,
            0,
            vcol0,
            style_at,
            &|_, _, st| st,
            Some(&runs),
            left,
            width,
            tabs,
            graphemes::Wrap::NONE,
            last,
            None,
            false,
            None,
        );
        assert_eq!(
            by_runs, by_clusters,
            "{line:?} vcol0 {vcol0} left {left} width {width} last {last} sel {sel:?} matches {matches:?} syntax {syntax:?}"
        );
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn rows_drawn_again_from_the_last_frame_are_the_rows_made_from_scratch() {
    // Two editors make their frames at different instants: the age of an undo state (`3 seconds ago`) must not tell them apart.
    undo::freeze_clock(1_000_000);
    // The same keys to two editors; one has the rows of the last frame kept as the editor keeps them, the other forgets them before each
    // frame, so that all its rows are made from scratch. Every frame must be the same.
    let text: String = (0..120)
        .map(|i| {
            format!(
                "{}fn f{i}(a: u8) -> u8 {{ let b = a + {i}; /* {} */ b }}\t// 日本語 x{}\n",
                if i % 9 == 0 { "    " } else { "" },
                "w".repeat(i % 40),
                "y".repeat(i % 13)
            )
        })
        .collect();
    let setups = [
        "",
        ":set nonu nornu\n",
        ":set nowrap\n",
        ":set list\n",
        ":set ts=3\n",
        ":vsplit\n",
        ":set cursorline\n:set hlsearch\n/let\n",
        ":syntax on\n:set ft=rust\n",
        ":syntax on\n:set ft=rust\n:vsplit\n",
    ];
    let keys = [
        "\x05",
        "\x05",
        "\x19",
        "\x04",
        "\x15",
        "j",
        "j",
        "5j",
        "k",
        "G",
        "gg",
        "20G",
        "dd",
        "u",
        "\x12",
        "ix\x1b",
        "o\x1b",
        "3Oab\x1b",
        "u",
        "vjj\x1b",
        "Vjj\x1b",
        "\x16jjl\x1b",
        "zfj",
        "zo",
        "zc",
        "zR",
        "/w\n",
        "n",
        "N",
        ":set ts=8\n",
        ":set nu\n",
        ":set rnu\n",
        ":set list\n",
        ":set nolist\n",
        ":set wrap\n",
        ":set nowrap\n",
        "3dd",
        "p",
        "u",
        "u",
        "\x17w",
        "\x05",
        "\x17w",
        ":s/a/ab/\n",
        ":%s/b/c/g\n",
        "u",
        "J",
        "~",
        ">>",
        "<<",
        "x",
        "10x",
        "A\x1b",
        "I\x1b",
        "\x17c",
        ":set cursorline\n",
        ":hi Normal ctermbg=17\n",
        "e",
        "w",
        "b",
        "$",
        "0",
        "10j",
        "10k",
    ];
    render::REUSED.with(|c| c.set(0));
    for setup in setups {
        let (mut a, mut b) = (ed(&text), ed(&text));
        // (No count after a search: under load its 40 ms run out in one editor and not in the other.)
        for e in [&mut a, &mut b] {
            e.command("set shm+=S");
            feed(e, setup);
        }
        for round in 0..3 {
            for k in keys {
                feed(&mut a, k);
                feed(&mut b, k);
                b.win.drawn = None;
                b.windows.iter_mut().for_each(|w| w.drawn = None);
                let (fa, fb) = (a.frame(70, 24), b.frame(70, 24));
                assert_eq!(
                    fa.rows, fb.rows,
                    "setup {setup:?} round {round} after {k:?}"
                );
                assert_eq!(
                    (fa.cursor, fa.cursor_style, fa.cursor_line),
                    (fb.cursor, fb.cursor_style, fb.cursor_line),
                    "setup {setup:?} round {round} after {k:?}"
                );
            }
        }
    }
    // The cache was used: the test is not one of rows all made from scratch on both sides.
    assert!(
        render::REUSED.with(|c| c.get()) > 5_000,
        "{} rows reused",
        render::REUSED.with(|c| c.get())
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn status_lines_kept_from_the_last_frame_are_the_ones_made_from_scratch() {
    // Two editors make their frames at different instants: the age of an undo state (`3 seconds ago`) must not tell them apart.
    undo::freeze_clock(1_000_000);
    // The same keys to two editors; one has the status lines of the last frame kept as the editor keeps them, the other makes all of them
    // again for each frame. Every frame, the status rows with it, must be the same.
    let text: String = (0..80)
        .map(|i| format!("line {i} {}\n", "w".repeat(i % 30)))
        .collect();
    let setups = [
        ":vsplit\n",
        ":vsplit\n:split\n",
        ":set laststatus=2\n",
        ":set laststatus=3\n:vsplit\n",
        ":vsplit\n:set statusline=%f\\ %m%=%l/%L\\ %P\\ %{mode()}\n",
        ":vsplit\n:setlocal statusline=%#Error#%t%*%=%v\n",
        ":vsplit\n:set statusline=%!'%f\\ '.line('.')\n",
        ":vsplit\n:set ruler rulerformat=%l:%c\n",
    ];
    let keys = [
        "j",
        "j",
        "5j",
        "k",
        "G",
        "gg",
        "\x05",
        "\x04",
        "\x15",
        "ix\x1b",
        "u",
        "\x12",
        "dd",
        "p",
        "vj\x1b",
        "Vj\x1b",
        "\x17w",
        "j",
        "\x17w",
        "\x17c",
        ":vsplit\n",
        ":split\n",
        "\x17o",
        ":set nomodified\n",
        ":set modified\n",
        ":set statusline&\n",
        ":set statusline=%t\n",
        ":hi StatusLine ctermbg=17\n",
        ":hi StatusLineNC ctermbg=18\n",
        ":redrawstatus\n",
        ":redraw!\n",
        "qa",
        "q",
        "10G",
        ":e other\n",
        ":b1\n",
        ":enew\n",
        ":bp\n",
        ":set ruler\n",
        ":set noruler\n",
        ":set showcmd\n",
        "2d",
        "\x1b",
        ":set ts=3\n",
        ":set nu\n",
        ":set laststatus=0\n",
        ":set laststatus=1\n",
    ];
    stl::STL_REUSED.with(|c| c.set(0));
    for setup in setups {
        let (mut a, mut b) = (ed(&text), ed(&text));
        feed(&mut a, setup);
        feed(&mut b, setup);
        for round in 0..2 {
            for k in keys {
                feed(&mut a, k);
                feed(&mut b, k);
                b.win.stl_cache = None;
                b.windows.iter_mut().for_each(|w| w.stl_cache = None);
                let (fa, fb) = (a.frame(80, 24), b.frame(80, 24));
                assert_eq!(
                    fa.rows, fb.rows,
                    "setup {setup:?} round {round} after {k:?}"
                );
            }
        }
    }
    assert!(
        stl::STL_REUSED.with(|c| c.get()) > 40,
        "{} status lines reused",
        stl::STL_REUSED.with(|c| c.get())
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_status_line_shows_what_a_variable_became_at_the_next_redraw_of_it() {
    // As in Neovim: a `%{g:x}` of a window that is not marked for a redraw shows the value it had until something marks it or `:redrawstatus`.
    let mut e = ed("a\nb\nc");
    feed(
        &mut e,
        ":let g:x = 'one'\n:set statusline=%{g:x}\n:vsplit\n",
    );
    let status = |e: &mut Editor| -> Vec<String> {
        let f = e.frame(20, 10);
        frame_rows(&f)
    };
    assert!(status(&mut e).iter().any(|r| r.starts_with("one")));
    feed(&mut e, ":let g:x = 'two'\n");
    // Nothing tracked changed: the old value is still there.
    assert!(
        status(&mut e).iter().any(|r| r.starts_with("one")),
        "{:?}",
        status(&mut e)
    );
    feed(&mut e, ":redrawstatus\n");
    let rows = status(&mut e);
    assert!(
        rows.iter().any(|r| r.starts_with("two")) && !rows.iter().any(|r| r.starts_with("one")),
        "{rows:?}"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn redrawstatus_makes_the_status_lines_of_the_current_buffer_and_with_a_bang_all() {
    // `ex_redrawstatus`: `status_redraw_curbuf()`, or `status_redraw_all()` with a `!`.
    let mut e = ed("a\nb");
    feed(
        &mut e,
        ":let g:x = 'one'\n:set statusline=%{g:x}\n:vsplit\n:enew\n",
    );
    let shown = |e: &mut Editor| -> (usize, usize) {
        let rows = frame_rows(&e.frame(30, 6));
        let row = rows
            .iter()
            .find(|r| r.contains("one") || r.contains("two"))
            .cloned()
            .unwrap_or_default();
        (row.matches("one").count(), row.matches("two").count())
    };
    assert_eq!(shown(&mut e), (2, 0));
    feed(&mut e, ":let g:x = 'two'\n");
    // Nothing marked: both still show the old value.
    assert_eq!(shown(&mut e), (2, 0));
    // The current window shows the new buffer: only its status line is made again, the other window's buffer is not the current one.
    feed(&mut e, ":redrawstatus\n");
    assert_eq!(shown(&mut e), (1, 1));
    feed(&mut e, ":redrawstatus!\n");
    assert_eq!(shown(&mut e), (0, 2));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_other_end_of_the_selection_is_part_of_what_a_status_line_is_made_from() {
    // Neovim compares the Visual selection of the current window (`w_stl_visual_*`): the same cursor, mode and top line with another anchor.
    let mut e = ed("a\nb\nc\nd\ne");
    feed(&mut e, ":set statusline=%{line('v')}\n:vsplit\n");
    let status = |e: &mut Editor| -> String {
        let rows = frame_rows(&e.frame(30, 8));
        rows[rows.len() - 2].clone()
    };
    feed(&mut e, "ggvjj");
    assert!(status(&mut e).starts_with('1'));
    // The cursor stays at the third line in the same mode; the selection now started there.
    feed(&mut e, "\x1bgg3Gv");
    assert!(status(&mut e).starts_with('3'));
}

/// The text, the setups and the keys of the tests that compare frames: windows, folds, wrap, numbers, messages, edits and scrolls.
fn frame_inputs() -> (String, Vec<&'static str>, Vec<&'static str>) {
    let text: String = (0..160)
        .map(|i| {
            format!(
                "{}fn f{i}(a: u8) -> u8 {{ let b = a + {i}; /* {} */ b }}\t// 日本語 x{}\n",
                if i % 9 == 0 { "    " } else { "" },
                "w".repeat(i % 40),
                "y".repeat(i % 13)
            )
        })
        .collect();
    let setups = [
        "",
        ":set nonu nornu\n",
        ":set nowrap\n",
        ":set list\n",
        ":vsplit\n",
        ":vsplit\n:split\n",
        ":set cursorline\n:set hlsearch\n/let\n",
        ":syntax on\n:set ft=rust\n",
        ":vsplit\n:set cursorline\n:syntax on\n:set ft=rust\n",
        ":set laststatus=3\n:vsplit\n",
    ];
    let keys = [
        "j",
        "j",
        "5j",
        "k",
        "\x05",
        "\x05",
        "\x19",
        "\x04",
        "\x15",
        "G",
        "gg",
        "20G",
        "dd",
        "u",
        "\x12",
        "ix\x1b",
        "o\x1b",
        "3Oab\x1b",
        "u",
        "vjj\x1b",
        "Vjj\x1b",
        "\x16jjl\x1b",
        "zfj",
        "zo",
        "zc",
        "zR",
        "/w\n",
        "n",
        "N",
        ":set ts=8\n",
        ":set nu\n",
        ":set rnu\n",
        ":set list\n",
        ":set nolist\n",
        ":set wrap\n",
        ":set nowrap\n",
        "3dd",
        "p",
        "u",
        "\x17w",
        "\x05",
        "\x17w",
        ":s/a/ab/\n",
        "u",
        "J",
        "~",
        ">>",
        "x",
        "A\x1b",
        "\x17c",
        ":set cursorline\n",
        ":set nocursorline\n",
        ":hi Normal ctermbg=17\n",
        ":hi clear\n",
        ":echo 'a'\n",
        ":echo \"a\\nb\\nc\"\n",
        "\n",
        ":ls\n",
        "\n",
        ":",
        "ab",
        "\x1b",
        "w",
        "b",
        "$",
        "0",
        "10j",
        "10k",
        ":redraw!\n",
        ":set laststatus=2\n",
        ":set laststatus=1\n",
        "/",
        "f",
        "1",
        "5",
        "\x7f",
        "\x1b",
        "?",
        "l",
        "e",
        "\n",
        ":",
        "s",
        "/",
        "a",
        "/b/c",
        "\n",
        ":%s/a/b/c\n",
        "y",
        "n",
        "q:",
        "\x03",
        "q/",
        "\x03",
        ":set ",
        "\t",
        "\t",
        "\t",
        "\t",
        "\t",
        "\t",
        "\t",
        "\t",
        "\t",
        "\t",
        "\t",
        "\t",
        "\x10",
        "\x10",
        "\x10",
        "\x10",
        "\x10",
        "\x10",
        "\t",
        "\x1b",
        "i",
        "\x12",
        "=",
        "1",
        "\n",
        "\x1b",
    ];
    (text, setups.to_vec(), keys.to_vec())
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn rows_the_frame_says_are_the_same_are_the_same_cells() {
    // The same frames go to two screens, one that builds and compares every row and one that skips those the frame says are the terminal's
    // own; they must be the same cells after each, and the second must be what the frame says.
    let (text, setups, keys) = frame_inputs();
    screen::SKIPPED.with(|c| c.set(0));
    screen::PARTIAL.with(|c| c.set(0));
    screen::UNCOMPARED.with(|c| c.set(0));
    for setup in setups {
        let mut e = ed(&text);
        feed(&mut e, setup);
        let (mut a, mut b) = (Shown::default(), Shown::default());
        b.no_skip = true;
        let mut term = Term::new(70, 24);
        for round in 0..2 {
            for &k in &keys {
                feed(&mut e, k);
                let f = e.frame(70, 24);
                let (mut oa, mut ob) = (Vec::new(), Vec::new());
                draw(&f, &mut a, &mut oa).unwrap();
                draw(&f, &mut b, &mut ob).unwrap();
                assert!(
                    a.same_screen(&b),
                    "setup {setup:?} round {round} after {k:?}"
                );
                term.write(&String::from_utf8(oa).unwrap());
                assert_eq!(
                    term.rows(),
                    frame_rows(&f),
                    "setup {setup:?} round {round} after {k:?}"
                );
            }
        }
    }
    assert!(
        screen::SKIPPED.with(|c| c.get()) > 2_000,
        "{} rows skipped",
        screen::SKIPPED.with(|c| c.get())
    );
    // The rows of which only the number column changed (relative numbers) were copied after it.
    assert!(
        screen::PARTIAL.with(|c| c.get()) > 2_000,
        "{} texts copied",
        screen::PARTIAL.with(|c| c.get())
    );
    // The columns that were copied were not compared again.
    assert!(
        screen::UNCOMPARED.with(|c| c.get()) > 100_000,
        "{} columns not compared",
        screen::UNCOMPARED.with(|c| c.get())
    );
}

/// Rows with the age of an undo message (`1 second ago`) taken out: two editors read the clock at different moments.
fn age_free(rows: Vec<String>) -> Vec<String> {
    // The padding after it too: "1 second ago" is one char shorter than "0 seconds ago" and the ruler stays where it is.
    let re = regex::Regex::new(r"\d+ seconds? ago +").unwrap();
    rows.into_iter()
        .map(|r| re.replace_all(&r, "N ago ").into_owned())
        .collect()
}

/// What a command can leave in a window for the next one: the top line, the cursor and the flags `move.c` keeps.
fn view_of(e: &Editor) -> [i64; 14] {
    let (w, v) = (&e.win, &e.win.view);
    [
        w.top as i64,
        w.top_sub as i64,
        w.left as i64,
        w.line as i64,
        w.col as i64,
        w.rows as i64,
        w.text_w as i64,
        w.topfill,
        i64::from(v.valid),
        v.botline as i64,
        v.empty_rows as i64,
        v.cline_row as i64,
        v.cline_height as i64,
        v.virtcol as i64,
    ]
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn settling_after_each_key_leaves_the_view_that_a_frame_after_each_key_leaves() {
    // The loop does not draw while input waits and calls `settle` (the part of a frame the next command needs): the editor that does it
    // must be where the one that draws every frame is, after every key, and show the same screen when it does draw.
    // The two editors draw at different instants: the age of an undo message ("1 second ago") must not depend on the clock.
    undo::freeze_clock(1_000_000);
    let (text, setups, keys) = frame_inputs();
    let mut settled = 0;
    for setup in setups {
        for every in [3usize, usize::MAX] {
            let (mut a, mut b) = (ed(&text), ed(&text));
            // (No count after a search: under load its 40 ms run out in one editor and not in the other.)
            for e in [&mut a, &mut b] {
                e.command("set shm+=S");
                feed(e, setup);
            }
            let (mut sa, mut sb) = (Shown::default(), Shown::default());
            let (mut ta, mut tb) = (Term::new(70, 24), Term::new(70, 24));
            let mut since = 0;
            for round in 0..2 {
                for k in &keys {
                    feed(&mut a, k);
                    feed(&mut b, k);
                    let fa = a.frame(70, 24);
                    let mut oa = Vec::new();
                    draw(&fa, &mut sa, &mut oa).unwrap();
                    ta.write(&String::from_utf8(oa).unwrap());
                    since += 1;
                    if b.can_settle(70) && since < every {
                        b.settle(70, 24);
                        settled += 1;
                        // (In Insert mode `settle` is `insert_check`: the top line, the cursor and the scroll; `w_botline` and the flags
                        // are worked out by the next frame.)
                        let n = if b.mode == Mode::Insert { 8 } else { 14 };
                        assert_eq!(
                            view_of(&a)[..n],
                            view_of(&b)[..n],
                            "setup {setup:?} every {every} round {round} after {k:?}"
                        );
                    } else {
                        since = 0;
                        let fb = b.frame(70, 24);
                        let mut ob = Vec::new();
                        draw(&fb, &mut sb, &mut ob).unwrap();
                        tb.write(&String::from_utf8(ob).unwrap());
                        assert_eq!(
                            view_of(&a),
                            view_of(&b),
                            "setup {setup:?} every {every} round {round} after {k:?}"
                        );
                        assert_eq!(
                            age_free(frame_rows(&fa)),
                            age_free(frame_rows(&fb)),
                            "setup {setup:?} every {every} round {round} after {k:?}"
                        );
                        assert_eq!(
                            age_free(ta.rows()),
                            age_free(tb.rows()),
                            "setup {setup:?} every {every} round {round} after {k:?}"
                        );
                        assert_eq!(
                            tb.rows(),
                            frame_rows(&fb),
                            "setup {setup:?} every {every} round {round} after {k:?}"
                        );
                    }
                }
            }
        }
    }
    assert!(settled > 1_500, "{settled} keys settled");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn offsets_and_columns_read_in_place_are_those_of_the_line_read_whole() {
    // `offset_of` and `pos_of` read an ASCII start in place over the pieces; the answer is the one of the line read whole, for lines with
    // a CR, a mark after an ASCII char, a wide char, at every place, cut into pieces by edits.
    let odd = ["\r", "\u{301}", "\u{65e5}", "\t", "\r\n"];
    let mut lines: Vec<String> = Vec::new();
    for len in [0, 1, 2, 5, 9] {
        lines.push("a".repeat(len));
        for (k, o) in odd.iter().enumerate() {
            for at in 0..=len {
                let mut s = "b".repeat(len);
                s.insert_str(at, o);
                if k % 2 == 0 {
                    s.push('c');
                }
                lines.push(s);
            }
        }
    }
    let src = lines.join("\n");
    let mut e = ed(&src);
    // Edits put the lines in pieces of their own.
    feed(&mut e, "gg");
    for i in 0..e.line_count() {
        if i % 3 == 0 {
            feed(&mut e, &format!("{}GIz\x1bx", i + 1));
        }
    }
    let text = e.buf.doc.text().clone();
    for line in 0..text.line_count() {
        let whole = text.line(line).into_owned();
        let start = text.line_to_offset(line);
        for col in 0..graphemes::count(&whole) + 2 {
            assert_eq!(
                e.offset_of((line, col)),
                start + graphemes::byte_of(&whole, col),
                "{whole:?} col {col}"
            );
        }
        for b in (0..=whole.len()).filter(|&b| whole.is_char_boundary(b)) {
            assert_eq!(
                e.pos_of(start + b),
                (line, graphemes::col_of(&whole, b)),
                "{whole:?} byte {b}"
            );
        }
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn hlsearch_past_redrawtime_stops_and_a_search_that_timed_out_turns_it_off() {
    // `next_search_hl`: with the time of the redraw gone no line is highlighted and nothing is kept for the next frame, 'hlsearch' stays;
    // a search that ran past it turns 'hlsearch' off at the end of the frame, as `:nohlsearch`.
    let text: String = (0..50).map(|i| format!("a word {i}\n")).collect();
    let mut e = ed(&text);
    feed(&mut e, ":set hlsearch\n/word\n");
    let _ = e.frame(70, 24);
    let re = e.highlight().expect("the pattern of 'hlsearch'");
    *e.win.match_cache.borrow_mut() = None;
    e.hl_deadline.set(std::time::Instant::now());
    assert!(e.matches_in(&re, 0..10).iter().all(Vec::is_empty));
    assert!(e.win.match_cache.borrow().is_none());
    e.hl_deadline
        .set(std::time::Instant::now() + std::time::Duration::from_secs(3600));
    assert!(e.matches_in(&re, 0..10).iter().all(|l| l.len() == 1));
    assert!(e.win.match_cache.borrow().is_some());
    assert!(e.hl);
    e.hl_timed_out.set(true);
    let _ = e.frame(70, 24);
    assert!((!e.hl, e.noh_done) == (true, true) && e.highlight().is_none());
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn v_hlsearch_follows_the_highlighting_as_neovim_sets_it() {
    // `set_no_hlsearch` sets `v:hlsearch` (with the option), and setting it turns the highlighting on or off: the list Neovim 0.13
    // gives for the same lines (`nvim --clean --headless`).
    let mut e = ed("a word\nb word\n");
    let lines = [
        "let r = []",
        "call add(r, v:hlsearch)",
        "set hlsearch",
        "call add(r, v:hlsearch)",
        "let @/ = 'word'",
        "call add(r, v:hlsearch)",
        "nohlsearch",
        "call add(r, v:hlsearch)",
        "normal! n",
        "call add(r, v:hlsearch)",
        "let v:hlsearch = 0",
        "call add(r, v:hlsearch)",
        "set nohlsearch",
        "call add(r, v:hlsearch)",
        "set hlsearch",
        "call add(r, v:hlsearch)",
        "let v:hlsearch = 0",
        "s/word/WORD/",
        "call add(r, v:hlsearch)",
        "nohlsearch",
        "call feedkeys(\"/b\\<CR>\", 'tx')",
        "call add(r, v:hlsearch)",
        "echo string(r)",
    ];
    assert_eq!(script(&mut e, &lines), "[1, 1, 1, 0, 1, 0, 0, 1, 1, 1]");
    // And what it does: off, nothing is highlighted; on again, the pattern is.
    let _ = script(&mut e, &["let v:hlsearch = 0"]);
    assert!(e.highlight().is_none());
    let _ = script(&mut e, &["let v:hlsearch = 1"]);
    assert!(e.highlight().is_some());
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn an_option_set_on_the_command_line_is_in_the_view_of_the_next_settle() {
    // A key on the command line settles nothing when nothing changed; an option set on the way (a `<Cmd>` mapping, `CmdlineChanged`)
    // changes the view: the settle after it leaves what a frame after it leaves.
    let text: String = (0..80)
        .map(|i| format!("line {i} {}\n", "word ".repeat(i % 30)))
        .collect();
    let setups = [
        ":cnoremap ; <Cmd>set nonumber norelativenumber<CR>\n",
        ":cnoremap ; <Cmd>set nowrap<CR>\n",
        ":cnoremap ; <Cmd>set foldcolumn=4<CR>\n",
        ":cnoremap ; <Cmd>set cmdheight=4<CR>\n",
        ":cnoremap ; <Cmd>call setwinvar(0, '&number', 0)<CR>\n",
        ":cnoremap ; <Cmd>let &l:scrolloff = 9<CR>\n",
        ":autocmd CmdlineChanged * set nowrap\n",
    ];
    for setup in setups {
        let (mut a, mut b) = (ed(&text), ed(&text));
        for e in [&mut a, &mut b] {
            let _ = e.frame(70, 24);
            feed(e, &format!("{setup}50Gzb"));
            let _ = e.frame(70, 24);
        }
        for k in [":", "a", ";", "b"] {
            feed(&mut a, k);
            feed(&mut b, k);
            let _ = a.frame(70, 24);
            b.settle(70, 24);
            // (The `w_valid` flags that a change of the number column clears are worked out again by the frame as it draws, by the
            // settle when they are asked: the values are the same.)
            let (va, vb) = (view_of(&a), view_of(&b));
            assert_eq!(
                (&va[..8], &va[9..]),
                (&vb[..8], &vb[9..]),
                "{setup:?} after {k:?}"
            );
        }
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn keys_typed_in_insert_mode_while_keys_wait_scroll_as_insert_check_does() {
    // With keys waiting Neovim draws nothing and `insert_check` keeps the view: a char that wraps the cursor line on the last row of the
    // window (with 'scrolloff', the last one it allows) scrolls it one line (`mincol`); a Backspace that joins the top line to the one
    // above takes the cursor above `w_topline`, and `update_topline` scrolls back to it.
    let text: String = (0..60).map(|i| format!("line {i}\n")).collect();
    for setup in ["Gzb", "G", ":set so=2\n40Gzb", "45Gzb"] {
        let mut e = ed(&text);
        let _ = e.frame(70, 24);
        feed(&mut e, setup);
        let _ = e.frame(70, 24);
        feed(&mut e, "A");
        e.settle(70, 24);
        let top = e.win.top;
        // To one cell from the edge of the window: the cursor is still on the row.
        for _ in 0..e.win.text_w - e.line_chars(e.win.line) - 1 {
            feed(&mut e, "x");
            e.settle(70, 24);
        }
        assert_eq!(e.win.top, top, "{setup:?}: nothing scrolls yet");
        feed(&mut e, "y");
        e.settle(70, 24);
        assert_eq!(e.win.top, top + 1, "{setup:?}");
        assert!(
            e.win.wrow < e.view_height(),
            "{setup:?}: the cursor is in the window"
        );
    }
    let mut e = ed(&text);
    let _ = e.frame(70, 24);
    feed(&mut e, "20Gzt");
    let _ = e.frame(70, 24);
    feed(&mut e, "I");
    e.settle(70, 24);
    feed(&mut e, "\x7f");
    e.settle(70, 24);
    assert_eq!((e.win.line, e.win.top), (18, 18));
    // A `<Cmd>` mapping that changes the size of the window's text: the settle of that key lays the window out as a frame does.
    for cmd in [
        "set number!",
        "set cmdheight=3",
        "set laststatus=0",
        "set foldcolumn=2",
        "vsplit",
    ] {
        let mut e = ed(&text);
        let _ = e.frame(70, 24);
        feed(&mut e, &format!(":inoremap ; <Cmd>{cmd}<CR>\nA"));
        let _ = e.frame(70, 24);
        feed(&mut e, "x");
        e.settle(70, 24);
        feed(&mut e, ";");
        e.settle(70, 24);
        let settled = (e.win.text_w, e.win.rows);
        let _ = e.frame(70, 24);
        assert_eq!(settled, (e.win.text_w, e.win.rows), "{cmd}");
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn keys_typed_in_insert_mode_and_settled_leave_the_screen_a_frame_after_each_key_leaves() {
    // In Insert mode `settle` makes only what `insert_check` makes (its `mincol` scroll, `update_topline`, `validate_cursor`): the cursor
    // after each key is that of an editor that draws every key, and the top line, the scroll and the screen are when it draws.
    let text: String = (0..60)
        .map(|i| format!("line {i} {}\n", "word ".repeat(i % 23 * 3)))
        .collect();
    let setups = [
        "",
        "G",
        "Gk",
        "40Gzb",
        ":set nowrap\n",
        ":set nowrap sidescroll=1\nG",
        ":set nu\nG",
        ":set so=3\n30Gzt",
        ":set so=3\n30Gzb",
        ":set so=5\nG",
        ":set so=2\n30Gzbk",
        ":set list\nG",
        ":set showbreak=>> nu\nG",
        ":vsplit\nG",
        ":set sms\nG",
        ":set sms\n22Gzt\x05",
        ":set sms\n22Gzt\x05\x05",
        ":set sms\n:set so=0\n22Gzt\x05j",
    ];
    let typed: Vec<String> = "A"
        .chars()
        .map(String::from)
        .chain((0..140).map(|i| ["x", "y ", "\t", "z"][i % 4].to_string()))
        .chain(
            [
                "\r", "a", "\r", "\r", "b", "\x7f", "\x7f", "\x7f", "\x17", "\x15", "\r", "q",
            ]
            .map(String::from),
        )
        .chain((0..30).map(|_| "\r".to_string()))
        .chain((0..30).map(|_| "\x7f".to_string()))
        .chain(["\x1b"].map(String::from))
        .collect();
    let mut light = 0;
    for setup in setups {
        for every in [4usize, usize::MAX] {
            let (mut a, mut b) = (ed(&text), ed(&text));
            // (A frame first: the window has its size for the scrolling of the setup.)
            for e in [&mut a, &mut b] {
                let _ = e.frame(70, 24);
                feed(e, setup);
                let _ = e.frame(70, 24);
            }
            let mut since = 0;
            for (i, k) in typed.iter().enumerate() {
                feed(&mut a, k);
                feed(&mut b, k);
                let fa = a.frame(70, 24);
                since += 1;
                let at = |e: &Editor| {
                    (
                        e.win.top,
                        e.win.top_sub,
                        e.win.left,
                        e.win.topfill,
                        e.win.line,
                        e.win.col,
                    )
                };
                if b.can_settle(70) && since < every {
                    light += usize::from(b.mode == Mode::Insert);
                    b.settle(70, 24);
                    // (Between frames the view is `insert_check`'s: a line that grows below the window is scrolled into it by the
                    // redraw, `win_update`, as Neovim does when the keys stop.)
                    assert_eq!(
                        at(&a).4..=at(&a).5,
                        at(&b).4..=at(&b).5,
                        "setup {setup:?} every {every} key {i} {k:?}"
                    );
                } else {
                    since = 0;
                    let fb = b.frame(70, 24);
                    assert_eq!(
                        at(&a),
                        at(&b),
                        "setup {setup:?} every {every} key {i} {k:?}"
                    );
                    assert_eq!(
                        age_free(frame_rows(&fa)),
                        age_free(frame_rows(&fb)),
                        "setup {setup:?} every {every} key {i} {k:?}"
                    );
                }
            }
            assert_eq!(
                a.buf.doc.text().to_string(),
                b.buf.doc.text().to_string(),
                "setup {setup:?}"
            );
        }
    }
    assert!(light > 2_000, "{light} keys settled in Insert mode");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_paste_given_in_big_pieces_is_the_paste_given_in_the_pieces_it_came_in() {
    // A pty gives a paste 1 KiB at a time; the loop holds the pieces (`PasteHold`) and gives them 64 KiB at a time. The text, the cursor, the
    // undo and `.` must be what the small pieces give.
    let paste: String = (0..9000)
        .map(|i| format!("pasted line {i} é日\n"))
        .collect();
    let mut pieces = Vec::new();
    let mut at = 0;
    while at < paste.len() {
        let mut end = (at + 1000).min(paste.len());
        while !paste.is_char_boundary(end) {
            end -= 1;
        }
        pieces.push(&paste[at..end]);
        at = end;
    }
    for start in ["", "one\ntwo\n", "x"] {
        for keys in ["i", "A", "O", "vl", ":"] {
            let (mut a, mut b) = (ed(start), ed(start));
            for e in [&mut a, &mut b] {
                feed(e, keys);
            }
            let n = pieces.len();
            for (i, p) in pieces.iter().enumerate() {
                a.paste_text(
                    p,
                    if i == 0 {
                        1
                    } else if i + 1 == n {
                        3
                    } else {
                        2
                    },
                );
            }
            let mut hold = PasteHold::default();
            for (i, p) in pieces.iter().enumerate() {
                hold.push(&mut b, p, i + 1 == n);
            }
            assert!(!hold.holds());
            assert_eq!(text(&a), text(&b), "start {start:?} keys {keys:?}");
            assert_eq!(
                (a.win.line, a.win.col),
                (b.win.line, b.win.col),
                "start {start:?} keys {keys:?}"
            );
            for e in [&mut a, &mut b] {
                feed(e, "\x1bu");
            }
            assert_eq!(
                text(&a),
                text(&b),
                "after undo, start {start:?} keys {keys:?}"
            );
            for e in [&mut a, &mut b] {
                feed(e, "\x12.");
            }
            assert_eq!(
                text(&a),
                text(&b),
                "after redo and repeat, start {start:?} keys {keys:?}"
            );
        }
    }
    // Held text is not lost when another event comes first.
    let mut e = ed("");
    feed(&mut e, "i");
    let mut hold = PasteHold::default();
    hold.push(&mut e, "abc", false);
    assert!(hold.holds() && text(&e).is_empty());
    hold.give(&mut e, false);
    assert!(!hold.holds());
    assert_eq!(text(&e), "abc");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_big_paste_is_repeated_and_recorded_as_a_small_one_is() {
    // A paste of 1 KiB or more is kept for `.` and `q` as a reference to its text, a small one as one key per char: the same paste kept as
    // keys (`ref_min` out of reach) must give the same text after `.`, `u` and `@a`, and the same register.
    let big: String = (0..300).map(|i| format!("line {i} é日\r\n")).collect();
    assert!(big.len() >= 1024);
    let run = |as_keys: bool, start: &str, keys: &str, again: &str| {
        let mut e = ed(start);
        if as_keys {
            e.paste_state.ref_min = usize::MAX;
        }
        feed(&mut e, keys);
        e.paste_text(&big, -1);
        feed(&mut e, "\x1b");
        let one = text(&e);
        feed(&mut e, again);
        let two = text(&e);
        feed(&mut e, "u");
        (
            one,
            two,
            text(&e),
            (e.win.line, e.win.col),
            e.paste_state.refs.iter().flatten().count(),
        )
    };
    for start in ["", "one\ntwo\nthree\n"] {
        for (keys, again) in [
            ("i", "."),
            ("A", "j."),
            ("O", "."),
            ("", "."),
            ("3", "."),
            ("v", "."),
            ("V", "."),
            ("ia", "2."),
            ("cw", "."),
        ] {
            let (a, b) = (
                run(false, start, keys, again),
                run(true, start, keys, again),
            );
            assert_eq!(
                (&a.0, &a.1, &a.2, a.3),
                (&b.0, &b.1, &b.2, b.3),
                "start {start:?} keys {keys:?} again {again:?}"
            );
            assert_ne!(a.0, a.1, "`.` did nothing: start {start:?} keys {keys:?}");
            assert_eq!(
                (a.4, b.4),
                (1, 0),
                "the text is in the table only for the reference: start {start:?} keys {keys:?}"
            );
        }
    }
    // A recording: the register holds the text between the markers, and `@a` puts it again.
    let record = |as_keys: bool| {
        let mut e = ed("x\n");
        if as_keys {
            e.paste_state.ref_min = usize::MAX;
        }
        feed(&mut e, "qaO");
        e.paste_text(&big, -1);
        feed(&mut e, "\x1bq");
        let reg = e.regs.get('a').map(|r| r.text.clone()).unwrap_or_default();
        feed(&mut e, "@a");
        (reg, text(&e))
    };
    let (a, b) = (record(false), record(true));
    assert_eq!(a, b);
    // Two big pastes in one recording: the table keeps the first when the second is made.
    let second: String = (0..200).map(|i| format!("second {i}\n")).collect();
    let record2 = |as_keys: bool| {
        let mut e = ed("x\n");
        if as_keys {
            e.paste_state.ref_min = usize::MAX;
        }
        feed(&mut e, "qaO");
        e.paste_text(&big, -1);
        feed(&mut e, "\x1bo");
        e.paste_text(&second, -1);
        feed(&mut e, "\x1bq");
        let reg = e.regs.get('a').map(|r| r.text.clone()).unwrap_or_default();
        feed(&mut e, "@a");
        (reg, text(&e))
    };
    let (a, b) = (record2(false), record2(true));
    assert_eq!(a, b);
    assert!(
        a.0.contains("second 199") && a.0.contains("line 299"),
        "both texts are in the register"
    );
    assert!(
        a.0.contains(&big.replace("\r\n", "\n")) || a.0.contains(&big),
        "the register has the text"
    );
    // The table does not keep a text nothing refers to: five big pastes leave the last change's and, until the next paste, the one before it.
    let mut e = ed("");
    for i in 0..5 {
        feed(&mut e, "i");
        e.paste_text(&format!("{i}{}", "x".repeat(2000)), -1);
        feed(&mut e, "\x1b");
    }
    assert!(
        e.paste_state.refs.iter().flatten().count() <= 2,
        "{} texts kept",
        e.paste_state.refs.iter().flatten().count()
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_cursor_cells_of_a_long_line_are_those_of_its_whole_text() {
    // `vcols_at` reads only the start of the line (`line_head`): for any column of a line with tabs, wide chars, combining marks and
    // emoji it must give what the whole line gives, and the head must be the whole line when it is short.
    let unit = "ab\tc日本e\u{301}x🙂y z\u{200d}👩\u{200d}👩 \u{7f}\u{1}q";
    for repeat in [1usize, 3, 40, 400] {
        let line = unit.repeat(repeat);
        let mut e = ed(&format!("{line}\nnext\n"));
        feed(&mut e, ":set wrap\n");
        e.frame(80, 24);
        let total = graphemes::count(&line);
        let tabs = e.buf.opts.tabs();
        for col in (0..total + 3).step_by(1 + total / 150) {
            let whole = {
                let (a, en) = graphemes::cell_range(&line, col, tabs, e.wrap_w());
                let on_tab = line[graphemes::byte_of(&line, col)..].starts_with('\t');
                (a, en, on_tab)
            };
            let got = e.vcols_at((0, col));
            assert_eq!(
                (got.0, got.1),
                (whole.0, whole.1),
                "repeat {repeat} col {col}"
            );
            let head = e.line_head(0, col);
            assert!(
                line.starts_with(&*head),
                "the head is a prefix: repeat {repeat} col {col}"
            );
            if line.len() <= (col + 8) * 4 + 256 {
                assert_eq!(
                    &*head,
                    line.as_str(),
                    "a short line is whole: repeat {repeat} col {col}"
                );
            }
        }
    }
    // A line of very long clusters (a base and 30 combining marks): the head is doubled until it has the clusters the column needs.
    let zalgo = format!("a{}", "\u{301}".repeat(30)).repeat(300);
    let mut e = ed(&format!("{zalgo}\n"));
    feed(&mut e, ":set wrap\n");
    e.frame(80, 24);
    for col in [0usize, 1, 5, 50, 150, 299, 300, 301] {
        let whole = graphemes::cell_range(&zalgo, col, e.buf.opts.tabs(), e.wrap_w());
        let got = e.vcols_at((0, col));
        assert_eq!((got.0, got.1), whole, "zalgo col {col}");
    }
    // The column of an edit is the whole line's, also where the next char combines with the cluster before the edit.
    for line in [
        "abc\u{301}def",
        "x日\u{301}\u{200d}👩y",
        &zalgo,
        &"é".repeat(5000),
    ] {
        let t = Text::from(format!("{line}\nz\n"));
        for start in (0..=line.len())
            .filter(|&b| line.is_char_boundary(b))
            .step_by(1 + line.len() / 40)
        {
            assert_eq!(
                edit_col(&t, 0, start),
                graphemes::col_of(line, start),
                "{line:.20?} at {start}"
            );
        }
    }
    // Editing near the start of a long line: the column the edit reports is the one the whole line gives.
    let long = "lorem ipsum é日 ".repeat(4000);
    let mut e = ed(&format!("{long}\n"));
    feed(&mut e, ":set wrap\n");
    e.frame(80, 24);
    for keys in ["i", "3l", "5l", "$", "0"] {
        feed(&mut e, keys);
        feed(&mut e, "Z");
        feed(&mut e, "\x1b");
        e.frame(80, 24);
        let (l, c) = (e.win.line, e.win.col);
        assert_eq!(l, 0);
        let (a, _) =
            graphemes::cell_range(&e.buf.doc.text().line(0), c, e.buf.opts.tabs(), e.wrap_w());
        assert_eq!(e.vcols_at((0, c)).0, a, "after {keys:?}");
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_frame_is_needed_where_it_decides_what_the_screen_shows() {
    // `settle` does not do what a frame decides by itself: the command line, a message of several rows and its prompt, the bell, text for
    // the clipboard, the width a 'statuscolumn' takes. `can_settle` says no for each, and yes for plain editing.
    let text = "one\ntwo\nthree\n";
    let mut e = ed(text);
    e.frame(70, 24);
    assert!(e.can_settle(70));
    feed(&mut e, "ix");
    assert!(e.can_settle(70), "Insert");
    feed(&mut e, "\x1bv");
    assert!(e.can_settle(70), "Visual");
    feed(&mut e, "\x1b:");
    assert!(e.can_settle(70), "command line");
    feed(&mut e, "\x1b/");
    assert!(e.can_settle(70), "search line");
    feed(&mut e, "\x1b:set \t");
    assert!(!e.can_settle(70), "wildmenu");
    feed(&mut e, "\x1b");
    assert!(e.can_settle(70), "after the wildmenu");
    feed(&mut e, "\x1b:echo \"a\\nb\\nc\"\n");
    assert!(!e.can_settle(70), "message of three rows");
    e.frame(70, 24);
    feed(&mut e, "\n");
    assert!(e.can_settle(70), "after the prompt");
    feed(&mut e, ":set belloff=\n");
    e.beep_flush();
    assert!(!e.can_settle(70), "bell");
    e.frame(70, 24);
    assert!(e.can_settle(70));
    feed(&mut e, ":set statuscolumn=%l\n");
    e.frame(70, 24);
    assert!(!e.can_settle(70), "statuscolumn");
    feed(&mut e, ":set statuscolumn=\n");
    e.frame(70, 24);
    feed(&mut e, "\"+yy");
    assert!(!e.can_settle(70), "clipboard text waits for a frame");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn rows_a_frame_calls_the_same_hold_only_for_the_frame_drawn_before_it() {
    let text: String = (0..80)
        .map(|i| format!("w{:x} line {i}\n", (i * 7919) % 65_521))
        .collect();
    let mut e = ed(&text);
    feed(&mut e, ":set nonu nornu\n");
    let (mut a, mut b) = (Shown::default(), Shown::default());
    b.no_skip = true;
    let mut draw_both = |e: &mut Editor, draw_it: bool| {
        let f = e.frame(40, 12);
        if draw_it {
            draw(&f, &mut a, &mut Vec::new()).unwrap();
            draw(&f, &mut b, &mut Vec::new()).unwrap();
            assert!(a.same_screen(&b));
        }
    };
    draw_both(&mut e, true);
    feed(&mut e, "\x05\x05");
    // Laid out but not drawn (what a `frame()` that is not followed by `draw` does), then the keys go on.
    draw_both(&mut e, false);
    feed(&mut e, "\x05j");
    draw_both(&mut e, true);
    feed(&mut e, "\x19\x19");
    draw_both(&mut e, true);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_number_column_of_another_width_does_not_leave_the_text_of_the_rows_before() {
    // The text of the rows is the same and the gutter is not: the text is where the number column ends, which moved.
    let text: String = (0..80)
        .map(|i| format!("w{:x} line {i}\n", (i * 7919) % 65_521))
        .collect();
    let mut e = ed(&text);
    feed(&mut e, ":set nonu nornu\n");
    let (mut a, mut b) = (Shown::default(), Shown::default());
    b.no_skip = true;
    let mut term = Term::new(40, 12);
    let mut used = false;
    for k in [
        "",
        ":set nu\n",
        ":set nonu\n",
        ":set nu rnu\n",
        "3j",
        ":set nornu\n",
        ":set numberwidth=6\n",
        "j",
    ] {
        feed(&mut e, k);
        let f = e.frame(40, 12);
        let mut out = Vec::new();
        draw(&f, &mut a, &mut out).unwrap();
        draw(&f, &mut b, &mut Vec::new()).unwrap();
        used |= f.skips.iter().any(|r| !r.is_empty());
        assert!(a.same_screen(&b), "after {k:?}");
        term.write(&String::from_utf8(out).unwrap());
        assert_eq!(term.rows(), frame_rows(&f), "after {k:?}");
    }
    assert!(used);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_cursor_shape_is_the_one_guicursor_gives_the_mode() {
    let mut e = ed("abc\ndef\n");
    let shape = |e: &mut Editor| e.frame(20, 5).cursor_style.map(|s| s.ss);
    assert_eq!(shape(&mut e), Some(2));
    feed(&mut e, "i");
    assert_eq!(shape(&mut e), Some(6));
    feed(&mut e, "\x1bv");
    assert_eq!(shape(&mut e), Some(2));
    feed(&mut e, "\x1b:");
    assert_eq!(shape(&mut e), Some(2));
    feed(&mut e, "\x1b:set gcr=n:hor20-blinkon1,i-c:ver30,v:block\n");
    // A blink needs `blinkon` and `blinkoff` both (`tui_set_mode`).
    assert_eq!(shape(&mut e), Some(4));
    feed(&mut e, ":set gcr=n:hor20-blinkon1-blinkoff1\n");
    assert_eq!(shape(&mut e), Some(3));
    feed(&mut e, ":set gcr=n:hor20-blinkon1,i-c:ver30,v:block\n");
    feed(&mut e, "i");
    assert_eq!(shape(&mut e), Some(6));
    feed(&mut e, "\x1b:");
    assert_eq!(shape(&mut e), Some(6));
    feed(&mut e, "\x1b:set gcr=\n");
    assert_eq!(shape(&mut e), None);
    feed(&mut e, ":set gcr=block\n");
    assert!(e.msgs.text().contains("E545"), "{}", e.msgs.text());
    feed(&mut e, ":set gcr&\n:set gcr?\n");
    assert!(
        e.msgs.text().contains("guicursor=n-v-c-sm:block"),
        "{}",
        e.msgs.text()
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn tty_options_read_what_the_terminal_is() {
    let mut e = ed("a\n");
    let ev = |e: &mut Editor, x: &str| {
        feed(e, &format!(":echo string({x})\n"));
        e.msgs.text().to_string()
    };
    // Headless Neovim: 256 colors and the name `nvim`; the other `t_xx` are empty.
    assert_eq!(
        ev(
            &mut e,
            "[&t_Co, &term, &ttytype, &t_SI, &t_EI, &g:term, &l:t_Co]"
        ),
        "['256', 'nvim', 'nvim', '', '', 'nvim', '256']"
    );
    feed(&mut e, ":let &t_Co = 8 | let &term = 'foo'\n");
    assert_eq!(ev(&mut e, "[&t_Co, &term]"), "['256', 'nvim']");
    e.set_terminal(super::Caps::load(&super::TermEnv {
        term: "xterm-256color".into(),
        ..Default::default()
    }));
    assert_eq!(ev(&mut e, "[&term]"), "['xterm-256color']");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_paste_in_pieces_is_the_paste_in_one() {
    // Every case is `nvim_paste(data, true, phase)` piece by piece in `nvim --headless` (`vim.paste` keeps its state between them).
    let buf = |e: &Editor| e.buf.doc.text().to_string();
    // Insert: the pieces are one undo step.
    let mut e = ed("x\ny\n");
    feed(&mut e, "i");
    for (t, p) in [("ab\ncd", 1), ("ef", 2), ("g\nh", 3)] {
        e.paste_text(t, p);
    }
    feed(&mut e, "\x1b");
    assert_eq!(buf(&e), "ab\ncdefg\nhx\ny\n");
    feed(&mut e, "u");
    assert_eq!(buf(&e), "x\ny\n");
    // Normal: a piece after one that ended with a line break goes before the cursor, which waits at the start of the next line.
    let mut e = ed("xy\nz\n");
    e.paste_text("A\n", 1);
    assert_eq!(buf(&e), "xA\ny\nz\n");
    e.paste_text("B", 3);
    assert_eq!(buf(&e), "xA\nBy\nz\n");
    feed(&mut e, "u");
    assert_eq!(buf(&e), "xy\nz\n");
    let mut e = ed("xy\nz\n");
    for (t, p) in [("A\n", 1), ("B\n", 2), ("C", 3)] {
        e.paste_text(t, p);
    }
    assert_eq!(buf(&e), "xA\nB\nCy\nz\n");
    // `.` puts the whole paste again, not the last piece.
    feed(&mut e, "j.");
    assert_eq!(buf(&e), "xA\nB\nCy\nzA\nB\nC\n");
    let mut e = ed("x\ny\n");
    e.paste_text("A\n", 1);
    e.paste_text("B", 3);
    feed(&mut e, "j.");
    assert_eq!(buf(&e), "xA\nB\nyA\nB\n");
    // A piece without text in the middle does nothing; pieces in Normal mode put one after the other.
    let mut e = ed("x\n");
    for (t, p) in [("", 1), ("ab", 2), ("cd", 2), ("", 3)] {
        e.paste_text(t, p);
    }
    assert_eq!(buf(&e), "xabcd\n");
    feed(&mut e, "u");
    assert_eq!(buf(&e), "x\n");
    // Visual: the first piece takes the selection's place.
    let mut e = ed("abcd\nef\n");
    feed(&mut e, "lv");
    e.paste_text("Q\n", 1);
    e.paste_text("R", 3);
    assert_eq!(buf(&e), "aQ\nRcd\nef\n");
    // Replace: the first piece overwrites, the others cannot (the paste is cancelled and the rest skipped).
    let mut e = ed("abcdefgh\n");
    feed(&mut e, "lR");
    for (t, p) in [("XY", 1), ("ZW", 2), ("Q", 3)] {
        e.paste_text(t, p);
    }
    feed(&mut e, "\x1b");
    assert_eq!(buf(&e), "aXYdefgh\n");
    // Command line: the first line over the pieces.
    let mut e = ed("a\n");
    feed(&mut e, ":echo ");
    e.paste_text("'a", 1);
    e.paste_text("b'\nignored", 2);
    e.paste_text("zzz", 3);
    assert!(
        matches!(&e.mode, Mode::Command(s) if s == "echo 'ab'"),
        "{:?}",
        e.mode
    );
    // `'[` is where the whole paste began.
    let mut e = ed("x\ny\n");
    e.paste_text("A\nB", 1);
    e.paste_text("C\nD", 3);
    assert_eq!(buf(&e), "xA\nBC\nD\ny\n");
    feed(&mut e, "`[");
    assert_eq!((e.win.line, e.win.col), (0, 1));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_paste_is_repeated_by_dot_and_kept_by_a_recording() {
    let buf = |e: &Editor| e.buf.doc.text().to_string();
    // `.` puts a Normal mode paste again, with a count `count` times (`paste_store`, `paste_repeat`; checked against `nvim --headless`).
    let mut e = ed("x\ny\n");
    e.paste_text("A\nB", -1);
    feed(&mut e, "j.");
    assert_eq!(buf(&e), "xA\nB\nyA\nB\n");
    let mut e = ed("x\ny\n");
    e.paste_text("A\nB", -1);
    feed(&mut e, "j3.");
    assert_eq!(buf(&e), "xA\nB\nyA\nBA\nBA\nB\n");
    // Visual mode: the selection goes, and `.` puts the text in Normal mode.
    let mut e = ed("abcd\nxy\n");
    feed(&mut e, "lvl");
    e.paste_text("Q", -1);
    feed(&mut e, "j.");
    assert_eq!(buf(&e), "aQd\nxyQ\n");
    // Insert mode: the paste is part of the insert, which `.` repeats whole.
    let mut e = ed("\n\n");
    feed(&mut e, "ifoo");
    e.paste_text("P\nQ", -1);
    feed(&mut e, "bar\x1bj.");
    assert_eq!(buf(&e), "fooP\nQbar\nfooP\nQbar\n");
    // A recording keeps it, and the macro puts it again.
    let mut e = ed("a\nb\n");
    feed(&mut e, "qq");
    e.paste_text("Z", -1);
    feed(&mut e, "q");
    assert_eq!(
        e.reg('q')
            .map(|r| r.text.clone())
            .as_deref()
            .map(|t| t.contains('Z')),
        Some(true)
    );
    feed(&mut e, "j@q");
    assert_eq!(buf(&e), "aZ\nbZ\n");
    // What a macro puts again goes through no mapping and no abbreviation, and every char of it is itself: control and private-use
    // chars, the markers (`paste_repeat` has `no_mapping`; the text is escaped in the register).
    let odd = "Z \x1b\x01\u{E200}\u{E3F0}\u{E3F1}\u{E3F2} foo \n\u{E300}";
    let mut e = ed("a\n");
    feed(
        &mut e,
        ":nnoremap Z dd\n:inoremap Z X\n:inoreabbrev foo bar\nqqA",
    );
    e.paste_text(odd, -1);
    feed(&mut e, "\x1bq");
    assert_eq!(buf(&e), format!("a{odd}\n"));
    feed(&mut e, "@q");
    assert_eq!(buf(&e), format!("a{odd}{odd}\n"));
    // An abbreviation is not expanded by the first char of a paste.
    let mut e = ed("\n\n");
    feed(&mut e, ":inoreabbrev foo bar\nqqifoo");
    e.paste_text(" x", -1);
    feed(&mut e, "\x1bqj@q");
    assert_eq!(buf(&e), "foo x\nfoo x\n");
    // The mapping is there for what is typed.
    feed(&mut e, "ggZ");
    assert_eq!(buf(&e).matches('\n').count(), 2);
    // The command line has no redo.
    let mut e = ed("a\n");
    e.paste_text("Z", -1);
    feed(&mut e, ":echo ");
    e.paste_text("Y", -1);
    feed(&mut e, "\x1b.");
    assert_eq!(buf(&e), "aZZ\n");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_paste_goes_in_as_it_is_in_every_mode() {
    let buf = |e: &Editor| e.buf.doc.text().to_string();
    // Insert: at the cursor, no 'autoindent', the cursor after it; one undo step.
    let mut e = ed("  ab\n");
    feed(&mut e, "A");
    e.paste_text("x\r\ny\rz", -1);
    assert_eq!(buf(&e), "  abx\ny\nz\n");
    feed(&mut e, "\x1bu");
    assert_eq!(buf(&e), "  ab\n");
    // Normal: after the cursor, the cursor on the last character, as one step; mappings do not see it.
    let mut e = ed("ab\n");
    feed(&mut e, ":nnoremap x dd\n");
    e.paste_text("xy\nzx", -1);
    assert_eq!(buf(&e), "axy\nzxb\n");
    assert_eq!((e.win.line, e.win.col), (1, 1));
    feed(&mut e, "u");
    assert_eq!(buf(&e), "ab\n");
    // A final newline is a last empty line.
    let mut e = ed("ab\n");
    e.paste_text("q\n", -1);
    assert_eq!(buf(&e), "aq\nb\n");
    // Visual: the selection is replaced; at the end of the line the text goes after the cursor.
    let mut e = ed("abcd\n");
    feed(&mut e, "lvl");
    e.paste_text("XY", -1);
    assert_eq!(buf(&e), "aXYd\n");
    let mut e = ed("abcd\n");
    feed(&mut e, "lllv");
    e.paste_text("XY", -1);
    assert_eq!(buf(&e), "abcXY\n");
    // Replace (checked against `nvim --headless`): overwrites as many bytes as it has and splits the line; the cursor stays.
    let mut e = ed("abcdefghij\nsecond\n");
    feed(&mut e, "llR");
    e.paste_text("XY\nZW\nQ", -1);
    assert_eq!(buf(&e), "abXY\nZW\nQhij\nsecond\n");
    assert_eq!((e.win.line, e.win.col), (0, 2));
    // Command line: the first line only, the control characters as they are.
    let mut e = ed("a\n");
    feed(&mut e, ":echo ");
    e.paste_text("'a\x01'\nignored", -1);
    assert!(
        matches!(&e.mode, Mode::Command(s) if s == "echo 'a\x01'"),
        "{:?}",
        matches!(e.mode, Mode::Command(_))
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ctrl_l_stops_the_highlight_and_draws_the_screen_again() {
    let mut e = ed("foo bar foo\n");
    feed(&mut e, "/foo\n");
    assert!(e.hl);
    let mut out = Vec::new();
    let f = e.frame(30, 5);
    draw(&f, &mut e.shown, &mut out).unwrap();
    feed(&mut e, "\x0c");
    assert!(!e.hl);
    out.clear();
    let f = e.frame(30, 5);
    draw(&f, &mut e.shown, &mut out).unwrap();
    // Everything is written again, not only the match.
    assert!(
        String::from_utf8_lossy(&out).contains("foo bar foo"),
        "{out:?}"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_cursor_color_is_the_guibg_of_the_group_of_the_mode() {
    use cursor::Color::{Default, Group, Keep};
    let mut e = ed("abc\n");
    let color = |e: &mut Editor| e.frame(20, 5).cursor_style.map(|s| s.color);
    assert_eq!(color(&mut e), Some(Default));
    feed(
        &mut e,
        ":set tgc\n:hi Cur guibg=#ff8000\n:set gcr=n:block-Cur,i:ver25\n",
    );
    assert_eq!(
        color(&mut e),
        Some(Group {
            invisible: false,
            inverse: false,
            bg: Some((0xff, 0x80, 0))
        })
    );
    // Another mode has no group; a link is followed; `reverse` and `blend=100` are what the terminal understands.
    feed(&mut e, "i");
    assert_eq!(color(&mut e), Some(Default));
    feed(&mut e, "\x1b:hi Cur gui=reverse\n");
    assert_eq!(
        color(&mut e),
        Some(Group {
            invisible: false,
            inverse: true,
            bg: Some((0xff, 0x80, 0))
        })
    );
    feed(&mut e, ":hi Cur gui=NONE blend=100\n");
    assert_eq!(
        color(&mut e),
        Some(Group {
            invisible: true,
            inverse: false,
            bg: Some((0xff, 0x80, 0))
        })
    );
    feed(&mut e, ":hi clear Cur\n:hi link Cur Visual\n");
    assert!(
        matches!(
            color(&mut e),
            Some(Group {
                invisible: false,
                bg: Some(_),
                ..
            })
        ),
        "a link to Visual"
    );
    // A group with no settings is no group, and without 'termguicolors' the color is left alone.
    feed(
        &mut e,
        ":hi clear Cur\n:hi Cur NONE\n:hi link Cur NONE\n:hi clear Cur\n",
    );
    assert_eq!(color(&mut e), Some(Default));
    feed(&mut e, ":hi Cur guibg=#010203\n:set notgc\n");
    assert_eq!(color(&mut e), Some(Keep));
    // The groups are made, as `parse_shape_opt` does.
    feed(&mut e, ":set gcr=n:block-Made/Lm\n");
    e.frame(20, 5);
    assert!(e.hl_groups.name2id_pub("Made") > 0 && e.hl_groups.name2id_pub("Lm") > 0);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_closing_bracket_shows_its_match_when_showmatch_is_set() {
    use std::{cell::RefCell, rc::Rc};
    let mut e = ed("");
    type Seen = Vec<(u128, (usize, usize), Option<u8>)>;
    let seen: Rc<RefCell<Seen>> = Rc::default();
    let log = Rc::clone(&seen);
    e.set_sleeper(Box::new(move |e, d| {
        let f = e.frame(20, 5);
        log.borrow_mut()
            .push((d.as_millis(), f.cursor, f.cursor_style.map(|s| s.ss)));
    }));
    // Off by default.
    feed(&mut e, "i(a)\x1b");
    assert!(seen.borrow().is_empty());
    // `sm`: the cursor is on the `(` for 'matchtime' (5 tenths) plus 9 ms, with the shape of `sm` (a steady block), and is back after.
    feed(&mut e, ":set nonu nornu sm\nS(ab)");
    assert_eq!(*seen.borrow(), vec![(509, (0, 0), Some(2))]);
    assert_eq!(e.frame(20, 5).cursor_style.map(|s| s.ss), Some(6));
    assert_eq!((e.win.line, e.win.col), (0, 4));
    // Only closing chars of 'matchpairs' count; `]` and `}` too, nested ones match their own.
    feed(&mut e, "\x1bS[{(x)}]");
    assert_eq!(
        seen.borrow()
            .iter()
            .map(|s| (s.0, s.1.0))
            .collect::<Vec<_>>(),
        vec![(509, 0), (509, 2), (509, 1), (509, 0)]
    );
    // No match: nothing shown; a char that is not a closer: nothing; 'matchtime' and 'matchpairs' are the user's.
    seen.borrow_mut().clear();
    feed(&mut e, "\x1bS)a(");
    assert!(seen.borrow().is_empty());
    feed(&mut e, "\x1b:set mat=2 mps+=<:>\nS<a>");
    assert_eq!(*seen.borrow(), vec![(209, (0, 0), Some(2))]);
    // `m` in 'cpoptions': always the pause, also with keys waiting.
    seen.borrow_mut().clear();
    feed(&mut e, "\x1b:set cpo+=m\n:normal S(a)\n");
    assert_eq!(*seen.borrow(), vec![(208, (0, 0), Some(2))]);
    // A bracket in quotes does not count: `"(" )` is matched with the first `(`.
    seen.borrow_mut().clear();
    feed(&mut e, "\x1b:set cpo-=m\nS(a \"(\" )");
    assert_eq!(
        seen.borrow().iter().map(|s| s.1.0).collect::<Vec<_>>(),
        vec![0]
    );
    // Replace mode shows it too; a match above the window is not shown.
    seen.borrow_mut().clear();
    feed(&mut e, "\x1b:set cpo-=m\nS(a)x\x1bhhR)");
    // One for the `)` of `S(a)`, one for the `)` typed over the `a`.
    assert_eq!(seen.borrow().len(), 2);
    // Errors of 'matchpairs'.
    for v in ["a", "a:", "a:b;", "a:bc", "a:b,c:"] {
        feed(&mut e, &format!("\x1b:set mps={v}\n"));
        assert!(e.msgs.text().contains("E474"), "{v}: {}", e.msgs.text());
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn selection_is_inclusive_exclusive_or_old_and_exclusive_has_its_own_cursor() {
    let mut e = ed("abc def\nxyz\n");
    feed(&mut e, ":set selection?\n");
    assert!(
        e.msgs.text().contains("selection=inclusive"),
        "{}",
        e.msgs.text()
    );
    feed(&mut e, ":set sel=nothing\n");
    assert!(e.msgs.text().contains("E474"), "{}", e.msgs.text());
    let ss = |e: &mut Editor| e.frame(20, 5).cursor_style.map(|s| s.ss);
    // Inclusive: Visual is a block (`v`), the area has the char under the cursor.
    feed(&mut e, "vl");
    assert_eq!(ss(&mut e), Some(2));
    feed(&mut e, "d");
    assert_eq!(e.buf.doc.text().to_string(), "c def\nxyz\n");
    // Exclusive: Visual takes the shape of `ve` (a bar), and the area leaves the char under the cursor out.
    feed(&mut e, ":set selection=exclusive\nvl");
    assert_eq!(ss(&mut e), Some(6));
    feed(&mut e, "d");
    assert_eq!(e.buf.doc.text().to_string(), " def\nxyz\n");
    // `e` is inclusive: the cursor goes one on (`adjust_for_sel`) so that the word is in the area; `;` goes back for its search.
    feed(&mut e, "ve");
    assert_eq!((e.win.line, e.win.col), (0, 4));
    feed(&mut e, "d");
    assert_eq!(e.buf.doc.text().to_string(), "\nxyz\n");
    // `old`: the cursor cannot be on the end of the line.
    feed(&mut e, ":set selection=old\njv$");
    assert_eq!((e.win.line, e.win.col), (1, 2));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_cursor_shape_follows_replace_operator_pending_and_the_command_line_cursor() {
    let mut e = ed("abc\ndef\n");
    let shape = |e: &mut Editor| e.frame(20, 5).cursor_style.map(|s| s.ss);
    // Defaults: `r-cr-o` are an underline (hor20: `Ss` 4), `i-ci-ve` a bar (6), the rest a block (2).
    feed(&mut e, "R");
    assert_eq!(shape(&mut e), Some(4));
    feed(&mut e, "\x1bd");
    assert_eq!(shape(&mut e), Some(4));
    feed(&mut e, "\x1b2y");
    assert_eq!(shape(&mut e), Some(4));
    feed(&mut e, "\x1bgU");
    assert_eq!(shape(&mut e), Some(4));
    feed(&mut e, "\x1bg");
    assert_eq!(shape(&mut e), Some(2));
    // The command line: a block at its end, a bar when the cursor is inside the text, an underline overstriking.
    feed(&mut e, "\x1b:abc");
    assert_eq!(shape(&mut e), Some(2));
    press(&mut e, KeyCode::Left);
    assert_eq!(shape(&mut e), Some(6));
    press(&mut e, KeyCode::Insert);
    assert_eq!(shape(&mut e), Some(4));
}

/// `!{motion}` opens the command line with the range (`op_colon`); the filter it runs is repeated by `.` (checked against `nvim --headless`).
#[cfg_attr(miri, ignore = "runs shell commands")]
#[test]
fn bang_operator_opens_the_command_line_with_the_range_and_dot_repeats_the_filter() {
    let mut e = ed("d\nc\nb\na\nx\n");
    feed(&mut e, ":set shell=/bin/sh\n");
    for (keys, line) in [
        ("!!", ".!"),
        ("!j", ".,.+1!"),
        ("2!!", ".,.+1!"),
        ("!G", ".,$!"),
        ("2!j", ".,.+2!"),
        ("ggVj!", "'<,'>!"),
        ("gg\x16j!", "'<,'>!"),
    ] {
        feed(&mut e, keys);
        assert_eq!(e.mode, Mode::Command(line.into()), "{keys:?}");
        feed(&mut e, "\x1b\x1b");
    }
    feed(&mut e, "gg!jsort\n");
    assert_eq!(
        (e.buf.doc.text().to_string(), e.win.line, e.win.col),
        ("c\nd\nb\na\nx\n".into(), 0, 0)
    );
    feed(&mut e, "3G!!tr a-z A-Z\n");
    assert_eq!(
        (e.buf.doc.text().to_string(), e.win.line),
        ("c\nd\nB\na\nx\n".into(), 2)
    );
    // `.` filters the same number of lines from the cursor line with the same command.
    feed(&mut e, "gg.");
    assert_eq!(
        (e.buf.doc.text().to_string(), e.win.line),
        ("C\nd\nB\na\nx\n".into(), 0)
    );
    feed(&mut e, "ggVj!tr A-Z a-z\n");
    assert_eq!(e.buf.doc.text().to_string(), "c\nd\nB\na\nx\n");
    // `%` in the command is kept as it was typed when the filter is repeated.
    feed(&mut e, "4G!!echo \\%\n");
    assert_eq!(e.buf.doc.text().to_string(), "c\nd\nB\n%\nx\n");
    feed(&mut e, "5G.");
    assert_eq!(e.buf.doc.text().to_string(), "c\nd\nB\n%\n%\n");
}

/// `:!cmd` runs the command on a pipe and shows the command and what it wrote; `!` is the last command; `:stop`, `:suspend` and `Ctrl-Z`
/// (Normal and Visual mode) ask the terminal side to stop the process.
#[cfg_attr(miri, ignore = "runs a shell")]
#[test]
fn bang_runs_a_command_and_stop_asks_the_host_to_suspend() {
    let mut e = ed("a\n");
    feed(&mut e, ":!echo hi; echo err >&2\n");
    assert_eq!(e.msg(), ":!echo hi; echo err >&2\nhi\nerr");
    feed(&mut e, ":echo v:shell_error\n");
    // (Typed at the hit-enter prompt of the message before: that one stays above, `wait_return` with `:`.)
    assert_eq!(e.msg(), ":!echo hi; echo err >&2\nhi\nerr\n0");
    // (Enter answers the prompt: the next line starts on a cleared row.)
    feed(&mut e, "\n");
    feed(&mut e, ":!sh -c 'exit 3'\n");
    assert_eq!(e.msg(), ":!sh -c 'exit 3'\n\nshell returned 3");
    feed(&mut e, ":echo v:shell_error\n");
    // (Typed at the hit-enter prompt of the message before: that one stays above, `wait_return` with `:`.)
    assert_eq!(e.msg(), ":!sh -c 'exit 3'\n\nshell returned 3\n3");
    // `:silent` hides neither the output nor the status of the shell (`os_call_shell`, checked against `nvim --headless` with `:redir`),
    // `:silent!` hides the status: a redirection sees it. (Headless: the typed lines give the redirection no line break.)
    e.headless = true;
    feed(
        &mut e,
        ":redir => g:o\n:silent !sh -c 'exit 3'\n:redir END\n:echo g:o\n",
    );
    // (`do_shell` puts `\r` before the line break: the redirection has it.)
    assert_eq!(e.msg(), "\n:!sh -c 'exit 3'\r\n\nshell returned 3");
    feed(
        &mut e,
        ":redir => g:o\n:silent! !sh -c 'exit 3'\n:redir END\n:echo g:o\n",
    );
    assert_eq!(e.msg(), "\n:!sh -c 'exit 3'\r");
    // `!` is the previous command (`\\!` a plain `!`), also for `:!!`.
    feed(&mut e, ":!echo x\n:!!\n");
    assert_eq!(e.msg(), ":!echo x\nx");
    feed(&mut e, ":!echo a\\!b\n");
    assert_eq!(e.msg(), ":!echo a!b\na!b");
    // `:!` does not touch the text; a range is a filter.
    assert_eq!(e.buf.doc.text().to_string(), "a\n");
    feed(&mut e, ":1!cat\n");
    assert_eq!(e.buf.doc.text().to_string(), "a\n");
    feed(&mut e, ":1!tr a b\n");
    assert_eq!(e.buf.doc.text().to_string(), "b\n");
    feed(&mut e, "u");
    // Suspend.
    assert_eq!(e.take_host_request(), None);
    for cmd in [":stop\n", ":st\n", ":sus\n", ":suspend!\n", "\x1a", "v\x1a"] {
        feed(&mut e, cmd);
        assert_eq!(e.take_host_request(), Some(HostRequest::Suspend), "{cmd:?}");
        assert!(matches!(e.mode, Mode::Normal), "{cmd:?}");
    }
    // Insert and Replace mode type it as a character (checked against `nvim --headless`); no suspend.
    feed(&mut e, "i\x1a\x1b");
    assert_eq!(
        (e.take_host_request(), e.buf.doc.text().to_string()),
        (None, "\x1aa\n".to_string())
    );
    feed(&mut e, "lR\x1a\x1b");
    assert_eq!(
        (e.take_host_request(), e.buf.doc.text().to_string()),
        (None, "\x1a\x1a\n".to_string())
    );
    feed(&mut e, "\x1b:\x1a");
    assert_eq!(e.take_host_request(), None);
    // `:stopinsert` and `:startinsert` are still themselves.
    feed(&mut e, "\x1b:stopinsert\n");
    assert_eq!(e.take_host_request(), None);
    // A terminal window that gets and loses the focus changes nothing (no autocommands are defined).
    e.focus(true);
    e.focus(false);
    assert_eq!(e.take_host_request(), None);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn visual_put_with_an_empty_register_deletes_and_keeps_the_deleted_text() {
    // Recorded from `nvim --headless --clean`: the register was never set (E353), or set to an empty string.
    let src = "hello world\nzz";
    for (keys, out, r) in [
        ("vlp", "llo world\nzz", ("he", false)),
        ("viwp", " world\nzz", ("hello", false)),
        ("Vp", "zz", ("hello world\n", true)),
        (":let @\"=''\rvlp", "llo world\nzz", ("he", false)),
        (":let @\"=''\rVp", "\nzz", ("hello world\n", true)),
    ] {
        let e = run(src, keys);
        assert_eq!(
            (text(&e).as_str(), reg(&e)),
            (out, (r.0.to_string(), r.1)),
            "{keys}"
        );
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn errorbells_makes_an_error_message_beep() {
    let mut e = ed("abc\n");
    feed(&mut e, ":set belloff=\n:nosuch\n");
    assert_eq!(e.frame(20, 5).bell, None);
    feed(&mut e, ":set eb\n:nosuch\n");
    assert_eq!(e.frame(20, 5).bell, Some(false));
    // 'belloff' `error` keeps it quiet, and so does `:silent!`.
    feed(&mut e, ":set bo=error\n:nosuch\n");
    assert_eq!(e.frame(20, 5).bell, None);
    feed(&mut e, ":set bo=\n:silent! nosuch\n");
    assert_eq!(e.frame(20, 5).bell, None);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_failed_command_gives_a_bell_unless_belloff_says_not() {
    let mut e = ed("abc\n");
    // 'belloff' is `all` by default.
    feed(&mut e, "0h");
    assert_eq!(e.frame(20, 5).bell, None);
    feed(&mut e, ":set belloff=\n0h");
    assert_eq!(e.frame(20, 5).bell, Some(false));
    assert_eq!(e.frame(20, 5).bell, None);
    // The values of the option; `visualbell` flashes the screen; at most three beeps in half a second.
    feed(&mut e, ":set bo=error\n0h");
    assert_eq!(e.frame(20, 5).bell, None);
    feed(&mut e, ":set bo=showmatch,operator vb\n0h");
    assert_eq!(e.frame(20, 5).bell, Some(true));
    feed(&mut e, ":set bo=nonsense\n");
    assert!(e.msgs.text().contains("E474"), "{}", e.msgs.text());
    feed(&mut e, ":set bo=\n0h0h0h0h");
    assert_eq!(e.frame(20, 5).bell, Some(true));
    // `showmatch` beeps when there is no match.
    e.beeps = (None, 0);
    feed(&mut e, ":set sm bo=error\ncc)\x1b");
    assert_eq!(e.frame(20, 5).bell, Some(true));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_char_under_the_cursor_is_highlighted_in_visual_mode() {
    let styled = |e: &mut Editor| -> String {
        let f = e.frame(20, 5);
        f.rows[0]
            .iter()
            .map(|s| format!("{}{:?}", s.text.trim_end(), s.style))
            .collect::<Vec<_>>()
            .join("|")
    };
    let mut e = ed("abcdef\n");
    feed(&mut e, ":set nonu nornu\nvll");
    // `abc` is selected, `c` is the cursor: 0.13 (9.2.1114) highlights it whatever the shape of the cursor (no `noinvcur`).
    assert!(
        styled(&mut e).starts_with("abcReverse|defPlain"),
        "{}",
        styled(&mut e)
    );
    feed(&mut e, "\x1b:set gcr=a:ver25\nvll");
    assert!(
        styled(&mut e).starts_with("abPlain|cdeReverse"),
        "{}",
        styled(&mut e)
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn showcmd_shows_the_size_of_the_visual_area() {
    let mut e = ed("abcdef\nxéz\nlast\n");
    feed(&mut e, ":set nonu nornu\nvll");
    assert_eq!(e.showcmd_text(), "3");
    feed(&mut e, "\x1bj0v");
    assert_eq!(e.showcmd_text(), "1");
    // Chars and bytes when they differ; lines for a linewise area or one over lines; a block says lines x columns.
    feed(&mut e, "l");
    assert_eq!(e.showcmd_text(), "2-3");
    feed(&mut e, "j");
    assert_eq!(e.showcmd_text(), "2");
    feed(&mut e, "\x1bgg\x16jl");
    assert_eq!(e.showcmd_text(), "2x2");
    feed(&mut e, "\x1bVj");
    assert_eq!(e.showcmd_text(), "2");
    // With 'selection' exclusive the cursor char is not in the area; with a command pending the keys are shown.
    feed(&mut e, "\x1b:set selection=exclusive\ngg0vll");
    assert_eq!(e.showcmd_text(), "2");
    feed(&mut e, "2");
    assert_eq!(e.showcmd_text(), "2");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn clicks_and_drags_select_as_neovim_does() {
    replay_mouse_cases(include_str!("mouse.cases"));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn mouse_mappings_do_what_neovim_does() {
    // `mousemap.cases` (`tools/mouse_oracle.py ... map`): mapped mouse keys, click counts and 'mousetime'; the mappings log into `@/`.
    replay_mouse_cases(include_str!("mousemap.cases"));
}

/// Replays cases of `tools/mouse_oracle.py`: events 200 ms apart as the oracle sends them, `w:N` waits N ms more.
fn replay_mouse_cases(cases: &str) {
    use crate::keys::{KeyModifiers, MouseButton, MouseEvent, MouseEventKind};
    use std::time::{Duration, Instant};
    // `mouse.cases`: what Neovim 0.13.0 has in a pty (`mode()`, `getpos('v')`, `getpos('.')`, the lines, `@/`) after the events, for each
    // 'selection' and 'mousemodel'; the unnamed register holds `xyz`.
    let text = [
        "foo(bar, baz) + qux[1]",
        "  if (a && b) {",
        "  x = y->z + 12;",
        "end",
        "日本語 text ünï ok",
        "",
    ];
    let (mut bad, mut n) = (Vec::new(), 0);
    for line in cases.lines() {
        let f: Vec<&str> = line.split('\t').collect();
        let mut e = ed(&text.join("\n"));
        // (The clipboard provider of the oracle holds nothing until something is copied.)
        e.set_clipboard_reader(|| Some(String::new()));
        // (A ninth field `rl` is a 'rightleft' window: the columns are counted from the right edge.)
        let rl = if f.get(8) == Some(&"rl") {
            " rightleft"
        } else {
            ""
        };
        feed(
            &mut e,
            &format!(
                ":set nonu nornu laststatus=0 mouse=a selection={} mousemodel={}{rl}\n:let @\"='xyz'\n",
                f[0], f[1]
            ),
        );
        e.frame(80, 24);
        let mut now = Instant::now();
        for ev in f[2].split(',') {
            if let Some(ms) = ev.strip_prefix("w:") {
                now += Duration::from_millis(ms.parse().expect("a wait"));
                continue;
            }
            now += Duration::from_millis(200);
            if let Some(keys) = ev.strip_prefix("k:") {
                feed(&mut e, &keys.replace('\r', "\n"));
                e.frame(80, 24);
                continue;
            }
            let (head, rest) = ev.split_once(':').expect("an event");
            let p: Vec<usize> = rest
                .split(':')
                .map(|x| x.parse().expect("a number"))
                .collect();
            let button = match &head[1..] {
                "m" => MouseButton::Middle,
                "r" => MouseButton::Right,
                _ => MouseButton::Left,
            };
            let kind = match &head[..1] {
                "p" if &head[1..] == "w" => MouseEventKind::ScrollDown,
                "p" if &head[1..] == "u" => MouseEventKind::ScrollUp,
                "p" => MouseEventKind::Down(button),
                "d" => MouseEventKind::Drag(button),
                "n" => MouseEventKind::Moved,
                _ => MouseEventKind::Up(button),
            };
            let mut modifiers = KeyModifiers::NONE;
            for (bit, m) in [
                (4, KeyModifiers::SHIFT),
                (8, KeyModifiers::ALT),
                (16, KeyModifiers::CONTROL),
            ] {
                if p[2] & bit != 0 {
                    modifiers |= m;
                }
            }
            e.mouse(
                MouseEvent {
                    kind,
                    column: p[1] as u16,
                    row: p[0] as u16,
                    modifiers,
                },
                now,
            );
            e.frame(80, 24);
        }
        // A menu that is still open does not take the key that shows the state: Esc closes it.
        if e.popup.is_some() {
            feed(&mut e, "\x1b");
            e.frame(80, 24);
        }
        let mode = match e.mode {
            Mode::Visual(VKind::Char) => "v",
            Mode::Visual(VKind::Line) => "V",
            Mode::Visual(VKind::Block) => "\x16",
            Mode::Insert => "i",
            _ => "n",
        };
        let bytes = |p: (usize, usize)| format!("{},{}", p.0 + 1, e.line_byte(p.0, p.1) + 1);
        let cur = (e.win.line, e.win.col);
        let anchor = if matches!(mode, "n" | "i") {
            cur
        } else {
            e.anchor
        };
        let lines = (0..e.line_count())
            .map(|l| e.buf.doc.text().line(l).to_string())
            .collect::<Vec<_>>()
            .join("|");
        // (The pattern of `*` as the user reads it: `\<word\>` in Neovim, `\bword\b` here, and its escapes.)
        let plain = |s: &str| {
            s.replace("\\<", "")
                .replace("\\>", "")
                .replace("\\b", "")
                .replace('\\', "")
        };
        let pat = plain(
            &e.last_search
                .as_ref()
                .map_or(String::new(), |s| s.pat.clone()),
        );
        n += 1;
        let want = (
            f[3],
            f[4].to_string(),
            f[5].to_string(),
            f[6].to_string(),
            plain(f.get(7).copied().unwrap_or("")),
        );
        if (mode, bytes(anchor), bytes(cur), lines.clone(), pat.clone()) != want {
            bad.push(format!(
                "{} {} {}: neovim {} {} {} {} {}, rim {mode:?} {} {} {lines} {pat}",
                f[0],
                f[1],
                f[2],
                f[3].escape_default(),
                f[4],
                f[5],
                f[6],
                f.get(7).copied().unwrap_or(""),
                bytes(anchor),
                bytes(cur)
            ));
        }
    }
    assert!(
        bad.is_empty(),
        "{} of {n} differ:\n{}",
        bad.len(),
        bad.iter().take(25).cloned().collect::<Vec<_>>().join("\n")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn getmousepos_and_the_screen_positions_are_those_of_neovim() {
    use crate::keys::{KeyModifiers, MouseButton, MouseEvent, MouseEventKind};
    use std::time::Instant;
    // `mousepos.cases` (`tools/mousepos_oracle.py`): what Neovim 0.13.0 gives in a pty after a click or a drag, for each setup.
    let text = [
        "short",
        "a\tb\tc",
        "日本語 wide",
        &"x".repeat(100),
        "fold1",
        "fold2",
        "fold3",
        "end",
    ];
    let spos = "[[1, 1], [2, 3], [3, 4], [4, 85], [5, 1], [6, 2], [8, 1], [9, 1]]";
    let (mut bad, mut n) = (Vec::new(), 0);
    for line in include_str!("mousepos.cases").lines() {
        let f: Vec<&str> = line.split('\t').collect();
        let mut e = ed(&text.join("\n"));
        // The defaults of Neovim, as the golden corpora start (`ed` has the old look of `Options::start`).
        let defaults = crate::editor::options::Options::default();
        let win = crate::editor::options::WinOpts::load(&defaults, None, None);
        (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
            (defaults.clone(), defaults, win.clone(), win);
        // Neovim knows the size of its screen when the setup runs.
        e.frame(80, 24);
        feed(&mut e, &format!(":set mouse=a\n:{}\n", f[0]));
        e.frame(80, 24);
        let cell = |s: &str| -> (i32, i32) {
            let (r, c) = s.split_once(':').expect("a cell");
            (r.parse().expect("a row"), c.parse().expect("a column"))
        };
        // `row:col` a click (`-1:-1` none), `row:col>row:col` a drag.
        let events = match f[1].split_once('>') {
            Some((a, b)) => {
                let (a, b) = (cell(a), cell(b));
                vec![
                    (MouseEventKind::Down(MouseButton::Left), a),
                    (MouseEventKind::Drag(MouseButton::Left), b),
                    (MouseEventKind::Up(MouseButton::Left), b),
                ]
            }
            None => {
                let a = cell(f[1]);
                if a.0 < 0 {
                    vec![]
                } else {
                    vec![
                        (MouseEventKind::Down(MouseButton::Left), a),
                        (MouseEventKind::Up(MouseButton::Left), a),
                    ]
                }
            }
        };
        for (kind, (row, column)) in events {
            e.mouse(
                MouseEvent {
                    kind,
                    column: column as u16,
                    row: row as u16,
                    modifiers: KeyModifiers::NONE,
                },
                Instant::now(),
            );
            e.frame(80, 24);
        }
        // The recording sorts the keys of its Dictionaries (`tools/mousepos_oracle.py`): `g:SJ` writes rim's sorted too.
        script(
            &mut e,
            &[
                "let g:SJ = {v -> type(v) == v:t_dict ? '{' .. join(map(sort(keys(v)), {_, k -> json_encode(k) .. ': ' .. g:SJ(v[k])}), ', ') .. '}' : type(v) == v:t_list ? '[' .. join(map(copy(v), {_, x -> g:SJ(x)}), ', ') .. ']' : json_encode(v)}",
            ],
        );
        let got = e.eval(&format!("g:SJ([getmousepos(), screenrow(), screencol(), map({spos}, {{_, p -> screenpos(win_getid(), p[0], p[1])}}), winrestcmd(), &ch])"));
        let got = got.map(|v| v.echo()).unwrap_or_else(|m| m);
        n += 1;
        if got != f[2] {
            bad.push(format!(
                "{} {}:\n  neovim {}\n  rim    {got}",
                f[0], f[1], f[2]
            ));
        }
    }
    assert!(
        bad.is_empty(),
        "{} of {n} differ:\n{}",
        bad.len(),
        bad.iter().take(20).cloned().collect::<Vec<_>>().join("\n")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_other_beeps_have_their_flags() {
    let mut e = ed("ab\n");
    e.beeps = (None, 0);
    feed(&mut e, ":set belloff=\n");
    let bell = |e: &mut Editor| e.frame(20, 5).bell;
    // (At most three beeps in half a second: the count starts again before each command.)
    // Esc with nothing to cancel (`esc`), in Insert mode a Backspace at the start of the buffer (`backspace`), a cursor key that cannot
    // move (`cursor`), a register that is not there (`register`).
    e.beeps = (None, 0);
    feed(&mut e, "\x1b");
    assert_eq!(bell(&mut e), Some(false));
    e.beeps = (None, 0);
    feed(&mut e, ":set bo=esc\n\x1b");
    assert_eq!(bell(&mut e), None);
    e.beeps = (None, 0);
    feed(&mut e, ":set bo=\ni\x7f");
    assert_eq!(bell(&mut e), Some(false));
    e.beeps = (None, 0);
    feed(&mut e, "\x1b:set bo=backspace\ni\x7f");
    assert_eq!(bell(&mut e), None);
    e.beeps = (None, 0);
    feed(&mut e, "\x1b:set bo=\ni");
    e.beeps = (None, 0);
    press(&mut e, KeyCode::Left);
    assert_eq!(bell(&mut e), Some(false));
    e.beeps = (None, 0);
    press(&mut e, KeyCode::Up);
    assert_eq!(bell(&mut e), Some(false));
    e.beeps = (None, 0);
    feed(&mut e, "\x1b:set bo=cursor\ni");
    e.beeps = (None, 0);
    press(&mut e, KeyCode::Left);
    assert_eq!(bell(&mut e), None);
    e.beeps = (None, 0);
    feed(&mut e, "\x1b:set bo=\ni\x12!");
    assert_eq!(bell(&mut e), Some(false));
    e.beeps = (None, 0);
    feed(&mut e, "\x1b:set bo=register\ni\x12!");
    assert_eq!(bell(&mut e), None);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn an_operator_on_an_empty_region_is_an_error_with_e_in_cpoptions() {
    let mut e = ed("abc\n\n");
    feed(&mut e, ":set belloff= cpo+=E\n");
    // `dl` on the empty line and `y0` at the start of a line: empty regions.
    feed(&mut e, "jdl");
    assert_eq!(e.frame(20, 5).bell, Some(false));
    assert_eq!(e.buf.doc.text().to_string(), "abc\n\n");
    e.beeps = (None, 0);
    feed(&mut e, "ggy0");
    assert_eq!(e.frame(20, 5).bell, Some(false));
    assert_eq!(e.reg('"').map(|r| r.text), None);
    // The flag off: nothing is wrong with it.
    e.beeps = (None, 0);
    feed(&mut e, ":set cpo-=E\ny0");
    assert_eq!(e.frame(20, 5).bell, None);
    feed(&mut e, ":set bo=operator cpo+=E\ny0");
    assert_eq!(e.frame(20, 5).bell, None);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn backspace_goes_where_the_option_allows() {
    let run = |bs: &str, keys: &str| {
        let mut e = ed("abc\ndef\n");
        feed(&mut e, &format!(":set belloff= backspace={bs}\n{keys}\x1b"));
        e.buf.doc.text().to_string()
    };
    // `start`: over what was there before the Insert started.
    assert_eq!(run("indent,eol,start", "Ax\x7f\x7f"), "ab\ndef\n");
    assert_eq!(run("indent,eol", "Ax\x7f\x7f"), "abc\ndef\n");
    // `eol`: over a line break.
    assert_eq!(run("indent,eol,start", "jI\x7f"), "abcdef\n");
    assert_eq!(run("indent,start", "jI\x7f"), "abc\ndef\n");
    assert_eq!(run("", "Ax\x7f"), "abc\ndef\n");
    feed_check_error();
}

fn feed_check_error() {
    let mut e = ed("a\n");
    feed(&mut e, ":set bs=nonsense\n");
    assert!(e.msgs.text().contains("E474"), "{}", e.msgs.text());
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ctrl_e_and_ctrl_y_copy_the_char_of_the_next_and_the_previous_line() {
    let mut e = ed("abc\nx\nlonger\n");
    feed(&mut e, ":set belloff= nonu nornu\nj$a\x05\x05\x19\x19\x1b");
    // After the `x`: the cell 1 of the line below is `o`, then cell 2 `n`; the line above has nothing at cell 3: a beep.
    assert_eq!(e.buf.doc.text().line(1), "xon".to_string());
    let mut e = ed("abc\n");
    feed(&mut e, ":set belloff=\nA\x05");
    assert_eq!(e.frame(20, 5).bell, Some(false));
    assert_eq!(e.buf.doc.text().line(0), "abc".to_string());
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn shift_arrows_move_a_word_in_insert_mode_and_beep_at_the_ends() {
    use crate::keys::{KeyEvent, KeyModifiers};
    let mut e = ed("foo bar baz\nqux\n");
    feed(&mut e, ":set belloff=\n0i");
    let shift = |e: &mut Editor, code| {
        e.key(KeyEvent::new(code, KeyModifiers::SHIFT));
    };
    shift(&mut e, KeyCode::Right);
    shift(&mut e, KeyCode::Right);
    feed(&mut e, "X");
    shift(&mut e, KeyCode::Left);
    feed(&mut e, "Y\x1b");
    assert_eq!(e.buf.doc.text().line(0), "foo bar YXbaz".to_string());
    // At the start of the buffer there is no word to go back over.
    feed(&mut e, "gg0i");
    e.beeps = (None, 0);
    shift(&mut e, KeyCode::Left);
    assert_eq!(e.frame(20, 5).bell, Some(false));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn g_less_shows_the_last_long_message_or_beeps_and_the_shell_bell_beeps() {
    let mut e = ed("a\n");
    feed(&mut e, ":set belloff=\ng<");
    assert_eq!(e.frame(20, 24).bell, Some(false));
    e.beeps = (None, 0);
    feed(&mut e, ":echo \"x\\ny\"\n");
    e.frame(20, 24);
    feed(&mut e, "\x1b");
    e.frame(20, 24);
    e.beeps = (None, 0);
    for c in ['g', '<'] {
        e.key(KeyCode::Char(c).into());
    }
    assert!(
        e.msg().contains('y'),
        "{:?} {:?} {}",
        e.msg(),
        e.msgs.last_rows,
        e.msgs.hit_enter
    );
    assert_eq!(e.frame(20, 24).bell, None);
    e.frame(20, 24);
    e.beeps = (None, 0);
    feed(&mut e, "\x1b:!printf '\\007'\n");
    assert_eq!(e.frame(20, 24).bell, Some(false));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn wildmode_longest_beeps_when_it_cannot_go_on() {
    let mut e = ed("a\n");
    feed(&mut e, ":set belloff= wildmode=longest\n:set numb\t");
    e.frame(20, 24);
    e.beeps = (None, 0);
    feed(&mut e, "\t");
    assert_eq!(e.frame(20, 24).bell, Some(false));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ctrl_d_lists_tags_with_their_kind_and_file() {
    let dir = temp_dir("taglist");
    fs::write(
        dir.join("tags"),
        "foo\ta.c\t1;\"\tv\nfoo\tsub/b.c\t2\nfoobar\ta.c\t3;\"\tfunction\n",
    )
    .unwrap();
    let mut e = ed("a");
    feed(
        &mut e,
        &format!(":set tags={}/tags\n:tag fo\x04", dir.display()),
    );
    let rows = screen(&e.frame(40, 8));
    assert_eq!(
        rows[3..7],
        [
            "tagname kind file",
            "foo    v a.c",
            "foo    f sub/b.c",
            "foobar f a.c"
        ]
        .map(String::from)
    );
    // Without `tagfile` in 'wildoptions' the names alone, side by side.
    feed(&mut e, "\x1b:set wop-=tagfile\n:tag fo\x04");
    assert_eq!(screen(&e.frame(40, 8))[6], "foo     foobar");
    feed(&mut e, "\x15ta fooba\t");
    assert_eq!(line(&e).0, "ta foobar");
    fs::remove_dir_all(&dir).unwrap();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn ctrl_click_jumps_to_a_tag_and_ctrl_right_click_pops_one() {
    use crate::keys::{MouseButton, MouseEvent, MouseEventKind};
    let mut e = ed("foo bar\n");
    feed(&mut e, ":set mouse=a\n");
    e.frame(20, 5);
    let click = |e: &mut Editor, b, x| {
        e.mouse(
            MouseEvent {
                kind: MouseEventKind::Down(b),
                column: x,
                row: 0,
                modifiers: KeyModifiers::CONTROL,
            },
            std::time::Instant::now(),
        )
    };
    click(&mut e, MouseButton::Left, 5);
    assert_eq!(
        (e.win.col, e.msg()),
        (3, "E433: No tags file\nE426: Tag not found: bar")
    );
    // The tag not found is on the stack, its entry the current one.
    click(&mut e, MouseButton::Right, 0);
    assert_eq!(e.msg(), "E555: At bottom of tag stack");
    // Another button with Ctrl does nothing.
    e.msgs.clear();
    click(&mut e, MouseButton::Middle, 0);
    assert_eq!(e.msg(), "");
    // No identifier under the cursor.
    let mut e = ed("   \n");
    feed(&mut e, ":set mouse=a\n");
    e.frame(20, 5);
    click(&mut e, MouseButton::Left, 1);
    assert_eq!(e.msg(), "E349: No identifier under cursor");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_right_click_opens_the_popup_menu_and_its_items_run() {
    use crate::keys::{MouseButton, MouseEvent, MouseEventKind};
    let ev = |kind, x: u16, y: u16| MouseEvent {
        kind,
        column: x,
        row: y,
        modifiers: KeyModifiers::NONE,
    };
    let now = std::time::Instant::now();
    let mut e = ed("one two\nthree\nfour\n");
    feed(&mut e, ":set mouse=a nonumber\n");
    e.frame(40, 12);
    e.mouse(ev(MouseEventKind::Down(MouseButton::Right), 4, 0), now);
    e.mouse(ev(MouseEventKind::Up(MouseButton::Right), 4, 0), now);
    // The menu of Normal mode: what the defaults of Neovim have for it that is not disabled, below the pointer.
    let p = e.popup.clone().expect("a menu");
    assert_eq!(
        p.items,
        [
            "Inspect",
            "",
            "Paste",
            "Select All",
            "",
            "How-to disable mouse"
        ]
    );
    // (The cursor went under the pointer, past the three columns of the gutter.)
    assert_eq!((p.row, p.col, e.win.col), (1, 4, 1));
    let f = e.frame(40, 12);
    let text = |y: usize| {
        f.rows[y]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
    };
    assert!(
        text(1).contains("Inspect") && text(3).contains("Paste") && text(4).contains("Select All"),
        "{}",
        text(3)
    );
    // The pointer over a row selects it, a separator keeps the selection, outside the menu there is none.
    e.mouse(ev(MouseEventKind::Moved, 5, 4), now);
    assert_eq!(e.popup.as_ref().and_then(|p| p.sel), Some(3));
    e.mouse(ev(MouseEventKind::Moved, 5, 5), now);
    assert_eq!(e.popup.as_ref().and_then(|p| p.sel), Some(3));
    e.mouse(ev(MouseEventKind::Moved, 30, 9), now);
    assert_eq!(e.popup.as_ref().and_then(|p| p.sel), None);
    // The keys: `j` and `k` skip the separators, Esc closes.
    feed(&mut e, "jjj");
    assert_eq!(e.popup.as_ref().and_then(|p| p.sel), Some(3));
    feed(&mut e, "kk");
    assert_eq!(e.popup.as_ref().and_then(|p| p.sel), Some(0));
    feed(&mut e, "\x1b");
    assert!(e.popup.is_none());
    // A click on `Select All` runs it: the whole text in Visual mode.
    e.mouse(ev(MouseEventKind::Down(MouseButton::Right), 4, 0), now);
    e.mouse(ev(MouseEventKind::Down(MouseButton::Left), 5, 4), now);
    assert!(e.popup.is_none());
    assert!(matches!(e.mode, Mode::Visual(VKind::Line)) && (e.anchor.0, e.win.line) == (0, 3));
    // Visual mode has its own menu, and a click outside closes it.
    e.mouse(ev(MouseEventKind::Down(MouseButton::Right), 2, 1), now);
    assert_eq!(e.popup.as_ref().map(|p| p.items.len()), Some(9));
    e.mouse(ev(MouseEventKind::Down(MouseButton::Left), 30, 9), now);
    assert!(e.popup.is_none());
    // `mousemodel=extend` has none.
    feed(&mut e, "\x1b:set mousemodel=extend\n");
    e.mouse(ev(MouseEventKind::Down(MouseButton::Right), 2, 1), now);
    assert!(e.popup.is_none());
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn menus_are_defined_listed_run_and_removed_as_in_neovim() {
    let mut e = ed("abc\ndef\n");
    feed(
        &mut e,
        ":nnoremenu 10.20 Top.&File.&Open<Tab>^O :let g:x = 1<CR>\n:amenu Top.Go :let g:y = 2<CR>\n",
    );
    feed(&mut e, ":menu Top\n");
    assert_eq!(
        e.msg(),
        "--- Menus ---\n10 Top\n  20 &File\n    500 &Open^I^O\n        n*   :let g:x = 1<CR>\n  500 Go\n      n    :let g:y = 2<CR>\n      v    <C-C>:let g:y = 2<CR><C-\\><C-G>\n      s    <C-C>:let g:y = 2<CR><C-\\><C-G>\n      o    <C-C>:let g:y = 2<CR><C-\\><C-G>"
    );
    // `:emenu` runs what the item does in the mode.
    feed(&mut e, ":emenu Top.File.Open\n:emenu v Top.Go\n");
    assert_eq!(e.msg(), "");
    feed(&mut e, ":echo g:x g:y\n");
    assert_eq!(e.msg(), "1 2");
    feed(&mut e, ":emenu Top\n");
    assert_eq!(e.msg(), "E333: Menu path must lead to a menu item");
    feed(&mut e, ":emenu Nope\n");
    assert_eq!(e.msg(), "E334: Menu not found: Nope");
    feed(&mut e, ":emenu v Top.File.Open\n");
    assert_eq!(e.msg(), "E335: Menu not defined for Visual mode");
    // Disabled items are listed with a `-`, removed ones are gone.
    feed(&mut e, ":menu disable Top.Go\n:nmenu Top.Go\n");
    assert_eq!(e.msg(), "--- Menus ---\n500 Go\n    n  - :let g:y = 2<CR>");
    feed(&mut e, ":aunmenu Top\n:menu Top\n");
    assert_eq!(e.msg(), "E329: No menu \"Top\"");
    // The menu of the right button starts with Neovim's items, and `menu_info()` tells about them.
    feed(
        &mut e,
        ":echo menu_info('PopUp.Select All', 'v').rhs menu_info('PopUp.Paste', 'i').rhs\n",
    );
    assert_eq!(e.msg(), "gg0oG$ <C-\\><C-O>\"+gP");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn menu_names_complete_and_ctrl_backslash_leaves_the_modes() {
    let mut e = ed("abc\n");
    feed(
        &mut e,
        ":nmenu Foo.&Bar.One :echo 1<CR>\n:nmenu Foo.&Bar.Two :echo 2<CR>\n:nmenu Foo.Baz :echo 3<CR>\n",
    );
    let (at, items) = e
        .menu_complete("nmenu", false, "Foo.", false, false)
        .expect("names");
    assert_eq!(
        (at, items),
        (4, vec!["Bar.".to_string(), "Baz".to_string()])
    );
    assert_eq!(
        e.menu_complete("emenu", false, "Foo.Bar.T", false, false)
            .map(|c| c.1),
        Some(vec!["Two".to_string()])
    );
    assert_eq!(
        e.menu_complete("nmenu", false, "Foo.Baz.x", false, false),
        Some((8, Vec::new()))
    );
    assert_eq!(
        e.menu_complete("nmenu", false, "Nope.x", false, false),
        None
    );
    // `CTRL-\ CTRL-O` in Insert mode is a command and back; `CTRL-\ CTRL-N` is Esc.
    feed(&mut e, "A");
    e.key(KeyEvent::new(KeyCode::Char('\\'), KeyModifiers::CONTROL));
    e.key(KeyEvent::new(KeyCode::Char('o'), KeyModifiers::CONTROL));
    assert_eq!(e.mode, Mode::Normal);
    feed(&mut e, "0");
    assert_eq!(e.mode, Mode::Insert);
    e.key(KeyEvent::new(KeyCode::Char('\\'), KeyModifiers::CONTROL));
    e.key(KeyEvent::new(KeyCode::Char('n'), KeyModifiers::CONTROL));
    assert_eq!(e.mode, Mode::Normal);
    // Visual mode ends with it too.
    feed(&mut e, "v");
    e.key(KeyEvent::new(KeyCode::Char('\\'), KeyModifiers::CONTROL));
    e.key(KeyEvent::new(KeyCode::Char('g'), KeyModifiers::CONTROL));
    assert_eq!(e.mode, Mode::Normal);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn rows_of_a_long_line_counted_on_its_head_are_those_of_the_whole_line() {
    // `height_to` of a line of 256 KB or more looks at the head that holds `cap` rows; the answer is the one the layout of the whole line gives.
    let parts = [
        "a",
        "bb",
        " ",
        "\t",
        "日",
        "e\u{301}",
        "😀",
        "\u{200d}",
        "\u{301}",
        "xxxxxxxx",
        "\u{7}",
        "👨\u{200d}👩\u{200d}👧",
    ];
    // A fixed-seed LCG: the text is the same at every run.
    let mut state = 7u64;
    let mut below = |n: usize| {
        state = state
            .wrapping_mul(6364136223846793005)
            .wrapping_add(1442695040888963407);
        ((state >> 33) as usize) % n
    };
    for round in 0..40 {
        let _ = round;
        let mut lines = Vec::new();
        for l in 0..3 {
            let mut line = String::new();
            // Some lines are all one part (combining marks only: the head never has the rows asked, so it grows to the line).
            let only = (round + l) % 5 == 0;
            let pick = below(parts.len());
            while line.len() < 262_144 + below(150_000) {
                line.push_str(parts[if only { pick } else { below(parts.len()) }]);
            }
            lines.push(line);
        }
        let src = lines.join("\n") + "\nshort\n";
        for (w, tabs) in [(37, 4), (120, 2)] {
            let mut e = ed(&src);
            feed(&mut e, &format!(":set wrap ts={tabs}\n"));
            e.frame(w, 24);
            for n in 0..4 {
                for cap in [0, 1, 2, 5, 24, 100, 3000, usize::MAX] {
                    // No cached rows for either: the head is laid out by `height_to`, the whole line by `with_rows`.
                    *e.win.layout.borrow_mut() = Default::default();
                    let head = e.height_to(n, cap);
                    *e.win.layout.borrow_mut() = Default::default();
                    let whole = e.with_rows(n, |l, r| r.height_to(l, cap));
                    assert_eq!(
                        head, whole,
                        "round {round} width {w} ts {tabs} line {n} cap {cap}"
                    );
                }
            }
        }
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn rows_of_a_short_ascii_line_are_those_of_its_layout() {
    // `height_to` answers one row for a printable ASCII line shorter than the first row without laying it out; around the edge of the row,
    // with the options that change the rows (the `eol` of 'list', 'showbreak', 'breakindent', 'cpoptions' `n` with a number column), a Tab
    // and a control char, the answer is the layout's.
    // The cursor line of printable ASCII (`ascii_head`) has its rows and cursor cells from its length: those are the layout's too, for lines
    // of many rows.
    let src: String = (0..=90)
        .chain([119, 120, 121, 200])
        .map(|n| format!("{}\n", "x".repeat(n)))
        .collect::<String>()
        + "\tx\n\u{7}x\nab\u{301}\n";
    for set in [
        "",
        "list",
        "list listchars=tab:>-,eol:$",
        "showbreak=>>",
        "breakindent",
        "number cpoptions+=n",
        "nowrap",
        "linebreak",
    ] {
        let mut e = ed(&src);
        feed(&mut e, &format!(":set wrap {set}\n"));
        e.frame(40, 24);
        for n in 1..e.line_count() {
            for cursor in [false, true] {
                // (Off the cursor line, or on it with nothing kept of its start.)
                e.win.line = if cursor { n } else { 0 };
                *e.ascii_head.borrow_mut() = None;
                for cap in [0, 1, 2, 3, 24] {
                    *e.win.layout.borrow_mut() = Default::default();
                    let fast = e.height_to(n, cap);
                    *e.win.layout.borrow_mut() = Default::default();
                    let whole = if e.wrap_w().is_none() {
                        1
                    } else {
                        e.with_rows(n, |l, r| r.height_to(l, cap))
                    };
                    assert_eq!(
                        fast, whole,
                        "set {set:?} line {n} cap {cap} cursor {cursor}"
                    );
                }
                for col in [0, 1, 38, 39, 40, 41, 80, 119, 120, 199, 200, 201] {
                    let fast = e.vcols_at((n, col));
                    // The start read again (`ascii_head` says nothing).
                    *e.ascii_head.borrow_mut() = Some((e.buf.doc.text().clone(), n, 0, 0));
                    assert_eq!(
                        fast,
                        e.vcols_at((n, col)),
                        "set {set:?} line {n} col {col} cursor {cursor}"
                    );
                    *e.ascii_head.borrow_mut() = None;
                }
            }
        }
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_start_of_the_cursor_line_kept_across_edits_is_what_the_line_has() {
    // `ascii_head` follows the edits of typing: what it says is true of the line after each key (its first bytes are ASCII without a CR,
    // and printable), and typing ASCII keeps it whole.
    let keys = [
        "a",
        "b",
        " ",
        "\t",
        "x",
        "\x16\r",
        "y",
        "\x7f",
        "\x7f",
        "\x7f",
        "é",
        "z",
        "\x17",
        "q",
        "\x15",
        "w",
        "\x1bhi",
        "k",
        "\x1b0i",
        "m",
        "\x1b$a",
        "n",
        "\r",
        "o",
        "\x7f",
        "p",
        "\x1bgg0vjy",
        "P",
        "\x1b0P",
        "i",
        "x",
    ];
    for start in ["", "hello world", "tab\there", "e\u{301}x", "a\rb"] {
        let mut e = ed(&format!("{start}\nnext\n"));
        feed(&mut e, "A");
        let _ = e.ascii_head();
        for k in keys {
            feed(&mut e, k);
            let (a, p) = e.ascii_head();
            let line = e.buf.doc.text().line(e.win.line).into_owned();
            let b = line.as_bytes();
            assert!(
                a <= b.len() && b[..a].iter().all(|&x| x.is_ascii() && x != b'\r'),
                "{start:?} after {k:?}: {a} of {line:?}"
            );
            assert!(
                p <= b.len() && b[..p].iter().all(|&x| (b' '..=b'~').contains(&x)),
                "{start:?} after {k:?}: {p} of {line:?}"
            );
        }
    }
    // Typing ASCII in a line of ASCII, in it and at its end: the start kept is the whole line at every key, no key reads it again.
    for start in ["5|i", "A"] {
        let mut e = ed("some text here\n");
        feed(&mut e, start);
        let _ = e.ascii_head();
        for k in "typed text ".chars() {
            feed(&mut e, &k.to_string());
            let kept = e.ascii_head.borrow().clone();
            let len = e.buf.doc.text().line(0).len();
            assert!(
                kept.as_ref()
                    .is_some_and(|(t, l, a, p)| t.ptr_eq(e.buf.doc.text())
                        && *l == 0
                        && *a == len
                        && *p == len),
                "{start:?} after {k:?}"
            );
        }
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_gutter_scrolled_alone_leaves_the_screen_the_frame_says() {
    // Some lines wrap, so rows are not lines.
    let text: String = (0..300)
        .map(|i| {
            format!(
                "line {i} {}\n",
                if i % 9 == 0 {
                    "long words go on and on ".repeat(5)
                } else {
                    String::new()
                }
            )
        })
        .collect();
    for margins in [false, true] {
        for setup in [
            ":set nu rnu\n",
            ":set nonu rnu\n",
            ":set nu rnu cursorline\n",
            ":set nu rnu nowrap\n",
            ":set nu rnu\n:vsplit\n",
            ":set nu rnu\n:split\n",
            ":set nu nornu\n",
            ":set nu rnu signcolumn=yes foldcolumn=2\n",
        ] {
            let mut e = ed(&text);
            e.set_terminal_modes(margins, false);
            feed(&mut e, setup);
            let (mut term, mut shown) = (Term::new(60, 20), Shown::default());
            term.sticky = true;
            shown.set_margins(margins);
            screen::GUTTERS.with(|c| c.set(0));
            let keys = [
                "j", "j", "j", "k", "k", "5j", "3k", "G", "gg", "10j", "k", "\x05", "j", "j",
                "\x19", "k", "ix\x1b", "j", "3dd", "j", "j", "u", "\x17wj", "\x17wj", "\x17pk",
                "zfjj", "zo", "j",
            ];
            for k in keys.iter().cycle().take(keys.len() * 6) {
                feed(&mut e, k);
                let f = e.frame(60, 20);
                let mut out = Vec::new();
                draw(&f, &mut shown, &mut out).unwrap();
                term.write(&String::from_utf8(out).unwrap());
                assert_eq!(
                    term.rows(),
                    frame_rows(&f),
                    "margins {margins}, setup {setup:?} after {k:?}"
                );
            }
            let n = screen::GUTTERS.with(|c| c.get());
            // Only relative numbers move with the cursor, and only a terminal with margins scrolls columns.
            if !margins {
                assert_eq!(n, 0, "setup {setup:?}");
            } else if setup.contains(" rnu") {
                assert!(n > 10, "setup {setup:?}: {n} gutters scrolled");
            }
        }
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn user_commands_complete_names_attributes_and_arguments() {
    let mut e = ed("a");
    e.command("command -nargs=* -complete=option Opt echo <q-args>");
    e.command("command -nargs=* -complete=command Run <args>");
    e.command("command -nargs=* -complete=event Ev echo");
    e.command("command -buffer Loc echo");
    e.command("function CustomC(lead, line, pos)\nreturn \"alpha\\nbeta\\nalso\"\nendfunction");
    e.command(
        "function CustomL(lead, line, pos)\nreturn ['x' .. a:pos, a:lead, a:line]\nendfunction",
    );
    e.command("command -nargs=* -complete=custom,CustomC Cu echo");
    e.command("command -nargs=* -complete=customlist,CustomL Cl echo");
    let cand = |e: &Editor, l: &str| e.candidates(l).map(|c| (c.start, c.items));
    // The names of the commands of the buffer come first, then the global ones.
    assert_eq!(cand(&e, "L"), Some((0, vec!["Loc".into()])));
    assert_eq!(cand(&e, "C"), Some((0, vec!["Cl".into(), "Cu".into()])));
    assert_eq!(cand(&e, "delcommand O"), Some((11, vec!["Opt".into()])));
    // `:command`: the attributes, their values, the name, then a command line.
    assert_eq!(
        cand(&e, "command -ba"),
        Some((9, vec!["bang".into(), "bar".into()]))
    );
    assert_eq!(cand(&e, "command -k"), Some((9, vec!["keepscript".into()])));
    assert_eq!(
        cand(&e, "command -complete=cu"),
        Some((18, vec!["custom".into(), "customlist".into()]))
    );
    assert_eq!(
        cand(&e, "command -nargs="),
        Some((
            15,
            vec![
                "*".into(),
                "+".into(),
                "0".into(),
                "1".into(),
                "?".into(),
                "_".into()
            ]
        ))
    );
    assert_eq!(
        cand(&e, "command -addr=l"),
        Some((14, vec!["lines".into(), "loaded_buffers".into()]))
    );
    assert_eq!(cand(&e, "command -range=%"), None);
    assert_eq!(cand(&e, "command -bang O"), Some((14, vec!["Opt".into()])));
    assert_eq!(
        cand(&e, "command -bang Foo undol"),
        Some((18, vec!["undolist".into()]))
    );
    // A user command's argument, by its `-complete`.
    assert_eq!(
        cand(&e, "Opt shiftw").map(|c| c.1),
        Some(vec!["shiftwidth".into()])
    );
    assert_eq!(cand(&e, "Run undol"), Some((4, vec!["undolist".into()])));
    assert_eq!(cand(&e, "Ev x"), Some((3, vec![])));
    assert_eq!(
        cand(&e, "Ev bufwritep"),
        Some((3, vec!["BufWritePost".into(), "BufWritePre".into()]))
    );
    e.command("command -nargs=1 -complete=history Hi echo");
    assert_eq!(cand(&e, "Hi s"), Some((3, vec!["search".into()])));
    e.command("command -nargs=1 -complete=menu Me echo");
    assert_eq!(cand(&e, "Me Po").map(|c| c.1), Some(vec!["PopUp.".into()]));
    assert_eq!(cand(&e, "Nope x"), None);
    assert_eq!(
        e.ucmd_custom_candidates("Cu al")
            .map(|c| (c.start, c.items)),
        Some((3, vec!["alpha".into(), "also".into()]))
    );
    assert_eq!(
        e.ucmd_custom_candidates("Cl q").map(|c| (c.start, c.items)),
        Some((3, vec!["x4".into(), "q".into(), "Cl q".into()]))
    );
    assert_eq!(e.ucmd_custom_candidates("Opt q").map(|c| c.items), None);
    assert_eq!(e.ucmd_custom_candidates("set q").map(|c| c.items), None);
    // Tab puts the only match of a custom completion on the line.
    feed(&mut e, ":Cu b\t");
    assert_eq!(e.line_buf().as_str(), "Cu beta");
}

/// `OptionSet` runs only once the start is over (`starting`), so the corpora (run by `-c`) never see it: Neovim's output,
/// recorded from a timer after the start, is written here.
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn optionset_autocommands_see_the_old_and_new_values() {
    let mut e = ed("");
    let defaults = super::options::Options::default();
    let win = super::options::WinOpts::load(&defaults, None, None);
    (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
        (defaults.clone(), defaults, win.clone(), win);
    e.scripts.started = true;
    let run = |e: &mut Editor, lines: &[&str]| {
        e.msgs.redir = Some(String::new());
        for l in lines {
            e.command(l);
        }
        e.msgs.redir.take().unwrap()
    };
    let out = run(
        &mut e,
        &[
            "autocmd OptionSet * echo 'os' expand('<amatch>') v:option_old v:option_new v:option_oldlocal v:option_oldglobal v:option_command v:option_type",
            "set ts=4",
            "setlocal sw=3",
            "setglobal sts=5",
            "set nonumber",
            "set ts=99999",
            "set scrolloff=3",
            "setlocal scrolloff=4",
            "let &ts = 6",
            "let &l:sw = 7",
            "let &g:sts = 8",
            "echo v:option_new v:option_type",
        ],
    );
    assert_eq!(
        out,
        "\nos tabstop 8 4 8 8 set global\nos shiftwidth 8 3 8  setlocal local\nos softtabstop 0 5  0 setglobal global\nos number v:false v:false v:false v:false set global\nE474: Invalid argument: ts=99999\nos scrolloff 0 3 0 0 set global\nos scrolloff 3 4 3  setlocal local\nos tabstop 4 6 4 4 set global\nos shiftwidth 3 7 3  setlocal local\nos softtabstop 5 8  5 setglobal global\n "
    );
    // An option set by an `OptionSet` autocommand runs none (`v:option_type` is not empty).
    let out = run(
        &mut e,
        &[
            "autocmd! OptionSet",
            "autocmd OptionSet tabstop echo 'ts' v:option_new | set shiftwidth=9",
            "autocmd OptionSet shiftwidth echo 'sw' v:option_new",
            "set ts=3",
            "echo &sw",
        ],
    );
    assert_eq!(out, "\nts 3\n9");
    // `FileType` comes first.
    let out = run(
        &mut e,
        &[
            "autocmd! OptionSet",
            "autocmd OptionSet * echo 'all' expand('<amatch>')",
            "autocmd FileType * echo 'ft first'",
            "set ft=c",
        ],
    );
    assert_eq!(out, "\nft first\nall filetype");
    // `do_set` sets its arguments one by one, each one followed by its `OptionSet`.
    let out = run(
        &mut e,
        &[
            "autocmd! OptionSet",
            "autocmd! FileType",
            "set ts=8 sw=8 noet",
            "au OptionSet * echo 'os' expand('<amatch>') v:option_new &ts &sw &et",
            "set ts=4 sw=2 et",
            "au! OptionSet",
            "au OptionSet tabstop let &l:sw = &ts * 2 | echo 'ts' &sw",
            "au OptionSet shiftwidth echo 'sw' &sw v:option_new",
            "set ts=3 sw=5",
            "au! OptionSet",
            "au OptionSet * echo 'os' expand('<amatch>') v:option_command v:option_new",
            "setlocal ts=4 sw=2",
            "setglobal ts=6 sw=7",
            "set ts=5 foo sw=1",
            "set ts ts=7 ts?",
            "set ts =6 sw=2",
            "set et! ts& sw&",
        ],
    );
    assert_eq!(
        out,
        "\nos tabstop 4 4 8 0\nos shiftwidth 2 4 2 0\nos expandtab v:true 4 2 1\nts 6\nsw 5 5\nos tabstop setlocal 4\nos shiftwidth setlocal 2\nos tabstop setglobal 6\nos shiftwidth setglobal 7\nos tabstop set 5\nE518: Unknown option: foo \n  tabstop=5\nos tabstop set 7\n  tabstop=7\nos tabstop set 6\nos shiftwidth set 2\nos expandtab set v:false\nos tabstop set 8\nos shiftwidth set 8"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn recording_and_shell_commands_fire_their_autocommands() {
    let mut e = ed("one\ntwo\nthree");
    script(
        &mut e,
        &[
            "let g:log = []",
            "autocmd RecordingEnter * call add(g:log, ['Enter', reg_recording(), reg_recorded()])",
            "autocmd RecordingLeave * call add(g:log, ['Leave', reg_recording(), copy(v:event), getreg('q')])",
            "let @q = 'old'",
        ],
    );
    // `do_record`: `RecordingLeave` sees the keys typed and the register as it was; a kept `v:event` is emptied after.
    assert!(feed(&mut e, "qqjjq"));
    assert_eq!(
        script(&mut e, &["echo g:log @q reg_recorded()"]),
        "[['Enter', 'q', ''], ['Leave', 'q', {'regcontents': 'jj', 'regname': 'q'}, 'old']] jj q"
    );
    // `do_shell`: `ShellCmdPost` after `:!`.
    script(
        &mut e,
        &[
            "let g:n = 0",
            "autocmd ShellCmdPost * let g:n += 1",
            "silent !true",
        ],
    );
    assert_eq!(script(&mut e, &["echo g:n"]), "1");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn autochdir_follows_the_current_buffer_after_startup() {
    // The golden corpora run while starting, when `do_autochdir` does nothing: what Neovim 0.13.0 gives for the same script sourced
    // from a timer after startup.
    let _cwd = super::script::golden::CWD_LOCK.write();
    let old = std::env::current_dir().unwrap();
    let dir = std::env::temp_dir().join(format!("rim-acd-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(dir.join("acd1/sub")).unwrap();
    std::fs::create_dir_all(dir.join("acd2")).unwrap();
    std::env::set_current_dir(&dir).unwrap();
    super::buffers::forget_cwd();
    let mut e = ed("");
    e.scripts.started = true;
    let ev = "autocmd DirChangedPre,DirChanged * call add(g:ev, [expand('<amatch>'), v:event.scope, v:event.changed_window, \
              fnamemodify(get(v:event, 'directory', get(v:event, 'cwd', '')), ':t')])";
    let mut out = Vec::new();
    for lines in [
        &[
            "let g:ev = []",
            ev,
            "set acd",
            "edit acd1/sub/a.txt",
            "echo fnamemodify(getcwd(), ':t') bufname('%') g:ev",
        ][..],
        &["echo execute('verbose pwd') =~ '^\\n\\[autochdir\\]'"],
        &[
            "let g:ev = []",
            "split ../../acd2/b.txt",
            "echo fnamemodify(getcwd(), ':t') bufname('%') g:ev",
        ],
        &["wincmd p", "echo fnamemodify(getcwd(), ':t') bufname('%')"],
        &["enew", "echo fnamemodify(getcwd(), ':t')"],
    ] {
        out.push(script(&mut e, lines));
    }
    let out = out.join("\n");
    std::env::set_current_dir(&old).unwrap();
    super::buffers::forget_cwd();
    let _ = std::fs::remove_dir_all(&dir);
    assert_eq!(
        out,
        "sub a.txt [['auto', 'window', v:false, 'sub'], ['auto', 'window', v:false, 'sub']]\n1\n\
         acd2 b.txt [['auto', 'window', v:false, 'acd2'], ['auto', 'window', v:false, 'acd2']]\nsub a.txt\nsub"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn main_loop_fires_cursor_and_text_events() {
    // What Neovim 0.13.0 gives for the same keys, each sent on its own through `nvim_input()` to an `nvim --embed` that waits.
    let mut e = ed("");
    e.scripts.started = true;
    script(
        &mut e,
        &[
            "call setline(1, ['abc', 'def', 'ghi'])",
            "let g:l = []",
            "au CursorMoved * call add(g:l, 'CM'.line('.').col('.'))",
            "au TextChanged * call add(g:l, 'TC')",
            "au OptionSet modified call add(g:l, 'OS'.v:option_old.v:option_new.v:option_type.v:option_command.&mod)",
        ],
    );
    let mut step = |keys: &str| {
        assert!(feed(&mut e, keys));
        e.main_loop_check(false);
        e.run_scheduled();
    };
    for k in ["j", "x", "u", "\x12", "kx", "u", "ix\x1b", "~"] {
        step(k);
    }
    assert_eq!(
        script(&mut e, &["echo g:l"]),
        "['TC', 'CM21', 'CM21', 'TC', 'CM21', 'TC', 'CM21', 'TC', 'CM11', 'CM11', 'TC', 'CM11', 'TC', 'CM11', 'TC', 'CM12', 'TC']"
    );
    // The turn of `setline()` came before the `OptionSet` autocommand: not queued. `:set modified` is deferred too.
    // Each line typed on its own: the main loop runs the queue between them.
    for c in ["let g:l = []", "set nomodified", "set modified"] {
        script(&mut e, &[c]);
        e.main_loop_check(false);
        e.run_scheduled();
    }
    assert_eq!(
        script(&mut e, &["echo g:l"]),
        "['OSv:truev:falselocalsetlocal0', 'OSv:falsev:truelocalsetlocal1']"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn tab_moved_is_deferred_and_session_write_events_are_for_mksession_only() {
    // What Neovim 0.13.0 gives for the same script, sourced headless (the queue runs at `:sleep`, then when it waits again;
    // `string(v:event)` there is `{'tabnr_old': 3, 'tabnr_new': 1}`).
    let dir = std::env::temp_dir().join(format!("rim-tabmoved-{}", std::process::id()));
    fs::create_dir_all(&dir).unwrap();
    let mut e = ed("");
    e.scripts.started = true;
    script(
        &mut e,
        &[
            "let g:l = []",
            "au TabMoved * call add(g:l, [expand('<amatch>'), expand('<afile>'), v:event.tabnr_old, v:event.tabnr_new, tabpagenr()])",
            "tabnew",
            "tabnew",
            "tabmove 0",
            "call add(g:l, 'after')",
            "sleep 1m",
            "tabmove",
            "call add(g:l, 'x')",
        ],
    );
    assert_eq!(
        script(&mut e, &["echo g:l"]),
        "['after', ['3', '3', 3, 1, 1], 'x']"
    );
    e.run_scheduled();
    assert_eq!(script(&mut e, &["echo g:l[3]"]), "['1', '1', 1, 3, 3]");
    let d = dir.display();
    script(
        &mut e,
        &[
            "au SessionWritePre * call add(g:l, 'pre')",
            "au SessionWritePost * call add(g:l, 'post')",
            "let g:l = []",
            &format!("mksession! {d}/s.vim"),
            &format!("mkview! {d}/v.vim"),
            &format!("mkexrc! {d}/e.vim"),
        ],
    );
    assert_eq!(script(&mut e, &["echo g:l"]), "['pre', 'post']");
    fs::remove_dir_all(&dir).ok();
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn insert_mode_and_cursorhold_events_follow_neovim() {
    // Neovim 0.13.0 with `'updatetime'` 100, a pause after each key (`nvim --listen`).
    let mut e = ed("abc\ndef");
    script(
        &mut e,
        &[
            "let g:l = []",
            "au CursorMovedI * call add(g:l, 'CMI'.line('.').col('.'))",
            "au TextChangedI * call add(g:l, 'TCI')",
            "au CursorHold * call add(g:l, 'CH')",
            "au CursorHoldI * call add(g:l, 'CHI')",
            "set ut=100",
        ],
    );
    let step = |e: &mut Editor, k: KeyEvent, hold: bool| {
        e.key(k);
        e.main_loop_check(false);
        if hold {
            assert_eq!(
                e.cursorhold_wait(std::time::Duration::from_millis(40)),
                Some(std::time::Duration::from_millis(60))
            );
            e.cursorhold();
            assert_eq!(e.cursorhold_wait(std::time::Duration::ZERO), None);
        }
    };
    step(&mut e, KeyCode::Char('i').into(), true);
    step(&mut e, KeyCode::Char('x').into(), true);
    step(&mut e, KeyCode::Right.into(), true);
    step(&mut e, KeyCode::Escape.into(), true);
    // An operator waits for its motion: no `CursorHold`.
    step(&mut e, KeyCode::Char('d').into(), false);
    assert_eq!(e.cursorhold_wait(std::time::Duration::ZERO), None);
    step(&mut e, KeyCode::Escape.into(), true);
    assert_eq!(
        script(&mut e, &["echo g:l"]),
        "['CHI', 'CMI12', 'TCI', 'CHI', 'CMI13', 'CHI', 'CH', 'CH']"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn win_scrolled_and_resized_follow_neovim() {
    // Neovim 0.13.0 in 80x24, a pause after each command (`nvim --listen`).
    let mut e = ed(&(1..=100)
        .map(|n| n.to_string())
        .collect::<Vec<_>>()
        .join("\n"));
    script(
        &mut e,
        &[
            "let g:l = []",
            "set laststatus=2",
            "au WinScrolled * call add(g:l, ['S', expand('<amatch>'), deepcopy(v:event)])",
            "au WinResized * call add(g:l, ['R', expand('<amatch>'), deepcopy(v:event)])",
        ],
    );
    e.frame(80, 24);
    e.may_make_initial_scroll_size_snapshot();
    let mut log = Vec::new();
    for keys in ["\x05", "50G", ":split\n", ":vsplit\n", ":only\n"] {
        script(&mut e, &["let g:l = []"]);
        assert!(feed(&mut e, keys));
        e.main_loop_check(false);
        e.frame(80, 24);
        log.push(script(&mut e, &["echo g:l"]));
        log.push(script(
            &mut e,
            &["echo win_getid() map(getwininfo(), 'v:val.topline')"],
        ));
    }
    let d = |w: i64, h: i64, t: i64| {
        format!(
            "{{'leftcol': 0, 'topfill': 0, 'topline': {t}, 'width': {w}, 'height': {h}, 'skipcol': 0}}"
        )
    };
    assert_eq!(
        log,
        [
            format!(
                "[['S', '1000', {{'all': {1}, '1000': {0}}}]]",
                d(0, 0, 1),
                d(0, 0, 1)
            ),
            "1000 [2]".into(),
            format!(
                "[['S', '1000', {{'all': {1}, '1000': {0}}}]]",
                d(0, 0, 38),
                d(0, 0, 38)
            ),
            "1000 [40]".into(),
            // `win_split_ins`: the new window keeps the cursor where it was in the old one (`set_fraction` after the redraw).
            format!(
                "[['R', '1001', {{'windows': [1001, 1000]}}], ['S', '1001', {{'all': {2}, '1000': {0}, '1001': {1}}}]]",
                d(0, -12, 6),
                d(80, 11, 45),
                d(80, 23, 51)
            ),
            "1001 [45, 46]".into(),
            format!(
                "[['R', '1002', {{'windows': [1002, 1001]}}], ['S', '1002', {{'all': {2}, '1001': {0}, '1002': {1}}}]]",
                d(-41, 0, 0),
                d(40, 11, 45),
                d(81, 11, 45)
            ),
            "1002 [45, 45, 46]".into(),
            format!(
                "[['R', '1002', {{'windows': [1002]}}], ['S', '1002', {{'all': {1}, '1002': {0}}}]]",
                d(40, 11, -5),
                d(40, 11, 5)
            ),
            "1002 [40]".into(),
        ]
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn leaving_fires_its_events_once() {
    // Neovim 0.13.0 in a terminal, `:split` then `:qa!`.
    let mut e = ed("a");
    script(
        &mut e,
        &[
            "let g:l = []",
            "au BufWinLeave * call add(g:l, 'BufWinLeave ' .. expand('<abuf>'))",
            "au BufUnload * call add(g:l, 'BufUnload ' .. expand('<abuf>'))",
            "au VimLeavePre * call add(g:l, 'VimLeavePre ' .. v:exiting .. v:dying)",
            "au VimLeave * call add(g:l, 'VimLeave ' .. v:exiting)",
            "au UILeave * call add(g:l, 'UILeave ' .. string(v:event))",
            // A second autocommand of the event runs too, though the editor is quitting.
            "au VimLeave * call add(g:l, 'again')",
            "split",
        ],
    );
    assert!(!feed(&mut e, ":qa!\n"));
    e.getout();
    e.getout();
    assert_eq!(
        script(&mut e, &["echo g:l"]),
        "['BufWinLeave 1', 'BufUnload 1', 'VimLeavePre 00', 'VimLeave 0', 'again', 'UILeave {''chan'': 1}']"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn nested_command_lines_fire_their_events() {
    // What Neovim 0.13.0 gives (`feedkeys()` with `x`); the golden corpora cannot have it: Neovim leaves the outer line on the
    // screen there.
    let mut e = ed("");
    script(
        &mut e,
        &[
            "let g:l = []",
            "au CmdlineEnter * call add(g:l, ['E', expand('<amatch>'), v:event.cmdlevel])",
            "au CmdlineLeave * call add(g:l, ['L', expand('<amatch>'), copy(v:event), char2nr(v:char)])",
            "au CmdlineChanged * if getcmdline() =~ '2' | call add(g:l, ['C', expand('<amatch>'), v:event.cmdlevel, getcmdline()]) | endif",
            "au CmdwinEnter * call add(g:l, 'WE')",
            "au CmdwinLeave * call add(g:l, 'WL')",
        ],
    );
    // The `=` line of `Ctrl+R` is nested in the `:` line, which changes when it ends.
    assert!(feed(&mut e, ":let g:r = \x12=1+1\r\r"));
    assert_eq!(
        script(&mut e, &["echo g:l g:r"]),
        "[['E', ':', 1], ['E', '=', 2], ['L', '=', {'abort': v:false, 'cmdlevel': 2, 'cmdtype': '='}, 13], ['C', ':', 1, 'let g:r = 2'], \
         ['L', ':', {'abort': v:false, 'cmdlevel': 1, 'cmdtype': ':'}, 13]] 2"
    );
    script(&mut e, &["let g:l = []"]);
    // 0.13: `q:` starts no command line; `:q` in the window is a plain line that closes it (`WinClosed`, then `CmdwinLeave`).
    assert!(feed(&mut e, "q::q\r"));
    assert_eq!(
        script(&mut e, &["echo g:l winnr('$')"]),
        "['WE', ['E', ':', 1], ['L', ':', {'abort': v:false, 'cmdlevel': 1, 'cmdtype': ':'}, 13], 'WL'] 1"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn window_matches_are_drawn_by_priority_around_the_search() {
    let mut e = run("foo bar foo\nbaz", ":set hlsearch\r/foo\r");
    e.command("hi MyHi ctermfg=1 | hi MyLo ctermfg=2");
    e.command("call matchadd('MyHi', 'o b', 20) | call matchadd('MyLo', 'foo', 0) | call matchaddpos('MyHi', [[2, 2, 1]])");
    let env = e.buf.opts.env();
    let _ = env;
    // (A match has its group in both color planes: Neovim tells the cells apart by both.)
    let (hi, lo) = (
        e.both_planes(|env| e.hl_groups.style("MyHi", env).unwrap()),
        e.both_planes(|env| e.hl_groups.style("MyLo", env).unwrap()),
    );
    let f = e.frame(80, 4);
    let spans = |row: usize| {
        f.rows[row]
            .iter()
            .filter(|s| s.style != Style::Plain && !s.text.trim().is_empty())
            .map(|s| (s.text.clone(), s.style))
            .collect::<Vec<_>>()
    };
    // The search is over the match of priority 0, under the one of priority 20.
    let first = spans(0);
    assert!(
        first.contains(&("fo".to_string(), Style::CurSearch))
            || first.contains(&("fo".to_string(), Style::Match)),
        "{first:?}"
    );
    assert!(first.contains(&("o b".to_string(), hi)), "{first:?}");
    assert!(!first.iter().any(|(_, s)| *s == lo), "{first:?}");
    assert!(spans(1).contains(&("a".to_string(), hi)), "{:?}", spans(1));
    // `:match` and `clearmatches()` take them away.
    e.command("call clearmatches() | match MyLo /baz/");
    let f = e.frame(80, 4);
    assert!(f.rows[1].iter().any(|s| s.text == "baz" && s.style == lo));
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn ctrl_r_expression_sees_the_line_it_was_typed_on() {
    // Recorded from Neovim 0.13.0: the `=` line is nested, `getcmdline()` and `setcmdline()` are those of the line under it.
    let mut e = ed("");
    feed(&mut e, ":\"abc\x12=getcmdtype().getcmdline().getcmdpos()\n");
    assert_eq!(
        (&e.mode, e.line_pos),
        (&Mode::Command("\"abc:\"abc5".into()), 10)
    );
    feed(&mut e, "\x1b");
    // `setcmdpos()` moves the cursor before the value goes in; so does the cursor `setcmdline()` leaves.
    feed(&mut e, ":\"abc\x12=setcmdpos(3)\nd");
    assert_eq!(e.mode, Mode::Command("\"a0dbc".into()));
    assert_eq!(e.line_pos, 4);
    feed(&mut e, "\x1b:\"abc\x12=setcmdline('\"xyz', 3)\nd");
    assert_eq!(e.mode, Mode::Command("\"x0dyz".into()));
    assert_eq!(e.line_pos, 4);
    // Esc on the `=` line leaves a pending `setcmdpos()` alone and the line as it was.
    feed(&mut e, "\x1b:abc\x12=1\x1b");
    assert_eq!(e.mode, Mode::Command("abc".into()));
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn confirm_reads_a_key() {
    // Neovim without a screen answers the default, so these are the rules of `do_dialog`, not recorded output.
    let mut e = ed("");
    for (keys, call, want) in [
        ("N", "confirm('hi', \"&Yes\\n&No\")", "2"),
        ("\\<CR>", "confirm('hi', \"&Yes\\n&No\", 2)", "2"),
        ("\\<Esc>", "confirm('hi', \"&Yes\\n&No\", 2)", "0"),
        ("zb", "confirm('hi', \"&Yes\\nMa&ybe\\n&b\")", "3"),
        ("x\\<CR>", "confirm('hi')", "1"),
        ("o", "confirm('hi')", "1"),
        ("c", "confirm('hi', \"Yes\\nNo\\nCancel\")", "3"),
    ] {
        feed(
            &mut e,
            &format!(":call feedkeys(\"{keys}\", 't') | let g:r = {call}\n"),
        );
        assert_eq!(e.eval_text("g:r").unwrap(), want, "{keys} {call}");
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn wildtrigger_completes_as_wildchar_does() {
    // Recorded from Neovim 0.13.0 (`tools/nvim_ui.py`, `cnoremap <F2> <Cmd>call wildtrigger()<CR>`): a `K_WILD` key, the first press of
    // 'wildchar' without a beep; nothing while the menu is up.
    let mut e = ed("");
    feed(
        &mut e,
        ":command Xaa echo 1\n:command Xab echo 2\n:command Xbc echo 3\n:X",
    );
    assert_eq!(e.eval_text("wildtrigger() . wildmenumode()").unwrap(), "01");
    assert_eq!(e.mode, Mode::Command("Xaa".into()));
    assert_eq!(e.eval_text("wildtrigger()").unwrap(), "0");
    assert_eq!(e.mode, Mode::Command("Xaa".into()));
    feed(&mut e, "\x1b");
    // `longest` with no longer text: nothing.
    feed(&mut e, ":set wildmode=longest\n:X");
    assert_eq!(e.eval_text("wildtrigger() . wildmenumode()").unwrap(), "00");
    assert_eq!(e.mode, Mode::Command("X".into()));
    feed(&mut e, "\x1b");
    // `noselect`: the menu, the line as typed.
    feed(&mut e, ":set wildmode=noselect:lastused,full\n:X");
    assert_eq!(e.eval_text("wildtrigger() . wildmenumode()").unwrap(), "01");
    assert_eq!(e.mode, Mode::Command("X".into()));
    assert_eq!(e.wild.as_ref().map(|w| w.sel), Some(None));
    // Outside a command line.
    feed(&mut e, "\x1b");
    assert_eq!(e.eval_text("wildtrigger() . wildmenumode()").unwrap(), "00");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn wildmode_noselect_and_noinsert_as_neovim() {
    // Recorded from Neovim 0.13.0 (`tools/nvim_ui.py`, 30 x 9): `WILD_NOSELECT`/`WILD_NOINSERT` leave the line as typed on the first press
    // and put up the menu, a single match too; `noinsert` chooses the first match in it, which `Ctrl+Y` puts on the line. A later press
    // of an entry with neither `full` nor `longest` does nothing.
    let run = |wim: &str, typed: &str, keys: &[&str]| {
        let mut e = ed("");
        feed(
            &mut e,
            ":command Xaa echo 1\n:command Xab echo 2\n:command Xbc echo 3\n:command Yzz echo 4\n",
        );
        feed(&mut e, ":command Xcde1 echo 5\n:command Xcde2 echo 6\n");
        feed(&mut e, &format!(":set wildmode={wim}\n:{typed}"));
        keys.iter()
            .map(|k| {
                feed(&mut e, k);
                let Mode::Command(l) = &e.mode else {
                    panic!("{wim} {k:?}: {:?}", e.mode)
                };
                let w = e.wild.as_ref().filter(|w| w.menu);
                (l.clone(), w.map(|w| (w.items.len(), w.sel)))
            })
            .collect::<Vec<_>>()
    };
    let l = |s: &str, m: Option<(usize, Option<usize>)>| (s.to_string(), m);
    assert_eq!(
        run("noselect", "X", &["\t", "\t"]),
        [l("X", Some((5, None))), l("X", Some((5, None)))]
    );
    assert_eq!(
        run("noinsert", "X", &["\t", "\t", "\x0e"]),
        [
            l("X", Some((5, Some(0)))),
            l("X", Some((5, Some(0)))),
            l("Xab", Some((5, Some(1))))
        ]
    );
    assert_eq!(
        run("noinsert", "X", &["\t", "\x19"]),
        [l("X", Some((5, Some(0)))), l("Xaa", None)]
    );
    assert_eq!(
        run("noselect", "X", &["\t", "\x19"]),
        [l("X", Some((5, None))), l("X", None)]
    );
    assert_eq!(
        run("noselect:full", "X", &["\t", "\t", "\t"]),
        [
            l("X", Some((5, None))),
            l("Xaa", Some((5, Some(0)))),
            l("Xab", Some((5, Some(1))))
        ]
    );
    assert_eq!(
        run("noinsert:full", "X", &["\t", "\t", "\t"]),
        [
            l("X", Some((5, Some(0)))),
            l("Xab", Some((5, Some(1)))),
            l("Xbc", Some((5, Some(2))))
        ]
    );
    assert_eq!(
        run("noselect", "Y", &["\t", "\t"]),
        [l("Y", Some((1, None))), l("Y", Some((1, None)))]
    );
    assert_eq!(run("noinsert", "Y", &["\t"]), [l("Y", Some((1, Some(0))))]);
    assert_eq!(
        run("longest:noselect", "Xc", &["\t", "\t"]),
        [l("Xcde", Some((2, None))), l("Xcde", Some((2, None)))]
    );
    assert_eq!(
        run("longest,noinsert", "Xc", &["\t", "\t"]),
        [l("Xcde", None), l("Xcde", None)]
    );
    assert_eq!(
        run("longest,noselect:full", "Xc", &["\t", "\t"]),
        [l("Xcde", None), l("Xcde1", Some((2, Some(0))))]
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn input_completes_with_its_completion_argument() {
    let mut e = ed("");
    feed(
        &mut e,
        ":execute \"function! F(a, l, p)\\nreturn ['abcd']\\nendfunction\"\n",
    );
    feed(
        &mut e,
        ":call feedkeys(\"ab\\<Tab>\\<CR>\", 't') | let g:r = input('p> ', '', 'customlist,F')\n",
    );
    assert_eq!(e.eval_text("g:r").unwrap(), "abcd");
}

/// Types `:let g:r = inputlist(list)` and `keys` at 50x6, returning the screen before each key and after the command, and g:r.
fn inputlist_case(list: &str, keys: &str, mouse: &str) -> (Vec<Vec<String>>, String) {
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    fn key_of(c: char) -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            '\x01'..='\x1a' => char_key(c),
            c => KeyCode::Char(c).into(),
        }
    }
    let text = (1..=20)
        .map(|i| format!("a{i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let mut e = ed(&text);
    e.command(&format!("set ls=0 nonu nornu ru sc more mouse={mouse}"));
    e.command("redir => g:zz");
    e.frame(50, 6);
    let queue: Rc<RefCell<VecDeque<KeyEvent>>> =
        Rc::new(RefCell::new(keys.chars().map(key_of).collect()));
    let shots: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, sh, p) = (queue.clone(), shots.clone(), prev.clone());
    let snap = |e: &mut Editor| {
        screen(&e.frame(50, 6))
            .into_iter()
            .map(|r| r.replace(['{', '}', '!'], ""))
            .collect::<Vec<String>>()
    };
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(snap(e));
        }
        got.or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in format!(":let g:r = inputlist({list})\n").chars() {
        e.key(key_of(c));
    }
    shots.borrow_mut().push(snap(&mut e));
    while let Some(k) = queue.borrow_mut().pop_front() {
        e.key(k);
        shots.borrow_mut().push(snap(&mut e));
    }
    e.key_reader = prev.borrow_mut().take();
    e.command("redir END");
    let r = e.eval_text("g:r").unwrap_or_default();
    let got = shots.take();
    (got, r)
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn inputlist_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `f_inputlist` starts the list on the last row with
    // `lines_left = Rows`; each item's line break scrolls the screen and pauses at `-- More --` when the rows are used up. Space
    // scrolls a page, `j` one line, and `q` only ends that prompt: the rest of the list is still written (`lines_left = Rows - 1`)
    // and the number is asked for. With 'mouse' `a` the question offers the mouse, wraps at 50 columns and scrolls the list up one
    // row; with the default `nvi` (no `c`) it is shorter (`prompt_for_input`) and fits one row. `:redir` gets the items only.
    let list = "['Pick', 'item1', 'item2', 'item3', 'item4', 'item5', 'item6', 'item7', 'item8']";
    let more = ["item1", "item2", "item3", "item4", "item5", "-- More --"];
    let prompt = [
        "item5",
        "item6",
        "item7",
        "item8",
        "Type number and <Enter> or click with the mouse (q",
        " or empty cancels):",
    ];
    let typed = [
        "item5",
        "item6",
        "item7",
        "item8",
        "Type number and <Enter> or click with the mouse (q",
        " or empty cancels): 3",
    ];
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let (shots, r) = inputlist_case(list, " 3\n", "a");
    assert_eq!(r, "3");
    assert_eq!(shots.len(), 4);
    assert_eq!(shots[0], more);
    assert_eq!(shots[1], prompt);
    assert_eq!(shots[2], typed);
    assert_eq!(shots[3], win);
    let (shots, r) = inputlist_case(list, "q3\n", "a");
    assert_eq!(r, "3");
    assert_eq!(shots.len(), 4);
    assert_eq!(shots[0], more);
    assert_eq!(shots[1], prompt);
    assert_eq!(shots[2], typed);
    assert_eq!(shots[3], win);
    // `j` moves the page one line on and asks again.
    let (shots, r) = inputlist_case(list, "j 3\n", "a");
    assert_eq!(r, "3");
    assert_eq!(shots.len(), 5);
    assert_eq!(shots[0], more);
    assert_eq!(
        shots[1],
        ["item2", "item3", "item4", "item5", "item6", "-- More --"]
    );
    assert_eq!(shots[2], prompt);
    assert_eq!(shots[3], typed);
    assert_eq!(shots[4], win);
    let (shots, r) = inputlist_case(list, " 3\n", "nvi");
    assert_eq!(r, "3");
    let short = |typed: &str| {
        [
            "item4".to_string(),
            "item5".into(),
            "item6".into(),
            "item7".into(),
            "item8".into(),
            format!("Type number and <Enter> (q or empty cancels):{typed}"),
        ]
    };
    assert_eq!(
        shots,
        [
            more.map(String::from).to_vec(),
            short("").to_vec(),
            short(" 3").to_vec(),
            win.map(String::from).to_vec()
        ]
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn a_click_answers_inputlist_as_in_neovim() {
    // Recorded from Neovim 0.13.0 (24 rows) with `<LeftMouse>` sent while `inputlist()` waits: the result does not depend on
    // 'mouse', only the question does (at 50x6 'mouse' `a` makes it wrap). The first line of the list is 0, the question is on the last row.
    let mut e = ed("");
    for (list, rows) in [
        (
            "['Pick', '1. a', '2. b', '3. c']",
            [
                (0, -19),
                (10, -9),
                (18, -1),
                (19, 0),
                (20, 1),
                (21, 2),
                (22, 3),
            ],
        ),
        (
            "['one']",
            [
                (0, -22),
                (10, -12),
                (18, -4),
                (19, -3),
                (21, -1),
                (22, 0),
                (20, -2),
            ],
        ),
    ] {
        for (row, want) in rows {
            e.set_key_reader(Box::new(move |e, _, _| {
                e.dialog_click = Some(row);
                Some(KeyCode::Function(super::DIALOG_MOUSE_KEY).into())
            }));
            feed(&mut e, &format!(":let g:r = inputlist({list})\n"));
            assert_eq!(
                e.eval_text("g:r").unwrap(),
                want.to_string(),
                "{list} row {row}"
            );
        }
    }
    // A list taller than the screen, at 50x6: after Space the question wraps to two rows and scrolls the list up one; the row a
    // click picks is `len - (cmdline_row - row)` with `cmdline_row` the first row of the question (rows 0..3 are item5..item8).
    // A click on the question (rows 4, 5) waits for another key or click, as `getcmdline_prompt` does (`mouse_row < cmdline_row`).
    let list = "['Pick', 'item1', 'item2', 'item3', 'item4', 'item5', 'item6', 'item7', 'item8']";
    for (row, want) in [(0, 5), (1, 6), (2, 7), (3, 8)] {
        let mut e = ed("");
        e.command("set ls=0 nonu nornu ru sc more mouse=a");
        e.frame(50, 6);
        let mut first = true;
        e.set_key_reader(Box::new(move |e, _, _| {
            if std::mem::take(&mut first) {
                return Some(KeyCode::Char(' ').into());
            }
            e.dialog_click = Some(row);
            Some(KeyCode::Function(super::DIALOG_MOUSE_KEY).into())
        }));
        feed(&mut e, &format!(":let g:r = inputlist({list})\n"));
        assert_eq!(
            e.eval_text("g:r").unwrap(),
            want.to_string(),
            "paged row {row}"
        );
    }
    // A click on the question row then one on an item: the first is ignored, the second answers.
    for (ask_row, want) in [(4, 6), (5, 8)] {
        let mut e = ed("");
        e.command("set ls=0 nonu nornu ru sc more mouse=a");
        e.frame(50, 6);
        let mut step = 0;
        e.set_key_reader(Box::new(move |e, _, _| {
            step += 1;
            match step {
                1 => Some(KeyCode::Char(' ').into()),
                2 => {
                    e.dialog_click = Some(ask_row);
                    Some(KeyCode::Function(super::DIALOG_MOUSE_KEY).into())
                }
                _ => {
                    e.dialog_click = Some(want - 5);
                    Some(KeyCode::Function(super::DIALOG_MOUSE_KEY).into())
                }
            }
        }));
        feed(&mut e, &format!(":let g:r = inputlist({list})\n"));
        assert_eq!(
            e.eval_text("g:r").unwrap(),
            want.to_string(),
            "question row {ask_row}"
        );
    }
    // A click on the question row then `q`: the click is ignored and `q` cancels with 0.
    let mut e = ed("");
    e.command("set ls=0 nonu nornu ru sc more mouse=a");
    e.frame(50, 6);
    let mut step = 0;
    e.set_key_reader(Box::new(move |e, _, _| {
        step += 1;
        match step {
            1 => Some(KeyCode::Char(' ').into()),
            2 => {
                e.dialog_click = Some(5);
                Some(KeyCode::Function(super::DIALOG_MOUSE_KEY).into())
            }
            _ => Some(KeyCode::Char('q').into()),
        }
    }));
    feed(&mut e, &format!(":let g:r = inputlist({list})\n"));
    assert_eq!(e.eval_text("g:r").unwrap(), "0");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn candidates_by_context_agree_with_the_first_chain() {
    let e = ed("a");
    let both = |l: &str| {
        (
            e.candidates(l).map(|c| (c.start, c.items)),
            e.candidates_legacy(l).map(|c| (c.start, c.items)),
        )
    };
    // Where the first chain knew the answer the context gives the same one.
    for l in [
        "sp",
        "%so",
        "b",
        "set nu",
        "set nonu",
        "set invw",
        "set bg=",
        "set wim=lo",
        "set ft=rus",
        "set winfixh",
        "hi Nor",
        "hi link ",
        "hi clear ",
        "hi Normal gui=bo",
        "colo ",
        "syntax o",
        "messages c",
        "b ",
        "delc ",
        "command -n",
        "command -nargs=",
        "command -complete=fi",
        "menu F",
        "emenu ",
        "popup ",
        "e",
        "q",
    ] {
        let (new, old) = both(l);
        assert_eq!(new, old, "{l:?}");
    }
    // Where it knows more: a command behind a modifier, a range or `|`, and an empty line.
    assert_eq!(
        both("silent sp").0.map(|c| (c.0, c.1)),
        Some((7, vec!["split".to_string()]))
    );
    assert_eq!(
        both("1,3sp").0.map(|c| (c.0, c.1)),
        Some((3, vec!["split".to_string()]))
    );
    assert_eq!(
        both("e | sp").0.map(|c| (c.0, c.1)),
        Some((4, vec!["split".to_string()]))
    );
    assert!(both("").0.is_some() && both("").1.is_none());
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn set_value_completes_to_the_value_it_has() {
    // Recorded from Neovim 0.13.0: with nothing after the `=` the first match is the value the option has now.
    let mut e = ed("");
    let items = |e: &Editor, l: &str| e.candidates(l).map(|c| c.items).unwrap_or_default();
    feed(&mut e, ":set ts=4 sw=2 bg=light\n");
    assert_eq!(items(&e, "set ts="), ["4"]);
    assert_eq!(items(&e, "set ts+="), ["4"]);
    assert_eq!(items(&e, "set ts:"), ["4"]);
    assert_eq!(items(&e, "set ts=4 sw="), ["2"]);
    assert_eq!(items(&e, "silent set sw="), ["2"]);
    assert_eq!(items(&e, "setl sw="), ["2"]);
    assert!(items(&e, "set ts=4").is_empty() && items(&e, "set nu=").is_empty());
    assert_eq!(items(&e, "set bg="), ["light", "dark"]);
    // Neovim's lists, cut to what rim has: no value its `:set` refuses.
    assert_eq!(items(&e, "set ve=b"), ["block"]);
    assert_eq!(
        items(&e, "set ve="),
        ["block", "insert", "all", "onemore", "none", "NONE"]
    );
    assert_eq!(
        items(&e, "set wim="),
        [
            "full", "longest", "list", "lastused", "noselect", "noinsert"
        ]
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_search_line_is_drawn_from_the_right_with_rightleftcmd() {
    let mut e = ed("a\n");
    feed(&mut e, ":set rl\n/foo");
    let f = e.frame(30, 6);
    assert_eq!(
        f.rows
            .last()
            .unwrap()
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>(),
        format!("{}oof/", " ".repeat(26))
    );
    assert_eq!(f.cursor.0, 25);
    // Left moves toward the end of the line; `:` is not mirrored.
    feed(&mut e, "\x1b[D");
    feed(&mut e, "\x1b:abc");
    let f = e.frame(30, 6);
    assert!(
        f.rows
            .last()
            .unwrap()
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
            .starts_with(":abc")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_char_of_r_f_and_t_takes_the_lmap_of_the_keymap() {
    // `normal_get_additional_char`: with 'iminsert' 1 the char of `r`, `f`, `F`, `t` and `T` is read with the `:lmap` mappings, and takes the
    // composing chars that follow it: a lam and an alef are one cluster.
    let run = |text: &str, map: &str, keys: &str| {
        let mut e = ed(text);
        feed(&mut e, &format!(":lmap b {map}\n:set iminsert=1\n"));
        feed(&mut e, keys);
        (e.buf.doc.text().line(0).to_string(), e.win.col)
    };
    assert_eq!(
        run("abc abc\n", "\u{438}", "rb"),
        ("\u{438}bc abc".to_string(), 0)
    );
    assert_eq!(
        run("abc abc\n", "\u{438}", "2rb"),
        ("\u{438}\u{438}c abc".to_string(), 1)
    );
    assert_eq!(
        run("abc abc\n", "\u{438}", "fb"),
        ("abc abc".to_string(), 0)
    );
    assert_eq!(
        run("x\u{438}c\n", "\u{438}", "fb"),
        ("x\u{438}c".to_string(), 1)
    );
    assert_eq!(
        run("x\u{438}c\n", "\u{438}", "tb"),
        ("x\u{438}c".to_string(), 0)
    );
    let laa = "\u{644}\u{627}";
    assert_eq!(run("abc\n", laa, "rb"), (format!("{laa}bc"), 0));
    assert_eq!(run("abc\n", laa, "2rb"), (format!("{laa}{laa}c"), 1));
    assert_eq!(
        run(&format!("x{laa}y{laa}\n"), laa, "fb;"),
        (format!("x{laa}y{laa}"), 3)
    );
}

/// The text of a field of `visual.cases`: `\\`, `\t`, `\n` and `\xNN` are escapes.
fn unescape_case(s: &str) -> String {
    let mut out = String::new();
    let mut it = s.chars();
    while let Some(c) = it.next() {
        if c != '\\' {
            out.push(c);
            continue;
        }
        match it.next() {
            Some('t') => out.push('\t'),
            Some('n') => out.push('\n'),
            Some('x') => {
                let h: String = it.by_ref().take(2).collect();
                out.push(char::from(
                    u8::from_str_radix(&h, 16).expect("two hex digits"),
                ));
            }
            Some(c) => out.push(c),
            None => {}
        }
    }
    out
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_visual_area_is_drawn_as_neovim_does() {
    // `visual.cases` (`tools/visual_oracle.py`): what Neovim 0.13.0 shows in a pty after the keys of a Visual area, over the chars of 'listchars',
    // control chars and Tabs: `screenstring()` and `screenattr()` of every cell of the window.
    let win = include_str!("visual_win.vim");
    let (mut bad, mut n) = (Vec::new(), 0);
    for line in include_str!("visual.cases").lines() {
        let f: Vec<&str> = line.split('\t').collect();
        let (opts, lines, keys, rows): (Vec<String>, Vec<String>, String, Vec<String>) = (
            f[0].split('\u{a6}').map(unescape_case).collect(),
            f[1].split('\u{a6}').map(unescape_case).collect(),
            unescape_case(f[2]),
            f[3].split('\u{a6}').map(unescape_case).collect(),
        );
        let q = |s: &str| format!("'{}'", s.replace('\'', "''"));
        let mut e = ed("");
        let defaults = crate::editor::options::Options::default();
        let wopts = crate::editor::options::WinOpts::load(&defaults, None, None);
        (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
            (defaults.clone(), defaults, wopts.clone(), wopts);
        // The groups of Neovim, a window of 80 columns and 22 rows, a screen that was drawn (as the golden corpora start).
        e.hl_groups = crate::editor::highlight::Highlights::default();
        (e.win.text_w, e.win.rows, e.screen_drawn, e.headless) = (80, 22, true, true);
        e.frame(80, 24);
        let setup = format!(
            "set nonu noru nosc\n{}\ncall setline(1, [{}])\n{win}\nnoremap <C-_> <Cmd>let g:d = Win()<CR>\n",
            opts.join("\n"),
            lines.iter().map(|l| q(l)).collect::<Vec<_>>().join(", ")
        );
        e.source_string("visual.vim", &setup);
        e.frame(80, 24);
        feed(&mut e, &format!("{keys}\x1f"));
        let want = format!(
            "[{}]",
            rows.iter().map(|r| q(r)).collect::<Vec<_>>().join(", ")
        );
        let got = script(&mut e, &["echo g:d"]);
        n += 1;
        if got != want {
            // The first row that differs: its text and the attributes of both, with the cells that differ marked.
            let g: Vec<&str> = got
                .trim_matches(['[', ']'])
                .split("', '")
                .map(|r| r.trim_matches('\''))
                .collect();
            let at = g.iter().zip(&rows).position(|(a, b)| a != b).unwrap_or(0);
            let (a, b) = (
                rows.get(at).cloned().unwrap_or_default(),
                g.get(at).copied().unwrap_or(""),
            );
            let (ta, aa) = a.rsplit_once('|').unwrap_or((&a, ""));
            let ab = b.rsplit_once('|').map_or("", |x| x.1);
            let cells: Vec<char> = ta.chars().collect();
            let at_cells: Vec<String> = aa
                .chars()
                .zip(ab.chars())
                .enumerate()
                .filter(|(_, (x, y))| x != y)
                .take(4)
                .map(|(i, (x, y))| {
                    format!(
                        "{i}:{:?} nv{x} rim{y}",
                        cells.get(i).copied().unwrap_or(' ')
                    )
                })
                .collect();
            if std::env::var("RIM_VISUAL_SHOW").is_ok_and(|v| v.parse() == Ok(bad.len())) {
                eprintln!("SHOW {opts:?} {lines:?} {keys:?}");
                for (a, b) in rows.iter().zip(&g) {
                    eprintln!(
                        "SHOW  nv  {}\nSHOW  rim {}",
                        a.replace('|', " |").chars().take(130).collect::<String>(),
                        b.replace('|', " |").chars().take(130).collect::<String>()
                    );
                }
            }
            bad.push(format!(
                "{} {:?} {:?} row {at}: {}",
                opts.join(" | ").chars().take(70).collect::<String>(),
                lines
                    .iter()
                    .map(|l| l.chars().take(14).collect::<String>())
                    .collect::<Vec<_>>(),
                keys,
                at_cells.join(", ")
            ));
        }
    }
    assert!(
        bad.is_empty(),
        "{} of {n} differ:\n{}",
        bad.len(),
        bad.iter().take(60).cloned().collect::<Vec<_>>().join("\n")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_key_typed_during_the_search_of_completion_interrupts_it() {
    // `ins_compl_check_keys` after each source of 'complete': what the terminal sent goes in the typeahead, through the mappings.
    let run = |maps: &[&str], evs: Vec<Option<KeyEvent>>| {
        let mut e = ed("alpha alps alpine\n");
        script(&mut e, &["new", "call setline(1, ['alder', ''])"]);
        script(&mut e, maps);
        let mut q: std::collections::VecDeque<_> = evs.into();
        e.set_poller(Box::new(move |_, take| {
            if take {
                q.pop_front()
            } else {
                q.front().copied()
            }
        }));
        feed(&mut e, "Gial\x0e");
        let info = script(
            &mut e,
            &["echo len(complete_info(['items']).items) pumvisible()"],
        );
        format!("{} {info}", script(&mut e, &["echo getline('.')"]))
    };
    let ctrl_n = Some(KeyEvent::new(KeyCode::Char('n'), KeyModifiers::CONTROL));
    let z = Some(KeyEvent::from(KeyCode::Char('z')));
    // Nothing typed: every source is looked at.
    assert_eq!(run(&[], vec![]), "alder 4 1");
    // A typed key stops the search: the other windows are not looked at, no menu; the key runs after.
    assert_eq!(run(&[], vec![z]), "alderz 0 0");
    // A click too.
    assert_eq!(run(&[], vec![None]), "alder 1 0");
    // A Ctrl+N is taken and shows the next match, the search goes on; a key mapped to it too (the mapped key was not typed).
    assert_eq!(run(&[], vec![ctrl_n]), "alpha 4 1");
    assert_eq!(run(&["inoremap z <C-N>"], vec![z]), "alpha 4 1");
    // A key that only starts a mapping waits for the rest.
    assert_eq!(
        run(&["inoremap zz x"], vec![z]).split(' ').nth(1),
        Some("4")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn completion_sources_time_out_and_autocomplete_waits() {
    // 'completetimeout': a source that goes over its time stops (`check_elapsed_time`); without it every word is a match.
    let words: Vec<String> = (0..3_000).map(|i| format!("w{i}")).collect();
    let count = |cto: i64| {
        let mut e = ed(&format!("{}\nw", words.join(" ")));
        script(&mut e, &[&format!("set cto={cto} cpt=.")]);
        feed(&mut e, "G$a\x0e");
        script(&mut e, &["echo len(complete_info(['items']).items)"])
            .parse::<usize>()
            .unwrap_or(0)
    };
    assert_eq!(count(0), 3_000);
    assert!(count(1) < 3_000);
    // 'autocompletedelay': a key that comes during the wait restarts the search and no menu is shown.
    let mut e = ed("alpha alps\n");
    script(&mut e, &["set ac acl=50"]);
    e.set_waiter(Box::new(|_, _| true));
    feed(&mut e, "Ga");
    feed(&mut e, "a");
    assert!(!e.compl.started && !e.pum_visible());
    e.set_waiter(Box::new(|_, _| false));
    feed(&mut e, "l");
    assert!(e.compl.started && e.pum_visible());
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn autocomplete_does_what_neovim_does() {
    // `autocompl.cases` (`tools/autocompl_oracle.py`): what Neovim 0.13.0 does with 'autocomplete' when the keys come one at a time in a
    // pty (no key waits after each: `char_avail()` is false, as here): after each key the state `Dump()` (`autocompl_dump.vim`) adds.
    let dump = include_str!("autocompl_dump.vim");
    let (mut bad, mut n) = (Vec::new(), 0);
    for line in include_str!("autocompl.cases").lines() {
        let f: Vec<&str> = line.split('\t').collect();
        let (opts, lines, keys, want): (Vec<String>, Vec<String>, Vec<String>, String) = (
            f[0].split('\u{a6}').map(unescape_case).collect(),
            f[1].split('\u{a6}').map(unescape_case).collect(),
            f[2].split('\u{a6}').map(unescape_case).collect(),
            unescape_case(f[3]),
        );
        let q = |s: &str| format!("'{}'", s.replace('\'', "''"));
        let mut e = ed("");
        let defaults = crate::editor::options::Options::default();
        let wopts = crate::editor::options::WinOpts::load(&defaults, None, None);
        (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
            (defaults.clone(), defaults, wopts.clone(), wopts);
        e.hl_groups = crate::editor::highlight::Highlights::default();
        (e.win.text_w, e.win.rows, e.screen_drawn, e.headless) = (80, 22, true, true);
        e.frame(80, 24);
        let setup = format!(
            "set nonu noru nosc\nlet g:all = []\n{}\ncall setline(1, [{}])\n{dump}\nnoremap <C-_> <Cmd>call Dump()<CR>\nnoremap! <C-_> <Cmd>call Dump()<CR>\n",
            opts.join("\n"),
            lines.iter().map(|l| q(l)).collect::<Vec<_>>().join(", ")
        );
        e.source_string("autocompl.vim", &setup);
        e.frame(80, 24);
        for k in &keys {
            feed(&mut e, &k.replace('\r', "\n"));
            e.frame(80, 24);
            feed(&mut e, "\x1f");
        }
        let got = script(&mut e, &["echo string(g:all)"]);
        n += 1;
        if got != want {
            bad.push(format!(
                "{opts:?} {:?} {keys:?}\n  nv  {want}\n  rim {got}",
                lines
                    .iter()
                    .map(|l| l.chars().take(20).collect::<String>())
                    .collect::<Vec<_>>()
            ));
        }
    }
    assert!(
        bad.is_empty(),
        "{} of {n} differ:\n{}",
        bad.len(),
        bad.iter().take(30).cloned().collect::<Vec<_>>().join("\n")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn concealcursor_modes_draw_as_neovim_does() {
    // `conceal.cases` (`tools/conceal_oracle.py`): what Neovim 0.13.0 shows in a pty after the keys of a mode, with hidden text and
    // 'concealcursor': `screenstring()` and `screenattr()` of every cell of the window.
    let win = include_str!("visual_win.vim");
    let (mut bad, mut n) = (Vec::new(), 0);
    for line in include_str!("conceal.cases").lines() {
        let f: Vec<&str> = line.split('\t').collect();
        let (opts, lines, keys, rows): (Vec<String>, Vec<String>, String, Vec<String>) = (
            f[0].split('\u{a6}').map(unescape_case).collect(),
            f[1].split('\u{a6}').map(unescape_case).collect(),
            unescape_case(f[2]),
            f[3].split('\u{a6}').map(unescape_case).collect(),
        );
        let q = |s: &str| format!("'{}'", s.replace('\'', "''"));
        let mut e = ed("");
        let defaults = crate::editor::options::Options::default();
        let wopts = crate::editor::options::WinOpts::load(&defaults, None, None);
        (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
            (defaults.clone(), defaults, wopts.clone(), wopts);
        // The groups of Neovim, a window of 80 columns and 22 rows, a screen that was drawn (as the golden corpora start).
        e.hl_groups = crate::editor::highlight::Highlights::default();
        (e.win.text_w, e.win.rows, e.screen_drawn, e.headless) = (80, 22, true, true);
        e.frame(80, 24);
        let setup = format!(
            "set nonu noru nosc\n{}\ncall setline(1, [{}])\n{win}\nnoremap <C-_> <Cmd>let g:d = Win()<CR>\nnoremap! <C-_> <Cmd>let g:d = Win()<CR>\n",
            opts.join("\n"),
            lines.iter().map(|l| q(l)).collect::<Vec<_>>().join(", ")
        );
        e.source_string("conceal.vim", &setup);
        e.frame(80, 24);
        feed(&mut e, &format!("{keys}\x1f"));
        let got = script(&mut e, &["echo g:d"]);
        let want = format!(
            "[{}]",
            rows.iter().map(|r| q(r)).collect::<Vec<_>>().join(", ")
        );
        n += 1;
        if got != want {
            // The first row that differs: its text and the attributes of both, with the cells that differ marked.
            let g: Vec<&str> = got
                .trim_matches(['[', ']'])
                .split("', '")
                .map(|r| r.trim_matches('\''))
                .collect();
            let at = g.iter().zip(&rows).position(|(a, b)| a != b).unwrap_or(0);
            let (a, b) = (
                rows.get(at).cloned().unwrap_or_default(),
                g.get(at).copied().unwrap_or(""),
            );
            let (ta, aa) = a.rsplit_once('|').unwrap_or((&a, ""));
            let ab = b.rsplit_once('|').map_or("", |x| x.1);
            let cells: Vec<char> = ta.chars().collect();
            let at_cells: Vec<String> = aa
                .chars()
                .zip(ab.chars())
                .enumerate()
                .filter(|(_, (x, y))| x != y)
                .take(4)
                .map(|(i, (x, y))| {
                    format!(
                        "{i}:{:?} nv{x} rim{y}",
                        cells.get(i).copied().unwrap_or(' ')
                    )
                })
                .collect();
            if std::env::var("RIM_CONCEAL_SHOW").is_ok_and(|v| v.parse() == Ok(bad.len())) {
                eprintln!("SHOW {opts:?} {lines:?} {keys:?}");
                for (a, b) in rows.iter().zip(&g) {
                    eprintln!(
                        "SHOW  nv  {}\nSHOW  rim {}",
                        a.replace('|', " |").chars().take(130).collect::<String>(),
                        b.replace('|', " |").chars().take(130).collect::<String>()
                    );
                }
            }
            bad.push(format!(
                "{} {:?} {:?} row {at}: {}",
                opts.join(" | ").chars().take(70).collect::<String>(),
                lines
                    .iter()
                    .map(|l| l.chars().take(14).collect::<String>())
                    .collect::<Vec<_>>(),
                keys,
                at_cells.join(", ")
            ));
        }
    }
    assert!(
        bad.is_empty(),
        "{} of {n} differ:\n{}",
        bad.len(),
        bad.iter().take(60).cloned().collect::<Vec<_>>().join("\n")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn the_cursor_line_is_concealed_in_the_modes_of_concealcursor() {
    let text = |e: &mut Editor| {
        e.frame(30, 4).rows[0]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
            .trim_start_matches(|c: char| c.is_ascii_digit() || c == ' ')
            .trim_end()
            .to_string()
    };
    let mut e = run(
        "alpha beta gamma\nzzz",
        ":set cole=3 cocu=n\r:call matchadd('Conceal', 'beta ', 10)\r",
    );
    // Normal mode, and `n` in 'concealcursor': the cursor line is drawn concealed.
    assert_eq!(text(&mut e), "alpha gamma");
    // Insert mode is not in it.
    let mut e = run(
        "alpha beta gamma\nzzz",
        ":set cole=3 cocu=n\r:call matchadd('Conceal', 'beta ', 10)\ri",
    );
    assert_eq!(text(&mut e), "alpha beta gamma");
    let mut e = run(
        "alpha beta gamma\nzzz",
        ":set cole=3 cocu=ni\r:call matchadd('Conceal', 'beta ', 10)\ri",
    );
    assert_eq!(text(&mut e), "alpha gamma");
    // Visual mode needs `v`; the lines of the Visual area are concealed with it only.
    let mut e = run(
        "alpha beta gamma\nzzz",
        ":set cole=3 cocu=n\r:call matchadd('Conceal', 'beta ', 10)\rv",
    );
    assert_eq!(text(&mut e), "alpha beta gamma");
    let mut e = run(
        "alpha beta gamma\nzzz",
        ":set cole=3 cocu=nv\r:call matchadd('Conceal', 'beta ', 10)\rv",
    );
    assert_eq!(text(&mut e), "alpha gamma");
    // Without 'concealcursor' the cursor line shows everything, the others do not.
    let mut e = run(
        "zzz\nalpha beta gamma",
        ":set cole=3\r:call matchadd('Conceal', 'beta ', 10)\r",
    );
    let second = e.frame(30, 4).rows[1]
        .iter()
        .map(|s| s.text.as_str())
        .collect::<String>()
        .trim_start_matches(|c: char| c.is_ascii_digit() || c == ' ')
        .trim_end()
        .to_string();
    assert_eq!(second, "alpha gamma");
    // 'conceallevel' 0 conceals nothing.
    let mut e = run(
        "alpha beta gamma",
        ":set cole=0 cocu=n\r:call matchadd('Conceal', 'beta ', 10)\r",
    );
    assert_eq!(text(&mut e), "alpha beta gamma");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_query_that_conceals_hides_text_on_the_lines_without_the_cursor() {
    use super::syntax::{Lang, Queries};
    let q = "((string_literal) @s (#set! @s conceal \"+\"))";
    let lang = Rc::new(
        Lang::new(
            "rust",
            tree_sitter_rust::LANGUAGE.into(),
            &Queries {
                highlights: q,
                ..Default::default()
            },
        )
        .unwrap(),
    );
    let mut e = ed("zzz\nlet a = \"hello\"; ok");
    e.syntax_on = true;
    e.buf.opts.filetype = "rust".into();
    e.langs.insert("rust".into(), Some(lang));
    e.command("set cole=2 cocu=");
    let line = |e: &mut Editor, row: usize| {
        e.frame(30, 4).rows[row]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
            .trim_start_matches(|c: char| c.is_ascii_digit() || c == ' ')
            .trim_end()
            .to_string()
    };
    // The cursor line shows everything (no 'concealcursor'), the other line shows `+` for the string.
    assert_eq!(line(&mut e, 1), "let a = +; ok");
    e.command("set cole=0");
    assert_eq!(line(&mut e, 1), "let a = \"hello\"; ok");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_click_on_a_concealed_row_goes_to_the_char_drawn_there() {
    let mut e = run(
        "zzz\nalpha beta gamma",
        ":set cole=3\r:call matchadd('Conceal', 'beta ', 10)\r",
    );
    e.frame(30, 4);
    let g = e.gutter();
    // "alpha gamma" is drawn: the cell 6 is the `g` of gamma, the sixth char after the hidden five.
    assert_eq!(e.pos_at(g + 6, 1), (1, 11));
    assert_eq!(e.pos_at(g + 2, 1), (1, 2));
    // The cursor line is not concealed without 'concealcursor': the cells are where the chars are.
    assert_eq!(e.pos_at(g + 1, 0), (0, 1));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn clicks_on_concealed_text_go_where_neovim_puts_them() {
    // `conceal_mouse.cases` (`tools/conceal_mouse_oracle.py`): `getpos('.')` of Neovim 0.13.0 after one left click on a window whose
    // lines have hidden text (window matches with the `Conceal` group).
    use crate::keys::{KeyModifiers, MouseButton, MouseEvent, MouseEventKind};
    use std::time::{Duration, Instant};
    let (mut bad, mut n) = (Vec::new(), 0);
    for line in include_str!("conceal_mouse.cases").lines() {
        let f: Vec<&str> = line.split('\t').collect();
        let (opts, lines): (Vec<String>, Vec<String>) = (
            f[0].split('\u{a6}').map(unescape_case).collect(),
            f[1].split('\u{a6}').map(unescape_case).collect(),
        );
        let (row, col): (u16, u16) = (f[2].parse().unwrap(), f[3].parse().unwrap());
        let q = |s: &str| format!("'{}'", s.replace('\'', "''"));
        let mut e = ed("");
        let defaults = crate::editor::options::Options::default();
        let wopts = crate::editor::options::WinOpts::load(&defaults, None, None);
        (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
            (defaults.clone(), defaults, wopts.clone(), wopts);
        e.hl_groups = crate::editor::highlight::Highlights::default();
        (e.win.text_w, e.win.rows, e.screen_drawn, e.headless) = (80, 22, true, true);
        e.frame(80, 24);
        e.source_string(
            "cm.vim",
            &format!(
                "set nonu noru nosc mouse=a laststatus=0\n{}\ncall setline(1, [{}])\n",
                opts.join("\n"),
                lines.iter().map(|l| q(l)).collect::<Vec<_>>().join(", ")
            ),
        );
        e.frame(80, 24);
        let now = Instant::now();
        e.mouse(
            MouseEvent {
                kind: MouseEventKind::Down(MouseButton::Left),
                column: col,
                row,
                modifiers: KeyModifiers::NONE,
            },
            now,
        );
        e.mouse(
            MouseEvent {
                kind: MouseEventKind::Up(MouseButton::Left),
                column: col,
                row,
                modifiers: KeyModifiers::NONE,
            },
            now + Duration::from_millis(5),
        );
        let got = script(&mut e, &["echo getpos('.')[1:2]"]);
        n += 1;
        if got != f[4] {
            bad.push(format!(
                "{} {:?} click ({row},{col}): neovim {} rim {got}",
                opts.join(" | ").chars().take(80).collect::<String>(),
                lines
                    .iter()
                    .map(|l| l.chars().take(12).collect::<String>())
                    .collect::<Vec<_>>(),
                f[4]
            ));
        }
    }
    assert!(
        bad.is_empty(),
        "{} of {n} differ:\n{}",
        bad.len(),
        bad.iter().take(40).cloned().collect::<Vec<_>>().join("\n")
    );
}

/// Recorded from Neovim 0.13.0 (headless, `nowrap`, `number`, a window of 12 cells): where `w_leftcol` goes when the cursor is on a wide char after inline text.
#[test]
#[cfg_attr(
    miri,
    ignore = "safe layout logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
fn inline_text_before_the_cursor_scrolls_a_nowrap_window_as_neovim_does() {
    for (w, want) in [(1, 0), (4, 0), (8, 4), (9, 5), (12, 8), (20, 16)] {
        let mut e = ed("");
        let defaults = crate::editor::options::Options::default();
        let wopts = crate::editor::options::WinOpts::load(&defaults, None, None);
        (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
            (defaults.clone(), defaults, wopts.clone(), wopts);
        e.hl_groups = crate::editor::highlight::Highlights::default();
        (e.win.text_w, e.win.rows, e.screen_drawn, e.headless) = (80, 22, true, true);
        e.frame(80, 24);
        let src = format!(
            "set nonu noru nosc nosmd nowrap nu\nvsplit\nvertical resize 12\ncall setline(1, ['日本語 text ünï with wide', 'bbbbbbbbbbbbbbbbbbb'])\nlet ns = nvim_create_namespace('t')\ncall nvim_buf_set_extmark(0, ns, 0, 0, {{'virt_text': [['{}']], 'virt_text_pos': 'inline', 'strict': v:false}})\nnormal! gg0\nredraw!\n",
            "x".repeat(w)
        );
        e.source_string("im.vim", &src);
        e.frame(80, 24);
        assert_eq!(
            script(&mut e, &["echo winsaveview().leftcol"]),
            want.to_string(),
            "{w} cells of inline text"
        );
    }
}

#[test]
#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
fn clicks_on_inline_text_go_where_neovim_puts_them() {
    // `inline_mouse.cases` (`tools/inline_mouse_oracle.py`): `mode()`, `getpos('v')`, `getpos('.')` and the wanted column of Neovim 0.13.0 after a
    // click, or a click and a drag, on lines with inline virtual text.
    use crate::keys::{KeyModifiers, MouseButton, MouseEvent, MouseEventKind};
    use std::time::{Duration, Instant};
    let (mut bad, mut n) = (Vec::new(), 0);
    // Lines (0-based) known to differ (none): a click on a row of a line whose inline wide glyph at the end of a row makes `plines` and the drawn rows
    // differ goes to the next line in Neovim (`mouse_comp_pos` counts with `plines`), a bug that rim does not copy (seed 191 of the oracle has one).
    let known: [usize; 0] = [];
    for (idx, line) in include_str!("inline_mouse.cases").lines().enumerate() {
        let f: Vec<&str> = line.split('\t').collect();
        let setup: Vec<String> = f[0].split('\u{a6}').map(unescape_case).collect();
        let lines: Vec<String> = f[1].split('\u{a6}').map(unescape_case).collect();
        let (marks, opts): (Vec<&String>, Vec<&String>) = setup
            .iter()
            .partition(|l| l.starts_with("call nvim_buf_set_extmark"));
        let q = |s: &str| format!("'{}'", s.replace('\'', "''"));
        let mut e = ed("");
        let defaults = crate::editor::options::Options::default();
        let wopts = crate::editor::options::WinOpts::load(&defaults, None, None);
        (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
            (defaults.clone(), defaults, wopts.clone(), wopts);
        e.hl_groups = crate::editor::highlight::Highlights::default();
        (e.win.text_w, e.win.rows, e.screen_drawn, e.headless) = (80, 22, true, true);
        e.frame(80, 24);
        let src = format!(
            "set nonu noru nosc nosmd mouse=a laststatus=0\ncall setline(1, [{}])\n{}\nlet ns = nvim_create_namespace('t')\n{}\n",
            lines.iter().map(|l| q(l)).collect::<Vec<_>>().join(", "),
            opts.iter()
                .map(|s| s.as_str())
                .collect::<Vec<_>>()
                .join("\n"),
            marks
                .iter()
                .map(|s| s.as_str())
                .collect::<Vec<_>>()
                .join("\n"),
        );
        e.source_string("im.vim", &src);
        e.frame(80, 24);
        let now = Instant::now();
        let alt = f[2].ends_with(";alt");
        for (i, ev) in f[2].trim_end_matches(";alt").split(',').enumerate() {
            let p: Vec<&str> = ev.split(':').collect();
            let (row, col): (u16, u16) = (p[1].parse().unwrap(), p[2].parse().unwrap());
            let kind = match p[0] {
                "p" => MouseEventKind::Down(MouseButton::Left),
                "d" => MouseEventKind::Drag(MouseButton::Left),
                _ => MouseEventKind::Up(MouseButton::Left),
            };
            e.mouse(
                MouseEvent {
                    kind,
                    column: col,
                    row,
                    modifiers: if alt {
                        KeyModifiers::ALT
                    } else {
                        KeyModifiers::NONE
                    },
                },
                now + Duration::from_millis(5 * i as u64),
            );
            e.frame(80, 24);
        }
        let got = script(&mut e, &["echo mode() . ';' . string(getpos('v')[1:2]) . ';' . string(getpos('.')[1:2]) . ';' . getcurpos()[4] . ';' . getmousepos().line . ',' . getmousepos().column . ',' . getmousepos().coladd . ';' . line('w0') . ',' . winsaveview().topfill"]).replace("^V", "\u{16}");
        n += 1;
        if got != f[3] && std::env::var("INLDBG").is_ok() {
            let fr = e.frame(80, 24);
            for r in fr.rows.iter().take(10) {
                eprintln!(
                    "ROW {}",
                    r.iter()
                        .map(|s| s.text.as_str())
                        .collect::<String>()
                        .chars()
                        .take(40)
                        .collect::<String>()
                );
            }
        }
        if known.contains(&idx) {
            assert_ne!(
                got, f[3],
                "line {idx} of inline_mouse.cases matches now: remove it from `known`"
            );
            continue;
        }
        if got != f[3] {
            bad.push(format!(
                "{} {:?} events {}: neovim {} rim {got}",
                setup.join(" | ").chars().take(160).collect::<String>(),
                lines
                    .iter()
                    .map(|l| l.chars().take(12).collect::<String>())
                    .collect::<Vec<_>>(),
                f[2],
                f[3]
            ));
        }
    }
    assert!(
        bad.is_empty(),
        "{} of {n} differ:\n{}",
        bad.len(),
        bad.iter().take(40).cloned().collect::<Vec<_>>().join("\n")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn select_mode_shows_its_name_and_typed_text_replaces_the_area() {
    let mut e = ed("alpha beta");
    feed(&mut e, "gh");
    let f = e.frame(30, 4);
    let last: String = f
        .rows
        .last()
        .map(|r| r.iter().map(|s| s.text.as_str()).collect())
        .unwrap_or_default();
    assert!(last.contains("-- SELECT --"), "{last:?}");
    assert_eq!(e.get_mode(), "s");
    feed(&mut e, "\x07");
    assert_eq!(e.get_mode(), "v");
    feed(&mut e, "\x07");
    feed(&mut e, "Z");
    assert_eq!(e.buf.doc.text().to_string(), "Zlpha beta");
    assert!(matches!(e.mode, Mode::Insert));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_drag_starts_select_mode_with_selectmode_mouse_and_a_shifted_key_with_keymodel() {
    use crate::keys::{MouseButton as B, MouseEvent, MouseEventKind as K};
    use std::time::{Duration, Instant};
    let t0 = Instant::now();
    let ev = |kind, x: u16, y: u16| MouseEvent {
        kind,
        column: x,
        row: y,
        modifiers: KeyModifiers::NONE,
    };
    let mut e = ed("hello world\nsecond line");
    e.command("set selectmode=mouse");
    e.frame(30, 8);
    e.mouse(ev(K::Down(B::Left), 3, 0), t0);
    e.mouse(ev(K::Drag(B::Left), 8, 1), t0 + Duration::from_millis(1));
    e.mouse(ev(K::Up(B::Left), 8, 1), t0 + Duration::from_millis(2));
    assert_eq!(e.get_mode(), "s");
    feed(&mut e, "\x1b");
    // Without `mouse` the drag is Visual mode.
    e.command("set selectmode=");
    e.mouse(ev(K::Down(B::Left), 3, 0), t0 + Duration::from_millis(5000));
    e.mouse(ev(K::Drag(B::Left), 8, 1), t0 + Duration::from_millis(5001));
    e.mouse(ev(K::Up(B::Left), 8, 1), t0 + Duration::from_millis(5002));
    assert_eq!(e.get_mode(), "v");
    feed(&mut e, "\x1b");
    // 'keymodel' `startsel`: Shift+Right starts a selection and moves as Right; `stopsel` ends it at the next unshifted key.
    e.command("set keymodel=startsel,stopsel selectmode=key");
    e.command("normal! gg0");
    e.key(KeyEvent::new(KeyCode::Right, KeyModifiers::SHIFT));
    assert_eq!((e.get_mode(), pos(&e)), ("s".to_string(), (0, 1)));
    e.key(KeyEvent::new(KeyCode::Right, KeyModifiers::NONE));
    assert_eq!((e.get_mode(), pos(&e)), ("n".to_string(), (0, 2)));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn virtual_text_and_lines_of_extmarks_are_drawn() {
    let mut e = ed("alpha beta\nsecond");
    e.command("let g:ns = nvim_create_namespace('t')");
    e.command("call nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['XYZ', 'Todo']]})");
    e.command("call nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_text': [['R']], 'virt_text_pos': 'right_align'})");
    e.command("call nvim_buf_set_extmark(0, g:ns, 0, 2, {'virt_text': [['ov']], 'virt_text_pos': 'overlay'})");
    e.command("call nvim_buf_set_extmark(0, g:ns, 0, 0, {'virt_lines': [[['below']]]})");
    let f = e.frame(20, 5);
    let row = |i: usize| -> String {
        f.rows[i]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
            .trim_end()
            .to_string()
    };
    // The text of the eol goes one cell after the line, the right aligned one at the right edge, the overlay over the cells.
    assert_eq!(row(0), "1 alova beta XYZ   R");
    // The virtual line is a row of its own under the line.
    assert_eq!(row(1), "  below");
    assert_eq!(row(2), "1 second");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn floats_draw_as_neovim_does() {
    // `float.cases` (`tools/float_oracle.py`): the cases of the corpus `float` that read the screen, as a UI of Neovim 0.13.0 gets it (the
    // floats composed over the windows): rows 1 to 23, the text and a letter per cell for its attribute, the letters given as they come.
    // `RIM_FLOAT_SHOW=<n>` prints case `n` row by row.
    screens_as_neovim(include_str!("float.cases"), "RIM_FLOAT_SHOW", |l| {
        l.contains("nvim_open_win") || l.starts_with("call X") || l.starts_with("call T")
    });
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn tabline_with_few_colors_has_separators() {
    // `draw_tabline` with `t_colors < 8` (`use_sep_chars`): a `|` before each label but the first, `_` for the rest of the row.
    let mut e = ed("");
    let mut caps = super::tui::caps::Caps::builtin();
    caps.max_colors = 2;
    e.set_terminal(caps);
    e.command("file one");
    e.command("tabnew two");
    let row: String = e
        .tabline_spans(40)
        .iter()
        .map(|s| s.text.as_str())
        .collect();
    assert_eq!(row, format!(" one | two {}X", "_".repeat(28)));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn default_tabline_labels_combine_with_tablinefill() {
    // Neovim 0.13 `highlight_spec.lua` "can override Tabline": the labels are `TabLine`/`TabLineSel` over `TabLineFill` (reverse), so
    // a `TabLineSel` of `ErrorMsg` keeps the reverse of the fill (that test's `TabLineFill` is reverse).
    let mut e = ed("");
    e.command("hi TabLineFill cterm=reverse gui=reverse");
    e.command("tabnew");
    e.command("set winhl=TabLine:Background1,TabLineSel:ErrorMsg");
    let spans = e.tabline_spans(20);
    let hl = |s: &super::render::Style| match *s {
        super::render::Style::Syntax(a)
        | super::render::Style::Dual(a, _)
        | super::render::Style::Code(a, _)
        | super::render::Style::Tag(a, _, _) => a,
        ref o => panic!("{o:?}"),
    };
    assert!(
        spans
            .iter()
            .all(|s| hl(&s.style).attrs.has(super::highlight::Attrs::REVERSE)),
        "{:?}",
        spans.iter().map(|s| (&s.text, s.style)).collect::<Vec<_>>()
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn tabline_draws_as_neovim_does() {
    // `tabline.cases` (`tools/tabline_oracle.py`): the tab pages line as a UI of Neovim 0.13.0 gets it, as `floats_draw_as_neovim_does`.
    // `RIM_TABLINE_SHOW=<n>` prints case `n` row by row.
    screens_as_neovim(include_str!("tabline.cases"), "RIM_TABLINE_SHOW", |_| true);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn attention_prompt_draws_as_neovim_does() {
    // `attention.cases` (`tools/attention_oracle.py`): the ATTENTION prompt of a swap file left by another session and the screen
    // after the key that answers it, as a UI of Neovim 0.13.0 gets them (24 rows). The owner and the dates are tokens.
    use std::{
        cell::RefCell,
        rc::Rc,
        time::{Duration, SystemTime},
    };
    fn tokens(row: &str) -> String {
        let (mut text, mut att): (Vec<char>, Vec<char>) = {
            let (t, a) = row.rsplit_once('|').unwrap();
            (t.chars().collect(), a.chars().collect())
        };
        for (pat, tok, fixed) in [
            ("owned by: ", "@OWNER@", None),
            ("dated: ", "@DATE@", Some(24)),
        ] {
            let t: String = text.iter().collect();
            let Some(at) = t.find(pat) else { continue };
            let s = t[..at + pat.len()].chars().count();
            let e = fixed.map_or_else(
                || {
                    text[s..]
                        .iter()
                        .position(|c| *c == ' ')
                        .map_or(text.len(), |p| s + p)
                },
                |n| (s + n).min(text.len()),
            );
            if text[s] == '@' {
                continue;
            }
            let a0 = att[s];
            text.splice(s..e, tok.chars());
            att.splice(s..e, std::iter::repeat_n(a0, tok.len()));
        }
        format!(
            "{}|{}",
            text.iter().collect::<String>(),
            att.iter().collect::<String>()
        )
    }
    let _cwd = super::script::golden::CWD_LOCK.write();
    let old = std::env::current_dir().unwrap();
    let (mut bad, mut n) = (Vec::new(), 0);
    for line in include_str!("attention.cases").lines() {
        let f: Vec<&str> = line.split('\t').collect();
        let pid: u32 = f[0].parse().unwrap();
        let keys: Vec<String> = if f[1].is_empty() {
            Vec::new()
        } else {
            f[1].split('\u{a6}').map(unescape_case).collect()
        };
        let rows: Vec<String> = f[2].split('\u{a6}').map(unescape_case).collect();
        let cmd = f[3];
        // The length of the directory of `tools/attention_oracle.py` (`DIR_LEN`): the full name of `f.txt` wraps where Neovim's did.
        let d = format!(
            "{}/rim-attention-{}-{n}-",
            std::env::temp_dir().canonicalize().unwrap().display(),
            std::process::id()
        );
        assert!(d.len() < 96);
        let d = std::path::PathBuf::from(format!("{d:x<96}"));
        let _ = std::fs::remove_dir_all(&d);
        std::fs::create_dir_all(&d).unwrap();
        let mut swap = include_bytes!("script/cases/swap_neovim.swp").to_vec();
        swap[24..28].copy_from_slice(&pid.to_le_bytes());
        for (at, len, s) in [(28, 40, "user"), (68, 40, "host"), (108, 64, "~/f.txt")] {
            swap[at..at + len].fill(0);
            swap[at..at + s.len()].copy_from_slice(s.as_bytes());
        }
        std::fs::write(d.join("f.txt"), "alpha\nbeta\ngamma\n").unwrap();
        std::fs::write(d.join(".f.txt.swp"), &swap).unwrap();
        let now = SystemTime::now();
        for (name, t) in [
            (
                "f.txt",
                SystemTime::UNIX_EPOCH + Duration::from_secs(1_600_000_000),
            ),
            (".f.txt.swp", now - Duration::from_secs(60)),
        ] {
            std::fs::File::options()
                .write(true)
                .open(d.join(name))
                .unwrap()
                .set_modified(t)
                .unwrap();
        }
        std::env::set_current_dir(&d).unwrap();
        let mut e = ed("");
        let defaults = crate::editor::options::Options::default();
        let wopts = crate::editor::options::WinOpts::load(&defaults, None, None);
        (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
            (defaults.clone(), defaults, wopts.clone(), wopts);
        e.hl_groups = crate::editor::highlight::Highlights::default();
        (e.win.text_w, e.win.rows, e.screen_drawn, e.headless) = (80, 22, true, false);
        e.buf.path = None;
        e.swap_enabled = true;
        // `--cmd "set shortmess+=I"` of the oracle: no intro.
        e.command("set shortmess+=I");
        e.msgs.clear();
        e.frame(80, 24);
        let shot = |e: &mut Editor| -> Vec<String> {
            // What `render` writes to a terminal of 80x24.
            if e.shown.size != (80, 24) {
                e.shown.reset((80, 24));
            }
            let f = e.frame(80, 24);
            super::screen::draw(&f, &mut e.shown, &mut Vec::new()).unwrap();
            let mut seen: Vec<u32> = Vec::new();
            let rows: Vec<(String, String)> = (0..24)
                .map(|r| {
                    let (mut t, mut a) = (String::new(), String::new());
                    for c in 0..80 {
                        let (s, attr) = e.shown.cell(r, c).unwrap_or_default();
                        t.push_str(&s);
                        let k = seen.iter().position(|&x| x == attr).unwrap_or_else(|| {
                            seen.push(attr);
                            seen.len() - 1
                        });
                        a.push(char::from(65 + k as u8));
                    }
                    (t, a)
                })
                .collect();
            // The directory as `@`s (`mask_dir` of the oracle), also where it wraps to the next row.
            let dir = std::env::current_dir().unwrap().display().to_string();
            let flat: Vec<char> = rows
                .iter()
                .map(|(t, _)| t.as_str())
                .collect::<String>()
                .replace(&dir, &"@".repeat(dir.len()))
                .chars()
                .collect();
            rows.iter()
                .enumerate()
                .map(|(i, (_, a))| {
                    tokens(&format!(
                        "{}|{a}",
                        flat[i * 80..(i + 1) * 80].iter().collect::<String>()
                    ))
                })
                .collect()
        };
        // The keys come one at a time; when there are none left the screen is what waits for one (and no key ever comes).
        let waiting: Rc<RefCell<Option<Vec<String>>>> = Rc::new(RefCell::new(None));
        let key_of = |k: &str| -> crate::keys::KeyEvent {
            match k {
                "<Esc>" => KeyCode::Escape.into(),
                "<CR>" => KeyCode::Enter.into(),
                k => KeyCode::Char(k.chars().next().unwrap()).into(),
            }
        };
        let left = Rc::new(RefCell::new(keys.clone().into_iter()));
        let (w, l) = (waiting.clone(), left.clone());
        e.set_key_reader(Box::new(move |e, _, _| match l.borrow_mut().next() {
            Some(k) => Some(key_of(&k)),
            None => {
                if w.borrow().is_none() {
                    *w.borrow_mut() = Some(shot(e));
                }
                None
            }
        }));
        // `nvim_command("source case.vim")` runs between `try_start` and `try_end`: an error is an exception that goes back to the
        // caller, not a message on the screen.
        e.scripts.trylevel += 1;
        e.scripts.nowait = true;
        e.source_string(
            "case.vim",
            &format!("set updatecount=200 directory=.\n{cmd}"),
        );
        e.scripts.trylevel -= 1;
        e.scripts.nowait = false;
        (
            e.scripts.current_exception,
            e.scripts.did_throw,
            e.scripts.need_rethrow,
            e.scripts.did_emsg,
        ) = (None, false, false, false);
        // The keys the command did not read go to the main loop (the hit-enter prompt it left).
        loop {
            let k = left.borrow_mut().next();
            let Some(k) = k else { break };
            e.frame(80, 24);
            e.key(key_of(&k));
        }
        // Back in the main loop with no key: `normal_check` (`wait_return` of a message that scrolled) before the screen is drawn.
        if waiting.borrow().is_none() {
            e.main_loop_check(false);
        }
        let got = waiting.borrow_mut().take().unwrap_or_else(|| shot(&mut e));
        std::env::set_current_dir(&old).unwrap();
        let _ = std::fs::remove_dir_all(&d);
        if std::env::var("RIM_ATTENTION_SHOW").is_ok_and(|v| v.parse() == Ok(n)) {
            for (a, b) in rows.iter().zip(&got) {
                eprintln!("SHOW  nv  {a}\nSHOW  rim {b}");
            }
        }
        if let Some(at) = got.iter().zip(&rows).position(|(a, b)| a != b) {
            bad.push(format!(
                "case {n} (pid {pid}, keys {keys:?}, {cmd}): row {at}\n  nv  {}\n  rim {}",
                rows[at], got[at]
            ));
        }
        n += 1;
    }
    assert!(
        bad.is_empty(),
        "{} of {n} differ:\n{}",
        bad.len(),
        bad.join("\n")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn diff_draws_as_neovim_does() {
    // `diffscreen.cases` (`tools/diffscreen_oracle.py`): windows in diff mode as a UI of Neovim 0.13.0 gets them, as
    // `floats_draw_as_neovim_does`. `RIM_DIFF_SHOW=<n>` prints case `n` row by row.
    screens_as_neovim(include_str!("diffscreen.cases"), "RIM_DIFF_SHOW", |_| true);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn winbar_draws_as_neovim_does() {
    // `winbar.cases` (`tools/winbar_oracle.py`): 'winbar' as a UI of Neovim 0.13.0 gets it. `RIM_WINBAR_SHOW=<n>` prints case `n` row by row.
    screens_as_neovim(include_str!("winbar.cases"), "RIM_WINBAR_SHOW", |_| true);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn recording_end_draws_as_neovim_does() {
    // `record.cases` (`tools/record_oracle.py`): the 24 rows after `q` ends a recording (`do_record`: `msg("", 0)` or `showmode()`), as a
    // UI of Neovim 0.13.0 gets them. `RIM_RECORD_SHOW=<n>` prints case `n` row by row.
    screens_as_neovim(include_str!("record.cases"), "RIM_RECORD_SHOW", |_| true);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn colorcolumn_draws_as_neovim_does() {
    // `colcol.cases` (`tools/colcol_oracle.py`): 'colorcolumn', 'cursorcolumn', 'cursorline' and 'cursorlineopt' as a UI of Neovim 0.13.0 gets them. `RIM_COLCOL_SHOW=<n>`
    // prints case `n` row by row.
    screens_as_neovim(include_str!("colcol.cases"), "RIM_COLCOL_SHOW", |_| true);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn hl_namespaces_draw_as_neovim_does() {
    // `hlns.cases` (`tools/hlns_oracle.py`): highlight namespaces (`nvim_win_set_hl_ns()`, `nvim_set_hl_ns()`, `nvim_set_hl_ns_fast()`,
    // 'winhighlight') over every element drawn, as a UI of Neovim 0.13.0 gets them. `RIM_HLNS_SHOW=<n>` prints case `n` row by row.
    screens_as_neovim(include_str!("hlns.cases"), "RIM_HLNS_SHOW", |_| true);
}

/// The cases of a screen oracle (`tools/float_oracle.py`): each script is sourced in an editor that starts as the golden corpora do, and
/// rows 1 to 23 are compared with those Neovim drew. `show` names the variable that prints a case, with the lines of its script `shown`
/// keeps.
/// Goes back to the directory a `"cwd` case of `screens_as_neovim` left and removes the one it ran in.
struct CwdBack {
    old: std::path::PathBuf,
    dir: std::path::PathBuf,
    _lock: parking_lot::RwLockWriteGuard<'static, ()>,
}

impl Drop for CwdBack {
    fn drop(&mut self) {
        let _ = std::env::set_current_dir(&self.old);
        let _ = std::fs::remove_dir_all(&self.dir);
    }
}

fn screens_as_neovim(cases: &str, show: &str, shown: impl Fn(&str) -> bool) {
    use crate::keys::{KeyModifiers, MouseButton, MouseEvent, MouseEventKind};
    use std::time::Instant;
    let (mut bad, mut n) = (Vec::new(), 0);
    for line in cases.lines() {
        let (script, rows) = line.split_once('\t').expect("two fields");
        let script: Vec<String> = script.split('\u{a6}').map(unescape_case).collect();
        let rows: Vec<String> = rows.split('\u{a6}').map(unescape_case).collect();
        // A `"cwd` case runs in an empty directory of its own, as the oracle ran it (it writes files there).
        let _cwd = script.iter().any(|l| l == "\"cwd").then(|| {
            let lock = crate::editor::script::golden::CWD_LOCK.write();
            let old = std::env::current_dir().expect("a current directory");
            let dir = std::env::temp_dir().join(format!("rim-screens-{}-{n}", std::process::id()));
            let _ = std::fs::remove_dir_all(&dir);
            std::fs::create_dir_all(&dir).expect("a case directory");
            std::env::set_current_dir(&dir).expect("the case directory");
            CwdBack {
                old,
                dir,
                _lock: lock,
            }
        });
        // As the golden corpora start: the options and groups of Neovim, a screen of 80x24 that was drawn, no startup hint.
        let mut e = ed("");
        let defaults = crate::editor::options::Options::default();
        let wopts = crate::editor::options::WinOpts::load(&defaults, None, None);
        (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
            (defaults.clone(), defaults, wopts.clone(), wopts);
        e.hl_groups = crate::editor::highlight::Highlights::default();
        (e.win.text_w, e.win.rows, e.screen_drawn, e.headless) = (80, 22, true, true);
        e.buf.path = None;
        e.msgs.clear();
        // A `"tshl` case runs the Lua grammar with the query of the corpus `tshl`, as the oracle gave Neovim.
        if script.iter().any(|l| l == "\"tshl") {
            e.set_highlights_query("lua", include_str!("script/cases/tshl.scm"), "")
                .expect("the query compiles");
        }
        e.frame(80, 24);
        // The script is an RPC request: Neovim runs it as the `K_EVENT` of a Normal mode command, whose end (`normal_finish_command`)
        // makes the bound windows follow. Its frame is the toplevel one: the keys of a `feedkeys()` run in nested frames, and the
        // action began at the cursor before the script (`atom_cmd_start`).
        e.atom_frame(|e| e.source_string("case.vim", &script.join("\n")));
        e.check_binds();
        e.command("redraw");
        // `"mouse {button} {action} {modifier} {row} {col}` lines are mouse events after the script, at one time (`nvim_input_mouse()`),
        // `"key {keys}` lines keys typed after them (`nvim_input()`), in the order they appear.
        let now = Instant::now();
        let mut dirty = false;
        for l in &script {
            if let Some(keys) = l.strip_prefix("\"key ") {
                // `<CR>`, `<Esc>` and `<Bar>` as `nvim_input()` reads them.
                let keys = keys
                    .replace("<CR>", "\n")
                    .replace("<Esc>", "\x1b")
                    .replace("<Bar>", "|");
                if rows.len() == 24 {
                    // A UI is attached: a hit-enter prompt waits for its key (`wait_return`), which headless Neovim does not.
                    e.headless = false;
                }
                feed_with(&mut e, &keys, (rows.len() == 24).then_some((80, 24)));
                dirty = true;
                continue;
            }
            let Some(rest) = l.strip_prefix("\"mouse ") else {
                continue;
            };
            let f: Vec<&str> = rest.split(' ').collect();
            let button = match f[0] {
                "left" => MouseButton::Left,
                "right" => MouseButton::Right,
                _ => MouseButton::Middle,
            };
            let kind = match f[1] {
                "press" => MouseEventKind::Down(button),
                "drag" => MouseEventKind::Drag(button),
                _ => MouseEventKind::Up(button),
            };
            let modifiers = f[2].chars().fold(KeyModifiers::NONE, |m, c| match c {
                'C' => m | KeyModifiers::CONTROL,
                'S' => m | KeyModifiers::SHIFT,
                'A' => m | KeyModifiers::ALT,
                _ => m,
            });
            e.mouse(
                MouseEvent {
                    kind,
                    column: f[4].parse().expect("a column"),
                    row: f[3].parse().expect("a row"),
                    modifiers,
                },
                now,
            );
            dirty = true;
        }
        // (A case with the message area is drawn as the UI gets it once idle: `:redraw` would take a hit-enter prompt away.)
        if dirty && rows.len() == 24 {
            let f = e.frame(80, 24);
            let _ = crate::editor::render::draw(&f, &mut e.shown, &mut std::io::sink());
        } else if dirty {
            e.command("redraw");
        }
        let mut seen: Vec<u32> = Vec::new();
        // Rows 1 to 23, or all 24 when the case recorded the message row.
        let got: Vec<String> = (0..rows.len() as i64)
            .map(|r| {
                let (mut t, mut a) = (String::new(), String::new());
                // Neovim's rows are as wide as 'columns'.
                for c in 0..(e.buf.opts.columns as i64).min(80) {
                    let (s, attr) = e.shown.cell(r, c).unwrap_or_default();
                    t.push_str(&s);
                    let k = seen.iter().position(|&x| x == attr).unwrap_or_else(|| {
                        seen.push(attr);
                        seen.len() - 1
                    });
                    a.push(char::from(65 + k as u8));
                }
                format!("{t}|{a}")
            })
            .collect();
        n += 1;
        if let Some(at) = got.iter().zip(&rows).position(|(a, b)| a != b) {
            if std::env::var(show).is_ok_and(|v| v.parse() == Ok(n - 1)) {
                eprintln!(
                    "SHOW {}",
                    script
                        .iter()
                        .filter(|l| shown(l))
                        .cloned()
                        .collect::<Vec<_>>()
                        .join("\nSHOW ")
                );
                for (a, b) in rows.iter().zip(&got) {
                    eprintln!("SHOW  nv  {a}\nSHOW  rim {b}");
                }
            }
            bad.push(format!(
                "case {}: row {at}\n  nv  {}\n  rim {}",
                n - 1,
                rows[at],
                got[at]
            ));
        }
    }
    assert!(
        bad.is_empty(),
        "{} of {n} differ:\n{}",
        bad.len(),
        bad.iter().take(40).cloned().collect::<Vec<_>>().join("\n")
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn popup_info_draws_as_neovim_does() {
    // `popup.cases` (`tools/popup_oracle.py`): the menu of Insert completion with `popup` in 'completeopt', as a UI of Neovim 0.13.0 gets
    // the screen after each key: rows 1 to 23, the text and a letter per cell for its attribute.
    let (mut bad, mut n) = (Vec::new(), 0);
    for line in include_str!("popup.cases").lines() {
        let f: Vec<&str> = line.split('\t').collect();
        let setup: Vec<String> = f[0].split('\u{a6}').map(unescape_case).collect();
        let keys: Vec<String> = f[1].split('\u{a6}').map(unescape_case).collect();
        let rows: Vec<String> = f[2].split('\u{a6}').map(unescape_case).collect();
        let mut e = ed("");
        let defaults = crate::editor::options::Options::default();
        let wopts = crate::editor::options::WinOpts::load(&defaults, None, None);
        (e.buf.opts, e.global_opts, e.win.opts, e.win.all_opts) =
            (defaults.clone(), defaults, wopts.clone(), wopts);
        e.hl_groups = crate::editor::highlight::Highlights::default();
        (e.win.text_w, e.win.rows, e.screen_drawn, e.headless) = (80, 22, true, true);
        e.buf.path = None;
        e.msgs.clear();
        e.frame(80, 24);
        e.source_string("case.vim", &setup.join("\n"));
        for k in &keys {
            let raw = match k.as_str() {
                "<C-X>" => "\x18",
                "<C-U>" => "\x15",
                "<C-N>" => "\x0e",
                "<C-P>" => "\x10",
                "<C-E>" => "\x05",
                "<BS>" => "\x7f",
                other => other,
            };
            feed(&mut e, raw);
            // The screen is drawn when the keys stop.
            let f = e.frame(80, 24);
            let _ = super::render::draw(&f, &mut e.shown, &mut std::io::sink());
        }
        let mut seen: Vec<u32> = Vec::new();
        let got: Vec<String> = (0..23)
            .map(|r| {
                let (mut t, mut a) = (String::new(), String::new());
                for c in 0..80 {
                    let (s, attr) = e.shown.cell(r, c).unwrap_or_default();
                    t.push_str(&s);
                    let k = seen.iter().position(|&x| x == attr).unwrap_or_else(|| {
                        seen.push(attr);
                        seen.len() - 1
                    });
                    a.push(char::from(65 + k as u8));
                }
                format!("{t}|{a}")
            })
            .collect();
        n += 1;
        if let Some(at) = got.iter().zip(&rows).position(|(a, b)| a != b) {
            if std::env::var("RIM_POPUP_SHOW").is_ok_and(|v| v.parse() == Ok(n - 1)) {
                eprintln!(
                    "SHOW {}\nSHOW keys {keys:?}",
                    setup
                        .iter()
                        .filter(|l| l.starts_with("set ")
                            || l.starts_with("let g:items")
                            || l.starts_with("call setline")
                            || l.starts_with("hi ")
                            || l.contains("split"))
                        .cloned()
                        .collect::<Vec<_>>()
                        .join("\nSHOW ")
                );
                for (a, b) in rows.iter().zip(&got) {
                    eprintln!("SHOW  nv  {a}\nSHOW  rim {b}");
                }
            }
            bad.push(format!(
                "case {}: row {at}\n  nv  {}\n  rim {}",
                n - 1,
                rows[at],
                got[at]
            ));
        }
    }
    assert!(
        bad.is_empty(),
        "{} of {n} differ:\n{}",
        bad.len(),
        bad.iter().take(40).cloned().collect::<Vec<_>>().join("\n")
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn a_quickfix_window_marks_the_current_entry_and_jumps_on_double_and_ctrl_click() {
    use crate::keys::{MouseButton, MouseEvent, MouseEventKind};
    let mut e = ed("a\nb\nc");
    let _ = e.frame(30, 20);
    script(
        &mut e,
        &[
            "call setqflist([{'bufnr': bufnr('%'), 'lnum': 1, 'text': 'x'}, {'bufnr': bufnr('%'), 'lnum': 3, 'text': 'y'}])",
            "copen",
        ],
    );
    let f = e.frame(30, 20);
    let text = |f: &crate::editor::render::Frame, r: usize| {
        f.rows[r]
            .iter()
            .map(|s| s.text.as_str())
            .collect::<String>()
    };
    let top = (0..f.rows.len())
        .find(|&r| text(&f, r).contains("| x"))
        .unwrap_or_else(|| {
            panic!(
                "{:?}",
                (0..f.rows.len()).map(|r| text(&f, r)).collect::<Vec<_>>()
            )
        });
    assert!(text(&f, top + 1).contains("| y"));
    // `QuickFixLine` on the line of the current entry only.
    assert_ne!(f.rows[top][0].style, f.rows[top + 1][0].style);
    let at = |e: &mut Editor, row: usize, mods: KeyModifiers, now: std::time::Instant| {
        e.mouse(
            MouseEvent {
                kind: MouseEventKind::Down(MouseButton::Left),
                column: 2,
                row: row as u16,
                modifiers: mods,
            },
            now,
        );
    };
    // A double click on the second entry goes to it, in the window above.
    let now = std::time::Instant::now();
    at(&mut e, top + 1, KeyModifiers::NONE, now);
    at(&mut e, top + 1, KeyModifiers::NONE, now);
    assert_eq!(
        script(
            &mut e,
            &["echo winnr() line('.') getqflist({'idx': 0}).idx"]
        ),
        "1 3 2"
    );
    // A Ctrl-click on the first one goes to it.
    script(&mut e, &["copen"]);
    let _ = e.frame(30, 20);
    at(
        &mut e,
        top,
        KeyModifiers::CONTROL,
        std::time::Instant::now(),
    );
    assert_eq!(
        script(
            &mut e,
            &["echo winnr() line('.') getqflist({'idx': 0}).idx"]
        ),
        "1 1 1"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn redir_to_a_register_writes_it_with_each_message() {
    // What Neovim 0.13.0 gives (`redir_write` calls `write_reg_contents(redir_reg, .., true)` for each piece), read with `writefile()`: the harness of the corpora loses its redirection to `:redir @r`.
    let mut e = ed("a");
    for c in [
        "let g:seen = []",
        "call setreg('a', 'old', 'l')",
        "redir @a",
        "call add(g:seen, string(getreg('a')) . getregtype('a'))",
        "echo 'one'",
        "call add(g:seen, string(getreg('a')) . getregtype('a'))",
        "echon 'two'",
        "call add(g:seen, string(getreg('a')) . getregtype('a'))",
        "echo \"x\\ny\"",
        "call add(g:seen, string(getreg('a')) . getregtype('a'))",
        "redir END",
        "call add(g:seen, string(getreg('a', 1, 1)) . getregtype('a'))",
        "call setreg('b', 'old', 'l')",
        "redir @B",
        "echo 'one'",
        "call add(g:seen, string(getreg('b')) . getregtype('b'))",
        "redir END",
        "call add(g:seen, string(getreg('b')) . getregtype('b'))",
        "call setreg('c', 'old', 'c')",
        "redir @c>>",
        "echo 'one'",
        "call add(g:seen, string(getreg('c')) . getregtype('c'))",
        "echon 'two'",
        "redir END",
        "call add(g:seen, string(getreg('c')) . getregtype('c'))",
        "call setreg('d', ['k'], 'b')",
        "redir @d>",
        "call add(g:seen, string(getreg('d')) . getregtype('d'))",
        "echo 'one'",
        "redir END",
        "call add(g:seen, string(getreg('d')) . getregtype('d'))",
        "redir @\"",
        "echo 'q'",
        "call add(g:seen, string(getreg('\"')) . getregtype('\"'))",
        "redir END",
        "call add(g:seen, string(getreg('\"')) . getregtype('\"'))",
        "call setreg('e', 'keep', 'c')",
        "redir @e x",
        "call add(g:seen, string(getreg('e')) . getregtype('e'))",
    ] {
        e.command(c);
    }
    assert_eq!(
        script(
            &mut e,
            &["echo join(map(copy(g:seen), {_, v -> substitute(v, \"\\n\", '^J', 'g')}), '|')"]
        ),
        "''v|'^Jone'v|'^Jonetwo'v|'^Jonetwo^Jx^Jy'v|['', 'onetwo', 'x', 'y']v|'old^J^Jone'v|'old^J^Jone'v|'old^Jone'v|'old^Jonetwo'v|''v|'^Jone'v|'^Jq'v|'^Jq'v|'keep'v"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn registers_leaves_out_the_register_a_redirection_writes() {
    // What Neovim 0.13.0 gives (`ex_display`: `name == mb_tolower(redir_reg) || (redir_reg == '"' && yb == y_previous)`), read with
    // `writefile()`: the harness of the corpora loses its redirection to `:redir @r`.
    let mut e = ed("line");
    for c in [
        "let g:seen = []",
        "call setreg('a', 'aa')",
        "call setreg('b', 'bb')",
        "redir @a",
        "registers ab",
        "redir END",
        "call add(g:seen, string(getreg('a')))",
        "yank",
        "redir @\"",
        "registers \"0ab",
        "redir END",
        "call add(g:seen, string(getreg('\"')))",
        "redir @B",
        "registers ab",
        "redir END",
        "call add(g:seen, string(getreg('b')))",
    ] {
        e.command(c);
    }
    assert_eq!(
        script(
            &mut e,
            &["echo join(map(copy(g:seen), {_, v -> substitute(v, \"\\n\", '<NL>', 'g')}), '|')"]
        ),
        "'<NL>Type Name Content<NL>  c  \"b   bb'|'<NL>Type Name Content<NL>  c  \"a   ^JType Name Content^J  c  \"b   bb<NL>  c  \"b   bb'|'bb<NL>Type Name Content<NL>  c  \"a   ^JType Name Content^J  c  \"b   bb'"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn registers_draws_its_title_and_special_chars_in_their_groups() {
    // As Neovim 0.13.0 draws it (`tools/nvim_ui.py`, 40 x 10): the title in `Title`, `^A`, `^J` and `^I` in `SpecialKey`, the rest plain.
    let mut e = ed("");
    for c in [
        "call setreg('a', \"x\\x01y\")",
        "call setreg('b', ['l1', 'l2'], 'l')",
        "call setreg('c', \"t\\tz\")",
    ] {
        e.command(c);
    }
    e.command("reg abc");
    let env = e.buf.opts.env();
    let (title, special) = (
        e.hl_groups.style("Title", env).unwrap(),
        e.hl_groups.style("SpecialKey", env).unwrap(),
    );
    let f = e.frame(40, 10);
    let row = |y: usize| -> Vec<(String, bool, bool)> {
        f.rows[y]
            .iter()
            .filter(|s| !s.text.trim().is_empty())
            .map(|s| {
                (
                    s.text.trim_end().to_string(),
                    s.style == Style::Syntax(title),
                    s.style == Style::Syntax(special),
                )
            })
            .collect()
    };
    let at = f
        .rows
        .iter()
        .position(|r| r.iter().any(|s| s.text.starts_with("Type Name Content")))
        .expect("the title is drawn");
    assert_eq!(row(at), [("Type Name Content".to_string(), true, false)]);
    let specials = |y: usize| {
        row(y)
            .into_iter()
            .filter(|s| s.2)
            .map(|s| s.0)
            .collect::<Vec<_>>()
    };
    assert_eq!(
        (specials(at + 1), specials(at + 2), specials(at + 3)),
        (
            vec!["^A".to_string()],
            vec!["^J".to_string(), "^J".to_string()],
            vec!["^I".to_string()]
        )
    );
    assert!(
        row(at + 1)
            .iter()
            .any(|s| s.0.contains("\"a   x") && !s.1 && !s.2)
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn autocmd_listing_draws_names_in_title_and_callbacks_in_specialkey() {
    // As Neovim 0.13.0 draws it (`tools/nvim_ui.py`): title, group and event in `Title`, a callback in `SpecialKey`, its `[desc]` plain.
    let mut e = ed("");
    for c in [
        "augroup G",
        "au BufRead *.x echo 1",
        "augroup END",
        "call nvim_create_autocmd('BufEnter', #{pattern: '*.w', callback: 'tr', desc: 'dd'})",
    ] {
        e.command(c);
        assert!(!e.msgs.text().starts_with('E'), "{c}: {}", e.msgs.text());
    }
    let env = e.buf.opts.env();
    let (title, special) = (
        e.hl_groups.style("Title", env).unwrap(),
        e.hl_groups.style("SpecialKey", env).unwrap(),
    );
    let spans = |e: &mut Editor, cmd: &str| {
        e.command(cmd);
        let f = e.frame(50, 12);
        f.rows
            .iter()
            .flatten()
            .filter(|s| !s.text.trim().is_empty())
            .map(|s| {
                (
                    s.text.trim().to_string(),
                    s.style == Style::Syntax(title),
                    s.style == Style::Syntax(special),
                )
            })
            .collect::<Vec<_>>()
    };
    let r = spans(&mut e, "au BufRead");
    assert!(
        r.contains(&("--- Autocommands ---".to_string(), true, false)),
        "{r:?}"
    );
    assert!(
        r.contains(&("G".to_string(), true, false))
            && r.contains(&("BufReadPost".to_string(), true, false)),
        "{r:?}"
    );
    assert!(
        r.iter().any(|s| s.0.contains("echo 1") && !s.1 && !s.2),
        "{r:?}"
    );
    let r = spans(&mut e, "au BufEnter *.w");
    let cb = r.iter().find(|s| s.2).unwrap_or_else(|| panic!("{r:?}"));
    assert!(
        !cb.0.contains("[dd]") && r.iter().any(|s| s.0.contains("[dd]") && !s.2),
        "{r:?}"
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn echohl_colors_echo_echon_echomsg_and_the_history() {
    // As Neovim 0.13.0 draws them (`tools/nvim_ui.py`, 40 columns): each piece of `:echo` and `:echon` (the blank between items too) in
    // the group `:echohl` set, a char drawn as `^X` in `SpecialKey` without one; `:messages` shows each entry in its own group.
    let mut e = ed("");
    let env = e.buf.opts.env();
    let st = |e: &Editor, g: &str| Style::Syntax(e.hl_groups.style(g, env).unwrap());
    let spans = |e: &mut Editor| {
        let f = e.frame(40, 8);
        f.rows
            .iter()
            .map(|r| {
                r.iter()
                    .filter(|s| !s.text.trim().is_empty())
                    .map(|s| (s.text.trim_end().to_string(), s.style))
                    .collect::<Vec<_>>()
            })
            .filter(|r| !r.is_empty())
            .collect::<Vec<_>>()
    };
    feed(
        &mut e,
        ":echohl WarningMsg | echo \"ab\" \"c\\nd\" | echon \"e\" | echohl None | echon \"f\"\n",
    );
    let (w, plain) = (st(&e, "WarningMsg"), Style::Plain);
    let r = spans(&mut e);
    let n = r.len();
    assert_eq!(
        (&r[n - 3], &r[n - 2]),
        (
            &vec![("ab c".to_string(), w)],
            &vec![("de".to_string(), w), ("f".to_string(), plain)]
        ),
        "{r:?}"
    );
    feed(&mut e, "\n");
    feed(&mut e, ":echo \"a\\x01b\\tc\" | echon \"\\x02\"\n");
    let sk = st(&e, "SpecialKey");
    let r = spans(&mut e);
    assert_eq!(
        r.last().unwrap()[..4],
        [
            ("a".to_string(), plain),
            ("^A".to_string(), sk),
            ("b    c".to_string(), plain),
            ("^B".to_string(), sk)
        ],
        "{r:?}"
    );
    for c in [
        ":messages clear\n",
        ":echoerr \"boom\"\n",
        "\n",
        ":echohl Title | echomsg \"titled\"\n",
        ":echohl NoSuch | echomsg \"plain\" | echohl None\n",
        ":messages\n",
    ] {
        feed(&mut e, c);
    }
    let r = spans(&mut e);
    let at = r
        .iter()
        .position(|l| l[0].0 == "boom")
        .unwrap_or_else(|| panic!("{r:?}"));
    assert_eq!(
        &r[at..at + 3],
        [
            vec![("boom".to_string(), Style::ErrorMsg)],
            vec![("titled".to_string(), st(&e, "Title"))],
            vec![("plain".to_string(), plain)]
        ],
        "{r:?}"
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn echohl_colors_the_prompt_of_input() {
    // As Neovim 0.13.0 draws it (`tools/nvim_ui.py`, 40 columns): the lines before the last line break and the prompt of `input()` in
    // the group of `:echohl` (`redrawcmdprompt`), the text typed plain. The frames are drawn while `input()` waits for its keys.
    let mut e = ed("");
    let title = Style::Syntax(e.hl_groups.style("Title", e.buf.opts.env()).unwrap());
    type Rows = Vec<Vec<(String, Style)>>;
    let seen: std::rc::Rc<std::cell::RefCell<Rows>> = Default::default();
    let s = seen.clone();
    e.set_key_reader(Box::new(move |e, _, _| {
        let f = e.frame(40, 6);
        let rows = f.rows[f.rows.len() - 2..]
            .iter()
            .flatten()
            .filter(|s| !s.text.trim().is_empty())
            .map(|s| (s.text.trim_end().to_string(), s.style))
            .collect();
        s.borrow_mut().push(rows);
        Some(
            if s.borrow().len() == 1 {
                KeyCode::Char('x')
            } else {
                KeyCode::Enter
            }
            .into(),
        )
    }));
    feed(
        &mut e,
        ":echohl Title | let g:r = input(\"ab\\ncd> \") | echohl None\n",
    );
    assert_eq!(e.eval_text("g:r").unwrap(), "x");
    let row = |t: &str, s: Style| (t.to_string(), s);
    assert_eq!(
        seen.borrow()[1],
        [row("ab", title), row("cd>", title), row("x", Style::Plain)]
    );
    // What the command line showed before stays above too (7 rows: `x`, `a`, `b`, `p> y`).
    let mut k = 0;
    e.set_key_reader(Box::new(move |e, _, _| {
        k += 1;
        let f = e.frame(40, 7);
        let rows: Vec<String> = f.rows[f.rows.len() - 4..]
            .iter()
            .map(|r| {
                r.iter()
                    .map(|s| s.text.as_str())
                    .collect::<String>()
                    .trim_end()
                    .to_string()
            })
            .collect();
        e.command(&format!("let g:rows = {:?}", rows.join("|")));
        Some(
            if k == 1 {
                KeyCode::Char('y')
            } else {
                KeyCode::Enter
            }
            .into(),
        )
    }));
    feed(&mut e, ":echo \"x\" | let g:r = input(\"a\\nb\\np> \")\n");
    assert_eq!(e.eval_text("g:rows").unwrap(), "x|a|b|p> y");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn prompts_for_a_key_are_in_their_groups() {
    // As Neovim 0.13.0 draws them (`tools/nvim_ui.py`): the question of `:s///c` and of `ask_yesno` in `Question` (`HLF_R`), the message
    // and the buttons of `confirm()` in `MoreMsg` (`HLF_M`).
    let mut e = ed("a\nb");
    let env = e.buf.opts.env();
    let (q, more) = (
        Style::Syntax(e.hl_groups.style("Question", env).unwrap()),
        Style::Syntax(e.hl_groups.style("MoreMsg", env).unwrap()),
    );
    let last = |e: &mut Editor, n: usize| {
        let f = e.frame(80, 6);
        f.rows[f.rows.len() - n..]
            .iter()
            .map(|r| {
                r.iter()
                    .filter(|s| !s.text.trim().is_empty())
                    .map(|s| (s.text.trim_end().to_string(), s.style))
                    .collect::<Vec<_>>()
            })
            .collect::<Vec<_>>()
    };
    let asked = at_wait(&mut e, ":%s/a/x/gc\n", move |e| last(e, 1));
    assert_eq!(
        asked,
        [[(
            "replace with x? (y)es/(n)o/(a)ll/(q)uit/(l)ast/scroll up(^E)/down(^Y)".to_string(),
            q
        )]]
    );
    let asked = at_wait(&mut e, ":2,1d\n", move |e| last(e, 1));
    assert_eq!(
        asked[0][0],
        ("Backwards range given, OK to swap (y/n)?".to_string(), q)
    );
    e.set_key_reader(Box::new(|e, _, _| {
        let f = e.frame(40, 6);
        let rows: Vec<_> = f.rows[f.rows.len() - 2..]
            .iter()
            .flatten()
            .filter(|s| !s.text.trim().is_empty())
            .map(|s| (s.text.trim_end().to_string(), s.style))
            .collect();
        e.command(&format!("let g:rows = {:?}", format!("{rows:?}")));
        Some(KeyCode::Enter.into())
    }));
    feed(&mut e, ":call confirm(\"Save?\", \"&Yes\\n&No\")\n");
    assert_eq!(
        e.eval_text("g:rows").unwrap(),
        format!(
            "{:?}",
            [
                ("Save?".to_string(), more),
                ("[Y]es, (N)o:".to_string(), more)
            ]
        )
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn ctrl_e_and_ctrl_y_scroll_while_s_asks() {
    // Neovim 0.13.0 (8 rows): `:4,$s/a/x/gc`, `^E ^E ^Y ^E y`: the window starts at line 3, line 4 replaced, line 5 asked about.
    let mut e = ed(&["a"; 20].join("\n"));
    e.set_size(90, 8);
    let got = at_wait(&mut e, ":4,$s/a/x/gc\n\x05\x05\x19\x05y", |e| {
        (
            e.eval_text("line('w0')").unwrap(),
            e.eval_text("getline(4)").unwrap(),
            pos(e).0,
        )
    });
    assert_eq!(got, ("3".to_string(), "x".to_string(), 4));
    let mut e = run(&["a"; 20].join("\n"), ":4,$s/a/x/gc\n\x03");
    assert!(e.mode == Mode::Normal && e.eval_text("getline(4)").unwrap() == "a");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn s_confirm_waits_and_draws_its_question_as_neovim() {
    // Recorded from Neovim 0.13.0 (`tools/nvim_ui.py`, 30 x 8): the question wraps over the rows it needs, below a `msgsep` row, in place
    // of the one before it; the window does not scroll for it.
    let a20 = ["a"; 20].join("\n");
    let q = [
        "",
        "replace with x? (y)es/(n)o/(a)",
        "ll/(q)uit/(l)ast/scroll up(^E)",
        "/down(^Y)",
    ];
    for (keys, top) in [
        ("", ["{a}", "{a}", "{a}", "{!a}"]),
        ("\x05", ["{a}", "{a}", "{!a}", "{a}"]),
        ("y", ["{a}", "{a}", "{a}", "x"]),
    ] {
        let mut e = ed(&a20);
        e.command("set nonu nornu");
        e.set_size(30, 8);
        let rows = at_wait(&mut e, &format!(":4,$s/a/x/gc\n{keys}"), |e| {
            screen(&e.frame(30, 8))
        });
        assert_eq!(rows, [&top[..], &q[..]].concat(), "{keys:?}");
    }
    // The command waits: what follows it on the line runs after the answers. The question is no message: `:redir` gets the line break
    // each one starts on, the history nothing; `msg("")` ends a session without a report.
    for (keys, redir, hist) in [
        ("q", "\n\n", ""),
        ("nq", "\n\n\n", ""),
        (
            "a",
            "\n\n3 substitutions on 3 lines",
            "3 substitutions on 3 lines",
        ),
        (
            "yyy",
            "\n\n\n\n3 substitutions on 3 lines",
            "3 substitutions on 3 lines",
        ),
        ("l", "\n\n", ""),
    ] {
        let mut e = ed(&a20);
        feed(
            &mut e,
            &format!(":redir => g:r | 4,6s/a/x/gc | redir END\n{keys}"),
        );
        assert_eq!(
            (e.eval_text("g:r").unwrap(), e.msgs.list().0),
            (redir.to_string(), hist.to_string()),
            "{keys}"
        );
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn a_message_that_scrolls_up_has_the_msgsep_row_above_it() {
    // Recorded from Neovim 0.13.0 (`tools/nvim_ui.py`, 30 x 8): the row above is the `msgsep` item of 'fillchars' in `MsgSeparator`,
    // and "Press ENTER" wraps as the message does.
    let mut e = ed(&["a"; 20].join("\n"));
    e.command("set nonu nornu");
    e.set_size(30, 8);
    feed(&mut e, ":echo \"1\\n2\\n3\"\n");
    assert_eq!(
        screen(&e.frame(30, 8)),
        [
            "a",
            "a",
            "",
            "1",
            "2",
            "3",
            "Press ENTER or type command to",
            " continue"
        ]
    );
    // The row is composed when the session first scrolls, which a typed line does before it runs: what the line changes shows from the
    // next line on, or after `:redraw`.
    // (Both color planes of the group, as a status line's cells.)
    let both = |e: &Editor| {
        let env = e.buf.opts.env();
        let alt = crate::editor::highlight::Env {
            gui: !env.gui,
            ..env
        };
        Style::Dual(
            e.hl_groups.style("MsgSeparator", env).unwrap(),
            e.hl_groups.style("MsgSeparator", alt).unwrap(),
        )
    };
    let default = both(&e);
    let sep = |e: &mut Editor, keys: &str| {
        feed(e, keys);
        let f = e.frame(30, 8);
        assert_eq!(f.rows[2][0].text, "a", "{keys}");
        (f.rows[3][0].text.clone(), f.rows[3][0].style)
    };
    assert_eq!(
        sep(
            &mut e,
            "\n:set fcs=msgsep:- | hi MsgSeparator ctermbg=1 | echo \"1\\n2\"\n"
        ),
        (" ".repeat(30), default)
    );
    let red = both(&e);
    assert_ne!(red, default);
    assert_eq!(sep(&mut e, "\n:echo \"1\\n2\"\n"), ("-".repeat(30), red));
    assert_eq!(
        sep(&mut e, "\n:set fcs=msgsep:= | redraw | echo \"1\\n2\"\n"),
        ("=".repeat(30), red)
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn typed_lines_and_their_questions_in_a_redirection_as_neovim() {
    // Recorded from Neovim 0.13.0 with a screen (`tools/nvim_ui.py`, `full_screen`): each typed command line gives a redirection the line
    // break it starts with, the column back at 0 (headless Neovim, as the corpora are recorded, does neither). The question of a backwards
    // range is no message: `:redir` gets an Esc as `n` after it (`msg_putchar`), the history nothing.
    let prompt_n = format!("{}n\n", " ".repeat(40));
    for (keys, want) in [
        (
            ":redir => g:r\n:echo 1\n:echo 2\n:redir END\n",
            "\n\n1\n\n2\n",
        ),
        (
            ":redir => g:r\n:let x = 1\n:let y = 1\n:redir END\n",
            "\n\n\n",
        ),
        (":redir => g:r\njj:redir END\n", "\n"),
        (":redir => g:r\n:echon \"x\"\n:redir END\n", "\nx\n"),
        (":redir => g:r | echon \"x\"\n:redir END\n", "x\n"),
        (":redir => g:r\n:silent echo 1\n:redir END\n", "\n\n1\n"),
        (":redir => g:r | 3,1d\ny:redir END\n", "\n3 fewer lines\n"),
        (":redir => g:r | 3,1d\nn:redir END\n", "\n"),
        (":redir => g:r | 3,1d\n\x1b:redir END\n", prompt_n.as_str()),
    ] {
        let mut e = ed(&["a"; 20].join("\n"));
        feed(&mut e, keys);
        assert_eq!(e.eval_text("g:r").unwrap(), want, "{keys:?}");
    }
    for (k, hist, lines) in [
        ("y", "\n3 fewer lines", "17"),
        ("n", "", "20"),
        ("\x1b", "", "20"),
    ] {
        let mut e = ed(&["a"; 20].join("\n"));
        feed(&mut e, &format!(":3,1d\n{k}"));
        assert_eq!(
            (
                e.eval_text("execute('messages')").unwrap(),
                e.eval_text("line('$')").unwrap()
            ),
            (hist.to_string(), lines.to_string()),
            "{k:?}"
        );
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn the_answer_of_a_question_stays_under_the_ruler_and_the_shown_command() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): the question stays with its key until a redraw, each other key on a row
    // of its own; the ruler of the message row is written over it, the shown command too once a key of Normal mode came.
    let a20 = ["a"; 20].join("\n");
    let q = "Backwards range given, OK to swap (y/n)?";
    let mut e = ed(&a20);
    let rows = at_wait(&mut e, ":3,1d\nxz", |e| {
        screen(&e.frame(50, 6))[3..].to_vec()
    });
    assert_eq!(rows, [format!("{q}x"), format!("{q}z"), q.to_string()]);
    let mut e = ed(&a20);
    feed(&mut e, ":3,1d\nxn");
    assert_eq!(
        screen(&e.frame(50, 6))[3..],
        [
            format!("{q}x"),
            format!("{q}n"),
            "Press ENTER or type command to continue".to_string()
        ]
    );
    for (ls, k, want) in [
        ("2", "n", "Backwards range given, OK to swap (y/n)?n"),
        ("2", "\x1b", "Backwards range given, OK to swap (y/n)?n"),
        ("2", "nj", "Backwards range given, OK to swap (y/n)"),
        ("2", "nd", "Backwards range given, OK to swap (y/n)d"),
        (
            "0",
            "n",
            "Backwards range given, OK to swa1,1            Top",
        ),
        (
            "0",
            "\x1b",
            "Backwards range given, OK to swa1,1            Top",
        ),
        (
            "0",
            "n\x1b",
            "Backwards range given,          1,1            Top",
        ),
        (
            "0",
            "nj",
            "Backwards range given,          2,1            Top",
        ),
        (
            "0",
            "nd",
            "Backwards range given,d         1,1            Top",
        ),
    ] {
        let mut e = ed(&a20);
        e.command(&format!("set nonu nornu ls={ls} ru sc"));
        feed(&mut e, &format!(":3,1d\n{k}"));
        assert_eq!(
            screen(&e.frame(50, 6)).last().unwrap(),
            want,
            "ls={ls} {k:?}"
        );
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn a_message_that_runs_into_the_shown_command_waits_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `msg_check` gives a hit-enter prompt to a message of one row that
    // reaches `sc_col` (39 with a status line, 22 with the ruler on the row), also when the next key was typed ahead; a shorter one stays
    // and has the shown command and the ruler beside it. An empty `:echo` after a message starts a row of its own.
    let a20 = ["a"; 20].join("\n");
    let x = |n| "x".repeat(n);
    let press = "Press ENTER or type command to continue".to_string();
    for (ls, keys, want) in [
        ("2", ":echo repeat('x',35)\n", (None, x(35))),
        (
            "2",
            ":echo repeat('x',35)\nd",
            (None, format!("{}    d", x(35))),
        ),
        ("2", ":echo repeat('x',38)\n", (None, x(38))),
        ("2", ":echo repeat('x',45)\n", (Some(x(45)), press.clone())),
        (
            "2",
            ":echo repeat('x',40) | echo ''\n",
            (Some(String::new()), press.clone()),
        ),
        ("0", ":echo repeat('x',35)\n", (Some(x(35)), press.clone())),
        (
            "0",
            ":echoerr repeat('x',35)\n",
            (Some(x(35)), press.clone()),
        ),
        (
            "0",
            ":echo repeat('x',35)\nj",
            (
                Some("a".into()),
                format!("{}2,1            Top", " ".repeat(32)),
            ),
        ),
        (
            "0",
            ":echo repeat('x',35)\nd",
            (
                Some("a".into()),
                format!("{}d         1,1            Top", " ".repeat(22)),
            ),
        ),
        (
            "0",
            ":echo 'short'\nj",
            (
                Some("a".into()),
                format!("short{}2,1            Top", " ".repeat(27)),
            ),
        ),
    ] {
        let mut e = ed(&a20);
        e.command(&format!("set nonu nornu ls={ls} ru sc"));
        e.set_size(50, 6);
        feed(&mut e, keys);
        let rows = screen(&e.frame(50, 6));
        let got: Vec<&str> = rows[4..].iter().map(|r| r.trim_end()).collect();
        assert_eq!(got[1], want.1, "ls={ls} {keys:?}");
        if let Some(above) = &want.0 {
            assert_eq!(got[0], above, "ls={ls} {keys:?}");
        }
    }
}

/// Feeds `pre` to a 50x6 editor (`nonu nornu ru sc`), then each key, and gives the rows `rows` from the bottom after each.
fn rows_after_keys(text: &str, pre: &str, keys: &[&str], rows: usize) -> Vec<Vec<String>> {
    let mut e = ed(text);
    e.command("set nonu nornu ru sc");
    e.frame(50, 6);
    feed(&mut e, pre);
    e.frame(50, 6);
    keys.iter()
        .map(|k| {
            feed(&mut e, k);
            let r = screen(&e.frame(50, 6));
            r[6 - rows..]
                .iter()
                .map(|x| x.trim_end().to_string())
                .collect()
        })
        .collect()
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn a_search_writes_its_pattern_and_count_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `do_search` writes the pattern and the offset padded to the shown command,
    // `cmdline_search_stat` the count (`W` when it wrapped, not with `s` in 'shortmess'), cut in the middle when wider (`*`); with `S` only
    // the pattern, the wrap as a warning. The count is `keep_msg`: shown again after the redraw, the ruler beside it only from the next key.
    let a20 = ["a"; 20].join("\n");
    let cases: &[(&str, &[(&str, &str)])] = &[
        (
            ":set ls=0\n",
            &[
                ("/a\n", "/a            [2/20]"),
                ("n", "/a            [3/20]"),
                ("N", "?a            [2/20]"),
                ("3n", "/a            [5/20]"),
                ("G", "/a            [5/20]            20,1           Bot"),
                ("n", "/a          W [1/20]"),
                ("?a\n", "?a         W [20/20]"),
                ("gg", "?a         W [20/20]            1,1            Top"),
                ("N", "/a            [2/20]"),
                ("/a/e\n", "/a/e           [3/20]"),
                ("*", "/\\<a\\>   ...   [4/20]"),
                ("#", "?\\<a\\>   ...   [3/20]"),
                (
                    ":set shm+=S\n",
                    ":set shm+=S                     3,1            Top",
                ),
                ("n", "?\\<a\\>                          2,1            Top"),
                ("G", "?\\<a\\>                          20,1           Bot"),
                ("n", "?\\<a\\>                          19,1           Bot"),
                (
                    ":set shm+=s\n",
                    ":set shm+=s                     19,1           Bot",
                ),
                ("n", "?\\<a\\>                          18,1           Bot"),
            ],
        ),
        (
            ":set ls=2\n",
            &[
                ("/a\n", "/a                             [2/20]"),
                ("n", "/a                             [3/20]"),
                ("G", "/a                             [3/20]"),
                ("n", "/a                           W [1/20]"),
                ("/b\n", "E486: Pattern not found: b"),
            ],
        ),
        (
            ":set ls=0 shm+=s\n",
            &[
                ("/a\n", "/a            [2/20]"),
                ("G", "/a            [2/20]            20,1           Bot"),
                ("n", "/a            [1/20]"),
            ],
        ),
    ];
    for (pre, steps) in cases {
        let keys: Vec<&str> = steps.iter().map(|s| s.0).collect();
        let got = rows_after_keys(&a20, pre, &keys, 1);
        for ((key, want), row) in steps.iter().zip(got) {
            assert_eq!(row[0], *want, "{pre:?} {key:?}");
        }
    }
    // A `<silent>` mapping (`cmd_silent`): its command line is not drawn, its search writes only the count.
    let mut e = ed(&a20);
    e.command("set nonu nornu ru sc ls=0");
    e.command("nnoremap <silent> gx :let x=1<CR>");
    e.command("nnoremap <silent> gn n");
    e.command("nnoremap gm :let y=2<CR>");
    e.frame(50, 6);
    for (key, want) in [
        ("gx", "                                1,1            Top"),
        ("/a\n", "/a            [2/20]"),
        ("gn", "              [3/20]"),
        ("gm", ":let y=2                        3,1            Top"),
        (
            ":set shm+=S\n",
            ":set shm+=S                     3,1            Top",
        ),
        ("gn", ":set shm+=S                     4,1            Top"),
    ] {
        feed(&mut e, key);
        assert_eq!(screen(&e.frame(50, 6))[5].trim_end(), want, "{key:?}");
    }
    // `:redir` gets the pattern, the count and the count again (`normal_redraw`), as every `keep_msg`.
    for (keys, want) in [
        (
            "/a\nn",
            "\n/a                  \n\n/a            [2/20]\n/a            [2/20]\n/a                  \n\n/a            [3/20]\n/a            [3/20]\n",
        ),
        (":1,3d\n", "\n\n3 fewer lines\n3 fewer lines\n"),
        ("yy5p", "\n5 more lines\n5 more lines\n"),
    ] {
        let mut e = ed(&a20);
        e.command("set ls=0");
        e.frame(50, 6);
        feed(&mut e, ":redir => g:r\n");
        e.frame(50, 6);
        for k in keys.split_inclusive(['\n', 'n', 'p']) {
            feed(&mut e, k);
            e.frame(50, 6);
        }
        feed(&mut e, ":redir END\n");
        assert_eq!(e.eval_text("g:r").unwrap(), want, "{keys:?}");
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn a_typed_command_line_stays_on_the_row_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6: nothing clears the line typed but a message, the mode, `Ctrl+L`, `:redraw!` or another
    // command line; the shown command and the ruler are written over it.
    let a20 = ["a"; 20].join("\n");
    let cases: &[(&str, &[(&str, &str)])] = &[
        (
            ":set ls=0\n",
            &[
                (
                    ":let x=1\n",
                    ":let x=1                        1,1            Top",
                ),
                ("j", ":let x=1                        2,1            Top"),
                ("l", ":let x=1                        2,1            Top"),
                ("dd", ":let x=1                        2,1            Top"),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":let x=1\n",
                    ":let x=1                        1,1            Top",
                ),
                ("i", "-- INSERT --                    1,1            Top"),
                (
                    "\u{1b}",
                    "                                1,1            Top",
                ),
                ("j", "                                2,1            Top"),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":let x=1\n",
                    ":let x=1                        1,1            Top",
                ),
                (
                    "\u{c}",
                    "                                1,1            Top",
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":let x=1\n",
                    ":let x=1                        1,1            Top",
                ),
                (
                    ":redraw\n",
                    ":redraw                         1,1            Top",
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":let x=1\n",
                    ":let x=1                        1,1            Top",
                ),
                ("v", "-- VISUAL --          1         1,1            Top"),
                (
                    "\u{1b}",
                    "                                1,1            Top",
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":let x=1\n",
                    ":let x=1                        1,1            Top",
                ),
                (
                    "\u{5}",
                    ":let x=1                        2,1             6%",
                ),
                ("G", ":let x=1                        20,1           Bot"),
                ("gg", ":let x=1                        1,1            Top"),
            ],
        ),
        (
            ":set ls=2\n",
            &[
                (
                    ":let xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx=1\n",
                    ":let xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx=1",
                ),
                ("j", ":let xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":let xxxxxxxxxxxxxxxxx=1\n",
                    ":let xxxxxxxxxxxxxxxxx=1        1,1            Top",
                ),
                ("j", ":let xxxxxxxxxxxxxxxxx          2,1            Top"),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":let x=1\n",
                    ":let x=1                        1,1            Top",
                ),
                (
                    ":\u{1b}",
                    "                                1,1            Top",
                ),
                (
                    ":let y\u{7f}\u{7f}\u{7f}\u{7f}\u{7f}\u{7f}",
                    "                                1,1            Top",
                ),
            ],
        ),
        (
            ":set ls=0 sc\n",
            &[
                (
                    ":let x=1\n",
                    ":let x=1                        1,1            Top",
                ),
                ("2", ":let x=1              2         1,1            Top"),
                ("d", ":let x=1              2d        1,1            Top"),
            ],
        ),
    ];
    for (pre, steps) in cases {
        let keys: Vec<&str> = steps.iter().map(|s| s.0).collect();
        let got = rows_after_keys(&a20, pre, &keys, 1);
        for ((key, want), row) in steps.iter().zip(got) {
            assert_eq!(row[0], *want, "{pre:?} {key:?}");
        }
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn cmdheight_rows_hold_messages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6: a message (or the line typed) starts on the first row of 'cmdheight' and wraps over its rows,
    // the mode, the shown command and the ruler are on its last one; a hit-enter prompt only past the rows, or when the last row runs
    // into the shown command.
    let cases: &[(&str, Steps)] = &[
        (
            ":set ls=0\n",
            &[
                (
                    ":let xxxxxxxxxxxxxxxxxxxxxxx\u{1b}",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[(
                ":let xxxxxxxxxxxxxxx\u{1b}",
                &[
                    "a",
                    "a",
                    "                                1,1            Top",
                ],
            )],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":exe \"norm! :echo repeat('w',40)\"\n",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[(
                ":exe \"norm! :ec\"\n",
                &[
                    "a",
                    "a",
                    "                                1,1            Top",
                ],
            )],
        ),
        (
            ":set ls=2\n",
            &[(
                ":exe \"norm! :echo repeat('w',40)\"\n",
                &[
                    "a",
                    "[No Name] [+]                   1,1            Top",
                    "",
                ],
            )],
        ),
        (
            ":set ls=0\n",
            &[(
                "/xxxxxxxxxxxxxxxxxxxxxxxxxx\u{1b}",
                &[
                    "a",
                    "a",
                    "                                1,1            Top",
                ],
            )],
        ),
        (
            ":set ls=0 ch=2\n",
            &[
                (
                    ":echo repeat('x',35)\n",
                    &[
                        "a",
                        "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=2\n",
            &[
                (
                    ":echo repeat('x',60)\n",
                    &[
                        "a",
                        "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                        "xxxxxxxxxx                      1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                        "xxxxxxxxxx                      2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=2\n",
            &[
                (
                    ":echo repeat('x',75)\n",
                    &[
                        "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                        "xxxxxxxxxxxxxxxxxxxxxxxxx",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=2\n",
            &[(
                ":echo repeat('x',99)\n",
                &[
                    "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "Press ENTER or type command to continue",
                ],
            )],
        ),
        (
            ":set ls=0 ch=2\n",
            &[(
                ":echo repeat('x',101)\n",
                &[
                    "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                    "x",
                    "Press ENTER or type command to continue",
                ],
            )],
        ),
        (
            ":set ls=0 ch=2\n",
            &[
                ("/a\n", &["a", "/a", "              [2/20]"]),
                (
                    "G",
                    &[
                        "a",
                        "/a",
                        "              [2/20]            20,1           Bot",
                    ],
                ),
                ("n", &["a", "/a", "            W [1/20]"]),
                (
                    ":let x=1\n",
                    &[
                        "a",
                        ":let x=1",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        ":let x=1",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=3\n",
            &[
                (
                    ":echo repeat('x',35)\n",
                    &[
                        "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                        "",
                        "                                1,1            Top",
                    ],
                ),
                (
                    ":echo repeat('x',140)\n",
                    &[
                        "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                        "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                        "Press ENTER or type command to continue",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=2\n",
            &[
                (
                    ":echo \"a\\nb\"\n",
                    &[
                        "a",
                        "a",
                        "b                               1,1            Top",
                    ],
                ),
                (
                    ":echo \"a\\nb\\nc\"\n",
                    &["b", "c", "Press ENTER or type command to continue"],
                ),
            ],
        ),
    ];
    rows_as_recorded(cases);
}

type Steps<'a> = &'a [(&'a str, &'a [&'a str])];

/// Each case of `cases` (keys before, then keys and the last three rows Neovim showed after them at 50x6) over twenty lines `a`.
fn rows_as_recorded(cases: &[(&str, Steps)]) {
    rows_as_recorded_by(cases, rows_after_keys);
}

/// What `rows_after_keys` takes and returns: text, keys before, keys, rows.
type RowsFn = fn(&str, &str, &[&str], usize) -> Vec<Vec<String>>;

/// `rows_as_recorded`, the rows taken by `rows`.
fn rows_as_recorded_by(cases: &[(&str, Steps)], rows: RowsFn) {
    let a20 = ["a"; 20].join("\n");
    for (pre, steps) in cases {
        let keys: Vec<&str> = steps.iter().map(|s| s.0).collect();
        let got = rows(&a20, pre, &keys, 3);
        for ((key, want), rows) in steps.iter().zip(got) {
            // (The status line names the buffer: Neovim's has none. The colors of the matches are not compared.)
            let rows: Vec<String> = rows
                .iter()
                .map(|r| match r.strip_prefix("/nonexistent/rim-test") {
                    Some(rest) => format!("[No Name] [+]        {rest}"),
                    None => r.replace(['{', '}', '!'], ""),
                })
                .collect();
            assert_eq!(rows, *want, "{pre:?} {key:?}");
        }
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn a_typed_line_wider_than_the_command_line_scrolls_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6. A line that needs more rows than 'cmdheight' scrolled the screen (`msgsep` row above it):
    // the redraw clears it, a message after it waits, a search shows the rows of the line but the last one under the prompt. A line
    // typed at a hit-enter prompt (`:`, or `/` without 'incsearch') goes below the messages, which stay; what it writes goes below them.
    let cases: &[(&str, Steps)] = &[
        (
            ":set ls=0\n",
            &[
                (
                    ":let g:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx=1\n",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
                (
                    "k",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":let g:yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy=1\n",
                    &[
                        "a",
                        "a",
                        ":let g:yyyyyyyyyyyyyyyyyyyyyyyyy1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        ":let g:yyyyyyyyyyyyyyy          2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":let g:zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz=1\n",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
                (
                    "\u{c}",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=2\n",
            &[
                (
                    ":let g:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx=1\n",
                    &[
                        "a",
                        "[No Name] [+]                   1,1            Top",
                        "",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "[No Name] [+]                   2,1            Top",
                        "",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=2\n",
            &[
                (
                    ":let g:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx=1\n",
                    &[
                        "a",
                        ":let g:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                        "xxxxxxxxxxxxxxxxx=1             1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        ":let g:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx",
                        "xxxxxxxxxxxxxxxxx=1             2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=2\n",
            &[
                (
                    ":let g:zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz=1\n",
                    &[
                        "a",
                        "",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a\n",
                    &[
                        "",
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x",
                        "Press ENTER or type command to continue",
                    ],
                ),
                ("n", &["a", "a", "/x*x*x*x*...   [3/20]"]),
                ("n", &["a", "a", "/x*x*x*x*...   [4/20]"]),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a\n",
                    &["a", "a", "/x*x*x*x*...   [2/20]"],
                ),
                ("n", &["a", "a", "/x*x*x*x*...   [3/20]"]),
            ],
        ),
        (
            ":set ls=0 ch=2\n",
            &[
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a\n",
                    &[
                        "a",
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x...x*x*x*x*x*x*x",
                        "*x*a           [2/20]",
                    ],
                ),
                (
                    "n",
                    &[
                        "a",
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x...x*x*x*x*x*x*x",
                        "*x*a           [3/20]",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*ax*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*\n",
                    &[
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x",
                        "*x*x*x*x*x*ax*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*",
                        "Press ENTER or type command to continue",
                    ],
                ),
                ("n", &["a", "a", "/x*x*x*x*...   [3/20]"]),
            ],
        ),
        (
            ":set ls=0\n",
            &[(
                "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*ax*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*/e\n",
                &[
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x",
                    "*x*x*x*x*x*ax*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*",
                    "Press ENTER or type command to continue",
                ],
            )],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a\n",
                    &[
                        "",
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                3,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[(
                "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*\n",
                &["a", "a", "/x*x*x*x*...   [2/20]"],
            )],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo 1|/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a\n",
                    &["", "1", "Press ENTER or type command to continue"],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                3,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo 1|let g:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx=1\n",
                    &["", "1", "Press ENTER or type command to continue"],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=2\n",
            &[
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*ax*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*\n",
                    &[
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x",
                        "*x*x*x*x*x*ax*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "",
                        "                                3,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=2\n",
            &[(
                "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*ax*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*\n",
                &[
                    "*x*x*x*x*x*ax*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*",
                    "x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*",
                    "Press ENTER or type command to continue",
                ],
            )],
        ),
        (
            ":set ls=2\n",
            &[
                (
                    "/a\n",
                    &[
                        "a",
                        "[No Name] [+]                   2,1            Top",
                        "/a                             [2/20]",
                    ],
                ),
                (
                    "/b\n",
                    &[
                        "a",
                        "[No Name] [+]                   2,1            Top",
                        "E486: Pattern not found: b",
                    ],
                ),
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a\n",
                    &[
                        "",
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "n",
                    &[
                        "a",
                        "[No Name] [+]                   4,1            Top",
                        "/x*x*x*x*x*x*x*x*...a           [4/20]",
                    ],
                ),
                (
                    "n",
                    &[
                        "a",
                        "[No Name] [+]                   5,1             6%",
                        "/x*x*x*x*x*x*x*x*...a           [5/20]",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo \"a\\nb\"\n",
                    &["a", "b", "Press ENTER or type command to continue"],
                ),
                (":", &["a", "b", ":"]),
                ("let x=1", &["a", "b", ":let x=1"]),
                (
                    "\n",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo \"a\\nb\"\n",
                    &["a", "b", "Press ENTER or type command to continue"],
                ),
                (
                    ":let x=1\n",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo \"a\\nb\"\n",
                    &["a", "b", "Press ENTER or type command to continue"],
                ),
                (
                    ":echo 2\n",
                    &["b", "2", "Press ENTER or type command to continue"],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    "/b\n",
                    &[
                        "",
                        "E486: Pattern not found: b",
                        "Press ENTER or type command to continue",
                    ],
                ),
                ("/a", &["a", "a", "/a"]),
                ("\n", &["a", "a", "/a            [2/20]"]),
                ("n", &["a", "a", "/a            [3/20]"]),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    "/b\n",
                    &[
                        "",
                        "E486: Pattern not found: b",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a",
                    &[
                        "",
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x",
                        "*x*x*x*a",
                    ],
                ),
                (
                    "\n",
                    &[
                        "",
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x",
                        "Press ENTER or type command to continue",
                    ],
                ),
                ("n", &["a", "a", "/x*x*x*x*...   [3/20]"]),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    "/b\n",
                    &[
                        "",
                        "E486: Pattern not found: b",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    ":let x=\"yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy",
                    &[
                        "E486: Pattern not found: b",
                        ":let x=\"yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy",
                        "yyyyyyyy",
                    ],
                ),
                (
                    "\"\n",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=2\n",
            &[
                (
                    ":echo \"a\\nb\\nc\"\n",
                    &["b", "c", "Press ENTER or type command to continue"],
                ),
                (
                    ":let x=1\n",
                    &[
                        "a",
                        "",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 nois\n",
            &[
                (
                    "/b\n",
                    &[
                        "",
                        "E486: Pattern not found: b",
                        "Press ENTER or type command to continue",
                    ],
                ),
                ("/a", &["", "E486: Pattern not found: b", "/a"]),
                (
                    "\n",
                    &[
                        "",
                        "E486: Pattern not found: b",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                3,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 nois\n",
            &[
                (
                    "/b\n",
                    &[
                        "",
                        "E486: Pattern not found: b",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a",
                    &[
                        "E486: Pattern not found: b",
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x",
                        "*x*x*x*a",
                    ],
                ),
                (
                    "\n",
                    &[
                        "E486: Pattern not found: b",
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                3,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 nois\n",
            &[
                (
                    "/b\n",
                    &[
                        "",
                        "E486: Pattern not found: b",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "/c\n",
                    &[
                        "E486: Pattern not found: b",
                        "E486: Pattern not found: c",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":let x=\"yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy",
                    &[
                        "",
                        ":let x=\"yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy",
                        "yyyyyyyy",
                    ],
                ),
                (
                    "\"\n",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[(
                "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a",
                &[
                    "",
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x",
                    "*x*x*x*a",
                ],
            )],
        ),
        (
            ":set ls=0 ch=2\n",
            &[(
                ":let x=\"yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy",
                &[
                    ":let x=\"yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy",
                    "yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy",
                    "yyyyyyyy",
                ],
            )],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo \"a\\nb\"\n",
                    &["a", "b", "Press ENTER or type command to continue"],
                ),
                (":", &["a", "b", ":"]),
                (
                    "\u{1b}",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
    ];
    rows_as_recorded(cases);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn messages_of_a_command_line_and_its_keys_wait_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6: an empty `:echo` starts a row the next message goes on, `:redraw` asks for no prompt
    // (`need_wait_return = false`), the messages of a command line typed by `:normal` are below each other with the ones after it
    // (`msg_didout |= save_msg_didout`).
    let cases: &[(&str, Steps)] = &[
        (
            ":set ls=0\n",
            &[
                (
                    ":echo repeat('w',30)|echo ''\n",
                    &[
                        "wwwwwwwwwwwwwwwwwwwwwwwwwwwwww",
                        "",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo repeat('w',30)|echo 'x'\n",
                    &[
                        "wwwwwwwwwwwwwwwwwwwwwwwwwwwwww",
                        "x",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo repeat('w',30)|redraw\n",
                    &[
                        "a",
                        "a",
                        "wwwwwwwwwwwwwwwwwwwwwwwwwwwwww  1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "wwwwwwwwwwwwwwwwwwwwww          2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo repeat('w',30)|redraw|echo 'x'\n",
                    &[
                        "a",
                        "a",
                        "x                               1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "x                               2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo repeat('w',10)|echon repeat('v',20)\n",
                    &[
                        "",
                        "wwwwwwwwwwvvvvvvvvvvvvvvvvvvvv",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":exe \"norm! :echo repeat('w',30)\\r\"|echo ''\n",
                    &[
                        "wwwwwwwwwwwwwwwwwwwwwwwwwwwwww",
                        "",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo repeat('w',30)|echo \"\"|echo 'y'\n",
                    &[
                        "wwwwwwwwwwwwwwwwwwwwwwwwwwwwww",
                        "y",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[(
                ":call feedkeys('j')|echo repeat('w',30)\n",
                &[
                    "a",
                    "a",
                    "                                2,1            Top",
                ],
            )],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":exe \"norm! :echo repeat('w',30)\\r\"\n",
                    &[
                        "",
                        "wwwwwwwwwwwwwwwwwwwwwwwwwwwwww",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":exe \"norm! :echo repeat('w',30)\\r\"|echo 'z'\n",
                    &[
                        "wwwwwwwwwwwwwwwwwwwwwwwwwwwwww",
                        "z",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":exe \"norm! :echo 'q'\\r\"|echo 'z'\n",
                    &["q", "z", "Press ENTER or type command to continue"],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo 'q'|exe \"norm! :echo 'r'\\r\"|echo 'z'\n",
                    &["r", "z", "Press ENTER or type command to continue"],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":exe \"norm! :echo 'q'\\r\"\n",
                    &[
                        "a",
                        "a",
                        "q                               1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "q                               2,1            Top",
                    ],
                ),
            ],
        ),
    ];
    rows_as_recorded(cases);
}

/// `rows_after_keys` for keys a command reads while it runs (`input()`, `Ctrl+R =`): the rows after each step, drawn while the editor
/// waits for the key after it.
fn rows_while_reading(text: &str, pre: &str, steps: &[&str], rows: usize) -> Vec<Vec<String>> {
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let mut e = ed(text);
    e.command("set nonu nornu ru sc");
    e.frame(50, 6);
    feed(&mut e, pre);
    e.frame(50, 6);
    // `None`: the screen is taken there.
    let queue: Rc<RefCell<VecDeque<Option<KeyEvent>>>> = Rc::new(RefCell::new(VecDeque::new()));
    for s in steps {
        queue.borrow_mut().extend(s.chars().map(|c| {
            Some(match c {
                '\x1b' => KeyCode::Escape.into(),
                '\n' => KeyCode::Enter.into(),
                '\x7f' => KeyCode::Backspace.into(),
                '\x01'..='\x1a' => char_key(c),
                c => KeyCode::Char(c).into(),
            })
        }));
        queue.borrow_mut().push_back(None);
    }
    let shots: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let snap = move |e: &mut Editor| -> Vec<String> {
        let r = screen(&e.frame(50, 6));
        r[6 - rows..]
            .iter()
            .map(|x| x.trim_end().to_string())
            .collect()
    };
    let (q, sh) = (queue.clone(), shots.clone());
    e.key_reader = Some(Box::new(move |e, _, peek| {
        loop {
            let front = q.borrow().front().copied();
            match front {
                Some(Some(k)) => {
                    if !peek {
                        q.borrow_mut().pop_front();
                    }
                    return Some(k);
                }
                Some(None) if !peek => {
                    q.borrow_mut().pop_front();
                    let r = snap(e);
                    sh.borrow_mut().push(r);
                }
                _ => return None,
            }
        }
    }));
    loop {
        let item = queue.borrow_mut().pop_front();
        match item {
            Some(Some(k)) => {
                e.key(k);
            }
            Some(None) => {
                let r = screen(&e.frame(50, 6));
                shots.borrow_mut().push(
                    r[6 - rows..]
                        .iter()
                        .map(|x| x.trim_end().to_string())
                        .collect(),
                );
            }
            None => break,
        }
    }
    e.key_reader = None;
    shots.take()
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn messages_with_cmdheight_0_rightleft_and_input_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`). With 'cmdheight' 0 `msg_start` scrolls the screen up: a message waits
    // for a key below the line typed (a blank row for a key, the last row of a line of more rows), and `messaging()` is false (no echo of
    // a search, no "fewer lines"); a line of more rows has its first row blank. At a hit-enter prompt `k`, `u` do nothing, `j` only once
    // the messages fill the screen. 'rightleftcmd' writes each row of the line from the right. A line typed in `input()` asks for no
    // prompt. A message that ran into the shown command keeps the prompt for the rest of the command line (`need_wait_return`).
    let cases: &[(&str, Steps)] = &[
        (
            ":set ls=0 ch=0\n",
            &[
                (
                    ":let g:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx=1\n",
                    &["a", "a", "a"],
                ),
                ("j", &["a", "a", "a"]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            &[
                (
                    ":echo \"a\\nb\"\n",
                    &["a", "b", "Press ENTER or type command to continue"],
                ),
                (":", &["a", "b", ":"]),
                ("let x=1", &["a", "b", ":let x=1"]),
                ("\n", &["a", "a", "a"]),
                ("j", &["a", "a", "a"]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            &[
                (
                    ":echo \"a\\nb\"\n",
                    &["a", "b", "Press ENTER or type command to continue"],
                ),
                (
                    ":echo 2\n",
                    &[":echo 2", "2", "Press ENTER or type command to continue"],
                ),
                (
                    "j",
                    &[":echo 2", "2", "Press ENTER or type command to continue"],
                ),
                ("\n", &["a", "a", "a"]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            &[
                (
                    ":echo \"a\\nb\"\n",
                    &["a", "b", "Press ENTER or type command to continue"],
                ),
                ("k", &["a", "b", "Press ENTER or type command to continue"]),
                ("j", &["a", "a", "a"]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            &[
                (
                    "/b\n",
                    &[
                        "/b",
                        "E486: Pattern not found: b",
                        "Press ENTER or type command to continue",
                    ],
                ),
                ("/a", &["a", "a", "/a"]),
                ("\n", &["a", "a", "a"]),
                ("n", &["a", "a", "a"]),
                ("3dd", &["a", "a", "a"]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            &[
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a",
                    &["", "", "*x*x*x*a"],
                ),
                ("\n", &["a", "a", "a"]),
                ("n", &["a", "a", "a"]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            &[
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*ab\n",
                    &[
                        "E486: Pattern not found: x*x*x*x*x*x*x*x*x*x*x*x*x",
                        "*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*ab",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "E486: Pattern not found: x*x*x*x*x*x*x*x*x*x*x*x*x",
                        "*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*ab",
                        "Press ENTER or type command to continue",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            &[
                (
                    ":echo 1|let g:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx=1\n",
                    &["", "1", "Press ENTER or type command to continue"],
                ),
                ("j", &["a", "a", "a"]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            &[
                (
                    ":echo 'q'\n",
                    &[":echo 'q'", "q", "Press ENTER or type command to continue"],
                ),
                (
                    ":echo repeat('z',60)\n",
                    &[
                        "zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz",
                        "zzzzzzzzzz",
                        "Press ENTER or type command to continue",
                    ],
                ),
                ("\n", &["a", "a", "a"]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            &[
                (":let x=1\n", &["a", "a", "a"]),
                (":echo\n", &["a", "a", "a"]),
                (":echon 'abc'\n", &["a", "a", "a"]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            &[
                (
                    ":echoerr 'e'\n",
                    &[
                        ":echoerr 'e'",
                        "e",
                        "Press ENTER or type command to continue",
                    ],
                ),
                ("\n", &["a", "a", "a"]),
            ],
        ),
        (
            ":set ls=0 ch=0 nois\n",
            &[
                (
                    "/b\n",
                    &[
                        "/b",
                        "E486: Pattern not found: b",
                        "Press ENTER or type command to continue",
                    ],
                ),
                ("/a", &["/b", "E486: Pattern not found: b", "/a"]),
                ("\n", &["a", "a", "a"]),
                ("j", &["a", "a", "a"]),
            ],
        ),
        (
            ":set ls=2 ch=0\n",
            &[
                (
                    "/a\n",
                    &[
                        "a",
                        "a",
                        "[No Name] [+]                   2,1            Top",
                    ],
                ),
                (
                    "/b\n",
                    &[
                        "/b",
                        "E486: Pattern not found: b",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "[No Name] [+]                   3,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo \"a\\nb\"\n",
                    &["a", "b", "Press ENTER or type command to continue"],
                ),
                ("k", &["a", "b", "Press ENTER or type command to continue"]),
                ("u", &["a", "b", "Press ENTER or type command to continue"]),
                (
                    "\n",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 rl\n",
            &[
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a\n",
                    &[
                        "",
                        "a*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "n",
                    &[
                        "                                                 a",
                        "                                                 a",
                        "...*x*x*x*x/   [20/3]",
                    ],
                ),
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a",
                    &[
                        "",
                        "x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x/",
                        "                                          a*x*x*x*",
                    ],
                ),
                (
                    "\n",
                    &[
                        "",
                        "a*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "n",
                    &[
                        "                                                 a",
                        "                                                 a",
                        "...*x*x*x*x/   [20/5]",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 rl rlc=\n",
            &[
                (
                    "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a\n",
                    &[
                        "",
                        "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "n",
                    &[
                        "                                                 a",
                        "                                                 a",
                        "/x*x*x*x*...   [3/20]",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (":echo \"a\\nb\"|let g:v=input('> ')\n", &["a", "b", ">"]),
                ("xyz", &["a", "b", "> xyz"]),
                (
                    "\n",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo \"a\\nb\"\n",
                    &["a", "b", "Press ENTER or type command to continue"],
                ),
                (":let g:v=input('> ')\n", &["a", "b", ">"]),
                ("\u{12}=", &["a", "b", "="]),
                ("repeat('q',60)", &["a", "b", "=repeat('q',60)"]),
                (
                    "\n",
                    &[
                        "b",
                        "> qqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq",
                        "qqqqqqqqqqqq",
                    ],
                ),
                (
                    "\n",
                    &[
                        "a",
                        "a",
                        "                                1,1            Top",
                    ],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo \"a\\nb\"\n",
                    &["a", "b", "Press ENTER or type command to continue"],
                ),
                (":", &["a", "b", ":"]),
                ("\u{12}=", &["a", "b", "="]),
                ("1+1", &["a", "b", "=1+1"]),
                ("\n", &["a", "b", ":2"]),
                (
                    "\n",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":echo repeat('w',45)|exe \"norm! :echo 'x'\\r\"\n",
                    &["", "x", "Press ENTER or type command to continue"],
                ),
                (
                    "j",
                    &[
                        "a",
                        "a",
                        "                                2,1            Top",
                    ],
                ),
            ],
        ),
    ];
    rows_as_recorded_by(cases, rows_while_reading);
    // `:redir` of a search line that scrolled the screen gets the pattern padded to all the columns of its rows (`msg_scrolled`); with
    // 'cmdheight' 0 on a screen the first message starts with its line break (`msg_use_printf()` is false).
    let x30 = "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a";
    let x28 = "/x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*x*a";
    let (p30, p28) = (
        format!("{x30}{}", " ".repeat(98 - x30.len())),
        format!("{x28}{}", " ".repeat(98 - x28.len())),
    );
    let (c30, c28) = (
        format!("{x30}{}[2/20]", " ".repeat(92 - x30.len())),
        format!("{x28}{}[2/20]", " ".repeat(92 - x28.len())),
    );
    let short = |n: u8| {
        format!("/x*x*x*x*...         \n\n/x*x*x*x*...   [{n}/20]\n/x*x*x*x*...   [{n}/20]\n")
    };
    let a20 = ["a"; 20].join("\n");
    for (pre, keys, want) in [
        (
            "set ls=0",
            vec![format!("{x30}\n"), "n".into(), "n".into()],
            format!("\n{p30}\n\n{c30}\n{}{}", short(3), short(4)),
        ),
        (
            "set ls=0",
            vec!["/b\n".into(), format!("{x28}\n"), "n".into()],
            format!(
                "\n/b                  \n\nE486: Pattern not found: b\n{p28}\n\n{c28}\n{}",
                short(3)
            ),
        ),
        (
            "set ls=0 ch=0",
            vec!["/a\n".into(), "/b\n".into(), "\n".into(), "3dd".into()],
            "\nE486: Pattern not found: b\n".into(),
        ),
    ] {
        let mut e = ed(&a20);
        e.command(pre);
        e.frame(50, 6);
        feed(&mut e, ":redir => g:r\n");
        e.frame(50, 6);
        for k in &keys {
            feed(&mut e, k);
            e.frame(50, 6);
        }
        feed(&mut e, ":redir END\n");
        assert_eq!(e.eval_text("g:r").unwrap(), want, "{pre:?} {keys:?}");
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn long_typed_lines_and_insert_messages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`). With 'cmdheight' 0 a typed line of 3+ rows leaves the row `msg_scroll_up`
    // cleared and the rest of the line above a message; a search that does not match pages the message (`-- More --`). In Insert mode a
    // message of a `Ctrl+O` command (or a `<C-r>=` expression error) stays on the row without the mode, ruler or shown command, until a
    // key (or the 3 s wait) replaces it with the mode; the `=` line stays above the error; Esc at a hit-enter prompt goes back to the
    // typeahead and still leaves Insert mode.
    let press = "Press ENTER or type command to continue".to_string();
    let ins = "-- INSERT --                    1,1            Top".to_string();
    let ins2 = "-- INSERT --                    1,2            Top".to_string();
    let ruler = "                                1,1            Top".to_string();
    let ruler2 = "                                2,1            Top".to_string();
    let z120 = "z".repeat(120);
    let z200 = "z".repeat(200);
    let p60 = format!("{}a", "x*".repeat(60));
    let p60b = format!("{}b", "x*".repeat(60));
    let chunk = |s: &str, i: usize| -> String { s.chars().skip(i * 50).take(50).collect() };
    let e486b = format!("E486: Pattern not found: {p60b}");
    let e121 = "E121: Undefined variable: foo".to_string();
    let e121x = format!("E121: Undefined variable: {}", "x".repeat(60));
    let longexpr = format!("\x12={}\n", "x".repeat(60));
    let longc = format!(":{}", "z".repeat(60));
    type Expected = Vec<String>;
    type Case<'a> = (&'a str, Vec<(String, Expected)>);
    let cases: Vec<Case> = vec![
        (
            ":set ls=0 ch=0\n",
            vec![
                (
                    format!(":let g:{z120}=1\n"),
                    vec!["a".into(), "a".into(), "a".into()],
                ),
                (
                    ":echo 'm'\n".into(),
                    vec![":echo 'm'".into(), "m".into(), press.clone()],
                ),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                (
                    format!(":let g:{z120}=1|echo 'm'\n"),
                    vec!["".into(), "m".into(), press.clone()],
                ),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                (
                    format!(":let g:{z120}=foo\n"),
                    vec!["".into(), e121.clone(), press.clone()],
                ),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                (
                    format!(":let g:{z200}=1\n"),
                    vec!["a".into(), "a".into(), "a".into()],
                ),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                (
                    format!("/{p60}\n"),
                    vec!["a".into(), "a".into(), "a".into()],
                ),
                ("n".into(), vec!["a".into(), "a".into(), "a".into()]),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                (
                    format!("/{p60b}\n"),
                    vec![chunk(&e486b, 0), chunk(&e486b, 1), "-- More --".into()],
                ),
                (
                    "j".into(),
                    vec![chunk(&e486b, 1), chunk(&e486b, 2), press.clone()],
                ),
                (
                    "j".into(),
                    vec![chunk(&e486b, 1), chunk(&e486b, 2), press.clone()],
                ),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                (
                    format!("/{p60}\n"),
                    vec!["a".into(), "a".into(), "a".into()],
                ),
                (
                    ":echo 'm'\n".into(),
                    vec![":echo 'm'".into(), "m".into(), press.clone()],
                ),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                (
                    ":echo \"a\\nb\"\n".into(),
                    vec!["a".into(), "b".into(), press.clone()],
                ),
                (
                    format!(":let g:{z120}=1\n"),
                    vec!["a".into(), "a".into(), "a".into()],
                ),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                (
                    ":echo \"a\\nb\"\n".into(),
                    vec!["a".into(), "b".into(), press.clone()],
                ),
                (
                    format!("/{p60}"),
                    vec![
                        "".into(),
                        chunk(&format!("/{p60}"), 1),
                        chunk(&format!("/{p60}"), 2),
                    ],
                ),
                ("\n".into(), vec!["a".into(), "a".into(), "a".into()]),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                (
                    ":echo repeat('x',120)\n".into(),
                    vec![
                        chunk(&"x".repeat(120), 0),
                        chunk(&"x".repeat(120), 2),
                        press.clone(),
                    ],
                ),
                (
                    "j".into(),
                    vec![
                        chunk(&"x".repeat(120), 0),
                        chunk(&"x".repeat(120), 2),
                        press.clone(),
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                (
                    format!(":let g:{z200}=1\n"),
                    vec!["a".into(), "a".into(), ruler.clone()],
                ),
                (
                    ":echo 'm'\n".into(),
                    vec!["a".into(), "a".into(), format!("m{}", &ruler[1..])],
                ),
                (
                    "j".into(),
                    vec!["a".into(), "a".into(), format!("m{}", &ruler2[1..])],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                (
                    format!("/{p60}\n"),
                    vec![
                        format!("/{p60}").chars().take(50).collect(),
                        format!("/{p60}").chars().skip(50).take(50).collect(),
                        press.clone(),
                    ],
                ),
                (
                    "n".into(),
                    vec!["a".into(), "a".into(), "/x*x*x*x*...   [3/20]".into()],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                (
                    format!("/{p60b}\n"),
                    vec![chunk(&e486b, 1), chunk(&e486b, 2), press.clone()],
                ),
                ("j".into(), vec!["a".into(), "a".into(), ruler2.clone()]),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                (
                    ":echo \"a\\nb\"\n".into(),
                    vec!["a".into(), "b".into(), press.clone()],
                ),
                ("j".into(), vec!["a".into(), "a".into(), ruler2.clone()]),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    "\u{f}:echo 'x'\n".into(),
                    vec!["a".into(), "a".into(), "x".into()],
                ),
                ("z".into(), vec!["a".into(), "a".into(), ins2.clone()]),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), ruler.clone()]),
                ("j".into(), vec!["a".into(), "a".into(), ruler2.clone()]),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    "\u{f}:echo 'x'\n".into(),
                    vec!["a".into(), "a".into(), "x".into()],
                ),
                (
                    "\u{f}:echo 'y'\n".into(),
                    vec!["a".into(), "a".into(), "y".into()],
                ),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), ruler.clone()]),
                ("j".into(), vec!["a".into(), "a".into(), ruler2.clone()]),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    "\u{f}:echo \"a\\nb\"\n".into(),
                    vec!["a".into(), "b".into(), press.clone()],
                ),
                ("z".into(), vec!["a".into(), "a".into(), ins2.clone()]),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), ruler.clone()]),
                ("j".into(), vec!["a".into(), "a".into(), ruler2.clone()]),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    "\u{f}:echo repeat('x',45)\n".into(),
                    vec!["".into(), "x".repeat(45), press.clone()],
                ),
                ("z".into(), vec!["a".into(), "a".into(), ins2.clone()]),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                ("x".into(), vec!["a".into(), "a".into(), ins2.clone()]),
                (
                    "\u{f}u".into(),
                    vec!["a".into(), "a".into(), "1 change;...econd ago".into()],
                ),
                ("z".into(), vec!["a".into(), "a".into(), ins2.clone()]),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), ruler.clone()]),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    "\u{12}=foo\n".into(),
                    vec!["=foo".into(), e121.clone(), press.clone()],
                ),
                ("z".into(), vec!["a".into(), "a".into(), ins2.clone()]),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), ruler.clone()]),
                ("j".into(), vec!["a".into(), "a".into(), ruler2.clone()]),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    "\u{12}=foo\n".into(),
                    vec!["=foo".into(), e121.clone(), press.clone()],
                ),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), ruler.clone()]),
                ("j".into(), vec!["a".into(), "a".into(), ruler2.clone()]),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    longexpr.clone(),
                    vec![chunk(&e121x, 0), chunk(&e121x, 1), press.clone()],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    "\u{f}:echoerr 'e'\n".into(),
                    vec!["a".into(), "a".into(), "e".into()],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    "\u{f}:zzz\n".into(),
                    vec![
                        "".into(),
                        "E492: Not an editor command: zzz".into(),
                        press.clone(),
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    "\u{f}:let x=1\n".into(),
                    vec!["a".into(), "a".into(), ins.clone()],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    "\u{12}=1+1\n".into(),
                    vec!["a".into(), "a".into(), ins2.clone()],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    "\u{f}:echo 1\n".into(),
                    vec!["a".into(), "a".into(), "1".into()],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                (
                    format!("\x0f:{}1\n", longc),
                    vec![
                        chunk(&format!("E492: Not an editor command: {}1", &longc[1..]), 0),
                        chunk(&format!("E492: Not an editor command: {}1", &longc[1..]), 1),
                        press.clone(),
                    ],
                ),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), "a".into()]),
                (
                    "\u{f}:echo 'x'\n".into(),
                    vec![":echo 'x'".into(), "x".into(), press.clone()],
                ),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), "a".into()]),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), "a".into()]),
                (
                    "\u{f}:echoerr 'e'\n".into(),
                    vec![":echoerr 'e'".into(), "e".into(), press.clone()],
                ),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), "a".into()]),
                (
                    "\u{12}=foo\n".into(),
                    vec!["=foo".into(), e121.clone(), press.clone()],
                ),
                ("z".into(), vec!["a".into(), "a".into(), "a".into()]),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), "a".into()]),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), "a".into()]),
                ("x".into(), vec!["a".into(), "a".into(), "a".into()]),
                ("\u{f}u".into(), vec!["a".into(), "a".into(), "a".into()]),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), "a".into()]),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), "a".into()]),
                (
                    "\u{f}:echo 'x'\n".into(),
                    vec![":echo 'x'".into(), "x".into(), press.clone()],
                ),
                ("a".into(), vec!["a".into(), "a".into(), "a".into()]),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), "a".into()]),
                ("j".into(), vec!["a".into(), "a".into(), "a".into()]),
            ],
        ),
        (
            ":set ls=0 ch=0\n",
            vec![
                ("i".into(), vec!["a".into(), "a".into(), "a".into()]),
                (
                    longexpr.clone(),
                    vec![
                        chunk(&format!("E121: Undefined variable: {}", "x".repeat(60)), 0),
                        chunk(&format!("E121: Undefined variable: {}", "x".repeat(60)), 1),
                        press.clone(),
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                (
                    ":echo 'x'\n".into(),
                    vec!["a".into(), "a".into(), format!("x{}", &ruler[1..])],
                ),
                ("i".into(), vec!["a".into(), "a".into(), ins.clone()]),
                ("z".into(), vec!["a".into(), "a".into(), ins2.clone()]),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), ruler.clone()]),
                ("j".into(), vec!["a".into(), "a".into(), ruler2.clone()]),
            ],
        ),
        (
            ":set ls=0\n",
            vec![
                (
                    ":echo 'x'\n".into(),
                    vec!["a".into(), "a".into(), format!("x{}", &ruler[1..])],
                ),
                (
                    "v".into(),
                    vec![
                        "a".into(),
                        "a".into(),
                        "-- VISUAL --          1         1,1            Top".into(),
                    ],
                ),
                ("\u{1b}".into(), vec!["a".into(), "a".into(), ruler.clone()]),
            ],
        ),
    ];
    let a20 = ["a"; 20].join("\n");
    let norm = |r: String| -> String {
        let r = match r.strip_prefix("/nonexistent/rim-test") {
            Some(rest) => format!("[No Name] [+]        {rest}"),
            None => r.replace(['{', '}', '!'], ""),
        };
        r.replace("econd ago", "ago").replace("conds ago", "ago")
    };
    for (ci, (pre, steps)) in cases.iter().enumerate() {
        let keys: Vec<&str> = steps.iter().map(|s| s.0.as_str()).collect();
        let got = rows_after_keys(&a20, pre, &keys, 3);
        for (si, ((key, want), rows)) in steps.iter().zip(got).enumerate() {
            let rows: Vec<String> = rows.into_iter().map(norm).collect();
            let want: Vec<String> = want.iter().cloned().map(norm).collect();
            assert_eq!(rows, want, "case {ci} step {si} {pre:?} {key:?}");
        }
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn message_header_pager_prompt_and_print_rows_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): the error header of an option's warning is drawn at once, in
    // WarningMsg for the source and LineNr for its line, before the error.
    let a20 = ["a"; 20].join("\n");
    for (fun, want) in [
        (
            "set winhl=a:b:c",
            [
                "",
                "Error in function F:",
                "line    1:",
                "E5248: Invalid character in group name",
                "E474: Invalid argument: winhl=a:b:c",
                "Press ENTER or type command to continue",
            ],
        ),
        (
            "set winhl=a:b:c\n  echo 'z'",
            [
                "Error in function F:",
                "line    1:",
                "E5248: Invalid character in group name",
                "E474: Invalid argument: winhl=a:b:c",
                "z",
                "Press ENTER or type command to continue",
            ],
        ),
        (
            "let x = undef",
            [
                "a",
                "",
                "Error in function F:",
                "line    1:",
                "E121: Undefined variable: undef",
                "Press ENTER or type command to continue",
            ],
        ),
    ] {
        let mut e = ed(&a20);
        e.command("set ls=0 nonu nornu ru sc");
        e.command(&format!(
            "execute \"function! F()\\n  {fun}\\nendfunction\""
        ));
        e.set_size(50, 6);
        e.frame(50, 6);
        feed(&mut e, ":call F()\n");
        let rows = screen(&e.frame(50, 6));
        assert_eq!(rows, want, "{fun:?}");
    }
    // At 30 columns the hit-enter prompt of the last page of the pager wraps as the message does, and the last page keeps only
    // the rows that fit above it.
    let msg = ":echo \"L1\\nL2\\nL3\\nL4\\nL5\\nL6\\nL7\\nL8\\nL9\"\n";
    let press = ["Press ENTER or type command to", " continue"];
    let cases = [
        (msg, vec!["L1", "L2", "L3", "L4", "L5", "-- More --"]),
        (" ", vec!["L6", "L7", "L8", "L9", press[0], press[1]]),
        (
            " ",
            vec!["a", "a", "a", "a", "a", "               1,1         Top"],
        ),
    ];
    let mut e = ed(&a20);
    e.command("set ls=0 nonu nornu ru sc");
    e.set_size(30, 6);
    e.frame(30, 6);
    for (i, (k, want)) in cases.into_iter().enumerate() {
        feed(&mut e, k);
        let rows = screen(&e.frame(30, 6));
        assert_eq!(rows, want, "step {i}");
    }
    // `:p` prints every line of the range, the last page with the prompt; `:g` keeps the typed command above its output and pages it.
    let lines = (1..=20)
        .map(|i| format!("line {i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let cases: &[(&str, Steps)] = &[
        (
            ":set ls=0\n",
            &[
                (
                    ":2,4p\n",
                    &[
                        "line 1",
                        "",
                        "line 2",
                        "line 3",
                        "line 4",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    "j",
                    &[
                        "line 1",
                        "line 2",
                        "line 3",
                        "line 4",
                        "line 5",
                        "                                5,1            Top",
                    ],
                ),
            ],
        ),
        (
            ":set ls=0\n",
            &[(
                ":2,4num\n",
                &[
                    "line 1",
                    "",
                    "  2 line 2",
                    "  3 line 3",
                    "  4 line 4",
                    "Press ENTER or type command to continue",
                ],
            )],
        ),
        (
            ":set ls=0\n",
            &[
                (
                    ":g/line 1/p\n",
                    &[
                        ":g/line 1/p",
                        "line 1",
                        "line 10",
                        "line 11",
                        "line 12",
                        "-- More --",
                    ],
                ),
                (
                    "\n",
                    &[
                        "line 1",
                        "line 10",
                        "line 11",
                        "line 12",
                        "line 13",
                        "-- More --",
                    ],
                ),
                (
                    " ",
                    &[
                        "line 14",
                        "line 15",
                        "line 16",
                        "line 17",
                        "line 18",
                        "-- More --",
                    ],
                ),
                (
                    " ",
                    &[
                        "line 15",
                        "line 16",
                        "line 17",
                        "line 18",
                        "line 19",
                        "Press ENTER or type command to continue",
                    ],
                ),
                (
                    " ",
                    &[
                        "line 16",
                        "line 17",
                        "line 18",
                        "line 19",
                        "line 20",
                        "                                19,1           Bot",
                    ],
                ),
            ],
        ),
    ];
    for (pre, steps) in cases {
        let keys: Vec<&str> = steps.iter().map(|s| s.0).collect();
        let mut e = ed(&lines);
        e.command("set nonu nornu ru sc");
        e.frame(50, 6);
        feed(&mut e, pre);
        e.frame(50, 6);
        for ((key, want), _) in steps.iter().zip(keys) {
            feed(&mut e, key);
            let got: Vec<String> = screen(&e.frame(50, 6))
                .iter()
                .map(|r: &String| r.replace(['{', '}', '!'], ""))
                .collect();
            assert_eq!(got, *want, "{pre:?} {key:?}");
        }
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn a_typeahead_search_at_hit_enter_keeps_the_message_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): keys typed ahead of the redraw of a hit-enter prompt leave its
    // message on the screen; the search runs, and the next key redraws.
    let a20 = ["a"; 20].join("\n");
    let press = "Press ENTER or type command to continue";
    let mut e = ed(&a20);
    e.command("set ls=0 nonu nornu ru sc");
    e.set_size(50, 6);
    e.frame(50, 6);
    feed(&mut e, ":echo \"a\\nb\"\n");
    let norm = |r: Vec<String>| -> Vec<String> {
        r.iter().map(|x| x.replace(['{', '}', '!'], "")).collect()
    };
    assert_eq!(
        norm(screen(&e.frame(50, 6))),
        ["a", "a", "", "a", "b", press]
    );
    feed(&mut e, "/a\n");
    assert_eq!(
        norm(screen(&e.frame(50, 6))),
        ["a", "a", "", "a", "b", press]
    );
    feed(&mut e, "j");
    assert_eq!(
        norm(screen(&e.frame(50, 6))),
        [
            "a",
            "a",
            "a",
            "a",
            "a",
            "                                3,1            Top"
        ]
    );
    feed(&mut e, "n");
    assert_eq!(
        norm(screen(&e.frame(50, 6))),
        ["a", "a", "a", "a", "a", "/a            [4/20]"]
    );
    // A failing search keeps the old message above the new error.
    let mut e = ed(&a20);
    e.command("set ls=0 nonu nornu ru sc");
    e.set_size(50, 6);
    e.frame(50, 6);
    feed(&mut e, ":echo \"a\\nb\"\n");
    e.frame(50, 6);
    feed(&mut e, "/zz\n");
    assert_eq!(
        norm(screen(&e.frame(50, 6))),
        ["a", "", "a", "b", "E486: Pattern not found: zz", press]
    );
}

/// `more_rows`: `cmd` typed at 50x6, and each key the `-- More --` prompt asks for taken from `keys` while the screen is drawn (the rows
/// and cursor line before each key are recorded); then the screen after the command and after each key left (`:echo` ends with the
/// hit-enter prompt). A key the command did not read was fed after it, as `feed` does.
type MoreShot = (Vec<String>, usize);
type MoreCase<'a> = (
    &'a str,
    &'a str,
    &'a [&'a str],
    &'a [(&'a [&'a str], Option<usize>)],
);

fn more_rows(text: &str, cmd: &str, keys: &[&str]) -> Vec<MoreShot> {
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    fn key_of(c: char) -> KeyEvent {
        match c {
            '\x1b' => KeyCode::Escape.into(),
            '\n' => KeyCode::Enter.into(),
            '\x7f' => KeyCode::Backspace.into(),
            '\x01'..='\x1a' | '\x1e' => char_key(c),
            c => KeyCode::Char(c).into(),
        }
    }
    fn snap(e: &mut Editor) -> (Vec<String>, usize) {
        let rows = screen(&e.frame(50, 6));
        (
            rows.iter()
                .map(|r| r.replace(['{', '}', '!'], ""))
                .collect(),
            e.win.line + 1,
        )
    }
    let mut e = ed(text);
    e.command("set ls=0 nonu nornu ru sc");
    e.frame(50, 6);
    let queue: Rc<RefCell<VecDeque<KeyEvent>>> = Rc::new(RefCell::new(
        keys.iter().flat_map(|s| s.chars()).map(key_of).collect(),
    ));
    let shots: Rc<RefCell<Vec<MoreShot>>> = Rc::default();
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, sh, p) = (queue.clone(), shots.clone(), prev.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(snap(e));
        }
        got.or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in cmd.chars() {
        e.key(key_of(c));
    }
    shots.borrow_mut().push(snap(&mut e));
    while let Some(k) = queue.borrow_mut().pop_front() {
        e.key(k);
        shots.borrow_mut().push(snap(&mut e));
    }
    e.key_reader = prev.borrow_mut().take();
    shots.take()
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn colon_at_more_starts_a_command_line_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:` at `-- More --` acts like `q` (`got_int`) but keeps the `:` in
    // the typeahead (`typeahead_noflush`), `cmdline_row = Rows - 1` and `skip_redraw`: the message stays above a command line on the
    // bottom row, and the command it runs writes below it (`:g/a/p`, `:`, `echo 'x'<CR>`, `q`).
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    fn key_of(c: char) -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    }
    let text = (1..=20)
        .map(|i| format!("a{i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let mut e = ed(&text);
    e.command("set ls=0 nonu nornu ru sc");
    e.frame(50, 6);
    let keys: Vec<char> = ":echo 'x'\nq".chars().collect();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new(keys.into()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p) = (queue.clone(), prev.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":g/a/p\n".chars() {
        e.key(key_of(c));
    }
    let rows = |e: &mut Editor| {
        screen(&e.frame(50, 6))
            .into_iter()
            .map(|r| r.replace(['{', '}', '!'], ""))
            .collect::<Vec<_>>()
    };
    // The `:` at `-- More --` left the message and started a command line on the last row.
    assert_eq!(rows(&mut e), [":g/a/p", "a1", "a2", "a3", "a4", ":"]);
    for c in "echo 'x'\n".chars() {
        e.key(key_of(c));
    }
    // The command line ran under the message; the message scrolled up one row and echoes `x`.
    assert_eq!(
        rows(&mut e),
        [
            "a1",
            "a2",
            "a3",
            "a4",
            "x",
            "Press ENTER or type command to continue"
        ]
    );
    e.key(key_of('q'));
    assert_eq!(
        rows(&mut e),
        [
            "a1",
            "a2",
            "a3",
            "a4",
            "a5",
            "                                5,1            Top"
        ]
    );
    assert_eq!(e.win.line + 1, 5);
    e.key_reader = prev.borrow_mut().take();
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn colon_at_more_command_line_does_not_page_again_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (real pty): after `:` at `-- More --`, `lines_left = Rows - 1` lets the command line it
    // starts write that many rows before another prompt; `:echo 'x'` joins the kept page without a second `-- More --`, and Enter
    // dismisses the hit-enter prompt to the window (line 5).
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let text = (1..=20)
        .map(|i| format!("a{i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let mut e = ed(&text);
    e.command("set ls=0 nonu nornu ru sc");
    e.frame(50, 6);
    let keys: Vec<char> = ":echo 'x'\n\n".chars().collect();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new(keys.into()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p) = (queue.clone(), prev.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":g/a/p\n".chars() {
        e.key(key_of(c));
    }
    let rows = |e: &mut Editor| {
        screen(&e.frame(50, 6))
            .into_iter()
            .map(|r| r.replace(['{', '}', '!'], ""))
            .collect::<Vec<_>>()
    };
    assert_eq!(rows(&mut e), [":g/a/p", "a1", "a2", "a3", "a4", ":"]);
    for c in "echo 'x'\n".chars() {
        e.key(key_of(c));
    }
    // No extra `-- More --`: the command's row is the one the prompt already showed.
    assert_eq!(
        rows(&mut e),
        [
            "a1",
            "a2",
            "a3",
            "a4",
            "x",
            "Press ENTER or type command to continue"
        ]
    );
    e.key(key_of('\n'));
    assert_eq!(
        rows(&mut e),
        [
            "a1",
            "a2",
            "a3",
            "a4",
            "a5",
            "                                5,1            Top"
        ]
    );
    assert_eq!(e.win.line + 1, 5);
    e.key_reader = prev.borrow_mut().take();
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn list_buffers_emits_rows_and_stops_on_got_int_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (real pty, tmux): `:ls` typed with five hidden buffers keeps its command line as the first
    // row of the message, pauses at `-- More --` before drawing the fifth row (`msg_puts_display`), and `q` ends `buflist_list`:
    // the redirection has the five rows written before the stop.
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let _cwd = super::script::golden::CWD_LOCK.write();
    let old = std::env::current_dir().unwrap();
    let dir = std::env::temp_dir().join(format!("rim-ls-more-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).unwrap();
    for i in 1..=5 {
        std::fs::write(dir.join(format!("f{i}.txt")), format!("a{i}\n")).unwrap();
    }
    std::env::set_current_dir(&dir).unwrap();
    let mut e = Editor::new(Document::new("a1"), PathBuf::from("f1.txt"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e.command("set hidden ls=0 nonu nornu ru sc");
    for i in 2..=5 {
        e.command(&format!("edit f{i}.txt"));
    }
    e.command("redir => x");
    e.frame(50, 6);
    let snaps: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new("q".chars().collect()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p, sh) = (queue.clone(), prev.clone(), snaps.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(
                screen(&e.frame(50, 6))
                    .into_iter()
                    .map(|r| r.replace(['{', '}', '!'], ""))
                    .collect(),
            );
        }
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":ls\n".chars() {
        e.key(key_of(c));
    }
    let b = |i: usize| {
        let flag = if i == 4 {
            " #h"
        } else if i == 5 {
            " %a"
        } else {
            "  h"
        };
        let head = format!("{:>3}{flag}   \"f{i}.txt\"", i);
        format!("{head}{}line 1", " ".repeat(40 - head.len()))
    };
    assert_eq!(
        snaps.borrow()[0],
        [":ls", &b(1), &b(2), &b(3), &b(4), "-- More --"]
    );
    e.key_reader = prev.borrow_mut().take();
    e.command("redir END");
    let want = format!("\n\n{}", (1..=5).map(b).collect::<Vec<_>>().join("\n"));
    assert_eq!(e.eval_text("x").unwrap(), want);
    assert_eq!(e.msg(), "");
    drop(e);
    std::env::set_current_dir(&old).unwrap();
    let _ = std::fs::remove_dir_all(&dir);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn registers_emits_rows_and_stops_on_got_int_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (real pty, tmux): `:registers` pauses at `-- More --` before drawing the fourth
    // register (`ex_display` writes the row's pieces before `os_breakcheck` sees `q` at the newline); the redirection has it.
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let mut e = Editor::new(Document::new("x"), PathBuf::from("f1.txt"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e.command("set ls=0 nonu nornu ru sc");
    for (r, v) in [
        ('a', "A1"),
        ('b', "B1"),
        ('c', "C1"),
        ('d', "D1"),
        ('e', "E1"),
        ('f', "F1"),
    ] {
        e.command(&format!("call setreg('{r}','{v}')"));
    }
    e.command("redir => x");
    e.frame(50, 6);
    let snaps: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new("q".chars().collect()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p, sh) = (queue.clone(), prev.clone(), snaps.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(
                screen(&e.frame(50, 6))
                    .into_iter()
                    .map(|r| r.replace(['{', '}', '!'], ""))
                    .collect(),
            );
        }
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":registers\n".chars() {
        e.key(key_of(c));
    }
    assert_eq!(
        snaps.borrow()[0],
        [
            ":registers",
            "Type Name Content",
            "  c  \"a   A1",
            "  c  \"b   B1",
            "  c  \"c   C1",
            "-- More --"
        ]
    );
    e.key_reader = prev.borrow_mut().take();
    e.command("redir END");
    assert_eq!(
        e.eval_text("x").unwrap(),
        "\n\nType Name Content\n  c  \"a   A1\n  c  \"b   B1\n  c  \"c   C1\n  c  \"d   D1"
    );
    assert_eq!(e.msg(), "");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn command_listing_emits_rows_and_stops_on_got_int_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (real pty, tmux): `:command` wraps its 57-cell title over two rows, pauses at
    // `-- More --` right after `msg_putchar('\n')` before Cmd3 (`uc_list` checks `got_int` there): the redirection has that
    // newline alone.
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let mut e = Editor::new(Document::new("x"), PathBuf::from("f1.txt"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e.command("set ls=0 nonu nornu ru sc");
    for i in 1..=9 {
        e.command(&format!("command! Cmd{i} echo {i}"));
    }
    e.command("redir => x");
    e.frame(50, 6);
    let snaps: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new("q".chars().collect()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p, sh) = (queue.clone(), prev.clone(), snaps.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(
                screen(&e.frame(50, 6))
                    .into_iter()
                    .map(|r| r.replace(['{', '}', '!'], ""))
                    .collect(),
            );
        }
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":command\n".chars() {
        e.key(key_of(c));
    }
    assert_eq!(
        snaps.borrow()[0],
        [
            ":command",
            "    Name              Args Address Complete    Def",
            "inition",
            "    Cmd1              0                        ec",
            "    Cmd2              0                        ec",
            "-- More --",
        ]
    );
    e.key_reader = prev.borrow_mut().take();
    e.command("redir END");
    assert_eq!(
        e.eval_text("x").unwrap(),
        "\n\n    Name              Args Address Complete    Definition\n    Cmd1              0                        ec\n    Cmd2              0                        ec\n"
    );
    assert_eq!(e.msg(), "");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn autocmd_listing_emits_rows_and_stops_on_got_int_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (real pty, tmux): `:au User` lists the events filtered out of the default group and
    // pauses at `-- More --` right after the newline before P3 (`au_show_for_event` checks `got_int` there): the redirection
    // has that newline alone.
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let mut e = Editor::new(Document::new("x"), PathBuf::from("f1.txt"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e.command("set ls=0 nonu nornu ru sc");
    for i in 1..=8 {
        e.command(&format!("autocmd User P{i} echo {i}"));
    }
    e.command("redir => x");
    e.frame(50, 6);
    let snaps: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new("q".chars().collect()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p, sh) = (queue.clone(), prev.clone(), snaps.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(
                screen(&e.frame(50, 6))
                    .into_iter()
                    .map(|r| r.replace(['{', '}', '!'], ""))
                    .collect(),
            );
        }
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":au User\n".chars() {
        e.key(key_of(c));
    }
    assert_eq!(
        snaps.borrow()[0],
        [
            ":au User",
            "--- Autocommands ---",
            "User",
            "    P1        echo 1",
            "    P2        echo 2",
            "-- More --"
        ]
    );
    e.key_reader = prev.borrow_mut().take();
    e.command("redir END");
    assert_eq!(
        e.eval_text("x").unwrap(),
        "\n\n--- Autocommands ---\nUser\n    P1        echo 1\n    P2        echo 2\n"
    );
    assert_eq!(e.msg(), "");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn function_listing_emits_rows_and_stops_on_got_int_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (real pty, tmux): `:function /^Z/` starts each head with `msg_start()` (the typed
    // command line scrolls away, not kept as a row), pauses at `-- More --` before the sixth head (`list_functions` tests
    // `got_int` at the top of its loop), and the redirection has the sixth head whole (`list_func_head` writes it before the
    // loop sees `got_int`). The order is the slots of `func_hashtab` (recorded from Neovim: Zaops, Zaojr, Zaoje, Zaolh, Zapij,
    // Zaolu).
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let mut e = Editor::new(Document::new("x"), PathBuf::from("f1.txt"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e.command("set ls=0 nonu nornu ru sc");
    for n in ["Zaoje", "Zaojr", "Zaolh", "Zaolu", "Zaops", "Zapij"] {
        e.command(&format!("function! {n}()\nendfunction"));
    }
    e.command("redir => x");
    e.frame(50, 6);
    let snaps: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new("q".chars().collect()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p, sh) = (queue.clone(), prev.clone(), snaps.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(
                screen(&e.frame(50, 6))
                    .into_iter()
                    .map(|r| r.replace(['{', '}', '!'], ""))
                    .collect(),
            );
        }
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":function /^Z/\n".chars() {
        e.key(key_of(c));
    }
    assert_eq!(
        snaps.borrow()[0],
        [
            "function Zaops()",
            "function Zaojr()",
            "function Zaoje()",
            "function Zaolh()",
            "function Zapij()",
            "-- More --",
        ]
    );
    e.key_reader = prev.borrow_mut().take();
    e.command("redir END");
    assert_eq!(
        e.eval_text("x").unwrap(),
        "\n\nfunction Zaops()\nfunction Zaojr()\nfunction Zaoje()\nfunction Zaolh()\nfunction Zapij()\nfunction Zaolu()"
    );
    assert_eq!(e.msg(), "");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn function_listing_walks_the_hash_table_order_of_neovim() {
    // Recorded from Neovim 0.13.0 (`--headless -u NONE -n --noplugin`): `:function` lists the functions in the order of the slots
    // of `func_hashtab` (`list_functions` scans `ht_array`), which here is not the order of their names.
    let mut e = Editor::new(Document::new(""), PathBuf::from("scratch"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    for n in [
        "Alpha", "Beta", "Gamma", "Delta", "Epsilon", "Zeta", "Eta", "Theta", "Iota", "Kappa",
        "Lambda", "Mu", "Faa", "Fbb", "Fcc", "Fdd", "Fee", "Fff", "Fgg", "Fhh",
    ] {
        e.command(&format!("function! {n}()\nendfunction"));
    }
    e.command("redir => y");
    e.command("function");
    e.command("redir END");
    let order = [
        "Iota", "Alpha", "Fcc", "Epsilon", "Fbb", "Lambda", "Fee", "Mu", "Kappa", "Gamma", "Theta",
        "Fgg", "Eta", "Fhh", "Delta", "Beta", "Fdd", "Zeta", "Fff", "Faa",
    ];
    let want = format!(
        "\n{}",
        order
            .iter()
            .map(|n| format!("function {n}()"))
            .collect::<Vec<_>>()
            .join("\n")
    );
    assert_eq!(e.eval_text("y").unwrap(), want);
    // A deleted function leaves its slot removed and the table is resized as Neovim's is: delete one and redefine it.
    assert!(e.command("delfunction Gamma"));
    e.command("function! Gamma()\nendfunction");
    e.command("redir => y");
    e.command("function");
    e.command("redir END");
    assert_eq!(e.eval_text("y").unwrap(), want);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn marks_listing_emits_rows_and_stops_on_got_int_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:marks` starts with an empty row (its first chunk is `"\nmark.."`), pauses at
    // `-- More --` while writing the newline before the next mark (`show_one_mark` checks `got_int` right after
    // `msg_putchar('\n')`), and the redirection has that newline alone; the line text of a mark of the current buffer is in
    // `Directory`, the name of another file plain.
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let _cwd = super::script::golden::CWD_LOCK.write();
    let old = std::env::current_dir().unwrap();
    let dir = std::env::temp_dir().join(format!("rim-marks-more-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).unwrap();
    std::fs::write(
        dir.join("f1.txt"),
        "  hello world\nsecond line\nthird\tline\n",
    )
    .unwrap();
    std::fs::write(dir.join("other.txt"), "other one\nother two\n").unwrap();
    std::env::set_current_dir(&dir).unwrap();
    let mut e = Editor::new(Document::new(""), PathBuf::from("scratch"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e.command("set hidden ls=0 nonu nornu ru sc");
    e.command("edit f1.txt");
    e.command("call cursor(1,1) | normal! ma");
    e.command("call cursor(2,3) | normal! mb");
    e.command("call cursor(3,1) | normal! mC");
    e.command("call cursor(2,1) | normal! mA");
    e.command("edit other.txt");
    e.command("call cursor(2,2) | normal! mB");
    e.command("edit f1.txt");
    e.command("call cursor(1,3)");
    e.command("redir => x");
    e.frame(50, 6);
    let snaps: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new("q".chars().collect()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p, sh) = (queue.clone(), prev.clone(), snaps.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(
                screen(&e.frame(50, 6))
                    .into_iter()
                    .map(|r| r.replace(['{', '}', '!'], ""))
                    .collect(),
            );
        }
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":marks\n".chars() {
        e.key(key_of(c));
    }
    assert_eq!(
        snaps.borrow()[0],
        [
            "",
            "mark line  col file/text",
            " '      1    0 hello world",
            " a      1    0 hello world",
            " b      2    2 second line",
            "-- More --",
        ]
    );
    e.key_reader = prev.borrow_mut().take();
    e.command("redir END");
    assert_eq!(
        e.eval_text("x").unwrap(),
        "\n\n\nmark line  col file/text\n '      1    0 hello world\n a      1    0 hello world\n b      2    2 second line\n"
    );
    assert_eq!(e.msg(), "");
    drop(e);
    std::env::set_current_dir(&old).unwrap();
    let _ = std::fs::remove_dir_all(&dir);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn empty_jumps_and_changes_list_title_and_at_end_marker_as_neovim() {
    // Recorded from Neovim 0.13.0 (`--headless`): both listings always print their title, and the `>` of an index at the end
    // of an empty list.
    let mut e = Editor::new(Document::new(""), PathBuf::from("scratch"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    let redir = |e: &mut Editor, cmd: &str| -> String {
        e.command("redir => y");
        e.command(cmd);
        e.command("redir END");
        e.eval_text("y").unwrap_or_default()
    };
    assert_eq!(redir(&mut e, "jumps"), "\n jump line  col file/text\n>");
    assert_eq!(redir(&mut e, "changes"), "\nchange line  col text\n>");
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn jumps_listing_emits_rows_and_stops_on_got_int_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:jumps` cleans the jump list (`cleanup_jumplist`), keeps its
    // command line as the first row, pauses at `-- More --` while writing the newline before the fourth entry (`ex_jumps` checks
    // `got_int` right after `msg_putchar('\n')`), and the redirection gets that newline and then the final `>` (`msg_puts("\n>")`
    // after the loop, even when it was interrupted).
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let _cwd = super::script::golden::CWD_LOCK.write();
    let old = std::env::current_dir().unwrap();
    let dir = std::env::temp_dir().join(format!("rim-jumps-more-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).unwrap();
    let text = (1..=30).map(|i| format!("line {i}\n")).collect::<String>();
    std::fs::write(dir.join("f1.txt"), &text).unwrap();
    std::env::set_current_dir(&dir).unwrap();
    let mut e = Editor::new(Document::new(&text), PathBuf::from("f1.txt"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e.command("set hidden ls=0 nonu nornu ru sc");
    for c in [
        "normal! 20G",
        "normal! 5G",
        "normal! 25G",
        "normal! 10G",
        "normal! 30G",
        "normal! 1G",
    ] {
        e.command(c);
    }
    e.command("redir => x");
    e.frame(50, 6);
    let snaps: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new("q".chars().collect()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p, sh) = (queue.clone(), prev.clone(), snaps.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(
                screen(&e.frame(50, 6))
                    .into_iter()
                    .map(|r| r.replace(['{', '}', '!'], ""))
                    .collect(),
            );
        }
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":jumps\n".chars() {
        e.key(key_of(c));
    }
    assert_eq!(
        snaps.borrow()[0],
        [
            ":jumps",
            " jump line  col file/text",
            "   6     1    0 line 1",
            "   5    20    0 line 20",
            "   4     5    0 line 5",
            "-- More --",
        ]
    );
    e.key_reader = prev.borrow_mut().take();
    e.command("redir END");
    assert_eq!(
        e.eval_text("x").unwrap(),
        "\n\n jump line  col file/text\n   6     1    0 line 1\n   5    20    0 line 20\n   4     5    0 line 5\n\n>"
    );
    assert_eq!(e.msg(), "");
    drop(e);
    std::env::set_current_dir(&old).unwrap();
    let _ = std::fs::remove_dir_all(&dir);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn changes_listing_emits_rows_and_stops_on_got_int_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:changes` keeps its command line as the first row, pauses at
    // `-- More --` while writing the newline before the fourth entry (`ex_changes` checks `got_int` right after
    // `msg_putchar('\n')`), and the redirection gets that newline and the final `>` (`msg_puts("\n>")`). After `g;` the
    // current entry is marked `>` and no final `>` follows.
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let _cwd = super::script::golden::CWD_LOCK.write();
    let old = std::env::current_dir().unwrap();
    let dir = std::env::temp_dir().join(format!("rim-changes-more-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).unwrap();
    // The change list Neovim recorded: one entry on lines 1, 3, 5, 7, 9, 11, 13 after the first char of each was deleted.
    let text = (1..=30).map(|i| format!("line {i}\n")).collect::<String>();
    std::fs::write(dir.join("f1.txt"), &text).unwrap();
    std::env::set_current_dir(&dir).unwrap();
    let mut e = Editor::new(Document::new(&text), PathBuf::from("f1.txt"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e.command("set hidden ls=0 nonu nornu ru sc");
    // The real path: a typed `x` on each of those lines makes the entry.
    for c in "1Gx3Gx5Gx7Gx9Gx11Gx13Gx".chars() {
        e.key(key_of(c));
    }
    e.command("redir => x");
    e.frame(50, 6);
    let snaps: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new("q".chars().collect()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p, sh) = (queue.clone(), prev.clone(), snaps.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(
                screen(&e.frame(50, 6))
                    .into_iter()
                    .map(|r| r.replace(['{', '}', '!'], ""))
                    .collect(),
            );
        }
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":changes\n".chars() {
        e.key(key_of(c));
    }
    assert_eq!(
        snaps.borrow()[0],
        [
            ":changes",
            "change line  col text",
            "    7     1    0 ine 1",
            "    6     3    0 ine 3",
            "    5     5    0 ine 5",
            "-- More --",
        ]
    );
    e.key_reader = prev.borrow_mut().take();
    e.command("redir END");
    assert_eq!(
        e.eval_text("x").unwrap(),
        "\n\nchange line  col text\n    7     1    0 ine 1\n    6     3    0 ine 3\n    5     5    0 ine 5\n\n>"
    );
    assert_eq!(e.msg(), "");
    e.command("normal! g;");
    e.command("redir => y");
    e.command("changes");
    e.command("redir END");
    assert_eq!(
        e.eval_text("y").unwrap(),
        "\nchange line  col text\n    6     1    0 ine 1\n    5     3    0 ine 3\n    4     5    0 ine 5\n    3     7    0 ine 7\n    2     9    0 ine 9\n    1    11    0 ine 11\n>   0    13    0 ine 13"
    );
    drop(e);
    std::env::set_current_dir(&old).unwrap();
    let _ = std::fs::remove_dir_all(&dir);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn oldfiles_listing_emits_rows_and_stops_on_got_int_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:oldfiles` starts with `msg_start()` (the typed command line
    // is scrolled away), lists `N: path` rows with the file name translated (`outtrans`), pauses at `-- More --` after the
    // newline of the fifth row (`ex_oldfiles` checks `got_int` at the top of its loop), and the redirection has that newline
    // alone; `:filter` drops the rows whose path does not match, keeping the original numbers; `:oldfiles x` is `E488`;
    // `:browse oldfiles` picks a file with `vim.ui.select()` (0.13) and edits it.
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let _cwd = super::script::golden::CWD_LOCK.write();
    let old = std::env::current_dir().unwrap();
    let dir = std::env::temp_dir().join(format!("rim-oldfiles-more-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).unwrap();
    for i in 1..=8 {
        std::fs::write(dir.join(format!("old_{i}.txt")), format!("file {i}\n")).unwrap();
    }
    std::env::set_current_dir(&dir).unwrap();
    let mut e = Editor::new(Document::new(""), PathBuf::from("scratch"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e.command("set ls=0 nonu nornu ru sc");
    let names: Vec<String> = (1..=8).map(|i| format!("'old_{i}.txt'")).collect();
    e.command(&format!("let v:oldfiles = [{}]", names.join(", ")));
    e.command("redir => x");
    e.frame(50, 6);
    let snaps: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new("q".chars().collect()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p, sh) = (queue.clone(), prev.clone(), snaps.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(
                screen(&e.frame(50, 6))
                    .into_iter()
                    .map(|r| r.replace(['{', '}', '!'], ""))
                    .collect(),
            );
        }
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":oldfiles\n".chars() {
        e.key(key_of(c));
    }
    assert_eq!(
        snaps.borrow()[0],
        [
            "1: old_1.txt",
            "2: old_2.txt",
            "3: old_3.txt",
            "4: old_4.txt",
            "5: old_5.txt",
            "-- More --",
        ]
    );
    e.key_reader = prev.borrow_mut().take();
    e.command("redir END");
    assert_eq!(
        e.eval_text("x").unwrap(),
        "\n\n1: old_1.txt\n2: old_2.txt\n3: old_3.txt\n4: old_4.txt\n5: old_5.txt\n"
    );
    assert_eq!(e.msg(), "");
    // `:filter` filters on the path; the numbers are the places in the list.
    let redir = |e: &mut Editor, cmd: &str| -> String {
        e.command("redir => y");
        e.command(cmd);
        e.command("redir END");
        e.eval_text("y").unwrap_or_default()
    };
    assert_eq!(redir(&mut e, "filter /old_2/ oldfiles"), "\n2: old_2.txt\n");
    e.command("set more");
    e.command("redir => y");
    e.command("filter! /old_2/ oldfiles");
    e.command("redir END");
    assert_eq!(
        e.eval_text("y").unwrap(),
        "\n1: old_1.txt\n3: old_3.txt\n4: old_4.txt\n5: old_5.txt\n6: old_6.txt\n7: old_7.txt\n8: old_8.txt\n"
    );
    // Empty `v:oldfiles`: `No old files` (0.13 `ex_oldfiles` of `vim._core.ex_cmd`).
    e.command("let v:oldfiles = []");
    assert_eq!(redir(&mut e, "oldfiles"), "\nNo old files");
    // Trailing characters and the bang.
    assert!(e.command("oldfiles x"));
    assert_eq!(e.msg(), "E488: Trailing characters: x");
    e.command("let v:oldfiles = ['old_1.txt', 'old_2.txt', 'old_3.txt']");
    assert_eq!(
        redir(&mut e, "oldfiles!"),
        "\n1: old_1.txt\n2: old_2.txt\n3: old_3.txt\n"
    );
    drop(e);
    // `:browse oldfiles`: the number picks the file of the list; `q` cancels and leaves the buffer as it was.
    let mut e = Editor::new(Document::new(""), PathBuf::from("scratch"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e.command("set ls=0 nonu nornu ru sc");
    e.command("let v:oldfiles = ['old_1.txt', 'old_2.txt', 'old_3.txt']");
    let browse = |e: &mut Editor, keys: &str| {
        let q: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new(keys.chars().collect()));
        let prev = Rc::new(RefCell::new(e.key_reader.take()));
        let (q, p) = (q.clone(), prev.clone());
        e.key_reader = Some(Box::new(move |e, wait, peek| {
            let got = if peek {
                q.borrow().front().copied()
            } else {
                q.borrow_mut().pop_front()
            };
            got.map(key_of)
                .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
        }));
        for c in ":browse oldfiles\n".chars() {
            e.key(key_of(c));
        }
        e.key_reader = prev.borrow_mut().take();
    };
    browse(&mut e, "2\n");
    assert_eq!(
        e.buf
            .path
            .as_ref()
            .and_then(|p| p.file_name())
            .and_then(|s| s.to_str()),
        Some("old_2.txt")
    );
    browse(&mut e, "q\n");
    assert_eq!(
        e.buf
            .path
            .as_ref()
            .and_then(|p| p.file_name())
            .and_then(|s| s.to_str()),
        Some("old_2.txt")
    );
    drop(e);
    std::env::set_current_dir(&old).unwrap();
    let _ = std::fs::remove_dir_all(&dir);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn marks_lists_extmark_namespaces_and_cuts_lines_as_neovim() {
    // Recorded from Neovim 0.13.0 (`--headless`, and `tools/nvim_ui.py` at 50x8 for the screen): `vim._core.marks` `M.ex_marks`.
    // `:marks {ns}` lists the extmarks of a namespace (the text trimmed), a namespace without any in the buffer says so, a name of
    // no namespace is a set of mark names; `:marks` without an argument ends with the namespaces that have extmarks here, also
    // under a `:filter` that dropped every mark. The line text is cut at `Columns - 15` cells, a Tab stays a Tab: on the screen it
    // goes to the next tab stop of the message, in `Directory` with the rest.
    let mut e = ed("  one  \ntwo");
    e.command("let n = nvim_create_namespace('zz') | let m = nvim_create_namespace('aa')");
    e.command(
        "call nvim_buf_set_extmark(0, n, 1, 0, {}) | call nvim_buf_set_extmark(0, n, 0, 2, {})",
    );
    e.command("call nvim_buf_set_extmark(0, m, 1, 1, {}) | call nvim_create_namespace('empty')");
    let redir = |e: &mut Editor, cmd: &str| -> String {
        e.command("redir => y");
        e.command(cmd);
        e.command("redir END");
        e.eval_text("y").unwrap_or_default()
    };
    assert_eq!(
        redir(&mut e, "marks zz"),
        "\n    id  line   col text\n     2     1     2 one\n     1     2     0 two"
    );
    assert_eq!(
        redir(&mut e, "filter /qq/ marks zz"),
        "\n    id  line   col text\n     2     1     2 one\n     1     2     0 two"
    );
    assert_eq!(
        redir(&mut e, "marks empty"),
        "\nNo extmarks in this buffer for namespace \"empty\""
    );
    assert_eq!(
        redir(&mut e, "filter /qq/ marks"),
        "\nNo marks set\nExtmark namespaces (use \":marks {ns}\"): aa, zz"
    );
    assert!(e.command("marks zza"));
    assert_eq!(e.msg(), "E283: No marks matching \"zza\"");
    let mut e = ed(&format!(
        "\tthird\tline\tend\n  a\n{}\n\tx\ty",
        "w".repeat(100)
    ));
    e.command("set ls=0 nonu nornu ru sc");
    e.set_size(50, 8);
    e.frame(50, 8);
    for c in [
        "call cursor(3,8) | normal! mb",
        "call cursor(2,3) | normal! ma",
        "call cursor(4,1) | normal! md",
        "normal! gg",
        "normal! mc",
    ] {
        e.command(c);
    }
    let w = "w".repeat(34);
    assert_eq!(
        redir(&mut e, "marks abcd"),
        format!(
            "\n\nmark line  col file/text\n a      2    2 a\n b      3    7 {w}\n c      1    0 third\tline\tend\n d      4    0 x\ty"
        )
    );
    feed(&mut e, ":marks abcd\n");
    let f = e.frame(50, 8);
    let dir = Style::Syntax(e.hl_groups.style("Directory", e.buf.opts.env()).unwrap());
    let rows: Vec<(String, String)> = f.rows[2..7]
        .iter()
        .map(|r| {
            let all: String = r.iter().map(|s| s.text.as_str()).collect();
            let d: String = r
                .iter()
                .filter(|s| s.style == dir)
                .map(|s| s.text.as_str())
                .collect();
            (all.trim_end().to_string(), d)
        })
        .collect();
    assert_eq!(
        rows,
        [
            ("mark line  col file/text".to_string(), String::new()),
            (" a      2    2 a".to_string(), "a".to_string()),
            (format!(" b      3    7 {w}"), w.clone()),
            (
                " c      1    0 third    line    end".to_string(),
                "third    line    end".to_string()
            ),
            (
                " d      4    0 x        y".to_string(),
                "x        y".to_string()
            ),
        ]
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn marks_filters_args_and_names_as_neovim() {
    // Recorded from Neovim 0.13.0 (`--headless`; `:marks` is `vim._core.marks` `M.ex_marks`): `:marks aB` lists only those marks,
    // a mark past the last line is `-invalid-`, an argument that matches no mark is `E283`, a `:filter` that drops every mark still
    // gives `No marks set` (`nvim_echo()` is not filtered), and the line text is as it is (a Tab stays a Tab).
    let _cwd = super::script::golden::CWD_LOCK.write();
    let old = std::env::current_dir().unwrap();
    let dir = std::env::temp_dir().join(format!("rim-marks-args-{}", std::process::id()));
    let _ = std::fs::remove_dir_all(&dir);
    std::fs::create_dir_all(&dir).unwrap();
    std::fs::write(
        dir.join("f1.txt"),
        "  hello world\nsecond line\nthird\tline\n",
    )
    .unwrap();
    std::fs::write(dir.join("other.txt"), "other one\nother two\n").unwrap();
    std::env::set_current_dir(&dir).unwrap();
    let mut e = Editor::new(Document::new(""), PathBuf::from("scratch"));
    e.hl_groups = super::highlight::Highlights::test_palette(false);
    e.command("set hidden ls=0 nonu nornu ru sc");
    e.command("edit f1.txt");
    e.command("call cursor(1,1) | normal! ma");
    e.command("call cursor(2,3) | normal! mb");
    e.command("call cursor(3,1) | normal! mC");
    e.command("call cursor(2,1) | normal! mA");
    e.command("edit other.txt");
    e.command("call cursor(2,2) | normal! mB");
    e.command("edit f1.txt");
    e.command("call cursor(1,3)");
    e.command("call setpos(\"'z\", [0, 9, 0, 0])");
    let redir = |e: &mut Editor, cmd: &str| -> String {
        e.command("redir => y");
        e.command(cmd);
        e.command("redir END");
        e.eval_text("y").unwrap_or_default()
    };
    assert_eq!(
        redir(&mut e, "marks aB"),
        "\n\nmark line  col file/text\n a      1    0 hello world\n B      2    1 other.txt"
    );
    assert_eq!(
        redir(&mut e, "marks z"),
        "\n\nmark line  col file/text\n z      9    0 -invalid-"
    );
    assert!(e.command("marks qq"));
    assert_eq!(e.msg(), "E283: No marks matching \"qq\"");
    assert_eq!(redir(&mut e, "filter /zzz/ marks"), "\nNo marks set");
    // Visual marks: the pair is sorted (`<' before `>`), and a `'>` alone stands for `<' as `mark_get_visual` gives it.
    e.command("call setpos(\"'>\", [0, 2, 1, 0])");
    assert_eq!(
        redir(&mut e, "marks <>"),
        "\n\nmark line  col file/text\n <      2    0 second line"
    );
    e.command("call setpos(\"'<\", [0, 3, 0, 0])");
    assert_eq!(
        redir(&mut e, "marks <>"),
        "\n\nmark line  col file/text\n <      2    0 second line\n >      3    0 third\tline"
    );
    // A `:filter` matching only a line of the current buffer filters the other marks out.
    assert_eq!(
        redir(&mut e, "filter /hello/ marks aB"),
        "\n\nmark line  col file/text\n a      1    0 hello world"
    );
    drop(e);
    std::env::set_current_dir(&old).unwrap();
    let _ = std::fs::remove_dir_all(&dir);
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn colon_at_more_keeps_the_wrapped_page_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): a wrapped message pauses mid-line (`:echo repeat('a',300)` fills
    // six rows); `:` keeps only the five rows of the page shown, and the next command line scrolls them up.
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let text = (1..=20)
        .map(|i| format!("a{i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let mut e = ed(&text);
    e.command("set ls=0 nonu nornu ru sc");
    e.frame(50, 6);
    let keys: Vec<char> = ":echo 'x'\nq".chars().collect();
    let queue: Rc<RefCell<VecDeque<char>>> = Rc::new(RefCell::new(keys.into()));
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, p) = (queue.clone(), prev.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        got.map(key_of)
            .or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in ":echo repeat('a',300)\n".chars() {
        e.key(key_of(c));
    }
    let rows = |e: &mut Editor| {
        screen(&e.frame(50, 6))
            .into_iter()
            .map(|r| r.replace(['{', '}', '!'], ""))
            .collect::<Vec<_>>()
    };
    let a50 = "a".repeat(50);
    // `:` kept the five wrapped rows shown and sits on the last row.
    assert_eq!(
        rows(&mut e),
        vec![
            a50.clone(),
            a50.clone(),
            a50.clone(),
            a50.clone(),
            a50.clone(),
            ":".into()
        ]
    );
    for c in "echo 'x'\n".chars() {
        e.key(key_of(c));
    }
    assert_eq!(
        rows(&mut e),
        vec![
            a50.clone(),
            a50.clone(),
            a50.clone(),
            a50.clone(),
            "x".into(),
            "Press ENTER or type command to continue".into()
        ]
    );
    e.key(key_of('q'));
    assert_eq!(
        rows(&mut e),
        [
            "a1",
            "a2",
            "a3",
            "a4",
            "a5",
            "                                1,1            Top"
        ]
    );
    e.key_reader = prev.borrow_mut().take();
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn colon_at_more_keeps_the_message_colors_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:echohl ErrorMsg | echo join(range(1,20),"\n")` colors rows 1-5
    // and `:` at `-- More --` leaves those cells as they are (`skip_redraw`), the command line on the last row in its own colors.
    use std::{cell::RefCell, rc::Rc};
    type Sig = Vec<Vec<(String, String)>>;
    let key_of = |c: char| -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            c => KeyCode::Char(c).into(),
        }
    };
    let text = (1..=20)
        .map(|i| format!("a{i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let mut e = ed(&text);
    e.command("set ls=0 nonu nornu ru sc");
    e.frame(50, 6);
    let sigs: Rc<RefCell<Vec<Sig>>> = Rc::default();
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (sig, p) = (sigs.clone(), prev.clone());
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        if !peek {
            let f = e.frame(50, 6);
            sig.borrow_mut().push(
                f.rows
                    .iter()
                    .map(|r| {
                        r.iter()
                            .map(|s| (s.text.clone(), format!("{:?}", s.style)))
                            .collect()
                    })
                    .collect(),
            );
            return Some(key_of(':'));
        }
        p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek))
    }));
    for c in ":echohl ErrorMsg | echo join(range(1,20),\"\\n\") | echohl None\n".chars() {
        e.key(key_of(c));
    }
    let prompt = sigs.borrow()[0].clone();
    let f = e.frame(50, 6);
    let after: Sig = f
        .rows
        .iter()
        .map(|r| {
            r.iter()
                .map(|s| (s.text.clone(), format!("{:?}", s.style)))
                .collect()
        })
        .collect();
    assert_eq!(after[..5], prompt[..5]);
    // ErrorMsg colors the digits, not the rest of the row.
    assert!(
        after[0]
            .iter()
            .any(|(t, s)| t == "1" && s.contains("Syntax"))
    );
    assert_eq!(
        after[5]
            .iter()
            .filter(|(t, s)| t == ":" && s.contains("Plain"))
            .count(),
        1
    );
    e.key_reader = prev.borrow_mut().take();
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn a_slow_message_pauses_a_command_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): the `-- More --` prompt runs inside the output (`do_more_prompt`), so
    // `q`, Esc and Ctrl+C set `got_int` and stop `:g` and `:p` at the line they were printing (`ex_print` still puts the cursor on the
    // range end); Space and `j` scroll on and the command continues. The screen after q is the window and the ruler: the message is
    // gone. `:g/a/s//b/|p` stops substituting too (no report is shown; `(Interrupted) N substitutions...` is in `:messages`).
    let a20 = (1..=20)
        .map(|i| format!("a{i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let l20 = (1..=20)
        .map(|i| format!("line {i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let a7 = (1..=7)
        .map(|i| format!("a{i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let echo9 = ":echo \"L1\\nL2\\nL3\\nL4\\nL5\\nL6\\nL7\\nL8\\nL9\"\n";
    let cases: &[MoreCase] = &[
        (
            a20.as_str(),
            ":g/a/p\n",
            &["q"],
            &[
                (&[":g/a/p", "a1", "a2", "a3", "a4", "-- More --"], None),
                (
                    &[
                        "a1",
                        "a2",
                        "a3",
                        "a4",
                        "a5",
                        "                                5,1            Top",
                    ],
                    Some(5),
                ),
            ],
        ),
        (
            a20.as_str(),
            ":g/a/p\n",
            &[" ", "q"],
            &[
                (&[":g/a/p", "a1", "a2", "a3", "a4", "-- More --"], None),
                (&["a5", "a6", "a7", "a8", "a9", "-- More --"], None),
                (
                    &[
                        "a8",
                        "a9",
                        "a10",
                        "a11",
                        "a12",
                        "                                10,1           46%",
                    ],
                    Some(10),
                ),
            ],
        ),
        (
            a20.as_str(),
            ":g/a/p\n",
            &[" ", " ", "q"],
            &[
                (&[":g/a/p", "a1", "a2", "a3", "a4", "-- More --"], None),
                (&["a5", "a6", "a7", "a8", "a9", "-- More --"], None),
                (&["a10", "a11", "a12", "a13", "a14", "-- More --"], None),
                (
                    &[
                        "a13",
                        "a14",
                        "a15",
                        "a16",
                        "a17",
                        "                                15,1           80%",
                    ],
                    Some(15),
                ),
            ],
        ),
        (
            a20.as_str(),
            ":g/a/p\n",
            &["j", "q"],
            &[
                (&[":g/a/p", "a1", "a2", "a3", "a4", "-- More --"], None),
                (&["a1", "a2", "a3", "a4", "a5", "-- More --"], None),
                (
                    &[
                        "a2",
                        "a3",
                        "a4",
                        "a5",
                        "a6",
                        "                                6,1             6%",
                    ],
                    Some(6),
                ),
            ],
        ),
        (
            a20.as_str(),
            ":g/a/p\n",
            &["b", "q"],
            &[
                (&[":g/a/p", "a1", "a2", "a3", "a4", "-- More --"], None),
                (&[":g/a/p", "a1", "a2", "a3", "a4", "-- More --"], None),
                (
                    &[
                        "a1",
                        "a2",
                        "a3",
                        "a4",
                        "a5",
                        "                                5,1            Top",
                    ],
                    Some(5),
                ),
            ],
        ),
        (
            a20.as_str(),
            ":%p\n",
            &["q"],
            &[
                (&["a1", "a2", "a3", "a4", "a5", "-- More --"], None),
                (
                    &[
                        "a16",
                        "a17",
                        "a18",
                        "a19",
                        "a20",
                        "                                20,1           Bot",
                    ],
                    Some(20),
                ),
            ],
        ),
        (
            a20.as_str(),
            ":%p\n",
            &[" ", "q"],
            &[
                (&["a1", "a2", "a3", "a4", "a5", "-- More --"], None),
                (&["a6", "a7", "a8", "a9", "a10", "-- More --"], None),
                (
                    &[
                        "a16",
                        "a17",
                        "a18",
                        "a19",
                        "a20",
                        "                                20,1           Bot",
                    ],
                    Some(20),
                ),
            ],
        ),
        (
            a20.as_str(),
            ":g/a/s//b/|p\n",
            &["q"],
            &[
                (
                    &[":g/a/s//b/|p", "b1", "b2", "b3", "b4", "-- More --"],
                    None,
                ),
                (
                    &[
                        "b1",
                        "b2",
                        "b3",
                        "b4",
                        "b5",
                        "                                5,1            Top",
                    ],
                    Some(5),
                ),
            ],
        ),
        (
            a20.as_str(),
            ":g/a/s//b/|p\n",
            &[" ", "q"],
            &[
                (
                    &[":g/a/s//b/|p", "b1", "b2", "b3", "b4", "-- More --"],
                    None,
                ),
                (&["b5", "b6", "b7", "b8", "b9", "-- More --"], None),
                (
                    &[
                        "b8",
                        "b9",
                        "b10",
                        "a11",
                        "a12",
                        "                                10,1           46%",
                    ],
                    Some(10),
                ),
            ],
        ),
        (
            a20.as_str(),
            echo9,
            &["q"],
            &[
                (&["L1", "L2", "L3", "L4", "L5", "-- More --"], None),
                (
                    &[
                        "a1",
                        "a2",
                        "a3",
                        "a4",
                        "a5",
                        "                                1,1            Top",
                    ],
                    Some(1),
                ),
            ],
        ),
        (
            a20.as_str(),
            echo9,
            &[" ", "q"],
            &[
                (&["L1", "L2", "L3", "L4", "L5", "-- More --"], None),
                (
                    &[
                        "L5",
                        "L6",
                        "L7",
                        "L8",
                        "L9",
                        "Press ENTER or type command to continue",
                    ],
                    None,
                ),
                (
                    &[
                        "a1",
                        "a2",
                        "a3",
                        "a4",
                        "a5",
                        "                                1,1            Top",
                    ],
                    Some(1),
                ),
            ],
        ),
        (
            a7.as_str(),
            ":g/a/p\n",
            &["q"],
            &[
                (&[":g/a/p", "a1", "a2", "a3", "a4", "-- More --"], None),
                (
                    &[
                        "a1",
                        "a2",
                        "a3",
                        "a4",
                        "a5",
                        "                                5,1            Top",
                    ],
                    Some(5),
                ),
            ],
        ),
        (
            a7.as_str(),
            ":g/a/p\n",
            &[" "],
            &[
                (&[":g/a/p", "a1", "a2", "a3", "a4", "-- More --"], None),
                (
                    &[
                        "a3",
                        "a4",
                        "a5",
                        "a6",
                        "a7",
                        "Press ENTER or type command to continue",
                    ],
                    None,
                ),
            ],
        ),
        (
            l20.as_str(),
            ":g/line 1/p\n",
            &[" ", "q"],
            &[
                (
                    &[
                        ":g/line 1/p",
                        "line 1",
                        "line 10",
                        "line 11",
                        "line 12",
                        "-- More --",
                    ],
                    None,
                ),
                (
                    &[
                        "line 13",
                        "line 14",
                        "line 15",
                        "line 16",
                        "line 17",
                        "-- More --",
                    ],
                    None,
                ),
                (
                    &[
                        "line 16",
                        "line 17",
                        "line 18",
                        "line 19",
                        "line 20",
                        "                                18,1           Bot",
                    ],
                    Some(18),
                ),
            ],
        ),
        // One message taller than the screen (`msg_puts_display` pauses inside it): the pages scroll and `q` ends it at once.
        (
            a20.as_str(),
            ":echo join(range(1,20),\"\\n\")\n",
            &["q"],
            &[
                (&["1", "2", "3", "4", "5", "-- More --"], None),
                (
                    &[
                        "a1",
                        "a2",
                        "a3",
                        "a4",
                        "a5",
                        "                                1,1            Top",
                    ],
                    Some(1),
                ),
            ],
        ),
        (
            a20.as_str(),
            ":echo join(range(1,20),\"\\n\")\n",
            &[" ", "q"],
            &[
                (&["1", "2", "3", "4", "5", "-- More --"], None),
                (&["6", "7", "8", "9", "10", "-- More --"], None),
                (
                    &[
                        "a1",
                        "a2",
                        "a3",
                        "a4",
                        "a5",
                        "                                1,1            Top",
                    ],
                    Some(1),
                ),
            ],
        ),
        (
            a20.as_str(),
            ":echo join(range(1,20),\"\\n\")\n",
            &[" ", " ", "q"],
            &[
                (&["1", "2", "3", "4", "5", "-- More --"], None),
                (&["6", "7", "8", "9", "10", "-- More --"], None),
                (&["11", "12", "13", "14", "15", "-- More --"], None),
                (
                    &[
                        "a1",
                        "a2",
                        "a3",
                        "a4",
                        "a5",
                        "                                1,1            Top",
                    ],
                    Some(1),
                ),
            ],
        ),
        (
            a20.as_str(),
            ":echo join(range(1,20),\"\\n\")\n",
            &["j", "q"],
            &[
                (&["1", "2", "3", "4", "5", "-- More --"], None),
                (&["2", "3", "4", "5", "6", "-- More --"], None),
                (
                    &[
                        "a1",
                        "a2",
                        "a3",
                        "a4",
                        "a5",
                        "                                1,1            Top",
                    ],
                    Some(1),
                ),
            ],
        ),
    ];
    for (ci, (text, cmd, keys, want)) in cases.iter().enumerate() {
        let got = more_rows(text, cmd, keys);
        assert_eq!(got.len(), want.len(), "case {ci} {cmd:?} {keys:?}");
        for (si, ((rows, line), (wrows, wline))) in got.iter().zip(want.iter()).enumerate() {
            let want_rows: Vec<String> = wrows.iter().map(|s| s.to_string()).collect();
            assert_eq!(rows, &want_rows, "case {ci} step {si} {cmd:?}");
            if let Some(l) = wline {
                assert_eq!(line, l, "case {ci} step {si} {cmd:?} line");
            }
        }
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn long_single_message_pages_inside_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py` and a pty): `:echo` of a string of 20 newline-separated lines pauses inside
    // the message (`msg_multiline` writes a chunk and a newline at a time, `msg_puts_display` calls `do_more_prompt` when the screen
    // fills): Enter and `j` move a page on by one line, `q` and Ctrl+C stop it and `:redir` gets only the lines written before the
    // key (`msg_puts_len` writes the redirection before the display pauses). `:set all` keeps its typed command line as the first row
    // (`msg_start`), then the title and three option rows, and `q` leaves the redirection at the newline before the fourth row
    // (`showoptions` checks `got_int` after `msg_putchar('\n')`). The options themselves are rim's (see `limitations.md`).
    // Screens:
    let a20 = (1..=20)
        .map(|i| format!("a{i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let echo = ":echo join(range(1,20),\"\\n\")\n";
    let got = more_rows(&a20, echo, &["\n", "q"]);
    assert_eq!(got.len(), 3);
    assert_eq!(got[0].0, ["1", "2", "3", "4", "5", "-- More --"]);
    assert_eq!(got[1].0, ["2", "3", "4", "5", "6", "-- More --"]);
    assert_eq!(
        got[2].0,
        [
            "a1",
            "a2",
            "a3",
            "a4",
            "a5",
            "                                1,1            Top"
        ]
    );
    assert_eq!(got[2].1, 1);
    let got = more_rows(&a20, echo, &["\x03"]);
    assert_eq!(got.len(), 2);
    assert_eq!(got[0].0, ["1", "2", "3", "4", "5", "-- More --"]);
    assert_eq!(
        got[1].0,
        [
            "a1",
            "a2",
            "a3",
            "a4",
            "a5",
            "                                1,1            Top"
        ]
    );
    assert_eq!(got[1].1, 1);
    // `:set all`: the typed line, the title, three rows, the prompt; the next page five rows (`showoptions` lays out two columns).
    let mut p = ed("a1");
    p.command("set ls=0 nonu nornu ru sc");
    p.frame(50, 6);
    p.command("set all");
    let full = p.msg().to_string();
    let rows: Vec<&str> = full.split('\n').collect();
    assert_eq!(rows[0], "--- Options ---");
    let got = more_rows("a1", ":set all\n", &["q"]);
    assert_eq!(got.len(), 2);
    assert_eq!(
        got[0].0,
        [":set all", rows[0], rows[1], rows[2], rows[3], "-- More --"]
    );
    assert_eq!(
        got[1].0,
        [
            "a1",
            "~",
            "~",
            "~",
            "~",
            "                                1,1            All"
        ]
    );
    let got = more_rows("a1", ":set all\n", &[" ", "q"]);
    assert_eq!(got.len(), 3);
    assert_eq!(
        got[0].0,
        [":set all", rows[0], rows[1], rows[2], rows[3], "-- More --"]
    );
    assert_eq!(
        got[1].0,
        [rows[4], rows[5], rows[6], rows[7], rows[8], "-- More --"]
    );
    assert_eq!(
        got[2].0,
        [
            "a1",
            "~",
            "~",
            "~",
            "~",
            "                                1,1            All"
        ]
    );
    // Redirections: `e.command("redir => x")` then the command typed (no newline of a typed `:redir END`).
    let redir = |cmd: &str, keys: &str| -> String {
        use std::{cell::RefCell, collections::VecDeque, rc::Rc};
        let key_of = |c: char| -> KeyEvent {
            match c {
                '\n' => KeyCode::Enter.into(),
                '\x01'..='\x1a' => char_key(c),
                c => KeyCode::Char(c).into(),
            }
        };
        let mut e = ed("a1\na2\na3\na4\na5");
        e.command("set ls=0 nonu nornu ru sc");
        e.frame(50, 6);
        let queue: Rc<RefCell<VecDeque<KeyEvent>>> =
            Rc::new(RefCell::new(keys.chars().map(key_of).collect()));
        let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
            Rc::new(RefCell::new(e.key_reader.take()));
        let (q, p) = (queue.clone(), prev.clone());
        e.key_reader = Some(Box::new(move |e, wait, peek| {
            let got = if peek {
                q.borrow().front().copied()
            } else {
                q.borrow_mut().pop_front()
            };
            got.or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
        }));
        e.command("redir => x");
        for c in format!("{cmd}\n").chars() {
            e.key(key_of(c));
        }
        e.command("redir END");
        e.key_reader = prev.borrow_mut().take();
        e.eval_text("x").unwrap()
    };
    let echo_cmd = ":echo join(map(range(1,20),'\"a\".v:val'),\"\\n\")";
    assert_eq!(redir(echo_cmd, "q"), "\n\na1\na2\na3\na4\na5\n");
    assert_eq!(
        redir(echo_cmd, " q"),
        format!(
            "\n\n{}\n",
            (1..=10)
                .map(|i| format!("a{i}"))
                .collect::<Vec<_>>()
                .join("\n")
        )
    );
    assert_eq!(
        redir(echo_cmd, "\nq"),
        format!(
            "\n\n{}\n",
            (1..=6)
                .map(|i| format!("a{i}"))
                .collect::<Vec<_>>()
                .join("\n")
        )
    );
    assert_eq!(redir(echo_cmd, "\x03"), "\n\na1\na2\na3\na4\na5\n");
    assert_eq!(
        redir(":set all", "q"),
        format!("\n\n{}\n{}\n{}\n{}\n", rows[0], rows[1], rows[2], rows[3])
    );
    assert_eq!(
        redir(":set all", " q"),
        format!("\n\n{}\n", rows[..9].join("\n"))
    );
}

/// Runs `setup` commands, starts `redir => g:zz`, types `cmd` and `keys` at 50x6 (keys are ordinary chars, `\n` is Enter, a
/// control char its Ctrl+letter), and returns each frame taken while a key is read and after the command, with the redirection.
fn paged_case(setup: &[&str], cmd: &str, keys: &str) -> (Vec<Vec<String>>, String) {
    use std::{cell::RefCell, collections::VecDeque, rc::Rc};
    fn key_of(c: char) -> KeyEvent {
        match c {
            '\n' => KeyCode::Enter.into(),
            '\x01'..='\x1a' => char_key(c),
            c => KeyCode::Char(c).into(),
        }
    }
    let text = (1..=20)
        .map(|i| format!("a{i}"))
        .collect::<Vec<_>>()
        .join("\n");
    let mut e = ed(&text);
    e.command("set ls=0 nonu nornu ru sc more");
    for s in setup {
        e.command(s);
    }
    e.command("redir => g:zz");
    e.frame(50, 6);
    let queue: Rc<RefCell<VecDeque<KeyEvent>>> =
        Rc::new(RefCell::new(keys.chars().map(key_of).collect()));
    let shots: Rc<RefCell<Vec<Vec<String>>>> = Rc::default();
    let prev: Rc<RefCell<Option<super::getchar::KeyReader>>> =
        Rc::new(RefCell::new(e.key_reader.take()));
    let (q, sh, p) = (queue.clone(), shots.clone(), prev.clone());
    let snap = |e: &mut Editor| {
        screen(&e.frame(50, 6))
            .into_iter()
            .map(|r| r.replace(['{', '}', '!'], ""))
            .collect::<Vec<String>>()
    };
    e.key_reader = Some(Box::new(move |e, wait, peek| {
        let got = if peek {
            q.borrow().front().copied()
        } else {
            q.borrow_mut().pop_front()
        };
        if !peek && got.is_some() {
            sh.borrow_mut().push(snap(e));
        }
        got.or_else(|| p.borrow_mut().as_mut().and_then(|r| r(e, wait, peek)))
    }));
    for c in format!("{cmd}\n").chars() {
        e.key(key_of(c));
    }
    shots.borrow_mut().push(snap(&mut e));
    while let Some(k) = queue.borrow_mut().pop_front() {
        e.key(k);
        shots.borrow_mut().push(snap(&mut e));
    }
    e.key_reader = prev.borrow_mut().take();
    e.command("redir END");
    let out = e.eval_text("g:zz").unwrap_or_default();
    let got = shots.take();
    (got, out)
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn wrapped_lines_page_inside_a_message_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py` and a pty): `:echo join(map(range(1,20),'repeat("a".v:val, 60)'),"\n")`
    // writes 120-cell lines that wrap to three rows each. The prompt pauses in the middle of a line (three rows of a1 and two of a2),
    // the whole line's chunk is already in the redirection and its newline goes there when the display stops, and Enter scrolls one
    // display row.
    let cmd = ":echo join(map(range(1,20),'repeat(\"a\".v:val, 60)'),\"\\n\")";
    let l = |n: usize| format!("a{n}").repeat(60);
    let r25 = |n: usize| format!("a{n}").repeat(25);
    let r10 = |n: usize| format!("a{n}").repeat(10);
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let (shots, redir) = paged_case(&[], cmd, "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(
        shots[0],
        [
            r25(1),
            r25(1),
            r10(1),
            r25(2),
            r25(2),
            "-- More --".to_string()
        ]
    );
    assert_eq!(shots[1], win);
    assert_eq!(redir, format!("\n\n{}\n{}\n", l(1), l(2)));
    let (shots, redir) = paged_case(&[], cmd, " q");
    assert_eq!(shots.len(), 3);
    assert_eq!(
        shots[0],
        [
            r25(1),
            r25(1),
            r10(1),
            r25(2),
            r25(2),
            "-- More --".to_string()
        ]
    );
    assert_eq!(
        shots[1],
        [
            r10(2),
            r25(3),
            r25(3),
            r10(3),
            r25(4),
            "-- More --".to_string()
        ]
    );
    assert_eq!(shots[2], win);
    assert_eq!(
        redir,
        format!("\n\n{}\n", (1..=4).map(l).collect::<Vec<_>>().join("\n"))
    );
    let (shots, redir) = paged_case(&[], cmd, "\nq");
    assert_eq!(shots.len(), 3);
    assert_eq!(
        shots[1],
        [
            r25(1),
            r10(1),
            r25(2),
            r25(2),
            r10(2),
            "-- More --".to_string()
        ]
    );
    assert_eq!(shots[2], win);
    assert_eq!(redir, format!("\n\n{}\n{}\n", l(1), l(2)));
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn map_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py` and a pty): `:map` has no typed command line row, shows the mappings
    // from the hash table, and `showmap` checks `got_int` after the newline before a row: `q` leaves the redirection at that
    // newline; Space shows the last rows with the hit-enter prompt and the redirection has every row without a trailing newline.
    let mut setup = vec!["mapclear".to_string()];
    setup.extend((1..=8).map(|i| format!("nnoremap <F{i}> :echo 'map{i}'<CR>")));
    let setup: Vec<&str> = setup.iter().map(String::as_str).collect();
    let row = |i: usize| format!("n  <F{i}>        * :echo 'map{i}'<CR>");
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let (shots, redir) = paged_case(&setup, ":map", "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(
        shots[0],
        (4..=8)
            .rev()
            .map(row)
            .chain(std::iter::once("-- More --".to_string()))
            .collect::<Vec<_>>()
    );
    assert_eq!(shots[1], win);
    assert_eq!(
        redir,
        format!(
            "\n\n{}\n",
            (4..=8).rev().map(row).collect::<Vec<_>>().join("\n")
        )
    );
    let (shots, redir) = paged_case(&setup, ":map", " q");
    assert_eq!(shots.len(), 3);
    assert_eq!(
        shots[1],
        (1..=5)
            .rev()
            .map(row)
            .chain(std::iter::once(
                "Press ENTER or type command to continue".to_string()
            ))
            .collect::<Vec<_>>()
    );
    assert_eq!(shots[2], win);
    assert_eq!(
        redir,
        format!(
            "\n\n{}",
            (1..=8).rev().map(row).collect::<Vec<_>>().join("\n")
        )
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn highlight_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): the typed `:highlight` stays as the first row (`msg_start`), then the
    // first four groups, and `q` leaves the redirection at the newline after the fourth group (`syn_list_header` checks `got_int`).
    let setup = [
        "highlight MyGroup1 ctermfg=1",
        "highlight MyGroup2 ctermfg=2",
        "highlight MyGroup3 ctermfg=3",
    ];
    let (shots, redir) = paged_case(&setup, ":highlight", "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(
        shots[0],
        [
            ":highlight",
            "SpecialKey     xxx links to Special",
            "EndOfBuffer    xxx links to NonText",
            "TermCursor     xxx cterm=reverse gui=reverse",
            "NonText        xxx guifg=NvimDarkGrey4",
            "-- More --"
        ]
    );
    assert_eq!(
        shots[1],
        [
            "a1",
            "a2",
            "a3",
            "a4",
            "a5",
            "                                1,1            Top"
        ]
    );
    assert_eq!(
        redir,
        "\n\nSpecialKey     xxx links to Special\nEndOfBuffer    xxx links to NonText\nTermCursor     xxx cterm=reverse gui=reverse\nNonText        xxx guifg=NvimDarkGrey4\n"
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn let_listing_hash_order_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py` and a pty, clean): `:let` walks the hashtable of global variables by
    // its slots (`hashtab.c`), not sorted by name. These names are in hash order: iota, eta, zeta, delta, alpha, kappa, omega, zz,
    // gamma, beta, theta. `q` at the page writes the next row's text to the redirection (`list_one_var_a` checks `got_int` at the
    // loop top only).
    let setup = [
        "let g:alpha = 1",
        "let g:beta = 2",
        "let g:gamma = 3",
        "let g:delta = 4",
        "let g:omega = 5",
        "let g:zeta = 6",
        "let g:kappa = 7",
        "let g:eta = 8",
        "let g:theta = 9",
        "let g:iota = 10",
    ];
    let row = |n: &str, v: &str| format!("{n:<22}{v}");
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let (shots, redir) = paged_case(&setup, ":let", "q");
    assert_eq!(shots.len(), 2);
    let first = [
        row("iota", "#10"),
        row("eta", "#8"),
        row("zeta", "#6"),
        row("delta", "#4"),
        row("alpha", "#1"),
    ];
    let mut want = first.to_vec();
    want.push("-- More --".to_string());
    assert_eq!(shots[0], want);
    assert_eq!(shots[1], win);
    let mut all = first.to_vec();
    all.push(row("kappa", "#7"));
    assert_eq!(redir, format!("\n\n{}", all.join("\n")));
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn messages_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py` and a pty): `:messages` shows the history entries without the typed
    // command line; `ex_messages` does not check `got_int`, but `msg_multiline` does once per entry, so after `q` the redirection
    // gets the line break `msg_start` writes for every entry left; Space shows the rest and the hit-enter prompt.
    let setup: Vec<String> = (1..=8).map(|i| format!("echomsg 'message {i}'")).collect();
    let setup: Vec<&str> = setup.iter().map(String::as_str).collect();
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let (shots, redir) = paged_case(&setup, ":messages", "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(
        shots[0],
        [
            "message 1",
            "message 2",
            "message 3",
            "message 4",
            "message 5",
            "-- More --"
        ]
    );
    assert_eq!(shots[1], win);
    assert_eq!(
        redir,
        "\n\nmessage 1\nmessage 2\nmessage 3\nmessage 4\nmessage 5\n\n\n"
    );
    let (shots, redir) = paged_case(&setup, ":messages", " q");
    assert_eq!(shots.len(), 3);
    assert_eq!(
        shots[1],
        [
            "message 4",
            "message 5",
            "message 6",
            "message 7",
            "message 8",
            "Press ENTER or type command to continue"
        ]
    );
    assert_eq!(shots[2], win);
    assert_eq!(
        redir,
        "\n\nmessage 1\nmessage 2\nmessage 3\nmessage 4\nmessage 5\nmessage 6\nmessage 7\nmessage 8"
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn history_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py` and a pty): `:history` keeps the typed command line as the first row,
    // then the title and the entries. `ex_history` checks `got_int` at the loop top only, so `q` at the page still writes the next
    // entry's text to the redirection (without its newline); the `:history` command itself is the newest entry (`>`).
    let setup: Vec<String> = (1..=8)
        .map(|i| format!("call histadd(':', 'cmd{i}')"))
        .collect();
    let setup: Vec<&str> = setup.iter().map(String::as_str).collect();
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let row = |i: usize, new: bool| {
        format!(
            "{}{:6}  {}",
            if new { '>' } else { ' ' },
            i,
            if i <= 8 {
                format!("cmd{i}")
            } else {
                "history".to_string()
            }
        )
    };
    let (shots, redir) = paged_case(&setup, ":history", "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(
        shots[0],
        [
            ":history".to_string(),
            "      #  cmd history".to_string(),
            row(1, false),
            row(2, false),
            row(3, false),
            "-- More --".to_string()
        ]
    );
    assert_eq!(shots[1], win);
    assert_eq!(
        redir,
        format!(
            "\n\n      #  cmd history\n{}\n{}\n{}\n{}",
            row(1, false),
            row(2, false),
            row(3, false),
            row(4, false)
        )
    );
    let (shots, redir) = paged_case(&setup, ":history", " q");
    assert_eq!(shots.len(), 3);
    assert_eq!(
        shots[1],
        [
            row(4, false),
            row(5, false),
            row(6, false),
            row(7, false),
            row(8, false),
            "-- More --".to_string()
        ]
    );
    assert_eq!(shots[2], win);
    let all = (1..=8)
        .map(|i| row(i, false))
        .chain(std::iter::once(row(9, true)))
        .collect::<Vec<_>>();
    assert_eq!(
        redir,
        format!("\n\n      #  cmd history\n{}", all.join("\n"))
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn let_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py` and a pty, clean): `:let` lists the global variables; `list_one_var_a`
    // checks `got_int` at the loop top only, so `q` at the page writes the next variable's row to the redirection without a newline
    // (`g:zz` is the redirection variable). Neovim walks a hash table in its own order; these names are in alphabetical order in both.
    let setup = [
        "let g:a = 1",
        "let g:b = 2",
        "let g:c = 3",
        "let g:d = 4",
        "let g:e = 5",
    ];
    let row = |c: &str, v: &str| format!("{c:<22}{v}");
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let (shots, redir) = paged_case(&setup, ":let", "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(
        shots[0],
        [
            row("a", "#1"),
            row("b", "#2"),
            row("c", "#3"),
            row("d", "#4"),
            row("e", "#5"),
            "-- More --".to_string()
        ]
    );
    assert_eq!(shots[1], win);
    let prefix = ["a", "b", "c", "d", "e"]
        .iter()
        .enumerate()
        .map(|(i, c)| row(c, &format!("#{}", i + 1)))
        .collect::<Vec<_>>()
        .join("\n");
    assert_eq!(redir, format!("\n\n{prefix}\n{}", row("zz", " ")));
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn let_arg_vars_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:let g:a g:b ...` writes the rows of `list_one_var_a` as one
    // message; `q` at `-- More --` leaves the next row's text in the redirection (no trailing newline). An unknown variable flushes
    // the rows shown so far, then writes E121 as the next row and skips the arguments after it (`error` in `list_arg_vars`).
    let setup = [
        "let g:a = 1",
        "let g:b = 2",
        "let g:c = 3",
        "let g:d = 4",
        "let g:e = 5",
        "let g:f = 6",
        "let g:g = 7",
        "let g:h = 8",
    ];
    let row = |n: &str, v: &str| format!("{n:<22}{v}");
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let cmd = ":let g:a g:b g:c g:d g:e g:f g:g g:h";
    let first = [
        row("g:a", "#1"),
        row("g:b", "#2"),
        row("g:c", "#3"),
        row("g:d", "#4"),
        row("g:e", "#5"),
    ];
    let mut more = first.to_vec();
    more.push("-- More --".to_string());
    let (shots, redir) = paged_case(&setup, cmd, "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(shots[0], more);
    assert_eq!(shots[1], win);
    assert_eq!(
        redir,
        format!("\n\n{}\n{}", first.join("\n"), row("g:f", "#6"))
    );
    let all: Vec<String> = (0..8)
        .map(|i| row(&format!("g:{}", (b'a' + i) as char), &format!("#{}", i + 1)))
        .collect();
    let (shots, redir) = paged_case(&setup, cmd, " q");
    assert_eq!(shots.len(), 3);
    assert_eq!(shots[0], more);
    assert_eq!(
        shots[1],
        [
            row("g:d", "#4"),
            row("g:e", "#5"),
            row("g:f", "#6"),
            row("g:g", "#7"),
            row("g:h", "#8"),
            "Press ENTER or type command to continue".to_string()
        ]
    );
    assert_eq!(shots[2], win);
    assert_eq!(redir, format!("\n\n{}", all.join("\n")));
    // An E121 in the middle: the rows before it and the error, with the arguments after it skipped.
    let (shots, redir) = paged_case(&setup, ":let g:a g:b g:c nosuch g:e g:f g:g g:h", "");
    assert_eq!(shots.len(), 1);
    assert_eq!(
        shots[0],
        [
            String::new(),
            row("g:a", "#1"),
            row("g:b", "#2"),
            row("g:c", "#3"),
            "E121: Undefined variable: nosuch".into(),
            "Press ENTER or type command to continue".into()
        ]
    );
    assert_eq!(
        redir,
        format!(
            "\n\n{}\nE121: Undefined variable: nosuch",
            all[..3].join("\n")
        )
    );
    // The error past the first page: Space shows the next page with the error, then the hit-enter prompt.
    let (shots, redir) = paged_case(&setup, ":let g:a g:b g:c g:d g:e g:f nosuch g:g g:h", " q");
    assert_eq!(shots.len(), 3);
    assert_eq!(shots[0], more);
    assert_eq!(
        shots[1],
        [
            row("g:c", "#3"),
            row("g:d", "#4"),
            row("g:e", "#5"),
            row("g:f", "#6"),
            "E121: Undefined variable: nosuch".into(),
            "Press ENTER or type command to continue".into()
        ]
    );
    assert_eq!(shots[2], win);
    assert_eq!(
        redir,
        format!(
            "\n\n{}\nE121: Undefined variable: nosuch",
            all[..6].join("\n")
        )
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn menu_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:menu` keeps the typed command line as its first row, pauses at
    // `-- More --` right after the newline before the next row (`show_menus_recursive` checks `got_int` after `msg_putchar('\n')`),
    // so the redirection has that newline alone.
    let setup: Vec<String> = (1..=8)
        .map(|i| format!("menu Test.Item{i} :echo {i}<CR>"))
        .collect();
    let setup: Vec<&str> = setup.iter().map(String::as_str).collect();
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let first = [
        ":menu",
        "--- Menus ---",
        "500 Test",
        "  500 Item1",
        "      n    :echo 1<CR>",
        "-- More --",
    ];
    let (shots, redir) = paged_case(&setup, ":menu", "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(shots[0], first);
    assert_eq!(shots[1], win);
    assert_eq!(
        redir,
        "\n\n--- Menus ---\n500 Test\n  500 Item1\n      n    :echo 1<CR>\n"
    );
    let page = [
        "      v    :echo 1<CR>",
        "      s    :echo 1<CR>",
        "      o    :echo 1<CR>",
        "  500 Item2",
        "      n    :echo 2<CR>",
        "-- More --",
    ];
    let (shots, redir) = paged_case(&setup, ":menu", " q");
    assert_eq!(shots.len(), 3);
    assert_eq!(shots[0], first);
    assert_eq!(shots[1], page);
    assert_eq!(shots[2], win);
    assert_eq!(
        redir,
        "\n\n--- Menus ---\n500 Test\n  500 Item1\n      n    :echo 1<CR>\n      v    :echo 1<CR>\n      s    :echo 1<CR>\n      o    :echo 1<CR>\n  500 Item2\n      n    :echo 2<CR>\n"
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn digraph_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:digraphs` keeps the typed command line as its first row and
    // pauses at `-- More --` on the newline of `printdigraph`; `listdigraphs` checks `got_int` per digraph, so after `q` the cell
    // that was being printed is still written to the redirection (`printdigraph` writes its pieces before the check), without a
    // trailing newline.
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let lines = [
        ":digraphs",
        "NU ^@  10    SH ^A   1    SX ^B   2    EX ^C   3",
        "ET ^D   4    EQ ^E   5    AK ^F   6    BL ^G   7",
        "BS ^H   8    HT ^I   9    LF ^@  10    VT ^K  11",
        "FF ^L  12    CR ^M  13    SO ^N  14    SI ^O  15",
        "-- More --",
    ];
    let (shots, redir) = paged_case(&[], ":digraphs", "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(shots[0], lines);
    assert_eq!(shots[1], win);
    assert_eq!(
        "NU ^@  10    SH ^A   1    SX ^B   2    EX ^C   3\nET ^D   4    EQ ^E   5    AK ^F   6    BL ^G   7\nBS ^H   8    HT ^I   9    LF ^@  10    VT ^K  11\nFF ^L  12    CR ^M  13    SO ^N  14    SI ^O  15\nDL ^P  16",
        redir.strip_prefix("\n\n").unwrap()
    );
    let page = [
        "DL ^P  16    D1 ^Q  17    D2 ^R  18    D3 ^S  19",
        "D4 ^T  20    NK ^U  21    SY ^V  22    EB ^W  23",
        "CN ^X  24    EM ^Y  25    SB ^Z  26    EC ^[  27",
        "FS ^\\  28    GS ^]  29    RS ^^  30    US ^_  31",
        "SP     32    Nb #   35    DO $   36    At @   64",
        "-- More --",
    ];
    let (shots, redir) = paged_case(&[], ":digraphs", " q");
    assert_eq!(shots.len(), 3);
    assert_eq!(shots[0], lines);
    assert_eq!(shots[1], page);
    assert_eq!(shots[2], win);
    assert!(redir.starts_with("\n\nNU ^@  10    SH ^A   1    SX ^B   2    EX ^C   3\n"));
    assert_eq!(
        "\nSP     32    Nb #   35    DO $   36    At @   64\n<( [   91",
        &redir[redir.find("\nSP     32").unwrap()..]
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn sign_place_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:sign place` keeps the typed command line as its first row and
    // pauses at `-- More --` on the newline before the third sign; `sign_list_placed` checks `got_int` only between buffers, not
    // between the signs of one, so after `q` the rest of the buffer's signs still goes to the redirection (without a trailing
    // newline) and the message is cleared.
    let mut setup = vec![
        "set signcolumn=no".to_string(),
        "sign define mytext text=>> texthl=Search linehl=Visual".to_string(),
    ];
    setup.extend((1..=6).map(|i| format!("sign place {i} line={i} name=mytext")));
    let setup: Vec<&str> = setup.iter().map(String::as_str).collect();
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let (shots, redir) = paged_case(&setup, ":sign place", "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(
        shots[0],
        [
            ":sign place",
            "--- Signs ---",
            "Signs for /nonexistent/rim-test:",
            "    line=1  id=1  name=mytext  priority=10",
            "    line=2  id=2  name=mytext  priority=10",
            "-- More --",
        ]
    );
    assert_eq!(shots[1], win);
    let rows: Vec<String> = (1..=6)
        .map(|i| format!("    line={i}  id={i}  name=mytext  priority=10"))
        .collect();
    assert_eq!(
        redir,
        format!(
            "\n\n--- Signs ---\nSigns for /nonexistent/rim-test:\n{}",
            rows.join("\n")
        )
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn tabs_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:tabs` has no typed command line row, and `q` at `-- More --`
    // stops the inner loop before the next window's newline; the row being printed when the prompt came is still written to the
    // redirection (`ex_tabs` checks `got_int` at the top of each window).
    let setup = ["vsplit"; 5];
    let (shots, redir) = paged_case(&setup, ":tabs", "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(
        shots[0],
        [
            "Tab page 1",
            ">   /nonexistent/rim-test",
            "    /nonexistent/rim-test",
            "    /nonexistent/rim-test",
            "    /nonexistent/rim-test",
            "-- More --"
        ]
    );
    assert_eq!(
        redir,
        "\n\nTab page 1\n>   /nonexistent/rim-test\n    /nonexistent/rim-test\n    /nonexistent/rim-test\n    /nonexistent/rim-test\n    /nonexistent/rim-test"
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn args_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:args` overwrites the command line (`gotocmdline(true)`), lists in
    // columns (`list_in_columns`); `q` at `-- More --` stops its loop at the top and the redirection keeps the newline after the last
    // row shown.
    let cmd = format!(
        "args {}",
        (1..=50)
            .map(|i| format!("f{i:03}"))
            .collect::<Vec<_>>()
            .join(" ")
    );
    let setup = [cmd.as_str()];
    let (shots, redir) = paged_case(&setup, ":args", "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(
        shots[0],
        [
            "[f001] f009   f017   f025   f033   f041   f049",
            "f002   f010   f018   f026   f034   f042   f050",
            "f003   f011   f019   f027   f035   f043",
            "f004   f012   f020   f028   f036   f044",
            "f005   f013   f021   f029   f037   f045",
            "-- More --",
        ]
    );
    assert_eq!(
        redir,
        "\n\n[f001] f009   f017   f025   f033   f041   f049\nf002   f010   f018   f026   f034   f042   f050\nf003   f011   f019   f027   f035   f043   \nf004   f012   f020   f028   f036   f044   \nf005   f013   f021   f029   f037   f045   \n"
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn clist_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:clist` starts its rows on the command line, and after `q` at
    // `-- More --` the entry being printed is written to the redirection up to the space before its text (`msg_prt_line` stops on
    // `got_int`); `FOR_ALL_QFL_ITEMS` then stops the loop.
    let items = (1..=10)
        .map(|i| format!("{{'bufnr': bufnr('%'), 'lnum': {i}, 'text': 'msg {i}'}}"))
        .collect::<Vec<_>>()
        .join(",");
    let cmd = format!("call setqflist([{items}])");
    let setup = [cmd.as_str()];
    let (shots, redir) = paged_case(&setup, ":clist", "q");
    assert_eq!(shots.len(), 2);
    assert_eq!(
        shots[0],
        [
            " 1 /nonexistent/rim-test:1: msg 1",
            " 2 /nonexistent/rim-test:2: msg 2",
            " 3 /nonexistent/rim-test:3: msg 3",
            " 4 /nonexistent/rim-test:4: msg 4",
            " 5 /nonexistent/rim-test:5: msg 5",
            "-- More --",
        ]
    );
    let rows: Vec<String> = (1..=5)
        .map(|i| format!("{i:>2} /nonexistent/rim-test:{i}: msg {i}"))
        .collect();
    assert_eq!(
        redir,
        format!("\n{}\n 6 /nonexistent/rim-test:6: ", rows.join("\n"))
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn tags_listing_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`): `:tags` keeps the typed command line as its first row (`msg_puts_title`
    // starts with a newline) and `do_tags` never checks `got_int`: `q` at `-- More --` sets `quit_more` and the listing goes on, the
    // whole list goes to the redirection, but the next page's prompt reads Ctrl+C at once (`get_keystroke` returns it while
    // `got_int` is set) and the screen is left without the hit-enter prompt (`wait_return` skips it for `quit_more`).
    let items = (1..=12)
        .map(|i| format!("{{'tagname': 'tag{i:02}', 'from': [1, {i}, 1, 0], 'matchnr': 1}}"))
        .collect::<Vec<_>>()
        .join(",");
    let cmd = format!("call settagstack(0, {{'items': [{items}]}})");
    let setup = [cmd.as_str()];
    let row = |i: usize| format!(" {i:>2}  1 {:<15} {i:>5}  a{i}", format!("tag{i:02}"));
    let win = [
        "a1",
        "a2",
        "a3",
        "a4",
        "a5",
        "                                1,1            Top",
    ];
    let (shots, redir) = paged_case(&setup, ":tags", "q");
    assert_eq!(shots.len(), 2);
    let mut first = vec![
        ":tags".to_string(),
        "  # TO tag         FROM line  in file/text".to_string(),
    ];
    first.extend([row(1), row(2), row(3), "-- More --".to_string()]);
    assert_eq!(shots[0], first);
    assert_eq!(shots[1], win);
    let all: Vec<String> = (1..=12).map(row).collect();
    assert_eq!(
        redir,
        format!(
            "\n\n  # TO tag         FROM line  in file/text\n{}\n>",
            all.join("\n")
        )
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn undolist_pages_as_neovim() {
    // Recorded from Neovim 0.13.0 at 50x6 (`tools/nvim_ui.py`, where the changes read "1 second ago"): the clock is frozen here;
    // `:undolist` starts with `msg_start`, the title then one row per leaf checked for `got_int` at the loop top, so `q` leaves the
    // newline before the fifth row in the redirection.
    undo::freeze_clock(1_000_000);
    let setup: Vec<String> = (1..=8)
        .flat_map(|i| [format!("normal! ox{i}"), "silent undo".to_string()])
        .collect();
    let setup: Vec<&str> = setup.iter().map(String::as_str).collect();
    let row = |i: usize| format!("{i:>6}       1  0 seconds ago");
    let (shots, redir) = paged_case(&setup, ":undolist", "q");
    assert_eq!(shots.len(), 2);
    let mut first = vec!["number changes  when               saved".to_string()];
    first.extend((1..=4).map(row));
    first.push("-- More --".to_string());
    assert_eq!(shots[0], first);
    let rows: Vec<String> = (1..=4).map(row).collect();
    assert_eq!(
        redir,
        format!(
            "\n\nnumber changes  when               saved\n{}\n",
            rows.join("\n")
        )
    );
}

/// 'winpinned' and 'scrolloffpad' as Neovim 0.13.0 has them (recorded with `nvim --clean --headless`).
#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn winpinned_windows_survive_fclose_and_only() {
    let mut e = ed("1\n2\n3\n4\n5\n6\n7\n8\n9\n10");
    let _ = e.frame(80, 24);
    script(
        &mut e,
        &[
            "normal! 2G",
            "let g:c = {'relative':'editor','row':1,'col':1,'width':5,'height':2}",
            "let ws = map(range(4), {_, i -> nvim_open_win(0, 0, extend(copy(g:c), {'zindex': 10+i}))})",
            "call setwinvar(ws[1], '&winpinned', 1)",
        ],
    );
    let wins = "echo string(map(nvim_tabpage_list_wins(0), 'index(ws, v:val)'))";
    // Without a range the count is the cursor line: the two highest floats close, the pinned one is passed over.
    assert_eq!(script(&mut e, &["fclose", wins]), "[-1, 1, 0]");
    assert_eq!(script(&mut e, &["fclose!", wins]), "[-1, 1]");
    assert_eq!(
        script(&mut e, &["call setwinvar(ws[1], '&wp', 0)", "fclose", wins]),
        "[-1]"
    );
    // `:only` keeps a pinned window and says nothing about it.
    assert_eq!(
        script(
            &mut e,
            &[
                "sp | vsp",
                "let w = win_getid()",
                "wincmd j",
                "call setwinvar(w, '&wp', 1)",
                "let v:errmsg = ''",
                "only",
                "echo winnr('$') (win_getid() != w) v:errmsg"
            ]
        ),
        "2 1 "
    );
    assert_eq!(
        script(
            &mut e,
            &["echo execute('setlocal so?') execute('setlocal sop?')"]
        ),
        "\n  scrolloff=-1 \n  scrolloffpad=-1"
    );
    assert_eq!(script(&mut e, &["echo &l:wp &g:sop &l:sop"]), "0 0 -1");
    assert_eq!(
        script(&mut e, &["setlocal sop=3", "echo &l:sop &g:sop"]),
        "3 0"
    );
    assert_eq!(
        script(&mut e, &["setlocal sop=-2"]),
        "E474: Invalid argument: sop=-2"
    );
}

/// `:setlocal` lists the unset window values of 'scrolloff', 'sidescrolloff' and 'scrolloffpad' as -1 (Neovim 0.13.0, 80 columns).
#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn setlocal_lists_unset_window_scrolloffs() {
    let mut e = ed("a");
    let _ = e.frame(80, 24);
    let lines = |e: &mut Editor, c: &str| {
        script(
            e,
            &[
                &format!("let g:l = split(execute('{c}'), \"\\n\")"),
                "echo join(filter(g:l, 'v:val =~ \"scrolloff\"'), '|')",
            ],
        )
    };
    // (The other items of rim's listing are not compared here: the editor of the tests has its own options.)
    let local = lines(&mut e, "setlocal");
    for item in ["scrolloff=-1 ", "scrolloffpad=-1 ", "sidescrolloff=-1"] {
        assert!(local.contains(item), "{item} in {local}");
    }
    script(&mut e, &["setlocal so=2"]);
    assert!(lines(&mut e, "setlocal").contains("scrolloff=2 "));
    let all = lines(&mut e, "setlocal all");
    for item in ["scrolloff=2 ", "scrolloffpad=-1 ", "sidescrolloff=-1"] {
        assert!(all.contains(item), "{item} in {all}");
    }
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe is reached")]
#[test]
fn marks_cut_steps_over_grapheme_clusters_as_neovim() {
    // Neovim 0.13.0: `mark_line` cuts over `split(text, '\zs')`, which keeps a ZWJ emoji sequence (and a flag) whole.
    let mut e = ed("abcdefghijkl\u{1F468}\u{200D}\u{1F469}\u{200D}\u{1F467}zz");
    e.frame(30, 6);
    e.command("mark a");
    let out = e.eval_text("execute('marks a')").unwrap();
    assert!(
        out.ends_with(" 0 abcdefghijkl\u{1F468}\u{200D}\u{1F469}\u{200D}\u{1F467}"),
        "{out:?}"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn gp_of_the_dot_register_moves_past_the_text() {
    // Recorded from Neovim 0.13: `PUT_CURSEND` stuffs `l` (not at the end of the line) or `j0` (linewise Visual).
    for (keys, out, cur) in [
        ("ixy\x1b0\".gp", "xxyy\nb", (0, 3)),
        ("ixy\x1b$\".gp", "xyxy\nb", (0, 3)),
        ("ixy\x1b0\".gP", "xyxy\nb", (0, 2)),
        ("ixy\x1bjV\".gp", "xy\nxy", (1, 1)),
        ("ixy\x1bj\".gp", "xy\nbxy", (1, 2)),
        ("ixy\x1bj$v\".gp", "xy\nxy", (1, 1)),
        ("ixy\x1bV\".gp", "xy\nb", (1, 0)),
    ] {
        let e = run("\nb", keys);
        assert_eq!(
            (text(&e).as_str(), (e.win.line, e.win.col)),
            (out, cur),
            "{keys:?}"
        );
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_paste_fires_the_put_events_of_nvim_put() {
    // Recorded from Neovim 0.13 (`nvim_paste()`): `nvim_put()` is `do_put('_', reg, ..)`; Replace mode sets the lines, no events.
    let setup = ":let g:l = [] | au TextPutPre * call add(g:l, ['pre', [v:event.regcontents, v:event.operator, v:event.regname, v:event.regtype, v:event.visual], getline(1, '$'), getcurpos()])\n\
                 :au TextPutPost * call add(g:l, ['post', [v:event.regcontents, v:event.operator, v:event.regname, v:event.regtype, v:event.visual], getline(1, '$'), getcurpos()])\n";
    let mut e = ed("one two\nthree");
    feed(&mut e, setup);
    feed(&mut e, "0w");
    e.paste_text("ab\ncd", -1);
    assert_eq!(
        e.eval("g:l").unwrap().echo(),
        "[['pre', [['ab', 'cd'], 'p', '_', 'v', v:false], ['one two', 'three'], [0, 1, 5, 0, 5]], ['post', [['ab', 'cd'], 'p', '_', 'v', v:false], ['one tab', 'cdwo', 'three'], [0, 1, 6, 0, 6]]]"
    );
    assert_eq!(e.eval("getcurpos()").unwrap().echo(), "[0, 2, 2, 0, 2]");
    let mut e = ed("one two\nthree");
    feed(&mut e, setup);
    feed(&mut e, "A");
    e.paste_text("xy", -1);
    feed(&mut e, "\x1b0R");
    e.paste_text("zz", -1);
    feed(&mut e, "\x1b");
    assert_eq!(
        e.eval("[g:l, getline(1, '$')]").unwrap().echo(),
        "[[['pre', [['xy'], 'P', '_', 'v', v:false], ['one two', 'three'], [0, 1, 8, 0, 8]], ['post', [['xy'], 'P', '_', 'v', v:false], ['one twoxy', 'three'], [0, 1, 10, 0, 10]]], ['zze twoxy', 'three']]"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn a_window_draws_with_its_highlight_namespace() {
    // `win_check_ns_hl`: the groups of the window's namespace (`nvim_win_set_hl_ns()`, or the global one of `nvim_set_hl_ns()`) draw it.
    let mut e = ed("abc");
    let draw = |e: &mut Editor| {
        // Tall enough that the messages piling up never reach row 1.
        let f = e.frame(20, 24);
        let _ = crate::editor::render::draw(&f, &mut e.shown, &mut std::io::sink());
    };
    feed(
        &mut e,
        ":let ns = nvim_create_namespace('t') | call nvim_set_hl(ns, 'Normal', {'bg': '#ff0000', 'ctermbg': 1})\n",
    );
    draw(&mut e);
    feed(&mut e, ":let a = screenattr(1, 1)\n");
    for set in ["call nvim_win_set_hl_ns(0, ns)", "call nvim_set_hl_ns(ns)"] {
        feed(&mut e, &format!(":{set}\n"));
        draw(&mut e);
        feed(&mut e, ":echo screenattr(1, 1) != a\n");
        assert_eq!(e.msg().lines().last(), Some("1"), "{set}");
        feed(
            &mut e,
            ":call nvim_win_set_hl_ns(0, -1) | call nvim_set_hl_ns(0)\n",
        );
        draw(&mut e);
        feed(&mut e, ":echo screenattr(1, 1) == a\n");
        assert_eq!(e.msg().lines().last(), Some("1"), "{set}");
    }
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
)]
#[test]
fn message_scroll_draws_as_neovim_does() {
    // `msgscroll.cases` (`tools/msgscroll_oracle.py`): the 24 rows after a command line whose messages may scroll the screen up
    // (`need_wait_return` of `msg_puts_display`, `msg_start`, `msg_check`), as a UI of Neovim 0.13.0 gets them. `RIM_MSGSCROLL_SHOW=<n>`
    // prints case `n` row by row.
    screens_as_neovim(
        include_str!("msgscroll.cases"),
        "RIM_MSGSCROLL_SHOW",
        |_| true,
    );
}

#[cfg_attr(miri, ignore = "safe editor logic; no unsafe")]
#[test]
fn message_groups_alike_in_one_color_plane_stay_apart() {
    // An attribute of Neovim keeps both color planes: two groups drawn alike in the plane in use are still two attributes.
    let mut e = ed("");
    script(
        &mut e,
        &[
            "set notermguicolors",
            "hi A ctermfg=1 guifg=#ff0000",
            "hi B ctermfg=1 guifg=#00ff00",
            "echohl A | echo 'aa' | echohl B | echon 'bb' | echohl None",
        ],
    );
    let f = e.frame(80, 24);
    let _ = crate::editor::render::draw(&f, &mut e.shown, &mut std::io::sink());
    let attr = |c| e.shown.cell(23, c).unwrap_or_default().1;
    assert_eq!(e.shown.cell(23, 0).unwrap_or_default().0, "a");
    assert_eq!(attr(0), attr(1));
    assert_eq!(attr(2), attr(3));
    assert_ne!(attr(0), attr(2));
}
