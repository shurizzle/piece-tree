//! What the terminal sends: the bytes of the tty, parsed by `termina` into the key, mouse and paste events the editor takes (`keys.rs`: the
//! types are its own). Reading the tty is `evloop.rs` and `tty.rs`: a file descriptor of the event loop, or, where the poller cannot take
//! one (kqueue and a tty opened by name, on macOS), a thread.
//!
//! `termina::Parser` has no clock: `parse(bytes, true)` keeps a sequence that may go on (a lone `ESC` is one), and `parse(&[], false)`
//! gives it up. `Input::flush` is that second call, which the loop makes when `'ttimeoutlen'` passes with nothing more (`Input::wait_since`
//! is when the wait began). That is what Vim does with key codes, and what a parser that decides on what one read returned cannot.

use std::collections::VecDeque;
use std::mem;
use std::time::Instant;

use crate::keys::{KeyCode, KeyEvent, KeyEventKind, KeyModifiers, MouseEvent};

/// An event of the terminal that the editor takes.
#[derive(Debug, PartialEq)]
pub enum InEvent {
    Key(KeyEvent),
    Mouse(MouseEvent),
    /// A piece of a bracketed paste and its phase as `nvim_paste` takes it: -1 the whole paste, 1 the first piece, 2 one in the middle,
    /// 3 the last (`tui/input.c`: one per read of the terminal, and one each time 4096 bytes are waiting).
    Paste(String, i8),
    /// The terminal window got (true) or lost the focus (`?1004h`).
    Focus(bool),
    /// A reply of the terminal that the editor gets (`nvim_ui_term_event("termresponse", ..)`): an OSC, DCS or APC string with its
    /// introducer, a status report (`CSI n`), the device attributes (`CSI ? c`) or the Kitty cursors (`CSI > SP q`).
    TermResponse(String),
}

/// A reply of the terminal that the TUI itself handles (`tui_handle_term_mode`, the theme update of `handle_unknown_csi`).
#[derive(Debug, PartialEq)]
pub enum TuiEvent {
    /// A mode report (`DECRPM`, `CSI ? mode ; state $ y`): the mode and its state.
    Mode(u16, u8),
    /// A theme update notification (`CSI ? 997 ; n n`): the background color is asked again, 100 ms later.
    Theme,
}

/// What the reply a terminal sent is for.
#[derive(Debug, PartialEq)]
pub enum Reply {
    Term(String),
    Tui(TuiEvent),
    /// One Neovim reads and drops (the device attributes with no parameter).
    Drop,
}

/// A piece of what the tty gave (`pieces`).
#[derive(Debug, PartialEq)]
pub enum Piece<'a> {
    /// Bytes for the key parser.
    Keys(&'a [u8]),
    /// A whole reply.
    Reply(&'a [u8]),
    /// The end of the bytes, which may become a reply when more come.
    Partial(&'a [u8]),
}

/// The parser, and what it has made that nobody has taken yet.
#[derive(Default)]
pub struct Input {
    parser: termina::Parser,
    out: VecDeque<InEvent>,
    /// The replies the TUI handles (`TuiEvent`), for the loop.
    tui: VecDeque<TuiEvent>,
    /// When the last bytes that may be the start of a sequence came (an `ESC` was in them); `flush` clears it.
    since: Option<Instant>,
    /// The phase of the paste in progress (`input->paste`): 0 none, 1 no piece sent yet, 2 some sent.
    paste: i8,
    /// The text of the paste not sent yet (`key_buffer`), bytes: a piece ends where a char does.
    pbuf: Vec<u8>,
    /// The end of a read that may be the start of `START_PASTE`/`END_PASTE` (`incomplete`): the next read goes on from it.
    held: Vec<u8>,
}

const START_PASTE: &[u8] = b"\x1b[200~";
const END_PASTE: &[u8] = b"\x1b[201~";
/// `KEY_BUFFER_SIZE`: the most a piece of a paste holds.
const KEY_BUFFER_SIZE: usize = 4096;

/// Where `marker` starts in `data`, or where a proper prefix of it ends `data` (what could still become it).
fn find_marker(data: &[u8], marker: &[u8]) -> Option<(usize, bool)> {
    if let Some(i) = memchr::memmem::find(data, marker) {
        return Some((i, true));
    }
    (1..marker.len())
        .rev()
        .find(|&n| data.ends_with(&marker[..n]))
        .map(|n| (data.len() - n, false))
}

/// Cuts what the tty gave into keys and the replies of the terminal, in order, as Neovim's input parser takes both from one stream
/// (`tui/input.c`, `termkey/driver-csi.c`). The replies are the OSC, DCS and APC strings (`ESC ]`, `ESC P`, `ESC _` up to BEL, the
/// byte 0x9c or `ESC \`), the mode reports (`CSI [?] mode ; state $ y`), the device attributes (`CSI ? … c`), the status reports
/// (`CSI … n` of one parameter, or two with 997 first) and the Kitty cursors (`CSI > … SP q`). The last piece may be `Partial`.
pub fn pieces(data: &[u8]) -> impl Iterator<Item = Piece<'_>> {
    let mut i = 0;
    std::iter::from_fn(move || {
        if i == data.len() {
            return None;
        }
        let mut at = i;
        while let Some(p) = memchr::memchr(0x1b, &data[at..]) {
            let start = at + p;
            match reply_len(&data[start..]) {
                Some(Some(n)) if start == i => {
                    i += n;
                    return Some(Piece::Reply(&data[start..start + n]));
                }
                Some(None) if start == i => {
                    i = data.len();
                    return Some(Piece::Partial(&data[start..]));
                }
                Some(_) => {
                    let keys = &data[i..start];
                    i = start;
                    return Some(Piece::Keys(keys));
                }
                None => at = start + 1,
            }
        }
        let keys = &data[i..];
        i = data.len();
        Some(Piece::Keys(keys))
    })
}

/// The parameters of a CSI sequence as `parse_csi` of termkey reads them (`seq` starts after `ESC [` and ends at the final byte): the
/// initial byte (`<` to `?`) or 0, the numbers (-1 for an empty one; the digits before a `:`), the intermediate byte or 0.
fn parse_csi(seq: &[u8]) -> (u8, Vec<i32>, u8) {
    let (mut p, end) = (0, seq.len() - 1);
    let mut initial = 0;
    if (b'<'..=b'?').contains(&seq[0]) {
        initial = seq[0];
        p = 1;
    }
    let (mut params, mut inter) = (Vec::new(), 0);
    // `termkey_interpret_csi_param`: the number of the digits up to a `:`.
    let num = |s: &[u8]| -> i32 {
        s.iter()
            .take_while(|b| b.is_ascii_digit())
            .fold(0i32, |n, b| {
                n.wrapping_mul(10).wrapping_add(i32::from(b - b'0'))
            })
    };
    let mut start = None;
    while p < end {
        let c = seq[p];
        if (b'0'..b';').contains(&c) {
            start.get_or_insert(p);
        } else if c == b';' {
            params.push(start.take().map_or(-1, |s| num(&seq[s..p])));
            if params.len() >= 16 {
                break;
            }
        } else if (0x20..=0x2f).contains(&c) {
            inter = c;
            break;
        }
        p += 1;
    }
    if let Some(s) = start {
        params.push(num(&seq[s..p]));
    }
    (initial, params, inter)
}

/// The length of the reply `seq` starts with (it starts with `ESC`): None when it is none, `Some(None)` when it may be one that is not
/// whole yet.
fn reply_len(seq: &[u8]) -> Option<Option<usize>> {
    match seq.get(1) {
        None => Some(None),
        Some(b'[') => {
            let Some(len) = seq[2..].iter().position(|b| (0x40..0x80).contains(b)) else {
                return Some(None);
            };
            let csi = &seq[2..2 + len + 1];
            let (initial, params, inter) = parse_csi(csi);
            let reply = match csi[len] {
                b'y' => inter == b'$' && matches!(initial, 0 | b'?') && params.len() >= 2,
                b'c' => initial == b'?',
                b'n' => params.len() == 1 || (params.len() == 2 && params[0] == 997),
                b'q' => initial == b'>' && inter == b' ',
                _ => false,
            };
            reply.then_some(Some(2 + len + 1))
        }
        Some(b']' | b'P' | b'_') => {
            // `peekkey_ctrlstring`: BEL, ST or `ESC \` ends the string; an `ESC` before another byte does not.
            let mut at = 2;
            loop {
                let Some(p) = memchr::memchr3(0x07, 0x9c, 0x1b, &seq[at..]) else {
                    return Some(None);
                };
                let p = at + p;
                let p = match seq[p] {
                    0x1b => match seq.get(p + 1) {
                        Some(b'\\') => p + 1,
                        Some(_) => {
                            at = p + 1;
                            continue;
                        }
                        None => return Some(None),
                    },
                    _ => p,
                };
                return Some(Some(p + 1));
            }
        }
        Some(_) => None,
    }
}

/// What a reply (a `Piece::Reply`) is for: `handle_term_response`, `handle_primary_device_attr`, `handle_modereport` and
/// `handle_unknown_csi` of `tui/input.c`.
pub fn reply_event(raw: &[u8]) -> Reply {
    let text = |b: &[u8]| String::from_utf8_lossy(b).into_owned();
    if raw[1] != b'[' {
        // The string without its terminator (`termkey_interpret_string` copies it with `strncpy`: a NUL ends it), the introducer put
        // back.
        let end = raw.len() - if raw.ends_with(b"\x1b\\") { 2 } else { 1 };
        let body = &raw[2..end];
        let body = &body[..memchr::memchr(0, body).unwrap_or(body.len())];
        return Reply::Term(text(&[&raw[..2], body].concat()));
    }
    let csi = &raw[2..];
    let (_, params, _) = parse_csi(csi);
    let list = |p: &[i32]| p.iter().map(i32::to_string).collect::<Vec<_>>().join(";");
    match csi[csi.len() - 1] {
        b'y' => Reply::Tui(TuiEvent::Mode(params[0] as u16, params[1] as u8)),
        b'c' if params.is_empty() => Reply::Drop,
        b'c' => Reply::Term(format!("\x1b[?{}c", list(&params))),
        b'n' if params.len() == 1 => Reply::Term(format!("\x1b[{}n", params[0])),
        b'n' => Reply::Tui(TuiEvent::Theme),
        _ => Reply::Term(format!("\x1b[>{} q", list(&params))),
    }
}

impl Input {
    /// Parses what one read returned. The parser always waits for more: only `flush` gives up a sequence.
    pub fn feed(&mut self, bytes: &[u8], now: impl FnOnce() -> Instant) {
        if bytes.is_empty() {
            return;
        }
        // A sequence can only be waiting if an `ESC` has come; plain typing never starts the clock (and a read of a paste does not read it).
        if bytes.contains(&0x1b) || self.since.is_some() {
            self.since = Some(now());
        }
        // `handle_raw_buffer`: the bracketed paste is cut out of the bytes before the parser sees them, so a paste is made of the pieces
        // the reads of the terminal give (`termina` would wait for its end).
        // What a read left over (the start of a marker) is put before the new bytes; the usual read has nothing before it and is not copied.
        let held = mem::take(&mut self.held);
        let joined;
        let data: &[u8] = if held.is_empty() {
            bytes
        } else {
            joined = [&held[..], bytes].concat();
            &joined
        };
        let mut rest = data;
        while !rest.is_empty() {
            let marker = if self.paste == 0 {
                START_PASTE
            } else {
                END_PASTE
            };
            let (at, whole) = find_marker(rest, marker).unwrap_or((rest.len(), false));
            let (before, after) = rest.split_at(at);
            if self.paste == 0 {
                self.keys_and_replies(before, !whole);
            } else {
                self.enqueue(before);
            }
            if !whole {
                // Either all of it was used, or the end may be the start of a marker: wait for the next read.
                self.held.extend_from_slice(after);
                break;
            }
            rest = &after[marker.len()..];
            if self.paste == 0 {
                // Flush before starting the paste; phase "first-chunk".
                self.drain();
                self.paste = 1;
            } else {
                // Phase "last-chunk".
                self.send(true);
                self.paste = 0;
            }
        }
        // `tinput_flush` at the end of a read: the piece of the paste so far, if any.
        if self.paste != 0 {
            self.send(false);
        }
        self.drain();
    }

    /// The keys of `data` go to the parser, its replies become events in their place. A reply that is not whole at the end waits for the
    /// next read (`hold`), or is keys: the start of a paste cut it.
    fn keys_and_replies(&mut self, data: &[u8], hold: bool) {
        for piece in pieces(data) {
            match piece {
                Piece::Keys(k) => self.parser.parse(k, true),
                Piece::Reply(r) => {
                    self.drain();
                    match reply_event(r) {
                        Reply::Term(s) => self.out.push_back(InEvent::TermResponse(s)),
                        Reply::Tui(ev) => self.tui.push_back(ev),
                        Reply::Drop => {}
                    }
                }
                Piece::Partial(t) if hold => self.held.extend_from_slice(t),
                Piece::Partial(t) => self.parser.parse(t, true),
            }
        }
    }

    /// Gives up the sequence that waits (`'ttimeoutlen'` is over): a lone `ESC` is the key `Esc`.
    pub fn flush(&mut self) {
        self.since = None;
        let held = mem::take(&mut self.held);
        if self.paste == 0 {
            self.parser.parse(&held, true);
        } else {
            self.enqueue(&held);
            if !self.pbuf.is_empty() {
                self.send(false);
            }
        }
        self.parser.parse(&[], false);
        self.drain();
    }

    /// `tinput_enqueue`: text of the paste goes in the buffer, which is sent when it would overflow.
    fn enqueue(&mut self, mut text: &[u8]) {
        while !text.is_empty() {
            if self.pbuf.len() == KEY_BUFFER_SIZE {
                self.send(false);
            }
            let (now, later) = text.split_at(text.len().min(KEY_BUFFER_SIZE - self.pbuf.len()));
            self.pbuf.extend_from_slice(now);
            text = later;
        }
    }

    /// `tinput_flush` of a paste: a piece with the phase it has. A piece ends at a char: the start of one that is not whole stays for the
    /// next (Neovim sends bytes), unless the paste is over.
    fn send(&mut self, last: bool) {
        let (end, text) = match std::str::from_utf8(&self.pbuf) {
            Ok(s) => (s.len(), s.to_owned()),
            Err(e) if !last && e.error_len().is_none() => (
                e.valid_up_to(),
                String::from_utf8_lossy(&self.pbuf[..e.valid_up_to()]).into_owned(),
            ),
            Err(_) => (
                self.pbuf.len(),
                String::from_utf8_lossy(&self.pbuf).into_owned(),
            ),
        };
        self.pbuf.drain(..end);
        // A piece in the middle with nothing in it (the start of a char is all that came) is not worth an event.
        if text.is_empty() && !last && self.paste == 2 {
            return;
        }
        let phase = if last {
            if self.paste == 2 { 3 } else { -1 }
        } else {
            self.paste
        };
        if !last && self.paste == 1 {
            self.paste = 2;
        }
        self.out.push_back(InEvent::Paste(text, phase));
    }

    /// When the bytes that may go on began to wait, if any do.
    pub fn wait_since(&self) -> Option<Instant> {
        self.since
    }

    /// Whether a bracketed paste has begun and its end has not come: more bytes follow, whatever the tty has now.
    pub fn pasting(&self) -> bool {
        self.paste != 0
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

    /// The replies the TUI handles, in order.
    pub fn pop_tui(&mut self) -> Option<TuiEvent> {
        self.tui.pop_front()
    }

    /// Takes the replies of the terminal out of what waits, in order; every other event stays.
    pub fn take_responses(&mut self) -> Vec<String> {
        let mut taken = Vec::new();
        self.out.retain_mut(|ev| match ev {
            InEvent::TermResponse(s) => {
                taken.push(mem::take(s));
                false
            }
            _ => true,
        });
        taken
    }

    /// The first event that is input (not a reply of the terminal).
    pub fn peek_input(&self) -> Option<&InEvent> {
        self.out
            .iter()
            .find(|ev| !matches!(ev, InEvent::TermResponse(_)))
    }

    /// Takes the event `peek_input` gives.
    pub fn pop_input(&mut self) -> Option<InEvent> {
        let at = self
            .out
            .iter()
            .position(|ev| !matches!(ev, InEvent::TermResponse(_)))?;
        self.out.remove(at)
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
                termina::Event::FocusIn => Some(InEvent::Focus(true)),
                termina::Event::FocusOut => Some(InEvent::Focus(false)),
                // The replies of the terminal are cut out before the parser (`pieces`).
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
            i.feed(c, || now);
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

    #[cfg_attr(
        miri,
        ignore = "safe logic; the parser of termina is not what Miri is for here"
    )]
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
    fn replies_are_taken_out_of_the_keys_typed_meanwhile() {
        let split = |data: &[u8]| {
            let (mut r, mut k, mut held) = (Vec::new(), Vec::new(), 0);
            for p in pieces(data) {
                match p {
                    Piece::Keys(b) => k.extend_from_slice(b),
                    Piece::Reply(b) => r.extend_from_slice(b),
                    Piece::Partial(b) => held = b.len(),
                }
            }
            (r, k, held)
        };
        // Keys before, between and after the replies, an arrow key and `Alt` among them.
        assert_eq!(
            split(b"ix\x1b[?69;2$yy\x1b]11;rgb:0/0/0\x07\x1b[A\x1b]11;?\x1b\\\x1b[?62;4c\x1b[0nz\x1bj"),
            (
                b"\x1b[?69;2$y\x1b]11;rgb:0/0/0\x07\x1b]11;?\x1b\\\x1b[?62;4c\x1b[0n".to_vec(),
                b"ixy\x1b[Az\x1bj".to_vec(),
                0
            )
        );
        // What may still become a reply waits: an `ESC` before another byte does not end a string.
        for tail in [
            &b"\x1b"[..],
            b"\x1b[",
            b"\x1b[?69;2$",
            b"\x1b[\x01",
            b"\x1b]11;rgb:0",
            b"\x1b]11;x\x1b",
            b"\x1b]x\x1bj",
            b"\x1bP1+r",
            b"\x1b_G",
        ] {
            let data = [&b"ab"[..], tail].concat();
            assert_eq!(
                split(&data),
                (vec![], b"ab".to_vec(), tail.len()),
                "{tail:?}"
            );
        }
        // Replies of every kind, whatever their prefix, terminator or intermediates.
        for reply in [
            &b"\x1b[?1$c"[..],
            b"\x1b[?c",
            b"\x1b[?5n",
            b"\x1b[0n",
            b"\x1b[?997;1n",
            b"\x1b[2031;2$y",
            b"\x1b[>1;2 q",
            b"\x1bP1+r5463\x1b\\",
            b"\x1b_Gi=1;OK\x9c",
            b"\x1b]11;a\x1bb\x07",
        ] {
            assert_eq!(split(reply), (reply.to_vec(), vec![], 0), "{reply:?}");
        }
        // Sequences that are keys: a CSI that no reply ends like, or with too few parameters, `Alt`.
        for keys in [
            &b"\x1b[1;5C"[..],
            b"\x1b[1$y",
            b"\x1b[62c",
            b"\x1b[1;2n",
            b"\x1b[n",
            b"\x1b[1 q",
            b"\x1bOP",
        ] {
            assert_eq!(split(keys), (vec![], keys.to_vec(), 0), "{keys:?}");
        }
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn replies_are_the_events_of_neovims_tui() {
        let t = |s: &str| Reply::Term(s.into());
        for (raw, want) in [
            (&b"\x1b]11;rgb:0/0/0\x07"[..], t("\x1b]11;rgb:0/0/0")),
            (b"\x1b]11;rgb:0/0/0\x1b\\", t("\x1b]11;rgb:0/0/0")),
            (b"\x1b]11;a\x00b\x9c", t("\x1b]11;a")),
            (b"\x1bP1+r5463\x1b\\", t("\x1bP1+r5463")),
            (b"\x1b_Gi=1;OK\x07", t("\x1b_Gi=1;OK")),
            (b"\x1b[?62;;4c", t("\x1b[?62;-1;4c")),
            (b"\x1b[?1:2$c", t("\x1b[?1c")),
            (b"\x1b[?c", Reply::Drop),
            (b"\x1b[?5n", t("\x1b[5n")),
            (b"\x1b[0n", t("\x1b[0n")),
            (b"\x1b[>1;;2 q", t("\x1b[>1;-1;2 q")),
            (b"\x1b[?997;2n", Reply::Tui(TuiEvent::Theme)),
            (b"\x1b[997;1n", Reply::Tui(TuiEvent::Theme)),
            (b"\x1b[?2031;2$y", Reply::Tui(TuiEvent::Mode(2031, 2))),
            (b"\x1b[2026;1;9$y", Reply::Tui(TuiEvent::Mode(2026, 1))),
            (b"\x1b[?;300$y", Reply::Tui(TuiEvent::Mode(0xffff, 44))),
        ] {
            assert_eq!(reply_event(raw), want, "{raw:?}");
        }
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn replies_come_in_order_with_the_keys() {
        let mut i = Input::default();
        let t = Instant::now();
        i.feed(b"a\x1b]11;rgb:f/f/f", || t);
        assert_eq!(i.pop(), Some(k(KeyCode::Char('a'), NONE)));
        assert_eq!(i.pop(), None);
        i.feed(b"\x07b\x1b[?2031;2$y\x1b[?997;1nc\x1b[0n", || t);
        assert_eq!(i.peek_input(), Some(&k(KeyCode::Char('b'), NONE)));
        assert_eq!(
            std::iter::from_fn(|| i.pop()).collect::<Vec<_>>(),
            [
                InEvent::TermResponse("\x1b]11;rgb:f/f/f".into()),
                k(KeyCode::Char('b'), NONE),
                k(KeyCode::Char('c'), NONE),
                InEvent::TermResponse("\x1b[0n".into()),
            ]
        );
        assert_eq!(
            std::iter::from_fn(|| i.pop_tui()).collect::<Vec<_>>(),
            [TuiEvent::Mode(2031, 2), TuiEvent::Theme]
        );
        // Input is taken past the replies, and the replies alone after.
        i.feed(b"\x1b[5n\x1b[6nd\x1b[7n", || t);
        assert_eq!(i.pop_input(), Some(k(KeyCode::Char('d'), NONE)));
        assert_eq!(i.peek_input(), None);
        assert_eq!(i.pop_input(), None);
        assert_eq!(i.take_responses(), ["\x1b[5n", "\x1b[6n", "\x1b[7n"]);
        assert_eq!(i.pop(), None);
        // A string that does not end is keys once `'ttimeoutlen'` passes; a reply in a paste is text.
        i.feed(b"\x1b_x", || t);
        i.flush();
        assert_eq!(i.pop(), Some(k(KeyCode::Char('_'), KeyModifiers::ALT)));
        assert_eq!(i.pop(), Some(k(KeyCode::Char('x'), NONE)));
        i.feed(b"\x1b]11;?\x1b[200~\x1b[0n\x1b[201~", || t);
        assert_eq!(
            std::iter::from_fn(|| i.pop()).last(),
            Some(InEvent::Paste("\x1b[0n".into(), -1))
        );
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn a_lone_esc_waits_for_the_flush_and_a_split_sequence_does_not_break() {
        let mut i = Input::default();
        let t = Instant::now();
        i.feed(b"\x1b", || t);
        assert_eq!((i.pop(), i.wait_since()), (None, Some(t)));
        i.flush();
        assert_eq!(
            (i.pop(), i.wait_since()),
            (Some(k(KeyCode::Escape, NONE)), None)
        );
        // `ESC [` and then `A`: one key, however long between, and a flush of what waits gives it up only if it cannot go on.
        i.feed(b"\x1b[", || t);
        i.flush();
        assert_eq!(i.pop(), None);
        i.feed(b"A", || t);
        assert_eq!(i.pop(), Some(k(KeyCode::Up, NONE)));
        // Plain typing never starts the clock.
        i.feed(b"abc", || t);
        assert_eq!(i.wait_since(), None);
        assert_eq!(std::iter::from_fn(|| i.pop()).count(), 3);
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn esc_then_a_key_in_one_read_is_alt() {
        assert_eq!(
            events(&[b"\x1b", b"j"], true),
            [k(KeyCode::Char('j'), KeyModifiers::ALT)]
        );
        assert_eq!(events(&[b"\x1b"], true), [k(KeyCode::Escape, NONE)]);
        assert_eq!(events(&[b"\x1b\x1b"], true), [k(KeyCode::Escape, NONE)]);
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn mouse_and_paste() {
        let m = |kind, column, row, modifiers| {
            InEvent::Mouse(MouseEvent {
                kind,
                column,
                row,
                modifiers,
            })
        };
        assert_eq!(
            events(&[b"\x1b[<0;10;5M"], false),
            [m(MouseEventKind::Down(MouseButton::Left), 9, 4, NONE)]
        );
        assert_eq!(
            events(&[b"\x1b[<32;11;5M"], false),
            [m(MouseEventKind::Drag(MouseButton::Left), 10, 4, NONE)]
        );
        assert_eq!(
            events(&[b"\x1b[<68;10;5M"], false),
            [m(MouseEventKind::ScrollUp, 9, 4, KeyModifiers::SHIFT)]
        );
        assert_eq!(
            events(&[b"\x1b[<66;10;5M"], false),
            [m(MouseEventKind::ScrollLeft, 9, 4, NONE)]
        );
        assert_eq!(
            events(&[b"\x1b[200~hel", b"lo\nx\x1b[2", b"01~"], false),
            [
                InEvent::Paste("hel".into(), 1),
                InEvent::Paste("lo\nx".into(), 2),
                InEvent::Paste("".into(), 3)
            ]
        );
        assert_eq!(
            events(&[b"\x1b[200~hello\nx\x1b[201~"], false),
            [InEvent::Paste("hello\nx".into(), -1)]
        );
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn what_the_editor_does_not_take_is_dropped() {
        // The answer to a request of the mode `2026`.
        assert_eq!(events(&[b"\x1b[?2026;2$y"], false), []);
        assert_eq!(
            events(&[b"\x1b[I", b"\x1b[O"], false),
            [InEvent::Focus(true), InEvent::Focus(false)]
        );
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn a_paste_is_cut_into_the_pieces_of_neovims_tui() {
        let p = |s: &str, n| InEvent::Paste(s.into(), n);
        // The markers split anywhere across reads; keys before and after the paste are keys.
        assert_eq!(
            events(&[b"a\x1b[2", b"00~hi", b"\x1b[20", b"1~b"], false),
            [
                k(KeyCode::Char('a'), NONE),
                p("hi", 1),
                p("", 3),
                k(KeyCode::Char('b'), NONE)
            ]
        );
        // A read with nothing but the start gives the first piece empty; a read with the end only gives the last one.
        assert_eq!(
            events(&[b"\x1b[200~", b"x", b"\x1b[201~"], false),
            [p("", 1), p("x", 2), p("", 3)]
        );
        // A start inside a paste is text, a lone `ESC` too, and an end without a start is dropped.
        assert_eq!(
            events(&[b"\x1b[200~a\x1b[200~b\x1bc\x1b[201~"], false),
            [p("a\x1b[200~b\x1bc", -1)]
        );
        assert_eq!(
            events(&[b"\x1b[201~z"], false),
            [k(KeyCode::Char('z'), NONE)]
        );
        // A char cut by the end of a read waits for its rest.
        let euro = "\u{20ac}".as_bytes();
        assert_eq!(
            events(
                &[b"\x1b[200~a", &euro[..2], &euro[2..], b"\x1b[201~"],
                false
            ),
            [p("a", 1), p("\u{20ac}", 2), p("", 3)]
        );
        // Bytes that are not text are replaced.
        assert_eq!(
            events(&[b"\x1b[200~\xff\x1b[201~"], false),
            [p("\u{fffd}", -1)]
        );
        // A piece holds at most 4096 bytes: the paste is cut there, in one read too.
        let big = "x".repeat(KEY_BUFFER_SIZE * 2 + 5);
        let mut data = b"\x1b[200~".to_vec();
        data.extend_from_slice(big.as_bytes());
        data.extend_from_slice(b"\x1b[201~");
        assert_eq!(
            events(&[&data], false),
            [
                p(&big[..KEY_BUFFER_SIZE], 1),
                p(&big[..KEY_BUFFER_SIZE], 2),
                p(&big[..5], 3)
            ]
        );
        // What may be a marker and is not goes on when `'ttimeoutlen'` passes: outside a paste to the parser, inside to the text.
        let mut i = Input::default();
        let t = Instant::now();
        i.feed(b"\x1b[2", || t);
        assert_eq!(i.pop(), None);
        i.flush();
        assert_eq!(i.pop(), None);
        i.feed(b"\x1b[200~ab\x1b[2", || t);
        assert_eq!(i.pop(), Some(p("ab", 1)));
        i.flush();
        assert_eq!(i.pop(), Some(p("\x1b[2", 2)));
    }

    #[cfg_attr(miri, ignore = "safe logic")]
    #[test]
    fn ctrl_c_is_taken_and_the_rest_stays() {
        let mut i = Input::default();
        i.feed(b"ab\x03c", Instant::now);
        assert!(i.take_ctrl_c());
        assert!(!i.take_ctrl_c());
        let keys: Vec<_> = std::iter::from_fn(|| i.pop()).collect();
        assert_eq!(
            keys,
            [
                k(KeyCode::Char('a'), NONE),
                k(KeyCode::Char('b'), NONE),
                k(KeyCode::Char('c'), NONE)
            ]
        );
    }
}
