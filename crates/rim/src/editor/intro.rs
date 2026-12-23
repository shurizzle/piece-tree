//! The intro screen (`version.c` `intro_message`, `do_intro_line`, `ex_intro`): shown over an empty buffer at startup, and by `:intro`.

use super::{
    Editor, FIRST_WIN_ID,
    render::{Span, Style, str_width},
};

/// The lines of the intro, top to bottom; the first three are the logo.
fn lines() -> [String; 13] {
    [
        "┌─╮ ┬ ┬╮╭┬".into(),
        "├┬╯ │ │╲╱│".into(),
        "│╰╲ ┴ ┴  ┴".into(),
        String::new(),
        format!("RIM v{}", env!("CARGO_PKG_VERSION")),
        SEP.into(),
        "A modal editor on a piece tree".into(),
        "rim is open source and freely distributable".into(),
        SEP.into(),
        command(":q<Enter>", "to exit"),
        command(":w<Enter>", "to write"),
        command(":set all<Enter>", "for the options"),
        SEP.into(),
    ]
}

/// A `type  :command<Enter>  what it does` line, as wide as `SEP`.
fn command(cmd: &str, what: &str) -> String {
    format!("type  {cmd:<19}{what:<18}")
}

const SEP: &str = "───────────────────────────────────────────";
const LOGO_LINES: usize = 3;

impl Editor {
    /// `may_show_intro`: an empty buffer without a name, the first buffer and window and no other, and no `I` in 'shortmess'.
    pub(super) fn may_show_intro(&self) -> bool {
        self.buf.doc.text().is_empty()
            && self.buf.path.is_none()
            && self.buf.id == 1
            && self.win.id == FIRST_WIN_ID
            // `one_window(curwin)`: floats do not count.
            && self.window_ids().len() == 1
            && !self.buf.opts.shortmess('I')
    }

    /// `intro_message`: the rows of the intro on a screen of `w` × `h` cells, as `(row, column, spans)`. `area_h` is the height of the
    /// windows with their status lines (`topframe->fr_height`); `colon` is `:intro`, which shows it whatever the size.
    pub(super) fn intro_rows(
        &self,
        w: usize,
        h: usize,
        area_h: usize,
        colon: bool,
    ) -> Vec<(usize, usize, Vec<Span>)> {
        let lines = lines();
        let mut blank = h as isize - (lines.len() as isize - 1);
        // Don't overwrite a status line.
        if self.buf.opts.laststatus > 1 {
            blank -= h as isize - area_h as isize;
        }
        let top = (blank.max(0) / 2) as usize;
        if !(top >= 2 && w >= 50 || colon) {
            return Vec::new();
        }
        (top..)
            .zip(lines.iter().enumerate())
            .filter(|&(row, (_, mesg))| !mesg.is_empty() && row + 1 < h)
            .map(|(row, (i, mesg))| {
                (
                    row,
                    w.saturating_sub(str_width(mesg)) / 2,
                    self.intro_line(mesg, i < LOGO_LINES),
                )
            })
            .collect()
    }

    /// `do_intro_line`: the spans of a line of the intro with its highlights.
    fn intro_line(&self, mesg: &str, is_logo: bool) -> Vec<Span> {
        let env = self.buf.opts.env();
        let group = |name: &str| {
            self.hl_groups
                .style(name, env)
                .map_or(Style::Plain, Style::Syntax)
        };
        let mut spans: Vec<Span> = Vec::new();
        let mut push = |style: Style, text: &str| match spans.last_mut() {
            Some(s) if s.style == style => s.text.push_str(text),
            _ if !text.is_empty() => spans.push(Span {
                style,
                text: text.into(),
            }),
            _ => {}
        };
        if is_logo {
            // The box-drawing characters are `Special`, from the first `╲` on `String`.
            let (special, string) = (group("Special"), group("String"));
            let mut seen_diagonal = false;
            for c in mesg.chars() {
                seen_diagonal |= c == '╲';
                let style = if c.is_ascii() {
                    Style::Plain
                } else if seen_diagonal {
                    string
                } else {
                    special
                };
                push(style, c.encode_utf8(&mut [0; 4]));
            }
            return spans;
        }
        if mesg.starts_with("RIM v") {
            push(group("String"), mesg);
            return spans;
        }
        if mesg.starts_with('─') {
            push(group("NonText"), mesg);
            return spans;
        }
        // `:command<Enter>`: the `:` and the key are `SpecialKey`, the command `Identifier`.
        let (key, ident) = (group("SpecialKey"), group("Identifier"));
        let mut rest = mesg;
        while !rest.is_empty() {
            // A piece ends before a `<` or after a `>`.
            let l = rest
                .char_indices()
                .skip(1)
                .find(|&(i, c)| c == '<' || rest.as_bytes()[i - 1] == b'>')
                .map_or(rest.len(), |(i, _)| i);
            let p = &rest[..l];
            if p.starts_with('<') {
                push(key, p);
            } else if let Some(colon) = p.find(':')
                && rest[l..].starts_with('<')
            {
                push(Style::Plain, &p[..colon]);
                push(key, ":");
                push(ident, &p[colon + 1..]);
            } else {
                push(Style::Plain, p);
            }
            rest = &rest[l..];
        }
        spans
    }
}

#[cfg(test)]
mod tests {
    use super::super::tests::{ed, feed, script};
    use super::*;

    fn intro_ed() -> Editor {
        let mut e = ed("");
        e.buf.path = None;
        e.still_may_intro = true;
        e
    }

    fn text(spans: &[Span]) -> String {
        spans.iter().map(|s| s.text.as_str()).collect()
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn intro_is_centered_on_an_empty_buffer() {
        let mut e = intro_ed();
        let f = e.frame(80, 24);
        // 24 rows, 13 lines: (24 - 12) / 2, less half the rows below the windows with 'laststatus' 2.
        let row = (24 - 12 - if e.buf.opts.laststatus > 1 { 1 } else { 0 }) / 2;
        let logo = text(&f.rows[row]);
        assert_eq!(logo.trim_start_matches('~').trim(), "┌─╮ ┬ ┬╮╭┬");
        assert_eq!(logo.find('┌'), Some((80 - 10) / 2));
        let version = text(&f.rows[row + 4]);
        assert_eq!(
            version.trim_start_matches('~').trim(),
            format!("RIM v{}", env!("CARGO_PKG_VERSION"))
        );
        assert!(text(&f.rows[row + 9]).contains("type  :q<Enter>"));
        // The rows past the intro are the window's.
        assert_eq!(text(&f.rows[row + 13]).trim_end(), "~");
        assert!(f.rows.iter().all(|r| str_width(&text(r)) <= 80));
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn intro_goes_away_for_good() {
        let mut e = intro_ed();
        assert!(text(&e.frame(80, 24).rows[6]).contains('┌'));
        feed(&mut e, "ix\x1b");
        assert_eq!(text(&e.frame(80, 24).rows[6]).trim_end(), "~");
        feed(&mut e, "u");
        assert!(e.buf.doc.text().is_empty());
        assert_eq!(text(&e.frame(80, 24).rows[6]).trim_end(), "~");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn intro_is_not_shown() {
        let shown = |e: &mut Editor, w: usize, h: usize| {
            e.frame(w, h).rows.iter().any(|r| text(r).contains("RIM v"))
        };
        let mut e = intro_ed();
        assert!(shown(&mut e, 50, 17));
        // Too narrow, too low: it waits for a bigger screen.
        assert!(!shown(&mut e, 49, 24));
        assert!(!shown(&mut e, 80, 15));
        assert!(shown(&mut e, 80, 24));
        // Not without the flag (`Editor::new`, the tests), with a name, with `I` in 'shortmess', with two windows.
        assert!(!shown(&mut ed(""), 80, 24));
        let mut e = intro_ed();
        e.buf.path = Some("x".into());
        assert!(!shown(&mut e, 80, 24));
        let mut e = intro_ed();
        script(&mut e, &["set shm+=I"]);
        assert!(!shown(&mut e, 80, 24));
        let mut e = intro_ed();
        script(&mut e, &["split"]);
        assert!(!shown(&mut e, 80, 24));
        script(&mut e, &["only"]);
        assert!(!shown(&mut e, 80, 24));
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn intro_keeps_the_status_line_with_laststatus_2() {
        let mut e = intro_ed();
        // 16 rows, 15 of them windows: 'laststatus' 2 leaves the row below them out, (16 - 12 - 1) / 2 is too close to the top.
        script(&mut e, &["set ls=2"]);
        assert!(e.intro_rows(80, 16, 15, false).is_empty());
        script(&mut e, &["set ls=1"]);
        assert_eq!(e.intro_rows(80, 16, 15, false)[0].0, 2);
        // `:intro` shows it whatever the size, but never on the last row.
        let rows = e.intro_rows(80, 13, 12, true);
        assert!(rows.iter().all(|&(r, _, _)| r < 12));
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn intro_highlights() {
        let e = intro_ed();
        let g = |n: &str| Style::Syntax(e.hl_groups.style(n, e.buf.opts.env()).unwrap());
        let spans = e.intro_line("type  :set all<Enter>    for", false);
        let got: Vec<(Style, &str)> = spans.iter().map(|s| (s.style, s.text.as_str())).collect();
        assert_eq!(
            got,
            [
                (Style::Plain, "type  "),
                (g("SpecialKey"), ":"),
                (g("Identifier"), "set all"),
                (g("SpecialKey"), "<Enter>"),
                (Style::Plain, "    for")
            ]
        );
        assert_eq!(
            e.intro_line(SEP, false),
            [Span {
                style: g("NonText"),
                text: SEP.into()
            }]
        );
        let logo = e.intro_line("├┬╯ │ │╲╱│", true);
        assert_eq!(
            logo.iter().map(|s| s.style).collect::<Vec<_>>(),
            [
                g("Special"),
                Style::Plain,
                g("Special"),
                Style::Plain,
                g("Special"),
                g("String")
            ]
        );
        assert_eq!(logo[5].text, "╲╱│");
    }

    #[cfg_attr(miri, ignore = "safe editor logic")]
    #[test]
    fn intro_command_clears_and_waits_for_a_key() {
        let mut e = ed("one\ntwo");
        feed(&mut e, ":intro\n");
        let f = e.frame(40, 20);
        assert!(f.rows.iter().any(|r| text(r).contains("RIM v")));
        assert!(!f.rows.iter().any(|r| text(r).contains("one")));
        // The key that ends it does nothing else.
        feed(&mut e, "x");
        assert_eq!(e.buf.doc.text().to_string(), "one\ntwo");
        let f = e.frame(40, 20);
        assert!(text(&f.rows[0]).contains("one"));
    }
}
