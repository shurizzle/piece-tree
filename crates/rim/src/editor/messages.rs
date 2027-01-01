//! Messages (the command-line row): the current one, its kind, and the `:messages` history.

use std::{
    collections::VecDeque,
    time::{Duration, Instant},
};

use crate::keys::{KeyCode, KeyEvent, KeyModifiers};

use crate::string_builder::StringBuilder;

use super::{Editor, graphemes};

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Level {
    Info,
    /// `MoreMsg` (`HLF_R`): the progress of a scan of Insert completion.
    More,
    Warning,
    Error,
}

/// A run of a message in a highlight group of its own (`msg_puts_hl`): the line of the message (split at `\n`), the bytes of
/// that line, the group.
pub(super) type Mark = (usize, std::ops::Range<usize>, MsgHl);
/// A row of a message kept by the pager: its text, level and runs.
pub(super) type MsgRow = (String, Level, Vec<(std::ops::Range<usize>, MsgHl)>);

/// The group of a run: a built-in one by name, or a number (`:echohl`, `syn_name2id`: 0 draws the message's own colors).
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub(super) enum MsgHl {
    Name(&'static str),
    Id(usize),
}

impl From<&'static str> for MsgHl {
    fn from(n: &'static str) -> MsgHl {
        MsgHl::Name(n)
    }
}

/// A message built a piece at a time, the pieces of a group of their own as runs (`msg_puts`, `msg_puts_hl`, `msg_outtrans`).
#[derive(Default)]
pub(super) struct MsgBuf {
    pub text: String,
    /// The runs, their lines counted from the start of `text`.
    pub marks: Vec<Mark>,
    /// Where the chunks after the first begin (`nvim_echo()` with `err`).
    pub starts: Vec<usize>,
}

impl MsgBuf {
    pub fn puts(&mut self, s: &str) {
        self.text.push_str(s);
    }

    /// `msg_puts_hl`: `s` in `group` (a line break in it ends the run there).
    pub fn puts_hl(&mut self, s: &str, group: impl Into<MsgHl>) {
        let group = group.into();
        for (i, part) in s.split('\n').enumerate() {
            if i > 0 {
                self.text.push('\n');
            }
            if !part.is_empty() {
                let (line, col) = self.at_end();
                match self.marks.last_mut() {
                    Some((l, r, g)) if *l == line && r.end == col && *g == group => {
                        r.end += part.len()
                    }
                    _ => self.marks.push((line, col..col + part.len(), group)),
                }
                self.text.push_str(part);
            }
        }
    }

    /// `msg_outtrans_len` (`msg_multiline` when `multiline`) of `s` in group `hl` (0: none): what it translates is in `SpecialKey`
    /// without one (`hl_id == 0 ? HLF_8 : hl_id`).
    pub fn outtrans_hl(&mut self, s: &str, multiline: bool, hl: usize) {
        let mut one = String::new();
        for c in s.chars() {
            one.clear();
            trans_in(&mut one, [c], multiline);
            if one.is_empty() {
                continue;
            }
            let same = one.len() == c.len_utf8() && one.starts_with(c);
            match hl {
                _ if c == '\n' && same => self.puts("\n"),
                0 if same => self.puts(&one),
                0 => self.puts_hl(&one, "SpecialKey"),
                id => self.puts_hl(&one, MsgHl::Id(id)),
            }
        }
    }

    /// `msg_outtrans_len` with a group of its own (`hl_id != 0`): every piece, translated or not, is in `group`.
    pub fn outtrans_group(&mut self, s: &str, group: &'static str) {
        let mut one = String::new();
        for c in s.chars() {
            one.clear();
            trans_in(&mut one, [c], false);
            if !one.is_empty() {
                self.puts_hl(&one, group);
            }
        }
    }

    /// `msg_outtrans`: the chars `transchar` draws otherwise as it draws them, in `SpecialKey` (`HLF_8`).
    pub fn outtrans(&mut self, s: &str) {
        for c in s.chars() {
            match graphemes::transchar(c) {
                Some(t) => self.puts_hl(&t, "SpecialKey"),
                None => self.text.push(c),
            }
        }
    }

    /// The line `text` ends on and the byte of that line it is at.
    pub fn at_end(&self) -> (usize, usize) {
        (
            self.text.matches('\n').count(),
            self.text.len() - self.text.rfind('\n').map_or(0, |i| i + 1),
        )
    }
}

/// A message of the history (`MessageHistoryEntry`): its level, its chunks with their group (`HlMessage`), and whether its kind is
/// `progress` (`:messages` gives it again to the `Progress` event).
pub(super) struct HistEntry {
    pub level: Level,
    pub chunks: Vec<(String, usize)>,
    pub progress: bool,
}

/// The current message, the level of its lines, its runs, and whether something was shown in this command line.
type Shown = (Option<(Level, String)>, Vec<Level>, Vec<Mark>, bool);

#[derive(Default)]
pub(super) struct Messages {
    cur: Option<(Level, String)>,
    /// The runs of the current message in their own group.
    pub marks: Vec<Mark>,
    /// The runs of the next message `show` gets, its lines counted from its start.
    pub pending: Vec<Mark>,
    history: VecDeque<HistEntry>,
    /// The group (`:echohl`) of the next message `show_as` remembers (`msg_hist_add(.., hl_id)`).
    pub hist_hl: usize,
    /// What was shown before the first question of `:s///c` (`show_question`): each question takes the place of the one before.
    question: Option<Shown>,
    /// The last message of more than one row, for `g<` (`last_msgchunk`), with its runs.
    pub last_rows: Option<(Level, String, Vec<Mark>)>,
    /// Messages shown so far: a command tells whether it reported something by comparing it.
    pub seq: u64,
    /// `msg_grid.handle` is not 0: `msg_grid_validate()` ran (a message was displayed, the screen drawn, a command line entered).
    /// Until then a `getmousepos()` without a mouse event finds the command line (`mouse_find_grid_win`).
    pub grid: bool,
    /// 'cmdheight' changed and nothing was written in the message area since: `command_height` cleared its rows on the default grid
    /// (attribute 0), the message grid is not over them yet.
    pub area_plain: bool,
    /// `head` is the blank row `msg_start` scrolls in for a message of a Normal mode key ('cmdheight' 0, `msg_scrolled` 0): with
    /// `msg_scroll` on the message starts on the row below it (`msg_putchar('\n')`), off it is written on that row.
    pub key_head: bool,
    /// `msg_grid.dirty_col` of the row `msg_start` scrolled in ('cmdheight' 0, `msg_scroll` off): the message wrote its first line
    /// there, not flushed yet; the scroll of its next line is throttled (`msg_scroll_up(true, ..)`) and `msg_scroll_flush` sends only
    /// the last `msg_scrolled - msg_scrolled_at_flush` rows, so that row stays blank on the screen. (A typed command line on that row
    /// was flushed when it was drawn.)
    pub unflushed_row: bool,
    /// The message with this `seq` had the shown command written over it (`display_showcmd` at `sc_col`, ten cells): a key of Normal mode
    /// came while it was on the screen.
    pub sc_over: Option<u64>,
    /// The message with this `seq` was written under `no_wait_return` (the question of `ask_yesno` and its key): `msg_check` asks for no
    /// hit-enter prompt when it runs into the shown command.
    pub no_wait: Option<u64>,
    /// The message with this `seq` came from `give_warning`, which turns `msg_didout` off: the next message overwrites it, also after
    /// `:normal` (`restore_current_state` only ors in the `msg_didout` from before the keys).
    pub warned: Option<u64>,
    /// The message with this `seq` was written again after the redraw (`keep_msg`): nothing is drawn beside it until a key comes.
    pub eos: Option<u64>,
    /// The message with this `seq` came after a typed command line that scrolled the screen (`msg_scrolled`): it waits for a key.
    pub wait: Option<u64>,
    /// A command line is typed below the messages of a hit-enter prompt (`wait_return` with `:`: `cmdline_row = msg_row`,
    /// `skip_redraw`): they stay above it, and what it writes goes below them. The frame draws the line below them from this, not from
    /// `didout`, which is `msg_didout` only.
    pub under: bool,
    /// The `seq` of the message when that command line started: if it wrote none, `update_screen` takes the messages away
    /// (`msg_scrolled` is cleared, `need_wait_return` was never set).
    pub under_seq: u64,
    /// An empty `:echo` started a row and wrote nothing on it (`msg_didout` off): the next message goes on that row.
    pub open_row: bool,
    /// `need_wait_return` of `msg_check`: a message of this command line ran into the shown command, then the row was given to a command
    /// line of `:normal`; the message after it waits for a key all the same.
    pub need_wait: bool,
    /// The rows of the search line being run when it scrolled the screen (`msg_scrolled`, `msg_row` on its first row), else 0.
    pub typed_rows: usize,
    /// The text of the last message `msg_start` began (with what `:echon` added to it): after a scroll `msg_row` is on its first row.
    pub last_msg: String,
    /// 'cmdheight' 0: the rows the next message goes below (the line typed, or a blank row for a key), as `msg_scroll_up` left them.
    pub head: Option<String>,
    /// The message with this `seq` is a `:highlight` listing: its `xxx` is drawn with the group.
    pub hi_seq: u64,
    /// The message is the startup hint: not kept in the history, gone at the first key.
    pub hint: bool,
    /// The message does not fit one row: the next key only dismisses it (vim's hit-enter prompt).
    pub hit_enter: bool,
    /// `State == MODE_HITRETURN`: the main loop decided the hit-enter prompt (`check_wait_return`) and it waits for its key, so
    /// `mode()` of a timer or job callback gives `r`. A message written in the middle of a command does not set it.
    pub waiting: bool,
    /// `Columns` and `p_ch` as the editor last told them (`Editor::msg_geom`): what `msg_puts_display` scrolls by.
    pub cols: usize,
    /// `:redraw` left the message on the rows it did not scroll: the next one of the command (`msg_scroll` on, `msg_didout` off) is
    /// written over its last row (`msg_row`), the rows above it stay.
    pub row_kept: bool,
    pub ch: usize,
    /// The separator row of the message session, composed when it first scrolled (`ui_comp_msg_set_pos` with `!msg_was_scrolled`): later
    /// scrolls move the row, they do not draw it again. A typed command line scrolls it before it runs, so a 'fillchars' or
    /// `MsgSeparator` it changes shows only after a redraw.
    pub sep: Option<(char, super::render::Style)>,
    /// `need_wait_return`: a message scrolled (a message below another one, or with a line break: an error of a script) and nothing waited
    /// for a key since, so `msg_end` says no to `msg_keep` until the command line is typed again.
    pub scrolled: bool,
    /// Enter, Space and Esc only dismiss it (`hit-enter` of `messagesopt`); otherwise any key also runs.
    pub prompt: bool,
    /// The message ends in a line break that wrote nothing on the row after it (`msg_didout` off): a hit-enter prompt goes on that row
    /// (`hit_return_msg`), not below it.
    pub nl_open: bool,
    /// The first line shown by the pager (`more`) while the message is taller than the screen, the lines of a page, and all of them.
    pub pager: Option<usize>,
    pub page: usize,
    pub total: usize,
    /// `G` was pressed at `-- More --`: the rest of the message shows its last page (`do_more_prompt` with `toscroll` 999999).
    pub more_end: bool,
    /// The first line the prompt asked to show after a key that let the command go on (`-- More --` again at the next page).
    pub more_at: Option<usize>,
    /// No key came from the terminal at a `-- More --` prompt (no terminal to ask): the rest of the command does not pause.
    pub more_off: bool,
    /// A pause is under way (a message written while it redraws does not pause again).
    pub more_busy: bool,
    /// `:` at `-- More --` stopped the command and starts a command line at the bottom: the message stays above it (`skip_redraw`).
    pub more_colon: bool,
    /// Without `hit-enter`, when a message of several rows goes away by itself (`wait:N`).
    pub deadline: Option<Instant>,
    /// `normal_redraw_mode_message`: the mode message waits behind the message just shown (a `Ctrl+O` command in Insert mode), and
    /// the row shows no ruler; when the time is over the mode is drawn.
    pub mode_delay: Option<Instant>,
    /// Times the message was cleared.
    pub cleared: u64,
    /// A command line from the user is running (`msg_scroll` set by the outermost `do_cmdline`): messages
    /// go below each other instead of replacing the one before.
    pub scroll: bool,
    /// The level of each line of the message: each message of a command line has its own colour.
    pub levels: Vec<Level>,
    /// The column the cursor is at when a typed command line starts running (after its text), and the column a
    /// redirection is at: `:redir` pads to the first when output starts without a new line (`:echon`).
    pub start_col: usize,
    /// `start_col` of a command line typed while a script runs (`feedkeys()`): the column `msg_source` keeps (`msg_scroll`).
    pub hdr_col: usize,
    pub redir_col: usize,
    /// `msg_col` left by a message written under `:silent` (`redir_write` sets it to `redir_col`): the next message pads to it.
    pub silent_col: usize,
    /// The message being captured was written under `:silent`.
    pub silent: bool,
    /// The text is a `:let` listing: under `:silent` `msg_advance` only sets `msg_col`, so the blanks that align the values are
    /// padding of `redir_write`.
    pub listing: bool,
    /// Something was shown since the command line started (`msg_didout`): the next message starts a new row.
    pub didout: bool,
    /// `msg_start` put `msg_row` at `cmdline_row`, which `wait_return` left below the messages kept above a command line typed at a
    /// hit-enter or more prompt (`under`), and nothing is written there yet (`msg_didout` off): the next message goes on that row,
    /// below them, not over them.
    pub below: bool,
    /// 'cmdheight' is 0 without a screen (set by `capture_msg`): `msg_start` of the first message writes its newline to the terminal,
    /// not to what `:redir` collects (`msg_use_printf()`).
    pub ch0: bool,
    /// Something was written to the redirection since the start (`msg_didout` of the C code, as far as `msg_start` looks at it).
    pub wrote: bool,
    /// Everything shown while capturing, as `:redir` collects it (tests compare it with Neovim's).
    pub redir: Option<String>,
    /// A `:redir` ended `redir` (there is one redirection at a time): what it has stays, nothing more is added.
    pub redir_closed: bool,
    /// `:redir => var`: the name and what was shown since it started (`redir_ga`).
    pub var_redir: Option<(String, String)>,
    /// `:redir > file`: the file; `:redir @r`: the register, whether it appends, and what was shown (written when it ends).
    pub file_redir: Option<std::fs::File>,
    /// `'verbosefile'` (`verbose_fd`): every message goes to it too.
    pub vfile: Option<std::fs::File>,
    /// 'verbosefile' is not empty (`*p_vfile != NUL` of `redirecting()`).
    pub vfile_set: bool,
    /// `verbose_did_open`: `verbose_open` tried the file since `verbose_stop`, it does not try (and give `E484`) again.
    pub vfile_did_open: bool,
    /// `redir_reg`: the register and the queue of [`Registers::redir`](super::registers::Registers) each piece goes to.
    pub reg_redir: Option<(char, super::registers::RedirQueue)>,
    /// `capture_ga`: what `execute()` collects; only the innermost one gets the text.
    pub cap: Option<String>,
}

/// `utf_printable`: false for the chars from U+0100 that Neovim does not draw (soft hyphens of scripts, zero width
/// marks, bidi controls, the byte order mark...).
pub(super) fn utf_printable(c: u32) -> bool {
    const NONPRINT: [(u32, u32); 9] = [
        (0x070f, 0x070f),
        (0x180b, 0x180e),
        (0x200b, 0x200f),
        (0x202a, 0x202e),
        (0x2060, 0x206f),
        (0xd800, 0xdfff),
        (0xfeff, 0xfeff),
        (0xfff9, 0xfffb),
        (0xfffe, 0xffff),
    ];
    c < 0x100 || !NONPRINT.iter().any(|&(lo, hi)| (lo..=hi).contains(&c))
}

/// `vim_strsize`: the cells of `s`, a grapheme cluster at a time.
/// The start of `s` that fits `n` cells (as [`cells`] counts them).
pub(super) fn cut_cells(s: &str, n: usize) -> &str {
    let (mut w, mut end) = (0, 0);
    for g in super::graphemes::iter(s) {
        w += cells(g);
        if w > n {
            break;
        }
        end += g.len();
    }
    &s[..end]
}

pub(super) fn cells(s: &str) -> usize {
    graphemes::iter(s).map(|g| graphemes::width(g, 1)).sum()
}

/// `trunc_string`: `s` cut to `room_in` cells, its middle replaced by `...`; the start and the end are whole clusters.
pub(super) fn trunc_string(s: &str, room_in: usize) -> String {
    let room = room_in.saturating_sub(3);
    let half = room / 2;
    // First part: start of the string.
    let (mut len, mut e) = (0, 0);
    for g in graphemes::iter(s) {
        let n = graphemes::width(g, 1);
        if len >= half || len + n > half {
            break;
        }
        len += n;
        e += g.len();
    }
    if e == s.len() {
        // The text fits without truncating.
        return s.to_string();
    }
    // Last part: end of the string.
    let mut i = s.len();
    let mut at = s.len();
    for g in graphemes::iter(s).collect::<Vec<_>>().into_iter().rev() {
        let start = at - g.len();
        let n = graphemes::width(g, 1);
        if len + n > room || start == 0 {
            break;
        }
        len += n;
        i = start;
        at = start;
    }
    if i <= e + 3 {
        s.to_string()
    } else {
        format!("{}...{}", &s[..e], &s[i..])
    }
}

/// What `msg_outtrans_len` shows (charset.c `transchar_nonprint`/`transchar_hex`): a control char as
/// `^X` (DEL `^?`), a C1 control as `<xx>`. With `multiline` (`msg_multiline`) newline, tab and
/// carriage return stay as they are and BELL is dropped (Neovim beeps). A char from U+0100 that `utf_printable` refuses
/// (`<200b>`) is shown as its hex code.
pub(super) fn trans_in<II: IntoIterator<Item = char>, B: StringBuilder>(
    out: &mut B,
    text: II,
    multiline: bool,
) {
    for c in text.into_iter() {
        match c {
            '\n' | '\t' | '\r' if multiline => out.push(c),
            '\x07' if multiline => {}
            // A newline is a NUL in Neovim's strings: `^@`.
            '\n' => out.push_str("^@"),
            '\0'..='\x1f' | '\x7f' => {
                out.push('^');
                out.push((c as u8 ^ 0x40) as char);
            }
            '\u{80}'..='\u{9f}' => {
                let _ = write!(out, "<{:02x}>", c as u32);
            }
            // A key that is no char is the bytes of `K_SPECIAL` in Neovim's string.
            c if let Some(k) = super::getchar::char_mkey(c) => {
                for b in super::getchar::key_bytes(k) {
                    match b {
                        b'\n' => out.push('\n'),
                        0..=0x1f => {
                            out.push('^');
                            out.push((b ^ 0x40) as char);
                        }
                        0x7f => out.push_str("^?"),
                        0x80.. => {
                            let _ = write!(out, "<{b:02x}>");
                        }
                        b => out.push(b as char),
                    }
                }
            }
            c if let Some(b) = super::script::bytestr::raw_byte(c) => {
                let _ = write!(out, "<{b:02x}>");
            }
            c if !utf_printable(c as u32) => {
                let _ = write!(out, "<{:04x}>", c as u32);
            }
            c => out.push(c),
        }
    }
}

pub(super) fn trans(text: &str, multiline: bool) -> String {
    let mut out = String::with_capacity(text.len());
    trans_in(&mut out, text.chars(), multiline);
    out
}

impl Messages {
    /// Shows `text`, keeping at most `keep` messages (`messagesopt` `history`).
    pub fn show(&mut self, level: Level, text: String, keep: usize) {
        self.show_with(level, text, keep, true);
    }

    /// `show`, remembered in the history only when `remember` (`:echo` is not, `:echomsg` is).
    pub fn show_with(&mut self, level: Level, text: String, keep: usize, remember: bool) {
        let history = remember.then(|| text.clone());
        self.show_as(level, text, history, keep);
    }

    /// `show_with`, the history getting `history` (`:echomsg` remembers the text as given, the row
    /// shows it translated).
    /// `msg_hist_add` alone: an error that `nvim_echo(.., {err = true})` keeps in the history also when `:try` throws it.
    pub fn hist_add_error(&mut self, text: String, keep: usize) {
        self.hist_add_multihl(
            HistEntry {
                level: Level::Error,
                chunks: vec![(text, 0)],
                progress: false,
            },
            keep,
        );
    }

    /// `msg_hist_add_multihl`: `entry` at the end of the history, which keeps at most `keep` messages.
    pub fn hist_add_multihl(&mut self, entry: HistEntry, keep: usize) {
        self.history.push_back(entry);
        while self.history.len() > keep {
            self.history.pop_front();
        }
    }

    pub fn show_as(&mut self, level: Level, text: String, history: Option<String>, keep: usize) {
        self.last_msg.clone_from(&text);
        if std::mem::take(&mut self.row_kept) && self.scroll && !self.new_row() {
            self.overwrite_row();
            // (`msg_clr_eos`: an empty message only clears that row.)
            if text.is_empty() && self.cur.is_some() {
                self.seq += 1;
                return;
            }
        }
        self.area_plain = false;
        // `msg_start` with `msg_scroll`: a message after another one starts on the next row, and keeps its
        // own colour.
        let own = level;
        self.nl_open = false;
        // `msg_puts_display`.
        self.grid |= !text.is_empty();
        // (An empty `:echo` started a row and wrote nothing on it, `msg_didout` is off: the next message goes on that row.)
        let open = self.scroll
            && !self.new_row()
            && !text.is_empty()
            && std::mem::take(&mut self.open_row);
        let joined = (self.scroll && self.new_row() && !text.is_empty()) || open;
        // 'cmdheight' 0: `msg_start` scrolls the screen up (`msg_scroll_up`), the rows of what was typed (or a blank one) stay above.
        let key_head = std::mem::take(&mut self.key_head);
        let head = self.head.take().filter(|_| !text.is_empty());
        // `msg_start` with `msg_scroll` off: `msg_row = cmdline_row`, the row it scrolled in.
        let head = if key_head && !self.scroll && head.as_deref() == Some("") {
            self.unflushed_row = true;
            None
        } else if key_head && head.as_deref() == Some("") {
            // `msg_start` with `msg_scroll`: `msg_row` stays at `cmdline_row` (`Rows`, below the status line), so the newline of
            // `msg_putchar('\n')` scrolls twice in `msg_puts_display` (once for the row it starts past the screen, once for itself).
            Some("\n".into())
        } else {
            head
        };
        // 'cmdheight' 0: the row `msg_didout` speaks of is the typed line itself, the head, when nothing else was shown.
        let joined = joined && !(head.is_some() && !open && self.text().is_empty());
        let (text, new, hk) = match head {
            Some(h) => {
                let k = h.split('\n').count();
                (
                    format!("{h}\n{text}"),
                    std::mem::take(&mut self.pending)
                        .into_iter()
                        .map(|(l, r, g)| (l + k, r, g))
                        .collect(),
                    k,
                )
            }
            None => (text, std::mem::take(&mut self.pending), 0),
        };
        let n = text.split('\n').count();
        let levels = std::iter::repeat_n(Level::Info, hk).chain(std::iter::repeat_n(own, n - hk));
        if open {
            self.levels.pop();
        }
        if joined {
            let before = self.text().split('\n').count() - usize::from(open);
            self.marks
                .extend(new.into_iter().map(|(l, r, g)| (l + before, r, g)));
        } else {
            self.marks = new;
        }
        let text = if joined {
            self.levels.extend(levels);
            format!("{}{}{text}", self.text(), if open { "" } else { "\n" })
        } else {
            self.levels = levels.collect();
            text
        };
        let level = self.levels[0];
        self.didout = self.scroll && (self.new_row() || !text.is_empty());
        // `msg_puts_display`: a line break that ends the text leaves its row empty (`msg_didout` off), the next message goes on it
        // (with 'cmdheight' 0 `msg_start` starts a row all the same).
        if self.didout && self.ch > 0 && text.ends_with('\n') {
            (self.didout, self.open_row) = (false, true);
        }
        self.below = false;
        self.seq += 1;
        self.hint = false;
        self.deadline = None;
        self.mode_delay = None;
        self.pager = None;
        if !self.scroll {
            (self.more_end, self.more_at) = (false, None);
        }
        // `msg_puts_display`: the rows past the message area scroll the screen up and set `need_wait_return`.
        self.hit_enter = self.scrolls(&text);
        if self.hit_enter {
            self.last_rows = Some((own, text.clone(), self.marks.clone()));
        }
        self.scrolled |= self.hit_enter;
        if let Some(h) = history.filter(|h| !h.is_empty()) {
            let hl = std::mem::take(&mut self.hist_hl);
            self.hist_add_multihl(
                HistEntry {
                    level: own,
                    chunks: vec![(h, hl)],
                    progress: false,
                },
                keep,
            );
        }
        self.cur = Some((level, text));
    }

    /// `normal_redraw_mode_message`: the message just shown stays on the row, without the mode, ruler or shown command, until a key
    /// comes or the delay is over (1003 ms more when it scrolled or is an error, then 3003 ms).
    pub(super) fn delay_mode(&mut self) {
        if self.cur.is_none() {
            return;
        }
        let ms = if self.level() == Level::Error {
            1003 + 3003
        } else {
            3003
        };
        self.mode_delay = Some(Instant::now() + std::time::Duration::from_millis(ms));
    }

    /// A question that waits for a key (`prompt_for_input` of `do_sub`): below what the command line showed, in place of the question before
    /// it (`gotocmdline`), in `Question`, not remembered.
    pub fn show_question(&mut self, text: String, keep: usize) {
        match &self.question {
            Some((cur, levels, marks, didout)) => {
                (self.cur, self.levels, self.marks, self.didout) =
                    (cur.clone(), levels.clone(), marks.clone(), *didout)
            }
            None => {
                self.question = Some((
                    self.cur.clone(),
                    self.levels.clone(),
                    self.marks.clone(),
                    self.didout,
                ))
            }
        }
        let mut m = MsgBuf::default();
        m.puts_hl(&text, "Question");
        self.pending = m.marks;
        self.show_with(Level::Info, text, keep, false);
    }

    /// The questions are over: what was shown before them comes back.
    pub fn end_questions(&mut self) {
        if let Some((cur, levels, marks, didout)) = self.question.take() {
            (self.cur, self.levels, self.marks, self.didout) = (cur, levels, marks, didout);
            self.hit_enter = self.scrolls(self.text());
        }
    }

    /// `msg_scrolled`: `text` needs more rows than the message area ('cmdheight', one row with 0) at the width of the screen.
    pub fn scrolls(&self, text: &str) -> bool {
        super::render::msg_rows(text, self.cols) > self.ch.max(1)
    }

    /// The startup hint: shown, not remembered.
    pub fn show_hint(&mut self, text: &str) {
        self.levels.clear();
        self.marks.clear();
        self.cur = Some((Level::Info, text.into()));
        self.hint = true;
    }

    /// `redirecting()`: something collects what is shown.
    pub fn redirecting(&self) -> bool {
        (self.redir.is_some() && !self.redir_closed)
            || self.var_redir.is_some()
            || self.file_redir.is_some()
            || self.reg_redir.is_some()
            || self.cap.is_some()
            || self.vfile_set
    }

    /// `verbose_stop`.
    pub(super) fn verbose_stop(&mut self) {
        self.vfile = None;
        self.vfile_did_open = false;
    }

    /// Adds a message to the capture: each starts on a new line, unless `append`.
    pub fn capture(&mut self, text: &str, append: bool) {
        if !self.redirecting() {
            return;
        }
        // What a redirection to a file would get; a redirection to a variable gets the same text.
        // `redir_write`: a file redirection gets nothing while `execute()` captures (variables and registers do).
        let capturing = self.cap.is_some();
        let use_redir = !capturing && !self.redir_closed;
        let mut r = if use_redir { self.redir.take() } else { None };
        let mut local = String::new();
        let sink = r.as_mut().unwrap_or(&mut local);
        let start = sink.len();
        // The blanks of the padding loop of `redir_write` go to the file too while `execute()` captures; the text does not.
        let mut pads = 0;
        if append {
            // `redir_write`: output not at the start of a line goes to the column of the cursor,
            // a typed command line is left after its own text.
            if !text.starts_with(['\n', '\r']) {
                let pad = self.start_col.saturating_sub(self.redir_col);
                sink.push_str(&" ".repeat(pad));
                self.redir_col += pad;
                pads += pad;
            }
        } else {
            // `msg_start`: with 'cmdheight' 0 and nothing written yet the newline goes to the terminal, not to the redirection.
            if !(self.ch0 && !self.wrote) {
                sink.push('\n');
            }
            // A typed command line (headless) leaves the column after its text. The `Error in`/`line N:` header of `msg_source` is
            // written with `msg_scroll`, which keeps the column, and `redir_write` pads it to that column.
            let after_cmdline = self.hdr_col > 0
                && self.redir_col == 0
                && (text.starts_with("Error in ") || text.starts_with("line "));
            self.redir_col = 0;
            if after_cmdline {
                sink.push_str(&" ".repeat(self.hdr_col));
                pads += self.hdr_col;
                self.redir_col = self.hdr_col;
            }
            // `msg_start`: without `msg_scroll` `msg_col` is 0, with `msg_didout` (a silent message leaves it as it was) the
            // newline is shown and `msg_col` is 0; otherwise only the redirection gets the newline and `msg_col` is where
            // the silent message before left it.
            if !self.silent
                && self.scroll
                && !self.didout
                && !self.ch0
                && !after_cmdline
                && !text.starts_with(['\n', '\r'])
            {
                sink.push_str(&" ".repeat(self.silent_col));
                self.redir_col = self.silent_col;
                pads += self.silent_col;
            }
        }
        self.start_col = 0;
        self.hdr_col = 0;
        self.wrote |= !text.is_empty();
        if self.listing && self.silent {
            // The blanks after the one that follows the name.
            pads += text
                .lines()
                .map(|l| {
                    l.split_once(' ')
                        .map_or(0, |(_, r)| r.len() - r.trim_start_matches(' ').len())
                })
                .sum::<usize>();
        }
        sink.push_str(text);
        match text.rfind(['\n', '\r']) {
            Some(i) => self.redir_col = text[i + 1..].chars().count(),
            None => self.redir_col += text.chars().count(),
        }
        self.silent_col = if self.silent { self.redir_col } else { 0 };
        let added = sink[start..].to_string();
        if let Some(c) = &mut self.cap {
            c.push_str(&added);
        }
        if let Some((_, buf)) = &mut self.var_redir {
            buf.push_str(&added);
        }
        if let Some((reg, queue)) = &self.reg_redir
            && !added.is_empty()
        {
            queue.borrow_mut().push((*reg, added.clone()));
        }
        if let Some(f) = self.file_redir.as_mut().filter(|_| !capturing) {
            // A write that fails is not reported, as `redir_write` ignores it.
            let _ = std::io::Write::write_all(f, added.as_bytes());
        }
        if let Some(f) = self.vfile.as_mut() {
            let _ = std::io::Write::write_all(f, added.as_bytes());
        }
        if capturing && pads > 0 {
            let blanks = " ".repeat(pads);
            if let Some(r) = self.redir.as_mut().filter(|_| !self.redir_closed) {
                r.push_str(&blanks);
            }
            if let Some(f) = &mut self.file_redir {
                let _ = std::io::Write::write_all(f, blanks.as_bytes());
            }
        }
        if use_redir {
            self.redir = r;
        }
    }

    /// The next message starts a row of its own below what is shown: something was written on the row (`msg_didout`), or `msg_row`
    /// is the `cmdline_row` below the kept messages (`below`).
    pub fn new_row(&self) -> bool {
        self.didout || self.below
    }

    /// `:echon`: continues the message of this command line; the first one just shows.
    pub fn append(&mut self, level: Level, text: &str, keep: usize) {
        self.area_plain = false;
        self.nl_open = false;
        self.grid |= !text.is_empty();
        // (A redraw took the message away and `:normal` gave `msg_didout` back: nothing to continue, `echon` writes from column 0.)
        if self.scroll
            && self.cur.is_some()
            && (self.new_row() || (self.open_row && !text.is_empty()))
        {
            self.open_row = false;
            self.didout = true;
            self.below = false;
            // The runs of `text` go on from where the message is.
            let before = self.text().split('\n').count() - 1;
            let col = self.text().len() - self.text().rfind('\n').map_or(0, |i| i + 1);
            let new = std::mem::take(&mut self.pending);
            self.marks.extend(new.into_iter().map(|(l, r, g)| {
                if l == 0 {
                    (before, r.start + col..r.end + col, g)
                } else {
                    (before + l, r, g)
                }
            }));
            let joined = format!("{}{text}", self.text());
            self.last_msg.push_str(text);
            self.hit_enter = self.scrolls(&joined);
            self.scrolled |= self.hit_enter;
            self.seq += 1;
            self.levels
                .extend(std::iter::repeat_n(level, text.matches('\n').count()));
            self.cur = Some((self.levels[0], joined));
        } else if self.head.is_none() {
            self.show_with(level, text.to_string(), keep, false);
        }
        // (With 'cmdheight' 0 no `msg_start` scrolled a row in: the text goes to the row under the screen.)
    }

    /// `overwrite_row` for the messages of a write: before anything scrolled (`compute_cmdrow`: `msg_scrolled` 0),
    /// `cmdline_row` is the top of the command-line area, so the whole message goes.
    pub fn overwrite_from_cmdline_row(&mut self) {
        if self.scrolled {
            self.overwrite_row();
        } else if self.cur.take().is_some() {
            self.levels.clear();
            self.marks.clear();
            (self.didout, self.below) = (false, false);
        }
    }

    /// `msg_start` with `msg_scroll` off: the next message is written over the row the last one is on (`msg_row = cmdline_row`,
    /// `msg_col = 0`); the rows above it stay.
    pub fn overwrite_row(&mut self) {
        let Some((level, mut text)) = self.cur.take() else {
            return;
        };
        // A last line wrapped over more rows keeps the ones above its last row: they end where that row starts.
        let from = text.rfind('\n').map_or(0, |i| i + 1);
        let cut = super::render::last_row_start(&text[from..], self.cols.max(1));
        if cut > 0 {
            let line = text[..from].matches('\n').count();
            for m in self.marks.iter_mut().filter(|m| m.0 == line) {
                m.1 = m.1.start.min(cut)..m.1.end.min(cut);
            }
            self.marks.retain(|m| m.0 != line || !m.1.is_empty());
            text.truncate(from + cut);
            text.push('\n');
            let lv = self.levels.get(line).copied().unwrap_or(level);
            self.levels.truncate(line + 1);
            self.levels.push(lv);
        }
        match text.rfind('\n') {
            None => {
                self.levels.clear();
                self.marks.clear();
                (self.didout, self.below) = (false, false);
            }
            Some(i) => {
                let last = text[..i].matches('\n').count() + 1;
                self.marks.retain(|m| m.0 < last);
                self.levels.truncate(last + 1);
                self.cur = Some((level, text[..=i].to_string()));
                (self.didout, self.below, self.open_row) = (false, false, true);
            }
        }
    }

    /// `s` (no line break) written on the row of the message, after it: the key typed at a prompt.
    /// Replaces the text of the message shown (`redrawcmd` of a prompt when keys are typed).
    pub fn replace_text(&mut self, text: String) {
        let Some((level, _)) = self.cur.clone() else {
            return;
        };
        self.cur = Some((level, text));
        self.seq += 1;
    }

    pub fn put_after(&mut self, s: &str) {
        let Some((level, text)) = self.cur.take() else {
            return;
        };
        self.cur = Some((level, text + s));
        self.seq += 1;
        self.no_wait = Some(self.seq);
    }

    pub fn clear(&mut self) {
        self.area_plain = false;
        self.unflushed_row = false;
        self.nl_open = false;
        (self.didout, self.below) = (false, false);
        self.open_row = false;
        self.row_kept = false;
        self.cleared += 1;
        self.hint = false;
        self.levels.clear();
        self.marks.clear();
        self.cur = None;
        self.hit_enter = false;
        self.sep = None;
        self.deadline = None;
        self.mode_delay = None;
        self.pager = None;
        self.more_end = false;
        self.more_at = None;
    }

    /// What the message row holds, for [`Messages::restore`].
    pub fn snapshot(&self) -> (Option<(Level, String)>, Vec<Level>, Vec<Mark>) {
        (self.cur.clone(), self.levels.clone(), self.marks.clone())
    }

    /// Puts back a [`Messages::snapshot`] as a new message, with the rows `more` below it.
    pub fn restore(
        &mut self,
        (cur, levels, marks): (Option<(Level, String)>, Vec<Level>, Vec<Mark>),
        more: &str,
    ) {
        (self.cur, self.levels, self.marks) = (cur, levels, marks);
        if !more.is_empty() {
            match &mut self.cur {
                Some((_, t)) if !t.is_empty() => {
                    t.push('\n');
                    t.push_str(more);
                }
                _ => self.cur = Some((Level::Info, more.to_string())),
            }
            self.levels
                .extend(std::iter::repeat_n(Level::Info, more.split('\n').count()));
        }
        self.seq += 1;
        self.hit_enter = self.scrolls(self.text());
    }

    pub fn text(&self) -> &str {
        self.cur.as_ref().map_or("", |(_, t)| t)
    }

    pub fn level(&self) -> Level {
        self.cur.as_ref().map_or(Level::Info, |&(l, _)| l)
    }

    /// The level of line `i` of the message.
    pub fn line_level(&self, i: usize) -> Level {
        self.levels.get(i).copied().unwrap_or_else(|| self.level())
    }

    /// The history, oldest first, one message per entry: the text, the level of each line, the runs of the entries with a group of their own
    /// (`msg_hist_entry`: each in its `hl_id`).
    #[cfg(test)]
    pub fn list(&self) -> (String, Vec<Level>, Vec<Mark>) {
        self.list_in(0..self.history.len(), false)
    }

    /// `list` of the entries `r`, without the progress messages when `skip_progress`.
    pub fn list_in(
        &self,
        r: std::ops::Range<usize>,
        skip_progress: bool,
    ) -> (String, Vec<Level>, Vec<Mark>) {
        let mut out = MsgBuf::default();
        let mut levels = Vec::new();
        let entries = self
            .history
            .range(r)
            .filter(|e| !(skip_progress && e.progress));
        for (i, e) in entries.enumerate() {
            if i > 0 {
                out.puts("\n");
            }
            let lines: usize = e.chunks.iter().map(|c| c.0.matches('\n').count()).sum();
            levels.extend(std::iter::repeat_n(e.level, lines + 1));
            for (t, hl) in &e.chunks {
                out.outtrans_hl(t, true, *hl);
            }
        }
        (out.text, levels, out.marks)
    }

    /// The number of messages in the history and where its progress messages are.
    pub fn history_progress(&self) -> (usize, Vec<usize>) {
        let at = self.history.iter().enumerate();
        (
            self.history.len(),
            at.filter(|(_, e)| e.progress).map(|(i, _)| i).collect(),
        )
    }

    pub fn clear_history(&mut self) {
        self.history.clear();
    }

    /// Keeps the message rows `rows` (text, level and runs of each): what the pager showed when `:` stopped the command
    /// (`skip_redraw`); the rows not written yet are discarded (`do_more_prompt` returns on `quit_more`). A wrapped line gives its
    /// visible rows as lines of their own, so they draw the same at the same width, in the colors they had.
    pub(super) fn keep_page(&mut self, rows: Vec<MsgRow>) {
        let Some((level, _)) = self.cur.clone() else {
            return;
        };
        self.levels = rows.iter().map(|r| r.1).collect();
        self.marks = rows
            .iter()
            .enumerate()
            .flat_map(|(i, r)| r.2.iter().map(move |(range, hl)| (i, range.clone(), *hl)))
            .collect();
        self.cur = Some((
            level,
            rows.into_iter().map(|r| r.0).collect::<Vec<_>>().join("\n"),
        ));
    }
}

/// What the loop of a listing writes to a redirection after `q` (or Ctrl+C) at `-- More --` set `got_int`: Neovim's loops that do
/// not check it after `msg_putchar('\n')` (`list_one_var_a`, `ex_history`) write the next row's text, `ex_messages` goes on with
/// `msg_start` of each entry left (one line break each), `Lines` is a listing whose rows are chunks of their own (`listdigraphs`:
/// the cell `printdigraph` finished), and those that check it stop (`showoptions`, `showmap`, `syn_list_header`, `msg_multiline`).
#[derive(Clone, PartialEq, Eq)]
pub(super) enum AfterQ {
    Stop,
    RowText,
    Newlines,
    Lines(Vec<String>),
    /// The command's loop ignores `got_int` (`do_tags`): `q` keeps the listing going into the redirection; later prompts take Ctrl+C at once.
    Continue,
}

impl Editor {
    /// `Messages::capture` for what is written now, knowing whether `:silent` is on.
    pub(super) fn capture_msg(&mut self, text: &str, append: bool) {
        self.msgs.silent = self.scripts.msg_silent != 0;
        // (On a screen `msg_use_printf()` is false: the newline goes to the redirection too.)
        self.msgs.ch0 = self.buf.opts.cmdheight == 0 && self.headless;
        self.verbose_open();
        self.msgs.capture(text, append);
    }

    /// `verbose_open`, as `redir_write` calls it: 'verbosefile' closed by `verbose_stop` is opened again (appending); a file that
    /// cannot be opened is `E484`, given once (`verbose_did_open`).
    pub(super) fn verbose_open(&mut self) {
        if self.buf.opts.verbosefile.is_empty()
            || self.msgs.vfile.is_some()
            || std::mem::replace(&mut self.msgs.vfile_did_open, true)
        {
            return;
        }
        let name = self.buf.opts.verbosefile.clone();
        match std::fs::OpenOptions::new()
            .create(true)
            .append(true)
            .open(&name)
        {
            Ok(f) => self.msgs.vfile = Some(f),
            Err(_) => self.error(format!("E484: Can't open file {name}")),
        }
    }

    /// `verbose_enter`, the message, `verbose_leave`: with 'verbosefile' the message is not shown (`msg_silent`), it is in the file.
    pub(super) fn verbose_msg(&mut self, text: impl Into<String>) {
        let to_file = !self.buf.opts.verbosefile.is_empty();
        if to_file {
            self.scripts.msg_silent += 1;
        }
        self.info_whole(text.into());
        if to_file {
            self.scripts.msg_silent = self.scripts.msg_silent.saturating_sub(1);
        }
    }

    /// `:echo`: shown like an info message, kept out of `:messages`.
    pub(super) fn show_echo(&mut self, text: String) {
        let keep = self.buf.opts.msg_history;
        if self.scripts.msg_silent > 0 {
            return;
        }
        self.msgs.show_with(Level::Info, text, keep, false);
        self.more_pause();
    }

    /// A value in a verbose message: cut in the middle when it is longer than `MSG_BUF_CLEN` cells.
    pub(super) fn verbose_trunc(s: String) -> String {
        if cells(&s) > 80 {
            trunc_string(&s, 80)
        } else {
            s
        }
    }

    /// The runs of the `line N:` rows of an error header (`get_emsg_lnum` writes them with `HLF_N`, `LineNr`).
    fn source_marks(lines: &[String]) -> Vec<Mark> {
        lines
            .iter()
            .enumerate()
            .filter(|(_, l)| l.starts_with("line "))
            .map(|(i, l)| (i, 0..l.len(), MsgHl::Name("LineNr")))
            .collect()
    }

    /// `msg_source`: where an error comes from, drawn now (not part of the error, which `:try` may throw).
    pub(super) fn msg_source(&mut self) {
        // (Also under `:silent!`: the header goes to a redirection and is remembered, an error of the same line after it has none.)
        let lines = self.scripts.error_header();
        if !lines.is_empty() {
            let text = lines.join("\n");
            self.capture_msg(&text, false);
            if self.scripts.msg_silent == 0 {
                let keep = self.buf.opts.msg_history;
                self.msgs.pending = Self::source_marks(&lines);
                self.msgs.show(Level::Warning, text, keep);
                self.more_pause();
            }
        }
    }

    pub(super) fn info(&mut self, text: impl Into<String>) {
        let text = text.into();
        // `msg_attr_keep`: `v:statusmsg` gets the whole message (before `msg_strtrunc`), unless `:filter` drops it.
        if !self.message_filtered(&text) {
            self.set_vv("statusmsg", &text);
        }
        let text = self.msg_strtrunc(text);
        self.info_whole(text);
    }

    /// `msg_end` -> `wait_return(false)`: a message that scrolled the screen up (`need_wait_return`) asks for a key now, unless the
    /// outermost command line holds the prompt back to its end (`no_wait_return`). The messages and the prompt stay above what is
    /// written next (no redraw in between).
    // shortcut: only the messages of a recovery from the ATTENTION prompt call it, every `msg()` of Neovim does; when another
    // caller needs the prompt in the middle of a command.
    pub(super) fn msg_end(&mut self) {
        if self.headless
            || self.scripts.wait_held
            || self.scripts.msg_silent > 0
            || !self.msgs.scrolled
            || self.key_reader.is_none()
        {
            return;
        }
        self.msgs.prompt = true;
        // The line break after the message is written after the prompt (`msg_putchar('\n')` follows `msg()`).
        self.msgs.nl_open = self.msgs.text().ends_with('\n');
        let _ = self.get_key(None, false);
        self.msgs.nl_open = false;
        // `hit_return_msg` wrote the prompt on the row after the message (on the empty one after a line break); what comes next goes
        // below it.
        let had_nl = self.msgs.text().ends_with('\n');
        let text = format!(
            "{}{}Press ENTER or type command to continue",
            self.msgs.text(),
            if had_nl { "" } else { "\n" }
        );
        let n = text.split('\n').count();
        self.msgs.levels.resize(n - 1, Level::Info);
        self.msgs.levels.push(Level::More);
        self.msgs.cur = Some((self.msgs.levels[0], text));
        self.msgs.seq += 1;
        self.msgs.didout = true;
    }

    /// `info` for a listing written with `msg_puts` (not `msg()`): `:filter` does not drop it whole, the listing filters
    /// its own items.
    pub(super) fn info_puts(&mut self, text: impl Into<String>) {
        let filter = self.scripts.cmod_filter.take();
        self.info(text);
        self.scripts.cmod_filter = filter;
    }

    /// `filemess(buf, name, "")` as a read or a write begins: a redirection gets the line the screen overwrites, the screen shows
    /// `screen`. A write's `msg_with_id` starts a line of its own; a read's `msg_outtrans` goes on the one `msg_start` began.
    pub(super) fn filemess_busy(&mut self, name: &str, screen: String, read: bool) {
        if self.scripts.msg_silent != 0 {
            return;
        }
        // `msg_start`, then `msg_putchar('\r')` when a message left the line.
        let cr = if self.msgs.redir_col != 0 && !self.msgs.silent {
            "\r"
        } else {
            ""
        };
        self.capture_msg(cr, false);
        self.capture_msg(&format!("\"{name}\" "), read);
        // `readfile` turns `msg_scroll` off for its file messages ('shortmess' `o`), `filemess` too ('shortmess' `O`): each one is
        // written over the row of the one before.
        // `buf_write` turns `msg_scroll` off for a write ('shortmess' `o`), `filemess` too (`O`); not while the editor exits.
        let o = &self.buf.opts;
        let write_over = !self.exiting
            && (o.shortmess('o')
                || (o.shortmess('O') && self.scripts.listdo_overwrite == 0 && o.verbose == 0));
        if read && self.msg_overwrites_file_message() {
            self.msgs.overwrite_row();
        } else if !read && write_over {
            self.msgs.overwrite_from_cmdline_row();
        }
        let keep = self.buf.opts.msg_history;
        self.msgs.show(Level::Info, screen, keep);
        self.more_pause();
    }

    /// `msg_scroll` of the first file message of `readfile`: off with 'shortmess' `o`, or `O` in `filemess` unless `:argdo` and its
    /// family run (`msg_listdo_overwrite`); never with 'verbose'.
    pub(super) fn msg_overwrites_file_message(&self) -> bool {
        self.buf.opts.verbose == 0
            && (self.buf.opts.shortmess('o')
                || self.buf.opts.shortmess('O') && self.scripts.listdo_overwrite == 0)
    }

    /// `info` without `msg_strtrunc`: a message the user asked for whole (`g Ctrl+G` empties `'shortmess'` for it).
    pub(super) fn info_whole(&mut self, text: String) {
        // `msg_attr_keep`: a message `:filter` does not match is dropped.
        if self.message_filtered(&text) {
            return;
        }
        let keep = self.buf.opts.msg_history;
        if !text.is_empty() {
            self.capture_msg(&text, false);
        }
        // `:silent`: nothing is shown (a redirection still gets it, Neovim's does not: a difference).
        if self.scripts.msg_silent == 0 {
            self.msgs.show(Level::Info, text, keep);
            self.more_pause();
        }
    }

    /// `info_whole` of a text whose line break at byte `at` follows a `msg_putchar('\r')` (`do_shell`): the redirection has the `\r`.
    pub(super) fn info_whole_redir(&mut self, text: String, at: usize) {
        if self.message_filtered(&text) {
            return;
        }
        let keep = self.buf.opts.msg_history;
        self.capture_msg(&format!("{}\r{}", &text[..at], &text[at..]), false);
        if self.scripts.msg_silent == 0 {
            self.msgs.show(Level::Info, text, keep);
        }
    }

    /// The next message shown is `text` all in `group` (`msg_puts_hl`), unless it is not shown (`:silent`).
    pub(super) fn next_msg_in(&mut self, text: &str, group: &'static str) {
        let mut m = MsgBuf::default();
        m.puts_hl(text, group);
        self.msgs.pending = if self.scripts.msg_silent == 0 {
            m.marks
        } else {
            Vec::new()
        };
    }

    /// A listing written row by row (`buflist_list`): each row goes through `msg_puts` (`capture_msg` and `msgs.show`) and the
    /// pager, and a row that was interrupted at `-- More --` (`got_int`) ends the loop before the next one. A typed command line
    /// whose listing starts on a new row scrolls up as the first row of the message (`msg_start` leaves it there, as `global_exe`
    /// keeps it); the redirection does not get it.
    pub(super) fn info_rows_each(&mut self, rows: Vec<String>) {
        if rows.is_empty() {
            return;
        }
        let keep = self.buf.opts.msg_history;
        if self.scripts.msg_silent == 0
            && self.screen_drawn
            && !self.headless
            && self.buf.opts.cmdheight > 0
            && let Some((_, _, text)) = self
                .cmdline_left
                .take()
                .filter(|(seq, cl, _)| *seq == self.msgs.seq && *cl == self.msgs.cleared)
        {
            self.msgs.show_with(Level::Info, text, keep, false);
        }
        for (i, row) in rows.into_iter().enumerate() {
            if self.got_int {
                break;
            }
            if i == 0 {
                self.capture_msg(&row, false);
            } else {
                self.capture_msg(&format!("\n{row}"), true);
            }
            if self.scripts.msg_silent == 0 {
                self.msgs.show(Level::Info, row, keep);
                self.more_pause();
            }
        }
    }

    /// `info_rows_each` for rows with runs of their own (`ex_display`): each `MsgBuf` is one row, its runs on line 0, and the
    /// row that filled the screen goes to the redirection whole and is hidden behind `-- More --` (`msg_putchar('\n')` and the
    /// pieces of the row are written before `os_breakcheck` stops the loop).
    pub(super) fn info_rows_each_marked(&mut self, rows: Vec<MsgBuf>) {
        if rows.is_empty() {
            return;
        }
        let keep = self.buf.opts.msg_history;
        if self.scripts.msg_silent == 0
            && self.screen_drawn
            && !self.headless
            && self.buf.opts.cmdheight > 0
            && let Some((_, _, text)) = self
                .cmdline_left
                .take()
                .filter(|(seq, cl, _)| *seq == self.msgs.seq && *cl == self.msgs.cleared)
        {
            self.msgs.show_with(Level::Info, text, keep, false);
        }
        for (i, row) in rows.into_iter().enumerate() {
            if self.got_int {
                break;
            }
            if i == 0 {
                self.capture_msg(&row.text, false);
            } else {
                self.capture_msg(&format!("\n{}", row.text), true);
            }
            if self.scripts.msg_silent == 0 {
                self.msgs.pending = row.marks;
                self.msgs.show(Level::Info, row.text, keep);
                self.more_pause();
            }
        }
    }

    /// `info_rows_each` for a loop that checks `got_int` right after `msg_putchar('\n')` (`uc_list`, `au_show_for_event`):
    /// the row is written only when the newline did not stop at `-- More --` (`q` leaves the newline alone in the redirection).
    pub(super) fn info_rows_each_after_nl(&mut self, rows: Vec<String>) {
        if rows.is_empty() {
            return;
        }
        let keep = self.buf.opts.msg_history;
        if self.scripts.msg_silent == 0
            && self.screen_drawn
            && !self.headless
            && self.buf.opts.cmdheight > 0
            && let Some((_, _, text)) = self
                .cmdline_left
                .take()
                .filter(|(seq, cl, _)| *seq == self.msgs.seq && *cl == self.msgs.cleared)
        {
            self.msgs.show_with(Level::Info, text, keep, false);
        }
        for (i, row) in rows.into_iter().enumerate() {
            if self.got_int {
                break;
            }
            if i == 0 {
                self.capture_msg(&row, false);
                if self.scripts.msg_silent == 0 {
                    self.msgs.show(Level::Info, row, keep);
                    self.more_pause();
                }
                continue;
            }
            self.capture_msg("\n", true);
            if self.scripts.msg_silent == 0 {
                self.msgs.append(Level::Info, "\n", keep);
                self.more_pause();
            }
            if self.got_int {
                break;
            }
            self.capture_msg(&row, true);
            if self.scripts.msg_silent == 0 {
                self.msgs.append(Level::Info, &row, keep);
            }
        }
    }

    /// `info_rows_each_after_nl` for a listing whose loop checks `got_int` only between groups of rows (`sign_list_placed`: each
    /// buffer's header and signs): rows of a group still go to the redirection and the screen after `q` (a page of them can prompt
    /// again), then the next group is skipped when `got_int` is set.
    pub(super) fn info_rows_each_after_nl_grouped(&mut self, groups: Vec<Vec<String>>) {
        if groups.iter().all(Vec::is_empty) {
            return;
        }
        let keep = self.buf.opts.msg_history;
        if self.scripts.msg_silent == 0
            && self.screen_drawn
            && !self.headless
            && self.buf.opts.cmdheight > 0
            && let Some((_, _, text)) = self
                .cmdline_left
                .take()
                .filter(|(seq, cl, _)| *seq == self.msgs.seq && *cl == self.msgs.cleared)
        {
            self.msgs.show_with(Level::Info, text, keep, false);
        }
        let mut first = true;
        for group in groups {
            if self.got_int {
                break;
            }
            for row in group {
                if first {
                    first = false;
                    self.capture_msg(&row, false);
                    if self.scripts.msg_silent == 0 {
                        self.msgs.show(Level::Info, row, keep);
                        self.more_pause();
                    }
                    continue;
                }
                self.capture_msg("\n", true);
                if self.scripts.msg_silent == 0 {
                    self.msgs.append(Level::Info, "\n", keep);
                    self.more_pause_inner();
                }
                self.capture_msg(&row, true);
                if self.scripts.msg_silent == 0 {
                    self.msgs.append(Level::Info, &row, keep);
                }
            }
        }
        if self.got_int && self.scripts.msg_silent == 0 {
            self.msgs.clear();
        }
    }

    /// `info_rows_each_after_nl` for rows with runs of their own (`au_show_for_event`: the groups, the events and the
    /// callbacks in `Title` and `SpecialKey`).
    pub(super) fn info_rows_each_marked_after_nl(&mut self, rows: Vec<MsgBuf>) {
        if rows.is_empty() {
            return;
        }
        let keep = self.buf.opts.msg_history;
        if self.scripts.msg_silent == 0
            && self.screen_drawn
            && !self.headless
            && self.buf.opts.cmdheight > 0
            && let Some((_, _, text)) = self
                .cmdline_left
                .take()
                .filter(|(seq, cl, _)| *seq == self.msgs.seq && *cl == self.msgs.cleared)
        {
            self.msgs.show_with(Level::Info, text, keep, false);
        }
        for (i, row) in rows.into_iter().enumerate() {
            if self.got_int {
                break;
            }
            if i == 0 {
                self.capture_msg(&row.text, false);
                if self.scripts.msg_silent == 0 {
                    self.msgs.pending = row.marks;
                    self.msgs.show(Level::Info, row.text, keep);
                    self.more_pause();
                }
                continue;
            }
            self.capture_msg("\n", true);
            if self.scripts.msg_silent == 0 {
                self.msgs.append(Level::Info, "\n", keep);
                self.more_pause();
            }
            if self.got_int {
                break;
            }
            self.capture_msg(&row.text, true);
            if self.scripts.msg_silent == 0 {
                self.msgs.pending = row.marks;
                self.msgs.append(Level::Info, &row.text, keep);
            }
        }
    }

    /// `info_rows_each_marked_after_nl` of `ex_jumps`/`ex_changes`: the `msg_puts("\n>")` after the loop when the index is at
    /// the end goes to the redirection even when the loop stopped at `-- More --` (`got_int`), and is shown otherwise.
    pub(super) fn info_rows_each_marked_after_nl_tail(&mut self, rows: Vec<MsgBuf>, tail: &str) {
        self.info_rows_each_marked_after_nl(rows);
        if tail.is_empty() {
            return;
        }
        let keep = self.buf.opts.msg_history;
        self.capture_msg(tail, true);
        if self.scripts.msg_silent == 0 && !self.got_int {
            self.msgs.append(Level::Info, tail, keep);
        }
    }

    /// `info_rows_each` for a listing whose first row follows `msg_start()` (`list_functions`): the typed command line is
    /// scrolled away, not kept as a row, and the row that filled the screen stays whole in the redirection (`msg_start`
    /// writes the newline before `list_func_head` checks nothing; the loop tests `got_int` at the top of the next function).
    pub(super) fn info_rows_each_no_absorb(&mut self, rows: Vec<String>) {
        if rows.is_empty() {
            return;
        }
        let keep = self.buf.opts.msg_history;
        for (i, row) in rows.into_iter().enumerate() {
            if self.got_int {
                break;
            }
            if i == 0 {
                self.capture_msg(&row, false);
            } else {
                self.capture_msg(&format!("\n{row}"), true);
            }
            if self.scripts.msg_silent == 0 {
                self.msgs.show(Level::Info, row, keep);
                self.more_pause();
            }
        }
    }

    /// `ex_oldfiles`: `msg_start()` once, then each row followed by `msg_putchar('\n')` (the newline goes to the redirection
    /// and the pager counts the row after it; a `q` at `-- More --` stops before the next row).
    pub(super) fn info_rows_each_oldfiles(&mut self, rows: Vec<MsgBuf>) {
        let keep = self.buf.opts.msg_history;
        self.capture_msg("", false);
        for (i, row) in rows.into_iter().enumerate() {
            if self.got_int {
                break;
            }
            self.capture_msg(&row.text, true);
            if self.scripts.msg_silent == 0 {
                self.msgs.pending = row.marks;
                if i == 0 {
                    self.msgs.show(Level::Info, row.text, keep);
                } else {
                    self.msgs.append(Level::Info, &row.text, keep);
                }
            }
            self.capture_msg("\n", true);
            if self.scripts.msg_silent == 0 {
                self.msgs.append(Level::Info, "\n", keep);
                self.more_pause();
            }
        }
    }

    /// Rows of a listing that start after a newline (`msg_start` or the first `msg_putchar('\n')`): `body` is the text after that
    /// newline, shown and captured as `msg_puts_display` writes it; `absorb` keeps the typed command line as the first row
    /// (`msg_start`), `after_q` is what the command's loop writes to a redirection once `q` set `got_int` (see [`AfterQ`]).
    pub(super) fn info_rows_paged(&mut self, body: String, absorb: bool, after_q: AfterQ) {
        if body.is_empty() {
            return;
        }
        let keep = self.buf.opts.msg_history;
        if self.msgs.scroll && self.msgs.new_row() || self.scripts.msg_silent != 0 || self.headless
        {
            self.capture_msg(&body, false);
            if self.scripts.msg_silent == 0 {
                self.msgs.show(Level::Info, body, keep);
                self.more_pause();
            }
            return;
        }
        let cmd = if absorb && self.screen_drawn && self.buf.opts.cmdheight > 0 {
            self.cmdline_left
                .take()
                .filter(|(seq, cl, _)| *seq == self.msgs.seq && *cl == self.msgs.cleared)
                .map(|(_, _, t)| t)
        } else {
            None
        };
        let offset = usize::from(cmd.is_some());
        let pending = std::mem::take(&mut self.msgs.pending);
        if let Some(t) = cmd {
            self.msgs.show_with(Level::Info, t, keep, false);
        }
        self.msgs.pending = pending;
        self.msgs.show(Level::Info, body, keep);
        self.more_pause_paged(offset, after_q);
    }

    /// `info_rows_paged` of a listing whose rows start with `if (msg_col > 0) msg_putchar('\n')` and no `msg_start` (`qf_list`):
    /// `rows` starts with the newline of its first row; the redirection already has the line break of the typed command line.
    pub(super) fn info_rows_paged_at_col(&mut self, rows: String, after_q: AfterQ) {
        if rows.is_empty() {
            return;
        }
        let keep = self.buf.opts.msg_history;
        let col = self.msgs.start_col.max(self.msgs.redir_col);
        if self.msgs.scroll && self.msgs.new_row() || self.scripts.msg_silent != 0 || self.headless
        {
            self.info_rows_at_col(rows);
            return;
        }
        self.msgs.show(Level::Info, rows[1..].to_string(), keep);
        self.more_pause_paged_inner(0, after_q, true, col);
    }

    /// `:set all` (`showoptions`): the rows start after a newline, and the typed command line stays as the first row (`msg_start`);
    /// the text is captured and shown as `msg_puts_display` writes it, so `q` at `-- More --` leaves the rest out of a redirection
    /// (`got_int` after the newline before a row).
    pub(super) fn info_rows_options(&mut self, text: String) {
        if text.len() <= 1 {
            return;
        }
        let rows = text[1..].to_string();
        self.info_rows_paged(rows, true, AfterQ::Stop);
    }

    /// A list whose every row starts with `if (msg_col > 0) msg_putchar('\n')` and no `msg_start` (`qf_list_entry`): at the start of a
    /// line the first row has no line break.
    pub(super) fn info_rows_at_col(&mut self, rows: String) {
        if rows.is_empty() {
            return;
        }
        let keep = self.buf.opts.msg_history;
        let col = self.msgs.start_col.max(self.msgs.redir_col);
        self.capture_msg(if col > 0 { &rows } else { &rows[1..] }, true);
        if self.scripts.msg_silent == 0 {
            self.msgs.show(Level::Info, rows[1..].to_string(), keep);
            self.more_pause();
        }
    }

    /// `info_rows` of a list whose `captured` text has more than what is `shown`: the redirections and 'verbosefile' get all of it.
    pub(super) fn info_rows_split(&mut self, captured: String, shown: String) {
        let keep = self.buf.opts.msg_history;
        self.capture_msg(&captured[1..], false);
        if self.scripts.msg_silent == 0 && shown.len() > 1 {
            self.msgs.show(Level::Info, shown[1..].to_string(), keep);
            self.more_pause();
        }
    }

    /// `comp_col`: the column where the showcmd starts, and the ruler before it when there is no status line
    /// (rim's ruler is the one of the message row).
    pub(super) fn sc_col(&self) -> usize {
        let mut leaves = Vec::new();
        self.split.leaves(&mut leaves);
        // `comp_col`: `last_stl_height(false) > 0`.
        let ls = self.buf.opts.laststatus;
        let status = ls > 1 || (ls == 1 && leaves.len() > 1);
        self.comp_col(self.cols, status).0
    }

    /// `msg_strtrunc`: a message that does not fit the row is cut in the middle (`...`) when `'shortmess'` has `T`, so that
    /// it does not scroll. Only a message shown with nothing before it in the command line (`msg_scroll` is off: a Normal
    /// mode command) and with no newline in it; the width is counted in grapheme clusters.
    pub(super) fn msg_strtrunc(&self, s: String) -> String {
        if self.msgs.scroll
            || self.scripts.msg_silent != 0
            || !self.buf.opts.shortmess('T')
            || s.contains('\n')
        {
            return s;
        }
        let room = self.sc_col().saturating_sub(1);
        if room > 0 && cells(&s) > room {
            trunc_string(&s, room)
        } else {
            s
        }
    }

    /// `msg_may_trunc`: a file message that does not fit the row loses its start (`<`) when `'shortmess'` has `t`.
    pub(super) fn msg_may_trunc(&self, s: String) -> String {
        let room = self.sc_col().saturating_sub(1);
        if room == 0 || !self.buf.opts.shortmess('t') || s.len() <= room {
            return s;
        }
        let mut size = cells(&s);
        if size <= room {
            return s;
        }
        let mut cut = 0;
        for g in graphemes::iter(&s) {
            if size < room {
                break;
            }
            size -= graphemes::width(g, 1);
            cut += g.len();
        }
        format!("<{}", &s[cut..])
    }

    /// `tv_list_watch_fix`: a `:for` over `list` keeps pointing at the item it was going to take when `count` items
    /// at `at` go (`inserted` false) or `count` items come in front of the one at `at`.
    pub(super) fn list_changed(
        &mut self,
        list: &super::script::List,
        at: usize,
        count: usize,
        inserted: bool,
    ) {
        let addr = dumpster::unsync::Gc::as_ptr(list) as usize;
        self.scripts.for_watch.retain(|(_, w)| w.strong_count() > 0);
        for (a, w) in &self.scripts.for_watch {
            let (true, Some(next)) = (*a == addr, w.upgrade()) else {
                continue;
            };
            let n = next.get();
            // `usize::MAX`: the loop had taken the last item, nothing more is visited.
            if n == usize::MAX {
                continue;
            }
            next.set(if inserted {
                if n >= at { n + count } else { n }
            } else if n >= at + count {
                n - count
            } else if n >= at {
                // The item that was next is gone: the one after it, or none (NULL) at the end, where nothing added later is visited.
                if at >= list.borrow().len() {
                    usize::MAX
                } else {
                    at
                }
            } else {
                n
            });
        }
    }

    /// A List whose items were linked again in another order (`sort()`, `reverse()`): `perm[old]` is the new index of the item
    /// that was at `old`. A `:for` has the next item, which stays the same item.
    pub(super) fn list_permuted(&mut self, list: &super::script::List, perm: &[usize]) {
        let addr = dumpster::unsync::Gc::as_ptr(list) as usize;
        for (a, w) in &self.scripts.for_watch {
            let (true, Some(next)) = (*a == addr, w.upgrade()) else {
                continue;
            };
            if let Some(&p) = perm.get(next.get()) {
                next.set(p);
            }
        }
    }

    /// `set_keep_msg` as `msg_keep` calls it: the message is kept (shown again after the redraw, and no "more lines" goes over it) only when it
    /// did not need the hit-enter prompt (`msg_end` true: nothing scrolled before in this command line or script) and fits the room the
    /// row has left of the pending keys and the ruler (`vim_strsize(s) < (Rows - cmdline_row - 1) * Columns + sc_col`).
    pub(super) fn set_keep_msg(&mut self, text: &str, more: bool) {
        let ls = self.buf.opts.laststatus;
        let last_has_status = ls == 2 || (ls == 1 && !self.windows.is_empty());
        let (sc_col, _) = self.comp_col(self.cols, last_has_status);
        // (`msg_attr_keep` measures the message as `msg_strtrunc` cut it.)
        let text = self.msg_strtrunc(text.to_string());
        if !self.msgs.scrolled && cells(&text) < sc_col {
            self.keep_msg = Some((self.msgs.seq, more));
        }
    }

    /// `msgmore`: "N more lines" or "N fewer lines" when a change is over `'report'` lines. A `:global` waits for its end.
    pub(super) fn msgmore(&mut self, n: i64) {
        // (`messaging()`: not with 'cmdheight' 0.)
        if self.scripts.global_busy || self.buf.opts.cmdheight == 0 {
            return;
        }
        let pn = n.unsigned_abs() as usize;
        // "We don't want to overwrite another important message, but do overwrite a previous "more lines" or "fewer lines" message."
        if self
            .keep_msg
            .is_some_and(|(seq, more)| seq == self.msgs.seq && !more)
        {
            return;
        }
        if pn > self.buf.opts.report {
            let plural = if pn == 1 { "" } else { "s" };
            let text = if n > 0 {
                format!("{pn} more line{plural}")
            } else if pn == 1 {
                "1 line less".to_string()
            } else {
                format!("{pn} fewer lines")
            };
            let text = if self.got_int {
                format!("{text} (Interrupted)")
            } else {
                text
            };
            self.info(text.clone());
            self.set_keep_msg(&text, true);
        }
    }

    /// What `:s` changed goes to the counters of the command line; outside a `:global` it is reported at once.
    pub(super) fn sub_report(&mut self, nsubs: usize, nlines: usize, count_only: bool) -> bool {
        if !self.scripts.global_busy {
            (self.scripts.sub_nsubs, self.scripts.sub_nlines) = (0, 0);
        }
        self.scripts.sub_nsubs += nsubs;
        self.scripts.sub_nlines += nlines;
        !self.scripts.global_busy && self.do_sub_msg(count_only)
    }

    /// `do_sub_msg`: "N substitutions on N lines" when over `'report'` (and typed, or on several lines), or
    /// "N matches on N lines" for the `n` flag. False when nothing was said.
    pub(super) fn do_sub_msg(&mut self, count_only: bool) -> bool {
        let (n, l) = (self.scripts.sub_nsubs, self.scripts.sub_nlines);
        let report = self.buf.opts.report;
        let key_typed = self.key_typed;
        // (`messaging()`: not with 'cmdheight' 0.)
        if ((n > report && (key_typed || l > 1 || report < 1)) || count_only)
            && self.buf.opts.cmdheight > 0
        {
            let what = match (count_only, n == 1) {
                (true, true) => "match",
                (true, false) => "matches",
                (false, true) => "substitution",
                (false, false) => "substitutions",
            };
            let text = format!(
                "{}{n} {what} on {l} line{}",
                if self.got_int { "(Interrupted) " } else { "" },
                if l == 1 { "" } else { "s" }
            );
            self.info(text.clone());
            // `set_keep_msg`: it is shown again after the redraw.
            self.set_keep_msg(&text, false);
            return true;
        }
        false
    }

    /// A warning (`W` highlight) written as `msg()` writes it, `msg_didout` left on (`change_warning`): nothing under `:silent`.
    pub(super) fn warn_line(&mut self, text: impl Into<String>) {
        if self.scripts.msg_silent > 0 {
            return;
        }
        let keep = self.buf.opts.msg_history;
        // `give_warning`: `msg()` cuts it to the row, under `no_wait_return` it asks for no hit-enter prompt.
        let text: String = text.into();
        self.set_vv("warningmsg", &text);
        let text = self.msg_strtrunc(text);
        self.capture_msg(&text, false);
        self.msgs.show(Level::Warning, text, keep);
        self.msgs.no_wait = Some(self.msgs.seq);
        self.more_pause();
    }

    /// `give_warning`: [`Editor::warn_line`], and `msg_didout = false`: the next message overwrites this one.
    pub(super) fn warn(&mut self, text: impl Into<String>) {
        if self.scripts.msg_silent > 0 {
            return;
        }
        self.warn_line(text);
        self.msgs.didout = false;
        self.msgs.warned = Some(self.msgs.seq);
    }

    pub(super) fn error(&mut self, text: impl Into<String>) {
        // An empty error is a failure that gave its message already, or none (`do_ecmd` returning FAIL).
        let text = text.into();
        if !text.is_empty() {
            self.error_ml(text, false);
        }
    }

    /// `emsg_multiline`: the text is shown as `msg_outtrans` does (a newline is `^@`), or as `msg_multiline` does
    /// (`:echoerr` keeps newlines) when `multiline`.
    pub(super) fn error_ml(&mut self, text: impl Into<String>, multiline: bool) {
        let text = trans(&text.into(), multiline);
        self.emsg_core(text, multiline, Vec::new(), true, None);
    }

    /// The display part of `emsg_multiline` under `is_multihl`: `msg_source` and `msg_keep` skip `msg_start`, so the `line N:` of
    /// the header and the chunks share a row, and the source name ends its row only on a screen (`msg_putchar('\n')` is left out
    /// while redirecting).
    fn emsg_multihl_show(
        &mut self,
        text: String,
        marks: Vec<Mark>,
        remember: bool,
        starts: &[usize],
    ) {
        let header = self.scripts.error_header();
        let redirecting = self.msgs.redirecting();
        let mut out = String::new();
        let mut all: Vec<Mark> = Vec::new();
        let mut row = 0;
        for l in &header {
            if l.starts_with("line ") {
                let at = out.len() - out.rfind('\n').map_or(0, |i| i + 1);
                all.push((row, at..at + l.len(), MsgHl::Name("LineNr")));
                out.push_str(l);
            } else {
                out.push_str(l);
                if !redirecting {
                    out.push('\n');
                    row += 1;
                }
            }
        }
        let shift = out.len() - out.rfind('\n').map_or(0, |i| i + 1);
        let body = out.len();
        out.push_str(&text);
        all.extend(marks.into_iter().map(|(l, r, g)| {
            if l == 0 {
                (row, r.start + shift..r.end + shift, g)
            } else {
                (row + l, r, g)
            }
        }));
        all.sort_by_key(|m| (m.0, m.1.start));
        self.scripts.did_emsg = true;
        self.scripts.emsg_count += 1;
        self.scripts.global_error |= self.scripts.global_busy;
        self.scripts.msg_silent = 0;
        if self.buf.opts.errorbells {
            self.vim_beep("error");
        }
        self.msgs.scroll = true;
        // `redir_write` of each chunk goes to `msg_col` first. Headless, `msg_col` is the redirection column plus the screen
        // column of the text (measured against Neovim: `msg_puts_printf` leaves its count and `msg_puts_display` adds the
        // wrapped one), so a chunk after the first is padded.
        let mut from = 0;
        for &s in starts
            .iter()
            .map(|s| s + body)
            .chain([out.len()])
            .collect::<Vec<_>>()
            .iter()
        {
            let piece = &out[from..s];
            if from > 0 {
                let line = &out[out[..from].rfind('\n').map_or(0, |i| i + 1)..from];
                let screen = cells(line) % self.cols.max(1);
                self.msgs.start_col = if self.headless {
                    self.msgs.redir_col + screen
                } else {
                    screen
                };
            }
            self.capture_msg(piece, true);
            from = s;
        }
        let keep = self.buf.opts.msg_history;
        self.msgs.pending = all;
        let history = remember.then(|| out.clone());
        self.msgs.show_as(Level::Error, out, history, keep);
        self.more_pause();
        self.flush_typeahead = true;
    }

    /// `emsg_multiline` of the translated `text` with the runs `marks` (lines counted from its start), kept in the history when
    /// `remember`. `starts` is `msg_multihl` of `nvim_echo()` (`is_multihl`): the byte offsets where the chunks after
    /// the first begin.
    fn emsg_core(
        &mut self,
        text: String,
        multiline: bool,
        marks: Vec<Mark>,
        remember: bool,
        starts: Option<&[usize]>,
    ) {
        // `emsg_not_now`: under `emsg_off` 'debug' `msg` or `throw` gives the error all the same.
        let (dbg_msg, dbg_throw) = (
            self.buf.opts.debug.contains('m'),
            self.buf.opts.debug.contains('t'),
        );
        let off = self.scripts.emsg_off > 0;
        if (off && !dbg_msg && !dbg_throw) || self.scripts.emsg_skip > 0 {
            return;
        }
        // `emsg_multiline`: under `emsg_off` with `msg` only, the error is shown with no side effect (no throw, `v:errmsg`,
        // `did_emsg`, `:silent!`, bell).
        if off && !dbg_throw {
            self.scripts.called_emsg += 1;
            let mut lines = self.scripts.error_header();
            let mut marks: Vec<Mark> = Self::source_marks(&lines)
                .into_iter()
                .chain(marks.into_iter().map(|(l, r, g)| (l + lines.len(), r, g)))
                .collect();
            marks.sort_by_key(|m| (m.0, m.1.start));
            lines.push(text);
            let text = lines.join("\n");
            let keep = self.buf.opts.msg_history;
            self.msgs.scroll = true;
            self.capture_msg(&text, false);
            self.msgs.pending = marks;
            let history = remember.then(|| text.clone());
            self.msgs.show_as(Level::Error, text, history, keep);
            self.more_pause();
            return;
        }
        // `TRY_WRAP` of an API function: the message is the error of the call.
        if let Some(slot) = self.api_try.as_mut() {
            slot.get_or_insert(text);
            self.scripts.did_emsg = true;
            return;
        }
        // Under an active `:try` the message is kept to be thrown as an exception, and not shown.
        let severe = std::mem::take(&mut self.scripts.emsg_severe);
        if self.cause_errthrow(&text, multiline, severe) {
            self.scripts.did_emsg = true;
            self.scripts.emsg_count += 1;
            return;
        }
        if self.scripts.in_assert_fails && self.scripts.emsg_assert_fails.is_none() {
            let (lnum, name) = self
                .scripts
                .stack
                .last()
                .map_or((0, String::new()), |f| (f.lnum, f.sourcing_name()));
            self.scripts.emsg_assert_fails = Some((text.clone(), lnum, name));
        }
        // `v:errmsg` gets the message, shown or not (`:silent!`).
        self.vim_vars.borrow_mut().insert(
            "errmsg".into(),
            super::script::Value::Str(text.as_str().into()),
        );
        self.scripts.called_emsg += 1;
        let keep = self.buf.opts.msg_history;
        // `:silent!`: the error is only written to a redirection, and does not end the line.
        if self.scripts.emsg_silent > 0 {
            // `emsg_noredir` (`execute(.., 'silent!')`): not even a redirection gets it.
            if !self.scripts.emsg_noredir {
                // Each chunk of `msg_multihl` is an `emsg_multiline` of its own: `msg_start` and the header (not remembered) again.
                for piece in split_at(&text, starts.unwrap_or_default()) {
                    let mut lines = self.scripts.error_header_silent();
                    lines.push(piece.to_string());
                    self.capture_msg(&lines.join("\n"), false);
                }
            }
            return;
        }
        // `beep_flush` with 'errorbells', before `msg_source` (a 'debug' `beep` message names the place first).
        if self.buf.opts.errorbells {
            self.vim_beep("error");
        }
        if let Some(starts) = starts {
            self.emsg_multihl_show(text, marks, remember, starts);
            return;
        }
        let mut lines = self.scripts.error_header();
        let head = lines.len();
        let mut marks: Vec<Mark> = Self::source_marks(&lines)
            .into_iter()
            .chain(marks.into_iter().map(|(l, r, g)| (l + head, r, g)))
            .collect();
        marks.sort_by_key(|m| (m.0, m.1.start));
        lines.push(text);
        let text = lines.join("\n");
        self.scripts.did_emsg = true;
        self.scripts.emsg_count += 1;
        self.scripts.global_error |= self.scripts.global_busy;
        // An error switches the messages back on.
        self.scripts.msg_silent = 0;
        // `emsg_multiline`: `msg_scroll = true`, the error and what follows it do not overwrite what was shown.
        self.msgs.scroll = true;
        self.capture_msg(&text, false);
        self.msgs.pending = marks;
        let history = remember.then(|| text.clone());
        self.msgs.show_as(Level::Error, text, history, keep);
        self.more_pause();
        // `emsg` flushes the typeahead.
        self.flush_typeahead = true;
    }

    /// How long `main` waits for a key: `base` (save poll or idle period, if any) or the time left
    /// before a message goes away (`wait:N`), whichever is shorter; `None` waits forever.
    pub fn poll_timeout(&self, base: Option<Duration>) -> Option<Duration> {
        let base = if self.parse_pending {
            Some(Duration::ZERO)
        } else {
            base
        };
        let base = match (base, self.map_wait()) {
            (Some(a), Some(b)) => Some(a.min(b)),
            (a, b) => a.or(b),
        };
        let base = match (base, self.timer_wait()) {
            (Some(a), Some(b)) => Some(a.min(b)),
            (a, b) => a.or(b),
        };
        match (base, self.message_wait()) {
            (Some(a), Some(b)) => Some(a.min(b)),
            (a, b) => a.or(b),
        }
    }

    /// No key came within `poll_timeout`: the keys that wait for the rest of a mapping are given up, else the message expires, else the
    /// idle work runs. True when the idle work ran (the editor is idle again).
    pub fn timed_out(&mut self) -> bool {
        if self.map_timed_out() {
            return false;
        }
        if self.expire_message() {
            return false;
        }
        self.idle();
        true
    }

    /// Time left before the message on screen goes away by itself.
    pub fn message_wait(&self) -> Option<Duration> {
        let left = |d: Instant| d.saturating_duration_since(Instant::now());
        self.msgs
            .deadline
            .map(left)
            .into_iter()
            .chain(self.msgs.mode_delay.map(left))
            .min()
    }

    /// Drops the message once its `wait:N` is over or the mode message waits no more; true when it did.
    pub fn expire_message(&mut self) -> bool {
        let over = self.msgs.deadline.is_some_and(|d| Instant::now() >= d)
            || self.msgs.mode_delay.is_some_and(|d| Instant::now() >= d);
        if over {
            self.msgs.clear();
        }
        over
    }

    /// A key while the pager shows a message: Space, `f`, PageDown, `Ctrl+F` a page on; `b`, PageUp,
    /// `Ctrl+B` back; `d`/`u` half a page; `j`, Enter, Down and `k`, Up a line; `g`/`G` the ends; `q`,
    /// Esc and `Ctrl+C` stop. On the last page the keys that would go on dismiss it like the hit-enter
    /// prompt; before it other keys are ignored, except `:`. True when the key was used up.
    pub(super) fn pager_key(&mut self, key: KeyEvent) -> bool {
        let Some(top) = self.msgs.pager else {
            return false;
        };
        let page = self.msgs.page;
        let end = self.msgs.total.saturating_sub(1);
        let ctrl = key.modifiers.contains(KeyModifiers::CONTROL);
        let at_end = top + page >= self.msgs.total;
        let to = match (key.code, ctrl) {
            (KeyCode::Char(' ' | 'f') | KeyCode::PageDown, false) | (KeyCode::Char('f'), true)
                if !at_end =>
            {
                Some((top + page).min(end))
            }
            (KeyCode::Char('d'), _) if !at_end => Some((top + page / 2).min(end)),
            (KeyCode::Char('j') | KeyCode::Enter | KeyCode::Down, false) if !at_end => {
                Some(top + 1)
            }
            (KeyCode::Char('b'), _) | (KeyCode::PageUp, _) => Some(top.saturating_sub(page)),
            (KeyCode::Char('u'), _) => Some(top.saturating_sub(page / 2)),
            (KeyCode::Char('k') | KeyCode::Up, false) => Some(top.saturating_sub(1)),
            (KeyCode::Char('g'), false) => Some(0),
            (KeyCode::Char('G'), false) => Some(end),
            _ => None,
        };
        if let Some(t) = to {
            self.msgs.pager = Some(t);
            return true;
        }
        let stop = matches!(key.code, KeyCode::Escape | KeyCode::Char('q')) && !ctrl
            || ctrl && key.code == KeyCode::Char('c');
        if stop {
            self.msgs.clear();
            return true;
        }
        if at_end {
            return false;
        }
        if key.code == KeyCode::Char(':') {
            self.msgs.clear();
            return false;
        }
        true
    }

    /// `do_more_prompt` while a command runs (`msg_puts_display` calls it when the message fills the screen): the screen is drawn
    /// (the key reader does it before it waits) and a key scrolls the message or stops the command. `q`, Esc and Ctrl+C set
    /// `got_int`: `:p` and `:g` stop at the line they were printing; Space and the other forward keys let the command go on.
    pub(super) fn more_pause(&mut self) {
        if self.got_int {
            return;
        }
        self.more_pause_inner();
    }

    /// `more_pause` of a loop that goes on writing rows after `q` (`sign_list_placed`): Neovim's `do_more_prompt` does not
    /// stop for `got_int`, it prompts again when the rows fill another page.
    fn more_pause_inner(&mut self) {
        if self.msgs.more_busy
            || self.msgs.more_off
            || self.msgs.more_end
            || !self.msgs.scroll
            || !self.buf.opts.more
            || self.headless
            || self.scripts.msg_silent != 0
            || self.key_reader.is_none()
        {
            return;
        }
        self.msgs.more_busy = true;
        self.more_pause_keys();
        self.msgs.more_busy = false;
    }

    fn more_pause_keys(&mut self) {
        let mut top = self.msgs.more_at.unwrap_or(0);
        loop {
            let lines = self.msg_lines(self.msgs.text(), self.cols);
            if lines.len() < top + self.term_rows.max(1) {
                return;
            }
            let page = self.term_rows.saturating_sub(1).max(1);
            (
                self.msgs.pager,
                self.msgs.page,
                self.msgs.total,
                self.msgs.prompt,
            ) = (Some(top), page, lines.len(), true);
            // The window under the message does not move while the prompt waits (Neovim redraws it only once the command ends): the
            // frame drawn by the key reader must not take the cursor line into view.
            let saved = (
                self.win.top,
                self.win.top_sub,
                self.win.view.clone(),
                self.win.want_set,
                self.win.want_col,
                self.win.col,
            );
            let key = self.get_key(None, false);
            (
                self.win.top,
                self.win.top_sub,
                self.win.view,
                self.win.want_set,
                self.win.want_col,
                self.win.col,
            ) = saved;
            let Some(key) = key else {
                // No terminal to ask: the whole message shows at the end of the command, as where 'more' pauses nothing.
                self.msgs.more_off = true;
                return;
            };
            let ctrl = key.modifiers.contains(KeyModifiers::CONTROL);
            let half = (self.term_rows / 2).max(1);
            let back = match (key.code, ctrl) {
                (KeyCode::Char('b'), _) | (KeyCode::PageUp, _) => Some(page),
                (KeyCode::Char('u'), _) => Some(half),
                (KeyCode::Char('k') | KeyCode::Up | KeyCode::Backspace, false) => Some(1),
                (KeyCode::Char('g'), false) => Some(usize::MAX),
                _ => None,
            };
            if let Some(n) = back {
                top = if n == usize::MAX {
                    0
                } else {
                    top.saturating_sub(n)
                };
                self.msgs.pager = Some(top);
                continue;
            }
            let on = match (key.code, ctrl) {
                (KeyCode::Char(' ' | 'f') | KeyCode::PageDown, false)
                | (KeyCode::Char('f'), true) => Some(page),
                (KeyCode::Char('d'), _) => Some(half),
                (KeyCode::Char('j') | KeyCode::Enter | KeyCode::Down, false) => Some(1),
                _ => None,
            };
            if let Some(n) = on {
                top += n;
                (self.msgs.pager, self.msgs.more_at) = (Some(top), Some(top));
                return;
            }
            if key.code == KeyCode::Char('G') && !ctrl {
                // `lines_left = 999999`: the rest of the message shows without another prompt.
                self.msgs.more_end = true;
                return;
            }
            if key.code == KeyCode::Char(':') && !ctrl {
                // `do_more_prompt`: like `q`, but the `:` waits in the typeahead and the command line starts on the last row
                // under the message, which stays (`skip_redraw`, `cmdline_row = Rows - 1`, `need_wait_return = false`). The
                // message lines beyond the page shown are discarded (`msg_puts_display` returns on `quit_more`).
                let text = self.msgs.text().to_string();
                let counts: Vec<usize> = text
                    .split('\n')
                    .map(|part| self.msg_lines(part, self.cols).len().max(1))
                    .collect();
                let mut shown: Vec<MsgRow> = Vec::new();
                let (mut src, mut row_at) = (0usize, 0usize);
                for (line, _, runs) in self.msg_lines(&text, self.cols) {
                    let level = self.msgs.levels.get(src).copied().unwrap_or(Level::Info);
                    shown.push((line, level, runs));
                    row_at += 1;
                    if row_at >= counts.get(src).copied().unwrap_or(1) {
                        src += 1;
                        row_at = 0;
                    }
                }
                let end = (top + page).min(shown.len());
                let rows: Vec<MsgRow> = if top < end {
                    shown.drain(top..end).collect()
                } else {
                    Vec::new()
                };
                // `lines_left = Rows - 1`: the next command may write that many lines before another prompt.
                self.msgs.more_at = Some(rows.len());
                self.msgs.keep_page(rows);
                self.got_int = true;
                self.msgs.more_colon = true;
                self.msgs.under = true;
                self.msgs.hit_enter = false;
                self.msgs.pager = None;
                self.msgs.need_wait = false;
                self.typeahead_noflush(KeyEvent::from(KeyCode::Char(':')));
                return;
            }
            let stop = matches!(key.code, KeyCode::Escape | KeyCode::Char('q')) && !ctrl
                || ctrl && key.code == KeyCode::Char('c');
            if stop {
                self.got_int = true;
                self.msgs.clear();
                return;
            }
            // Any other key only warns (`msg_moremsg(true)`): the prompt waits again.
        }
    }

    /// `do_more_prompt` while a long message is written (`msg_puts_display`): the text is in `msgs` whole (the frame draws the
    /// pages), and the redirection gets the words as the prompt lets the output go on: the first page at once, then the next
    /// lines for each forward key; `q`, Esc and Ctrl+C leave the rest out (`got_int`, `quit_more`), except for what the command's
    /// own loop writes afterwards (`after_q`). `offset` is the number of leading rows of the message that are not its words (the
    /// typed command line of `:set all` and `:highlight`, `:history`).
    pub(super) fn more_pause_paged(&mut self, offset: usize, after_q: AfterQ) {
        self.more_pause_paged_inner(offset, after_q, false, 0);
    }

    fn more_pause_paged_inner(&mut self, offset: usize, after_q: AfterQ, at_col: bool, col: usize) {
        let text = self.msgs.text().to_string();
        let logical: Vec<String> = text.split('\n').map(str::to_string).collect();
        let total = logical.len();
        let off = offset.min(total);
        let start = |content: String| {
            if at_col && col > 0 {
                format!("\n{content}")
            } else {
                content
            }
        };
        if self.msgs.more_busy
            || self.got_int
            || self.msgs.more_off
            || self.msgs.more_end
            || !self.msgs.scroll
            || !self.buf.opts.more
            || self.headless
            || self.scripts.msg_silent != 0
            || self.key_reader.is_none()
        {
            let content = logical[off..].join("\n");
            if at_col {
                self.capture_msg(&start(content), true);
            } else {
                self.capture_msg(&content, false);
            }
            return;
        }
        let disp = self.msg_lines(&text, self.cols);
        let total_disp = disp.len();
        let term = self.term_rows.max(1);
        let page = term.saturating_sub(1).max(1);
        let mut top = self.msgs.more_at.unwrap_or(0);
        if total_disp < top + term {
            let content = logical[off..].join("\n");
            if at_col {
                self.capture_msg(&start(content), true);
            } else {
                self.capture_msg(&content, false);
            }
            return;
        }
        // The display row each logical line starts on: `msg_puts_display` wraps a line at Columns and a pause in the middle of a
        // line has already written the whole `msg_puts` of that line to the redirection.
        let mut line_of_row: Vec<usize> = Vec::with_capacity(total_disp);
        for (i, line) in logical.iter().enumerate() {
            let n = self.msg_lines(line, self.cols).len().max(1);
            line_of_row.extend(std::iter::repeat_n(i, n));
        }
        let last_written = |top: usize| -> usize {
            let r = (top + page).min(total_disp).saturating_sub(1);
            line_of_row.get(r).map_or(total, |&i| i + 1).max(off)
        };
        self.msgs.more_busy = true;
        let mut captured = last_written(top);
        let mut first = logical[off..captured].join("\n");
        if captured < total {
            first.push('\n');
        }
        if at_col {
            self.capture_msg(&start(first), true);
        } else {
            self.capture_msg(&first, false);
        }
        loop {
            (
                self.msgs.pager,
                self.msgs.page,
                self.msgs.total,
                self.msgs.prompt,
            ) = (Some(top), page, total_disp, true);
            // The window under the message does not move while the prompt waits (Neovim redraws it only once the command ends): the
            // frame drawn by the key reader must not take the cursor line into view.
            let saved = (
                self.win.top,
                self.win.top_sub,
                self.win.view.clone(),
                self.win.want_set,
                self.win.want_col,
                self.win.col,
            );
            let key = self.get_key(None, false);
            (
                self.win.top,
                self.win.top_sub,
                self.win.view,
                self.win.want_set,
                self.win.want_col,
                self.win.col,
            ) = saved;
            let Some(key) = key else {
                if captured < total {
                    let rest = logical[captured..].join("\n");
                    self.capture_msg(&rest, true);
                }
                self.msgs.more_off = true;
                break;
            };
            let ctrl = key.modifiers.contains(KeyModifiers::CONTROL);
            let half = (self.term_rows / 2).max(1);
            let back = match (key.code, ctrl) {
                (KeyCode::Char('b'), _) | (KeyCode::PageUp, _) => Some(page),
                (KeyCode::Char('u'), _) => Some(half),
                (KeyCode::Char('k') | KeyCode::Up | KeyCode::Backspace, false) => Some(1),
                (KeyCode::Char('g'), false) => Some(usize::MAX),
                _ => None,
            };
            if let Some(n) = back {
                top = if n == usize::MAX {
                    0
                } else {
                    top.saturating_sub(n)
                };
                self.msgs.pager = Some(top);
                continue;
            }
            let on = match (key.code, ctrl) {
                (KeyCode::Char(' ' | 'f') | KeyCode::PageDown, false)
                | (KeyCode::Char('f'), true) => Some(page),
                (KeyCode::Char('d'), _) => Some(half),
                (KeyCode::Char('j') | KeyCode::Enter | KeyCode::Down, false) => Some(1),
                _ => None,
            };
            if let Some(n) = on {
                top += n;
                let want = last_written(top);
                if want > captured {
                    let mut add = logical[captured..want].join("\n");
                    if want < total {
                        add.push('\n');
                    }
                    self.capture_msg(&add, true);
                    captured = want;
                }
                (self.msgs.pager, self.msgs.more_at) = (Some(top), Some(top));
                if total_disp < top + term {
                    break;
                }
                continue;
            }
            if key.code == KeyCode::Char('G') && !ctrl {
                if captured < total {
                    let rest = logical[captured..].join("\n");
                    self.capture_msg(&rest, true);
                }
                // `lines_left = 999999`: the rest of the message shows without another prompt.
                self.msgs.more_end = true;
                break;
            }
            if key.code == KeyCode::Char(':') && !ctrl {
                let mut shown: Vec<MsgRow> = Vec::new();
                let (mut src, mut row_at) = (0usize, 0usize);
                for (line, _, runs) in self.msg_lines(&text, self.cols) {
                    let level = self.msgs.levels.get(src).copied().unwrap_or(Level::Info);
                    shown.push((line, level, runs));
                    row_at += 1;
                    if row_at >= self.msg_lines(&logical[src], self.cols).len().max(1) {
                        src += 1;
                        row_at = 0;
                    }
                }
                let end = (top + page).min(shown.len());
                let rows: Vec<MsgRow> = if top < end {
                    shown.drain(top..end).collect()
                } else {
                    Vec::new()
                };
                self.msgs.more_at = Some(rows.len());
                self.msgs.keep_page(rows);
                self.got_int = true;
                self.msgs.more_colon = true;
                self.msgs.under = true;
                self.msgs.hit_enter = false;
                self.msgs.pager = None;
                self.msgs.need_wait = false;
                self.typeahead_noflush(KeyEvent::from(KeyCode::Char(':')));
                break;
            }
            let stop = matches!(key.code, KeyCode::Escape | KeyCode::Char('q')) && !ctrl
                || ctrl && key.code == KeyCode::Char('c');
            if stop {
                self.got_int = true;
                if after_q == AfterQ::Continue {
                    // `quit_more` leaves the page break's count of lines and the loop goes on, but each later page's prompt reads
                    // Ctrl+C at once: `get_keystroke` returns it while `got_int` is set (0.13).
                    loop {
                        top += page;
                        let want = last_written(top);
                        if want > captured {
                            let mut add = logical[captured..want].join("\n");
                            if want < total {
                                add.push('\n');
                            }
                            self.capture_msg(&add, true);
                            captured = want;
                        }
                        if total_disp < top + term {
                            break;
                        }
                    }
                    // `wait_return` does not prompt when `quit_more` was set: the screen is cleared as the command ends.
                    self.msgs.clear();
                    break;
                }
                match after_q {
                    AfterQ::Stop => {}
                    AfterQ::RowText => {
                        if captured < total {
                            let line = &logical[captured];
                            self.capture_msg(line, true);
                        }
                    }
                    AfterQ::Newlines => {
                        if captured + 1 < total {
                            let n = total - captured - 1;
                            self.capture_msg(&"\n".repeat(n), true);
                        }
                    }
                    AfterQ::Lines(lines) => {
                        if let Some(text) = lines.get(captured - off) {
                            self.capture_msg(text, true);
                        }
                    }
                    AfterQ::Continue => {}
                }
                self.msgs.clear();
                break;
            }
        }
        self.msgs.more_busy = false;
    }

    /// The current message, empty when there is none.
    #[cfg(test)]
    pub(super) fn msg(&self) -> &str {
        self.msgs.text()
    }

    /// `ex_history`: `:history [name] [first,last]` lists history entries, one row each under a title
    /// (`      #  cmd history`), the newest with `>` and long lines cut to `Columns - 10` cells (`msg_outtrans`).
    pub(super) fn history_cmd(&mut self, arg: &str) -> Result<(), String> {
        use super::cmdhist::History;
        self.history.init(self.buf.opts.history);
        if self.history.capacity() == 0 {
            self.info("'history' option is zero");
            return Ok(());
        }
        let b = arg.as_bytes();
        let starts_range = matches!(b.first(), Some(b'-' | b'0'..=b'9' | b','));
        let (t1, t2, mut p) = if starts_range {
            (super::cmdhist::HIST_CMD, super::cmdhist::HIST_CMD, 0usize)
        } else {
            let mut e = 0;
            while e < b.len() && (b[e].is_ascii_alphabetic() || b":=@>?/".contains(&b[e])) {
                e += 1;
            }
            let name = &arg[..e];
            let t = if name.is_empty() {
                // `get_cmdline_firstc()` is `:` during an Ex command.
                Some(super::cmdhist::HIST_CMD)
            } else if name.len() == 1 && ":=@>?/".contains(name) {
                super::cmdhist::get_histtype(name, None)
            } else {
                (0..History::count()).find(|&i| {
                    History::name(i).len() >= name.len()
                        && History::name(i)[..name.len()].eq_ignore_ascii_case(name)
                })
            };
            if let Some(t) = t {
                (t, t, e)
            } else if name.len() <= 3 && "all"[..name.len()].eq_ignore_ascii_case(name) {
                (0, History::count() - 1, e)
            } else {
                return Err(format!("E488: Trailing characters: {arg}"));
            }
        };
        let skipws = |p: &mut usize| {
            while *p < b.len() && (b[*p] == b' ' || b[*p] == b'\t') {
                *p += 1;
            }
        };
        let number = |p: &mut usize| -> Option<i64> {
            let start = *p;
            if b.get(*p) == Some(&b'-') {
                *p += 1;
            }
            let digits = *p;
            while b.get(*p).is_some_and(u8::is_ascii_digit) {
                *p += 1;
            }
            if *p == digits {
                *p = start;
                return None;
            }
            let s = &arg[start..*p];
            let n = s.parse::<i64>().ok()?;
            i32::try_from(n).ok().map(i64::from)
        };
        skipws(&mut p);
        let mut idx1 = 1i64;
        let mut idx2 = -1i64;
        let mut first = false;
        if let Some(n) = number(&mut p) {
            idx1 = n;
            first = true;
        }
        skipws(&mut p);
        if b.get(p) == Some(&b',') {
            p += 1;
            skipws(&mut p);
            if let Some(n) = number(&mut p) {
                idx2 = n;
            } else if !first {
                return Err(format!("E488: Trailing characters: {arg}"));
            }
        } else if first {
            idx2 = idx1;
        }
        skipws(&mut p);
        if p < b.len() {
            return Err(format!("E488: Trailing characters: {}", &arg[p..]));
        }
        let mut lines: Vec<String> = Vec::new();
        let mut title_rows: Vec<usize> = Vec::new();
        let mut t = t1;
        while t <= t2 && !self.got_int {
            title_rows.push(lines.len());
            lines.push(format!("      #  {} history", History::name(t)));
            let list = self.history.list(t);
            let bound = |n: i64| -> i64 {
                if n < 0 {
                    let back = usize::try_from(-n).unwrap_or(usize::MAX);
                    if back > self.history.capacity() {
                        0
                    } else if back <= list.len() {
                        list[list.len() - back].num
                    } else {
                        0
                    }
                } else {
                    n
                }
            };
            let (j, k) = (bound(idx1), bound(idx2));
            if !list.is_empty() && j <= k {
                let cols = self.cols.saturating_sub(10);
                for (i, h) in list.iter().enumerate() {
                    if h.num < j || h.num > k || self.message_filtered(&h.text) {
                        continue;
                    }
                    let text = if cells(&h.text) > cols {
                        trunc_string(&h.text, cols)
                    } else {
                        h.text.clone()
                    };
                    let line = format!(
                        "{}{:6}  {}",
                        if i + 1 == list.len() { '>' } else { ' ' },
                        h.num,
                        text
                    );
                    lines.push(trans(&line, false));
                }
            }
            t += 1;
        }
        let body = lines.join("\n");
        self.msgs.pending = title_rows
            .into_iter()
            .map(|i| (i, 0..lines[i].len(), MsgHl::Name("Title")))
            .collect();
        self.info_rows_paged(body, true, AfterQ::RowText);
        Ok(())
    }

    /// 'messagesopt' `progress:c`: progress messages are shown on the command line (`PROGRESS_TARGET_CMD`).
    pub(super) fn progress_to_cmd(&self) -> bool {
        super::options::opt_key(&self.buf.opts.mopt, "progress") == Some(Some("c"))
    }

    /// The entries `r` of the history written by `:messages` after a `Progress` event, below what was shown.
    fn messages_part(&mut self, r: std::ops::Range<usize>, to_cmd: bool) {
        let (text, levels, marks) = self.msgs.list_in(r, !to_cmd);
        if levels.is_empty() {
            return;
        }
        self.capture_msg(&text, false);
        if self.scripts.msg_silent == 0 {
            let keep = self.buf.opts.msg_history;
            self.msgs.pending = marks;
            self.msgs.show_with(Level::Info, text, keep, false);
            let at = self.msgs.levels.len().saturating_sub(levels.len());
            self.msgs.levels.truncate(at);
            self.msgs.levels.extend(levels);
            self.more_pause();
        }
    }

    /// `msg_multihl` of `nvim_echo()` (not an error): the chunks shown each in its group (`msg_multiline`), kept in the history as
    /// one message when `history`.
    pub(super) fn echo_multihl(
        &mut self,
        chunks: Vec<(String, usize)>,
        history: bool,
        progress: bool,
    ) {
        let mut m = MsgBuf::default();
        for (t, hl) in &chunks {
            m.outtrans_hl(t, true, *hl);
        }
        m.marks.retain(|r| r.2 != MsgHl::Id(0));
        let keep = self.buf.opts.msg_history;
        self.capture_msg(&m.text, false);
        if self.scripts.msg_silent == 0 {
            self.msgs.pending = m.marks;
            self.msgs.show_with(Level::Info, m.text, keep, false);
            self.more_pause();
        }
        if history && !chunks.is_empty() && self.scripts.msg_silent == 0 {
            self.msgs.hist_add_multihl(
                HistEntry {
                    level: Level::Info,
                    chunks,
                    progress,
                },
                keep,
            );
        }
    }

    /// `msg_multihl` of `nvim_echo()` with `err`: each chunk an `emsg_multiline` (the chunks after the first add their text to
    /// the error `:try` throws, `is_multihl > 1`), the history gets the chunks when `history`.
    pub(super) fn echo_err_multihl(&mut self, chunks: Vec<(String, usize)>, history: bool) {
        let err_id = self.hl_groups.syn_check_group_pub("ErrorMsg").unwrap_or(0);
        let mut m = MsgBuf::default();
        for (i, (t, hl)) in chunks.iter().enumerate() {
            if i > 0 {
                m.starts.push(m.text.len());
            }
            match *hl {
                h if h == err_id => m.outtrans_hl(t, true, 0),
                0 => m.outtrans_hl(t, true, 0),
                h => m.outtrans_hl(t, true, h),
            }
        }
        if !chunks.is_empty() {
            let all = m.text.clone();
            // `msg_start` of `msg_multihl`, before the chunks.
            self.capture_msg("", false);
            self.emsg_core(m.text, true, m.marks, false, Some(&m.starts));
            // `set_vim_var_string(VV_ERRMSG, s)` of each chunk: the last one stays.
            let set = matches!(self.vim_vars.borrow().get("errmsg"),
                Some(super::script::Value::Str(s)) if **s == *all);
            if let Some((t, _)) = chunks.last().filter(|_| set) {
                let t = trans(t, true);
                self.vim_vars.borrow_mut().insert(
                    "errmsg".into(),
                    super::script::Value::Str(t.as_str().into()),
                );
            }
        }
        if history && !chunks.is_empty() && self.scripts.msg_silent == 0 {
            let keep = self.buf.opts.msg_history;
            self.msgs.hist_add_multihl(
                HistEntry {
                    level: Level::Error,
                    chunks,
                    progress: false,
                },
                keep,
            );
        }
    }

    /// `:messages [clear]`.
    pub(super) fn messages_cmd(&mut self, arg: &str) -> Result<(), String> {
        match arg {
            "" => {
                let (n, progress) = self.msgs.history_progress();
                // `msg_multihl` of each entry takes an id.
                self.msg_id_next += n as i64;
                let to_cmd = self.progress_to_cmd();
                if !progress.is_empty()
                    && self.au.has_event(super::script::auevents::EVENT_PROGRESS)
                {
                    // `do_autocmd_progress` of a progress message (no data: pattern ""), between the entries before and after it.
                    let mut start = 0;
                    for c in progress {
                        self.messages_part(start..c, to_cmd);
                        self.apply_autocmds(
                            super::script::auevents::EVENT_PROGRESS,
                            Some(""),
                            None,
                            true,
                            None,
                        );
                        start = c;
                    }
                    self.messages_part(start..n, to_cmd);
                    return Ok(());
                }
                let (list, levels, marks) = self.msgs.list_in(0..n, !to_cmd);
                // `ex_messages` writes nothing for an empty history.
                if list.is_empty() {
                    return Ok(());
                }
                // (A message was written: one typed at a hit-enter prompt keeps it.)
                self.msgs.seq += 1;
                // Shown, not recorded again; each entry in its own colors. `ex_messages` writes an entry per `msg_multihl`
                // (`msg_start` and `msg_multiline` with `got_int` checked): `q` leaves the line breaks of the rest in a redirection.
                if self.msgs.scroll && self.msgs.new_row()
                    || self.scripts.msg_silent != 0
                    || self.headless
                {
                    self.capture_msg(&list, false);
                    self.msgs.levels = levels;
                    self.msgs.marks = marks;
                    self.msgs.cur = Some((Level::Info, list.clone()));
                    self.msgs.hit_enter = self.msgs.scrolls(&list);
                    return Ok(());
                }
                self.msgs.levels = levels;
                self.msgs.marks = marks;
                self.msgs.cur = Some((Level::Info, list.clone()));
                self.msgs.hit_enter = self.msgs.scrolls(&list);
                self.more_pause_paged(0, AfterQ::Newlines);
                Ok(())
            }
            "clear" => {
                self.msgs.clear_history();
                Ok(())
            }
            _ => Err("E474: Invalid argument".into()),
        }
    }
}

/// `text` cut at the byte offsets `starts`.
fn split_at<'a>(text: &'a str, starts: &[usize]) -> Vec<&'a str> {
    let mut from = 0;
    let mut out: Vec<&str> = starts
        .iter()
        .map(|&s| {
            let p = &text[from..s];
            from = s;
            p
        })
        .collect();
    out.push(&text[from..]);
    out
}

#[cfg(test)]
mod tests {
    use super::*;

    #[cfg_attr(
        miri,
        ignore = "safe editor logic or tree-sitter (C code Miri cannot run); the unsafe of rim is reached by the reader_* tests of syntax/tests.rs"
    )]
    #[test]
    fn history_is_capped_and_hint_is_not_kept() {
        let mut m = Messages::default();
        m.show_hint("hint");
        assert!(m.hint && m.list().0.is_empty());
        for i in 0..205 {
            m.show(Level::Info, format!("m{i}"), 200);
        }
        assert!(!m.hint);
        assert_eq!(m.list().0.lines().count(), 200);
        assert_eq!(m.list().0.lines().next(), Some("m5"));
        assert_eq!((m.text(), m.level()), ("m204", Level::Info));
        m.show(Level::Error, String::new(), 200);
        assert_eq!(m.list().0.lines().count(), 200);
        m.clear();
        assert_eq!(m.text(), "");
    }
}
