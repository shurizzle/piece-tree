use super::{caps::Env, *};

fn xterm() -> Tui {
    let env = Env {
        term: "xterm-256color".into(),
        ..Env::default()
    };
    let mut tui = Tui::new(Caps::builtin_for(&env));
    tui.grid_resize(10, 5);
    tui.grid_clear();
    tui.take();
    tui
}

fn line(tui: &mut Tui, row: i32, col: i32, text: &str, attr: u32) {
    let chunk: Vec<Schar> = text.chars().map(|c| c as u32).collect();
    let attrs = vec![attr; chunk.len()];
    tui.raw_line(
        row,
        col..col + chunk.len() as i32,
        (col + chunk.len() as i32, 0),
        &chunk,
        &attrs,
    );
}

fn row_text(tui: &Tui, row: i32) -> String {
    (0..10)
        .map(|c| char::from_u32(tui.cell(row, c).data).unwrap_or('?'))
        .collect()
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn clear_of_the_whole_screen_is_one_code() {
    let mut tui = Tui::new(Caps::builtin_for(&Env {
        term: "xterm-256color".into(),
        ..Env::default()
    }));
    tui.grid_resize(10, 5);
    tui.grid_clear();
    // The attributes are set to the default first, the terminal's own clear does the rest.
    assert_eq!(tui.take(), "\x1b(B\x1b[m\x1b[H\x1b[2J");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn a_line_of_cells_is_moved_to_and_printed() {
    let mut tui = xterm();
    line(&mut tui, 1, 2, "abc", 0);
    assert_eq!(tui.take(), "\x1b[2;3Habc");
    // The next cells follow the cursor.
    line(&mut tui, 1, 5, "d", 0);
    assert_eq!(tui.take(), "d");
    assert_eq!(&row_text(&tui, 1)[..6], "  abcd");
    // Left of the cursor: back spaces, then a parameter.
    line(&mut tui, 1, 4, "x", 0);
    assert_eq!(tui.take(), "\x08\x08x");
    // To the left margin: CR (and, as in Neovim's `cursor_goto`, the absolute move that follows when the row is the same).
    line(&mut tui, 1, 0, "y", 0);
    assert_eq!(tui.take(), "\r\x1b[2;1Hy");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn the_cursor_takes_the_cheapest_way() {
    let mut tui = xterm();
    line(&mut tui, 2, 3, "a", 0);
    tui.take();
    // Down one row in the same column the cell has moved on from: cursor at (2,4).
    line(&mut tui, 3, 4, "b", 0);
    assert_eq!(tui.take(), "\nb");
    line(&mut tui, 3, 9, "c", 0);
    assert_eq!(tui.take(), "\x1b[4Cc");
    // The top left corner is home.
    line(&mut tui, 0, 0, "d", 0);
    assert_eq!(tui.take(), "\x1b[Hd");
    // Far up in the same column: a parameter.
    let mut tui = xterm();
    line(&mut tui, 4, 3, "a", 0);
    tui.take();
    tui.cursor_goto(1, 4);
    assert_eq!(tui.take(), "\x1b[3A");
    tui.cursor_goto(0, 7);
    assert_eq!(tui.take(), "\x1b[1;8H");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn attributes_are_set_and_reset_by_what_differs() {
    let mut tui = xterm();
    let bold = tui.attr_id(HlAttrs {
        fg: Some(hl::Color::Ansi(214)),
        bg: None,
        attrs: Attrs::BOLD,
        hidden: Default::default(),
        blend: 0,
        tag: 0,
    });
    let plain = tui.attr_id(HlAttrs {
        fg: Some(hl::Color::Rgb(1, 2, 3)),
        bg: Some(hl::Color::Ansi(3)),
        attrs: Attrs::default(),
        hidden: Default::default(),
        blend: 0,
        tag: 0,
    });
    line(&mut tui, 0, 1, "a", bold);
    assert_eq!(tui.take(), "\x1b[C\x1b[1m\x1b[38;5;214ma");
    // The same attributes again print nothing but the cell.
    line(&mut tui, 0, 2, "b", bold);
    assert_eq!(tui.take(), "b");
    line(&mut tui, 0, 3, "c", plain);
    assert_eq!(tui.take(), "\x1b(B\x1b[m\x1b[38;2;1;2;3m\x1b[43mc");
    let undercurl = tui.attr_id(HlAttrs {
        fg: None,
        bg: None,
        attrs: Attrs::UNDERCURL,
        hidden: Default::default(),
        blend: 0,
        tag: 0,
    });
    line(&mut tui, 0, 4, "d", undercurl);
    // Without `Smulx` an undercurl is a plain underline.
    assert_eq!(tui.take(), "\x1b(B\x1b[m\x1b[4md");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn default_colors_are_used_where_an_attribute_has_none() {
    let mut tui = xterm();
    tui.default_colors_set(HlAttrs {
        fg: Some(hl::Color::Ansi(7)),
        bg: Some(hl::Color::Ansi(17)),
        attrs: Attrs::default(),
        hidden: Default::default(),
        blend: 0,
        tag: 0,
    });
    // The whole grid is drawn again at the next flush; only the colors are looked at here.
    tui.take();
    line(&mut tui, 0, 1, "a", 0);
    // One cell right of where the cursor is; no reset first, the attributes before were the default ones.
    assert_eq!(tui.take(), "\x1b[C\x1b[37m\x1b[48;5;17ma");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn clears_use_the_cheapest_code() {
    let mut tui = xterm();
    // To the end of the row: EL. In the middle and wide: ECH. Narrow: spaces.
    tui.raw_line(1, 0..0, (10, 0), &[], &[]);
    assert_eq!(tui.take(), "\n\x1b[K");
    tui.raw_line(2, 1..1, (8, 0), &[], &[]);
    assert_eq!(tui.take(), "\x1b[3;2H\x1b[7X");
    tui.raw_line(3, 1..1, (4, 0), &[], &[]);
    assert_eq!(tui.take(), "\n   ");
    // Below the rows, to the end of the screen: ED.
    tui.clear_region(2, 5, 0, 10, 0);
    let out = tui.take();
    assert!(out.ends_with("\x1b[J"), "{out:?}");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn a_terminal_without_bce_does_not_clear_with_a_background() {
    let env = Env {
        term: "tmux-256color".into(),
        ..Env::default()
    };
    let mut tui = Tui::new(Caps::builtin_for(&env));
    tui.grid_resize(10, 5);
    let blue = tui.attr_id(HlAttrs {
        fg: None,
        bg: Some(hl::Color::Ansi(4)),
        attrs: Attrs::default(),
        hidden: Default::default(),
        blend: 0,
        tag: 0,
    });
    tui.raw_line(0, 0..0, (10, blue), &[], &[]);
    let out = tui.take();
    assert!(
        out.contains("\x1b[44m") && out.ends_with("          ") && !out.contains("\x1b[K"),
        "{out:?}"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn a_scroll_of_the_screen_deletes_or_inserts_lines() {
    let mut tui = xterm();
    line(&mut tui, 0, 0, "aaaa", 0);
    line(&mut tui, 1, 0, "bbbb", 0);
    line(&mut tui, 2, 0, "cccc", 0);
    tui.take();
    tui.grid_scroll(0, 5, 0, 10, 1);
    assert_eq!(tui.take(), "\x1b[H\x1b[M");
    assert_eq!(&row_text(&tui, 0)[..4], "bbbb");
    tui.grid_scroll(0, 5, 0, 10, -2);
    assert_eq!(tui.take(), "\x1b[2L");
    assert_eq!(&row_text(&tui, 2)[..4], "bbbb");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn a_scroll_of_some_rows_sets_the_region_and_puts_it_back() {
    let mut tui = xterm();
    tui.grid_scroll(1, 4, 0, 10, 2);
    // The region of the rows (1-based), the cursor on its first row, the lines, the region of the whole screen.
    assert_eq!(tui.take(), "\x1b[2;4r\x1b[2;1H\x1b[2M\x1b[r");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn a_scroll_of_some_columns_needs_the_margins_and_puts_them_back_first() {
    let mut tui = xterm();
    tui.has_left_and_right_margin_mode = true;
    tui.grid_scroll(1, 4, 2, 7, 1);
    // As Neovim does: the margins are set to the whole width before the mode is off (WezTerm keeps them otherwise).
    assert_eq!(
        tui.take(),
        "\x1b[2;4r\x1b[?69h\x1b[3;7s\x1b[2;3H\x1b[M\x1b[r\x1b[1;10s\x1b[?69l"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn a_scroll_the_terminal_cannot_do_is_drawn_again_from_the_grid() {
    let mut tui = xterm();
    line(&mut tui, 1, 2, "abcde", 0);
    line(&mut tui, 2, 2, "fghij", 0);
    tui.take();
    // No margins: the columns 2..7 of the rows 1..4 move up one row; the grid moves and the rows are drawn again at the flush.
    tui.grid_scroll(1, 4, 2, 7, 1);
    assert_eq!(tui.take(), "");
    assert_eq!(&row_text(&tui, 1)[2..7], "fghij");
    let mut out = Vec::new();
    tui.flush(&mut out).unwrap();
    let out = String::from_utf8(out).unwrap();
    assert!(
        out.contains("fghij") && out.starts_with("\x1b[?25l") && out.ends_with("\x1b[?25h"),
        "{out:?}"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn invalid_regions_that_touch_are_one() {
    let mut tui = xterm();
    tui.invalidate(0, 2, 0, 4);
    tui.invalidate(2, 4, 4, 8);
    tui.invalidate(0, 1, 9, 10);
    assert_eq!(tui.invalid.len(), 2);
    tui.grid_resize(6, 3);
    assert!(tui.invalid.iter().all(|r| r.bot <= 3 && r.right <= 6));
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn a_flush_is_one_synchronized_update_or_has_the_cursor_hidden() {
    let mut tui = xterm();
    line(&mut tui, 0, 0, "a", 0);
    let mut out = Vec::new();
    tui.flush(&mut out).unwrap();
    assert_eq!(String::from_utf8(out).unwrap(), "\x1b[?25la\x1b[H\x1b[?25h");
    // Nothing to write: nothing is.
    let mut out = Vec::new();
    tui.flush(&mut out).unwrap();
    assert!(out.is_empty());
    tui.has_sync_mode = true;
    line(&mut tui, 0, 1, "b", 0);
    tui.row = 2;
    let mut out = Vec::new();
    tui.flush(&mut out).unwrap();
    assert_eq!(
        String::from_utf8(out).unwrap(),
        "\x1b[?2026h\x1b[Cb\r\n\n\x1b[?2026l"
    );
}

fn style(ss: u8, color: crate::editor::cursor::Color) -> Option<crate::editor::cursor::Style> {
    Some(crate::editor::cursor::Style { ss, color })
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn the_shape_of_the_cursor_is_written_when_it_changes() {
    use crate::editor::cursor::Color::Default;
    let mut tui = xterm();
    tui.set_cursor_style(style(6, Default));
    assert_eq!(tui.take(), "\x1b[6 q");
    tui.set_cursor_style(style(6, Default));
    assert_eq!(tui.take(), "");
    tui.set_cursor_style(style(4, Default));
    assert_eq!(tui.take(), "\x1b[4 q");
    tui.set_cursor_style(None);
    assert_eq!(tui.take(), "\x1b[0 q");
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn the_color_of_the_cursor_is_set_reset_and_hides_it_as_tui_set_mode_does() {
    use crate::editor::cursor::Color::{Default, Group, Keep};
    let mut tui = xterm();
    // `Cs` of xterm takes a string.
    tui.set_cursor_style(style(
        2,
        Group {
            invisible: false,
            inverse: false,
            bg: Some((0xff, 0x80, 0)),
        },
    ));
    assert_eq!(tui.take(), "\x1b]12;#ff8000\x07\x1b[2 q");
    assert!(crate::editor::CURSOR_COLORED.load(std::sync::atomic::Ordering::Relaxed));
    // A group of no color, or without 'termguicolors', leaves it.
    tui.set_cursor_style(style(2, Keep));
    assert_eq!(tui.take(), "\x1b[2 q");
    // `reverse` gives the terminal's color back, but the color stays marked as set, as in Neovim.
    tui.set_cursor_style(style(
        2,
        Group {
            invisible: false,
            inverse: true,
            bg: Some((1, 2, 3)),
        },
    ));
    assert_eq!(tui.take(), "\x1b]112\x07\x1b[2 q");
    // No group: reset once.
    tui.set_cursor_style(style(2, Default));
    assert_eq!(tui.take(), "\x1b]112\x07\x1b[2 q");
    assert!(!crate::editor::CURSOR_COLORED.load(std::sync::atomic::Ordering::Relaxed));
    tui.set_cursor_style(style(1, Default));
    assert_eq!(tui.take(), "\x1b[1 q");
    // `blend=100` hides the cursor at the end of the flush.
    tui.set_cursor_style(style(
        2,
        Group {
            invisible: true,
            inverse: false,
            bg: Some((1, 2, 3)),
        },
    ));
    tui.take();
    let mut out = Vec::new();
    tui.flush(&mut out).unwrap();
    assert_eq!(String::from_utf8(out).unwrap(), "\x1b[?25l");
    // Shown again, with the color reset, when the mode has none.
    tui.set_cursor_style(style(2, Default));
    let mut out = Vec::new();
    tui.flush(&mut out).unwrap();
    assert_eq!(
        String::from_utf8(out).unwrap(),
        "\x1b]112\x07\x1b[2 q\x1b[?25h"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn wide_chars_print_once_and_move_the_cursor_two_cells() {
    let mut tui = xterm();
    let wide = tui.schar("日");
    let cluster = tui.schar("e\u{301}");
    tui.raw_line(
        0,
        0..4,
        (4, 0),
        &[wide, 0, cluster, 'x' as u32],
        &[0, 0, 0, 0],
    );
    assert_eq!(tui.take(), "日e\u{301}x");
    assert_eq!(tui.clusters(), 1);
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn the_screen_is_entered_and_left_by_the_entry() {
    let (enter, leave) = Caps::builtin().enter_leave();
    assert_eq!(enter, b"\x1b[?1049h\x1b[?1h\x1b=\x1b[?2004h\x1b[?1004h");
    // The terminal's own shape, the cursor shown, the main screen.
    assert_eq!(
        String::from_utf8(leave).unwrap(),
        "\x1b[?1004l\x1b[?2004l\x1b[?12l\x1b[?25h\x1b[?1l\x1b>\x1b[?1049l"
    );
}

#[cfg_attr(
    miri,
    ignore = "safe editor logic; the unsafe of rim is reached by the reader_*, rc and env tests"
)]
#[test]
fn the_bell_is_a_bell_or_a_flash() {
    let mut tui = xterm();
    tui.bell(false);
    assert_eq!(tui.take(), "\x07");
    tui.bell(true);
    assert_eq!(tui.take(), "\x1b[?5h\x1b[?5l");
}
