//! What the terminal sends: the bytes of the tty, parsed by `termina` into the key, mouse and paste events the editor takes (`keys.rs`: the
//! types are its own). Reading the tty is `evloop.rs` and `tty.rs`: a file descriptor of the event loop, or, where the poller cannot take
//! one (kqueue and a tty opened by name, on macOS), a thread.
//!
//! `termina::Parser` has no clock: `parse(bytes, true)` keeps a sequence that may go on (a lone `ESC` is one), and `parse(&[], false)`
//! gives it up. `Input::flush` is that second call, which the loop makes when `'ttimeoutlen'` passes with nothing more (`Input::wait_since`
//! is when the wait began). That is what Vim does with key codes, and what a parser that decides on what one read returned cannot.

use std::collections::VecDeque;
use std::time::Instant;

use crate::keys::{KeyCode, KeyEvent, KeyEventKind, KeyModifiers, MouseEvent};

/// An event of the terminal that the editor takes.
#[derive(Debug, PartialEq)]
pub enum InEvent {
    Key(KeyEvent),
    Mouse(MouseEvent),
    Paste(String),
    /// The terminal window got (true) or lost the focus (`?1004h`).
    Focus(bool),
}

/// The parser, and what it has made that nobody has taken yet.
#[derive(Default)]
pub struct Input {
    parser: termina::Parser,
    out: VecDeque<InEvent>,
    /// When the last bytes that may be the start of a sequence came (an `ESC` was in them); `flush` clears it.
    since: Option<Instant>,
}

impl Input {
    /// Parses what one read returned. The parser always waits for more: only `flush` gives up a sequence.
    pub fn feed(&mut self, bytes: &[u8], now: Instant) {
        if bytes.is_empty() {
            return;
        }
        self.parser.parse(bytes, true);
        // A sequence can only be waiting if an `ESC` has come; plain typing never starts the clock.
        if bytes.contains(&0x1b) || self.since.is_some() {
            self.since = Some(now);
        }
        self.drain();
    }

    /// Gives up the sequence that waits (`'ttimeoutlen'` is over): a lone `ESC` is the key `Esc`.
    pub fn flush(&mut self) {
        self.since = None;
        self.parser.parse(&[], false);
        self.drain();
    }

    /// When the bytes that may go on began to wait, if any do.
    pub fn wait_since(&self) -> Option<Instant> {
        self.since
    }

    /// Whether events are made and not yet taken.
    pub fn has_events(&self) -> bool {
        !self.out.is_empty()
    }

    /// Takes a `CTRL-C` out of what waits, if there is one: `:sleep` ends on it, and every other event stays.
    pub fn take_ctrl_c(&mut self) -> bool {
        let at = self.out.iter().position(|e| matches!(e, InEvent::Key(k) if k.code == KeyCode::Char('c') && k.modifiers == KeyModifiers::CONTROL));
        at.and_then(|i| self.out.remove(i)).is_some()
    }

    pub fn peek(&self) -> Option<&InEvent> {
        self.out.front()
    }

    pub fn pop(&mut self) -> Option<InEvent> {
        self.out.pop_front()
    }

    fn drain(&mut self) {
        while let Some(ev) = self.parser.pop() {
            let ev = match ev {
                // Only a press (the Kitty protocol is not asked for, so no other kind should come), and without the lock bits: a key must not
                // be another key because of Caps Lock.
                termina::Event::Key(mut k) if k.kind == KeyEventKind::Press => {
                    k.modifiers -= KeyModifiers::CAPS_LOCK | KeyModifiers::NUM_LOCK;
                    Some(InEvent::Key(k))
                }
                termina::Event::Mouse(mut m) => {
                    m.modifiers -= KeyModifiers::CAPS_LOCK | KeyModifiers::NUM_LOCK;
                    Some(InEvent::Mouse(m))
                }
                termina::Event::Paste(s) => Some(InEvent::Paste(s)),
                termina::Event::FocusIn => Some(InEvent::Focus(true)),
                termina::Event::FocusOut => Some(InEvent::Focus(false)),
                // The replies of the terminal that the editor asks for are read by `main::query_terminal`, not here.
                _ => None,
            };
            self.out.extend(ev);
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::keys::{KeyCode, MouseButton, MouseEventKind};

    fn events(chunks: &[&[u8]], flush: bool) -> Vec<InEvent> {
        let mut i = Input::default();
        let now = Instant::now();
        for c in chunks {
            i.feed(c, now);
        }
        if flush {
            i.flush();
        }
        std::iter::from_fn(|| i.pop()).collect()
    }

    fn k(code: KeyCode, m: KeyModifiers) -> InEvent {
        InEvent::Key(KeyEvent::new(code, m))
    }

    const NONE: KeyModifiers = KeyModifiers::NONE;

    #[cfg_attr(miri, ignore = "safe logic; the parser of termina is not what Miri is for here")]
    #[test]
    fn keys_are_the_ones_the_editor_names() {
        let c = KeyModifiers::CONTROL;
        for (bytes, want) in [
            (&b"a"[..], k(KeyCode::Char('a'), NONE)),
            ("é".as_bytes(), k(KeyCode::Char('é'), NONE)),
            (b"\x01", k(KeyCode::Char('a'), c)),
            (b"\x1bx", k(KeyCode::Char('x'), KeyModifiers::ALT)),
            (b"\x7f", k(KeyCode::Backspace, NONE)),
            (b"\r", k(KeyCode::Enter, NONE)),
            (b"\t", k(KeyCode::Tab, NONE)),
            (b"\x1b[A", k(KeyCode::Up, NONE)),
            (b"\x1bOA", k(KeyCode::Up, NONE)),
            (b"\x1b[1;5C", k(KeyCode::Right, c)),
            (b"\x1b[1;2A", k(KeyCode::Up, KeyModifiers::SHIFT)),
            (b"\x1b[Z", k(KeyCode::BackTab, KeyModifiers::SHIFT)),
            (b"\x1bOP", k(KeyCode::Function(1), NONE)),
            (b"\x1b[15~", k(KeyCode::Function(5), NONE)),
            (b"\x1b[3~", k(KeyCode::Delete, NONE)),
            (b"\x1b[H", k(KeyCode::Home, NONE)),
            (b"\x1b[97;5u", k(KeyCode::Char('a'), c)),
        ] {
            assert_eq!(events(&[bytes], false), [want], "{bytes:?}");
        }
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn a_lone_esc_waits_for_the_flush_and_a_split_sequence_does_not_break() {
        let mut i = Input::default();
        let t = Instant::now();
        i.feed(b"\x1b", t);
        assert_eq!((i.pop(), i.wait_since()), (None, Some(t)));
        i.flush();
        assert_eq!((i.pop(), i.wait_since()), (Some(k(KeyCode::Escape, NONE)), None));
        // `ESC [` and then `A`: one key, however long between, and a flush of what waits gives it up only if it cannot go on.
        i.feed(b"\x1b[", t);
        i.flush();
        assert_eq!(i.pop(), None);
        i.feed(b"A", t);
        assert_eq!(i.pop(), Some(k(KeyCode::Up, NONE)));
        // Plain typing never starts the clock.
        i.feed(b"abc", t);
        assert_eq!(i.wait_since(), None);
        assert_eq!(std::iter::from_fn(|| i.pop()).count(), 3);
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn esc_then_a_key_in_one_read_is_alt() {
        assert_eq!(events(&[b"\x1b", b"j"], true), [k(KeyCode::Char('j'), KeyModifiers::ALT)]);
        assert_eq!(events(&[b"\x1b"], true), [k(KeyCode::Escape, NONE)]);
        assert_eq!(events(&[b"\x1b\x1b"], true), [k(KeyCode::Escape, NONE)]);
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn mouse_and_paste() {
        let m = |kind, column, row, modifiers| InEvent::Mouse(MouseEvent { kind, column, row, modifiers });
        assert_eq!(events(&[b"\x1b[<0;10;5M"], false), [m(MouseEventKind::Down(MouseButton::Left), 9, 4, NONE)]);
        assert_eq!(events(&[b"\x1b[<32;11;5M"], false), [m(MouseEventKind::Drag(MouseButton::Left), 10, 4, NONE)]);
        assert_eq!(events(&[b"\x1b[<68;10;5M"], false), [m(MouseEventKind::ScrollUp, 9, 4, KeyModifiers::SHIFT)]);
        assert_eq!(events(&[b"\x1b[<66;10;5M"], false), [m(MouseEventKind::ScrollLeft, 9, 4, NONE)]);
        assert_eq!(events(&[b"\x1b[200~hel", b"lo\nx\x1b[2", b"01~"], false), [InEvent::Paste("hello\nx".into())]);
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn what_the_editor_does_not_take_is_dropped() {
        // The answer to a request of the mode `2026`.
        assert_eq!(events(&[b"\x1b[?2026;2$y"], false), []);
        assert_eq!(events(&[b"\x1b[I", b"\x1b[O"], false), [InEvent::Focus(true), InEvent::Focus(false)]);
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn ctrl_c_is_taken_and_the_rest_stays() {
        let mut i = Input::default();
        i.feed(b"ab\x03c", Instant::now());
        assert!(i.take_ctrl_c());
        assert!(!i.take_ctrl_c());
        let keys: Vec<_> = std::iter::from_fn(|| i.pop()).collect();
        assert_eq!(keys, [k(KeyCode::Char('a'), NONE), k(KeyCode::Char('b'), NONE), k(KeyCode::Char('c'), NONE)]);
    }
}
